# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at 0ea6730)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 12 lines of §0.6 and the reference entry changed since `44006b4`. Both findings are repaired: §0.6 no longer takes QuasiHopfAlgebrasAndTwists §1.2 as a supplier, and the comparison with the sum-of-units predicate is gone, replaced by a correct negative Check; the block statement is now written out and is true. Two small corrections and one format note remain, none blocking; nothing is left for a human to decide.

## C01 — "the predicate for sums of copies of the whole unit" is not named, and the sentence states no target

The last sentence of the second paragraph of §0.6 (line 178), "Summands of the unit are not identified with the predicate for sums of copies of the whole unit", refers to a predicate that the README no longer names anywhere, so a reader cannot tell what is being set apart; and, standing among the targets, it asks an implementer for nothing. The Check of the same section already carries the content with a computed instance (`(k,0)` against copies of `(k,k)`). Either name the predicate (Tau Ceti's `TauCeti.IsSumOfUnits`, in `TauCeti/CategoryTheory/Monoidal/SumOfUnits.lean`, which says `X ≅ 𝟙^n`) or drop the sentence and keep the Check.

## C02 — The description names a revision head that is not this head

The description ends "Revision head: 8990049142e8d2e07abf64bc1409a2634e3f4a84". The head is `0ea6730`, and `8990049` is not among its ancestors, so the CI run and the validation the description reports are not of the text under review. Its account of this folder ("It also extends the existing finite-tensor … roadmaps") is still right: the change against `main` is the one new section §0.6 and two section numbers in the [EGNO] reference entry. Give the present head, or drop the line.

## N01 — §0.6 could say that each `C_ii` is a finite tensor category with unit `𝟙_i`

DistinguishedObjectsAndQuasiHopfIntegrals §3.3 uses §0.6 for "each diagonal finite tensor category C_ii". It follows from the items §0.6 states and is [EGNO] Remark 4.3.4(3); one clause would make the citation exact.

## Previous findings

- R01 — repaired: the *Needs:* line of §0.6 (line 182) reads "Mathlib abelian, linear, Simple, biproduct and RigidCategory APIs; §§0.1–0.2 for finite projectives and tensor exactness"; the README no longer names QuasiHopfAlgebrasAndTwists.
- R02 — repaired: the sentence and the *Needs:* item are gone; the Check now reads "In `Vec_k⊕Vec_k`, the unit summand `(k,0)` is not a sum of copies of `(k,k)`", which is true. The residual sentence is C01.
- C01 — repaired: the Source line (line 180) reads "Theorems 4.3.1, 4.3.8 and 4.4.1; Remark 4.3.4 and Exercises 4.3.3, 4.3.6 and 4.3.11(1) for the block statements"; §4.8 is gone.
- C02 — repaired: "Prove `C_ij≠0` is an equivalence relation on unit indices, its classes give the indecomposable multitensor summands, and C is indecomposable iff every `C_ij` is nonzero."
- N01 — repaired: the formulas of §0.6 are in code spans and the [EGNO] entry lists §§4.2–4.6.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6: `C_ij≠0` is an equivalence relation; `C` indecomposable iff all `C_ij≠0` | `Vec_k⊕Vec_k`; `(k×k)`-bimodules; one index | `C_12=C_21=0`: classes {1},{2}, two summands; all four `C_ij=Vec_k`: one class, indecomposable; one index: `C_11=C≠0` | holds; reflexive by `𝟙_i∈C_ii`, symmetric by duals in `C_ji`, transitive by Exercise 4.3.11(1) | none |
| §0.6: unmatched products vanish, matched products of nonzero objects are nonzero | `(k×k)`-bimodules | `k_12⊗k_12=0`; `k_12⊗k_21=k_11≠0`; general: `X⊗Y=0` gives `Y=𝟙_j⊗Y` a quotient of `X*⊗X⊗Y=0` | holds; EGNO lines 3769, 3812–3814 | none |
| §0.6: unit semisimple, pairwise nonisomorphic `𝟙_i`, `𝟙_i⊗𝟙_j=0` | `Vec_k⊕Vec_k`; quiver `A₂` representations (no duals) | `𝟙=(k,0)⊕(k,0)'`, `(k,0)⊗(0,k)=0`; `A₂`: unit `(k,k,id)` not semisimple, rigidity fails | holds with rigidity; EGNO Theorem 4.3.8(ii) (line 3784), Exercise 4.3.3 (3762), Example 4.3.12 | none |
| §0.6: `Ext¹_C(𝟙,𝟙)=0` in characteristic zero; Check on `Rep_k(C_p)` | `Vec_k`; `Rep_k(C_p)`, char `p` | `Vec_k`: 0; `Ext¹(k,k)=H¹(C_p,k)=Hom(C_p,k⁺)=k≠0` | holds; Theorem 4.4.1 (line 3830, char 0 at 3829), Remark 4.4.3 | none |
| §0.6 Check: `(k,0)` is not a sum of copies of `(k,k)` | `n=0`, `n≥1` | `𝟙^0=0≠(k,0)`; `𝟙^n=(kⁿ,kⁿ)`, second component `kⁿ≠0` | true | C01 (sentence beside it) |

The rows for the untouched statements stand as in the previous review, of `44006b4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.6 | no other roadmap (the citation of QuasiHopfAlgebrasAndTwists §1.2 is removed) | n/a | n/a | the one supplier citation of the changed section is gone; §§0.1–0.2 are this roadmap's own |

- Change since `44006b4`: 12 lines of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/README.md` (§0.6 and the [EGNO] reference entry); `Suggested.lean` unchanged. No file outside the pull request's eight roadmap folders changes.
- Source locators checked against the text: 7 in EGNO (Theorems 4.3.1, 4.3.8, 4.4.1; Remark 4.3.4; Exercises 4.3.3, 4.3.6, 4.3.11(1)), all at the numbers given and supporting the statements. The equivalence-relation statement is derived from them, not stated in the source. Seeded targets 0.1–0.5 and 1.1–3.3 are untouched text.
- Library declarations: none cited by the changed text; `TauCeti.IsSumOfUnits` (`TauCeti/CategoryTheory/Monoidal/SumOfUnits.lean`) as opened in the previous review.
- Citations of §0.6 from the pull request's other folders: DistinguishedObjectsAndQuasiHopfIntegrals §3.3 and its supplier contracts (multitensor blocks), still supplied (N01).
- Elaboration of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/Suggested.lean`: four `sorry` warnings (lines 66, 72, 82, 90), nothing else.
- Dependency check output: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed; one note about form (`import Mathlib`), not raised.
- Pull request text: read at its live state; one stale sentence (C02).
- Overlap: the one other open pull request changing this folder merges cleanly with this head; no cited id dropped, none dropped here.

Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData, QuasiHopfAlgebrasAndTwists; nothing shared (the one-sided-rigidity theorem stays with QuasiHopfAlgebrasAndTwists §1.2 and is no longer named here).

Source independence: changed passages only; 4 passages of §0.6 compared with 1 source (EGNO §§4.3–4.4), none shared; largest share EGNO, 22 of 28 bracketed citations; contents not compared (no layer added, removed or reordered).

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

## Not verifiable

- None.

## Source issues

- none

## For the human reviewers

- none
