
CREATE CONSTRAINT IF NOT EXISTS FOR (u:User) REQUIRE u.Email IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (m:Movie) REQUIRE m.NomeFilme IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (s:Series) REQUIRE s.NomeSerie IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (g:Genre) REQUIRE g.NomeGenero IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (a:Actor) REQUIRE a.Nome IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (d:Director) REQUIRE d.Nome IS UNIQUE;

UNWIND [
  {u: "Ana Silva", e: "ana@email.com", m: "Interestelar", s: "Black Mirror", g: "Ficção Científica", a: "Matthew McConaughey", d: "Christopher Nolan"},
  {u: "Bruno Costa", e: "bruno@email.com", m: "O Poderoso Chefão", s: "The Sopranos", g: "Drama Policial", a: "Al Pacino", d: "Francis Ford Coppola"},
  {u: "Carla Dias", e: "carla@email.com", m: "Mad Max: Estrada da Fúria", s: "The Boys", g: "Ação", a: "Charlize Theron", d: "George Miller"},
  {u: "Daniel Lima", e: "daniel@email.com", m: "O Exorcista", s: "Missa da Meia-Noite", g: "Terror", a: "Ellen Burstyn", d: "William Friedkin"},
  {u: "Elena Souza", e: "elena@email.com", m: "Se Beber, Não Case", s: "Ted Lasso", g: "Comédia", a: "Bradley Cooper", d: "Todd Phillips"},
  {u: "Fabio Melo", e: "fabio@email.com", m: "Seven", s: "Mindhunter", g: "Suspense", a: "Brad Pitt", d: "David Fincher"},
  {u: "Gisele Rosa", e: "gisele@email.com", m: "Indiana Jones", s: "The Mandalorian", g: "Aventura", a: "Harrison Ford", d: "Steven Spielberg"},
  {u: "Hugo Neto", e: "hugo@email.com", m: "O Senhor dos Anéis", s: "House of the Dragon", g: "Fantasia", a: "Ian McKellen", d: "Peter Jackson"},
  {u: "Iara Luz", e: "iara@email.com", m: "Pulp Fiction", s: "Better Call Saul", g: "Crime", a: "John Travolta", d: "Quentin Tarantino"},
  {u: "João Vaz", e: "joao@email.com", m: "Toy Story", s: "X-Men '97", g: "Animação", a: "Tom Hanks", d: "John Lasseter"}
] AS data

MERGE (u:User {Email: data.e})
ON CREATE SET u.nome = data.u, u.PlanoAssinatura = "Premium", u.FormaPagamento = "Cartão"

MERGE (m:Movie {NomeFilme: data.m})
ON CREATE SET m.DataLancamento = "Várias", m.IdadeIndicativa = "14+"

MERGE (s:Series {NomeSerie: data.s})
ON CREATE SET s.DataLancamento = "Várias", s.IdadeIndicativa = "16+"

MERGE (g:Genre {NomeGenero: data.g})
MERGE (a:Actor {Nome: data.a})
MERGE (d:Director {Nome: data.d})

CREATE (u)-[:Watched {rating: "5", date: "2024-01-10"}]->(s)
CREATE (u)-[:Watched {rating: "4.5", date: "2024-01-15"}]->(m)
CREATE (m)-[:IN_GENRE]->(g)
CREATE (s)-[:IN_GENRE]->(g)
CREATE (a)-[:ACTED_IN]->(s)
CREATE (a)-[:ACTED_IN]->(m)
CREATE (d)-[:DIRECTED]->(m)
CREATE (d)-[:DIRECTED]->(s);