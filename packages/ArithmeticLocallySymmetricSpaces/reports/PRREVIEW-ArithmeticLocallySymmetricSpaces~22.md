# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `6844336`: one *Needs:* line, in the fixed-level integral comparison of Layer ALS.3, now writes its range as "ALS.1.6–ALS.1.7". The two sections exist and are the ones the statement uses, and the statement and its source locators are unchanged and were read again in [CN23]. Accepted with no finding and no small correction; two format notes carried from the previous review, neither blocking, and one question about the part of the description that could not be read. Nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (lines 5040–5041) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4825) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## N02 — The three Tau Ceti declarations the layers cite are not listed under *From Tau Ceti*

`TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, `TauCeti.exists_isCompl_of_isKilling` and `TauCeti.casimirElement` are named in Needs lines, two Dependencies lists, the scope paragraph and the LieHighestWeight entry of *From other roadmaps*, but the *From Tau Ceti* subsection (from line 4889) does not name them. A line there naming the three, with the standing hypotheses the scope paragraph already gives, would complete it.

## Questions for the author

- The description's paragraph on this roadmap speaks only of the Cartan-involution predicate and `Suggested.lean`. Against `main` the folder also gains ALS.4.14, ALS.4.15 and ALS.6.5 and a new supplier (KTheoryLowDegrees §11.6, used by ALS.6.5). Does the later part of the description (its table of new units) state these? The copy of the description read for this review is cut before that part, so this could not be checked; if it does not, one sentence in the paragraph on this roadmap would.

## Previous findings

The previous report (of `6844336`) had no finding and no small correction.

- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (lines 5040–5041). Repeated above as N01.
- N02 — not repaired: the *From Tau Ceti* subsection still does not name the three declarations. Repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Fixed-level integral comparison (`C^dis_?(K,V) ≅ R lim_m C^top_?(K,V_m)`, `O` a complete DVR, `V` finite free with smooth reductions), whose *Needs:* line the diff changes | `O = ℤ_p`, `V = ℤ_p` trivial, space a circle; negative control `O = ℤ_(p)` (not complete) | left `H¹ = ℤ_p`; right `lim ℤ/p^m = ℤ_p`, `lim¹ = 0` (surjective transitions). Control: left `ℤ_(p)`, right `ℤ_p` | holds; completeness is needed and is stated |
| Same line: "ALS.1.6–ALS.1.7" as the inputs named in the statement | the statement's own uses | ALS.1.6 (line 1690): bounded finite projective models, used by name in the route; ALS.1.7 (line 1736): derived coefficient change, the "coefficient change" of the parenthesis | range is right in both forms; the change is of notation only |

The diff changes no statement; the rows of the earlier reviews for the untouched statements stand as in the previous review, of `6844336`.

The changed line itself cites only this roadmap's ALS.1.6, ALS.1.7, ALS.2.4, ALS.3.4 and ALS.3.9, all of which are headings at this head (lines 1690, 1736, 1988, 2494, 2759). The section it stands in, ALS.3.10, cites one other roadmap, in its first *Needs:* line (lines 2830–2835, unchanged since `6844336`); both citations were resolved again in `TauCetiRoadmap/SmoothRepresentationsOfLocalGroups/README.md` at this head, where the cited headings and text are the same as on `main`:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ALS.3.10 | SmoothRepresentationsOfLocalGroups SR.0 (smooth representations) | yes: "Layer SR.0: the smooth category and its basic API" (line 179; SR.0.1–SR.0.4 from line 186) | yes | Smooth representations of a locally profinite group over an arbitrary commutative ring, an abelian category; ALS.3.10 uses it for `G^S × K_S` over commutative `R`, within those hypotheses. |
| ALS.3.10 | SmoothRepresentationsOfLocalGroups SR.0d.2 (*derived-invariants*) | yes: "SR.0d.2 Derived invariants, the dg enhancement, generators, duality and the derived Hecke algebra" (line 1335; the unit *derived-invariants* at line 1337) | yes | Defines `RΓ(U, −) : D⁺(G, A) ⥤ D⁺(A)` for `U` compact open, `G` locally profinite, `A` commutative; the same section gives the Hecke action on derived invariants. ALS.3.10 uses `RΓ(K, −)` on `D⁺_sm(G^S × K_S, R)`: covered. |

- Changed since `6844336`: one line of the README (the *Needs:* line at 2868); `Suggested.lean` and the pins unchanged. The files changed outside the folder since then come with the merge of `main` into the branch; the brief names the pull request's other roadmap folders as its own.
- Seeded sample: one target falls in the changed passage, the fixed-level integral comparison. Its two [CN23] locators were read in the arXiv v3 text: the definition of the limit for `V` finite free over `O` with smooth reductions, after Remark 2.1.10 with footnote 7, on printed p. 14 (CN23 lines 676–696); the coefficient set-up at the foot of p. 79 (lines 4138–4141) and Lemma 5.5.1 on p. 80 (line 4166), the Hecke-equivariant quasi-isomorphism with the discrete singular-chain complexes. The source states these for `PGL₂`; the README states the general case as its own target and says so.
- Library declarations opened at the pin: none new; the changed line names none.
- Title and description: the paragraph on this roadmap agrees with the head (`Suggested.lean` states `IsCartanInvolution.exists` and `IsCartanInvolution.conj` on `TauCeti.IsCartanInvolution` and defines no predicate). The description is cut in the copy read; see the question.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53).
- Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups, AdelicAlgebraicGroups; nothing shared. No id of this roadmap is dropped by this or another open pull request; the one other open pull request that changes this folder merges cleanly with this one. The ids this pull request adds to other roadmaps that another open pull request adds too (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 1 changed line and the statement it belongs to compared with 1 source (CN23, at the three places above), none shared; largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered since `6844336`, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

## Not verifiable

- [Kos61]: no text was read; ALS.4.5 and ALS.4.14 cite it without a locator.
- The part of the description after the cut (its table of new units and whatever follows), and the description's counts over the whole pull request: not read, not recounted.

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layer 3" as found nowhere; the README writes "Layer 3a", which that roadmap has.

## Source issues

- none

## For the human reviewers

- none
