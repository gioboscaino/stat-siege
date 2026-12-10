# Stat Siege – L'assedio degli errori statistici

Un gioco didattico sulla statistica, in stile draft e auto-battler. I cattivi sono gli errori statistici più comuni (il campione di comodo, il p-hacking, il confondente, l'overfitting…), gli eroi sono i metodi e gli statistici che li smascherano.

**Gioca:** https://gioboscaino.github.io/stat-siege/

## Come si gioca

1. Scegli un mazzo di 4 eroi.
2. In ogni round tu e i cattivi scegliete a turno tre carte: nuove unità, potenziamenti, magie.
3. Gli eserciti si scontrano da soli. Ogni colpo è un'estrazione da una distribuzione (normale, Cauchy, chi-quadrato…).
4. Chi perde il round perde una vita. Dopo ogni round lo scontro viene rigiocato 100 volte per mostrare quanto ha contato il caso.

Quattro atti (la Biblioteca, il Casinò, la Serra, la Piattaforma), ognuno con il suo boss e un campione storico che aiuta il giocatore: Florence Nightingale, William Gosset, John Snow e Ada Lovelace.

Dentro il gioco, "Come funziona" spiega regole, simulazione e distribuzioni.

## Sul telefono

Il gioco si installa come un'app, con la sua icona, e si apre a tutto schermo.

- **Android (Chrome):** apri il sito, menu ⋮ → *Installa app* (o *Aggiungi a schermata Home*).
- **iPhone (Safari):** apri il sito, tasto Condividi → *Aggiungi alla schermata Home*. L'icona compare anche nella Libreria app.

## Note

- Il gioco è un'unica pagina HTML, senza installazione. Le immagini sono nella cartella `assets`.
- Fuori da claude.ai, classifica e profili sono salvati su Supabase. Chi sceglie un nome imposta anche una password: con nome e password può riprendere la partita da un altro browser o dispositivo. Gli script `supabase.sql` e `supabase_account.sql` creano tabelle, regole di accesso, permessi e le due funzioni per registrarsi e riprendere la partita.

Created by Giovanni Boscaino
