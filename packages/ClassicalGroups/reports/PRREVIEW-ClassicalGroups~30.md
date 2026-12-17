# Review of ClassicalGroups (pull request #6701 at 11b3c3e)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 146 changed lines since `ecfde0d`. Both findings of the previous review are repaired: §§6.6a–6.6b now record the Capelli identity and the quantum-minor identities as theorems the pinned Tau Ceti proves, with the declarations named, and the scope no longer claims them. Checked: every clause of §§6.6a–6.6b against the pinned declarations and by exact computation (`n = 2` by hand, `k = n = 3` by machine), their source locators, the changed §4.2 and contract lines, the README at the merge base, the dependency check, the elaboration and the description. No finding; four small corrections (two on the description, two on untouched text) and one format note, none blocking. Two cited texts could not be read (for the human reviewers).

## C01 — The description still describes this folder as it was before the repair: it calls the file byte-identical to #3027's, and its line for the folder does not say that the two sections are not targets.

A reader of the description expects two new targets and a file equal to #3027's. Neither holds at this head. "Apart from the READMEs named next, each is byte-identical to its version there" names five READMEs and not this one, but this README differs from #3027's version (at `5181fd7`) in 71 lines: there §§6.6a–6.6b say "Prove", carry routes, and the scope lists them as owned. "ClassicalGroups (2): the Capelli identity and quantum minors." says nothing of this, and leaves out that §4.2 and the *From Tau Ceti* contract were brought to the pin (one renamed theorem, two names the pin lacks dropped, one file path).

Text that would be right, on the model of the CharacterSumsOverFiniteFields line: "ClassicalGroups (2): the Capelli identity and the quantum minors of `u + E` (6.6a, 6.6b). Tau Ceti already proves both, so the sections name those theorems and are not targets; §4.2 and the Tau Ceti contract are also brought to the pin." And, among the READMEs that differ: "ClassicalGroups' README differs as well: §§6.6a–6.6b cite Tau Ceti's theorems instead of setting them as targets, and Scope and ownership no longer lists them as owned."

## C02 — #3027 adds §§6.6a and 6.6b under the same ids with other text, so the second of the two to merge must take the first's text.

#3027's version of these two sections sets them as targets and claims them in the scope; this one records them as proved. Both change the same lines against `main`, so merging `main` into #3027 after this part conflicts there, and resolving it towards #3027's text would bring back the two findings the repair removed. The description's sentence that #3027 "no longer carries these files" once `main` is merged there holds only if that merge keeps this version; a clause saying so (as the description already does for ReductiveGroups §7a.6) would settle it.

## C03 — Untouched text: README §0.4 (lines 172–181) names no pinned declaration, although the pin proves it.

`TauCeti.IsRationalRep.isSemisimpleRepresentation` (`TauCeti/RepresentationTheory/ClassicalGroups/Unitary/Trick.lean`) proves complete reducibility of every rational representation of `GL n ℂ`, by the unitarian trick that §0.4's parenthesis (line 179) sets aside as a route. `rationalRep_isSemisimple` of `Suggested.lean` (line 51) therefore restates a proved statement. Carried over from the previous review; a separate pull request could name the declaration in §0.4 and drop or mark the restatement.

## C04 — Untouched text: README §6.6 still asks for the centrality of `A_k(u)` and the determinant-shift formula without naming the pinned theorems that give them.

§6.6b now says that Tau Ceti proves the centrality of `qdet(u)` for every family with the matrix-unit relations and that `U(gl_n)` is the universal case; §6.6 (line 1072) still reads "prove centrality in U(gl_k) … and the determinant-shift formula" with no declaration. `Matrix.commute_quantumMinor_self` (`TauCeti/Algebra/Lie/GeneralLinear/QuantumMinor/Centrality.lean`) and `Matrix.quantumMinor_add_diagonal_algebraMap` (`Basic.lean` of the same folder: the minor of `E + t·1` at `u` is that of `E` at `u + t`) are the two. A separate pull request could add an *In Tau Ceti:* line for these two clauses of §6.6; generation of the centre, block compatibility and the action on the Gelfand–Tsetlin basis stay targets.

## N01 — Untouched text: the *From Mathlib* and *From Tau Ceti* contracts keep line numbers after file names on 31 lines (for example `Weight/Decomposition.lean:233`, `ExteriorPower.lean:138`); the two lines the change touched dropped theirs, and the rest drift with the next library commit in the same way.

## Previous review

- R01 (the pinned Tau Ceti proves §§6.6a–6.6b, which the README set as targets): repaired. §6.6a now reads "Tau Ceti proves the identity, so it is not a target here", §6.6b "Tau Ceti proves (a)–(c), so they are not targets here"; both carry an *In Tau Ceti:* line, the routes are gone, and the *From Tau Ceti* contract lists the eleven declarations with their files. Each name was opened at the pin and states its clause (table below).
- R02 (two owners on `main`): repaired by the first of the three routes offered. The scope now reads "The Capelli identity and the identities of the quantum minors of `u + E` are native in Tau Ceti and are consumed … and are not targets here", so ClassicalGroups claims nothing that TensorInductionAndFiniteGroupInputs §9.1 or IntegralWeylModulesOfGeneralLinearGroups §3.1 claims.
- C01 (description): not repaired; C01 above, extended.
- C02, C03 (untouched text): stand as C03 and C04 above.
- N01 (line numbers on the changed contract lines): repaired on those two lines; N01 above is the untouched remainder.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §6.6a Capelli identity | k=2 on `det g` by hand; k=3 on `det g`, `(det g)²`, `g₁₁²·det₂`, two random polynomials | k=3: `det(∂)det g = 6`; `det(g)det(∂)f` equals shifted column determinant on all five; at `u=0` instead of `u=2` four of five differ | holds | none |
| §6.6a vs `Matrix.quantumMinor_mulLeft_X_mul_transpose_pderiv_eq_mulLeft_det_comp_columnDet` | pinned `Capelli.lean` | `(X·Dᵀ)_ab = Σ_s X(a,s)∂(b,s)`; parameter `n−1`; column `j` (from 0) shift `n−1−j = k−c` | same statement, any commutative ring | none |
| §6.6a "in that generality" | `Matrix.quantumMinor_mul_transpose_eq_columnDet_mul_columnDet` | hypotheses: `X` entries commute, `D` entries commute, `D_bt X_as = X_as D_bt + δ_ab δ_st`; conclusion `X.columnDet * D.columnDet` | README's three relations exactly | none |
| §6.6a Check `k=2` | `f = det g` | `E₂₂f = f`, `E₁₂f = −g₁₁g₁₂+g₁₂g₁₁ = 0`, `(E₁₁+1)f = 2f`; shifted `2f`, unshifted `f` | true; separates the shift | none |
| §6.6a vs css2009 Cor. 1.3 | `A=g`, `B=∂`, `m=n=r=k`, `h=1` | `[g,∂] = −δδ`; (1.19c) `col-det[(ABᵀ)+Q_col]`, `Q_col = diag(k−1,…,0)` | source supports it | none |
| §6.6b (a) row/column antisymmetry | n=3, `u ∈ {0,1,5/2,−3}`; rows `(1,0,2)`, columns `(0,2,1)`; repeated columns `(1,1)`, `(0,2,0)` | swapped `= −M`; repeated-column minors `= 0` | holds; `quantumMinor_comp_perm_left/right` state `sign e •` | none |
| §6.6b (a) row form | n=2 by hand; n=3 sizes 2 and 3 | n=2: `(u−1+E₁₁)(u+E₂₂) − (u+E₁₁)(u−1+E₂₂) = E₁₁−E₂₂ = [E₁₂,E₂₁]`; n=3 equal | holds; pinned row `i` (from 0) shift `u−(t−1)+i` | none |
| §6.6b (a) "additively torsion-free" | `HasUniqueDiv` in pinned Mathlib | class: `n • ·` injective for `n ≠ 0`; equivalent to no additive torsion for commutative addition | wording accurate; every ℂ-algebra qualifies | none |
| §6.6b (b) centrality | n=2 against `E₁₂` by hand; n=3 all nine `E_cd`, four `u`, three polynomials | n=2: both commutators `E₁₂E₂₂ − E₁₂E₁₁ − 2E₁₂`; n=3: `E_cd∘qdet = qdet∘E_cd` | holds; pinned for `a = id` | none |
| §6.6b (b) highest-weight value | `v = g₁₁²·det₂`, `θ=(3,1,0)`; `λ=(2,1)` | `qdet(u)v = (u+3)·u·(u−2)·v` at four `u`; `(u+2)(u−1+1) = u(u+2)` as §6.6's Check | holds; pinned `∏_j (u − j + ν_j)` | none |
| §6.6b (c) comatrix | n=2 `(1,1)`, `(1,2)` by hand; n=3 all nine `(i,l)`, four `u` | n=2: `(u+E₂₂)(u−1+E₁₁)−E₁₂E₂₁−qdet = 0`; `[E₂₂,E₁₂]+E₁₂ = 0`; n=3: `δ_il·qdet` | holds; pinned last factor `u − n` for size `n+1` | none |
| §6.6b Lie map out of `gl_n` | `Matrix.HasMatrixUnitLieRelations.toLieHom` | type `Matrix ι ι K →ₗ⁅K⁆ A`; sends `single i j 1` to `E i j` | as README says | none |
| Contract: `Matrix.quantumMinor` | pinned `Basic.lean` | column determinant of `E(a_i,b_j) + δ(u − j)`, `j` from 0; `columnDet` multiplies in increasing column order | contract sentence accurate | none |
| §4.2 *Needs:* renamed theorem | pinned `WeylModule/SchurWeyl.lean` | `(d!)⁻¹ · eval x (Σ_σ spechtChar μ σ • psumPart σ.partition)`; old name and the two dropped names: 0 hits at pin | exists, states the Frobenius sum | C01 |
| §6.6 locator (sampled) | molev2002 (2.21), (2.22) | (2.21) column-ordered `C(u)`; (2.22) `(u+l₁)⋯(u+l_n)`, `l_i = λ_i − i + 1` | supports §6.6 and §6.6b's Check | C04 |
| Scope sentence vs `main` | TensorInductionAndFiniteGroupInputs scope and §9.1; IntegralWeylModulesOfGeneralLinearGroups §3.1 | both cite ClassicalGroups §6.6 only; this head claims no ownership of the identities | no second owner created here | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2 (changed *Needs:*) | SchurWeyl Layer 7 | yes (`main`; §7.3 finite Frobenius formulas) | yes | unchanged citation |

- Source locators checked against the text, 11: molev2003 (arXiv math/0211288v1) Prop. 2.2 line 200, §2.6 lines 349–409 (two forms lines 401–407, skew-symmetry 408), Def. 2.26 line 634, Prop. 2.27 line 638, (4.1) line 1393; mno1996 (arXiv hep-th/9409025v2) 1.16 line 980, Thm 2.10 line 1409, Remark 2.11 line 1488; css2009 (arXiv 0809.3516v2) Cor. 1.3 line 182, (1.19c) line 211, (1.20a) line 219; molev2002 (2.21) line 676, (2.22) line 682.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`), 17: the eleven of the new contract paragraph, `Matrix.columnDet`, `Matrix.quantumMinor_add_diagonal_algebraMap`, the renamed character theorem, `TauCeti.commute_permTensorAction_tensorPowerRep` and `TauCeti.char_tensorPowerRep` (both in `TensorPower/Basic.lean`), `TauCeti.IsRationalRep.isSemisimpleRepresentation`; Mathlib `HasUniqueDiv`, `UniversalEnvelopingAlgebra.lift`.
- Record: the README at `ecfde0d` has 10 layers; none removed or retitled, no item removed. The 13 deleted lines are contract lines whose names or paths the pin lacks. `Suggested.lean` is unchanged, so the one-tactic probe and the binder comparison had nothing new to test; §§6.6a–6.6b are not targets and add no headline.
- Cross-roadmap citations resolved: 1 (table above), plus the two `main` roadmaps of the former R02 and #3027's version of this folder at `5181fd7` (71 lines differ).
- Dependency check: `depcheck: 39 roadmaps, 128 edges, 0 problem(s)`. Changes outside the folder lie only in folders named as the pull request's own.
- Elaboration of `Suggested.lean`: exit 0, 11 warnings `declaration uses sorry`, nothing else.
- Automatic checks: all passed.
- Computation: exact rational arithmetic with the polarisation operators on polynomials in a 3 × 3 matrix of variables.

Overlap check: read SchurWeyl, LieHighestWeight, TensorProductCombinatorics; nothing shared with the change. By object, TensorInductionAndFiniteGroupInputs and IntegralWeylModulesOfGeneralLinearGroups on `main` state the quantum-minor identities and the Capelli identity; the pinned Tau Ceti proves them and this roadmap now only records them.

Source independence: changed passages only; 8 passages (statement and Checks of §6.6a; definition, clauses, attribution and Checks of §6.6b; the Dependencies and scope sentences) compared with 4 sources (molev2003, mno1996, css2009, molev2002), none shared beyond formulas and standard names; largest share of the changed passages' locators molev2003, 5 of 11; no layer added, removed or reordered, contents not compared.

Research link: §§6.6a–6.6b record the Capelli identity (Capelli 1887; Howe–Umeda 1991; Caracciolo–Sokal–Sportiello 2009) and the images in `U(gl_n)` of the Yangian quantum minors (Molev–Nazarov–Olshanski 1996; Molev 2003), whose coefficients are the Capelli generators acting on Molev's Gelfand–Tsetlin bases (Molev 2002); README References and the four texts read.

Scope: mainstream mathematics — the change adds no target: two sections recording theorems of Math. Ann. 29 (1887) and 290 (1991), Electron. J. Combin. 16 (2009, read in the arXiv copy's running head), Russian Math. Surveys 51 (1996) and Handbook of Algebra 3, Elsevier (2003), the last four venues as the README gives them; no cited author is the pull request's author.

## Not verifiable

- Howe–Umeda 1991, formula (1.12), p. 568, and its polarisation convention: the sources service resolves the DOI only to a paywalled Springer page. The identity was checked against css2009 Cor. 1.3 and by computation.
- Capelli 1887 (Math. Ann. 29, 331–338): paywalled likewise; cited for the attribution only.
- The article number #R103 of Caracciolo–Sokal–Sportiello: the arXiv copy prints a placeholder number.

Automatic checks set aside as false positives: the citation lookup lists ten Layer 6A names (`DiagonalOvergroups.determinantEqual` and nine more) as found nowhere, but the roadmap's own `Suggested.lean` declares each in its `DiagonalOvergroups` namespace.

## Source issues

- none

## For the human reviewers

- Not read: Howe–Umeda 1991 (paywalled) and Capelli 1887 (paywalled), both cited in §6.6a for a theorem the pinned Tau Ceti proves. The board's source manifest for ClassicalGroups records only molev2002 and milne2022; §§6.6a–6.6b cite five more works.
