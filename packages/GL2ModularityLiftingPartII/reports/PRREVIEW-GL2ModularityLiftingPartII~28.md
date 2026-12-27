# Review of GL2ModularityLiftingPartII (pull request #9641 at 2878e09)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `306eb6b`. The corrected sentence about `HeckeRing.GL2.IsEigenformAwayFromLevel` is true at the pinned Tau Ceti: the predicate gives eigenvalues for every n coprime to N, the zero form satisfies it, newforms are nonzero because a₁ = 1, and `Newform.eq_of_forall_prime_eigenvalue_eq` does live in `StrongMultiplicityOne/Basic.lean`. I checked each of these in Lean at the pin, and also checked the CG18 locators of §§6.3, 6.4 and 7.1, which the sentence refers to. Accepted; one small correction on the new text and two remarks on untouched text (one small correction, one format note), none blocking. Nothing is left for a human to decide.

## C01 — The new sentence says every form compared in §§6.3, 6.4 and 7.1 is a newform, but the torsion case of §6.3 compares mod-p Katz eigenvectors, not newforms

Read literally, the sentence "The forms compared in §§6.3, 6.4 and 7.1 are newforms, whose first q-coefficient 1 makes them nonzero" covers the torsion case of §6.3. That case takes the m-eigenspace in H⁰(X, ω_k(−C)) over the residue field. Its forms are Katz forms with coefficients in k, not complex Γ₁(N) newforms, and §6.3's first Check says a characteristic-zero argument cannot reach it (CG18, final paragraph of §3.8, p. 340). The conclusion of the sentence still holds, because the Tau Ceti predicate is not applied to those forms. Narrowing the subject would make the sentence exact: "The classical forms these declarations compare in §§6.3, 6.4 and 7.1 are newforms, …".

## C02 — Untouched text: README.md, the *Needs:* lines of Layers 0–8 and `## Exact supplier contracts` still carry the 16 supplier gaps that were already on main

Gap tokens appear 70 times in the README, for example `gap:minimal-torsion-bad-hecke` on the *Needs:* line of §6.3 and `gap:rational-minimal-conditions` on that of §7.1. A later pull request could close each one in the usual way: state the statement in its supplier, as a new section at the end of the layer named in the gap's description, and cite that section. A statement special to this roadmap would instead get a section of its own here. This pull request adds no gap.

## N01 — Untouched text: README.md has about 80 locators written as lines of the reviewer's text extraction ("cg18 line 1755", "scholze15 lines 3844 and 3926")

These locators appear in the citations of most sections and in `## References`. A reader holding CG18 cannot resolve them. Each already sits next to the theorem, section and printed page, so they could simply be dropped.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Changed clause: `IsEigenformAwayFromLevel` gives a_n with T_n f = a_n f for n coprime to N | f = 0 at the pin; N = 1; n = 1 | Lean at the pin: zero form satisfies the predicate with arbitrary `a`; the clause only claims existence, true for f = 0 and f ≠ 0 | holds at the pin; unchanged if a `f ≠ 0` conjunct is added | none |
| Changed clause: a newform's first q-coefficient 1 makes it nonzero | f = 0 substituted into `isNorm` | `qExpansion 1 0 = 0` (Mathlib `qExpansion_zero`), so coefficient 1 is 0 ≠ 1; Lean probe closes `f.toCuspForm ≠ 0` from `isNorm` alone | holds | none |
| Changed clause: no step of §§6.3, 6.4, 7.1 depends on the zero form | §7.1 conclusion; §6.3 torsion case; §6.4 CDT rank one | §7.1 / Suggested.lean produce `f : Newform N 1` (nonzero); uniqueness inputs are Newforms; §6.3 torsion eigenvectors lie over k, outside the predicate | holds; subject too broad | C01 |
| Changed locator: `Newform.eq_of_forall_prime_eigenvalue_eq` | path at the pin | `StrongMultiplicityOne/Basic.lean` declares it; `StrongMultiplicityOne.lean` does not exist; `#check`: f g : Newform N k, f.χ = g.χ, equal prime eigenvalues for p ∤ N ⇒ f = g | matches README wording | none |
| Same line, unchanged: `Newform` bundles a nonzero form, χ, good eigenvalues, newness, a₁ = 1 | structure fields at the pin | fields `χ`, `mem_charSpace`, `eigenvalue`, `isEigen`, `ne_zero`, `isNew`, `isNorm` | matches | none |
| §6.3 (C01): torsion rank one | T = k[ε]/ε² (its Check) | dual has 1-dim m-eigenspace vs k-length 2 of T; forms over k, not ℂ; CG18 p. 340 last paragraph: rank one in finite case via q-expansion and Nakayama | locator correct | C01 |
| Headline `minimal_weight_one_modularity` (§7.1) | weight-one parity; Check diag(2,3) | weight 1: χ(−1) = (−1)¹ = −1 = det ρ(c) required by `IsWeightOneResidual`; Frobenius diag(2,3): trace 5, det 6; inverse would give 5/6, 1/6 | consistent | none |
| Headline `minimal_lift_finite_image` | A = k; A = O | A = k: image in GL₂(𝔽₃) of order 48, finite trivially; A = O: CG18 Cor. 1.5 (p. 304) gives weight one, hence finite image | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| From Tau Ceti paragraph (line 1259) | none | — | — | the changed paragraph cites only Tau Ceti declarations, no other roadmap |

- Source locators checked against the text: CG18 Theorem 1.4 (p. 303), Corollary 1.5 (p. 304), final paragraph of §3.8 (p. 340), Theorem 3.30 (pp. 350–354) and §3.9.2 (p. 354), the locators of §§6.3, 6.4 and 7.1 (cg18 lines 288, 305, 1755–1776, 2191, 2339–2342). The seeded sample lies outside the changed and affected passages.
- Library declarations opened at the pin: `HeckeRing.GL2.IsEigenformAwayFromLevel` and `isEigenformAwayFromLevel_def` (`TauCeti/NumberTheory/ModularForms/Eigenform.lean`), `EigenformAwayFromLevel` and `Newform` (`…/Newforms/Newform.lean`), `Newform.eq_of_forall_prime_eigenvalue_eq` (`…/Newforms/StrongMultiplicityOne/Basic.lean`), `Newform.dirichletLift`, Mathlib `qExpansion_zero` (`Mathlib/NumberTheory/ModularForms/QExpansion.lean`), `IsArithFrobAt` (`Mathlib/RingTheory/Frobenius.lean`).
- Lean probe in scratch at the pin: zero form satisfies the predicate; `isNorm` forces nonzeroness; `#check` of the uniqueness theorem. All elaborate.
- Merge base against head: 9 layers, none removed or retitled; one line changed; no heading or Lean declaration changed; no file outside the folder.
- Dependency check: `depcheck: 166 roadmaps, 1008 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 306eb6b1d0aa`. Supplier-gap check: no new gap; 16 inherited (C02).
- Elaboration: `lake env lean` of `Suggested.lean`: two `declaration uses 'sorry'` warnings only (lines 142, 180), no error.
- Overlap check: read SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, CompletedCohomologyAndLocalGlobalCompatibility, GSp4NonregularModularityLifting, GL2ModularityLifting. The changed paragraph's objects are Tau Ceti declarations that no roadmap owns; SerreWeightAndLevelOptimisation also consumes `HeckeRing.GL2.Newform` from Tau Ceti, with no conflict. #6810's head carries this README identical to the merge base, so it does not conflict.
- Downstream use: `minimal_weight_one_modularity`, 7 clauses: residual hypotheses → Suggested.lean `IsWeightOneResidual`; minimality → `IsMinimalLift`; twist → `twist`; coefficient DVR → Mathlib; newform → Tau Ceti `HeckeRing.GL2.Newform`; q-coefficient and nebentypus → Mathlib `qExpansion`, Tau Ceti `Newform.dirichletLift`; Frobenius → Mathlib `IsArithFrobAt`. The change touches only the description of the Tau Ceti carrier.
- Filed text: none found.

Source independence: changed passages only: 1 passage (the paragraph of line 1259) compared with 2 texts (the Tau Ceti module docstrings and CG18 §3.8), none shared beyond declaration names. The largest share is cg18, 72 of 76 parenthesised locators, which is expected for a roadmap of one article's main theorems. Contents were not compared because the change adds, removes and reorders no layer.

Research link: Layers 6–7 are the minimal weight-one R = T and modularity-lifting theorems of Calegari–Geraghty (2018, Theorem 1.4 and Corollary 1.5), and Layers 4–7 are their conditional Bianchi results. The changed line describes the classical newform uniqueness that these theorems use. Source: README Summary and CG18 §§1, 3.8.

Scope: mainstream mathematics — CG18, Inventiones Mathematicae 211 (2018), 297–433, carries the headline targets. Journal and DOI 10.1007/s00222-017-0749-x were read on the cached author copy's first page, whose printed pages start at 297. CG20, Duke Math. J. 169 (2020), was confirmed by DOI 10.1215/00127094-2019-0044. The change is a correction and adds no target.

## Not verifiable

- The description's statement about the library's default branch (that the predicate now requires `f ≠ 0`) was not checked, because only the pinned Tau Ceti was opened. The README sentence is true at the pin whatever that branch says.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
