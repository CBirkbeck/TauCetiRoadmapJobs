# Review of ClassicalGroups (pull request #6701 at 6e8ac8e)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 123 changed lines since `2eed295`. Checked: the new §§6.6a–6.6b clause by clause (by hand for `n = 2`, by exact computation for `k = n = 3`) with their source locators, the renamed Tau Ceti names in §4.2 and the contracts, the README at the merge base as the record, ownership against the pinned libraries, `main` and the open pull requests, the dependency check, the elaboration and the pull request's text. Every statement and Check is true, but two findings block: the pinned Tau Ceti already proves every clause of §§6.6a–6.6b, which the README sets as targets; and two roadmaps on `main` already state these results, one of them claiming ownership, while this part of #3027 leaves out the lines that make them cite ClassicalGroups. There are three small corrections (one on the description, two on untouched text) and one format note; for the human reviewers, two cited texts could not be read and the source manifest lacks five works.

## R01 (P2) — The pinned Tau Ceti already proves every clause of §§6.6a and 6.6b, yet the README sets them as targets ("Prove …") and claims to own them.

An implementer is asked to prove theorems the library already has. The README's record (its contracts, and the scope at line 1808, "native identities are consumed, not repeated") does not name them. Instead, the scope sentence (line 1794) claims them for ClassicalGroups. At the pin (Tau Ceti `f98bd9c`, the same at the merge base), under `TauCeti/Algebra/Lie/GeneralLinear/QuantumMinor/`, these declarations prove the following.

- §6.6a is `Matrix.quantumMinor_mulLeft_X_mul_transpose_pderiv_eq_mulLeft_det_comp_columnDet` (`Capelli.lean`): over every commutative ring, it identifies the quantum minor at parameter `n − 1` of the polarisation matrix `Σ_s X(a,s)∂(b,s)` with multiplication by `det X` composed with the column determinant of `(∂(j,s))`. The abstract form is `Matrix.quantumMinor_mul_transpose_eq_columnDet_mul_columnDet`.
- §6.6b(a) is `Matrix.quantumMinor_comp_perm_left` (`Basic.lean`), `Matrix.quantumMinor_comp_perm_right` (`Alternating.lean`) and `Matrix.quantumMinor_eq_columnDet_row` (`Row.lean`). The row form needs unique division by positive integers, which every ℂ-algebra has.
- §6.6b(b) is `Matrix.commute_quantumMinor_self` (`Centrality.lean`, with `a = id`) and `Matrix.quantumMinor_smul_of_highestWeight` (`HighestWeight.lean`, eigenvalue `∏_j (u − j + ν_j)` from `j = 0`).
- §6.6b(c) is `Matrix.quantumMinor_comatrix` (`Comatrix.lean`, last factor at `u − n` for size `n + 1`).
- The map out of `𝔤𝔩_n` that §6.6b describes is `Matrix.HasMatrixUnitLieRelations.toLieHom` (`MatrixUnitLieHom.lean`).

The conventions agree with the README's: column `j` (from 0) uses `u − j`, and `Matrix.columnDet` multiplies columns left to right. The pinned statements are more general than §6.6b, since `A` may be any algebra over a commutative ring.

The smallest repair is the one this pull request already uses for CharacterSumsOverFiniteFields §3.1a. Either keep §§6.6a–6.6b as statements that name these declarations and are not targets, or delete them and cite the declarations under *From Tau Ceti*. In either case, list the declarations under *From Tau Ceti* and replace the ownership clause of line 1794. The description's line for ClassicalGroups would then say so.

## R02 (P2) — After this pull request merges, the Capelli identity and the quantum-minor identities have two owners on `main`.

A roadmap and its consumers would state the same theorem, and two scope sections would claim the same objects. The scope sentence here (line 1794) gives ClassicalGroups "the Capelli identity and the quantum minors of `u + E` (§§6.6a–6.6b)". On `main`, the README of TensorInductionAndFiniteGroupInputs claims "the identities of the quantum minors of `u + E` … (9.1)" in its scope (line 382). Its §9.1 (a), (c), (d) (lines 244–254) are §6.6b (a), (b), (c) term for term. IntegralWeylModulesOfGeneralLinearGroups §3.1 sets "*The Capelli identity.* Prove:" (line 292) with the same statement as §6.6a: the shifts `K − 1 − k` counted from 0 equal `k − c` counted from 1, and its route is nearly word for word the route of §6.6a. Both roadmaps consume ClassicalGroups §6.6, so ClassicalGroups cannot cite them back. At its head, #3027 adds *Corollary of: ClassicalGroups §6.6a / §6.6b* lines to those two sections. This part carries only the ClassicalGroups half, and the description's sentence that "the rest of #3027 keeps the sections it adds to the RiemannHypothesisForDirichletLFunctions roadmaps" leaves both folders as they are on `main`.

There are three possible repairs. If R01 is repaired so that ClassicalGroups records the Tau Ceti theorems rather than owning them, removing the ownership clause from line 1794 settles this as well. Otherwise, either carry into this pull request the lines of #3027 that make those two sections cite §§6.6a–6.6b, or leave §§6.6a–6.6b to the part of #3027 that carries those lines.

## C01 — The description's line for this folder names only the two new sections, but the change also rewrites the Tau Ceti contract.

"ClassicalGroups (2): the Capelli identity and quantum minors" leaves out three changes. §4.2's *Needs:* line (line 818) and the *From Tau Ceti* contract (line 1939) now name `TauCeti.char_weylFDRepOfShape_ofPartition_diagonal_eq_sum_spechtChar` in place of a name the pin lacks. The contract drops the one-row and one-column character identities, which the pin does not have. The file `TensorPower.lean` becomes `TensorPower/Basic.lean` (lines 1912, 1929). A clause would do: "…; it also brings §4.2 and the Tau Ceti contract to the pin (one renamed theorem, two names the pin lacks dropped, one file path)".

## C02 — Untouched text: README §0.4 (lines 172–181) names no pinned declaration, although the pin proves it.

`TauCeti.IsRationalRep.isSemisimpleRepresentation` (`TauCeti/RepresentationTheory/ClassicalGroups/Unitary/Trick.lean`) proves complete reducibility of every rational representation of `GL n ℂ`, by the unitarian trick that the parenthesis of §0.4 calls "not the chosen route". With Mathlib's `Representation.isSemisimpleRepresentation_iff_isSemisimpleModule_asModule` it gives `rationalRep_isSemisimple` of `Suggested.lean` (line 51), which therefore restates a proved statement. This carries over from the previous review. A separate pull request could add the declaration to §0.4, reword the parenthesis, and drop or mark the restatement.

## C03 — Untouched text: README §6.6 does not name the pinned theorems behind its centrality and shift clauses.

`Matrix.commute_quantumMinor_self` (`Centrality.lean`, in the same `QuantumMinor` folder), applied to the matrix units of `U(𝔤𝔩_k)`, gives the centrality of `A_k(u)`. `Matrix.quantumMinor_add_diagonal_algebraMap` (`Basic.lean`) gives the determinant-shift formula: the quantum minor of `E + t·1` at `u` is that of `E` at `u + t`. A separate pull request could name them in §6.6.

## N01 — The changed contract lines write library line numbers after the file names (`SchurWeyl.lean:167`, `TensorPower/Basic.lean:239`, lines 1929 and 1940); these drift with the next commit, and the declaration's name and file suffice.

## Previous review

- The previous review of this folder (of #6060 at `abb8baf`) had no finding.
- Its C07 (untouched text: names and a file the pin lacks) is repaired at this head. Line 818 now reads `TauCeti.char_weylFDRepOfShape_ofPartition_diagonal_eq_sum_spechtChar`, which exists at the pin. The two one-row and one-column names are gone, and both paths read `TensorPower/Basic.lean`.
- Its C06 (untouched §0.4) stands as C02 above.
- Its other remarks concern §3.6 and §§4.4–4.8 of #6060, which are not on this head.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §6.6a Capelli identity | k=1; k=2 on `det g`; k=3 on `det g`, `(det g)²`, `g₁₁²·det₂`, three random polynomials | k=1: `g₁₁∂₁₁ = E₁₁ = A₁(0)`; k=3: `det(∂)det g = 6`; all six equal; unshifted differs on five | holds; pinned verbatim | R01, R02 |
| §6.6a polarisation relations | general `a,b,c,d` | `Σ_{s,t}[g_as∂_bs, g_ct∂_dt] = δ_bc E_ad − δ_ad E_cb` | holds | none |
| §6.6a against css2009 Cor. 1.3 | `A = g`, `B = ∂`, `m=n=r=k`, `h=1` | `[g_ij,∂_kl] = −δ_ikδ_jl`; `(ABᵀ)_ab = Σ_s g_as∂_bs`; `Q_col = diag(k−1,…,0)` | source supports it in every ring | none |
| §6.6a Check `k=2` | `f = det g` | `det(∂)f = 1+1 = 2`; `E₂₂f = f`, `E₁₂f = −g₁₁g₁₂+g₁₂g₁₁ = 0`; shifted `2f`, unshifted `f` | true, separates the shift | none |
| §6.6b `qdet(u)` is the image of `A_n(u)` | n=2, 3 | column c shift `u−c+1` equals §6.6's; mno1996 Remark 2.11 same determinant | holds | R01 |
| §6.6b (a) antisymmetry | n=3, `u ∈ {0,1,5/2,−3}`, rows `(1,0,2)`, columns `(2,1,0)` transposed; repeated columns `(1,1)`, `(0,2,0)` | `M(swapped) = −M` on four polynomials; repeated-column minors `0` | holds | R01 |
| §6.6b (a) row form | n=2 by hand; n=3 sizes 2, 3 | n=2: difference `(E₁₁−E₂₂) − [E₁₂,E₂₁] = 0`; n=3: column form = row form on all tests | holds | R01 |
| §6.6b (b) centrality | n=2 by hand; n=3 all nine `E_cd`, four `u` | n=2: both commutators `E₁₂E₂₂ − E₁₂E₁₁ − 2E₁₂`; n=3: `E_cd·qdet = qdet·E_cd` | holds | R01, R02 |
| §6.6b (b) highest-weight value | `v = g₁₁²·det₂`, `θ = (3,1,0)` | `qdet(u)v = (u+3)·u·(u−2)·v` at four `u` | holds | R01 |
| §6.6b (c) comatrix | n=2 `(1,1)`, `(1,2)` by hand; n=3 all nine `(i,l)`, four `u` | n=2: difference `0`, `[E₂₂,E₁₂]+E₁₂ = 0`; n=3: `δ_il·qdet(u)` | holds | R01, R02 |
| §6.6b exchange relation of the route | general `u, w` | right side `= (u−w)(δ_bc E_ad − δ_ad E_cb) = (u−w)[E_ab,E_cd]` | holds | none |
| §6.6b (c) route | expansion along last column | `σ(n)=j` gives `(−1)^{n−j}`; columns `(…î…,i)` give `(−1)^{n−i}`; product `(−1)^{i+j}` | sound | none |
| §6.6b Check against §6.6 (sampled) | `λ = (2,1)` | `(u+2)(u−1+1) = u(u+2)`; §6.6 Check: `A₂(u) = u²+2u`, generators act by 2, 0 | consistent | C03 |
| §6.6 locator (sampled) | molev2002 (2.21)–(2.22), Thm 2.3 | (2.21) column-ordered `C(u)`; (2.22) `∏(u+l_i)`, `l_i = λ_i−i+1`; printed pp. 16, 9 | supports §6.6 | none |
| §4.2 *Needs:* renamed theorem | pinned `SchurWeyl.lean`; d=0, d=1 | d=0: `(0!)⁻¹·1 = 1`, the unit; d=1: `p₁ = Σx_i`, the standard trace | exists, states the Frobenius sum | C01 |
| Scope line 1794 vs main | TensorInduction scope 382, §9.1; IntegralWeylModules §3.1 | same clauses, same shifts; both on main, both consume §6.6 | two owners | R02 |
| C02: §0.4 and `rationalRep_isSemisimple` | pinned `Unitary/Trick.lean`, Mathlib `Semisimple.lean` | pinned theorem for every ℂ-module; iff with `IsSemisimpleModule k[G] ρ.asModule` | restatement of a proved theorem | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2 (changed *Needs:*) | SchurWeyl Layer 7 | yes (main and this head; Layer 7 unchanged) | yes: §7.3 `finiteFrobeniusCharacteristic` and the finite-alphabet Frobenius formulas | none |

- Source locators checked against the text: 12 in total. molev2002 (2.21) line 676, (2.22) line 682, both on printed p. 16; Theorem 2.3 line 377, printed p. 9. molev2003 (arXiv math/0211288v1): Prop. 2.2 line 200, §2.6 lines 349–409, Def. 2.26 line 634, Prop. 2.27 lines 638–642, (4.1) lines 1384–1394. mno1996 (arXiv hep-th/9409025v2): 1.16 lines 980–983, Thm 2.10 line 1409, Remark 2.11 lines 1488–1511. css2009 (arXiv 0809.3516v2): Cor. 1.3, (1.19c), (1.20a), lines 182–220; col-det (1.4), lines 71–75.
- Library declarations opened at the pins, 20. Tau Ceti: the ten `QuantumMinor` declarations of R01 and C03, `Matrix.columnDet` and `Matrix.HasMatrixUnitLieRelations`, `TauCeti.char_weylFDRepOfShape_ofPartition_diagonal_eq_sum_spechtChar`, `TauCeti.commute_permTensorAction_tensorPowerRep`, `TauCeti.char_tensorPowerRep`, `TauCeti.IsRationalRep.isSemisimpleRepresentation`. Mathlib: `MvPolynomial.pderiv`, `Matrix.det`, `UniversalEnvelopingAlgebra.lift`, `Representation.isSemisimpleRepresentation_iff_isSemisimpleModule_asModule`.
- Record: the README at `2eed295` has 10 layers; none is removed or retitled, and no item is removed. The two names deleted from *From Tau Ceti* are absent at the pin and were contract lines, not items. `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 1 (the table above), plus the two `main` roadmaps of R02 and #3027's head for both.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`. Changes outside the folder lie in folders named as the pull request's own. The folder is byte-identical to #3027's version, as the description says.
- Elaboration of `Suggested.lean`: exit 0, 11 warnings `declaration uses sorry`, nothing else. No declaration was added or changed, so the one-tactic probe and the binder comparison had nothing new to test.
- Automatic checks: all passed.
- Computation: exact rational arithmetic with the polarisation operators on polynomials in a 3 × 3 matrix of variables, `u ∈ {0, 1, 5/2, −3}`, with the unshifted determinant as a negative control.

Overlap check: read SchurWeyl, LieHighestWeight and TensorProductCombinatorics (the closest lists); nothing is shared with the change. By object, read TensorInductionAndFiniteGroupInputs, IntegralWeylModulesOfGeneralLinearGroups and BesselPoincareSeriesAndGramBounds on main, and RieszDistributionsAndFractionalIntegralsOnMatrixCones at the head of its open pull request. The Capelli identity and the quantum-minor identities are proved in the pinned Tau Ceti, which should own them (R01). TensorInductionAndFiniteGroupInputs §9.1 claims them, and IntegralWeylModulesOfGeneralLinearGroups §3.1 states the Capelli identity (R02). BesselPoincareSeriesAndGramBounds consumes §9.1, and RieszDistributions cites the Tau Ceti file.

Source independence: changed passages only. Ten passages (the statement, route and Checks of §6.6a; the definition, clauses, attribution, route and Checks of §6.6b; the Dependencies and scope sentences) were compared with 4 sources (molev2003, mno1996, css2009, molev2002); none is shared beyond formulas and standard names. molev2003 has the largest share of the changed passages' locators, 5 of 11. No layer was added, removed or reordered, so contents were not compared.

Research link: §§6.6a–6.6b are the Capelli identity (Capelli 1887; Howe–Umeda 1991; Caracciolo–Sokal–Sportiello 2009) and the images in `U(𝔤𝔩_n)` of the Yangian quantum minors (Molev–Nazarov–Olshanski 1996; Molev 2003). Their coefficients are the Capelli generators acting on Molev's Gelfand–Tsetlin bases (Molev 2002, (2.21)–(2.22)). This rests on the README's References and the four open texts read.

## Not verifiable

- Howe–Umeda 1991, formula (1.12), p. 568, and its polarisation convention: the article is paywalled (Springer) and the sources service found no open copy. The identity itself was checked against css2009 Cor. 1.3 and by computation.
- Capelli 1887 (Math. Ann. 29, 331–338): the sources service found no legal copy. It is cited for the attribution only, with no locator inside it.
- The article number #R103 of Caracciolo–Sokal–Sportiello in Electron. J. Combin. 16: the arXiv text carries a placeholder number.

Automatic checks set aside as false positives: the citation lookup lists ten Layer 6A names (`DiagonalOvergroups.determinantEqual` and nine more) as found nowhere, but the roadmap's own `Suggested.lean` declares each of them in its `DiagonalOvergroups` namespace.

## Source issues

- none

## For the human reviewers

- Not read: Howe–Umeda 1991 (paywalled) and Capelli 1887 (no legal copy found), both cited in §6.6a. The board's source manifest for ClassicalGroups records only molev2002 and milne2022, although §§6.6a–6.6b cite five more works.
