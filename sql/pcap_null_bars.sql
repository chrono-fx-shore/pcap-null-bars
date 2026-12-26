WITH stats AS (
  SELECT
    COUNT(*) AS total,
    COUNT(*) - COUNT(src_ip) AS null_src,
    COUNT(*) - COUNT(dst_port) AS null_port
  FROM read_csv_auto('/dev/stdin')
)
SELECT
  'src_ip' AS col,
  repeat('#', CAST(20 * null_src / GREATEST(total, 1) AS INT)) AS bar
FROM stats
UNION ALL
SELECT
  'dst_port' AS col,
  repeat('#', CAST(20 * null_port / GREATEST(total, 1) AS INT)) AS bar
FROM stats;