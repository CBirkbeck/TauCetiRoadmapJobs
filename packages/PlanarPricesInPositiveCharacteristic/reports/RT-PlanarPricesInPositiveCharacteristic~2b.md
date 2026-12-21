<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40911#issuecomment-7909662700 -->
Red team round 2 pass b (claude) of 38ef51b

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources, none shared; largest share OAI26lib, 14 of 16 locator lines (OAI26 has 2, OAI26TCD shares one with OAI26lib at 6.1); contents compared with OAI26lib (a code repository with no table of contents: its module folders, which Layers 1 to 4 do not follow one to one, and Layers 5 and 6 have no counterpart there) and with the section list of OAI26: independent.

**Research link:** 3.3 and 4.3 are the planar-price statement in prime characteristic that the OpenAI formal library (2026) states as its class `Existence` and uses for rank tests over function fields; (P′)_p is Theorem 2.20 of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026). Rests on README 4.3 and 6.1 and on both texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI mathematics collection, whose library (commit 25d68c0) and two preprints, unrefereed as verified from the files, carry the headlines. Field: mathematics (asymptotic spectra of tensors). Authors: OpenAI, not the pull request's author. Lowest rung: pinned Tau Ceti carriers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections, none blocking. Round 1 raised no finding; each of its small corrections and format notes is repaired at this head (table below), and no repair introduced an error. The full pass was run again: every line of `packages/PlanarPricesInPositiveCharacteristic/README.md`, of `Suggested.lean` and of the supplier addition was read; every supplier section cited on a needs line was opened at its current version; the library modules behind Layers 1 to 4 and the manuscript locators were opened in the texts. No statement was found false, vacuous or unowned.

Source independence: 9 passages compared with 3 sources, none shared; largest share OAI26lib, 14 of 16 locator lines (OAI26 has 2, OAI26TCD shares one with OAI26lib at 6.1); contents compared with OAI26lib (a code repository with no table of contents: its module folders, which Layers 1 to 4 do not follow one to one, and Layers 5 and 6 have no counterpart there) and with the section list of OAI26: independent.

Research link: 3.3 and 4.3 are the planar-price statement in prime characteristic that the OpenAI formal library (2026) states as its class `Existence` and uses for rank tests over function fields; (P′)_p is Theorem 2.20 of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026). Rests on README 4.3 and 6.1 and on both texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI mathematics collection, whose library (commit 25d68c0) and two preprints, unrefereed as verified from the files, carry the headlines. Field: mathematics (asymptotic spectra of tensors). Authors: OpenAI, not the pull request's author. Lowest rung: pinned Tau Ceti carriers.

## Round 1: each earlier remark at this head

Round 1 had no finding (P1 or P2). Its small corrections (C) and format notes (N), from pass a and pass b:

| earlier remark | state | witness at this head |
|---|---|---|
| a/C01, b/C02: the Lean statement of (P′)_p is a case of 6.4(d) | repaired | `exists_spectralPoint_scale_mul_logb_eq_dist` is gone from `Suggested.lean` (six theorems remain); 6.3 now reads "(P′)_p is `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` (6.4(d)) at 𝔽̄_p, with a = V₁(S), which is positive as V₁(S) ≥ diam S > 0", and the module docstring says the same. True: at x ≠ y the equation of 6.4(d) has a positive right side and log₂ F ≥ 0. |
| a/C02, b/C01: 6.4 uses 6.3 | repaired | needs line of 6.4: "4.3, 5.2, 5.4, 6.2, 6.3; …"; 6.3 needs 4.3 and 6.1 only, so no cycle (section check below: 0 findings). |
| a/C03: 5.1 and 5.2 appear in OAI26 without locator | repaired | 5.1: "OAI26, Proposition 3.3 (p. 14), with one endpoint choice for all the legs, and Corollary 3.4 (p. 15)"; 5.2: "OAI26, Theorem 5.3 (p. 25)". Opened: Proposition 3.3 at OAI26 line 608 (running head 14), Corollary 3.4 at line 678 (15), Theorem 5.3 at line 1139 (25), with the mean width normalised so that a segment has its length (line 1124). |
| a/N01, b/C03: sections with no locator | repaired | Conventions, "Sources and route detail": "The sections with no locator, 1.3, 1.4, 5.3, 5.4, 6.2, 6.3 and 6.4, cite no source for their statements". Recounted: the 16 other sections each have a "Locator:" sentence. |
| a/N02: "its 9.2(b)", "its 2.3(b)" | repaired | Conventions, "Two routes", and the second route of 6.3 now write "ArithmeticTensorPricesPartII §9.2(b)" and "ArithmeticTensorPricesPartII §2.3(b)". |
| a/N03, b/N01: Checks and second routes cite sections not on the needs line | repaired (applied differently) | Conventions: "a section cited only in a Check, or only in a second route (3.3, 6.3), is named where it is used and not on the Needs line". The rule is stated and followed. |
| a/N04: the addition's needs line | repaired in its first part; second part settled | `additions/price-systems-are-local-prices.md`: "*Needs:* 8.1–8.4, 9.3; …". The needs lines of 1.4 and 5.1 still name Layer 9 and the section by its subject, because 9.4 is on main only once the unit is applied; routes, Dependencies and the supplier contract cite §9.4. Not raised again. |
| b/C04: the Check "The count at one step" of 3.2 | repaired | "At K = 1 (N = 4, J = 17), w = 1000 and D = 3: k = ⌊1000/17⌋ = 58, and ⌊58/6⌋ + ⌊1000/6⌋ = 9 + 166 = 175 ≤ 333". Recomputed: 58, 9, 166, 333. |
| b/C05: RankTestsAndBlockApproximation as consumer | repaired | the sentence now closes the bullet "Roadmaps that could cite this one" and says that roadmap keeps the planar hypothesis. |
| b/N02: two library paths | repaired | 4.2 and 4.3 give the paths from `lean/OAI/`. |
| b/N03: the library's area is twice the signed area | repaired | Check "Areas at one vertex" of 2.2 ends with that sentence; the library's docstring of `area` (D/Disk.lean) says twice the signed area, and its recursion gives 2 and 0 on the two pairings. |
| b/N04: docstring of `exists_priceSystem_sharedBitPrice_eq` | repaired | "README 6.4(c), for one price system: …"; statement unchanged. |

No repair introduced an error: the only change of a Lean statement is a deletion, and the header keeps the four modules the remaining declarations use.

## C01 — The route of 1.2 takes two facts from SpectralPointsOfPlacedTensors §§1.2 and 1.4, and cites §1.3 for one and nothing for the other

A reader who opens SpectralPointsOfPlacedTensors §1.3 for "restriction of placed tensors is restriction of their grouped tensors" (route of 1.2(b), line 58) does not find it: §1.3 defines grouped tensors and gives U ≤ T ⇒ U_x ≤ T_x for tensors on one leg type. Restriction of placed tensors with legs in a common party type, compatible with grouping, is §1.4 (its opening sentence and (a)), and ArithmeticTensorPricesPartII §8.4 defines the restriction of objects "as in SpectralPointsOfPlacedTensors §§1.2 and 1.4". Likewise the triangle inequality in the route of 1.2(a) uses E_ac(2) ≤ E_ab(2) ⊗ E_bc(2), which is §1.2 there (SpectralPointsOfPlacedTensors §4.3 cites it so) and carries no citation here. Both facts are true and both sections exist; only the pointer is off. Cite §1.4 for the first and §1.2 for the second, and write the needs line of 1.2 as "ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§1.2–1.4, 4.1 and 5.1" (the Layer 1 Dependencies sentence with it). This adds no cycle: both are sections of a supplier.

## C02 — 6.2 calls clauses (b)–(e) the counterparts of ArithmeticTensorPricesPartII §9.3(a)–(c), but (c) has none there

The sentence after the clauses of 6.2 (line 540) leads a reader to look in §9.3 for Euclidean spectral points on every finite planar set in characteristic 0. §9.3 has three clauses: (a) a non-tree spectral point on four parties over ℚ, (b) a price system on ℝ² with Euclidean wires and shared-bit price V₁, with the spectral point of the unit square, (c) no cheap resolutions. So 6.2(b), (d) and (e) have counterparts there and 6.2(c) does not; in characteristic 0 it is 6.4(d), obtained here through 5.4. Write "Clauses (b), (d) and (e)".

## Dependency and section checks

Direction of supply:

```
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. Needs of the sections:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations

Every citation of another roadmap on a needs line, opened at main (ArithmeticTensorPrices, AsymptoticSpectra) or at the open head (ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors). "PartII" abbreviates ArithmeticTensorPricesPartII, "SPPT" SpectralPointsOfPlacedTensors, "ATP" ArithmeticTensorPrices, in this table only.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | short elements (all, outside number fields), dual tests, asymptotic spans |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | laws (a): sum law with #J = 2, colocation, label and wire values |
| 1.2 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | yes | yes, see C01 | grouped tensors; prices with a sum constant; price systems, conditions (i), (ii), value 0 at zero tensors |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | definition of "asymptotically below" over all maps to finite nonempty sets |
| 1.3 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4, 5.1 | yes | yes | 4.4: sum bound max + δ(S)·log₂ m, cancellation allowed, for δ(S) > 0; the route treats δ = 0 apart |
| 1.4 | ArithmeticTensorPrices §8.4 | yes | yes | width functions, local prices |
| 1.4 | ArithmeticTensorPrices Layer 9, section on price systems as local prices | the unit of this package (9.4) | yes | 9.3 is the layer's last unit on main and 9.4 is free there and at both open revisions |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | scales, derivability, hosts, soups, nearness, patches, disks, kits, compression; inputs (a), (c), (d), (e) |
| 2.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | scales, derivability, hosts, soups, nearness, patches, disks, kits, compression; inputs (a), (c), (d), (e) |
| 2.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | scales, derivability, hosts, soups, nearness, patches, disks, kits, compression; inputs (a), (c), (d), (e) |
| 2.5 | ArithmeticTensorPricesPartII §8.1 | yes | yes | scales, derivability, hosts, soups, nearness, patches, disks, kits, compression; inputs (a), (c), (d), (e) |
| 2.3 | ArithmeticTensorPrices §5.1 | yes | yes | square terms as contractions of four tables |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | patches, rules small at a width, partition functions |
| 3.1 | ArithmeticTensorPrices §5.1 | yes | yes | as above |
| 3.1 | SpectralPointsOfPlacedTensors §§9.1, 9.2 | yes | yes | X_w, Y₁, Y₂, the resolution with 2^w terms and entries 0, ±1; cheap resolutions |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | the patch rule with its windows; M = 1 fits L, H > 2 |
| 3.2 | SpectralPointsOfPlacedTensors §9.1 | yes | yes | the crossing as the product of the wires 1–3 and 2–4 |
| 4.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (b) separation, for a finite nonempty set of sites and finite live sets |
| 4.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1, 9.2 | yes | yes | normalisation; diam ≤ δ; the criterion with its relabelling |
| 4.2 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | 6.2(a) asks for a class on nonempty finite sets with four properties; 8.4(a), (c) give them |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (c) change of field along an embedding, values kept |
| 5.1 | ArithmeticTensorPrices Layer 9 (9.4) | the unit of this package | yes | as for 1.4 |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | yes | yes | hypothesis on W({x_i, z_i}) for legs of dimension ≥ 2, T nonzero |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1, 8.3 | yes | yes | 8.3 states the consequence for price systems whose shared-bit price is jointly convex, on a convex C |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (c) compactness for a bound D; (a) colocation |
| 5.4 | ArithmeticTensorPrices §8.5 | yes | yes | geometric price: local at V₁ for the trivial absolute value, homogeneous |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3 | yes | yes | 9.3(b)–(c) |
| 6.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (c) |
| 6.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2 | yes | yes | finite models; the criterion |
| 6.1 | AsymptoticSpectra §3.1 | yes | yes | restriction on `CoordTensor`, the carrier of spectral points |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3 | yes | yes | 9.2(b) wire values; 9.3(b)–(d) |
| 6.2 | SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | yes | yes | V₁ ≥ diam through monotonicity and the segment value |
| 6.4 | ArithmeticTensorPricesPartII §§8.4, 9.3 | yes | yes | 8.4(d) and 9.3 in characteristic 0 |
| 6.4 | ArithmeticTensorPrices §9.3 | yes | yes | as above |
| 6.4 | SpectralPointsOfPlacedTensors §9.2 | yes | yes | as above |
| addition 9.4 | ArithmeticTensorPrices §§8.1–8.4 and 9.3 (its own roadmap) | yes | yes | soft maxima, block families, flexible and local prices, 9.3(b) |
| addition 9.4 | SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1 | yes | yes | 1.4(c) for the converse restriction; 4.2 for additivity under ⊕ |

Second routes (3.3, 6.3) cite PartII §§2.3(b), 9.2(b) and ATP §9.3: all three exist and state what is used (2.3(b): a surjection of O_K onto a field; 9.2(b): one geometric price over a number field with the product formula at the identity).

The supplier addition, reviewed as part of the work: it belongs to ATP Layer 9 (it is the converse of 9.3(b)); it is in the supplier's generality (any field, any pseudometric space); nothing on main, at the open heads or at the pins states it (searched by object); it has a title, a statement, a needs line and a route from the cited sections; it carries no source line, no record line and no gap. Its three Checks were recomputed (table below).

## Declarations of Suggested.lean

24 declarations. The 18 definitions and structures were compared, token for token after whitespace, with the same names in the files of SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and ArithmeticTensorPricesPartII: 14 are identical to a supplier's body; `IsNonzero`, `label`, `crossingTensor` and `squareTensor` differ only in their binders (`label` over a type with 0 and 1; the two tensors over a commutative ring in place of ℂ), as the README says; `HasExactResolutionMod` is this roadmap's own. The fully qualified names are this roadmap's (its namespace), so none coincides with a supplier's. I ran no Lean in this pass; the types below are read from the signatures as written, with the section variables each declaration's type mentions.

| declaration | section and context | README | values on each side | result |
|---|---|---|---|---|
| `IsNonzero`, `label`, `pad`, `moveSites`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice` | Carriers; `{K} [Field K] {X} [DecidableEq X]` | Conventions, "Formal statements" | `pad` and `moveSites` do not mention `[Field K]` in their types and need none; `softMax` at w = 1, (0, 0): 1·log₂ 2 = 1; at w = 0: sup; at (⊥, ⊥): ⊥ | as the suppliers |
| `IsPrice` | Prices; `[Fintype J] [DecidableEq J]` | SPPT §4.1 | three laws on nonzero tensors, sum constant over all formats | as the supplier |
| `PriceSystem`, `PriceSystem.sharedBitPrice` | PriceSystems; `[PseudoMetricSpace X] [DecidableEq X]` explicit on the structure | SPPT §5.1 | δ(∅) = δ({a}) = 0 by the zero function on at most one point | as the supplier |
| `firstIntrinsicVolume` | explicit binders | SPPT §8.1 | S = ∅ or {0}: span of dimension 0, `intrinsicVolume 1` is 0 there by its definition (j > dimension); {a}, a ≠ 0: constant coefficient of 2r, 0; two points spanning a plane: 2ℓ/κ₁ = ℓ | agrees with README |
| `IsGeometricPrice` | `[DecidableEq K]` explicit | ATP §8.5 | trivial absolute value needs decidable equality; homogeneity through `moveSites` of the dilation | as PartII |
| `crossingTensor`, `squareTensor` | Crossing; `(R) [CommRing R]` | 3.1, SPPT §9.1 | dimensions 2^w at each party; 2^(u+v) | agrees |
| `HasExactResolutionMod` | none | 3.1 | m = 1: every congruence holds; D = 1: 2^w terms with entries 0, ±1 suffice for every m; count `2 ^ (w / D)` is the floor | agrees |
| `HasCheapResolutions` | `(K) [Field K]` | SPPT §9.2 | real exponent w/D | as the supplier |
| `not_hasExactResolutionMod` | `{m} (hm : 2 ≤ m)` | 3.3 | negation: some D, infinitely many w; D = 1 never fails, so D ≥ 2 | agrees; headline |
| `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` | `{K} [Field K] {E}` inner product space, `[DecidableEq E]`; `hC`, `hS` explicit | 5.2 | unit square 2; triangle 3/2; segment: its length | agrees; headline |
| `exists_isGeometricPrice` | `(K) [Field K] [DecidableEq K]` | 6.4(b) | — | agrees; headline |
| `exists_priceSystem_sharedBitPrice_eq` | `(K) [Field K]` | 6.4(c), one system | S = ∅, a point: 0 = 0; unit square 2 = 2 | agrees; headline |
| `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` | `(K)`, `(hS : 2 ≤ S.card)` | 6.4(d) | two points: ℓ·log₂ 2 = ℓ; square: 2·log₂ √2 = 1, 2·log₂ 2^(√2/2) = √2 | agrees; headline |
| `not_hasCheapResolutions` | `(K) [Field K]` | 6.4(f) | — | agrees; headline |

Headline theorems of the README and their place: no exact resolution modulo m (stated); planar dual-test prices 4.3 and 6.4(a) (not statable: named in the module docstring, which gives the missing carrier, the grouping of legs); the shared-bit price on convex sets (stated); minimal dual-test prices are geometric, 5.4 (not statable, named); the every-field statements 6.4(b), (c), (d), (f) (stated); the equivalence of the five forms 6.1 (not statable as it involves (P_L)_p, named). No declaration is padding by the one-tactic probe: each theorem needs the roadmap's layers, and no definition is stated beyond what the theorems use.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 span criterion | ℚ, c = 1, t = (1, 0), Q = {(1, 5)}; 𝔽₃; b < 0 | integral f with entries of size ≤ 2 and f₁ + 5f₂ = 0 is 0; over 𝔽₃, f = (1, 1): 6 ≡ 0 and f·t = 1; Q = ∅ gives t = 0 | Check true; hypothesis needed | none |
| 1.2(a), (b) | two sites at distance ℓ; constant pull-back; c = 0 multiple | E_ab(2) = e₀⊗e₀ + e₁⊗e₁: ℓ ≤ max(0, 0) + ℓ; pull-back along a constant map is 0; the zero function satisfies every law | true | C01 (citation) |
| 1.3 transaction law | X with ≤ 1 point; δ(S₀) = 0; zero words; scalar multiples | p = 0; price vanishes on nonzero tensors; zero words dropped; cT ≈ T | true; n·p(x) ≤ n·max + δ·εn | none |
| 1.3 Check, flattening rank across {1, 2} | four sites | pairing sums 0, 2, 2 | tree-like | none |
| 1.4, addition 9.4 | two points at distance g; distance 0; the label on three sites; empty family | soft_g(0, 0) = g; with 0 at zero tensors: g·log₂ 3 ≈ 1.585g ≠ g; max(0, 0) = 0; soft_g(0, 0) = g = δ(S); both sides −∞ | Checks true; −∞ at zero needed | none |
| 2.1 nearness | 7, 1 mod 3; 7, 2 mod 3; ε < 0 | 7 − 1 − 6 = 0; 5 − 3z ∈ {…, −1, 2, 5, …}; no z | true | none |
| 2.2 one vertex | pairings 01/23 and 02/13 | areas 0 and x₁y₂ − x₂y₁ (1 on the unit square); one form leaves t(αy₂ − βx₂) ≠ 0 | limited by 0; by 2, not by 1 | none |
| 2.2(e), (g) constants | a = 0, a = 1; mesoscopic | 1; 9·1025^32768; 2·10^900·T + 1 ≤ 10^902·T, 10^902·T + 2 ≤ 10^905·T, (11·4096·10^905 + 10^902)·T + 3 ≤ 10^950·T | true | none |
| 2.2(f) grades | k_n = B(10^24·32^n) | k_n^32 = k_(n+1) | meets k_n^32 ≤ k_(n+1) | none |
| 2.3(b), (e) energy | N = 5, sites 0 < 1 < 2 < 3, widths (1, 1), k = 3 | potentials 6, 6, 4, 4, 4, 6; differences 4 and 2; 36 → 18; in general the drop is u·δ₁ + v·δ₂ + (k − u − v)·(p_ac + p_bd) ≥ k | true | none |
| 2.5 | m = 1; m = 2, z = 1 | abs(1 − 1) = 0 ≤ 1/2; abs(1 − 2) = 1 > 1/2 | m ≥ 2 needed, and used | none |
| 3.1(a)–(c) | m = 1; m = 6; w = 7, D = 2; 𝔽₃ entry −1 | empty family; mod 2 and mod 3; 8 against 2^(7/4) ≈ 3.36; lift 2 ≤ 2^w | true; 2^(w/2D) ≤ 2^⌊w/D⌋ for w ≥ 2D | none |
| 3.2 | K = 1, w = 1000, D = 3; w = 17 | k = 58, 9 + 166 = 175 ≤ 333; depth 64·17·256 + 1 = 278529 > 139264 = 32·256·17 | true; agrees with the library's `depth_lemma` and `straighten` | none |
| 3.3 | D = 1 | holds for every m | failure is at some D ≥ 2 | none |
| 4.1 | unit square; cut pseudometric | 2√2 > 2 = 2; 0, 2, 2 | (a), (b) consistent with the Checks | none |
| 4.2 | o = 0, S = {o, (1, 0)}, x = (2, 0), y = (0, 3) | r(x) = (1, 0), r(y) = o; 1 ≤ 2 + √13 + 3 ≈ 8.606; in general ‖r(x) − x‖ ≤ ‖x − o‖ | D bounds the pulled-back wires | none |
| 4.3 | 𝔽₂(t) | change of field from 𝔽₂ | covered | none |
| 5.1 | wire, ends (0,0),(2,0) and (0,0),(0,2), t = 1/2; t = 0; T = 0 | √2 ≤ 2; both sides H(T; x); 0 ≤ 0 | true | none |
| 5.2 | square, triangle, tetrahedron; star tree on a triangle and its centre | 2; 3/2; 6·1.91063/(2π) ≈ 1.8245; 1 + 1/√3 ≈ 1.577 ≠ 3/2 | Checks true | none |
| 5.3 | a = 1/2 on the label at (0,0), (1,0), (0,1); a = 1 | 1.707 → 0.854; D₁ = id; c(i) at fraction 1 − a | true | none |
| 5.4 | S = ∅; unit square | both widths 0; 2·log₂ q | true | none |
| 6.1 | two points; unit square with a = 2; three non-collinear points | F = 2, a = ℓ; √2 and 2^(√2/2) ≈ 1.633 ≤ 2; values a, a, 0 | Checks true; each implication read | none |
| 6.2 | corners 1, 2, 3 of the square | (1 + 1 + √2)/2 ≈ 1.707 ∈ [√2, 2]; √2 > 1 = 1 | true | C02 (wording) |
| 6.4 | 𝔽₂ and ℚ; S = ∅, a point | both routes; 0 = 0 | true | none |

## Verified sound

- Declarations read: 24 of 24, with their sections and binders. Targets read: 23 sections of the README (22 bold targets and the definitions of 2.1), with every route, Check and Dependencies paragraph, and the supplier addition.
- Locators verified: 14 library locator lines against the library at commit 25d68c0. Opened in full: FF/Exact.lean (`Resolution`, `Expanded`, `digits`, `of_thin`, `of_spot`, `depth_lemma`, `straighten`, `impossible`), FF/NoPatch.lean (`no_patch`), FF/NonTree.lean (`span`, `buy`, `non_tree`), FF/Existence.lean (`log`, `laws`, the instance), FF/Spec.lean (`Existence`), D/Flavor.lean, D/DiskSpec.lean, D/SeparatorSpec.lean, D/Disk.lean. 2.2(a)–(e) and the definitions of flows, open lifts, limited and sparse maps, panels and cuts agree clause by clause with these files, including the exponents 10 and 1000 and the constant 200. 3 manuscript locators verified: OAI26 Proposition 3.3, Corollary 3.4, Theorem 5.3, Theorems 1.1 and 1.2 and the definition of a spectral space, each on the printed page the README gives; OAI26TCD Definition 2.18 and Theorem 2.20.
- Checks tested: the README has 53 Check bullets and the addition 3, all read; those that carry a number, an instance or a sign were recomputed (the rows of the table above), and the remarks on hypotheses were read against their sections; none is false, vacuous or a restatement.
- Sibling citations checked: 33 rows above, all found and all stating what is used.
- Pinned declarations opened: `Submodule.exists_dual_map_eq_bot_of_notMem`, `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `zorn_ge₀` (generated as the order dual of `zorn_le₀` in `Mathlib/Order/Zorn.lean`), `ZMod.castHom`, `TauCeti.intrinsicVolume`.
- Ownership: searched, by object, the roadmaps on main, the open roadmap pull requests and the board's packages for exact resolutions modulo an integer, the residue reading and the patch rule at m, price systems as local prices, the shared-bit price of price systems, and dual-test prices. The first three occur nowhere else; dual-test prices are owned by ArithmeticTensorPricesPartII §8.4 and cited; SpectralPointsOfPlacedTensors §8.3 states the shared-bit formula under joint convexity as a hypothesis, which 5.1 supplies, so 5.2 is not a second copy.
- Policy: no `lemma`, no `set_option`, no pull-request number or process narrative in the README, the Lean file or the addition; the pull request changes only this package's folder.

## Not verifiable

- The library steps that 2.2, 2.3 and 2.4 outline (`assemblyStep` and `stepFlavor` theorems) were read as statements, not checked as proofs: nothing was built, and the library is unrefereed. The README says so.
- D/Map.lean, D/Near.lean, D/Soup.lean, D/GrammarKnit.lean, D/GrammarSpec.lean, D/PatchSpec.lean, D/MesoSpec.lean, D/SeparatorGraded.lean and the Patch modules of 2.3 were not reopened in this pass; pass b of round 1 compared them. This pass rechecked 2.3 only through its arithmetic and through its use in FF/Exact.lean.
- The explicit constant K = 1025^(32768a)·(8a + 1) of 2.2(e) was checked against the route's parameters (Q = 2a, b = 8a) and not against D/SeparatorConstruction.lean.
- Elaboration: I ran no Lean, so the elaborated types were not recomputed in this pass; the binders were read from the file.
- The printed page of OAI26TCD (p. 15) is its position in the file, as the manifest records; its text carries no running head I could read.

## Source issues

- none

## For the human reviewers

- **Licence.** `HasExactResolutionMod` has the quantifier shape of the library's `Resolution` (openai/math, `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/Exact.lean`), on other carriers and under another name; the manifest records the library as Apache-2.0.
- **Licence.** The three sources are files of the repository openai/math, recorded in `sources.toml` with the class "author-page"; whether a code host counts as the authors' page is the operator's classification.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "38ef51b3a0918c1d5a0489ec4649199a64ed9966", "job": "RT-PlanarPricesInPositiveCharacteristic~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
