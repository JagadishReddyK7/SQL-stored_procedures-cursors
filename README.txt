Lab Activity 2 -- SQL (stored procedures and cursors)

Before running the sql scripts,
1. Create a database
    create database database_name;
    use database_name;
2. Create the required tables and insert data

                        CREATE TABLE Shows ( 
                            ShowID INT PRIMARY KEY, 
                            Title VARCHAR(100), 
                            Genre VARCHAR(50), 
                            ReleaseYear INT 
                        ); 
                        
                        CREATE TABLE Subscribers ( 
                            SubscriberID INT PRIMARY KEY, 
                            SubscriberName VARCHAR(100), 
                            SubscriptionDate DATE 
                        ); 
                        
                        CREATE TABLE WatchHistory ( 
                            HistoryID INT PRIMARY KEY, 
                            ShowID INT, 
                            SubscriberID INT, 
                            WatchTime INT, -- Duration in minutes 
                            FOREIGN KEY (ShowID) REFERENCES Shows(ShowID), 
                            FOREIGN KEY (SubscriberID) REFERENCES 
                        Subscribers(SubscriberID) 
                        ); 
                        -- Insert Sample Data 
                        INSERT INTO Shows (ShowID, Title, Genre, ReleaseYear) VALUES 
                        (1, 'Stranger Things', 'Sci-Fi', 2016), 
                        (2, 'The Crown', 'Drama', 2016), 
                        (3, 'The Witcher', 'Fantasy', 2019); 
                        
                        INSERT INTO Subscribers (SubscriberID, SubscriberName, 
                        SubscriptionDate) VALUES 
                        (1, 'Emily Clark', '2023-01-10'), 
                        (2, 'Chris Adams', '2023-02-15'), 
                        (3, 'Jordan Smith', '2023-03-05'); 
                        INSERT INTO WatchHistory (HistoryID, SubscriberID, ShowID, 
                        WatchTime) VALUES 
                        (1, 1, 1, 100), 
                        (2, 1, 2, 10), 
                        (3, 2, 1, 20), 
                        (4, 2, 2, 40), 
                        (5, 2, 3, 10), 
                        (6, 3, 2, 10), 
                        (7, 3, 1, 10);

Q1. ListAllSubscribers()
    This procedure iterates through all subscribers in the Subscribers table using a cursor and lists their names. 
    It temporarily stores the names in a table and then displays them before dropping the temporary table.

    filename: q1.sql
    steps to execute: This file contains the stored procedure ListAllSubscribers().
                       1. execute q1.sql
                       2. call ListAllSubscribers();



Q2. GetWatchHistoryBySubscriber()
    This procedure retrieves the complete watch history for a single subscriber, identified by their ID. 
    It returns the titles of the shows they have watched and the corresponding watch time.

    filename: q2.sql
    steps to execute: This file contains the stored procedure GetWatchHistoryBySubscriber().
                       1. execute q2.sql
                       2. call GetWatchHistoryBySubscriber(sub_id);



Q3. AddSubscriberIfNotExists()
    This procedure adds a new subscriber to the Subscribers table. 
    It first checks if a subscriber with the given name already exists to prevent duplicates.

    filename: q3.sql
    steps to execute: This file contains the stored procedure AddSubscriberIfNotExists().
                       1. execute q3.sql
                       2. call AddSubscriberIfNotExists(newSubScriberName);



Q4. SendWatchTimeReport() but only if they have watched something
    This procedure generates a watch time report for all subscribers who have a watch history. 
    It iterates through all subscribers and calls the GetWatchHistoryBySubscriber() procedure only for those who have watched at least one show.

    filename: q4.sql
    steps to execute: This file contains two stored procedures GetWatchHistoryBySubscriber() and SendWatchTimeReport()
                        1. execute q4.sql
                        2. call SendWatchTimeReport();


Q5. SendWatchTimeReport2()
    This procedure is similar to SendWatchTimeReport() but it generates a watch history for every subscriber, regardless of whether they have watched anything. 
    It uses a cursor to loop through each subscriber and calls GetWatchHistoryBySubscriber() for each one.

    filename: q5.sql
    steps to execute: This file contains two stored procedures GetWatchHistoryBySubscriber() and SendWatchTimeReport2()
                        1. execute q5.sql
                        2. call SendWatchTimeReport2();
