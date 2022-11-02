Per poter permettere ai container docker in esecuzione di effettuare chiamate, all'esterno della LAN di NSA, utilizzando il protocollo HTTPS, e' necessario configurare opportunamente, all'interno del container stesso, la corretta _chain_ di certificati digitali.  

Il certificato digitale da aggiungere alla _chain_ di certificati installati di default, e' quello del firewall SonicWall, adottato da NSA. Per evitare di dover aggiungere ad ogni repository il certificato, in modo da renderlo disponibile nelle fasi di build/deploy dell'immagine, e' stata configurata una variabile `SONICWALL_CA` a livello di gruppo NSA (sezione Settings - CI/CD).

Per fare in modo che il certificato venga installato e configurato opportunamente nell'immagine docker risultante dal processo di build e' necessario modificare i file `.gitlab-ci.yml` e i vari `Dockerfile` di progetto come riportato di seguito:

### .gitlab-ci.yml

Aggiungere nella sezione `before-script` il comando `echo "$SONICWALL_CA" > "$(pwd)/SonicWall_DPI-SSL_CA.cer"`

```
docker-dev:
  stage: build
  only:
    - master
  except:
    - tags
  image: docker:18.09
  services:
    - docker:18.09-dind
  before_script:
    - docker login registry.gitlab.com -u $CI_USERNAME -p $CI_TAG_UPLOAD_TOKEN
    - echo "$SONICWALL_CA" > "$(pwd)/SonicWall_DPI-SSL_CA.cer"
  script:
    - docker build -t $CORE_DOCKER_IMAGE_NAME:dev -f $CORE_DOCKERFILE .
    - docker push $CORE_DOCKER_IMAGE_NAME:dev
```

### Dockerfile

Aggiungere i comandi 
*  `COPY SonicWall_DPI-SSL_CA.cer /usr/local/share/ca-certificates/SonicWall_DPI-SSL_CA.crt ` 
*  `RUN update-ca-certificates`

```
...
# Build runtime image
FROM mcr.microsoft.com/dotnet/core/aspnet:2.2
COPY SonicWall_DPI-SSL_CA.cer /usr/local/share/ca-certificates/SonicWall_DPI-SSL_CA.crt 
RUN update-ca-certificates
WORKDIR /app
...
```

