# PKG-GlobalAndLocalRegisters

The accepted design is written out as the package `packages/GlobalAndLocalRegisters/`:
- `README.md`: the design's fifteen sections 1.1–5.15 with their ids, clauses, Checks and worked examples, plus the closing comparison with the manuscript;
- `Suggested.lean`: the statable part of the headline on levels of cardinality;
- `metadata.toml`: `topic = "math.NT"`, `core = true`, as in the sibling packages SimultaneousFeasibilityOfPrices and PressureLawsAndTaggedPacketsPartIV;
- the one supplier addition, DeligneWeightsAndPurity §0.20, under `additions/` and recorded in `additions.json`;
- `sources.toml`, updated.

`design/plan.json` is unchanged: its one `gaps` entry is realised as a unit, so nothing is removed from the plan.

Nothing in the mathematics was re-planned. The changes from the design are:
- the review's notes C01, C02 and N01 are applied (C03 cannot be applied yet, see below);
- the planned section is turned into DeligneWeightsAndPurity §0.20;
- the Lean names are added to 1.1;
- the comparison-only roadmaps are moved out of the supplier contracts.

## Headline theorems

| Headline | Section | Lean |
| --- | --- | --- |
| Levels of cardinality: the closure rules of a level; sets of subsets and function types raise the level by one; ℂ_p has every level ≥ 1 | 1.1(b), (c) | stated: `HasLevel` (definition), `HasLevel.sigma`, `HasLevel.list`, `HasLevel.set`, `HasLevel.arrow`, `hasLevel_padicComplex` |
| #Alphabet_n = ℶ_n | 1.1(e) | not statable: it needs the alphabets of HyperfiniteLengthCategories §1.1(a), which are not at the pins. `HasLevel` is therefore written with ℶ_n, the form 1.1(e) shows equal |
| Levels of A_inf | 1.1(c), (f) | not statable: the ring of ghost sequences of PressureLawsAndTaggedPackets §1.4 is not at the pins |
| Existence of price readers | 1.4 | not statable. Missing: palettes, extras, tables with Blanket, Cap, tickets, Holds and the contract (SimultaneousFeasibilityOfPrices §§1.1–1.7); tests (PressureLawsAndTaggedPackets §1.6); oracle tickets and worlds (HyperfiniteLengthCategoriesPartV §1.1) |
| Evaluation against good worlds | 2.6(d), (e) | not statable. Missing: inputs (internal frames, scales, residue fields); bounded internal readers; observers with a fullness |
| The register signature | 3.8 | not statable. Missing: internal shapes of moderate volume, legality, and knobs, coherence and signatures at a scale (HyperfiniteLengthCategoriesPartIII §1.2) |

The delivery class (5.15(d)) is a definition over all these carriers. Its construction belongs to GlobalAndLocalRegistersPartV. The module docstring of `Suggested.lean` names each headline that is not statable, with what it lacks.

`HasLevel` holds for types of every universe. The library's `Space` (OAI26lib, EllipticRank/FQ/ShelfSpace.lean, `Space`, at OAI26lib line 16 of its extraction) is #α ≤ #Alphabet n for `α : Type`. So the Lean form is the README's definition compared after lifting, as 1.1 says, and 1.1(e) identifies the two forms.

## What the README could not support

- **Signed citations of the board-only suppliers (review note C03).** HyperfiniteLengthCategories, its Parts II, III and V, and RestrictionSpacesOfStations still have no roadmap pull request. `roadmaps list` at the index of 2026-12-25T22:29:04Z lists none of them; they are accepted board designs (RestrictionSpacesOfStations has an accepted package).
  - So their citations stay in the bare form `Name k.n` on the *Needs:* lines and in the Dependencies.
  - Evidence: a scratch copy with the single change "HyperfiniteLengthCategories §1.1" on the *Needs:* line of 1.1 gives `sections: 22 finding(s)`, all `UNRESOLVED … no roadmap has that name`. The README as written gives 0.
  - The port must write the sign on all of them once each supplier has a roadmap pull request.
- **The exact id of the addition on the *Needs:* line.** The *Needs:* line of 1.1 names the addition as "DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities through dense subsets, isomorphisms extending two embeddings and fixed fields of automorphism groups)". The exact id `DeligneWeightsAndPurity §0.20` stands in the route of 1.1(c), in the Layer 1 Dependencies, in Scope and ownership and in the supplier contracts.
  - Tested on a scratch copy with `DeligneWeightsAndPurity §0.20` on that *Needs:* line:
    - against main: `UNRESOLVED: …README.md:72: DeligneWeightsAndPurity §0.20: mentioned in the README, never defined` (1 finding);
    - against a clone with the unit applied: 0 findings.
  - The worker applies the unit at the port, after which the exact id can replace the title form.

## Notions moved down from later roadmaps

None. Every supplier is earlier in the merge order: GlobalAndLocalRegisters is at line 622 of `merge-order/ORDER.txt`, after RestrictionSpacesOfStations (621).

## The supplier addition

`gaps` entry `dwp-cardinality-embeddings-fixed-fields` → `additions/dwp-cardinality-embeddings-fixed-fields.md`, with no `.lean`. DeligneWeightsAndPurity's `Suggested.lean` carries signatures only for its headlines (§§1.5, 1.10, 4.4, 9.7), and §0.5 has none.

- **Placement.** Supplier DeligneWeightsAndPurity (on main), layer "Layer DWP.0: Eigenvalue weights and functorial linear algebra". The unit is appended after the layer's last unit, `### 0.19.`, in the same form: a `###` heading with an id and a dot, a `#### Checks` subsection, then a *Needs:* line and a Sources line.
- **Id.** 0.20, the next free id. The only "0.20" in the supplier's README is in "SchemeAndStackFoundations §§0.9, 0.11, 0.20–0.21", which cites another roadmap and is no reason to skip. The open pull requests #6810 and #7284 change DeligneWeightsAndPurity (citations only) and add no §0.20. No board package adds a unit to Layer DWP.0; the gaps of EllAdicHomotopyTypesAndWeights, GlobalShtukasAndFunctionFieldLanglandsPartII and MotivicStructuresInModuliOfCurves concern later layers.
- **Content.** The three clauses (v)–(vii) of the filed addition, with labels continuing those of §0.5:
  - (v) is stated for first-countable Hausdorff spaces, and the filed metric case follows from it.
  - The routes cite Mathlib and Tau Ceti declarations, all checked at the pins (list under Duplication).
  - Four Checks.
  - The sources are written out in the Sources line (Scholze, arXiv:1709.07343v4, Remark 4.3, p. 20; the Stacks project, chapter Fields, Tags 030F, 09GU, 09GV and 030M), because the supplier's references list has no keys for them. These are the locators this README gives under References.
- **Check output.** A scratch run of the worker's `additions.package_problems` (plan, package and the content checkout's `TauCetiRoadmap`) gave `problems: []`. `apply_package` applied the unit under the id it carries: `{'dwp-cardinality-embeddings-fixed-fields': ('0.20', 'Cardinalities through dense subsets, isomorphisms extending two embeddings, and fixed fields of automorphism groups')}`, with the id map `{}`.
- **Is it already stated?** No:
  - Neither pin has the bound #Y ≤ (#D)^ℵ₀.
  - Neither pin has #ℂ_p = 𝔠 as a declaration. Tau Ceti has the ingredients of a second route: `PadicComplex.separableSpace` (TauCeti/NumberTheory/Padics/Complex/Basic.lean) with `TauCeti.mk_le_continuum_of_secondCountableTopology` (TauCeti/Topology/Bases.lean) and Mathlib's `UniformSpace.secondCountable_of_separable`. The README names them in Scope and ownership and in the contracts.
  - Clause (vi) has its equivalence in Tau Ceti (`TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`) and its cardinal clause only for a countable ring (`TauCeti.IsAlgClosed.exists_ringEquiv_extend`, and `TauCeti.trdeg_eq_cardinalMk` for a countable k).
  - Clause (vii) is in Tau Ceti only for a perfect subfield (`TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`).
  - `roadmaps grep` on main and every open pull request found no statement of these clauses. Queries: "first-countable Hausdorff", "(#D)^ℵ₀", "#ℂ_p", "ℂ_p = 𝔠", "fixed field of the automorphisms", "transcendence degree.*extend"; the last matched only unrelated routes in ArakelovGeometryAndAbelianHeightsPartII, HeightsRationalPointsAndObstructionsPartII and LogicAndDefinabilityInNumberTheoryPartII.

The README cites the unit as DeligneWeightsAndPurity §0.20 and lists it under "From TauCetiRoadmap.DeligneWeightsAndPurity".

## Duplication sweep and removals

Removals: none. Checked by object on main, at the heads of the open roadmap pull requests (`roadmaps grep`) and at the pins:
- **Searches with no match anywhere:** "level of cardinality", "levels of cardinality", "price reader", "depth complete", "compiler pairing", "register signature", "delivery class", "Alphabet_n".
- **"ℶ_n":** used, not owned, in DiamondsAndVStacks and SolidAnalyticRings.
- **Overlap report:** it lists no other pull request that changes this roadmap and no dropped id. The closest open roadmaps are SimultaneousFeasibilityOfPrices and its Parts II–IV and PressureLawsAndTaggedPacketsPartIV, and this roadmap cites them. None of them defines price readers, spines, qualified tests, registers, compilers or the delivery class.
- **Pins:** neither Mathlib nor Tau Ceti has a level of cardinality (no `HasLevel` and no iterated-power-set cardinal), so nothing of 1.1 is deleted. The closure rules of 1.1(d) are cited as Mathlib's cardinal arithmetic in "Already in the library".

Every backticked library name in the README was checked at the pins with a scratch index of the declarations under the pinned Mathlib and Tau Ceti (`roadmaps resolve` does not check Lean names on this host). All are found. The only names not found in the libraries are the six declarations of `Suggested.lean`.

The design's "### Compared only" subsection (BooleanCircuitsAndBitArithmetic, PerfectoidSpaces, BelyiMaps) stood under `## Exact supplier contracts`, where the dependency check reads names as suppliers. It is removed there, and these roadmaps keep their one mention in Scope and ownership as comparisons.

## Review notes of the accepted design

| Note | Outcome |
| --- | --- |
| C01 (4.11, the acyclic diagram is on p. 281) | applied: the Locators of 4.11 read "OAI26TSF §10.2.2 (p. 281)" |
| C02 (5.15(c), the scale of =ₐ) | applied: "val dim U =ₐ val dim drop(U) and val ht′(U) =ₐ val ht(drop U), both at v(G), the value of the lower scale", as the filed text (=ₐ_G) and the library's fields dim_drop, ht_drop have it |
| C03 (sign the five board-only suppliers) | not actionable in this package: no roadmap pull request exists for HyperfiniteLengthCategories, its Parts II, III and V, or RestrictionSpacesOfStations; signing one id gives 22 UNRESOLVED (evidence above). The port must sign them once they are pull requests |
| N01 (Check-only supplier sections in the contracts) | applied: SimultaneousFeasibilityOfPrices §1.3 now names its zero law (§1.3(c)) as used in Checks of 1.3 and 5.14; §1.7 names Prices at a menu (§1.7(c)) in a Check of 5.14; HyperfiniteLengthCategoriesPartII §§2.5–2.7 names §2.7(b) as used in a Check of 4.11 |

## Supplier citations

Read on main (DeligneWeightsAndPurity) and at the heads of the open pull requests that add SimultaneousFeasibilityOfPrices (#8975, a3ca37f), PressureLawsAndTaggedPackets (#7656, 4300cfd), PressureLawsAndTaggedPacketsPartIV (#8422, 9924448) and BooleanCircuitsAndBitArithmetic (#7729, 9cb6560). The board-only suppliers were read in their accepted designs in this board checkout, `packages/<Name>/design/README.md`; none has changed since the design of this roadmap was accepted.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.4 | HyperfiniteLengthCategories 1.1 | yes | yes: 1.1(a) Alphabet_0 = ℕ, Alphabet_(n+1) the subsets of Alphabet_n | bare id |
| 2.5–5.15 | HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.8, 4.9–4.12 | yes | yes: 2.4(c) internal types; 3.6(d) Dyn and box; 3.8(b) testable types and probes; 4.9(c), 4.10(a) laws; 4.12(c) sections | bare ids |
| 4.11 (Check) | HyperfiniteLengthCategories §4.13 | yes | yes: (c) overspill for legal predicates on ℕˢ | Check only |
| 2.5, 2.6, 3.7, 3.9, 4.12, 5.15 | HyperfiniteLengthCategoriesPartII 1.1, 1.2 | yes | yes: 1.1(b) ≤ₐ_g a preorder compatible with sums; 1.2(c) order of scales; 1.2(d) moderate and tiny, closure | bare ids |
| 3.7, 3.8, 4.11–5.15 | HyperfiniteLengthCategoriesPartII 2.6, 2.7, 4.10, 4.12 | yes | yes: 2.6(a) val has moderate values; 2.7(b) lifts over a testable type; 2.7(d) small types are testable; 4.10 hsum; 4.12(b) hsum =ₐ val Σ; 4.12(d) res(\|I\|ₕ) > 0 for nonempty small I | bare ids |
| 3.8, 4.11, 4.12, 5.13–5.15 | HyperfiniteLengthCategoriesPartIII 1.2, 2.4, 2.6, 2.7, 3.9, 4.15, 4.16 | yes | yes: 1.2(b) coherence, 1.2(c) signature at G; 2.6(e) dim legal; 2.7(b) dim U = 0 iff U = ⊥; 3.9(b), (c) subobjects; 4.15(a) products; 4.16(d) joins | bare ids |
| 1.3–2.6, 3.10, 4.12, 5.13 | HyperfiniteLengthCategoriesPartV 1.1–1.4, 3.11 | yes | yes: 1.1(a) tickets in Alphabet_32; 1.1(c), (d) parameter triple, singletons fit; 1.2(a), (b), (d) observers, nearness, ready; 1.3(d) master; 1.4(b)–(d) linearity, bounded readers, monotonicity under Good; 3.11(b) boxed | bare ids |
| 1.2–5.13 | SimultaneousFeasibilityOfPrices §§1.1–1.7 | yes | yes: 1.1(a) mass ≥ 0; 1.3(b) Invariant, 1.3(c) LocalCore with p(c, v, 0, 0) = 0; 1.5(a) J ≤ l, l^32 ≤ L, G^64 ≤ M, 1 ≤ B ≤ l; 1.6(a)–(c); 1.7(b) Blanket, 1.7(c) Prices, 1.7(f) Cap, 1.7(g), (h) joints, tickets, contract | open pull request |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes: two-sided ghost sequences, A_inf | open pull request |
| 1.2, 3.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes: reads, tests, pull-back, shift, ≤ | open pull request |
| 1.2, 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: bounded and additive tests, the calculus (o) | open pull request |
| 4.12, 5.14 | RestrictionSpacesOfStations 2.8 | yes | yes: 2.8(a) rolling action, ρ_t = id for t ≤ 0, push, pull | bare id |
| 5.13, 5.14 | RestrictionSpacesOfStations 5.17 | yes | yes: 5.17(a) reduction data; 5.17(b) gauge with δ, lip ≥ 0 and the height; Checks use 5.18(c) and 5.19(a) ht(0) = 0 | bare id |
| 1.1 | DeligneWeightsAndPurity §0.5 | yes | yes: (iii) #ℚ_ℓ = #ℚ̄_ℓ = 𝔠 | on main |
| 1.1 | DeligneWeightsAndPurity §0.20 (Layer DWP.0, its section on cardinalities …) | the unit of this package | yes: clause (v) gives #ℂ_p = 𝔠 | supplier addition |

## Adversarial pass

Every value below was computed in this round.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `HasLevel` (1.1) | n = 0; α = ℝ; α = Empty | ℶ_0 = ℵ₀, so level 0 is #α ≤ ℵ₀, countability; #ℝ = 𝔠 = 2^ℵ₀ = ℶ_1 > ℵ₀, level 1 and not 0; #Empty = 0 ≤ ℶ_n | as stated | none |
| `HasLevel.sigma` | α = Bool, β = (A, B); α = A with constant fibre B; α empty | #(A ⊕ B) = #A + #B ≤ ℶ_n + ℶ_n = ℶ_n; #(A × B) ≤ ℶ_n·ℶ_n = ℶ_n; Σ over the empty type has 0 elements | holds | none |
| `HasLevel.list` | α empty; α = Fin 1; n = 0 | #List Empty = 1; #List (Fin 1) = ℵ₀ = max(ℵ₀, 1) ≤ ℶ_0; a rule #List α ≤ #α would give ℵ₀ ≤ 1, false | holds; the ℵ₀ is needed | none |
| `HasLevel.set` | α = ℕ; α = ℝ | #Set ℕ = 2^ℵ₀ = ℶ_1; #Set ℝ = 2^𝔠 = ℶ_2 > ℶ_1: level n + 1, not n | holds, sharp | none |
| `HasLevel.arrow` | α empty; β empty, α nonempty; ℕ → ℝ | #(Empty → β) = 1; #(α → Empty) = 0; #(ℕ → ℝ) = 𝔠^ℵ₀ = 𝔠, level 1, while the rule gives 2 | holds, an upper bound | none |
| `hasLevel_padicComplex` | n = 0; n = 1; n = 2 | #ℂ_p = 𝔠 > ℵ₀ = ℶ_0, so n = 0 fails and the hypothesis 1 ≤ n is needed; 𝔠 = ℶ_1 ≤ ℶ_n for n ≥ 1 | holds with 1 ≤ n | none |
| 1.1(c), (f) A_inf | the injection into ℤ → ℂ_p | #(ℤ → ℂ_p) = 𝔠^ℵ₀ = 𝔠 = ℶ_1, so level 1 (f), hence level 2 (c) | holds | none |
| 1.1(e) | n = 0, 1, 2 | #Alphabet_0 = ℵ₀ = ℶ_0; #Alphabet_1 = 2^ℵ₀ = ℶ_1; #Alphabet_2 = 2^𝔠 = ℶ_2 | holds | none |
| 1.2(c) | Ω = {0, 1, 2}, f the parity | fibre map 0, 2 ↦ {0, 2}, 1 ↦ {1}; ex(d, fibre) and ex(d, f) induce the same partition {{0, 2}, {1}} | holds | none |
| 1.2(b), (d) levels | finite Ω, Key and value groups of level 6 | maps Ω → Set Ω: 2^(\|Ω\|²) many; maps Ω → VG: ℶ_6^\|Ω\| = ℶ_6, below the bound 7 of the rule; codes: level 7 | holds (7 is an upper bound) | none |
| 1.3(b) | empty context, test 0 | d = max(0, no starts, no depths) = 0, so \|quote\| ≤ 0·M^20 = 0; token of volume 0: 0 ≤ spend ≤ Γ^3·0 = 0 | holds | none |
| 1.4 | the level count | codes 7, digests 8, sets of digests 9 ≤ 32; with auxiliaries of level n the count is n + 3 ≤ 32 iff n ≤ 29 | holds | none |
| 2.5 | A = 1; the scale inequalities | 1 ≤ A ≺ J gives 1 ≺ J; J ≥ 10^6 > 1 so l ≤ l^32 ≤ L; Γ ≤ Γ^64 ≤ M; d = 1/l with l ≤ L moderate, so d ≥ 1/L ≥ v(G)^(−k) for some standard k: not tiny | holds | none |
| 2.6(b) | M ≥ Γ > v(G)^n for every standard n | 1/M < v(G)^(−n) for every n: tiny; with only Γ > 1, 1/M could be ½, not tiny | holds | none |
| 2.6(e) | observer f ↦ f(blank), fullness False | for f = 0 on Done and 1 elsewhere, (b) would give 1 ≤ₐ 0 when Done(t, blank) fails | the fullness hypothesis is needed | none |
| 3.7 | I empty; I = ℕˢ | vol(pi₀ w) = empty sum = 0, active; ℕˢ not internally finite, so pi₀ is the empty shape | holds | none |
| 3.8 | I = [2], p = {0} | subtotal_{0,1}(x) = x_0 + x_1 = x_1 + subtotal_{0}(x); the rule subtotal_(p+i) = subtotal_p gives codiag = 0 and codiag∘single_0 = 0 ≠ id | holds | none |
| 3.9 | nil; x fine, y not | count(nil) = cap = cost = 0; count(y) = count(prod) − count(x) would be moderate if prod were fine | holds | none |
| 3.10 | ℤ naming ℤ/2; wait(ex(0, id), −1); indicator of 0 on ℤ/3 | code(1 + 1) = 0 ≠ 2 = code(1) + code(1); the depth becomes 0 − (−1) = 1 > 0, not bounded by 0; f(1) = f(2) = 0 but f(1 − 2) = f(2) = 0 and f(1 − 1) = 1, not additive | holds | none |
| 4.11 | D = 0; c ≡ true, c ≡ false; V with ⊤ = ⊥ | constant family y(t) = x solves; (f ⊓ ⊤) ⊔ (g ⊓ ⊥) = f and (f ⊓ ⊥) ⊔ (g ⊓ ⊤) = g; Sub V = {⊥} | holds | none |
| 4.12 | Readout(0, W); hot Fast(d) | t.eval 0 = 0 at every observer, res 0 = 0: Readout iff W(i, 0) for all i; Fast(d) ⇒ Fast(0) ⇒ Fast(e) for every e ≥ 0 by (mono) | holds | none |
| 5.13 | f ≡ c on nonempty small Ω; empty register; U = ⊥ | Σ c = res(\|Ω\|ₕ)·c, so mean = c; dim U ≤ res 0 = 0 gives U = ⊥; cash at ⊥ reads val(−2·lip·ask) ≤ₐ S | consistent | none |
| 5.14 | t = u = 0; d = 0 | mute(0) = mute(0) ⊓ mute(0); pull(U, 0, V) = U ⊓ V by ρ_0 = id, and mute ≤ red_p(zone x) gives (vii) at d = 0 | consistent | none |
| 5.15(c) (changed: the scale of =ₐ) | G′ = G; G < G′ | G′ = G: both readings agree; G < G′: \|x\| < v(G′)^(−m) for all m, and v(G) ≤ v(G′)^k, give \|x\| < v(G)^(−n) for all n, so tiny at G′ implies tiny at G, not conversely. The lower scale is the filed =ₐ_G and the library's | as stated | wording (C02) |
| 5.15(b) Check | G′ < G; a colour of mass 1 | v(G) not moderate at G′; N = ⌈v(G)⌉ slots give volume in [v(G), v(G) + 1), moderate at G, not at G′ | holds | none |
| §0.20(v) | ℝ ⊇ ℚ; Y = D = ∅; finite D in Hausdorff Y; indiscrete Y with > 𝔠 points, D a point; ℂ_p ⊇ ℚ̄_p | 𝔠 ≤ ℵ₀^ℵ₀ = 𝔠 (attained); 0 ≤ 0^ℵ₀ = 0; Y = D, m ≤ m^ℵ₀ for m ≥ 1; 1^ℵ₀ = 1 < #Y (Hausdorff needed); #ℂ_p ≤ 𝔠^ℵ₀ = 𝔠 and ≥ 𝔠 | holds | none |
| §0.20(vi) | K = ℚ, L = ℚ̄, M = an algebraic closure of ℚ(x); K = ℤ into ℂ and ℂ_p; K = ℝ, L = M of cardinality 2^𝔠 | degrees 0 ≠ 1 at κ = ℵ₀ = max(ℵ₀, ℵ₀): no isomorphism (control); 𝔠 > ℵ₀: ℂ ≅ ℂ_p over ℤ; 2^𝔠 > 𝔠: degrees 2^𝔠 on both sides | holds | none |
| §0.20(vii) | k = 𝔽_p(t) and z = t^(1/p), z = t^(1/p²); characteristic 0; z transcendental; L = k | z^p = t ∈ k, fixed and not in k; z^(p²) = t, fixed; q = 1, fixed field k; z ↦ z + 1 moves z; Aut(L/L) trivial, fixed field L, which is perfect | holds | none |

## Suggested.lean

- **Elaboration.** `lake env lean` on the package's `Suggested.lean`, run from the content checkout: exactly 5 warnings, each "declaration uses `sorry`", at lines 63, 69, 74, 79 and 86 (`HasLevel.sigma`, `HasLevel.list`, `HasLevel.set`, `HasLevel.arrow`, `hasLevel_padicComplex`). No other message. No `TauCeti.*` module is imported, so nothing had to be built.
- **Signatures checked mechanically.** A scratch copy with `#check @name` for all six declarations gave the following types:
  - `HasLevel : Type u_1 → ℕ → Prop`;
  - `@HasLevel.sigma : ∀ {α : Type u_1} {β : α → Type u_2} {n : ℕ}, HasLevel α n → (∀ (a : α), HasLevel (β a) n) → HasLevel ((a : α) × β a) n`;
  - `@HasLevel.list : ∀ {α : Type u_1} {n : ℕ}, HasLevel α n → HasLevel (List α) n`;
  - `@HasLevel.set : … HasLevel α n → HasLevel (Set α) (n + 1)`;
  - `@HasLevel.arrow : ∀ {α : Type u_1} {β : Type u_2} {n : ℕ}, HasLevel α n → HasLevel β n → HasLevel (α → β) (n + 1)`;
  - `hasLevel_padicComplex : ∀ (p : ℕ) [inst : Fact (Nat.Prime p)] {n : ℕ}, 1 ≤ n → HasLevel ℂ_[p] n`.

  Each carries its binders in its own signature and matches 1.1(b), (c) of the README. Nothing changed.
- **Imports.** `#min_imports` suggested `Mathlib.NumberTheory.Padics.Complex` alone, which imports `Mathlib.SetTheory.Cardinal.Aleph`. The header keeps both as `public import` lines after `module`.
- **What the file does not contain.** No `set_option`, no sorry'd data, and no example.
- **Full gate.** Simulated on a `--shared` clone of the content checkout at its HEAD, with `origin/main` set to that HEAD, the DeligneWeightsAndPurity unit applied and committed as the base, and the package's README, `Suggested.lean` and `metadata.toml` committed under `TauCetiRoadmap/GlobalAndLocalRegisters/`. Output:

```
gate GlobalAndLocalRegisters: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The clone was deleted afterwards.

## Dependency check

```
depcheck: 138 roadmaps, 686 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
sections: 0 finding(s) against 508fbd329564 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Ownership against open pull requests

Checked with `roadmaps grep` and `roadmaps overlaps` over main and the 508 open roadmap pull requests (index of 2026-12-25T22:29:04Z), and over the board packages of this checkout. This roadmap owns:
- levels of cardinality (1.1);
- admitted reads, spines and codes (1.2);
- price readers and frames (1.3, 1.4);
- inputs and the evaluation against good worlds (2.5, 2.6);
- registers, their signature, bundles, namings and commands (3.7–3.10);
- lattice programs and compilers (4.11, 4.12);
- the delivery class (5.13–5.15).

None of these is stated elsewhere. The closest open roadmaps (SimultaneousFeasibilityOfPrices and its Parts II–IV, PressureLawsAndTaggedPacketsPartIV) are its suppliers, and it cites them. No declaration of `Suggested.lean` takes the fully qualified name of a declaration in a roadmap I can read: the namespace is `TauCetiRoadmap.GlobalAndLocalRegisters`.

## Sources

- No new source was fetched.
- `sources.toml`: the `cited_for` of Stacks and ECD now name DeligneWeightsAndPurity §0.20 and the supplier contracts. `sources check` gives 0 problems.
- The four recorded sources are cited:
  - OAI26TSF and OAI26lib in the Locators;
  - Stacks and ECD in the DeligneWeightsAndPurity contract, in References and in the unit.
- From OAI26lib I opened FQ/ShelfSpace.lean (`Space` at extraction line 16, and its lemmas mono', infinite, mono, countable, real_one, real, sum, prod, sigma, surj, inj, subtype, list, multiset, set, arrow) and FQ/GhostSpace.lean (`cp` at line 19, `ainf` at line 24), both in the sources cache. For the other library files I rely on the two design reviews' field-by-field reading.
- No `needs-references.toml` was written.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope, statuses, "owned elsewhere", notation | Summary, Conventions (with the table of the suppliers' numbering), Scope and ownership | reworded, as in the design. "DeligneWeightsAndPurity §0.5, with the addition written in §1" is carried as DeligneWeightsAndPurity §§0.5 and 0.20 (next row) |
| §1 | 1.1 | reworded; (a)–(c) as filed. The Lean statements write a level as #α ≤ ℶ_n, which 1.1(e) shows equal to the filed #α ≤ #Alphabet_n. The filed addition to §0.5 is carried as DeligneWeightsAndPurity §0.20, labelled (v)–(vii) as filed: moved, since a supplier addition is a new unit at the end of its layer and does not enter an old section. (v) holds for first-countable Hausdorff spaces, with the filed metric statement as its "in particular". Status T1, as filed |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded; the filed Check kept; (e) added beside (b)–(d) |
| §7 | 3.7 | reworded |
| §8 | 3.8 | reworded |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 4.11 | reworded; the page of the manuscript is corrected to p. 281 (review note C01) |
| §12 | 4.12 | reworded |
| §13 | 5.13 | reworded |
| §14 | 5.14 | reworded |
| §15 | 5.15 | reworded. (c) now says that =ₐ is taken at v(G), the filed =ₐ_G (review note C02). The headline "route: Part V §16(d)" is carried by naming GlobalAndLocalRegistersPartV as the owner of the construction |
| §16 | "Relation to the manuscript" | moved: a comparison, not a target |
| Why it matters (end goal) | Summary, first paragraph | reworded: the three results (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), reached through GlobalAndLocalRegistersPartV |

Statuses are carried as filed: T1 for §§1, 2, 4–8, 3(b), 9(c), 10(i)–(iii), the statement of §11 and §15(b); definitions elsewhere. Nothing is made conditional.

## Beyond the filed text

- `Suggested.lean`: `HasLevel` and the five theorems of 1.1(b), (c) in Lean.
- 1.1(d), (e), (f) and 2.6(e), as in the design.
- The first-countable Hausdorff form of DeligneWeightsAndPurity §0.20(v), and its four Checks.
- In §0.20, the route of (vii) through restriction to the relative algebraic closure (Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, `TauCeti.IntermediateField.isPurelyInseparable_fixedField_top`).
- The mention of Tau Ceti's separability of ℂ_p (`PadicComplex.separableSpace`) and of the bound of a second-countable T₀ space by 𝔠 (`TauCeti.mk_le_continuum_of_secondCountableTopology`) as a second route to #ℂ_p ≤ 𝔠.
- Every Check except the filed ones of §§1 and 6; the table of the suppliers' numbering; the classical citations [Stacks] and [ECD]; the comparisons with PerfectoidSpaces §P6.2, BelyiMaps §10.5 and HyperfiniteLengthCategoriesPartIII §1.3; "Downstream consumers".

## Doubts about the filed text

- §1(c): "A_inf has every level ≥ 2" is true and not sharp; the sharper level 1 is 1.1(f). The filed clause stays.
- The delivery class has content only through the inputs that exist. Inputs carry ready, which the library proves (Particle/Ready.lean, according to the design report); I did not open that file. The filed status stands.

## Suspicious text

None. The filed text, the design, the supplier READMEs and the two library files read contain no instruction addressed to the agent.
