# 📓 ARA 4469 · Curador · Diário de leitura

[![CI](https://github.com/allyxzs/ara4469/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4469/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4469/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4469/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4469/)

## Sobre
Agent local-first e trilíngue para **Diário de leitura** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 📓 Registro diário
- 📓 Registro de humor
- 📓 Coleção de citações
- 📓 Resumo do mês

## Print
![ARA 4469 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4469 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não reproduz textos protegidos além de citações breves que você mesmo adicionar.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4469.cr` with specs in `spec/ara4469_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
