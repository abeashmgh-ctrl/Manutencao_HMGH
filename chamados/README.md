# Central de Chamados de Manutenção — HMGH

> **Abrir Novo Chamado:** [Acessar Formulário Oficial de Solicitação](#) *(inserir link do Google Forms / Tally)*

---

## Fila Única — Chamados Abertos e em Execução

| ID | Data Abertura | Setor | Solicitante | Solicitação | Foto | Status / Evolução |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **CH-001** | 02/12/2026 | `4.05` - Clínica Médica | Enf. Mariana Silva | Vazamento no sifão da pia do posto de enfermagem | [Ver Foto](assets/chamados/CH-001_antes.jpg) | **Em Andamento** — Troca de vedação agendada para 14h |
| **CH-002** | 02/12/2026 | `4.12` - Centro Cirúrgico | Téc. Carlos Eduardo | Lâmpada LED do corredor interno piscando | [Ver Foto](assets/chamados/CH-002_antes.jpg) | **Aberto** — Aguardando triagem |

---

## Regras de Baixa
1. Concluiu o serviço? Salve a foto do serviço pronto em `chamados/assets/` (opcional, mas recomendado para auditoria VISA/ABEAS).
2. Execute o script `Gerenciar_Chamados.ps1` e selecione a opção **[2] Concluir e Mover para Setor**.
3. O item será removido desta tabela e inserido automaticamente no topo do histórico do setor correspondente, ordenado por **Data de Evolução**.
