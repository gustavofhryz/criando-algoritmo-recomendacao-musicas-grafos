# Criando um Algoritmo de Recomendação de Músicas com Base em Grafos

## Contexto
Sistema de recomendação colaborativa de músicas. Usuários que ouviram as mesmas músicas tendem a gostar de outras parecidas, e o grafo deixa essas conexões explícitas.

## Por que grafos?
Os dados são relacionamentos (usuário ouviu música, música é de um artista, música pertence a um gênero). Consultas como "quem ouviu o que eu ouvi e também ouviu tal música" são naturais em Cypher e custosas em tabelas relacionais com muitos joins.

## Modelo do grafo
![Modelo do grafo](docs/modelo-grafo.png)

- Nós: `User`, `Song`, `Artist`, `Genre`
- Relacionamentos: `(User)-[:LISTENED {plays}]->(Song)`, `(Song)-[:BY]->(Artist)`, `(Song)-[:HAS_GENRE]->(Genre)`

## Dados
Dados fictícios, em `data/`:
- `artists.csv`, `genres.csv`, `users.csv`, `songs.csv`, `listens.csv`

## Como executar
1. Crie uma instância gratuita no Neo4j Aura e guarde a senha.
2. Abra o editor de Query e execute os blocos de `scripts/carga.cypher`, na ordem: artistas, gêneros, usuários, músicas e escutas.
3. Confira a carga:
   ```cypher
   MATCH (n) RETURN labels(n) AS tipo, count(*) AS total;
   ```
4. Rode a recomendação para o usuário `u1`:
   ```cypher
   MATCH (u:User {id: 'u1'})-[:LISTENED]->(:Song)<-[:LISTENED]-(outro:User)-[:LISTENED]->(rec:Song)
   WHERE NOT (u)-[:LISTENED]->(rec)
   RETURN rec.title AS recomendacao, count(*) AS score
   ORDER BY score DESC;
   ```

Evidências em `docs/`.

## Problemas encontrados (troubleshooting)
- **Labels ausentes no Arrows:** o caption não cria label. Foi preciso preencher o campo *Labels* de cada nó, senão as consultas não encontravam nada.
- **`LOAD CSV` no Aura:** o Aura não lê arquivos locais, então os CSVs foram lidos pela URL `raw.githubusercontent.com`.
- **Contagem divergente:** o `songs.csv` no GitHub estava desatualizado e a carga trouxe 5 músicas em vez de 6. Corrigi o arquivo e recarreguei.
- **Dados misturados:** uma carga de teste com artistas diferentes deixou nós antigos no banco. Resolvido com `MATCH (n) DETACH DELETE n;` antes da recarga.

## Autor
Gustavo Policarpo (gustavofhryz)
