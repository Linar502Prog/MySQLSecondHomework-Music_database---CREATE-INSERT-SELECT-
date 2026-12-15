--ЗАДАНИЕ1
--Добавление исполнителей
insert into Исполнители(NickName)
values('Егор Крид');

insert into Исполнители(NickName)
values('Макс Корж');

insert into Исполнители(NickName)
values('Villian');

insert into Исполнители(NickName)
values('Кино');

insert into Исполнители(NickName)
values('Ваня Дмитриенко');

insert into Исполнители(NickName)
values('Toxi$');

insert into Исполнители(NickName)
values('MORGENSTERN');
--Добавление жанров
insert into Музыкальные_жанры(JanrName)
values('Хип-хоп');

insert into Музыкальные_жанры(JanrName)
values('Рэп');

insert into Музыкальные_жанры(JanrName)
values('Рок');

insert into Музыкальные_жанры(JanrName)
values('Поп');

--Добавление альбомов
insert into Альбомы(Album_Name,Album_year)
values('Меньше чем три', 2024);

insert into Альбомы(Album_Name,Album_year)
values('Красивое Зло', 2026);

insert into Альбомы(Album_Name,Album_year)
values('Жить в кайф', 2013);

insert into Альбомы(Album_Name,Album_year)
values('Звезда по имени Солнце', 1989);

insert into Альбомы(Album_Name,Album_year)
values('Последний герой', 1989);

insert into Альбомы(Album_Name,Album_year)
values('эмоции-последствия', 2025);

insert into Альбомы(Album_Name,Album_year)
values('MYLOVE', 2026);

insert into Альбомы(Album_Name,Album_year)
values('ЛЕГЕНДАРНАЯ ПЫЛЬ', 2020);

select * from Альбомы;
--Треки
insert into Треки(Track_Name,Track_Time,Track_Album)
values('Чувство Собственной Важности', 102, 2);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('Общество Мертвых Поэтов', 127, 2);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('Malo', 135, 1);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('Одиноко', 138, 1);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('Жить в кайф', 174, 3);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('Перемен', 293, 5);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('Звезда по имени Солнце', 226, 4);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('Без обид', 127, 6);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('MYLOVE', 154, 7);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('Я ПЫЛЬ', 108, 8);

insert into Треки(Track_Name,Track_Time,Track_Album)
values('ОНА-ОНО', 98, 8);

--Сборники
insert into Сборник(Collection_Name,Collection_years)
values('Мой 2019',2019);

insert into Сборник(Collection_Name,Collection_years)
values('Русский рок',2000);

insert into Сборник(Collection_Name,Collection_years)
values('Искра года',2026);

insert into Сборник(Collection_Name,Collection_years)
values('Дискотека',2026);

--Жанры исполнителей
insert into Жанры_исполнителей(music_janr_id,singers_id)
values(1,1);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(4,1);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(4,2);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(2,2);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(2,3);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(1,3);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(3,4);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(1,5);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(4,5);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(1,6);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(2,6);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(4,6);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(2,7);

insert into Жанры_исполнителей(music_janr_id,singers_id)
values(1,7);
--Альбомы_исполнителей
insert into Альбомы_исполнителей(singers_id, Album_id)
values(1,1);

insert into Альбомы_исполнителей(singers_id, Album_id)
values(2,3);

insert into Альбомы_исполнителей(singers_id, Album_id)
values(3,2);

insert into Альбомы_исполнителей(singers_id, Album_id)
values(4,4);

insert into Альбомы_исполнителей(singers_id, Album_id)
values(4,5);

insert into Альбомы_исполнителей(singers_id, Album_id)
values(5,6);

insert into Альбомы_исполнителей(singers_id, Album_id)
values(6,7);

insert into Альбомы_исполнителей(singers_id, Album_id)
values(7,8);

--Треки_из_сборников
insert into Треки_из_сборников(Track_id, collection_id)
values(5,1);

insert into Треки_из_сборников(Track_id, collection_id)
values(6,1);

insert into Треки_из_сборников(Track_id, collection_id)
values(7,1);

insert into Треки_из_сборников(Track_id, collection_id)
values(6,2);

insert into Треки_из_сборников(Track_id, collection_id)
values(7,2);

insert into Треки_из_сборников(Track_id, collection_id)
values(1,3);

insert into Треки_из_сборников(Track_id, collection_id)
values(2,3);

insert into Треки_из_сборников(Track_id, collection_id)
values(3,4);

insert into Треки_из_сборников(Track_id, collection_id)
values(9,4);

insert into Треки_из_сборников(Track_id, collection_id)
values(8,4);

insert into Треки_из_сборников(Track_id, collection_id)
values(5,4);

insert into Треки_из_сборников(Track_id, collection_id)
values(6,4);

insert into Треки_из_сборников(Track_id, collection_id)
values(11,4);

insert into Треки_из_сборников(Track_id, collection_id)
values(12,4);
