# Review of ErdosProgressionPowers (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: this folder has not changed since `e330f9b`, so the round reads the pull request's title and description against this head and re-resolves the six citations the pull request rewrote, since the supplier READMEs they point into changed meanwhile. The three sections cited (EllipticCurves §8.4, EllipticCurveModularity §§R29.3.5 and R29.4.3) exist at this head under the titles the README quotes and state what is used; the title and description say nothing this folder contradicts and leave no change of it unstated. Accepted with no finding, no small correction and no format note. Nothing is left for a human to decide.

## Previous findings

The previous review, of this folder at `e330f9b`, had no finding, no small correction and no format note; there is nothing to account for.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| EllipticCurves §8.4, the algorithmic Szpiro ratio and the semistable algorithmic–Artin comparison (cited at README lines 396, 435, 1554, 1737, 1779) | `y²+y=x³−x²−10x−20` (11.a2) | b₂=−4, b₄=−20, b₆=−79, b₈=−21; Δ = 336+64000−168507−56880 = −161051 = −11⁵; c₄ = 496, prime to 11: multiplicative, exponent 1; ratio 5 | agrees with the section's Check; exponent 1 is the semistable case the README consumes |
| same, the hypothesis N > 1 | N = 1 | log N = 0, so the quotient is 0/0 in ℝ and reads 0 in Lean | hypothesis stated in §8.4 |
| EllipticCurveModularity §R29.4.3, level equals conductor (cited at line 1814) | 11.a2; an oldform of level 22 with the same good traces | level 11 = conductor 11; level 22 ≠ 11 for the oldform | "newform" is needed and stated |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `e330f9b`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 (*Needs:*, line 435) | EllipticCurves §8.4 | yes, at head: "8.4 The Szpiro ratio and the conjecture statements" | yes: it names the semistable case of the algorithmic–Artin comparison as its milestone, for curves with exponents 0 and 1 | unchanged since `e330f9b`; EllipticCurves is unchanged since then too |
| contract “From EllipticCurveModularity” (line 1814) | EllipticCurveModularity §R29.3.5 | yes, at head: "R29.3.5 The newform of an elliptic curve" | yes: the attached normalized weight-two newform of level `N_E` | that README changed since `e330f9b` in citations only; heading and statement as before |
| contract “From EllipticCurveModularity” (line 1814) | EllipticCurveModularity §R29.4.3 | yes, at head: "R29.4.3 The level is the conductor" | yes: `M = N_E` for every attached newform, prime by prime | as above |

- Folder: 0 lines changed since `e330f9b`; against the merge base 6 lines of the README, all citations; `Suggested.lean` and `metadata.toml` (`topic = "math.NT"`, `core = true`) unchanged; no heading, layer or declaration removed or added.
- Cross-roadmap citations resolved: 3 (the three rows above, each heading and statement read at this head); the layer citations of R29.3, R29.4 and R29.6 at lines 359, 435 and 1535 resolve to layers that still exist. Source locators: none in the changed lines; the seeded sample has no target in them.
- Pull request text: read in full against this head. For this folder it says that citations of a single section's title or object name the section and that only citations change, which is what the six lines show. Counts checked: 91 READMEs and 15 `Suggested.lean` files against `main`; EllipticCurves Layer 8 has 7 sections, EllipticCurveModularity R29.3 has 5 and R29.4 has 4; the record file holds 2421 editorial and 48 strengthened units.
- Dependency check: `depcheck: 163 roadmaps, 1096 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives exactly eight `declaration uses sorry` warnings (lines 141, 155, 184, 201, 209, 215, 224, 237) and no error.
- Automatic checks: all passed; their one note, the bare `import Mathlib`, is never a finding. Changes outside the pull request's own roadmap folders: only its fingerprint-change record.
- Overlaps: one other open pull request changes this folder and merges cleanly; no id this README cites is dropped by an open pull request; this pull request drops no id of this roadmap.

Overlap check: read EllipticLegendreCharacterInterfaces, EllipticCurveModularityPartII and AnalyticNumberTheoryPartI; nothing shared.

Source independence: 0 passages compared, since the folder is unchanged since `e330f9b` (changed passages only); largest share BS20; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–6 prove Bennett–Siksek (2020), Theorem 2, under explicit prime estimates, and fixed-length finiteness through Darmon–Granville (1995) and Faltings (1983); Layer 7 proves Erdős–Selfridge (1975). This rests on the README's summary and on BS20 as read.

Scope: mainstream mathematics — number theory; the change adds no section, target or source. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020), 355–392 (verified on the journal's page); Erdős–Selfridge, Illinois J. Math. 19 (1975), and Darmon–Granville, Bull. LMS 27 (1995), as the README's references give them. No cited author matches the pull request's author.

## Not verifiable

- The fingerprint changes: the fingerprint report for this head could not be made (the head conflicts with the branch it merges into, so there is no merge to check), so the kinds the pull request's record under `goals/fingerprint-changes/` gives were not checked. Its entry for this roadmap is one unit, `editorial`.
- BS20 printed page numbers: the cache holds arXiv v1, whose pages differ from the published version; only section, equation and theorem numbers were checked, in an earlier review.

## Source issues

- none

## For the human reviewers

- none
