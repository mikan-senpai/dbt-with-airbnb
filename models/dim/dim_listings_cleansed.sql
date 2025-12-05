{{
    config(
        materialized='view'
    )
}}
WITH src_listings as (
    select * from {{ref('src_listings')}}
)
SELECT
    LISTING_ID  ,
    LISTING_NAME ,
    ROOM_TYPE ,
    CASE
        WHEN MINIMUM_NIGHTS = 0 THEN 1
        ELSE MINIMUM_NIGHTS
    END AS MINIMUM_NIGHTS ,
    host_id ,
    REPLACE(PRICE_STR,'$'):: NUMBER (10,2) as price ,
    created_at ,
    updated_at
FROM
    src_listings
