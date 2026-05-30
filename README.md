# Projeto Canará

Aplicação Haskell/Yesod sobre Monad Transformers.

## Telas

- `/` - introdução ao tema
- `/maybe-t` - falhas com `MaybeT`
- `/reader-t` - ambiente compartilhado com `ReaderT`
- `/state-t` - estado controlado com `StateT`
- `/composicao` - pilhas de transformers e `lift`
- `/banco` - exemplos persistidos em SQLite com Persistent

## Banco de dados

O projeto usa SQLite via Persistent. A configuração fica em `config/settings.yml`, e as entidades ficam em `config/models.persistentmodels`.

A tela `/banco` cria, atualiza e exclui exemplos na tabela `TransformerExample`.

## Como rodar

```bash
stack --work-dir .stack-work-codex build --fast
stack --work-dir .stack-work-codex exec -- Projeto-canara
```

Depois abra `http://localhost:3000`.

## Como testar

```bash
stack --work-dir .stack-work-codex test --fast
```
