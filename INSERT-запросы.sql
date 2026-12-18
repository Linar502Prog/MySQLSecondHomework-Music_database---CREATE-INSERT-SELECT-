--ЗАДАНИЕ1
--Добавление исполнителей
INSERT INTO performers(nickname)
VALUES('Егор Крид');

INSERT INTO performers(nickname)
VALUES('Макс Корж');

INSERT INTO performers(nickname)
VALUES('Villian');

INSERT INTO performers(nickname)
VALUES('Кино');

INSERT INTO performers(nickname)
VALUES('Ваня Дмитриенко');

INSERT INTO performers(nickname)
VALUES('Toxi$');

INSERT INTO performers(nickname)
VALUES('MORGENSTERN');
--Добавление жанров
INSERT INTO music_genres(genre_name)
VALUES('Хип-хоп');

INSERT INTO music_genres(genre_name)
VALUES('Рэп');

INSERT INTO music_genres(genre_name)
VALUES('Рок');

INSERT INTO music_genres(genre_name)
VALUES('Поп');

--Добавление альбомов
INSERT INTO albums(album_name,album_year)
VALUES('Меньше чем три', 2024);

INSERT INTO albums(album_name,album_year)
VALUES('Красивое Зло', 2026);

INSERT INTO albums(album_name,album_year)
VALUES('Жить в кайф', 2013);

INSERT INTO albums(album_name,album_year)
VALUES('Звезда по имени Солнце', 1989);

INSERT INTO albums(album_name,album_year)
VALUES('Последний герой', 1989);

INSERT INTO albums(album_name,album_year)
VALUES('эмоции-последствия', 2025);

INSERT INTO albums(album_name,album_year)
VALUES('MYLOVE', 2026);

INSERT INTO albums(album_name,album_year)
VALUES('ЛЕГЕНДАРНАЯ ПЫЛЬ', 2020);

SELECT * FROM albums;
--tracks
INSERT INTO tracks(track_name,track_time,track_album)
VALUES('Чувство Собственной Важности', 102, 2);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('Общество Мертвых Поэтов', 127, 2);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('Malo', 135, 1);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('Одиноко', 138, 1);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('Жить в кайф', 174, 3);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('Перемен', 293, 5);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('Звезда по имени Солнце', 226, 4);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('Без обид', 127, 6);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('MYLOVE', 154, 7);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('Я ПЫЛЬ', 108, 8);

INSERT INTO tracks(track_name,track_time,track_album)
VALUES('ОНА-ОНО', 98, 8);

--collectionи
INSERT INTO collections(collection_name,collection_year)
VALUES('Мой 2019',2019);

INSERT INTO collections(collection_name,collection_year)
VALUES('Русский рок',2000);

INSERT INTO collections(collection_name,collection_year)
VALUES('Искра года',2026);

INSERT INTO collections(collection_name,collection_year)
VALUES('Дискотека',2026);

--Жанры исполнителей
INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(1,1);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(4,1);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(4,2);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(2,2);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(2,3);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(1,3);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(3,4);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(1,5);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(4,5);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(1,6);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(2,6);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(4,6);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(2,7);

INSERT INTO performer_genres(music_genre_id,performer_id)
VALUES(1,7);
--performer_albums
INSERT INTO performer_albums(performer_id, album_id)
VALUES(1,1);

INSERT INTO performer_albums(performer_id, album_id)
VALUES(2,3);

INSERT INTO performer_albums(performer_id, album_id)
VALUES(3,2);

INSERT INTO performer_albums(performer_id, album_id)
VALUES(4,4);

INSERT INTO performer_albums(performer_id, album_id)
VALUES(4,5);

INSERT INTO performer_albums(performer_id, album_id)
VALUES(5,6);

INSERT INTO performer_albums(performer_id, album_id)
VALUES(6,7);

INSERT INTO performer_albums(performer_id, album_id)
VALUES(7,8);

--tracks_from_collection
INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(5,1);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(6,1);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(7,1);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(6,2);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(7,2);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(1,3);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(2,3);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(3,4);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(9,4);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(8,4);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(5,4);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(6,4);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(11,4);

INSERT INTO tracks_from_collection(track_id, collection_id)
VALUES(12,4);
