# Review of WeisfeilerLemanAndFractionalIsomorphism (pull request #3372 at b0dbd2d)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 63 lines changed since `2c1f60c`: the new "Prior formalization" paragraph, the five "Prior work" clauses at 1.1, 1.2, 2.1, 2.3 and 2.4, and `core = true`. No statement changed, and every claim the new text makes about the three google-deepmind repositories was read in their files and holds. There is one small correction (carried over: the source lines of 2.3 and 2.4) and one format note, neither blocking; one licence question is left for a human.

## C01 — The source lines of 2.3 and 2.4 still cite statements over all test graphs for results stated with a bound on the number of vertices

Carried from the previous review; the change extended both source lines with a "Prior work" clause and left this as it was. Statement 2.4 bounds the test graphs by `max(|V(G)|, |V(H)|)` vertices and 2.3 by `k`, while "Source: [DGR, §1], attributing the theorem to Lovász (1967)" (line 354) and "the key step of Lovász's proof as described in [DJR, §3 …]" (line 330) point to passages about all finite test graphs (DGR line 43–46; DJR line 432–435). A reader who opens the locator does not find the bounded statement. Both bounded statements are true and the routes prove them, so one clause in each source line is enough, for instance "stated there for all test graphs; the bound on the number of vertices comes from the route below". The new text makes this easier to say for 2.4: the formalization it now credits does carry a bound.

## N01 — The three new repository entries give no commit, unlike the four older ones

The entries for cslib-frontier, atlas-lean, ilg-wl and lean-pool each say "read at commit …"; those for formal-papers-2021, formal-papers-2022 and formal-papers (lines 510, 524, 533) do not, although the pull request's description has them (44d59df0, a21e8204, 6fbdced1). These repositories change often (the last was pushed to on the day of this review), so declaration and file names such as `theorem_2_graph` in `FTreeEquitable.lean` may move. Adding "read at commit …" to each of the three entries would keep the paragraph checkable.

## Previous findings

- The previous review (of `2c1f60c`) accepted with no finding, so there is no R-numbered point to account for. Its one small correction, C01, is not repaired and is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.4 Lovász, against the credited `lovasz_isomorphism_theorem` (bound `min`, nonempty graphs) | nonempty `G`, `H` with `|V| ≠ |W|`; `|V| = |W|`; empty vs one point | `hom(K₁, G) = |V|`, `hom(K₁, H) = |W|`, and `1 ≤ min`, so unequal orders are separated; equal orders: `min = max`; empty vs point: `min = 0`, only `Fin 0`, counts `1 = 1` | "stronger bound" true on nonempty graphs; consistent with the Check of 2.4 that `min` fails with an empty type | none |
| 2.3, against the credited pair of theorems (test graphs on `Fin n`, `n > 0`) | `F` on `Fin 0` | `hom = inj = 1` into `G` and into `H`, so the empty test graph adds no condition on either side | the credited statements give 2.3 for every `k`; README's "`n > 0`" is accurate | none |
| 1.1, 1.2, 2.1 against `theorem_2_graph` | shape of `X`; ftree with a symmetric pair of tuples | there `X : Matrix β α ℝ`, `X * adjMatrix A = adjMatrix B * X`: the transpose of `A_G X = X A_H`; tuples `(u,v)`, `(v,u)` make a 4-cycle `u, c₁, v, c₂` in the factor graph, so an ftree has one tuple per edge | "another encoding" and "oriented trees" accurate | none |

The rows for the untouched statements stand as in the previous review, of `2c1f60c`.

- External claims checked in the repositories (default branch, read on 2026-12-25): formal-papers-2021, `other/lipics-mfcs-2021-27/Papers/lipics_mfcs_2021_27/FTreeEquitable.lean` line 1478 (`theorem_2_graph`, a `List.TFAE` of the five conditions the README lists, under `IsGraphStructure` on both sides) and `Defs.lean` lines 307, 320, 331, 522, 532, 552 (`IsGraphStructure` symmetric and irreflexive; `factorGraph` on `α ⊕ Constraint A`; `IsFTree`; iterated degrees, equitable partitions and `FracIso` all on vertices and constraints); `arxiv/2107.02956/…/GraphEquiv.lean` line 711 (`fractionalIso_iff_graphAdjComm`) and `fractionalIso_iff_commonEquitablePartition` used in `DigraphThm.lean` line 452. formal-papers-2022, `MorphismEquiv.lean` lines 207, 303, 1009 (the three named theorems; `FinGraph` with `n > 0`; `min (Fintype.card V) (Fintype.card W)`; `[Nonempty V] [Nonempty W]`) and `Defs.lean` lines 252, 261 (`Nat.card (G →g H)`, `Nat.card (G.Copy H)`). formal-papers, `PaperLib/Combinatorics/DenseGraphLimits/FractionalIsomorphism/Equitable.lean` lines 106, 246 (`AreFractionallyIsomorphic` on `Matrix V₁ V₂ ℝ` with the same four conditions; `of_isEquitablePartition` with a common quotient matrix and equal cell sizes) and `TreeMoments.lean` line 587 (graphons). No `sorry` and no `axiom` in the files read. All three repositories are Apache-2.0 by their GitHub licence field.
- Changed sections and other roadmaps: the `*Needs:*` lines of 1.1, 1.2, 2.1, 2.3 and 2.4 are unchanged and cite no other roadmap, so no citation table is owed.
- `metadata.toml`: `topic = "math.CO"`, `core = true`; the roadmap is combinatorics, so the key is right.
- Dependency check: `depcheck: 137 roadmaps, 672 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No change outside the roadmap folder against the base.
- Elaboration: `Suggested.lean` is unchanged since `2c1f60c` and elaborates with ten `sorry` warnings and nothing else.
- Automatic checks: all passed.
- Pull request text: the description's paragraph "Prior formalizations of five targets" states the change of this head and agrees with the README; nothing to correct.
- Filed text: none found.
- Overlap check: read BipartiteSpectralInequalities (scope: colour signs of 2-colourings and spectra of `a S + b A`); GraphSpectra, CharacteristicPolynomialsAndStarComplements and SpectralGraphBounds stand as read in the previous review; nothing shared. A search of every roadmap on main and at the open heads for fractional isomorphism, colour refinement, Weisfeiler–Leman and equitable colourings finds only EquitableOperatorReduction, which excludes Weisfeiler–Leman theory, and a passing mention in StatisticalLearningTheory.

Source independence: changed passages only; 8 passages compared with 3 repositories' docstrings and 2 sources (the five "Prior work" clauses and the three new Scope entries), none shared; largest share AKRV, 9 of 20 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are Tinhofer's theorem and the tree and path theorems of Dell–Grohe–Rattan (2018); the tree theorem is the case `k = 1` of Dvořák's theorem on `k`-dimensional Weisfeiler–Leman, and 3.1–3.2 are instances of the amenability classification of Arvind–Köbler–Rattan–Verbitsky (2015). Rests on DGR, DJR and AKRV as read.

Scope: mainstream mathematics — graph theory; Tinhofer, tree and path theorems in Dell–Grohe–Rattan, ICALP 2018, LIPIcs 107, 40:1–40:14 (verified on the publisher's page); Lovász via Dawar–Jakl–Reggio, LICS 2021 (from the paper's text and DOI); AKRV and GKMS read as arXiv texts, venues not verified. No cited author matches the pull request's author.

## Not verifiable

- The three google-deepmind repositories were read at their default branches, not at the commits the description names; that the cited declarations exist at those commits was not checked.
- The claim "No repository read for this roadmap proves 1.3, 1.4, 2.2, 3.1 or 3.2" was checked only in the files opened (listed above), not across the whole repositories.
- cslib-frontier, atlas-lean, ilg-wl and lean-pool (untouched text) were not read, as in the previous review.
- The published venues of AKRV and GKMS: the publisher's pages could not be reached.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md` lines 503–538 now say five targets (1.1, 1.2, 2.1, 2.3, 2.4) are proved in Apache-2.0 google-deepmind repositories; `Suggested.lean` shares no declaration name with them (`FractionallyIsomorphic` against `AreFractionallyIsomorphic`, differently stated).
- **Licence.** `README.md` lines 561–566 cite atlas-lean and ilg-wl without a stated licence; neither was read in this review.
