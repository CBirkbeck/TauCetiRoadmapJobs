# Review of SmallRamificationAndAbelianVarietyBaseCases (pull request #6636 at b8ec068)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `fd432a3`. The change rewords one item of the `*Needs:*` line of §5.0d (minimal lifts and their compatible families); the reworded item was read against §§2.1, 5.0a and the statement of §5.0d, every supplier citation of that `*Needs:*` line was resolved at this head, and the dependency check was rerun. Accepted: no finding, no small correction, one format note; nothing is left for a human to decide.

## N01 — The reworded needs item of §5.0d no longer says which hypothesis §5.0a supplies

In `TauCetiRoadmap/SmallRamificationAndAbelianVarietyBaseCases/README.md`, line 2120, "§§2.1 and 5.0a for the level-one residual hypotheses of the minimal-lift theorem" is true (the theorem that opens §5.0d assumes a level-one residual representation, §2.1, with (A1), §5.0a), but the earlier wording named the two hypotheses and the rest of the roadmap still calls the second one (A1). If the name was dropped only because a tool read "(A1)" as a section id, a wording such as "§2.1 for level-one residual representations and §5.0a for the cyclotomic restriction condition" would keep the information. Optional.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.0d needs item (line 2120): §§2.1 and 5.0a give the residual hypotheses of the minimal-lift theorem | hypotheses of the theorem at line 2014 against §2.1 and §5.0a | theorem: p odd, level one, (A1), weight 2 ≤ k ≤ p+1, k ≠ p; §2.1 defines level one; §5.0a defines (A1); weight is the AMFSW §§4.1–4.5 item | true | none |
| §5.0a condition (A1), cited by the changed item: S₃ Check over 𝔽₇ | L = splitting field of X³−2, F′ = ℚ(√21) | L ∩ ℚ(ζ₇) = ℚ (abelian parts ℚ(√−3) vs ℚ(√−7)); √21·√−7 = 7√−3, so image over F′(ζ₇) is C₃; 7 ≡ 1 mod 3, splits | Check true | none |
| §5.0a (A1) at p = 2 | cyclotomic subfield ℚ(ζ₂) | ℚ(ζ₂) = ℚ, so (A1) is absolute irreducibility; §5.0d assumes p odd, so not used there | consistent | none |
| §2.1 level-one residual, cited by the changed item | characteristic 2 oddness | order-two matrix has det 1 = −1 in characteristic 2 | consistent with §5.0d's p odd | none |

Supplier citations of the `*Needs:*` line of §5.0d (the changed line), resolved in the pull request's head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.0d | AlgebraicModularFormsAndSerreWeights §§4.1–4.5 | yes (Layer 4: tame alternatives, tame and wild weight tables, determinant and parity, twists) | yes | Serre weight |
| §5.0d | AlgebraicModularFormsAndSerreWeights §6.2 | yes (classical eigenforms of weight at least two) | yes | classical attachments |
| §5.0d | ArithmeticGaloisRepresentations §§1.1, 1.2, 1.5, 1.6, 1.7, 1.9, 1.10 | yes, all seven headings | yes | representations, coefficient extension, descent, lattices, semisimplicity, reduction, Teichmüller lifts |
| §5.0d | ArithmeticGaloisRepresentations §§2.2–2.4, 2.6 | yes | yes | Frobenius and ramification, inertia characters, Weil–Deligne adapter, monodromy |
| §5.0d | ArithmeticGaloisRepresentations §4.1 | yes | yes | oddness |
| §5.0d | ArithmeticGaloisRepresentations §§5.1, 5.3 | yes | yes | Frobenius density, recognition on a dense subset |
| §5.0d | ArithmeticGaloisRepresentations §6.1 | yes | yes | the Tate module |
| §5.0d | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P5, R07.P5a, R07.P7.1, R07.3.0 | yes, at this head (the pull request changes that folder; the four headings stand) | yes | de Rham, crystalline, period-functor predicates |
| §5.0d | GL2AutomorphicRepresentationsAndTransfer §§R17.6.17–R17.6.19 | yes, at this head | yes | base change, descent, transfer interface |

- Source locators checked against the text: 0 (the changed item cites no source; none of the seeded sample falls in the changed or affected passages).
- Record: the README at the merge base and at the head have the same 6 layers and the same headings; no item removed, no Lean declaration removed, added or restated.
- Cross-roadmap citations resolved: 9 rows above (22 section ids), all present; `AlgebraicModularFormsAndSerreWeights R15.4` in §5.0d resolves through that roadmap's own identifier list (R15.4 is its Layer 4).
- Library declarations opened: none (the change names none); `Suggested.lean` is unchanged.
- Automatic checks at this head: all passed, including the targeted build of the `Suggested.lean` module. Dependency check rerun: `depcheck: 37 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: its statements about this folder hold (no target added, no new mathematical statement); the folder's change is a rewording of a needs item, not a renumbered citation, which the description's general sentence does not single out and need not.
- Other changes of the pull request: 19 other roadmap folders, each named as the pull request's own; nothing outside them. The other open pull request that changes this roadmap (#5417) merges cleanly with this one.
- Overlap check: read SerreModularityByCompatibleSystems, ClassicalSerreModularity, PotentialModularityAndCompatibleSystems; nothing shared (they consume the base cases and §§5.0b–5.0e here, as the README's downstream section says; the change moves no ownership).

Source independence: changed passages only: 1 passage (a needs item that cites no source), compared with 0 sources, none shared; the largest share of locators was not recounted and the arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 2–5 are the level-one base cases (Tate, Serre, Fontaine 1985, Schoof 2005) and minimal-lift and compatible-family inputs that Khare 2006 and Khare–Wintenberger 2009 use for Serre's modularity conjecture, with Dieulefait–Pacetti and Snowden for the terminal weights; rests on the README's summary and references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
