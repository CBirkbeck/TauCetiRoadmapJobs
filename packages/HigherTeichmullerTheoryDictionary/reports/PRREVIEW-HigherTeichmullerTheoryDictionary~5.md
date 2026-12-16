# Review of HigherTeichmullerTheoryDictionary (pull request #6376 at 7263ed5)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `7263ed5`, which had no finding, and this round read the pull request's title and description, as they stand now, against the head. Every sentence of the description holds at this head, and the correction of the previous review (the description promised more than the README) is applied. There are no small corrections and three format notes, all carried over on unchanged lines; one question for the author stands. Nothing is left for a human to decide beyond the final approval.

## N01 — In 3.2, `gap_k(g) = ν_k(g)·log q` uses `gap_k` over `F`, which 3.2 defines over `ℝ` and `ℂ` only

The identity (README line 558) is true with the non-archimedean singular values `σ_i = q^{−a_{i−1}}` of Conventions: `log(σ_k/σ_{k+1}) = (a_k − a_{k−1})·log q`. A clause "with the non-archimedean singular values of Conventions" would say which `gap_k` is meant. (Carried; the line is unchanged.)

## N02 — The module docstring could say where the Lie-group carriers of the 4.1 comparison are planned

The docstring of `Suggested.lean` says Tau Ceti has no Cartan involution datum, Iwasawa datum or `KAK` decomposition of a Lie group. LieGroups declares `CartanInvolution`, `IwasawaData` and `kakDecomposition` in `TauCetiRoadmap/RepresentationTheory/LieGroups/Suggested.lean`, which this file cannot import; one clause saying so would point the reader to the planned carrier. (Carried; the file is unchanged.)

## N03 — The sentence on GWZ20's `SL_n` moduli uses `L` for the determinant, the letter the README reserves for the twisting line bundle

In Downstream consumers (line 1621), "fix the determinant to a line bundle `L` of degree `d`. Unless `L ≅ O_X`" follows GWZ20's lettering, where the twist is `D`; everywhere else in the README `L` is the twist of an `L`-twisted pair. Another letter (say `N`), or "GWZ20's `L`", would keep the two apart. (Carried; the line is unchanged.)

## Questions for the author

- 3.3 asks of a flow space a properly discontinuous, cocompact, isometric action of `Γ`, but not that the orbit maps `Γ → Γ̂` be quasi-isometries (GW12, Theorem 2.9(iii), lists that property; GGKW17, §2.1.3(2), derives it, which the Milnor–Švarc argument gives for geodesic spaces, and the spaces of 3.3 need not be geodesic). Do the clauses of 3.3 imply it? I could neither prove it in general nor build a counterexample; if it does not follow, 3.3 would need the orbit-map clause for 4.3's sentence on GGKW17's properties. (Carried from the earlier reviews; the text is unchanged.)

## Previous findings

The review of `7263ed5` had no finding (no `R` item); its small correction and format notes are accounted for here.

- C01 — repaired: the description now reads "the general definitions on which they build the statements of their main theorems" and lists what is "Not defined here"; its summary block ends with the same three exclusions.
- N01 — not repaired: README line 558, "`gap_k(g) = ν_k(g)·log q`", is unchanged; written again above as N01.
- N02 — not repaired: the module docstring of `Suggested.lean` is unchanged; written again above as N02.
- N03 — not repaired: README line 1621 is unchanged; written again above as N03.

## Verified sound

The folder has no diff, so no statement changed; the rows are for the statements the pull request's description cites.

| statement | instances tried | values computed, README side | values computed, other side | result | change |
|---|---|---|---|---|---|
| Description: "`SL_n` Higgs moduli whose fixed determinant is a nontrivial line bundle" are not defined (README, Downstream consumers and Scope) | `n ≥ 2`, `gcd(n, d) = 1`; `n = 1`; `det ≅ O_X` | objects of 7.1 for `(SL_n, 𝔰𝔩_n)` have `det W ≅ O_X` | `gcd(n, 0) = n ≠ 1` for `n ≥ 2`, so GWZ20's `d ≠ 0`, `det ≇ O_X`; with `det ≅ O_X` they are pairs of 7.1 | description agrees with the head | none |
| Description: `k`-Anosov "for finitely generated groups", independent of the generating set (4.1, `isKAnosov_iff_of_generators`) | generating families `S`, `S′`; `Γ = ℤ`, `S = {1}`, `S′ = {1, 2}` | `gap_k ≥ c·\|γ\|_S − C` | `\|γ\|_{S′} ≤ M·\|γ\|_S` with `M = max \|s\|_{S′}`, so `gap_k ≥ (c/M)·\|γ\|_{S′} − C`; for `ℤ`: `\|n\|_{S′} = ⌈\|n\|/2⌉ ≤ \|n\|` | true both ways (swap `S`, `S′`) | none |
| Description: "for `GL_n`, with slope semistability" (8.1) | `W` of rank 2, degree `d`, `α = (d/2)·1`, `φ`-invariant line `F` | α-semistability: `deg F − d/2 ≤ 0` for the cocharacter `diag(1, 0)` | slope test: `μ(F) = deg F ≤ d/2 = μ(W)` | the same inequality | none |

The rows for the untouched statements stand as in the previous review, of `7263ed5`. No section changed, so there is no new supplier citation; the table `| section | cites | found | states what is used? | note |` of that review stands, and the citations the description relies on were resolved again: CoarseGeometryOfGroupsDictionary §§1.4, 3.2, 4.3 exist at its open head, and AutomorphicBundles §0.11 is added by this pull request at the end of its Layer 0.

- Title and description read against this head: 0 sentences contradicted. Checked: it adds a roadmap (not on main; 2121 lines, 53 headings, 20 Lean declarations added, none removed); the three exclusions match the Summary, 9.1, Downstream consumers and Scope; "for `GL_n` and `PGL_n`" matches Downstream consumers; the one supplier addition (AutomorphicBundles §0.11) and the one open supplier (CoarseGeometryOfGroupsDictionary) are named; all other suppliers (RealSemisimpleLieGroups, LieGroups, SurfaceGroupCharacterVarieties, ConvexAnalysisAndDuality, CATZeroSpaces, SchemeAndStackFoundations, AutomorphicBundles, ReductiveGroups, SmoothBundlesConnections) are on main.
- Library declarations opened at the pin for the description's "are Mathlib's": `LinearMap.singularValues` and `singularValues_antitone` in `Mathlib/Analysis/InnerProductSpace/SingularValues.lean`; `Group.Generators.wordLength_inv` in `Mathlib/Geometry/Group/WordMetric.lean`.
- `Suggested.lean` imports seven Mathlib modules and two Tau Ceti modules, no roadmap module ("the Lean imports none of them" holds); it elaborates with `sorry` as the only warning (8 theorems), no `set_option`, no sorry'd data.
- Outside the folder the pull request changes only `TauCetiRoadmap/AutomorphicBundles/README.md` (53 added lines, §0.11), as the description says.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`.
- Source locators: none new this round (no passage changed); the sampled locators stand as verified in the reviews of `503f28b` and `7263ed5`.

Overlap check: read CoarseGeometryOfGroupsDictionary (open), RealSemisimpleLieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices and CATZeroSpaces, as in the previous review; nothing shared. Limit sets of convergence actions: CoarseGeometryOfGroupsDictionary §5.1, a different object from 5.1 here; vector-valued distance: RealSemisimpleLieGroups §5.5, cited; `KAK`: LieGroups Layer 9, cited. No open pull request changes this folder or drops an id it cites.

Source independence: changed passages only; none changed, so 0 passages compared this round. Largest share and contents comparison stand as in the review of `503f28b` (GGKW17 and DGK24, 20 each of about 121 locators; independent); no layer was added, removed or reordered.

Research link: Layers 3–4 and 6–9 state the notions in which Guichard–Labourie–Wienhard (2026) formulate Θ-positive representations and Bradlow–Collier–García-Prada–Gothen–Oliveira (2024) the Cayley correspondence; Layers 1–2 and 5 those of Blayac–Viaggi (2025) and Danciger–Guéritaud–Kassel on divisible and convex cocompact sets. Rests on the README's Downstream consumers and on BCGGO24 §§5–6, BV25 §3.1 and DGK24 §1, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
