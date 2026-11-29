# Garante codificacao UTF-8 correta no console e arquivos
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$PastaRaiz = $PSScriptRoot

# Garante que as pastas existam para evitar erro de caminho
$PastaDiario = Join-Path $PastaRaiz "diario"
$PastaTemplates = Join-Path $PastaRaiz "_templates"
if (-not (Test-Path $PastaDiario)) { New-Item -ItemType Directory -Path $PastaDiario | Out-Null }
if (-not (Test-Path $PastaTemplates)) { New-Item -ItemType Directory -Path $PastaTemplates | Out-Null }

$DataArquivo = Get-Date -Format "yyyy-MM-dd"
$DataTexto = Get-Date -Format "dd/MM/yyyy às HH:mm"

Write-Host "=========================================================" -ForegroundColor Cyan
Write-Host "   HMGH - NOVO REGISTRO DIARIO / FICHA DE PENDENCIA      " -ForegroundColor Cyan
Write-Host "=========================================================" -ForegroundColor Cyan

Write-Host "`nEscolha o modelo:" -ForegroundColor Yellow
Write-Host "1 - Evolucao Diaria / Ficha de Pendencia (Anexo II ABEAS)"
Write-Host "2 - Gases Medicinais / Vacuo / Ar Comprimido (Suporte a Vida)"
$Tipo = Read-Host "Digite 1 ou 2"

$OS = Read-Host "Numero da OS ou Codigo do Quesito (ex: 2026-091 ou 06.04)"
$Setor = Read-Host "Setor / Area (ex: UTI Adulto, CME, Subestacao)"
$Assunto = Read-Host "Assunto resumido (ex: Vazamento O2, Falha Bomba)"

# Remove acentos e caracteres especiais para o nome do arquivo
$TextoBruto = "${Setor}_${Assunto}"
$TextoSemAcento = [Text.Encoding]::ASCII.GetString([Text.Encoding]::GetEncoding("Cyrillic").GetBytes($TextoBruto))
$NomeLimpo = $TextoSemAcento -replace '[^a-zA-Z0-9_-]', '-' -replace '-+', '-'
$NomeArquivo = "${DataArquivo}_${NomeLimpo}.md"
$CaminhoDestino = Join-Path $PastaDiario $NomeArquivo

# Define qual template usar (ou cria um padrao na hora se a pasta estiver vazia)
if ($Tipo -eq "2") {
    $CaminhoTemplate = Join-Path $PastaTemplates "modelo_gases.md"
} else {
    $CaminhoTemplate = Join-Path $PastaTemplates "modelo_diario.md"
}

if (Test-Path $CaminhoTemplate) {
    $Conteudo = Get-Content $CaminhoTemplate -Raw -Encoding UTF8
} else {
    # Fallback automatico caso o arquivo de template ainda nao tenha sido criado
    $Conteudo = @"
# [OS / Quesito #{{OS}}] {{ASSUNTO}} - {{SETOR}}

## Anexo II - Ficha Individual de Pendencia / Evolucao Diaria

| Campo | Registro |
| :--- | :--- |
| **Identificacao / Codigo do Quesito** | {{OS}} |
| **Area, Setor e Localizacao** | {{SETOR}} |
| **Data de Identificacao / Fonte** | {{DATA}} |
| **Situacao Atual** | Parcial / Nao conforme / Em execucao |
| **Prioridade e Impacto Assistencial** | Critica / Alta / Moderada |
| **Natureza da Intervencao** | Ordinaria / Preexistente / Adequacao / Melhoria |
| **Custo Estimado / Orcamento** | R$ 0,00 |
| **Responsavel pela Execucao** | Manutencao HMGH |
| **Responsavel pelo Custeio** | Gestao Atual / SEMUSA / ABEAS |
| **Prazo / Data Prevista** | A definir |

### Descricao Objetiva do Achado e Causa
*Descreva aqui o diagnostico tecnico...*

### Medida Provisoria / Contingencia
*Descreva as acoes imediatas para nao parar a assistencia...*

### Solucao Definitiva Proposta e Evolucao
* **[{{DATA}}]:** Registro inicial aberto.

### Evidencias / Anexos (Fotos, Laudos, Oficios, ART)
* [Anexar documento](../anexos/)
"@
}

# Substitui as variaveis
$ConteudoFinal = $Conteudo.Replace("{{DATA}}", $DataTexto).Replace("{{OS}}", $OS).Replace("{{SETOR}}", $Setor).Replace("{{ASSUNTO}}", $Assunto)

# Salva o relatorio em UTF-8
[System.IO.File]::WriteAllText($CaminhoDestino, $ConteudoFinal, [System.Text.UTF8Encoding]::new($false))

# Atualiza o _sidebar.md garantindo quebra de linha correta
$SidebarPath = Join-Path $PastaRaiz "_sidebar.md"
if (-not (Test-Path $SidebarPath)) {
    [System.IO.File]::WriteAllText($SidebarPath, "* [Painel Geral](README.md)`r`n* **Registros Diarios**`r`n", [System.Text.UTF8Encoding]::new($false))
}

$DataCurta = Get-Date -Format "dd/MM"
$NovaLinhaMenu = "`r`n  * [$DataCurta - $Setor ($Assunto)](diario/$NomeArquivo)"
[System.IO.File]::AppendAllText($SidebarPath, $NovaLinhaMenu, [System.Text.UTF8Encoding]::new($false))

Write-Host "`n[OK] Relatorio criado: diario/$NomeArquivo" -ForegroundColor Green
Write-Host "[OK] Barra lateral (_sidebar.md) atualizada!" -ForegroundColor Green

# Abre o arquivo no programa padrao
Start-Process $CaminhoDestino
