Per l'esecuzione in locale del cluster K8s e delle immagini docker dei vari progetti bisogna installare e configurare `minikube`, ovvero un cluster K8s, singolo nodo, da utilizzare come host per i container.  

Per poter "comunicare" con K8s, sia esso in locale, su server on-premise o sul cloud, si utlizza una `cli` denomiata `kubectl`. Anch'essa deve essere installata e configurata per poter eseguire i comandi verso l'istanza di `minikube`.

Per l'installazione di `kubectl` e `minikube` si possono seguire le rispettive guide che si trovano a questi url:
*  kubectl: https://kubernetes.io/docs/tasks/tools/install-kubectl/
*  minikube: https://kubernetes.io/docs/tasks/tools/install-minikube/

Qualora si utilizzi [`asdf`](https://github.com/asdf-vm/asdf) come version manager, ci sono i rispettivi plugin:
*  kubectl: https://github.com/Banno/asdf-kubectl
*  minikube: https://github.com/alvarobp/asdf-minikube

Una volta installati `kubectl` e `minikube` eseguire il seguente comando per verificare che tutto sia stato installato e configurato correttamente:

```
kubectl config get-contexts
```

Il risultato dovrebbe essere simile al seguente:

```
CURRENT   NAME               CLUSTER            AUTHINFO                                        NAMESPACE
*         minikube           minikube           minikube                                
```

Potrebbero presentarsi altre righe, qualora fosse stato configurata la connessione a quelche altro cluster.

Eseguendo il comando:

```
kubectl get nodes
```

Il risultato dovrebbe essere simile al seguente:

```
NAME       STATUS   ROLES    AGE   VERSION
minikube   Ready    master   14d   v1.14.1
```

Una volta terminata l'installazione e la configurazione di `kubectl` e `minikube` e' necessario abilitare `minikube` all'utilizzo del registro privato su cui vengono salvate le immagini docker dei progetti NSA. La connessione al `docker hub` pubblico non necessita alcuna configurazione.  
Il private registry utilizzato dai progetti NSA e' quello di gitlab, associato ad ogni repository.

Per prima cosa bisogna creare un token, associato al nostro utente gitlab che possa accedere al private repository contenente le immagini docker.  
Seguendo gli step descritti in questa [guida](https://docs.gitlab.com/ee/user/profile/personal_access_tokens.html) e abilitando lo scope `read_registry` si otterra' il token da utilizzare per abilitare l'accesso al registry da parte di `minikube`.

Una volta ottenuto il token e' necessario eseguire il seguente comando:

```
kubectl create secret docker-registry gitlab-registry --docker-server=registry.gitlab.com --docker-username=<your-name> --docker-password=<your-password>
```

dove:
*  `your-name` e' il nome utente utilizzato per la login a gitlab
*  `your-password` e' il token ottenuto allo step precedente

