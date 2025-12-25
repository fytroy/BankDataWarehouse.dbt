/*
    Silver Layer: Cleaning Customer Data
*/
WITH raw_data AS (
    SELECT * FROM {{ ref('raw_customers') }}
),

cleaned_data AS (
    SELECT DISTINCT -- 1. Remove Duplicates
        customer_id,
        
        -- 2. Fix Capitalization (Title Case)
        UPPER(LEFT(full_name, 1)) + LOWER(SUBSTRING(full_name, 2, LEN(full_name))) AS full_name,
        
        -- 3. Handle Missing Emails
        COALESCE(NULLIF(email, ''), 'missing@bank.com') AS email,
        
        join_date
    FROM raw_data
)

SELECT * FROM cleaned_data