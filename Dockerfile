FROM node:26-alpine@sha256:01355dab29982267565decbea1a3aa4a033dc5ab3452ad4df1fe412562b4bbbf
MAINTAINER "Stefan Walther"

ARG PORT=9696

ENV PORT=$PORT
ENV HOME /home

RUN mkdir -p $HOME
WORKDIR $HOME

COPY . /home

RUN npm install --quiet

EXPOSE $PORT

CMD ["npm", "run", "start"]
