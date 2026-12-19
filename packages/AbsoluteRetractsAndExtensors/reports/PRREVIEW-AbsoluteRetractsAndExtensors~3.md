# Review of AbsoluteRetractsAndExtensors (pull request #7209 at 9eb71ef)
**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 83 lines changed since `041d594`, and no finding remains. The one finding of the previous review is repaired: the characterisation of ANRs by controlled domination by simplicial complexes (§3.3) is now stated in `Suggested.lean` on Tau Ceti's realization with the metric topology, and the statement, its new definition and the changed README passages were checked and found true. One small correction is carried over (two locators still missing), there are no format notes, and nothing blocks. The human reviewers are asked about one thing, as before: Sakai's book, the source with the most locators, could not be read.

## C01 — §1.4 still has no source locator, and the citation of Hanner in §3.2 still has no theorem number

The open cover theorem of §3.1 now cites Hanner's Theorem 3.3. The product theorem of §1.4 (a countable product of nonempty metrizable spaces is an ANR exactly when every factor is an ANR and all but finitely many are ARs), a headline of the Summary, still cites nothing, and the domination theorem of §3.2 still cites "Hanner, the same paper" (line 396) without a number. A reader cannot check the hypotheses of either against a source. Sakai's Chapter 6, which the README already cites, is the natural place for the product theorem; the domination theorem has a number in Hanner's paper.

## Previous findings

- R01 — repaired: `metricRealizationTopology` and `isAbsoluteNeighborhoodRetract_iff_forall_isCoverDominatedBy_realization` are stated (`Suggested.lean` lines 225–243), the Tau Ceti module is imported, and the module docstring now says the characterisation of README 3.3 is stated.
- C01 — partly repaired: §3.1 reads "Hanner, *Some theorems on absolute neighborhood retracts*, Theorem 3.3, for separable spaces"; §1.4 has no locator and §3.2 reads "Hanner, the same paper". Written again as C01 above.
- N01 — repaired: the dominating ANR of Hanner's domination theorem is `Y : Type v`, and the docstring of `adjunctionSpace` says "The pushout is taken in `TopCat.{u}`, so `X` and `Y` lie in one universe."
- N02 — repaired: §1.2 reads "every closed ball of radius at least `0` and every open ball of positive radius in it".
- N03 — repaired: §3.4 reads "The cone of `X` is the mapping cylinder of the map from `X` to a point, so the cone of the empty space is a point."

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions: the distance gives the coarsest topology making coordinates continuous | `b` with support `S`, `Σ_S |a_v − b_v| < δ` | `Σ_S a_v > 1 − δ`, so `Σ_{v∉S} a_v < δ`; `d(a,b) < δ + δ`; conversely each coordinate is 1-Lipschitz for `d` | true | — |
| `metricRealizationTopology` (Lean) | `K.Realization` a subtype of `ι →₀ ℝ` | induced from the product topology on `ι → ℝ` by `a ↦ (v ↦ a v)`: the coarsest topology with continuous coordinates | agrees with the Conventions | — |
| 3.3 characterisation (README and Lean) | `X = Empty`; `X` nonempty; `ι` in `Type u` | `X = ∅`: needs `C(|K|, ∅)`, so `|K| = ∅`; `ι = PEmpty` gives the empty complex (every vertex of `ι` is a face, none exist). Nerve vertices: nonempty members, a subtype of `Set X : Type u`. Converse: `|K|_m` an ANR (AlgebraicTopology §8.11), then §3.2 | true; Dugundji 1958 Th. 14.3, printed p. 243, CW topology there | — |
| 3.3 characterisation, one-tactic probe | `simp` | no progress | not padding | — |
| 3.2 Hanner domination, `Y : Type v` | `Y` in a universe other than `X`'s | elaborated type: `∃ Y x, IsAbsoluteNeighborhoodRetract Y ∧ IsCoverDominatedBy X 𝒰 Y` with `Y : Type v`; the README has no universe bound | agree | — |
| 1.2 balls | closed, radius `0`; open, radius `0`; negative | `{x}`, a point, AR; `ball x 0 = ∅`, excluded by "positive"; `closedBall x r = ∅` for `r < 0`, excluded by "at least `0`" | true | — |
| 3.4 cone | `X = ∅` (a compact ANR) | mapping cylinder of `∅ → pt` is `pt`, an AR; suspension of `∅`: two points, an ANR | true | — |
| 4.3 route | weak realization named | `AbstractSimplicialComplex.Realization` carries the final topology of its closed simplices (its file's header) | true | — |
| 3.1 locator | Hanner, Theorem 3.3 | text not readable | not verified | Not verifiable |

The rows for the statements the change does not touch stand as in the previous review, of `041d594`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AlgebraicTopology §8.11 | yes (main) | yes | "the metric realization K_m on the same finite-support barycentric points" of a native abstract simplicial complex |
| 1.2 | AlgebraicTopology §8.11 | yes (main) | yes | Dugundji's extension theorem into convex subsets of normed spaces with values in the convex hull, which §1.2 names as its normed case; metric ANR and ANE and ANR⇔ANE for the consequences |
| 3.1 | AlgebraicTopology §8.11 | yes (main) | yes | the metric ANR definition and the "open-neighborhood" property of ANRs, used as: open subsets of ANRs are ANRs; ANR⇔ANE for the two-set extension step |
| 3.3 | AlgebraicTopology §8.11 | yes (main) | yes | nerve, metric realization, the realization is an ANR |
| 3.4 | AlgebraicTopology §8.11 | yes (main) | yes | the metric ANR and ANE definitions, ANR⇔ANE (extensions from closed subsets) and homeomorphism invariance; the union and adjunction statements themselves are §3.4's own |
| 4.3 | AlgebraicTopology §8.11 | yes (main) | yes | homotopy equivalence between the weak and the metric realization |

- Source locators checked against the text: 1. Dugundji 1958, Theorem 14.3 (`Dugundji58` lines 627–633, under the page whose printed number is 243, line 595); polytopes carry the CW topology (`Dugundji58` line 82).
- Library declarations opened at the pins: `AbstractSimplicialComplex` (`Mathlib/AlgebraicTopology/SimplicialComplex/Basic.lean`, with its field `singleton_mem`), `AbstractSimplicialComplex.Realization` and `standardGeometricComplex` (`TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Basic.lean`).
- Cross-roadmap citations resolved: AlgebraicTopology §8.11 on main. The sibling roadmaps of the pull request cite §3.3 of this one (HilbertSpaceManifolds, CellLikeMapsAndNearHomeomorphisms); the id and its subject are unchanged.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Nothing changes outside the pull request's five folders.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and nothing else. `#check @` of the three changed or new declarations was compared with the README: they agree.
- The pull request's title and description were read against this head: no sentence is contradicted (the import lists of the five `Suggested.lean` files are as the description says), and the repair removes or renumbers nothing.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds, MetrizationTheorems, PeanoContinuaAndHahnMazurkiewicz, WhiteheadTorsionAndSCobordism, TopologicalManifolds, AlgebraicTopology, ArcwiseConnectedness and GraphsOfSpaces, as in the previous review; the change adds one object, the metric topology on Tau Ceti's realization, whose owner is AlgebraicTopology §8.11 (cited; the Lean definition repeats it only so that §3.3 can be stated, as the module docstring says). Nothing else is shared.

Source independence: changed passages only: 2 passages (the characterisation of §3.3 and its Lean docstring) compared with 1 source (Dugundji 1958, Theorem 14.3), none shared; largest share Sakai, 12 of about 29 locators, whose text and contents could not be read; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 2, 3 and 5 (cover-controlled homotopies, Hanner's theorems, homotopy dense subsets) are the inputs of Toruńczyk's characterisation of ℓ²-manifolds (Toruńczyk, Fund. Math. 1978) and of the Hilbert-cube and ℓ² characterisations stated by the four sibling roadmaps. This rests on the README's Summary and §5.2.

Scope: mainstream mathematics — Dugundji, Pacific J. Math. 1 (1951) and Compositio Math. 13 (1958), both read from the journal's pages; Hanner, Ark. Mat. 1 (1951), Toruńczyk, Fund. Math. 101 (1978) and Sakai, Springer 2013, as the previous round verified through Crossref. No author matches the pull request's author.

## Not verifiable

- Hanner, Ark. Mat. 1 (1951), Theorem 3.3 (the new locator of §3.1): the publisher's page is paywalled and the Project Euclid copy refused the request, so the theorem number was not checked.
- Sakai, *Geometric Aspects of General Topology*, and van Mill, *Infinite-Dimensional Topology*: books with no open copy, as in the previous review.
- Toruńczyk, Fund. Math. 101 (1978): not readable from a host the sources service knows, as in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: Sakai, *Geometric Aspects of General Topology* (Springer 2013, with a second edition), carries 12 of about 29 README locators. Neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
