-- Cleans raw support ticket exports and standardizes boolean/date fields.
with source as (
    select * from {{ ref('raw_support_tickets') }}
),

renamed as (
    select
        ticket_id,
        article_id,
        cast(ticket_date as date) as ticket_date,
        resolved_by_article,
        escalated,
        customer_segment
    from source
)

select * from renamed
