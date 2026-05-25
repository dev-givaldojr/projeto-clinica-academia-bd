# Sistemas para Clínicas de Academia

**Projeto de Documentação Técnica de Aplicação com Banco de Dados**
Disciplina: DATABASE APPLICATION
Instituição: UNINASSAU OLINDA (2026)

## Equipe
* 01794300 - Alexsandro Correia De Lima Junior
* 01809284 - Lucas Henrique Gomes Da Silva
* 0179247 - James Vieira Silva
* 01791655 - Givaldo Da Silva Junior
* 01803993 - Alana Campos Machado

## Descrição do Projeto
Este projeto consiste no desenvolvimento de um banco de dados relacional para facilitar a administração e a gestão eficiente de clínicas localizadas em academias. O sistema integra e centraliza dados essenciais como agendamentos, controle de tratamentos, evolução física dos clientes, geração de relatórios gerenciais e controle financeiro das consultas e pacotes.

## 📌 Regras de Negócio Implementadas
1. **Agendamento Único por Horário:** Um cliente não pode estar em dois agendamentos no mesmo horário.
2. **Especialidade Obrigatória:** Profissionais só podem prestar serviços e realizar atendimentos que estejam atrelados à sua área de especialização (Fisioterapia, Nutrição, etc).
3. **Restrição de Equipamento por Sala:** Os equipamentos adquiridos ficam alocados em salas específicas com base no tipo de atendimento da sala.
4. **Dependência de Prontuário:** Um registro clínico e avaliações físicas só podem ser gerados mediante um prontuário válido de um cliente já existente no banco.
5. **Controle Financeiro de Agendamentos:** Só é possível emitir um faturamento após o registro do agendamento, marcando seu status de pagamento para controle de inadimplência.

## 🗄️ Estrutura do Banco de Dados (10 Tabelas)
1. `cliente`: Cadastro dos alunos/pacientes.
2. `especialidade`: Áreas de atuação (ex: Fisioterapia).
3. `profissional`: Funcionários de saúde e educadores físicos.
4. `servico`: Tipos de atendimento e valor.
5. `sala`: Locais de atendimento dentro da clínica.
6. `agendamento`: Vínculo entre cliente, profissional, serviço, sala e horário.
7. `prontuario`: Ficha base do cliente na clínica.
8. `registro_clinico`: Histórico de todas as sessões e prescrições por agendamento.
9. `equipamento`: Maquinário alocado nas salas.
10. `faturamento`: Controle de pagamento dos atendimentos.

---

## 🚀 Como Executar o Banco de Dados (MySQL)

Este projeto contém um único arquivo `clinica_academia.sql` que possui todos os comandos DDL (criação do banco e tabelas) e DML (inserts de 50 registros por tabela e comandos solicitados).

### Passos:
1. Certifique-se de que você possui o [MySQL](https://dev.mysql.com/downloads/installer/) instalado e rodando em sua máquina, ou utilize ferramentas como XAMPP/WAMP.
2. Abra um cliente MySQL da sua preferência, como o **MySQL Workbench**, **DBeaver** ou até mesmo o terminal.
3. Se estiver usando o **Workbench/DBeaver**:
   - Conecte-se ao seu servidor local (localhost).
   - Abra o arquivo `clinica_academia.sql` indo em *File > Open SQL Script*.
   - Selecione todo o código (Ctrl+A) e clique no ícone de raio (Execute) para rodar tudo de uma vez.
4. Se estiver usando o **Terminal (CMD/PowerShell)**:
   - Abra o terminal na pasta do projeto.
   - Digite: `mysql -u root -p < clinica_academia.sql` (Insira sua senha se for solicitada).

O script fará o seguinte automaticamente:
- Criará o banco `clinica_academia`.
- Criará as 10 tabelas e os relacionamentos (Foreign Keys).
- Inserirá 50 registros por tabela.
- Deixará as Queries (Consultas) prontas no fim do arquivo comentadas para você testar individualmente.

---

## 💻 Entendendo os Comandos SQL Aplicados

No arquivo, além da criação e inserção, foram elaboradas as operações exigidas pela avaliação. Abaixo a explicação didática de como elas funcionam:

### 🔍 1. SELECT Simples (15 comandos)
O `SELECT` é usado para extrair dados do banco.
*Exemplo prático no código:* 
```sql
SELECT nome, cpf FROM cliente;
```
* **O que faz:** Retorna apenas as colunas `nome` e `cpf` de todos os registros da tabela `cliente`, sem aplicar nenhum filtro.

### 🎯 2. SELECT com WHERE (15 comandos)
O `WHERE` aplica uma condição/filtro de busca.
*Exemplo prático no código:*
```sql
SELECT * FROM faturamento WHERE status_pagamento = 'Pendente';
```
* **O que faz:** Traz todos os dados de faturamento que ainda não foram pagos (auxiliando o setor de cobrança).

### 🔗 3. JOINs (10 comandos)
O `JOIN` permite juntar informações de 2 ou mais tabelas através de suas Chaves Estrangeiras (FK).
*Exemplo prático no código:*
```sql
SELECT a.data_hora, c.nome AS cliente 
FROM agendamento a 
JOIN cliente c ON a.cliente_id = c.id;
```
* **O que faz:** Junta a tabela de `agendamento` com a de `cliente`. Assim podemos ver o nome do cliente que está agendado ao invés de apenas ver o "ID numérico" dele.

### 📊 4. Funções de Agregação (COUNT, SUM, AVG) (9 comandos)
Funções matemáticas para gerar relatórios gerenciais estatísticos.
* **COUNT (Contagem):**
  ```sql
  SELECT COUNT(*) AS total_clientes FROM cliente;
  ```
  *(Conta o número exato de clientes cadastrados no sistema)*

* **SUM (Soma):**
  ```sql
  SELECT SUM(valor_total) AS faturamento_total FROM faturamento WHERE status_pagamento = 'Pago';
  ```
  *(Soma todo o valor das consultas que realmente entraram no caixa do mês)*

* **AVG (Média):**
  ```sql
  SELECT AVG(valor) AS media_valor_servicos FROM servico;
  ```
  *(Calcula qual é o preço médio cobrado pelos serviços da clínica)*

### ✏️ 5. UPDATE (10 comandos)
Utilizado para atualizar um dado que já existe no banco. O `WHERE` é essencial para não atualizar o banco inteiro.
*Exemplo prático no código:*
```sql
UPDATE agendamento SET status = 'Cancelado' WHERE id = 6;
```
* **O que faz:** Altera o status do agendamento número 6 de "Agendado" para "Cancelado" caso o cliente desista da sessão.

### ❌ 6. DELETE (10 comandos)
Utilizado para apagar permanentemente um registro. Atenção às regras de negócio e chaves estrangeiras.
*Exemplo prático no código:*
```sql
DELETE FROM equipamento WHERE id = 46;
```
* **O que faz:** Remove o equipamento de ID 46 do banco de dados (ex: por defeito que não tem conserto). No projeto, foram deletados apenas registros das extremidades (ID 46 a 50) e em tabelas "filhas" diretas, para não quebrar a integridade referencial (Restrição de Chave Estrangeira).

---
*Projeto elaborado com 💙 para a disciplina de Database Application (2026).*
