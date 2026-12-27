# Review of RamificationOfCompleteDiscretelyValuedFields (pull request #9547 at d681716)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 122 changed lines since `d5eef94`. I checked the one supplier addition, §4a.4 *Normalized differents of finite separable extensions*: its six clauses, their proofs, its six Checks, the declarations it cites at the pins and the consumer's use of it. Every clause holds on the instances I computed, including a non-abelian case and a non-normal subgroup for (vi), and every Check is right, so there are no findings. The verdict is accepted, with three small corrections and one format note, none blocking: Tau Ceti's local-field form of (i)–(ii) is not named, the downstream consumers lack the roadmap that cites §4a.4, and the description does not name the added section. A human should note that the source §4a.4 cites could not be read.

## C01 — Tau Ceti already has the local-field case `F = K` of (i) and of the first sentence of (ii), and §4a.4 does not name it

An implementer could redo, over a nonarchimedean local field, what the pinned library already proves. Section 4a.4 does name Tau Ceti's local-field forms for (iii), for (iv) at a prime of number fields, and for (vi), but not for (i) or (ii) (proof of (i), lines 1058–1061; statement of (ii), lines 1032–1034). The declarations are in `TauCeti/NumberTheory/LocalField/Discriminant/Normalized.lean`:

- `TauCeti.localRootDiscrExp_tower` states `ν(M/K) = ν(L/K) + d(M/L)/e(M/K)`, which is (i) with `F = K`.
- `TauCeti.localRootDiscrExp_nonneg` and `TauCeti.localRootDiscrExp_eq_zero_iff` give `ν(L/K) ≥ 0`, with equality exactly when `L/K` is unramified.
- `TauCeti.localRootDiscrExp_eq_of_tower_iff` says the value is unchanged in a tower exactly when the top step is unramified.

SmallRamificationAndAbelianVarietyBaseCases §1.1 also states these facts for `K = ℚ_p`. The repair is a sentence in the proof of (i)–(ii), as the proof of (iii) does for its bounds: "Over a nonarchimedean local field, the case `F = K` is Tau Ceti's `TauCeti.localRootDiscrExp_tower`, `TauCeti.localRootDiscrExp_nonneg` and `TauCeti.localRootDiscrExp_eq_zero_iff`."

## C02 — The downstream consumers do not name LocalDifferentsThroughEmbeddingsPartII, the roadmap §4a.4 is written for

A reader of this roadmap cannot see that §4a.4 has a consumer, or which clauses it uses. `## Downstream consumers` (lines 1170–1191) names PadicPeriodRings, ArithmeticGaloisRepresentations, PadicExtensionFamilies, FilteredLocalGaloisGroups and FieldOfNorms, but no roadmap that uses §4a.4. LocalDifferentsThroughEmbeddingsPartII cites §4a.4 as its (A2) throughout 1.2 and 1.3, for `K = ℚ_p` and its finite unramified extensions. The rule for supplier additions allows a sentence at the end of that list. For example: "LocalDifferentsThroughEmbeddingsPartII consumes §4a.4 (the tower law, the unramified and totally ramified steps, the subgroup formula, the last break and the nested displacements) over `ℚ_p` and its finite unramified extensions, for the laws of local differents of number fields."

## C03 — The description says "new sections" without naming the one section the change adds

The description says: "Supplier additions: `TauCetiRoadmap/RamificationOfCompleteDiscretelyValuedFields` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The change adds exactly one section. The text would be right as: "(one new section, §4a.4 *Normalized differents of finite separable extensions*, at the end of Layer 4a, cited from this roadmap as (A2); nothing else in that folder changes)".

## N01 — Three guides to Layer 4a still list only its first three sections

- The Summary's guide to the layers (lines 55–56) says Layer 4a has "one section each on the absolute upper filtration, the functions `ψ_(L/K)` and the base change to `K′`".
- `## Dependency order` (lines 1167–1168) ends its chain at §4a.3.
- The "4a:" bullet of `## Scope and ownership` does not mention normalized differents.

A supplier addition changes no old line, so these belong to the roadmap's next revision.

## Verified sound

**Earlier findings.** The previous report on this folder was of another pull request, at `8917bb8`. It had no findings, so there is nothing to check for repair here.

**Adversarial table.** It has one row per statement the diff adds and per row a remark touches. Notation:
- `Z8 = ℚ_2(ζ_8)/ℚ_2`, with `#G_0 = #G_1 = 4`, `G_2 = G_3 = {1, 5}`, `G_4 = 1`;
- `Z9 = ℚ_3(ζ_9)/ℚ_3`, with `#G_0 = 6`, `G_1 = G_2 = {1, 4, 7}`, `G_3 = 1`;
- `S3 = ℚ_3(ζ_3, ∛3)/ℚ_3`, with `G_0 = S_3`, `G_1 = G_2 = G_3 = C_3`, `G_4 = 1` (Hilbert: `5 + 2 + 2 + 2 = 11`, the known different).

| # | Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|---|
| 1 | `ν` normalized by `e(F′/K)` (line 1024) | `ℚ_2 ⊂ ℚ_2(√2) ⊂ Z8` | by `e(F′/K)`: `2/4 + 3/2 = 2 = 8/4`; by `e(F′/F)`: `2/2 + 3/2 = 5/2 ≠ 2` | wrong model excluded (Check 2) | none |
| 2 | (i) towers | `ℚ_3 ⊂ ℚ_3(ζ_3) ⊂ Z9` | `d(N/F) = 2 + 2 + 2 = 6` (groups `{1,4,7} ∩ G_i`); `6/6 + 1/2 = 3/2 = 9/6` | agrees | none |
| 3 | (i), `F = F′` | any tower | `ν(F′/F′) = 0`, both sides `ν(F″/F)` | no junk | none |
| 4 | (ii) | `ℚ_p(ζ_(p²−1))`; `ℚ_2(i)·ℚ_2(ζ_3)` | `d = 0`, `ν = 0`; compositum `e = 2`, `d = 2`, `ν = 1 = ν(ℚ_2(i))` | agrees | none |
| 5 | (ii), perfect residue field dropped | §3a.1's `L/F_p(s)((t))` with `e = 1` | `d = p − 1`, so `ν > 0` with `e = 1`; the Layer 4a hypothesis excludes it | hypothesis needed, present | none |
| 6 | (iii) bounds | `ℚ_2(√2)/ℚ_2`; `ℚ_2(i)/ℚ_2`; `Z8/ℚ_2(√2)` | `1/2 ≤ 3/2 ≤ 3/2` (upper bound attained); `1/2 ≤ 1 ≤ 3/2`; `1/4 ≤ 1/2 ≤ 5/4` | agrees | none |
| 7 | (iii), residue characteristic `0`; equal characteristic `p ∣ r` | `ℂ((t))(t^(1/r))`; Artin–Schreier over `F̄_p((t))` | `d = r − 1`: both bounds `(r−1)/r`; `v_K(p) = ∞`: `(p−1)/p ≤ 2(p−1)/p` | agrees | none |
| 8 | (iii), base ramified over `ℚ_p` | `K = F = ℚ_2(√2)`, `F′ = ℚ_2(ζ_8)` | `v_K(2) = 2`, `e(F′/K) = 2`, `d = 2`: `1/2 ≤ 1 ≤ 5/2` | agrees | none |
| 9 | (iii), `ν ≥ 1 − 1/r` over an unramified `F` | `ℚ_3(√3)`; `ℚ_3(∛3)` | `ν = 1/2 = 1 − 1/2` (tame); `X³ − 3`: `v(3π²) = 5`, `ν = 5/3 ≥ 2/3` | agrees | none |
| 10 | (iv) subgroup formula | `Z8`, `U = {1,7}, {1,5}, {1,3}` | `6/4`, `4/4`, `6/4`; derivatives `2√2`, `2i`, `2√−2` give `3/2`, `1`, `3/2` | agrees | none |
| 11 | (iv), non-abelian `G` | `S3`, `U = ⟨(12)⟩`; `U = A_3` | `(4 + 2 + 2 + 2)/6 = 5/3 = ν(ℚ_3(∛3))`; `3/6 = 1/2 = ν(ℚ_3(ζ_3))` | agrees | none |
| 12 | (iv) subadditivity | `ℚ_3(∛3)·ℚ_3(ζ_3)`; `ℚ_2(√2)·ℚ_2(i)` | `11/6 ≤ 5/3 + 1/2`; `2 ≤ 3/2 + 1` | agrees | none |
| 13 | (v) last break | `S3`, `U = 1` | `j = 3`, `g` a 3-cycle; it moves the cubic fields (`5/3`) and `N`: `11/6 ≤ 10/3`, `11/6 ≤ 11/3` | agrees | none |
| 14 | (v), "some `g`" against "every `g ∈ G_0`" | `S3`, `g` a transposition in `G_0 ∖ G_1` | `g` moves `ℚ_3(ζ_3)` with `ν = 1/2`: `11/6 ≤ 1` fails | existence form needed, as stated | none |
| 15 | (v), `g` outside `G_0` (Check 4) | `ℚ_2(i, ζ_3)`, Frobenius lift `φ` | `φ` moves `ℚ_2(ζ_3)`, `ν = 0`: `1 ≤ 0` fails; `τ ∈ G_0` moves `ℚ_2(i)`, `ℚ_2(√3)`, `N`, each with `ν = 1` | Check correct | none |
| 16 | (vi), normal case (Check 5) | `Z8`, `U′ = {1,7}`, `σ = 5`, `y′ = √2` | `v_N(−2√2) = 6`; `i_G(5) + i_G(3) = 4 + 2` | agrees | none |
| 17 | (vi), non-normal `U′` | `S3`, `U = 1`, `U′ = ⟨(12)⟩`, `y′ = ∛3`, `σ` a 3-cycle | `v_N(∛3(ζ_3 − 1)) = 2 + 3 = 5`; `i_G(3-cycle) + i_G(transposition) = 4 + 1` | agrees | none |
| 18 | `ν(F/K)` is `TauCeti.localRootDiscrExp K F` | `ℚ_2(√2)` | definition: `discriminantExponent / finrank = 3/2`; `d/e = 3/2` | agrees | none |
| 19 | (iv) against Tau Ceti's number-field form | `ramificationIdx_mul_multiplicity_differentIdeal_fixedField` | `e(N/F)·d(F/K) = Σ (#G_i − #(G_i ∩ H))`; the README's `#G_0·ν` with `#G_0 = e(N/F)e(F/K)` | agrees | none |
| 20 | Check 1 and Check 6 | `Z8`; `ℚ_2(√2) ⊂ Z8` | `(3 + 3 + 1 + 1)/4 = 2`, `d = 8`; `1/4 ≤ 2/4 ≤ 5/4`, `3/2 + 1/2 = 2` | agree | none |
| 21 | Tau Ceti's local tower law (C01) | `localRootDiscrExp_tower`, `F = K` | Tau Ceti: `ν(M/K) = ν(L/K) + d(M/L)/e(M/K)`; this is (i) with `F = K` | match, not named | C01 |

**Supplier citations of the changed section.** §4a.4's *Needs* cites only §3a.1, Mathlib and Tau Ceti, so there are no rows:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4a.4 | no other roadmap | — | — | §3a.1 provides the lower groups of a subgroup, `#G_0 = e`, the unramified criterion, monogenicity and Hilbert's formula (read at lines 142–247) |

**Downstream use.** One line:

- LocalDifferentsThroughEmbeddingsPartII's (A2), 1.2(b′)(i), (d), (h), 6 clauses:
  - a base complete for a discrete valuation with perfect residue field → the Layer 4a setting, met by `ℚ_p` and its unramified extensions;
  - `ν` normalized by `e(·/K)` → the §4a.4 definition, matching the consumer's Conventions, line 42;
  - `v_K = v_p` on an unramified base → (iii) with `v_K(K^×) = ℤ`;
  - unramified steps → (ii);
  - nested displacements at uniformizer generators → (vi) with §3a.1 monogenicity;
  - the last break → (v).

**Overlap check:** I read LocalFieldsRamification (Completed), LocalFieldsRamificationPartII, FieldOfNorms, FilteredLocalGaloisGroups, PadicExtensionFamilies and also SmallRamificationAndAbelianVarietyBaseCases.
- The normalized different over `ℚ_p` is owned by SmallRamificationAndAbelianVarietyBaseCases §1.1, realised by Tau Ceti's `localRootDiscrExp`. §4a.4 owns the general-base form (C01).
- The subgroup formula for local fields is a step in PadicExtensionFamilies §2.3's proof route, not a target there. That roadmap is downstream (merge order 478, against 2 for this roadmap).
- Nothing else is shared.

**Counts and checks:**

- **Source locators.** None checked against text: the 5 locators of §4a.4 are all into the uncertified Serre, *Local Fields*. As a spot check of the seeded sample, which lies wholly in untouched text, Serre 1961 n° 3.4, Propositions 6–7, and n° 3.5, Proposition 8, exist as the README cites them (serre1961 lines 1091–1196).
- **Library declarations opened at the pins** (13):
  - Tau Ceti `Discriminant/Normalized.lean`: `localRootDiscrExp`, `_eq_differentExponent_div_ramificationIndex`, `_tower`, `_nonneg`, `_eq_zero_iff`, `_eq_of_tower_iff`;
  - Tau Ceti `Different/Basic.lean`: `ramificationIndex_sub_one_le_differentExponent`;
  - Tau Ceti `Different/Wild.lean`: `differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`, with `(ramificationIndex : L) ≠ 0`;
  - Tau Ceti `LocalGlobal/Different/Permutation.lean`: `ramificationIdx_mul_multiplicity_differentIdeal_fixedField`;
  - Tau Ceti `RingTheory/DiscreteValuationRing/LowerIndex.lean`: `addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`, for finite faithful `H` with `C = B^H`, both generated by one element;
  - Tau Ceti `LocalRing/Monogenic.lean`: `adjoin_eq_top_of_span_eval_eq_maximalIdeal`;
  - Tau Ceti `DiscreteValuationRing/Monogenic.lean`: `IsDiscreteValuationRing.exists_adjoin_eq_top`;
  - Mathlib `Different.lean`: `differentIdeal_eq_differentIdeal_mul_differentIdeal` and `conductor_mul_differentIdeal`; Mathlib `Conductor.lean`: `conductor_eq_top_of_adjoin_eq_top`.
- **Cross-roadmap citations.** §4a.4 adds none. The consumer's citations of §4a.4 resolve to the clauses as stated. Its supplier summary (its lines 287–295) matches (i)–(vi).
- **Automatic checks.** The worker's run at this head passed every check.
  - My dependency check: `depcheck: 180 roadmaps, 1073 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The merge order has JacobianChallenge 1, this roadmap 2, LocalDifferentsThroughEmbeddingsPartII 640.
  - My section check: `sections: 0 finding(s) against d5eef94bba1f`.
  - My re-run of the full gate reports nothing, and no supplier gap, except three paths it calls changes outside the folder. They are the files of LocalDifferentsThroughEmbeddingsPartII, the pull request's own new roadmap; my invocation did not know it was the pull request's own.
- **Elaboration.** `lake env lean` on `Suggested.lean`, which the pull request does not change, exits 0. Its only messages are nine `declaration uses sorry` warnings, at lines 62, 111, 130, 151, 197, 215, 239, 263 and 289.
- **Scope of the change.** The folder's diff is the README alone: 122 insertions, no deletion, no old line changed. The diff outside both folders is empty. No unit's fingerprint changes. The layers at the merge base all stand with their titles.
- Filed text: none found.

Source independence: changed passages only. The one source §4a.4 cites, Serre's *Local Fields* (all 5 of its locators), is uncertified and was not read, so no passage was compared with it. The section is formula-dense and written in this roadmap's own notation and cross-references. Arrangement was not compared: no layer is added, removed or reordered.

Research link: Layer 3a carries Serre's proof of Hasse–Arf through proalgebraic unit groups (Serre 1961, Bull. SMF 89); Layer 4a's absolute filtration and `ψ_(L/K)` serve Swan conductors and p-adic Hodge theory (README Summary, Downstream consumers); §4a.4's normalized differents feed the local-different laws of LocalDifferentsThroughEmbeddingsPartII toward Tate–Shafarevich finiteness (consumer README).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test for §4a.4(v), the last-break bound, which the consumer locates in that collection's Lean library; §4a.4(i)–(iv) and (vi) rest on Serre, *Local Fields* (Springer GTM 67, 1979), the roadmap's headlines on Serre, Bull. SMF 89 (1961, read on Numdam); number theory; no cited source is the author's.

## Not verifiable

- **Serre, *Local Fields*, the source of all five locators of §4a.4.** It is settled as uncertified. I checked each clause instead through the derivation in its proof and the instances computed above.
- **The OpenAI Lean library's `last_break` (SF/Pad/Join.lean), the consumer's locator for (v).** The raw-file URLs at commit `25d68c0` and at `main` returned 404, and I did not look elsewhere. (v) is checked here through its four-line proof from (iv).

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- **Not tested.** Every locator the change adds points into Serre, *Local Fields*, which is uncertified and unread, so the wording of §4a.4 was not compared with its source.
