-- Fails if any retention rate is outside 0 to 1,
-- or if month 0 retention is not exactly 100%.
select *
from {{ ref('fct_cohort_retention') }}
where retention_rate < 0
   or retention_rate > 1
   or (months_since_first_order = 0 and retention_rate != 1)
