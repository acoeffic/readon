import { cleanText, MARGIN, parseMap, readResponse, recallUpTo } from "./logic.ts";

function assertEquals(actual: unknown, expected: unknown) {
  const [a, e] = [JSON.stringify(actual), JSON.stringify(expected)];
  if (a !== e) throw new Error(`obtenu ${a}, attendu ${e}`);
}

const event = (pct: unknown) => ({ pct, text: `événement ${pct}` });
const who = (name: string, pct: unknown, facts: unknown[] = []) => ({ name, pct, who: "un personnage", facts });
const raw = (over: Record<string, unknown> = {}) =>
  JSON.stringify({
    knowledge: "partial",
    events: [5, 10, 20, 30, 40, 50, 60, 70, 100].map(event),
    characters: [who("A", 0, [event(20), event(90)]), who("B", 10), who("C", 60)],
    ...over,
  });

Deno.test("rien de ce qui suit la page ne sort, marge comprise", () => {
  const map = parseMap(raw(), 1)!;
  for (let page = 1; page < 300; page++) {
    const limit = page / 3 - MARGIN;
    const texts = JSON.stringify(recallUpTo(map, page, 300) ?? {}).match(/événement (\d+)/g) ?? [];
    for (const t of texts) if (Number(t.split(" ")[1]) > limit) throw new Error(`page ${page} : ${t}`);
  }
  const half = recallUpTo(map, 150, 300)!;
  assertEquals(half.events, [5, 10, 20, 30, 40].map((p) => `événement ${p}`));
  assertEquals(half.characters.map((c) => [c.name, c.facts]), [["A", ["événement 20"]], ["B", []]]);
});

Deno.test("trop tôt : pas de rappel ; livre fini : tout est visible", () => {
  const map = parseMap(raw(), 1)!;
  assertEquals(recallUpTo(map, 15, 300), null);
  assertEquals(recallUpTo(map, 300, 300)!.events.length, 9);
});

Deno.test("un livre mal connu est refusé", () => {
  assertEquals(parseMap(raw(), 0), null); // aucune source
  assertEquals(parseMap(raw({ knowledge: "none" }), 3), null);
  assertEquals(parseMap(raw({ events: Array(12).fill(event(100)) }), 3), null); // aucune position
  assertEquals(parseMap(raw({ events: Array(12).fill(event(50)) }), 3), null); // positions factices
  assertEquals(parseMap(raw({ characters: [] }), 3), null);
  assertEquals(parseMap("désolé", 3), null);
});

Deno.test("un fait sans position valable est écarté, jamais placé au début", () => {
  const events = [...[5, 10, 20, 30, 40, 50, 60, 70].map(event), event(null), event("3"), event(-1), event(140)];
  assertEquals(parseMap(raw({ events }), 1)!.events.length, 8);
});

Deno.test("les sources sont comptées et retirées des textes", () => {
  assertEquals(
    cleanText("Paul fuit. ([cliffsnotes.com](https://www.cliffsnotes.com/dune/summary?utm_source=openai))"),
    "Paul fuit.",
  );
  assertEquals(cleanText("Marie (sa sœur) part."), "Marie (sa sœur) part.");
  const data = {
    output: [{ type: "web_search_call" }, {
      type: "message",
      content: [{ text: "{}", annotations: [{ type: "url_citation", url: "https://a.fr" }] }],
    }],
  };
  assertEquals(readResponse(data), { text: "{}", sourceCount: 1 });
});
