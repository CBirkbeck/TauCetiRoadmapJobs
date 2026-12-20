# Review of SmoothRepresentationsOfLocalGroupsPartII (pull request #7284 at 0aacbae)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7bd4391`. The change is one *Needs:* line, that of §3.8, where the citation of AutomorphicLFunctionsAndLocalFactors AL.4 for the two Langlands–Shahidi inputs is replaced by a reference to this README's own supplier contracts; I checked that line, the statement and route of §3.8 against Heiermann–Opdam, the remaining citations of the line, the dependency and section checks, and the elaboration. Accepted: no finding. There are two small corrections (the two inputs of §3.8 still have no section that states them, a condition `main` already had; and the description does not say what happens in this folder) and one format note in untouched text, none blocking; nothing is left for a human to decide.

## C01 — The two Langlands–Shahidi inputs of §3.8 are stated by no section, and its *Needs:* line now names no roadmap for them

After the change the line (README.md line 739) ends "the Shahidi local-coefficient and Heiermann–Muić contracts stated under Exact supplier contracts". Those two paragraphs (lines 1755 and 1757) say that AutomorphicLFunctionsAndLocalFactors "must supply" the local coefficient with its negative-chamber holomorphy (HO Theorem 1.1) and the implication to the standard module conjecture (HM07). Layer AL.4 of that roadmap, at this head, has the sections AL.4.1.1–AL.4.1.3 and AL.4.2.1–AL.4.2.6 (unramified Euler factors, Asai factors, Weil–Deligne normalisation, factor operations); none mentions a local coefficient, the standard module conjecture or Heiermann–Muić, and no other roadmap in the tree states them for a general quasi-split group. So dropping the layer citation is right: AL.4 never stated what §3.8 uses. But an implementer of §3.8 now finds, in the line that schedules it, no section to wait for, while its route rests on two theorems that nobody owns. `main` already had this condition; the change only stops pointing at a layer that does not hold the statements.

The repair that closes it: state the two inputs as a section, with HO Theorem 1.1 and HM07 as locators, either at the end of AL.4 in AutomorphicLFunctionsAndLocalFactors (the next free id there would be AL.4.3, with units AL.4.3.1 and AL.4.3.2) or, if they are judged special to this roadmap, as a new section at the end of Layer SRU.3 here; then cite that section on line 739 and in the contracts paragraph. A separate pull request would do.

## C02 — The description does not say what the change does in this folder

The description's first bullet reads "Replace whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses." In this folder the layer citation is not replaced by a specific result (there is none to cite, C01): it is replaced by a reference to the roadmap's own contract paragraphs, so §3.8 no longer names AutomorphicLFunctionsAndLocalFactors on its *Needs:* line at all. A sentence that would be right: "In SmoothRepresentationsOfLocalGroupsPartII §3.8, where AL.4 states neither input, the citation of AL.4 is replaced by a reference to that roadmap's own supplier contracts."

## N01 — Untouched text: README.md §5.17, line 1207

The line "Numbering of Conventions." is a fragment that says nothing. Complete the sentence or delete it, in a separate pull request.

## Previous findings

The earlier report on this folder was written for another pull request, at another head, and had no finding and no small correction. Its one format note (line 1207, "Numbering of Conventions.") is not repaired; it lies in untouched text and is carried as N01.

## Verified sound

The diff changes no statement; the rows are for §3.8, whose *Needs:* line it changes, and for the inputs that line names.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.8, J(τ, ν) generic iff i_P(τ_ν) irreducible | GL₂(ℚ_p), ν = (¼, −¼); ν = (½, −½) | Ratio of characters abs^(1/2): not abs^(±1), so irreducible, and generic. Ratio abs^1: reducible, quotient trivial, not generic | both sides agree in each case; HO Corollary 1.2 (HO line 103) states it for ν in the open positive chamber | — |
| §3.8, exponent ν = ν_G + Σ s_α ϖ_α, s_α > 0 | GL₂, ν = (¼, −¼), ϖ_α = (½, −½); G = F^×, π = abs | GL₂: ν_G = 0, s_α = ½ > 0, ⟨ν, α^∨⟩ = ½. Torus: empty sum, ν_G the exponent of abs, value q⁻¹ at ϖ | true | — |
| Shahidi local-coefficient contract (named by the changed line) | torus G = T, P = G | No intertwining operator, coefficient 1, holomorphic everywhere; HO Theorem 1.1 (HO line 88) gives holomorphy on −(a_M^*+) | consistent with the README's torus example | — |
| Heiermann–Muić contract (named by the changed line) | HO's own derivation | HO lines 101–105 derive Corollary 1.2 from Theorem 1.1 "by [HM]"; README says "HM07, as used in HO Corollary 1.2" | attribution agrees | — |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.8 | SmoothRepresentationsOfLocalGroups SR.3 / langlands-classification | yes: the unit "The conditional Langlands classification" (*langlands-classification*) under heading SR.3.3, on `main` (that folder is not changed here) | yes: π = J(τ, ν) with τ tempered and ν in the positive chamber, under its tempered-support hypothesis, which §3.8 repeats | citation not changed |
| 3.8 | SmoothRepresentationsOfLocalGroups SR.3 | yes, "Layer SR.3: admissible complex representations" | yes (finite length, tempered representations); a whole-layer citation that `main` already had | citation not changed |
| 3.8 | AutomorphicLFunctionsAndLocalFactors AL.4 (removed by the change) | layer exists; AL.4.1.1–AL.4.2.6 at this head | no: no section on local coefficients or the standard module conjecture | removal is correct; see C01 |

- Folder diff against `main`: 1 line of README.md replaced (line 739); `Suggested.lean` and `metadata.toml` (`core = true`) unchanged; no heading, layer, item or Lean declaration removed, added or retitled.
- Source locators checked against the text: 2 (HO Theorem 1.1, HO line 88, printed p. 2; HO Corollary 1.2, HO line 103, printed p. 3). The seeded sample does not meet the changed line.
- Cross-roadmap citations resolved: 3 (table above), plus the self-citation SRU.3 / rodier-heredity (§3.7, line 713).
- Searched every README of the tree at this head for the Shahidi local coefficient and the standard module conjecture as stated objects: only this roadmap's contracts name them for general quasi-split groups.
- Dependency check: `depcheck: 52 roadmaps, 185 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7`.
- Automatic checks: all passed; the only note is the bare `import Mathlib`.
- `lake env lean` on `Suggested.lean`: eight `sorry` warnings, nothing else.
- Changes outside the folder: only the pull request's other roadmap folders (the diff against `main` outside `TauCetiRoadmap/` is empty); overlaps: no other open pull request changes this roadmap, no cited id is dropped.

Downstream use: not repeated (a review of a change; the change adds no statement).

Overlap check: read SmoothRepresentationsOfLocalGroups (main), GlobalShtukasAndFunctionFieldLanglandsPartII (main) and ExceptionalThetaCorrespondencesForG2 (main and this head); none states the local coefficient or the standard module conjecture for general quasi-split groups; nothing shared.

Source independence: changed passages only; the changed line holds citations and one clause of the roadmap's own, compared with HO §1 (1 passage, 1 source, no shared run beyond the names of the two results); largest share BHV, as in the earlier reviews; no layer added, removed or reordered, so contents were not compared.

Research link: §3.8 is the standard module conjecture of Heiermann–Opdam (2013), derived from their tempered L-function theorem through Heiermann–Muić (2007), and is used for the generic unitary dual in Gan–Savin's local Langlands correspondence for G₂ (GS23, 2023). Rests on HO §1 as read and the README's §3.8.

Scope: mainstream mathematics — the change adds no section, target or source. §3.8 rests on Heiermann–Opdam, American Journal of Mathematics 135 (2013), read in its arXiv v4 text, and Heiermann–Muić, Mathematische Zeitschrift 255 (2007); venues as HO's bibliography and the README give them, not checked on publisher pages.

## Not verifiable

- HM07 (Heiermann–Muić), uncertified: not read; its statement is taken as HO uses it before Corollary 1.2.
- The sentences of the description about the other folders of the pull request: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- none
