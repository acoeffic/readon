// Textes de push de send-reengagement, localisés (fr/en/es/de/it/pt).
// Règle : on ne parle jamais de flow à un inscrit qui n'a jamais lu, et le
// dernier message d'activation assume de laisser l'utilisateur tranquille.
import type { Lang, TitleBody } from '../_shared/i18n.ts'

interface Msgs {
  lostLong: (n: number) => TitleBody
  lostMid: (n: number) => TitleBody
  lostShort: (n: number, book: string | null) => TitleBody
  flowLong: (book: string | null) => TitleBody
  flowMid: (book: string | null) => TitleBody
  flowShort: (book: string | null) => TitleBody
  actBook3: (book: string) => TitleBody
  actBook2: (book: string) => TitleBody
  actBook1: (book: string, recent: boolean) => TitleBody
  act3: () => TitleBody
  act2: () => TitleBody
  act1: () => TitleBody
  fin1: (finished: string, next: string) => TitleBody
  fin2: (finished: string) => TitleBody
}

const fr: Msgs = {
  lostLong: (n) => ({ title: `📚 Ton flow de ${n} jours t'attend toujours`, body: 'Reprends quand tu veux — une seule page suffit pour repartir.' }),
  lostMid: (n) => ({ title: `🔥 Tu avais un flow de ${n} jours !`, body: 'Ça se reconstruit vite. Et si tu repartais ce soir ?' }),
  lostShort: (n, b) => ({ title: `📖 Ton flow de ${n} jours s'est mis en pause`, body: b ? `Reprends « ${b} » et relance ta série.` : "Quelques pages aujourd'hui et c'est reparti." }),
  flowLong: (b) => ({ title: '📚 Et si on reprenait la lecture ?', body: b ? `« ${b} » n'attend que toi.` : 'Ton prochain chapitre est à portée de main.' }),
  flowMid: (b) => ({ title: '📖 Ça fait un moment !', body: b ? `Reprends « ${b} » là où tu t'es arrêté.` : "Reprends ta lecture là où tu t'es arrêté." }),
  flowShort: (b) => ({ title: "📖 Ton livre t'attend", body: b ? `Quelques pages de « ${b} » aujourd'hui ?` : "Prends un moment pour lire quelques pages aujourd'hui." }),
  actBook3: (b) => ({ title: '📚 Pas le bon moment ?', body: `« ${b} » reste dans ta bibliothèque. On arrête de te relancer — reviens quand tu veux.` }),
  actBook2: (b) => ({ title: `📖 « ${b} » n'a pas bougé`, body: "Une session de 5 minutes suffit pour t'y remettre. On chronomètre le reste." }),
  actBook1: (b, r) => ({ title: `📖 « ${b} » t'attend`, body: `${r ? 'Hier' : "L'autre jour"} tu l'as ajouté — 5 minutes de lecture ce soir ? Lance ta première session, on chronomètre le reste.` }),
  act3: () => ({ title: '📚 On te laisse tranquille', body: "Si l'envie revient : un livre scanné et tu peux commencer." }),
  act2: () => ({ title: '📚 Ajoute le livre que tu lis', body: 'Scanne sa couverture, et LexDay chronomètre ta prochaine lecture.' }),
  act1: () => ({ title: '📚 Quel livre lis-tu en ce moment ?', body: 'Ajoute-le en 10 secondes pour démarrer ta première session.' }),
  fin1: (f, n) => ({ title: `📖 Après « ${f} », on enchaîne ?`, body: `« ${n} » t'attend dans ta liste. Cinq minutes ce soir suffisent pour t'y mettre.` }),
  fin2: (f) => ({ title: `🎉 Bravo pour « ${f} » !`, body: 'Quel sera le prochain ? Ajoute-le et on chronomètre la suite.' }),
}

const en: Msgs = {
  lostLong: (n) => ({ title: `📚 Your ${n}-day flow is still waiting`, body: 'Come back whenever you like — a single page is enough to start again.' }),
  lostMid: (n) => ({ title: `🔥 You had a ${n}-day flow!`, body: 'It rebuilds fast. How about starting again tonight?' }),
  lostShort: (n, b) => ({ title: `📖 Your ${n}-day flow is on pause`, body: b ? `Pick up “${b}” and restart your streak.` : "A few pages today and you're back on track." }),
  flowLong: (b) => ({ title: '📚 Shall we get back to reading?', body: b ? `“${b}” is only waiting for you.` : 'Your next chapter is within reach.' }),
  flowMid: (b) => ({ title: "📖 It's been a while!", body: b ? `Pick up “${b}” where you left off.` : 'Pick up your reading where you left off.' }),
  flowShort: (b) => ({ title: '📖 Your book is waiting', body: b ? `A few pages of “${b}” today?` : 'Take a moment to read a few pages today.' }),
  actBook3: (b) => ({ title: '📚 Not the right time?', body: `“${b}” stays in your library. We'll stop nudging you — come back whenever you like.` }),
  actBook2: (b) => ({ title: `📖 “${b}” hasn't moved`, body: 'A 5-minute session is enough to get back into it. We time the rest.' }),
  actBook1: (b, r) => ({ title: `📖 “${b}” is waiting`, body: `You added it ${r ? 'yesterday' : 'the other day'} — 5 minutes of reading tonight? Start your first session, we'll time the rest.` }),
  act3: () => ({ title: "📚 We'll leave you in peace", body: 'If the urge comes back: scan a book and you can start.' }),
  act2: () => ({ title: '📚 Add the book you are reading', body: 'Scan its cover, and LexDay will time your next reading.' }),
  act1: () => ({ title: '📚 What are you reading right now?', body: 'Add it in 10 seconds to start your first session.' }),
  fin1: (f, n) => ({ title: `📖 After “${f}”, what's next?`, body: `“${n}” is waiting in your list. Five minutes tonight is all it takes to get started.` }),
  fin2: (f) => ({ title: `🎉 Well done on “${f}”!`, body: "What will be next? Add it and we'll time what follows." }),
}

const es: Msgs = {
  lostLong: (n) => ({ title: `📚 Tu flow de ${n} días te sigue esperando`, body: 'Vuelve cuando quieras: una sola página basta para retomarlo.' }),
  lostMid: (n) => ({ title: `🔥 ¡Tenías un flow de ${n} días!`, body: 'Se reconstruye rápido. ¿Y si retomas esta noche?' }),
  lostShort: (n, b) => ({ title: `📖 Tu flow de ${n} días está en pausa`, body: b ? `Retoma «${b}» y reactiva tu racha.` : 'Unas páginas hoy y vuelves a la carga.' }),
  flowLong: (b) => ({ title: '📚 ¿Retomamos la lectura?', body: b ? `«${b}» solo te espera a ti.` : 'Tu próximo capítulo está al alcance de la mano.' }),
  flowMid: (b) => ({ title: '📖 ¡Hace tiempo!', body: b ? `Retoma «${b}» donde lo dejaste.` : 'Retoma tu lectura donde la dejaste.' }),
  flowShort: (b) => ({ title: '📖 Tu libro te espera', body: b ? `¿Unas páginas de «${b}» hoy?` : 'Tómate un momento para leer unas páginas hoy.' }),
  actBook3: (b) => ({ title: '📚 ¿No es el momento?', body: `«${b}» sigue en tu biblioteca. Dejamos de insistir: vuelve cuando quieras.` }),
  actBook2: (b) => ({ title: `📖 «${b}» sigue igual`, body: 'Una sesión de 5 minutos basta para retomarlo. Nosotros cronometramos el resto.' }),
  actBook1: (b, r) => ({ title: `📖 «${b}» te espera`, body: `Lo añadiste ${r ? 'ayer' : 'el otro día'}: ¿5 minutos de lectura esta noche? Inicia tu primera sesión, nosotros cronometramos el resto.` }),
  act3: () => ({ title: '📚 Te dejamos tranquilo', body: 'Si vuelven las ganas: escanea un libro y ya puedes empezar.' }),
  act2: () => ({ title: '📚 Añade el libro que estás leyendo', body: 'Escanea su portada y LexDay cronometrará tu próxima lectura.' }),
  act1: () => ({ title: '📚 ¿Qué libro estás leyendo ahora?', body: 'Añádelo en 10 segundos para empezar tu primera sesión.' }),
  fin1: (f, n) => ({ title: `📖 Después de «${f}», ¿seguimos?`, body: `«${n}» te espera en tu lista. Cinco minutos esta noche bastan para empezar.` }),
  fin2: (f) => ({ title: `🎉 ¡Bravo por «${f}»!`, body: '¿Cuál será el próximo? Añádelo y cronometramos lo que sigue.' }),
}

const de: Msgs = {
  lostLong: (n) => ({ title: `📚 Dein ${n}-Tage-Flow wartet noch auf dich`, body: 'Komm zurück, wann du magst – eine einzige Seite genügt für den Neustart.' }),
  lostMid: (n) => ({ title: `🔥 Du hattest einen ${n}-Tage-Flow!`, body: 'Er baut sich schnell wieder auf. Wie wäre es mit einem Neustart heute Abend?' }),
  lostShort: (n, b) => ({ title: `📖 Dein ${n}-Tage-Flow macht Pause`, body: b ? `Lies „${b}“ weiter und starte deine Serie neu.` : 'Ein paar Seiten heute, und es geht weiter.' }),
  flowLong: (b) => ({ title: '📚 Wollen wir wieder lesen?', body: b ? `„${b}“ wartet nur auf dich.` : 'Dein nächstes Kapitel ist nur einen Griff entfernt.' }),
  flowMid: (b) => ({ title: '📖 Das ist schon eine Weile her!', body: b ? `Lies „${b}“ dort weiter, wo du aufgehört hast.` : 'Lies dort weiter, wo du aufgehört hast.' }),
  flowShort: (b) => ({ title: '📖 Dein Buch wartet', body: b ? `Heute ein paar Seiten von „${b}“?` : 'Nimm dir einen Moment und lies heute ein paar Seiten.' }),
  actBook3: (b) => ({ title: '📚 Gerade nicht der richtige Moment?', body: `„${b}“ bleibt in deiner Bibliothek. Wir hören auf zu erinnern – komm zurück, wann du magst.` }),
  actBook2: (b) => ({ title: `📖 „${b}“ liegt noch da`, body: 'Eine 5-Minuten-Session reicht, um wieder reinzukommen. Den Rest stoppen wir.' }),
  actBook1: (b, r) => ({ title: `📖 „${b}“ wartet auf dich`, body: `Du hast es ${r ? 'gestern' : 'neulich'} hinzugefügt – 5 Minuten Lesen heute Abend? Starte deine erste Session, den Rest stoppen wir.` }),
  act3: () => ({ title: '📚 Wir lassen dich in Ruhe', body: 'Wenn die Lust zurückkommt: ein Buch scannen, und du kannst loslegen.' }),
  act2: () => ({ title: '📚 Füge das Buch hinzu, das du liest', body: 'Scanne das Cover, und LexDay stoppt deine nächste Lesezeit.' }),
  act1: () => ({ title: '📚 Welches Buch liest du gerade?', body: 'Füge es in 10 Sekunden hinzu, um deine erste Session zu starten.' }),
  fin1: (f, n) => ({ title: `📖 Nach „${f}“ – wie geht es weiter?`, body: `„${n}“ wartet in deiner Liste. Fünf Minuten heute Abend genügen für den Einstieg.` }),
  fin2: (f) => ({ title: `🎉 Bravo zu „${f}“!`, body: 'Was kommt als Nächstes? Füge es hinzu, und wir stoppen den Rest.' }),
}

const it: Msgs = {
  lostLong: (n) => ({ title: `📚 Il tuo flow di ${n} giorni ti aspetta ancora`, body: 'Riprendi quando vuoi: basta una sola pagina per ripartire.' }),
  lostMid: (n) => ({ title: `🔥 Avevi un flow di ${n} giorni!`, body: 'Si ricostruisce in fretta. E se ripartissi stasera?' }),
  lostShort: (n, b) => ({ title: `📖 Il tuo flow di ${n} giorni è in pausa`, body: b ? `Riprendi «${b}» e fai ripartire la tua serie.` : 'Qualche pagina oggi e si riparte.' }),
  flowLong: (b) => ({ title: '📚 Riprendiamo a leggere?', body: b ? `«${b}» aspetta solo te.` : 'Il tuo prossimo capitolo è a portata di mano.' }),
  flowMid: (b) => ({ title: '📖 È passato un po\' di tempo!', body: b ? `Riprendi «${b}» da dove ti eri fermato.` : 'Riprendi la tua lettura da dove ti eri fermato.' }),
  flowShort: (b) => ({ title: '📖 Il tuo libro ti aspetta', body: b ? `Qualche pagina di «${b}» oggi?` : 'Prenditi un momento per leggere qualche pagina oggi.' }),
  actBook3: (b) => ({ title: '📚 Non è il momento giusto?', body: `«${b}» resta nella tua libreria. Smettiamo di insistere: torna quando vuoi.` }),
  actBook2: (b) => ({ title: `📖 «${b}» è sempre lì`, body: 'Una sessione di 5 minuti basta per rimetterti in carreggiata. Al resto pensiamo noi.' }),
  actBook1: (b, r) => ({ title: `📖 «${b}» ti aspetta`, body: `Lo hai aggiunto ${r ? 'ieri' : "l'altro giorno"}: 5 minuti di lettura stasera? Avvia la tua prima sessione, al resto pensiamo noi.` }),
  act3: () => ({ title: '📚 Ti lasciamo in pace', body: 'Se torna la voglia: scansiona un libro e puoi iniziare.' }),
  act2: () => ({ title: '📚 Aggiungi il libro che stai leggendo', body: 'Scansiona la copertina e LexDay cronometrerà la tua prossima lettura.' }),
  act1: () => ({ title: '📚 Che libro stai leggendo in questo momento?', body: 'Aggiungilo in 10 secondi per iniziare la tua prima sessione.' }),
  fin1: (f, n) => ({ title: `📖 Dopo «${f}», si continua?`, body: `«${n}» ti aspetta nella tua lista. Bastano cinque minuti stasera per iniziare.` }),
  fin2: (f) => ({ title: `🎉 Bravo per «${f}»!`, body: 'Quale sarà il prossimo? Aggiungilo e cronometriamo il seguito.' }),
}

const pt: Msgs = {
  lostLong: (n) => ({ title: `📚 Seu flow de ${n} dias ainda está esperando`, body: 'Volte quando quiser — uma única página basta para recomeçar.' }),
  lostMid: (n) => ({ title: `🔥 Você tinha um flow de ${n} dias!`, body: 'Ele se reconstrói rápido. E se você recomeçasse hoje à noite?' }),
  lostShort: (n, b) => ({ title: `📖 Seu flow de ${n} dias está em pausa`, body: b ? `Retome “${b}” e reative sua sequência.` : 'Algumas páginas hoje e você volta ao ritmo.' }),
  flowLong: (b) => ({ title: '📚 Que tal voltar a ler?', body: b ? `“${b}” só está esperando por você.` : 'Seu próximo capítulo está ao alcance da mão.' }),
  flowMid: (b) => ({ title: '📖 Faz um tempo!', body: b ? `Retome “${b}” de onde você parou.` : 'Retome sua leitura de onde você parou.' }),
  flowShort: (b) => ({ title: '📖 Seu livro está esperando', body: b ? `Algumas páginas de “${b}” hoje?` : 'Reserve um momento para ler algumas páginas hoje.' }),
  actBook3: (b) => ({ title: '📚 Não é a hora certa?', body: `“${b}” continua na sua biblioteca. Vamos parar de insistir — volte quando quiser.` }),
  actBook2: (b) => ({ title: `📖 “${b}” continua do mesmo jeito`, body: 'Uma sessão de 5 minutos basta para retomar. A gente cronometra o resto.' }),
  actBook1: (b, r) => ({ title: `📖 “${b}” está esperando`, body: `Você o adicionou ${r ? 'ontem' : 'outro dia'} — 5 minutos de leitura hoje à noite? Comece sua primeira sessão, a gente cronometra o resto.` }),
  act3: () => ({ title: '📚 Vamos deixar você em paz', body: 'Se a vontade voltar: escaneie um livro e você já pode começar.' }),
  act2: () => ({ title: '📚 Adicione o livro que você está lendo', body: 'Escaneie a capa e o LexDay cronometra sua próxima leitura.' }),
  act1: () => ({ title: '📚 Que livro você está lendo agora?', body: 'Adicione-o em 10 segundos para começar sua primeira sessão.' }),
  fin1: (f, n) => ({ title: `📖 Depois de “${f}”, vamos continuar?`, body: `“${n}” está esperando na sua lista. Cinco minutos hoje à noite bastam para começar.` }),
  fin2: (f) => ({ title: `🎉 Parabéns por “${f}”!`, body: 'Qual será o próximo? Adicione-o e a gente cronometra o que vem depois.' }),
}

const MSGS: Record<Lang, Msgs> = { fr, en, es, de, it, pt }

export function buildMessage(lang: Lang, bucket: number, lostStreak: number, bookTitle: string | null): TitleBody {
  const m = MSGS[lang]
  if (lostStreak >= 3) {
    if (bucket >= 14) return m.lostLong(lostStreak)
    if (bucket >= 7) return m.lostMid(lostStreak)
    return m.lostShort(lostStreak, bookTitle)
  }
  if (bucket >= 14) return m.flowLong(bookTitle)
  if (bucket >= 7) return m.flowMid(bookTitle)
  return m.flowShort(bookTitle)
}

/** Indexé sur `step` (messages déjà envoyés), pas sur l'ancienneté du compte. */
export function buildActivationMessage(lang: Lang, step: number, bookTitle: string | null, daysSince: number): TitleBody {
  const m = MSGS[lang]
  if (bookTitle) {
    if (step >= 2) return m.actBook3(bookTitle)
    if (step === 1) return m.actBook2(bookTitle)
    return m.actBook1(bookTitle, daysSince <= 1)
  }
  if (step >= 2) return m.act3()
  if (step === 1) return m.act2()
  return m.act1()
}

export function buildFinishedBookMessage(lang: Lang, finishedTitle: string, nextTitle: string | null, clip: (t: string) => string): TitleBody {
  const m = MSGS[lang]
  return nextTitle ? m.fin1(clip(finishedTitle), clip(nextTitle)) : m.fin2(clip(finishedTitle))
}

// ── E-mail d'activation ──

export interface EmailTexts {
  subject: string
  kicker: string
  headline: string // HTML (titre déjà échappé)
  paragraph: string // HTML
  cta: string
  hello: string // « Salut <name> ! » (HTML, name déjà échappé)
  pending: string
  tagline: string
  footer: string // HTML
}

interface EmailDict {
  fallbackName: string
  hello: (name: string) => string
  pending: string
  tagline: string
  footer: string
  last: { subject: (t: string) => string; kicker: string; headline: (t: string) => string; paragraph: string; cta: string }
  second: { subject: (t: string) => string; kicker: string; headline: string; paragraph: (t: string) => string; cta: string }
  first: { subject: (t: string) => string; kicker: string; headline: string; paragraph: (t: string, recent: boolean) => string; cta: string }
}

const S = (t: string) => `<strong style="color:#1a1a1a;">${t}</strong>`

const EMAIL: Record<Lang, EmailDict> = {
  fr: {
    fallbackName: 'toi',
    hello: (n) => `Salut <strong style="color:#1a1a1a;">${n}</strong>&nbsp;!`,
    pending: '0 session · en attente',
    tagline: 'Lis. Partage. Reviens demain.',
    footer: "Tu reçois cet e-mail parce que tu as créé un compte LexDay et ajouté un livre.<br>Au maximum trois rappels, puis plus rien. Tu peux aussi désactiver les notifications dans les réglages de l'app.",
    last: {
      subject: (t) => `Pas le bon moment pour « ${t} » ?`, kicker: 'Dernier rappel',
      headline: (t) => `« ${t} »<br>reste dans ta bibliothèque`,
      paragraph: "On arrête de te relancer, promis. Si l'envie revient, ton livre t'attend au même endroit — et 5 minutes suffisent pour la première session.",
      cta: 'Reprendre quand je veux',
    },
    second: {
      subject: (t) => `« ${t} » n'a pas bougé`, kicker: 'Ta première session',
      headline: "Cinq minutes,<br>c'est tout ce qu'il faut",
      paragraph: (t) => `Tu as ajouté « ${S(t)} » mais tu n'as pas encore lancé de session. Ouvre l'app, appuie sur Lire, pose ton téléphone : LexDay chronomètre le reste.`,
      cta: 'Lire 5 minutes',
    },
    first: {
      subject: (t) => `« ${t} » t'attend`, kicker: 'Ta première session',
      headline: 'Et si tu lisais<br>5 minutes ce soir ?',
      paragraph: (t, r) => `${r ? 'Hier' : 'Il y a quelques jours'} tu as ajouté « ${S(t)} » dans LexDay. Il ne manque que la première session — 5 minutes suffisent, tu peux t'arrêter quand tu veux.`,
      cta: 'Lire 5 minutes maintenant',
    },
  },
  en: {
    fallbackName: 'there',
    hello: (n) => `Hi ${S(n)}!`,
    pending: '0 sessions · waiting',
    tagline: 'Read. Share. Come back tomorrow.',
    footer: 'You are receiving this email because you created a LexDay account and added a book.<br>At most three reminders, then nothing more. You can also turn off notifications in the app settings.',
    last: {
      subject: (t) => `Not the right time for “${t}”?`, kicker: 'Last reminder',
      headline: (t) => `“${t}”<br>stays in your library`,
      paragraph: "We'll stop nudging you, promise. If the urge comes back, your book is waiting in the same place — and 5 minutes is enough for the first session.",
      cta: 'Pick it up whenever I want',
    },
    second: {
      subject: (t) => `“${t}” hasn't moved`, kicker: 'Your first session',
      headline: "Five minutes,<br>that's all it takes",
      paragraph: (t) => `You added “${S(t)}” but haven't started a session yet. Open the app, tap Read, put your phone down: LexDay times the rest.`,
      cta: 'Read for 5 minutes',
    },
    first: {
      subject: (t) => `“${t}” is waiting`, kicker: 'Your first session',
      headline: 'How about reading<br>for 5 minutes tonight?',
      paragraph: (t, r) => `${r ? 'Yesterday' : 'A few days ago'} you added “${S(t)}” to LexDay. Only the first session is missing — 5 minutes is enough, and you can stop whenever you like.`,
      cta: 'Read 5 minutes now',
    },
  },
  es: {
    fallbackName: 'tú',
    hello: (n) => `¡Hola ${S(n)}!`,
    pending: '0 sesiones · en espera',
    tagline: 'Lee. Comparte. Vuelve mañana.',
    footer: 'Recibes este correo porque creaste una cuenta de LexDay y añadiste un libro.<br>Como máximo tres recordatorios y nada más. También puedes desactivar las notificaciones en los ajustes de la app.',
    last: {
      subject: (t) => `¿No es el momento para «${t}»?`, kicker: 'Último recordatorio',
      headline: (t) => `«${t}»<br>sigue en tu biblioteca`,
      paragraph: 'Dejamos de insistir, prometido. Si vuelven las ganas, tu libro te espera en el mismo sitio, y 5 minutos bastan para la primera sesión.',
      cta: 'Retomarlo cuando quiera',
    },
    second: {
      subject: (t) => `«${t}» sigue igual`, kicker: 'Tu primera sesión',
      headline: 'Cinco minutos,<br>es todo lo que hace falta',
      paragraph: (t) => `Añadiste «${S(t)}» pero aún no has iniciado una sesión. Abre la app, pulsa Leer, deja el móvil: LexDay cronometra el resto.`,
      cta: 'Leer 5 minutos',
    },
    first: {
      subject: (t) => `«${t}» te espera`, kicker: 'Tu primera sesión',
      headline: '¿Y si leyeras<br>5 minutos esta noche?',
      paragraph: (t, r) => `${r ? 'Ayer' : 'Hace unos días'} añadiste «${S(t)}» en LexDay. Solo falta la primera sesión: 5 minutos bastan y puedes parar cuando quieras.`,
      cta: 'Leer 5 minutos ahora',
    },
  },
  de: {
    fallbackName: 'du',
    hello: (n) => `Hallo ${S(n)}!`,
    pending: '0 Sessions · wartet',
    tagline: 'Lies. Teile. Komm morgen wieder.',
    footer: 'Du erhältst diese E-Mail, weil du ein LexDay-Konto erstellt und ein Buch hinzugefügt hast.<br>Höchstens drei Erinnerungen, dann nichts mehr. Du kannst Benachrichtigungen auch in den App-Einstellungen deaktivieren.',
    last: {
      subject: (t) => `Gerade nicht der richtige Moment für „${t}“?`, kicker: 'Letzte Erinnerung',
      headline: (t) => `„${t}“<br>bleibt in deiner Bibliothek`,
      paragraph: 'Wir hören auf zu erinnern, versprochen. Wenn die Lust zurückkommt, wartet dein Buch am selben Ort – und 5 Minuten genügen für die erste Session.',
      cta: 'Weiterlesen, wann ich will',
    },
    second: {
      subject: (t) => `„${t}“ liegt noch da`, kicker: 'Deine erste Session',
      headline: 'Fünf Minuten,<br>mehr braucht es nicht',
      paragraph: (t) => `Du hast „${S(t)}“ hinzugefügt, aber noch keine Session gestartet. Öffne die App, tippe auf Lesen, leg dein Handy weg: LexDay stoppt den Rest.`,
      cta: '5 Minuten lesen',
    },
    first: {
      subject: (t) => `„${t}“ wartet auf dich`, kicker: 'Deine erste Session',
      headline: 'Wie wäre es mit<br>5 Minuten Lesen heute Abend?',
      paragraph: (t, r) => `${r ? 'Gestern' : 'Vor ein paar Tagen'} hast du „${S(t)}“ in LexDay hinzugefügt. Es fehlt nur die erste Session – 5 Minuten genügen, und du kannst jederzeit aufhören.`,
      cta: 'Jetzt 5 Minuten lesen',
    },
  },
  it: {
    fallbackName: 'te',
    hello: (n) => `Ciao ${S(n)}!`,
    pending: '0 sessioni · in attesa',
    tagline: 'Leggi. Condividi. Torna domani.',
    footer: "Ricevi questa e-mail perché hai creato un account LexDay e aggiunto un libro.<br>Al massimo tre promemoria, poi niente più. Puoi anche disattivare le notifiche nelle impostazioni dell'app.",
    last: {
      subject: (t) => `Non è il momento giusto per «${t}»?`, kicker: 'Ultimo promemoria',
      headline: (t) => `«${t}»<br>resta nella tua libreria`,
      paragraph: 'Smettiamo di insistere, promesso. Se torna la voglia, il tuo libro ti aspetta nello stesso posto, e bastano 5 minuti per la prima sessione.',
      cta: 'Riprendere quando voglio',
    },
    second: {
      subject: (t) => `«${t}» è sempre lì`, kicker: 'La tua prima sessione',
      headline: 'Cinque minuti,<br>è tutto ciò che serve',
      paragraph: (t) => `Hai aggiunto «${S(t)}» ma non hai ancora avviato una sessione. Apri l'app, tocca Leggi, posa il telefono: LexDay cronometra il resto.`,
      cta: 'Leggi 5 minuti',
    },
    first: {
      subject: (t) => `«${t}» ti aspetta`, kicker: 'La tua prima sessione',
      headline: 'E se leggessi<br>5 minuti stasera?',
      paragraph: (t, r) => `${r ? 'Ieri' : 'Qualche giorno fa'} hai aggiunto «${S(t)}» su LexDay. Manca solo la prima sessione: bastano 5 minuti e puoi fermarti quando vuoi.`,
      cta: 'Leggi 5 minuti adesso',
    },
  },
  pt: {
    fallbackName: 'você',
    hello: (n) => `Oi ${S(n)}!`,
    pending: '0 sessões · aguardando',
    tagline: 'Leia. Compartilhe. Volte amanhã.',
    footer: 'Você recebe este e-mail porque criou uma conta no LexDay e adicionou um livro.<br>No máximo três lembretes, depois mais nada. Você também pode desativar as notificações nos ajustes do app.',
    last: {
      subject: (t) => `Não é a hora certa para “${t}”?`, kicker: 'Último lembrete',
      headline: (t) => `“${t}”<br>continua na sua biblioteca`,
      paragraph: 'Vamos parar de insistir, prometido. Se a vontade voltar, seu livro espera no mesmo lugar — e 5 minutos bastam para a primeira sessão.',
      cta: 'Retomar quando eu quiser',
    },
    second: {
      subject: (t) => `“${t}” continua do mesmo jeito`, kicker: 'Sua primeira sessão',
      headline: 'Cinco minutos,<br>é tudo de que você precisa',
      paragraph: (t) => `Você adicionou “${S(t)}”, mas ainda não iniciou uma sessão. Abra o app, toque em Ler, largue o celular: o LexDay cronometra o resto.`,
      cta: 'Ler 5 minutos',
    },
    first: {
      subject: (t) => `“${t}” está esperando`, kicker: 'Sua primeira sessão',
      headline: 'Que tal ler<br>5 minutos hoje à noite?',
      paragraph: (t, r) => `${r ? 'Ontem' : 'Há alguns dias'} você adicionou “${S(t)}” no LexDay. Falta só a primeira sessão — 5 minutos bastam, e você pode parar quando quiser.`,
      cta: 'Ler 5 minutos agora',
    },
  },
}

export function buildEmailTexts(lang: Lang, step: number, rawTitle: string, escTitle: string, displayName: string | null, escape: (s: string) => string, recent: boolean): EmailTexts {
  const d = EMAIL[lang]
  const name = escape((displayName ?? '').trim() || d.fallbackName)
  const common = { hello: d.hello(name), pending: d.pending, tagline: d.tagline, footer: d.footer }
  if (step >= 2) return { ...common, subject: d.last.subject(rawTitle), kicker: d.last.kicker, headline: d.last.headline(escTitle), paragraph: d.last.paragraph, cta: d.last.cta }
  if (step === 1) return { ...common, subject: d.second.subject(rawTitle), kicker: d.second.kicker, headline: d.second.headline, paragraph: d.second.paragraph(escTitle), cta: d.second.cta }
  return { ...common, subject: d.first.subject(rawTitle), kicker: d.first.kicker, headline: d.first.headline, paragraph: d.first.paragraph(escTitle, recent), cta: d.first.cta }
}
