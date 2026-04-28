# Script para conectar o repositório local ao GitHub
# Executar este script no terminal PowerShell dentro da pasta do projeto

Write-Host "Iniciando configuração do repositório remoto..." -ForegroundColor Cyan

# Define a URL do repositório
$remoteUrl = "https://github.com/Wesley238-cry/p2-dentista-.git"

# Verifica se o git está inicializado
if (!(Test-Path .git)) {
    git init
    Write-Host "Repositório Git inicializado." -ForegroundColor Green
}

# Verifica se o remote 'origin' já existe
$remotes = git remote
if ($remotes -contains "origin") {
    git remote set-url origin $remoteUrl
    Write-Host "URL do remote 'origin' atualizada." -ForegroundColor Yellow
} else {
    git remote add origin $remoteUrl
    Write-Host "Remote 'origin' adicionado." -ForegroundColor Green
}

# Configura a branch principal para 'main'
git branch -M main

Write-Host "`nConfiguração concluída!" -ForegroundColor Green
Write-Host "Para enviar os arquivos, execute:" -ForegroundColor White
Write-Host "git add ." -ForegroundColor Cyan
Write-Host "git commit -m 'Initial commit: Landing page Dr. Cardoso'" -ForegroundColor Cyan
Write-Host "git push -u origin main" -ForegroundColor Cyan
