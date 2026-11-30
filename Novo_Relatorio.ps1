[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$PastaRaiz = $PSScriptRoot

$PastaDiario = Join-Path $PastaRaiz "diario"
if (-not (Test-Path $PastaDiario)) { New-Item -ItemType Directory -Path $PastaDiario | Out-Null }

$DataArquivo = Get-Date -Format "yyyy-MM-dd"
$DataTexto = Get-Date -Format "dd/MM/yyyy HH:mm"

Write-Host "=========================================================" -ForegroundColor Cyan
Write-Host "   HMGH - NOVO REGISTRO DIARIO / FICHA DE EVOLUCAO       " -ForegroundColor Cyan
Write-Host "=========================================================" -ForegroundColor Cyan

$OS = Read-Host "Numero da OS ou Codigo do Setor (ex: 4.06 ou OS-042)"
$Setor = Read-Host "Setor / Area (ex: Isolamento, UTI, CME, Gerador)"
$Assunto = Read-Host "Assunto resumido (ex: Vistoria Climatizacao)"

$TextoBruto = "${Setor}_${Assunto}"
$Normalizado = $TextoBruto.Normalize([Text.NormalizationForm]::FormD)
$SemAcento = -join ($Normalizado.ToCharArray() | Where-Object { [Globalization.CharUnicodeInfo]::GetUnicodeCategory($_) -ne [Globalization.UnicodeCategory]::NonSpacingMark })
$NomeLimpo = $SemAcento -replace '[^a-zA-Z0-9_-]', '-' -replace '-+', '-'
$NomeLimpo = $NomeLimpo.Trim('-')

$NomeArquivo = "${DataArquivo}_${NomeLimpo}.md"
$CaminhoDestino = Join-Path $PastaDiario $NomeArquivo

$ConteudoFinal = @"
# [$OS] $Assunto - $Setor

> **Data do Registro:** $DataTexto | **Unidade:** Hospital Municipal Georges Hajjar - HMGH

---

## 1. Ficha de Registro e Evolucao (Anexo II)

| Campo | Registro |
| :--- | :--- |
| **Codigo do Setor / OS** | $OS |
| **Setor / Localizacao** | $Setor |
| **Situacao Atual** | Em andamento / Em verificacao |
| **Prioridade** | Critica / Alta / Moderada |
| **Responsavel** | Manutencao HMGH |

---

## 2. Descricao Objetiva do Achado e Acao Executada
*Descreva aqui o que foi constatado em campo e os servicos realizados...*

## 3. Medida Provisoria / Contingencia
*Descreva se houve necessidade de isolamento ou contingencia assistencial...*

## 4. Evidencias e Anexos
* [Anexar Foto, Laudo ou OS](../anexos/)
"@

$Utf8SemBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($CaminhoDestino, $ConteudoFinal, $Utf8SemBom)

$SidebarPath = Join-Path $PastaRaiz "_sidebar.md"
$DataCurta = Get-Date -Format "dd/MM"
$NovaLinhaMenu = "  * [$DataCurta - $Assunto ($Setor)](diario/$NomeArquivo)"

if (Test-Path $SidebarPath) {
    $Linhas = [System.IO.File]::ReadAllLines($SidebarPath, $Utf8SemBom)
    $NovasLinhas = New-Object System.Collections.Generic.List[string]
    $Inserido = $false

    foreach ($Linha in $Linhas) {
        $NovasLinhas.Add($Linha)
        if (-not $Inserido -and $Linha -match "Registros Di") {
            $NovasLinhas.Add($NovaLinhaMenu)
            $Inserido = $true
        }
    }

    if (-not $Inserido) {
        $NovasLinhas.Add($NovaLinhaMenu)
    }

    [System.IO.File]::WriteAllLines($SidebarPath, $NovasLinhas, $Utf8SemBom)
}

Write-Host ""
Write-Host "[OK] Arquivo criado: diario/$NomeArquivo" -ForegroundColor Green
Write-Host "[OK] Link adicionado automaticamente em 'Registros Diarios'!" -ForegroundColor Green

Start-Process $CaminhoDestino
