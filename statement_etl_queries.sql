truncate holdings_staging

truncate positions


select * from holdings_staging hs 

select * from position_history ph 


-- create resolved holdings_staging

drop table if exists holdings_staging_resolved;
create temp table holdings_staging_resolved as
select hs.*, a.account_id, s.security_id
from holdings_staging hs
	left join accounts a on hs.account_number = a.account_number
	left join securities s on hs.cusip = s.cusip


select * from holdings_staging_resolved

select * from positions
	
-- balances that exist in positions and holdings but have different quantities	
SELECT
    p.security_id,
	p.account_id,
    p.quantity AS quantity_old,
    hsr.quantity AS quantity_new
FROM positions p
	JOIN holdings_staging_resolved hsr on p.account_id = hsr.account_id
		and p.security_id  = hsr.security_id
WHERE p.quantity IS DISTINCT FROM hsr.quantity; -- handles NULLs


-- balances for new account/security combos that don't exist in positions
select * from holdings_staging_resolved hsr
	left join positions p using (account_id, security_id)
where p.security_id is null

-- account/security balances in positions that no longer exist in hsr
select * from positions p
	left join holdings_staging_resolved hsr using (account_id, security_id)
where hsr.security_id is null




-- After new holdings_staging_resolved is created
-- insert required changes into positions_history, 3 UNIONS

insert into position_history (
	security_id,
	account_id,
	quantity_old,
	quantity_new
)
-- balances that exist in positions and holdings but have different quantities	
SELECT
    p.security_id,
	p.account_id,
    p.quantity AS quantity_old,
    hsr.quantity AS quantity_new
FROM positions p
	JOIN holdings_staging_resolved hsr on p.account_id = hsr.account_id
		and p.security_id  = hsr.security_id
WHERE p.quantity IS DISTINCT FROM hsr.quantity -- handles NULLs

union all

-- balances for new account/security combos that don't exist in positions
select 
	hsr.security_id,
	hsr.account_id,
	null as quantity_old,
	hsr.quantity as quantity_new
from holdings_staging_resolved hsr
	left join positions p using (account_id, security_id)
where p.security_id is null

union all 

-- account/security balances in positions that no longer exist in hsr
select
	p.security_id, 
	p.account_id,
	p.quantity as quantity_old,
	null as quantity_new		
from positions p
	left join holdings_staging_resolved hsr using (account_id, security_id)
where hsr.security_id is null



select * from position_history ph 


---- now update positions as necessary for updated, new, and removed positions

-- update quantity for positions that existed but have changed
update positions p 
set quantity = hsr.quantity
from holdings_staging_resolved hsr
where p.account_id  = hsr.account_id
	and p.security_id  = hsr.security_id
	and p.quantity  is distinct from hsr.quantity;
	
	
-- add positions that are in hsr for the first time and do not exist in positions
insert into positions (
	security_id,
	account_id,
	quantity
)
select hsr.security_id, hsr.account_id, hsr.quantity
from holdings_staging_resolved hsr
	left join positions p on hsr.account_id = p.account_id 
		and hsr.security_id = p.security_id
where p.position_id is null;

-- remove positions that no longer exist in hsr but do exist in positions
delete from positions p
where not exists (
	select 1 
	from holdings_staging_resolved hsr
	where p.account_id = hsr.account_id
		and p.security_id = hsr.security_id)


 




