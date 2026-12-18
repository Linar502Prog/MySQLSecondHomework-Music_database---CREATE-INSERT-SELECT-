CREATE TABLE IF NOT EXISTS music_genres(
	music_genre_id serial PRIMARY KEY,
	genre_name varchar(40) NOT NULL
);

CREATE TABLE IF NOT EXISTS performers(
	performer_id serial PRIMARY KEY,
	nickname varchar(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS performer_genres(
	music_genre_id integer REFERENCES music_genres(music_genre_id),
	performer_id integer REFERENCES performers(performer_id),
	CONSTRAINT pk PRIMARY KEY (music_genre_id,performer_id)
);

CREATE TABLE IF NOT EXISTS albums(
	album_id serial PRIMARY KEY,
	album_name varchar(50) NOT NULL,
	album_year integer NOT NULL
);


CREATE TABLE IF NOT EXISTS performer_albums(
	performer_id integer REFERENCES performers(performer_id),
	album_id integer REFERENCES albums(album_id),
	CONSTRAINT pk1 PRIMARY KEY(performer_id, album_id)
);

CREATE TABLE IF NOT EXISTS tracks(
	track_id serial PRIMARY KEY,
	track_name varchar(50) NOT NULL,
	track_time integer NOT NULL,
	track_album integer NOT NULL REFERENCES albums(album_id)
);

CREATE TABLE IF NOT EXISTS collections(
	collection_id serial PRIMARY KEY,
	collection_name varchar(50) NOT NULL,
	collection_year integer NOT NULL
);

CREATE TABLE IF NOT EXISTS tracks_from_collection(
	track_id integer REFERENCES tracks(track_id),
	collection_id integer REFERENCES collections(collection_id),
	CONSTRAINT pk2 PRIMARY KEY (track_id,collection_id)
);
