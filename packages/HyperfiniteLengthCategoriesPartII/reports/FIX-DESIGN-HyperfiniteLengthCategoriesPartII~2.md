# Repair of the design of HyperfiniteLengthCategoriesPartII (round 2)

Review settled: `REV-DESIGN-HyperfiniteLengthCategoriesPartII` (two findings F01, F02; two small corrections C01, C02; two format notes N01, N02). Files changed: `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, `packages/HyperfiniteLengthCategoriesPartII/design/plan.json`, `packages/HyperfiniteLengthCategoriesPartII/sources.toml`.

## REV-DESIGN-HyperfiniteLengthCategoriesPartII/F01 (P1) — applied

Old: twelve *Needs:* lines, routes, Checks and Dependencies cited `HyperfiniteLengthCategories §N` (no text exists); `gaps: []`. New: Layer 0, sections 0.3–0.13 (0.N in the section the family numbers N, same clause letters), each saying it belongs in HyperfiniteLengthCategories; every citation now `0.N`; plan: layer 0, eleven own-section gaps `universe-*`, `target:0.N` + `gap:` prerequisites.

## REV-DESIGN-HyperfiniteLengthCategoriesPartII/F02 (P2) — applied

Old witness: std(ℝ)(g) and std(ℝ)(g + 1/g), "nonzero tiny element 1/g". New: ε = g^(−idx) (positive, tiny as gⁿ < g^idx); std(ℝ)(g), std(ℝ)(g + ε) moderate; a common subfield contains 1/ε = g^idx, not moderate; maximal ones (ValuationsOfOrderedFields §3.3(a)) differ; 1/g noted as no witness. Plan test 2.5 `choice` likewise.

## REV-DESIGN-HyperfiniteLengthCategoriesPartII/C01 (small correction) — applied

Scope and ownership, "Compared and not used": adds that NonstandardExtensionsAndTransfer §5.15(a)–(b) gives all six compared clauses in every nonstandard extension of its §1.14 (§§3.4(e), 5.10(d) for proper ones), and why they stay compared: identifying the universe as such an extension belongs in HyperfiniteLengthCategories. Summary: "in ultrapowers and in general nonstandard extensions".

## REV-DESIGN-HyperfiniteLengthCategoriesPartII/C02 (small correction) — applied

Check "Normalisation needs light sets" of 4.12: old "Σ_s f/res(card s) is not the uniform expectation" → new: res(card s) = 0, so every quotient by it is 0 under 1/0 = 0, while the uniform residue expectation of the constant 1 is 1 (4.11(e)); Σ_s is undefined, s not light. Plan test 4.12 likewise.

## REV-DESIGN-HyperfiniteLengthCategoriesPartII/N01 (format note) — applied

First Layer 1 Example: "Q_0, Q_1 of 5.14 up to equivalence" → "Q_0, Q_1 up to equivalence (5.14, used here only as an example)".

## REV-DESIGN-HyperfiniteLengthCategoriesPartII/N02 (format note) — applied

Locator paragraph of 3.8: "pointwise negligible internal errors are uniformly negligible" → "internal errors that are negligible at each point admit one negligible bound".

## How F01 was repaired, in detail

- **Why a Layer 0.** HyperfiniteLengthCategories has a triage on the board (`packages/HyperfiniteLengthCategories/target.md`, `filed.md`) and no design; it is not on main, in no open roadmap pull request and not in `ORDER.txt`. The section check refused its citations (the review's 73 `UNRESOLVED` lines), and the brief records a refused filed citation as a supplier gap; a supplier that is not on main takes no addition, so each statement is stated here in a section of its own with a sentence saying where it belongs. This is what the review asked; holding the design for Part I's design (the review's alternative for the human reviewers) is not a repair a design can make.
- **What Layer 0 states.** Exactly the Part I facts the README used, each restated in this roadmap's words from Part I's filed sections and checked against the cached library files at commit 25d68c0: 0.3 = filed §3(c) (horizonCount, positivity); 0.4 = §4(a)–(d) (germs of bounded support, αˢ and std, internal types with token and payload, representation at stages; §4(e), the relation to ultrapowers, is not used and not stated); 0.5 = §5(a)–(e) (transfer and ★); 0.6 = §6(a)–(f); 0.7 = §7(a)–(c) (§7(d), index data, not used); 0.8 = §8(a)–(d); 0.9–0.13 = §§9–13 whole. Clause letters are Part I's, so a filed citation "Part I §13(e)" reads "0.13(e)".
- **The index set.** Part I's index set (samples with the plane ultrafilter, fresh coordinates, worlds and stages: its §§1–3) is not moved down. The head of 0.4 names the data the universe is built on (worlds with the world ultrafilter, stages with trims, base_j, reindexing) and the three properties Layers 0–5 use of them (≤ a preorder; an upper bound for every sequence of stages; idx exceeding each n at the first stage for most worlds), says that HyperfiniteLengthCategories constructs them, and Scope says the index set is not treated here.
- **Statuses.** As Part I files them: T1, with 0.12(b) T2 (Part I files §12(b) as T2); "Reading the library" defines T2. Every clause of Layer 0 has a closed declaration in the files of its Locator line, except the injectivity and image of the value map of [n] (0.6(c)), which Part I also argues by hand; none of the 21 files contains `sorry`, an `axiom` command or `native_decide` (checked in the cached extractions).
- **Pattern repaired everywhere.** All 50 mentions of Part I sections: Summary (one paragraph and the layer guide), Conventions (Numbering, The universe, The collection's words, Reading the library), the *Needs:* lines of 1.2, 1.4, 2.5, 2.6, 2.7, 3.8, 3.9, 4.10, 4.11, 4.12, 4.13, 5.14 (own ids first), the routes of 1.2, 1.4, 2.5, 2.6, 2.7, 3.8, 4.10, 4.12, 4.13, 5.14, the Checks of 2.7, the Dependencies of Layers 1–5, Scope and ownership, `## Exact supplier contracts` (the subsection `From TauCetiRoadmap.HyperfiniteLengthCategories` became `Stated in Layer 0, belonging in HyperfiniteLengthCategories`; the transfer sentence under Mathlib now cites 0.5; the Mathlib names Layer 0 uses were added with their files).
- **The review's second point** (ids §1–§13 that no heading carries): settled by the same change; the README cites no id of HyperfiniteLengthCategories on a *Needs:* line or in a Dependencies paragraph, and prose names its sections only by "the section the family numbers N".
- **plan.json.** New layer `0` with targets 0.3–0.13; `gaps` holds eleven entries (`universe-horizon-count`, `universe-germs-internal-types`, `universe-transfer-quotation`, `universe-internal-maps-index`, `universe-hyper-arithmetic`, `universe-horizon-testable`, `universe-spaces-laws-plots`, `universe-legality-internal`, `universe-closure-rules`, `universe-packing-selection`, `universe-countable-saturation`), each with supplier `HyperfiniteLengthCategoriesPartII` and section `Layer 0: the collection's universe (0.N)`; every `roadmap:HyperfiniteLengthCategories §N` prerequisite became `target:0.N` with `gap:<slug>`; the supplier entry for HyperfiniteLengthCategories was removed; the summary mentions Layer 0. The package writes, for each gap, an `additions.json` record with this roadmap as supplier and no unit file.

## Checks

Dependency check (command of the brief):

    candidate: HyperfiniteLengthCategoriesPartII is not in the merge order yet; checked as if placed after ValuationsOfOrderedFields (the intake inserts it when its design is accepted)
    depcheck: 137 roadmaps, 668 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check (command of the brief):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ValuationsOfOrderedFields (#8690 at 83bf1ce)
    sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

(The review reported 73 UNRESOLVED lines on this README; there are none now.) ValuationsOfOrderedFields moved to 83bf1ce since the review; §§2.1, 2.3(a), (d), 3.3(a)–(c), 4.1, 4.2(c) were reread there and still state what is used, §3.3(a) (every subfield of a convex ring A of a real closed K lies in a maximal one) being the one the F02 repair newly cites.

Other checks run: `validate_plan` → `[]`; `design_summary` → `design of HyperfiniteLengthCategoriesPartII: 6 layers, 24 targets, 48 tests, 11 gaps (11 for suppliers)` (the eleven are this roadmap's own sections); `sources check` on `sources.toml` → 0 problems; `roadmaps resolve` on the README → no cross-roadmap citation and no Lean name found nowhere; a scan of the README for TeX delimiters, `_{`, gap wording and process words → none. A design has no `Suggested.lean`, so nothing was elaborated and the `#check` comparison does not apply.

`sources.toml`: OAI26TSF gains Definition 7.4 (p. 130, running head read on that page) and `cited_for` 0.13; OAI26lib's locator lists the 21 files of Layer 0 and `cited_for` gains 0.3–0.13. No new key; no text was requested.

## Adversarial pass on the statements added or changed

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.5 Check, non-uniqueness (F02) | G > ⊥, g = v(G); old witness 1/g; new ε = g^(−idx) | \|1/g\| < g^(−1) false, 1/g ∈ std(ℝ)(g); gⁿ < g^idx for std n, so ε tiny; 1/ε = g^idx > gⁿ for all std n; g + ε ∈ [g/2, 2g]; p(u)/q(u) ≤ C(2g)^d / (\|b_e\|(g/2)^e/2) ≤ g^m | old false, new true | Check rewritten |
| 4.12 Check, normalisation (C02) | s = [horizonN] at any G | card s = H not moderate, res H = 0; x/0 = 0; uniform expectation of 1 = 1 (4.11(e)) | true | Check rewritten |
| 0.3(c) horizonCount | n = 0, n = 1; one exponential dropped | d = 2: c·log 2 = 0.000395, exp = 1.000395, exp = 2.71936, ⌈⌉ = 3; d = 4: 0.000790, 1.000790, 2.72043, 3; single exp: ⌈1.000395⌉ = 2 | positive, 3 and 3 | Check added |
| 0.3(c) vs 5.14(c) | n = idx | 0^(K+1) junk not met; d = 2^(2^(idx^510000001)) = 2^(Qbits_K) = Q_K | agrees with 5.14 | none |
| 0.4 data, empty type | α = ∅ | no family over samples, G(∅) = ∅, so αˢ = ∅ and std is the empty map | consistent with the bijection αˢ ≅ G(α) | none |
| 0.4, idx at the first stage | trim_first(w) keeps idx of head(w) | idx(head w) ≥ f(budget) ≥ n + 1 for most worlds (Part I filed §1(c)) | property holds | stated as data |
| 0.5(c), empty I | α(s) = ∅ base_j-most | ∃: false = false; ∀: true = true (vacuous) | rule holds | Check (∃) |
| 0.6(c), (f) | [0], [std 3]; k ≤ std 0 | [0] empty, \|[0]\|ₕ = 0; values 0, 1, 2, \|[std 3]\|ₕ = std 3; k = std 0 | holds | Check added |
| 0.7 junk values | x/0, √(−1) | ★(x/0) = 0; ★(Real.sqrt(−1)) = std 0 = 0, matching the Conventions' √ of max(x, 0) | holds | Check added |
| 0.8(b) exponents | one-point type; [std 3]; empty index in (c) | 1 = horizonN⁰; 3 ≤ horizonN¹ (0.13(b)) but 3 > 1 = horizonN⁰; \|Σ over ∅\|ₕ = 0 ≤ 1 | holds | Layer 0 Example |
| 0.9(a) empty probes | probe with no element | every family is a plot, so constant families there impose nothing | legality decided on nonempty probes | Check added |
| 0.13(c) overspill | p(k) = "k = std n for some n" | holds at every std n; a k ≥ all std n equal to std n₀ would be < std(n₀ + 1) | p not legal; legality needed | Check added |
| 0.13(d) | n = 0, n = 1 | k ≤ 0 ⇒ k = 0 = std 0; k ≤ std 1 ⇒ k ∈ {std 0, std 1} | holds | none |
| Scope, NonstandardExtensionsAndTransfer §5.15 (C01) | the six cited ids | §5.15(a) lists §§2.3(b)–(d), 3.5(a)–(e), 3.6(a)–(d), 5.11(a)–(g); §5.15(b) (proper) lists §§3.4(e), 5.10(d) | all six covered | sentence added |
| Needs mapping | each former `HyperfiniteLengthCategories §N` | §3 → 0.3 only in 5.14 (it used §3(c)); §13 → 0.13 in 1.2, 1.4, 3.8, 3.9; the others one to one | same need sets | none |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement or topic: Conventions ("From Part I: …") | Conventions (The universe), Layer 0 | reworded; the Part I citations refused by the section check are recorded as planned own sections 0.3–0.13 (gaps `universe-*`), each naming its section of HyperfiniteLengthCategories |
| Statement or topic: General roadmaps (N compared, not applied) | Scope and ownership, "Compared and not used" | reworded (C01): N's general form §5.15 named, still compared |
| §2 (Needs Part I) | 1.2 *Needs:* | same statement; Part I citations recorded as Layer 0 gaps (0.5–0.8, 0.13) |
| §3 Countable saturation (cited from Part I) | 0.13 | corrected: F01 — filed "Part I §13 states and proves … they are not restated here" → stated in 0.13, which says it belongs in HyperfiniteLengthCategories (§3(a) = 0.13(a), §3(b) = 0.13(b) with (d), §3(c) = 0.13(c), §3(d) = 0.13(e)) |
| §4 Density of scales | 1.4 *Needs:* and route | same statement; Part I citations recorded as Layer 0 gaps |
| §5 The coefficient field | 2.5 *Needs:*, route, Check | same statement; Part I citations recorded as Layer 0 gaps; the non-uniqueness Check (the design's, not filed) corrected (F02) |
| §6 The residue field | 2.6 *Needs:* and route | same statement; Part I citation recorded as gap (0.7) |
| §7 Legal residue families | 2.7 *Needs:*, route, Checks | same statement; Part I citations recorded as Layer 0 gaps |
| §8 Extrema | 3.8 *Needs:*, route, Locator | same statement; Part I citations recorded as Layer 0 gaps; comparison sentence reworded (N02) |
| §9 Meshes | 3.9 *Needs:* | same statement; Part I citations recorded as Layer 0 gaps |
| §§10–13 Measures, integrals, sums, telescoping | 4.10–4.13 *Needs:*, routes | same statements; Part I citations recorded as Layer 0 gaps; Check of 4.12 corrected (C02, the design's Check) |
| §14 Fixed scales | 5.14 *Needs:* and route | same statement; Part I citations recorded as Layer 0 gaps (0.3–0.8) |

## Beyond the filed text

- Layer 0 (0.3–0.13): Part I's filed statements §3(c), §4(a)–(d), §§5, 6, 7(a)–(c), 8–13 restated here as planned own sections, with the index-set data made explicit at the head of 0.4; its Checks (0.3 two exponentials, 0.5 empty types, 0.6 empty and standard index types, 0.7 junk values and exponents, 0.9 empty probes, 0.13 overspill needs legality), its Examples and its Dependencies.
- The comparison of 0.13 with OAI26TSF Definition 7.4 (p. 130) and with NonstandardExtensionsAndTransfer §§4.9(b), 3.4(a), 4.7(a); of 0.5 with its §1.1(a); the sentence on its §§1.14 and 5.15 (C01).

## Doubts about the filed text

None new. Part I's statuses are carried as Part I's filed text gives them (T1; §12(b) T2); the library files were read and bear them out at the declarations named.

## For the maintainer

- **Ownership.** Layer 0 states what HyperfiniteLengthCategories will own once it has a text; each section says so. If Part I's design is accepted before this roadmap is packaged, the choice is between Part I taking these sections (and this Layer 0 becoming citations) and Part I citing them here; that is a human decision. Searched by object (`roadmaps grep` for horizonN, testable internal types, presented laws; the board packages): no other text states these facts. NonstandardExtensionsAndTransfer (#8484) and ValuationsOfOrderedFields (#8690) were read at their heads.
- **HyperfiniteLengthCategoriesPartIV.** Its design branch (`chris-x23/DESIGN-HyperfiniteLengthCategoriesPartIV`) cites Part I in bare form with guessed ids (`HyperfiniteLengthCategories 2.5`, `3.8`, `4.9`–`4.12`); the same facts are 0.5, 0.8 and 0.9–0.12 here, should that design need a resolvable owner.
- **Ids.** No id of this roadmap changed (1.1–5.14 keep their numbers and subjects); 0.3–0.13 are new. The planned consumers cite 1.1–5.14 only.
