// Langues supportées côté serveur (alignées sur l10n.yaml de l'app Flutter).
export type Lang = 'fr' | 'en' | 'es' | 'de' | 'it' | 'pt'
export const LANGS: Lang[] = ['fr', 'en', 'es', 'de', 'it', 'pt']

/** Code langue brut (profiles.locale, "fr_FR", "pt-BR"…) → langue supportée, fr par défaut. */
export function normLang(raw?: string | null): Lang {
  const c = String(raw ?? '').toLowerCase().slice(0, 2)
  return (LANGS as string[]).includes(c) ? (c as Lang) : 'fr'
}

export interface TitleBody { title: string; body: string }
