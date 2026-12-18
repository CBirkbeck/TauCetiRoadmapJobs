# Review of SchurWeyl (pull request #7178 at ceb67d9)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 305 changed lines since `cdc0e2a`. I checked every Tau Ceti declaration the change cites at the pinned commit (all exist and state what the text says), elaborated `Suggested.lean`, probed the eight new declarations and read Dipper–Doty–Hu and Doty–Hu at the cited theorems. The new statements are true, including the bound `|δ| ≥ 2k − 2`, the nonsemisimplicity of `B₃(−2)` and the symplectic first fundamental theorem over every infinite field. One finding blocks: the rewrite of §9.1, and one sentence of §9.2, drops statements that the README on main has, among them the three-layer loop identity, when it should keep them and name the Tau Ceti declarations that now prove them. There are four small corrections and two format notes. The human reviewers have one ownership overlap to decide: the open BMWAlgebras roadmap plans two targets that SchurWeyl owns on main.

## R01 (P1) — The rewrite of §9.1 drops statements that §9.1 has on main, when it should keep them with the declarations that now realise them

The README is the record of what the library contains, so a completed item has to keep its statement. If it is deleted, the record loses it, even though the library now proves it. At the merge base, §9.1 states the following items, and none of them appears at the head (§9.1, lines 1063–1114; §9.2, lines 1118–1145):

- the three-layer loop identity `loop(D₁, D₂) + loop(D₁ ∘ D₂, D₃) = loop(D₂, D₃) + loop(D₁, D₂ ∘ D₃)`, and associativity derived from it with `TauCeti.composeDiagram_assoc`;
- the bullet `B_0(δ) = B_1(δ) = R`;
- the Check "The loop identity for `D₁ = D₂ = D₃ = e` in `B_2`: `1 + 1 = 1 + 1`".

§9.2 on main also states that the two-strand cup-cap acts as the native `TauCeti.symplecticCupCap R l`, and that statement is gone too.

The pinned Tau Ceti proves the loop identity as `TauCeti.middleLoopCount_add_middleLoopCount_composeDiagram` (`Combinatorics/Brauer/WeightedAssociativity.lean`). It has the same sides and the same bracketings as main's text. It proves the two-strand agreement as `TauCeti.brauerActionSymp_two_of_capCup`, and the crossing as `TauCeti.brauerActionSymp_two_of_permToBrauer_swap` (`Symplectic/Action.lean`). I found no declaration for `B_0(δ) = B_1(δ) = R`.

The smallest repair restores each statement in its section, one sentence each, followed by an `*In Tau Ceti:*` line with those names where the pin has them. `B_0(δ) = B_1(δ) = R` stays as a plain statement. The new `k = 3` Check can stand beside the restored one. If the author finds the restored Check too weak (any symmetric loop count passes it), it can be strengthened rather than dropped.

## C01 — The docstring of `symplectic_centralizer_eq_range_brauerActionSymp` cites Doty–Hu Theorem 1.2(b), which is the orthogonal theorem

The docstring is at `Suggested.lean` line 384. It reads "(Doty–Hu, Theorem 1.2(b), odd characteristic; Dipper–Doty–Hu, Theorem 1.4, every infinite field)". Doty–Hu Theorem 1.2(b) (arXiv v3, p. 3) says that the image of `B_n(m)` is the commutant of `O(V)` and `GO(V)` over an infinite field of odd characteristic. It says nothing about `Sp(V)`. Dipper–Doty–Hu Theorem 1.4 (p. 4, every infinite field) carries the symplectic statement on its own. Drop the Doty–Hu reference from this docstring. §9.3 step 4 of the README already attributes that theorem correctly, to the orthogonal case.

## C02 — §9.5 asks for a proof of a symplectic analogue that the pinned Tau Ceti already proves for the trace tensors

At line 1348, "prove the symplectic analogue" would send an implementer to redo work that the pin already has:

- `TauCeti.symplecticHarmonicTensors` (`Symplectic/Harmonic.lean`) is the common kernel of the symplectic contractions.
- `TauCeti.symplecticTraceTensors` is the sum of the images of `TauCeti.symplecticCupCapAt` on distinct slots.
- Over a star-ordered field, `TauCeti.isCompl_symplecticHarmonicTensorsSubrep_symplecticTraceTensors` proves the two are complementary, and `TauCeti.quotientSymplecticTraceTensorsEquivHarmonicTensors` gives the quotient equivalence (both in `Symplectic/TraceSplitting.lean`).

The pin lacks the symplectic `F_j` defined through `TauCeti.BrauerAlgebra.diagramIdeal` and `TauCeti.brauerActionSymp`, and the identification of its `F_1` with the trace tensors. That identification is the analogue of `TauCeti.orthogonalTraceFiltration_one`. Name the four declarations and narrow the remaining target to that identification.

## C03 — `BrauerAlgebra.mapCoeff_one` holds by unfolding the definition, so as a target it asks for nothing

The theorem is at `Suggested.lean` line 365. On a copy of the file, `TauCeti.BrauerAlgebra.ext (by simp [BrauerAlgebra.mapCoeff, TauCeti.BrauerAlgebra.coeff_one])` closes it. `mapCoeff_mul` does not close that way: the remaining goal is that `Finsupp.mapRange f` commutes with the loop-weighted product, and that is the real content. Either mark `mapCoeff_one` as a sanity check, or leave unitality to the README sentence of §9.1, which already states it.

## C04 — Untouched text: §9.4 and the Layer 9 part of `Suggested.lean` restate harmonic tensors and shape spaces that the pinned Tau Ceti defines

These are `Suggested.lean` lines 406–440, which this change does not touch; they belong in a separate pull request. The restatements correspond to the pin as follows:

- `harmonicTensors` is the same infimum of kernels of `TauCeti.orthogonalCupCapAt` as `TauCeti.harmonicTensors ℂ n k` (`Orthogonal/Harmonic.lean`).
- `harmonicTensors_orthAction_mem` and `harmonicTensors_permTensorAction_mem` are `TauCeti.tensorPower_mem_harmonicTensors` and `TauCeti.permTensorAction_mem_harmonicTensors`.
- `OrthAdmissible` is `TauCeti.OrthAdmissible` read on the diagram of the partition.
- `orthShapeSpace`, with its stability, is `TauCeti.YoungTableau.orthShapeSpace`, a subrepresentation over every `ℚ`-algebra.
- The symplectic harmonic tensors of §9.4 (line 1289) are `TauCeti.symplecticHarmonicTensors`.

The changed §9.5 now cites an equivalence onto Tau Ceti's harmonic tensors, so `H^q` currently has two carriers in this roadmap. These are §9.4 items on main, so they stay in the README with `*In Tau Ceti:*` lines. Only their restatements leave `Suggested.lean`, and the three §9.4 headline theorems would then be stated on Tau Ceti's carriers. The description calls the shape space `TauCeti.orthShapeSpace`; its name at the pin is `TauCeti.YoungTableau.orthShapeSpace`.

## N01 — The new supplier paragraph for the Brauer algebra (line 2527) lists `Symplectic/{Action,Equivariance}.lean`, but `TauCeti.symplecticPermTensorAction` and `TauCeti.symplecticCupCapAt`, which it names, are in `Symplectic/Crossing.lean` and `Symplectic/TensorPower.lean`; add those two files.

## N02 — The `*Needs:*` line of §9.1 (line 1096) names two of the five diagram identities its first target uses, and neither `middleLoopCount` lemma; listing all five, or `Combinatorics/Brauer/Relations.lean`, would match the statement.

## Verified sound

| statement | instances tried | values computed (each side) | result |
| --- | --- | --- | --- |
| §9.1 relations between two cup-caps | `k = 4`: `e₁e₃`; `k = 3`: `e₁e₂e₁`; the anti-involution | `e₁e₃ = e₃e₁`, 0 loops either way; `e₁e₂e₁ = e₁`, loops 0 + 0; `e_ie_(i+1)s_i = e_is_(i+1)` is the flip of `s_ie_(i+1)e_i = s_(i+1)e_i` | true; Doty–Hu p. 2's `e_(i+1)e_is_(i+1) = e_(i+1)s_i` follows by conjugating with the reversal |
| §9.1 basis and rank (cited) | `k = 0`, `k = 3` | `(2·0 − 1)‼ = 0‼ = 1` in ℕ, one empty diagram; `15 = 6 + 9` | true |
| `BrauerAlgebra.mapCoeff` | `f = id`; `ℤ → 𝔽₂`, `x = 2e` | coefficients unchanged; `2e ↦ 0` | determines its object; target loop value `f δ` is fixed by the type |
| `mapCoeff_mul` | `ℤ → 𝔽₂`, `δ = 2`, `k = 2`, `x = y = e` | `e·e = 2e ↦ 0`; in `B₂(0)` over `𝔽₂`, `e·e = 0` | true; with loop value 1, `e·e = e ≠ 0` (negative control) |
| `mapCoeff_one` | one-tactic probe | closes by `ext` and `simp` | C03 |
| `exists_brauerAlgebra_baseChange_algEquiv` | `ℤ → 𝔽₂`, `δ = 0`, `k = 2`; `S = 0`; `k = 0` | dims 3 = 3; 0 = 0; `S ⊗ R ≅ S` | true; `e` fixed by `1 ⊗ D ↦ D`; compatible with `mapCoeff (algebraMap R S)` (elaborates) |
| `adjoin_brauerGenerators_eq_range_brauerActionOrth` | `k ≤ 1`; `k = 2`, `n = 1`; `capCup a a` | both sides span of permutations; both `R·id`; `capCup a a` is the identity diagram (`capCup_self`) | true |
| `symplectic_centralizer_eq_range_brauerActionSymp` | `l = 0`; `k = 0`; `l = 1`, `k = 2`, infinite field of char 2 | 0 = 0; `K = K`; centralizer dim 2 (tilting `T(2)`), image span{1, e} dim 2 since `1 + s + e ↦ 0` | true; Dipper–Doty–Hu Thm 1.4 covers every infinite field |
| `brauerAlgebra_isSemisimpleRing_of_two_mul_sub_two_le_natAbs` | `k = 0, 1`; `k = 2`, `δ = ±2, 0`; `k = 3`, `δ = ±4` | hypothesis `0 ≤ |δ|`, `B ≅ ℂ`; `Z(2) = {0}`, `B₂(0)` has nilpotent ideal `ℂe` (excluded); bad set `{−2, 1}` | true; `δ ≥ 2k − 2 > k − 2` and `δ ≤ 2 − 2k < 4 − 2k` |
| `not_isSemisimpleRing_brauerAlgebra_three_neg_two` | Gram matrix `[[x,1,1],[1,x,1],[1,1,x]]` at `x = −2` | `x³ − 3x + 2 = (x − 1)²(x + 2)`; `−8 + 6 + 2 = 0` | true |
| §9.2 `ρ_O` injective for `k ≤ n` | `n = 1`, `k = 2` | `dim B₂ = 3 > dim End = 1` | consistent: hypothesis `k ≤ n` needed |
| §9.3 bridge over every commutative ring; `k = 2` commutant | pin's variable blocks | `[CommRing R]` for `range_brauerActionOrth_eq_centralizer_iff`; `[CharZero K]` for the `k = 2` theorem | as stated |
| §9.5 orthogonal `F_j`, `F_1` | pin definitions | `F_j` = span of ranges over `diagramIdeal j`; `F_1 =` trace tensors over every comm. ring; quotient needs a star-ordered field | as stated; symplectic side C02 |
| §9.8 Tau Ceti summary | hypotheses at pin | criterion over every field; iff with `CharZero`; `k ≤ n` with `StarOrderedRing`; transcendental over ℤ; finite exceptions with `CharZero` | as stated |
| R01: main's loop identity | `D₁ = D₂ = D₃ = e`, `k = 2` | `1 + 1 = 1 + 1` | proved at pin as `middleLoopCount_add_middleLoopCount_composeDiagram` |
| C01: docstring citation | Doty–Hu Thm 1.2(b) | statement is about `O(V)`, `GO(V)`, `B_n(m)` | misattributed |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.3 | ReductiveGroups Layers 3, 6 | yes (§3.5 identity component and component group; §6.2 linear reductivity in char 0) | yes | complex reverse commutant only |
| §9.8 | ReductiveGroups Layers 3, 6 | yes | yes | complete reducibility over `ℂ` |
| Layer 9 opening | TemperleyLieb Layer 2 | yes (§2.2, comparison with Brauer stacking) | yes | planar subalgebra |

- Source locators checked against the text: 6, namely Dipper–Doty–Hu §1 p. 4 display (DipperDotyHu2008 lines 177–185), Thm 1.2(1) (lines 189–212), Thm 1.4 (lines 236–249); Doty–Hu §1 p. 2 (DotyHu2009 lines 97–119), §1 pp. 2–3 action (lines 119–139), Thm 1.2(b) (lines 177–195).
- Library declarations opened at the pin: every Tau Ceti name in the changed text (47), all present, in `Algebra/BrauerAlgebra/*`, `Combinatorics/Brauer/{Relations,Associativity,WeightedAssociativity}`, `BrauerGenerators/Orthogonal/{Action,Equivariance,Faithful,InvariantTensor,Commutant,Filtration,Harmonic,ShapeSpace}`, `BrauerGenerators/Symplectic/{Action,Equivariance,Crossing,TensorPower,Harmonic,TraceSplitting}`.
- Cross-roadmap citations resolved: 3 (table above). Dependency check: `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`; no supplier added or dropped.
- Elaboration of `Suggested.lean`: 58 warnings, all `declaration uses 'sorry'`, no error. `#check @` of the eight new declarations: every binder is in the signature; generality matches §§9.1–9.3, 9.8.
- One-tactic probes: `mapCoeff_one` closes (C03); `mapCoeff_mul`, the adjoin bridge and `B₃(−2)` do not.
- Record comparison with the merge base: 11 layers and §§9.1–9.9 kept with their subjects; items dropped listed in R01. No file outside the folder changed.
- Downstream use: symplectic FFT over every infinite field, 5 clauses: infinite field → Mathlib `Field`, `Infinite`; `Sp_(2l)(K)` on `(K^(2l))^(⊗k)` → `TauCeti.stdSymplecticRep K l` with `Representation.tensorPower`; commutant → `Subalgebra.centralizer`; `B_k(−2l)` → `TauCeti.BrauerAlgebra K (−(2·l)) k`; its image → `TauCeti.brauerActionSymp K l k`.
- Seeded sample: §§9.1 and 9.8 fall in the change and were checked; the other sampled sections are untouched and unaffected and were not re-verified.

Overlap check: read TableauCombinatorics and SymmetricFunctions (#6060), SymmetricFunctions, ClassicalGroups, ModularSchurWeyl and TemperleyLieb (main), BMWAlgebras (#7188); BMWAlgebras shares the two-pair relations of `TauCeti.BrauerAlgebra` (its §4.1, README lines 287–309 at its head) and the symplectic FFT (its §8.2, README line 455, `centralizer_symplecticGroup_eq_range_brauerActionSymp`), owner SchurWeyl (§§9.1 and 9.3 on main), BMWAlgebras to cite; ClassicalGroups and TemperleyLieb defer the Brauer algebra to SchurWeyl; nothing else shared.

Source independence: changed passages only; 9 passages compared with 2 sources (Dipper–Doty–Hu, Doty–Hu), nothing shared beyond the forced relation formulas; largest share of the README's source mentions Procesi (several works, about 22); contents not compared, since the change adds, removes or reorders no layer.

Research link: Layer 9's headline targets are Brauer's centralizer theorem (Brauer 1937) in the characteristic-free forms of Dipper–Doty–Hu (2008) and Doty–Hu (2009), with Rui's semisimplicity criterion (2005); Layer 10 states Procesi (1976) and Donkin (1992), used by NonabelianLevelStructures §5.1 for Chen (2024). Rests on the README and the two texts read.

Scope: mainstream mathematics — the change adds no target beyond the README on main; Layer 9 rests on Dipper–Doty–Hu, Trans. AMS 360 (2008), Doty–Hu, Proc. LMS 98 (2009), Rui, JCTA 111 (2005), Brauer, Ann. of Math. 38 (1937); the two arXiv texts read, Brauer's DOI resolves to JSTOR, the others as cited.

## Not verifiable

- Rui 2005, Theorem 1.2 (§9.8 and two new docstrings): the publisher's page is paywalled, and the preprint host the README gives is not in a licence class. I checked the mathematics independently (table).
- Brauer 1937, §5 (§§9.1, 9.8): its DOI resolves only to a JSTOR page, a host in no licence class.
- Goodman–Wallach, §§10.1.1–10.1.2 (§§9.2, 9.8): the Springer book is paywalled.

Automatic checks set aside as false positives: the scan for supplier gaps inherited from main flags the token `gap:integral-rank-two-invariants` in §10.10 and in Downstream consumers. There it names another roadmap's gap, which §10.10 fills; it is not a gap of this roadmap.

## Source issues

- none

## For the human reviewers

- Ownership: the open BMWAlgebras (#7188) proves, in its §4.1, the two-pair relations of `TauCeti.BrauerAlgebra` from the same five diagram identities. Its §8.2 states SchurWeyl's symplectic FFT as `centralizer_symplecticGroup_eq_range_brauerActionSymp`. Both are SchurWeyl targets on main (§§9.1, 9.3).
