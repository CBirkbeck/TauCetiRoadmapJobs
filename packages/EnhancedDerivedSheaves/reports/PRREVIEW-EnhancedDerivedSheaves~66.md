# Review of EnhancedDerivedSheaves (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 129 lines changed since `70f8b4d`. The previous review had no finding and one small correction, on the first "not statable" bullet of the `Suggested.lean` docstring; this head repairs it, and what the bullet now lists as missing is missing at the pinned Tau Ceti. The rest of the change (the new section E2.10, its consumer and supplier lines, the `core` key, the generated status files) arrives through the merge of `main` and is not this pull request's text. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous review, of head `70f8b4d`, had no finding. Its small correction C01 is repaired: the bullet now reads "lack the map from that coherent nerve to the dg nerve (Higher Algebra, Construction 1.3.1.16), cofibre and shift functors on a stable quasicategory … a presentability predicate for quasicategories", and no longer contradicts the later sentence on `SSet.IsStable`.

## Verified sound

| Statement | Instances tried | Values computed (README or Lean side / independent side) | Result |
| --- | --- | --- | --- |
| Docstring, Layers E0, 0, E1: no map from the coherent nerve of `TauCeti.DGSimplicialCategory` to the dg nerve at the pin | every Tau Ceti file naming `dgNerve`, searched for the simplicial nerve or `DGSimplicialCategory` | "lack the map" / no file names both; `DGSimplicialCategory` occurs only in `TauCeti/CategoryTheory/DG/Simplicial.lean` | true |
| Same bullet: locator "Higher Algebra, Construction 1.3.1.16" | the construction and the result that uses it | cited as the map `N(C_Δ) → N_dg(C)` / HA line 3232 defines it; Proposition 1.3.1.17 (HA line 3253) calls it `θ` and proves it an equivalence | agrees |
| Same bullet: no cofibre or shift functor, no triangulated homotopy category; "Higher Algebra, Theorem 1.1.2.14" | declarations of `TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`; HA at the theorem number | 31 top-level declarations: squares, `IsPullbackSquare`, `IsPushoutSquare`, `IsStable`, no functor / HA lines 484, 705: the homotopy category of a stable ∞-category is triangulated | true |
| Same bullet: no presentability predicate for quasicategories | `Presentable`, `Accessible` among declarations under `TauCeti/AlgebraicTopology/Quasicategory/` | none declared; `HasLimits.lean` and `CardinalFilteredColimit.lean` name presentable quasicategories in module docstrings only / "lack … a presentability predicate" | true |
| Same bullet against the later sentence on bar and cobar resolutions | the stability predicate, listed by both before | first bullet no longer lists it / later sentence: "are Tau Ceti's (`SSet.IsStable`)"; `class IsStable` in `Stable.lean` | consistent |
| §E2.10 (merged from `main`), Check on the discrete space `{a, b}` | `E = Δ[0]`, `A = B = Δ[1]` | unit on global sections `Δ[0] → Δ[1] × Δ[1]`: one object against four / stalks at a both A since `{a}` is least | agrees; not an equivalence on sections |
| §E2.10, Check that `core` alone does not detect equivalences | discrete category on `{0, 1}` into `Δ[1]` | cores: two points each / `Fun(Δ¹, −)`: two arrows against three | agrees |

The rows of the previous review for untouched statements stand as in that review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E2.10 | `GeneralizedCohomology` §G2.11 | yes, on main (`### 2.11 … (G2.11)`) | yes: the marked categorical simplicial model and its comparison, and left and right Kan extensions with their pointwise comma-category formulas | the section is main's text, brought in by the merge |

- The change since `70f8b4d`: this pull request's own change is five docstring lines of `Suggested.lean` (52–56). README §E2.10 with its Dependencies sentence, its consumer line and its supplier row, the `core = true` line of `metadata.toml`, and `PROGRESS.md` and `STATUS.md` come from `main`. Against `main` the folder differs by 40 lines, in `README.md` and `Suggested.lean` only.
- The record: no layer removed, retitled or added against the merge base (`b25317f`); no Lean declaration removed, added or restated.
- Source locators checked against the text: 2 (HA Construction 1.3.1.16, Theorem 1.1.2.14). The seeded sample (§§0.1–0.4) lies in text the change does not touch and stands as in the earlier full review.
- Library declarations opened at the Tau Ceti pin `f98bd9c`: `SSet.IsStable`, `IsPullbackSquare`, `IsPushoutSquare` (`Quasicategory/Stable.lean`), `SSet.HasColimitsOfSize` (`Quasicategory/HasLimits.lean`), `DGSimplicialCategory` (`CategoryTheory/DG/Simplicial.lean`), the declarations of `AlgebraicTopology/DGNerve/`.
- Cross-roadmap citations resolved: 1 (`GeneralizedCohomology` §G2.11, on main); `WrappedFukayaCategoriesDictionary` on main cites §E2.10 as the consumer line says.
- Pull request text: "EnhancedDerivedSheaves: E5:spectra-comparison → 2. … The `Suggested.lean` docstring describes what the current pins lack" agrees with this head. No file outside `TauCetiRoadmap/` and the pull request's fingerprint record differs from `main`. `metadata.toml` has `core = true`.
- Overlaps: the open E1.6 revision still conflicts with this head in this folder and is covered by the description's merge-order paragraph; no cited id is dropped anywhere, and this pull request drops none of this roadmap's ids.
- Automatic checks: all passed. Dependency check: `depcheck: 106 roadmaps, 474 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else; no declaration changed, so the elaborated types stand as in the previous review.
- Filed text: none found.

Overlap check: read QuasicoherentSheavesOnPrestacks, PresentableNCategories, DerivedInfinityCategories, PresheavesAndCompletions (open), DerivedModuleAlgebra, AnalyticStacks, DiamondEtaleCohomology (main); this pull request's change adds no object; nothing shared.

Source independence: 2 passages compared (changed passages only) with 1 source, none shared: the rewritten docstring bullet against HA Construction 1.3.1.16 and Theorem 1.1.2.14, which it names by number and by a phrase of under a dozen words each; largest share in the changed passages HA, 2 of 2 locators; contents not compared, since this pull request adds, removes or reorders no layer.

Research link: the changed layer states Lurie's identification of `D(R)` with `HR`-module spectra (Higher Algebra, 2017, Theorem 7.1.2.13) and its comparison with symmetric spectra (Nikolaus–Scholze, 2018, Theorem A.7); the README names PrismaticCohomology, HabiroRings, RefinedTraceMethods and StableHomotopyKTheory among its consumers. Rests on the README and on HA as read.

Scope: mainstream mathematics — Lurie, Higher Topos Theory (Princeton University Press, 2009); Bhatt–Scholze, Invent. Math. 209 (2017); Nikolaus–Scholze, Acta Math. 221 (2018): publishers and volumes read from Crossref. Bhatt–Scholze, Astérisque 369 (2015), as the README gives it. Higher Algebra is an author manuscript, used with these. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report could not be made for this head, so they were not compared.
- The description's tree-wide section-checker counts: they concern every folder of the pull request, and only this folder's section check was run.
- Bhatt–Scholze, Astérisque 369: the volume and year are the README's; the publisher's page was not read.

## Source issues

- none

## For the human reviewers

- none
