select
    channel_group,
    channel,
    count(*) as txn_count,
    sum(amount_inr) as total_inr
from {{ ref('fct_transactions') }}
group by channel_group, channel
order by total_inr desc