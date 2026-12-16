# Review of ModularDataClassificationCertificates (pull request #6418 at 0ea6730)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `7d9f556`. The change is confined to the closing paragraph and the *Needs:* line of §3.3.5: the adapter this roadmap owns is now described as the comparison of its numerical eigencharacters with based-ring formal codegrees, and abstract integrality of formal codegrees is cited from BasedRingsAndFusionGradings §4.2, which this pull request adds. The cited section exists and states what is used, the identity `f_m = δ/d_m²` agrees with its definition, no cycle arises, and the folder is accepted. One small correction (the description does not say that §3.3.5 gains a supplier) and one format note, neither blocking; one point for the human reviewers.

## C01 — The description does not say that §3.3.5 gains a supplier

A reader of the description learns only that the pull request "clarifies the codegree adapter in ModularDataClassificationCertificates 3.3". The head does more than reword: the *Needs:* line of §3.3.5 now cites BasedRingsAndFusionGradings §4.2, so a roadmap on `main` acquires a dependency on a roadmap that this same pull request adds, and the two folders can no longer be merged separately. Text that would be right: "…and in ModularDataClassificationCertificates §3.3.5 cites the new BasedRingsAndFusionGradings §4.2 for algebraic integrality of formal codegrees, keeping the numerical eigencharacter/codegree comparison in §3.3.5."

## N01 — The closing list of suppliers does not name the new one

"Ownership, references and credits" names SubspaceTheorem §8.2, MetaplecticAutomorphicForms §4.7 and BraidedFusionAndModularData as suppliers, but not BasedRingsAndFusionGradings §4.2, which the *Needs:* line of §3.3.5 now cites. A sentence there would let a reader find every supplier in one place.

## Previous findings

- none: the previous review of this folder had no findings, small corrections or format notes outstanding.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3.5: `f_m = Σ_i χ_m(i)χ_m(i*) = δ/d_m²` is the formal codegree of BasedRingsAndFusionGradings §4.2 for the character χ_m | Fibonacci data, r=2: d=(1,φ), S=[[1,φ],[φ,−1]], self-dual | δ=1+φ²=(5+√5)/2; f_0=1+φ²=(5+√5)/2; f_1=(φ²+1)/φ²=3−φ=(5−√5)/2; §4.2's z_E scalar on a one-dimensional E: Σ_i χ(b_i)χ(b_i*), same values | agree; both algebraic integers (roots of x²−5x+5) | none |
| §3.3.5: same identity, pointed case | ℤ/2 semion data, r=2: d=(1,1), S=[[1,1],[1,−1]] | δ=2; f_0=1+1=2; f_1=1+1=2; δ/d_m²=2, 2 | agree; equals the group order, as for a group ring | none |
| §3.3.5: `x_m=d_m²/δ` is a P-unit with Σ_m x_m=1 (the statement resting on the cited integrality) | Fibonacci; ℤ/2 | Fibonacci: x=(1/δ, φ²/δ), sum (1+φ²)/δ=1; N(δ)=5, so P ⊇ primes over 5; x_m·f_m=1 with f_m integral. ℤ/2: x=(1/2,1/2), P ⊇ primes over 2 | holds; without δ's support in P, x_0=1/δ is not a unit (negative control) | none |
| §3.3.5: integrality of f_m does not depend on the new citation alone | the paragraph's own route | χ_m(i) is an eigenvalue of an integer matrix, hence integral; f_m is a sum of products of such | the section's derivation stands; §4.2 gives the same conclusion for abstract based rings, and the comparison is owned here as the text says | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3.5 | BasedRingsAndFusionGradings §4.2 (added by this pull request) | yes, "4.2 Formal codegrees and categorical characters" | yes: defines `z_E=Σ_i Tr_E(b_i)b_(i*)`, its scalar f_E as the formal codegree, and lists algebraic integrality among what is proved, for a finite based ring with no categorical realization | that roadmap's scope paragraph hands the numerical eigencharacter/codegree and ideal-support adapters back to §3.3 here; one owner each |
| 3.3.5 | SubspaceTheorem §8.2 (on `main`; citation unchanged by this pull request) | yes, "8.2 The unit equation in `n` variables" | yes: `finite_setOf_sum_unit_eq_one`, for `a : ι → K` and a finite set S of primes of `𝓞 K`, finitely many `x` with every `x i ∈ S.unit K` and `TauCeti.IsNondegenerateSolution a x`; §3.3.5 uses `ι = Fin r`, all coefficients 1, S = P | the predicate (sum 1, no vanishing nonempty subsum) is declared in the pinned Tau Ceti; positive coordinates summing to 1 satisfy it, as §3.3.5 says |

- Source locators checked against a text this round: 0. The changed passages add or change no source locator, and the targets of the seeded sample (1.1–1.3, 2.1–2.2, 3.1–3.3 as headings) fall in no changed sentence.
- Library declarations opened at the pins: none new; a search of the pinned Mathlib and Tau Ceti for formal codegrees finds no such object, so the citation is of a roadmap section, not a library duplicate.
- Cross-roadmap citations resolved: 2 (the rows above). On `main` no roadmap other than this one mentions formal codegrees in this sense; among open pull requests only this one.
- Record: against the merge base no heading, layer, item, Check or Lean declaration is removed, renumbered or retitled; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. BasedRingsAndFusionGradings §4.2 needs PivotalSpherical and BraidedFusionAndModularData, neither of which cites this roadmap, and BasedRingsAndFusionGradings names §3.3 here only in its scope paragraph, as the owner of the adapters.
- Automatic checks: all passed at this head; the one note of form (a bare `import Mathlib`) is not a remark.
- Elaboration of `Suggested.lean`: nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else.
- No file changed outside the pull request's own eight roadmap folders; the other open pull request that changes this folder (#5417) merges cleanly with this head.

Overlap check: read QuantumGroupModularData (main), HopfBraidingAndDoubles (open), BraidedFusionAndModularData (main and as revised by this pull request), and BasedRingsAndFusionGradings (this pull request); the third list is empty. Formal codegrees and their abstract integrality: BasedRingsAndFusionGradings §4.2. The numerical eigencharacter/codegree comparison and ideal-support transport: §3.3.5 here. Trace S-matrix, Verlinde formula and SL₂(ℤ) presentation: BraidedFusionAndModularData, cited here. Nothing is owned twice.

Source independence: changed passages only: 2 passages compared (the closing paragraph and the *Needs:* line of §3.3.5) with 0 sources, since neither states or paraphrases a source and no locator is added; largest share Ng–Rowell–Wen v2 (not recounted, its text not read); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the rank ≤ 12 lists of Ng–Rowell–Wen (2023); 2.2 the integral reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 3.3.5 reduces a fusion bound to Evertse's S-unit theorem (1984), after the rank-finiteness of Bruillard–Ng–Rowell–Wang (arXiv:1310.7050). Rests on the README.

## Not verifiable

- Ostrik's Lemmas 2.3 and 2.6, which BasedRingsAndFusionGradings §4.2 gives as its source for integrality of formal codegrees: not read here; that folder has its own review. The integrality used in §3.3.5 was instead rederived as in the table.
- The targets of the seeded sample lie in text unchanged from `main`; not reread.
- The description's sentences on the other seven folders and on its validation runs: each folder has its own review; the runs were not reproduced beyond the elaboration and dependency check reported above.

## Source issues

- none

## For the human reviewers

- `TauCetiRoadmap/ModularDataClassificationCertificates/README.md` §3.3.5 (on `main`) now names as a supplier BasedRingsAndFusionGradings, which is not on `main` but is added by this same pull request; the two can only merge together.
- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the locators, was not read; no locator into it changed.
