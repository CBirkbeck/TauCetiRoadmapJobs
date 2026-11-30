# Review of LocallyConvexDuality (pull request #3281 at c2953e8)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the equicontinuity criterion among the targets of §3.1 is false when the ranges of the maps `f i` do not span `F`, a case the same section treats explicitly (the empty family). All five findings of the previous review are repaired at this head, and `Suggested.lean` elaborates with `sorry` warnings only. There are two small corrections and two format notes, none blocking. Two points are left to the human reviewers: a pointer to an outside formalisation, and the most-cited source, which could not be read.

## R01 (P2) — The equicontinuity criterion of §3.1 is false when the ranges of the `f i` do not span `F`

An implementer cannot prove the fourth target of §3.1 (line 804): "a set `H` of linear maps from `F` to a locally convex space is equicontinuous if and only if each `{u ∘ f i | u ∈ H}` is". The section allows families whose ranges do not span `F`: its third target and its Checks discuss the empty family and the family of zero maps, and its last target the complement of the span.

Take `F = 𝕜` with its usual topology and the empty family. Every seminorm on `𝕜` is `c‖·‖`, so this is the final locally convex topology of the empty family. Let `H = {n • id : n ∈ ℕ}`, maps into `𝕜`. The condition on the composites is vacuous, but `⋂ₙ {x : ‖n x‖ ≤ 1} = {0}` is not a neighbourhood of zero, so `H` is not equicontinuous. The same happens with all `f i = 0` from nonzero spaces, where each set of composites is `{0}`.

The argument that works is: `p x = sup_{u ∈ H} q (u x)` is a seminorm with every `p ∘ f i` continuous. That needs the supremum to be finite at every point of `F`. So add one of two hypotheses to the sentence: "`H` pointwise bounded", or "when the ranges of the `f i` span `F`". The use in §3.6 (line 1001) is not affected, since there the ranges cover `E`.

## C01 — The third Check of §2.3 reads as if the conclusion could fail for a countably generated filter without a bounded set; only the hypothesis fails

The Check (lines 615–618) builds, on `𝕜^(ℕ)`, a countably generated filter that converges pointwise to `0` and contains no pointwise bounded set. That is correct, and so is its last clause. But in the example the filter still converges uniformly on precompact sets: a precompact subset of `𝕜^(ℕ)` lies in some `𝕜ᴺ`, and `Sₙ` vanishes on `𝕜ᴺ` for `n ≥ N`. This is general: for a filter with a countable base on `L(E, F)`, `E` barrelled, pointwise convergence already gives a continuous linear limit and uniform convergence on precompact sets (bourbaki1950 lines 105–122, Corollaire 2 of Théorème 1).

Would it help to say in the Check that the conclusion nevertheless holds here, or to add that corollary as a target beside the statement for filters with a bounded set?

## C02 — The description's list of cited sections leaves out SpectralManifolds §3.6

The description says the roadmap cites "SpectralManifolds §3.2 and LocallyAnalyticDistributions §0.2 (open mapping for F-spaces and Fréchet spaces)". The head also consumes SpectralManifolds §3.6 (nuclear spaces over `ℝ`, independence of the seminorm family) in §5.2 and in the supplier contracts (line 1538). Add "and §3.6 (nuclear spaces over `ℝ`)".

## N01 — About forty declarations of `Suggested.lean` have no name in the README (for example Wengenroth's equivalences are `IsInductiveSequence.isAcyclic_tfae` in Lean and prose in §6.4), so a formal statement has to be matched to its target by reading. Naming them at the target, as §6.5 does for `isLimitSubspace_iff_acyclic_quotient`, would settle it. The Lean form of Wengenroth's theorem lists three of the README's four conditions (compact regularity has no definition in the file).

## N02 — The description's doubt about the terminology note can be dropped: bourbaki1950 lines 38–39 say « réflexif » for semi-reflexive and « complètement réflexif » for reflexive, as the Conventions state.

## Verified sound

Previous findings at this head. R01 (universal property without a group topology): repaired, `IsFinalLocallyConvex.continuous_iff` carries `[IsTopologicalAddGroup E]` and §3.1 states it with the counterexample as a Check. R02 (Tau Ceti declarations absent at the pin): repaired, the ten remaining Tau Ceti names all exist at the pin and the final topology, joint continuity and Heine–Borel permanence are targets of §§3.1, 2.3, 2.7. R03 (`set_option`): repaired, none in the file. R04 (Fréchet–Schwartz results restated): repaired, §6.1 says they "are not restated as targets here". R05 (Palamodov's criterion missing): repaired, `quotientBonding` and `isLimitSubspace_iff_acyclic_quotient` are declared. C01–C03 and N01–N03: applied.

| Statement | Instances tried | Values computed (README side / computed side) | Result | Change |
|---|---|---|---|---|
| 0.1 bipolar for a pairing (sampled) | `s = ∅`; `F = 0`; `{(1,0)} ⊂ ℝ²` | `∅°° = {x : ∀y, B x y = 0}`, hull of `∅` is `∅`; `F = 0` gives `E`; segment `\|t\| ≤ 1` | holds; `insert 0` needed | none |
| 0.2 polar topologies (sampled) | `𝔖 = ∅`; `𝔖 = {univ}` on `ℝ`; Hausdorff criterion | indiscrete, scalar action continuous, right side vacuous; `sup_y \|xy\| = ∞`, discrete; closure of `{0}` is the common kernel | iff holds both ways | none |
| 0.3 Alaoglu–Bourbaki | `U = {0}`, `E ≠ 0`; indiscrete `E` | not a neighbourhood; dual of indiscrete space is `0`, compact | holds without convexity | none |
| 0.4 Mackey's theorem | `ℓ²`, `{n eₙ}`; `ℓ^(1/2)` | `n · n^(−3/4) = n^(1/4)`; `d(t s_N, 0) = (\|t\|N)^(1/2)`; mackey1946 Theorem 7, line 259 | holds | none |
| 0.5 Mackey–Arens | `B = 0`, `F ≠ 0`; `F = 0` | every subset of `F` weakly compact, both topologies indiscrete, dual `{0}` = range of `B.flip` | holds unseparated | none |
| 1.1 barrels (sampled) | `c₀₀`, `T = {\|xₙ\| ≤ 1/(n+1)}`; gauge of a barrel | `{gauge ≤ r} = rT` closed; `T` misses `(ε/2)eₙ` for `n+1 > 2/ε`; bourbaki1950 lines 53–61 | holds, no convexity of `E` | none |
| 1.4 Banach disks, ultrabornological (sampled) | `B = ∅`; universes; `c₀₀` ball | `∅` satisfies `IsBanachDisk` vacuously, absorbed; `E_B : Type u`; `p∘T` lsc on Banach ⇒ continuous; bourbaki1950 lines 170–174 | holds | none |
| 1.5 Mackey topology of the classes (sampled) | `c₀₀`, `{n eₙ*} ∪ {0}` | weak-star null hence compact; hull unbounded (`‖n eₙ*‖ = n`); bourbaki1950 Prop. 2 (123–126), Prop. 5 (240–243) | holds | none |
| 2.3 Banach–Steinhaus corollaries (sampled) | `c₀₀`, `fₙ = n eₙ*`; `𝕜^(ℕ)` filter; bilinear route | `fₙ(eₙ/√n) = √n`; `Sₙ` vanishes on `𝕜ᴺ`, `n ≥ N`; `b(xₙ,yₙ) → 0` by equicontinuity; bourbaki1950 lines 94–122 | true; Check misleading | C01 |
| 2.4 completeness of `L_𝔖` (sampled) | route; `c₀₀′ = ℓ¹` | `q(u xₙ) ≥ n²` gives null `xₙ/n` with `q(u(xₙ/n)) ≥ n`; bourbaki1950 lines 292–301 | holds, `E` need not be convex | none |
| 2.5 Grothendieck completeness (sampled) | `c₀₀`; `E = 0` | `φ ↦ Σ φₙ2⁻ⁿ` is evaluation at `(2⁻ⁿ) ∈ c₀ ∖ c₀₀`; trivial for `0` | holds | none |
| 2.6 reflexivity | `(ℓ², σ)`; Lean classes | bidual `ℓ²` with norm, evaluation bijective, not open; bourbaki1950 lines 153–161 | holds | none |
| 2.7 Montel (sampled) | `(ℓ², σ)`; product route | Heine–Borel, not barrelled, not reflexive; closed bounded ⊆ product of compact closures; ds1949 lines 775–799 | holds | none |
| 2.8 (DF) | `𝕜^ℕ`; first countability of the dual | `b(n) = 1 + max_{k≤n} aₖ(n) > aₙ(n)`; countable infimum of uniformities over `Bₙ` | holds | none |
| 3.1 equicontinuity criterion | empty family, `F = 𝕜`, `H = {n • id}` | composites vacuous; `⋂ₙ{‖nx‖ ≤ 1} = {0}` not a neighbourhood | false | R01 |
| 3.1 universal property | `ℝ` with `\|·\|`-pullback topology; group case | `q∘g` continuous ⇒ `g` continuous at `0` ⇒ continuous by translation | holds with the group hypothesis | none |
| 3.2 direct sums (sampled) | `𝕜^(ℕ)`; indiscrete summands; empty index | `{eₙ}` in no finite sum; whole sum bounded when indiscrete; `0` space | holds; Hausdorff needed | none |
| 3.4 strict limits (sampled) | `Xₙ ⊂ c₀₀` cut by `gⱼ`; constant sequence | `X₀` dense, `p ≤ C‖·‖` propagates, ball in no `Xₙ`; ds1949 lines 309–311, 350, 376–378, 405, 1062 | holds; closed ranges needed | none |
| 3.6 strong dual criterion | bipolar argument | `B° ⊇ (ε⁻¹ιₙA)°` ⇒ `B ⊆` closure of `ιₙ(absconv ε⁻¹A)`, bounded as `Xₙ` is convex | iff holds | none |
| 4.2 factorization | `𝕜^(ℕ)`; `v = id` | `Gₙ` closed in `X × Yₙ`; `∪ π₁(Gₙ) = X`; one non-meagre ⇒ surjective, open | holds without convexity | none |
| 4.3 closed graph (sampled) | `(ℓ², σ) → ℓ²`; `ℓ² → (ℓ²`, finest`)` | diagonal closed in both; neither continuous; `u∘T` has sequentially closed graph | holds | none |
| 4.4 open mapping | `ℓ² → (ℓ², σ)`; LF case | bijective, continuous, not open; inverse on `F ⧸ ker u` has closed graph; ds1949 lines 459–460 | holds | none |
| 5.1, 5.2 injective tensor, nuclear | `Σ_{i<n} eᵢ⊗eᵢ`; `E = 𝕜` | `ε = 1`, `π = n`; `π_(p,r) = ε_(q,r)`; grothendieck1952 lines 368, 1098–1116 | holds; §5.2 not statable, docstring says so | none |
| 6.1 Schwartz spaces (sampled) | `𝕜^ℕ`; `(ℓ², σ)`; Banach | seminorm on finitely many coordinates; finite-dimensional quotient; unit ball not precompact | holds | none |
| 6.2 lifting (sampled) | `L = 0`, `L = E`; Fréchet–Schwartz route | trivial; closure of `B` compact, lifts by the first statement | holds | none |
| 6.3 regularity conditions | bounded retractivity ⇒ regular | `B̃ ⊆ λV`, `λ⁻¹B̃ ⊆ V ∩ B̃ ⊆ U`, so `B̃ ⊆ λU` | holds | none |
| 6.4 acyclicity | `𝕜^(ℕ)`; all `Xₙ = 0` | `σ` injective on finest topology ⇒ embedding; trivial case both sides true | consistent; source unread | none |
| 6.5 limit subspaces (sampled) | `L = ⊤`, `L = ⊥`; long exact sequence | quotients `0` (acyclic) / `≅ X` (acyclic by hypothesis), both limit subspaces; lift trivial | consistent; source unread | none |
| Lean signatures | 85 elaborated types | section binders present in all 54 theorems; definitions keep only the binders their bodies use | agree with README | N01 |

- Source locators checked against the text: 21 (ds1949 lines 232–258, 309–316, 350, 376–388, 405–410, 459–470, 775–799, 1062; bourbaki1950 lines 38–39, 53–61, 94–122, 123–126, 153–161, 170–174, 228–230, 240–243, 287–301; mackey1946 lines 259–262, 356–360; grothendieck1952 lines 368, 1098–1116, 1131, 1520).
- Mathlib declarations checked with `#check` at the pin: 54, all present. Opened: `MontelSpace` (Heine–Borel only), `QuasiCompleteSpace`, `AbsConvex` (`Balanced 𝕜 ∧ Convex 𝕜`), `continuousLinearMapOfTendsto` (LocallyConvex/Barrelled.lean:208), `UniformOnFun.isEmbedding_toFun_finite` (UniformConvergenceTopology.lean:753), `WeakDual.isCompact_polar` (Normed/Module/WeakDual.lean:314).
- Tau Ceti declarations opened at the pin: 10, all present (LocallyConvex/Bipolar.lean:71, 87; Polar.lean:35; Normed/Module/WeakSpace/Bounded.lean:42; Topology/Algebra/OpenMapping/Basic.lean:157, Complete.lean:116; TensorProduct/InjectiveSeminorm.lean:330, Completion.lean:81; PiTensorProduct/Projective/Completion.lean:54; Operator/Nuclear.lean:304). No barrel, bornological, Mackey-topology, (DF), LF or final-topology declaration exists in either library.
- Cross-roadmap citations resolved on main: 12 (SpectralManifolds §§3.2, 3.6; LocallyAnalyticDistributions §0.2; NoncommutativeGeometry N1.Tensor; BanachSpaceTheory B1, §§4.3, 4.4; AutomorphicSpectralTheory §0.11; AutomorphicSpectralTheoryPartII §2.15; AutomorphicFormsOnReductiveGroups §0.2; Hyperfunctions §2.0e and Conventions 7; ConvexAnalysisAndDuality).
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 389 edges, 0 problem(s)`. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 54 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `infer_instance`, `simp`, `constructor` with `simp_all`) on a copy: closes none of the 54.
- Headline theorems: all those of the Summary are stated in `Suggested.lean` except Grothendieck's theorem of §5.2, which the module docstring names with its missing carriers (no nuclear-space definition and no binary locally convex projective tensor topology at the pin).

Overlap check: read Hyperfunctions, BanachSpaceTheory, LocallyAnalyticRepresentationsOfLocalGroups; no open roadmap is close, and a search of the open heads for ultrabornological, Mackey–Arens, quasi-barrelled, (DF), Retakh, acyclic sequences, limit subspaces and the injective tensor product finds only this roadmap and its consumers. Compact Banach inductive limits and Fréchet–Schwartz reflexivity and stability: owner Hyperfunctions §2.0e, cited here. Banach tensor norms and nuclear operators: owner BanachSpaceTheory B4, cited here. Barrelled spaces over nonarchimedean fields in LocallyAnalyticRepresentationsOfLocalGroups: not shared (this roadmap is over `ℝ` and `ℂ`).

Source independence: 14 passages compared with 4 sources (ds1949, bourbaki1950, mackey1946, grothendieck1952), none shared; largest share Schaefer–Wolff, 25 of about 130 locators; its text and contents page could not be opened, and against the README's own locators into it the layers do not follow its chapters (Layer 0 ↔ IV §§1–3, Layer 1 ↔ II §§7–8 and IV §5, Layer 2 ↔ III §§3–4 and IV §§5–6, Layer 3 ↔ II §6 and IV §4, Layers 4 and 6 no locator): independent.

Research link: Layer 6 states the acyclicity theorems for LF-spaces of Palamodov 1971, Retakh 1970 and Wengenroth 1996; Layer 5 states Grothendieck's 1955 theorem that projective and injective tensor products agree on nuclear spaces, consumed by AutomorphicSpectralTheoryPartII §2.15. Rests on README §§5.2, 6.4, Downstream consumers, and grothendieck1952 lines 1098–1116.

## Not verifiable

- Schaefer–Wolff, Bourbaki EVT and TG, Köthe I and II, Trèves, Jarchow, Meise–Vogt, Pérez Carreras–Bonet, Rudin, Wengenroth 2003, Bierstedt 1988, Floret 1980, Vogt 1992: books or book chapters with no legal copy. The locators of the sampled 0.1, 0.2, 3.2 rest on these alone; for 1.1, 1.4, 1.5, 2.3, 2.4, 2.7 and 3.4 the statements were read in bourbaki1950 and ds1949 instead.
- Grothendieck 1950 (2.5) and Grothendieck 1955 (4.3, 5.1, 5.2): no text; the 1955 locators were checked only against the cross-references in grothendieck1952.
- Grothendieck 1954 (2.8, 6.1, 6.2, 6.5): the copy on record is a journal landing page without the article. The statement of §2.8 that a (DF)-space that is separable, or has metrizable bounded sets, is quasi-barrelled was not read in any source.
- Palamodov 1971, Retakh 1970, Wengenroth 1996, Floret 1971, Arens 1947: no legal text; the source statements of 6.3–6.5 are unchecked.

## Source issues

- none

## For the human reviewers

- **Licence.** README lines 1483–1489 point to a public formalisation (github.com/mccorvie/riemann-masullo, `RiemannMasullo/AppC_LCTVS/`, Apache-2.0) of an unpublished manuscript, as "a place to look when stuck"; `Suggested.lean` was not compared with it.
- **Not tested.** Schaefer–Wolff, the source with the largest share of locators (25), could not be read and its contents page was not opened; wording and arrangement were checked only against the README's own locators into it.
- **Scope.** The description says the references to the books and to Palamodov, Retakh, Vogt and Wengenroth "were written from memory"; of the 25 works in the References, three could be read (ds1949, bourbaki1950, mackey1946), with Grothendieck's 1952 Résumé beside them.
