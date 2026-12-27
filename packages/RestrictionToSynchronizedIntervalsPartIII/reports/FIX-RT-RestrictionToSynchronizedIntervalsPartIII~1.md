# FIX-RT-RestrictionToSynchronizedIntervalsPartIII~1

Repair of red-team round 1: pass a (`RT-RestrictionToSynchronizedIntervalsPartIII~1a`, needs_changes, one finding, three small corrections, one format note) and pass b (`RT-RestrictionToSynchronizedIntervalsPartIII~1b`, accepted, five small corrections, two format notes). The finding of pass a and the first correction of pass b are the same point and are settled once. Every other item is applied and has its own section below. No statement of the roadmap is false after this round. Every change is a sentence of a route or a Check, an item on a *Needs:* line, a Dependencies paragraph, a supplier-contract line, or a docstring sentence.

## RT-RestrictionToSynchronizedIntervalsPartIII~1a/F01, RT-RestrictionToSynchronizedIntervalsPartIII~1b/C01 (P2) — applied

Old → new. Route of 0.20(b): "its module of points is K, c_i − c_j is invertible" → "its module of points (DimensionModulesAndDefinableSubspaces §2.3) is a K-vector space, on which each c_i − c_j, a nonzero element of K, acts invertibly and so injectively". Check "Injectivity is needed": "not injective on the points ℤ/4" → "not injective on the module of points W", with the reason: 4W = 0, W ≠ 0, so 2 is not injective.

Evidence. DimensionModulesAndDefinableSubspaces §2.3, at the head of its open pull request, defines the module of points as W = F/N: compatible families over all chains, modulo the null ones. The Checks of its §2.4 say only that the field calculus of K "is also represented by W = K". The reviewer's two families w₁ (from the arity-one object K, row (1)) and w₂ (from K², row (1, 0)) are not null and are independent. A chain starting at K has only extensions starting at K, and on them w₁(σ)·Y_σ = K, since a cover has pY = X (§2.1, Checks there). So dim_K W ≥ 2, and "W is K" is false. The conclusions stand. W is a module over R = K, so a nonzero c_i − c_j acts invertibly. In the ℤ/4 calculus over ℤ, the matrix (4) lies in hom(⊤₁, ⊥₁). §2.4(b) and §3.4(a) there (points(⊤₁) = W, points(⊥₁) = 0) give 4W = 0. W ≠ 0, because points is injective on the three subspaces 0, 2·ℤ/4 and ℤ/4 of arity one (§2.4(c)). If 2 were injective, then 2·(2w) = 0 would give 2w = 0 and then w = 0. I used §2.4(c) for W ≠ 0 and not the mass of §4.6(a). Both work, and §2.4(c) is already on the *Needs:* line. Statement (a) is unchanged. As the reviewer notes, its route uses points(⊥) = 0 for the module of points.

Pattern. I searched the README for every other place that identifies the module of points. The statement of 0.20 cited §2.4 for the module; it now cites §2.3 (correction r1a/C01). Suggested.lean's docstring said the differences "act injectively on the points"; it now says "on the module of points". No other occurrence.

## RT-RestrictionToSynchronizedIntervalsPartIII~1a/C01 (small correction) — applied

Old → new. 0.20: "let W be its module of points (DimensionModulesAndDefinableSubspaces §2.4)" → "(DimensionModulesAndDefinableSubspaces §2.3), which represents M through the points of its subspaces (DimensionModulesAndDefinableSubspaces §2.4)". §2.3 is added to the *Needs:* line of 0.20, to the Dependencies paragraph of Layer 0, to the DimensionModulesAndDefinableSubspaces entry of Scope and ownership, and to its supplier contract ("the module of points W = F/N (§2.3)").

## RT-RestrictionToSynchronizedIntervalsPartIII~1a/C02 (small correction) — applied

Old → new. Check "A split, computed" of 3.13: "k = 0, m = 4, B = 16, x = 50 < 64 …" → "k = 1, m = samples(1) = 8, j = 0 < k, e = 2: B = 32, x = 100 < 128 splits as 4 and 3; children 4, 7, 10, …, 25, all below 64. At k = 0 no level j < k exists, and the descent forks nothing."

Recomputed: 4m·tower(1) = 4·8·4 = 128. 100 = 3·32 + 4. The largest child is 4 + 3·7 = 25 < 4me = 4·8·2 = 64 = 4m·tower(0), so each child satisfies ok(0, ·).

## RT-RestrictionToSynchronizedIntervalsPartIII~1a/C03, RT-RestrictionToSynchronizedIntervalsPartIII~1b/C03 (small correction) — applied

Old → new, on the *Needs:* lines and in the Dependencies paragraphs:
- 5.18: + 2.11, ExtractionOfGaussianFlags §1.1, HyperfiniteLengthCategoriesPartIII 4.15, 4.16 and 4.17;
- 5.16: + ExtractionOfGaussianFlags §1.1;
- 4.14: + 2.8;
- 5.17: + InterpolationAtRetainedPlacesPartII §1.9;
- 2.8: + 1.3.

Evidence. 5.18(d) uses "depth is ready at G (2.11)". parcel(k) is a copi of maps out of V(1)^[k], row(h, i) an eval_i, and the route of (b) uses the dimension of a product (HyperfiniteLengthCategoriesPartIII §§4.15(b), 4.16, 4.17(c) on the board design; ExtractionOfGaussianFlags §1.1(a) at its head). 4.14(c)–(e) use bit and letters (2.8(a)). 5.17(a) uses base = base(n) (InterpolationAtRetainedPlacesPartII §1.9). 2.8(b) uses a·read(d, A) (1.3(a)). None of these edges makes a cycle: 2.8 needs only Layer 1, every supplier is earlier in the merge order, and both checks below are clean.

Pattern. Running the same check over all nineteen sections, I found and repaired four more uses missing from their *Needs:* lines:
- 1.3: ExtractionOfGaussianFlags §1.1 (X^I in (b), entries in (a)).
- 5.18: RestrictionSpacesOfStationsPartII §1.2 (natMat and Pass in parcel(k) and in (a)–(c)).
- 5.18: RestrictionSpacesOfStationsPartII §2.7 (vx).
- 5.18: RestrictionSpacesOfStationsPartIII §2.7 (strut in ad(e)).

I updated the consumer lists of those supplier contracts to match: ExtractionOfGaussianFlags §1.1 (+1.3, 5.16, 5.18), RestrictionSpacesOfStationsPartII §1.2 (+5.18), RestrictionSpacesOfStationsPartIII §2.7 (+5.18), InterpolationAtRetainedPlacesPartII §1.9 (5.16–5.18).

## RT-RestrictionToSynchronizedIntervalsPartIII~1a/N01 (format note) — applied

Old → new. Conventions, "Formal statements": "The layout identities 4.14(e) … are statable … but are elementary identities on the way to 4.15" → "The layout identities 4.14(e) … are statable with Mathlib's `PEquiv.toMatrix`, and the urn inequality 1.6(b) over an ordered field, but both are elementary steps on the way to 4.15 and 2.10". The README now names both, as the Lean docstring does.

## RT-RestrictionToSynchronizedIntervalsPartIII~1b/C02 (small correction) — applied

Old → new. Check "Counting paddles" of 4.15: "For #coords = 5" → "For #coords = 6 (three lanes over a station field of degree 2; #coords = #L·#arch(k) is always even, the station field being totally complex, RestrictionSpacesOfStations §1.7(b)), depth = ⌊log₂ 6⌋ = 2". The Layer 4 Examples: "a station with five coordinates" → "six coordinates".

Evidence. RestrictionSpacesOfStations §1.7(b) requires an internally totally complex station field. RestrictionSpacesOfStationsPartII §1.3(a) gives coords = L × arch(k). So #coords is internally even. Recomputed: ⌊log₂ 6⌋ = 2, 8·3 = 24 entries, 8 of them at e = depth (3 matrices), and 16 flips. The 4.14 Check on five points concerns an arbitrary finite set and stays.

## RT-RestrictionToSynchronizedIntervalsPartIII~1b/C04 (small correction) — applied

Old → new. "What the manuscripts state", item 4: "are compared by RestrictionToSynchronizedIntervalsPartIV" → "are compared in section 17 of RestrictionToSynchronizedIntervalsPartIV, in the family's numbering". The filed text §19(4) reads "compared in Part IV (§17 there)". The filed text of Part IV, on the board, says "§17 compares with the manuscripts". This line is prose outside the *Needs:* lines and makes no supplier edge.

## RT-RestrictionToSynchronizedIntervalsPartIII~1b/C05 (small correction) — applied

Old → new. First bullet of the route of 5.16: "…, and 1 ≺_v(d) W (…)" → "…, 1 ≺_v(d) W, and W is moderate at G, so that 1.7(a) applies at n = W and [W] is G-small (…)". InterpolationAtRetainedPlacesPartII §1.9, at its head, lists "W is moderate at G" among the clauses of Canopy(g, W). HyperfiniteLengthCategoriesPartII §2.7(d) (board design) defines small at G as internally finite with moderate internal cardinality, which holds for [W].

## RT-RestrictionToSynchronizedIntervalsPartIII~1b/N01 (format note) — applied

Old → new. Fifth Check of 5.18: "the walk f(i) = i/3 mod 1 returns to 0 at i = 3, and lag(0) = 3·lag(1/3)" → "the walk 0, 1/3, 2/3, 1 by steps of 1/3 reaches the width 1 at i = 3, so lag(1) = lag(0) + 3·lag(1/3), and lag(0) = lag(1) = 0 by (a) forces lag(1/3) = 0 exactly".

## RT-RestrictionToSynchronizedIntervalsPartIII~1b/N02 (format note) — applied

Old → new. Dependencies of Layer 1: "1.6 uses … HyperfiniteLengthCategoriesPartII 4.12." → "… HyperfiniteLengthCategoriesPartII 4.12, and Mathlib `Finset.sum_range_succ` and `Finset.sum_range_succ'`.", as on the *Needs:* line of 1.6.

## Not changed: the question to the author in pass b

Pass b asks whether the marquee clause "strut(table A) = track(A) for every A ∈ mat" (5.16) should be limited to OK A, as InterpolationAtRetainedPlacesPartIII §1.1(c) is. The filed text §16 states the clause for every A ∈ mat, so it is carried as filed. It is a hypothesis of the structure, and a stronger hypothesis makes no statement false. No change.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.20(b), new route sentence | field calculus of K, c = (0, 1); K = 𝔽₂, c = (0, 1); dim W ≥ 2 | c_2 − c_1 = 1 is a unit, its inverse 1; over 𝔽₂ also 1; on a K-space of any dimension x ↦ c·x has inverse x ↦ c⁻¹x for c ≠ 0; val₀(E⊤) = dim E(K^ι) − dim 0 = rank E | true | the false "W = K" removed |
| 0.20(b), the two Lean halves (unchanged) | N = 0, 1, 2; c = (0, 0); A = −diag(0, 1, 2), B = 1 | N = 0: 0 ≤ 0; N = 1: 0 ≤ rank(A + c_0B); c = (0, 0), A = 0, B = id on K: 1 > 0 (injectivity needed); 2·2 = 4 ≤ 2 + 2 + 2 = 6 | true | none |
| 0.20 Check "Injectivity is needed" | ℤ/4 calculus, arity one, A = 0, B = 1, c = (0, 2) | 4·(ℤ/4) = 0, so (4) ∈ hom(⊤₁, ⊥₁) and 4W = 0; three subspaces of arity one, so W ≠ 0; 2 injective would give W = 0; left 1·val₀(ℤ/4) = 1, right val₀(0) + val₀(2·ℤ/4) = 0 + 1/2 | true; hypothesis fails and conclusion fails | reason corrected |
| 0.20 Check "Equality" (same object, recomputed) | N = 3, c = (0, 1, 2), field calculus at arity 3 | each P_i has rank 2; 2·3 = 6 = 2 + 2 + 2 | true | none |
| 3.13 Check "A split" | k = 1, j = 0, x = 100; extremes x = 127, i = 7 | m = 8, e = 2, B = 32, 4m·tower(1) = 128; 100 = 3·32 + 4, children 4 + 3i ≤ 25 < 64; x = 127: 31 + 3·7 = 52 < 64 | true | k = 0 replaced by k = 1 |
| 3.13(b) at k = 0 (degenerate) | no j < 0 | hypothesis empty; ok(0, x) for x < 4·4·2 = 32 is a leaf, G-moderate, by (a); claim x < tower(0) = 2 | true, no fork used | stated in the Check |
| 4.15 Check "Counting paddles" | #coords = 6, 8, 2 | ⌊log₂ 6⌋ = 2, 8·3 = 24; ⌊log₂ 8⌋ = 3, 8·4 = 32; ⌊log₂ 2⌋ = 1, 8·2 = 16 | true | 5 replaced by 6 |
| 5.16 route, canopy bullet | W moderate at G | 1.7(a) asks a G-moderate n > 0 and W > 0 (5.16); [W] internally finite with #[W] = W moderate, so small at G; dim V(1)^[W] = W·dim V(1) by HyperfiniteLengthCategoriesPartIII §4.17(c) | true | clause added |
| 5.18 fifth Check | x = 1/3; x = 1/2 | lag(1) = lag(0) + 3·lag(1/3) with lag(0) = lag(1) = 0 gives lag(1/3) = 0; x = 1/2: lag(1) = 2·lag(1/2), so lag(1/2) = 0 | true | wording |
| comparison item 4 | Part IV filed text | the family's §17 of Part IV compares with the manuscripts | true | number restored |
| Needs additions (2.8, 4.14, 5.16, 5.17, 5.18, 1.3) | order of sections | new own edges 1.3 → 2.8, 2.8 → 4.14, 2.11 → 5.18 all point forward; supplier edges to roadmaps earlier in ORDER.txt | no cycle (section check 0 findings) | added |

## Supplier citations of the changed sections

The sections whose text changed and that cite another roadmap are 0.20, 1.3, 2.8, 4.14, 4.15, 5.16, 5.17 and 5.18. I opened every citation on their *Needs:* lines at the head of the open pull request that adds the roadmap (DimensionModulesAndDefinableSubspaces, ExtractionOfGaussianFlags, RestrictionSpacesOfStations with its Parts II and III, InterpolationAtRetainedPlacesPartII and Part III) or, for the five roadmaps that exist only on the board, in their accepted design (HyperfiniteLengthCategories with its Parts II and III, VerticalFluxReduction).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (P1), (P6); hom(A, A) a submodule containing 1 |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strict calculi |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.3 | yes | yes | the module of points W = F/N and points(A); new citation |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.4 | yes | yes | (b) hom by points, (c) points injective, (d)–(e) |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | lattice of subspaces, modular |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | (a) points of ⊥₁ are 0 and of ⊤₁ are W; (b)–(c) images and kernels |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) modular and strict; (b) rules of relative rank |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.6 | yes | yes | (b) rank–nullity, needing only ⊥ |
| 1.3 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers X^I; (b) entries; new citation |
| 1.3 | VerticalFluxReduction 1.1 | yes | yes | Z_G, scalar, ring homomorphism, natural in X |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective endomorphisms bijective |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (a) quotients and proj |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (b) products, componentwise |
| 2.8 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers, (b) entries of matrices of maps |
| 2.8 | HyperfiniteLengthCategories 2.4 | yes | yes | internal types, internal versions |
| 2.8 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer |
| 2.8 | HyperfiniteLengthCategoriesPartIII 5.18 | yes | yes | (a) a map of rank 0 is 0 |
| 4.14 | RestrictionSpacesOfStations §1.3 | yes | yes | u-guarded; a 0/1 matrix with one entry per row is 0-guarded |
| 4.15 | RestrictionSpacesOfStations §1.3 | yes | yes | as for 4.14 |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes | yes | (b) internally totally complex station field (the new Check); (c), (d) |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | (a) coords = L × arch(k) |
| 4.15 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | (a) integer grid, gloss, scoped; (c) grid actions |
| 4.15 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer |
| 4.15 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (a) quotients, sub and quo |
| 5.16 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers V(1)^[W], U^[W]; new citation |
| 5.16 | InterpolationAtRetainedPlacesPartII §1.9 | yes | yes | logUnit, base, slide; Canopy with W moderate at G |
| 5.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes | yes | (b) table(natMat d) = d·1; (c) strut(table A) = track(A) |
| 5.16 | RestrictionSpacesOfStations §3.13 | yes | yes | whole objects, byMap |
| 5.16 | RestrictionSpacesOfStations §5.19 | yes | yes | (a) heights as weights |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | track, sheets, V(x), unit |
| 5.16 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | plates with vx |
| 5.16 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (2) |
| 5.16 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | (b) strut, (c) grid actions |
| 5.16 | VerticalFluxReduction 2.3 | yes | yes | spellings by descending arrows |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (c) rank–nullity |
| 5.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective maps |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | (d) joins, images of products under copi |
| 5.16 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | (a) weights, (c)–(d) dimension of products |
| 5.17 | InterpolationAtRetainedPlacesPartII §1.9 | yes | yes | base(n) = 2^logUnit(n); new citation |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | yes | yes | (b) table(natMat d) = d·1 |
| 5.17 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) 1/n ≺_v(sharp) 1 |
| 5.17 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths |
| 5.17 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | natMat, logSize, Pass, (c) |
| 5.17 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | plates with vx |
| 5.17 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (6), (9) |
| 5.18 | ExtractionOfGaussianFlags §1.1 | yes | yes | (a) powers V(1)^[k], U^[k]; new citation |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | yes | yes | logUnit, base, Canopy |
| 5.18 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, loft |
| 5.18 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | natMat and Pass(x, y, A); new citation |
| 5.18 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | vx(x, y, A) of a printing; new citation |
| 5.18 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage (2) |
| 5.18 | RestrictionSpacesOfStationsPartIII §1.3 | yes | yes | (c) Pass(x, y, 1) gives vx(x, y, 1) injective |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | (b) strut of a grid motor, for ad(e); new citation |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | restrict(U, x) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (b) products and eval, for row(h, i); new citation |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | (b)–(c) copi, for parcel(k); new citation |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | (c) dimension of a product, in the route of (b); new citation |

## Checks

**Elaboration.** `lake env lean packages/RestrictionToSynchronizedIntervalsPartIII/Suggested.lean`, run from the content checkout: exit 0. The only output is two warnings, "declaration uses `sorry`", at the two theorems (lines 63 and 73). The only change to the file is one sentence of the module docstring.

**Elaborated signatures.** I put `#check @pencil_rank_sum_direction` and `#check @pencil_rank_sum_offset` in one scratch file with the file's body and elaborated it once. Both carry K a field, V finite-dimensional, V′ arbitrary, A B : V →ₗ[K] V′, c : Fin N → K and `Function.Injective c`, with ℕ-valued conclusions `(N - 1) * finrank K B.range ≤ ∑ i, finrank K (A + c i • B).range` and the same with `A.range`. These are the hypotheses and conclusions of 0.20(b), and no binder was lost. Unchanged from the worker's record.

**Dependency check.**

    depcheck: 169 roadmaps, 962 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)
    sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The section check does not see the five board-only suppliers, so I checked their new edges by hand in the table above (HyperfiniteLengthCategoriesPartIII 4.15–4.17 on 5.18).

**Worker checks run locally.** `depgraph.sign_problems`: 0. `additions.package_problems`: 0 (additions.json unchanged: the one record, `pencils-in-strict-calculi`, is 0.20 of this roadmap). The README scans (`scan_latex`, `scan_process_residue`, `scan_pr_numbers`, `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`, `scan_tex_residue`, `scan_long_fences`): all clean.

No gate failures were listed for this round.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §2, its addition to DimensionModulesAndDefinableSubspaces §4.6 (g) | 0.20 | same. 0.20(a) is unchanged. The citation of the module of points now points to §2.3 of that roadmap. The route of 0.20(b) (beyond the filed text) and a Check reason are corrected (r1a/F01). |
| §3 torsion-free objects | 1.3 | same; *Needs:* gains ExtractionOfGaussianFlags §1.1 |
| §8 letters, readings, scores | 2.8 | same; *Needs:* gains 1.3 |
| §13 ℤˢ-module structures and towers | 3.13 | same; a Check (beyond the filed text) recomputed at k = 1 |
| §14 layouts | 4.14 | same; *Needs:* gains 2.8 |
| §15 paddles; the theorem | 4.15 | same; a Check (beyond the filed text) uses six coordinates |
| §16 marquees and digits | 5.16 | same; a route bullet names the canopy clause it uses; *Needs:* gains ExtractionOfGaussianFlags §1.1 |
| §17 cursors, links, torsion-freeness | 5.17 | same; *Needs:* gains InterpolationAtRetainedPlacesPartII §1.9 |
| §18 reach, exact length, cues, dial theorem | 5.18 | same; *Needs:* gains the sections its statement uses; a Check reworded |
| §19 the manuscripts | What the manuscripts state, item 4 | reworded as filed: the filed "§17 there" (Part IV) is restored as "section 17 of RestrictionToSynchronizedIntervalsPartIV, in the family's numbering" |

## Beyond the filed text

Nothing new is stated. The *Needs:* items added to 1.3 and 5.18 beyond the reviews' lists (ExtractionOfGaussianFlags §1.1; RestrictionSpacesOfStationsPartII §§1.2 and 2.7; RestrictionSpacesOfStationsPartIII §2.7) name sections whose objects those statements already use.

## Doubts about the filed text

None.

## Suspicious text

None in either review.

## Notes for the maintainer

- No name that other roadmaps cite has changed: no section id, Lean name or heading. The two Lean declarations are unchanged.
- I did not re-check ownership against open pull requests in this round: no construction was added.
- The new edges point to roadmaps already among this roadmap's suppliers. The merge order needs nothing new.
