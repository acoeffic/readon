import { cleanText, MARGIN, MARGIN_ESTIMATED, parseMap, readResponse, recallUpTo } from "./logic.ts";

function assertEquals(actual: unknown, expected: unknown) {
  const [a, e] = [JSON.stringify(actual), JSON.stringify(expected)];
  if (a !== e) throw new Error(`obtenu ${a}, attendu ${e}`);
}

const event = (pct: unknown) => ({ pct, text: `événement ${pct}` });
const who = (name: string, pct: unknown, facts: unknown[] = []) => ({ name, pct, who: "un personnage", facts });
const raw = (over: Record<string, unknown> = {}) =>
  JSON.stringify({
    knowledge: "partial",
    positions: "chapitres",
    events: [5, 10, 20, 30, 40, 50, 60, 70, 100].map(event),
    characters: [who("A", 0, [event(20), event(90)]), who("B", 10), who("C", 60)],
    ...over,
  });

Deno.test("rien de ce qui suit la page ne sort, marge comprise", () => {
  for (const [positions, margin] of [["chapitres", MARGIN], ["estimation", MARGIN_ESTIMATED]] as const) {
    const map = parseMap(raw({ positions }))!;
    for (let page = 1; page < 300; page++) {
      const limit = page / 3 - margin;
      const texts = JSON.stringify(recallUpTo(map, page, 300)).match(/événement (\d+)/g) ?? [];
      for (const t of texts) if (Number(t.split(" ")[1]) > limit) throw new Error(`page ${page} : ${t}`);
    }
  }
  const half = recallUpTo(parseMap(raw())!, 150, 300);
  if (typeof half === "string") throw new Error(half);
  assertEquals(half.events, [5, 10, 20, 30, 40].map((p) => `événement ${p}`));
  assertEquals(half.characters.map((c) => [c.name, c.facts]), [["A", ["événement 20"]], ["B", []]]);
});

Deno.test("trop tôt : pas de rappel ; livre fini : tout est visible", () => {
  const map = parseMap(raw())!;
  assertEquals(recallUpTo(map, 15, 300), "too_early");
  const all = recallUpTo(map, 300, 300);
  assertEquals(typeof all === "string" ? all : all.events.length, 9);
});

Deno.test("un déroulé muet sur ce qui vient d'être lu ne donne pas de rappel", () => {
  const events = [1, 2, 3, 4, 5, 6, 7, 20, 90].map(event);
  assertEquals(recallUpTo(parseMap(raw({ events }))!, 180, 300), "gap");
});

Deno.test("un livre mal connu est refusé", () => {
  assertEquals(parseMap(raw({ knowledge: "none" })), null);
  assertEquals(parseMap(raw({ events: Array(12).fill(event(100)) })), null); // aucune position
  assertEquals(parseMap(raw({ events: Array(12).fill(event(50)) })), null); // positions factices
  assertEquals(parseMap(raw({ characters: [] })), null);
  assertEquals(parseMap("désolé"), null);
});

Deno.test("un fait sans position valable est écarté, jamais placé au début", () => {
  const events = [...[5, 10, 20, 30, 40, 50, 60, 70].map(event), event(null), event("3"), event(-1), event(140)];
  assertEquals(parseMap(raw({ events }))!.events.length, 8);
});

Deno.test("les liens sont retirés, et l'absence de recherche web se voit", () => {
  assertEquals(
    cleanText("Paul fuit. ([cliffsnotes.com](https://www.cliffsnotes.com/dune/summary?utm_source=openai))"),
    "Paul fuit.",
  );
  assertEquals(cleanText("Marie (sa sœur) part."), "Marie (sa sœur) part.");
  const message = { type: "message", content: [{ text: "{}" }] };
  const search = { type: "web_search_call", status: "completed" };
  assertEquals(readResponse({ output: [search, message] }), { text: "{}", searched: true });
  assertEquals(readResponse({ output: [message] }), { text: "{}", searched: false });
});
