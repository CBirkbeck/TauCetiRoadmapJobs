# Review of TopologicalManifolds (pull request #7231 at f92b75d)
**Verdict:** needs changes

**Summary.** Changes are needed for four findings. The Černavskii–Edwards–Kirby statement of §3.3 is false for compact sets meeting the boundary, and one Check of §5.2 is false for disconnected manifolds. Local contractibility and `BTOP → BG` / `G/TOP` are already stated by FourManifolds on main, and two headline statements that are statable at the pins are missing from `Suggested.lean`. There are seven small corrections and two format notes. Three questions are left for the humans: HomotopySpheres on the never-cite list, which roadmap owns the objects shared with FourManifolds, and the fact that Kirby–Siebenmann's book could not be read.

## R01 (P2) — The Černavskii–Edwards–Kirby theorem of §3.3 is false for compact sets meeting the boundary: the embeddings must carry boundary to boundary

The Conventions allow manifolds with boundary, and §3.3 (line 381) is stated for every topological manifold `M` and every embedding near the inclusion. So an implementer is asked to prove a false statement, and the overview's paraphrase (lines 21–23) repeats it. A counterexample: take `M = [0, ∞)`, `C = {0}`, `U = [0, 1)` and `h_ε(x) = x + ε`. Each `h_ε` is an embedding `U → M`, and as `ε → 0` it converges uniformly to the inclusion, so it lies in every neighbourhood `W`. Every homeomorphism of `M` fixes `0`, the only boundary point, so no ambient isotopy can end at a map that agrees with `h_ε` near `C`. A half-space with a translation pushing inward gives the same failure in every dimension. The published form carries a properness condition for exactly this reason: FNOP states the Edwards–Kirby isotopy extension (their Theorem 2.20, citing Edwards–Kirby Corollary 1.4) only for proper isotopies, with `h_t(X) ∩ ∂M = h_t(∂X)` (FNOP Definition 2.19 (2)). The corollary about `Homeo(M)` for compact `M` is unaffected, because homeomorphisms preserve `∂M`.

The fix is to add the hypothesis `h⁻¹(∂M) = U ∩ ∂M` to the theorem of §3.3 and to the overview sentence (or to state it for `C ⊆ int M`), and to treat half-space charts in the handle-by-handle route.

## R02 (P2) — Local contractibility and the construction of `BTOP → BG` and `G/TOP` have two owners: FourManifolds on main states both, and this roadmap claims them

The Scope paragraph (lines 1657–1659) says that FourManifolds on main also states these objects, that this roadmap owns them (§§3.3 and 1.4), and that "FourManifolds' copies are to be consumed from here". FourManifolds is on main, so it is earlier in the merge order than this open roadmap. An object owned by both has to be settled by citing the roadmap on main (or narrowing this statement), not by directing the roadmap on main to consume a later one. What FourManifolds on main actually states:

- its §3.4 (README line 935) owns "Černavskii–Edwards–Kirby's approximation-implies-isotopy API" and proves "local deformation of embedding spaces";
- its §3.6 (lines 1277–1280) constructs `BTOP → BG`, defines `G/TOP` as its homotopy fibre and builds `G/PL → G/TOP`;
- it addresses its other inputs (CW type, the tangent classifier, the torus-trick immersion, relative dimension-five PL theory, low-codimension normal bundles, transversality) to GeometricTopology as `gap:` contracts under "What GeometricTopology must provide" (line 3372 on).

It cites this roadmap nowhere, and nor does its open revision in #7220. So the FourManifolds entry under Downstream consumers (lines 1605–1614) describes a consumer that does not exist. For example, "Its §2.1 uses the CW type of §2.1" is false: FourManifolds §2.1 uses its gap `top-manifold-cw-type`. The overview (lines 49–52) and the pull request's description make the same claim.

The smallest repair is in two parts:

- In §§1.4 and 3.3, cite FourManifolds §3.6 for `BTOP → BG` and `G/TOP` and FourManifolds §3.4 for approximation-implies-isotopy, keeping here only what FourManifolds does not state.
- Rewrite the Scope paragraph and the FourManifolds entry under Downstream consumers to say what FourManifolds on main does.

If the intended design is the reverse, with FourManifolds consuming this roadmap, that needs a revision of FourManifolds on main that lands first. Until it does, this text cannot claim the objects or speak for FourManifolds. Note that citing FourManifolds §3.4 while its torus-trick gap is filled from §3.1 here would make a cycle, so the choice is put to the human reviewers below.

## R03 (P2) — Two headline statements that can be stated at the pins are absent from `Suggested.lean` and are not named in its docstring as unstatable

The overview lists two headline statements that `Suggested.lean` omits:

- local contractibility of the homeomorphism group of a compact manifold (lines 21–23);
- `π₀ TOP(n) = ℤ/2` for `n ≥ 5` (line 20).

Neither is stated in `Suggested.lean`, and its module docstring does not name either as unstatable. Both can be stated against the pins with Mathlib's `LocallyContractibleSpace` (the classical notion, null-homotopic inclusions), Mathlib's `ZerothHomotopy` and Tau Ceti's `TauCeti.instTopologicalSpaceHomeomorph`. The following elaborates against the pinned Mathlib and `TauCeti.Topology.Homeomorph.CompactOpen`, with only `sorry` warnings:

```lean
example {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {H : Type*} [TopologicalSpace H] (_I : ModelWithCorners ℝ E H)
    (M : Type*) [TopologicalSpace M] [T2Space M] [CompactSpace M] [ChartedSpace H M] :
    LocallyContractibleSpace (M ≃ₜ M) := by sorry

example {n : ℕ} (hn : 5 ≤ n) :
    Nat.card (ZerothHomotopy
      {h : EuclideanSpace ℝ (Fin n) ≃ₜ EuclideanSpace ℝ (Fin n) // h 0 = 0}) = 2 := by sorry
```

The fix is to state `π₀ TOP(n) = ℤ/2`. State local contractibility as well if, after R02, it stays this roadmap's headline. Otherwise cite FourManifolds §3.4 for it in the docstring.

## R04 (P2) — The second Check of §5.2 is false for disconnected manifolds

The Check at lines 872–873 says that for a compact 4-manifold with nonempty boundary the absolute class lies in `H⁴(M; ℤ/2) = 0`. For `M = S⁴ ⊔ D⁴` the boundary is nonempty and `H⁴(M; ℤ/2) = ℤ/2`. The statement holds when every component has nonempty boundary, by Lefschetz duality `H⁴(M; ℤ/2) ≅ H₀(M, ∂M; ℤ/2)`. The fix is to write "a compact connected 4-manifold with nonempty boundary", matching the definition just above it.

## C01 — The Hirsch–Mazur locator in §6.2 names the wrong FNOP statement

Lines 958–959 cite Hirsch–Mazur Part II, Theorem 4.2 "as quoted in FNOP, Theorem 3.6". In the arXiv version the README cites (v3), that quotation is in the proof of Theorem 3.5 (2), which states that compact PL manifolds of dimension at most seven are smoothable, uniquely up to isotopy in dimension at most six. FNOP's Theorem 3.6 is about topological handle structures. The fix is to cite FNOP Theorem 3.5 (2).

## C02 — The docstring of `torusQuotient` points to a section this README does not have

At `Suggested.lean` line 49, the docstring says "README §13.1". This README has no Layer 13; the section is SurgeryTheory §13.1. The fix is to write "SurgeryTheory §13.1".

## C03 — `exists_isLocalHomeomorph_puncturedTorus` is not a headline and asks for less than §3.1

The declaration at line 77 states only a local homeomorphism. §3.1 asks for a smooth immersion, and §4.1 needs smoothness to pull back the smooth and PL structures, so proving this declaration would not discharge §3.1. The smooth form can be stated: `TauCeti.Geometry.Manifold.Instances.AddCircle` makes `AddCircle p` a smooth manifold, products of manifolds are manifolds, and the punctured torus is an open subset. Two repairs would work: state the smooth immersion, or leave §3.1 to the README, since it is an intermediate step rather than a headline.

## C04 — The CW-type theorem of §2.1 is already stated by DiffeomorphismGroupsOfThreeManifolds §1.1

DiffeomorphismGroupsOfThreeManifolds §1.1 already concludes that "every second-countable finite-dimensional manifold … is a metric ANR and has CW type". §2.1 cites that section only for Hanner's theorem and states the conclusion again. §2.1 would read better if it cited that conclusion and stated as its own only what it adds: the half-space model and countability of the CW complex.

## C05 — The Checks on `s = 0` in §§4.3 and 4.4 test nothing

The Check at line 738 concerns `s = 0`, which the theorem excludes. The Check at line 753 is about a case where hypothesis and conclusion coincide. Neither can tell a right statement from a wrong one. They could be marked as remarks, or replaced by Checks that could fail.

## C06 — The module docstring of `Suggested.lean` does not name each headline it leaves unstated

Lines 11–15 name the missing constructions only collectively ("microbundles, classifying spaces, the Kirby–Siebenmann class and topological surgery"). They also call the file "a set of suggested forms, not a checklist", whereas the file is the roadmap's acceptance test. Several headlines are not stated, and the docstring does not give the carrier each one lacks:

- topological handle decompositions and the s-cobordism theorem, with simple homotopy type (Whitehead torsion of topological h-cobordisms);
- smoothing of PL manifolds of dimension at most seven (Whitehead compatibility);
- topological invariance of rational Pontryagin classes (`BTOP` and its rational classes);
- transversality and `MSTOP`.

The fix is one line per unstated headline, naming the carrier it lacks.

## C07 — The pull request's description lists only some suppliers and repeats the FourManifolds claim

The description says that in Tau Ceti the roadmap "rests on SurgeryTheory …, HomotopySpheres, WhiteheadTorsionAndSCobordism, GeneralAlgebraicKTheory and GeometricTopology". The head also cites PseudoIsotopy, DiffeomorphismGroupsOfThreeManifolds, GeometricTopologyPartII, AlgebraicTopology, GeneralizedCohomology, TopologicalKTheory, StableHomotopyKTheory, IndexTheory, TangentialBordism and AlgebraicKTheory. The sentence "It supplies FourManifolds with … (CW type, the torus trick, local contractibility, …, `BTOP → BG`, `G/TOP` …)" is contradicted by FourManifolds on main (R02). The fix is to list all the suppliers, or say "among others", and to rewrite the FourManifolds sentence once R02 is settled.

## N01 — Pull-request numbers and process wording appear in the files

The README's supplier contracts carry "(PR #7227)" and similar at lines 1738, 1776, 1785, 1790 and 1805. In `Suggested.lean`, the section comment at lines 35–38 names "pull request 7227" and says "delete in favour of an import once that roadmap is merged". Cite the roadmaps by name only.

## N02 — A heading follows a list item with no blank line

The last Check of §6.3 runs directly into the heading `### 6.4` (lines 1008–1009). Add a blank line.

## Questions for the author

- §1.3 asserts that `[B, BTOP(n)]` classifies microbundles over every paracompact `B` of CW type "through §1.2". §1.2 states Kister's theorem only over manifolds and locally finite simplicial complexes. Which extension of Kister's theorem is meant? I could not read Kister's paper legally to check its generality.
- In §4.3, the conclusion has σ extending ρ "near any closed subset of `U`" together with a concordance "rel `U × ℝˢ`". The second already forces `σ = ρ` on all of `U`, which matches FNOP's Theorem 4.16. Which form does Kirby–Siebenmann's Theorem 5.1 state? Their book is not legally readable to me.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3 orientation character, `BTOP(n)` | n = 0, 1; a reflection | `TOP(0)` trivial; `TOP(1) ≃ O(1) = {±1}`; `BTOP(1) ≃ ℝP^∞`; a reflection maps to −1, outside the identity component | holds | none |
| 3.2 stable and bounded homeomorphisms | translation, `x ↦ 2x`, a reflection | `t(x/t + v) = x + tv → id`; `t·2(x/t) = 2x`, not bounded, yet a composite of two half-line-fixing maps; a reflection has degree −1, so it is not stable | holds | none |
| 3.3 Černavskii–Edwards–Kirby | `M = [0,∞)`, `C = {0}`, `h_ε = x + ε`; `M = ℝ`, `C = [0,1]` | `h_ε → incl` uniformly, but `H₁(0) = 0 ≠ ε`; on ℝ the straight-line isotopy works | fails when `C ∩ ∂M ≠ ∅` | R01 |
| 4.3 product structure theorem | m = 5 with `∂M ⊄ U`; s = 0; FNOP Theorem 4.16 | hypotheses `n ≥ 5`, with `∂M ⊆ U` when n = 5, as in FNOP; s = 0 excluded | holds; one Check vacuous | C05, question |
| 4.4 Cairns–Hirsch | s = 0; FNOP Remark 4.17 | for s = 0 hypothesis = conclusion; the KS locator (Essay I, Theorem 5.3, p. 37) matches FNOP's quotation | holds | C05 |
| 5.2 Kirby–Siebenmann class | `Sⁿ`; `S⁴ ⊔ D⁴`; ν against τ | `H⁴(Sⁿ;ℤ/2) = 0` for n ≠ 4; `H⁴(S⁴ ⊔ D⁴) = ℤ/2`; `ks(ν) + ks(τ) = ks(trivial) = 0` | definition holds; one Check false | R04 |
| 5.1 Check on `π_i(BPL) → π_i(BTOP)` | long exact sequence of `TOP/PL → BPL → BTOP` | `π₃(TOP/PL) = ℤ/2`, `π₃(BPL) = π₂(O) = 0`, so iso for i ≠ 4; injective with cokernel ℤ/2 at i = 4 | holds | none |
| 5.4 fake tori | n = 5; odd and even k | `|H³(T⁵;ℤ/2)| = 2^C(5,3) = 2^10`; `p_k*` is multiplication by `k³` (identity for odd k) | holds | none |
| 6.1 twisted spheres | n ≤ 2, 5, 7 | `Γ = Θ = 0` for n ≤ 2; `Γ₅ ↪ Θ₅ = 0`; `Γ₇ ≅ Θ₇ ≅ ℤ/28` | holds | none |
| 6.2 smoothing in dimension ≤ 7 | `Γ_i`, i ≤ 7 | `Γ_i = 0` for i ≤ 6; first obstruction in `H⁸(M;ℤ/28) ≠ 0` for closed 8-manifolds (ℤ/2 if non-orientable) | holds; locator off | C01 |
| 6.3 `TOP/O` and Novikov | the long exact sequence; degrees 4j | `π₃(TOP/O) = ℤ/2`, `π_i ≅ Γ_i` for i ≠ 3 (i = 2: 0 = 0); `π_4j(G/O)⊗ℚ = ℚ = π_4j(G/PL)⊗ℚ`; for m ≤ 7 only `H⁴` obstructs | holds | none |
| 6.4 PL surfaces | r = 0; cone on a trefoil | identity isotopy; a smooth disc would make the trefoil smoothly slice, which it is not | holds | none |
| 6.5 non-smoothable PL manifolds | k = 2; k odd with `2k−1 ≡ 1 (mod 8)` | `7p₂ = −360` is not divisible by 7; `|â_k/s_k| = 1/(2^(2k+1)(2^(2k−1)−1))`, so `Â = ±8/(2^(2k+1)(…))` is not an integer | holds | none |
| 7.3 topological s-cobordism | π₁ = 1, ℤ | `Wh(1) = Wh(ℤ) = 0`, so the h-cobordism is a product | holds | none |
| 7.4 Poincaré, n ≥ 5 (Lean as well) | n = 5; ℝⁿ | `ks ∈ H⁴(M) = H⁴(S⁵) = 0`; §5.3 applies to closed m = 5; ℝⁿ is not homotopy equivalent to Sⁿ; hypotheses match Mathlib's `proof_wanted` | holds | none |
| 7.5 lens spaces (Lean as well) | `L(11;1,1,1)` against `L(11;1,1,2)`; m = 1, 2 | `7³ = 343 ≡ 2 (mod 11)`; `2 ≡ ±1` is impossible, so not homeomorphic; for m = 1, 2 the units are trivial and both sides hold | holds | none |
| 7.6 Whitehead spectrum | π = 1, ℤ; long exact sequence at π₁ | `π₁ = Wh(1) = 0`; `K̃₀(ℤ[t^±]) = 0`; coker`(ℤ/2 ⊕ π^ab → K₁)` = Wh; the map from ℤ to K₀ is injective | holds | none |
| 9.2 surgery exact sequence | X = Sⁿ; Tⁿ | point structure set, so θ is injective on `π_n` and onto from `π_(n+1)`; the PL structure set of size `2^C(n,3)` maps to one point | holds | none |
| 9.3 closed non-PL manifolds (Lean as well) | n = 6 (`S⁴×S²`); n = 5 | `L₆ = ℤ/2` hit by `π₆(G/TOP)`; `ks = f*(gen × 1) ≠ 0`; for n = 5, simply connected gives `H⁴ ≅ H₁ = 0`, so `hn : 6 ≤ n` is sharp | holds | none |
| Lean `isStableHomeomorph_or_trans_reflection` | v = 0; h a reflection | v = 0 gives the identity, so `hv` is needed; `h.trans r = id`, which is stable | holds | none |
| Lean `annulusConjecture_of_four_le` | n = 4; n ≤ 3 | n = 4 is ambient dimension 5 (Kirby); n ≤ 1 is pinned, n = 2 is GeometricTopology's, n = 3 is FourManifolds' | holds | none |
| Lean `exists_homeomorph_torus_not_plHomeomorph` | n = 5; without `hstd` | `2^10` classes; true for any PL structure on the torus (at least two PL classes); `hstd` pins the standard one | holds | none |
| Lean `cwType_of_chartedSpace`, `finiteCWType_of_chartedSpace` | M = ∅; long line; infinite-genus surface | trivial for ∅; the long line is excluded by second countability; the infinite-genus surface is excluded by compactness; the range of `I` is closed, convex, with interior | holds | C04 |
| Lean `nonempty_diffeomorph_sphere_five` | Θ₅ | `Θ₅ = 0` by §3.4; compactness follows from the homotopy equivalence | holds | none |
| Lean `exists_isLocalHomeomorph_puncturedTorus` | n = 0, 1, 2 | empty domain; an interval; immersion only, by the intersection-number argument | holds, but weaker than §3.1 | C03 |
| Headlines absent from Lean | elaboration probe | `LocallyContractibleSpace (M ≃ₜ M)` and `Nat.card (ZerothHomotopy TOP(n)) = 2` elaborate | statable | R03 |
| 1.4 and 3.3 ownership | FourManifolds §§3.4, 3.6 on main, and at #7220 | both state the objects; no citation of this roadmap at either head | two owners | R02 |

- Source locators checked against FNOP (arXiv v3, numbering matches the README): Definitions 2.19, 4.2, 6.3, 6.18, 6.19, 6.22, 10.1, 10.9; Theorems 2.18, 2.20, 3.5, 3.6, 4.1, 4.3, 4.16, 4.18, 6.17, 6.20, 10.3, 10.10; Lemma 4.8; Theorem 4.10; Propositions 7.5, 7.6; Remarks 4.17, 10.4; Construction 14.3; Theorem 14.9; §9.2. They include FNOP's quotations of KS (Essay I, Theorems 4.1 p. 25, 5.1 p. 31, 5.2 p. 36, 5.3 p. 37, A.2 p. 40; Essay III, §1 p. 83, Theorems 2.1 p. 104 and 2.2 p. 107, §4 p. 117, Proposition 4.4 p. 120, Theorems 5.11 p. 123 and 5.13 p. 136; Essay IV, §10 p. 194 and §10.12 p. 200; Annex C §2). One is off (C01).
- Library declarations opened at the pins:
  - Mathlib: `Mathlib/Geometry/Manifold/PoincareConjecture.lean` line 41; `Wanted/Geometry/Manifold/PoincareConjecture.lean`; `Mathlib/Geometry/Manifold/IsManifold/Basic.lean` lines 171, 177, 396; `Mathlib/Topology/Homotopy/LocallyContractible.lean`.
  - Tau Ceti: `Topology/CWComplex/Classical/CWType.lean` line 38; `Topology/CWComplex/Classical/FiniteCWType.lean` line 95; `AlgebraicTopology/UniversalCover/LensSpace/Basic.lean` line 186; `Geometry/Manifold/LocallyFlat/Annulus/Basic.lean` lines 105, 114, 138, 196; `Geometry/Manifold/LocallyFlat/Annulus/LowDimension.lean` line 95; `Geometry/Manifold/LocallyFlat/Brown.lean` line 114; `Geometry/Manifold/PLGroupoid/Basic.lean` line 103; `Geometry/Manifold/PLGroupoid/Map.lean` line 155; `Topology/Homeomorph/CompactOpen.lean` lines 53, 119; `Topology/Homotopy/Isotopy/Basic.lean` line 173; `Geometry/Manifold/PoincareConjecture.lean` lines 184, 196, 317; `Geometry/Manifold/Morse/CWModel.lean` line 576; `Geometry/Manifold/Instances/AddCircle.lean`.
- Cross-roadmap citations resolved: 132 citations of 82 distinct sections in 16 roadmaps (table below). All were found and all state what is used. SurgeryTheory, WhiteheadTorsionAndSCobordism, PseudoIsotopy, DiffeomorphismGroupsOfThreeManifolds and GeometricTopologyPartII were read at their open heads; the rest on main.
- Dependency check, run as the brief gives it: `depcheck: 46 roadmaps, 160 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` warnings only, at lines 60, 67, 77, 95, 104, 112, 129, 136, 143 and 154. No `set_option`, no sorried data, and no fully qualified name shared with another roadmap: SurgeryTheory's `Torus` lives in `TauCetiRoadmap.SurgeryTheory`.
- Binders: I compared the 14 elaborated types (`#check @name`) with their README statements. No binder is lost and nothing was edited.
- Downstream use: the classification of PL structures (§5.3; an overview headline, named in GeometricTopology's Scope), 8 clauses:
  - topological manifold → Mathlib `ChartedSpace`, `T2Space`, `SecondCountableTopology` (Conventions);
  - `m ≥ 6`, or `m = 5` with `∂M ⊆ C` → Mathlib `ModelWithCorners.boundary`;
  - closed `C` with a PL structure near it → Conventions, Tau Ceti `TauCeti.PLGroupoid`;
  - `ks(M, C) ∈ H⁴(M, C; ℤ/2)` → §5.2 via §§1.5 and 5.1, with the relative cohomology of the Conventions over AlgebraicTopology;
  - existence iff `ks = 0` → §5.1, AlgebraicTopology §8.9;
  - isotopy rel `C` → Conventions, Tau Ceti `TauCeti.AmbientIsotopy`, §4.2;
  - bijection with vertical homotopy classes of lifts → §5.1;
  - torsor for `H³(M, C; ℤ/2)` → §5.1's delooping (GeneralizedCohomology §2.8), AlgebraicTopology §8.9.
  - In Lean it is not statable (no `BTOP`); the docstring names this.
- Downstream use: `TauCeti.AnnulusConjecture n` for `n ≥ 4` (GeometricTopology §2.3), 5 clauses:
  - `4 ≤ n` → ℕ;
  - locally flat `f, g` → Tau Ceti `TauCeti.IsLocallyFlat`;
  - nesting → Tau Ceti `TauCeti.filledHull`;
  - conclusion → Tau Ceti `TauCeti.CoboundAnnulus`, `TauCeti.coboundAnnulus_iff`, `TauCeti.coboundAnnulus_congr`;
  - route → §4.1 (stable homeomorphism theorem and Brown–Gluck), GeometricTopology §2.2, Tau Ceti `TauCeti.brownBicollaring`.
  - In Lean: `annulusConjecture_of_four_le`.
- Downstream use: the topological Poincaré conjecture for `n ≥ 5` (Mathlib's `proof_wanted`), 4 clauses:
  - `[T2Space M]` → Mathlib;
  - `[ChartedSpace ℝⁿ M]` with `5 ≤ n` → Mathlib;
  - `M ≃ₕ Sⁿ` → Mathlib;
  - conclusion → §7.4 through Tau Ceti `ContinuousMap.HomotopyEquiv.compactSpace_of_sphere` and `ContinuousMap.HomotopyEquiv.secondCountableTopology_of_sphere`, §5.3, SurgeryTheory §1.5 (n ≥ 6) and §3.4 (n = 5).
  - In Lean: `nonempty_homeomorph_sphere_of_five_le`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SurgeryTheory §2.1 | yes | yes | microbundles, BPL(n), Kuiper–Lashof (at its open head) |
| 1.1 | GeometricTopology §1.1 | yes | yes | smooth collars (model for §1.1) |
| 1.2 | AlgebraicTopology §8.8 | yes | yes | nonabelian classifying spaces |
| 1.3 | SurgeryTheory §2.1 | yes | yes | microbundles, BPL(n), Kuiper–Lashof (at its open head) |
| 1.3 | TopologicalKTheory §§T1.5–T1.6 | yes | yes | items T1.5–T1.6: BO(n), BO |
| 1.3 | GeneralizedCohomology §2.9 | yes | yes | classifiers of arbitrary topological groups |
| 1.3 | GeneralizedCohomology §2.10 | yes | yes | homotopy fibres |
| 1.4 | SurgeryTheory §3.1 | yes | yes | BG, spherical fibrations, SW classes (at its open head) |
| 1.4 | SurgeryTheory §3.2 | yes | yes | G/O, G/PL, PL/O, Γ-space delooping (at its open head) |
| 1.4 | TangentialBordism §4.3 | yes | yes | Sq(U) = wU, Wu formula |
| 1.4 | AlgebraicTopology §6.4 | yes | yes | Poincaré–Lefschetz duality for compact topological manifolds |
| 2.1 | DiffeomorphismGroupsOfThreeManifolds §1.1 | yes | yes | Hanner; also already concludes CW type of manifolds (C04) |
| 2.1 | AlgebraicTopology §8.11 | yes | yes | block 8.11a: ANR domination, CW type |
| 2.2 | SurgeryTheory §2.2 | yes | yes | stable normal PL bundles (at its open head) |
| 2.2 | GeometricTopology §1.1 | yes | yes | smooth collars (model for §1.1) |
| 3.1 | GeometricTopology §11.3 | yes | yes | Whitehead triangulations |
| 3.2 | GeometricTopology §1.1 | yes | yes | smooth collars (model for §1.1) |
| 3.2 | GeometricTopology §2.2 | yes | yes | generalized Schoenflies |
| 3.4 | HomotopySpheres §1.7 | yes | yes | simply connected smooth h-cobordism, total dim ≥ 6 |
| 3.4 | HomotopySpheres §4B.8 | yes | yes | all stable orthogonal groups |
| 3.4 | HomotopySpheres §5.1 | yes | yes | stable framings, collapse comparison |
| 3.4 | HomotopySpheres §9.2 | yes | yes | π₄ˢ = π₅ˢ = 0; finiteness of positive stems |
| 3.4 | HomotopySpheres §9.5 | yes | yes | S³×S³ framing, Kervaire invariant one |
| 3.4 | SurgeryTheory §3.3 | yes | yes | PL/O, Γ_i = 0 for i ≤ 4 (at its open head) |
| 3.4 | SurgeryTheory §5.1 | yes | yes | normal maps, normal bordism (at its open head) |
| 3.4 | SurgeryTheory §6.2 | yes | yes | highly connected normal maps (at its open head) |
| 3.4 | SurgeryTheory §8.4 | yes | yes | main theorem, every dimension (at its open head) |
| 3.4 | SurgeryTheory §8.5 | yes | yes | additivity, simply connected formulas (at its open head) |
| 3.4 | GeometricTopology §11.3 | yes | yes | Whitehead triangulations |
| 3.5 | SurgeryTheory §1.1 | yes | yes | PL general position (at its open head) |
| 3.5 | SurgeryTheory §1.2 | yes | yes | regular neighbourhoods, collars (at its open head) |
| 3.5 | SurgeryTheory §2.3 | yes | yes | PL transversality (at its open head) |
| 3.5 | SurgeryTheory §3.3 | yes | yes | PL/O, Γ_i = 0 for i ≤ 4 (at its open head) |
| 3.5 | SurgeryTheory §6.1 | yes | yes | surgery on a normal map (at its open head) |
| 3.5 | TangentialBordism §8.4 | yes | yes | Ω^SO₄ = Ω^Spin₄ = ℤ via signature |
| 3.5 | HomotopySpheres §1.7 | yes | yes | simply connected smooth h-cobordism, total dim ≥ 6 |
| 4.1 | SurgeryTheory §1.5 | yes | yes | PL Poincaré, n ≥ 6 (at its open head) |
| 4.1 | SurgeryTheory §2.3 | yes | yes | PL transversality (at its open head) |
| 4.1 | SurgeryTheory §13.3 | yes | yes | p_m* = m^(3−k); 2ⁿ-fold cover (at its open head) |
| 4.1 | HomotopySpheres §1.7 | yes | yes | simply connected smooth h-cobordism, total dim ≥ 6 |
| 4.1 | GeometricTopology §2.2 | yes | yes | generalized Schoenflies |
| 4.1 | GeometricTopology §2.3 | yes | yes | AnnulusConjecture; leaves n+1 ≥ 5 out |
| 4.1 | GeometricTopology §11.3 | yes | yes | Whitehead triangulations |
| 4.2 | SurgeryTheory §1.4 | yes | yes | PL h-/s-cobordism (at its open head) |
| 4.2 | WhiteheadTorsionAndSCobordism §1.3 | yes | yes | Wh(ℤʳ) = 0 |
| 4.2 | WhiteheadTorsionAndSCobordism §5.4 | yes | yes | smooth s-cobordism |
| 4.2 | GeneralAlgebraicKTheory §10.12a | yes | yes | iterated Laurent invariance of regular K₀ |
| 4.2 | GeometricTopology §2.2 | yes | yes | generalized Schoenflies |
| 4.4 | SurgeryTheory §3.3 | yes | yes | PL/O, Γ_i = 0 for i ≤ 4 (at its open head) |
| 4.4 | GeometricTopology §11.3 | yes | yes | Whitehead triangulations |
| 5.1 | SurgeryTheory §1.4 | yes | yes | PL h-/s-cobordism (at its open head) |
| 5.1 | SurgeryTheory §3.2 | yes | yes | G/O, G/PL, PL/O, Γ-space delooping (at its open head) |
| 5.1 | SurgeryTheory §13.2 | yes | yes | S_PL(Tⁿ×Dᵏ,∂) ≅ H^(3−k), n+k ≥ 5 (at its open head) |
| 5.1 | SurgeryTheory §13.3 | yes | yes | p_m* = m^(3−k); 2ⁿ-fold cover (at its open head) |
| 5.1 | WhiteheadTorsionAndSCobordism §1.3 | yes | yes | Wh(ℤʳ) = 0 |
| 5.1 | GeneralizedCohomology §2.8 | yes | yes | Γ-space infinite-loop machine |
| 5.1 | AlgebraicTopology §8.8c | yes | yes | functorial EM models |
| 5.2 | AlgebraicTopology §8.9 | yes | yes | relative obstruction theory over Serre fibrations |
| 5.2 | GeometricTopology §11.2 | yes | yes | Moise, 3-dim PL structures, homeo isotopic to diffeo |
| 5.2 | GeometricTopology §11.3 | yes | yes | Whitehead triangulations |
| 5.3 | AlgebraicTopology §8.9 | yes | yes | relative obstruction theory over Serre fibrations |
| 5.4 | SurgeryTheory §§13.1–13.3 | yes | yes | PL tori, S_PL(Tⁿ×Dᵏ,∂), coverings (at its open head) |
| 6.1 | SurgeryTheory §3.3 | yes | yes | PL/O, Γ_i = 0 for i ≤ 4 (at its open head) |
| 6.1 | HomotopySpheres §2.4 | yes | yes | Θ_n; equality = oriented diffeo for n ≥ 5 |
| 6.1 | GeometricTopology §3.3 | yes | yes | disc theorem for arbitrary centres (bullet in §3.3) |
| 6.1 | WhiteheadTorsionAndSCobordism §5.4 | yes | yes | smooth s-cobordism |
| 6.1 | PseudoIsotopy §3.4 | yes | yes | π₀ Diff⁺(Sⁿ⁻¹) ≅ Γₙ, n ≥ 6 |
| 6.2 | HomotopySpheres §9.7 | yes | yes | Θ₆ = 0 |
| 6.2 | SurgeryTheory §3.3 | yes | yes | PL/O, Γ_i = 0 for i ≤ 4 (at its open head) |
| 6.2 | AlgebraicTopology §8.9 | yes | yes | relative obstruction theory over Serre fibrations |
| 6.3 | SurgeryTheory §3.2 | yes | yes | G/O, G/PL, PL/O, Γ-space delooping (at its open head) |
| 6.3 | SurgeryTheory §3.3 | yes | yes | PL/O, Γ_i = 0 for i ≤ 4 (at its open head) |
| 6.3 | SurgeryTheory §3.4 | yes | yes | π_i(G/PL), i ≤ 5 (at its open head) |
| 6.3 | SurgeryTheory §8.5 | yes | yes | additivity, simply connected formulas (at its open head) |
| 6.3 | SurgeryTheory §11.1 | yes | yes | π_i(G/PL) ≅ L_i(ℤ), i ≠ 4 (at its open head) |
| 6.3 | HomotopySpheres §4B.8 | yes | yes | all stable orthogonal groups |
| 6.3 | HomotopySpheres §9.2 | yes | yes | π₄ˢ = π₅ˢ = 0; finiteness of positive stems |
| 6.3 | IndexTheory §7.2 | yes | yes | Hirzebruch signature theorem |
| 6.4 | GeometricTopology §6.4 | yes | yes | PL discs; smoothing input left outside GT |
| 6.4 | GeometricTopology §11.3 | yes | yes | Whitehead triangulations |
| 6.5 | HomotopySpheres §4B.8 | yes | yes | all stable orthogonal groups |
| 6.5 | HomotopySpheres §6B | yes | yes | E₈ plumbing family (subsection of 6B) |
| 6.5 | HomotopySpheres §9A.4 | yes | yes | E₈ cap obstruction, all dimensions |
| 6.5 | SurgeryTheory §1.5 | yes | yes | PL Poincaré, n ≥ 6 (at its open head) |
| 6.5 | SurgeryTheory §3.3 | yes | yes | PL/O, Γ_i = 0 for i ≤ 4 (at its open head) |
| 6.5 | GeometricTopologyPartII §12.1 | yes | yes | plumbing in dimension 2n |
| 6.5 | IndexTheory §7.5 | yes | yes | Â-integrality, closed spin |
| 7.1 | SurgeryTheory §1.3 | yes | yes | PL handles, Whitney trick (at its open head) |
| 7.2 | WhiteheadTorsionAndSCobordism §4.3 | yes | yes | Chapman |
| 7.2 | SurgeryTheory §4.1 | yes | yes | Poincaré complexes (at its open head) |
| 7.2 | SurgeryTheory §4.2 | yes | yes | manifolds simple Poincaré (at its open head) |
| 7.2 | AlgebraicTopology §6.4 | yes | yes | Poincaré–Lefschetz duality for compact topological manifolds |
| 7.3 | SurgeryTheory §1.3 | yes | yes | PL handles, Whitney trick (at its open head) |
| 7.3 | SurgeryTheory §1.4 | yes | yes | PL h-/s-cobordism (at its open head) |
| 7.3 | WhiteheadTorsionAndSCobordism §1.1 | yes | yes | Wh(π) |
| 7.3 | WhiteheadTorsionAndSCobordism §5.4 | yes | yes | smooth s-cobordism |
| 7.3 | WhiteheadTorsionAndSCobordism §5.5 | yes | yes | realization, classification, duality |
| 7.4 | SurgeryTheory §1.5 | yes | yes | PL Poincaré, n ≥ 6 (at its open head) |
| 7.4 | HomotopySpheres §2.4 | yes | yes | Θ_n; equality = oriented diffeo for n ≥ 5 |
| 7.4 | GeometricTopology §2.2 | yes | yes | generalized Schoenflies |
| 7.5 | GeometricTopologyPartII Layer 10 | yes | yes | smooth lens classification; leaves homeomorphism, dim ≥ 5, out |
| 7.6 | WhiteheadTorsionAndSCobordism §1.1 | yes | yes | Wh(π) |
| 7.6 | GeneralAlgebraicKTheory §7.4 | yes | yes | K-theoretic pairing from biexact functors |
| 7.6 | GeneralAlgebraicKTheory §10.3 | yes | yes | Bass negative K-groups |
| 7.6 | GeneralAlgebraicKTheory §10.10 | yes | yes | nonconnective Bass spectrum |
| 7.6 | GeneralAlgebraicKTheory §10.11 | yes | yes | its homotopy groups |
| 7.6 | GeneralAlgebraicKTheory §10.13 | yes | yes | negative K of regular rings vanish |
| 7.6 | GeneralAlgebraicKTheory §13.7 | yes | yes | pairing extended through the Λ tower |
| 7.6 | StableHomotopyKTheory §7.27 | yes | yes | AHSS for E ∧ Σ∞X₊ |
| 8.3 | SurgeryTheory §2.3 | yes | yes | PL transversality (at its open head) |
| 8.3 | TangentialBordism §§3.1–3.4 | yes | yes | bordism homology theory (smooth; used as model) |
| 8.3 | TangentialBordism §5.1 | yes | yes | normal classifier and collapse |
| 8.3 | GeneralizedCohomology §2.7 | yes | yes | represented theories |
| 8.3 | GeometricTopology §1.1 | yes | yes | smooth collars (model for §1.1) |
| 8.4 | SurgeryTheory §1.1 | yes | yes | PL general position (at its open head) |
| 8.4 | AlgebraicKTheory §4.3 | yes | yes | covering-dimension predicate, finite closed sums (compact) |
| 8.4 | AlgebraicKTheory §4.4 | yes | yes | finite covers, sphere extension (compact Hausdorff) |
| 9.1 | SurgeryTheory §3.4 | yes | yes | π_i(G/PL), i ≤ 5 (at its open head) |
| 9.1 | SurgeryTheory §4.1 | yes | yes | Poincaré complexes (at its open head) |
| 9.1 | SurgeryTheory §4.3 | yes | yes | Spivak fibration (at its open head) |
| 9.1 | SurgeryTheory §5.1 | yes | yes | normal maps, normal bordism (at its open head) |
| 9.1 | SurgeryTheory §5.2 | yes | yes | normal invariants as reductions (at its open head) |
| 9.2 | SurgeryTheory §2.5 | yes | yes | immersions, Whitney normal form (at its open head) |
| 9.2 | SurgeryTheory §6.1 | yes | yes | surgery on a normal map (at its open head) |
| 9.2 | SurgeryTheory §6.2 | yes | yes | highly connected normal maps (at its open head) |
| 9.2 | SurgeryTheory §§8.1–8.5 | yes | yes | surgery obstruction, Arf, additivity (at its open head) |
| 9.2 | SurgeryTheory §9.1 | yes | yes | Wall realization (at its open head) |
| 9.2 | SurgeryTheory §9.2 | yes | yes | π-π theorem (at its open head) |
| 9.2 | SurgeryTheory §§10.1–10.4 | yes | yes | structure sets, exact sequence (at its open head) |
| 9.3 | SurgeryTheory §8.5 | yes | yes | additivity, simply connected formulas (at its open head) |
| 9.3 | SurgeryTheory §11.1 | yes | yes | π_i(G/PL) ≅ L_i(ℤ), i ≠ 4 (at its open head) |
| 9.3 | WhiteheadTorsionAndSCobordism §1.2 | yes | yes | Wh(1) = 0 |

Overlap check: I read the scope and ownership sections of the roadmaps in the three closest-roadmap lists: SurgeryTheory (open), FourManifolds (main and its open revision), WhiteheadTorsionAndSCobordism (open), GeometricTopology (main and its open revisions), HomotopySpheres (main), plus DiffeomorphismGroupsOfThreeManifolds and GeometricTopologyPartII.

- Objects owned by two roadmaps: local contractibility, and `BTOP → BG` / `G/TOP`, owned by FourManifolds on main (R02); and CW type of manifolds without boundary, owned by DiffeomorphismGroupsOfThreeManifolds §1.1 (C04).
- Assigned to this roadmap by the other side's own scope: `TOP(n)`, `BTOP`, `TOP/PL`, `G/TOP`, `MSTOP`, `Γ₅ = Γ₆ = 0` (SurgeryTheory); the annulus theorem for `n + 1 ≥ 5` and the KS obstruction (GeometricTopology); the topological s-cobordism theorem and lens spaces up to homeomorphism (WhiteheadTorsionAndSCobordism, GeometricTopologyPartII); `Θ₅ = 0` (HomotopySpheres disclaims it, its §9.5).
- No other object is shared.

Source independence: 9 passages compared with 1 source (FNOP: Definitions 4.2 and 6.18, Theorems 3.6, 4.1, 4.16, 6.17, 6.20 and 10.3, and the §9.2 definition of `ks`); nothing is shared beyond formulas and hypothesis lists that admit one wording. The largest share of locators is KS, about 42 of about 170 locator mentions. Contents were compared with KS through the essay, section and page numbers FNOP quotes, since the book itself is not readable: independent. Layer 4 draws on Essay I, Layer 5 on Essay IV, and Layers 7–8 on Essay III, in another order; Layers 1–3, 6 and 9 have no counterpart run.

Research link: the headline targets are the foundational theorems of Kirby–Siebenmann (1977), Kirby (1969) and Edwards–Kirby (1971) on which four-manifold topology builds (Freedman–Quinn 1990; the survey of Friedl–Nagel–Orson–Powell relies on them throughout Chapters 4, 6, 7, 9, 10 and 14). This rests on the README and on FNOP.

Scope: mainstream mathematics — geometric topology. The headline targets are stated in Kirby–Siebenmann, *Foundational Essays*, Annals of Mathematics Studies 88, Princeton University Press, 1977 (publisher page checked); Kirby, Ann. of Math. 89 (1969); and Edwards–Kirby, Ann. of Math. 93 (1971) (journal records found). No cited author matches the pull request's author.

## Not verifiable

- Kirby–Siebenmann, *Foundational Essays* (KS), Princeton University Press 1977: no legal open copy; the publisher's page was checked for the venue only. Every KS locator not quoted by FNOP is unchecked, including Essay I Theorem 3.1 p. 16 and Lemmas 3.1.1–3.1.4, Lemma 5.1.2 p. 35, Essay III §3 and Lemma C.5, Essay IV Lemma 9.5 and §§10.4, 10.8–10.9, and Essay V §5.
- Kirby, Ann. of Math. 89 (1969) (§§3.2 and 4.1: Propositions 1, 2, 4, 5 and 6, Theorems 1 and 2, pp. 577–579): JSTOR is paywalled. The only free copy found is a third party's, which is not a legal place.
- Edwards–Kirby, Ann. of Math. 93 (1971) (§3.3): JSTOR, paywalled; the sources service found no legal copy.
- Kister, Ann. of Math. 80 (1964) (§1.2): JSTOR, paywalled; no legal copy found.
- Novikov, Dokl. Akad. Nauk SSSR 163 (1965) (§6.3): the sources service found no legal copy.
- Stern, Topology 14 (1975), Theorem 4.5 (§8.2): paywalled. FNOP Theorem 6.20's quotation was checked instead.
- Not looked for, each marked "not consulted" by the README itself: Černavskii (1969); Connell (1963); Browder–Levine–Livesay (1965); Wall (1962, 1964 ×2, 1967); Siebenmann's thesis (1965) and his 1970 ICM address; Stallings (1962, 1965); Štan'ko (1970); Edwards (1975); Eilenberg–Wilder (1942); Engelking (1978); Hurewicz–Wallman (1941); Quinn (1979); Hirsch (1961); Freedman–Quinn (1990) §§7.4 and 9.12.

Automatic checks set aside as false positives:

- "So far" at README line 605 is mathematical ("the argument so far applies to it"), not process narrative.
- The project's never-cite list names HomotopySpheres. HomotopySpheres is a roadmap on main, earlier in the merge order, that owns `Θ_n`, the smooth h-cobordism theorem, the stable stems and the `E₈` plumbing. Citing it is what the rule "cite, do not restate" requires here, and this README states nothing HomotopySpheres plans. The question is put to the human reviewers below.

## Source issues

- none

## For the human reviewers

- **Never-cite list against main.** The project's never-cite list contains HomotopySpheres, a core roadmap on main that appears early in the merge order. This roadmap cites it about 36 times (Layers 3, 4, 6, 7) for material it does not restate. A human decides whether the list applies to this pull request or the citations must go.
- **Who owns the shared objects.** FourManifolds on main states local contractibility (its §3.4) and `BTOP → BG` / `G/TOP` (its §3.6), and addresses its other topological inputs to GeometricTopology as gaps. A human decides which roadmap owns these objects, and so whether this roadmap cites FourManifolds or FourManifolds is revised to cite it (R02).
- **Not tested against KS.** KS, the source with the largest share of locators, could not be read. The wording and arrangement checks against it rest on FNOP's quotations only.
