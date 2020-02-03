L'attuale configurazione prevede una replica di tipo **asincrona** dei database protetti tramite *Availability Groups*. Questo tipo di replica permette un ***failover*** solo di tipo **manuale** in quanto le modifiche apportate da una transazione alla copia primaria di un database potrebbero non essere ancora state replicate e consolidate in una o più copie secondarie e quindi si potrebbe avere una perdita delle stesse.

Si tratta di uno scenario tipicamente di *Disaster Recovery* dove qualcuno (tipicamente il DBA) deve fare una valutazione relativa alla perdita delle modifiche e decidere se procedere o se tentare prima altre attività di ripristino dell'operatività della copia primaria del database.

Tuttavia, impostando temporaneamente la replica di tipo **sincrona** è possibile effettuare un ***failover*** controllato senza perdere eventuali modifiche.

**Failover manuale pianificato (per manutenzione)**

**Failover manuale non pianificato (con perdita dati)**