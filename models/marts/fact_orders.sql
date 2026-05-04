select a.user_id, a.updated_at, a.address_id, a.last_name, a.created_at, a.phone_number, a.total_orders, a.first_name, a.email, a.fivetran_deleted, a.fivetran_synced, b.country
from dim_users a
inner join dim_addresses b
on a.address_id = b.address_id
inner join dim_orders c
on a.user_id =b.user_id
where a.user_id is not null;