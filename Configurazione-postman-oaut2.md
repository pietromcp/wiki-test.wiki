Per poter invocare da Postman le api di un progetto con autenticazione gestita da Azure (B2C o Active Directory) è necessario configurare i parametri del tab _Authorization_.  

I parametri da valorizzare sono:
- _Type_ = OAuth2.0

- _Header Prefix_ = Bearer

- _Token Name_ = {nome a scelta}

- _Grant Type_ = Implicit

- _Callback URL_ = https://getpostman.com/postman

- _Auth URL_ = {varia in base al tenant}. È composto da {tenant}.b2clogin.com/{tenant}.onmicrosoft.com/oauth2/v2.0/authorize?p={politica di autenticazione impostata sull'applicazione}     
            Per le api di Caiman il valore è `https://testnsaservizi.b2clogin.com/testnsaservizi.onmicrosoft.com/oauth2/v2.0/authorize?p=B2C_1_SignInAndSignUp`      
            Per le api di Boa/Taipan il valore è `https://nsaservizi.b2clogin.com/nsaservizi.onmicrosoft.com/oauth2/v2.0/authorize?p=B2C_1_SignInAndSignUp`

- _Client ID_ = {valore del client id configurato per l'applicazione Postman nel tenant}         
                Per le api di Caiman il valore è `2c9195bd-87db-42c8-a9ac-20482c75d06e`.      
                Per le api di Boa/Taipan il valore è `540552e4-f777-411f-9477-ccaae07eeaac`. 

- _Scope_ = {varia in base all'applicazione}. È composto da: {tenant}.onmicrosoft.com/{nome applicazione backend}/user_impersonation     
            Per le api di Caiman il valore è `https://testnsaservizi.onmicrosoft.com/caiman-backend/user_impersonation`          
            Per le api di Boa il valore è `https://nsaservizi.onmicrosoft.com/boa-backend-test/user_impersonation`       
            Per le api di Taipan il valore è `https://nsaservizi.onmicrosoft.com/taipan-backend-test/user_impersonation`
 
Riporto esempio di configurazione di Postman per api di Caiman    
[[/uploads/68f3530f3c83082592ca2792c0e8133b/image.png|image]]

# Procedura di impostazione del token

Cliccare sul pulsante _Get new access token_ e accedere alla pagina di login da cui poter effettuare l'autenticazione con il proprio utente (stesso utente utilizzato per accedere all'applicazione).    
Se la procedura di login termina correttamente, compare un pop up con il token generato. 
Selezionare il bottone _Use token_ in modo che Postman aggiunga il token nel header della richiesta. 

[[/uploads/c7486e5f8e9dfb9794f4e47a4abb2625/image.png|image]]

Il token in uso è visualizzato nel parametro _Access Token_.

Il token ha una validità temporale.
Per poter aggiornare il token ripetere la procedura sopra descritta.

Ulteriori dettagli possono essere recuperati nella documentazione ufficiale di Postman: https://learning.postman.com/docs/sending-requests/authorization/#oauth-20/.