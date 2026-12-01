// 1. Artistas
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/gustavofhryz/criando-algoritmo-recomendacao-musicas-grafos/main/data/artists.csv' AS row
MERGE (a:Artist {id: row.id})
SET a.name = row.name;

// 2. Gêneros
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/gustavofhryz/criando-algoritmo-recomendacao-musicas-grafos/main/data/genres.csv' AS row
MERGE (g:Genre {id: row.id})
SET g.name = row.name;

// 3. Usuários
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/gustavofhryz/criando-algoritmo-recomendacao-musicas-grafos/main/data/users.csv' AS row
MERGE (u:User {id: row.id})
SET u.name = row.name;

// 4. Músicas e relacionamentos BY e HAS_GENRE
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/gustavofhryz/criando-algoritmo-recomendacao-musicas-grafos/main/data/songs.csv' AS row
MERGE (s:Song {id: row.id})
SET s.title = row.title, s.duration = toInteger(row.duration)
WITH s, row
MATCH (a:Artist {id: row.artist_id})
MERGE (s)-[:BY]->(a)
WITH s, row
MATCH (g:Genre {id: row.genre_id})
MERGE (s)-[:HAS_GENRE]->(g);

// 5. Relacionamento LISTENED
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/gustavofhryz/criando-algoritmo-recomendacao-musicas-grafos/main/data/listens.csv' AS row
MATCH (u:User {id: row.user_id}), (s:Song {id: row.song_id})
MERGE (u)-[l:LISTENED]->(s)
SET l.plays = toInteger(row.plays);
