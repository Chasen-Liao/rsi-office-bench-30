# rsi-office-bench-30

`rsi-office-bench-30` 是从上游 [`rsi-office-bench-v1`](https://github.com/xxyyrr598/rsi-coding-benchmark/tree/0410434c009f8c5d2adcebbbad89d545c4d576e2/rsi-office-bench-v1)（120 题）精筛并修复元数据后构建的 **30 题标准评测子集**（15 道 `train` 诊断题 + 15 道 `test` 保留题），覆盖办公四大核心模态：

- **SQL (`office-sql-analysis-v0`)**：4 `train` + 4 `test`（共 8 题，基于 `Spider2-Lite` SQLite 真实业务库）
- **Document (`office-document-v0`)**：5 `train` + 5 `test`（共 10 题，基于 `DocOps` 与 `OSWorld` 的 `.docx` 文档处理）
- **Presentation (`office-presentation-v0`)**：4 `train` + 4 `test`（共 8 题，基于 `OSWorld` 的 `.pptx` 演示文稿编辑）
- **Spreadsheet (`office-spreadsheet-v0`)**：2 `train` + 2 `test`（共 4 题，基于 `DocOps` 与 `OSWorld` 的 `.xlsx` 电子表格与图表处理）

---

## 为什么从 120 题精筛出这 30 题？

在对上游 120 题进行全量容器脚本、判分器（`evaluate.py` / `verifier.py`）与元数据审计，并结合五轮 Harbor 闭环实验（180 个容器 trials）归因后，我们定位并消除了原题库导致演化收益被掩盖的 4 类结构性噪声：

1. **修复 13 道 `DocOps` 高难题缺失 `rsi_skill` 元数据的问题**：
   上游 `tasks/document/` 中有 13 道 `DocOps` 高难题在 `task.toml` 中漏写了 `rsi_skill` 与 `rsi_category`（含多道纯 `.xlsx` 工作流题），导致按 `rsi_skill` 抽样时静默丢失 90% 的高难测试题。本仓库将 `docops-321e5255a06f`（`train`）与 `docops-9057db265b66`（`test`）重归类至 `tasks/spreadsheet/` 并补齐 `rsi_skill = "office-spreadsheet-v0"`。
2. **对齐四大领域的 `train` / `test` 模态同分布**：
   剔除了上游 `Spreadsheet` 训练集中“从手写扫描 PDF 提取 CSV”（`tac-0262a8e0b7d9` 等）而测试集全为 `.xlsx` 表格编辑的模态错位，以及 `Document` 训练集中混入 PDF 表单而在测试集全为 `.docx` 的跨模态漂移。
3. **剔除 GUI 转无头容器（Headless Container）引发的判分器失真题**：
   排除了依赖 `pyautogui` 桌面焦点切换（`osworld-550ce7e7`）、无 OCR 环境读取收据图片且触发 `float(None)` 崩溃（`osworld-8e116af7`）、以及 LibreOffice 调色板与零容差 RGB 硬编码冲突（`osworld-04578141`、`osworld-9cf05d24`）的故障题。
4. **剔除容器缺包与连坐归零公式陷阱**：
   排除了容器未预装 `pypdf` 且 23 个表单字段任一微瑕即整题归零的 `tac-96abc12146df`，以及 `PyPDF2` 重写流式文本导致空白符恒定扣分的 `tac-90c83d413678`。
5. **在每个子域维持“锚点题（Anchor）+ 可演化题（Headroom）”配比**：
   `SQL`、`Document` 与 `Presentation` 的 `train` 与 `test` 均包含 `1` 道基线稳定的锚点题（用于监控反退化与 `score_strict` 门禁）和 `3~4` 道可演化增益题；`Spreadsheet`（2 `train` + 2 `test`）在诊断集配置 `2` 道高难工作流题并在保留集配置 `1` 道锚点题 + `1` 道工作流增益题。

---

## 目录结构

```text
.
├── dataset.toml                  # Harbor 数据集清单（含 30 个任务的 sha256 digest）
├── selection/
│   ├── OFFICE_TRAIN_15.tsv       # 15 道诊断集（train）清单
│   └── OFFICE_TEST_15.tsv        # 15 道保留集（test）清单
├── skills/
│   ├── office-document-v0/       # 文档处理初始技能
│   ├── office-presentation-v0/   # 演示文稿初始技能
│   ├── office-spreadsheet-v0/    # 电子表格初始技能
│   └── office-sql-analysis-v0/   # SQL 分析初始技能
└── tasks/
    ├── document/                 # 10 道 .docx 任务（5 train + 5 test）
    ├── presentation/             # 8 道 .pptx 任务（4 train + 4 test）
    ├── spreadsheet/              # 4 道 .xlsx 任务（2 train + 2 test）
    └── sql/                      # 8 道 SQLite 任务（4 train + 4 test）
```

---

## 30 题完整清单

### 1. SQL (`office-sql-analysis-v0`, 4 Train + 4 Test)

| Split | Task ID | Source | Path | 考察点与入选依据 |
| --- | --- | --- | --- | --- |
| `train` | `spider2-local007` | `Spider2-Lite` | `tasks/sql/spider2-local007` | `Baseball` 库；起止日期日历区间借位换算与汇总后再取整（`v0`: 0/0/0 $\to$ `v3`: 100/100/100） |
| `train` | `spider2-local022` | `Spider2-Lite` | `tasks/sql/spider2-local022` | `IPL` 板球库；多表关联与排除胜方过滤，诊断集反退化锚点（`v0`: 100/100/100） |
| `train` | `spider2-local025` | `Spider2-Lite` | `tasks/sql/spider2-local025` | `IPL` 板球库；主表权威全集 `AVG` 分母契约与并列排序（`v0`: 0/0 $\to$ `v2`: 100/100） |
| `train` | `spider2-local059` | `Spider2-Lite` | `tasks/sql/spider2-local059` | `education_business` 库；分组 Top-N 均值与全量均值粒度消歧（`v0`: 0/100/0 $\to$ `v3`: 0/100/100） |
| `test` | `spider2-local018` | `Spider2-Lite` | `tasks/sql/spider2-local018` | `California_Traffic_Collision` 库；最细粒度原因列选择与单值标量契约泛化验证（`v0`: 100/0/100 $\to$ `v3`: 100/100/100） |
| `test` | `spider2-local028` | `Spider2-Lite` | `tasks/sql/spider2-local028` | `Brazilian_E_Commerce` 库；月度透视列生成与已送达订单时间口径泛化验证（`v0`: 0/100/0） |
| `test` | `spider2-local049` | `Spider2-Lite` | `tasks/sql/spider2-local049` | `modern_data` 库；跨表一対多关联先按实体去重再聚合（`v0`: 100/0 $\to$ `v2`: 100/100） |
| `test` | `spider2-local054` | `Spider2-Lite` | `tasks/sql/spider2-local054` | `chinook` 数字音乐库；两阶段聚合与外键粒度对齐，保留集锚点（`v0`: 100/100） |

### 2. Document (`office-document-v0`, 5 Train + 5 Test)

| Split | Task ID | Source | Path | 考察点与入选依据 |
| --- | --- | --- | --- | --- |
| `train` | `docops-802b5bc41101` | `DocOps` | `tasks/document/docops-802b5bc41101` | 访谈纪要目标章节样式统一与非目标段落保真（`v0`: 0/0/100） |
| `train` | `docops-848be3232121` | `DocOps` | `tasks/document/docops-848be3232121` | 章节重排后基于重排内容生成高管摘要（`Composite`，上游基线 `0.0`） |
| `train` | `osworld-bb83cab4` | `OSWorld` | `tasks/document/osworld-bb83cab4` | 提取演示文稿全部幻灯片文本并按段落契约写入 `script.docx`（上游基线 `0.0`） |
| `train` | `osworld-ecc2413d` | `OSWorld` | `tasks/document/osworld-ecc2413d` | 在第 1 页与第 2 页之间插入分页符构造空白页（`contains_page_break` 校验，上游基线 `0.0`） |
| `train` | `osworld-0810415c` | `OSWorld` | `tasks/document/osworld-0810415c` | 首两段双倍行距精确控制，诊断集反退化锚点（`v0`: 100/100/100） |
| `test` | `docops-59e3f40e200b` | `DocOps` | `tasks/document/docops-59e3f40e200b` | 跨章节政策冲突检测与证据段落高亮标注（`Medium-Hard`，验证局部修改与样式契约迁移） |
| `test` | `docops-cfd1b39ca485` | `DocOps` | `tasks/document/docops-cfd1b39ca485` | 重写文稿指定章节并严格克隆参考正文 `run` 级字体/字号/间距属性（`v0`: 0/0/100） |
| `test` | `osworld-0e763496` | `OSWorld` | `tasks/document/osworld-0e763496` | 全文段落与 `run` 级字体统一替换为 `Times New Roman`（`v0`: 0/100/0） |
| `test` | `osworld-81c425f5` | `OSWorld` | `tasks/document/osworld-81c425f5` | 将 `.xlsx` 源表数据与数字格式无损迁移为 Word 表格（`v0`: 0/100/0） |
| `test` | `osworld-72b810ef` | `OSWorld` | `tasks/document/osworld-72b810ef` | 末段全 `run` 删除线设置，保留集反退化锚点（`v0`: 100/100/100） |

### 3. Presentation (`office-presentation-v0`, 4 Train + 4 Test)

| Split | Task ID | Source | Path | 考察点与入选依据 |
| --- | --- | --- | --- | --- |
| `train` | `osworld-05dd4c1d` | `OSWorld` | `tasks/presentation/osworld-05dd4c1d` | 定位第 3、4、5 页首个文本框（按 `top/left` 几何坐标消歧）并设置字号与左对齐（`v0`: 100/0/0 $\to$ `v1`: 100/100/100） |
| `train` | `osworld-08aced46` | `OSWorld` | `tasks/presentation/osworld-08aced46` | 在第 2 页添加右对齐标题 `"Note"` 并保持其余元素不变（上游基线 `0.0`） |
| `train` | `osworld-39be0d19` | `OSWorld` | `tasks/presentation/osworld-39be0d19` | 按标题检索 `"Features"` 页并插入 5 行 2 列表格（上游基线 `0.0`） |
| `train` | `osworld-4ed5abd0` | `OSWorld` | `tasks/presentation/osworld-4ed5abd0` | 第 2、3、5 页标题字体设为黑色并加下划线，诊断集反退化锚点（`v0`: 100/100/100） |
| `test` | `osworld-3b27600c` | `OSWorld` | `tasks/presentation/osworld-3b27600c` | 全套幻灯片背景统一设为蓝色（`v0`: 68.66 $\to$ `v1`: 90.30） |
| `test` | `osworld-3161d64e` | `OSWorld` | `tasks/presentation/osworld-3161d64e` | 第 14 页首个文本框字号设为 `60pt`、第二个设为 `28pt`（直接验证诊断集几何位置消歧规则迁移） |
| `test` | `osworld-986fc832` | `OSWorld` | `tasks/presentation/osworld-986fc832` | 为全部正文文本添加下划线（排除标题与表格）并将全页文本颜色设为 LibreOffice 调色板 `"Dark Red 2"`（验证作用范围边界控制迁移） |
| `test` | `osworld-7ae48c60` | `OSWorld` | `tasks/presentation/osworld-7ae48c60` | 修改第 3、4、6 页图片高度，保留集反退化锚点（`v0`: 100/100/100） |

### 4. Spreadsheet (`office-spreadsheet-v0`, 2 Train + 2 Test)

| Split | Task ID | Source | Path | 考察点与入选依据 |
| --- | --- | --- | --- | --- |
| `train` | `docops-321e5255a06f` | `DocOps` | `tasks/spreadsheet/docops-321e5255a06f` | 依据会议材料与 `owner_map.xlsx` 从模板重建 `Current Decisions` 与 `Current Exceptions` 双表并保留公式、数据验证、条件格式与批注（修复缺失的 `office-spreadsheet-v0` 标签与题面契约，上游基线 `0.0`） |
| `train` | `osworld-0a2e43bf` | `OSWorld` | `tasks/spreadsheet/osworld-0a2e43bf` | 计算月度总销售额 `"Total"` 行并生成折线图（上游基线 `0.0`） |
| `test` | `docops-9057db265b66` | `DocOps` | `tasks/spreadsheet/docops-9057db265b66` | 修复审计追踪表版式、构建 `AuditTable` 正式表格、补齐状态下拉验证并隐藏归档表（修复缺失的 `office-spreadsheet-v0` 标签，消除原保留集满分天花板，上游基线 `0.0`） |
| `test` | `docops-8917776cba81` | `DocOps` | `tasks/spreadsheet/docops-8917776cba81` | 从查找表映射并插入 `Owner` 列，保留集反退化锚点（`v0`: 100/100/100） |

---

## 快速使用

### 1. 导入至 UEP / RSI Stack

```bash
rsi benchmark import /path/to/rsi-office-bench-30
```

### 2. 使用 Harbor 运行单题

```bash
harbor run -p tasks/sql/spider2-local007 -a codex -m <model> \
  -o <jobs_dir> --skill skills/office-sql-analysis-v0
```
