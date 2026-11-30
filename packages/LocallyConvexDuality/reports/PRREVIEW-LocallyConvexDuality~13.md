# Review of LocallyConvexDuality (pull request #3281 at d28018d)

**Verdict:** needs changes

**Summary.** Changes are needed. One statement in `Suggested.lean` is false: `IsFinalLocallyConvex.continuous_iff`, the universal property of the final locally convex topology, has no group-topology hypothesis on the limit, and Lean derives `False` from it. The README also cites twenty-two Tau Ceti declarations that the pinned Tau Ceti does not have, among them the final locally convex topology that Layer 3 rests on. Three further blocking points: the Lean file sets an option; §6.1 restates two Fréchet–Schwartz results that Hyperfunctions §2.0e owns; and Palamodov's limit-subspace criterion, which the Summary lists among the headline results, can be stated at the pin but is missing from `Suggested.lean`. There are three small corrections and three format notes, none blocking. Two points are left to the human reviewers: a pointer to an outside formalisation and a source that could not be read.

## R01 (P1) — `IsFinalLocallyConvex.continuous_iff` is false as stated, because nothing makes the limit `E` a topological group

Every later layer uses this universal property in its Lean form, and as written nobody can prove it. In `TauCetiRoadmap/LocallyConvexDuality/Suggested.lean` the predicate `IsFinalLocallyConvex` (line 388) asks for two things: each `f i` is continuous, and a seminorm is continuous as soon as all its composites with the `f i` are. The `Final` section gives `E` only `[TopologicalSpace E]`, and `continuous_iff` (line 393) adds nothing about `E`.

Here is a counterexample. Take `𝕜 = ℝ`, let `E = ℝ` carry the topology induced by `x ↦ |x|`, take the empty family, `G = ℝ`, and `g` the identity. Every seminorm on `E` has the form `c|x|`, which is continuous for this topology, so the predicate holds, and the right-hand side of the equivalence is vacuously true. The left-hand side is false: the preimage of `(0, ∞)` is not symmetric, so it is not open. I checked this in Lean on a scratch copy of the file: the stated theorem, applied to this instance, proves `False`.

The README's §3.1 predicate is the final locally convex topology itself, which is a vector topology, so the README is not affected. The docstring of the Lean predicate says `E` "is assumed locally convex where this is used", but this theorem does not assume it. To repair, add `[IsTopologicalAddGroup E]` to `continuous_iff`, or `[ContinuousSMul 𝕜 E] [PolynormableSpace 𝕜 E]` as the module docstring intends; alternatively, put local convexity of `E` into the predicate.

## R02 (P1) — The README cites as existing twenty-two Tau Ceti declarations and six files that the pinned Tau Ceti lacks, so Layer 3's foundation and two results the README chooses not to restate have no owner

At the pin, an implementer finds no final locally convex topology for §§1.6 and 3.1–3.3. They also find nothing behind the results that the README says it "does not restate". The Conventions (lines 141–142) say that every declaration cited as Tau Ceti's exists. At the pinned Tau Ceti (2fd255d) the folder `TauCeti/Analysis/LocallyConvex/` holds only Bipolar, Bounded, LatticeGauge, Multilinear, Path, Polar, Separation, WeakDual and WithSeminorms. The following are absent:

- `TauCeti.finalLocallyConvexTopology` and its seven `TauCeti.FinalLocallyConvexTopology.*` lemmas;
- `TauCeti.locallyConvexSpace_RCLike_iff` and `StrongDual.isVonNBounded_polar`;
- `TauCeti.comap_applyₗ_le_nhds_zero`, `TauCeti.isInducing_applyₗ_of_continuous`, `TauCeti.strongEval`, `TauCeti.isEmbedding_strongEval` and `TauCeti.strongBidualEquivOfSurjective`;
- `Bornology.IsVonNBounded.equicontinuous` and `LinearMap.continuous_uncurry_of_barrelledSpace`;
- `MontelSpace.of_isClosedEmbedding` and `MontelSpace.pi`;
- `TauCeti.dualProjectiveLimit` with `strongDualEquiv`, and `TauCeti.isVonNBounded_iff_exists_subset_image_closedBall`;
- the files FinalTopology, DoubleDual, Barrelled, Montel, DualProjectiveLimit and CompactInductiveLimit named at lines 135 and 1510–1525.

The module docstring of `Suggested.lean` (lines 37–41) already says that the first of these is not at the pin, so the README and the Lean file disagree.

As a result, three things have no owner at the pin:

- the final locally convex topology itself (§3.1, line 783);
- the joint continuity of separately continuous bilinear maps (§2.3, line 600);
- closed subspaces and products of Montel spaces (§2.7, line 724).

The normed case in §3.6 still has an owner, Hyperfunctions §2.0e.

The smallest repair has two parts. First, state these three as targets here (the final topology in §3.1, with the universal property and seminorm criterion that the README now attributes to Tau Ceti), and drop or reword the citations used only in routes. Second, change line 142 so that it is true at the pin. If the project moves the Tau Ceti pin to a revision that contains these files before this pull request merges, the citations can stay as written.

## R03 (P2) — `Suggested.lean` sets an option

Line 51 has `set_option autoImplicit false`. The acceptance file has to elaborate under the default options. Delete the line: I checked on a copy without it, and the file elaborates with `sorry` warnings only.

## R04 (P2) — §6.1 restates two Fréchet–Schwartz results that Hyperfunctions §2.0e, on main, owns, contrary to this README's own scope paragraph

As written, two roadmaps plan the same theorems. §6.1 (lines 1235–1238) proves two results:

- a Fréchet–Schwartz space is reflexive;
- closed subspaces of a Fréchet–Schwartz space, and its quotients by closed subspaces, are again Fréchet–Schwartz.

Hyperfunctions §2.0e plans FS reflexivity (its README, line 501) and the stability of FS spaces under closed subspaces and separated quotients (line 561). This README's Scope paragraph (lines 1450–1452) itself assigns "the Fréchet–Schwartz and DFS duality" to Hyperfunctions §2.0e.

To repair, cite Hyperfunctions §2.0e for these two consequences, and say in one clause what this roadmap adds: real scalars (Hyperfunctions works over ℂ) and the derivation from the Montel theorem of §2.7.

## R05 (P2) — Palamodov's limit-subspace criterion of §6.5, which the Summary lists among the headline results, can be stated at the pin but is missing from `Suggested.lean`, and the docstring names no missing carrier

The acceptance test therefore lacks one of the roadmap's headline results. The Summary (lines 52–54) and §6.5 (line 1377) state the criterion: when `(X n)` is acyclic, a closed `L` is a limit subspace if and only if the quotient sequence is acyclic. §6.5 gives it the backticked name `isLimitSubspace_iff_acyclic_quotient`, which no declaration carries. The module docstring (lines 45–48) lists the criterion as not stated but does not say which carrier is missing.

Nothing is missing at the pin:

- The quotient steps are `X n ⧸ L.comap (ι n)` with Mathlib's quotient topology.
- Their bonding maps are `Submodule.liftQL` applied to `(Submodule.mkQL _).comp (T n)`; the kernel condition follows from `comp_eq` in a few lines.

On a scratch copy, a definition of these maps (with its proof and no `sorry`) and the theorem `IsLimitSubspace ι L ↔ IsAcyclic (quotient bonding maps)` both elaborate.

To repair, add that definition and the theorem, or say in the docstring what is missing.

## C01 — `polarTopology_finite` (`Suggested.lean`, line 89) follows in two lines from Mathlib, so as a target it asks nothing of an implementer

At the pin, `rw [polarTopology, (UniformOnFun.isEmbedding_toFun_finite F 𝕜).eq_induced, induced_compose]; rfl` closes it (Mathlib `Topology/UniformSpace/UniformConvergenceTopology.lean:754`). Mark it as a sanity check of the definition, or move it to the README as a Check of §0.2.

## C02 — Two sentences of the pull-request description disagree with main and with the pin

First sentence: "three merged roadmaps (AutomorphicSpectralTheoryPartII, BanachSpaceTheory, NoncommutativeGeometry) already cite `LocallyConvexDuality §§5.1–5.2`". Only AutomorphicSpectralTheoryPartII cites §§5.1–5.2 (its README, lines 841, 923, 1561 and 1693). BanachSpaceTheory (line 2097) and NoncommutativeGeometry (line 1438) name this roadmap, or its Layer 5, as a consumer of their tensor products.

Second sentence: "rests … on Tau Ceti's bipolar theorem, strong bidual and final locally convex topology". At the pin only the bipolar theorem exists (R02).

Suggested wording: "AutomorphicSpectralTheoryPartII already cites §§5.1–5.2, and BanachSpaceTheory and NoncommutativeGeometry list Layer 5 as a consumer". For the second sentence, name only what is at the pin, following the repair of R02.

## C03 — §2.6 cites Dieudonné–Schwartz §8 for all its bullets, but the closed-subspace bullet is in their §9, Proposition 11

The characterisations are in §8 (ds1949 lines 734–750, p. 79). The statement that a closed subspace of a semi-reflexive space is semi-reflexive is Proposition 11 of §9 (ds1949 line 828, p. 81). Add "§9, Prop. 11" to the parenthesis at lines 693–694.

## N01 — `Suggested.lean` opens with `module`, thirteen `public import Mathlib.…` lines and `@[expose] public noncomputable section`, where the house form is the single line `import Mathlib`.

## N02 — Five proposed names are in code font but declared nowhere

They are `polynormableSpace_iff_locallyConvexSpace` (line 155), `PrecompactConvergenceCLM` (526), `InjectiveTensorProduct` and `CompletedInjectiveTensorProduct` (1133, 1141), and `IsNuclear.projectiveTensor_eq_injectiveTensor` (1189). Either write them in prose ("a type synonym we call …") or declare them.

## N03 — The "Existing Lean elsewhere" paragraph (line 1475) links to an open Mathlib pull request; a timeless text would name the Mathlib declaration once merged, or drop the pointer.

## Questions for the author

- §2.8, line 759: which theorem gives "a (DF)-space that is separable, or whose bounded sets are metrizable, is quasi-barrelled", and under which hypotheses (Hausdorff, completeness)? I could not read Grothendieck 1954, Köthe I §29 or Jarchow Ch. 12. I know the case of metrizable bounded sets only for strong duals of Fréchet spaces, where it is the density condition.

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result | Change |
|---|---|---|---|---|
| 0.1 bipolar for a pairing | `s = {(1,0)} ⊂ ℝ²`; `s = ∅`; `F = 0` | `s°` = strip `\|y₁\| ≤ 1`, `s°° = {(t,0) : \|t\| ≤ 1}`; `∅°°` = common kernel = closure of `{0}`; `F = 0`: all of `E` | holds; `insert 0` needed | none |
| 0.2 `polarTopology_finite` | one-tactic probe | closes via `isEmbedding_toFun_finite`, `induced_compose`, `rfl` | true, padding | C01 |
| 0.2 `continuousSMul_polarTopology_iff` | `E = F = ℝ`, `𝔖 = {univ}` | `sup_y \|xy\| = ∞` for `x ≠ 0`: discrete topology, `t ↦ t•1` discontinuous; bounded case: joint continuity checked | iff holds both ways | none |
| 0.3 Alaoglu–Bourbaki | `𝕜^ℕ`, `U = {\|x₀\| ≤ 1}`; `U = {0}` | polar = `{a e₀* : \|a\| ≤ 1}`; `{0}` not a neighbourhood for `E ≠ 0` (continuity of `t ↦ t x`) | holds without convexity | none |
| 0.4 Mackey's theorem | `ℓ²`, `{n eₙ}`; `ℓ^(1/2)` | `⟨n eₙ, (k^(−3/4))⟩ = n^(1/4)`, `Σ k^(−3/2) < ∞`; `d(t s_N, 0) = (\|t\| N)^(1/2)`, `‖s_N‖₁ = 1` | holds; local convexity needed | none |
| 0.5 Mackey–Arens | `F = 0`; `ℓ²`; `(ℓ^∞, ℓ¹)` | `𝔎 = {∅, {0}}`, indiscrete; route via `F → E*` an inducing surjection onto `E′`, so preimages of compacts are compact | holds, no separation needed | none |
| 1.1/1.4 barrels, Banach disks | `c₀₀`, sup norm | `T` misses `(ε/2) eₙ` when `n + 1 > 2/ε`; `E_B = c₀₀` not complete | Checks hold | none |
| 1.4 ultrabornological ⇒ bornological, barrelled (Lean, no T2 or convexity) | general | `p ∘ T` bounded (resp. lsc) on a Banach `X` ⇒ continuous ⇒ `p` continuous | true as stated | none |
| 1.5 quasi-barrelled ⇒ Mackey | `c₀₀`, `{n eₙ*} ∪ {0}` | weak-star null, so compact; a compact hull would be strongly bounded, but `‖n eₙ*‖ = n` | Check holds | none |
| 2.2 equicontinuous sets | `ℓ²`, `n eₙ*` | at `e_k`: `n δ_{nk} → 0`; at `(1/k)`: `n · (1/n) = 1` | Check holds | none |
| 2.4 completeness for bornological `E` | route proof | bounded on null sequences ⇒ bounded (`xₙ/n` trick) ⇒ continuous; `c₀₀′ = ℓ¹` complete | holds | none |
| 2.5 Grothendieck completeness | `c₀₀` | `φ ↦ Σ φₙ 2⁻ⁿ` = evaluation at `(2⁻ⁿ) ∈ c₀ ∖ c₀₀`, weak-star continuous on bounded sets | holds | none |
| 2.6 semi-reflexive / reflexive | `(ℓ², σ)`; ds1949 p. 79; bourbaki1950 lines 154–160 | `E′ = ℓ²`, `β(E′,E)` = norm, evaluation bijective not open; DS: weakly closed bounded ⇔ weakly compact | holds; Conventions attribution confirmed at bourbaki1950 lines 38–39 | C03 |
| 2.7 Montel | `(ℓ², σ)`; `𝕜^ℕ`; ds1949 lines 755–799 | Heine–Borel holds, not barrelled, not reflexive; DS Prop. 10: weak and strong agree on bounded sets of the dual | holds | none |
| 2.8 (DF) | `𝕜^ℕ`; metrizable `E` with metrizable `E′_b` | `b(k) = 1 + max_{j≤k} a_j(k) > a_k(k)`; polars give a fundamental sequence ⇒ normable (ds1949 lines 596–603 for (F)) | holds | question on line 759 |
| 3.1 `IsFinalLocallyConvex.continuous_iff` | `E = ℝ` with `\|·\|`-induced topology, empty family, `g = id` | right side vacuously true; left false (`(0,∞)` not symmetric); Lean proves `False` | false | R01 |
| 3.4 Dieudonné–Schwartz | `Xₙ ⊂ c₀₀` cut out by `gⱼ`; ds1949 Prop. 2, 4 (pp. 68–70) | `X₀` dense; `p ≤ C‖·‖` on `X₀` propagates step by step ⇒ limit is sup norm; unit ball in no `Xₙ` | holds; closed ranges needed | none |
| 3.5 LF-spaces, germs `H(0)` | putative strict sequence | steps normable (fundamental bounded sequence) and Heine–Borel ⇒ finite-dimensional; `dim H(0)` uncountable | Check holds | none |
| 3.6 duals of inductive limits | `c₀₀` example | ball ⊆ closure of `X₀`-ball (spread `gⱼ x` over `M` new coordinates, sup ≤ 1); criterion holds, regularity fails | holds | none |
| 4.2 factorization | route; `𝕜^(ℕ)` | `Gₙ` = preimage of the graph; `∪ πₙ(Gₙ) = X`; Baire ⇒ one non-meagre ⇒ surjective, open | holds | none |
| 4.3 closed graph | `(ℓ², σ) → ℓ²`; `ℓ² → (ℓ², finest)` | both graphs closed; Fréchet → finest locally convex has finite-dimensional range, so `ℓ²` (dimension 𝔠) is not covered | Checks hold | none |
| 4.4 open mapping | `ℓ² → (ℓ², σ)` | bijective, continuous, not open; target not ultrabornological | holds | none |
| 5.1 injective tensor product | `Σ_{i<n} eᵢ ⊗ eᵢ ∈ ℓ² ⊗ ℓ²` | `ε = ‖Iₙ‖_op = 1`, `π` = trace norm `= n`; locator matches grothendieck1952 line 368 | holds | none |
| 5.2 `π_(p,r) ≤ ν ε_(q,r)` | nuclear expansion; `E = 𝕜` | `π ≤ Σ\|λ_k\| sup_k r((f_k ⊗ id) t) ≤ (ν + δ) ε`; `E = 𝕜`: `r(z) = r(z)`; locator matches grothendieck1952 line 1098 | holds | none |
| 6.1 Schwartz spaces | `𝕜^ℕ`; `(ℓ², σ)`; Hyperfunctions §2.0e | `V = {\|xᵢ\| < 1, i ≤ N}` is `p`-precompact; `(ℓ², σ)` Schwartz, not barrelled; FS reflexivity and stability also at Hyperfunctions lines 501, 561 | true; duplicated | R04 |
| 6.2 lifting | Fréchet–Montel space with quotient `ℓ¹` | images of bounded sets relatively compact; the ball of `ℓ¹` is not | holds; Schwartz hypothesis needed | none |
| 6.4 acyclicity | `𝕜^(ℕ)` | `σ` injective on a countable-dimensional space with the finest locally convex topology ⇒ embedding ⇒ acyclic | Check holds; theorem not read in source | none |
| 6.5 limit subspaces | six-term sequence in the left heart; statability | `ℰ` acyclic ⇒ `ℒ` acyclic (restriction of an embedding) ⇒ (`L` limit ⇔ `𝒬` acyclic); quotient bonding maps via `liftQL` elaborate | true; absent from Lean | R05 |
| Tau Ceti citations | pin 2fd255d | 22 names and 6 files absent; present: bipolar, `polar_absConvexHull`, open-mapping Baire steps, tensors, `NuclearOperator` | unowned at the pin | R02 |

- Source locators checked against the text: ds1949 §2 (lines 167–178), §3 (lines 232–258), Lemma and Prop. 2 (pp. 68–69), Prop. 4 and corollaries (p. 70), Th. 1 (p. 72), §7 (p. 75), §8 (pp. 77–80), Prop. 11 (p. 81); bourbaki1950 lines 38–39 and 154–160; grothendieck1952 lines 368, 1098–1132, 1519–1520 and 1585, as cross-references into Grothendieck 1955 and 1954.
- Mathlib: 62 cited names checked with `#check` at the pin, all present. Opened: `PolynormableSpace` (LocallyConvex/WithSeminorms.lean:309), `BarrelledSpace` (Barrelled.lean:90), `continuousLinearMapOfTendsto` (Barrelled.lean:208), `MontelSpace` (Montel.lean:46), `QuasiCompleteSpace` (Bounded.lean:535), `UniformConvergenceCLM.completeSpace` (UniformConvergenceCLM.lean:384), `ContinuousLinearMap.completeSpace` (ContinuousLinearMap.lean:175), `LinearMap.continuousAt_zero_of_locally_bounded` (ContinuousOfBounded.lean:81), `WeakDual.isCompact_polar` (Normed/Module/WeakDual.lean:314), `Submodule.liftQL`/`mkQL` (ContinuousLinearMap/Quotient.lean:45, 63).
- Tau Ceti: 30 cited names searched at 2fd255d; present: Bipolar.lean:87, Polar.lean:35, OpenMapping/Basic.lean:157, OpenMapping/Complete.lean:116, WeakSpace/Bounded.lean:42, PiTensorProduct/Projective/Completion.lean:54, TensorProduct/Completion.lean:81, Operator/Nuclear.lean:304; absent: the 22 of R02.
- Cross-roadmap citations resolved on main: 12 (SpectralManifolds §§3.2, 3.6; LocallyAnalyticDistributions §0.2; NoncommutativeGeometry N1.Tensor; BanachSpaceTheory B1, §§4.3, 4.4; AutomorphicSpectralTheory §0.11; AutomorphicSpectralTheoryPartII §2.15; AutomorphicFormsOnReductiveGroups §0.2; Hyperfunctions §2.0e and Conventions 7; ConvexAnalysisAndDuality §2.2).
- Automatic checks, confirmed by hand: the option (R03), the import form (N01), one undeclared code-font name (R05); the targeted build passes. Dependency check on the candidate order: 45 roadmaps, 389 edges, 0 problems; the full check's only other line is the order placement.
- Elaboration: `lake env lean` exits 0 with 54 `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `infer_instance`, `simp`) closes none of the 54 theorems; `polarTopology_finite` closes in two lines.
- Binders: all 84 elaborated signatures were read against the README; the 18 suspected dropped binders are shadowed or printed differently; the one real missing hypothesis is R01's.

Overlap check: read BanachSpaceTheory, Hyperfunctions, LocallyAnalyticRepresentationsOfLocalGroups (no open roadmap is close; the open heads have no barrelled, bornological, (DF) or LF material beyond AutomorphicSpectralTheory's). Ownership of the shared objects:

- FS reflexivity and FS stability: owned by Hyperfunctions §2.0e, restated here (R04).
- Compact Banach inductive limits: owned by Hyperfunctions §2.0e, cited here.
- Banach tensor norms and nuclear operators: owned by BanachSpaceTheory B4, cited here.
- Strict-LF test spaces with bounded stages: AutomorphicSpectralTheory §0.11 owns them for its test spaces; the general theorem is owned here.
- LocallyAnalyticRepresentations is nonarchimedean; nothing is shared.

Source independence: 8 passages compared with 3 sources (ds1949 lines 167–178, 232–258, 313–342, 376–378, 723–750, 775–799; bourbaki1950 lines 38–39; grothendieck1952 lines 1098–1113), with no wording shared. The largest share of locators is Schaefer–Wolff, 25 of 133 mentions; its contents page could not be opened. Against the README's own locators into Schaefer–Wolff the arrangement is independent: Layer 0 ↔ IV §§1–3, Layer 1 ↔ II §§7–8 and IV §5, Layer 2 ↔ III §§3–4 and IV §§5–6, Layer 3 ↔ II §6 and IV §4, and Layers 4–6 have no Schaefer–Wolff locator.

Research link: Layer 6 states the acyclicity theorems for LF-spaces of Palamodov 1971, Retakh 1970 and Wengenroth 1996. Layer 5 states Grothendieck's 1955 theorem that the projective and injective tensor products agree on nuclear spaces, which AutomorphicSpectralTheoryPartII §2.15 consumes. This rests on README §§5.2 and 6.4, its Downstream consumers section, and grothendieck1952 lines 1098–1116.

## Not verifiable

- Schaefer–Wolff, Köthe I and II, Bourbaki EVT and TG, Trèves, Jarchow, Meise–Vogt, Pérez Carreras–Bonet, Rudin, Wengenroth 2003, Bierstedt 1988, Floret 1980, Vogt 1992: books or book chapters with no legal copy; the sampled 0.1, 1.4, 1.5, 2.2, 2.7 and 3.1 rest on these alone.
- Grothendieck 1955 (Memoirs AMS 16): publisher page only; the locators of 4.3, 5.1 and 5.2 were checked only against Grothendieck's own cross-references in grothendieck1952.
- Grothendieck 1954 (Summa Brasil. Math.): the recorded copy is a Mathnet landing page with no text; 6.1 is corroborated by grothendieck1952 line 1131 and its reference [6], and 6.2 is unchecked.
- Palamodov 1971 (Mathnet record without PDF) and Wengenroth 1996 (publisher page on an unclassified host): no legal text found. Retakh 1970, Floret 1971, Arens 1947 and Grothendieck 1950 were not fetched. The source statements of 6.4 are unchecked.

## Source issues

- none

## For the human reviewers

- **Licence.** README lines 1468–1474 name a public formalisation (github.com/mccorvie/riemann-masullo, `RiemannMasullo/AppC_LCTVS/`, Apache-2.0) that proves versions of Layers 3, 4 and 6; `Suggested.lean` was not compared with it.
- **Not tested.** Schaefer–Wolff, the source with the largest share of locators (25 of 133), could not be read, and its contents page requires a publisher sign-in; wording and arrangement were checked only against the README's own locators into it.
