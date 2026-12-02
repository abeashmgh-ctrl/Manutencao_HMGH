# Gerenciar_Chamados.ps1 - HMGH (ABEAS / SEMUSA)
$ErrorActionPreference = "Stop"
$RepoPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$FilaFile = Join-Path $RepoPath "chamados\README.md"
$SetoresDir = Join-Path $RepoPath "setores"
$AssetsDir = Join-Path $RepoPath "chamados\assets"

if (!(Test-Path $AssetsDir)) { New-Item -ItemType Directory -Path $AssetsDir -Force | Out-Null }

Write-Host "=== CENTRAL DE CHAMADOS HMGH ===" -ForegroundColor Cyan
Write-Host "[1] Registrar Novo Chamado na Fila Unica"
Write-Host "[2] Concluir Chamado e Mover para Setor"
$Opcao = Read-Host "Escolha uma opcao"

if ($Opcao -eq "1") {
    $ID = Read-Host "ID do Chamado (ex: CH-003)"
    $Data = Read-Host "Data (DD/MM/AAAA)"
    $CodSetor = Read-Host "Codigo do Setor (ex: 4.05)"
    $SetorNome = Read-Host "Nome do Setor (ex: Clinica Medica)"
    $Solicitante = Read-Host "Solicitante"
    $Solicitacao = Read-Host "Solicitacao"
    $CaminhoFoto = Read-Host "Caminho da foto no PC (ou Enter para pular)"

    $LinkFoto = "Sem foto"
    if ($CaminhoFoto -and (Test-Path $CaminhoFoto)) {
        $Ext = [System.IO.Path]::GetExtension($CaminhoFoto)
        $NomeDestino = "${ID}_antes${Ext}"
        Copy-Item $CaminhoFoto (Join-Path $AssetsDir $NomeDestino) -Force
        $LinkFoto = "[Ver Foto](assets/$NomeDestino)"
    }

    $NovaLinha = "| **$ID** | $Data | ``$CodSetor`` - $SetorNome | $Solicitante | $Solicitacao | $LinkFoto | **Aberto** |"
    
    $Conteudo = Get-Content $FilaFile -Raw -Encoding UTF8
    $Marcador = "| :--- | :--- | :--- | :--- | :--- | :--- | :--- |"
    $Conteudo = $Conteudo.Replace($Marcador, "$Marcador`r`n$NovaLinha")
    Set-Content $FilaFile $Conteudo -Encoding UTF8

    Write-Host "Chamado $ID registrado na fila unica com sucesso!" -ForegroundColor Green
}
elseif ($Opcao -eq "2") {
    $ID = Read-Host "Informe o ID do Chamado a concluir (ex: CH-001)"
    $DataEvolucao = Read-Host "Data da Conclusao / Evolucao (DD/MM/AAAA)"
    $Solucao = Read-Host "Descricao do servico executado"
    $FotoDepois = Read-Host "Caminho da foto DEPOIS (ou Enter para pular)"

    $Linhas = Get-Content $FilaFile -Encoding UTF8
    $LinhaAlvo = $Linhas | Where-Object { $_ -match "\|\s*\*\*$ID\*\*\s*\|" }

    if (-not $LinhaAlvo) {
        Write-Host "Chamado $ID nao encontrado na fila aberta." -ForegroundColor Red
        exit
    }

    $Colunas = $LinhaAlvo.Split("|") | ForEach-Object { $_.Trim() }
    # Colunas: [1]=ID, [2]=Data, [3]=Setor, [4]=Solicitante, [5]=Solicitacao, [6]=Foto
    $DataAbertura = $Colunas[2]
    $SetorCampo = $Colunas[3]
    $Solicitante = $Colunas[4]
    $Solicitacao = $Colunas[5]
    $FotoAntesRaw = $Colunas[6]

    if ($SetorCampo -match "(4\.\d{2})") {
        $CodSetor = $Matches[1]
    } else {
        $CodSetor = Read-Host "Codigo do setor nao identificado. Digite (ex: 4.05)"
    }

    $ArquivoSetor = Get-ChildItem -Path $SetoresDir -Filter "$CodSetor*.md" | Select-Object -First 1
    if (-not $ArquivoSetor) {
        Write-Host "Arquivo do setor $CodSetor nao encontrado em setores/." -ForegroundColor Red
        exit
    }

    # Ajusta caminho relativo da foto para dentro de setores/
    $EvidenciaAntes = $FotoAntesRaw -replace "\(assets/", "(../chamados/assets/"
    $EvidenciaDepois = ""
    if ($FotoDepois -and (Test-Path $FotoDepois)) {
        $Ext = [System.IO.Path]::GetExtension($FotoDepois)
        $NomeDepois = "${ID}_depois${Ext}"
        Copy-Item $FotoDepois (Join-Path $AssetsDir $NomeDepois) -Force
        $EvidenciaDepois = " \| [Depois](../chamados/assets/$NomeDepois)"
    }
    $EvidenciasFinal = "$EvidenciaAntes$EvidenciaDepois"

    # Remove da fila aberta
    $NovasLinhasFila = $Linhas | Where-Object { $_ -ne $LinhaAlvo }
    Set-Content $FilaFile $NovasLinhasFila -Encoding UTF8

    # Insere no topo do historico do setor (ordem decrescente por data de evolucao)
    $ConteudoSetor = Get-Content $ArquivoSetor.FullName -Raw -Encoding UTF8
    $CabecalhoHist = "## Histórico de Chamados Concluídos (Evolução Cronológica)"
    
    if ($ConteudoSetor -notmatch [regex]::Escape($CabecalhoHist)) {
        $BlocoInicial = @"

---

$CabecalhoHist

| Data Evolução | ID | Data Abertura | Solicitante | Solicitação | Serviço Executado | Evidências |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
"@
        $ConteudoSetor += $BlocoInicial
    }

    $LinhaSetor = "| **$DataEvolucao** | $ID | $DataAbertura | $Solicitante | $Solicitacao | $Solucao | $EvidenciasFinal |"
    $MarcadorSetor = "| :--- | :--- | :--- | :--- | :--- | :--- | :--- |"
    $ConteudoSetor = $ConteudoSetor.Replace($MarcadorSetor, "$MarcadorSetor`r`n$LinhaSetor")
    Set-Content $ArquivoSetor.FullName $ConteudoSetor -Encoding UTF8

    Write-Host "Chamado $ID concluido e movido para $($ArquivoSetor.Name)!" -ForegroundColor Green
}
