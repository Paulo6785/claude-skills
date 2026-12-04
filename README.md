# claude-skills

Repositório pessoal de skills para o Claude.

## Estrutura
```
skills/
  _template/                 modelo para novas skills
  <nome-da-skill>/SKILL.md   uma pasta por skill (+ scripts/, references/ se precisar)
scripts/
  validar.sh                 confere o frontmatter de todas as skills
  empacotar.sh <skill>       gera dist/<skill>.skill para instalar na conta
```

## Como criar uma skill
1. `cp -r skills/_template skills/minha-skill` e edite o `SKILL.md`.
2. `name` = nome da pasta, em kebab-case.
3. A `description` é o que faz o Claude decidir usar a skill: diga QUANDO ativar.
4. `./scripts/validar.sh`

## Dois modos de uso (não são a mesma coisa)
| Modo | O que faz | Como |
|---|---|---|
| Repo anexado à sessão | O Claude lê o `SKILL.md` do repo quando você manda (ex.: "use a skill X do meu repo") | Sessão com o repo anexado |
| Instalada na conta | O Claude decide sozinho quando usar, pela `description` | Gerar `.skill` ou salvar pelo cartão de proposta |

O repo sozinho não ativa nada automaticamente em chats que não o tenham anexado. Para ativação automática, a skill precisa estar instalada na conta.

## Regras
- Uma skill, um propósito. Skills largas demais disparam fora de hora.
- Cada skill lista "Quando NÃO usar" e "Armadilhas conhecidas".
- Sem segredos, senhas ou dados de clientes no repo.
