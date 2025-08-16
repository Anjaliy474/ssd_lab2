CS6.302: Software System Development
Roll No: 2025204015
Lab 2: SQL Stored Procedure and Cursors

-----------

Instructions for execution:

1.  Open MySQL Workbench and connect to your local database instance.
2.  Use the provided SQL table creation and insertion statements from the lab activity to set up the 'Shows', 'Subscribers', and 'WatchHistory' tables.
3.  Execute each SQL script in the following order to create the stored procedures:
      1. q1.sql: Contains the ListAllSubscribers() stored procedure. This procedure uses a cursor to iterate through all subscribers and prints their names.
      2. q2.sql: Contains the GetWatchHistoryBySubscriber(IN sub_id INT) stored procedure that returns all shows watched by the subscriber along with watch time.
      3. q3.sql: Contains the AddSubscriberIfNotExists(IN subName VARCHAR(100)) stored procedure. [cite_start]This procedure adds a new subscriber into the Subscribers table, checking if the subscriber name already exists.
      4. q4.sql: Contains the SendWatchTimeReport() procedure. [cite_start]This procedure internally calls GetWatchHistoryBySubscriber() for all subscribers, but only if they have watched something.
      5. q5.sql: Contains a procedure with a cursor. [cite_start]This procedure loops through each subscriber and for each subscriber GetWatchHistoryBySubscriber() to print their watch history.
4.  After executing the scripts, you can test the stored procedures by calling them from the MySQL Workbench query editor.
5.  All procedures are designed to work with the sample data provided in the lab activity.

GitHub Repository: 

https://github.com/Anjaliy474/ssd_lab2
