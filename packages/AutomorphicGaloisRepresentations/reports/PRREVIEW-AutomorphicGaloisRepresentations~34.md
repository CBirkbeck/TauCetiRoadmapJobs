# Review of AutomorphicGaloisRepresentations (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `79dc593`. The one earlier finding is repaired: §3.14 and its supplier-contract entry now cite AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1 and AL.3.6.3, and §AL.3.6.3 at this head states the nonvanishing of `L(θ,1)` that the pole argument uses. Two small corrections (one carried over on untouched text, one on the merge-order paragraph of the description) and one format note, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: "How to read the build" says every internal prerequisite points backward, while §0.7 needs §3.10

`README.md`, "How to read the build" (line 90): "The internal prerequisites of each subsection point backward in this build." §0.7's `*Needs:*` line lists §3.10, a Layer 0 section resting on a Layer 3 one, so the sentence is not true of this head. The edge creates no cycle. A clause naming the exception ("except §0.7's tensor identification, which uses §3.10") makes it true. The open pull request "Tighten up crystalline-period citations" already rewrites this sentence in that sense; if it lands, nothing is needed here.

## C02 — The description's merge-order paragraph does not name the open pull request that rewrites the same `*Needs:*` line of §4.2

The pull request "Tighten up crystalline-period citations" (#7288, same author) changes this README too. Compared hunk by hunk against `main`: its change to §0.7's `*Needs:*` line is word for word this pull request's, but its `*Needs:*` line of §4.2 (line 2015 here) opens "§§0.7 and 3.10 (quaternionic surfaces, the tensor comparison, and the unrestricted Hilbert attachment)" where this head keeps the linked §3.10 and writes "§0.7 (Quaternionic surfaces and weight-monodromy)" in place. The two lines state the same edges in different words, so the second to merge conflicts on that line. The description's "Merge order" names #7285, #3027 and #4629 only. A sentence there saying which of the two lands first, and that the other takes its wording of the §4.2 line, would be right.

## N01 — In §0.7's `*Needs:*` line the roadmap's own §3.10 follows directly after another roadmap's section

"ArithmeticGaloisRepresentations §2.6; §3.10 for the tensor identification" (line 1174) can be read as ArithmeticGaloisRepresentations §3.10. Writing it as the other own-section citations are written (the linked heading "3.10 The unrestricted Hilbert constructor"), or placing it before the supplier items, would remove the doubt.

## Previous findings

- R01 — repaired: line 1910 now reads "AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1 and AL.3.6.3", and the contract entry (line 3786) is headed "§§AL.3.6.1 and AL.3.6.3."; §AL.3.7.1 is no longer cited. No new problem introduced.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes (heading at this head and on main) | yes: `n=2`, `m=1` completed function entire; `n=m=1` simple pole at 1 exactly for `θ=1` | changed line |
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes (heading at this head and on main) | yes: `L^S(s,π₁×π₂)` has no zeros on `Re(s)≥1`; at `π₁=θ`, `π₂=1` this is `L^S(θ,1+a₁−a₂)≠0` | changed line; text of §AL.3.6.3 not altered by this pull request |
| §3.14 | ArithmeticGaloisRepresentations §§1.1–1.10, Layer 5 | yes | yes | unchanged item, as in the previous review |
| §3.14 | GL2AutomorphicRepresentationsAndTransfer R17.4 | yes | yes | unchanged item |
| §3.14 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes (on main) | yes | unchanged item |

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.14 pole argument, `a₁=a₂`, `θ≠1`, against §AL.3.6.3 | `F=ℚ`, `θ=χ₄`; `θ=χ₋₃` | `L(χ₄,1)=π/4≈0.785`; `L(χ₋₃,1)=π/(3√3)≈0.605`; both finite nonzero, as §AL.3.6.3 at `n=m=1` gives | right side has pole order 1, left side entire: contradiction holds | none |
| §AL.3.6.3 pole clause at `π₁=θ`, `π₂=1` | finite-order `θ` | pole at `1+it` needs `θ=|·|^(−it)`; finite order forces `t=0`, `θ=1`; simple | agrees with §3.14 "simple pole iff `a₁=a₂`, `θ₁=θ₂`" and with §AL.3.6.1 | none |
| §3.14, `a₁>a₂` | `a₁−a₂=1`, `θ=χ₄`; `θ=1` | `L(χ₄,2)=G≈0.916`; `ζ(2)=π²/6≈1.645`; both in `Re(s)≥1` | covered by §AL.3.6.3 | none |
| removed Euler factors on the right | `θ=χ₄`, `p=3`, `t=1` | `1−χ₄(3)·3⁻¹=4/3≠0`; in general `|θ(ϖ)q^(−t)|≤1/2<1` | full and partial values vanish together | none |
| §3.14 left side entire | `n=2`, `m=1` in §AL.3.6.1 | completed function entire; `1/Γ` factors entire; removed finite factors are reciprocal polynomials | covered by §AL.3.6.1 | none |
| contract entry "§§AL.3.6.1 and AL.3.6.3" | its three claims against the two sections | entireness ← AL.3.6.1; nonvanishing at real `s≥1` ← AL.3.6.3; simple pole for `θ=1` ← both | heading matches text | none |

The rows for untouched statements stand as in the previous review, of `79dc593`.

- Source locators checked against the text: none new (the diff changes two citation tokens; the Carayol and Saito locators of §3.14 were read in the previous review and are unchanged).
- Library declarations opened: none (no Lean and no library citation changed).
- Cross-roadmap citations resolved: 2 changed (§§AL.3.6.1, AL.3.6.3: headings and full text read at this head; both headings also on main), 3 unchanged rows above.
- Dependency check: `depcheck: 55 roadmaps, 211 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7`. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentations/Suggested.lean` at this head: one warning, `declaration uses sorry` (line 89), no error. The file is unchanged since the merge base.
- Record: 0 headings and 0 Lean declarations removed, added or restated; no layer removed, retitled or added.
- Fingerprints: units 0.7, 3.14 and 4.2 are recorded `editorial`; each changes only its `*Needs:*` line and no hypothesis or conclusion, and 3.14's narrowed citation keeps both results it rests on, so `editorial` holds.
- Pull request text: the first bullet (whole-layer citations of AL.0–AL.5 replaced by the results used) covers the §3.14 change; the bullet on this roadmap (§4.2 needs §0.7, §0.7 needs §3.10, negative reference removed) agrees with the head. See C02 for the merge-order paragraph.

Overlap check: the diff adds no section, target or object, so nothing new can be shared; PadicFamilies, ClassicalSerreModularity, PotentialModularityAndCompatibleSystems, SerreWeightAndLevelOptimisation and AlgebraicModularFormsAndSerreWeights were not re-read for scope. One other open pull request changes this README and conflicts on one line (C02); the conflicts reported with two further open pull requests lie in other folders.

Source independence: changed passages only; 2 changed passages (one `*Needs:*` item and one contract heading, both citation tokens) compared with 0 sources, none shared; largest share of locators not recounted and contents not compared, since the diff adds, removes or reorders no layer.

Research link: the layers build the Galois representations of Hilbert modular forms and their local–global compatibility, irreducibility and Ramanujan bounds, as in Carayol (1986), Saito (2009), Blasius (2006) and Skinner (2009); this rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README gives them include Carayol, Ann. Sci. École Norm. Sup. (4) 19 (1986), venue read from the Numdam article identifier and the printed running heads; other venues not re-verified in this review of a change.

## Not verifiable

- Skinner, Remark, p. 256 (cited in §3.14 and in the changed contract entry): the text is not in the sources cache; the locator was not opened. The statement it supports is unchanged by this pull request.
- Sarnak §1 p. 3 (5), the source line of §AL.3.6.3 in the supplier: not opened; that section's text is unchanged by this pull request and is reviewed with its own folder.

## Source issues

- none

## For the human reviewers

- none
