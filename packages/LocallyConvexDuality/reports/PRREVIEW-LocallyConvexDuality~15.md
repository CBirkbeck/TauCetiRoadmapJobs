# Review of LocallyConvexDuality (pull request #3281 at 5013765)

**Verdict:** accepted

**Summary.** Accepted: no statement of the roadmap was found false, missing a hypothesis or unsupported. The finding of the previous review (the equicontinuity criterion of §3.1) is repaired, and `Suggested.lean` elaborates with `sorry` warnings only. There are two small corrections, neither blocking: one unquantified `r` in the proof route of §1.1, and a universe restriction in the Lean form of Layer 4 that the README does not have. Three points are left to the human reviewers: a pointer to an outside formalisation, the most-cited source, which could not be read, and the references written from memory.

## C01 — In the route of §1.1 the identity `{x | gauge T x ≤ r} = r • T` holds for `r > 0` only

The route (line 345) says that the gauge of a barrel `T` is a seminorm "with `{x | gauge T x ≤ r} = r • T` closed", with no condition on `r`. For the barrel `T = {x ∈ ℝ² : |x₁| ≤ 1}` the gauge is `|x₁|`, so `{gauge T ≤ 0}` is the line `x₁ = 0`, while `0 • T = {0}`. Lower semicontinuity needs every sublevel set closed, so an implementer who uses the identity at `r = 0` is stuck.

Write "for `r > 0`", and add that `{gauge T ≤ 0} = ⋂_{r > 0} r • T` is closed as an intersection. §1.4 already states the corresponding fact correctly, with strict and weak inequalities.

## C02 — The closed graph and open mapping theorems are stated in Lean for two spaces in one universe; the README has no such restriction

In `Suggested.lean` (line 551) the section of §§4.3–4.4 declares `{E F : Type u}`. So `continuous_of_isSeqClosed_graph_of_ultrabornological`, `isOpenMap_of_surjective_of_ultrabornological` and `isOpenMap_of_surjective_of_isLFSpace` apply only when source and target lie in the same universe. The README (lines 1107–1109, 1127–1129, 1135) states them for arbitrary spaces. Only the ultrabornological space needs the universe `u`, because its definition tests against Banach spaces of its own universe; the route of §4.3 (compose with `T : X → E`, apply §4.2) puts no condition on the universe of the covered space.

Declaring `{E : Type u} {F : Type*}` for the first two, and a second universe for `F` in the LF statement, would make the Lean form as general as the prose.

## Verified sound

Previous findings at this head. R01 (equicontinuity criterion of §3.1 false when the ranges do not span): repaired. Line 813 now reads "equicontinuous if and only if it is pointwise bounded and each `{u ∘ f i | u ∈ H}` is equicontinuous; when the ranges of the `f i` span `F`, pointwise boundedness follows", with the counterexample as a Check (lines 837–841); recomputed below. C01 (third Check of §2.3): repaired, lines 623–625 now say the filter "still converges to `0` uniformly on precompact sets", and the filter statement covers countably generated filters. C02 (description omitted SpectralManifolds §3.6): repaired, the description names it. N01 (Lean names absent from the README): applied, the targets now carry their names and `isAcyclic_tfae` lists all four conditions. N02: was an offer; nothing to repair.

| Statement | Instances tried | Values computed (README side / computed side) | Result | Change |
|---|---|---|---|---|
| 0.3 Alaoglu–Bourbaki (sampled) | `𝕜^ℕ`, `U = {‖x 0‖ ≤ 1}`; `U = {0}`, `E ≠ 0` | polar `{t e₀* : ‖t‖ ≤ 1}`; `{0}` not a neighbourhood (scalar continuity fails in discrete `E`), polar is whole dual | holds, no convexity needed | none |
| 0.4 Mackey's theorem (sampled) | `ℓ²`, `{n eₙ}`; `ℓ^(1/2)`, `s_N` | `n · n^(−3/4) = n^(1/4)`, `Σ k^(−3/2) < ∞`; `d(t s_N, 0) = N (‖t‖/N)^(1/2) = (‖t‖N)^(1/2)`; mackey1946 line 259 | holds | none |
| 0.5 Mackey–Arens | `F = 0`; non-separated `F`; route | `𝔎 = {∅, {0}}`, both topologies indiscrete; preimage of compact `U°` under `F → E′` compact since `σ(F, E)` is the pullback | holds unseparated | none |
| 1.1 barrels | `T = {‖x₁‖ ≤ 1} ⊂ ℝ²`; `c₀₀` barrel | gauge `‖x₁‖`: `{gauge ≤ 0}` a line, `0 • T = {0}`; for `r > 0` equal; `T` of the Check misses `(ε/2)eₙ`, `n + 1 > 2/ε` | theorem holds; route needs `r > 0` | C01 |
| 1.4 Banach disks, ultrabornological | `B = ∅`; `B = {0}`; equivalence both ways | `∅`: Cauchy clause vacuous, absorbed; `T(ball)` is a Banach disk in Hausdorff `E`, gauge bounded on it; bourbaki1950 lines 170–203 | holds | none |
| 1.5 Mackey topology of the classes (sampled) | `c₀₀`, `{n eₙ*} ∪ {0}`; bornological converse | weak-star null, compact; hull has `‖n eₙ*‖ = n`, unbounded; dual of associated bornological topology is `E′`, so it lies below `τ`; bourbaki1950 lines 123–126, 240–243 | holds | none |
| 1.6 Permanence (sampled) | seminorm criterion per class; empty family; `c₀₀ ⊂ c₀` | `p ∘ f i` stays lower semicontinuous and bounded on bounded sets; dense subspace `c₀₀` not barrelled; bourbaki1950 lines 68–79, 271–280 | holds | none |
| 2.3 Banach–Steinhaus corollaries (sampled) | `c₀₀`, `fₙ = n eₙ*`; `𝕜^(ℕ)` filter; countably generated case | `fₙ(eₙ/√n) = √n`; `Sₙ` vanishes on `𝕜ᴺ` for `n ≥ N`, unbounded at `eₙ`; sequences along the filter are pointwise bounded; bourbaki1950 lines 94–122 | holds | none |
| 2.4 completeness of `L_𝔖` (sampled) | route; `c₀₀′ = ℓ¹`; compact family | `q(u xₙ) ≥ n²` gives null `xₙ/n` with `q(u(xₙ/n)) ≥ n`; null sequence with `0` compact; bourbaki1950 lines 292–301 | holds | none |
| 2.5 Grothendieck completeness | `c₀₀`; Lean statement both directions | `φ ↦ Σ φ(eₙ)2⁻ⁿ` is evaluation at `(2⁻ⁿ) ∈ c₀ ∖ c₀₀`; hypothesis ranges over equicontinuous `A`, conclusion an evaluation | holds | none |
| 2.6 reflexivity | `(ℓ², σ)`; semi-reflexive ⇒ quasi-complete | bidual `ℓ²` with norm, evaluation bijective, not open; Cauchy filter on closed bounded set has weak cluster point, converges to it | holds | none |
| 2.7 Montel (sampled) | `(ℓ², σ)`; product; dual | Heine–Borel, not barrelled, not reflexive; closed bounded ⊆ product of compact closures; ds1949 lines 775–791 | holds | none |
| 2.8 (DF) | `𝕜^ℕ`; metrizable strong dual | `b(n) = 1 + max_{k≤n} aₖ(n) > aₙ(n)`; `B°` bounded ⇒ `B°°` bounded neighbourhood, `E` normable | holds | none |
| 3.1 final topologies (sampled) | empty family on `𝕜`, `H = {n • id}`; spanning family; `ℝ` with `‖·‖`-pullback | `⋂ₙ{‖nx‖ ≤ 1} = {0}`, values at `1` are `ℕ`; `sup_u q(u x)` finite on the span; `(0, ∞)` not open | holds as repaired | none |
| 3.2 direct sums (sampled) | `𝕜^(ℕ)`; indiscrete summands; strong duals | `{eₙ}` in no finite sum; only seminorm `0`, whole sum bounded; polars of `∏ Bᵢ` give `Σ p_{Bᵢ}(fᵢ)` | holds; Hausdorff needed | none |
| 3.4 strict limits | `Xₙ ⊂ c₀₀` cut by `gⱼ`; no closedness for Hausdorff | `X₀` dense (spread `sⱼ/M` over `M` coordinates), `p ≤ C‖·‖` propagates; ds1949 lines 309–316, 376–388, 405–410 | holds; closed ranges needed for bounded sets | none |
| 3.5 LF-spaces (sampled) | germs of holomorphic functions; closed subspace claim | metrizable subspace of a space with fundamental bounded sequence is normable, Heine–Borel ⇒ finite-dimensional; subspace LF ⇔ limit subspace by §4.4 | holds | none |
| 3.6 duals of limits | bipolar argument; `c₀₀` example | `B° ⊇ (ιₙA)°` ⇔ `B ⊆` closure of `ιₙ(absconv A)`; unit ball in closure of ball of `X₀` | iff holds | none |
| 4.1 Banach's theorem (sampled) | `ℓ¹ → ℓ²`; functional | injective, not surjective ⇒ range meagre; functional zero or open | holds; source text unread | none |
| 4.2 factorization | `𝕜^(ℕ)`; `v = id` | `Gₙ` preimage of graph, sequentially closed in metrizable `X × Yₙ`; projections cover Baire `X` | holds | none |
| 4.3 closed graph | `(ℓ², σ) → ℓ²`; `ℓ² →` finest; universes | closed graph, not continuous, in both; route needs only `E : Type u` | holds; Lean narrower | C02 |
| 4.4 open mapping (sampled) | `ℓ² → (ℓ², σ)`; route | bijective continuous not open; `ker u` closed, inverse on `F ⧸ ker u` has closed graph; ds1949 lines 459–474 (strict case) | holds | C02 |
| 5.1 injective tensor (sampled) | `Σ_{i<n} eᵢ⊗eᵢ` in `ℓ² ⊗ ℓ²`; `x ⊗ y` | `ε = 1`, `π = n`; `ε_(p,q)(x⊗y) = p x · q y` by Hahn–Banach; grothendieck1952 line 368 | holds | none |
| 5.2 Grothendieck's theorem | `E = 𝕜`; bound | `π_(p,r)(t) ≤ Σ‖λᵢ‖ r(Σₖ fᵢ(xₖ)zₖ) ≤ ν ε_(q,r)(t)`; rank one equality; grothendieck1952 lines 1098–1116 | holds; not statable, docstring says so | none |
| 6.2 lifting | `L = 0`, `L = E`; Fréchet–Schwartz | trivial; closure of `B` compact in the quotient, lifts by the first statement | holds | none |
| 6.3 regularity conditions (sampled) | bounded retractive ⇒ regular; compact bonding maps; `c₀₀` example | `λ⁻¹B̃ ⊆ V ∩ B̃ ⊆ U`; `ιₙUₙ` relatively compact in `X(n+1)`, `m = n + 1`; strict, (M), not regular | holds | none |
| 6.4 acyclicity (sampled) | `𝕜^(ℕ)`; injectivity of `σ`; Hausdorff limit | `x₀ = 0`, `x(n+1) = Tₙxₙ` ⇒ `x = 0`; finest topology ⇒ embedding; complete range ⇒ closed | consistent; source unread | none |
| 6.5 Palamodov's criterion | `L = 0`, `L = E`; diagram chase both directions | quotient sequence `(Xₙ)` / zero; `σ_Q` embedding gives `x = (v + σa′) + σ_L l`; converse uses `σ_X` embedding once | holds, acyclicity used in one direction as stated | none |
| Lean signatures | 86 elaborated types | every theorem keeps its section binders; a definition keeps only those its body uses, as intended | agree with README except universes | C02 |

- Source locators checked against the text: 16 (bourbaki1950 lines 38–39, 53–79, 94–122, 123–139, 170–203, 228–230, 240–270, 271–280, 287–301; ds1949 lines 309–316, 376–388, 405–410, 459–474, 775–791, 828; mackey1946 lines 259–262, 356–360; grothendieck1952 lines 368, 1098–1116).
- Mathlib declarations checked with `#check` at the pin: 88, all present. Opened: `WeakDual.isCompact_polar` (Analysis/Normed/Module/WeakDual.lean:314, seminormed spaces only), `UniformConvergenceCLM.completeSpace` (Topology/Algebra/Module/Spaces/UniformConvergenceCLM.lean:384, `IsCoherentWith`), `MontelSpace.finiteDimensional_of_normedSpace` (Analysis/LocallyConvex/Montel.lean:69).
- Tau Ceti declarations opened at the pin: 9 (Analysis/LocallyConvex/Bipolar.lean:71, 87; Polar.lean:35; Analysis/Normed/Module/WeakSpace/Bounded.lean:42, seminormed; Topology/Algebra/OpenMapping/Basic.lean:157, Complete.lean:116; Analysis/Normed/Module/PiTensorProduct/Projective/Completion.lean:54; Analysis/Normed/Operator/Nuclear.lean:304; TensorProduct/Completion.lean:17). Neither library has a barrel, bornological, Mackey-topology, (DF), LF or final-topology declaration.
- Cross-roadmap citations resolved on main: 12 (SpectralManifolds §§3.2, 3.6; LocallyAnalyticDistributions §0.2; NoncommutativeGeometry N1.Tensor; BanachSpaceTheory B1, §§4.3, 4.4; AutomorphicSpectralTheory §0.11; AutomorphicSpectralTheoryPartII §2.15; AutomorphicFormsOnReductiveGroups §0.2; Hyperfunctions §2.0e and Conventions 7; ConvexAnalysisAndDuality).
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 389 edges, 0 problem(s)`. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 54 `sorry` warnings and nothing else; no `set_option`, a single `import Mathlib`, no sorry'd data. One-tactic probe (`rfl`, `infer_instance`, `simp`, `constructor` with `simp_all`) on a copy: closes none of the 54.
- Headline theorems: every headline of the Summary is stated in `Suggested.lean` except Grothendieck's theorem of §5.2, which the module docstring names with its missing carriers; the pin has no nuclear-space definition and only the Banach projective tensor product.
- The pull request's title and description agree with the head: a new roadmap, seven layers, the suppliers named, no removed section or declaration.

Overlap check: read Hyperfunctions, BanachSpaceTheory, LocallyAnalyticRepresentationsOfLocalGroups; no open roadmap is close, and a search of the open heads and of main for ultrabornological, Mackey–Arens, quasi-barrelled, Retakh, Alaoglu–Bourbaki and this roadmap's Lean names finds only this roadmap. Compact Banach inductive limits and Fréchet–Schwartz reflexivity: owner Hyperfunctions §2.0e, cited here. Banach tensor norms and nuclear operators: owner BanachSpaceTheory B4, cited here. Barrelled spaces over nonarchimedean fields: not shared (this roadmap is over `ℝ` and `ℂ`).

Source independence: 12 passages compared with 4 sources (bourbaki1950, ds1949, mackey1946, grothendieck1952), none shared; largest share Schaefer–Wolff, 24 of 124 locators; its text and contents page could not be opened, and against the README's own locators into it the layers do not follow its chapters (Layer 0 ↔ IV §§1–3, Layer 1 ↔ II §§7–8 and IV §5, Layer 2 ↔ III §§3–4 and IV §§5–6, Layer 3 ↔ II §6 and IV §4, Layers 4 and 6 no locator); contents compared with ds1949, which was read: independent.

Research link: Layer 6 states the acyclicity theorems for LF-spaces of Palamodov 1971, Retakh 1970 and Wengenroth 1996; Layer 5 states Grothendieck's 1955 theorem that projective and injective tensor products agree on nuclear spaces, consumed by AutomorphicSpectralTheoryPartII §2.15. Rests on README §§5.2, 6.4, Downstream consumers, and grothendieck1952 lines 1098–1116.

## Not verifiable

- Schaefer–Wolff, Bourbaki EVT and TG, Köthe I and II, Trèves, Jarchow, Meise–Vogt, Pérez Carreras–Bonet, Rudin, Wengenroth 2003, Bierstedt 1988, Floret 1980, Vogt 1992: books or book chapters with no legal copy. The locators of the sampled 0.3, 3.1, 3.2 and 4.1 rest on these alone; the statements were checked by computation only.
- Grothendieck 1950 (2.5) and Grothendieck 1955 (4.2–4.4, 5.1, 5.2): no text; the 1955 locators of Layer 5 were checked only against the cross-references in grothendieck1952.
- Grothendieck 1954 (2.8, 6.1, 6.2, 6.5): the copy on record is a journal landing page without the article.
- Palamodov 1971, Retakh 1970, Wengenroth 1996, Floret 1971, Arens 1947: no legal text. The source statements of the sampled 6.3 and 6.4 are unchecked; of §6.4 only the definitions, the easy implications and Palamodov's criterion of §6.5 were verified by computation, not the equivalence of acyclicity with (M) or with sequential retractivity.

## Source issues

- none

## For the human reviewers

- **Licence.** README lines 1516–1522 point to a public formalisation (github.com/mccorvie/riemann-masullo, `RiemannMasullo/AppC_LCTVS/`, Apache-2.0) of an unpublished manuscript, as "a place to look when stuck"; `Suggested.lean` was not compared with it.
- **Not tested.** Schaefer–Wolff, the source with the largest share of locators (24 of 124), could not be read and its contents page was not opened; wording and arrangement were checked only against the README's own locators into it.
- **Scope.** The description says the book and Palamodov–Retakh–Vogt–Wengenroth references "were written from memory"; of the 25 works in the References, three could be read (ds1949, bourbaki1950, mackey1946).
