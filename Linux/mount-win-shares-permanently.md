Il servizio `Neptune` utilizza il server `PRODFS01` come volume per lo storage dei documenti caricati.  

Le due directory a cui accede il servizio `Neptune`, a seconda dell'environment di esecuzione (`test` o `prod`) sono:
* F:\neptune\test
* F:\neptune\prod

Per ogni ambiente e' stato creato un utente locale, relativo al server `PRODFS01`, in modo da limitare gli accessi alle suddette directory:
* `neptunet / v3M3xN93W7GBhy5KQ64XQuCk6` per l'accesso alla folder `test`
* `neptunep / vQ8P9QqUY74q8rQDzs3Rjxf5C` per l'accesso alla folder `prod`

Per fare in modo che i container di `Neptune`, in qualunque nodo del cluster vengano messi in esecuzione, possano accedere alla relativa directory, e' necessario "montare" la directory di `PRODFS01` su ogni VM appartenente al nodo del cluster, opportunamente configurata a seconda che sia un nodo di test o un nodo di produzione.

Per un dettaglio sulla procedura si rimanda al seguente [link](https://wiki.ubuntu.com/MountWindowsSharesPermanently)

Nello specifico, lo script da eseguire, a seconda dell'ambiente di appartenenza, e' il seguente:

**Test**
```
sudo apt update
sudo apt-get install cifs-utils -y

sudo mkdir /mnt/prodfs01

echo "username=neptunet" >> prodfs01-credentials
echo "password=v3M3xN93W7GBhy5KQ64XQuCk6" >> prodfs01-credentials
sudo mv prodfs01-credentials /etc
sudo chown root:root /etc/prodfs01-credentials

echo "//PRODFS01.nsa.local/test       /mnt/prodfs01   cifs    credentials=/etc/prodfs01-credentials,file_mode=0777,dir_mode=0777      0 0" | sudo tee -a /etc/fstab

sudo mount -a
```

**Prod**
```
sudo apt update
sudo apt-get install cifs-utils -y

sudo mkdir /mnt/prodfs01

echo "username=neptunep" >> prodfs01-credentials
echo "password=vQ8P9QqUY74q8rQDzs3Rjxf5C" >> prodfs01-credentials
sudo mv prodfs01-credentials /etc
sudo chown root:root /etc/prodfs01-credentials

echo "//PRODFS01.nsa.local/prod       /mnt/prodfs01   cifs    credentials=/etc/prodfs01-credentials,file_mode=0777,dir_mode=0777      0 0" | sudo tee -a /etc/fstab

sudo mount -a
```


