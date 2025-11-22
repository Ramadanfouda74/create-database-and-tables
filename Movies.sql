create database Movies
use Movies
create table Movie(
mov_id int primary key,
mov_title char(50),
mov_year int,
mov_time int,
mon_lang char(50),
mov_dt_rel date,
mov_rel_country char(50)
)
create table genres(
gen_id int primary key,
gen_title char(20)
)
create table Movie_genres(
mov_id int references Movie(mov_id),
gen_id int references genres(gen_id)
)
create table actors(
act_id int primary key,
act_fname char(20),
act_lname char(20),
act_gender char(1)
)
create table movie_cast(
act_id int references actors(act_id),
mov_id int references Movie(mov_id),
role char(30)
)
create table director(
dir_id int primary key,
dir_fname char(20),
dir_lname char(20)
)
create table movie_direction(
dir_id int references director(dir_id),
mov_id int references Movie(mov_id)
)
create table reviewer(
rev_id int primary key,
rev_name char(30)
)
create table rating(
mov_id int references Movie(mov_id),
rev_id int references reviewer(rev_id)
)
