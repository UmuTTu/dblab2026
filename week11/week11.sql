	SELECT * FROM denormalized;
    
    LOAD DATA
    infile "/var/lib/mysql-files/denormalized.csv"
    into table denormalized
    columns terminated by ';';
    
    show variables like "secure_file_priv";
    
    SELECT distinct movie_id, title,ranking,rating , budget, year, votes,duration,oscars
    FROM denormalized;
    
    
insert into movies
SELECT distinct movie_id, title,ranking,rating, year, votes,duration,oscars,budget
FROM denormalized;
    
    select * from movies;

#09:58:04	insert into movies     SELECT distinct movie_id, title,ranking,rating , budget, year, votes,duration,oscars     FROM denormalized	Error Code: 1264. Out of range value for column 'year' at row 1	0.0018 sec

    