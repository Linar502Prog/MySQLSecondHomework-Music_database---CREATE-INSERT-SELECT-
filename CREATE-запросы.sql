create table if not exists Музыкальные_жанры(
	music_janr_id serial primary key,
	JanrName varchar(40) not null
);

create table if not exists Исполнители(
	singers_id serial primary key,
	NickName varchar(50) not null
);

create table if not exists Жанры_исполнителей(
	music_janr_id integer references Музыкальные_жанры(music_janr_id),
	singers_id integer references Исполнители(singers_id),
	constraint pk primary key (music_janr_id,singers_id)
);

create table if not exists Альбомы(
	Album_id serial primary key,
	Album_Name varchar(50) not null,
	Album_year integer not null
);


create table if not exists Альбомы_исполнителей(
	singers_id integer references Исполнители(singers_id),
	Album_id integer references Альбомы(Album_id),
	constraint pk1 primary key(singers_id, Album_id)
);

create table if not exists Треки(
	Track_id serial primary key,
	Track_Name varchar(50) not null,
	Track_Time integer not null,
	Track_Album integer not null references Альбомы(Album_id)
);

create table if not exists Сборник(
	collection_id serial primary key,
	Collection_Name varchar(50) not null,
	Collection_years integer not null
);

create table if not exists Треки_из_сборников(
	Track_id integer references Треки(Track_id),
	collection_id integer references Сборник(collection_id),
	constraint pk2 primary key (Track_id,collection_id)
);