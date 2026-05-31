{{ config(materialized='view') }}

with de_ventas as (
    select * from {{ ref('sales') }}
),

de_clientes as (
    select * from {{ ref('customers') }}
),

de_productos as (
    select * from {{ ref('products') }}
)

select * from de_productos