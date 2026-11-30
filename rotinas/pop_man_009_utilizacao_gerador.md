# [POP-MAN-009] Procedimento Operacional Padrão — Utilização e Teste do Gerador de Energia

> **Código do Documento:** `POP-MAN-009` | **Setor Vinculado:** [4.19. Gerador de Energia (GMG)](../setores/4.19_gerador_energia.md)  
> **Periodicidade:** Inspeção Visual Diária • Teste Semanal (A Vazio) • Teste Mensal (Com Carga) • Apresentação Mensal de Evidências  
> **Base Normativa:** ABNT NBR 13534 (Tempo de transferência ≤ 15s), MTE NR-10 e NR-20 (Óleo Diesel)

---

## 1. Objetivo e Campo de Aplicação
Padronizar os procedimentos de verificação preventiva, partida semanal de aquecimento, teste mensal com transferência de carga e operação manual de emergência do **Grupo Motor-Gerador (GMG)** do HMGH.

---

## 2. Checklist de Verificação Prévia (Antes de Qualquer Partida)
* [ ] **EPIs Obrigatórios:** Protetor auricular tipo concha/plug (nível de ruído > 85 dB), óculos de segurança e calçado isolante (NR-10).
* [ ] **Nível de Óleo Lubrificante:** Conferir vareta (deve estar entre as marcas MÍN e MÁX com motor frio).
* [ ] **Nível de Líquido de Arrefecimento:** Conferir visor do radiador/vaso de expansão.
* [ ] **Combustível (Óleo Diesel S10):** Nível mínimo recomendado **> 75%** no tanque diário/base e ausência de vazamentos na bacia de contenção (NR-20).
* [ ] **Sistema de Partida:** Tensão das baterias no painel USCA (**24V a 27,5V** em flutuação) e resistência de pré-aquecimento do bloco operante.
* [ ] **Ventilação:** Venezianas de admissão e exaustão de ar da sala do gerador totalmente desobstruídas.

---

## 3. Procedimentos de Operação

### A. Modo Normal de Prontidão (Stand-by Automático)
1. A chave seletora do controlador (USCA / QTA) **DEVE permanecer sempre na posição AUTOMÁTICO** ao finalizar qualquer inspeção ou teste.
2. Em caso de queda de energia da concessionária (Equatorial Goiás), o sistema deve partir automaticamente e assumir as cargas essenciais em **até 15 segundos** (ABNT NBR 13534).

### B. Teste Semanal de Funcionamento (A Vazio — Sem Corte de Carga)
1. Comunicar previamente a Supervisão de Manutenção e Recepção/Segurança.
2. Selecionar modo **MANUAL / TESTE** no controlador USCA e acionar **PARTIDA**.
3. Manter o motor funcionando por **15 a 20 minutos** monitorando: pressão do óleo, temperatura da água (75°C a 90°C), frequência (**60,0 Hz**) e tensão gerada (**380V / 220V**).
4. Acionar **PARADA**, aguardar o ciclo de resfriamento e **retornar a chave para AUTOMÁTICO** (conferir LED verde de pronto).

### C. Teste Mensal com Transferência de Carga (Programado)
1. **Pré-requisito:** Alinhar horário previamente com a **Direção Técnica, Enfermagem (UTI / Centro Cirúrgico), Engenharia Clínica e TI**.
2. Simular falha de rede no controlador USCA, cronometrando o tempo de partida e fechamento do contator/disjuntor de transferência (**meta ≤ 15s**).
3. Monitorar correntes nas três fases (R, S, T) por 30 minutos com o hospital sob alimentação do gerador.
4. Restabelecer rede normal, aguardar transferência de retorno e resfriamento do motor.

---

## 4. Registro Mensal de Testes e Evidências (Competência: 11/2026)

| Data do Teste | Tipo de Teste (Vazio / Carga) | Tempo Transferência (seg) | Horímetro Inicial / Final | Tensão Bat. (V) | Nível Diesel (%) | Executor / Assinatura |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| __/__/2026 | Semanal (A Vazio) | N/A | ___ / ___ | ___ V | ___ % | |
| __/__/2026 | Semanal (A Vazio) | N/A | ___ / ___ | ___ V | ___ % | |
| __/__/2026 | Semanal (A Vazio) | N/A | ___ / ___ | ___ V | ___ % | |
| __/__/2026 | **Mensal (Com Carga)** | ___ seg | ___ / ___ | ___ V | ___ % | |

* **Planilha Física Assinada (Scan PDF):** [📄 Anexar Registros POP-MAN-009 Nov/2026](../anexos/)
* **Relatório da Empresa Terceirizada (Preventiva Mensal):** [📄 Anexar OS Contratada GMG](../anexos/)

## 5. Aprovação
* **Elaboração / Supervisão Manutenção:** _________________________________ Data: ___/___/2026
* **Validação Técnica (Engenharia Eletricista / SESMT):** __________________ Data: ___/___/2026
