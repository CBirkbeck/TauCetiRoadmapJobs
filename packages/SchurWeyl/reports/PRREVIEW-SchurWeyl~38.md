# Review of SchurWeyl (pull request #7178 at 35d3e4e)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 330 changed lines since `cdc0e2a`. This head repairs the previous review's one finding and its three corrections in changed text: §9.1 again states the three-layer loop identity, `B_0(δ) = B_1(δ) = R` and the loop-identity Check, §9.2 the two-strand values of the symplectic action, each with the Tau Ceti declarations that realise it, and I opened every one of those declarations at the pinned commit, recomputed the new Check, reread Doty–Hu and Dipper–Doty–Hu at the cited places and elaborated `Suggested.lean`. No finding remains, so the folder is accepted; one small correction, about untouched text, and no format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: §9.4 and the Layer 9 part of `Suggested.lean` restate harmonic tensors and shape spaces that the pinned Tau Ceti defines

These are the definitions `harmonicTensors`, `orthShapeSpace` and `OrthAdmissible` of `Suggested.lean` (lines 401–430), which this change does not touch; they belong in a separate pull request, and the description says the pull request leaves them alone. At the pin, `harmonicTensors` is the same infimum of kernels of `TauCeti.orthogonalCupCapAt` as `TauCeti.harmonicTensors ℂ n k` (`Orthogonal/Harmonic.lean`), `OrthAdmissible` is `TauCeti.OrthAdmissible` read on the diagram of the partition, and `orthShapeSpace` is `TauCeti.YoungTableau.orthShapeSpace`. The changed §9.5 cites an equivalence onto Tau Ceti's harmonic tensors, so `H^q` has two carriers in this roadmap.

These are §9.4 items on main, so they stay in the README, with `*In Tau Ceti:*` lines; only their restatements would leave `Suggested.lean`, and the three §9.4 headline theorems would then be stated on Tau Ceti's carriers.

## Verified sound

Previous findings at this head:

- R01 (items of §§9.1–9.2 dropped): repaired. §9.1 has "Stacking satisfies the three-layer loop identity `loop(D₁, D₂) + loop(D₁ ∘ D₂, D₃) = loop(D₂, D₃) + loop(D₁, D₂ ∘ D₃)`" with its `*In Tau Ceti:*` line, the bullet "`B_0(δ) = B_1(δ) = R`; `B_2(δ)` has basis `1, s, e` …" and the Check "`1 + 1 = 1 + 1`", strengthened by a `B_3` instance; §9.2 has "On two strands `ρ_Sp` sends the crossing to `TauCeti.symplecticCrossing R l`, minus the flip, and the cup-cap to the native `TauCeti.symplecticCupCap R l`" with its line.
- C01 (docstring citing Doty–Hu Theorem 1.2(b) for the symplectic theorem): repaired; the docstring now reads "(Dipper–Doty–Hu, Theorem 1.4)".
- C02 (§9.5 asked to reprove the symplectic trace splitting): repaired; §9.5 names the four declarations and narrows the target to "prove that its `F_1` is `TauCeti.symplecticTraceTensors`".
- C03 (`mapCoeff_one` holds by unfolding): repaired; the declaration is gone and §9.1 says "it is unital by definition".
- C04 (untouched §9.4 restatements): not repaired, in untouched text; C01 above. The description's name is now `TauCeti.YoungTableau.orthShapeSpace`.
- N01, N02: repaired (the supplier paragraph lists `Symplectic/{Action,Crossing,Equivariance,Harmonic,TensorPower,TraceSplitting}.lean`; the `*Needs:*` line of §9.1 lists all five diagram identities).

| statement | instances tried | values computed (each side) | result |
| --- | --- | --- | --- |
| §9.1 three-layer loop identity (restored) | `D₁ = D₂ = D₃ = e`, `k = 2`; `D₁ = D₂ = e_1`, `D₃ = e_2`, `k = 3` | `1 + 1 = 1 + 1`; `loop(e_1,e_1) = 1`, `loop(e_1,e_2) = 0`, `e_1 ∘ e_2` has cup (1,2), cap (2,3), strand 3→1, `loop(e_1, e_1∘e_2) = 1`: `1 + 0 = 0 + 1` | true; pin: `middleLoopCount_add_middleLoopCount_composeDiagram`, same sides |
| §9.1 `B_0 = B_1 = R`, `B_2` basis | `k = 0, 1, 2` | 1, 1, 3 diagrams; `(2k−1)!!` = 1, 1, 3 | true |
| §9.1 rank "(`1` for `k = 0`)" | `k = 0`, `k = 3` | one empty diagram; `15 = 6 + 9` | true |
| §9.1 relations between two cup-caps | `e_1e_3`, `k = 4`; `e_1e_2e_1`, `k = 3`; flip of `s_ie_(i+1)e_i = s_(i+1)e_i` | commute, 0 loops; `= e_1`, 0 loops; flip gives `e_ie_(i+1)s_i = e_is_(i+1)` | true; Doty–Hu's `e_(i+1)e_is_(i+1) = e_(i+1)s_i` is the reversal conjugate |
| §9.1 generation (main: `s_i`, `e_i` generate) | head: permutation diagrams and one cup-cap | adjacent swaps generate `S_k`, so the two statements agree | item kept, declaration named |
| `BrauerAlgebra.mapCoeff`, `mapCoeff_mul` | `ℤ → 𝔽₂`, `δ = 2`, `k = 2`, `x = y = e` | `e·e = 2e ↦ 0`; in `B_2(0)` over `𝔽₂`, `e·e = 0` | true; loop value 1 in the target would give `e ≠ 0` |
| `exists_brauerAlgebra_baseChange_algEquiv` | `ℤ → 𝔽₂`, `k = 2`; `S = 0`; `k = 0` | ranks 3 = 3; 0 = 0; `S ⊗ R ≅ S` | true |
| §9.2 two-strand symplectic values (restored) | pin statements; `l = 1`, `θ` | crossing ↦ `symplecticCrossing = −flip`; flip `θ = −θ`, so `s e = e`; cup-cap ↦ `symplecticCupCap` | true; pin: `brauerActionSymp_two_of_permToBrauer_swap`, `brauerActionSymp_two_of_capCup` |
| `adjoin_brauerGenerators_eq_range_brauerActionOrth` | `k ≤ 1`; `n = 1`, `k = 2` | both sides the span of permutations; both `R·id` | true |
| `symplectic_centralizer_eq_range_brauerActionSymp` | `l = 0`; `k = 0`; `l = 1`, `k = 2`, char 2 | 0 = 0; `K = K`; dim 2 = dim span{1, e} | true; Dipper–Doty–Hu Thm 1.4, every infinite field |
| `brauerAlgebra_isSemisimpleRing_of_two_mul_sub_two_le_natAbs` | `k = 0, 1`; `k = 2`, `δ = 0, ±2`; `k = 3`, `δ = ±4` | `B ≅ ℂ`; `B_2(0)` has nilpotent `ℂe`, excluded since `2 ≰ 0`; bad set `{−2, 1}` avoided | true |
| `not_isSemisimpleRing_brauerAlgebra_three_neg_two` | Gram determinant `x³ − 3x + 2` at `x = −2` | `−8 + 6 + 2 = 0` | true |
| §9.5 symplectic trace splitting (narrowed) | pin hypotheses | `symplecticTraceTensors` = supremum of ranges of `symplecticCupCapAt i j`, `i ≠ j`, over a commutative ring; `IsCompl` and quotient equivalence under `[Field] [StarOrderedRing]` | as stated |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.3 | ReductiveGroups Layers 3, 6 | yes | yes | complex reverse commutant only |
| §9.8 | ReductiveGroups Layers 3, 6 | yes | yes | complete reducibility over `ℂ` |
| Layer 9 opening | TemperleyLieb Layer 2 | yes | yes | planar subalgebra |

- Source locators checked against the text: 5, namely Doty–Hu §1 p. 2, relations and base change (DotyHu2009 lines 97–119) and pp. 2–3, the action (lines 119–139); Dipper–Doty–Hu §1 p. 4, the display before Theorem 1.2 (DipperDotyHu2008 lines 177–185), Theorem 1.2(1) (lines 189–212), Theorem 1.4 (lines 236–249).
- Library declarations opened at the pin for this head's additions: 12, all present: `middleLoopCount_add_middleLoopCount_composeDiagram` (`Combinatorics/Brauer/WeightedAssociativity.lean`), `composeDiagram_assoc` (`Combinatorics/Brauer/Associativity.lean`), `BrauerAlgebra.mulCoeff_assoc` (`Algebra/BrauerAlgebra/Basic.lean`), `brauerActionSymp_two_of_permToBrauer_swap`, `brauerActionSymp_two_of_capCup` (`Symplectic/Action.lean`), `symplecticCrossing`, `symplecticCupCap` (`Symplectic/Basic.lean`), `symplecticHarmonicTensors`, `symplecticTraceTensors`, `isCompl_symplecticHarmonicTensorsSubrep_symplecticTraceTensors`, `quotientSymplecticTraceTensorsEquivHarmonicTensors` (`Symplectic/{Harmonic,TraceSplitting}.lean`), `symplecticCupCapAt` (`Symplectic/TensorPower.lean`). The 47 names of the earlier head were opened in the previous round and are unchanged.
- Cross-roadmap citations resolved: 3 (table above). Dependency check: `depcheck: 47 roadmaps, 157 edges, 0 problem(s)`; no UPWARD, no CYCLE; no supplier added or dropped.
- Elaboration of `Suggested.lean`: 57 warnings, all `declaration uses sorry`, no error. The seven added declarations carry every binder in their own signatures; generality matches §§9.1–9.3 and 9.8.
- Record comparison with the merge base: 11 layers and §§9.1–9.9 kept with their ids and subjects; every item of §§9.1–9.2 at the merge base is stated at the head. No file outside the folder changed.
- Pull request text against the head: title and description agree with the head (the restored items, the seven declarations, the pin `f98bd9c`); the description states the order against the two other pull requests that change this folder.
- Seeded sample: §§9.1, 9.2 and 9.5 fall in the change and were checked; the other sampled sections are untouched and unaffected.
- Downstream use: symplectic FFT over every infinite field, 5 clauses: infinite field → Mathlib `Field`, `Infinite`; `Sp_(2l)(K)` on the tensor power → `TauCeti.stdSymplecticRep K l` with `Representation.tensorPower`; commutant → `Subalgebra.centralizer`; `B_k(−2l)` → `TauCeti.BrauerAlgebra K (−(2·l)) k`; its image → `TauCeti.brauerActionSymp K l k`.

Overlap check: read TableauCombinatorics and SymmetricFunctions (open), SymmetricFunctions, ClassicalGroups, ModularSchurWeyl and TemperleyLieb (main), BMWAlgebras (open); BMWAlgebras at its head cites SchurWeyl §§9.1 and 9.3 as owner of Brauer's relations and of the symplectic commutant, ClassicalGroups and TemperleyLieb defer the Brauer algebra to SchurWeyl; nothing shared.

Source independence: changed passages only; 9 passages compared with 2 sources (Dipper–Doty–Hu, Doty–Hu), nothing shared beyond the forced relation formulas; largest share of the README's source mentions Procesi (several works, about 22); contents not compared, since the change adds, removes or reorders no layer.

Research link: Layer 9's headline targets are Brauer's centralizer theorem (Brauer 1937) in the characteristic-free forms of Dipper–Doty–Hu (2008) and Doty–Hu (2009), with Rui's semisimplicity criterion (2005); Layer 10 states Procesi (1976) and Donkin (1992), used by NonabelianLevelStructures §5.1 for Chen (2024). Rests on the README and the two texts read.

Scope: mainstream mathematics — the change adds no target beyond the README on main; Layer 9 rests on Dipper–Doty–Hu, Trans. AMS 360 (2008), Doty–Hu, Proc. LMS 98 (2009), Rui, JCTA 111 (2005), Brauer, Ann. of Math. 38 (1937); the two arXiv texts read, Brauer's DOI resolves to JSTOR, the others as cited.

## Not verifiable

- Rui 2005, Theorem 1.2 (§9.8 and two docstrings): the publisher's page is paywalled; the mathematics was checked independently (table).
- Brauer 1937, §5 (§§9.1, 9.8): its DOI resolves only to a JSTOR page, a host in no licence class.
- Goodman–Wallach, §§10.1.1–10.1.2 (§§9.2, 9.8): the Springer book is paywalled.

Automatic checks set aside as false positives: the scan for supplier gaps inherited from main flags the token `gap:integral-rank-two-invariants` in §10.10 and in Downstream consumers; there it names another roadmap's gap, which §10.10 fills, and is no gap of this roadmap.

## Source issues

- none

## For the human reviewers

- none
