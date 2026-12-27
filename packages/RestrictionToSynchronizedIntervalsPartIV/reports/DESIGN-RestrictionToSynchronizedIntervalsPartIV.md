# Report: DESIGN-RestrictionToSynchronizedIntervalsPartIV

The design is `packages/RestrictionToSynchronizedIntervalsPartIV/design/README.md`, with its plan in `design/plan.json` and its manifest in `packages/RestrictionToSynchronizedIntervalsPartIV/sources.toml`. This report records what the design covers, what I read, the adversarial pass, the checks and the filed-text table.

## What the design covers

Five layers and sixteen sections, numbered k.n with n the filed section number (triage C1): 1.1–1.3, 2.4–2.6, 3.7–3.10, 4.11–4.14 and 5.15–5.16. The filed §17 is the closing section "What the manuscripts state", with its seven items kept as numbered. Three general clauses carry a prime, as the triage binds (G1, G2): 2.4(a′) and 2.4(c′) (binary labels and unpacking over every ring and every index type) and 3.8(a′) (closeness of logarithms and reciprocals at every element of ℝˢ).

- **Layer 1** (Evaluation of a full cut from a slot: from the port width to every width): plus slots at the port width, jingles and voices, and listening (1.1); heard slots and the evaluation leakage spill(s, x), with its step law (1.2); hearing at every width and vertical stability (1.3).
- **Layer 2** (Branch families read from binary labels; stability under every cheap branch family): ribbons, reels and bit matrices, with G1 (2.4); small scalars, forks from bit matrices and allowances (2.5); branch stability (2.6).
- **Layer 3** (Graph masks under changes of width and slot; peers; a linear mesh of slots and transport of stability): masks MM (3.7); peers, with G2 (3.8); slot meshes (3.9); transport of stability (3.10).
- **Layer 4** (A finite guard menu forces synchronization; the probe law of a quote): the guard menu (4.11); the guard theorem (4.12); radix synchronization (4.13); the probe of a quote (4.14).
- **Layer 5** (Size budgets for the guard theorem; named scales against the horizon): budgets (5.15); named scales against the horizon (5.16).

`plan.json` has 19 targets (the 16 sections and the three primed clauses) with 57 tests, and no gaps. The validator (`lanes.design.validate_plan`) returns no problems, and `design_summary` reads "5 layers, 16 targets, 57 tests, 0 gaps". There is no `Suggested.lean` at the design stage. The Conventions say what the acceptance file will state: 2.4(a′) and (c′) against the pinned Mathlib, for functions ℕ → R over a ring R.

The Summary opens with the filed end goal: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through RestrictionToSynchronizedIntervalsPartVIII. The wording is mine.

## What I read

- The filed text (`filed.md`), the triage (`target.md`) and the triage report.
- The supplier texts, copied into the job's scratch directory before use:
  - Six open roadmap pull requests, at the heads `roadmaps show` printed: RestrictionSpacesOfStations (#9131), RestrictionSpacesOfStationsPartII (#9230), RestrictionSpacesOfStationsPartIII (#9112), InterpolationAtRetainedPlacesPartII (#9347), InterpolationAtRetainedPlacesPartIII (#9349) and ExtractionOfGaussianFlags (#9330). The section check later named the same pull requests, at cbeab32, c369113, cd41dea, a2333eb, b7018da and 33b19a5.
  - Five board designs on board main: HyperfiniteLengthCategories and its Parts II, III and V, and VerticalFluxReduction.
  - The design of RestrictionToSynchronizedIntervalsPartIII as submitted on its job branch (commit 7132523, 6 layers).
  - The design of RestrictionToSynchronizedIntervals as submitted on its job branch (commit 5bd35a4). Its review record there says accepted, 0 findings.
- Every supplier clause that a route uses, at the heading id it cites. The main ones:
  - RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.8, 3.9, 3.13, 3.16 and 5.19;
  - RestrictionSpacesOfStationsPartIII §§1.1, 1.3–1.5 and 2.7–2.10;
  - RestrictionSpacesOfStations §§1.5–1.7, 3.13 and 5.19;
  - HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.7(d) and 5.14;
  - HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9, 3.13 and 3.14;
  - HyperfiniteLengthCategoriesPartV §1.1(c); VerticalFluxReduction §1.1; InterpolationAtRetainedPlacesPartII §1.9; InterpolationAtRetainedPlacesPartIII §1.1; ExtractionOfGaussianFlags §1.1(a);
  - RestrictionToSynchronizedIntervalsPartIII §§1.3, 1.7, 2.11, 3.12, 3.13, 4.15 and 5.16–5.18;
  - RestrictionToSynchronizedIntervals §4.12.
- The ten restated library files of OAI26lib at commit 25d68c0, each in full through the worker's cache: EllipticRank/Dense/{Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim}, EllipticRank/Rebase/{MM, Peer} and EllipticRank/ScaleOracle. Each filed statement matches its declaration, including where the class arguments `[Pages z]`, `[PlusPage z]`, `[z.G.Small Quota]` and `[g.Pocket]` are present or omitted. For example, listen is OAI26lib Dense/Echo line 59 under `[Pages z]`, and Hear.step is line 104 under `[PlusPage z]`. Full.strut (Dense/Rig line 133) omits both pages. mem_MM (Rebase/MM line 22) precedes `[Pages z]`. play (Dense/Rig line 86) takes the rig, the level and the preservation hypothesis.
- OAI26TSF and OAI26BSD at the places "What the manuscripts state" cites (witnesses below).
- The Mathlib names cited, at the pin 9a422c5:
  - `NumberField.Embeddings.card` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61, namespace NumberField.Embeddings);
  - `IsGalois.card_aut_eq_finrank` (FieldTheory/Galois/Basic.lean:106);
  - `Nat.pow_log_le_self` (Data/Nat/Log.lean:170);
  - `Real.log_le_sub_one_of_pos`, `Real.log_le_self` and `Real.log_nonneg` (Analysis/SpecialFunctions/Log/Basic.lean:309, 318, 215);
  - `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil` and `Nat.ceil_lt_add_one` (Algebra/Order/Floor/Semiring.lean:47, 63, 179, 357);
  - `Function.invFun` and `Function.leftInverse_invFun` (Logic/Function/Basic.lean:521, 546);
  - `Fintype.equivFin` (Data/Fintype/EquivFin.lean:79).

  From the Lean core of the pinned toolchain v4.37.0-rc1: `Nat.mod_mod` (Init/Data/Nat/Lemmas.lean:834), `Nat.mod_mod_of_dvd` (Init/Data/Nat/Dvd.lean:113) and `Nat.testBit_eq_decide_div_mod_eq` (Init/Data/Nat/Bitwise/Lemmas.lean:133).

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| Scope paragraph (eight parts; this part's results; layers; class arguments) | Summary, How to read the build, Conventions, Scope and ownership | reworded. The class arguments are carried as hypotheses Pages(z), PlusPage(z), "Quota G-small" and "g a pocket scale", exactly where the filed statements ask them. |
| Statuses (T1; T2; proved in the collection's Lean development) | Conventions, "Statuses and the collection's proofs"; Status line of each section | same. Every section is T1, and 4.11 is definitions with (a) T1. "Proved in the collection's Lean development" is said of the files the Locators name. The primed clauses, the Checks and the comparisons are named as written here. |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded. Short ids follow the suppliers' heading ids (Conventions table). The owners the list omits are cited where they live: VerticalFluxReduction §1.1, InterpolationAtRetainedPlacesPartII §1.9, InterpolationAtRetainedPlacesPartIII §1.1 and ExtractionOfGaussianFlags §1.1 (triage C3). The filed citations of Part III §3(a) and §16 for the same steps are kept beside them. |
| Conventions (z, m, U, R_x; the pages; ≲, ≈; M1, M2; Source lines) | Conventions | reworded. Manuscripts are cited by printed number and page, not by build/main.tex lines. The library is cited by file and declaration name, not by line (triage C2). Renames follow triage C6 (table in Conventions). |
| §1 | 1.1 | reworded (res(s, t) is written resX(s, t), its name in RestrictionSpacesOfStationsPartII §2.7). |
| §2 | 1.2 | reworded (noise is written spill; W in the route is written P). |
| §3 | 1.3 | reworded (the target integer ⌊x⌋ + 1 is written x̂). |
| §4 | 2.4, with (a′) and (c′) | reworded (the station field is K; k is the bit count). (a′) and (c′) are added beside (a) and (c), as G1 asks, and (a) and (c) stay targets that follow from them. |
| §5 | 2.5 | reworded. scalar(X(s), i) is cited at VerticalFluxReduction §1.1(b), and its commutation with maps at Part III §1.3(a), as filed. |
| §6 | 2.6 | reworded |
| §7 | 3.7 | reworded |
| §8 | 3.8, with (a′) | reworded. (a′) is added (G2), and (a) is its case h = v(g). |
| §9 | 3.9 | reworded (the mesh size n is N, Row(n) is Nodes(N), step(i) is tick(i), and the third index k is l). |
| §10 | 3.10 | reworded |
| §11 | 4.11 | reworded (Row(n) is Nodes(N); the guard map is row(select(σ), o), as filed). |
| §12 | 4.12 | same |
| §13 | 4.13 | same |
| §14 | 4.14 | reworded. The statement is as filed. The Needs line drops the filed §13, which the route does not use. |
| §15 | 5.15 | reworded (the free W ∈ ℕˢ is E). The Needs line adds 2.4 and 4.11, because the statement uses ribbons that fit k and Guards(k, N). |
| §16 | 5.16 | reworded (the horizon's exponent L is Λ; K = 510000000 is written out, since K names the station field). |
| §17 (1)–(7) | What the manuscripts state, items 1–7 | moved, and reworded in my own words with printed pages. The pointer of item (1) to Part VIII §12(b) stays prose, as "RestrictionToSynchronizedIntervalsPartVIII … clause (b) of its twelfth section": Part VIII is later in the order (triage C5) and has no design yet. |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; sources.toml | same keys (OAI26lib, OAI26TSF, OAI26BSD); `cited_for` follows the new ids |

No filed statement is dropped, weakened or replaced. Each status stays as filed.

## Beyond the filed text

- The general clauses 2.4(a′), 2.4(c′) and 3.8(a′) (triage G1 and G2).
- The layer titles, the Conventions tables (numbering, supplier ids, words with two meanings), the witnesses, the junk values, the guide to the layers, and the Examples and Dependencies of each layer.
- The Checks of every section. They include the agreement of bit_f(j) with Lean core's testBit (2.4), the non-example showing that the fit is what makes 2.6's hypothesis informative, and the observation in 4.12 that k > 0 follows from the dial.
- The Downstream consumers list. It records the ids each later part cites, as the triage counted them: Part VI §7(a); Part VII §§7–8; Part VIII §§11–16.
- The sentence in Scope and ownership that 1.1(a) and 3.9(d) are facts about the plus slots of RestrictionSpacesOfStationsPartII §5.19(a).

## Doubts about the filed text

None about truth: I checked every route step against the cited sections and the library files (adversarial pass below). Plain slips and redundancies, recorded rather than acted on where they touch a statement:

1. The filed Needs of §14 names §13, which neither its statement nor its route uses. The Needs line of 4.14 omits it; the statement is unchanged.
2. The filed Needs of §15 omits §4 and §11, although (b) speaks of ribbons fitting k and (c) of Guards(k, n). 5.15's Needs line adds 2.4 and 4.11.
3. The rig's condition k > 0 (§11(b)) follows from the dial at k: logUnit(n)·W ≥ 2, since n is infinite and W > 0. It is kept as filed, and the Check of 4.12 records the implication.

## Ownership against open work

- **Searches.** I searched main and the 547 open roadmap pull requests (`roadmaps grep -i`) for RadixSync, attuned, guard theorem, guard menu, plus slot, jingle, slot mesh, evaluation leakage, probe law, winding lemma, bit matri, ribbon and closeness of logarithms.
  - RadixSync is defined only by RestrictionSpacesOfStationsPartIII §2.10, which this part uses.
  - Plus slots are defined by RestrictionSpacesOfStationsPartII §5.19(a) and used by RestrictionSpacesOfStationsPartVI. No roadmap states that live slots are plus slots or that plus slots are closed downward (searched `offstage|Extra.inner|every live slot|is a plus slot`).
  - Every other pattern has no match, or only unrelated hits (ribbon graphs, quantum bit matrices).
- **Board packages.** The only other owners on the board are the family's suppliers, each cited.
- **Pocket scales have two owners in two designs.** RestrictionToSynchronizedIntervals defines them at its §4.12(a) (commit 5bd35a4). RestrictionToSynchronizedIntervalsPartIII also defines them at its §1.7(d) (commit 7132523), with the same definition 1 ≺_v(G) log H. Its Scope says that Part I comes later and cites it.
  - This design cites RestrictionToSynchronizedIntervals §4.12(a) for the notion, because the filed text cites Part I §12(a) ("Citations as filed").
  - It cites RestrictionToSynchronizedIntervalsPartIII §1.7(d) for the rule on testable maps at a pocket scale, as filed.
  - Which of the two designs owns the definition is for them to settle; this part needs one owner earlier than itself, and both are.
- **No other duplication.** No declaration of a roadmap I can read is restated, and there is no `Suggested.lean`, so no Lean name of this roadmap collides with another's.

## Notions moved down, proposed Part IIs, gaps

- Notions moved down from later roadmaps: none. Nothing here needs Parts V–VIII. The pointer to Part VIII in item (1) of What the manuscripts state is prose.
- Proposed Part IIs: none.
- Gaps: none. Every route step lands on a pinned declaration, a section of a supplier at its heading id, or an earlier section.
- Supplier additions: none.

## Sources

`sources.toml` keeps its three entries (OAI26lib, OAI26TSF, OAI26BSD; author-page, certified). Only `cited_for` changed, to the new ids, and the version notes now name "What the manuscripts state" in place of "§17". `sources check` reports 0 problems, and `gates.manifest_text_problems` returns none. Every source was readable; there is no `needs-references.toml`.

Manuscript witnesses (worker extraction lines). Printed pages equal page positions; the running head "468 Finiteness of Tate–Shafarevich groups" is at OAI26TSF line 23344.

| Item | Locator | Witness |
| --- | --- | --- |
| (2) | OAI26TSF Theorem 17.15, p. 467 | OAI26TSF line 23332 (page marker 467 at 23294): projectors and partial flips of address bits, multiplication by powers of two from width one to width two |
| (1) | OAI26TSF Definition 17.16, p. 472 | line 23569 (marker 472 at 23553): height and generator leakages G-negligible |
| (3)–(5) | OAI26TSF Theorem 17.17, p. 472 | lines 23584–23610: extension to sections and to slots with log band length at most .58; preservation rules; (ii), (iii) |
| (7) | OAI26TSF Definition 18.1, p. 476 | lines 23792–23795 (marker 476 at 23751): log endpoints and thickness on B0⁻¹ℤ |
| (7) | OAI26TSF Definition 18.9, p. 489 | lines 24496–24498 (marker 489 at 24443, 490 at 24499): log a rounded down, log b and t up |
| (6) | OAI26BSD Definition 3.62, p. 85 | OAI26BSD line 4166 (marker 85 at 4161): the leakage of a cut under an endomorphism |

The only works in References are the collection's three texts. As far as I can tell, all of 1.1–5.16 is new with the collection, since its objects (plates, slots, marquees, cuts, guard menus) are its own. Classical facts in the routes are cited to Mathlib: the floor and ceiling bounds, log x ≤ x − 1, the number of embeddings of a number field, the order of a Galois group, and the binary digit of a natural number.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) live ⇒ plus; μ_s + 1 ≤ ports | band (1, 2), t = 1; band (1/bar, 2/bar), t = 1; loft = 3 and 1/2 | (1, 2): 1 ≤ loft, 1 ≤ bar², 2 ≤ slotCap, so plus and live; (1/bar, 2/bar): 1/a = bar not moderate at d, so plus and not live; loft² + 2 − loft − 1 = 7 at loft 3 and 0.75 at loft 1/2 | holds; strict inclusion | Checks added |
| 1.1(b) jingles | i = 0 | jingle(0) = vx(1, ports, natMat 1) = vx(1, ports, 1) | holds | Check |
| 1.1(c) listening | U = ⊥; U = V(1) | reaches ⊥ and whole sections: f(⊥) = ⊥ ≤ R; f(V(ports)) ≤ X(s) = R_(μ_s) | holds | none |
| 1.2(a)–(c) | s plus not live, for (a) | (a) asks s live: br(s, A) obeys the cold page only for live s (ColdPage (4)–(9)) | hypothesis needed | none |
| 1.2(d) step law | vector-space model: P a line, φ(S) another line in a plane | D(φS ⊔ P, P) = 2 − 1 = 1 = D(φS, P); mirrored D′ gives 0 and 1 | holds for D as defined, fails for the mirror | Check |
| 1.3(a) all widths | x = 0, x = 2.5; leakages (0, 1, 0, 1) | x̂ = 1 and 3; ⌈0⌉ = 0 leaves no step; mean value at x̂ = 3: 3·(0 − 1) = −3 ≤ −1 at i = 0 and i = 2 | the step law is needed; holds with it | Checks |
| 1.3(b) vertical stability | ht A ≥ 1/2 | Pass(μ_s, μ_s, A) needs μ_s + 1/2 ≲ μ_s: false | enlarged width needed | Check |
| 2.4(a), (a′) split | f(σ) = 6 and 5, j = 1, a beats at 2; a(i) = i over ℤ | 6 mod 4 = 2, bit 1: a(0) + a(2) − a(0) = a(2) = a(6); 5 mod 4 = 1, bit 0: a(1) = a(5); a(i) = i gives 2 ≠ 6 | holds; the beat at j + 1 is needed | Checks |
| 2.4(a′) centrality | 2 × 2 integer matrices | E₁₂E₂₁ = E₁₁ ≠ E₂₂ = E₂₁E₁₂; 0, 1 central | holds only for 0/1 values | Check |
| 2.4 bit convention | f(σ) = 5 | bits 1, 0, 1, 0 at j = 0..3; shifted variant gives 1 at j = 1; ⌊5/2⌋ mod 2 = 0 agrees with testBit | holds | Check (agreement with testBit) |
| 2.4(c), (c′) unpacking | f(σ) = f(τ); Γ empty | no reel reads A with A_σ ≠ A_τ; for Γ empty no a takes only values of A | injectivity and nonemptiness needed | Checks; nonempty Γ in (c′) |
| 2.4(d) calm bounds | B = C = 1; i = 0 | ht(1 − 1) = 0 ≤ max(0, 0) + 1/n; logSize(0) = 0, wind(j, a, 0) = half₀ | holds | none |
| 2.5(a) small scalars | i = 0, 1 | br(s, vert 0) = 0 = scalar(X, 0); br(s, vert 1) = id = scalar(X, 1) | holds | Check |
| 2.5(b) fork | bit ≡ 1; bit ≡ 0; k = 1 | map = child at 1; map = child at 0; samples(1) = 8 children | holds | Check |
| 2.5(c) allowances | k = 3; j > k | al = x + 3/4, 1/2, 1/4, 0; each step 1/4 = 1/(k + 1); the step identity holds for every j | holds | Check |
| 2.6 branch stability | f constant on two branches; A = vert(scalar(1/2)) over ℚ(i); k = 2 | all bit matrices 0, so the hypothesis is vacuous and A with A_σ = 1, A_τ = 0 is unreachable; c = 2 gives vert(1), htB 0 ≤ (log 2)/n + 1/n; allowances h, h + 1/3, h + 2/3 | fit needed; clearing works | Checks |
| 3.7(a)–(b) masks | A = 0; A = vert 1, x ≤ y | MM(s, x, y, 0) = v(x) × ker zone; the mirrored convention swaps the factors; diagonal (a, a) ∈ MM(s, x, y, vert 1) | holds | Checks |
| 3.7(b) height | y = μ_s | ker ev(s, μ_s) = ⊥, zone den of height 0: height(MM) = 0 | holds | Check |
| 3.7(d)–(e) | x ≈_G x′; t ≤ s with μ_t < μ_s not close | (e) asks μ_s ≈_G μ_t: otherwise dim X(t) < dim X(s) and resX is not injective | hypothesis needed | none |
| 3.8(a), (a′) | x = ε, y = 2ε tiny; h standard | log y − log x = log 2, 1/x − 1/y = 1/(2ε): not close, 1/x not moderate; for standard h, continuity of log at points bounded away from 0 | moderate reciprocal needed | Checks |
| 3.8(b) peers | bands (1, 2) and (1 + ε, 2); bands (1, 1 + ε) and (1 + 2ε, 1 + 3ε) | ℓ differs by log(1 + ε) ≤ ε; meet (1 + ε, 2); second pair: max a = 1 + 2ε > 1 + ε = min b, no meet | the lower bound on μ_s is needed | Checks |
| 3.9(a) rounding | N = 10, x = 0.37 and x = 10 | i = 3, 4; at x = 10, i = 100 = N² | holds; the axis needs N² + 1 points | Check |
| 3.9(c) inner mesh slot | bands (1.05, 2.1), (1, 1.95), (1, 1 + 1/(2N)) | a up to 1.1 keeps 2.1 ≤ 2.2 (down to 1.0 breaks the cap); chair (1.0, 1.9), t = 1.0; for the last band at most one mesh point lies in [a, b], and res μ_s = 0 | holds; res μ_s ≠ 0 needed | Checks |
| 3.9(d) | t = s | trivially plus | holds | none |
| 3.10(a) | res μ_t < res μ_s | dim X(t) < dim X(s): resX surjective, not injective | equal residues needed | Check |
| 3.10(b) vacuity | is the hypothesis on mesh slots ever vacuous? | for res μ_s ≠ 0, 3.9(c) gives chair(r) ≤ s, a plus slot by 3.9(d), so the hypothesis is used; for res μ_s = 0, dim X(s) = 0 | not vacuous | Check |
| 4.11 menu | depth 2, k = 3, N = 1, ports 11 | 4·24·3·8·121 = 278 784 | count as stated | Check |
| 4.12 guard theorem | k = 0; U = ⊥ and U = V(1) | k = 0 makes Guards empty, but the dial excludes k = 0 (logUnit(n)·W ≥ 2 > 1 = 2⁰); ⊥ and V(1) are attuned and kept by every map | holds; k > 0 implied by the dial | Checks |
| 4.13 radix | U = ⊥; U = V(1); no roomy | mass 0, dim 0; dim = res W·unit = res W·mass; without roomy, loft² need not be a width (loft is moderate at bigger, not at basic) | holds with the marquee's roomy | Checks |
| 4.14 probe | loft 3, μ_s = log 2; cart 0; U = V(1) | cuff = 11 − 0.693 = 10.307 and μ_s + cuff = 11; costCart(c, 0, ⊥) = height of the zone of ker ev(s, c.y), equal to height(MM(s, x, c.y, 0)) of 3.7(b); both sides 0 at U = V(1) | consistent with 3.7(b) | Checks |
| 5.15(a) | k = 0; log 0 | log 0 = 0, moderate | holds with the junk value | Check |
| 5.15(b) depth bound | card L = 3, dg = 2 | depth = 2, 2 log 2 = 1.386 ≤ log 6 = 1.792 | holds | Check |
| 5.15(b) winding | dg = 4, k = 2 and k = 1 | log 4 = 2 log 2, fits 2; at k = 1, log 4 ≤ log 2 fails | holds | Check |
| 5.15(b) notch span | n = 10, E = 3 | logUnit = 14, 42 ≤ 64 at k = 6; hypothesis needs k ≥ 5.91; agrees with Part III's dial Check (42 ≤ 64, not ≤ 32) | holds | Check |
| 5.15(c) guard trim | the count of 4.11 | 4·8(depth + 1)·k·(N² + 1)³·ports², a product of g-moderate factors | holds | none |
| 5.16(a) step (i) | y = 10, x = 5e^10 | log x = 11.61 ∈ [5, 20] | holds | Check |
| 5.16(b) low, thin | j = 0; thin at the precision | log Slack_0 = Qbits·log 2, equivalent to l and above l/log log l by the factor log log l: SlackS_0 not low; precision < Cloud_1 since l/log log l ≤ C·Qbits < 2^(Slackbits_1) | j > 0 needed; thin uses the ceiling | Checks |

Context (step 2). Each statement's standing hypotheses are in its own sentence, never in a shared block: the pages, the plus page, U full, s live or plus, Quota small, g a pocket scale. Generality (step 3): G1 holds over every ring and index type, and G2 at every element of ℝˢ. 3.9(c) is stated at every scale G, and 3.7–3.8 for plates plain or not; marquees exist only for plain plates. Duplication (step 9): neither pinned library has internal types, plates, slots, cuts or marquees. Mathlib has the binary digit (`Nat.testBit`), which 2.4 compares and does not restate.

## Checks

**Dependency direction** (`gate --candidate … --only RestrictionToSynchronizedIntervalsPartIV`), on the final README:

```
candidate: RestrictionToSynchronizedIntervalsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 961 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The check ignores names that are not in the order, so it does not see the board-only suppliers. All of them are earlier than this part: the HyperfiniteLengthCategories parts and VerticalFluxReduction are in the merge order, and RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII are designs whose consumers include this part.

**Section needs** (`gate --sections`), on the final README against content main: the check reads the six open-PR suppliers at their heads (#9330 at 33b19a5, #9347 at a2333eb, #9131 at cbeab32, #9230 at c369113, #9112 at cd41dea, #9349 at b7018da). It then reports "72 finding(s) against d38b6c6a5159" (exit 1). All 72 are UNRESOLVED with "no roadmap has that name". There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The unresolved citations, by README line:

| README line | Section | Citations reported "no roadmap has that name" |
| --- | --- | --- |
| 102 | 1.1 | HyperfiniteLengthCategories §§4.9, 4.11; HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartIII §4.16; RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.18 |
| 132 | 1.2 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.9, 3.14; RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.17, 5.18 |
| 154 | 1.3 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartIII §3.9; RestrictionToSynchronizedIntervalsPartIII §§1.7, 5.18 |
| 200 | 2.4 | HyperfiniteLengthCategories §2.5 |
| 229 | 2.5 | HyperfiniteLengthCategoriesPartII §1.2; RestrictionToSynchronizedIntervalsPartIII §§1.3, 3.12, 3.13, 4.15, 5.16, 5.17; VerticalFluxReduction §1.1 |
| 251 | 2.6 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 3.14; RestrictionToSynchronizedIntervalsPartIII §§3.12, 5.17 |
| 296 | 3.7 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §§2.5, 3.9, 3.13 |
| 322 | 3.8 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §§1.1, 1.2 |
| 353 | 3.9 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §§1.2, 2.6 |
| 378 | 3.10 | HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 3.14; RestrictionToSynchronizedIntervalsPartIII §5.18 |
| 418 | 4.11 | HyperfiniteLengthCategories §§3.6, 4.9, 4.11; RestrictionToSynchronizedIntervalsPartIII §§4.15, 5.18 |
| 437 | 4.12 | RestrictionToSynchronizedIntervalsPartIII §5.18 |
| 460 | 4.13 | RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.18 |
| 492 | 4.14 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13; RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.17, 5.18 |
| 532 | 5.15 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14; RestrictionToSynchronizedIntervals §4.12; RestrictionToSynchronizedIntervalsPartIII §§1.7, 2.11, 3.12, 4.15 |
| 557 | 5.16 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14; HyperfiniteLengthCategoriesPartV §1.1 |

Counted by supplier: HyperfiniteLengthCategories 10, HyperfiniteLengthCategoriesPartII 15, HyperfiniteLengthCategoriesPartIII 16, HyperfiniteLengthCategoriesPartV 1, VerticalFluxReduction 1, RestrictionToSynchronizedIntervals 1 and RestrictionToSynchronizedIntervalsPartIII 28.

Each of these seven suppliers exists only as a board design. None is on main or in a roadmap pull request, so the check has no text to read. These lines are sequencing, not defects of the README. Proof:
- I made a shared clone of content main and wrote into it the five board designs on board main (the four HyperfiniteLengthCategories parts and VerticalFluxReduction) and the submitted designs of RestrictionToSynchronizedIntervalsPartIII (7132523) and RestrictionToSynchronizedIntervals (5bd35a4), each as `TauCetiRoadmap/<Name>/README.md`, and committed them.
- The same check on the clone gives "0 finding(s)", exit 0.
- Before the Part I design was added it gave exactly 1 finding (RestrictionToSynchronizedIntervals §4.12).
- A negative control resolves the citations for real. I changed one Needs item of 1.1 to HyperfiniteLengthCategoriesPartIII §4.97. That run gives the extra line "HyperfiniteLengthCategoriesPartIII §4.97: not in the README".

So every signed citation resolves once its supplier's design is readable, and the lines clear as those suppliers become roadmap pull requests. The citations are signed as the brief requires; the bare form would hide them from the check.

**Full gate on a scratch tree.** I ran `gate` on a scratch tree holding this README, a placeholder `Suggested.lean` and a metadata file. Every counter is 0 (latex, tex, residue, readme-ids-missing, statement-hygiene, layer-ids and the rest) except `depcheck=1` ("NOT IN ORDER", expected for a design) and `git=1` (the scratch tree is not a git repository).

**Other checks.**
- The worker's README scans (`scan_process_residue`, `scan_latex`, `scan_pr_numbers`, `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`, `scan_tex_residue`) find 0 hits, and `readme_targets` finds 16 sections.
- `depgraph.sign_problems` reports 0 problems.
- `roadmaps resolve` lists only the board-only suppliers above as found nowhere, and no Lean name.
- The plan validator reports none.

## Untrusted text

Nothing in the filed text, the triage, the supplier READMEs, the library files or the manuscripts asked for any action; there was nothing suspicious to quote.
