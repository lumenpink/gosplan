# Especificação Técnica — Ticket #4
## Diretriz Estratégica de Conteinerização Universal de Serviços

### 1. Escopo e Propósito
Formalizar no GOSPLAN (Tier Estratégico v1.0.0) a cláusula universal de execução e distribuição conteinerizada para todo o ecossistema.

### 2. Diretrizes Mandatórias
1. **Obrigatoriedade Universal de Containers:** Todo e qualquer serviço, microsserviço, daemon, API ou backend do ecossistema DEVE ser executado e distribuído em containers compatíveis com OCI (Open Container Initiative).
2. **Independência do Sistema Operacional Hospedeiro:** É estritamente vedada a execução de serviços diretamente no host (bare-metal/systemd nativo) para evitar deriva de dependências e garantir portabilidade hermética entre nós.
3. **Isolamento e Segurança:** Apenas serviços expressamente destinados à recepção de eventos externos (como o Gossnab) podem expor portas públicas. Serviços de orquestração interna (como o Kombinat) operam confinados na rede privada como agentes unidirecionais.
