# Review of FusionArithmeticAndLifting (pull request #6418 at 840b998)

**Verdict:** accepted

**Summary.** Accepted: the small correction and the two format notes of the previous review are repaired, and the repairs introduce no defect. Section 3.3 now states Etingof's Theorems 5.4 and 5.5 for every compatible tensor functor between the lifts, as the source does; the prime-dimension theorem carries an existential name and both Lean names appear in the README; the Tau Ceti Burnside theorem is cited with its namespace. One format note remains, not blocking, and one fact is left for the human reviewers.

## N01 — One line of `Suggested.lean` is over 100 characters

The renamed theorem's first line (line 21) is 124 characters long; breaking it after the name would bring it under the limit.

## Previous findings

- C01 — repaired: 3.3 reads "prove that every tensor functor F:Ĉ₁→Ĉ₂ with F̂₂∘F≅F̂₁ is isomorphic to F̂₀ for a tensor functor F₀:C₁→C₂ with F₂∘F₀≅F₁", and likewise for Theorem 5.5 with F₁ surjective.
- N01 — repaired: 2.4 names `nonempty_bialgebraEquiv_monoidAlgebra_of_prime_finrank` "as existence of an equivalence, with no canonical choice"; 4.1 says "The ordinary Hopf prototype is `etingofGelaki`".
- N02 — repaired: 2.2, 2.3 and the supplier contracts write `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow`, the declaration's full name at the pin.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.3, descent with F_i:C_i→D (Etingof Thm 5.4) | D=Vec_k, C_i=Rep(H_i) | F̂₂∘F≅F̂₁ says F respects fibre functors, so F is a Hopf map between lifts; conclusion is Thm 3.7. Source: F arbitrary tensor functor, F_i tensor functors | matches source | none |
| 3.3, descent with F_i:D→C_i (Etingof Thm 5.5) | D=Vec_k, F_i the unit inclusions | F∘F̂₁≅F̂₂ then holds for every F, the open case of Remark 5.6; "F₁ surjective" forces C₁=Vec and excludes it | hypothesis kept, matches source | none |
| `nonempty_bialgebraEquiv_monoidAlgebra_of_prime_finrank` (2.4) | p=2; Sweedler algebra | dimension 2: only k[C₂]; Sweedler has dimension 4, not prime; finrank of k[C_p] is p, equal to `hdim`; statement unchanged, name only | sound | N01 (line length) |
| `etingofGelaki` (4.1), now named in README | k[C_p] in characteristic p; k[G], p∤\|G\| | first excluded by semisimplicity; second: S²=id and \|G\|≠0 in k | sound, statement unchanged | none |
| 2.2, 2.3 citation of Tau Ceti Burnside | S₃; A₅ | \|S₃\|=2·3, solvable; \|A₅\|=2²·3·5 has three primes, outside the hypothesis | name resolves at the pin | none |

The rows of the previous review, of `0ea6730`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | BraidedFusionAndModularData §§0.3, 1.1–1.2, 4.2 | yes (this pull request) | yes | §4.2 at this head still states pseudo-unitarity over ℂ and the coprime dichotomy; its *Needs* were split, its statement not changed |
| 2.2 | PivotalSpherical §§6.3, 6.9 | yes (main) | yes | |
| 2.2 | TannakianCategories §4.4 | yes (main) | yes | |
| 2.2 | BasedRingsAndFusionGradings §4.2 | yes (this pull request) | yes | formal codegrees and categorical characters |
| 2.3 | TensorMoritaAndCentres §§2.2, 3.1–3.2 | yes (main) | yes | |
| 2.3 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes (main) | yes | |
| 2.4 | DistinguishedObjectsAndQuasiHopfIntegrals §§2.1–2.3, 3.2, 4.2 | yes (this pull request) | yes | §4.2 now states the trace criterion with both conclusions; §2.3 the integral criterion |
| 2.4 | FiniteTensorAndExactModuleCategories §0.5 | yes (this pull request) | yes | |
| 2.4 | ConcreteFusionCategories §§0.1–0.2, 3.3 | yes (main) | yes | |
| 2.4 | QuasiHopfAlgebrasAndTwists §§1.2, 2.1 | yes (main) | yes | |
| 3.3 | OcneanuRigidity §§4.1–4.3, 6.1–6.6 | yes (main) | yes | |
| 3.3 | TensorMoritaAndCentres §§3.1–3.2 | yes (main) | yes | |
| 4.1 | NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4 | yes (main) | yes | |
| 4.1 | HopfologicalAlgebra §§1.1–1.4 | yes (main) | yes | |
| 4.1 | DistinguishedObjectsAndQuasiHopfIntegrals §§2.3, 4.2 | yes (this pull request) | yes | |

- Source locators checked against the text: 2 (Etingof, arXiv:1704.07855v1, Theorem 5.4 at Etingof2018 line 816 and Theorem 5.5 at line 845), with Remark 5.6 at line 864.
- Library declarations opened at the pin: `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow` in `TauCeti/RepresentationTheory/CharacterTable/Solvable.lean` (declared inside `namespace TauCeti`, in a section, so the cited name is exact).
- Cross-roadmap citations resolved: 15 rows above, each heading opened on main or at this head; the changes this pull request made since `0ea6730` to BraidedFusionAndModularData, DistinguishedObjectsAndQuasiHopfIntegrals and FiniteTensorAndExactModuleCategories were read against the sections cited here, and none removes what is used.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings and nothing else. The diff changes one theorem's name and no statement, so the elaborated types and the one-tactic probe of the previous review stand; both elaborated types were compared again with 2.4 and 4.1.
- Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Changes outside the folder are the pull request's seven other roadmap folders.
- The pull request's text: the description states both changes of this folder ("state descent for every compatible tensor functor between lifts and use an existential name for the noncanonical prime-dimensional Hopf equivalence"); no sentence about this folder is contradicted by the head.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction; the changed passages add no object; owners stand as in the previous review (group-theoretical categories → ConcreteFusionCategories §4.1; pseudo-unitarity → BraidedFusionAndModularData §4.2; Hopf trace criterion → DistinguishedObjectsAndQuasiHopfIntegrals §4.2), nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (Etingof 2018, Theorems 5.4–5.5), none shared beyond the formulas and hypotheses the statements force; largest share EGNO, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, and Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras; README References and the texts read.

## Not verifiable

- Zhu, *Hopf algebras of prime dimension* (1994), and Etingof–Gelaki (1998): not fetched; the statements were checked in EGNO Corollary 9.14.7 and Theorem 9.16.2 in the earlier reviews.
- Etingof 2018 as published in Algebra & Number Theory: arXiv version 1 was read; whether the published theorem numbers 4.1, 5.4, 5.5 agree was not checked.

## Source issues

- **Gap** in Etingof–Nikshych–Ostrik, On fusion categories (arXiv:math/0203060v11) at Lemma 9.7, p. 46: the source says finiteness of a morphism over W(k) follows from finiteness modulo p by Nakayama's lemma; it should use reductivity of the group of twists; affects the proof; corrected in print at Etingof, On faithfulness of the lifting for Hopf algebras and fusion categories (2018), §4.

## For the human reviewers

- **Licence/sources.** The pull-request description says its checks are "not human mathematical approval or full subject coverage" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.
