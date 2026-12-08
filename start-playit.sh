#!/bin/bash
pgrep -x playitd >/dev/null && echo "playitd já está rodando" && exit 0
nohup playitd --socket-path ~/.config/playit_gg/playitd.sock --secret-path ~/.config/playit_gg/playit.toml > ~/.config/playit_gg/playitd.log 2>&1 &
echo "playitd iniciado"

# Dê permissão para ele:
#chmod +x start-playit.sh

#Rode ele:
#./start-playit.sh
