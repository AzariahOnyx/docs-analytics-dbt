-- Cleans and standardizes raw article data from the docs CMS export.
with source as (
    select * from {{ ref('raw_articles') }}
),

renamed as (
    select
        article_id,
        title,
        product_area,
        article_type,
        cast(published_date as date) as published_date,
        word_count
    from source
)

select * from renamed
