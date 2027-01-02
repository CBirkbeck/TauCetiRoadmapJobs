# Review of SingularPoissonGeometry (pull request #10052 at 0097bca)
**Verdict:** needs changes

**Summary.** Changes are needed on one point, carried from the last two reviews: §3.3(4) still plans Whitney's extension theorem a second time beside #7211, and the text is unchanged there. The other finding of the previous review (the bracket on the orbit space under the weakened hypotheses of §4.1) and its small correction (the Michor locator in §3.2) are repaired, and the repairs introduce no new problem. There are no small corrections and no format notes. The questions for the human reviewers stand as before.

## R01 (P2) — The compact scalar Whitney extension theorem still has two owners.

An implementer of §3.4 is sent to prove an extension theorem in this roadmap that another open roadmap states in full generality, so the library would get the theorem twice, once in a special case. §3.3(4), README lines 558–566, states it for compact `A ⊆ ℝⁿ` and scalar jets, and the scope paragraph at line 1112 confirms that this roadmap owns that case; step 3 of §3.4 (line 651) rests on it. In #7211, `TauCetiRoadmap/MotivicEtaleKTheory/README.md` §3.5 (line 364 at its head `77ffc65`) states the theorem for `U ⊆ ℝⁿ` open, `A ⊆ U` relatively closed and `E` finite-dimensional, with the same remainder condition uniform on compact subsets. Taking `U = ℝⁿ`, `E = ℝ` and `A` compact gives exactly §3.3(4). That section itself says the theorem belongs beside the smooth calculus of DifferentialGeometry Layers 0–1, and on main line 728 of the same README already asks DifferentialGeometry for the general statement.

A revision of a roadmap on main cannot be cited as a supplier, so the repair is not a citation of #7211. Add the general theorem (relatively closed `A ⊆ U`, values in a finite-dimensional real vector space) to DifferentialGeometry in this pull request, as a new section at the end of its layer on smooth calculus, cite that section from §3.3(4) and §3.4 for the compact scalar application, and keep the definition of a Whitney jet and the remark on `A = {0}` as the use made of it here. The same citation can then replace §3.5 of #7211 whichever merges second.

## Previous findings

- R01 — repaired: lines 838–841 limit the weaker hypotheses to the differential structure and its smooth functions; lines 850–851 and 872–876 require `ω` symplectic and preserved by `G` for the Lie quotient and the orbit bracket, with the reflection as negative control.
- R02 — not repaired: lines 558–566, 651 and 1112 are unchanged and still assign the compact scalar Whitney extension theorem to §3.3(4). See R01.
- C01 — repaired: lines 519–520 cite Michor, Lemma 3.2(1)–(3), pp. 11–12, for properness, separation and the embedding for any finite generating system.

## Verified sound

| Statement | Instances tried | Computed on construction | Computed on asserted side | Result | Change |
|---|---|---|---|---|---|
| §3.2 transport between Hilbert bases, Michor locator | σ = x² and σ' = 1 + x² for the sign action on ℝ | σ' = 1 + σ, σ = σ' − 1; both separate ±2 from ±3 (4, 9 and 5, 10) | Michor fixes an arbitrary finite generating system before Lemma 3.2; (1)–(3) on printed pp. 11–12 | Agrees | — |
| Layer 4 standing hypotheses | Trivial group on ℝ², ω = 0, μ = 0 | Z/G = ℝ², smooth functions are all of C∞(ℝ²) | The flat map has rank 0, so no bracket; text now excludes every bracket | Exception covers the structure only | — |
| §4.1 identification with `C∞(M)^G / I^G` | Pinned definition of the equivalence | Takes a symplectic form and its preservation by every group element as arguments | README line 850 states both | Equal | — |
| §4.1 orbit bracket, negative control | ℤ₂ on (ℝ², dx ∧ dy), (x, y) ↦ (x, −y); f = x, g = y² | Bracket is ±2y: values ±2 at (0, 1), ∓2 at (0, −1) | Both points lie on one orbit, invariant functions take one value | Not invariant, as the text says | — |
| §4.1 gluing of local lifts | Cover U₁ = U₂ = M, h₁ = h₂ = 1/2, F₁ = F₂ = 1 | Σ hᵢFᵢ = 1/2 + 1/2 = 1 | Induced function is 1; weighting twice would give 1/2 | Equal | — |
| §3.3(4) Whitney extension | A = [0, 1], jet of x², m = 2 | Jet (x², 2x, 2), remainders 0 | Same jet and remainder condition in #7211 §3.5 with U = ℝ, E = ℝ | Same theorem | R01 |

Rows for untouched statements stand as in the previous review, of `91ba109`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | no other roadmap | — | — | Needs line names §3.1, Mathlib and Tau Ceti only |
| 4.1 | no other roadmap | — | — | Needs line names §§1.2, 2.2, 3.5 and Tau Ceti only |

- Source locators checked against the text: 1 (Michor, Lemma 3.2 with its standing assumptions, printed pp. 11–12; `Michor line 485`–`line 520`).
- Library declarations opened at the Tau Ceti pin: `reducedSmoothFunctions`, `mem_reducedSmoothFunctions_iff`, `continuous_of_mem_reducedSmoothFunctions`, `levelVanishingLieIdealQuotientEquiv` and the section hypotheses on the form, in `TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/SingularPoisson/SmoothFunctions.lean`.
- Cross-roadmap text read: MotivicEtaleKTheory §3.5 at the head of #7211 and lines 726–728 on main; DifferentialGeometry is on main.
- Dependency check: `depcheck: 160 roadmaps, 1124 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Targeted build and supplier-gap check passed in the worker's run. Direct elaboration of `Suggested.lean`: 10 `sorry` warnings and nothing else. The diff touches no Lean statement; the docstring of the §4.1 headline still says "nondegenerate or not", which agrees with the narrowed exception.
- The pull request's title and description were read against this head: no sentence is contradicted, no supplier added or dropped, nothing changed outside the folder, `core = true` present.
- Overlap check: read Orbifolds, LieGroupoidsPoisson, HamiltonianReduction (main), ConvexityToric (main), GeometricQuantization, HamiltonianSystems, IntegrableSystems; nothing shared in the changed passages. MotivicEtaleKTheory in #7211 shares Whitney's extension theorem (R01); its owner should be DifferentialGeometry.
- Filed text: none found.

Source independence: changed passages only, 2 passages compared with 1 source (Michor), none shared; the gluing sentence stands against Arms–Cushman–Gotay as compared in the previous review. Largest share Śniatycki, 39 of 77 author-named locator groups; no layer added, removed or reordered, so the previous comparison of contents stands. Śniatycki's text and subsection order remain unread.

Research link: [Sjamaar and Lerman (1991), abstract](https://annals.math.princeton.edu/1991/134-2/p05), build Hamiltonian dynamics on stratified spaces using the reduced Poisson algebra of Arms, Cushman and Gotay (1991). [Arms, Cushman and Gotay, §4](https://www.pims.math.ca/~gotay/ACG.pdf), apply compact invariant theory to functions on orbit spaces.

Scope: mainstream mathematics — symplectic geometry. Publisher listings confirm [Śniatycki](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267) (Cambridge 2013), [Schwarz](https://www.sciencedirect.com/author/7201633538/gerald-w-schwarz) (Topology 14, 1975), [Pflaum](https://link.springer.com/book/10.1007/3-540-45436-5) (Springer 2001), [Sjamaar–Lerman](https://annals.math.princeton.edu/1991/134-2/p05) (Annals 134, 1991). [ACG title page](https://www.pims.math.ca/~gotay/ACG.pdf) gives Springer MSRI 22, 1991. No author or repository owner matches tobiasdiez. §1.1 directly uses Mathlib topology and calculus.

## Filed text

Filed text: none found.

## Not verifiable

- Arms–Cushman–Gotay, (3)–(5), p. 35, Proposition 2, pp. 39–40, and Appendix, p. 49, on the lines the change rewraps: the author copy has its own pagination, which could not be compared with the proceedings.
- Sjamaar–Lerman, Example 1.11, p. 380, on the same lines: no readable text.
- The other items of the previous review's list (Śniatycki, Field, Pflaum, Schwarz, Trèves, Poénaru, Tougeron) stand; the change does not touch their locators.

Automatic checks set aside as false positives: the two exponents written with braces at README lines 656–657 stand inside one code span that runs over the line end, so they are not TeX in running text. The local instances in the signatures at `Suggested.lean` lines 150, 167 and 190 select the action of the representation defined at lines 143–145; an instance binder would admit an unrelated action and a different orbit relation.

## Source issues

- none

## For the human reviewers

- Can the dominant source, Śniatycki (README References), be checked for wording and subsection order in Chapters 2–4 and 6? Only chapter-level contents were accessible.
- Can the inaccessible primary locators be checked in print, particularly Sjamaar–Lerman for §§4.3–4.5 and Field and Pflaum for §3.4?
- Michor's author copy is marked as a March 2005 draft with no explicit reuse licence; no copied exposition was found. Does the attribution suffice for the proof outline in §3.4?
