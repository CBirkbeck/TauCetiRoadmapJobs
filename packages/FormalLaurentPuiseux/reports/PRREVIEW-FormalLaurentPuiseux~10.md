# Review of FormalLaurentPuiseux (pull request #6060 at abb8baf)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 71 changed lines since `d091f12`. The two new sections, §5.5 (roots of nonnegative order, power-series roots) and §6.7 (conjugate roots), were recomputed statement by statement and Check by Check, and their library citations were opened at the pins: accepted, no finding. There are three small corrections (Stanley's book is cited four times and has no entry in the References; the description does not name §5.5; four declaration names in untouched text are not at the pin) and three format notes, none blocking. The four locators into Stanley's second volume could not be read against the book, which is left to the human reviewers.

## C01 — Stanley's *Enumerative Combinatorics*, volume 2, is cited four times and is not in the References

§5.5 cites "Stanley, EC2, Proposition 6.1.8" and "Proposition 6.1.9" (lines 791 and 802) and §6.7 cites "Proposition 6.1.6" and "Corollary 6.1.7" (lines 964 and 968), but the References section lists only Frenkel, Mannaa–Coquand, the two Mathlib files, the Zulip thread and Cureton's repository. A reader meets the abbreviation "EC2" with nothing to expand it and no edition to hold the numbers against. Add one entry: R. P. Stanley, *Enumerative Combinatorics*, volume 2, Cambridge University Press, 1999, §6.1, with the four numbers and what each is cited for.

## C02 — The description names the conjugates of Puiseux roots and not the new §5.5

The description's line for this roadmap reads "the small free parts of EC2 §§6.1 and 6.4 (degree of an algebraic series, derivatives in `K(x, f)`, Prop. 6.4.1, conjugates of Puiseux roots)", shared with HadamardProductsAndDFiniteSeries. The head adds two sections here: §6.7 (the conjugates) and §5.5 (the count of roots of nonnegative order and the power-series roots, Propositions 6.1.8 and 6.1.9), and the second is not mentioned. Text that would be right: "FormalLaurentPuiseux: new §5.5 (roots of nonnegative order and power-series roots, EC2 Props. 6.1.8–6.1.9) and §6.7 (conjugates of Puiseux roots, Prop. 6.1.6 and Cor. 6.1.7); no section is removed or renumbered and `Suggested.lean` is unchanged."

## C03 — Untouched text: `README.md`, the *In Tau Ceti* lines of §1.6, §3.1 and §7.3, name four declarations that are not in the pinned Tau Ceti

`TauCeti.infinitesimalSubstAlgEquiv_commutator_apply` (line 256), `TauCeti.ContinuousKaehlerDifferential.coeff_neg_one_equivLaurentSeries_subst` (line 409) and `TauCeti.puiseuxField.commute_restrictScalars_of_apply_algebraMap` with its `_substAlgEquiv` variant (line 1077) occur nowhere in the Tau Ceti sources at the pinned revision `f98bd9c`, and a search of the elaborated environment for the three stems returns nothing. The pull request did not write these lines; this is a remark for a separate pull request: give each its name at the pin, or drop the name until the pin has it.

## N01 — The supplier contract for Tau Ceti does not list the root-count declaration §5.5 consumes

§5.5 rests on `Polynomial.card_filter_roots_map_le_realAddVal` (pinned Tau Ceti, `TauCeti/NumberTheory/NewtonPolygon/Puiseux.lean`), which is on no *In Tau Ceti* line, while "From Tau Ceti" says that besides those lines the roadmap consumes only the profinite integers. One clause there, naming the declaration and its file, would make the contract complete.

## N02 — The route of the second statement of §5.5 uses two facts about `Polynomial.discr` that the pinned Mathlib does not state

"The discriminant of the reduction is the reduction of the discriminant" and "nonzero discriminant, so separable" are both true (checked below) but neither is a Mathlib declaration at the pin: `Mathlib/RingTheory/Polynomial/Resultant/Basic.lean` has the definition, the formulas in degrees at most three and `Polynomial.resultant_deriv`, and no compatibility with ring maps or separability criterion. Saying in the route that these two steps are proved here, from `Polynomial.resultant_deriv` and the entrywise description of the matrix, would tell an implementer that they are part of the target.

## N03 — Untouched text: two format notes of the earlier review stand

The targets written with "Prove" (§§1.2, 2.1, 3.5, 3.6, 6.1, 7.3) still carry no source locator, and the splitting sentence of §5.2 (lines 729–731) can still be read with the polynomial, not its reduction, as the subject of "has zero coefficient in degree one below the top and is not a power of `Y`". Neither is touched by this change.

## Questions for the author

- According to the docstrings of the formalisation the description names as its source for the numbering, Propositions 6.1.6 and 6.1.9 are stated in the book for `K` algebraically closed of characteristic zero, while §6.7 assumes only that `K` contains all roots of unity and the second statement of §5.5 allows every characteristic. Both wider statements are correct (table below). Should the two citations say "there for `K` algebraically closed of characteristic zero", as the citation of 6.1.8 marks its own difference? And does that parenthesis ("there for coefficients that are fractional power series") mark a difference at all, since a Puiseux series of order at least `0` is a fractional power series? The book could not be read, so this is a question.

## Verified sound

| Statement | Instances tried | Computed values (README side) | Library, source or direct computation | Result |
|---|---|---|---|---|
| §5.5, count of roots of order ≥ 0 equals the largest `j` with `ord Fⱼ = 0` | `tY² − Y + 1`; `Y² − Y`; `1 + tY`; `Y² − t`; `Y²`; constant `1` | largest `j`: 1; 2; 0; 2; 2; 0 | roots: `C` (ord 0) and `1/(tC)` (ord −1): 1; `0, 1`: 2; `−1/t`: 0; `± t^(1/2)`: 2; `0, 0`: 2; none: 0 | sound |
| §5.5, characteristic-zero hypothesis | `Yᵖ − tY − t` in characteristic `p` | largest `j` would be `p` | Eisenstein and separable of degree `p`; separable subextensions of a level have degree prime to `p`; 0 roots in the Puiseux field | hypothesis needed and present |
| §5.5, route through the pinned root count | slope `σ = 0` | right endpoint of the height-0 contact interval of the polygon is the largest `j` | `card_filter_roots_map_le_realAddVal` (file line 148): roots of order ≥ `−σ` number `u`; `IsFiniteFace` allows `l = u` | sound |
| §5.5, discriminant criterion for power-series roots | `Y² − (1+t)`; `Y² − t`; `Y² + Y + t` in characteristic 2; `tY² − Y + 1`; degrees 0 and 1 | constant terms of `discr`: 4; 0; 1; 1 (leading coefficient `t`); 1, 1 | splits with constant terms `±1`; roots `± t^(1/2)`; roots `g, g + 1`, `g = ∑ t^(2ⁱ)`; root `1/(tC)` not a power series; empty and one-factor products | sound; both hypotheses needed |
| §5.5, `discr` commutes with reduction, nonzero gives separable | degree kept under reduction; `f′` of low degree in characteristic `p` | Sylvester matrix of `f, f′` has entries the coefficients and size from `natDegree` | `discr` defined at file line 935; `resultant_deriv`: resultant `= ± lc · discr`; formal-degree resultant nonzero iff `f, f′` coprime when `lc ≠ 0` | sound |
| §6.7, `η` in level `n` iff `d ∣ n`; roots are the `d` Kummer conjugates | `Y² − t`; `Y³ − t`; minimal polynomial of `t^(1/2) + t^(1/3)`; `d = 1`; `(Y² − t)²` | `d` = 2; 3; 6; 1; not irreducible | orbits `{± t^(1/2)}`; `{ζʲ t^(1/3)}`; six pairs `((−1)ʲ, ωʲ)` distinct for `0 ≤ j < 6`; `η ∈ F`; double roots | sound; agrees with §6.2 and the Kummer convention of §6.1 |
| §6.7, orbits of an irreducible polynomial over `K(t)` | `Y² − (1+t)`; `Y² − t − t²` | `r = 2`, sizes `1 + 1`; `r = 1`, size 2 | `1 + t` is a square in `F`, not in `K(t)`; `t + t²` has odd order, roots `± t^(1/2)(1+t)^(1/2)` | sound |
| Checks of §5.5 and §6.7 | each of the seven bullets | as stated | Catalan: `tC² − C + 1 = 0`, product of roots `1/t`; `discr` in degree two is `b² − 4ac` (file line 957) | all true, each tests a hypothesis or a count |

- Source locators checked against the text: 0 of 4. Stanley's volume 2 was not readable; the four numbers agree with the labels of the formalisation named in the description (third party), which is corroboration and not verification. None of the seeded sample's targets lies in the changed or affected passages.
- Library declarations opened at the pin: `Polynomial.card_filter_roots_map_le_realAddVal` (`TauCeti/NumberTheory/NewtonPolygon/Puiseux.lean`, line 148), `TauCeti.IsFiniteFace` (`TauCeti/Analysis/Convex/Sequence/Face.lean`, line 242), `Polynomial.discr`, `discr_C`, `discr_of_degree_eq_one`, `discr_of_degree_eq_two`, `resultant_deriv` (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`, lines 935–980), `Polynomial.aroots` (elaborated with `#check`).
- Cross-roadmap citations in the changed sections: none (they cite §§4.3, 5.1, 5.2, 5.4, 6.1, 6.2 of this README, Tau Ceti and Mathlib), so there is no supplier-citation table. The internal citations resolve: the Check of §5.2 has `Y² − (1 + t)`, the Examples of L6 have `√(t + t²)`, §6.2 states the level criterion, §6.1 the Kummer automorphisms and the Galois group.
- The record: the README at the merge base has 7 layers and the head keeps every one with its id and title; no heading and no item is removed; two sections are added at the ends of L5 and L6. The pinned Tau Ceti does not prove either new section.
- Supplier-order check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no upward supplier, no cycle. Automatic checks: all passed.
- Elaboration of `Suggested.lean`: no error, no warning. The file is unchanged and declares nothing, so there is no signature to compare and nothing for the one-tactic probe; the new sections add no headline theorem to the README's overview.
- Description: the paragraph on this roadmap read against the head (C02); no sentence is contradicted. Files changed outside the folder all lie in the pull request's other roadmap folders.
- Previous review (of another pull request's head, `f823055`): it had no finding; its two format notes concern untouched text and are carried as N03.

Overlap check: read NewtonPolygons, AffineLieAlgebras and FormalLagrangeInversion (main), and NoncommutativeRationalAndAlgebraicSeries and HadamardProductsAndDFiniteSeries (this pull request). NewtonPolygons owns the general polygon geometry and root counts by faces, and this roadmap their Laurent specialization; NoncommutativeRationalAndAlgebraicSeries assigns Propositions 6.1.6–6.1.9 to this roadmap and HadamardProductsAndDFiniteSeries keeps the degree of an algebraic series; nothing has two owners. The one other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 4 passages compared with 0 sources (the book was not readable) and with the docstrings of the formalisation the description names, none shared; largest share FrenkelLoop, 10 of 18 locators; contents not compared (no layer added, removed or reordered).

Research link: L1–L3 and L7 are the formal-disc calculus that Frenkel (2007) uses for local Langlands for loop groups; L5 is the Newton–Puiseux theorem as in Mannaa–Coquand (2013); the new §§5.5 and 6.7 are the facts on Puiseux roots behind the theory of algebraic generating functions in Stanley (1999), §6.1. Rests on the README's sources; Stanley's text not read.

## Not verifiable

- Stanley, *Enumerative Combinatorics*, volume 2, Propositions 6.1.6, 6.1.8, 6.1.9 and Corollary 6.1.7: no legal copy was readable (the author's page carries volume 1 only; volume 2 is behind the publisher's paywall). The numbers and hypotheses were compared only with a third party's formalisation.
- Dean Cureton's repository and the Zulip thread of the References (untouched text): not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** The four new locators are into Stanley's volume 2, which the description says was not available to the author either: the numbers rest on the labels of the AxiomMath formalisation (`EnumerativeCombinatorics/AlgebraicSeries/Conjugates.lean`, `Discriminant.lean`).
- **Licence.** The description says the pull request was written from that formalisation (Apache-2.0) as well as the book. This folder takes no Lean from it; the two new sections are prose and differ in wording and route from its docstrings.
- The pinned Tau Ceti is `f98bd9c`; four names on *In Tau Ceti* lines of untouched text are not found there (C03).
