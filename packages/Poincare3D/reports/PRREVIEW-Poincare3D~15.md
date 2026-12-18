# Review of Poincare3D (pull request #7019 at 4905b70)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `635f4b1`, whose subject is the pull request's title and description as they now stand. The folder is identical to the head the previous review accepted, and its whole change against `main` is still one line: the Dependencies paragraph of Layer 9 names MinimalSurfaces §6.3b for 9.5. The title, the opening paragraph, the row on this roadmap, the list of what is left out and the paragraph on the checks agree with the head. Accepted: no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (at `635f4b1`) had no finding, no small correction and no format note. The folder has not changed since.
- The format note of an earlier review stays repaired: "Layer 1; AlgebraicTopology based-loop inputs; DifferentialGeometry smoothing; Riemannian area calculus; PDE/GMT weak compactness; MinimalSurfaces §6.3b (for 9.5)." (README line 1146).

## Verified sound

**Adversarial table.** The change since `635f4b1` touches no statement of this folder. The rows cover the statement the description's row on this roadmap cites (9.5) and the sentences of the title and description, each against the head.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 9.5 inequality `A′ ≤ −4π − (ρ/2)A`, cited by the changed Dependencies line | `S²×S¹`, slice of radius `r` under Ricci flow: `r² = r₀² − 2t`, `R = 2/r²`, `ρ = R` | `A = 4πr²`, `A′ = −8π`; right side `−4π − (1/r²)·4πr² = −8π` | equality; constant and factor sharp | none |
| Description row "names MinimalSurfaces §6.3b for 9.5, as the *Needs* line of 9.5 does" | README lines 1098–1099 (Needs of 9.5) and 1146; Needs lines of 9.1–9.4, 9.6 (lines 956, 987, 1028, 1063, 1133) | §6.3b occurs in the Needs of 9.5 only; diff against `main` is that one line (1 insertion, 1 deletion) | true | none |
| Title "fifteen roadmaps (fourteen left open by their last reviews)" | roadmap folders in the diff against `main`; rows of the table | 15 folders (17 files: 15 READMEs, 2 Lean files); 15 rows; one row (PolynomialsOverFiniteFields) says it comes from another review: 14 + 1 | true | none |
| "Nothing here changes what a target states" (for this folder) | headings, layers, Lean declarations at merge base `cb36662` and head | 15 layers on both sides, 0 headings and 0 declarations removed, added or restated; `Suggested.lean` identical | true | none |
| "Left out: SolvingPolynomialEquationsByRadicals" | diff against `main` restricted to that folder | empty: the two commits that touched it (`635f4b1`, `a924dd1`) cancel | true | none |
| "The edits of the two `Suggested.lean` files are all inside docstrings" | the Lean hunks of GraphDirectedSystemsAndSchiefsTheorem (4) and PolynomialsOverFiniteFields (1) | 5 hunks: 1 in a module docstring, 4 in declaration docstrings; 0 in a signature or proof | true | none |

The rows of the previous review for the untouched statements (the headlines 13.1, 14.1, 15.1, 15.2, the locators of 9.5) stand as in the previous review, of `635f4b1`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 9 Dependencies (for 9.5) | MinimalSurfaces §6.3b | yes: "6.3b Branched minimal immersions of Riemann surfaces", on main and at this head (its README line 1428) | yes: branched minimal immersions of a Riemann surface into a Riemannian `m`-manifold, `m ≥ 3`, with their branch points | at this head this pull request appends "2.1 and the Examples of MS8 (Checks only)" to §6.3b's *Needs* line; its statement is unchanged |

- The folder's diff since `635f4b1` is empty; against `main` it is one line of the README. No section, target or source is added, so the scope check is not repeated.
- Pull request text: the title, the opening paragraph, the row on this roadmap, the rows of the five folders that changed since `635f4b1` (DGAInfinity, GraphDirectedSystemsAndSchiefsTheorem, PCurvature, PolynomialsOverFiniteFields and this roadmap's supplier MinimalSurfaces, each read in its diff against `main`), the "Left out" list and the "Checks run" paragraph were read against the head. No sentence is contradicted; no section, headline, declaration or supplier of this folder is removed, renumbered or added, so nothing is left unstated.
- Seeded sample: no sampled target lies in changed text (there is none). The README flags no locator as unverified.
- Cross-roadmap citations resolved: 1 (MinimalSurfaces §6.3b, on main and at this head). Source locators read this round: 0 (no changed passage has one).
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings only (lines 37, 48, 69, 75). The elaborated types of the five declarations are those the previous review compared with the README; the file is unchanged.
- Dependency check: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line. All automatic checks passed.
- The meta pull request that marks the core roadmaps also changes this folder; the two heads merge cleanly, and the description's merge-order paragraph lists it for this folder.
- Downstream use: not required for an incremental re-review; 9.6 and the extinction of Layer 11, which 9.5 feeds, are untouched.

Overlap check: read MinimalSurfacesInThreeManifolds, DiffeomorphismGroupsOfThreeManifolds, ScalarCurvatureAndHyperbolicVolume (open) and SingularRicciFlows, RicciFlow, RiemannianGeometry (main). Branched minimal immersions: owner MinimalSurfaces §6.3b, cited here. Filling area, discs under `π₂ = 0` and least sphere area: owner Poincare3D 9.2, 9.3, 9.5, cited by section from MinimalSurfacesInThreeManifolds and SingularRicciFlows. Nothing else shared.

Source independence: changed passages only. The folder has no changed passage since `635f4b1`, so 0 passages were compared; the one line changed against `main` is a list of supplier sections with no source wording. Largest share of the locators: Morgan–Tian. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap carries out Perelman's proof of the Poincaré conjecture (preprints 2002–03) as Morgan and Tian (2007) write it; 9.5, which the changed line cites, is their Lemmas 18.10–18.11, the `π₂` step of finite extinction. Rests on the README's summary and references and on Morgan–Tian Chapter 18 as read.

Scope: mainstream mathematics — Morgan and Tian, *Ricci Flow and the Poincaré Conjecture*, Clay Mathematics Monographs 3 (AMS and Clay Mathematics Institute, 2007), states every headline target; the series, volume and publishers were read on the published text's own cover; Perelman's arXiv preprints are taken up by that monograph and by Kleiner–Lott, Geometry & Topology 12 (2008).

## Not verifiable

- Nothing the change touches. Hildebrandt (1969), cited in untouched 9.3, is paywalled and cited by its locator alone.

## Source issues

- none

## For the human reviewers

- none
