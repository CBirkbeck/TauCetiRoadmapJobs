# Review of ArithmeticGaussianGeometriesPartII (pull request #7255 at ebe5873)
**Verdict:** accepted

**Summary.** Accepted, with no findings. This is an incremental re-review of the 12 lines changed since `7864ba0` and of the title and description as they stand now: the four small corrections of the previous review are repaired, the repairs introduce no new problem, and the description agrees with this head. One format note is carried over, not blocking. The human reviewers still decide the merge order (two suppliers have no pull request yet) and a licence point.

## N01 — Most restated supplier definitions are not named in the README

76 of the 90 definitions of `Suggested.lean` (`relRank`, `IsSubmoduleSystem`, `IsClosedSystem`, …) are not named in the README. Where the supplier contracts say "restated in Suggested.lean", the names could be listed.

## Questions for the author

- In `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry` the closed systems at the primes live on modules `W ℓ : Type v`, the universe of the module of M. Does ArithmeticGaussianGeometries 5.1(a) build its local data on a module of that universe? That roadmap has no Lean file yet, so I could not check it. (Carried from the previous review; the change does not bear on it.)

## Previous findings

The previous review, of `7864ba0`, had no findings (R); its small corrections and its format note are accounted for here.

- C01 — repaired: the description now reads "Besides them, the README cites ArithmeticGaussianGeometries (§§1.1, 2.1, 4.1, 4.5, 5.1, 5.3, 6.3) and RealisationOfMatrixRankFunctionalsPartII (§§1.1, 3.1). Neither has a pull request yet, and both must reach main before this one."
- C02 — repaired: the opening sentence now ends with the data of an arithmetic Gaussian geometry, and "Dependencies." is followed by the eight suppliers, six of them named as open pull requests.
- C03 — repaired: the *Needs:* line of 4.2 (README line 379) reads "EntropyProfilesAndGaussianModels §4.6 (in (H4)), and EntropyProfilesAndGaussianModels §§4.2, 4.3 in a Check"; the repository's citation reader now returns §§4.2, 4.3 and 4.6 of that roadmap.
- C04 — repaired: the module docstring (lines 65–70) and the README's "Lean" convention (line 29) now say "except saturated realisations and the morphisms and isomorphisms of closed systems, which are written from the statements of ArithmeticGaussianGeometries 2.1 and RealisationOfMatrixRankFunctionalsPartII 3.1".
- N01 — not repaired: 76 of the 90 definitions of `Suggested.lean` are still not named in the README; written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| `IsSaturatedRealisation` against ArithmeticGaussianGeometries 2.1 (the changed docstring and convention cite it) | A = K, t = 1, S″ = S; fields against (R1)–(R4) | (R3): r(S ∩ S) = r(S) ∩ r(S); (R4): r(S) ≤ r(S); fields: monotone, pure, lr = rank, ⊕, ∩ t⁻¹, t·r(S) ⊆ r(tS), as the section lists | agrees with the statement |
| `IsClosedSystemHom`, `IsClosedSystemIso` against RealisationOfMatrixRankFunctionalsPartII 3.1 | Φ = id on C = C′ | every field an identity S = S; fields: rel, o^ι, +, tS, S ∩ t⁻¹B, ⊕, scale_t, and bijectivity for the isomorphism, the three clauses of the section | agrees with the statement |
| 4.2, Check "the step at zero" (the two citations the repaired line names) | zero on the empty set; D_ξ, ξ > 0 | EntropyProfilesAndGaussianModels 4.2: zero is ⊥ for t ≤ 0, ⊤ for t > 0, so D_ξ(zero)_t = zero_(t/ξ) = zero_t; 4.3: the only filtration on ∅ is zero | true; both sections state what the Check uses |
| 4.2 *Needs:* line, as read by the repository's citation reader | the line at `7864ba0` and at this head | before: EntropyProfilesAndGaussianModels §4.6 only, 10 citations; now: §§4.2, 4.3, 4.6, 12 citations | the two lost edges are restored |

The rows for the untouched statements stand as in the previous review, of `7864ba0`.

Abbreviations in the table below: as in the roadmap's names. Citations of the changed section (4.2), resolved at the open heads of the suppliers and, for ArithmeticGaussianGeometries, in its design text on the job board:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.2 | ArithmeticGaussianGeometries §2.1 | yes (design text on the board) | yes | Saturated realisations and their calculus, (R1)–(R4) |
| 4.2 | EntropyProfilesAndGaussianModels §4.6 | yes | yes | Block copies; pow_c on every coordinate alphabet |
| 4.2 | EntropyProfilesAndGaussianModels §4.2 | yes | yes | Operations on paths; zero and dilations (Check only) |
| 4.2 | EntropyProfilesAndGaussianModels §4.3 | yes | yes | Supports of filtrations; the only filtration on ∅ is zero (Check only) |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | Actions |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.1 | yes | yes | The reduction |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.2 | yes | yes | The reduction map |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.3 | yes | yes | Changes of coefficient ring |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.4 | yes | yes | Induced actions |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §6.1 | yes | yes | The closed system of a module of finite length (Check only) |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | Measured systems |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | The rank of a finite-mass system |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations (Check only) |
| 4.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | F(zero) = const_0 for a Gaussian geometry (Check only) |

- Changed passages: 3 (the README's "Lean" convention, the *Needs:* line of 4.2, the module docstring of `Suggested.lean`); no statement, section, target, source or Lean declaration changed.
- Restated definitions: of the 88 restated supplier definitions, 85 are found, up to whitespace, in the `Suggested.lean` of the six suppliers at their open heads (two structures with docstrings on their fields compared by their header); the other three are exactly `IsClosedSystemHom`, `IsClosedSystemIso` and `IsSaturatedRealisation`, as the changed sentence says.
- Cross-roadmap citations resolved this round: the 14 of 4.2 (table above), and the two design sections the changed sentence names.
- The pull request's text against this head: the summary block and the prose read sentence by sentence; eight suppliers counted in the supplier contracts, none on main, six with open pull requests, two (ArithmeticGaussianGeometries, RealisationOfMatrixRankFunctionalsPartII) with none; the section lists of those two agree with the supplier contracts; every other roadmap the README names is listed under its downstream consumers or as the planned source of the binary seed model. No sentence is contradicted by the head, and the change is stated as adding a roadmap.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings and nothing else; no `variable`, `include`, `set_option` or `lemma` in the file.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations; nothing shared (as in the previous review; the change adds no object, and no open pull request changes this roadmap or drops an id it cites).

## Not verifiable

- ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII have no pull request and no Lean file; the two sections the changed sentence names were read in the accepted design texts on the job board, which a later text could renumber.
- The description's account of the review rounds before the port ("1 independent review round and 2 red-team rounds") is not something the head shows; it was not checked.

## Source issues

- none

Source independence: changed passages only: 3 passages compared with 1 source (AAC26), none shared; the diff cites no source and adds, removes or reorders no layer, so the arrangement was not compared again; largest share AAC26, 69 of 69 file locators, as in the previous review.

Research link: Layers 1–6 state, at wider generality, the base-change, residue-geometry and existence part of the Alpöge–Anonymous–Claude Lean development (2026): project 11 (FMS, SRI, MDD) and project 14 on L-function zeros, which uses Frobenius-invariant residue ranks and the pairing bound (GGG, ISS, RPA). Rests on the README's source lines and the 20 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26 (GitHub, commit 91ea0fd, 20 files read), which carries every headline: FMS/BaseChange, SRI/ArithmeticGaussianGeometry, P14 ISS/ResRed, RPA, GGG/PrimesEqRed. Field: mathematics. The source's authors (Alpöge, Anonymous, Claude; Sutherland) differ from the pull request's author.

## For the human reviewers

- Merge order: two suppliers this README cites, ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII, exist as designs on the job board only, with no pull request; the description now says so, and the merge-order paragraph lists neither.
- Licence: the manifest records AAC26 as Apache-2.0; its LICENSE file was not opened. `Alphabet.IsArithmeticGaussianGeometry` (`Suggested.lean`) follows the field order of the source's structure in SRI/ArithmeticGaussianGeometry.lean, with other names.
