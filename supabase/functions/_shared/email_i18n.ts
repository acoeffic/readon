// Textes des e-mails transactionnels (commentaire, demande d'ami), 6 langues.
import type { Lang } from './i18n.ts'

const S = (t: string) => `<strong style="color:#1a1a1a;">${t}</strong>`

interface CommentTx {
  subjectBook: (from: string, book: string) => string
  subjectNoBook: (from: string) => string
  headBook: (book: string) => string // HTML, après « {sender} »
  headNoBook: string
  headPrefix: (sender: string) => string // « X a<br> » (HTML)
  kicker: string
  hello: (name: string) => string
  body: string
  cta: string
  reader: string
  tagline: string
  footer: string
}
interface FriendTx {
  subject: (from: string) => string
  kicker: string
  headline: (sender: string) => string
  sub: string
  hello: (name: string) => string
  body: string
  cta: string
  decline: string
  unknownSender: string
  reader: string
  tagline: string
  footer: string
}

const EM = (b: string) => `<em style="font-style:italic;color:#6B988D;">${b}</em>`

export const COMMENT_TX: Record<Lang, CommentTx> = {
  fr: {
    subjectBook: (f, b) => `${f} a commenté ta lecture de « ${b} »`, subjectNoBook: (f) => `${f} a commenté ta session de lecture`,
    headPrefix: (s) => `${s} a<br>`, headBook: (b) => `commenté ta lecture de<br>${EM(b)}`, headNoBook: 'commenté ta session de lecture',
    kicker: 'Nouveau commentaire', hello: (n) => `Salut ${S(n)}&nbsp;!`, body: "Ouvre l'app pour répondre et continuer la discussion.",
    cta: 'Voir dans LexDay', reader: 'Lecteur', tagline: 'Lis. Partage. Reviens demain.',
    footer: "Tu reçois cet email car les notifications de commentaires sont activées sur LexDay.<br>Tu peux les désactiver dans les réglages de l'app.",
  },
  en: {
    subjectBook: (f, b) => `${f} commented on your reading of “${b}”`, subjectNoBook: (f) => `${f} commented on your reading session`,
    headPrefix: (s) => `${s}<br>`, headBook: (b) => `commented on your reading of<br>${EM(b)}`, headNoBook: 'commented on your reading session',
    kicker: 'New comment', hello: (n) => `Hi ${S(n)}!`, body: 'Open the app to reply and keep the conversation going.',
    cta: 'View in LexDay', reader: 'Reader', tagline: 'Read. Share. Come back tomorrow.',
    footer: 'You are receiving this email because comment notifications are enabled on LexDay.<br>You can turn them off in the app settings.',
  },
  es: {
    subjectBook: (f, b) => `${f} ha comentado tu lectura de «${b}»`, subjectNoBook: (f) => `${f} ha comentado tu sesión de lectura`,
    headPrefix: (s) => `${s} ha<br>`, headBook: (b) => `comentado tu lectura de<br>${EM(b)}`, headNoBook: 'comentado tu sesión de lectura',
    kicker: 'Nuevo comentario', hello: (n) => `¡Hola ${S(n)}!`, body: 'Abre la app para responder y seguir la conversación.',
    cta: 'Ver en LexDay', reader: 'Lector', tagline: 'Lee. Comparte. Vuelve mañana.',
    footer: 'Recibes este correo porque las notificaciones de comentarios están activadas en LexDay.<br>Puedes desactivarlas en los ajustes de la app.',
  },
  de: {
    subjectBook: (f, b) => `${f} hat deine Lektüre von „${b}“ kommentiert`, subjectNoBook: (f) => `${f} hat deine Lesesession kommentiert`,
    headPrefix: (s) => `${s} hat<br>`, headBook: (b) => `deine Lektüre von<br>${EM(b)} kommentiert`, headNoBook: 'deine Lesesession kommentiert',
    kicker: 'Neuer Kommentar', hello: (n) => `Hallo ${S(n)}!`, body: 'Öffne die App, um zu antworten und das Gespräch fortzusetzen.',
    cta: 'In LexDay ansehen', reader: 'Leser', tagline: 'Lies. Teile. Komm morgen wieder.',
    footer: 'Du erhältst diese E-Mail, weil Kommentar-Benachrichtigungen in LexDay aktiviert sind.<br>Du kannst sie in den App-Einstellungen deaktivieren.',
  },
  it: {
    subjectBook: (f, b) => `${f} ha commentato la tua lettura di «${b}»`, subjectNoBook: (f) => `${f} ha commentato la tua sessione di lettura`,
    headPrefix: (s) => `${s} ha<br>`, headBook: (b) => `commentato la tua lettura di<br>${EM(b)}`, headNoBook: 'commentato la tua sessione di lettura',
    kicker: 'Nuovo commento', hello: (n) => `Ciao ${S(n)}!`, body: "Apri l'app per rispondere e continuare la discussione.",
    cta: 'Vedi su LexDay', reader: 'Lettore', tagline: 'Leggi. Condividi. Torna domani.',
    footer: "Ricevi questa e-mail perché le notifiche dei commenti sono attive su LexDay.<br>Puoi disattivarle nelle impostazioni dell'app.",
  },
  pt: {
    subjectBook: (f, b) => `${f} comentou sua leitura de “${b}”`, subjectNoBook: (f) => `${f} comentou sua sessão de leitura`,
    headPrefix: (s) => `${s}<br>`, headBook: (b) => `comentou sua leitura de<br>${EM(b)}`, headNoBook: 'comentou sua sessão de leitura',
    kicker: 'Novo comentário', hello: (n) => `Oi ${S(n)}!`, body: 'Abra o app para responder e continuar a conversa.',
    cta: 'Ver no LexDay', reader: 'Leitor', tagline: 'Leia. Compartilhe. Volte amanhã.',
    footer: 'Você recebe este e-mail porque as notificações de comentários estão ativadas no LexDay.<br>Você pode desativá-las nos ajustes do app.',
  },
}

export const FRIEND_TX: Record<Lang, FriendTx> = {
  fr: {
    subject: (f) => `${f} veut t'ajouter comme ami sur LexDay`, kicker: "Nouvelle demande d'ami", headline: (s) => `${s} veut<br>te suivre sur LexDay`,
    sub: 'souhaite suivre tes lectures', hello: (n) => `Salut ${S(n)}&nbsp;!`,
    body: 'Accepte la demande pour partager vos lectures, commenter vos sessions et vous motiver mutuellement.',
    cta: 'Accepter la demande', decline: 'Refuser', unknownSender: 'Un lecteur', reader: 'Lecteur', tagline: 'Lis. Partage. Reviens demain.',
    footer: "Tu reçois cet email car les notifications sont activées sur LexDay.<br>Tu peux les désactiver dans les réglages de l'app.",
  },
  en: {
    subject: (f) => `${f} wants to add you as a friend on LexDay`, kicker: 'New friend request', headline: (s) => `${s} wants<br>to follow you on LexDay`,
    sub: 'wants to follow your reading', hello: (n) => `Hi ${S(n)}!`,
    body: 'Accept the request to share your reading, comment on each other’s sessions and keep each other motivated.',
    cta: 'Accept request', decline: 'Decline', unknownSender: 'A reader', reader: 'Reader', tagline: 'Read. Share. Come back tomorrow.',
    footer: 'You are receiving this email because notifications are enabled on LexDay.<br>You can turn them off in the app settings.',
  },
  es: {
    subject: (f) => `${f} quiere añadirte como amigo en LexDay`, kicker: 'Nueva solicitud de amistad', headline: (s) => `${s} quiere<br>seguirte en LexDay`,
    sub: 'quiere seguir tus lecturas', hello: (n) => `¡Hola ${S(n)}!`,
    body: 'Acepta la solicitud para compartir vuestras lecturas, comentar vuestras sesiones y motivaros mutuamente.',
    cta: 'Aceptar solicitud', decline: 'Rechazar', unknownSender: 'Un lector', reader: 'Lector', tagline: 'Lee. Comparte. Vuelve mañana.',
    footer: 'Recibes este correo porque las notificaciones están activadas en LexDay.<br>Puedes desactivarlas en los ajustes de la app.',
  },
  de: {
    subject: (f) => `${f} möchte dich bei LexDay als Freund hinzufügen`, kicker: 'Neue Freundschaftsanfrage', headline: (s) => `${s} möchte<br>dir auf LexDay folgen`,
    sub: 'möchte deine Lektüre verfolgen', hello: (n) => `Hallo ${S(n)}!`,
    body: 'Nimm die Anfrage an, um eure Lektüre zu teilen, Sessions zu kommentieren und euch gegenseitig zu motivieren.',
    cta: 'Anfrage annehmen', decline: 'Ablehnen', unknownSender: 'Ein Leser', reader: 'Leser', tagline: 'Lies. Teile. Komm morgen wieder.',
    footer: 'Du erhältst diese E-Mail, weil Benachrichtigungen in LexDay aktiviert sind.<br>Du kannst sie in den App-Einstellungen deaktivieren.',
  },
  it: {
    subject: (f) => `${f} vuole aggiungerti come amico su LexDay`, kicker: "Nuova richiesta d'amicizia", headline: (s) => `${s} vuole<br>seguirti su LexDay`,
    sub: 'vuole seguire le tue letture', hello: (n) => `Ciao ${S(n)}!`,
    body: 'Accetta la richiesta per condividere le vostre letture, commentare le sessioni e motivarvi a vicenda.',
    cta: 'Accetta la richiesta', decline: 'Rifiuta', unknownSender: 'Un lettore', reader: 'Lettore', tagline: 'Leggi. Condividi. Torna domani.',
    footer: "Ricevi questa e-mail perché le notifiche sono attive su LexDay.<br>Puoi disattivarle nelle impostazioni dell'app.",
  },
  pt: {
    subject: (f) => `${f} quer adicionar você como amigo no LexDay`, kicker: 'Novo pedido de amizade', headline: (s) => `${s} quer<br>seguir você no LexDay`,
    sub: 'quer acompanhar suas leituras', hello: (n) => `Oi ${S(n)}!`,
    body: 'Aceite o pedido para compartilhar suas leituras, comentar as sessões e se motivarem mutuamente.',
    cta: 'Aceitar pedido', decline: 'Recusar', unknownSender: 'Um leitor', reader: 'Leitor', tagline: 'Leia. Compartilhe. Volte amanhã.',
    footer: 'Você recebe este e-mail porque as notificações estão ativadas no LexDay.<br>Você pode desativá-las nos ajustes do app.',
  },
}
