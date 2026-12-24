# FIX-RT-PressureLawsAndTaggedPacketsPartVIII~1

Both red-team passes (RT-PressureLawsAndTaggedPacketsPartVIII~1a and ~1b) accept the roadmap and raise no finding (no F or R item). They raise small corrections and format notes: ~1a C01–C03 and N01–N02, ~1b C01–C02 and N01. ~1a/C01 and ~1b/C01 are the same point, and so are ~1a/N01 and ~1b/N01; each pair is settled once below. Every item was checked against the source or the sibling text and applied. Files changed: `packages/PressureLawsAndTaggedPacketsPartVIII/README.md`, `packages/PressureLawsAndTaggedPacketsPartVIII/Suggested.lean` (module docstring only) and `packages/PressureLawsAndTaggedPacketsPartVIII/sources.toml` (the `Tre17` locator). `metadata.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-PressureLawsAndTaggedPacketsPartVIII~1a/C01, RT-PressureLawsAndTaggedPacketsPartVIII~1b/C01 (small correction) — applied

Old → new: "[Tre17], Chapter 3, Theorem 5.2 and Corollary 5.3, p. 93" → "Theorem 5.2, pp. 92–93, and Corollary 5.3, p. 93" in the route of 3.6(b). The References entry and the `Tre17` locator in `sources.toml` were changed the same way.

Evidence: the page with running head "92 3. Determinants" ends with the statement of Theorem 5.2 (Tre17 line 4788, under `=== page 102 ===`). The page headed "5. Cofactor expansion. 93" holds its proof and Corollary 5.3 (Tre17 lines 4793–4819). §5.2 begins on p. 93 (Tre17 line 4820), as cited. I wrote "pp. 92–93" (statement and proof), as ~1a proposes; ~1b's "p. 92" names the statement alone. Both are true.

Pattern: the other Tre17 citation is in Scope and ownership ("Chapter 3, Corollary 5.3"). It names no page and is right as it stands.

## RT-PressureLawsAndTaggedPacketsPartVIII~1a/C02 (small correction) — applied

Old → new (Summary, first paragraph): "whose gate step PressureLawsAndTaggedPacketsPartV states and PressureLawsAndTaggedPacketsPartX proves" → "… and PressureLawsAndTaggedPacketsPartX is planned to prove".

Evidence: on the board, PressureLawsAndTaggedPacketsPartX is a filing with no README (`filed.md`, `target.md`, `sources.toml` only). It is not in `merge-order/ORDER.txt`, not on main and not among the open roadmap pull requests. The filed preamble of this roadmap gives Part X's subject as "the proof of the gate step". The README's Conventions already say "planned in PressureLawsAndTaggedPacketsPartX".

Pattern: the README has no other sentence that says Part X proves or states something.

## RT-PressureLawsAndTaggedPacketsPartVIII~1a/C03 (small correction) — applied

Old → new (1.1(a), the definition of regular maps): after "… a map linear for R (PressureLawsAndTaggedPacketsPartVI §1.5) is regular." I added "The notion belongs with the maps linear for a stage in PressureLawsAndTaggedPacketsPartVI §1.5 and is stated here."

Evidence: at the head of its open pull request (513bead), PressureLawsAndTaggedPacketsPartVI §1.5 defines maps linear for R as additive, K-homogeneous maps that keep admissible sums. Keeping admissible sums is exactly regularity. That section has no notion called regular. A search of main, of the open heads and of the board's PressureLawsAndTaggedPackets packages finds no other owner. Part VI is an open pull request, so the brief's rule applies: state the notion here and say where it belongs. Part VI comes before this roadmap in `ORDER.txt`, and regularity needs only admissible sums (PressureLawsAndTaggedPacketsPartV §2.3(d)), so Part VI is a valid home after the notion's supplier.

I left out the reviewer's clause "which does not state it". It says something about another roadmap that becomes false once that roadmap adds the notion. Scope and ownership already lists regular maps as owned here.

## RT-PressureLawsAndTaggedPacketsPartVIII~1b/C02 (small correction) — applied

Old → new (Locators of 2.4): "separates each slot from the other two by slopes of opposite signs and octaves on one axis" → "uses two axes for each slot" (opposite-sign slopes and octaves for the other two and a unit bin for the slot on the first, a negative slope on the second), followed by a clause saying that the library's rows use one axis, through Spec.

Evidence: the paragraph "Three slots" (OAI26RHE lines 12898–12905, printed p. 252) uses two axes for each distinguished slot z. On the first axis, x and y get slopes of strictly opposite signs, their octaves are recorded, and z gets a unit bin. On the second axis, z gets a strictly negative slope on a line from a vertex. So the old sentence (one axis, opposite signs between the slot and the others) was inaccurate.

The library half of the new sentence is the Spec clause of 2.4(a): (a + b)(s_2 + γ) ≤ a·s_0 + b·s_1. For a + b > 0 this says s_2 + γ ≤ (a·s_0 + b·s_1)/(a + b). At a = b = 0 the inequality is 0 ≤ 0, which is why the sentence is restricted to a + b > 0. I worded it myself and did not copy ~1b's suggested wording ("bound the third slot against a shelf below the other two"), which I found vague. No statement of the roadmap depends on this sentence.

Pattern: the other manuscript comparisons were checked. The Locators of 3.6 (Definition 3.124), of 3.7 (Definition 3.124) and of 3.8 (Lemma 3.122) were compared with OAI26RHE lines 12932–12951 (the definition and the claim after it, p. 253) and lines 12806–12825 (the lemma, p. 251), and both passes read them too. They agree with the source and were left as they are.

## RT-PressureLawsAndTaggedPacketsPartVIII~1a/N01, RT-PressureLawsAndTaggedPacketsPartVIII~1b/N01 (format note) — applied

Old → new: each "its n.m" for a section of another part now carries that roadmap's name and a section sign:
- in the Conventions on the parts of the family, PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.2–3.13;
- in the Conventions on axes, PressureLawsAndTaggedPacketsPartVI §§1.5(f) and 2.7(e);
- in Downstream consumers, PressureLawsAndTaggedPacketsPartIX §§1.1–1.3, §1.3(b) and §3.8.

Each id was resolved at its head. Part V is at aa68aba; its sections §§2.3 and 2.4 are unchanged since the reviewed head 89e6608, because the new commit edits only a Layer 1 comparison, a comparison bullet, the consumer list and one supplier contract. Part VI is at 513bead and has §§1.2–1.6, 2.7, 3.9, 3.13 and the clauses 1.5(f) and 2.7(e). Part IX is at its open head and has §§1.1–1.3, the correction theorem 1.3(b) and the token lemma 3.8.

Pattern: the same shorthand ("its 2.3(e)", twice) stood in the module docstring of `Suggested.lean`. Both now read "PressureLawsAndTaggedPacketsPartV 2.3(e)", in the style of the docstring's other citations. No other "its n.m" remains in the README or the Lean file.

## RT-PressureLawsAndTaggedPacketsPartVIII~1a/N02 (format note) — applied

Old → new (Checks of 3.8, *Signs*): "The constant signal 0 is integer of size 0 … but is not a sign" → "On a nonempty Ω, the constant signal 0 …", and "The constant signal 2 is a sign exactly when K has characteristic 3" → "On a nonempty Ω, the constant signal 2 is a sign exactly when …".

Evidence: on the empty type, the signals Ω → K form the zero ring. There 0 = 1 = 2 = −1, and the condition "values in {1, −1}" holds vacuously, so every signal is a sign. That falsifies both sentences, not only the one the note names. The Check's first sentence uses Ω = ℕ and is unaffected.

Pattern: the definition of a sign (3.8(a)) and the route of 3.8(d) ("if 2 = 0 … v is the constant signal 1") stay true on the empty type, where every signal equals 1. The identity on signs 1.1(d) needs no change: on the zero algebra x = 0 satisfies x² = 1, and both sides are 0.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.8 Check: 0 is not a sign on nonempty Ω | Ω = ∅; Ω = one point, K = 𝔽₂, 𝔽₃, ℚ | Ω = ∅: Ω → K is the zero ring, 0 = 1, so 0 is a sign. One point: 0 ∉ {1, −1}, since 1 ≠ 0 and −1 ≠ 0 in a field, and 0² = 0 ≠ 1 | true only on nonempty Ω | "On a nonempty Ω" added |
| 3.8 Check: 2 is a sign iff char 3, on nonempty Ω | char 0, 2, 3, 5; Ω = ∅ | char 3: 2 = −1, 4 = 1. char 0: 2 = 1 gives 1 = 0, 2 = −1 gives 3 = 0, 4 ≠ 1. char 2: 2 = 0 ∉ {1, −1}, 4 = 0 ≠ 1. char 5: 2 ∉ {1, 4}, 4 = −1 ≠ 1. Ω = ∅: 2 is a sign in every characteristic | true only on nonempty Ω | "On a nonempty Ω" added |
| 2.4 Locators: Spec as a weighted mean | a = b = 1, s = (1, 0.5, x); a = 1, b = 0; a = b = 0 | 2(x + γ) ≤ 1.5 iff x ≤ 0.75 − γ, the mean being 0.75. a = 1, b = 0: x + γ ≤ s_0. a = b = 0: 0 ≤ 0, no constraint and no mean | true for a + b > 0 | "when a + b > 0" added |
| 2.4 Locators: manuscript on two axes | OAI26RHE lines 12902–12905 | first axis: opposite signs for x, y, octaves, unit bin for z; second axis: negative slope for z on a line from A | agrees | none |
| 1.1(a): regular maps belong with Part VI §1.5 | Part VI §1.5 at 513bead; ORDER.txt | linear for R = additive + K-homogeneous + keeps admissible sums, the third clause being regularity; Part VI is listed before Part VIII; regularity needs only Tot (Part V §2.3(d)), and Part V is before Part VI | true | none |
| 3.6(b), References, manifest: Tre17 pages | Tre17 page markers 102–103 | statement of Theorem 5.2 under running head 92; proof and Corollary 5.3 under running head 93; §5.2 from p. 93 | true | none |
| Summary: Part X planned | board, ORDER.txt, main, open PRs | filing only (no README); in none of the others | true | none |

No statement of a layer, no Check value and no Lean signature changed except the two Check sentences above. The worked examples and other Checks of 3.8 (characteristic 2 and 3, the page count) do not depend on Ω being nonempty, and I recomputed them: over 𝔽₂, (−2)^(−1) = 0 and s_p(1) = 0; in characteristic 3, (−2)^(−1) = 1; e^(6.4·10¹²)·e^(6.4·10¹¹) = e^(7.04·10¹²) ≤ e^(3.2·10¹³).

## Checks

**Elaboration.** `lake env lean packages/PressureLawsAndTaggedPacketsPartVIII/Suggested.lean`, run from the content checkout: exit 0. The only message is `Suggested.lean:93:8: warning: declaration uses 'sorry'` (`Compatible.close`). No `TauCeti.*` module is imported, so nothing needed building.

**Signatures.** I put `#check @name` for all seven declarations in one scratch file and elaborated it once. The types are `Interior : (Fin 3 → ℝ) → Prop`; `gap`, `radius`, `accuracy : ℝ → ℝ`; `labelDet : (Fin 3 → ℝ) → (Fin 3 → ℝ) → ℝ`; `Compatible : ℝ → (Fin 3 → ℝ) → (Fin 3 → ℝ) → ℝ → ℝ → (Fin 3 → ℝ) → Prop`; and `Compatible.close` with binders `32 ≤ ρ`, `∀ j, abs (s j) ≤ 3 * radius ρ`, the same for `t`, `gap ρ ^ 2 ≤ abs (labelDet s t)`, two `Compatible ρ s t lam mu` hypotheses, and conclusion `abs (u j - v j) ≤ Real.exp (-ρ)`. These are unchanged and agree with README 1.1(a), 2.3(a), 2.5(a), 3.6(a) and 3.6(b). Only docstring text of the file changed.

**Dependency check** (output):

```
depcheck: 110 roadmaps, 503 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The new citations of PressureLawsAndTaggedPacketsPartIX in Downstream consumers create no edge.

**Section check** (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead)
sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Gate failures listed in the brief:** none were listed.

## For the maintainer

- The PressureLawsAndTaggedPacketsPartV pull request moved from 89e6608, the head both passes read, to aa68aba. I compared the two heads. Its sections §§2.3, 2.4 and 4.8(b), which this roadmap cites, are unchanged, so every Part V citation still holds.
- No Lean name, section id or clause letter changed, so the roadmaps that cite this one (PressureLawsAndTaggedPacketsPartIX) are unaffected.
- Ownership against open pull requests was checked only for the one placement sentence this repair adds (regular maps): main, the open heads (via `roadmaps grep`) and the board's PressureLawsAndTaggedPackets packages. No other owner was found.
- No supplier addition was made or needed (`additions.json` stays `{"additions": []}`), and `design/plan.json` declares no gaps.
- Neither review contains text that tries to instruct the worker.

## Beyond the filed text

One sentence in 1.1(a) saying where the notion of a regular map belongs (PressureLawsAndTaggedPacketsPartVI §1.5). Everything else in this round corrects locators, comparison prose or a Check's scope.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope paragraph (Part X's subject, the proof of the gate step) | Summary | reworded: Part X is now said to be planned to prove the gate step, as the filing gives its subject; it is not said to prove it |
| Owned elsewhere (Regular maps, given as Part VI §5) | 1.1(a); Scope and ownership | reworded, as the package had it: defined in 1.1(a), now with the sentence that the notion belongs with the linear maps of PressureLawsAndTaggedPacketsPartVI §1.5 (filed §5), which at its head has no notion called regular |
| §4(a)–(b) | 2.4(a)–(b) | same; only the comparison sentence in the Locators changed, and the filed text makes no comparison in this section |
| §6(b) | 3.6(b) | same; only the Tre17 page of the route changed |
| §8(a)–(c) | 3.8(a)–(c) | same; only a Check's sentence (nonempty Ω) changed |
