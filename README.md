# 🛒 TechMart DB (`db_techmart`) — Homologação Técnica em Banco de Dados


Projeto completo de modelagem, implantação, inteligência de negócios, automação e segurança do banco de dados relacional **TechMart (`db_techmart`)**, desenvolvido em **MySQL 8.0**.

---

## 📂 Estrutura do Repositório

O projeto está dividido em **3 Sprints** sequenciais e um arquivo de **Backup Completo (Dump)**:

| Arquivo | Etapa | Descrição |
| :--- | :--- | :--- |
| `01_srpint1_ddl.sql` | **Sprint 01 (DDL)** | Criação do banco `db_techmart`, definição das tabelas, chaves primárias/estrangeiras e restrições de integridade (`CHECK`, `UNIQUE`, `ENUM`, `NOT NULL`). |
| `02_sprint2_dml_dql.sql` | **Sprint 02 (DML & DQL)** | Carga inicial de dados respeitando a hierarquia relacional e **10 consultas analíticas** para relatórios da diretoria. |
| `03_script_dml.dql.sql` | **Sprint 03 (DCL & Rotinas)** | Implementação de *Stored Procedure*, *Function*, *Triggers* de controle de estoque/pedidos e gestão de usuários (`GRANT`/`REVOKE`). |
| `backup_db_techmart_full.sql` | **Contingência (Backup)** | Dump completo gerado via `mysqldump` (v8.0.45) contendo estrutura, dados, rotinas e triggers prontos para restauração. |

---

## 🗂️ Modelagem Relacional (`db_techmart`)

O banco de dados é composto por **10 tabelas** organizadas em **6 domínios de negócio**:

1. **Atuação Geográfica:**
   * `tb_regiao`: Regiões de atuação (Sudeste, Sul, Nordeste).
   * `tb_filial`: Unidades físicas vinculadas às regiões.
2. **Estrutura de Pessoas e Liderança:**
   * `tb_departamentos`: Setores internos (TI & Inovação, Comercial & Vendas, RH, Logística).
   * `tb_colaboradores`: Quadro de funcionários com auto-relacionamento hierárquico (`id_supervisor`).
3. **Carteira de Clientes:**
   * `tb_clientes`: Cadastro de clientes Pessoa Física (`PF`) e Pessoa Jurídica (`PJ`).
4. **Catálogo de Mercadorias:**
   * `tb_categoria`: Categorias de produtos (Hardware, Periféricos, Redes, Mobiliário).
   * `tb_produtos`: Produtos com validação de preço (`>= 0`) e controle de estoque.
5. **Operação de Vendas:**
   * `tb_pedidos`: Cabeçalho dos pedidos vinculando cliente, filial, vendedor e valor total.
   * `tb_itens_pedido`: Itens detalhados de cada venda (`quantidade`, `preco_unitario`).
6. **Rastreabilidade e Auditoria:**
   * `tb_log_auditoria_operacoes`: Registro histórico de operações críticas e campanhas promocionais.

---

## 📊 Relatórios Gerenciais (Sprint 02)

O script `02_sprint2_dml_dql.sql` entrega **10 consultas de Inteligência de Negócio (BI)**:

1. **Desempenho das Lojas:** Faturamento total, quantidade de vendas e ticket médio por filial (`LEFT JOIN`, `COALESCE`, `AVG`).
2. **Capital Parado em Estoque:** Categorias com valor imobilizado superior a **R$ 25.000,00** (`GROUP BY` + `HAVING`).
3. **Auditoria de Vendas Identificadas:** Cruzamento de pedidos identificados com cliente, filial e vendedor (`INNER JOIN`).
4. **Custo de Pessoal por Área:** Total de funcionários e soma da folha salarial por departamento.
5. **Revisão do Catálogo de Categorias:** Listagem completa de categorias, incluindo aquelas sem produtos vinculados (`RIGHT JOIN`).
6. **Mapa de Liderança:** Exibição da cadeia de comando entre colaboradores e supervisores (*Self-Join*).
7. **Salários Acima do Padrão:** Colaboradores que ganham acima da média salarial da empresa (*Subquery Escalar*).
8. **Campanha de Marketing:** Segmentação de clientes ativos (`EXISTS` — fidelização) e inativos (`NOT EXISTS` — reativação).
9. **Mapeamento Geográfico Unificado:** Consolidação de cidades com presença de clientes e filiais (`UNION ALL`).
10. **Premiação de Vendedores Destaque:** Ranking de vendedores com volume acima da média utilizando *Common Table Expression* (`WITH`).

---

## ⚙️ Automação e Regras de Negócio (Sprint 03)

* **Stored Procedure (`sp_aplicar_desconto_categoria`):**
  * Aplica descontos promocionais em uma categoria específica.
  * **Trava de segurança (`SIGNAL SQLSTATE '45000'`):** Bloqueia descontos menores ou iguais a `0%` ou maiores que `50%`.
  * Registra a operação automaticamente na tabela de auditoria.
* **Function (`fn_classificar_fidelidade_cliente`):**
  * Calcula o total acumulado gasto por um cliente e retorna seu selo de fidelidade:
    * `DIAMANTE`: Acima de R$ 10.000,00
    * `OURO`: Entre R$ 2.000,00 e R$ 10.000,00
    * `PRATA`: Entre R$ 1,00 e R$ 1.999,99
    * `PROSPECT (SEM COMPRAS)`: R$ 0,00
* **Triggers de Controle de Vendas:**
  * `BEFORE INSERT` (`tb_itens_pedido`): Impede vendas quando a quantidade solicitada excede o estoque disponível e preenche automaticamente o `preco_unitario` oficial caso seja omitido ou zerado.
  * `AFTER INSERT` (`tb_itens_pedido`): Deduz a quantidade vendida do estoque e incrementa o `valor_total` do pedido.
  * `AFTER DELETE` (`tb_itens_pedido`): Estorna a quantidade ao estoque e abate o valor do total do pedido em caso de cancelamento de item.

---

## 🔐 Segurança e Controle de Acesso (DCL)

Política de privilégios configurada com base no **princípio do menor privilégio**:

| Usuário | Perfil | Permissões |
| :--- | :--- | :--- |
| `admin_dba` | Administrador do Banco | Acesso total (`ALL PRIVILEGES`) em `db_techmart.*` com `GRANT OPTION`. |
| `gerente_comercial` | Gerente Comercial | Leitura global (`SELECT`), execução de `sp_aplicar_desconto_categoria` e `fn_classificar_fidelidade_cliente` (permissão de `UPDATE` direto em `tb_produtos` revogada via `REVOKE`). |
| `operador_pdv` | Operador de Caixa | Leitura em `tb_produtos` e `tb_clientes`; leitura e inserção (`SELECT, INSERT`) em `tb_pedidos` e `tb_itens_pedido`. |




