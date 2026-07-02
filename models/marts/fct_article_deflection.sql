-- Measures how much each troubleshooting article deflects support tickets,
-- and flags articles most linked to escalations (candidates for a content
-- strategy rewrite, same logic used to prioritize the real Troubleshooting
-- Library restructure).
with articles as (
    select * from {{ ref('stg_articles') }}
),

tickets as (
    select * from {{ ref('stg_support_tickets') }}
),

ticket_counts as (
    select
        article_id,
        count(*) as total_tickets,
        sum(case when resolved_by_article then 1 else 0 end) as resolved_tickets,
        sum(case when escalated then 1 else 0 end) as escalated_tickets
    from tickets
    where article_id is not null
    group by article_id
),

unresolved_tickets as (
    select count(*) as tickets_with_no_matching_article
    from tickets
    where article_id is null
)

select
    a.article_id,
    a.title,
    a.product_area,
    a.article_type,
    a.word_count,
    coalesce(tc.total_tickets, 0) as total_tickets,
    coalesce(tc.resolved_tickets, 0) as resolved_tickets,
    coalesce(tc.escalated_tickets, 0) as escalated_tickets,
    case
        when coalesce(tc.total_tickets, 0) = 0 then null
        else round(tc.resolved_tickets * 1.0 / tc.total_tickets, 2)
    end as deflection_rate
from articles a
left join ticket_counts tc on a.article_id = tc.article_id
order by total_tickets desc
