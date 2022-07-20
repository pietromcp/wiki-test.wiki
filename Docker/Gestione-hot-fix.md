# Policy di sviluppo
Tutti i progetti più recenti seguono la policy di sviluppo aziendale secondo la quale branch e continuous integration sono organizzati come segue.
 * `master` è il branch di sviluppo.
 * Pushando su `release` viene creata una release che viene rilasciata automaticamente in ambiente di test.
 * La gestione delle release (es. promozione in ambiente di produzione) avviene tramite Octopus.

## Creazione di un hotfix
Per poter effettuare un hot-fix è necessario che venga creata una release senza passare dal branch `release`.
La nostra _convenzione_ prevede che pushando un branch il cui nome inizia con `hot-fix-` venga creata una release, senza che questa venga rilasciata automaticamente. 
Il numero di versione e il tag che verrà aggiunto al repo saranno del tipo `2022.0720.1143-hotfix` (questa "sintassi" rispetta la versione di [semver](https://semver.org/) consentita da Octopus).

### Step da seguire
- A partire dal punto in cui il repo è allineato con l'ambiente di produzione, creare un nuovo branch il cui nome inizi con `hot-fix-`
- **Quando il branch viene pushato** vengono create le immagini docker e il repo viene taggato con una versione del tipo `2022.0720.1143-hotfix`
- Dopo aver rilasciato in produzione la modifica, è necesario "riportarla" nei branch di sviluppo:
  - aprire una PR dal branch di hot fix verso il branch `release` (N.B. a questo punto verrà rilasciata automaticamente in test una nuova release contenente tutte le modifiche precedentemente presenti in ambiente di test più le modifiche contenute nel branch di hotfix) - **Il branch di hot fix non va rebasato, perciò questa PR non rispetterà il check sul rebase**
  - aprire una PR dal branch `release` verso il branch `master` - **Questa PR non rispetterà il check sul rebase**

### Action GitHub (per progetti recenti)
Per ottenere questo comportamento è sufficiente
 * aggiungere la seguente Action al repo:

   * Nome file: _deploy-hot-fix.yaml_
   * Codice (n.b. a scopo di esempio la Action riportata è quella di Caiman.Backend: i nomi delle immagini docker vanno adeguati):

```yaml
name: Create hot-fix release

on:
  push:
    branches:
      - 'hot-fix-*'

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
    - id: environment
      name: Configure environment
      run: |
        VERSION=`date '+%Y.%m%d.%H%M'`
        echo ::set-output name=version::${VERSION}-hotfix
    - name: Checkout repository
      uses: actions/checkout@v2
    - name: Configure Sonicwall certificate
      run: |
        echo "${{ secrets.NSA_SONICWALL_CERTIFICATE }}" > SonicWall_DPI-SSL_CA.cer
    - name: Set up Docker Buildx
      uses: docker/setup-buildx-action@v1
    - name: Login to ACR
      uses: docker/login-action@v1
      with:
        registry: nsaservizi.azurecr.io
        username: ${{ secrets.NSASERVIZI_CONTAINER_REGISTRY_USERNAME }}
        password: ${{ secrets.NSASERVIZI_CONTAINER_REGISTRY_PASSWORD }}
    - name: Build and push core image
      uses: docker/build-push-action@v2
      with:
        context: .
        file: Core.Dockerfile
        tags: |
          nsaservizi.azurecr.io/caiman/backend/core:${{ steps.environment.outputs.version }}
        push: true
    - name: Build and push mongo image
      uses: docker/build-push-action@v2
      with:
        context: .
        file: Mongo.Dockerfile
        tags: |
          nsaservizi.azurecr.io/caiman/backend/mongo:${{ steps.environment.outputs.version }}
        push: true
    - name: Build and push rabbitmq image
      uses: docker/build-push-action@v2
      with:
        context: .
        file: RabbitMQ.Dockerfile
        tags: |
          nsaservizi.azurecr.io/caiman/backend/rabbitmq:${{ steps.environment.outputs.version }}
        push: true
    - name: Install Octopus CLI
      uses: OctopusDeploy/install-octopus-cli-action@v1.1.8
      with:
        version: latest
    - name: Prepare package
      run: |
        for file in $(find find .octopus -name '*.docker-compose.yml') ; do
          sed -i 's/{IMAGE_TAG}/${{ steps.environment.outputs.version }}/g' ${file}
        done
        octo pack --id="Caiman.Backend" --format="Zip" --version="${{ steps.environment.outputs.version }}" --basePath="$GITHUB_WORKSPACE/.octopus" --outFolder="$GITHUB_WORKSPACE"
    - name: Push package
      uses: OctopusDeploy/push-package-action@v1.1.1
      with:
        server: ${{ secrets.NSA_OCTOPUS_SERVER_URL }}
        api_key: ${{ secrets.NSA_OCTOPUS_SERVER_APIKEY }}
        packages: "Caiman.Backend.${{ steps.environment.outputs.version }}.zip"
    - name: Create hot-fix release
      uses: OctopusDeploy/create-release-action@v1.1.2
      with:
        server: ${{ secrets.NSA_OCTOPUS_SERVER_URL }}
        api_key: ${{ secrets.NSA_OCTOPUS_SERVER_APIKEY }}
        project: "Caiman.Backend"
        release_number: "${{ steps.environment.outputs.version }}"
        package_version: "${{ steps.environment.outputs.version }}"
        progress: true
    - name: Create tag repository
      run: |
        git tag "${{ steps.environment.outputs.version }}"
        git push origin "${{ steps.environment.outputs.version }}"
```

 * Aggiornare le altre Action (solitamente `build.yaml` e `deploy.yaml`) in modo che non siano triggerate da branch il cui nome inizi per `hot-fix-`