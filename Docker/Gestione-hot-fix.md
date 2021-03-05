### Step da seguire per applicare un hot-fix in produzione:
- recuperare dal docker compose di prod il tag dell'immagine correntemente in uso
- in git portarsi sul commit legato al tag git omonimo
- creare un nuovo branch il cui nome inizi con `hot-fix-`; è buona norma far seguire questo prefisso dal numero della issue interna cui l'hot fix è legato (ex. `hot-fix-issue-1234`).
- **non appena verrà pushato** questo branch (vedi la sezione [configurazione pipeline](#pipeline)), verrà scatenata una pipeline dedicata che creerà un'immagine con tag omonimo al nome del branch (ex. `hot-fix-issue-1234`)
- effettuare il rilascio come di consueto, andando ad aggiornare il tag della versione nel docker compose di **prod** e applicando il comando di `stack deploy ...`
- aprire una MR dal branch di hot fix verso il branch di release
- se possibile, mergiare direttamente da Gitlab, altrimenti eseguire il merge tramite command line. **Non rebasare il branch di hot-fix**
- aprire una MR dal branch release verso il branch master
- se possibile, mergiare direttamente da Gitlab, altrimenti eseguire il merge tramite command line (N.B. è necessario avere l'autorizzazione a pushare su master)

### Configurazione pipeline hot-fix
<a name="pipeline">

Riporto la configurazione (tratta dal progetto caiman) di due job aggiuntivi da definire per poter gestire una pipeline di creazione immagine dedicata ai branch di hot fix. I due job aggiuntivi che riporto sono la copia dei due job `docker` e `tag`, nei quali è stata cambiata la parte di `only` e di `script`, oltre alla definizione di un nuovo nome job. Per la parte di script, adeguare tale codice al progetto che si sta configurando.

```yml
docker-hot-fix:
  stage: release
  only:
    - /^hot-fix-.*$/i
  except:
    - tags
  image: docker:19.03.8
  services:
    - docker:19.03.8-dind
  before_script:
    - source variables
    - echo "$CI_TOKEN" | docker login registry.gitlab.com -u $CI_USERNAME --password-stdin
    - echo "$SONICWALL_CA" > "$(pwd)/SonicWall_DPI-SSL_CA.cer"
  script:
    - docker build -t $CORE_DOCKER_IMAGE_NAME:$CI_COMMIT_BRANCH -f $CORE_DOCKERFILE .
    - docker push $CORE_DOCKER_IMAGE_NAME:$CI_COMMIT_BRANCH
    - docker build -t $MONGO_DOCKER_IMAGE_NAME:$CI_COMMIT_BRANCH -f $MONGO_DOCKERFILE .
    - docker push $MONGO_DOCKER_IMAGE_NAME:$CI_COMMIT_BRANCH
    - docker build -t $RABBITMQ_DOCKER_IMAGE_NAME:$CI_COMMIT_BRANCH -f $RABBITMQ_DOCKERFILE .
    - docker push $RABBITMQ_DOCKER_IMAGE_NAME:$CI_COMMIT_BRANCH
```

```yml
tag-hot-fix:
  stage: release
  only:
    - /^hot-fix-.*$/i
  except:
    - tags
  image: alpine:20190408
  before_script:
    - source variables
    - apk add git
  script:
    - url_host=`git remote get-url origin | sed -e "s/https:\/\/gitlab-ci-token:.*@//g"`
    - git remote set-url origin "https://gitlab-ci-token:${CI_TOKEN}@${url_host}"
    - git tag $CI_COMMIT_BRANCH
    - git push origin $CI_COMMIT_BRANCH
```
