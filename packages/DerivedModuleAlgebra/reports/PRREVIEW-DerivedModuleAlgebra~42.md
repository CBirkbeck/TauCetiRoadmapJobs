# Review of DerivedModuleAlgebra (pull request #5319 at 7352636)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the previous review of `7352636`, and this round read the pull request's title and description against the head. Every sentence of them that concerns this folder holds at the head: §1.10 stands between §1.9 and §§1.11–1.14, the folder adds no §S.2, §0.26 is on `main` and CohomologyOfGroups cites it where the description says. There are no findings and no small corrections; one format note is carried over, not blocking, and nothing is left for a human to decide.

## N01 — The guide to the layers still does not place §1.10

"How to read the build" describes Layer 3 as "Sections 1.1–1.9 prove the exactness …" (line 64) and then, in a separate sentence, §§1.11–1.14 (line 69); §1.10 is the one unit of the layer neither sentence covers. Writing "Sections 1.1–1.10" and adding "and the completion of unbounded complexes with bounded torsion" would place it.

## Previous findings

The previous report (of `7352636`) had no finding; its two remarks:

- C01 — repaired: the description now reads "each at the end of its layer or numbered group (DerivedModuleAlgebra §1.10 aside: it stands in numerical order between §1.9 and §§1.11–1.14, the last units of its Layer 3 on `main`)".
- N01 — not repaired: line 64 still reads "Sections 1.1–1.9 prove the exactness of the supplied derived limit and build the tensor–Hom adjunction, …"; written again above as N01.

## Verified sound

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.10 degreewise and cohomology laws (cited by the description) | `A = ℤ`, `f = p`, `M = [ℤ --p→ ℤ]` in degrees 0, 1 | terms torsion-free, `c = 0`; `M^∧ = [ℤ_p --p→ ℤ_p]`: `H⁰ = 0 = 0^∧`, `H¹ = ℤ_p/p = ℤ/p = (ℤ/p)^∧_p` | True | none |
| §1.10 torsion conditions and two parameters | `N = ℤ`, `f = g = p`; Check 5: `ℤ[q]/(q²−1)`, `f = q−1`, `g = 2` | `ℤ_p` torsion-free, `ℤ_p/p = ℤ/p = (ℤ/p)^∧`; `(ℤ_p)^∧_p = ℤ_p = Λ_(p,p)ℤ`. Check 5: `f = (0,−2)`, `f^nN = 0 × 2^nℤ`, `[N^∧ : 2N^∧] = 2·2 = 4 = |𝔽₂[f]/(f²)|` | True | none |
| §0.26 five-term sequence (cited by the description) | double complex in row `q = 0`; the README's four-generator Check | row `q=0`: `E²_(p,0) = H_p`, `E²_(0,1) = 0`, sequence `H₂ → H₂ → 0 → H₁ → H₁ → 0` exact; Check: `0 → R → R → 0 → 0 → 0` exact iff `d²` bijective | True | none |
| Description: "§1.10 … between §1.9 and §§1.11–1.14, the last units of its Layer 3 on `main`" | Layer 3 headings at the head and on `main` | head: 1.9, 1.10, 1.11–1.14, then Layer 4; `main`: 1.9, 1.11–1.14, no 1.10 | True | none |
| Description: "no longer adds §S.2 or a sentence on CohomologyOfGroups"; "CohomologyOfGroups cites it in its 6.3, 6.4 and 6.7" | folder diff; CohomologyOfGroups on `main` | diff: 106 insertions, one heading (§1.10), one consumer sentence (QWittVectors); §0.26 cited in the *Needs* of 6.3, 6.4 and 6.7; the batch that added §0.26 is merged | True | none |
| Title and counts | 15 = 9 + 6; 13 = 9 + 3 + 1; 9 = 6 citations + 3 stated by the consumer | table of new units has 6 rows, this folder's row "§1.10, QWittVectors"; QWittVectors at the head cites §1.10 and holds 0 gap tokens (35 lines with one on `main`) | True | none |

The rows for the untouched statements stand as in the previous review, of `7352636`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | DerivedModuleAlgebra §0.K.1, §§1.1–1.4 | yes | yes | internal; the unit cites no other roadmap |
| Downstream consumers | QWittVectors §9.5 | yes | yes: its route, *Needs* and supplier contract cite §1.10 with `f = q−1`, `g = p` | a consumer, not a supplier |

- Source locators: none checked this round; the folder is unchanged, §1.10 cites no source, and the README flags no locator as unverified.
- Library declarations: none newly opened; the seven named by §1.10 were opened at the pin in the previous review and the pin is unchanged.
- Cross-roadmap citations resolved: QWittVectors on §1.10 (4 places at this head); CohomologyOfGroups on §0.26 (three *Needs* lines, plus its scope and contract entries); no roadmap, on `main` or at an open head, cites a §S.2 of this roadmap.
- Record: no layer, heading or line of the README at the merge base is removed or retitled (106 insertions, 0 deletions); `Suggested.lean` is untouched.
- Other pull requests: a trial merge of this head with the present `main` is clean; the one other open pull request changing the folder (the marking of core roadmaps) merges cleanly with this one and is still open.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Nothing changes outside the pull request's ten named folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedModuleAlgebra/Suggested.lean` exits 0 with 33 "declaration uses `sorry`" warnings and nothing else.
- Automatic checks: all of the worker's pass at this head.

Overlap check: read DerivedDeRhamCohomology, EnhancedDerivedSheaves, SpectralSequencesAndConvergencePartII; nothing shared (DerivedDeRhamCohomology states the bounded-torsion completion only for a divided power ring and cites this roadmap's §§1.2–1.5; EnhancedDerivedSheaves compares its sheaf completion with the module completion supplied here).

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share StacksMA, 45 of 208 bracketed citations; contents not compared, since the change adds, removes or reorders no layer.

Research link: §1.10 generalises the completion lemma that QWittVectors §9.5 needs for q-de Rham–Witt complexes (Wagner, Lemma 4.25, per that README), within the derived completion of Bhatt–Scholze 2019 and Stacks §15.93–15.95. Rests on the READMEs and StacksMA.

## Not verifiable

- IllusieCC is settled as uncertified; the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
