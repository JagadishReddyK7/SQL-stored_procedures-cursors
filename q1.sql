delimiter $$
create procedure ListAllSubscribers()
begin
    declare done int default false;
    declare sub_name varchar(255);

    declare curr_sub cursor for
    select SubscriberName from Subscribers;

    declare continue handler for not found set done=true;
    
    create table sub_names(name varchar(255));

    open curr_sub;

    read_loop: loop
        fetch curr_sub into sub_name;

        if done then
            leave read_loop;
        end if;

        insert into sub_names(name) values (sub_name);

    end loop;

    select name from sub_names;

    drop table sub_names;

    close curr_sub;

end $$
delimiter ;