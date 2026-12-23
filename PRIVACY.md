# HWSuite Privacy Policy

_Last updated: December 23, 2026. Applies to the HWSuite desktop app (`HWSuite.Gui.exe`) and command-line tool (`hwsuite.exe`). Some features below exist only in newer versions._

_[Versão em português abaixo](#política-de-privacidade-do-hwsuite)._

**In short:** HWSuite works on your computer. It has no account, advertising, analytics or telemetry, and its developer does not receive your hardware inventory, sensor readings, logs or reports. It connects to the Internet only for the features listed below.

## Data HWSuite reads

To show, test and report on your computer, HWSuite reads:

- hardware and firmware details, including serial numbers, the system UUID and the computer name;
- Windows edition and version, driver versions, and startup programs;
- sensor readings (temperatures, voltages, clocks, fans, power) and drive health;
- network adapter and Wi-Fi details, including nearby networks when you use the Wi-Fi test;
- devices on your network, only if you add them for SNMP monitoring.

## Data HWSuite saves

Files are saved on your computer, or in the folder you choose:

| Data | Default location |
| --- | --- |
| Settings, including optional company and technician details for reports | `%LOCALAPPDATA%\HWSuite\settings.json` |
| Benchmark and Internet test results (without your public IP address) | `Documents\HWSuite` |
| Sensor logs (CSV), if you turn logging on | `Documents\HWSuite\logs` |
| Reports and their history files, which can contain computer names, serial numbers and client details you type | The folder you choose |
| Maintenance history and startup measurements | `Documents\HWSuite` |

The portable version keeps its data in an `HWSuite` folder next to the program when that folder is writable. Passwords for SNMP devices are encrypted with Windows data protection (DPAPI) for your Windows account.

## Internet connections

As with any connection, the service you reach sees your public IP address. HWSuite does not send your inventory, sensor readings, logs or reports to any of them.

| Feature | Connects to | When |
| --- | --- | --- |
| Update check | GitHub (sends the HWSuite version) | When the app starts, unless turned off in Settings; and when you ask |
| Update download | GitHub | When you choose to update |
| Live network panel | Pings your router and `1.1.1.1` (Cloudflare) once per second | While the Dashboard is the selected page, including in the notification area |
| Wi-Fi stability test | Pings your router and `1.1.1.1` | When you run it |
| Internet speed test | Cloudflare (`speed.cloudflare.com`) | When you run it |
| Internet speed test with M-Lab | Measurement Lab, which **publishes results together with your public IP address** as open data | Only after you give consent |
| PawnIO sensor driver | Windows Package Manager or GitHub | When you choose to install it |
| Windows and app updates, and Windows repair, in Maintenance | Windows Update, Microsoft Store and Windows Package Manager | When you run or schedule those tasks |
| SNMP monitoring | Only the devices you add | While HWSuite is running |
| "Submit result" (benchmark) | Opens a pre-filled GitHub page with processor, memory, scores and HWSuite version | Nothing is published until you review and submit it; it is then public |

These services follow their own policies: [GitHub](https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement), [Cloudflare](https://www.cloudflare.com/privacypolicy/), [Measurement Lab](https://www.measurementlab.net/privacy/) and [Microsoft](https://privacy.microsoft.com/privacystatement).

## Sharing

The developer does not collect, sell or share your data. A report, log or export leaves your computer only if you send it to someone.

## Retention and deletion

Saved files stay until you delete them; HWSuite does not upload them or keep a copy elsewhere. Uninstalling the app does not remove your settings, results, logs or reports. To delete everything, delete `%LOCALAPPDATA%\HWSuite`, `Documents\HWSuite` and any other folder you chose for logs or reports. For the portable version, delete the `HWSuite` folder next to the program.

## Your controls

- Turn the automatic update check off in Settings.
- Leave CSV logging off (the default), or choose its folder.
- Use `hwsuite report --redact` to remove serial numbers, the UUID and the computer name from a report before sharing it.
- Choose Cloudflare instead of M-Lab, or do not run the Internet test.
- Switch to another page to stop the Dashboard pings.

## Changes and contact

Changes to this policy are published in this file, with the full history on GitHub. Questions: [open an issue](https://github.com/aprodrigues31/HWSuite/issues). Issues are public, so do not include personal data.

---

# Política de Privacidade do HWSuite

_Atualizada em 23 de dezembro de 2026. Vale para o aplicativo (`HWSuite.Gui.exe`) e a linha de comando (`hwsuite.exe`). Alguns recursos existem só nas versões mais novas._

**Em resumo:** o HWSuite funciona no seu computador. Não tem conta, propaganda, análise de uso nem telemetria, e o desenvolvedor não recebe o inventário, as leituras dos sensores, os logs nem os relatórios. Ele só usa a internet nos recursos listados abaixo.

## O que o HWSuite lê

- dados do hardware e do firmware, inclusive números de série, UUID do sistema e nome do computador;
- edição e versão do Windows, versões dos drivers e programas que iniciam com o Windows;
- leituras dos sensores (temperaturas, tensões, clocks, ventoinhas, consumo) e saúde dos discos;
- dados do adaptador de rede e do Wi-Fi, inclusive as redes próximas quando você usa o teste de Wi-Fi;
- equipamentos da sua rede, só se você os cadastrar para monitoração por SNMP.

## O que o HWSuite grava

Os arquivos ficam no seu computador ou na pasta que você escolher:

| Dados | Local padrão |
| --- | --- |
| Configurações, inclusive os dados opcionais da empresa e do técnico para os relatórios | `%LOCALAPPDATA%\HWSuite\settings.json` |
| Resultados de benchmark e do teste de internet (sem o seu IP público) | `Documentos\HWSuite` |
| Log dos sensores (CSV), se você ligar | `Documentos\HWSuite\logs` |
| Relatórios e arquivos de histórico, que podem ter nome do computador, números de série e os dados do cliente que você digitar | A pasta que você escolher |
| Histórico de manutenção e medições da inicialização | `Documentos\HWSuite` |

A versão portátil guarda os dados numa pasta `HWSuite` ao lado do programa, quando é possível gravar ali. As senhas dos equipamentos SNMP são criptografadas pela proteção de dados do Windows (DPAPI) para a sua conta.

## Conexões com a internet

Como em qualquer conexão, o serviço acessado vê o seu IP público. O HWSuite não envia a nenhum deles o inventário, as leituras, os logs nem os relatórios.

| Recurso | Conecta com | Quando |
| --- | --- | --- |
| Aviso de versão nova | GitHub (envia a versão do HWSuite) | Ao abrir o aplicativo, se não estiver desligado em Configurações, e quando você pedir |
| Download da atualização | GitHub | Quando você escolher atualizar |
| Rede ao vivo no Painel | Ping para o seu roteador e para `1.1.1.1` (Cloudflare), uma vez por segundo | Enquanto o Painel for a página selecionada, inclusive na área de notificação |
| Teste de estabilidade do Wi-Fi | Ping para o seu roteador e para `1.1.1.1` | Quando você fizer o teste |
| Teste de velocidade | Cloudflare (`speed.cloudflare.com`) | Quando você fizer o teste |
| Teste de velocidade com o M-Lab | Measurement Lab, que **publica os resultados com o seu IP público** como dados abertos | Só depois do seu consentimento |
| Driver de sensores PawnIO | Windows Package Manager ou GitHub | Quando você escolher instalar |
| Atualização do Windows e dos aplicativos, e reparo do Windows, na Manutenção | Windows Update, Microsoft Store e Windows Package Manager | Quando você executar ou agendar essas tarefas |
| Monitoração por SNMP | Só os equipamentos que você cadastrar | Enquanto o HWSuite estiver aberto |
| "Enviar resultado" (benchmark) | Abre uma página do GitHub já preenchida com processador, memória, notas e versão do HWSuite | Nada é publicado até você revisar e enviar; depois disso, fica público |

Esses serviços seguem as próprias políticas, com os links na versão em inglês acima.

## Compartilhamento

O desenvolvedor não coleta, vende nem compartilha os seus dados. Um relatório, log ou exportação só sai do computador se você enviar a alguém.

## Por quanto tempo ficam e como apagar

Os arquivos ficam até você apagar; o HWSuite não os envia nem guarda cópia em outro lugar. Desinstalar o aplicativo não apaga configurações, resultados, logs nem relatórios. Para apagar tudo, apague `%LOCALAPPDATA%\HWSuite`, `Documentos\HWSuite` e as outras pastas que você tiver escolhido. Na versão portátil, apague a pasta `HWSuite` ao lado do programa.

## O que você controla

- Desligar o aviso automático de versão nova em Configurações.
- Deixar o log CSV desligado (é o padrão) ou escolher a pasta dele.
- Usar `hwsuite report --redact` para tirar números de série, UUID e nome do computador do relatório antes de compartilhar.
- Escolher a Cloudflare em vez do M-Lab, ou não fazer o teste de internet.
- Mudar para outra página para parar os pings do Painel.

## Mudanças e contato

As mudanças desta política são publicadas neste arquivo, com o histórico completo no GitHub. Dúvidas: [abra uma issue](https://github.com/aprodrigues31/HWSuite/issues). As issues são públicas, então não inclua dados pessoais.
