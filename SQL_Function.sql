-- Function --
-- code reusable
-- string functions
-- scaler functions...multi-row functions

-- ese function jo hr ek row ke upr apply hoga ...hr line ke liye result dega

select first_name, lower(first_name) from actor;

-- for nested function 
select first_name, lower(first_name), upper(lower(first_name)) from actor;

-- length function.....that count...total character kitne h
select first_name, lower(first_name), upper(lower(first_name)), length(first_name) from actor;






