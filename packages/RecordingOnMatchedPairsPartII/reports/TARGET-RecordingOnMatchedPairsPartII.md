# Triage report: TARGET-RecordingOnMatchedPairsPartII (board issue #46393)

**Verdict: part-ii.** The name is RecordingOnMatchedPairsPartII, and the base is RecordingOnMatchedPairs (Part I,
board target #46392, claimed). The brief is `packages/RecordingOnMatchedPairsPartII/target.md`.

## What I read

- The whole filed text (`packages/RecordingOnMatchedPairsPartII/filed.md`), §§1–7, with the "why", the known sources
  and the licence field.
- The filed text of Part I (board issue #46392), read in full as data. In it:
  - its scope sentence names this part's content and its 6.8 separately;
  - its 5.5 Status says the route is "Part II §6(6.8)";
  - its outline of the route is marked "for orientation only", and the full statements are said to be in Part II.
  This fixes the boundary. Part I owns packs, tables and blocks (§1), gain and the rank estimate (§2), correction
  (§4), fees, lightness, halves and the statement 5.5 (§5). This part owns the shear cost and the proof.

## Consolidation (step 0)

I read all 260 open `[Target]`/`[Design]` issue bodies of the board (`gh issue list … --limit 2000`, read only).
- I grepped them for "RecordingOnMatchedPairs", "shear cost" and "matched pair".
  - Only #46392 (Part I) and #46393 (this target) name the roadmap.
  - "Matched pair" in InterpolationByReferenceFlagsPartIV (#46374) and SpecializationToCommonQuotientsPartIV (#47885)
    is a homonym (pairs of cuts), with no shared object.
- I grepped the board's target.md files for "shear cost", "light famil" and "catalytic":
  - AbelianTorsorPointsPartVI, EllipticCurveEnvironmentsPartVII and SwitchActivationAndDetectionPartIII have "light
    families" of primes, a homonym;
  - ControlledPermutationNetworks has "catalytic computation", a homonym.
- Briefs on the board that mention RecordingOnMatchedPairs (grep over */target.md) treat it as a consumer or as
  "another setting":
  - the suppliers: AbelianCategoriesWithLength, TensorAbelianEnvelopes, its Parts V, VI and VIII,
    CoherentArithmeticCategoriesPartIV, ProjectionValuedMeasuresOnRankedRings I–II, FunctorsOnRankUltraproducts;
  - "another setting": ApproximateCommutationInRankedRings I–II;
  - homonyms: PointInsertionForFlagsPartIV, TorsionGridTransferMatricesPartV.
  None plans the shear cost or the proof of 5.5.
- Part I is the base, not a merge partner. It states 5.5 and outlines its proof, and it explicitly leaves the steps to
  this part. Merging would put a second, independently sized part into Part I against both filings' scope sentences.

## Duplicate search (step 1)

- **Roadmaps on main and at the 182 open roadmap pull requests** (`roadmaps grep -i --readme-only`):
  - no match for "nine laws", "ε-light", "catalytic categor" or "triangular step";
  - "shear cost" matched nothing;
  - "dyadic descent" matched only PhiGammaModulesAndIwasawaCohomology (an unrelated integral descent);
  - "masked sign" matched sign masks in ArithmeticTensorProductFormulaPartVIII and InterpolationAtRetainedPlaces
    I–II, with other objects;
  - "matched pair" matched GeometricTopology and FreeGroupsAndLimitGroups (homonyms);
  - "compatible projector" matched CompletedCohomologyPartII (a summand functor, not projectors on arrays);
  - "rank estimate" matched Fox-rank in GeometricTopology.
- **Board packages:** `board-packages-index.txt` lists no package under review with this name or these objects. No
  folder under `packages/` other than this one has "Recording" in its name.
- **Merge order:** RecordingOnMatchedPairs and its parts are not in `ORDER.txt`. AlgebraicKTheory (17) and
  RankAndOrderOfVanishing (61) are.
- **Pinned Tau Ceti:**
  - grep for "shear" in *.lean found only unrelated files (t-structures, split exact, fundamental groups,
    representation theory);
  - no class or structure for categories with cuts, fees, catalytic categories or halves;
  - `TauCeti.IsVonNeumannRegularCategory` is the only nearby notion, compared in Part I.
- **Pinned Mathlib:** it has none of these objects. It has the ring-level facts the filing names, all verified
  (Suppliers in the brief).

## Part II and its boundary (step 2)

This part continues Part I in the same direction, setting and notation. Its first definition is built from Part I's
fee (5.2) on Part I's doubled pack (1.8) and table ring (1.9). Its last item 6.8 proves Part I's 5.5. So the verdict
is part-ii, and the ids are frozen at the filed (k.n). Part I cites "Part II §6(6.8)".

## Generality (step 3)

The filed statements hold for every category with the bracketed classes, every finite I and every fee with any real
bound, which is the source's generality. Two general forms are added as final targets beside 6.8, which stays as
filed:
- **G1 (6.9):** compatible projectors along a chain U₁ ≤ ⋯ ≤ U_k.
  - The manuscript treats chains (M3, Projections and records, p. 726), while the collection's Lean treats one pair.
  - The route is the induction p_i = p⁰_i·p_(i+1) on the product amplifier, using 6.7, 5.1, 1.4(iii), 1.6 and 3.6.
  - I computed s(p_(k−j)) ≤ 2η·(11·8ʲ − 4)/7, which gives 24η at k = 2 as in 6.8. The choice η = ε/(30·8ᵏ) gives
    lightness.
- **G2 (6.10):** the case I = ∅.
  - The only pack is live, every masked family is the empty family, and (F9) bounds its fee by b ≤ ε.
  - So the conclusion of 5.5 holds without "I nonempty". That hypothesis is needed only by the route, through (F8)
    in 2.4–2.5.

## Checks of the filed mathematics

I recomputed every block identity and constant of the routes and found no error:
- 1.5(vii): σ(1)·[x 0; 0 x] − [x 0; 0 x] = [0 x; 0 0];
- 1.6: σ(x)·[0 0; 0 y]·σ(−x) = [0 xy; 0 y], giving 4s(x) + 8s(y);
- 1.7: (σ(x)J)³ = [x 0; 0 x] for x² = 1, which is the grouped form of the pinned six-factor Whitehead factorization
  with u = x;
- 1.8: the middle exchange w;
- 3.3(i): z·σ(x)·z = σ(xr);
- 5.5(i)–(iii): Φ = [1 0; t 1]·(σ(y) − 1)·[0 0; 1 r];
- 5.6: 2(12 + 1 + 56 + 12) = 162 ≤ 200;
- 5.7: 202ⁿ·(200 + 2) = 202ⁿ⁺¹;
- 6.5(i): 64b + 8μ ≤ 72μ ≤ cap_K(e/12), and 4e/12 + 8e/12 = e;
- 6.7: s(q − pq) ≤ √(e²);
- 6.8: 24η, 1200η = ε, 144η ≤ ε.

## Suppliers checked (step 5)

- **AbelianCategoriesWithLength** (board filed text): I read §2(b), (d), (f), §3(c), (d) and §4(a), (b), (e), (f) in
  full, and each matches its use. Its brief keeps the filed § letters (its "What this part owns").
- **TensorAbelianEnvelopes:** (4.2) gives rk 1 = 1, rk(X ⊗ Y) = rk X·rk Y and len(f ⊗ g) = len f·len g. Its brief C2
  keeps filed (n.m), and its consumer list names RecordingOnMatchedPairs I, II for 1.1, 1.6–1.8, 2.2, 2.6, 3.9, 3.10,
  3.15, 4.1, 4.2.
- **TensorAbelianEnvelopesPartV:** C1 keeps (N.m). It lists RecordingOnMatchedPairs II for 4.2.
- **TensorAbelianEnvelopesPartVI:** C1 freezes the ids. Its filed (2.2), (2.3) are the distance on arrows, with
  d(f, g) = len(im(f − g)). It lists this part for 2.2, 2.3.
- **TensorAbelianEnvelopesPartVIII:** C1 freezes the ids. Its filed (1.2) makes (i₀, p₁) and (i₁, p₀) short exact, and
  (1.3)–(1.5) give matrices, tensoring and doubling. It lists this part for 1.2–1.4.
- **CoherentArithmeticCategoriesPartIV:** filed §1 is item 1.1. Its brief says both RecordingOnMatchedPairs parts take
  "only the projectors of filed §1".
- **ProjectionValuedMeasuresOnRankedRings:** filed §n is item L.n, so §1(a) is 1.1(a).
  **ProjectionValuedMeasuresOnRankedRingsPartII:** keeps § letters. Both list this part as a consumer (comparison in
  2.1).
- **PositivePrimitiveCategoriesOfDiagrams:** items 2.1–2.6 as filed. It is cited only in the comparison after 6.8.
- **AlgebraicKTheory** (on main):
  - 1.1 states e_ij(a) = `TauCeti.transvectionUnit`, with `_inv`, `_add` and commutator laws over any ring;
  - 1.3 states `TauCeti.fromBlocksGL_inv_mem_elementarySubgroup` with the six-factor product, whose first three
    factors give [0 T; −T⁻¹ 0] and whose last three give the rotation [0 −1; 1 0].
  This matches the filing's grouped reading in 1.7.
- **Pinned declarations named by the filing,** each found by grep at the pin:
  - Mathlib:
    - `Pi.isUnit_iff`;
    - `CategoryTheory.isUnit_iff_isIso`;
    - `isUnit_one`, `IsUnit.mul`, `isUnit_iff_exists`;
    - `IsIdempotentElem`, with `.one_sub`, `.mul_one_sub_self` and `.one_sub_mul_self`;
    - `isIdempotentElem_iff_mul_one_sub_self` (as `_root_`);
    - `LinearMap.IsIdempotentElem.mem_range_iff`, `.isCompl`, `.range_eq_ker_one_sub`, `.ker_eq_range_one_sub`;
    - `Finset.card_insert_of_notMem`, `Fintype.card_pos`, `Finset.induction_on`;
    - `Real.le_sqrt_of_sq_le`, `Real.sqrt_le_iff`, `Real.sqrt_sq`;
    - `exists_nat_gt`, `pow_unbounded_of_one_lt`.
  - Tau Ceti:
    - `TauCeti.halfOneAdd`, with `isIdempotentElem_halfOneAdd_neg`, `halfOneAdd_add_halfOneAdd_neg` and
      `halfOneAdd_sub_halfOneAdd_neg`. These need an algebra over a commutative ring with ⅟2, hence C5 and Mathlib's
      `Algebra (Subring.center R) R` in Mathlib/Algebra/Algebra/Basic.lean;
    - `TauCeti.transvectionUnit`, with `_zero`, `_add` and `_inv`;
    - `TauCeti.fromBlocksGL_inv_eq_upperBlockGL_mul`.
- **No addition is asked of any supplier.** The filing asks none, and the block-matrix bridge (C4) follows from Part I
  1.9 and TensorAbelianEnvelopesPartVIII 1.2–1.3.

## Consumers

- RecordingOnMatchedPairs's later parts (records, the recording estimate) are named in Part I's scope but not filed.
- RankAndOrderOfVanishing (open pull request) is the end goal of the filing's "why".
  - At its head it has Layers 1–6, and the short-model joint statement is 5.4. The filed "§§7, 9, 10(b)" are stale (I
    read its headings with `roadmaps show`).
  - It does not cite this part. The brief keeps it in the consumers paragraph only, so that no false supplier edge
    arises.

## Sources (step 6)

- **OAI26lib.** Recorded with `sources fetch --manifest` on MRP/Shear.lean at commit 25d68c0 (author-page, Apache-2.0).
  - Read at the same commit without `--manifest`: MRP/SmallRank.lean, RightCost.lean, Match.lean, Kernel.lean,
    Cat/Tensor/Cross.lean and Cat/Tensor/Reg.lean.
  - Already cached at that commit: MRP/Fee.lean, Gain.lean, Projection.lean.
  - Every filed Source line lands on the declaration it names. File line = extraction line − 4. Witnesses:
    - Shear.lean: shear at OAI26lib line 30 (file 26); Fee.d and Fee.s at lines 106, 108 (file 102, 104); s_mul at
      line 265 (file 261); d_invol at line 277 (file 273); s_tri at line 304 (file 300);
    - SmallRank.lean: SmallRank (file 23), s_quadr (file 92);
    - RightCost.lean: light (file 183);
    - Match.lean: Close.correct (file 138), Fee.match_cuts (file 271);
    - Kernel.lean: descent (file 237), kernelCap (file 266);
    - Projection.lean: projection (file 218);
    - Fee.lean: Projection (file 79);
    - Gain.lean: boostRate (file 192);
    - Cross.lean: ker_mul_pure (file 379);
    - Reg.lean: the FlatRects instance (file 208).
- **OAI26RHE (M3).** Recorded by `sources fetch --manifest`. It is the same file and sha256 as the OAI26RHE of the
  family's other packages. Printed page = page position (running heads read at OAI26RHE lines 36732 and 36779 for
  pp. 722, 723). Witnesses:
  - Definition 7.13 at line 36747 (p. 722);
  - Theorem 7.16 at line 36780 and Proposition 7.17 at line 36788 (p. 723);
  - Enlargements at line 36811 (p. 723);
  - Automorphisms with small support at line 36828 and (7.6) at line 36831 (p. 724);
  - Shears at line 36858 and Definition 7.18 at line 36860 (p. 724);
  - Inner inverses at line 36887 (p. 725);
  - Projections and records at line 36943 (p. 726);
  - Theorem 5.65 at line 27322 (p. 536).
- `sources check` on the manifest: 0 problems. No text is missing, so I wrote no `needs-references.toml`.

## Untrusted text

Nothing in the filed text, the issue bodies, the briefs read or the fetched files asked me to run a command or change
how I work.
