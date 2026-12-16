# Review of FusionArithmeticAndLifting (pull request #6418 at 949015e)

**Verdict:** accepted

**Summary.** Accepted: the one format note of the previous review is repaired by a line break in `Suggested.lean`, which changes no statement, and nothing else in the folder changed. The sections of BasedRingsAndFusionGradings and BraidedFusionAndModularData that this roadmap cites were changed elsewhere in the pull request and still state what is used here. There are no findings, no small corrections and no format notes; one fact is left for the human reviewers.

## Previous findings

- N01 — repaired: the theorem now opens `theorem nonempty_bialgebraEquiv_monoidAlgebra_of_prime_finrank` on its own line, with the binders `(k H : Type*) [Field k] [IsAlgClosed k] [CharZero k] [Ring H]` on the next; no line of the file exceeds 100 characters.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `nonempty_bialgebraEquiv_monoidAlgebra_of_prime_finrank` (2.4), reformatted | p=2; p=3; Sweedler algebra; k[C_p] itself | p=2: finrank k[C₂]=2, the only Hopf algebra; p=3: k[C₃], self-dual; Sweedler has dimension 4, not prime; elaborated type identical to that at `840b998` | sound; binders and conclusion unchanged | none |
| 0.1, use of BasedRingsAndFusionGradings §1.2 (changed in this pull request) | ℤ→ℤ[C₂]; Fibonacci ring | χ_B∘f=χ_A: χ(1)=1 both sides. Regular element 1 maps to 1, but regular element of ℤ[C₂] is 1+g: the new support hypothesis fails, as its Check says; 0.1 uses only the character identity | cited section still states what is used | none |

The rows for the untouched statements stand as in the previous review, of `840b998`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | DistinguishedObjectsAndQuasiHopfIntegrals §§2.1–2.3, 3.2, 4.2 | yes (this pull request) | yes | folder unchanged since `840b998`; §2.3 integral criterion, §4.2 trace criterion with both conclusions |
| 2.4 | FiniteTensorAndExactModuleCategories §0.5 | yes (this pull request) | yes | folder unchanged since `840b998` |
| 2.4 | ConcreteFusionCategories §§0.1–0.2, 3.3 | yes (main) | yes | |
| 2.4 | QuasiHopfAlgebrasAndTwists §§1.2, 2.1 | yes (main) | yes | |
| 0.1 | BasedRingsAndFusionGradings §§0.2, 1.2, 3.1–3.3 | yes (this pull request) | yes | §0.2 gained the exact-module irreducibility statement, §1.2 a support hypothesis on the regular-element claim only; §§3.1–3.3 gained signature names, statements unchanged |
| 0.3 | BasedRingsAndFusionGradings §§2.1, 3.3, 4.1–4.2 | yes (this pull request) | yes | §4.1–4.2 statements unchanged; names of signatures added |
| 0.3, 2.2 | BraidedFusionAndModularData §4.2 | yes (this pull request) | yes | §4.2 untouched since `840b998`; the change there is in §3.2 and the Tau Ceti contract, neither cited here |

- Source locators checked against the text: 0; the diff changes no README passage, so no seeded target falls in a changed passage.
- Library declarations opened at the pin: none new; the reformatted theorem uses the same Mathlib carriers (`HopfAlgebra`, `BialgEquiv`, `MonoidAlgebra`) and elaborates.
- Cross-roadmap citations resolved: 7 rows above; the diffs since `840b998` of BasedRingsAndFusionGradings, BraidedFusionAndModularData and CoalgebraFiltrationsAndChevalley (the last not cited by this roadmap) were read against the sections cited here.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings (lines 21 and 29) and nothing else; both elaborated types were compared with 2.4 and 4.1 and agree with those of the previous review.
- Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. The changes outside the folder are the pull request's seven other roadmap folders and nothing else.
- The pull request's text: the description says the Lean changes at this head are "comments/formatting only" and that "target-signature terminology/formatting is consistent", which is what this folder's change is; no sentence about this folder is contradicted by the head.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction; the change adds no object; owners stand as in the previous review (group-theoretical categories → ConcreteFusionCategories §4.1; pseudo-unitarity → BraidedFusionAndModularData §4.2; Hopf trace criterion → DistinguishedObjectsAndQuasiHopfIntegrals §4.2), nothing else shared.

Source independence: changed passages only; the change is a line break in a Lean signature, so 0 passages of prose compared with 0 sources; largest share EGNO, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, and Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras; README References and the texts read.

## Not verifiable

- Zhu, *Hopf algebras of prime dimension* (1994), and Etingof–Gelaki (1998): not fetched; the statements were checked in EGNO Corollary 9.14.7 and Theorem 9.16.2 in the earlier reviews.
- Etingof 2018 as published in Algebra & Number Theory: arXiv version 1 was read in the earlier reviews; whether the published theorem numbers 4.1, 5.4, 5.5 agree was not checked.

## Source issues

- **Gap** in Etingof–Nikshych–Ostrik, On fusion categories (arXiv:math/0203060v11) at Lemma 9.7, p. 46: the source says finiteness of a morphism over W(k) follows from finiteness modulo p by Nakayama's lemma; it should use reductivity of the group of twists; affects the proof; corrected in print at Etingof, On faithfulness of the lifting for Hopf algebras and fusion categories (2018), §4.

## For the human reviewers

- **Licence/sources.** The pull-request description says its checks are "not human mathematical approval or full subject coverage" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.
