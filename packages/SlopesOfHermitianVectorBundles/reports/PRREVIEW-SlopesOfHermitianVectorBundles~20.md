# Review of SlopesOfHermitianVectorBundles (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `f0da4ff` found no finding. The change, which reaches the branch through a merge of main, rewrites the two passages on FaltingsFinitenessAndIsogenyTheoremsPartII (the Summary and the first paragraph of Downstream consumers) so that this roadmap is the supplier of the four slope statements; every section they cite states what is said of it, the consumer's contract agrees, and the constants were recomputed. There is one small correction (the next paragraph still names a gap of that consumer which no longer exists) and one format note carried from the previous review; the two facts for a human are unchanged.

## C01 — The paragraph on Bost's semistability still names a gap of FaltingsFinitenessAndIsogenyTheoremsPartII that this roadmap no longer has

In Downstream consumers (line 1427), "it is `gap:cubist-model-symmetric-ample` of FaltingsFinitenessAndIsogenyTheoremsPartII, addressed to ArakelovGeometryAndAbelianHeights §5.8" describes an earlier state: a reader who looks for that gap in the consumer finds nothing. FaltingsFinitenessAndIsogenyTheoremsPartII, on main and at this head, has no such token; its §2.3 *Needs* and its supplier contracts cite ArakelovGeometryAndAbelianHeights §5.10 (Cubist models of symmetric ample line bundles, README line 2204 at this head), which states the semistable model, the cubist Hermitian extension, the `L²`-metrised lattice `π_*ℒ` with its degree identity, and the isometric, generically irreducible theta-group action. The paragraph before it was brought up to date by this change; this sentence was not.

The smallest repair: replace the clause by "these are stated in ArakelovGeometryAndAbelianHeights §5.10, which FaltingsFinitenessAndIsogenyTheoremsPartII takes with 3.4 (ii)". This also removes the one gap token left in the README.

## N01 — The derivation of the canonical filtration is not in the file that 3.2 names

Carried from the previous review, unchanged at this head: in the Method label of 3.2 (line 523), "derived there from two statements on the degrees of sub-bundles" follows the locator `GroundTheory/HeightsAndTheta/Heights/Slopes.lean`, which only defines the statement; the derivation is `CanonicalFiltration.proof` in `GroundTheory/HeightsAndTheta/Heights/Slopes/PCanonicalFiltration.lean`. Naming that file would let a reader find it.

## Previous findings

The previous review (at `f0da4ff`) had no finding and no small correction.

- N01 (format note) — not repaired: "(`GroundTheory/HeightsAndTheta/Heights/Slopes.lean` (…`CanonicalFiltration.Statement`), derived there from two statements on the degrees of sub-bundles that it takes as hypotheses)"; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Summary and Downstream consumers: the constant of 4.5 (b2) "is `2·log r` for `r ≤ 2` and larger from `r = 3`" | `r = 1, 2, 3, 4` | `log r + (r(r−1)/2)·log 2`: `0`, `1.386`, `3.178`, `5.545`; `2·log r`: `0`, `1.386`, `2.197`, `2.773` | equal at `r = 1, 2`, larger from `r = 3`; the quoted `3.18` and `2.20` are right | none |
| Downstream consumers: "`μ̂_max(Sym^n Ē) ≤ n·(μ̂_max(Ē) + log r + (r(r − 1)/2)·log 2)` … for every rank `r ≥ 1` and every `n ≥ 0`" against 4.5 (b2) | `n = 0`; `r = 1`, `Ē = (ℤ, e^(−c)|·|)` | `n = 0`: `μ̂_max(Ō_K) = 0 ≤ 0`; `r = 1`: `Sym^n` is the `n`-th tensor power, `n·c ≤ n·(c + 0)`, equality | holds; the same statement and range as 4.5 (b2) (line 797) | none |
| "the metric-rescaling law (2.1)" against 2.1 and the consumer's wording (squared norms times `c₀` change `μ̂_max` by `−½·log c₀`) | `Ē = ℤ`, norm `e^(−c)|·|` | squared norm factor `c₀ = e^(−2c)`; 2.1: `μ̂_max(Ē(c)) = μ̂_max(Ē) + c`; consumer: `−½·log c₀ = c` | agree | none |
| "the bound `−h_Ē(e) ≤ μ̂_max(Ē)` (2.1) and its invariance under finite extension (3.5)" | trivial line over `ℤ`, `e = 1` | `−h(1) = 0 ≤ μ̂_max = 0` (the Check of 2.1); 3.5 states `μ̂_max(Ē_{O_L}) = μ̂_max(Ē)` and the bound for algebraic `x` | as stated in 2.1 (Corollary line, Route "1.4 (i)") and 3.5 | none |
| "the morphism inequality `μ̂_min(Ē) ≤ μ̂_max(F̄) + h(φ)` (2.4 (a), with the duality of 2.2 and the height of 1.3)" | `ℤ² → ℤ` first projection, standard metrics | `μ̂_min(ℤ²) = 0 ≤ μ̂_max(ℤ) + h(φ) = 0 + 0` | 2.4 (a) (line 410) is this inequality for nonzero `φ` | none |

The rows for the untouched statements stand as in the previous review, of `f0da4ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary; Downstream consumers, first paragraph | FaltingsFinitenessAndIsogenyTheoremsPartII (as consumer of 1.3, 1.3a, 2.1, 2.2, 2.4 (a), 3.5, 4.5 (b2)) | yes, on main and at this head: the *Needs* lines of its §§2.3 and 2.4 and its contract "From … ArakelovGeometryAndAbelianHeights and … SlopesOfHermitianVectorBundles" | yes: the contract quotes §2.1, §3.5, §4.5 (b2) with §1.3a, §2.4 (a) with §§2.2 and 1.3, and the rescaling of §2.1, with the same constant and ranges | a consumer citation; no supplier edge is added |

- Source locators checked against the text: 1 in the changed passage (Bost1996 line 827, Proposition A.4: a bound for symmetric powers with a constant depending only on the rank; printed p. 149, the extraction having one cover page before p. 115). The seeded sample falls in no changed passage (2.3, 3.5 and 4.4 are cited, not changed).
- Sections of this README cited by the changed passages and opened: 1.3, 1.3a, 2.1, 2.2, 2.4 (a), 3.5, 4.5 (b2); each exists and states what the passage says of it.
- Cross-roadmap citations resolved: FaltingsFinitenessAndIsogenyTheoremsPartII (README lines 290, 307, 437, 1140–1154, identical on main and at this head); ArakelovGeometryAndAbelianHeights §5.10 for C01.
- Record: the diff changes two paragraphs; no layer, section, statement, Check or Lean line is added, removed or renumbered. The two passages are main's text at this head (the change arrives by a merge of main), so the pull request's own diff of the folder does not contain them and its description has nothing to state about them.
- Automatic checks: the worker's checks all passed; my rerun passed every check except the count of files outside the folder (below). The dependency check printed `depcheck: 37 roadmaps, 168 edges, 0 problem(s)`: no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing, so there is no `#check` comparison and no one-tactic probe to make.
- The pull request's title and description: read against this head; nothing in them is contradicted by this change.

Overlap check: read FaltingsFinitenessAndIsogenyTheoremsPartII, ArakelovGeometryAndAbelianHeights (§5.10), AdelicHeightsAndSuccessiveMinima, ChowFormsAndHeightsOfSubvarieties, HeightsForLogSingularMetrics (the last three as in the previous reviews; the change touches no object shared with them); nothing newly shared: the four slope statements are owned here (2.1, 2.4, 3.5, 4.5) with their published homes named in the `*Corollary of:*` lines, and the consumer cites them here. No open pull request changes this roadmap or drops an id it cites.

Source independence: 2 changed passages compared with 1 source (changed passages only; Bost1996 at Proposition A.4), nothing shared beyond the formula; largest share of the locators Gaudron2008, as in the previous review; contents not compared, since the change adds, removes and reorders no layer.

Research link: Layers 2–4 are the slope method of Bost (1996, 2001), with the absolute Siegel lemma of Zhang (1995) in the form of Gaudron–Rémond (2013); Layer 6 states Chen's (2010) convergence of normalised maximal slopes; Layer 5, 1.2a and 6.7b are inputs of Alpöge's announced formal proof (2026) of GRH for Dirichlet L-functions. Rests on the README's Summary and References and on the texts read.

## Not verifiable

- 3.2, Method label: that the main theorems of the formal proof do not depend on its canonical-filtration statement; as in the previous review, the dependency closure was not computed. Not touched by this change.
- BostGilletSoule1994 (empty extraction) and the sources settled as uncertified: as in the previous review; not touched by this change.

Automatic checks set aside as false positives: the check that a pull request changes no file outside the roadmap folder under review counted 131 files, all of them in the other roadmap folders this pull request adds or revises or in the family's index; each has its own review, so nothing here changes a file that is not the pull request's own.

## Source issues

- none

## For the human reviewers

- Decision applied (sections whose published form now lives in a general roadmap): 1.3, 1.3a, 6.1 and 6.4 take their statements or routes from ArakelovGeometryAndAbelianHeights §§1A.1, 1.2a, BanachSpaceTheory B7.HermitianNorms and HeightsRationalPointsAndObstructions §5.17d.1, as the earlier reviews checked; this change touches none of them.
- Layer 5, 1.2a (iii), 2.4 (e) and 6.7b have [FormalProof] as their only source: a public Lean repository, published without a licence, with an announcement of 20 November 2026 (README References). Its dependency claims in 3.2 were not verified.
