FROM node:24

RUN npm install -g @github/copilot

USER node
WORKDIR /home/node

COPY inputrc .inputrc

RUN <<EOT
mkdir -p /home/node/.copilot
EOT

ENTRYPOINT [ "copilot", "--allow-all" ]
