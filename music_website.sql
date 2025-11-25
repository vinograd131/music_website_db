CREATE TABLE IF NOT EXISTS Genres(
	id SERIAL PRIMARY KEY,
	name VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS Performers(
	id SERIAL PRIMARY KEY,
	name VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS Albums(
	id SERIAL PRIMARY KEY,
	name VARCHAR(60) NOT NULL,
	release_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS Tracks(
	id SERIAL PRIMARY KEY,
	name VARCHAR(60) NOT NULL,
	release_date DATE NOT NULL,
	album_id INTEGER NOT NULL REFERENCES Albums(id)	
);

CREATE TABLE IF NOT EXISTS Collections(
	id SERIAL PRIMARY KEY,
	name VARCHAR(60) NOT NULL,
	release_date DATE NOT NULL	
);

CREATE TABLE IF NOT EXISTS CollectionsTracks(
	collection_id INTEGER REFERENCES Collections(id),
	track_id INTEGER REFERENCES Tracks(id),
	CONSTRAINT pk_ct PRIMARY KEY (collection_id, track_id)
);

CREATE TABLE IF NOT EXISTS GenresPerformers(
	genre_id INTEGER REFERENCES Genres(id),
	performer_id INTEGER REFERENCES Performers(id),
	CONSTRAINT pk_gp PRIMARY KEY (genre_id, performer_id)
);

CREATE TABLE IF NOT EXISTS AlbumsPerformers(
	album_id INTEGER REFERENCES Albums(id),
	performer_id INTEGER REFERENCES Performers(id),
	CONSTRAINT pk_ap PRIMARY KEY (album_id, performer_id)
);