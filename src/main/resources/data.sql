-- Datos de ejemplo para poder probar POST /songs y PATCH /albums/{id}/add-song/{song_id}
-- sin tener que crear primero géneros, artistas o álbumes a mano.
-- Se recargan en cada arranque porque spring.jpa.hibernate.ddl-auto=create-drop
-- recrea el schema desde cero (ver README, sección "Cómo ejecutar el proyecto").
--
-- Los IDs se fijan en el rango 901-999 para no chocar con los IDs
-- autogenerados por Hibernate (basados en secuencias que empiezan en 1).

INSERT INTO genre (id, name, description) VALUES
    (901, 'Rock', 'Género surgido en los años 50, caracterizado por guitarras eléctricas y batería'),
    (902, 'Jazz', 'Género nacido en comunidades afroamericanas, con fuerte presencia de improvisación'),
    (903, 'Pop', 'Música popular orientada a un público masivo, con estructuras melódicas simples');

INSERT INTO artist (id, name, bio, birth_date) VALUES
    (901, 'Freddie Mercury', 'Vocalista y compositor principal de la banda Queen', '1946-09-05'),
    (902, 'Ella Fitzgerald', 'Cantante estadounidense conocida como la "Primera Dama de la Canción"', '1917-04-25');

INSERT INTO album (id, title, release_date, label) VALUES
    (901, 'A Night at the Opera', '1975-11-21', 'EMI');
