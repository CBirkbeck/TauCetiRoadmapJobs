# FIX-RT-RestrictionToSynchronizedIntervalsPartIII~2

This round repairs red-team round 2. Pass a (`RT-RestrictionToSynchronizedIntervalsPartIII~2a`) accepted with two small corrections. Pass b (`RT-RestrictionToSynchronizedIntervalsPartIII~2b`) accepted with two small corrections and two format notes. Neither pass raised a finding. I applied every item, and each has its own section below. The two C01s overlap in one point (2.8 on the needs line of 2.11), which is settled once, under pass a's C01.

Most changes are to *Needs:* lines, Dependencies paragraphs, route citations, Checks, supplier-contract lines and two sentences of prose. One statement changed: 0.20(b), with both Lean declarations, now assumes that A and B have finite rank rather than that V is finite-dimensional (pass b, N02). That is a strict generalisation of a statement written here, beyond the filed text.

## RT-RestrictionToSynchronizedIntervalsPartIII~2a/C01 (small correction) — applied

*Needs:* of 2.11 gains 2.8. *Needs:* of 1.1 and 1.2 gain "HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only)", and so does 1.4, whose Checks now cite §2.22(c) (2a/C02). The Dependencies of Layers 1 and 2 agree. No cycle arises.

## RT-RestrictionToSynchronizedIntervalsPartIII~2a/C02 (small correction) — applied

The Checks "Two lines" (1.1), "Three members in the plane" (1.2) and "Distinct parameters" (1.4) said "In the subspaces of K² … (the model of …§2.22(c))". They now say "In the finite analogue, computed in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c) with a finite index set". Pattern: 1.4's Check "The compatibility of (b) is needed" is qualified the same way.

## RT-RestrictionToSynchronizedIntervalsPartIII~2b/C01 (small correction) — applied

*Needs:* of 5.17 gains HyperfiniteLengthCategoriesPartIII 3.10, 3.12 and 3.13, and the Layer 5 Dependencies agree. Pattern: four more statements use binary products (§3.10(b)), namely 1.3, 1.4, 1.5 and 5.18. Each gains 3.10, and the routes of 1.3, 1.5 and 5.18 now cite §3.10(b). The 2.8 part is settled under 2a/C01.

## RT-RestrictionToSynchronizedIntervalsPartIII~2b/C02 (small correction) — applied

Summary: "Those proofs reach them through … compose its stages;" → "The proofs of the first two reach them through … compose its stages, and the finiteness proof assembles a variant of that argument from the family's lemmas;". This is the split that the filed "Why it matters for the library" makes.

## RT-RestrictionToSynchronizedIntervalsPartIII~2b/N01 (format note) — applied

Item 5: "comparing interpolation at q + 1 points with a Taylor expansion and losing …" → "(an upper bound by evaluation at q + 1 points against a lower bound from a triangular block, losing …)". I checked this against OAI26TSF pp. 468–469 (OAI26TSF lines 23394–23416): a triangular block in Taylor coordinates, and evaluation at 0, …, q.

## RT-RestrictionToSynchronizedIntervalsPartIII~2b/N02 (format note) — applied

0.20(b): "a finite-dimensional K-vector space V" → "linear maps A, B of finite rank". Lean, in both declarations: `[FiniteDimensional K V]` → finite-dimensional `LinearMap.range A` and `LinearMap.range B`. The route now passes to V/(ker A ∩ ker B). A new Check shows that finite rank is needed for ranks in ℕ. The Summary, the docstrings and the Mathlib contract follow.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.20(b), finite rank (both halves) | N = 0; N = 1; V = K[x], V′ = K², A(p) = (a_0, 0), B(p) = (0, a_1), c = (0, 1, 2); finite-dimensional V | 0 ≤ 0; 0 ≤ rank(A + c_1B); ranks of A + c_iB = (a_0, c_i a_1): 1, 2, 2; direction 2·1 = 2 ≤ 5, offset 2·1 = 2 ≤ 5; V/(ker A ∩ ker B) ≅ K², of dimension 2 = rank A + rank B; finite-dimensional V gives finite-dimensional ranges (instance), so the old statement is a case | true | hypothesis weakened from finite-dimensional V to A, B of finite rank |
| 0.20(b) reduction step | quotient by ker A ∩ ker B | every A + c_iB kills ker A ∩ ker B, so it factors through the surjection V → V̄ with the same range; (A, B) : V̄ → range A × range B is injective, so dim V̄ ≤ rank A + rank B | true | route sentence added |
| Check "Finite rank is needed" (new) | V = V′ = K[x], A = id, B(p) = a_0·1 (rank 1), N = 2, c = (0, 1) | ker(id + B) ⊆ range B (v = −Bv), of dimension ≤ 1, so A and id + B have infinite rank; finrank gives 0 + 0 on the right, 1·1 = 1 on the left; as cardinals the right side is infinite | the ℕ form fails without the hypothesis | Check added |
| Check "Distinct scalars are needed in (b)" | V = V′ = K, A = 0, B = id, c = (0, 0) and (0, 1) | 1 > 0 + 0; 1 ≤ 0 + 1; all ranks finite, within the new hypothesis | true | none |
| Check "Two lines" (1.1(b), finite analogue) | I = {1, 2}, distinct lines Y_1, Y_2 ⊂ K², X = 0 | hypothesis at s = {1}, i = 2: r + D(Y_2 ⊓ Y_1, 0) = r ≤ 1 + 1; conclusion (2 − 1)·r + D(0, 0) = r ≤ 2; r = 2 gives equalities | true | reworded |
| Check "Three members in the plane" (1.2(b)) | A = diag(0, 1), c = (0, −1, 5), char K = 0 | P_i = diag(0, 1), diag(−1, 0), diag(5, 6), ranks 1, 1, 2; (3 − 1)·2 = 4 = 1 + 1 + 2 | true | reworded |
| Check "The compatibility of (b) is needed" (1.4(b)) | I = J a point, p = q = 0, v = id on K | rank⟨0, id⟩ = 1, rank copair(0, id) = 1; 1 + 1 = 2 > 0 + 0 + 1 | true | reworded |
| Check "Distinct parameters" (1.4(c)) | t = (0, 1, 2), A = −diag(0, 1, 2), B = id on K³, char K = 0 | p_i = diag(t_i, t_i − 1, t_i − 2), one zero each, rank 2; 2·3 = 6 ≤ 6; rank A = 2, 2·2 = 4 ≤ 6; it is the case B = id of 0.20(b) | true | reworded |
| 1.3(b), route citation | X × Y with X, Y torsion-free; X = 0 | scalar(X × Y, a) = scalar(X, a) × scalar(Y, a) (naturality, VerticalFluxReduction §1.1(b)), injective when both factors are; 0 × Y ≅ Y | true | §3.10(b) cited |
| 1.5(a), route citation | A = id_K, B = id_(K²) | dim(range A × range A) = 2·rank A by §3.10(b); 2 ≤ rank(read∘B) ≤ rank B = 2 | true | §3.10(b) cited |
| 5.18(b), route citation | U = ⊥; tips x, y | dim(reach(U, x) × reach(U, y)) = dim reach(U, x) + dim reach(U, y) by §3.10(b); link bijective gives dim reach(U, x + y) ≥ the sum, lag superadditive; U = ⊥: 0 ≥ 0 + 0 | true | §3.10(b) cited |
| Summary, end-goal sentence | filed "Why it matters" | zeros and rank: the arrangement theorem and the statement composing the stages; finiteness: a variant from the family's lemmas | agrees with the filed text | reworded |
| Item 5 of the comparison | OAI26TSF pp. 468–469 | lower bound \|I_j\| − \|I_(j−1)\| ≥ L(p(x)), telescoped to q·L(p(x)); upper bound by evaluation at 0, …, q and Lagrange interpolation scaled by q! | agrees | reworded |
| *Needs:* edges added | 2.8 → 2.11; HyperfiniteLengthCategoriesPartIII 2.22 → 1.1, 1.2, 1.4; HyperfiniteLengthCategoriesPartIII 3.10 → 1.3, 1.4, 1.5, 5.17, 5.18; HyperfiniteLengthCategoriesPartIII 3.12, 3.13 → 5.17 | 2.8 needs only Layer 1; HyperfiniteLengthCategoriesPartIII precedes this roadmap in the merge order and is already a supplier | no cycle (section check: 0 findings) | added |

## Signatures

I put `#check @pencil_rank_sum_direction` and `#check @pencil_rank_sum_offset` in one scratch file and elaborated it once. Both elaborated types carry the following, which is 0.20(b) as the README now states it:
- `{K V V'}` with `[Field K]` and the two module structures;
- `(A B : V →ₗ[K] V')`;
- `[FiniteDimensional K ↥A.range] [FiniteDimensional K ↥B.range]`;
- `{N : ℕ} (c : Fin N → K)` and `Function.Injective c`;
- the conclusions `(N - 1) * Module.finrank K ↥B.range ≤ ∑ i, Module.finrank K ↥(A + c i • B).range` and the same with `A.range` on the left.

What changed: `[FiniteDimensional K V]` was replaced by the two finite-rank binders. No binder was lost.

## Supplier citations of the changed sections

The new citations were opened in the accepted design of HyperfiniteLengthCategoriesPartIII on the board (that roadmap has no text in the roadmap repository). The citations that this round did not change were verified in both passes of this round, at the heads that the section check names, and I did not reopen them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.3, 2.4, 3.1, 3.4, 4.1 and 4.6 | yes, open head | yes | unchanged; the new reduction step of 0.20(b) is plain linear algebra |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes, board design | yes | unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.22 | yes, board design (opened) | yes | (c) finite-dimensional vector spaces, subspaces with the dimension; (a) no index types; for the Checks only |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | unchanged |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8, 3.9, 3.12, 3.13, 3.14, 4.15, 4.17 | yes, board design | yes | unchanged |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.22 | yes, board design (opened) | yes | (c), for the Checks only |
| 1.3 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | unchanged |
| 1.3 | VerticalFluxReduction 1.1 | yes, board design | yes | unchanged |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design (opened) | yes | (b) the object X × Y, wire X.w × Y.w, with fst, snd and pair |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.13, 3.14, 4.15 | yes, board design | yes | unchanged |
| 1.4 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | unchanged |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | unchanged |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9, 3.12, 4.15, 4.16, 4.17 | yes, board design | yes | unchanged |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design (opened) | yes | (b) binary products, as targets and sources of rows and cols |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.22 | yes, board design (opened) | yes | (c), for the Checks only |
| 1.5 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | unchanged |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design (opened) | yes | (b) dim(U × V) = dim U + dim V |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12, 3.14, 4.15, 4.16, 4.17 | yes, board design | yes | unchanged |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.2, 2.7 | yes, board design | yes | unchanged |
| 2.11 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, board design | yes | unchanged |
| 5.17 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | unchanged |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | unchanged |
| 5.17 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | unchanged |
| 5.17 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7 and 3.8 | yes, open head | yes | unchanged |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design (opened) | yes | (b) V(x) × V(y) and V(0) × V(x) |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design (opened) | yes | (a) copair(f, g) = f∘fst + g∘snd |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design (opened) | yes | (a) injective, surjective, bijective |
| 5.18 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | unchanged |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | unchanged |
| 5.18 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7 and 3.8 | yes, open head | yes | unchanged |
| 5.18 | RestrictionSpacesOfStationsPartIII §§1.3, 2.7 and 2.10 | yes, open head | yes | unchanged |
| 5.18 | HyperfiniteLengthCategoriesPartIII 3.10 | yes, board design (opened) | yes | (b) U × V of subobjects and its dimension |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15, 4.16, 4.17 | yes, board design | yes | unchanged |

## Checks

Elaboration, run from the content checkout with `lake env lean` on `packages/RestrictionToSynchronizedIntervalsPartIII/Suggested.lean`: exit 0. The only output was the two warnings "declaration uses `sorry`", at lines 65 and 76. The scratch file with the two `#check @` lines also elaborated, with exit 0.

Dependency check:

    depcheck: 169 roadmaps, 962 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)
    sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither check printed an UPWARD, CYCLE or `moved:` line. As both reviews note, the section check does not resolve the five suppliers that exist only as designs on the board. The new edges to HyperfiniteLengthCategoriesPartIII 2.22 and 3.10 were checked by hand, in the table above.

No gate failures were listed for this round.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Why it matters for the library (end goal) | Summary | reworded: the Summary now separates the zeros and rank proofs, which go through the arrangement theorem, from the finiteness proof, which assembles a variant, as the filed text does |
| §1 meets and the insertion bound | 1.1 | same; *Needs:* gains HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only); a Check (beyond the filed text) is reworded as the finite analogue |
| §2 pencils in leakage form, with its addition | 1.2; 0.20 | same. 1.2's *Needs:* gains 2.22 (for the Checks only), and a Check is reworded. 0.20(a), the filed addition, is unchanged. 0.20(b) is beyond the filed text and now assumes that A and B have finite rank (2b/N02) |
| §3 torsion-free objects | 1.3 | same; *Needs:* gains HyperfiniteLengthCategoriesPartIII 3.10, and the route cites §3.10(b) |
| §4 ranks of pairs, blocks and pencils | 1.4 | same; *Needs:* gains HyperfiniteLengthCategoriesPartIII 3.10 and 2.22 (for the Checks only); two Checks are reworded as finite analogues |
| §5 recovery bounds | 1.5 | same; *Needs:* gains HyperfiniteLengthCategoriesPartIII 3.10, and the route cites §3.10(b) |
| §11 vanishing of readings | 2.11 | same; *Needs:* gains 2.8 |
| §17 cursors, concatenation, torsion-freeness | 5.17 | same; *Needs:* gains HyperfiniteLengthCategoriesPartIII 3.10, 3.12 and 3.13 |
| §18 reach, exact length, cues, dial theorem | 5.18 | same; *Needs:* gains HyperfiniteLengthCategoriesPartIII 3.10, and the route cites §3.10(b) |
| §19 the manuscripts | What the manuscripts state, item 5 | reworded close to the filed wording (an upper bound by evaluation at q + 1 points against a lower bound from a triangular block) |

## Beyond the filed text

- 0.20(b) now holds for linear maps of finite rank between arbitrary vector spaces. It was already beyond the filed text.
- A new Check shows that finite rank is needed in the form with natural-number ranks.
- The supplier contract of HyperfiniteLengthCategoriesPartIII now lists §2.22(c) and §3.10(b).

## Doubts about the filed text

None.

## Suspicious text

None in either review.

## Notes for the maintainer

- The names of both Lean declarations are unchanged. Their hypotheses changed from `[FiniteDimensional K V]` to finite-dimensional ranges of `A` and `B`, which is a strict generalisation. Every earlier use still elaborates, because the range instances are found from a finite-dimensional source or target.
- No section id, heading or tag changed.
- The new edges point to HyperfiniteLengthCategoriesPartIII, which is already a supplier. The merge order needs nothing new.
- No construction was added, so I did not check ownership against open pull requests this round. Tau Ceti's pencil lemma (`LinearMap.finrank_range_add_smul_le_of_infinite`) remains a different statement, as the comparison in 0.20 says.
- When the five board-only suppliers reach the roadmap repository, the section check will resolve their ids. The ids cited here (HyperfiniteLengthCategoriesPartIII 2.22 and 3.10 among them) are those of the accepted designs.
