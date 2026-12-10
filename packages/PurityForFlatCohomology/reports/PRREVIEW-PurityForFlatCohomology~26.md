# Review of PurityForFlatCohomology (pull request #2272 at 769a74a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `78fa45e`, with the pull request's title and description read against this head. The one changed sentence now says correctly where FlatCohomologyOfHenselianAndCompleteRings uses the Brauer comparison of §7.10 (its Conventions, for schemes with an ample invertible sheaf), and the description's paragraph on this roadmap agrees with the diff against main. Accepted, with no finding: one small correction (a degree bound in the route of §3.3, untouched text) and two format notes, none blocking. One fact is left for the human reviewers.

## C01 — Untouched text: in the route of §3.3 (line 1494) the bound "`≤ 1`, resp. `≤ 0`" on `RHom_R(e^*L_{G/R}, M[1])` is too weak for the ranges it supports, and its order does not match the clause before it.

The route derives the surjectivity and bijectivity ranges of Corollaries 5.2.9 and 5.2.10 from the degrees in which this complex lives. For connective `M` it lies in cohomological degrees `≤ −1` when `G` is smooth (`e^*L` projective in degree `0`) and `≤ 0` when `G` is finite locally free (Tor-amplitude `[−1, 0]`); that gives exactly surjectivity from `i ≥ 0`, resp. `i ≥ 1`, and bijectivity from `i ≥ 1`, resp. `i ≥ 2`, as stated ([CS24] proof of Corollary 5.2.10, p. 57). With "`≤ 1`" the long exact sequence says nothing in degrees `0` and `1`. The preceding clause lists the general case first and the smooth case second, so the matching text is "lives in degrees `≤ 0`, resp. `≤ −1` for smooth `G`". No stated result changes.

## N01 — "later in the merge order" (Scope and ownership, line 234) is process vocabulary; "FlatCohomologyOfHenselianAndCompleteRings takes statements of this roadmap" says the same.

## N02 — Untouched text: Convention 3 (line 266) writes `localFppfCohomology` in code font, while §0.2 gives it in italics as a proposed name and `Suggested.lean` does not declare it; italics in both places would mark it as a proposal.

## Previous findings

The previous review (of `78fa45e`) had no finding. Its remarks:

- C01 — repaired: the second bullet now reads "to be imported by FlatCohomologyOfHenselianAndCompleteRings (the comparison its Conventions use for schemes with an ample invertible sheaf)", which is where that roadmap cites §7.10.
- C02 — not repaired: "`RHom_R(e^*L_{G/R}, M[1])` lives in degrees `≤ 1`, resp. `≤ 0`, for connective `M`" (line 1494); raised again as C01.
- N01 — not repaired: "FlatCohomologyOfHenselianAndCompleteRings, later in the merge order, takes statements of this roadmap" (line 234); raised again as N01.
- N02 — not repaired: "supports in the closed point (§0.2, `localFppfCohomology`)" (line 266); raised again as N02.

The repair of C01 introduced no new problem: the bullet's section number (§7.10), its heading ("7.10 The Brauer comparison of Gabber and de Jong", line 2505) and the consumer's wording ("a scheme with an ample invertible sheaf") all agree.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Changed bullet: §7.10 is used in the consumer's Conventions for schemes with an ample invertible sheaf | consumer README Conventions, Layer 1 and 2 Dependencies, Scope, contract; `X = Spec R` | Conventions cite §7.10 for ample invertible sheaf and HeightsRationalPointsAndObstructions §2.6c for affine; `𝒪` ample on affine `X`, both give `Br(R) ≅ H²(R, 𝔾_m)_tors` | holds |
| §3.4 vanishing (the consumer's §1.4 route newly cites it for `π₀` `p`-henselian, e.g. killed by `p^n`) | `𝔽_p`, `ℤ/p`; `𝔽_p(s)`, `μ_p`; `ℤ/p^n` | `H^{≥2}(𝔽_p, ℤ/p) = 0` (perfect, bound 2); `H²(𝔽_p(s), μ_p) = Br[p] ≠ 0`, `H³ = 0` (bound 3 sharp); `(p)` nilpotent in `ℤ/p^n` so `p`-henselian | sound; CS24 Corollary 5.3.7, p. 61 (CS24 line 2537), hypotheses as here |
| §3.3 route bound (C01) | smooth `G`, finite locally free `G`, `M` connective | `RHom(P, M[1])` in degrees `≤ −1` for projective `P`; `≤ 0` for amplitude `[−1, 0]`; text has `≤ 1`, resp. `≤ 0` | statement sound, route bound wrong: C01 |
| Changed claim (against main): the consumer imports Layer 3 | its *Needs:* lines and contract at this head | cites §§3.2, 3.3, 3.4, 3.5, 3.6; contract states §§0.2, 0.3, 3.2–3.6 and names §2.1, §7.10 in its Scope | holds |

The rows for the untouched statements stand as in the previous review, of `78fa45e`.

- Source locators checked against the text: 2 (CS24 Corollaries 5.3.7 and 5.3.8, printed pp. 61–62, CS24 lines 2537 and 2560); the seeded sample falls outside the changed passage and was not reopened.
- Cross-roadmap citations resolved: FlatCohomologyOfHenselianAndCompleteRings at this head (Conventions, §§1.3–1.6, 2.5, 3.2 *Needs:* lines, Scope and ownership, its contract for this roadmap); the suppliers the description names (SchemeAndStackFoundations, PrismaticCohomologyPartIII, HeightsRationalPointsAndObstructions, ArcTopologyAndDescent, DerivedModuleAlgebra, EnhancedDerivedSheaves, PerfectoidQuotients, PerfectoidQuotientsPartII, DerivedDeRhamCohomology) are all folders on main. SchemeAndStackFoundationsPartII is named nowhere under `TauCetiRoadmap/` at this head.
- Record: 9 layers at the merge base, 9 at the head; no heading, item or Lean declaration removed, retitled or added (the folder's diff against main is 5 insertions and 4 deletions, all in Scope and ownership and Downstream consumers).
- Changes outside the three folders the pull request owns: none.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean` gives 15 `sorry` warnings and nothing else; the file is unchanged since the merge base, so the elaborated types and the padding probe of the earlier review stand.
- Automatic checks: all passed on this head. Dependency check, rerun: `depcheck: 30 roadmaps, 153 edges, 0 problem(s)`, no UPWARD or CYCLE line. The merge order has this roadmap at line 237 and the consumer at line 280.
- Title and description read against the head: the paragraph on this roadmap (consumer renamed in the "Owned here and to be imported by later roadmaps" paragraph, its two bullets and the Downstream consumers entry; the second bullet names the consumer's Conventions; no layer, target or Lean declaration changed) agrees with the diff against main sentence by sentence; the validation line's list of files changed outside the new folder agrees with the diffstat; "Every roadmap the README cites is on main" holds for the folders checked above. No sentence is contradicted and no change to this folder is left unstated.
- Downstream use: the change touches no headline, definition or supplier; the earlier check stands.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings (this pull request), LocalPurity, SchemeAndStackFoundations and PerfectoidQuotientsPartII (main); §§0.2–0.3, 2.1, 3.2–3.6 and 7.10 are owned here and the consumer's Scope says so; fppf cohomology with supports as an object is SchemeAndStackFoundations §2.9a; the affine Brauer comparison is HeightsRationalPointsAndObstructions §2.6c, §7.10 being the wider form. The open revisions of SchemeAndStackFoundations were not given as files; none changes this roadmap or drops an id it cites.

Source independence: changed passages only. The changed sentence names a roadmap and a section and carries no source wording or locator: 1 passage compared, 0 shared with any source. Largest share of locators: CS24, 133 bracketed citations against 33 for C19. The change adds, removes or reorders no layer, so the contents were not compared again.

Research link: The headlines are the theorems of Česnavičius–Scholze, *Purity for flat cohomology* (2024), which settle Gabber's conjectures on local Picard and Brauer groups, and of Česnavičius, *Purity for the Brauer group* (2019). Rests on the README's Summary and References, with statements read in CS24.

## Not verifiable

- Sources outside the changed and affected passages were not reopened; those cited by locator without text ([Aus62], [Avr77], [Gab04b], [MB85], [Bou78], [BH], [DF84], [Gro68], SGA 3, SGA 4, SGA 5) stand as at the merge.
- The description's sentence on AI assistance (the number of review rounds) is not something the head shows.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- The pull request, titled as a new roadmap (FlatCohomologyOfHenselianAndCompleteRings), also edits this roadmap on main (README lines 234–245 and 3313, the consumer's name and one parenthetical only); its description says so.
