with raw_review as(
    select * from AIRBNB.RAW.RAW_REVIEWS
)
select 
    listing_id,
    date as review_date,
    reviewer_name,
    comments as review_content,
    sentiment as review_sentiment
from AIRBNB.RAW.RAW_REVIEWS