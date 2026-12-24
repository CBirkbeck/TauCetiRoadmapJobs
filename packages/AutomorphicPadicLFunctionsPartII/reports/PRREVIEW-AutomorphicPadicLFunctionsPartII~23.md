# Review of AutomorphicPadicLFunctionsPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of one changed line since `7bbc75a`: the folder's `metadata.toml` gained `core = true`, brought in by a merge of main, where the file reads the same; the README and `Suggested.lean` are unchanged. The key is right for a number-theory roadmap, the supplier sections the pull request's change rests on (PeriodsAndSpecialValues §§PS.0.4, PS.1.3, PS.1.9 and AutomorphicGaloisRepresentationsPartII §AG2.0.4) are unchanged by that merge, and the description's sentence on this folder still holds. There is no finding and no small correction; two format notes are carried, neither blocking. Nothing is left for a human to decide.

## N01 — Repeated entries in two Dependencies lines

The Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` twice and PadicMeasuresIwasawaAlgebras as three items (§1.2, §2.1, §3.1). The Layer 5 Dependencies (line 874) list both "GlobalNumberFields Layers 9–10" and "GlobalNumberFields Layers 2, 7 and 9". Each could be one entry.

## N02 — Untouched text: two locator slips in README §6.1 (line 884) and §7.3 (line 1057)

§7.3 cites "(5.5.9)–(5.5.11), pp.71–72"; all three equations are on printed p. 72. §6.1 cites "Propositions 5.4–5.6"; 5.5 is a Lemma: "Proposition 5.4, Lemma 5.5 and Proposition 5.6" would be exact. The pull request does not change these lines; this is for a separate pull request.

## Previous findings

The previous review (this pull request at `7bbc75a`) had no finding and no small correction. Its remarks against this head:

- N01 (repeated Dependencies entries) — not repaired: lines 874 and 1262 unchanged. Carried as N01.
- N02 (two locator slips) — not repaired: lines 884 and 1057 unchanged. Carried as N02, in text the pull request does not change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| `metadata.toml`: `core = true` (the one changed line) | the roadmap's field against the list of core areas; the file on main | topic `math.NT`; builds critical Hecke L-values and their p-adic interpolation: number theory, a core area. Main's file: the same two lines | Correct; the pull request's diff of the folder against main does not contain the file; none |
| §5.9 (line 854): 0 is critical for Res_(L/ℚ)M(χ), against PS.1.9 and PS.1.3 at this head | L=E=ℚ(i), χ((λ))=λ⁻⁴, as PS.1.9's last Check (line 478 there) | Hodge types (−4,0),(0,−4); PS.1.3 allows p<m≤q: −3,…,0; 0 is among them, −4 and 1 are not | Holds; supplier text unchanged since `7bbc75a`; none |

The rows for the statements this round does not touch stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.9 | PeriodsAndSpecialValues PS.1.9 | yes, at this head | yes | unchanged since `7bbc75a`: the merge of main changed PS.8.4, added PS.9.24 and list lines, none in Layers PS.0 or PS.1 |
| §5.9 | PeriodsAndSpecialValues PS.1.3 | yes | yes | critical integers p < m ≤ q; unchanged |
| §5.9 | PeriodsAndSpecialValues PS.0.4 | yes | yes | plus and minus periods; unchanged |
| §8.3, Layer 8 Dependencies, Scope and ownership, supplier contract | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | folder unchanged since `7bbc75a` |

- Change since `7bbc75a`: 1 line in the folder (`metadata.toml`), 0 in `README.md` and `Suggested.lean`. The pull request's own change of the folder against main is still the 24 lines of `README.md` (11 hunks, at lines 13, 852–874, 1202, 1262, 1285, 1289, 1331, 1387).
- Title and description against this head: the sentence on this folder ("§5.9 of the former cites it and derives the criticality of `Res_(L/ℚ)M(χ)`, which it assumed (**strengthened**)") agrees with line 854; no section, headline or Lean declaration is removed; the `core` key is main's and needs no mention.
- Record against the merge base: 9 layers, none removed, retitled or added.
- Seeded sample: no sampled target lies in a changed passage.
- Dependency check output: `depcheck: 110 roadmaps, 512 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` with `lake env lean`: only the two `sorry` warnings (lines 67 and 91). Automatic checks: all passed.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped; the ids two pull requests both add are in ReductiveGroups and SchemeAndStackFoundations, which this roadmap's changed passages do not cite.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, BeilinsonFlach; nothing shared. The first two consume this roadmap and BeilinsonFlach is disjoint; Hecke motives of algebraic Hecke characters are owned by PeriodsAndSpecialValues §PS.1.9 alone and cited here.

Filed text: none found.

Source independence: changed passages only; the one changed line is a metadata key, so 0 passages were set beside a source; largest share KS-v4, 56 of 59 parenthesised source locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for p-ordinary CM types (Theorem 5.27). Rests on the README's references and on KS-v4 as read in an earlier review.

Scope: mainstream mathematics — number theory; headline targets are Kings–Sprang, Annals of Mathematics 202 (2025), 1–109 (journal reference read on the arXiv record); Katz's measure as in Hida–Tilouine, Ann. Sci. ENS 26 (1993) uses them; no cited author matches the pull request's author; builds on Mathlib's CM fields and measures.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the fingerprint report could not be made (the check failed or ran out of time), so the kinds the pull request's record gives for this folder's units were not checked.
- The description's counts for the whole pull request and its entries for the other folders were not recounted; only the title, the opening paragraphs and the sentence on this folder were checked.
- The Hida–Tilouine venue is taken from the README's reference entry; its Numdam page was not opened this round.

## Source issues

- none

## For the human reviewers

- none
