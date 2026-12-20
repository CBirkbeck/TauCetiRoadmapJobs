# Review of HadamardProductsAndDFiniteSeries (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** An incremental re-review of the 59 lines changed since `abb8baf`. Accepted: the previous review had no finding, and each of its small corrections that was asked of this pull request is repaired (the iterated derivative is now the Lean statement of 3.2 and its route closes; the span form is related to DiophantineApproximationAndTranscendence §5.1; the description names all four additions; the supplier lists carry the library names). The new locator for the normal form of 2.3 was read in the text and supports the statement. There are three small corrections, none blocking, one of them carried and not asked of this pull request, and no format note. Left for a human: the locators into Stanley's Volume 2 still rest on a text nobody in this review could read.

## C01 — The scope section hands walks with a set of steps to TransferMatrixMethod, which states nothing about them

A reader who follows the new boundary sentence "walks with a set of steps are a subject of TransferMatrixMethod" (scope section, line 876) finds no such walks there. That roadmap is an open pull request; at its head its walks are those of a weighted digraph, counted by powers of the adjacency matrix (its Layer 1 and §2.1), and its text has no walk in `ℕ^σ` with a prescribed set of steps and no lattice path. No roadmap on `main` or at an open head states them either. NoncommutativeRationalAndAlgebraicSeries and PlaneTreesAndDissections, in this pull request, make the same attribution.

The smallest change is to say that such walks are outside this roadmap and stated by no roadmap yet, or to drop the half sentence: this roadmap neither uses nor needs them.

## C02 — The description's sentence on EC1 pages is the reverse of what this folder does

The description says "EC1 pages are those of the author's version of 15 July 2011, not of the printed second edition". This README says the opposite for itself: its page numbers for [EC1] are "those of the Cambridge University Press books", with `p. 464` for the start of Chapter 4 and `p. 471` for Proposition 4.2.5, and only the new Exercise 2(b) is given by the author's version (p. 605, which is right). The two pages are indeed not the author's version: its table of contents puts §4.2 on p. 539.

Text that would be right in the description: "EC1 pages are those of the author's version of 15 July 2011, except in HadamardProductsAndDFiniteSeries, which cites §4.2 by the printed second edition and says so in its References".

## C03 — Untouched text, carried from the previous review and not asked of this pull request: two items the pinned Tau Ceti proves carry no declaration name

`PowerSeries.isDFinite_iff_pRecursive` and `PowerSeries.isDFinite_derivative_iff` (both in `TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean` at the pin) are the equivalence of 5.1 and contain the integration item of 5.2. Neither item has a line `*In Tau Ceti:*`, and `PowerSeries.isDFinite_iff_isPRecursive` is still restated with `sorry` in `Suggested.lean`. In a separate change the two items would each name the declaration, keeping their statements, and the restated headline would leave the Lean file.

## Previous findings

The previous review, of `abb8baf`, had no finding (R). Its small corrections, format note and question:

- C01 (span form also in DiophantineApproximationAndTranscendence §5.1) — repaired: "§5.1 there also states, for a subfield `k` of `ℂ` and `f ∈ ℂ⟦z⟧`, that D-finiteness over `k` is the finite-dimensionality of the `k(z)`-span … 5.3 here proves that equivalence for coefficient field and base field equal."
- C02 (iterated derivatives claimed, first derivative stated) — repaired: `PowerSeries.iterate_derivative_mem_adjoin … (i : ℕ)` concludes for `(d⁄dX)^[i] f`; the route adds that the derivation maps `K(X)(f)` to itself.
- C03 (description omitted two additions) — repaired: "§§3.2, 5.3 (…), the inhomogeneous order bound of Thm 6.4.6, and the normal form `Q(0) ≠ 0` in several variables."
- C04 (two items the pin proves carry no declaration name) — not repaired, and not asked of this pull request: written again as C03 above.
- N01 (supplier lists and pinned names) — repaired: "From Tau Ceti" has `PowerSeries.isDFinite_iff_not_linearIndependent`, "From Mathlib" has the degree and localization entries, three `#check` lines added, and the opening now says "Further targets".
- Question (locator of the normal form) — answered: 2.3 now cites "[EC1, Chapter 4, Exercise 2(b), over `ℂ`; EC2, proof of Theorem 6.3.3, uses it]"; the first half is verified below.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 iterated derivatives in `K(X)(f)` (changed) | `i = 0`; `B = (1 − 4X)^{−1/2}`, `i = 1, 2`; route | `i = 0`: `f ∈ K(X)(f)`. `B′ = 2B/(1 − 4X)`; `B″ = 12B/(1 − 4X)²`: coefficients `12, 120` on both sides (`2·6`, `6·20`; `12·(2 + 8)`) | true; `D(K(X)[f]) ⊂ K(X)[f]` since `D` preserves `K(X)` and `Df ∈ K(X)(f)` | none |
| 2.3 denominators with nonzero constant term (locator changed) | EC1 Chapter 4, Exercise 2(b) read; `F = 1`, `Q = P = xy` | exercise: a series over `ℂ` equal to `P/Q`, `P, Q` coprime, has `Q(0, …, 0) ≠ 0`; coprime pair of `F = 1` is `1, 1` | source supports the statement; "over `ℂ`" is the right qualifier | none |
| 5.3 span form, as the scope sentence now describes it | DiophantineApproximationAndTranscendence §5.1 on `main` | there: subfield `k ⊂ ℂ`, `f ∈ ℂ[[z]]`, `k(z)`-span; here `RatFunc K`, `f : K⟦X⟧` | the new sentence is accurate | none |

The rows for untouched statements stand as in the previous review, of `abb8baf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, boundary bullet | DiophantineApproximationAndTranscendence §5.1 | yes, on `main` | yes: the span form for a subfield of `ℂ` | boundary, no supply edge |
| Scope, boundary bullet | PlaneTreesAndDissections (plane `S`-trees and encodings) | yes, this pull request's own folder; overview and Layer 2 | yes | boundary, no supply edge |
| Scope, boundary bullet | TransferMatrixMethod (walks with a set of steps) | open pull request, a new roadmap | no: digraph walks only | C01; boundary, no supply edge |
| Scope, boundary bullet | NoncommutativeRationalAndAlgebraicSeries (noncommuting variables, specialization at `1`, diagonal theorem not a target) | yes, this pull request's own folder; §3.1, §3.4 | yes: §3.4 says "here it is not a target" | boundary, no supply edge |

- Source locators checked against the text: 1 new locator (EC1, author's version of 15 July 2011, Chapter 4, Exercise 2(b), printed p. 605: the page number is the foot of the page that opens with the chapter's exercises); the contents page of the same version read for C02. 0 of the EC2 locators.
- Library declarations opened at the pin: Tau Ceti `PowerSeries.isDFinite_iff_not_linearIndependent`, `isDFinite_derivative_iff`, `isDFinite_iff_pRecursive` (`TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean`); the three new `#check` lines (`minpoly`, `Localization.AtPrime`, `PowerSeries.isDFinite_iff_not_linearIndependent`) elaborate.
- Record: no layer or section removed or renumbered since `abb8baf`; one Lean declaration renamed and strengthened (`derivative_mem_adjoin` to `iterate_derivative_mem_adjoin`, a declaration this pull request itself added), none removed.
- `metadata.toml` at this head has `topic = "math.CO"` and `core = true`, as on `main`.
- Automatic checks: all pass but the one on changes outside the folder (set aside below). Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04537b094da9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HadamardProductsAndDFiniteSeries/Suggested.lean`: 37 `sorry` warnings, no error, no `set_option`. One-tactic probe on the changed theorem (`rfl`, `simp`, `infer_instance`, `exact IntermediateField.subset_adjoin …`, `simpa using IntermediateField.mem_adjoin_simple_self …`): none closes. Its elaborated type has `[Field K]`, `[CharZero K]`, `hf` and `(i : ℕ)`, as the README item has.
- The pull request's record of changed sections classifies this folder's 2.3 and 6.2 as strengthened and 17 further sections as editorial; recomputed, those 17 change by the opening material only, so the classification is right.
- Pull request text: title and description read against the head; one sentence wrong for this folder (C02).

Overlap check: read HypergeometricTermsAndCreativeTelescoping, DiophantineApproximationAndTranscendencePartII, FormalLagrangeInversion (as in the previous review; the change adds no object), DiophantineApproximationAndTranscendence §5.1, PlaneTreesAndDissections, NoncommutativeRationalAndAlgebraicSeries and TransferMatrixMethod at its open head; one shared statement, the span characterization, owned for a subfield of `ℂ` by DiophantineApproximationAndTranscendence §5.1 and for `k = K` here, now said in the scope section; no other open pull request changes this folder.

Source independence: changed passages only: 3 passages (the normal-form item of 2.3, the derivative item and the end of the route of 3.2) compared with 1 source (EC1, author's version), none shared; largest share EC2, 41 of 72 locators, whose text and contents could not be read; arrangement not compared (no layer added, removed or reordered).

Research link: the closure theorems are those of holonomic function theory as Flajolet–Sedgewick 2009 (Definition B.1, Theorem B.2, Note B.12, crediting Stanley and Lipshitz) and Stanley 2023 (Ch. 6) state them; DiophantineApproximationAndTranscendence §5.1 uses the same D-finite series for Siegel's E- and G-functions. Rests on the README's overview and on FS.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics 1–2 (Cambridge University Press, 2nd eds. 2012 and 2023) and Flajolet–Sedgewick (CUP 2009) state the headline closure theorems; EC1 read in the author's posted version, EC2's 2023 release on the author's page; the publisher's pages did not load.

## Not verifiable

- EC2 (Stanley, Volume 2, 2nd ed.): every locator, including "proof of Theorem 6.3.3, uses it" in 2.3 and (6.12), p. 183 in 3.2. No legal copy: not in the sources cache, not on the author's page.
- The printed Cambridge pages of EC1 (`p. 464`, `p. 471`): the printed book was not read; only that they are not the pages of the author's version.
- The year of EC2's second edition: the author's page announces availability from 17 August 2023 and labels its errata "second edition (2024)"; the publisher's page returned an error.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the record file under `goals/fingerprint-changes/`, which the repository's own rule requires of any pull request that changes a section, and whose entries for this folder are right.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC2 carries 41 of the README's 72 source locators; its text and contents page could not be read, and the description says the EC2 citations "rest on Axiom's labels and the colleague's locators".
- **Licence.** The description says the pull request's roadmaps were written with AxiomMath/EnumerativeCombinatorics (Apache-2.0) read for how objects are used. This folder's eleven added declarations were not compared with that repository.
