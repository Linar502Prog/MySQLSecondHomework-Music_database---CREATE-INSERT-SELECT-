--ЗАДАНИЕ2
--1
SELECT track_name,track_time FROM tracks
ORDER BY track_time DESC LIMIT 1;

--2
SELECT track_name FROM tracks
WHERE track_time>=3.5*60;

--3
SELECT collection_name FROM collections
WHERE collection_year>=2018 AND collection_year<=2020;

--4
SELECT nickname FROM performers
WHERE nickname NOT LIKE '% %';

--5
SELECT track_name FROM tracks
WHERE track_name ILIKE '%my%';

--ЗАДАНИЕ3
--1
SELECT count(performer_id) FROM performer_genres
WHERE music_genre_id = 1;

SELECT count(performer_id) FROM performer_genres
WHERE music_genre_id = 2;

SELECT count(performer_id) FROM performer_genres
WHERE music_genre_id = 3;

SELECT count(performer_id) FROM performer_genres
WHERE music_genre_id = 4;

--2
SELECT count(track_name) FROM tracks, albums
WHERE track_album = album_id AND (album_year= 2019 OR album_year=2020);

--3
SELECT track_album, avg(track_time) FROM tracks
GROUP BY track_album
ORDER BY track_album;

--4
SELECT nickname FROM performers
WHERE performer_id NOT IN (
SELECT performer_id FROM performer_albums, albums
WHERE album_year = 2020 AND performer_albums.album_id = albums.album_id
);

--5
SELECT collection_name FROM collections
WHERE collection_id IN (
SELECT collection_id FROM tracks_from_collection, tracks
WHERE tracks_from_collection.track_id = tracks.track_id AND track_album IN (
SELECT performer_albums.album_id FROM albums, performer_albums
WHERE albums.album_id = performer_albums.album_id AND performer_id IN (
SELECT performer_id FROM performers
WHERE nickname = 'Кино'
)
)
);

--Задание4*
--1
SELECT album_name FROM albums
WHERE album_id IN (
SELECT album_id FROM performer_albums
WHERE performer_id IN (
SELECT performer_id FROM performer_genres
GROUP BY performer_id
HAVING count(music_genre_id) > 1
)
);

--2
SELECT track_name FROM tracks
WHERE track_id NOT IN (
SELECT track_id FROM tracks_from_collection
);

--3
SELECT nickname FROM performers
WHERE performer_id IN(
SELECT performer_id FROM performer_albums
WHERE album_id IN (
SELECT track_album FROM tracks
WHERE track_time IN (
SELECT min(track_time) FROM tracks
)
)
);

--4
SELECT album_name FROM albums
WHERE album_id IN (
SELECT track_album FROM tracks
GROUP BY track_album
HAVING count(track_id) = (SELECT min(cur_co) FROM
(SELECT count(track_album) AS cur_co FROM tracks
GROUP BY track_album
))
);
