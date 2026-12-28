# Review of AutomorphicPadicLFunctionsPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review with no changed line in the folder since `ff00df2`; this round reads the pull request's title and description against the head. The description's entry for this roadmap agrees with the files: §5.9 cites PeriodsAndSpecialValues §PS.1.9 and derives that 0 is critical for `Res_(L/ℚ)M(χ)`, no supplier gap remains in the README, and no section, headline or Lean declaration is removed. The one change since `ff00df2` in a supplier section this roadmap cites (two words added to PS.1.9's construction) does not touch what §5.9 uses. There is no finding and no small correction; two format notes are carried, neither blocking. Nothing is left for a human to decide.

## N01 — Repeated entries in two Dependencies lines

The Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` twice and PadicMeasuresIwasawaAlgebras as three items (§1.2, §2.1, §3.1). The Layer 5 Dependencies (line 874) list both "GlobalNumberFields Layers 9–10" and "GlobalNumberFields Layers 2, 7 and 9". Each could be one entry.

## N02 — Untouched text: two locator slips in README §6.1 (line 884) and §7.3 (line 1057)

§7.3 cites "(5.5.9)–(5.5.11), pp.71–72"; all three equations are on printed p. 72. §6.1 cites "Propositions 5.4–5.6"; 5.5 is a Lemma: "Proposition 5.4, Lemma 5.5 and Proposition 5.6" would be exact. The pull request does not change these lines; this is for a separate pull request.

## Previous findings

The previous review (this pull request at `ff00df2`) had no finding and no small correction. Its remarks against this head:

- N01 (repeated Dependencies entries) — not repaired: lines 874 and 1262 unchanged. Carried as N01.
- N02 (two locator slips) — not repaired: lines 884 and 1057 unchanged. Carried as N02, in text the pull request does not change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §5.9 (line 854): 0 is critical for Res_(L/ℚ)M(χ), against PS.1.9 and PS.1.3 at this head | α=4, β=0 (PS.1.9's last Check); α=1, β=0; the excluded α=0, β=1 | Types (−4,0): m∈{−3,…,0}, contains 0. Types (−1,0): m=0 only. Types (0,1): 0<m≤1, m=1, excludes 0; the Conventions require α≥1 | Holds; hypothesis α≥1 is needed and present; none |
| PS.1.9 as changed since `ff00df2` (the supplier section §5.9 cites) | the quadratic character of conductor 4, μ=0 | The added words admit h⁰ of finite étale schemes as building blocks; M(χ) is the sign line of h⁰(Spec ℚ(i)), as PS.1.9's third Check has it | The Hodge types and comparisons §5.9 uses are unchanged; none |

The rows for the statements this round does not touch stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.9 | PeriodsAndSpecialValues PS.1.9 | yes, at this head | yes | since `ff00df2` one line changed there: "and h⁰ of finite étale F-schemes" added to the construction; Hodge types (μ(σ), μ(c∘σ)) unchanged |
| §5.9 | PeriodsAndSpecialValues PS.1.3 | yes | yes | off-diagonal pair p<q allows p<m≤q; unchanged |
| §5.9 | PeriodsAndSpecialValues PS.0.4 | yes | yes | plus and minus periods; unchanged |
| §8.3 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main | yes | geometric normalisation of the Artin map, as the supplier contract says; folder unchanged since `ff00df2` |

- Change since `ff00df2`: 0 lines in the folder. The pull request's own change of the folder against main is the 24 lines of `README.md` (11 hunks); 0 occurrences of a gap token or a "must provide" contract remain in the README.
- Title and description against this head: the title describes the pull request as a whole (this folder has no layer divided and the description does not say it has). The entry "AutomorphicPadicLFunctionsPartII and PeriodsAndSpecialValues" under "Supplier gaps closed" agrees with lines 13, 852–858 and the supplier contract; the narrowing of the AutomorphicGaloisRepresentationsPartII citation from AG2.0 to §AG2.0.4 is covered by the opening paragraph's sentence on citations of a single section's title. The closing count, 91 READMEs and 15 `Suggested.lean` files changed against main and one classification file added, was recounted and agrees. No section, headline or Lean declaration of this folder is removed and no supplier is added or dropped (PeriodsAndSpecialValues and AutomorphicGaloisRepresentationsPartII were suppliers on main).
- Record against the merge base: 9 layers, none removed, retitled or added.
- Seeded sample: no sampled target lies in a changed passage (none changed).
- Dependency check output: `depcheck: 179 roadmaps, 1077 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` with `lake env lean`: only the two `sorry` warnings (lines 67 and 91). Automatic checks: all passed. `metadata.toml`: `math.NT`, `core = true`.
- Overlaps: one other open pull request changes this roadmap and merges cleanly with this one; no cited id is dropped; the ids two pull requests both add are in AdicSpacesPartII, ReductiveGroups and SchemeAndStackFoundations, which this roadmap does not cite.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, BeilinsonFlach; nothing shared. The first two consume this roadmap and BeilinsonFlach is disjoint; Hecke motives of algebraic Hecke characters are owned by PeriodsAndSpecialValues §PS.1.9 alone and cited here.

Filed text: none found.

Source independence: changed passages only; no passage of the folder changed, so 0 passages were set beside a source; largest share KS-v4, 56 of 59 parenthesised source locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for p-ordinary CM types (Theorem 5.27). Rests on the README's references and on KS-v4 as read in an earlier review.

Scope: mainstream mathematics — number theory; headline targets are Kings–Sprang, Annals of Mathematics 202 (2025), 1–109 (journal reference read on the arXiv record); Katz's measure as in Hida–Tilouine, Ann. Sci. ENS 26 (1993) uses them; no cited author matches the pull request's author; builds on Mathlib's CM fields and measures.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the fingerprint report could not be made, because the head conflicts with the branch it merges into and there is no merge to check; the kinds the pull request's record gives for this folder's units were not checked.
- The description's counts of sections and of fingerprint kinds for the whole pull request, and its entries for the other folders, were not checked; the title, the opening paragraphs, the entry on this folder, the paragraph on citations and the closing file count were.
- The Hida–Tilouine venue is taken from the README's reference entry; its Numdam page was not opened this round.

## Source issues

- none

## For the human reviewers

- none
