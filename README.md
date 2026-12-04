# 🏥 Painel de Controle Geral — Manutenção e Infraestrutura (HMGH)

**Unidade:** Hospital Municipal Georges Hajjar – HMGH | Rua L14, Residencial Leblon, Anápolis – GO  
**Gestão / Transição:** Associação Brasileira de Entidades de Assistência Social – **ABEAS** & Secretaria Municipal de Saúde – **SEMUSA**  
**Documentos Base:** Levantamento Manutenção HMGH (23/11/2026) • Análise Técnica ABEAS (26/11/2026) • Relatório Fiscal VISA nº 20260226 (02/10/2026)

> **Como navegar:** Utilize a **barra de pesquisa acima** (busque por código ex: `06.04`, `30.01`, `VISA`, `UTI`) ou clique diretamente nos **39 módulos** na tabela abaixo ou no menu lateral à esquerda.

---

## ⏱️ 1. Cronograma de Etapas da Transição de Gestão

| Etapa / Prazo | Escopo e Meta Operacional | Status Atual |
| :--- | :--- | :---: |
| **24 a 48 horas** | Confirmar condições operacionais dos **12 sistemas críticos**, identificar indisponibilidades, riscos imediatos e ativar contingências. | 🟡 Em andamento |
| **Até 7 dias** | Consolidar vistorias presenciais, inventários (82 aparelhos HVAC, camas, mobiliário), OS, contratos, laudos e fotos ([Anexo I](gestao/anexo_01_checklist_documentos.md)). | 🟡 Em andamento |
| **Até 15 dias** | Dimensionar custos nas fichas ([Anexo II](setores/4.30_projeto_arquitetonico_regularizacao_sanitaria.md)), definir responsáveis/prazos e encaminhar pendências institucionais à [SEMUSA](gestao/08_questionamentos_semusa_e_reuniao.md). | ⏳ Pendente |
| **30, 60 e 90 dias** | Acompanhar intervenções autorizadas, cronograma preventivo e indicadores conforme plano de transição. | ⏳ Aguardando |

---

## 🚨 2. Resumo dos Principais Achados Documentados (VISA & Levantamento)

| Tema / Referência | Situação Documentada | Providência Prioritária | Acesso Direto |
| :--- | :--- | :--- | :--- |
| **Regularização Sanitária** *(Proc. VISA 20260226)* | Projeto Arquitetônico e Memorial Descritivo **reprovados** em 02/10/2026 com **32 exigências fiscais**. | Revisar projetos/memorial, orçar obras de adequação e formalizar no Termo de Transferência com Ressalvas. | [Setor 4.30](setores/4.30_projeto_arquitetonico_regularizacao_sanitaria.md) \| [PDF VISA](anexos/relatorio_reprovacao_visa_20260226.pdf) |
| **Prevenção a Incêndio** *(Levantamento p. 5)* | Pendência em tubulações, fechamento elétrico da bomba, automação e aquisição/instalação da bomba jockey. | Confirmar operação manual da bomba principal, validade do CERCON (CBMGO) e contingência de rondas. | [Setor 4.16](setores/4.16_prevencao_combate_incendio.md) |
| **Climatização** *(Levantamento p. 2)* | 82 aparelhos; revisão de PMOC/filtros, **drenos ligados ao esgoto** e exigências VISA nos isolamentos/estabilização. | Inventariar 82 aparelhos, desconectar drenos do esgoto e comprovar climatização nas áreas críticas. | [Setor 4.06](setores/4.06_ar_condicionado_climatizacao.md) |
| **CME** *(Levantamento p. 5 & VISA)* | Acabamento da autoclave e **7 exigências VISA** (retirar parede autoclave/guarda, vedar porta Raio-X, guichê no arsenal). | Adequar barreira unidirecional com parecer do SCIH e consolidar qualificações térmicas/NR-13. | [Setor 4.15](setores/4.15_cme.md) |
| **Energia e Gases** *(Levantamento p. 6–8)* | **Ninho de pássaro no trafo `P 300`**, falta aterramento subestação, desequilíbrio `136%`, 3 nobreaks e **painel alarme O₂ UCI queimados**; rede lateral enfermarias (*as built*). | Remover ninho NR-10 SEP, executar aterramento/DPS (`Fluig 1413426`), reparar painel UCI e formalizar *as built*. | [4.05](setores/4.05_ar_comprimido.md) • [4.19](setores/4.19_gerador_energia.md) • [4.20](setores/4.20_quadros_distribuicao_eletrica.md) • [4.21](setores/4.21_subestacao_transformador_nobreaks.md) • [4.27](setores/4.27_oxigenio_gases_medicinais_vacuo.md) |
| **Infiltrações e Esgoto** *(Levantamento p. 1–3, 7–11)* | Falhas de calhas (**Leito CP3 bloqueado**), **5 fossas (`100,23 m³`)** com erro de cota na saída, invasão pluvial e 82 drenos HVAC na rede. | Destravar `Fluig 1477396`/`1434649`, bloquear 2º ponto pluvial, instalar rufos/colarinhos e manter `LTC-001/2026`. | [4.04](setores/4.04_aguas_pluviais_infiltracoes.md) • [4.11](setores/4.11_calhas.md) • [4.23](setores/4.23_fossa_esgotamento_sanitario.md) • [4.33](setores/4.33_telhado_cobertura.md) |
| **Camas, Pisos e Necrotério** *(Levantamento p. 4)* | **12 camas com fontes queimadas**; **câmara fria nº 2 desativada**; **caimento irregular nos banheiros** e rodapés granitina (VISA). | Comprar fontes das camas, acionar garantia/montagem câmara nº 2 e orçar regularização de pisos/rodapés (`4.34`). | [4.12](setores/4.12_camas_hospitalares_colchoes.md) • [4.13](setores/4.13_camara_fria_necroterio.md) • [4.34](setores/4.34_pisos_revestimentos.md) |

---

## 📋 3. Painel de Controle por Setores (34 Grupos Individualizados)

### 🔴 Prioridade Crítica (12 Grupos — Meta 24–48h)

| Cód. | Grupo de Manutenção | Quesitos | Vínculo VISA / Observação Crítica | Status |
| :---: | :--- | :---: | :--- | :---: |
| **4.03** | [Água (Abastecimento e Potabilidade)](setores/4.03_agua.md) | 03.01–03.05 | Captação **SANEAGO**; **consumo médio aferido de `1,53 m³/dia` (`45,90 m³/mês`)**; pendente laudos potabilidade 12m | 🟡 Parcial |
| **4.05** | [Ar Comprimido](setores/4.05_ar_comprimido.md) | 05.01–05.05 | **7 OS preventivas Out/2026 anexadas** (`OS-498`, `502`–`507`); pendente prontuário NR-13, contrato e laudo qualidade do ar | 🟡 Parcial (OS Anexadas) |
| **4.06** | [Ar-Condicionado e Climatização](setores/4.06_ar_condicionado_climatizacao.md) | 06.01–06.07 | **PMOC + ART + 8 Relatórios 2026 anexados**; **9 aparelhos parados** (incl. UCI Leito 2); drenos no esgoto; **2 bombas dreno** (`R$ 682,10/un.`); **HEPA/exaustão 2 isolamentos (VISA)** | 🔴 Não Conforme |
| **4.09** | [Caixas-d’Água e Reservatórios](setores/4.09_caixas_dagua_reservatorios.md) | 09.01–09.04 | Taça metálica **`36 m³`** (`8 m³` RTI); **limpeza vigente até 06/02/2027** anexada; UPA Leblon separada; **2 bombas jockey removidas** | 🟢 Limpeza Vigente / 🔴 Bombas Jockey |
| **4.15** | [CME](setores/4.15_cme.md) | 15.01–15.04 | **URGENTE: Bloqueio autoclave CISA em 90 dias (`25/11/2026`) sem qualificação**; osmose requer **APL20**; vapor em PVC; infiltração + **VISA 20260226** | 🔴 Não Conforme (Crítico) |
| **4.16** | [Prevenção e Combate a Incêndio](setores/4.16_prevencao_combate_incendio.md) | 16.01–16.04 | **Sem CERCON (`Prot. 101766/25` — 37 exigências)**; **bomba incêndio com fluxo invertido (hidrantes inoperantes)** + 2 jockey removidas; bomba orçada (`R$ 7.325,00`) | 🔴 Não Conforme (Crítico) |
| **4.19** | [Gerador de Energia (GMG)](setores/4.19_gerador_energia.md) | 19.01–19.07 | **BRG Slim 350 (`350 kVA`)**; preventiva `30/09/2026` (*Med Service*) + Plano Contingência; **nível diesel `21%` (~3h < meta 8h)** e desequilíbrio fases (`L3: 256 A`) | 🟡 Preventiva OK / 🔴 Autonomia & Fases |
| **4.20** | [Quadros de Distribuição Elétrica](setores/4.20_quadros_distribuicao_eletrica.md) | 20.01–20.05 | **DPS queimados** (`Embrastec`/`Sibratec` Refeitório), QDs CAF/Reparo carbonizados, desequilíbrio **`136%` pico** (*Qualität*), **`Fluig 1413426`** em Contratos | 🔴 Não Conforme |
| **4.21** | [Subestação, Transformador e Nobreaks](setores/4.21_subestacao_transformador_nobreaks.md) | 21.01–21.06 | **Trafo `P 300 / 3722442-2` (`300 kVA`) com ninho de pássaro**; **sem aterramento/proteção entrada**; risco sobrecarga Tomógrafo (**upgrade `500 kVA`**); **3 nobreaks queimados** | 🔴 Crítico / Urgente |
| **4.23** | [Fossa e Esgotamento Sanitário](setores/4.23_fossa_esgotamento_sanitario.md) | 23.01–23.06 | **Sem rede pública**; **5 fossas (`100,23 m³`)** com **tubo saída acima da entrada**, 2 tampas quebradas, invasão pluvial e 82 drenos HVAC; **`Fluig 1477396` travado**; sucção `32 m³` (`Adonay`) e `LTC-001/2026` (UCI) executados | 🔴 Não Conforme |
| **4.27** | [Oxigênio, Gases Medicinais e Vácuo](setores/4.27_oxigenio_gases_medicinais_vacuo.md) | 27.01–27.07 | Tanque **White Martins `TM500` (`W578F`)** preventivas em dia até `27/11/2026` + inventário 31 cilindros TOTVS Sign; **Painel Alarme UCI queimado (`RTO 001/2026`)** + **ressalva VISA** rede lateral (*as built*) | 🟡 Preventivas OK / 🔴 Painel UCI & VISA |
| **4.30** | [Projeto Arquitetônico e Regularização](setores/4.30_projeto_arquitetonico_regularizacao_sanitaria.md) | 30.01–30.10 | **Processo VISA 20260226 Reprovado (32 exigências fiscais)** | 🔴 Reprovado |

### 🟠 Prioridade Alta (14 Grupos)

| Cód. | Grupo de Manutenção | Quesitos | Vínculo VISA / Observação Principal | Status |
| :---: | :--- | :---: | :--- | :---: |
| **4.01** | [Abrigo de Resíduos](setores/4.01_abrigo_residuos.md) | 01.01–01.04 | Ampliação 4 contêineres + **VISA 20260226**; portas/elétrica/pintura (13/08) não realizadas | 🔴 Não Conforme |
| **4.02** | [Acessibilidade](setores/4.02_acessibilidade.md) | 02.01–02.03 | Sem laudo NBR 9050; rampa c/ apoio e falta caimento piso nos banheiros das **36 enfermarias** | 🔴 Não Conforme |
| **4.04** | [Águas Pluviais e Infiltrações](setores/4.04_aguas_pluviais_infiltracoes.md) | 04.01–04.05 | **2 pontos pluviais + 86 drenos HVAC na fossa** (encheu em 12 min após sucção 16.000 L); calhas danificando forros/portas | 🔴 Não Conforme |
| **4.10** | [Caixa de Gordura](setores/4.10_caixa_gordura.md) | 10.01–10.03 | **Inexistente**; **Intimação VISA 119634** (`12/02/2026`) + Fluig `1272366`; caixa `23 L` bloqueada por piso espesso (requer **martelete 30 kg**) | 🔴 Não Conforme (VISA) |
| **4.11** | [Calhas](setores/4.11_calhas.md) | 11.01–11.03 | **Leito CP3 (Enf. J) bloqueado** por goteira/curto; falhas conexão calha (UCI, USG, Raio-X, Higiene) + **227,5 m pingadeiras** orçadas (`R$ 5.586,00` calhas/rufos) | 🔴 Não Conforme (Leito Bloqueado) |
| **4.12** | [Camas Hospitalares e Colchões](setores/4.12_camas_hospitalares_colchoes.md) | 12.01–12.06 | **12 camas eletrônicas com fontes queimadas** (travadas sem movimento — vistoria 14/08/2026); aguardando compra | 🔴 Não Conforme |
| **4.13** | [Câmara Fria e Necrotério](setores/4.13_camara_fria_necroterio.md) | 13.01–13.05 | **Falta instalação/montagem de 1 câmara fria (Câmara nº 2)**; pendente registros térmicos e contingência | 🔴 Não Conforme |
| **4.14** | [Chuveiros Elétricos](setores/4.14_chuveiros_eletricos.md) | 14.01–14.03 | **Leitos 211 e 221** desalinhados/sem aquecer (`FLUIG 1433306`/`1433309`); vazamento embutido **Leito 219**; fiação aparente e falta caimento box (36 enf.) | 🔴 Não Conforme |
| **4.17** | [Cozinha Hospitalar](setores/4.17_cozinha_hospitalar.md) | 17.01–17.04 | **Refrigeração revisada (`06/10/2026`)** após laudo crítico; **balcão `4.000 W` em disjuntor `10 A`**; **VISA 20260226 (8 itens) e 119634** pendentes | 🔴 Não Conforme |
| **4.18** | [Dedetização e Controle de Pragas](setores/4.18_dedetizacao_controle_pragas.md) | 18.01–18.03 | **Dedetizadora Dourados** (Alvará válido até `22/12/2026` + Relatórios `28/10/2026` anexos); pendente contrato, mapa de porta-iscas e parecer SCIH | 🟡 Parcial (Relatórios Anexos) |
| **4.29** | [Portas e Portões](setores/4.29_portas_portoes.md) | 29.01–29.05 | **Dobradiças vai e vem quebrando** (14/08); botoeira acesso (13/08); vedação cozinha orçada (`Fluig 1139287` — `R$ 607,00`); **VISA** vedar porta CME/Raio-X e molas cozinha | 🔴 Não Conforme |
| **4.31** | [Refeitório](setores/4.31_refeitorio.md) | 31.01–31.03 | Calibração térmica + **exigência VISA** equipamentos refeições colaboradores | 🔴 Não Conforme |
| **4.33** | [Telhado e Cobertura](setores/4.33_telhado_cobertura.md) | 33.01–33.04 | Revisão cobertura + **exigência VISA** cobertura lavagem carrinhos resíduos | 🔴 Não Conforme |
| **4.34** | [Pisos, Rodapés e Revestimentos](setores/4.34_pisos_revestimentos.md) | 34.01–34.03 | **Caimento irregular em todos os banheiros** acumulando água (14/01); **rodapés abaulados granitina (VISA)**; piso UCI/CP1–CP2 recomposto (`LTC-001/2026`) | 🔴 Não Conforme |

### 🟡 Prioridade Moderada (8 Grupos)

| Cód. | Grupo de Manutenção | Quesitos | Vínculo VISA / Observação Principal | Status |
| :---: | :--- | :---: | :--- | :---: |
| **4.07** | [Bebedouros](setores/4.07_bebedouros.md) | 07.01–07.03 | **6 bebedouros operacionais**; **28 checklists (Mai–Out/2026)** com troca de filtros/etiquetas anexados; pendente laudo bacteriológico | 🟢 Comprovado (Checklists) |
| **4.08** | [Cadeiras e Mobiliário Transporte](setores/4.08_cadeiras_mobiliario_transporte.md) | 08.01–08.03 | **4 cadeiras de rodas sem apoio de pés** (interferência portas enfermarias); **bate-macas soltando/empenados**; 3 fotos anexadas | 🔴 Não Conforme |
| **4.22** | [Forros](setores/4.22_forros.md) | 22.01–22.03 | **08 frentes mapeadas** (Sala Higiene rompida, USG mofo, CAF, UCI, CP03 bloqueado); **07 frentes orçadas (`R$ 3.952,20`)** com colarinho `200 mm` | 🔴 Orçado / Pendente |
| **4.24** | [Iluminação](setores/4.24_iluminacao.md) | 24.01–24.03 | **03 postes derrubados no estacionamento**; troca luminárias/sensores área externa; **55 plafons queimados** (`R$ 1.835,00`) + proteção cozinha (VISA) | 🔴 Não Conforme |
| **4.25** | [Janelas](setores/4.25_janelas.md) | 25.01–25.03 | Infiltração janela `3 m` **Sala de TI** (07/10); **91 rufos/pingadeiras orçados (`R$ 4.310,00` + `R$ 1.128,00` cozinha)**; **telamento cozinha (VISA)** e limitadores | 🔴 Orçado / Pendente |
| **4.26** | [Móveis e Armazenamento](setores/4.26_moveis_armazenamento.md) | 26.01–26.03 | Inventário patrimonial **CAF (`63,52 m²`)** e **Farmácia (`24,75 m²`)**, ancoragem estantes NR-11, pallets e layout **VISA 20260226** | 🔴 Em Levantamento |
| **4.28** | [Pintura](setores/4.28_pintura.md) | 28.01–28.04 | **08 frentes internas orçadas (`R$ 1.506,00` — USG mofo, CAF, Raio-X, Qualidade, Enf.)** + restauração geral anual (salas, fachada e portão) após rufos | 🔴 Orçado / Pendente |
| **4.32** | [Roçagem e Áreas Externas](setores/4.32_rocagem_areas_externas.md) | 32.01–32.03 | Frequência corte, controle vetores e **ofício calçamento Rua L14** | 🟡 Institucional |

---

## 🏛️ 4. Painel de Gestão, Contratos, Intersetorial e SEMUSA

| Bloco | Módulo Documental | Escopo Principal | Status |
| :---: | :--- | :--- | :---: |
| **Bloco 5** | [Gestão da Manutenção e Equipe](gestao/05_gestao_manutencao_equipe.md) | Escalas 24h, RTs (CREA), balanço de OS 12 meses, estoque e calibração (G1.01–G3.03) | ⏳ Pendente |
| **Bloco 6** | [Contratos, Custos e Orçamento](gestao/06_contratos_custos_orcamento.md) | Vigência contratos (HVAC/Gerador), série despesas 12m e orçamento 30/60/90d (C.01–F.05) | ⏳ Pendente |
| **Bloco 7** | [Áreas Complementares (9 Áreas)](gestao/07_areas_complementares.md) | Eng. Clínica, Imagem/Lab, TI, Segurança, Farmácia/Frio, Lavanderia, Patrimônio, SESMT | ⏳ Pendente |
| **Blocos 8–10** | [Tratativas SEMUSA e Reunião Liderança](gestao/08_questionamentos_semusa_e_reuniao.md) | 10 quesitos SEMUSA (S.01–S.10), Matriz de Responsabilidades e Ata (R.01–R.05) | 🟡 Em Andamento |
| **Anexo I** | [Checklist Geral de Documentos (18 Itens)](gestao/anexo_01_checklist_documentos.md) | Controle mestre de recebimento de licenças, laudos, projetos, contratos e atas | 🟡 5/18 Parciais / Recebidos |
