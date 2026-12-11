# linux-demo-unbutu — Informações do sistema estilo Ubuntu

Script em Bash que mostra informações do sistema como um Ubuntu faria:
nome/versão do sistema (lendo `/etc/os-release`), kernel, memória RAM,
espaço em disco e tempo ligado (uptime) — sempre com fallback quando
alguma fonte não existe. Somente leitura: nada é alterado.

## Como rodar

```bash
bash ubuntu_demo.sh
# ou
chmod +x ubuntu_demo.sh
./ubuntu_demo.sh
```

## O que ele coleta

- **Sistema:** `/etc/os-release` (`PRETTY_NAME`, `VERSION_ID`, `ID`) ou `uname`
- **Memória:** comando `free` ou `/proc/meminfo`
- **Disco:** `df -h /`
- **Uptime:** `uptime -p` ou `/proc/uptime`
