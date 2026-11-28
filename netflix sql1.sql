select*from netflix;
1).How many total records are present in the Netflix dataset?
select count(*) from netflix;
2).How many movies and TV shows are present?
//select count(*) from netflix
where type like 'Movie';
//select count(*) from netflix
where type like 'Show';
//select type,count(*) from netflix
group by type;
3).What are unique title available in dataset?
select Distinct(title) from netflix;
4).What are the 10 oldest titles available on Netflix?
select title,release_year from netflix
order by release_year asc
limit 10;
5).Find all movies release after 2020?
select* from netflix
where release_year>2020 and type like 'Movie';
6).Find all titles having an imdb score greater than 8;
select title,imdb_score from netflix
where imdb_score>8;
7).Find all show release before 2010?
select* from netflix
where type like 'Show' and  release_year<2010;
8).What are the top 10 titles with the highest imdb scores?
select title,imdb_score,dense_rank() over(order by imdb_score desc) from netflix
limit 10;
9).How many title are release each year,separated by content type?
select release_year ,type,count(*) as total  from netflix
group by release_year,type
order by release_year asc;
10).Which year had the highest number of title release?
select release_year,count(title) as total_title from netflix
group by release_year
order by count(title) desc
limit 1;
11).What is the avg imdb scores of movies and show separetely?
select type,avg(imdb_score) from netflix
group by type;
12).Which release year had more than 100 title?
Select release_year, count(title) as total from netflix
group by release_year 
having count(title)>100;
13).What are the minimum,maximum and average imdb score?
select max(imdb_score) as max_imdb_score,min(imdb_score) as min_imdb_score,avg(imdb_score) as avg_imdb_score
from netflix;
14).What is the average runtime of movies?
select avg(runtime) from netflix
where type like 'Movie';
15).How many titles have imdb score greater than 7?
select title,imdb_score from netflix
where imdb_score>7
16).Which content type has the highest average imdb score?
select type,avg(imdb_score) from netflix
group by type
order by avg(imdb_score) desc
limit 1;
17).Rank the top 10 movies based on imdb scores?
select title,type ,imdb_score, dense_rank() over (order by imdb_score desc) from netflix
where type like 'Movie'
limit 10;
18).Find the top 5 highest rated titles for each content type?
select*from (select title,type,imdb_score,row_number() over(partition by type order  by imdb_score desc)as rank from netflix) as ranking
where rank<=5;
19).Find titles whose imdb score are higher than overall average imdb score?
select title ,imdb_score from netflix
where imdb_score >(select avg(imdb_score) from netflix) ;

20).Calculate the percentage of movies and tv shows in the dataset?



21).Which release year has the highest average imdb score ?
select release_year,avg(imdb_score) from netflix
group by release_year
order by avg(imdb_score) desc
limit 1;
22).Calcuate 2nd max imdb_score?
select max(imdb_score) from netflix where imdb_score<(select max(imdb_score) from netflix );

23).Categories titles based on imdb scores:
  *High:8 or above
  *Medium:6 to below 8
  *Low:Below 6
 select title, imdb_score,
 case when imdb_score >=8 then 'High'
 when imdb_score>=6 and imdb_score<8 then 'Medium'
 when imdb_score<6 then 'Low'
 end from netflix;
 24).Find the top 5 release year based on average imdb scores?
 select release_year,avg(imdb_score) from netflix
 group by release_year
 order by avg(imdb_score) desc
 limit 5;
 25).Compare the average imdb score and average runtime of movies and tv show?
 select type,avg(imdb_score) as imdb_avg,avg(runtime) as runtime_avg from netflix
 group by type;