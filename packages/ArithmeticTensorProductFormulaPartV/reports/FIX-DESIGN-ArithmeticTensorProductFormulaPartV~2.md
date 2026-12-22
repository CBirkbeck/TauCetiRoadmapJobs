# FIX-DESIGN-ArithmeticTensorProductFormulaPartV~2

Repair of the design after REV-DESIGN-ArithmeticTensorProductFormulaPartV (head f44aa4b). Files changed: `packages/ArithmeticTensorProductFormulaPartV/design/README.md`, `packages/ArithmeticTensorProductFormulaPartV/design/plan.json`, `packages/ArithmeticTensorProductFormulaPartV/sources.toml`.

## F01 (P1) — applied

Changed: four sections are now stated here, each saying it belongs in ArithmeticTensorProductFormulaPartIV: 8.4 paid certificates, 9.4 tips/rail view/deck/return rail, 10.2 scales and largeness, and 10.3 trips. Closeness is cited from ArithmeticTensorPrices §3.1. The Needs of 8.3, 9.1, 9.3 and 10.1 cite these. The soundness and barrier-class sentences moved to Scope and ownership; Part IV is now a consumer.

Evidence: ArithmeticTensorProductFormulaPartIV has only a triage on the board. It is not on main, not in an open pull request and not in the merge order. Its filed §§5(ii) and 8(B) route soundness and the barrier through this roadmap, so the supply ran both ways. Stating the definitions here, the repair the review proposes, gives a single direction: this roadmap supplies Part IV.

The definitions were checked against OAI26lib at commit 25d68c0:
- Scale.lean: `Scale`, with `k_lower : k ≥ 1`, and `Large`;
- TripSpec.lean: `pole`, `railView`, `returnRail` and `Scale.Trip`, whose cost is the real number 2kE − ⌊E/r^500⌋;
- Paid.lean: `Paid`, with eight constructors;
- Near.lean: `Near`.

The eight rules and the tips/rail notation moved out of the Layer 8 and Layer 9 introductions. Other places with the same citations, all repaired:
- Summary and How to read the build;
- Conventions (floors; tips);
- the Checks of 8.3, 9.3 and 10.1 that cited Part IV's Checks;
- Downstream consumers;
- Owned elsewhere;
- the contracts subsection "From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV", removed, and "From TauCetiRoadmap.ArithmeticTensorPrices" added;
- plan.json: suppliers, consumers, prerequisites, statements of 8.3 and 10.1, and new targets 8.4, 9.4, 10.2, 10.3.

## F02 (P2) — applied

Changed: the Summary's "…gain a fixed factor ρ < 1 over sums of k steps" now states 4.3(e) with its hypothesis. There are ρ < 1 and τ > 0 such that, for w > 0, a member concentrated at τ·w with shifts at most w at a_1, …, a_k has shift at most ρ·k·w at their sum. 4.3 gains the Check "Concentration is needed".

Evidence: the reviewer's instance (line class, k = 2, G = (ℤ/2)², d = |wt x − wt y|) gives shifts 1, 1 and 2 = k·w, and x ↦ d(x, x + (1,1))² has scatter 2. The Summary's remark that concentration cannot be dropped is scoped to the line class and k = 2. It is false as a general claim: the zero class excludes every k-cube with k ≥ 1, and there ρ = 0 works with no concentration at all.

## F03 (P2) — applied

Verified. ArithmeticTensorProductFormulaPartII (#7877) and ArithmeticTensorProductFormulaPartIII (#7833) are now open pull requests, and the section check reads them only after a section sign.

Changed: every Part II and Part III citation was signed: 49 in prose, Needs lines and Dependencies, plus the contract items. Lists were merged, e.g. "ArithmeticTensorProductFormulaPartIII 1.1; …PartIII 1.2; …PartIII 1.3" became "ArithmeticTensorProductFormulaPartIII §§1.1, 1.2 and 1.3". The section check now reads both open heads and reports 0 findings. The edge count went from 296 to 297; the added edge is ArithmeticTensorPrices.

## F04 (P2) — applied

Verified: at k = 1, G = ℤ/2, d = 0, w = 1 and ρ = −1, the conclusion reads 0 ≤ −1.

Changed: 4.3 Check "Gain holds for every ρ and τ" became "for every ρ ≥ 0 and every τ. It fails for ρ < 0: at k = 1, G = ℤ/2, d = 0 and w = 1 the conclusion reads 0 ≤ ρ." plan.json carries the same test.

## Small corrections and format notes

All applied. None is disputed.
- **C01.** The status of 1.2 now reads: "ArithmeticTensorProductFormulaPartII §4.5(f) cites ArithmeticTensorProductFormulaPartIII §6.1(a), which has status T2 there." I checked both heads: §4.5 has status "cited" and §6.1 has status T2.
- **C02.** 2.2 Needs gains §2.1 and 1.4 Needs gains ArithmeticTensorProductFormulaPartIII §2.1, with the matching Dependencies and plan prerequisites.
- **C03.** The 7.1 Check now speaks of "a class in which ℝ^(k+1) lies" and needs L ≥ k and η < 1/2. It uses the bound k·√(1 + L²) ≤ k·L + k/(2L), and works the example k = 1, L = 10 (11 against 10.0499 + η).
- **C04, unit text.** The §5.3 unit in the supplier contracts (and in plan gap `flat-strip-two-flats`) now opens with the CAT(0) statement. It carries its own four-step route, and gives (H1)–(H3) as what the route uses, with the pseudometric-space form that 3.1 applies.
- **C04, Needs ids.** The ids wait for the units, as C04 itself says ("when the units are written"). I tested the signed form `CATZeroSpaces §5.3` and `§1.4` on a scratch copy: the section check gives 2 UNRESOLVED lines ("not in the README", "mentioned in the README, never defined"). So the layer form stays at the design stage. The ids stay valid: the only "1.4" in CATZeroSpaces is "Sturm, Def 1.4", which follows an author's name and is no reason to skip.
- **N01.** "Sections the package adds" became "Sections this roadmap adds".
- **N02.** The Summary and Scope now say that Parts VI–IX are "the later parts of the family, outside this roadmap". I did not write "planned", a process word the brief's timeless rule excludes.

## Checks

Section check (`gate --sections`), after the edits:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at b5ce270); ArithmeticTensorProductFormulaPartIII (#7833 at 28e3d98); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorProductFormula (#7719 at d367250)
sections: 0 finding(s) against ffe36c94fb4c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the edits it gave the 8 UNRESOLVED lines on ArithmeticTensorProductFormulaPartIV quoted in F01.

Dependency check (`gate --candidate`), after the edits:

```text
candidate: ArithmeticTensorProductFormulaPartV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 297 edges, 0 problem(s)
```

There are no UPWARD and no CYCLE lines.

`sources check` on `sources.toml`: 0 problems.

`roadmaps resolve` on the README leaves one lead: "CATZeroSpaces §5.3: CATZeroSpaces has no 5.3". This is the planned addition, as before.

No `Suggested.lean` exists at the design stage, so nothing was elaborated.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (#7877 head) | yes | (f), status "cited" from ArithmeticTensorProductFormulaPartIII §6.1(a), which is T2 |
| 1.3 | ArithmeticTensorProductFormulaPartIII §2.1 | yes (#7833 head) | yes | flats over a field, (F_E), (F_d) |
| 1.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flat over K on ℝ^j (C02) |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | (ii): Fold(s, W(s) + (\|s\| + 1)·c_C) |
| 8.4 | ArithmeticTensorProductFormula §3.1 | yes (#7719 head) | yes | equivalences ~_a, join, products, push-forward, pull-back, atoms, support |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | as for 8.3 |
| 9.2 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | yes | yes | 1.1(a), 1.2(c), 1.3(d) |
| 9.3 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.3 | yes | yes | coefficient fields; thermal family, clause 6 |
| 9.4 | ArithmeticTensorProductFormula §§2.2, 3.1 | yes | yes | dense layouts, atoms and products of layouts (2.2); views (3.1) |
| 9.4 | ArithmeticTensorPrices §3.1 | yes (main; unchanged at #5447, #7134, #7654, #7719, #7833) | yes | P-closeness; "for real x and y one may take g ∈ ℤ" |
| 10.1 | ArithmeticTensorProductFormulaPartIII §§1.1, 2.1, 7.2, 14.1 | yes | yes | 7.2(b): number field, dim E ≥ 1; 14.1: families dense at infinity |
| 10.2 | Mathlib `Filter.atTop`, `Filter.Eventually` | library | yes | four nested eventualities |

## Ownership against open work

Paid certificates, scales, largeness, trips, the rail view and the return rail are stated in no roadmap, on main or at the open heads. I searched with `roadmaps grep -i` for "paid certificate", "paid at a", "return rail", "rail view", "Large_k", "scale of dimension" and "paid": no match on main or in any open roadmap pull request. Closeness has an owner on main, ArithmeticTensorPrices §3.1 (P-closeness), and is cited there rather than restated. The only text that plans the other four objects is ArithmeticTensorProductFormulaPartIV's filing on the board, which is not a roadmap of the repository. Hence this roadmap owns them.

## Adversarial pass (new and changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, gain (F02) | line class, k = 2, (ℤ/2)², d = \|wt x − wt y\|; zero class | shifts 1, 1, (4+0+0+4)/4 = 2 = k·w; scatter 2 (needs τ ≥ 2, but τ = θ/(2·4^k) < 1); zero class: shift 0 ≤ 0·k·w | true with concentration; "no ρ < 1 without it" false for the zero class | Summary remark scoped to the line class, k = 2 |
| 4.3 Check, zero class (F04) | ρ = −1, 0, 1/2; k = 1, w = 1 | 0 ≤ −1 false; 0 ≤ 0; 0 ≤ 1/2 | ρ ≥ 0 needed | Check reworded |
| 4.3 Check, concentration | displacements (1,0), (0,1), (0,0), (1,1) | x ↦ d(x, x+a)²: constant 1, 1, 0; values 4, 0, 0, 4 (mean 2, scatter 2) | concentrated at e only for e ≥ 2 | added |
| 7.1 Check (C03) | k = 1, L = 10, η = 0.4; general L ≥ k; L = 0 | 11 > 10.0499 + 0.4; k·√(1+L²) ≤ kL + k/(2L) ≤ kL + 1/2; L = 0: 1 ≤ k + η holds | fails for L ≥ k, η < 1/2; L = 0 excluded | Check reworded |
| 8.4, rules | k = 0 (mix adds 0); empty I in (wires): one term, cost a; empty Y_i: sum 0, ⌈log₂ 0⌉ = 0; empty I in (mix): sum 0 | consistent with (zero) | definition consistent | new |
| 8.4, negative costs | each rule | mono b ≥ a; pull same cost; wires/mix add ≥ 0; mul a + b < 0 ⇒ a < 0 or b < 0; place r·a, r > 0 | only 0 paid below 0 | new Check |
| 8.4, wire | \|Y\| = 3, ‖p − q‖ = 1 | Σ_z [y = z][z = y′] = [y = y′]; cost ⌈log₂ 3⌉ = 2; price ln 3 = 1.098612 ≤ 2 ln 2 = 1.386294 | holds | new Check |
| 8.4, place (wrong variant "divide by r") | \|Y\| = 2, wire ±e_1/2 → ±e_1 | cost 1 → 2; price of ret at k = n = 1 is 2·ln 2 (9.1(iii)), i.e. 2 bits; divided rule 1/2 < 2 | divided rule contradicts 8.3 | new Check |
| 8.4, three facts | constant c; c·f; empty product | cost 0; 0 + a = a; Σ over ∅ = 0 for the constant 1 | hold | new |
| 9.4, closeness | Near_3(8, 0), Near_3(1/16, 0), Near_3(1, 0) | j = 1: \|0\| ≤ 1/8; j = 0: 1/16 ≤ 1/8; 1 − 8j odd ⇒ ≥ 1 > 1/8 | equals AP §3.1 z-closeness for rationals (real-part clause) | new |
| 9.4, rail view and deck | k = 0; k = 1, \|A\| = 2 | one word, ret = 1; poles ±e_1 distinct, ret = wire; words (2^n)^(2k) = 2^(2kn) | hold | new |
| 10.2, bounds | derivation | R ≥ g²M ≥ 10^36 k; S = 2^dS ≥ dS ≥ gR ≥ R; S ≥ g ≥ 11; r = 2^R ≤ 2^S = s; h ≥ g·S⁴ ≥ S⁴ ≥ 4S (S ≥ 2); 2^h·h ≥ 2^(4S) ⇒ P ≥ 1; E = T·P ≥ 2^(S⁴) | hold | new |
| 10.2, existence | M ≥ max(k, g), R0 = gM, R = gR0, dS = gR | dS = g³M ≥ g⁴ ≥ 67; 2^67 = 1.476e20 ≥ 6.7e19 = 10^18·67; S ≥ g·dS ≥ gM; S² ≥ g; 2^200 = 1.6e60 ≥ 1.6e27 = 10^18·200⁴ | scales exist for every k ≥ 1 | new Check |
| 10.2, Large_0 | k = 0 | k_lower: k ≥ 1, so the condition is vacuous | Large_0(Q) for all Q | new Check |
| 10.2, quantifier order (wrong variant: one threshold) | Q: R ≥ 2^M | nested: R ≥ 2^M is eventual once M is fixed; uniform: M ≥ g, R = g²M = 10^36 M < 2^M (2^130 = 1.36e39 > 1.3e38) | Large holds, uniform reading fails | new Check |
| 10.3, ret with its own certificate | general scale | n ≥ E − ⌊E/r^900⌋; ⌊E/r^500⌋ ≥ r^400⌊E/r^900⌋ ≥ 4k⌊E/r^900⌋; E ≥ 2^(S⁴) ≥ 2^(900S) ≥ r^900 (S³ = 1331 ≥ 900) | 2kn exceeds the allowed cost by ≥ 2k⌊E/r^900⌋ ≥ 2 | new Check |
| 10.1, reductions (recomputed on the new definitions) | z = rE, m = E·s^500, a = 2kE − ⌊E/r^500⌋, t = 1/E | H1·E: 2kE² − E⌊E/r^500⌋ + E s^500 + kn ≤ 2knE − 3(4k+2)E ⟸ (13k+6+s^500)·E ≤ (⌊E/r^500⌋ − 2k⌊E/r^900⌋)·E, with the bracket ≥ ⌊E/r^500⌋/2 ≥ 13k+7+s^500; H2: (13k+6)E ≤ rE; 11002 ≤ 14641 | hold | none |
| CATZeroSpaces §5.3 unit (C04) | parallel lines at height 0.8; B = 0 (f = g); crossing lines | o = −0.3, D = 0.8, 0.64 + (x−y)²; f = g: o = 0, D = 0, d = ‖x−y‖; crossing: B = ∞, excluded | route steps hold with B and radius 2B | unit rewritten |

## Beyond the filed text

- 8.4, 9.4, 10.2 and 10.3 state here Part IV's filed §§5, 7(b), 7(d) and 1(a), (b), and its tips convention. Each carries a "belongs in" sentence and Checks (negative costs, wire, place; closeness, k = 0, 1; existence of scales, Large_0, quantifier order; ret is no trip).
- Closeness is cited from ArithmeticTensorPrices §3.1, which adds that supplier to the contracts.
- The 4.3 Check "Concentration is needed" was added.
- The sources.toml locator of OAI26lib now also names Scale.lean and Near.lean. I read these, with TripSpec.lean and Paid.lean, from the authors' repository at commit 25d68c0, fetched into scratch manifests under the existing work: no new key, and no entry added to `needs-references.toml`.

## Doubts about the filed text

None new.

## For the maintainer

- **ArithmeticTensorProductFormulaPartIV now consumes this roadmap.** Its design should cite paid certificates (8.4), the rail view, deck and return rail (9.4), scales and largeness (10.2) and trips (10.3), and take soundness from 8.3(a) and the barrier class (B) from 10.1. It must be placed after this roadmap in the merge order: its triage's recommendation "before ArithmeticTensorProductFormulaPartV–IX" no longer holds for Part V. The review's "For the human reviewers" item names this as a family decision; this repair takes the direction the review proposes.
- **Section ids.** No published id was renumbered. The new sections take the next free ids at the ends of their layers, so 8.3, 9.1, 9.3 and 10.1 cite them forward within their layers. The ids later parts cite (clause labels §k(x)) are unchanged.
- **CATZeroSpaces citations.** The Needs of 3.1 and 4.1 should switch to `CATZeroSpaces §5.3` and `CATZeroSpaces §1.4` once the units are delivered at the package stage. At the design stage the signed form gives 2 UNRESOLVED lines (tested).

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Owned elsewhere (Part IV §§1, 2(a), 5, 7(b), (d), 8; tips in its Conventions) | 8.4, 9.4, 10.2, 10.3; closeness cited from ArithmeticTensorPrices §3.1; Scope and ownership | corrected: F01. The filed citations of Part IV are refused by the section check (no roadmap of that name), so they are recorded as a supplier gap and stated here; P-closeness is cited from its owner on main |
| Layer 4 preamble (the eight rules "of Part IV §5") | Layer 8 introduction and 8.4 | corrected: F01 (rules stated in 8.4) |
| §1 (status of (ii); Needs) | 1.2 status; 1.4 Needs | reworded (C01, C02); Part III §2 signed as ArithmeticTensorProductFormulaPartIII §2.1 |
| §2 (Needs) | 2.2 Needs | reworded (C02) |
| §4 | 4.3 Checks (outside the filed text) | same; Checks changed (F04) and added (F02) |
| §7 | 7.1 Check (outside the filed text) | same; Check reworded (C03) |
| §8 (Needs "Part IV §5 … its (ii) is the last sentence of (b), with its route here") | 8.3(a), Needs §§8.1, 8.2, 8.4; Scope and ownership | corrected: F01. The statement is the same; the identification with Part IV's §5(ii) moved to Scope and ownership |
| §9 (notation "With Part IV §§2(a), 7(b)"; Needs) | 9.4; Needs of 9.1, 9.3 | corrected: F01 |
| §10 ("scale (Part IV §1(a))", "trip (Part IV §7(d))", "large scales (Part IV §1(b))", "the instance of the barrier class (Part IV §8(B))") | 10.1 citing 10.2 and 10.3; "for k ≥ 2 this is the barrier class of the family's induction" with Scope and ownership | corrected: F01. The statement and the hypothesis remark are carried; the citations point to the sections stated here |
| Supplier roadmap / end goal | Summary | same; wording on Parts VI–IX (N02) and on suppliers changed |
| Needs citations of Part II and Part III throughout | Needs, Dependencies, contracts | same; signed (F03) |
