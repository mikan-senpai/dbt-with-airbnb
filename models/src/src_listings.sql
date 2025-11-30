with raw_listing as (
select * from AIRBNB.RAW.RAW_LISTINGS
)
select
        ID as listing_id,
        LISTING_URL as listing_url,
        NAME as listing_name,
        ROOM_TYPE as room_type,
        MINIMUM_NIGHTS as MINIMUM_NIGHTS,
        HOST_ID as host_id ,
        PRICE as price_str,
        CREATED_AT as CREATED_AT,
        UPDATED_AT as UPDATED_AT
from raw_listing
