delimiter $$
create procedure AddSubscriberIfNotExists(IN subName VARCHAR(100))
begin
	declare count int;
    declare sub_id int;
    
    select count(*) into count
    from Subscribers
    where SubscriberName=subName;
    
    if count=0 then
		select max(SubscriberID) into sub_id
        from Subscribers;
        insert into Subscribers(SubscriberID, SubscriberName, SubscriptionDate)
        values(sub_id+1, subName, null);
	end if;
end $$
delimiter ;