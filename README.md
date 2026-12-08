# WhatsApp Desktop para Linux (Edição Otimizada em Português)

<div align="center">

![WhatsApp Linux](icons/whatsapp.svg)

**Cliente Desktop do WhatsApp para distribuições Linux com tradução completa para o Português do Brasil (pt-BR), integração nativa com o sistema, badge dinâmico de notificações e renderização vetorial de alta definição sem distorções.**

[![Linux](https://img.shields.io/badge/Plataforma-Linux-FCC624?logo=linux&logoColor=black)](#)
[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?logo=python&logoColor=white)](#)
[![PyQt6](https://img.shields.io/badge/Interface-PyQt6-41CD52?logo=qt&logoColor=white)](#)
[![Licença](https://img.shields.io/badge/Licen%C3%A7a-GPLv3-blue.svg)](LICENSE)

</div>

---

## 🌟 Principais Recursos

- 🇧🇷 **Tradução Massiva para Português do Brasil (pt-BR)**:
  - **Interface Nativa**: Menus da barra de ferramentas, janelas de configurações, abas, diálogos de atalhos e tooltips totalmente traduzidos.
  - **WhatsApp Web (DOM / Navegador)**: Injeção de locale nativo no `DocumentCreation` e tradutor contínuo no `DocumentReady`, traduzindo campos de busca, abas de filtro, menus de contexto, rodapés de criptografia e botões.
- 🎨 **Ícones Vetoriais Otimizados e Nítidos**:
  - **Menu da Janela / Barra de Título (KWin/CSD)**: Ícone exclusivo de alto contraste e preenchimento perfeito em miniaturas (16px a 24px), garantindo nitidez sem serrilhado ou compressão em temas escuros e claros.
  - **Bandeja do Sistema (Systray)**: Logo ampliado e nítido (ícones em vários tamanhos, renderizados em super-sampling 8x) com badge vermelho pequeno no canto superior direito mostrando o número de mensagens.
  - **Barra de Tarefas / Dock**: Ícone limpo, sem o badge azul do Plasma (o contador do Qt/Unity é desativado e o WhatsApp é excluído dos badges de notificações não lidas).
  - **Lançador do painel com contador (KDE Plasma 6)**: widget `WhatsApp com contador` (`plasma/br.cambrith.whatsappbadge`) que substitui o lançador comum e mostra um balão vermelho compacto (~11 px, número Inter Bold centralizado com respiro até a borda) no canto superior direito, lido pelo D-Bus `br.cambrith.WhatsAppBadge`.
- 🚀 **Inicia com o sistema, escondido**: o instalador cria um autostart (`--hideStart`) que abre o app só na bandeja, sem abrir a janela.
- 🔕 **Respeita o Não Perturbe do KDE**: com o modo ativo, o balão some e **só o som de notificação de mensagens** é bloqueado (sons curtos, sem loop e sem clique recente, em `<audio>` e Web Audio); áudios de voz, vídeos e o toque de chamadas continuam funcionando. As notificações nativas também pedem `suppress-sound` ao Plasma.
- 🚫 **Livre de Distrações**:
  - Remoção completa de banners e telas de solicitação de apoio/doação do backend ZapZap.
  - Rebranding 100% limpo com nome oficial "WhatsApp".
- ⚡ **Desempenho e Leveza**:
  - Renderização direta via `QSvgRenderer` com *super-sampling* 8x em memória, garantindo bordas suaves e anti-aliasing de nível gráfico profissional.

---

## 📋 Pré-requisitos

Para executar este projeto, certifique-se de que sua distribuição possui o Python e o pacote base do ZapZap instalados:

### No Arch Linux / Manjaro:
```bash
sudo pacman -S python python-pyqt6 python-pyqt6-webengine
paru -S zapzap
```

### No Ubuntu / Debian / Pop!_OS:
```bash
sudo apt update
sudo apt install python3 python3-pyqt6 python3-pyqt6.qtwebengine
# Certifique-se de ter o pacote zapzap instalado via repositório ou flatpak
```

### No Fedora:
```bash
sudo dnf install python3 python3-qt6 python3-qt6-webengine
```

---

## 🚀 Instalação Rápida

Clone o repositório e execute o instalador automatizado:

```bash
git clone https://github.com/Cambrith/whatsapp-desktop-linux.git
cd whatsapp-desktop-linux
./install.sh
```

O script cuidará de:
1. Copiar o executável otimizado para `~/.local/bin/whatsapp`.
2. Instalar os ícones vetoriais em `~/.local/share/icons/`.
3. Criar e registrar o atalho `whatsapp.desktop` em `~/.local/share/applications/`.
4. Atualizar os bancos de dados de ícones e aplicativos do seu ambiente gráfico (KDE Plasma, GNOME, XFCE, etc.).

---

## 💻 Como Usar

- **Pelo Menu de Aplicativos**: Procure por **WhatsApp** no menu Iniciar/Kickoff.
- **Pelo Terminal**: Execute:
  ```bash
  whatsapp
  ```

---

## 📂 Estrutura do Repositório

```text
whatsapp-desktop-linux/
├── bin/
│   └── whatsapp                # Script executável do launcher com os patches
├── desktop/
│   └── whatsapp.desktop        # Entrada de aplicativo .desktop do padrão FreeDesktop
├── plasma/
│   └── br.cambrith.whatsappbadge/  # Widget do painel com balão de não lidas (Plasma 6)
├── icons/
│   ├── whatsapp.svg            # Ícone vetorial oficial
│   └── whatsapp-window.svg     # Ícone otimizado para a janela do aplicativo
├── install.sh                  # Script de instalação automatizada
├── uninstall.sh                # Script de desinstalação
├── LICENSE                     # Licença GNU General Public License v3.0
└── README.md                   # Documentação do projeto
```

---

## 🗑️ Desinstalação

Caso queira remover as configurações instaladas:

```bash
./uninstall.sh
```

---

## 📄 Licença

Distribuído sob a licença [GPL-3.0](LICENSE). Consulte o arquivo `LICENSE` para mais informações.
