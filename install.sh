#!/usr/bin/env bash
# ==============================================================================
# Instalador do WhatsApp Desktop Linux (pt-BR)
# ==============================================================================
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # Sem cor

echo -e "${BLUE}======================================================${NC}"
echo -e "${GREEN}      Instalador do WhatsApp Desktop Linux (pt-BR)    ${NC}"
echo -e "${BLUE}======================================================${NC}"
echo ""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
ICON_DIR="$HOME/.local/share/icons"
APP_DIR="$HOME/.local/share/applications"

# 1. Garantir diretórios necessários
echo -e "${BLUE}[1/6]${NC} Criando diretórios do usuário..."
mkdir -p "$BIN_DIR" "$ICON_DIR" "$APP_DIR"

# 2. Copiar executável e garantir ambiente Python com zapzap + PyQt6
echo -e "${BLUE}[2/6]${NC} Instalando binário em $BIN_DIR..."
cp "$SCRIPT_DIR/bin/whatsapp" "$BIN_DIR/whatsapp"
chmod +x "$BIN_DIR/whatsapp"
# Criar link para zapzap para compatibilidade com chamadas existentes
ln -sf "$BIN_DIR/whatsapp" "$BIN_DIR/zapzap"

VENV_DIR="$HOME/.local/share/whatsapp-venv"
if ! python3 -c "import zapzap, PyQt6.QtWebEngineWidgets" >/dev/null 2>&1; then
    echo -e "${YELLOW}      zapzap/PyQt6 não encontrados no Python do sistema; configurando venv em $VENV_DIR...${NC}"
    if [ ! -x "$VENV_DIR/bin/python" ]; then
        python3 -m venv --system-site-packages "$VENV_DIR"
    fi
    if ! "$VENV_DIR/bin/python" -c "import zapzap, PyQt6.QtWebEngineWidgets" >/dev/null 2>&1; then
        "$VENV_DIR/bin/pip" install --upgrade pip
        "$VENV_DIR/bin/pip" install zapzap PyQt6 PyQt6-WebEngine
    fi
    sed -i "1s|^#!.*|#!$VENV_DIR/bin/python|" "$BIN_DIR/whatsapp"
fi

# 3. Copiar ícones
echo -e "${BLUE}[3/6]${NC} Instalando ícones em $ICON_DIR..."
cp "$SCRIPT_DIR/icons/whatsapp.svg" "$ICON_DIR/whatsapp.svg"
cp "$SCRIPT_DIR/icons/whatsapp-window.svg" "$ICON_DIR/whatsapp-window.svg"

# 4. Copiar atalho desktop
echo -e "${BLUE}[4/6]${NC} Instalando atalho de aplicativo em $APP_DIR..."
cp "$SCRIPT_DIR/desktop/whatsapp.desktop" "$APP_DIR/whatsapp.desktop"
cp "$SCRIPT_DIR/desktop/whatsapp.desktop" "$APP_DIR/zapzap.desktop"

# Inicialização automática (abre escondido na bandeja do sistema)
mkdir -p "$HOME/.config/autostart"
cp "$SCRIPT_DIR/desktop/whatsapp-autostart.desktop" "$HOME/.config/autostart/whatsapp.desktop"

# 5. KDE Plasma: lançador com balão vermelho e dock sem badge azul
if command -v plasmashell >/dev/null 2>&1; then
    echo -e "${BLUE}[5/6]${NC} Instalando o lançador com contador para o painel do Plasma..."
    PLASMOID_DIR="$HOME/.local/share/plasma/plasmoids/br.cambrith.whatsappbadge"
    rm -rf "$PLASMOID_DIR"
    mkdir -p "$(dirname "$PLASMOID_DIR")"
    cp -r "$SCRIPT_DIR/plasma/br.cambrith.whatsappbadge" "$PLASMOID_DIR"
    # Sem contador de notificações não lidas (azul) no gerenciador de tarefas
    if command -v kwriteconfig6 >/dev/null 2>&1; then
        for app in whatsapp com.rtosta.zapzap; do
            kwriteconfig6 --file plasmanotifyrc --group Applications --group "$app" --key ShowBadges false
        done
    fi
    echo -e "      Adicione o widget ${YELLOW}WhatsApp com contador${NC} ao painel (Editar modo > Adicionar widgets)."
fi

# 6. Atualizar caches do sistema
echo -e "${BLUE}[6/6]${NC} Atualizando bancos de dados de desktop e ícones..."
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APP_DIR" 2>/dev/null || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -f -t "$ICON_DIR" 2>/dev/null || true
fi

echo ""
echo -e "${GREEN}✔ Instalação concluída com sucesso!${NC}"
echo -e "Você já pode abrir o WhatsApp pelo menu de aplicativos ou executando ${YELLOW}whatsapp${NC} no terminal."
