delimiter $$
create procedure GetWatchHistoryBySubscriber(in sub_id int)
begin
    select Title, WatchTime 
    from WatchHistory as wh join Shows as s
    on wh.ShowID=s.ShowID
    where SubscriberID=sub_id;
end $$
delimiter ;