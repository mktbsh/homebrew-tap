---
title: Manage Formula releases with maltmill
date: 2026-08-10T23:06:27+09:00
status: accepted
agent_model: OpenAI Codex GPT-5
---

# Manage Formula releases with maltmill

## Context

gyazoctlのFormula更新は、GitHub Releaseの取得、checksum検証、Formula生成を専用Ruby scriptとworkflowで実装している。maltmillはGitHub ReleaseからFormulaのversion、URL、checksumを更新できる。

## Decision

- `maltmill -w -asset '\.tar\.gz$' Formula/gyazoctl.rb`をgyazoctl Formulaの更新経路とする。
- v0.1.1を`arm64`と`amd64` assetの初回baselineとする。
- Formula固有のinstall、test、macOS minimum versionはFormulaに保持する。
- maltmillが必要とする明示的versionだけを`brew audit --except version`の対象とし、binary versionは`brew test`で検証する。
- scheduled workflowは更新後にaudit、install、testし、成功した場合だけtap自身の`GITHUB_TOKEN`で`main`へcommitする。

## Consequences

gyazoctl専用Formula rendererとrelease解析処理を削除できる。新しいarchitectureやFormula固有の挙動はFormula側で管理する。
