delimiter $$
create procedure GetWatchHistoryBySubscriber(in sub_id int)
begin
    select Title, WatchTime 
    from WatchHistory as wh join Shows as s
    on wh.ShowID=s.ShowID
    where SubscriberID=sub_id;
end $$
delimiter ;



delimiter $$
create procedure SendWatchTimeReport()
begin
    declare sub_id int;
    declare count int;
    declare done int default false;

    declare cur cursor for
    select SubscriberID from Subscribers;

    declare continue handler for not found set done=true;

    open cur;

    read_loop: loop
        fetch cur into sub_id;
        
        if done then
            leave read_loop;
        end if;
        
        select count(*) into count 
        from WatchHistory
        where SubscriberID=sub_id;
        
        if count >0 then
            call GetWatchHistoryBySubscriber(sub_id);
        end if;
        
    end loop;

    close cur;
end $$
delimiter ;