// Testi legali in italiano (Italia / UE): informativa sulla privacy, condizioni d’uso, note legali.
// Basato su legal_content_es.dart, adattato al GDPR / Codice Privacy (Garante) e con il trattamento tramite IA (OpenAI).
// ⚠️ Si raccomanda una revisione legale prima della pubblicazione.

import 'legal_document_page.dart';

const LegalDoc kPrivacyPolicyIt = LegalDoc(
  subtitle: 'Ultimo aggiornamento: 13 dicembre 2026',
  sections: [
    LegalSection('1. Titolare del trattamento', [
      LegalBlock.p('I dati personali raccolti tramite l’app **LexDay** sono trattati da:'),
      LegalBlock.ul([
        '**Società**: LexDay SAS (società francese per azioni semplificata)',
        '**Sede legale**: 60 rue François 1er, 75008 Parigi, Francia',
        '**Registro delle imprese**: RCS Paris 101 652 329',
        '**Contatto**: hello@lexday.fr',
      ]),
      LegalBlock.p('Trattiamo i dati personali in conformità al Regolamento generale sulla protezione dei dati dell’UE (**GDPR**) e, per gli utenti in Italia, al Codice in materia di protezione dei dati personali (D.Lgs. 196/2003, come modificato dal D.Lgs. 101/2018).'),
    ]),
    LegalSection('2. Dati personali che raccogliamo', [
      LegalBlock.p('Quando usi LexDay possiamo raccogliere i seguenti dati.'),
      LegalBlock.h3('2.1 Dati che ci fornisci direttamente'),
      LegalBlock.ul([
        'Indirizzo email',
        'Nome utente / pseudonimo',
        'Foto del profilo (facoltativa)',
        'Contenuti che pubblichi (registrazioni di lettura, annotazioni scritte o vocali, commenti, recensioni, interazioni)',
      ]),
      LegalBlock.h3('2.2 Dati relativi all’uso dell’app'),
      LegalBlock.ul([
        'Libri che segui o salvi (titolo, autore, ISBN, copertina)',
        'Attività di lettura (sessioni, durate, progressi, cronologia)',
        'Partecipazione a sfide, badge o classifiche',
        'Le tue preferenze (promemoria, notifiche, lingua)',
      ]),
      LegalBlock.h3('2.3 Dati accessibili tramite le autorizzazioni del dispositivo'),
      LegalBlock.p('Con il tuo consenso esplicito, richiesto la prima volta che usi la funzione interessata, l’app può accedere a:'),
      LegalBlock.ul([
        '**Fotocamera** — per fotografare le copertine dei libri, scansionare i codici a barre ISBN, fotografare brani o scansionare la tua libreria. Il riconoscimento del testo avviene sul tuo dispositivo (Google ML Kit). Quando usi la scansione di copertine o scaffali, l’immagine viene inviata al nostro fornitore di IA (vedi la sezione 6) per identificare i libri.',
        '**Microfono** — per registrare annotazioni vocali legate alla tua lettura. Le registrazioni sono salvate nel tuo account LexDay. Se usi la trascrizione, l’audio viene inviato al nostro fornitore di IA (vedi la sezione 6) per essere trascritto e riassunto.',
        '**Posizione** — solo per la funzione «librerie vicine». La tua posizione GPS non viene memorizzata sui nostri server.',
        '**Contatti** — solo se chiedi di invitare o trovare amici su LexDay. Nessun dato dei contatti viene inviato senza una tua azione esplicita.',
        '**Foto / contenuti multimediali** — per scegliere un’immagine dalla galleria o salvare una scheda di condivisione generata dall’app.',
        '**Notifiche** — per inviarti promemoria di lettura e notifiche dell’app.',
      ]),
      LegalBlock.h3('2.4 Dati tecnici'),
      LegalBlock.ul([
        'Tipo di dispositivo e sistema operativo',
        'Indirizzo IP (raccolto in modo indiretto)',
        'Identificatori tecnici necessari al servizio (token per le notifiche push, identificatore anonimo di installazione)',
        'Log tecnici necessari al funzionamento e alla sicurezza',
        'Eventi di utilizzo aggregati e pseudonimizzati (schermate visitate, funzioni usate) per migliorare il prodotto',
      ]),
      LegalBlock.h3('2.5 Dati di pagamento'),
      LegalBlock.p('L’app offre abbonamenti a pagamento. Le transazioni sono gestite esclusivamente da Apple (App Store) e Google (Google Play Billing). LexDay non riceve i dati della tua carta né del tuo conto bancario. Il nostro fornitore RevenueCat riceve soltanto un identificatore pseudonimo dell’abbonamento e il suo stato (attivo, scaduto, ecc.) per gestire il tuo accesso alle funzioni premium.'),
    ]),
    LegalSection('3. Perché usiamo i tuoi dati', [
      LegalBlock.p('Usiamo i dati personali per le seguenti finalità:'),
      LegalBlock.ul([
        'Creare e gestire il tuo account, anche tramite Accedi con Apple o Google',
        'Offrire le funzioni di lettura, annotazione e statistiche',
        'Offrire le funzioni social (interazioni, sfide, classifiche)',
        'Offrire le funzioni di intelligenza artificiale che scegli di usare (consigli di lettura, assistente Muse, scheda di lettura, trascrizione delle note vocali, riconoscimento dei libri tramite foto)',
        'Moderare i contenuti pubblici (commenti, nomi utente, foto del profilo), in parte con strumenti automatizzati',
        'Gestire gli abbonamenti e l’accesso premium',
        'Inviare notifiche push (promemoria di lettura, comunicazioni di servizio)',
        'Migliorare l’esperienza d’uso tramite analisi pseudonimizzate',
        'Sicurezza e prevenzione degli abusi',
        'Comunicazioni relative al servizio',
      ]),
    ]),
    LegalSection('4. Basi giuridiche', [
      LegalBlock.p('Ci basiamo sulle seguenti basi giuridiche dell’articolo 6 del GDPR:'),
      LegalBlock.ul([
        '**Esecuzione di un contratto** (creare il tuo account, far funzionare l’app, gestire gli abbonamenti)',
        '**Consenso** (accesso a fotocamera, microfono, posizione e contatti; notifiche push; pubblicazione di contenuti pubblici; comunicazioni commerciali facoltative). Puoi revocarlo in qualsiasi momento.',
        '**Legittimo interesse** (sicurezza, prevenzione degli abusi, moderazione, miglioramento del servizio tramite analisi pseudonimizzate), che bilanciamo con i tuoi diritti e le tue libertà',
      ]),
    ]),
    LegalSection('5. Natura obbligatoria o facoltativa dei dati', [
      LegalBlock.ul([
        'I dati necessari per creare un account sono obbligatori',
        'Gli altri dati (profilo, contenuti, autorizzazioni di sistema) sono facoltativi',
        'Rifiutare un’autorizzazione di sistema non impedisce di usare l’app, ma può disattivare la funzione corrispondente',
      ]),
    ]),
    LegalSection('6. A chi comunichiamo i dati', [
      LegalBlock.p('I dati sono accessibili al personale autorizzato di LexDay SAS. Per fornire il servizio ci avvaliamo dei seguenti responsabili del trattamento, con contratti scritti conformi all’articolo 28 del GDPR:'),
      LegalBlock.ul([
        '**Supabase** (Supabase Inc., Stati Uniti) — database, autenticazione e archiviazione dei contenuti degli utenti. I dati sono ospitati nell’Unione europea (regione di Francoforte).',
        '**OpenAI** (OpenAI, L.L.C., Stati Uniti) — funzioni di intelligenza artificiale e moderazione. A seconda della funzione che usi, riceve: i tuoi messaggi all’assistente e i dati di lettura necessari per i consigli; il testo delle tue annotazioni per generare le schede di lettura; l’audio delle tue note vocali per trascriverle; le copertine o le foto degli scaffali che scansioni; e i commenti, i nomi utente e le foto del profilo pubblicati, per la moderazione automatizzata.',
        '**Google Firebase** (Google LLC, Stati Uniti) — notifiche push (Firebase Cloud Messaging) e servizi Google collegati.',
        '**RevenueCat** (RevenueCat Inc., Stati Uniti) — gestione degli abbonamenti e dei diritti premium.',
        '**PostHog** (PostHog Inc., Stati Uniti) — analisi di prodotto pseudonimizzate. Istanza ospitata nell’Unione europea.',
        '**Google Sign-In** e **Accedi con Apple** — fornitori di accesso facoltativi.',
        '**Resend** (Resend Inc., Stati Uniti) — email transazionali (conferma, reimpostazione della password).',
        '**Google Books API** e **Google Places API** — ricerca di libri e localizzazione delle librerie.',
        '**Notion** (Notion Labs Inc., Stati Uniti) — solo se attivi esplicitamente l’integrazione con Notion (esportazione delle annotazioni).',
      ]),
      LegalBlock.p('Non vendiamo dati personali a terzi né li usiamo per finalità pubblicitarie.'),
      LegalBlock.p('Quando usi l’assistente Muse o altre funzioni di IA, stai interagendo con un sistema di intelligenza artificiale e non con una persona. Le risposte possono contenere errori.'),
    ]),
    LegalSection('7. Trasferimenti internazionali', [
      LegalBlock.p('LexDay SAS ha sede in Francia, all’interno dello Spazio economico europeo.'),
      LegalBlock.p('Alcuni responsabili (OpenAI, Firebase, RevenueCat, PostHog, Resend, Notion) si trovano negli Stati Uniti. Questi trasferimenti sono tutelati, a seconda dei casi, da:'),
      LegalBlock.ul([
        'le **clausole contrattuali tipo** della Commissione europea; oppure',
        'il **Quadro UE–USA per la protezione dei dati** (decisione di adeguatezza), quando il fornitore è certificato.',
      ]),
      LegalBlock.p('Ove possibile, l’hosting è configurato in regioni europee (Supabase Francoforte, PostHog UE).'),
    ]),
    LegalSection('8. Sicurezza', [
      LegalBlock.p('Applichiamo misure tecniche e organizzative per garantire:'),
      LegalBlock.ul([
        'La riservatezza (cifratura in transito con TLS, controllo degli accessi)',
        'L’integrità dei dati',
        'La sicurezza dei dati (backup periodici, isolamento per account)',
      ]),
    ]),
    LegalSection('9. Periodo di conservazione', [
      LegalBlock.p('I dati sono conservati:'),
      LegalBlock.ul([
        'Finché il tuo account è attivo',
        'Poi cancellati o anonimizzati entro 12 mesi dalla cancellazione dell’account',
      ]),
      LegalBlock.p('I log tecnici e i dati di analisi pseudonimizzati possono essere conservati per un periodo più breve (in genere 13 mesi) per motivi di sicurezza e di miglioramento del prodotto.'),
    ]),
    LegalSection('10. I tuoi diritti', [
      LegalBlock.p('Ai sensi del **GDPR** hai il diritto di:'),
      LegalBlock.ul([
        'Accedere ai tuoi dati',
        'Ottenere la rettifica dei dati inesatti',
        'Ottenere la cancellazione dei tuoi dati',
        'Limitare il trattamento',
        'Opporti al trattamento',
        'Portabilità dei dati',
        'Revocare il consenso in qualsiasi momento',
        'Non essere sottoposto a decisioni basate unicamente su un trattamento automatizzato che producano effetti giuridici significativi nei tuoi confronti (LexDay non prende decisioni di questo tipo; la moderazione automatizzata può essere riesaminata da una persona su richiesta)',
      ]),
      LegalBlock.p('Puoi esercitare questi diritti in qualsiasi momento scrivendo a hello@lexday.fr. Risponderemo entro un mese. L’esercizio dei diritti è, in linea di principio, gratuito.'),
    ]),
    LegalSection('11. Eliminazione dell’account', [
      LegalBlock.p('Puoi eliminare il tuo account in qualsiasi momento dall’app (nelle Impostazioni) o contattandoci.'),
      LegalBlock.p('L’eliminazione comporta la cancellazione o l’anonimizzazione dei dati associati, salvo che la legge ci obblighi a conservarli.'),
    ]),
    LegalSection('12. Identificatori tecnici e tecnologie simili', [
      LegalBlock.p('L’app utilizza i seguenti identificatori tecnici, necessari al suo funzionamento o alle analisi pseudonimizzate descritte sopra:'),
      LegalBlock.ul([
        'Token per le notifiche push (Firebase Cloud Messaging)',
        'Identificatore anonimo di installazione per le analisi di prodotto (PostHog)',
        'Identificatore di sessione sicuro per l’autenticazione',
      ]),
      LegalBlock.p('L’app non contiene cookie né tracker pubblicitari. Nessun dato è condiviso con terzi per finalità pubblicitarie.'),
    ]),
    LegalSection('13. Minori', [
      LegalBlock.p('LexDay non è destinata ai minori di 14 anni. Non raccogliamo consapevolmente dati personali di minori di 14 anni. Se ritieni che un minore ci abbia fornito dati personali, scrivi a hello@lexday.fr e li cancelleremo.'),
    ]),
    LegalSection('14. Modifiche a questa informativa', [
      LegalBlock.p('Possiamo aggiornare questa informativa in qualsiasi momento. Ti informeremo di eventuali modifiche rilevanti tramite l’app o via email.'),
    ]),
    LegalSection('15. Reclami', [
      LegalBlock.p('Se hai dubbi, scrivici prima a hello@lexday.fr così potremo cercare di risolverli. Hai inoltre il diritto di proporre reclamo all’autorità di controllo:'),
      LegalBlock.ul([
        '**Italia**: Garante per la protezione dei dati personali — www.garanteprivacy.it',
        '**Francia** (autorità del luogo del nostro stabilimento): CNIL — www.cnil.fr',
        '**Altro paese del SEE**: l’autorità di protezione dei dati del tuo paese di residenza',
      ]),
    ]),
  ],
);

const LegalDoc kTermsOfUseIt = LegalDoc(
  subtitle: 'App LexDay — in vigore dal 13 dicembre 2026',
  sections: [
    LegalSection('1. Oggetto', [
      LegalBlock.p('Le presenti Condizioni d’uso (le «Condizioni») disciplinano l’accesso e l’uso dell’app LexDay (l’«App») da parte degli utenti («Utente» o «tu»).'),
      LegalBlock.p('LexDay è un’app di club del libro social che ti permette di:'),
      LegalBlock.ul([
        'Tenere traccia delle tue letture,',
        'Condividere la tua attività di lettura,',
        'Interagire con altri utenti,',
        'Partecipare a sfide, badge e classifiche.',
      ]),
      LegalBlock.p('Usando l’App accetti integralmente le presenti Condizioni.'),
    ]),
    LegalSection('2. Editore', [
      LegalBlock.p('L’App è pubblicata da:'),
      LegalBlock.ul([
        'Società: LexDay SAS',
        'Forma giuridica: SAS (società per azioni semplificata)',
        'Capitale sociale: 1.000 €',
        'Sede legale: 60 rue François 1er, 75008 Parigi, Francia',
        'Registro delle imprese: RCS Paris 101 652 329',
        'Email: hello@lexday.fr',
      ]),
    ]),
    LegalSection('3. Accesso all’App', [
      LegalBlock.p('L’App è disponibile come app mobile e/o interfaccia web per chiunque abbia accesso a internet.'),
      LegalBlock.p('Ci impegniamo a offrire un accesso continuo ma non garantiamo una disponibilità permanente.'),
      LegalBlock.p('Possiamo:'),
      LegalBlock.ul([
        'Sospendere l’accesso per manutenzione,',
        'Modificare, interrompere o far evolvere in tutto o in parte le funzioni.',
      ]),
    ]),
    LegalSection('4. Il tuo account', [
      LegalBlock.p('Alcune funzioni richiedono la creazione di un account. Per crearlo devi avere almeno 14 anni.'),
      LegalBlock.p('Ti impegni a:'),
      LegalBlock.ul([
        'Fornire informazioni veritiere al momento della registrazione,',
        'Mantenere aggiornate le tue informazioni,',
        'Mantenere riservate le tue credenziali di accesso.',
      ]),
      LegalBlock.p('Ogni attività svolta da un account si presume compiuta dal suo titolare.'),
    ]),
    LegalSection('5. Funzioni', [
      LegalBlock.p('LexDay ti permette, tra l’altro, di:'),
      LegalBlock.ul([
        'Registrare le tue letture,',
        'Seguire i tuoi progressi di lettura,',
        'Pubblicare attività o commenti,',
        'Interagire con gli altri membri della community,',
        'Partecipare a sfide e classifiche,',
        'Usare funzioni di intelligenza artificiale (assistente Muse, consigli, schede di lettura, trascrizione). I risultati generati dall’IA hanno valore indicativo e possono contenere errori.',
      ]),
      LegalBlock.p('Possiamo modificare le funzioni in qualsiasi momento.'),
    ]),
    LegalSection('6. Abbonamenti e pagamenti', [
      LegalBlock.p('Alcune funzioni sono disponibili con un abbonamento a pagamento (LexDay Premium). Gli abbonamenti vengono acquistati, fatturati e gestiti tramite il tuo account Apple App Store o Google Play e sono soggetti alle condizioni di Apple o Google. I prezzi sono mostrati nella tua valuta locale prima dell’abbonamento.'),
      LegalBlock.p('Gli abbonamenti si rinnovano automaticamente fino alla disdetta. Puoi disdire in qualsiasi momento nelle impostazioni degli abbonamenti di App Store o Google Play, almeno 24 ore prima della fine del periodo in corso. Le prove gratuite, quando offerte, sono descritte prima dell’abbonamento.'),
      LegalBlock.p('I rimborsi sono gestiti da Apple o Google secondo le rispettive politiche. Ciò non pregiudica i tuoi diritti di consumatore previsti dalla legge, incluso, ove applicabile, il diritto di recesso previsto dal Codice del consumo.'),
    ]),
    LegalSection('7. Il tuo comportamento', [
      LegalBlock.p('Ti impegni a comportarti con rispetto e correttezza.'),
      LegalBlock.p('Non devi:'),
      LegalBlock.ul([
        'Pubblicare contenuti illeciti, diffamatori, offensivi o che incitino all’odio,',
        'Impersonare altre persone,',
        'Usare l’App in modo contrario alla sua finalità sociale e culturale,',
        'Disturbare il corretto funzionamento dell’App.',
      ]),
      LegalBlock.p('Possiamo sospendere o eliminare qualsiasi account che violi queste regole. Puoi segnalare un contenuto dall’App stessa o scrivendo a hello@lexday.fr.'),
    ]),
    LegalSection('8. Contenuti che pubblichi', [
      LegalBlock.p('Sei l’unico responsabile dei contenuti che pubblichi (testi, commenti, recensioni, dati di lettura).'),
      LegalBlock.p('Pubblicando contenuti su LexDay ci concedi una licenza non esclusiva, gratuita e mondiale, per tutta la durata della tutela legale, per ospitare, mostrare e promuovere i contenuti in relazione all’App.'),
      LegalBlock.p('Confermi di disporre dei diritti necessari sui contenuti che pubblichi.'),
    ]),
    LegalSection('9. Responsabilità', [
      LegalBlock.p('L’App è fornita «così com’è», nei limiti consentiti dalla legge.'),
      LegalBlock.p('Fatto salvo il paragrafo seguente, non rispondiamo di:'),
      LegalBlock.ul([
        'Interruzioni del servizio,',
        'Errori od omissioni,',
        'Conseguenze dell’uso di informazioni condivise da altri Utenti.',
      ]),
      LegalBlock.p('Sei l’unico responsabile dell’uso che fai dell’App e delle tue interazioni con la community.'),
      LegalBlock.p('Nulla nelle presenti Condizioni esclude o limita la nostra responsabilità nei casi in cui la legge non lo consente, né pregiudica i tuoi diritti di consumatore previsti dalla legge (compresi quelli del Codice del consumo se risiedi in Italia).'),
    ]),
    LegalSection('10. Proprietà intellettuale', [
      LegalBlock.p('L’App LexDay, compresi nome, interfaccia, codice, struttura ed elementi grafici, è protetta dalla normativa sulla proprietà intellettuale.'),
      LegalBlock.p('È severamente vietata qualsiasi riproduzione o utilizzo non autorizzati.'),
    ]),
    LegalSection('11. Dati personali', [
      LegalBlock.p('Rispettiamo la normativa applicabile in materia di protezione dei dati, in particolare il GDPR e il Codice in materia di protezione dei dati personali.'),
      LegalBlock.p('Il modo in cui raccogliamo e trattiamo i dati è spiegato nella nostra Informativa sulla privacy, disponibile nell’App.'),
    ]),
    LegalSection('12. Durata e cessazione', [
      LegalBlock.p('Le presenti Condizioni si applicano a tempo indeterminato.'),
      LegalBlock.p('Puoi eliminare il tuo account in qualsiasi momento.'),
      LegalBlock.p('Possiamo sospendere o eliminare un account in caso di violazione delle presenti Condizioni.'),
    ]),
    LegalSection('13. Modifica delle Condizioni', [
      LegalBlock.p('Possiamo modificare le presenti Condizioni in qualsiasi momento. Le nuove versioni si applicano dalla loro pubblicazione; ti informeremo delle modifiche rilevanti tramite l’App o via email.'),
    ]),
    LegalSection('14. Legge applicabile e foro competente', [
      LegalBlock.p('Le presenti Condizioni sono regolate dalla legge francese.'),
      LegalBlock.p('Se sei un consumatore, ciò non ti priva della tutela garantita dalle norme imperative di protezione dei consumatori del paese in cui risiedi. Se risiedi in Italia, puoi agire davanti ai giudici del luogo della tua residenza o del tuo domicilio; negli altri casi, in mancanza di una soluzione amichevole, saranno competenti i tribunali del luogo della nostra sede legale.'),
    ]),
    LegalSection('15. Contatti', [
      LegalBlock.p('Per qualsiasi domanda sulle presenti Condizioni: hello@lexday.fr'),
    ]),
  ],
);

const LegalDoc kLegalNoticeIt = LegalDoc(
  subtitle: 'Ultimo aggiornamento: 13 dicembre 2026',
  sections: [
    LegalSection('Editore dell’app', [
      LegalBlock.ul([
        'Denominazione sociale: LexDay SAS',
        'Forma giuridica: SAS (società per azioni semplificata)',
        'Capitale sociale: 1.000 €',
        'Sede legale: 60 rue François 1er, 75008 Parigi, Francia',
        'Registro delle imprese: RCS Paris – 101 652 329',
        'Email di contatto: hello@lexday.fr',
      ]),
    ]),
    LegalSection('Hosting', [
      LegalBlock.p('Hosting del sito web: Vercel Inc., 440 N Barranca Avenue #4133, Covina, CA 91723, Stati Uniti — privacy@vercel.com'),
      LegalBlock.p('Hosting dei dati dell’app: Supabase Inc. (dati ospitati nell’Unione europea, regione di Francoforte) — support@supabase.io'),
      LegalBlock.p('L’elenco completo dei fornitori che trattano dati personali è riportato nella nostra Informativa sulla privacy.'),
    ]),
    LegalSection('Proprietà intellettuale', [
      LegalBlock.p('L’intera app LexDay, compresi testi, grafica, loghi, interfacce, funzioni e codice sorgente, è protetta dalla normativa sulla proprietà intellettuale.'),
      LegalBlock.p('È severamente vietata qualsiasi riproduzione, rappresentazione, modifica o utilizzo, totale o parziale, senza autorizzazione preventiva.'),
    ]),
    LegalSection('Dati personali', [
      LegalBlock.p('I dati personali degli utenti sono trattati in conformità alla normativa applicabile, in particolare il GDPR e il Codice in materia di protezione dei dati personali.'),
      LegalBlock.p('Il modo in cui raccogliamo e trattiamo i dati è spiegato nella nostra Informativa sulla privacy, disponibile nell’app.'),
    ]),
    LegalSection('Responsabilità', [
      LegalBlock.p('Poniamo ogni ragionevole cura affinché le informazioni pubblicate tramite l’app LexDay siano esatte e aggiornate. Non rispondiamo di errori, omissioni o indisponibilità temporanee del servizio, salvo i casi in cui la legge non consenta di escludere la responsabilità.'),
    ]),
    LegalSection('Legge applicabile', [
      LegalBlock.p('Le presenti note legali sono regolate dalla legge francese, fatte salve le norme imperative di protezione dei consumatori del paese in cui risiedi.'),
    ]),
  ],
);
