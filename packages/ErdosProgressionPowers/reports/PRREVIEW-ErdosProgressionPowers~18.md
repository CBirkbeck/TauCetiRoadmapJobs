# Review of ErdosProgressionPowers (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the change since `1fc077c`. The pull request's own change there is three citations, which now name EllipticCurves §8.4 (twice) and EllipticCurveModularity §R29.3.5 instead of their layers; the other changed lines are generated files and `metadata.toml` brought in by a merge of `main`. The three citations resolve at this head and state what the sentences use, so the previous review's one small correction is repaired; no statement and no Lean declaration changes. Accepted with no finding, one small correction and no format note. Nothing is left for a human to decide.

## C01 — One citation of a single section's title on a changed line still names the layer

The description says "Citations elsewhere of a single section's title or object name that section; the rest stay layer citations". In the contract under “From TauCetiRoadmap.EllipticCurveModularity” (line 1814), the first citation now names its section, but the second still reads "R29.4's “The level is the conductor”". This pull request divides Layer R29.4 into four sections, and that title is the heading of §R29.4.3 at this head. The sentence stays true, since a layer citation reaches every section of the layer, but a reader of the description expects the section. The smallest change is "§R29.4.3's “The level is the conductor”". R29.6 is not divided, so "R29.6's modularity theorem" is right as it stands.

## Previous findings

The previous review, of this folder at `1fc077c`, had no finding. Its one small correction (three citations of a single section's object that named the layer) is repaired at all three places: line 1554 reads "its §8.4 owns the semistable algorithmic–Artin conductor comparison", line 1779 "§8.4’s semistable algorithmic–Artin conductor comparison", and line 1814 "§R29.3.5's “The newform of an elliptic curve,”". The repair introduced no new problem: "its" on line 1554 refers to EllipticCurves, the subject of the sentence, and line 1779 stands under the heading that names EllipticCurves.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| EllipticCurves §8.4, semistable algorithmic–Artin comparison (cited on lines 1554 and 1779) | 11a1 at 11 (I₅); at 2 (good) | Ogg v(Δ)−m+1 = 5−5+1 = 1, Artin codim V^I + Sw = 1+0 = 1; at 2 both 0 | agree; §8.4 names the semistable case as its milestone |
| same, boundary of "semistable" | y²=x³−x at 2 (type III) | v(Δ)=6, m=2, Ogg 6−2+1 = 5 = f₂ of conductor 32; exponent ≥ 2, outside §8.4, supplied by NeronModels §5.3e | "only at semistable primes" (line 1737) true |
| EllipticCurveModularity §R29.3.5, newform of E (line 1814) | E = 11a1, y²+y=x³−x² | #E(𝔽₂)=5 so a₂=−2; #E(𝔽₃)=5 so a₃=−1; the level-11 newform η(z)²η(11z)² has c₂=−2, c₃=−1 | agree |
| §R29.4.3, level equals conductor (line 1814, C01) | same curve | level 11; conductor 11¹ from the row above | agree |
| Contract sentence on line 1816: level-lowered newform (BS20 §2, Theorem 3) | E = 11a1, ℓ=5 | ord₁₁(Δ)=5, 11 ∥ M and 5 ∣ 5 give M₀ = 11/11 = 1; no weight-2 newform of level 1; E[5] is reducible (rational 5-torsion), so the hypothesis fails | irreducibility hypothesis needed, as the source states it |

The rows of the previous review for untouched statements stand as in that review, of `1fc077c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership | EllipticCurves §8.4 | yes, at head | yes: the semistable case of the algorithmic–Artin comparison (exponents 0 and 1) is its milestone | changed from Layer 8 |
| contract “From EllipticCurves” | EllipticCurves §8.4 | yes, at head | yes | changed from Layer 8 |
| contract “From EllipticCurveModularity” | EllipticCurveModularity §R29.3.5 | yes, at head | yes: defines the attached weight-two newform F_E of level N_E | changed from R29.3 |
| contract “From EllipticCurveModularity” | EllipticCurveModularity R29.4, R29.6 | yes, layers at head | yes: §R29.4.3 proves M = N_E; R29.6 states modularity | layer citations; C01 |

No changed line is a *Needs:* line; §1.1's *Needs:* line is as the previous review resolved it.

- Source locators checked against the text: BS20 §2, equation (3) and Theorem 3 (BS20 lines 160 and 173), the locators beside the changed line 1814; the cache holds arXiv v1. Seeded sample: none of its fifteen targets lies in a passage changed since `1fc077c`.
- Cross-roadmap citations resolved: 4 rows above, at this head (EllipticCurves headings 8.1–8.7; EllipticCurveModularity headings R29.3.1–R29.3.5 and R29.4.1–R29.4.4; R29.6 is one undivided layer).
- Record: the README's layer headings are those of the merge base (Layers 0–2 and 4–7), none removed or retitled; the folder's change against the merge base is 6 lines of the README, all citations; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 108 roadmaps, 503 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives exactly eight `declaration uses sorry` warnings (lines 141, 155, 184, 201, 209, 215, 224, 237) and no error.
- Automatic checks: all passed; their one note, the bare `import Mathlib`, is never a finding. `metadata.toml` has `topic = "math.NT"` and `core = true`, from `main`.
- Overlaps: no other open pull request changes this folder; no id this README cites is dropped by one; this pull request drops no id of this roadmap.

Overlap check: read EllipticLegendreCharacterInterfaces, EllipticCurveModularityPartII and AnalyticNumberTheoryPartI; nothing shared. The objects of the changed lines have one owner each: the semistable algorithmic–Artin comparison is EllipticCurves §8.4, and the newform of an elliptic curve is EllipticCurveModularity §R29.3.5.

Source independence: 3 changed passages compared with 1 source (BS20 §2, the locator beside the changed contract line), none shared (changed passages only); largest share BS20; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–6 prove Bennett–Siksek (2020), Theorem 2, under explicit prime estimates, and fixed-length finiteness through Darmon–Granville (1995) and Faltings (1983); Layer 7 proves Erdős–Selfridge (1975). This rests on the README's summary and on BS20 as read.

Scope: mainstream mathematics — number theory; the change adds no section, target or source. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020), 355–392 (verified on the journal's page); Erdős–Selfridge, Illinois J. Math. 19 (1975), and Darmon–Granville, Bull. LMS 27 (1995), as the README's references give them. No cited author matches the pull request's author.

## Not verifiable

- The fingerprint changes: the fingerprint report for this head could not be made, so the kinds the pull request's record under `goals/fingerprint-changes/` gives were not checked.
- BS20 printed page numbers (pp. 358–359 beside the changed contract line): the cache holds arXiv v1, whose pages differ from the published version. Only the section, equation and theorem numbers were checked.

## Source issues

- none

## For the human reviewers

- none
