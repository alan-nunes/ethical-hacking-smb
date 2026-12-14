# Ethical Hacking na Prática: Ataques de Força Bruta a Credenciais Corporativas

> Desafio técnico de Ethical Hacking com foco em ataques de força bruta e password spraying contra o protocolo SMB, utilizando **Kali Linux** e **Metasploitable 2** em um ambiente de laboratório controlado.

## ⚠️ Aviso Legal e Ético

Todo o conteúdo deste repositório foi produzido **exclusivamente para fins educacionais**, em um **ambiente de laboratório isolado e controlado** (Kali Linux + Metasploitable 2, ambas máquinas virtuais de uso próprio).

- Nenhuma técnica aqui descrita deve ser aplicada contra sistemas, redes ou contas que não sejam de sua propriedade ou para os quais você não tenha autorização formal e por escrito.
- O uso dessas técnicas contra terceiros sem autorização constitui crime, previsto na Lei nº 12.737/2012 (Lei Carolina Dieckmann) e no Marco Civil da Internet (Lei nº 12.965/2014), além de legislações equivalentes em outros países.
- O Metasploitable 2 é um sistema **propositalmente vulnerável**, criado pela comunidade de segurança da informação exclusivamente para fins de treinamento e estudo.

## 🎯 Objetivo do Projeto

Compreender, na prática, como credenciais corporativas fracas ou mal gerenciadas podem ser exploradas por atacantes, utilizando ferramentas clássicas de força bruta para comprometer um serviço de compartilhamento de arquivos (SMB) mal configurado.

O fluxo de trabalho segue a lógica real de um teste de invasão (pentest):

1. Preparação do ambiente e da infraestrutura de ataque;
2. Levantamento de informações (enumeração);
3. Criação de wordlists de usuários e senhas;
4. Execução do ataque de força bruta / password spraying;
5. Validação do acesso obtido;
6. Análise crítica dos resultados e de medidas de mitigação.

## 🧩 Conteúdo Abordado (Videoaulas)

| # | Tema |
|---|------|
| 1 | Principais Tipos de Ataques |
| 2 | Password Spraying e Credential Stuffing |
| 3 | Hydra no Kali Linux |
| 4 | Ncrack no Kali Linux |
| 5 | John no Kali Linux |
| 6 | WPScan no Kali Linux |
| 7 | Patator no Kali Linux |
| 8 | Ambiente com Kali Linux e Metasploitable 2 |
| 9 | Alcançando a Máquina Vulnerável no Metasploitable 2 |
| 10 | Criando Arquivos de Usuários e Senhas Comuns |
| 11 | Ataques de Força Bruta em Formulários de Login Web |
| 12 | Criação de Wordlists |
| 13 | Utilizando o Medusa para Simular Combinações de Acesso |
| 14 | Ataque em Cadeia: Enumeração SMB e Password Spraying |
| 15 | Simulando um Cenário Corporativo Mal Configurado |
| 16 | Criando uma Lista de Usuários |

## 🛠️ Ferramentas Utilizadas

- **Kali Linux** — distribuição Linux voltada para testes de segurança e pentest.
- **Metasploitable 2** — máquina virtual intencionalmente vulnerável, usada como alvo de treino.
- **Medusa** — ferramenta de força bruta paralela, usada neste desafio contra o serviço SMB.
- **Hydra**, **Ncrack**, **Patator** — ferramentas alternativas de força bruta, usadas em outras etapas do curso para comparação de abordagens.
- **John the Ripper** — ferramenta de quebra de hashes de senha.
- **WPScan** — ferramenta de varredura de vulnerabilidades em sites WordPress.
- **smbclient** — cliente de linha de comando usado para validar o acesso obtido via SMB.
- **Nmap** (enumeração) — identificação de portas e serviços abertos na máquina alvo.

## 🗂️ Estrutura do Repositório

```
.
├── README.md                  # Este arquivo
├── wordlists/
│   ├── usuarios.txt           # Lista de usuários comuns para o ataque
│   └── senhas.txt             # Lista de senhas fracas/comuns para o ataque
├── scripts/
│   ├── enumerar_smb.sh        # Enumeração de compartilhamentos SMB com smbclient/nmap
│   └── ataque_medusa_smb.sh   # Execução do ataque de força bruta com Medusa
└── images/
    └── (capturas de tela do processo, numeradas por etapa)
```

## 🖥️ Montagem do Ambiente

1. Instale o **Kali Linux** e o **Metasploitable 2** como máquinas virtuais (VirtualBox ou VMware), na mesma rede interna (host-only ou NAT network), isolada da internet e de outras redes.
2. Confirme a conectividade entre as máquinas:
   ```bash
   ping <IP_do_Metasploitable2>
   ```
3. Faça o levantamento inicial dos serviços expostos:
   ```bash
   nmap -sV <IP_do_Metasploitable2>
   ```
   O serviço SMB normalmente aparece nas portas **139** e **445**.

## 🔑 Criação das Wordlists

As listas de usuários e senhas foram construídas com base em padrões comuns observados em ambientes corporativos mal configurados (nomes de usuário previsíveis, senhas padrão de fábrica, senhas fracas como "123456", "admin", "senha123" etc.). Veja os arquivos em [`wordlists/usuarios.txt`](wordlists/usuarios.txt) e [`wordlists/senhas.txt`](wordlists/senhas.txt).

## 💣 Execução do Ataque com Medusa (SMB)

Comando utilizado para o ataque de força bruta paralelo contra o serviço SMB:

```bash
medusa -h <IP_do_Metasploitable2> -U wordlists/usuarios.txt -P wordlists/senhas.txt -M smbnt -t 4
```

Parâmetros principais:
- `-h` → endereço IP do alvo;
- `-U` / `-P` → caminhos das wordlists de usuários e senhas;
- `-M smbnt` → módulo do Medusa específico para o protocolo SMB;
- `-t` → número de threads paralelas (tentativas simultâneas).

## ✅ Validação do Acesso Obtido

Após identificar uma combinação válida de usuário/senha, o acesso foi validado utilizando o `smbclient`:

```bash
smbclient -L //<IP_do_Metasploitable2> -U '<usuario>%<senha>'
```

Esse comando lista os compartilhamentos disponíveis, confirmando que a credencial encontrada realmente concede acesso ao sistema.

## 📸 Capturas de Tela

As evidências visuais de cada etapa (enumeração, execução do ataque, validação do acesso) estão organizadas na pasta [`/images`](images), numeradas na ordem em que o processo foi executado.

## 🧠 Análise Crítica

- **Por que ferramentas "clássicas" ainda importam:** mesmo com o avanço de IA e MFA (Múltiplo Fator de Autenticação), uma parte significativa dos sistemas corporativos ainda expõe serviços legados (como SMB) sem MFA, com senhas padrão não trocadas ou políticas de senha fracas. Ferramentas de força bruta continuam sendo eficazes nesses cenários.
- **Limitações em interfaces Web modernas:** formulários de login modernos costumam ter proteções como CAPTCHA, bloqueio por tentativas, rate limiting e MFA, o que reduz (mas não elimina) a eficácia de ataques de força bruta tradicionais.
- **Falsos-positivos:** ao rodar ataques de força bruta, é comum obter respostas que parecem indicar sucesso sem realmente conceder acesso (por exemplo, diferenças sutis de tempo de resposta ou mensagens de erro). A prática recomendada é sempre validar manualmente qualquer credencial encontrada, como feito aqui com o `smbclient`.
- **Mitigações recomendadas:** políticas de senha fortes, bloqueio de contas após tentativas falhas, MFA, segmentação de rede, desativação de serviços legados não utilizados e monitoramento de logs de autenticação.

## 👤 Autor

Desenvolvido por **Alan S. N.**
[LinkedIn](https://www.linkedin.com/in/alan-sn)

---

*Este material integra um desafio prático de Ethical Hacking e tem finalidade exclusivamente educacional.*
