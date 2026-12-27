# Review of SmoothRepresentationsOfLocalGroupsPartII (pull request #7284 at 26b4db1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `0aacbae`, so this round read the pull request's title and description against the head and ran the checks again. Accepted: no finding. The description's sentence on this folder now says what the change to §3.8 does, which settles the earlier remark on it. One small correction is carried (the two Langlands–Shahidi inputs of §3.8 are still stated by no section, a condition `main` already had) and one format note in untouched text, neither blocking; nothing is left for a human to decide.

## C01 — The two Langlands–Shahidi inputs of §3.8 are stated by no section, and its *Needs:* line names no roadmap for them

An implementer of §3.8 finds, in the line that schedules it (README.md line 739), "the Shahidi local-coefficient and Heiermann–Muić contracts stated under Exact supplier contracts", and those two paragraphs (lines 1755 and 1757) say that AutomorphicLFunctionsAndLocalFactors "must supply" the local coefficient with its negative-chamber holomorphy (HO Theorem 1.1) and the implication to the standard module conjecture (HM07). Layer AL.4 of that roadmap, at this head, has the sections AL.4.1.1–AL.4.1.3 and AL.4.2.1–AL.4.2.6; none mentions a local coefficient or the standard module conjecture, and a search of every README of the tree at this head finds both named only in this roadmap. So the route of §3.8 rests on two theorems that no section owns. `main` already had this condition, and the pull request's change (dropping the citation of a layer that does not hold the statements) is correct as far as it goes.

The repair that closes it: state the two inputs as a section, with HO Theorem 1.1 and HM07 as locators, either at the end of AL.4 in AutomorphicLFunctionsAndLocalFactors or, if they are judged special to this roadmap, as a new section at the end of Layer SRU.3 here; then cite that section on line 739 and in the contracts paragraphs. A separate pull request would do.

## N01 — Untouched text: README.md §5.17, line 1207

The line "Numbering of Conventions." is a fragment that says nothing. Complete the sentence or delete it, in a separate pull request.

## Previous findings

The previous report (of `0aacbae`) had no finding. Its other remarks:

- C01 — not repaired: line 739 still ends "the Shahidi local-coefficient and Heiermann–Muić contracts stated under Exact supplier contracts", and no section states them. Carried as C01.
- C02 — repaired: the description now reads "In `SmoothRepresentationsOfLocalGroupsPartII` §3.8, point to the existing local Langlands–Shahidi supplier contracts for the two inputs they state", which is what line 739 does.
- N01 — not repaired: line 1207 still reads "Numbering of Conventions." Untouched text; carried as N01.

## Verified sound

The folder did not change since `0aacbae`; the rows are for §3.8, the one statement whose *Needs:* line the pull request changes.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.8, J(τ, ν) generic iff i_P(τ_ν) irreducible | GL₂(ℚ_p): ν = (¼, −¼); ν = (½, −½) | Character ratio abs^(1/2) ≠ abs^(±1): irreducible, generic. Ratio abs^1: reducible, quotient trivial (dimension 1), not generic | both sides agree in both cases; HO Corollary 1.2 (HO line 103) for ν in the open positive chamber | — |
| §3.8, exponent ν = ν_G + Σ s_α ϖ_α, s_α > 0 | GL₂, ν = (¼, −¼), ϖ_α = (½, −½); G = F^×, π = abs | GL₂: ν_G = 0, s_α = ½ > 0. Torus: empty sum, ν = ν_G, abs(ϖ) = q⁻¹ | true | — |
| Description's sentence on §3.8 | README lines 739, 1755, 1757 | Line 739 names the two contracts; each contract paragraph states one input (HO Theorem 1.1; HM07 implication): 2 inputs, 2 contracts | sentence true at this head | — |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `0aacbae`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.8 | SmoothRepresentationsOfLocalGroups SR.3 / langlands-classification | yes: "The conditional Langlands classification" (*langlands-classification*) under SR.3.3; that folder is not changed by this pull request | yes: π = J(τ, ν), τ tempered, ν in the positive chamber, under the tempered-support hypothesis §3.8 repeats | unchanged since `0aacbae` |
| 3.8 | SmoothRepresentationsOfLocalGroups SR.3 | yes: "Layer SR.3: admissible complex representations" | yes (finite length, tempered representations); a whole-layer citation `main` already had | unchanged |

- Folder since `0aacbae`: 0 lines changed (279 commits on the branch since, none touching the folder). Against the merge base: 1 line of README.md replaced (line 739); no heading, layer, item or Lean declaration removed, added or retitled; `metadata.toml` has `core = true`.
- Source locators checked against the text: 2 (HO Theorem 1.1, HO line 88; HO Corollary 1.2, HO line 103, with "by [HM]" at HO line 101). The seeded sample does not meet the changed line.
- Cross-roadmap citations resolved: 2 (table above), plus the self-citation SRU.3 / rodier-heredity (§3.7, line 713).
- Dependency check: `depcheck: 169 roadmaps, 961 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed, the supplier-gap check included; the only note is the bare `import Mathlib`.
- `lake env lean` on `Suggested.lean`: eight `sorry` warnings, nothing else.
- Changes outside the folder: 34 other roadmap READMEs, all in folders the pull request owns, and its fingerprint-change record; nothing outside `TauCetiRoadmap/` otherwise. Overlaps: one other open pull request changes this roadmap and the two heads merge cleanly; no cited id is dropped.
- Title and description: read against the head for this folder; the one sentence on it is true, and the title describes a change of citations, which is what the folder's one changed line is.

Filed text: none found.

Overlap check: read SmoothRepresentationsOfLocalGroups (main), GlobalShtukasAndFunctionFieldLanglandsPartII (main) and ExceptionalThetaCorrespondencesForG2 (main and this head); none states the local coefficient or the standard module conjecture for general quasi-split groups; nothing shared.

Source independence: changed passages only; no passage changed since `0aacbae`; the pull request's one changed line holds citations and one clause of the roadmap's own, compared with HO §1 (1 passage, 1 source, no shared run beyond the names of the two results); largest share BHV, as in the earlier reviews; no layer added, removed or reordered, so contents were not compared.

Research link: §3.8 is the standard module conjecture of Heiermann–Opdam (2013), derived from their tempered L-function theorem through Heiermann–Muić (2007), and is used for the generic unitary dual in Gan–Savin's local Langlands correspondence for G₂ (GS23, 2023). Rests on HO §1 as read and the README's §3.8.

Scope: mainstream mathematics — the change adds no section, target or source. §3.8 rests on Heiermann–Opdam, American Journal of Mathematics 135 (2013), read in its arXiv v4 text, and Heiermann–Muić, Mathematische Zeitschrift 255 (2007); venues as HO's bibliography and the README give them, not checked on publisher pages.

## Filed text

Filed text: none found.

## Not verifiable

- HM07 (Heiermann–Muić), uncertified: not read; its statement is taken as HO uses it before Corollary 1.2.
- The kind (`editorial`) that the pull request's fingerprint-change record gives this roadmap's one changed section: the fingerprint report could not be made for this round, so the kind was not checked.
- The sentences of the description about the other folders of the pull request, and its merge-order paragraphs about them: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- none
