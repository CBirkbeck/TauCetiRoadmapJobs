# Review of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (pull request #7644 at eff3f27)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the six lines changed since 96e24ea finds both earlier findings repaired, with the wording the review asked for, and no new problem in the changed passages. The earlier small correction and format note are repaired as well; there are no small corrections and no format notes. One licence question on the reuse of a formal definition stays with the human reviewers and is deferred outside this folder.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §7.4 route (i), README line 124, now reads “Under products, total degrees are subadditive and the sums of absolute values of coefficients are submultiplicative.”
- R02 — repaired: §11.1 route, README line 514, now reads “The minimal polynomial of α over ℚ is the same in K and in A, of degree at most n ≤ d; so α ∈ S_α.”
- C01 — repaired: the first Check of §10.3, README line 490, now opens “The bound [L:k] is false”, which the biquadratic example (five subfields, degree 4) does refute.
- N01 — repaired: the description no longer has the unfinished “Dependencies (…)” fragment; it says “The README cites prerequisite roadmaps by name and section”.

## Verified sound

| statement | instances tried | stated value or bound | computed values | result; change |
|---|---|---|---|---|
| §7.4 route (i), products [R01] | P = X+1, Q = X−1; P = Q = X+1; P = 2, Q = 3 | deg(PQ) ≤ deg P + deg Q; norm(PQ) ≤ norm(P)·norm(Q) | X²−1: degree 2 ≤ 2, norm 2 ≤ 4; X²+2X+1: norm 4 ≤ 4; 6: degree 0, norm 6 ≤ 6 | agree; none |
| §7.4 (i), product of n elements of size g | n = 2, g = 1, elements X+1 and X−1 | size n·g = 2: degree ≤ 2, norm ≤ 2² = 4 | degree 2, norm 2 | agree; the inequalities of the repaired sentence suffice |
| §11.1 route, degree of the generator [R02] | K = ℚ(i), m = 2, d = 2, α = 1; K = ℚ(i), α = i | minimal polynomial of degree at most n = 2 ≤ d | X − 1 has degree 1 ≤ 2; X² + 1 has degree 2 ≤ 2 | agree; none |
| §10.3 first Check [C01] | ℚ(√2, √3) over ℚ | subfield count exceeds [L:k] = 4 and is at most 2⁴ | subspaces of (ℤ/2)²: 1 + 3 + 1 = 5; 5 > 4; 5 ≤ 16 | agree; none |

The rows for the statements the change does not touch stand as in the previous review, of 96e24ea.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | size = total degree ≤ g and coefficient sum ≤ 2^g; a sum of two has size g′ + 1 |
| 10.3 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields of a field of characteristic 0 |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | fields unramified outside m and the constants |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes | (ii) σ(s+k) ≥ σ(s)^(2^k), so σ(s)^11 ≤ σ(s)^16 ≤ σ(s+4) ≤ σ(s+10) |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | the short-tangent statement 𝒮 |

- The change: three README sentences (§7.4 route (i), §10.3 first Check, §11.1 route), no heading, target, source, `*Needs:*` line or Lean declaration added or changed; nothing outside the folder.
- Library declaration opened at the pin for the changed Check: `TauCeti.Multiquadratic.card_intermediateField_adjoin_range`, TauCeti/NumberTheory/Multiquadratic/Subfield/Lattice.lean.
- Cross-roadmap citations of the three changed sections: 5, all resolved on main (a47988c).
- Seeded sample: of the fifteen targets none lies in a changed passage; they stand as verified at 96e24ea.
- Elaboration: `Suggested.lean` (unchanged) exits 0 with seven `sorry` warnings only.
- Automatic checks: all passed at this head when rerun, including the targeted build's elaboration, the supplier-gap check and no fingerprint change.
- Dependency check: `depcheck: 58 roadmaps, 205 edges, 0 problem(s)`
- Section check: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`

The title and description describe this head: a new Part II folder, its conditional counts and its suppliers; the repair changes nothing they state.

Overlap check: read EffectiveCountsOfNumberFieldsAndClassGroupTorsion, NumberFieldArithmetic, EffectiveBoundsPartII; nothing shared beyond what the previous review recorded (the base owns sizes, rigid points and the counted-field conventions, cited here by section). No open head changes this folder or drops a cited id.

## Not verifiable

- LSABC26's proof of 𝒮 was not audited; 𝒮 is an explicit hypothesis of this roadmap and of its Lean count statements.
- The external LSABC26 and Alpöge–Anonymous–Claude developments were read as sources, not built.

## Source issues

- none

Source independence: changed passages only; 3 passages compared with 1 source, LSABC26, none shared (the three sentences are the roadmap's own inequalities and a Check). Largest share: LSABC26, 35 of 35 citation groups. The arrangement was not compared again: the change adds, removes and reorders no layer.

Research link: Layer 13 supplies explicit conditional versions of the class-group torsion, discriminant-multiplicity and Malle upper-bound problems. LSABC26 Statements.lean connects these to Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh and Malle (2002); its SmallGenerator.lean connects relative minima to Voronoi (1896).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests through the Alpöge–Anonymous–Claude release. Its project 11, Statements/ClassGroupsAndFieldsProved, carries the unramified, discriminant, Malle and torsion counts. Field: number theory. LSABC26 is an unrefereed rewriting of the release, and the PR author matches no cited author.

## For the human reviewers

- TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/Suggested.lean:226 repeats LSABC26's `IsRelativeMinimum` name, binder and three mathematical conditions as a conjunction (src/Lib/NumberField/House/SmallGenerator.lean). The source README declares Apache-2.0 except where noted. Check applicable attribution and notice requirements for this adaptation.
