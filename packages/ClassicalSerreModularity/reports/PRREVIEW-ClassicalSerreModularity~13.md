# Review of ClassicalSerreModularity (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of 31 changed lines since `c60dbbb`: one sentence of the README (the route of `I.1/residually-irreducible-ordinary-lifting`) and the generated `STATUS.md` and `PROGRESS.md` that the merge of `main` brought. Accepted: no finding. Both small corrections of the previous review are repaired: the sentence on [SW01], Lemma 2.2 now agrees with the source, and the description's entry for this folder now says which citations stay layer citations and names the corrected sentence. No small correction and no format note; one licence question is left for the human reviewers.

## Previous findings

- The previous report (of `c60dbbb`) had no finding (no R01).
- C01 (description entry) — repaired: the entry now reads "Its other citations of the two layers stay layer citations, among them those in Scope and ownership that name the object of a single section", and names the corrected sentence.
- C02 ([SW01], Lemma 2.2, line 337) — repaired: "Lemma 2.2, which rests on the bound, stated just before it through Waldschmidt's theorem, of the `ℤ_p`-rank of the part …".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| I.1, residually irreducible ordinary lifting, route sentence on [SW01] Lemma 2.2 (line 337) | the source at the lemma; `F = ℚ`, `F′` imaginary quadratic | source: bound `≤ d/2` via [Wal] stated in the paragraph before the lemma, lemma called a consequence (`SW01` lines 241–246); minus rank 1 against `d/2 = 1/2` | sentence true; the failure it records for CM `F′` is real |
| Same target, source line (line 338): "Lemma 2.2, p. 191" | page marker against printed page | article pp. 185–215 in a 32-page file, one cover sheet; lemma under marker 8, so printed 185 + 8 − 2 = 191 | locator right |
| Description, entry for this folder | the folder's diff against the merge base `05dde72` | 18 insertions, 4 deletions; 7 headings added (R27.1.1–R27.1.4, R33.1.1–R33.1.3), 0 removed; 3 citations of Lemma 8.2 retargeted; 1 sentence reworded | entry true |
| `STATUS.md`, `PROGRESS.md` | diff against `main` | identical to `main`'s files (the folder's diff against `main` is the README alone) | not this pull request's change |

The rows of the previous reviews for untouched statements stand as in the previous review, of `c60dbbb`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| I.1 residually irreducible ordinary lifting | LocalGaloisDeformationRings §§6.2–6.3 | `main`, lines 3036, 3044 | yes | nearly ordinary and ordinary local rings |
| I.1 residually irreducible ordinary lifting | GlobalGaloisDeformations R04.3 | `main`, line 140 | yes | local conditions and global presentations |
| I.1 residually irreducible ordinary lifting | ArithmeticGaloisDuality R02.5 | `main`, line 6607 | yes | Selmer duality and dimension formulas |
| I.1 residually irreducible ordinary lifting | SerreWeightAndLevelOptimisation §§3.1–3.6, 4.7–4.8 | `main`, lines 613–712, 1083, 1103 | yes | residual local forms; weight-two optimisation |
| I.1 residually irreducible ordinary lifting | GL2AutomorphicRepresentationsAndTransfer R17.4 | `main`, line 2063 | yes | cyclic and solvable base change |
| I.1 residually irreducible ordinary lifting | AutomorphicGaloisRepresentations §§1.5, 4.10–4.12 | `main`, lines 1310, 2110, 2226, 2396 | yes | newform realisation; nearly ordinary data |
| I.1 nearly ordinary Hecke algebras | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.9, R18.3.22 | `main`, lines 2774–2932, 3187 | yes | definite quaternionic forms, Ihara lemma, Jacquet–Langlands realization |
| I.1 nearly ordinary Hecke algebras; pseudo-deformation rings | IntegralHeckeAndGaloisDeterminants §0.5 | `main`, line 455 | yes | characteristic coefficients; trace of a determinant is a pseudocharacter |
| I.1 nearly ordinary Hecke algebras; pseudo-deformation rings; residually irreducible lifting | ClassFieldTheory, Layer 13 | `main`, line 1603 | yes | norm theorems and class fields |
| I.1 pseudo-deformation rings and pro-modularity | Chebotarev, Layer 10 | `main` (`Completed/Chebotarev`), line 410 | yes | Dirichlet-density Chebotarev |
| I.1 pseudo-deformation rings and pro-modularity | DeformationAndDerivedPatchingAlgebra §§3.1–3.2, 4.3, 5.2–5.6 | `main`, lines 490, 533, 890, 1038–1114 | yes | depth, formally smooth points, patching of a ring and module |
| I.1 ordinary exact level | SmallRamificationAndAbelianVarietyBaseCases §5.0e | `main`, line 2133 | yes | ordinary modularity and exact level at the five pairs |
| I.1 ordinary exact level | AlgebraicModularFormsAndSerreWeights §6.2 (R15.5A.2) | `main`, lines 1394, 1693 | yes | attachment for weight `k ≥ 2`; line 1693 identifies R15.5A.2 with §6.2 |
| I.1 ordinary exact level | PadicHodgeTheory §6.4 | this head, line 1148 | yes | rank-two crystalline and semistable ordinarity criteria |

The *Needs:* line of the target is unchanged; its citations were resolved again on `main` at b987d23.

- Source locators checked against the text: 2 ([SW01], the paragraph before Lemma 2.2 and Lemma 2.2, printed p. 191), on the Numdam version of record. The seeded sample falls in the changed passage only at this target.
- Library declarations opened: none anew; `Suggested.lean` is unchanged (9 declarations).
- Cross-roadmap citations resolved: the 14 of the table, 15 headings on `main`.
- Record: against the merge base `05dde72` no layer or item is removed, retitled or renumbered; seven headings added.
- Dependency check: `depcheck: 38 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass on this head.
- Elaboration: `Suggested.lean` gives two `sorry` warnings (lines 81 and 120) and nothing else.
- Pull-request text: the title and the entry for this folder read against the head; the other open change to this folder (#5417) merges cleanly with this head.

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting and PotentialModularityAndCompatibleSystems; nothing shared: §§R27.1.1–R27.1.4 and R33.1.1–R33.1.3 are owned here and cited, not restated, by them.

Source independence: changed passages only; 1 passage compared with 1 source ([SW01], the paragraph before Lemma 2.2), none shared: the reworded clause is the roadmap's own wording. Largest share of the README's locators: [KW-II], 12 of 56 keyed locators. No layer added, removed or reordered, so the contents were not compared.

Research link: R27.1 states Khare–Wintenberger's good-dihedral primes and Lemmas 6.1–6.3 and 8.2 (2009), used in their proof of Serre's conjecture and by Dieulefait–Pacetti (2022); R33.1 supplies the twist-two vanishing used by Pan (2022) and the unitary-tower input of Tung. Rests on the README's summary and the sources read.

## Not verifiable

- [Ri], proof of Proposition 2.2 (cited in §R27.1.4): no copy on a host in a configured licence class.
- The description's counts for the whole tree (the `check_sections.py` figures) were not recomputed: they concern the other folders.
- The downstream-use check is not run in an incremental re-review.

Automatic checks set aside as false positives: the citation resolver's lead that AlgebraicModularFormsAndSerreWeights has no R15.3 (README line 483): that roadmap's sentence on identifiers maps R15.1–R15.5 to its Layers 1–5.

## Source issues

- **Error** in SW01 at the paragraph before Lemma 2.2 and Lemma 2.2, p. 191: the source says, citing Waldschmidt, that the `ℤ_p`-rank of the minus part of the abelian pro-`p` Galois group attached to `F′` is at most `d/2`; it should be restricted to `F′` not CM (over `ℚ` an imaginary quadratic `F′` has minus rank 1 > 1/2); affects a stated result.

## For the human reviewers

- Licence: the README links [KW-I] to a preprint on a co-author's UCLA web page and [Ri] to the publisher's site `msp.org` (References, lines 770 and 774). The sources service gives `msp.org` no licence class, so [Ri] was not read.
