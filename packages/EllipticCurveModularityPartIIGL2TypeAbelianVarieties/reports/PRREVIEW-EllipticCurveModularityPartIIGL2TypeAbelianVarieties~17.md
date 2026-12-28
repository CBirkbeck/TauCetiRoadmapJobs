# Review of EllipticCurveModularityPartIIGL2TypeAbelianVarieties (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `a634f00`: the folder is the one the previous review accepted, and this round read the pull request's title and description against it and resolved again the suppliers the folder's citations name, two of which changed since. No finding and no small correction; two format notes, neither blocking. Nothing is left for the human reviewers.

## N01 — `README.md`, `## Scope and ownership`, line 1473, says the imports are at the layers “specified below”

The sentence ends “imported at the layers specified below”, but `## Scope and ownership` stands after Layers 1–6: “above”. The pull request edits this line (its citation of SerreModularityByCompatibleSystems §S6.3), so the word can be corrected with it.

## N02 — Untouched text: `README.md`, Conventions (line 47), §2.1 (lines 337 and 357) and the supplier table (line 1490), write two proposed names of a supplier in code font

`TateModule.residualRep` and `TateModule.lambdaTateModule` are declared in no `Suggested.lean` and not in the pinned libraries; ArithmeticGaloisRepresentations §§6.1 and 6.4 give them in italics as intended signatures. A reader who searches for them as declarations finds nothing. Saying “the map ArithmeticGaloisRepresentations §6.1 calls `TateModule.residualRep`” (and likewise for §6.4) would be enough. The pull request does not change these passages; it is for a separate pull request.

## Previous findings

The previous review had no finding and no small correction. Its one format note:

- N01 — not repaired: line 1473 still ends “imported at the layers specified below”. Written again as N01 above; the line is one the pull request edits, so the title no longer calls it untouched text.

**Automatic checks.** All passed at this head. The check of the direction of supply, run again, reports 157 roadmaps, 1040 edges and 0 problems, with no UPWARD or CYCLE line. The check of the needs of sections, run again, reports 0 findings against the merge base. `Suggested.lean` elaborates with `declaration uses sorry` three times and nothing else. Against `main` the pull request changes in this folder only the README (8 insertions, 8 deletions, all citation ids).

**The pull request's text.** The title and the description were read against this head. The description has no entry for this folder; its sentences “Citations elsewhere of a single section's title or object name that section” and “In the other changed READMEs only citations change, or names and numbers that belong to one” describe the folder's whole change: eight lines, each replacing a layer citation by a section id (EllipticCurveModularity §§R29.1.1, R29.3.1, R29.3.5 and R29.4.3, AutomorphicGaloisRepresentationsPartII §AG2.P.4, SerreModularityByCompatibleSystems §S6.3). No heading, layer or `Suggested.lean` declaration of the folder is removed, added or renumbered, and no supplier is added or dropped, so the description leaves nothing unstated about it. Its closing count, 91 READMEs, 15 `Suggested.lean` files and the classification file, is what the diff against `main` shows (107 files).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.6 step 2 (line 702), citing EllipticCurveModularity §R29.3.1: an algebraic integer in primes above infinitely many ℓ vanishes | `α = 6` in ℤ; `α = 1 + i` in `ℤ[i]`; `α = 0` | `6`: norm 6, primes over 2 and 3 only. `1 + i`: norm 2, one prime, over 2. `0`: norm 0, in every prime | §R29.3.1 states exactly this for `α ∈ 𝒪_K` and an infinite set of rational primes; nonzero norm has finitely many prime divisors | none |
| Scope paragraph and supplier table (lines 1473, 1498), citing SerreModularityByCompatibleSystems §S6.3 for the strong Serre theorem | `p = 2`, très ramifiée; `p = 3` | weight bounds: `2 ≤ k ≤ 4` at `p = 2` (`p² − 1 = 3` would exclude weight 4); `2 ≤ k ≤ 8` at `p = 3` | §S6.3 states a newform of weight `k(ρ̄)`, level `N(ρ̄)` for every odd absolutely irreducible `ρ̄`: the prescribed weight and prime-to-ℓ level the table names | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a634f00`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 (Check) | EllipticCurveModularity §R29.1.1 | yes (“Rational endomorphisms, including geometric complex multiplication”) | yes: `End_ℚ(E₀) = ℤ` | unchanged since `a634f00` |
| §3.6 (step 2) | EllipticCurveModularity §R29.3.1 | yes | yes, first row above | unchanged since `a634f00` |
| §4.3 (step 1) | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes (“Arbitrary-rank compatible data and operations”) | yes, as in the previous reviews; that folder did not change since | unchanged |
| §4.3 (step 1) | AutomorphicGaloisRepresentations §§3.11, 4.9 and 7.3 | yes, all three headings | yes; since `a634f00` that README changed three citation lines only (a roadmap's name written before `§AG2.0.4` and `§AG2.0.15`, `§0.6` added to one *Needs:*), none in these sections' statements | supplier changed outside them |
| §4.5 | EllipticCurveModularity §§R29.3.5 and R29.4.3 | yes | yes, as in the previous review | unchanged |
| Scope, supplier table | SerreModularityByCompatibleSystems §S6.3 | yes | yes, second row above; since `a634f00` that README changed one *Needs:* line of another section | supplier changed outside it |

- Source locators checked against the text: none; the folder did not change, and no changed line of the pull request in it carries a source locator. The seeded sample falls in no changed passage.
- Library declarations opened: none; `Suggested.lean` is unchanged (0 declarations added, removed or restated). The two names of N02 were searched in the pinned Tau Ceti and in every roadmap's `Suggested.lean`: no declaration.
- Cross-roadmap citations resolved: the 6 section ids of the folder's 8 changed lines, at this head, and the 3 sections of AutomorphicGaloisRepresentations cited beside them.
- Merge base against head: 0 headings removed, added or retitled; no layer id changed; 6 layers at both.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Automatic checks: all passed; direction of supply 157 roadmaps, 1040 edges, 0 problems; needs of sections 0 findings. Elaboration: three `declaration uses sorry` warnings (lines 77, 92, 101), nothing else.
- Overlap check: read EllipticCurveModularity (it hands GL₂-type modularity to this roadmap, which cites its R29 for dimension one), EllipticCurveModularityTotallyReal, ClassicalSerreModularity; nothing shared. The other open pull request that changes this README merges cleanly with this one; the ids two open pull requests add to one supplier are additions to other folders of this pull request, not to this one.
- Filed text: none found.

Source independence: changed passages only; 0 passages compared with 0 sources (no line of the folder changed since `a634f00`); largest share Ribet92, 54 of 84 locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the headline targets are Ribet's 1992 theorems on GL₂-type abelian varieties and ℚ-curves, unconditional by Khare–Wintenberger 2009; Freitas–Le Hung–Siksek 2015 and Caraiani–Newton 2023 use modularity of ℚ-curves over quadratic fields. Rests on the README's statement of purpose and its sources Ribet92, KW-I, FLHS15, CN23.

Scope: mainstream mathematics — number theory. Ribet, Progress in Mathematics 224 (Birkhäuser, 2004), 241–261; Khare–Wintenberger, Inventiones mathematicae 178 (2009), 485–504; Freitas–Le Hung–Siksek, Inventiones 201 (2015), 159–206 (Crossref records of the three DOIs); Carayol, Ann. Sci. ENS (4) 19 (1986), 409–468 (Numdam page). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into), so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- The part of the description after the folder-independent entries (its entries for other roadmaps) was read only for what bears on this folder; each other folder's review checks its own entry.

## Source issues

- none

## For the human reviewers

- none
