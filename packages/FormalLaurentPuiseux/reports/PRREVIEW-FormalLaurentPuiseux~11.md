# Review of FormalLaurentPuiseux (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** An incremental re-review of the 82 lines changed since `abb8baf`: accepted, no finding. The changes are the repairs of the previous report (the entry for Stanley's volume 2 in the References, the route of the discriminant criterion of §5.5 with its two Mathlib declarations, the Tau Ceti contract for the root count, the hypotheses under which the book states Propositions 6.1.6 and 6.1.9), and each was checked against the pinned libraries and recomputed. One small correction is carried (four declaration names in untouched text are not at the pin) and two format notes, none blocking. The four locators into Stanley's second volume still could not be read against the book, which is left to the human reviewers.

## C01 — Untouched text: the *In Tau Ceti* lines of §1.6, §3.1 and §7.3 name four declarations that the pinned Tau Ceti has under other names

`TauCeti.infinitesimalSubstAlgEquiv_commutator_apply` (line 256), `TauCeti.ContinuousKaehlerDifferential.coeff_neg_one_equivLaurentSeries_subst` (line 409) and `TauCeti.puiseuxField.commute_restrictScalars_of_apply_algebraMap` with its `_substAlgEquiv` variant (line 1081) occur nowhere in Tau Ceti at the pinned revision `f98bd9c`, so a reader who searches for them finds nothing. The pin has `TauCeti.commutatorElement_infinitesimalSubstAlgEquiv` (`TauCeti/RingTheory/PowerSeries/Coordinate/Infinitesimal.lean`), `TauCeti.ContinuousKaehlerDifferential.residue_subst` (`TauCeti/RingTheory/LaurentSeries/KaehlerDifferential/Residue.lean`) and `TauCeti.puiseuxField.commute_toRingEquiv_of_apply_algebraMap` with `commute_toRingEquiv_of_apply_algebraMap_substAlgEquiv` (`TauCeti/RingTheory/LaurentSeries/Puiseux/ParameterChange.lean`); if these are the declarations meant, as the roadmap's generated status page says, replace the four names. This pull request did not write these lines, and a separate pull request may carry the change.

## N01 — The new References entry reports on how it was written

"The numbers are those of this first edition, as recorded by the labels of the formalization … ; the book was not compared" (lines 1256–1258) is a statement about the state of the text, which the README otherwise avoids. Once the four numbers have been held against the book, the entry needs only the edition and the numbers; until then the sentence is honest and can stay.

## N02 — Untouched text: two format notes of the earlier reviews stand

The targets written with "Prove" (§§1.2, 2.1, 3.5, 3.6, 6.1, 7.3) carry no source locator, and the splitting sentence of §5.2 (lines 729–731) can be read with the polynomial, not its reduction, as the subject of "has zero coefficient in degree one below the top and is not a power of `Y`".

## Previous findings

The previous report (of `abb8baf`) had no finding; its small corrections, format notes and question are accounted for here.

- C01 — repaired: the References list "R. P. Stanley, *Enumerative Combinatorics, Volume 2* (EC2), Cambridge University Press, 1999, §6.1", with the four numbers and what each is cited for.
- C02 — repaired: the description's line now reads "FormalLaurentPuiseux: §5.5 (roots of nonnegative order and power-series roots), §6.7 (conjugates of Puiseux roots)", under "No section is removed or renumbered".
- C03 — not repaired (untouched text): the four names stand at lines 256, 409 and 1081; carried as C01, now with the names the pin has.
- N01 — repaired: "From Tau Ceti" names `Polynomial.card_filter_roots_map_le_realAddVal`, its file, and its statement; the statement agrees with the declaration at the pin.
- N02 — repaired: the route says the entrywise reduction of `Polynomial.sylvesterDeriv` and separability from `Polynomial.resultant_deriv` are "proved here, the pinned Mathlib stating neither"; both declarations are on the *Needs* line and in "From Mathlib".
- N03 — not repaired (untouched text): carried as N02.
- Question — answered: the citations of 6.1.6 and 6.1.9 now say "there for `K` algebraically closed of characteristic zero", and the parenthesis on 6.1.8 is gone.

## Verified sound

| Statement | Instances tried | Computed values (README side) | Library, source or direct computation | Result |
|---|---|---|---|---|
| §5.5 route: `discr` of the reduction is the reduction of `discr` when the leading coefficient survives | `Y² − (1+t)`; `Y² + Y + t` in characteristic 2; `tY² + 2Y + 1` (leading coefficient dies) | `4(1+t) ↦ 4`; `1 − 4t ↦ 1`; `4 − 4t ↦ 4` | `discr(Y² − 1) = 4`; `discr(Y² + Y) = 1`; `discr(2Y + 1) = 1 ≠ 4`: same `natDegree` fixes the matrix size and its row `(1, n)` | sound; hypothesis used |
| §5.5 route: nonzero `discr` gives separable, by `Polynomial.resultant_deriv` | `Y² − 1`, characteristic ≠ 2; `Y² + Y`, characteristic 2 (`f′ = 1`, degree below `n − 1`); degrees 0 and 1 | `(−1)¹ · 1 · 4 = −4`; `(−1)¹ · 1 · 1 = −1` | Sylvester determinant of `Y² − 1, 2Y` is `−4`; roots `±1` distinct; roots `0, 1` distinct; `resultant_deriv` needs `0 < degree`, degree 0 is the empty product | sound |
| "The pinned Mathlib stating neither" | search of the pinned Mathlib and Tau Ceti for a `discr` map lemma and a separability criterion from `discr` | none claimed | none found; Mathlib has `sylvester_map_map`, `resultant_eq_zero_iff` (natural degrees), which help and do not state either fact | true |
| "From Tau Ceti": right endpoint of the face of slope `σ` counts roots of order ≥ `−σ`, root `0` included | `tY² − Y + 1`, `σ = 0`; `Y(Y − 1)`, `σ = 0` | face `l = 0, u = 1`; face `l = 1, u = 2` | roots of order ≥ 0: `C` alone, 1; `0` and `1`, 2 (order > 0: the root `0`, 1 = `l`) | agrees with the declaration |
| §6.7, citation of 6.1.6 "there for `K` algebraically closed of characteristic zero" | `Y² − t` over `K = ℚ`; `Yᵖ − t` in characteristic `p` | README's hypothesis (all roots of unity in `K`) covers ℚ: orbit `± t^(1/2)`, size 2 | `Yᵖ − t` irreducible with a root in the Puiseux field needs a primitive `p`-th root of unity, absent in characteristic `p`: excluded by the hypothesis | the README's statement is the wider one and is sound |

The rows for the untouched statements stand as in the previous review, of `abb8baf`.

- Source locators checked against the text: 0 of 4 (Stanley's volume 2 not readable). None of the seeded sample's targets other than §5.5 lies in the changed passages; in §5.5 the only locators are the two into Stanley.
- Library declarations opened at the pin: `Polynomial.sylvesterDeriv`, `Polynomial.sylvesterDeriv_updateRow`, `Polynomial.sylvester_map_map`, `Polynomial.discr`, `Polynomial.resultant_deriv`, `Polynomial.resultant_eq_zero_iff` (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`); `Polynomial.card_filter_roots_map_le_realAddVal` and its companion for the left endpoint (`TauCeti/NumberTheory/NewtonPolygon/Puiseux.lean`); the four declarations named in C01.
- Cross-roadmap citations in the changed passages: none (the changed text cites §§4.3, 5.1, 5.2, 5.4 of this README, Mathlib and Tau Ceti), so there is no supplier-citation table. The mention of ProfiniteArithmetic in "From Tau Ceti" is untouched apart from line breaks.
- The record: no heading, layer or item removed or renumbered; `metadata.toml` has `core = true`, as on main; the change of L5 is recorded as `strengthened` ("the layer gains 5.5") in `goals/fingerprint-changes/EnumerativeCombinatorics.toml`, and the repository's fingerprint check reports no problem for this roadmap.
- Supplier-order check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 04537b094da9`.
- Elaboration of `Suggested.lean`: no error and no warning; the file is unchanged since `abb8baf`, so no statement to probe.
- Description: the line on this roadmap and "No section is removed or renumbered" agree with the head (two sections added, none removed, `Suggested.lean` unchanged). The files changed since `abb8baf` outside the folder come from the merge of main and from the pull request's other roadmap folders.

Overlap check: read NewtonPolygons, AffineLieAlgebras and FormalLagrangeInversion (main), and NoncommutativeRationalAndAlgebraicSeries and HadamardProductsAndDFiniteSeries (this pull request), as in the previous review; the change adds no object. NewtonPolygons owns the general polygon geometry and this roadmap its Laurent specialization; nothing has two owners. No other open pull request changes this folder.

Source independence: changed passages only; 3 passages compared with 0 sources (Stanley's volume 2 not readable), none shared with the library docstrings they cite; largest share FrenkelLoop, 10 of 18 locators; contents not compared (no layer added, removed or reordered).

Research link: L1–L3 and L7 are the formal-disc calculus that Frenkel (2007) uses for local Langlands for loop groups; L5 is the Newton–Puiseux theorem as in Mannaa–Coquand (2013); the new §§5.5 and 6.7 are the facts on Puiseux roots behind the theory of algebraic generating functions in Stanley (1999), §6.1. Rests on the README's sources; Stanley's text not read.

Scope: mainstream mathematics — the diff since `abb8baf` adds no section, target or source statement (repairs a review asked for); the two sections this pull request adds are stated in R. P. Stanley, *Enumerative Combinatorics*, volume 2, Cambridge University Press, 1999, §6.1 (venue from the README's entry; the book itself not read).

## Not verifiable

- Stanley, *Enumerative Combinatorics*, volume 2, Propositions 6.1.6, 6.1.8, 6.1.9 and Corollary 6.1.7, which the README's own References entry marks as not compared with the book: no legal copy was readable (the author's page carries volume 1 only; volume 2 is behind the publisher's paywall). This includes the new clauses "there for `K` algebraically closed of characteristic zero".

Automatic checks set aside as false positives: the one file changed outside the roadmap folders is the record of fingerprint changes under `goals/fingerprint-changes/`, which the repository's rules require of a pull request that changes existing sections.

## Source issues

- none

## For the human reviewers

- **Not tested.** The four locators into Stanley's volume 2 rest on the labels of the AxiomMath formalisation (`EnumerativeCombinatorics/AlgebraicSeries/`), as the References entry (`README.md`, lines 1254–1258) and the description both say; the book was not read by the author or by this review.
- **Licence.** The description says the pull request was written with that formalisation (Apache-2.0) at hand. This folder takes no Lean from it; `Suggested.lean` is unchanged.
- The pinned Tau Ceti is `f98bd9c`; four names on *In Tau Ceti* lines of untouched text are not found there (C01).
