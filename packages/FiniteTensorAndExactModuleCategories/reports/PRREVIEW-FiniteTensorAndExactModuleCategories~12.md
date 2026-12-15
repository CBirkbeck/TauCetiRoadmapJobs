# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at 5f1fd72)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 12 changed lines since `7d9f556`. The one added section, §0.6, was read against [EGNO] §§4.1–4.4 and 4.8, against QuasiHopfAlgebrasAndTwists §1.2 and against the pinned Tau Ceti module it names. Its mathematics (semisimple unit, the component decomposition, `Ext¹(𝟙,𝟙) = 0` in characteristic zero, the `Rep_k(C_p)` Check) is correct, but two sentences must go or be restated: the citation of QuasiHopfAlgebrasAndTwists §1.2 makes two roadmaps on `main` suppliers of each other, and the "native sum-of-units API" is about a different notion and has no comparison with the unit decomposition. Two small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — §0.6 takes QuasiHopfAlgebrasAndTwists §1.2 as a supplier, while that section takes this roadmap's §0.1: the two roadmaps now supply each other

Supply must run one way. On `main`, QuasiHopfAlgebrasAndTwists §1.2 ends "*Needs:* 0.2, 1.1; FiniteTensorAndExactModuleCategories §0.1 for finite algebra models", and its supplier contracts have a subsection "From FiniteTensorAndExactModuleCategories". The README of this roadmap on `main` does not name QuasiHopfAlgebrasAndTwists at all. The new *Needs:* line of §0.6 (line 180) adds "QuasiHopfAlgebrasAndTwists §1.2 for the one-sided-rigidity comparison", so Layer 0 here needs Layer 1 there, which needs Layer 0 here; whichever roadmap is built first waits for the other.

The edge also carries nothing. The sentence it serves (line 178), "Compare the one-sided-rigidity theorem for finite linear ring categories with simple unit with QuasiHopfAlgebrasAndTwists §1.2, which owns that construction", compares the theorem with the section that states it: §0.6 states no second form of it, so an implementer has no target.

Smallest change: delete that sentence and the last clause of the *Needs:* line. The theorem stays where it is owned. (If a pointer is wanted, it belongs in `## Scope and ownership` as a statement of what this roadmap does not own, and the description should then say that the roadmap gains no supplier.)

## R02 (P2) — The "native sum-of-units API" is about direct sums of copies of `𝟙`, not about the summands `𝟙_i` of `𝟙`; there is no comparison to prove

The last sentence of the first paragraph of §0.6 (line 176), "Use the native sum-of-units API and prove its comparison with this decomposition", and the *Needs:* item "Tau Ceti CategoryTheory.Monoidal.SumOfUnits" send an implementer to a module that says nothing about the decomposition `𝟙 = ⊕ 𝟙_i`. At the pin, `TauCeti/CategoryTheory/Monoidal/SumOfUnits.lean` defines `TauCeti.IsSumOfUnits X` as `∃ ι finite, Nonempty (X ≅ ⨁ fun _ : ι ↦ 𝟙_ C)`: `X` is a finite direct sum of copies of the whole unit. Applied to `𝟙` it holds trivially (`TauCeti.isSumOfUnits_tensorUnit`, one copy). Applied to a summand it fails as soon as the unit is not simple: in `Vec_k ⊕ Vec_k` with componentwise tensor product, `𝟙 = (k, k)` and `𝟙_1 = (k, 0)`, while `𝟙^n = (kⁿ, kⁿ)`, so `𝟙_1 ≅ 𝟙^n` for no `n`. The file has no idempotent of `End(𝟙)`, no summand of the unit and no component subcategory.

Smallest change: delete the sentence and the *Needs:* item. If a statement about that predicate is meant, state it with its hypotheses, for example: in the ring category `C_ii` (unit `𝟙_i`), the objects that are sums of units are those isomorphic to `𝟙_i^n`.

## C01 — [EGNO] §4.8 supports nothing in §0.6, and the component statements have exact locators

The Source line (line 184) cites "§§4.3–4.4 and 4.8". §4.8 is on semisimple multitensor categories; its Proposition 4.8.1 is `*V ≅ V*` in the semisimple case, which §0.6 does not state. The one-sided-rigidity theorem is Proposition 4.2.10 (§4.2), already cited by QuasiHopfAlgebrasAndTwists §1.2. The "multitensor block decomposition" is Remark 4.3.4 with Exercises 4.3.3 and 4.3.6 (the products `𝟙_i ⊗ 𝟙_j`, the decomposition, the zero products, duals in `C_ji`), and the nonzero product with matched middle index is Exercise 4.3.11(1); these are stated there for multiring categories (with left duals for 4.3.11), without finiteness. Drop "and 4.8" and name those items. Theorems 4.3.1, 4.3.8(ii) and 4.4.1 are as cited; 4.4.1 is stated for a finite ring category with simple unit, without duals.

## C02 — "characterize indecomposable multitensor blocks" names a theorem without stating it

An implementer cannot tell which characterization is the target (line 176). [EGNO] Definition 4.1.1 only defines indecomposability (not a direct sum of nonzero multitensor categories). A statement that follows from the items of the same section: on the index set of the `𝟙_i`, the relation `C_ij ≠ 0` is an equivalence relation (reflexive since `𝟙_i ∈ C_ii`, symmetric by duality `C_ij ↔ C_ji`, transitive by the nonzero-product statement); `C` is the direct sum of the multitensor categories spanned by its classes; and `C` is indecomposable iff `C_ij ≠ 0` for all `i, j`. Write the statement that is meant.

## N01 — Form of §0.6

The formulas of §0.6 stand outside code spans (`𝟙_i⊗𝟙_j=0`, `C_ij=𝟙_i⊗C⊗𝟙_j`, `Ext¹_C(𝟙,𝟙)=0`, `0→𝟙→E→𝟙→0`, `Rep_k(C_p)`), unlike §§0.1–0.5; the [EGNO] entry of `## References` lists §§4.2 and 4.5–4.6 but not §§4.3–4.4, which §0.6 now cites.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6: unit of a locally finite rigid `k`-linear abelian monoidal category is semisimple, a sum of pairwise nonisomorphic simples | `Vec_k`; `Vec_k ⊕ Vec_k`; `(k×k)`-bimodules; type-`A₂` quiver representations ([EGNO] Example 4.3.12) | `k` simple; `(k,k) = (k,0) ⊕ (0,k)`; two summands `k_{11}, k_{22}`; `(k,k,id)` uniserial of length 2, not semisimple, but that category has no duals | holds; rigidity excludes the non-example; EGNO line 3782 (Theorem 4.3.8) | none |
| §0.6: `𝟙_i ⊗ 𝟙_j = 0` (`i ≠ j`), `𝟙_i ⊗ 𝟙_i ≅ 𝟙_i` | `Vec_k ⊕ Vec_k` | `(k,0) ⊗ (0,k) = (0,0)`; `(k,0) ⊗ (k,0) = (k,0)` | holds; EGNO line 3762 (Exercise 4.3.3) | none |
| §0.6: `C_ij ⊗ C_kl` zero unless `j = k`; nonzero for nonzero objects when `j = k`; duals in `C_ji` | `(k×k)`-bimodules, `C_ij = Vec_k` | `k_{12} ⊗ k_{21} = k_{11} ≠ 0`; `k_{12} ⊗ k_{12} = 0`; `(k_{12})* = k_{21}` | holds; EGNO lines 3765–3772, 3812–3814 | C01 (locators) |
| §0.6: `Ext¹(𝟙,𝟙) = 0` for a finite tensor category in characteristic 0 | `Rep(G)`, `G` finite, char 0; Sweedler's algebra, char 0 | semisimple, 0; a derivation `χ` at `ε` has `2χ(g) = 0` and `χ(x) = −χ(x)`, so `χ = 0` | holds; EGNO line 3830 (Theorem 4.4.1, char 0 assumed at line 3829) | none |
| §0.6 Check: `Rep_k(C_p)`, char `p`, has a nonsplit self-extension of the unit | `E = k²`, `g ↦ [[1,1],[0,1]]` | `g^p = [[1,p],[0,1]] = 1` in char `p`; `g ≠ 1` so not split; `Ext¹ = Hom(C_p, k) = k` | true; agrees with EGNO Remark 4.4.3 | none |
| §0.6: comparison with the "sum-of-units API" | `Vec_k ⊕ Vec_k`, `X = 𝟙_1 = (k,0)` | `IsSumOfUnits X` needs `(k,0) ≅ (kⁿ,kⁿ)`: `n = 0` gives 0, `n ≥ 1` has nonzero second component | no comparison exists | R02 |
| §0.6: "characterize indecomposable multitensor blocks" | `Vec_k ⊕ Vec_k`; `(k×k)`-bimodules | `C_12 = 0`: decomposable; all `C_ij = Vec_k ≠ 0`: indecomposable | statement not written | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.6 | QuasiHopfAlgebrasAndTwists §1.2 | yes, on `main` (unchanged by this pull request) | yes: it owns the one-sided-rigidity theorem ([EGNO] Proposition 4.2.10) | its own *Needs:* cites this roadmap's §0.1: mutual supply (R01) |

- Earlier findings: the previous review of this folder read another pull request (#5442) and raised nothing; nothing to repair.
- Source locators checked against the text: 8 in EGNO (Definitions 4.1.1, 4.2.3; Proposition 4.2.10; Theorems 4.3.1, 4.3.8, 4.4.1; Remarks 4.3.4, 4.4.3; Exercises 4.3.3, 4.3.11; Proposition 4.8.1). The seeded targets 0.1–0.5 and 1.1–3.3 are untouched text, not re-read.
- Library declarations opened at the pin: `TauCeti.IsSumOfUnits`, `TauCeti.isSumOfUnits_tensorUnit` and the 7 other theorems of `TauCeti/CategoryTheory/Monoidal/SumOfUnits.lean`; no Tau Ceti or Mathlib file mentions multitensor categories as a carrier.
- Cross-roadmap citations resolved: 1 (above). Consumer of §0.6: DistinguishedObjectsAndQuasiHopfIntegrals §3.3 (unit blocks of finite multitensor categories), which §0.6 covers.
- Placement: §0.6 follows §0.5 at the end of Layer 0 as a `###` heading with the next free id; no old line changed; no list line added; the README at the merge base and the head have the same 4 layers.
- Duplication: TensorMoritaAndCentres §§1.1–1.2, TensorFibreFunctorsAndReconstruction and PivotalSpherical use simple units and unit summands but none states the semisimplicity of the unit, the component decomposition or the vanishing of `Ext¹(𝟙,𝟙)`.
- Elaboration of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/Suggested.lean` (unchanged by this pull request): four `sorry` warnings (lines 66, 72, 82, 90), nothing else. §§0.1–0.5 carry no signatures, and §0.6 adds none.
- Dependency check output: `depcheck: 31 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line. It does not see the mutual supply of R01, which was found by reading QuasiHopfAlgebrasAndTwists §1.2 and its supplier contracts on `main`. Automatic checks: all passed; one note about form (`import Mathlib`), not raised. No file outside the pull request's seven roadmap folders changes.
- Pull request text: "supplies FiniteTensorAndExactModuleCategories §0.6 … units and unit self-extensions" and "Published IDs are preserved" agree with the head; it does not mention the new supplier, which R01 removes.
- Overlap: the one other open pull request changing this folder merges cleanly with this head; no cited id dropped, none dropped here.

Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData, QuasiHopfAlgebrasAndTwists; the one-sided-rigidity theorem is named here and owned by QuasiHopfAlgebrasAndTwists §1.2 (R01); nothing else shared.

Source independence: changed passages only; 5 passages of §0.6 compared with 1 source (EGNO Definition 4.1.1, Theorems 4.3.1, 4.3.8, 4.4.1, Remark 4.3.4), none shared beyond the forced list of hypotheses of a multitensor category; largest share EGNO, 22 of 28 bracketed citations; contents not compared (no layer added, removed or reordered).

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

## Not verifiable

- None.

## Source issues

- none

## For the human reviewers

- none
