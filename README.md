# 🏘️ ARA 5768 · Guide · Neighborhood Memory

[![CI](https://github.com/allyxzs/ara5768/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5768/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5768/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5768/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5768/)

## About
A local-first, trilingual memory agent for **Neighborhood Memory** in the **Guide** role. Record moments and build the retrospective.

- 🏘️ Neighborhood Memory map
- 🏘️ Neighborhood Memory diary
- 🏘️ Neighborhood Memory questions
- 🏘️ Neighborhood Memory next steps

## Screenshot
![ARA 5768 screenshot](docs/screenshot.png)

## Demo
![ARA 5768 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: keep originals safe and respect privacy and rights over family archives.

## Development
Crystal is the primary language: the tested core lives in `src/ara5768.cr` with specs in `spec/ara5768_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
