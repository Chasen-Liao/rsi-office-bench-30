#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH artist_revenue AS (
  SELECT al.ArtistId AS artist_id,
         SUM(ii.UnitPrice * ii.Quantity) AS revenue
  FROM invoice_items ii
  JOIN tracks t ON t.TrackId = ii.TrackId
  JOIN albums al ON al.AlbumId = t.AlbumId
  GROUP BY 1
), best AS (
  SELECT artist_id FROM artist_revenue ORDER BY revenue DESC LIMIT 1
), per_customer AS (
  SELECT c.FirstName AS FirstName,
         SUM(ii.UnitPrice * ii.Quantity) AS TOTALSPENT
  FROM invoice_items ii
  JOIN invoices i ON i.InvoiceId = ii.InvoiceId
  JOIN customers c ON c.CustomerId = i.CustomerId
  JOIN tracks t ON t.TrackId = ii.TrackId
  JOIN albums al ON al.AlbumId = t.AlbumId
  WHERE al.ArtistId = (SELECT artist_id FROM best)
  GROUP BY c.CustomerId
)
SELECT FirstName, TOTALSPENT
FROM per_customer
WHERE TOTALSPENT < 1
ORDER BY TOTALSPENT, FirstName;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
