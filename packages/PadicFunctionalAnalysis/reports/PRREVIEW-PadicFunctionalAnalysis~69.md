# Review of PadicFunctionalAnalysis (pull request #8480 at 478bf9d)
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `872a870`, and of the pull request's title and description against this head. The two repairs are correct: the sentence of §1.5 on `c ≡ 1` now names the affine subspace `T + W`, and I recomputed it on an instance; the new entry of the downstream consumers agrees with ActivationOfProjectedProductsPartIII §1.3(a). The description holds at this head. Accepted, with two small corrections and no format note, none blocking; nothing is left for a human to decide.

## C01 — Three open pull requests each add a §1.5 to Layer 1: the second to merge renumbers its addition and its citations

Pull request #7833 (ArithmeticTensorProductFormulaPartIII) adds `### 1.5 Descent of max-norm distances`, this pull request `### 1.5 Distances for weighted max-norms`, and #9179 (ResolutionInPositiveCharacteristicPartIV) `### 1.5 Shear form of orthogonalisation`, all after §1.4 and before the layer's Examples; the heads conflict pairwise in this README. The description gives the order #7833 → this pull request → #9179 and says what follows for this one: its section becomes §1.6, and the six citations of "PadicFunctionalAnalysis §1.5" in ActivationOfProjectedProductsPartIII (README lines 137, 142, 202, 614, 625 and the supplier contract from line 690) and the "§1.5" of the new consumers entry (line 1670) follow it at the rebase. Left at §1.5 they would cite the descent section, which states no attainment in `K^ι`. Nothing is to be changed at this head.

## C02 — Untouched text: some "In the pinned library" names of §§0.2, 1.3 and 4.5 of the README do not match the pin

For a separate pull request; this change does not affect these lines.

- §0.2 (line 243, and the supplier contracts): `TauCeti.unitBallIdeal_le_jacobson_bot` is `TauCeti.unitBallIdeal_le_jacobson` at the pin (`TauCeti/Analysis/Normed/Ring/UnitBall.lean`).
- §4.5 (line 980): `Padic.norm_exp_sub_one`, `Padic.log_exp`, `Padic.exp_log` and `Padic.log_mul` are not declared at the pin. The pinned statements are `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt` and `TauCeti.log_mul_of_norm_sub_one_lt` (`TauCeti/NumberTheory/Padics/Exp/Disc.lean`).
- §1.3: the target is proved at the pin as `TauCeti.exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow` (`TauCeti/Analysis/Normed/Module/Bases/Orthogonal.lean`); the item keeps its statement and would name the declaration.

## Previous findings

The previous report had no finding (P1 or P2); its five small corrections are accounted for here.

- C01 — not repaired (nothing to repair before the rebase): "### 1.5 Distances for weighted max-norms" still shares its id with #7833's section; the description states the renumbering. Written again as C01, with #9179.
- C02 — repaired, in the description: "when the two sections meet, the one that merges second also gains a sentence saying so, citing the other by its id."
- C03 — repaired: "For `c ≡ 1` and the affine subspace `T + W`, with `T` a `K`-rational vector and `W` the span of `K`-rational vectors, the statement over `F` says that the max-norm distance from `T` to `W` does not drop".
- C04 — repaired: "ActivationOfProjectedProductsPartIII §1.3 consumes the distance attainment of §1.5 over `K` in its pivot steps, for a vector of greatest depth among those leading at a given index."
- C05 — not repaired (untouched text, for a separate pull request): `TauCeti.unitBallIdeal_le_jacobson_bot` at line 243 and the four `Padic.*` names at line 980 stand. Written again as C02.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §1.5, sentence on `c ≡ 1` (changed) | ℚ ⊂ ℚ₃, `T=(1,0)`, `W=span(3,1)`, points `(1−3a, −a)` | `a ∈ ℚ`: `a=0` gives 1; `a=1/3` gives `(0,−1/3)`, norm 3 | `a ∈ ℚ₃`: `\|a\|≤1` gives `\|1−3a\|=1`, norm 1; `\|a\|≥3` gives norm `≥ \|a\| ≥ 3` | distance 1 over both fields, attained at the ℚ-point `T`; sentence true | none |
| Same sentence, `F`-points of `T + W` | `W = span(U_i)`, `U_i ∈ K^ι` | `F`-points of `T+W` are `T − Σ a_iU_i`, `a ∈ F^m` | "coefficients of the spanning vectors range over `F`" names exactly these | the sentence describes the statement over `F` | none |
| Same sentence, a linear subspace (the earlier wording) | `W` itself | infimum 0 at the origin | on `T+W` above: 1 | the translate is what the head now names | none |
| Consumers entry (added) against ActivationOfProjectedProductsPartIII §1.3(a) | weights `c_j = exp(−p_j)`, vectors leading at `i` | the consumer: affine subspace containing column `i` of `B`, not 0; depth `= −log‖x‖_c` | greatest depth = least `‖·‖_c`; §1.5 over `K` gives the point | entry true; "over `K`" is what the consumer uses | none |

The rows for untouched statements stand as in the previous review, of `872a870`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.5 | Mathlib `AbsoluteValue` | yes, `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean` | yes: multiplicativity | no roadmap is cited by §1.5 |
| §1.5 | Mathlib `IsNonarchimedean` | yes, `Mathlib/Algebra/Order/Ring/Basic.lean` | yes: `f (a+b) ≤ f a ⊔ f b` | unchanged since `872a870` |

- Changed passages: 2 (the sentence of §1.5 at lines 459–462; the consumers entry at lines 1669–1671); no statement, section, target, source or `*Needs:*` line is added or changed, and `Suggested.lean` is unchanged.
- The added list line names only the roadmap that uses §1.5 and the section that uses it; it carries no statement, proof, instruction or gap. The consumer's §1.3 heading is "Pivot steps over a nonarchimedean field", and its (a) cites §1.5 as the entry says.
- Pull-request text against this head: the title names the roadmap the pull request adds; the supplier-additions sentence (a new §1.5 and a consumers entry naming §1.3, nothing else in the folder) agrees with the 34 inserted and 0 deleted lines against the merge base; six citations of §1.5 counted in the consumer's README; the stated order in this folder agrees with the three heads read. No sentence is contradicted.
- Other heads read: #7833 at `3e76491` (its §1.5 is the case `c ≡ 1` on `T + span(U_i)` of this section's statement over `F`, as the description says) and #9179 at `e0c99e3` (its §1.5 is about `C`-orthogonal shears over a complete field: a different object).
- Overlap check: read CompactOperators, LocallyAnalyticDistributions, PadicMeasuresIwasawaAlgebras; nothing shared with the changed passages. The three §1.5 additions are all to this roadmap, which owns each object (C01).
- Automatic checks: all passed (one note, the bare `import Mathlib`, never a finding). Dependency check: `depcheck: 152 roadmaps, 787 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9f030c76cf5e`. No fingerprint changes. No file changes outside the pull request's own four folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PadicFunctionalAnalysis/Suggested.lean`: 11 `declaration uses sorry` warnings, nothing else. Library declarations reopened at the pin: 4 (`TauCeti.unitBallIdeal_le_jacobson`, `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow`). The seeded sample does not meet the changed passages, which carry no source locator.
- Filed text: none found.

Source independence: changed passages only; 2 passages compared with 0 sources (neither cites one; the changed sentence was set beside the statement of #7833's §1.5, a section of this same roadmap), none shared; largest share of the README's locators [Col]; the diff adds no layer, so the contents were not compared.

Research link: Amice's theorem and the analytic levels of weights (Layers 4–5) feed overconvergent cohomology and eigenvarieties (Johansson–Newton 2016; Liu–Wan–Xiao 2014) and p-adic L-functions (Rodrigues Jacinto–Williams 2023). §1.5 is the attainment step of the pivot steps in ActivationOfProjectedProductsPartIII §1.3. This line rests on the README's motivation and references.

Scope: mainstream mathematics — Amice, Bull. SMF 92 (1964), and Serre, Publ. IHÉS 12 (1962), read on Numdam; Mahler, J. reine angew. Math. 199 (1958), read on GDZ; for §1.5's complete and spherically complete cases, Chen–Moriwaki, Springer LNM 2258 (2020; publisher listing), Lemma 1.2.29 and Propositions 1.3.13 and 1.3.16; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Sch] and [BGR] are settled as uncertified; the changed passages cite neither.

## Source issues

- none

## For the human reviewers

- none
