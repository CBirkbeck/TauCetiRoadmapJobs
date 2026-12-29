Triage (claude) of REPORT-AsymptoticSpectra~1 at 449b063
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/AsymptoticSpectra/README.md` §2.3 (line 476) says
"Mathlib and Tau Ceti have no fractional chromatic number" and for that reason defines its own
`fracCliqueCover G`, the infimum of the totals of the fractional covers of the system of all finite
sets that vanish off the cliques of `G`, noting `fracCliqueCover G = χ_f(Gᶜ)`. §2.3
(`fracCliqueCover_spec`, `fracCliqueCover_mem_asymptoticSpectrum`), §2.4 (`asympRank_cohomLE`), the
Check on `C₅` and four declarations of `TauCetiRoadmap/AsymptoticSpectra/Suggested.lean` (lines
294–318) are stated through that definition. The roadmap files are unchanged between the commit the
reporter read (`ece7efb6978e`) and main.

Checked myself.

- The sentence is false for Tau Ceti at the pin of `lake-manifest.json` (Tau Ceti `9843f4fa61c9`).
  The pinned `TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Basic.lean` defines
  `SimpleGraph.IsFractionalColoring` (line 69: nonnegative weights on `Finset V`, vanishing off the
  independent sets, with total weight at least `1` on the sets through each vertex) and
  `SimpleGraph.fractionalChromaticNumber` (line 82: the `sInf` of the totals), with monotonicity
  under homomorphisms, invariance under isomorphism, the value `0` on an empty vertex type and
  `isFractionalColoring_iff_isFractionalCover` (line 116), which reads a fractional colouring as a
  `TauCeti.IsFractionalCover` of all vertex sets supported on cocliques. `Bounds.lean` and
  `Kneser.lean` beside it build on it. The file entered Tau Ceti by 5 December 2026; the roadmap
  was merged on 26 November 2026, so the sentence was true when written and became stale with the
  pin bump of 29 December (`5172bcd99`).
- The Mathlib half is true: no fractional colouring or fractional chromatic number occurs in the
  pinned Mathlib (search of the pinned sources). The Library survey of the README (line 824)
  asserts the absence only for pinned Mathlib and is not wrong; its Tau Ceti list does not mention
  the fractional chromatic number.
- The two definitions agree, by hand. With `S = id` on `Finset V`, the cover condition of the
  copied `IsFractionalCover` is "for every set `j` and every `e ∈ j`, the sets through `e` have
  weight at least `1`"; as `e ∈ {e}`, this is the condition for every vertex `e`. A set is a clique
  of `G` exactly when it is independent in `Gᶜ`. So the set of totals whose infimum is
  `fracCliqueCover G` is literally the set whose infimum is `Gᶜ.fractionalChromaticNumber`
  (both empty-type values are `0`). The mathematics of §2.3 and §2.4 is therefore not wrong; only
  the survey sentence and the resulting second definition are.
- No `fracCliqueCover` exists in the pinned Tau Ceti; the name occurs only in this roadmap's two
  files. `TauCetiRoadmap/CocliquesColouringsAndTheta/README.md` §5.1 plans
  `fractionalChromaticNumber` and states the same identity with AsymptoticSpectra 2.3; its §5.2
  takes attainment and duality from AsymptoticSpectra 2.3.

Read in the merged commit `96ad8b1` of Tau Ceti (newer than the pin; read as data, statements only):

- `SimpleGraph.IsFractionalClique y`: `y ≥ 0` with total at most `1` on every independent finset;
  `SimpleGraph.isFractionalClique_compl_iff` and `SimpleGraph.isFractionalColoring_compl_iff`
  restate both notions for `Gᶜ` through the cliques of `G`.
- `SimpleGraph.isGreatest_fractionalChromaticNumber`:
  `IsGreatest {t | ∃ y, G.IsFractionalClique y ∧ ∑ v, y v = t} G.fractionalChromaticNumber`. For
  `Gᶜ` this is the second conjunct of the pinned `fracCliqueCover_spec`.
- `TauCeti.fractionalChromaticNumber_compl_mem_asymptoticSpectrum`:
  `(fun G : FinGraph ↦ G.Gᶜ.fractionalChromaticNumber) ∈ asymptoticSpectrum cohomLE`, the pinned
  `fracCliqueCover_mem_asymptoticSpectrum` with the definition replaced.

Taken from the reporter, not checked: that `SimpleGraph.isLeast_fractionalChromaticNumber`
(attainment, the first conjunct of `fracCliqueCover_spec`) is on Tau Ceti main. It is not at the
pin and not in the commit above; the commit imports a module `Fractional/Attainment` and uses
`exists_isFractionalColoring_sum_eq` from it, which is consistent with the claim.

One point for whoever corrects the roadmap: CocliquesColouringsAndTheta 5.2 consumes
AsymptoticSpectra 2.3, so AsymptoticSpectra must not cite CocliquesColouringsAndTheta 5.1 as a
supplier (that would be a cycle). The definition is in pinned Tau Ceti, so it is cited as existing
library, as the README already does for `Matrix.exists_eq_mul_fin_rank`.

## Correction

Layer 2, `TauCetiRoadmap/AsymptoticSpectra/README.md`:

- §2.3, definition paragraph. Replace the sentence about Mathlib and Tau Ceti by: Mathlib has no
  fractional chromatic number; pinned Tau Ceti has `SimpleGraph.fractionalChromaticNumber`
  (`TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Basic.lean`), and the fractional clique
  cover number of `G` is `Gᶜ.fractionalChromaticNumber`: the fractional colourings of `Gᶜ` are
  exactly the fractional covers of the vertices supported on cliques of `G`. No new definition
  `fracCliqueCover` is introduced; the section keeps its title and its mathematics.
- §2.3 `fracCliqueCover_spec`, restated: the infimum defining `Gᶜ.fractionalChromaticNumber` is
  attained, and it is the largest `∑ v, y v` over `y ≥ 0` with `∑ v ∈ C, y v ≤ 1` for every clique
  `C` of `G` (in Tau Ceti: `SimpleGraph.isLeast_fractionalChromaticNumber` and
  `SimpleGraph.isGreatest_fractionalChromaticNumber` for `Gᶜ`). The route is unchanged.
- §2.3 `fracCliqueCover_mem_asymptoticSpectrum`, restated: `G ↦ Gᶜ.fractionalChromaticNumber` is a
  point of the asymptotic spectrum of graphs
  (`TauCeti.fractionalChromaticNumber_compl_mem_asymptoticSpectrum`).
- §2.4 `asympRank_cohomLE`, restated: `asympRank cohomLE G = G.Gᶜ.fractionalChromaticNumber`, and
  this is the largest value at `G` of a spectral point; the route's occurrences of
  `fracCliqueCover` read `χ_f` of the complement. The Check on `C₅` reads `χ_f(C₅ᶜ) = 5/2`, and
  the closing remark `Θ ≤ fracCliqueCover` reads `Θ(G) ≤ χ_f(Gᶜ)`.
- Library survey. Keep "no fractional chromatic number" for pinned Mathlib and add to the pinned
  Tau Ceti list: fractional colourings and `SimpleGraph.fractionalChromaticNumber`, with
  `n/α ≤ χ_f ≤ χ` and the Kneser characterisation.

`TauCetiRoadmap/AsymptoticSpectra/Suggested.lean`: drop the definition `fracCliqueCover` and state
`fracCliqueCover_spec`, `fracCliqueCover_mem_asymptoticSpectrum` and `asympRank_cohomLE` with
`Gᶜ.fractionalChromaticNumber` (resp. `G.Gᶜ.fractionalChromaticNumber`), importing the pinned
Tau Ceti module above. The file currently imports only Mathlib and copies its other Tau Ceti
definitions; whether the copied `IsFractionalCover` is still needed after the change is for the
correcting pull request to settle.

Consumer to keep consistent: `TauCetiRoadmap/CocliquesColouringsAndTheta/README.md` §5.1–5.2 cites
"the fractional clique cover number of AsymptoticSpectra 2.3" and an identity "by unfolding the two
definitions"; after the correction that identity is the definition itself, and the citation of
AsymptoticSpectra 2.3 for attainment and duality stays valid.
