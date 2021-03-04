Configurazione docker necessaria per poter applicare un hot-fix in produzione
- _in progress_


Step da seguire per applicare un hot-fix in produzione:
- recuperare dal docker compose di prod il tag dell'immagine correntemente in uso
- in git portarsi sul commit legato al tag git omonimo
- creare un nuovo branch il cui nome inizi con `hot-fix-`; è buona norma far seguire questo prefisso dal numero della issue interna cui l'hot fix è legato (ex. `hot-fix-issue-1234`).
- **non appena verrà pushato** questo branch, verrà scatenata una pipeline dedicata che creerà un'immagine con tag omonimo al nome del branch (ex. `hot-fix-issue-1234`)
- effettuare il rilascio come di consueto, andando ad aggiornare il tag della versione nel docker compose di **prod** e applicando il comando di `stack deploy ...`
- aprire una MR dal branch di hot fix verso il branch di release
- se possibile, mergiare direttamente da Gitlab, altrimenti eseguire il merge tramite command line. **Non rebasare il branch di hot-fix**
- aprire una MR dal branch release verso il branch master
- se possibile, mergiare direttamente da Gitlab, altrimenti eseguire il merge tramite command line (in questo caso sarà necessario abilitare il push sul branch master, modificando **temporaneamente** le impostazioni di gitlab: `Settings > Repository > Protected branches > branch master allow to push XXX`)
