# Review of NormResidueIsomorphism (pull request #7211 at 8cfbaaa)
**Verdict:** accepted

**Summary.** Accepted: the one change to the folder since the previous review is the line `core = true` in its `metadata.toml`, which repairs that review's small correction and touches no statement. The changes this head makes to the sibling roadmaps of the pull request fall in sections this roadmap does not cite, except one bullet of MotivicSteenrodOperations §6.6, which now agrees with the hypotheses of §5.3 here. There is no finding, no small correction and no format note; one question is carried over, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands
- D02 — resolved: TauCetiRoadmap/NormResidueIsomorphism/metadata.toml now reads `topic = "math.KT"` then `core = true`.

## Questions for the author

- §7.4 passes to an imperfect `k` by a transfer along `X_{k′} → X` for `k′/k` finite purely inseparable. `X_{k′}` is not smooth over `k`, so this is not a finite correspondence in `Sm/k`. Is the push-forward of cycles on the Suslin–Voevodsky complexes meant, and which section states it? None on the *Needs:* line does (carried from the previous reviews; §7.4 is unchanged).

## Previous findings

- C01 — repaired: `metadata.toml` is the two lines `topic = "math.KT"` and `core = true` (the deferred D02).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.3 hypothesis `φ(cx) = cφ(x)`, against the bullet of MotivicSteenrodOperations §6.6 changed at this head | `c = 0`; `ℓ = 2`; `ℓ = 3`, `c = 2` | `c = 0`: `φ(0) = 0`; `ℓ = 2`: the condition is only `φ(0) = 0`; `ℓ = 3`: `φ(−x) = −φ(x)`, which `βP^a` satisfies, being additive | both texts now state the scaling condition and the vanishing on suspensions; consistent | none |
| 6.2, third consequence, cites NormVarietiesAndRostVarieties §§1.1, 1.2 (its §1.3 changed at this head) | `X` of §6.2 | `X` is smooth projective by the opening of §6.2; the new smoothness hypothesis stands in §1.3 item (2), which §6.2 does not cite | unaffected | none |

The rows for the untouched statements stand as in the previous review, of `5a4b330`.

No section of this folder changed, so no supplier citation of a changed section is owed a row; the citations of §§5.1, 5.3 and 6.2 were read again against the sibling folders at this head because those folders changed.

- Change since `5a4b330` inside the folder: one inserted line in `metadata.toml`; README.md and Suggested.lean are byte-identical.
- Sibling changes at this head read against this roadmap's citations: AlgebraicCobordismAndDegreeFormulas (a route, not cited here), MotivicSteenrodOperations §6.6 (one bullet, cited by §5.3: consistent), NormVarietiesAndRostVarieties §1.3 (not cited here; §§0.2, 0.3, 1.1, 1.2, 5.4 are), UnstableMotivicHomotopyTheory §0.1 (not cited here; §§0.2, 0.3, 1.1, 5.1, 5.2 are).
- Core flag: the roadmap builds étale motivic cohomology and the norm residue isomorphism (algebraic K-theory, algebra), a core area; KTheoryFiniteLocalFields on main carries the same line.
- Automatic checks: all passed. Dependency check: "depcheck: 163 roadmaps, 1124 edges, 0 problem(s)", no UPWARD or CYCLE line. Section check: "sections: 0 finding(s)".
- Elaboration: `lake env lean` on TauCetiRoadmap/NormResidueIsomorphism/Suggested.lean gives the one warning "declaration uses `sorry`" (line 37).
- Changes outside the roadmap folders the pull request owns: the pull request's own fingerprint-change record only; no unit of this folder changes fingerprint against the base.
- Pull request text, read against this head: nothing it says of this folder is contradicted; the sections of the suppliers it lists for this roadmap are those of the *Needs:* lines; the added `core = true` lines are metadata the description need not state.
- Filed text: none found.

Overlap check: read MotivesAndAlgebraicCycles (main), KTheoryFiniteLocalFields (main and this head) and QuadraticFormInvariantsPartII (this head) as in the previous review; the change adds no object; nothing shared.

Source independence: changed passages only; the change adds no prose, so 0 passages compared with 0 sources; largest share HW; no layer added, removed or reordered, so the contents were not compared again.

Research link: The headlines are Voevodsky's norm residue and Beilinson–Lichtenbaum theorems (Voevodsky 2003, 2011; Haesemeyer–Weibel 2019; Suslin–Voevodsky 2000; Geisser–Levine 2001). KTheoryFiniteLocalFields, ArithmeticKTheory and QuadraticFormInvariantsPartII use them for Quillen–Lichtenbaum statements and the Milnor conjecture on quadratic forms. Rests on the README's Downstream consumers and the HW Introduction.

Scope: mainstream mathematics — algebraic K-theory and motivic cohomology; headlines in Haesemeyer–Weibel, Annals of Mathematics Studies 200, Princeton University Press 2019 (authors' version read) and Voevodsky, Ann. of Math. 174 (2011), 401–438 (venue from HW's bibliography; arXiv text read), which also states the new §5.3 as its Theorem 2.1; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- That the statements of §§4.2–4.4 taken from HW, who state them for simplicial Noetherian schemes, hold with terms that are infinite disjoint unions: Voevodsky's *Motives over simplicial schemes*, where that generality is set up, was not read; Voe11 uses it in that generality.
- The venue of Voevodsky, *Motivic Eilenberg–MacLane spaces* (Publ. Math. IHÉS 112 (2010), as the README gives it): only the arXiv text was read.

## Source issues

- none

## For the human reviewers

- none
