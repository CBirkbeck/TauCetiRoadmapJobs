# Review of SchurWeyl (pull request #7178 at 4687d8c)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 497 changed lines since `cdc0e2a`. The previous review had no finding and one small correction, about §9.4 and the Layer 9 part of `Suggested.lean` restating the harmonic tensors and shape spaces of the pinned Tau Ceti; this head repairs it: §9.4 keeps every item with `*In Tau Ceti:*` lines, and the three §9.4 headline theorems are stated on Tau Ceti's carriers. I opened each cited declaration at the pinned commit, recomputed the three statements and the Checks of §9.4 on small cases, elaborated `Suggested.lean` and reran the dependency and section checks. No finding remains, so the folder is accepted, with no small correction and no format note; nothing is left for a human to decide beyond the final approval.

## Verified sound

Previous remark at this head:

- C01 (untouched §9.4 restated `harmonicTensors`, `orthShapeSpace`, `OrthAdmissible`): repaired. §9.4 now reads "are Tau Ceti's `TauCeti.harmonicTensors ℂ n q`, stable under `O_n` and under the permutation action of `S_q`" and "These three are stated on Tau Ceti's carriers"; `Suggested.lean` drops the three definitions and the three stability lemmas, and states `orthShapeSpace_ne_bot_iff`, `orthShapeSpace_irreducible` and `harmonicTensors_decomposition` on `TauCeti.YoungTableau.orthShapeSpace`, `TauCeti.OrthAdmissible` and `TauCeti.harmonicTensorsSubrep`. §9.5 names the same carrier, so `H^q` has one carrier in the roadmap.

| statement | instances tried | values computed (each side) | result |
| --- | --- | --- | --- |
| `orthShapeSpace_ne_bot_iff` (§9.4) | `μ = ∅`; `n = 0`, `μ ≠ ∅`; `n = 1`, `μ = (2)`; `n = 2`, `μ = (1,1)`, `(2,1)`, `(2,2)` | `E = ℂ`, `0 + 0 ≤ n`; `E = 0`, `colLen 0 ≥ 1 > 0`; `H² = 0`, `1 + 1 > 1`; `E = ⋀²`, `2 + 0 ≤ 2`; `H³ = W₃` is symmetric so `E = 0`, `3 > 2`; `E = 0`, `4 > 2` | true in each; `colLen 0` is the first column, as in `TauCeti.OrthAdmissible` |
| `orthShapeSpace_irreducible` (§9.4) | `n = 2`, `μ = (k)`; `n = 2`, `μ = (1,1)`; `n = 0`, `μ = ∅` | dimension 2, irreducible for `O_2` (reducible for `SO_2`: the group is the full `Matrix.orthogonalGroup`); dimension 1; dimension 1 | true |
| `harmonicTensors_decomposition` (§9.4) | `(n, q) = (1, 2)`, `(2, 2)`, `(2, 3)`, `(n, 0)`, `(0, q > 0)` | `0 = 0` (no admissible shape); `3 = 2·1 + 1·1`; `2 = 2·1` (only `(3)` admissible); `1 = 1·1`; `0 = 0` | true; both actions on the left are restrictions, as §9.4 says |
| §9.4 `H^q` and its stability (item kept) | pin definitions; `q ≤ 1`; `n = 1`, `q ≥ 2` | infimum over `i ≠ j` of kernels of `orthogonalCupCapAt`, a commutative semiring; `⊤`; `⊥` | same object as the item on main; pin: `harmonicTensors_eq_top_of_le_one`, `harmonicTensors_rankOne_eq_bot_of_two_le` |
| §9.4 `E_λ` and admissibility (item kept) | pin definitions | `tensorPowerRange … (youngSymmetrizerOver k t) ⊓ harmonicTensorsSubrep`, with `orthShapeSpace_toSubmodule` giving `range ⊓ harmonicTensors`; `μ.colLen 0 + μ.colLen 1 ≤ n` | same object as the item on main; `orthShapeRepEquiv t t'` is the independence of `t` |
| §9.4 special cases named | one column (`rowLen 0 ≤ 1`), one row (`colLen 0 ≤ 1`) | both pin statements read `orthShapeSpace k n t = ⊥ ↔ ¬OrthAdmissible n μ`, `[Nontrivial k]` | consistent with the target; the README pairs each name with the right case |
| §9.4 Checks | `n = 1`; `n = 2`, `q = 2`; `n = 3`, `q = 2`; `n = 2`, `q = 4` | shapes `∅`, `(1)`; `3 = 4 − 1`; `9 = 5 + 3 + 1`; `(3,1)`: `2 + 1 = 3 > 2`, `(2,2)`: `4 > 2`, `H⁴` of dimension 2 | all true against the three statements |
| §9.5 `T^q / F_1 ≅ H^q` (carrier named) | pin statement | `(orthogonalTraceFiltration k n d 1).quotient.Equiv (harmonicTensorsSubrep k n d).toRepresentation` | target is the §9.4 carrier, as the sentence says |

No section the change since the previous head touches cites another roadmap anew; the three citations of the earlier table (ReductiveGroups Layers 3 and 6 from §§9.3 and 9.8, TemperleyLieb Layer 2 from the Layer 9 opening) and ReductiveGroups Layer 6 from §9.4 are unchanged and resolve on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.4 | ReductiveGroups Layer 6 | yes | yes | complete reducibility over `ℂ`, unchanged from main |
| §9.3 | ReductiveGroups Layers 3, 6 | yes | yes | complex reverse commutant only |
| §9.8 | ReductiveGroups Layers 3, 6 | yes | yes | complete reducibility over `ℂ` |

- Library declarations opened at the pin for this head's additions: 13, all present: `harmonicTensors`, `harmonicTensorsSubrep`, `tensorPower_mem_harmonicTensors`, `permTensorAction_mem_harmonicTensors`, `harmonicTensors_eq_top_of_le_one` (`Orthogonal/Harmonic.lean`), `OrthAdmissible`, `YoungTableau.orthShapeSpace`, `orthShapeSpace_toSubmodule`, `orthShapeRep`, `orthShapeRepEquiv`, `orthShapeSpace_eq_bot_iff_of_rowLen_le_one`, `orthShapeSpace_eq_bot_iff_of_colLen_le_one` (`Orthogonal/ShapeSpace.lean`), `quotientOrthogonalTraceFiltrationOneEquivHarmonicTensors` (`Orthogonal/Filtration.lean`); Mathlib `Subrepresentation` (`RepresentationTheory/Subrepresentation.lean`); `symplecticHarmonicTensors` (`Symplectic/Harmonic.lean`).
- Elaboration of `Suggested.lean`: 54 warnings, all `declaration uses sorry` (57 at the previous head, less the three stability lemmas dropped), no error; no `set_option`, no sorried definition. The elaborated types of the three §9.4 theorems carry `n`, `μ` or `q`, the tableau and the admissibility hypothesis explicitly and match §9.4.
- Padding: none of the three §9.4 theorems closes in one tactic; the pin proves only the one-row and one-column cases of the first.
- Dependency check: `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`, no UPWARD, no CYCLE. Section check: `sections: 0 finding(s)`.
- Record comparison with the merge base: 11 layers and §§9.1–9.9 kept with ids and subjects; every item of §9.4 at the merge base (the two definitions, admissibility, the three stability statements, independence of the tableau, the three theorems, pairwise inequivalence, the Checks) is stated at the head, the realised ones with their declarations. No file outside the folder changed.
- Pull request text against the head: the description states the §9.4 change (the six declarations dropped, the three theorems restated on Tau Ceti's carriers, the pin `f98bd9c`, which is the manifest's) and the order against the other pull request that changes this folder.
- Seeded sample: §9.4 falls in the change since the previous head and §§9.2–9.3 in the change against `main` (checked in the previous round, unchanged since); the other sampled sections are untouched and unaffected. No other roadmap, on main or open, cites the dropped Lean names or §9.4.
- Downstream use: not repeated (no statement the roadmap exists for changed; the symplectic line of the previous report stands).

Overlap check: read TableauCombinatorics and SymmetricFunctions (open), SymmetricFunctions, ClassicalGroups, ModularSchurWeyl and TemperleyLieb (main), BMWAlgebras (open); none states harmonic tensors or orthogonal shape spaces, and BMWAlgebras, ClassicalGroups and TemperleyLieb defer the Brauer algebra to SchurWeyl; nothing shared.

Source independence: changed passages only; 6 passages of §9.4 and its docstrings compared with the Tau Ceti module docstrings they name and with 2 sources read earlier (Dipper–Doty–Hu, Doty–Hu), nothing shared; largest share of the README's source mentions Procesi (several works, about 22); contents not compared, since the change adds, removes or reorders no layer; Goodman–Wallach, the source of §9.4, could not be read.

Research link: Layer 9's headline targets are Brauer's centralizer theorem (Brauer 1937) in the characteristic-free forms of Dipper–Doty–Hu (2008) and Doty–Hu (2009), with Rui's semisimplicity criterion (2005); Layer 10 states Procesi (1976) and Donkin (1992), used by NonabelianLevelStructures §5.1 for Chen (2024). Rests on the README and the two texts read.

Scope: mainstream mathematics — the change adds no target beyond the README on main; Layer 9 rests on Dipper–Doty–Hu, Trans. AMS 360 (2008), Doty–Hu, Proc. LMS 98 (2009), Rui, JCTA 111 (2005), Brauer, Ann. of Math. 38 (1937); the two arXiv texts read, Brauer's DOI resolves to JSTOR, the others as cited.

## Not verifiable

- Goodman–Wallach, §§10.2.1 and 10.2.3–10.2.5 (§9.4 and three docstrings): the Springer book is paywalled; the locators are those of the README on main, and the mathematics was checked independently (table).
- Weyl, *The Classical Groups*, V.7 (§9.4): no legal copy in the sources cache; locator unchanged from main.
- Rui 2005, Theorem 1.2, and Brauer 1937, §5 (§§9.1, 9.8): as in the previous review, paywalled or on a host in no licence class.

Automatic checks set aside as false positives: the scan for supplier gaps inherited from main flags the token `gap:integral-rank-two-invariants` in §10.10 and in Downstream consumers; there it names another roadmap's gap, which §10.10 fills, and is no gap of this roadmap.

## Source issues

- none

## For the human reviewers

- none
