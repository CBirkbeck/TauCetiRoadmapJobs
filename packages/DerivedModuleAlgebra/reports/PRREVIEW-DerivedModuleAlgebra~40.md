# Review of DerivedModuleAlgebra (pull request #5319 at 7550235)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `9699a59` (0 lines), so this round reads the pull request's title and description against the head. Everything they say of this roadmap holds: against `main` the change is the new §1.10 and one consumer sentence, nothing is removed or renumbered, and QWittVectors §9.5 now cites §1.10 where it had a gap token. There are no findings and no small corrections; one format note from the previous review stands, and nothing is left for a human to decide.

## N01 — The guide to the layers still does not place §1.10

"How to read the build" gives Layer 3 as "Sections 1.1–1.9" (line 64). Writing "Sections 1.1–1.10" and adding "and the completion of unbounded complexes with bounded torsion" to that sentence would place the new unit.

## Previous findings

The previous report (of `9699a59`) had no finding and no small correction; its one remark:

- N01 — not repaired: line 64 still reads "Sections 1.1–1.9 prove the exactness of the supplied derived limit and build the tensor–Hom adjunction, …"; written again above as N01.

## Verified sound

The folder at this head is byte for byte the folder at `9699a59`; the two files changed since then lie in DirectSummandsAndBigCohenMacaulay and ProfiniteCohomologyPartII, folders of this pull request with reviews of their own, and neither is cited by §1.10 or by the consumer sentence. Against `main` (now `4c97ae3`; merge base `cba441d`) the folder differs by 106 inserted lines in `README.md` and nothing else: §1.10 (from line 2413) and the sentence at lines 2886–2887. `main` has not changed this folder, QWittVectors or CohomologyOfGroups since the merge base.

The pull request's text against the head, for this roadmap:

- Title, "Close 9 declared supplier gaps of the algebra roadmaps": the description counts 6 declarations turned into citations and 3 stated by their consumer; the one that concerns this folder (QWittVectors `gap:cohomology-completion`) is among the 6 and is gone at the head.
- "6 new units in 6 supplier roadmaps, each at the end of its layer … with an identifier the README did not use. No existing statement of a supplier is moved or renumbered; the other changes to suppliers are entries added to their own lists": here §1.10 follows §1.9, the last unit of Layer 3; no line is deleted; the only other addition is the QWittVectors sentence in Downstream consumers.
- Table row "DerivedModuleAlgebra | §1.10 | QWittVectors": QWittVectors §9.5 at this head reads "DerivedModuleAlgebra §1.10 supplies the cohomology/completion comparison" (line 1195) and its *Needs* ends "DerivedModuleAlgebra §1.10" (line 1197); the diff against `main` removes the token and its contract paragraph.
- The paragraph on §0.26 ("this pull request … no longer adds §S.2 or a sentence on CohomologyOfGroups"): §0.26 at line 1178 and the CohomologyOfGroups sentence at lines 2884–2885 are `main`'s text, not in the diff; CohomologyOfGroups cites §0.26 at its lines 1385, 1405, 1540.
- "Ten README files, and the `Suggested.lean` of SporadicOrders … One docstring line of the `Suggested.lean` of BelyiMaps": the diff against `main` has exactly those twelve files; this folder's `Suggested.lean` is untouched, so no declaration is added, removed or restated.
- "Every cited roadmap is on `main`": §1.10 cites no other roadmap; QWittVectors, named in the consumer sentence, is on `main`.

No sentence about this roadmap is contradicted by the head, and no change to it is left unstated.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.10 Check 3 (no uniform bound), cited by the consumer sentence through §1.10 | `ℤ`, `f = p`, `M^i = ℤ/p^i` for `i ≥ 1`, zero differential | `(ℤ/p^i)^∧ = lim_n ℤ/p^min(i,n) = ℤ/p^i`; torsion bound `c_i = i`, unbounded in `i`; `H^i` killed by `p^i`, complete; `M^∧ = M = Λ_p M` | True | none |
| §1.10 cohomology law on the same complex | each `i ≥ 1`; `i = 0` | `H^i(M)^∧ = ℤ/p^i = H^i(Λ_p M)`; at `i = 0`: `0 = 0`, with `H^1 = ℤ/p` bounded | True | none |
| §1.10 Check 5 (torsion conditions) | `ℤ[q]/(q²−1)`, `f = q−1 = (0,−2)`, `g = 2`, basis `e₁ = (1,1)`, `e₂ = (0,2)` | `f`-torsion: `2b = 0`, so `{(a,0), a even}`, killed by `f`; `f e₁ = −e₂`, `f e₂ = −2e₂ ≡ 0`: `N/2N = 𝔽₂[f]/(f²)`, 4 elements, `f ≠ 0`, `f² = 0` | True | none |
| Consumer sentence, lines 2886–2887 | QWittVectors §9.5 at this head | proof line 1195 and *Needs* line 1197 cite DerivedModuleAlgebra §1.10; no `gap:cohomology-completion` remains in that README | True | none |

The rows of the earlier reviews for the remaining laws and Checks of §1.10 and for §0.26 stand as in the previous review, of `9699a59`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | DerivedModuleAlgebra §0.K.1, §§1.1–1.4 | yes | yes, as in the previous reviews | internal; the unit cites no other roadmap |
| Downstream consumers (lines 2886–2887) | QWittVectors §9.5 | yes, line 1195 | yes: it uses the cohomology/completion comparison of §1.10 | a consumer, not a supplier |

- Source locators: none in the changed passages; §1.10 cites no source and writes out its routes. Of the fifteen seeded targets only 1.10 lies in the pull request's change. The README flags no locator as unverified.
- Library declarations: none newly cited since `9699a59`; the five Tau Ceti names of §1.10's *Needs* line were confirmed at the pin by the previous review and the pin has not moved.
- Cross-roadmap citations resolved at this head: 4 (QWittVectors §9.5 on §1.10; CohomologyOfGroups 6.3, 6.4, 6.7 on §0.26).
- Ids: `main` ends Layer 3 at §1.9, so §1.10 is free there; the other open revision of this folder (the flat-cohomology gap batch) numbers its Layer 3 additions 1.11–1.14, so no id is added twice. The two heads conflict textually in this README; the description lists that revision under the folder, and whichever merges second is rebased on the first.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedModuleAlgebra/Suggested.lean` exits 0 with 33 "declaration uses `sorry`" warnings and nothing else.
- Automatic checks: all of the worker's pass at this head.

Overlap check: read DerivedDeRhamCohomology, EnhancedDerivedSheaves, SpectralSequencesAndConvergencePartII; nothing shared.

Source independence: changed passages only; 0 passages changed since the previous review, and the pull request's passages (§1.10 and the consumer sentence) cite no source; largest share StacksMA, 45 of 211 bracketed citations; contents not compared again, since the change adds, removes or reorders no layer.

Research link: §1.10 generalises the completion lemma that QWittVectors §9.5 needs for q-de Rham–Witt complexes (Wagner 2024, per that README), in the setting of Bhatt–Scholze 2019 derived completion. Rests on the READMEs and StacksMA §15.95.

## Not verifiable

- IllusieCC is settled as uncertified; the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
