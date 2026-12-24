import assert from "node:assert/strict";
import { buildSheet, buildSystemPrompt, hasEnoughMaterial, parseAnswers } from "./logic.ts";

const answers = [{ question: "Q ?", answer: "Une histoire de famille et de silence." }];

Deno.test("les questions passées et les entrées invalides sont écartées", () => {
  assert.deepEqual(
    parseAnswers([{ question: "A", answer: "  oui " }, { question: "B", answer: " " }, null]),
    [{ question: "A", answer: "oui" }],
  );
  assert.deepEqual(parseAnswers("x"), []);
});

Deno.test("il faut un minimum de matière", () => {
  assert.equal(hasEnoughMaterial([{ question: "Q", answer: "bien" }]), false);
  assert.equal(hasEnoughMaterial(answers), true);
});

Deno.test("une citation inventée est retirée, une vraie est gardée", () => {
  const raw = {
    summary: "S",
    takeaways: ["T"],
    quotes: [{ text: "Longtemps, je me suis couché", page: 3, comment: "c" }, { text: "Inventée" }],
  };
  const sheet = buildSheet(raw, answers, ["Longtemps,  je me suis\ncouché de bonne heure."], 1)!;
  assert.deepEqual((sheet.quotes as { text: string }[]).map((q) => q.text), [
    "Longtemps, je me suis couché",
  ]);
  assert.deepEqual(sheet.reader_answers, answers);
});

Deno.test("une fiche vide ou mal formée est refusée", () => {
  assert.equal(buildSheet({ summary: "S", takeaways: [] }, answers, [], 0), null);
  assert.equal(buildSheet(null, answers, [], 0), null);
  assert.equal(buildSheet({ summary: "S", takeaways: "T" }, answers, [], 0), null);
});

Deno.test("sans passage, le prompt interdit les citations", () => {
  assert.match(buildSystemPrompt("Titre", null, false), /"quotes" : tableau vide/);
});
