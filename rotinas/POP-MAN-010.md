# POP-MAN-010 — Fluxo de Recebimento, Triagem e Encerramento de Chamados

**Unidade:** Hospital Municipal Georges Hajjar (HMGH) — Anápolis/GO  
**Gestão:** ABEAS / SEMUSA  
**Código:** POP-MAN-010 | **Revisão:** 00 (Dez/2026)

---

## 1. Objetivo
Padronizar o recebimento centralizado de solicitações de manutenção corretiva e preventiva, garantindo registro fotográfico, rastreabilidade e histórico individualizado por setor assistencial ou técnico.

## 2. Canal Único de Abertura
Toda solicitação deve ser registrada exclusivamente pelo formulário digital oficial (disponível via QR Code nos murais dos setores ou no menu lateral do portal):

* **Data:** Data e hora da abertura do chamado.
* **Solicitante:** Nome completo e cargo/matrícula do colaborador.
* **Setor:** Seleção padronizada conforme código do portal (`4.01` a `4.33`).
* **Solicitação:** Descrição objetiva do problema, equipamento ou ponto predial.
* **Foto:** Registro fotográfico obrigatório da ocorrência (evidência inicial).

> **Nota Operacional:** Solicitações verbais ou por mensagens avulsas devem ser convertidas no formulário pela recepção da manutenção antes do início do atendimento, exceto em emergências críticas (queda de energia, vazamento de gases medicinais ou parada de suporte à vida), onde o atendimento é imediato e o registro ocorre logo após a estabilização.

## 3. Fluxo de Tratamento e Movimentação

| Etapa | Local no Portal | Ação da Manutenção |
| :--- | :--- | :--- |
| **1. Recebimento** | `chamados/README.md` | Triagem diária, definição de prioridade e atribuição de técnico. |
| **2. Execução** | `chamados/README.md` | Atualização do status (`Em Andamento` / `Aguardando Peça`) e registro da solução. |
| **3. Conclusão** | `setores/4.XX_*.md` | Baixa do chamado e transferência automática para o histórico cronológico do setor. |

## 4. Padrão de Registro de Evolução no Setor
Ao ser concluído, o chamado passa a compor o dossiê permanente do setor no seguinte formato:

* **ID / Data Abertura -> Data Conclusão**
* **Solicitante e Descrição Original**
* **Evolução Técnica / Serviço Executado**
* **Evidências (Foto Antes / Foto Depois)**
