# Review of ModularityAndLanglandsExtensionsPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review at an unchanged head: the folder has 0 changed lines since the previous review of `5ec944d`, so this round reads the pull request's title and description against the folder's change from `main` (30 lines of the README, citations only) and finds that every sentence bearing on this folder holds. There are no findings, one small correction and one format note, both carried from the previous report, both about text the pull request does not touch, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: two supplier contracts are still stated as gaps (§§6.9 and 12.3 and the supplier contracts)

The pull request does not touch these passages. The *Needs:* line of §6.9 (line 187) cites CompletedCohomologyAndLocalGlobalCompatibility §0.7 with `gap:drinfeld-steinberg-detection`, the *Needs:* line of §12.3 (line 1295) cites GlobalGaloisDeformations §8.5 with `gap:tensor-taylor-wiles-primes`, and the supplier contracts spell each out as what the supplier "must provide" (lines 2537 and 2680). No roadmap states either, so an implementer of the sections that rest on them has no supplier section to cite. The repair is to state the tensor Taylor–Wiles prime selection of nt26 §4 as a new section at the end of GlobalGaloisDeformations Layer G7, and the inputs of th24 Theorem 6.11 as a new section at the end of Layer 0 of CompletedCohomologyAndLocalGlobalCompatibility, and to cite them; or to state either here if it is special to this roadmap. This is for a separate pull request.

## N01 — Untouched text: step (3) of the proof sketch of §11.6 still cites a layer by the title of the section its *Needs:* line names

The sketch (line 932) cites "PotentialAutomorphyInfrastructurePartII Layer 8" with the title "Global lifts with prescribed local components (Schur form)", which is §8.14, the id the *Needs:* line of the same section gives. The citation resolves, and the description says that some citations by title still name their layer; `§8.14` there would make the sketch and the *Needs:* line agree.

## Previous findings

The previous report (at the same head `5ec944d`) had no findings. Its two remarks:

- C01 — not repaired (untouched text, written again as C01): "GlobalGaloisDeformations §8.5 (gap:tensor-taylor-wiles-primes)" and "CompletedCohomologyAndLocalGlobalCompatibility §0.7 (gap:drinfeld-steinberg-detection)" stand as before.
- N01 — not repaired (untouched text, written again as N01): "(PotentialAutomorphyInfrastructurePartII Layer 8, "Global lifts with prescribed local components (Schur form)")" stands in the sketch of §11.6.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §13.4 *Needs:*, AutomorphicGaloisRepresentationsPartII §§AG2.6.30, AG2.6.38 (cited by the pull request's changed text) | titles quoted on the line against the headings of the two ids, on `main` and at this head | AG2.6.30 "Complex and local coefficient conjugation"; AG2.6.38 "Coefficient independence of tensor automorphy" (two RAESDC factors over totally real `F`): equal in both copies | citations true |
| §13.4 Check, slots not interchangeable (`r = 4`, `q = 43`) | `x` of order 7, `y` of order 3 in `𝔽_43^×` (order 42 = 2·3·7) | eigenvalues `x^{±1} y^{3−2j}`, exponents of `y`: 3, 1, −1, −3; `y³ = y^{−3} = 1`, so `x·y³ = x·y^{−3} = x` twice; orders of `±x^i` are 1, 2, 7, 14, never 3 | Check true |
| §11.6 *Needs:*, PotentialAutomorphyInfrastructurePartII §§0.9, 1.1, 5.4, 5.5, 5.7, 5.8, 7.15, 8.7, 8.14, 8.16, 8.18 | eleven ids against the headings on `main` and at this head | eleven of eleven headings found with the titles the line replaced (0.9 soluble base change, …, 8.18 auxiliary-place lifting), identical in both copies | citations true |
| §11.6 and contracts, AutomorphicGaloisRepresentationsPartII §AG2.5.3 | heading against quoted title | "AG2.5.3 Caraiani’s full away-prime compatibility", in both copies | citation true |
| Headlines §§14.4–14.5 (unchanged) | elaborated again | two `declaration uses sorry` warnings (lines 103 and 123), nothing else | consistent |

The rows of the previous review, of `5ec944d`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed since `5ec944d`) | — | — | — | the diff changes no section; the table of the previous review of `5ec944d` stands |

- Change since `5ec944d`: 0 lines in the folder, no file outside it. Change against `main`: 30 lines of the README (11 insertions, 19 deletions), all citations; 0 headings and 0 Lean declarations removed or added; 6 layers at the merge base and at this head, same ids and titles.
- Pull request text, read against this folder: the title and the description do not name this roadmap; it falls under "In the other changed READMEs only citations change", which holds (every changed line is a citation: AG2.5 → §AG2.5.3, AG2.6 → §§AG2.6.30 and AG2.6.38, eleven titles → ids of PotentialAutomorphyInfrastructurePartII). "Citations by title still name the layer" holds here (N01; the Layer 0 citation in §13.3). No section, declaration or supplier of this folder is removed, renumbered or added, so nothing is left unstated.
- Description's totals checked against the record file: 85 roadmap entries summing to 2421 editorial sections, 48 strengthened section entries (2469 in all); 91 READMEs and 15 `Suggested.lean` files changed against `main`; one file outside the roadmap folders, the record file. This roadmap's entry: 13 sections, editorial.
- Cross-roadmap citations resolved: 14 ids (11 of PotentialAutomorphyInfrastructurePartII, 3 of AutomorphicGaloisRepresentationsPartII), each opened on `main` and at this head.
- Seeded sample: no sampled target lies in a changed passage (there is none since `5ec944d`); none re-read. No source locator changed.
- Elaboration: `lake env lean` on `Suggested.lean`, `sorry` the only warning (two theorems).
- Dependency check: `depcheck: 160 roadmaps, 1130 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Automatic checks: all pass; 2 gaps inherited from `main` (C01). Open pull requests: none drops a cited id; the one other open pull request changing this README merges cleanly.
- Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; the change adds no object and only renames citations of sections PotentialAutomorphyInfrastructurePartII and AutomorphicGaloisRepresentationsPartII own; nothing shared.

Source independence: changed passages only; 0 passages changed since `5ec944d`, so 0 passages compared with 0 sources; none shared; largest share nt26; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Newton–Thorne's symmetric power functoriality for Hilbert modular forms (nt26, 2026) and for holomorphic newforms over ℚ (Newton–Thorne 2021, I and II), with Thorne's level raising (th24, 2024); §§13.3–13.4 are nt26 Lemmas 5.6–5.8. Rests on the README's summary and nt26 §5.

Scope: mainstream mathematics — number theory; headlines are Newton–Thorne, Publ. Math. IHÉS 134 (2021), 1–116 (Numdam record read) and part II; Ann. of Math. 203(1) (2026) and Thorne, Proc. LMS (2024), DOIs resolving to Project Euclid and the LMS. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record for this folder's sections: the fingerprint report could not be made (the head conflicts with the branch it merges into), so they were not checked.
- The description's count of 86 roadmaps with altered fingerprints: the record file has 85 roadmap entries and 48 section entries, and the count was not recomputed from the fingerprints.

## Source issues

- none

## For the human reviewers

- none
