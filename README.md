# dio-modelagem-neo4j-streaming

# Atividade: Modelagem de Streaming com Neo4j 🎬

Este repositório contém a resolução de uma atividade prática do curso de **Análise de Dados com Neo4j**. O objetivo principal é demonstrar habilidades em modelagem de grafos, criação de restrições (constraints) e manipulação de dados usando a linguagem **Cypher**.

## 📋 Sobre a Atividade
A proposta foi modelar um banco de dados de um serviço de streaming, conectando usuários, filmes, séries, gêneros, atores e diretores. 

## 🗂️ Estrutura do Grafo
O modelo segue o seguinte padrão de conexões:
- `(:User)-[:Watched]->(:Movie/Series)`
- `(:Movie/Series)-[:IN_GENRE]->(:Genre)`
- `(:Actor)-[:ACTED_IN]->(:Movie/Series)`
- `(:Director)-[:DIRECTED]->(:Movie/Series)`
