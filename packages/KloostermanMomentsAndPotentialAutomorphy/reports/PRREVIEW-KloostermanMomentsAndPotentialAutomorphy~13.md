# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `ff00df2`. The change rewrites one citation on the *Needs* line of §11.2 so that the supplier's name stands before each kind of id ("AutomorphicGaloisRepresentationsPartII Layer AG2.5; AutomorphicGaloisRepresentationsPartII §AG2.6.27"); both ids exist on `main` and state what §11.2 uses, and no statement changes. There is no finding. One small correction (the six supplier gaps the roadmap already had on `main`) and one format note remain, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: README.md declares six supplier gaps that it already had on `main`

Each is a statement of this roadmap that rests on a contract no supplier states:

- gap:toric-exponential-sum-hodge-bound and gap:toric-exponential-sum-ordinarity, used in §1.7 (lines 532–560), with contracts on PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (lines 2812, 2825);
- gap:irregular-stationary-phase, used in §§4.1 and 5.4 (lines 1044, 1065, 1267, 1288), with its contract on MixedHodgeModulesAndIrregularHodgeTheory (line 2878; this pull request corrected the slope clause of that contract and did not introduce the gap);
- gap:nori-weight-filtration, used in §§4.4 and 7.4 (lines 1146, 1773), with its contract on MotivesAndAlgebraicCycles (line 2963);
- gap:higher-thickness-picard-lefschetz, used in §9.1 (lines 2043, 2060), with its contract on PadicDifferentialEquationsAndRigidCohomology §RD.7.20 (line 2806);
- gap:orthogonal-motive-root-number, used in §11.3 (lines 2395, 2407), with its contract on MotivesAndAlgebraicCycles (line 2968).

The repair belongs in a separate pull request: state each one in its supplier as a new section at the end of the named layer and cite it from here, or state it in this roadmap if it is special to it.

## N01 — In the proof sketch of the slope theorem (line 2328), "its Layer AG2.5" has §AG2.6.27 as its antecedent

"AutomorphicGaloisRepresentationsPartII Layer AG2.5" would read unambiguously, as the *Needs* line of the same section now does.

## Previous findings

The previous report (of `ff00df2`, accepted) had no finding; its small correction and format note stand as follows.

- C01 — not repaired: the six `gap:` tokens and their "must provide" contracts stand (C01 above; text of `main`).
- N01 — not repaired: line 2328 still reads "and its Layer AG2.5 does the same at `ℓ ≠ 2`" (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §11.2, Frobenius slopes at the coefficient prime `2` (its *Needs* line is the changed text; statement unchanged) | `k = 5`, `p = 2` | `M₅(2; T) = 1 − 4T + 64T²`: valuations `0, 2, 6`, slopes `2, 4` = Hodge slopes; `(1 − T)·M₅ = 1 − 5T + 68T² − 64T³`: valuations `0, 0, 2, 6` = `n(n − 1)` | agree |
| same | `k = 3`, `p = 2` | `M₃(2; T) = 1 + 4T`: slope `2`; `(1 − T)(1 + 4T) = 1 + 3T − 4T²`: valuations `0, 0, 2` | agree |

The diff changes no statement. The rows for the untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.2 (*Needs*, changed) | AutomorphicGaloisRepresentationsPartII Layer AG2.5 | yes, on `main`: "Layer AG2.5: Local comparison, monodromy and purity"; that README is not changed by this pull request | yes: the Weil–Deligne identification at places not above `ℓ`, used by the sketch at `ℓ ≠ 2` | citation unchanged in substance; the supplier's name now stands before it alone |
| §11.2 (*Needs*, changed) | AutomorphicGaloisRepresentationsPartII §AG2.6.27 | yes, on `main`: "AG2.6.27 Totally real polarized coefficient-prime descent" | yes: full coefficient-prime Weil–Deligne comparison for regular algebraic essentially self-dual cuspidal `π` over totally real `F`, under `ExtremelyRegularIrreducibility n` for `n ≥ 2`, which the sketch takes from ModularityAndLanglandsExtensions §2.43 | the supplier's name is now repeated before the section sign |
| §11.2 (*Needs*, changed line, citation unchanged) | ArithmeticGaloisRepresentations §§2.5, 2.6, 3.3, 5.3 | yes, on `main`: "2.5 Local factors", "2.6 Monodromy filtration and purity", "3.3 Weil–Deligne and global conductors", "5.3 Recognition on a dense subset" | yes: §2.6 "Purity from a pure graded" gives purity of `WD(r)` and `L(r, X) = L(r̄, X)` from a stable filtration with pure graded, for `K/ℚ_p` finite; §2.5 the Frobenius-semisimplified Weil–Deligne functor keeping `N`; §3.3 the conductor `a(r, N)`; §5.3 isomorphism of semisimple representations from equal Frobenius polynomials on a density-one set | that README is not changed by this pull request |
| §11.2 (*Needs*, changed line, citation unchanged) | ArtinRepresentations §2.4 | yes, on `main`: "2.4 Higher-rank local constants and local root numbers" | yes: `ε(V, ψ, dx)` is characterised by multiplicativity in exact sequences, which the sketch uses along the Jordan–Hölder filtration | that README is not changed by this pull request |
| §11.2 (*Needs*, changed line, citation unchanged) | ModularityAndLanglandsExtensions §§2.42, 2.43, 2.49 | yes, on `main` and at this head: "2.42 Simultaneous potential automorphy of pure regular polarized systems", "2.43 Irreducibility of `r_{l,ı}(π)` for density-one l", "2.49 Strict purity and functional equations for pure regular polarized systems" | yes: §2.43 is the irreducibility premise of §AG2.6.27; §§2.42 and 2.49 carry the decomposition over `F′` and the strict purity that §11.1 hands to this section | this pull request edits that README elsewhere; the three headings stand at both |
| §11.2 (*Needs*, changed line, citation unchanged) | PadicHodgeTheory §§3.2, 5.3 | yes, on `main` and at this head: "3.2 Filtered spaces and the sign dictionary", "5.3 Potentially semistable periods and Fontaine's recipe" | yes: §5.3 gives `D_pst` on potentially semistable representations with exactness, restriction and base change; §3.2 the sign dictionary for Hodge–Tate weights (`HT(χ_p) = +1`) used for the Hodge slopes | this pull request edits that README elsewhere; both headings stand at both |
| §11.2 (*Needs*, changed line, citation unchanged) | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes, on `main`: "F.6.3 Embedded differential lattice and semistabilization" | yes: it proves that de Rham is equivalent to potentially semistable for every finite-dimensional continuous representation over every `p`-adic field, `p = 2` included, which is the case used | that README is not changed by this pull request |
| §11.2 (*Needs*, changed line, citation unchanged) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.2, R07.3.3 | yes, on `main`: "R07.3.2 Hodge and Newton numbers and weak admissibility", "R07.3.3 The semistable equivalence on the imported carrier and the eigenvector bound" | yes: §R07.3.3 states that `D_st(V)` is weakly admissible for every semistable `V`; §R07.3.2 that `D` is weakly admissible exactly when the Newton polygon of each subobject it tests lies on or above its Hodge polygon, with equal endpoints for `D` itself | that README is not changed by this pull request |

- Change since `ff00df2`: one line of `README.md` (the *Needs* line of §11.2). Against the merge base the folder differs by 50 lines of `README.md`; no heading, layer, item or Lean declaration removed or renamed.
- Cross-roadmap citations resolved on `main`: 8 (the rows above: the two the change rewrites and the six others on the same *Needs* line); every cited roadmap stands before this roadmap in the merge order.
- Seeded sample: none of the fifteen targets is changed; no source locator is added or changed.
- Pull request's text: the entry for this roadmap (Weil–Deligne constants cite ArtinRepresentations §2.4; the stationary-phase contract) agrees with the head; the changed citation adds or drops no supplier and needs no entry.
- Elaboration with `lake env lean`: five "declaration uses `sorry`" warnings and nothing else; `Suggested.lean` is unchanged since `ff00df2`.
- Automatic checks: all passed (one note on form, the bare `import Mathlib`; six inherited gaps, C01).
- Dependency check: `depcheck: 153 roadmaps, 811 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Overlaps: one other open pull request touches this folder and merges cleanly with this one; no id cited here is dropped by an open pull request, and this pull request drops none of this roadmap's ids. The ids it adds to AdicSpacesPartII, ReductiveGroups and SchemeAndStackFoundations belong to other folders' reviews.

Overlap check: read KloostermanSheavesAndBesselIsocrystals, MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change.

Source independence: changed passages only. 1 passage (the *Needs* line of §11.2) compared with 1 source (FSY); it is a list of citations of other roadmaps and shares no wording with it. Largest share FSY (62 of 70 parenthesised locators, as counted in the earlier review of the same text). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap proves the theorems of Fresán–Sabbah–Yu (2018) on the motives, Hodge numbers and functional equations of the `L`-functions of symmetric-power moments of Kloosterman sums, by potential automorphy, after Yun (2013). The changed citations supply the local constants behind FSY §5.3 and Lemma 5.40. Rests on the README summary and on FSY.

Scope: mainstream mathematics — number theory; the headline targets are in Fresán–Sabbah–Yu, Duke Math. J. 171 (2022), and Yun, Compositio Math. 151 (2015), venues read from the DOIs the manifest records; no cited author matches the pull request's author; the diff adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report could not be made at this head, so they were not compared.

## Source issues

- none

## For the human reviewers

- none
