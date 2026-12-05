# One-Page CaféSerra · LAB11 Projeto Cloud

**Disciplina:** Devops-LAB · UniSenai · Turma B
**Case 2:** Cafeicultura · Cooperativa CaféSerra
**Integrantes:** [Murilo Vincenzo Demarco de Sousa - RA: 26175138], [Matheus Raiano Santos - RA: 26174983], [Pedro Henrique Pereira Peciulis - RA: ]

## Objetivo
Publicar a one-page da cooperativa na AWS, com esteira de CI/CD e monitoramento.

## Arquitetura
GitHub → GitHub Actions (CI/CD) → SSH na EC2 (Ubuntu 24.04) → Docker (nginx servindo a página)

## Estrutura do repositório
| Arquivo | Função |
|---|---|
| `index.html` | One-page da CaféSerra |
| `Dockerfile` | Imagem nginx com a página |
| `entrypoint.sh` | Define o rótulo da instância no rodapé |
| `.github/workflows/pipeline.yml` | Pipeline de CI/CD |

## Como executar localmente
```bash
docker build -t onepage .
docker run -p 8080:80 -e INSTANCE_LABEL=local onepage
```
Acesse http://localhost:8080
