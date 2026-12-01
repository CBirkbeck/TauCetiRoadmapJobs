# Review of FiniteTwoTransitiveGroups (pull request #3369 at 84e4da2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 449 changed lines since `b8a3244`. I checked that this head repairs the one finding and the three small corrections of the previous review, and rechecked the changed statements, routes and Checks of §§1.2, 1.3, 2.1, 2.4, 2.5, Layer 3 and §3.5, recomputing the Ree identities for `m = 0` against the pinned Tau Ceti matrices. The mathematics is correct and the ownership of the Ree fixed points is back with CFSGBasicProperties §5.1, so no finding remains: accepted, with two small corrections and no format notes, none blocking. The questions for the human reviewers concern the reuse of the Kemper–Lübeck–Magaard matrices, the Lean implementation the description mentions, and sources that could not be read.

## C01 — The description does not say that the change adds ReductiveGroups as a supplier

The head adds a supplier contract "From TauCetiRoadmap.ReductiveGroups" (Layer 7, the Bruhat decomposition), names it in the *Needs* line of §3.5 (README line 1046) and in the Dependencies of Layer 3 (line 1142). The description's §3.5 bullet names only CFSGBasicProperties §5.1. A reader of the description should learn of a new supplier; one sentence would do, for example: "§3.5 also names ReductiveGroups Layer 7 as an alternative source of the Bruhat decomposition of the carrier, and the supplier contracts gain a section for it."

## C02 — The *Needs* line of §3.5 lists ReductiveGroups Layer 7 as a requirement, while the route uses it only as an optional replacement for steps 5 to 7

The route of the identification is complete without it: steps 5 to 7 (README lines 979–1012) derive the decomposition of `C` from pinned Tau Ceti declarations, and the closing paragraph (lines 1022–1027) says only that they "may be replaced" by Layer 7. The *Needs* line (line 1046) and the Dependencies of Layer 3 (line 1142) nonetheless list "ReductiveGroups Layer 7" and `reductiveCommHopfAlgProperty_finiteTypeCarrierAlgebra` without qualification, so an implementer reading them would wait for a large layer the stated route does not use. Mark both entries as the alternative to steps 5 to 7 ("ReductiveGroups Layer 7, as an alternative to steps 5 to 7"). It would also help to say in the closing paragraph what the replacement needs beyond reductivity: that `B_C` is the group of points of a Borel subgroup containing the split maximal torus with points `T_C`, and that `W` represents the Weyl group.

## Previous findings

- R01 of the previous review (§3.5 a second owner of the cells, root group, torus and perfectness of the Ree fixed points): repaired. §3.5 now says the twisted root group, the Borel subgroup and the Bruhat cells of the fixed points "belong to CFSGBasicProperties §5.1; (S1) to (S3) are the form in which this route uses them" (lines 927–930); the former targets are steps of the route of the identification item; the Scope paragraph no longer says they "are owned here and are available to it" and no longer contradicts its last sentence (lines 1655–1666); and the supplier contract for CFSGBasicProperties states (S1) to (S3) (lines 1802–1809). Perfectness of `reeGroup m` stays here as a statement about the matrix group, proved from its own relations, which §5.1 does not own.
- C01 (three §1.2 names absent from the README): repaired, lines 184–191.
- C02 (`TauCeti.fixedSubgroup` dropped from the Tau Ceti contract): repaired, line 1754.
- C03 (Layers 2 and 3 citing each other at layer level): repaired. §2.5 cites "the identification of §3.3" (line 558), Layer 2 depends on §3.3 only (line 590), and Layer 3 on "Layer 1 and §§2.1 to 2.3" (line 1140); no item of Layer 3 cites §§2.4 or 2.5.

## Verified sound

| Statement | Instances tried | README / Lean side | Computed side | Result |
| --- | --- | --- | --- | --- |
| 1.2 `isCancelSMul_embedding_iff_natCard`, `G` not finite | `k = 0`; `Ω` infinite, `k = 0`; `ℤ` on 2 points, `k = 1`; `S₃`, `k = 3` | free ⇔ `Nat.card G = n.descFactorial k` | `k = 0`: both "`G` trivial" (`0.descFactorial 0 = 1`); `ℤ`: not free, `0 ≠ 2`; `S₃`: `6 = 6` | holds |
| 1.2 `faithfulSMul_of_isCancelSMul_embedding` | `k = 0`; `C₂` trivially on 1 point, `k = 2` | free on `Fin k ↪ Ω`, `k ≤ ENat.card Ω` ⇒ faithful | an embedding exists, a kernel element fixes it; control: no embeddings, not faithful | holds; `hk` needed |
| 1.2 `isMultiplyPretransitive_succ_and_isCancelSMul_iff` | `k = 0`; `AGL₁(ℚ)`, `k = 1`; trivial group on 2 points, `k = 2` | sharp `(k+1)` ⇔ transitive and stabilizer sharp `k` | `k = 0`: regular ⇔ transitive with trivial stabilizer; `ℚˣ` regular on `ℚ ∖ 0`; control: left vacuous, right false | holds |
| 1.2 `not_isMultiplyPretransitive_succ_of_isCancelSMul_embedding` | `k = 0` on 2 points; `S_n`, `k = n − 1` | not `(k+1)`-transitive on `≥ k + 2` points | `k = 0`: `G` trivial, not transitive; `S_n` has `n < k + 2` points and is `n`-transitive | holds |
| 2.1 `natCard_semilinearGroup`, `V ≠ 0` | `𝔽₄²`; `V = 0`; infinite dimension | `e · Nat.card (V ≃ₗ[K] V)` | `2 · 180 = 360`; `V = 0`: `1 ≠ e` for `e ≥ 2`; infinite: `0 = 0` | holds |
| 1.3 transitive stabilizers, not faithful | Mathlib field `isPretransitive_of_normal` of `IsQuasiPreprimitive` | normal subgroup moving a point is transitive | Mathlib `GroupAction/Primitive.lean` 103–111 assumes no faithfulness | holds |
| 2.4 Check `q = 31`, `q = 59` | `A`, `B = !![0,15;2,1]`; `q = 59` with `B = !![2,28;2,58]` | 120, 1800, orbits 360 and 600; 3480 regular | enumerated: `(120, 1800, [360, 600])` and `(120, 3480, [3480])` | holds |
| 2.5 normal `²A₂(3)` in degree `2⁶` | `6048 = 2⁵·3³·7`, `63 · 62` | `h` of order 31 centralizes `N`, fixes one vector | `31 ∤ 6048`; 26, 6 < 31; fixed nonzero vectors in `{1, 32, 63}`, 33 not a power of 2 | holds |
| 3.5 generators in the carrier, items 1–3 | `m = 0`, all 27 triples; `n₀`, `n₁` from the pinned root matrices | `D x D` is the stated normal form, `τ`-fixed; `D r D = (n₀n₁)³ = (n₁n₀)³`; `τ` swaps `n₀`, `n₁` | all 27 equal and fixed; products equal; `τ n₀ = n₁`, `τ n₁ = n₀`; `h(λ) = t(λ^θ, λ)` entry by entry | holds |
| 3.5 (S1), step 1 | all 729 normal forms over `ZMod 3` | `τ` keeps normal forms; quotient actions `(b, a³)`, `(−e, −c³)`, `(f, d³)`; at most `q³` fixed | all 729 images are normal forms with these actions; exactly 27 fixed | holds |
| 3.5 (S2), step 2 | `Φ(s₀, s₁) = (s₁^θ, s₀^(3θ))` | fixed ⇔ `s₁^q = s₁`, `s₀ = s₁^θ` | `s₁ = s₀^(3θ) = s₁^(3θ²) = s₁^q`; parametrization injective (`s₀`, `s₁/s₀` are entries) | holds |
| 3.5 identification and centre | `q = 3, 27` | onto `H` from (S1)–(S3); centre trivial since `q³ + 1` not a prime power | `D(B ∪ U r B)D = B_H ∪ U_H w₀ B_H`; `q³ + 1` divisible by 4 and 7 (`28`, `19684 = 4·7·703`) | holds |
| 3.5 Checks (`m = 0`, permutations) | `m = 0` | 1512; 27 of 729; `2154376`, `1324657`, `7654321` | `27·28·2 = 1512`; 27; the three lists as stated | holds |
| Layer 3 bound on `k` | `S_n` on `n` points | largest `k` at most the degree | every action is `k`-transitive for `k > n` | holds |

- Source locators checked against the text: 5, all correct. CameronClassicalGroups lines 573–578 (Corollary 2.5, pp. 16–17) and 703–717 (§2.3, p. 20, Theorem 2.7 and its proof); Kantor1985 lines 286–300 (§5, Theorem 3 and its proof); KemperLuebeckMagaard2001 lines 207–227 (the matrix) and 228–229 (the group law).
- Library declarations opened at the pin: Tau Ceti `CrossProduct/Unitriangular.lean` 42 (`crossUnipotentMatrix`), `ShortRoot/SpecialIsogeny.lean` 85–122, `IntegralToralClosure/Basic.lean` 479–504, `PrimeField/Reductive.lean` 73, `PrimeField/DiagonalFactor.lean` 98, `PrimeField/SpecialIsogeny.lean` 391, `GroupTheory/FixedSubgroup.lean` 62, `LinearAlgebra/Matrix/Minor.lean` 74; Mathlib `GroupAction/Primitive.lean` 103–111, `MultipleTransitivity.lean` 241, 286, `Perm/Cycle/Type.lean` 491.
- Cross-roadmap citations resolved on main: CFSGBasicProperties §5.1 (README 764–775), ReductiveGroups Layer 7 (Bruhat decomposition bullet, README 3055–3068), PrimitiveGroupSocles §§1.4, 3.3, 5.1.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 37 `sorry` warnings and nothing else. The Lean file is unchanged since the previous head, where the one-tactic probe closed none of the five new or changed statements; their signatures were compared again with §§1.2 and 2.1 and no binder is lost.
- Computations: plain Python over `ZMod 3` and `ZMod 31`, `ZMod 59`, with the pinned definitions transcribed.

Overlap check: read PrimitiveGroupSocles, CFSGBasicProperties, CFSGStatement, ReductiveGroups, LocalFiniteGroupTheory. The structure of the Ree fixed points and the cells of the carrier: CFSGBasicProperties §5.1, cited; the general Bruhat decomposition: ReductiveGroups Layer 7, cited; Burnside's theorem and regular normal subgroups: PrimitiveGroupSocles, cited; the index: CFSGStatement, cited; LocalFiniteGroupTheory shares nothing with the change. Ownership against open pull requests was checked through the overlap facts only (none reported).

Source independence: changed passages only; 5 passages compared with 3 sources (CameronClassicalGroups 2, Kantor1985 1, KemperLuebeckMagaard2001 2), none shared beyond standard names and forced formulas; largest share CameronClassicalGroups and Kantor1985, 8 each of about 28 in-text locators; the diff adds, removes and reorders no layer, so the arrangement was not compared. DixonMortimer1996, Huppert–Blackburn III, Cameron 1981, Cameron's *Permutation Groups*, Liebeck 1987 and Liebeck–Praeger–Saxl 2010 could not be read.

Research link: Layer 5 states the classification of the finite 2-transitive groups (Cameron 1981; Curtis–Kantor–Seitz 1976; Hering 1974, 1985; Liebeck 1987), and §3.5 identifies the Ree groups of Kemper–Lübeck–Magaard 2001 and Tits 1960 with the classification index. This rests on the README's References.

## Not verifiable

- DixonMortimer1996, Huppert–Blackburn III, Cameron 1981, Cameron's *Permutation Groups* (Table 7.4), Liebeck 1987 and Liebeck–Praeger–Saxl 2010 (cited in §§2.4, 3.3, 3.6, 5.1, 5.3): not among the roadmap's readable sources; the change cites none of them anew.
- Tits1960 (§3.5) was not reopened in this round; the change adds no locator into it.

Automatic checks set aside as false positives: none failed. One lead for the operator: the citation resolver lists `AlmostSimpleRow.isSimpleGroup_socle` as found nowhere, though `Suggested.lean` declares it (line 506).

## Source issues

- none

## For the human reviewers

- Licence: README §3.5 and the Ree definitions of `Suggested.lean` reproduce the matrix entries of KemperLuebeckMagaard2001 lines 207–227, cited; the README says the same generators are in GAP's `grp/ree.gi` (line 800), a GPL-licensed file.
- Licence: the description says the changes were written from a Lean implementation of this roadmap by GPT-6.2 (Codex); it is not in the pinned libraries, and `Suggested.lean` was not compared with it.
- Not tested: the tables of §5.1 (Cameron 1981; *Permutation Groups*, Table 7.4) and §5.3 (Liebeck 1987) could not be read, so reuse was not checked; the change does not touch them.
