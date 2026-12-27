# Review of RamificationOfCompleteDiscretelyValuedFields (pull request #9547 at d681716)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 122 changed lines since `d5eef94`. I checked the one supplier addition, §4a.4 *Normalized differents of finite separable extensions*: its six clauses, each step of their proofs, its six Checks, the declarations it names at the pins, its placement and the consumer's use of it. Every clause holds on the instances I computed (abelian, non-abelian, a non-normal subgroup for (vi), tame, wild, equal characteristic) and every Check is right, so there is no finding. Accepted, with three small corrections and one format note, none blocking: Tau Ceti's local-field form of (i)–(ii) is not named, the downstream consumers do not name the roadmap that cites §4a.4, and the description does not name the added section. For a human: the one source §4a.4 cites could not be read.

## C01 — Tau Ceti already proves the case `F = K` of (i) and of the first sentence of (ii) over local fields, and §4a.4 does not name it

An implementer could prove again, over a nonarchimedean local field, what the pinned library has. The section names Tau Ceti's local-field forms for (iii), (iv) and (vi), but not for (i) (proof, lines 1058–1061) or (ii) (statement, lines 1032–1034). In `TauCeti/NumberTheory/LocalField/Discriminant/Normalized.lean`, `TauCeti.localRootDiscrExp_tower` states `ν(M/K) = ν(L/K) + d(M/L)/e(M/K)`, which is (i) with `F = K`, and `TauCeti.localRootDiscrExp_nonneg` with `TauCeti.localRootDiscrExp_eq_zero_iff` give `ν(L/K) ≥ 0` with equality exactly for unramified `L/K`.

The repair is one sentence in the proof of (i)–(ii), in the manner of the last sentence of the proof of (iii): "Over a nonarchimedean local field, the case `F = K` is Tau Ceti's `TauCeti.localRootDiscrExp_tower`, `TauCeti.localRootDiscrExp_nonneg` and `TauCeti.localRootDiscrExp_eq_zero_iff`."

## C02 — The downstream consumers do not name LocalDifferentsThroughEmbeddingsPartII, the roadmap that cites §4a.4

A reader of this roadmap cannot see that §4a.4 has a consumer or which clauses it uses. `## Downstream consumers` (lines 1170–1191) names PadicPeriodRings, ArithmeticGaloisRepresentations, PadicExtensionFamilies, FilteredLocalGaloisGroups and FieldOfNorms, and none of them for §4a.4. LocalDifferentsThroughEmbeddingsPartII cites §4a.4 on the needs lines of its 1.2 and 1.3, over `ℚ_p` and its finite unramified extensions. A sentence at the end of that list would do, for example: "LocalDifferentsThroughEmbeddingsPartII consumes §4a.4 (the tower law, the unramified and totally ramified steps, the subgroup formula, the last break and the nested displacements) over `ℚ_p` and its finite unramified extensions, for the laws of local differents of number fields."

## C03 — The description says "new sections" and does not name the one section the change adds

The description reads: "Supplier additions: `TauCetiRoadmap/RamificationOfCompleteDiscretelyValuedFields` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The change to this folder is one section and nothing else. Right would be: "(one new section, §4a.4 *Normalized differents of finite separable extensions*, at the end of Layer 4a, cited from this roadmap as (A2); nothing else in that folder changes)".

## N01 — Three guides to Layer 4a still describe three sections

The guide in the opening (lines 55–56: "one section each on the absolute upper filtration, the functions `ψ_(L/K)` and the base change to `K′`"), `## Dependency order` (its chain ends at §4a.3, lines 1167–1168) and the "4a:" bullet of `## Scope and ownership` (line 1213) do not mention §4a.4. A supplier addition changes no old line, so this is for the roadmap's next revision.

## Verified sound

**Earlier findings.** The previous report read this same head and had no finding; its three small corrections and one format note stand in the text unchanged (the head is unchanged), and I confirm each above after checking it myself.

**Adversarial table.** `Z8 = ℚ_2(ζ_8)/ℚ_2`: `#G_0 = #G_1 = 4`, `G_2 = G_3 = {1,5}`, `G_4 = 1`. `S3 = ℚ_3(ζ_3, ∛3)/ℚ_3`: `G_0 = S_3`, `G_1 = G_2 = G_3 = C_3`, `G_4 = 1` (from `d = 1 + 2·5 = 11 = 5 + 2t`, `t = 3`).

| # | Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|---|
| 1 | definition, `ν = d(F′/F)/e(F′/K)` | `ℚ_2 ⊂ ℚ_2(√2) ⊂ Z8` | `d = 2, 3, 8`; by `e(·/K)`: `2/4 + 3/2 = 2 = 8/4`; by `e(F′/F)`: `2/2 + 3/2 = 5/2 ≠ 2` | the wrong normalisation is excluded by Check 2 | none |
| 2 | (i) towers | `ℚ_3 ⊂ ℚ_3(∛3) ⊂ S3`; `F = F′` | `d(N/F′) = 1`: `1/6 + 5/3 = 11/6`; `ν(F′/F′) = 0` | agrees, no junk | none |
| 3 | (ii) sign and equality | `ℚ_2(ζ_3)`; `ℚ_2(i)·ℚ_2(ζ_3)` | `d = 0`, `ν = 0`; compositum `e = 2`, `d = 2`: `ν = 1 = ν(ℚ_2(i))` | agrees | none |
| 4 | (ii) without perfect residue field | §3a.1's `F_p(s)((t))` example, `e = 1`, residue inseparable | `G_0 = G`, so `d > 0` with `e = 1`; Layer 4a's hypothesis excludes it | hypothesis present | none |
| 5 | (iii) bounds | `ℚ_2(√2)/ℚ_2`; `Z8/ℚ_2(√2)`; `ℚ_3(√3)`; `ℚ_3(∛3)` | `1/2 ≤ 3/2 ≤ 3/2`; `1/4 ≤ 1/2 ≤ 5/4`; `1/2 ≤ 1/2 ≤ 1/2`; `2/3 ≤ 5/3 ≤ 5/3` | agrees, upper bound attained | none |
| 6 | (iii) with `r = 0` in `K` | Artin–Schreier over `F̄_p((t))` | `d = 2(p−1)`, `ν = 2(p−1)/p ≥ (p−1)/p`; upper bound `∞` | agrees | none |
| 7 | (iii) proof, distinct valuations | `X² − 2`, `X³ − 3`; general | terms `≡ i − 1 (mod r)` for `1 ≤ i ≤ r`: residues distinct; `v(2√2) = 3`, `v(3π²) = 5` | step holds | none |
| 8 | (iv) subgroup formula | `Z8`, `U = {1,7}`, `{1,5}`; `S3`, `U = ⟨(12)⟩`, `A_3` | `6/4 = 3/2`, `4/4 = 1`; `(4+2+2+2)/6 = 5/3`, `3/6 = 1/2`; each equals `d/e` from the Eisenstein derivative | agrees, non-abelian too | none |
| 9 | (iv) subadditivity | `ℚ_2(√2)·ℚ_2(i)`; `ℚ_3(∛3)·ℚ_3(ζ_3)` | `2 ≤ 3/2 + 1`; `11/6 ≤ 5/3 + 1/2` | agrees | none |
| 10 | (v) last break | `S3`, `U = 1`: `j = 3`, `g` a 3-cycle | moved subfields: cubic fields (`5/3`), `N` (`11/6`): `11/6 ≤ 10/3`, `11/6 ≤ 11/3` | agrees | none |
| 11 | (v), "some `g`" against "every `g ∈ G_0`" | `S3`, `g` a transposition | it moves `ℚ_3(ζ_3)`, `ν = 1/2`: `11/6 ≤ 1` false | existence form needed, as stated | none |
| 12 | (v), `g ∉ G_0` (Check 4) | `ℚ_2(i, ζ_3)`, Frobenius lift fixing `i` | moves `ℚ_2(ζ_3)`, `ν = 0`: `1 ≤ 0` false; `G_0 = G_1` of order 2, `ν(F) = (1+1)/2 = 1`; `ℚ_2(√3)`: `d = 2`, `ν = 1` | Check correct | none |
| 13 | (vi), Check 5 | `Z8`, `U = 1`, `U′ = {1,7}`, `σ = 5` | `v_N(−2√2) = 4 + 2 = 6`; `v_N(−2ζ_8) + v_N(ζ_8(i − 1)) = 4 + 2` | agrees | none |
| 14 | (vi), non-normal `U′` | `S3`, `U′ = ⟨(12)⟩`, `y′ = ∛3`, `σ` a 3-cycle | `v_N(∛3(ζ_3 − 1)) = 2 + 3 = 5`; coset = one 3-cycle (index 4) and one transposition (index 1): `5` | agrees | none |
| 15 | (vi) proof without normality | general | `σy − y` and `∏_(τ∈U)(x − στx)` divide each other; Tau Ceti's theorem takes any `σ : G`, also when `σ` does not preserve the invariants | route holds | none |
| 16 | `ν(F/K)` is `TauCeti.localRootDiscrExp K F` | `ℚ_2(√2)` | library: `discriminantExponent/finrank = 3/2`, and its theorem gives `d/e = 3/2` | agrees | none |
| 17 | (iv) against Tau Ceti's number-field form | `ramificationIdx_mul_multiplicity_differentIdeal_fixedField` | library: `e(N/F)·d(F/K) = Σ (#G_i − #(G_i ⊓ H))`; README: `#G_0·ν(F/K)` with `#G_0 = e(N/F)e(F/K)` | same identity | none |
| 18 | Checks 1, 3, 6 | `Z8` | `(3+3+1+1)/4 = 2`, `d = 8 = v_2(256)`; `5` sends `√2 ↦ −√2`, `√−2 ↦ −√−2`, `2 ≤ 3`; `1/4 ≤ 2/4 ≤ 5/4` | agree | none |
| 19 | Tau Ceti's local tower law (C01) | `localRootDiscrExp_tower` | `ν(M/K) = ν(L/K) + d(M/L)/e(M/K)`: clause (i) at `F = K` | present, not named | C01 |

**Supplier citations of the changed section.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4a.4 | no other roadmap | — | — | its needs are §3a.1 (read: `H_i = H ∩ G_i`, `#G_0 = e`, the criterion `G_0 ≤ H`, `K_0`, monogenicity, the lower index at a generator, Hilbert's formula, eventual triviality of `G_i`), Mathlib and Tau Ceti |

- Downstream use: LocalDifferentsThroughEmbeddingsPartII's (A2), 6 clauses: base with perfect residue field → Layer 4a's setting, met by `ℚ_p` and its unramified extensions; `ν` normalised by `e(·/K)` → the definition of §4a.4; unramified steps → (ii); `v_K = v_p` in the totally ramified bound → (iii); the last break → (v); nested displacements → (vi) with §3a.1's monogenicity.
- Overlap check: read LocalFieldsRamification (Completed), LocalFieldsRamificationPartII, FieldOfNorms, FilteredLocalGaloisGroups, PadicExtensionFamilies, and SmallRamificationAndAbelianVarietyBaseCases; the normalized different over `ℚ_p` is SmallRamificationAndAbelianVarietyBaseCases §1.1 (later in the merge order, realised by Tau Ceti's `localRootDiscrExp`), and §4a.4 owns the form over a general base; the subgroup formula over local fields is a step of a proof route in PadicExtensionFamilies §2.3, no target there; nothing else shared. Another open pull request (the one that specifies braid computation suppliers) changes this roadmap and merges cleanly with this head.
- Source locators: none of §4a.4's five could be read (all in Serre, *Local Fields*); each is a locator the consumer's README also gives. The seeded sample lies in untouched text; as a spot check, Serre 1961 n° 3.4 Propositions 6–7 and n° 3.5 Proposition 8 stand where §3a's package cites them (serre1961 lines 1091–1187).
- Library declarations opened at the pins, 13: `TauCeti/NumberTheory/LocalField/Discriminant/Normalized.lean` (`localRootDiscrExp`, `localRootDiscrExp_eq_differentExponent_div_ramificationIndex`, `localRootDiscrExp_tower`, `localRootDiscrExp_nonneg`, `localRootDiscrExp_eq_zero_iff`); `LocalField/Different/Basic.lean` (`ramificationIndex_sub_one_le_differentExponent`); `LocalField/Different/Wild.lean` (`differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`, hypothesis `(e : L) ≠ 0`, matching "when `r ≠ 0` in `K`"); `NumberField/LocalGlobal/Different/Permutation.lean` (`ramificationIdx_mul_multiplicity_differentIdeal_fixedField`); `RingTheory/DiscreteValuationRing/LowerIndex.lean` (`addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`); `RingTheory/LocalRing/Monogenic.lean` (`adjoin_eq_top_of_span_eval_eq_maximalIdeal`); `RingTheory/DiscreteValuationRing/Monogenic.lean` (`exists_adjoin_eq_top`); Mathlib `RingTheory/DedekindDomain/Different.lean` (`differentIdeal_eq_differentIdeal_mul_differentIdeal`, `conductor_mul_differentIdeal`) and `RingTheory/Conductor.lean` (`conductor_eq_top_of_adjoin_eq_top`).
- Automatic checks: the worker's run passed every check. Mine: `depcheck: 180 roadmaps, 1073 edges, 0 problem(s)` (no UPWARD, CYCLE or `moved:` line); `sections: 0 finding(s) against d5eef94bba1f`. The diff outside the two folders of the pull request is empty.
- Elaboration: `lake env lean` on `Suggested.lean`, which the change does not touch, gives only nine `declaration uses sorry` warnings (lines 62, 111, 130, 151, 197, 215, 239, 263, 289).
- The change: README only, 122 insertions, no old line changed; §4a.4 stands after §4a.3 and before the layer's Examples, with the next free id; no record line, no gap wording, no hidden text; no layer removed or retitled; no fingerprint changes; `metadata.toml` has `core = true`.
- Filed text: none found.

Source independence: changed passages only; the one source §4a.4 cites, Serre's *Local Fields* (all 5 of its locators), is uncertified and unread, so 0 passages were compared with it; the section is written in this roadmap's notation and cross-references; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 3a carries Serre's proof of Hasse–Arf through proalgebraic unit groups (Serre 1961, Bull. SMF 89); Layer 4a's absolute filtration and `ψ_(L/K)` serve Swan conductors and p-adic Hodge theory (README Summary, Downstream consumers); §4a.4's normalized differents feed the local-different laws of LocalDifferentsThroughEmbeddingsPartII toward Tate–Shafarevich finiteness (consumer README).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test for §4a.4(v), the last-break bound, which the consumer locates in that collection's Lean library; §4a.4(i)–(iv) and (vi) rest on Serre, *Local Fields* (Springer GTM 67, 1979), the roadmap's headlines on Serre, Bull. SMF 89 (1961, read on Numdam); number theory; no cited source is the author's.

## Not verifiable

- Serre, *Local Fields*, I §6 Proposition 18, III §4, III §6 Proposition 13, IV §1 Propositions 2 and 4: settled as uncertified; each clause was checked through the derivation in its proof and the instances above instead.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- **Not tested.** Every locator the change adds points into Serre, *Local Fields*, which is uncertified and unread: the wording of §4a.4 was not compared with its source.
