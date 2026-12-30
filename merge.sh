#!/bin/bash

# Ativa a opção para não dar erro caso a pasta esteja vazia
shopt -s nullglob

# Captura todos os arquivos PDF da pasta
files=(*.pdf)

# Remove o arquivo de saída da lista (evita duplicar se rodar duas vezes)
files=(${files[@]/resultado_unido.pdf/})

# Verifica se existem arquivos para juntar
if [ ${#files[@]} -gt 0 ]; then
    echo "Arquivos encontrados: ${files[@]}"
    echo "Unindo PDFs..."
    pdfunite "${files[@]}" resultado_unido.pdf
    echo "✨ Sucesso! Arquivo 'resultado_unido.pdf' gerado."
else
    echo "❌ Nenhum arquivo PDF encontrado para unir."
fi
