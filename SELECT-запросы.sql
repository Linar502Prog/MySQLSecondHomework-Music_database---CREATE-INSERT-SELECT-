--ЗАДАНИЕ2
--1
select Track_Name,Track_Time from Треки
order by Track_Time desc limit 1;

--2
select Track_Name from Треки
where Track_Time>=3.5*60;

--3
select Collection_Name from Сборник
where Collection_years>=2018 and Collection_years<=2020;

--4
select NickName from Исполнители
where NickName not like '% %';

--5
select Track_Name from Треки
where Track_Name ilike '%my%';

--ЗАДАНИЕ3
--1
select count(singers_id) from Жанры_исполнителей
where music_janr_id = 1;

select count(singers_id) from Жанры_исполнителей
where music_janr_id = 2;

select count(singers_id) from Жанры_исполнителей
where music_janr_id = 3;

select count(singers_id) from Жанры_исполнителей
where music_janr_id = 4;

--2
select count(Track_Name) from Треки, Альбомы
where Track_Album = Album_id and (Album_year= 2019 or Album_year=2020);

--3
select Track_Album, avg(Track_Time) from Треки
group by Track_Album
order by Track_Album;

--4
select NickName from Исполнители
where singers_id not in (
select singers_id from Альбомы_исполнителей, Альбомы
where Album_year = 2020 and Альбомы_исполнителей.Album_id = Альбомы.Album_id
);

--5
select Collection_Name from Сборник
where collection_id in (
select collection_id from Треки_из_сборников, Треки
where Треки_из_сборников.Track_id = Треки.Track_id and Track_Album in (
select Альбомы_исполнителей.Album_id from Альбомы, Альбомы_исполнителей
where Альбомы.Album_id = Альбомы_исполнителей.Album_id and singers_id in (
select singers_id from Исполнители
where NickName = 'Кино'
)
)
);

--Задание4*
--1
select Album_Name from Альбомы
where Album_id in (
select Album_id from Альбомы_исполнителей
where singers_id in (
select singers_id from Жанры_исполнителей
group by singers_id
having count(music_janr_id) > 1
)
);

--2
select Track_Name from Треки
where Track_id not in (
select Track_id from Треки_из_сборников
);

--3
select NickName from Исполнители
where singers_id in(
select singers_id from Альбомы_исполнителей
where Album_id in (
select Track_Album from Треки
where Track_Time in (
select min(Track_Time) from Треки
)
)
);

--4
select Album_Name from Альбомы
where Album_id in (
select Track_Album from Треки
group by Track_Album
having count(Track_id) = (select min(cur_co) from
(select count(Track_Album) as cur_co from Треки
group by Track_Album
))
);