# Review of FusionArithmeticAndLifting (pull request #6418 at 8f5d515)

**Verdict:** accepted

**Summary.** Accepted: the ten changed lines add the proof routes of 2.2 and 2.5 and adjust their *Needs:* lines, and both routes are correct. The rank-two obstruction of 2.5 was recomputed from the Gauss-sum product and agrees with Ostrik's argument (the README has the right sign, `θ+θ⁻¹=−nd`, where the arXiv text prints `nd`). The carried small correction is repaired. There are no findings, one small correction and one format note; one fact is left for the human reviewers.

## C01 — The supplier contract for BraidedFusionAndModularData does not list the sections the new routes cite

The *Needs:* lines of 2.2 and 2.5 now cite BraidedFusionAndModularData §§2.1–2.2 (the square identity and Verlinde diagonalization) and §3.3 (the general-field Gauss-product identity), but the contract paragraph still reads "BraidedFusionAndModularData §§0.1, 0.3, 1.1–1.2, 2.3, 4.1–4.2 supplies centralizers, finite-order twists and the projective-centralization-or-zero dichotomy" (line 185), so a reader of the contracts does not learn that the S-matrix orthogonality and the Gauss-sum identity are consumed. Adding "2.1–2.2, 3.3" to the list and "S-matrix orthogonality and the Gauss-sum product" to what is supplied would make it agree with the layers.

## N01 — 2.5 names no provider for the Drinfeld centre it starts from

"Construct the rank-two centre comparison" (line 120) uses the centre of a fusion category and its forgetful functor; the *Needs:* line reaches them only through BraidedFusionAndModularData §2.3. Naming Mathlib's `CategoryTheory.Center` or TensorMoritaAndCentres §§3.1–3.2 there would say where the carrier comes from.

## Previous findings

- C01 — repaired: the description now says "FusionArithmeticAndLifting §0.4 transports the nilpotent based-module square-ratio theorem of BasedRingsAndFusionGradings §§3.5–3.6 to nilpotent fusion categories (Gelaki–Nikshych, Theorem 5.2 and Corollary 5.3)".
- The question of the previous report (whether the routes of 2.2 and 2.5 use cyclotomic character values) is answered by the two added paragraphs: neither does, and both dropped their citation of BasedRingsAndFusionGradings §4.2.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.5, `θ+θ⁻¹=−nd` from `τ₊τ₋=1+d²`, `d²=1+nd` | general; n=0,1,2,3 | `(1+θd²)(1+θ⁻¹d²)=1+d²` gives `θ+θ⁻¹=1−d²=−nd`. n=1: d=1.618, −1.618=2cos(4π/5); conjugate d=−0.618, 0.618=2cos(2π/5). n=0: 0, θ=±i | true; sign is the README's, not the arXiv text's | none |
| 2.5, exclusion of n≥2 | n=2, 3; n=1 as control | positive root d=(n+√(n²+4))/2: n=2 gives nd=4.83, n=3 gives 9.91, both >2; n=1 gives 1.618≤2, not excluded | true; n=1 survives as it must | none |
| 2.5, modularity when n>0 | n=0 (Rep(ℤ/2)); n>0 | not modular ⇒ X transparent ⇒ symmetric ⇒ d∈ℤ; `x²=1+nx` has integer roots only for n=0 (x=±1); Rep(ℤ/2) is symmetric, so n>0 is needed | true (Ostrik Corollary 2.3) | none |
| 2.2, route through integrality of `S_XY/d_X`, `S_XY/d_Y` and column orthogonality | Z(Rep(S₃)), X=(e,ρ), Y=(τ,1) | d=2, 3 coprime; S_XY is a multiple of χ_ρ(τ)=0, so S_XY=0: the "zero" branch; S_XY/d_X=S_XY/d_Y=0, integers | consistent with the dichotomy of the supplier's §4.2 and its Check | none |

The rows for the untouched statements stand as in the previous review, of `3afc548`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | BraidedFusionAndModularData §0.3 | yes (this pull request) | yes | projective centralizer structure; heading and placement checked, citation unchanged by the diff |
| 2.2 | BraidedFusionAndModularData §§1.1–1.2 | yes | yes | characters `h_j(i)=S_ij/d_j` of the Grothendieck ring (hence algebraic integers); transparent centre and invertibility of S |
| 2.2 | BraidedFusionAndModularData §§2.1–2.2 | yes | yes | `S²=dim(C)E` with character orthogonality; Verlinde diagonalization with eigenvalues `S_XY/d_X` |
| 2.2 | BraidedFusionAndModularData §4.2 | yes | yes | weakly integral ⇒ pseudo-unitary over ℂ; coprime dichotomy "projectively centralize or `s_XY=0`"; its own needs include §4.1 for roots of unity |
| 2.2 | PivotalSpherical §§6.3, 6.9 | yes (this pull request) | yes | pseudo-unitarity structure; nonvanishing in characteristic zero; headings checked, citation unchanged |
| 2.2 | TannakianCategories §4.4 | yes (main) | yes | super fibre functors and Deligne's dimension criterion for symmetric categories in characteristic zero |
| 2.5 | PresentationsOfMonoidalCategories §§0.1, 1.1–1.3, 3.1–3.3, 5.1–5.3 | yes (main) | yes | F-symbols, model, gauge group, rigidity criterion; headings checked, citation unchanged |
| 2.5 | ConcreteFusionCategories §§0.1–0.2 | yes (main) | yes | pointed carriers for n=0; headings checked, citation unchanged |
| 2.5 | PivotalSpherical §§6.7–6.9 | yes | yes | Radford isomorphism, pivotalization, nonvanishing; headings checked, citation unchanged |
| 2.5 | BraidedFusionAndModularData §1.2 | yes | yes | trivial transparent centre ⇔ factorizable; S invertible in the spherical case |
| 2.5 | BraidedFusionAndModularData §2.3 | yes | yes | the centre of a fusion category is factorizable; states no rank-two computation, which 2.5 itself owns |
| 2.5 | BraidedFusionAndModularData §3.3 | yes | yes | `τ₊τ₋=D≠0` with `τ±=Σθ_i^{±1}d_i²` over algebraically closed characteristic-zero k, S invertible; no positivity assumed, as 2.5 needs |
| 2.5 | BraidedFusionAndModularData §4.1 | yes | yes | every simple twist of a ribbon fusion category is a root of unity, no nondegeneracy assumed |
| 2.5 | TannakianCategories §4.4 | yes (main) | yes | symmetric ⇒ super fibre functor ⇒ integer dimensions, used for Ostrik's Corollary 2.3 |

- Source locators checked against the text: 5, in Ostrik arXiv:math/0203255v1: Main Theorem (Ostrik03 line 40), §2.1 with Lemmas 2.1–2.2 and Corollary 2.1 (lines 73–130), §2.2 with Corollaries 2.2–2.3 (lines 131–155), Theorem 2.1 in §2.3 (lines 157–165), §§2.4–2.5 (lines 166–205). The seeded target 2.5 and the changed part of 2.2 are the ones in changed passages.
- Library declarations opened at the pin: `TauCeti.isSolvable_of_card_eq_prime_pow_mul_prime_pow` (`TauCeti/RepresentationTheory/CharacterTable/Solvable.lean`), still present; `Mathlib/CategoryTheory/Monoidal/Center.lean` exists.
- Cross-roadmap citations resolved: the 14 rows above, at this head or on main.
- Elaboration: `Suggested.lean` is unchanged and elaborates with two `sorry` warnings (lines 21 and 29) and nothing else.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. The diff against main outside the pull request's ten roadmap folders is empty.
- The pull request's text: read against this head; nothing contradicted. The change adds no target, section or supplier of the roadmap.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction and FiniteGroupDoubleSubcategories as in the previous review; the Gauss-product identity and the finite-order twist theorem → BraidedFusionAndModularData §§3.3, 4.1, their rank-two application → this roadmap §2.5; the change adds no object, nothing else shared.

Source independence: changed passages only; 2 passages (the added paragraphs of 2.2 and 2.5) compared with 2 sources (Ostrik §2; EGNO §9.15 as recorded in the earlier reviews), nothing shared beyond the formulas the mathematics forces; largest share EGNO, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras, and Gelaki–Nikshych 2006 §5 on nilpotent fusion categories; README References and the texts read.

Scope: mainstream mathematics — fusion categories: Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Surveys 205, 2015); Etingof–Nikshych–Ostrik, Annals of Mathematics 162 (2005) and Advances in Mathematics 226 (2011); Etingof, Algebra & Number Theory 12 (2018); Gelaki–Nikshych, Advances in Mathematics 217 (2008). Venues verified on the Annals page, Crossref and arXiv journal references; no cited author is the pull request's author.

## Not verifiable

- Ostrik as published (Mathematical Research Letters 10 (2003), 177–183): the page range and the agreement of the published numbering with arXiv version 1 were not checked; the README cites version 1, which was read.
- Zhu, *Hopf algebras of prime dimension* (1994), and Etingof–Gelaki (1998): not fetched; the statements were checked in EGNO Corollary 9.14.7 and Theorem 9.16.2 in the earlier reviews.
- Etingof 2018 as published in Algebra & Number Theory: arXiv version 1 was read in the earlier reviews; whether the published theorem numbers 4.1, 5.4, 5.5 agree was not checked.
- Gelaki–Nikshych as published (Advances in Mathematics 217, 2008): not read; the README cites arXiv version 1, which was.

## Source issues

- **Misprint** in Ostrik, Fusion categories of rank 2 (arXiv:math/0203255v1) at the proof of Theorem 2.1, p. 4: the source says the product of the two Gauss sums being `1+d²` is equivalent to `θ+θ⁻¹=nd`; it should be `θ+θ⁻¹=−nd`, since the product gives `1−d²`; affects nothing.
- **Gap** in Etingof–Nikshych–Ostrik, On fusion categories (arXiv:math/0203060v11) at Lemma 9.7, p. 46: the source says finiteness of a morphism over W(k) follows from finiteness modulo p by Nakayama's lemma; it should use reductivity of the group of twists; affects the proof; corrected in print at Etingof, On faithfulness of the lifting for Hopf algebras and fusion categories (2018), §4.

## For the human reviewers

- **Licence/sources.** The pull-request description says its checks are not "human semantic approval" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.
