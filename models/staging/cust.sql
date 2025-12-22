{{ config(materialized='table',
   pre_hook="delete from {{this}} where id=null " ,
   post_hook="truncate table  {{source('datafeed_shared_schema','customers')}}
   ",
 )}}

WITH tb1 as(
    select *
    from {{source('datafeed_shared_schema','customers')}})
select * from tb1