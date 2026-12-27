# Triage report: TARGET-FunctorsOnRankUltraproductsPartIV (board issue #47031)

Verdict: `part-ii` on FunctorsOnRankUltraproducts, name FunctorsOnRankUltraproductsPartIV (the filed name). Brief:
`packages/FunctorsOnRankUltraproductsPartIV/target.md`.

## Inputs read

- The whole filed text, `packages/FunctorsOnRankUltraproductsPartIV/filed.md` (§§1–6, Why, Known sources, licence).
- The sibling briefs and reports on the board's main: FunctorsOnRankUltraproducts (Part I), its Part II and Part III.
  Their conventions are reused: ids frozen at filed numbers, bare citations of board-only suppliers, the closing section
  outside the layers, G1 every presentation, G-"almost all i". Part III's report served as the model.
- The filed texts and briefs of the suppliers on the board: AbelianCategoriesWithLength, its Parts II and IV;
  TensorAbelianEnvelopes, its Parts II, III and VI; FunctorsOnRankUltraproducts Parts II and III.
- Open roadmap pull requests read at their heads with `roadmaps show`: LengthSpacesAndPointedLimitsDictionary (#6314),
  MetricUltraproductsOfNormedRings (#7675), RankAndOrderOfVanishing (#7620). Main: SaturationAndQuantifierElimination,
  SpectralSequencesAndConvergence (§1.1).
- Issue bodies, saved to scratch and read as data: #47188 (Part V), #47443 (LocalEvaluationStates), #46392
  (RecordingOnMatchedPairs Part I).
- The merge order, the open-pull-request list and the board-packages index of the job.
- The library files and M3 through the sources service (Sources below).

## Consolidation (step 0)

Every open target and design in the board list was compared by object. The ones that touch rank ultraproducts,
links, subquotient presentations, local lengths or ultrapowers:

| board job | relation | reason |
|---|---|---|
| DESIGN-FunctorsOnRankUltraproducts (#47924) | base | its brief (line 120) assigns "constant and diagonal functors, subquotients along links, functors back from an ultrapower" to Part IV |
| DESIGN-FunctorsOnRankUltraproductsPartII (#47956) | supplier | its Consumers line names this part for 1.3, 1.3(i), 2.3, 2.5 |
| DESIGN-FunctorsOnRankUltraproductsPartIII (#48028) | supplier | its Consumers line names this part item by item; its G3 (item 1.7) is written for this part's constant functors |
| TARGET-FunctorsOnRankUltraproductsPartV (#47188) | later part, consumer | cites §2(2.1) once, in its closing comparison; owns the composite ultrafilter and the comparison functor Φ of iterated rank ultraproducts |
| TARGET-LocalEvaluationStates (#47443) | consumer | its Needs lines cite §5(5.1)(ii) (item (3.1) there) and §5(5.1)(iv) (item (5.4) there) |
| DESIGN-TensorAbelianEnvelopesPartIII (#47197) | supplier | presentations under one map (its 3.2); its Consumers line names this part (§§1–3, 2.5, 2.6, 2.8–2.13, 2.17, 3.2, 3.4, 3.6, 4.4) |
| DESIGN-TensorAbelianEnvelopesPartVI (#47224) | supplier | its scope says "Not in this part: … the local length on sums and cells (FunctorsOnRankUltraproductsPartIV §5)"; Consumers: 1.0, 1.1, 1.4–1.6 |
| DESIGN-AbelianCategoriesWithLength, PartII, PartIV (#46901, #46900, #47006); DESIGN-TensorAbelianEnvelopes, PartII (#47178, #47189) | suppliers | categories with cuts, maps, links of one map, local lengths, the rank ultraproduct; tensor products and composites |
| DESIGN-NonstandardExtensionsAndTransferPartII (#47069), DESIGN-RecordingOnMatchedPairs (#47970), DESIGN-ProjectionValuedMeasuresOnRankedRingsPartII (#47868), the HyperfiniteLengthCategories designs | neighbours | mention ultrapowers (git grep on the board); none has a diagonal into a rank ultrapower, squares of links, presentations along links or functors back |

No other open target or design names categories with cuts. Part V is not a merge: it owns the composite ultrafilter,
the comparison functor and links through two levels. The filing defers "the equivalence for the composite
ultrafilter" to it (§6(a)), and Part V cites this part only for the square's data. RecordingOnMatchedPairs Part I
(#46392) came up in the issue search, but its "Part IV" citations are AbelianCategoriesWithLength Part IV's, not this
part's.

## Searches (duplication and ownership)

- **Open roadmap pull requests and main** (`roadmaps grep -i --fixed --limit 40`, one phrase per call, outputs in
  scratch). Seventeen phrases: "rank ultrapower", "diagonal functor", "diagonal embedding into", "ultrapower of a
  category", "ultrapower of categories", "constant embedding", "functor back", "map back from", "maps back from the
  ultrapower", "subquotient presentation", "local length", "change of index", "reindexing along", "categories with
  cuts", "rank ultraproduct", "countably incomplete ultrafilter", "existentially closed". Hits:
  - "rank ultrapower", "ultrapower of a category/of categories", "map back from", "categories with cuts", "change of
    index": no match.
  - "diagonal functor": AnnularKhovanovHomology, TensorMoritaAndCentres, AdicCoefficientsAndComparisons, KanQuillen
    (diagonals of products or of bisimplicial sets; other objects).
  - "constant embedding": AdicEtaleGeometry, AdicSpacesPartIV (pro-étale sites), CategoricalOperatorAlgebras
    (M → M^ω for von Neumann algebras), PadicPeriodRings, FiniteFlatGroups…PartII (other objects).
  - "functor back": InverseGaloisAndArithmeticFundamentalGroups, PerfectoidSpacesPartII (other notions).
  - "subquotient presentation": SpectralSequencesAndConvergence §1.1 (main: pairs of subobjects in an abelian
    category), VerticalFluxReductionPartIII, RestrictionToSynchronizedIntervalsPartV (other objects).
  - "local length": commutative-algebra lengths at points (AlgebraicCurves, EffectiveBoundsPartII and others).
  - "rank ultraproduct": only EtaleDualityAndPerverseSheavesPartII ("higher-rank ultraproduct components", valuation
    rings), as Part III found.
  - "countably incomplete ultrafilter": LengthSpacesAndPointedLimitsDictionary, ContinuousRankLatticesAndFiltrationsPartII,
    MetricUltraproductsOfNormedRings, NonstandardExtensionsAndTransfer, ValuationsOfOrderedFields,
    ResolutionInPositiveCharacteristic II, VI (the notion only).
  - "reindexing along": fibrations, sheaves and index types (other notions).
  - "existentially closed": LogicAndDefinabilityInNumberTheory, PaleyGraphsAndCharacterSums (model theory of fields).
- **Board** (`git grep` on origin/main, `packages/*/target.md` and `README.md`):
  - "rank ultrapower": none.
  - "diagonal functor": the family's briefs and EtaleHomotopyTypes.
  - "functors? back": the family's and AbelianCategoriesWithLengthPartIV's briefs, as references to this part.
  - "squares over", "change of index": the family's briefs.
  - "Theorem 8.21": NonstandardExtensionsAndTransfer (Goldbring's notes, another source).
  - "ultrapower": the packages listed under Consolidation; MetricUltraproductsOfNormedRings §2.4 has the diagonal of
    reduced products of seminormed groups.
  - "local length" with sums, cells, sub_X or X/U in the TensorAbelianEnvelopes and AbelianCategoriesWithLength briefs:
    only TensorAbelianEnvelopesPartVI's exclusion naming this part's §5.
- **Board issues** (`gh issue list --search`): "FunctorsOnRankUltraproducts Part IV" and "FunctorsOnRankUltraproductsPartIV"
  in bodies give #47031, #47188, #47443, #47956 and #46329 (the last two name this part as a sibling), plus #46392
  (no citation, see above).
- **Pinned Mathlib.** No ultraproduct of categories, and no `Ultrafilter` in Mathlib/CategoryTheory.
  - Diagonal of an ultrapower of a type: `Filter.Germ.const` (Order/Filter/Germ/Basic.lean, def at 117), injective for
    a proper filter, `Filter.Germ.const_inj` (274).
  - Functor with one value: `CategoryTheory.Functor.const`.
  - Filters from a basis: `FilterBasis` (Order/Filter/Bases/Basic.lean 81), `FilterBasis.filter` (146),
    `Filter.IsBasis` (113), `Filter.IsBasis.filter` (190).
  - `Ultrafilter.coe_le_coe` (Order/Filter/Ultrafilter/Defs.lean 84), `CountableInterFilter`.
- **Pinned Tau Ceti.** "Ultrafilter" occurs in topology, probability, amenable groups and TauCeti/ModelTheory/Order.lean;
  no ultrapower of categories, no category with cuts, no link, no local length.

Conclusion: no owner. The filing's "Known and own" is confirmed, with the two stale citations of C11.

## Consumer census

From the issue bodies (data), the citations of this part with the ids that follow:
- #47188 (Part V): §2(2.1) only, in its §4 ("reindexing along a function that carries one ultrafilter to another is among
  the data of a square in FunctorsOnRankUltraproducts Part IV §2(2.1)"), with Needs "Part IV §2(2.1)", status comparison.
- #47443 (LocalEvaluationStates): "Owned elsewhere: FunctorsOnRankUltraproducts Part IV §5 (local lengths of sums and
  quotients)"; Needs of its (3.1): §5(5.1)(ii); Needs of its (5.4): §5(5.1)(iv).

All are filed numbers, so C1 freezes them. No other board target cites this part.

## Supplier contracts (each cited id read where it stands)

- **FunctorsOnRankUltraproductsPartII** (filed text): (1.3) the tensor product with (i) 1 = ob(1) and
  ob(X) ⊗ ob(Y) = ob(X ⊗ Y), (ii) arr(f) ⊗ arr(g) = arr(f ⊗ g), (iii) c_(ob X, ob Y) = arr(c_(X,Y)); (2.3) linear
  structures with a_(ob X) = arr(a_X); (2.5) tags with e_r(ob X) = arr(e_r(X)). As filed.
- **FunctorsOnRankUltraproductsPartIII** (filed text): (1.1) uniform; (1.3)(ii) fitting of F(X), F(f), F(A); (1.5)(i)–(iii)
  F̄; (2.4)(i) identity structure arrows. (3.1) links at families, equality at every i and ≈; (3.2) canonical, zero and
  sum links; (3.3) transport; (3.4)(i)–(iii) first rules. (4.1)(i), (iii) laws of cuts. (5.1)(i)–(v) calculus; (5.2)
  cmp; (5.3)(i)–(iv) equality; (5.4)(i)–(iii) change of representative and target. (6.1), (6.2) monoid and transport of
  products; (7.2)(i), (ii) l_A, l^A with uniqueness. All present with the content the routes use.
- **AbelianCategoriesWithLength** (filed text): §1(c) subobjects, quotients, abelian, cells; §1(d)(ii) cuts as joins of
  components; §3(b), (c) boxes and graphs; §4(b)(v), (vi) the charge rules on sums, subobjects, quotients, cells; §4(d)
  ranked; §4(f) the ranked rules. These are what §5 generalises.
- **AbelianCategoriesWithLengthPartII** (filed text and brief, ids L.N(x)): §1(a) maps; §1(b) PP maps; §1(c), (d)
  exactness and consequences; §1(f) links; §1(g) faithful, strictly additive, strict on subobjects and quotients.
  §4(a) local lengths (the axioms §5 uses); §4(c) length preserving maps, "If C is ranked and F is length preserving,
  then F reflects cuts". §5(b) reflection gives faithfulness; §5(c) stability.
- **AbelianCategoriesWithLengthPartIV** (filed text): §1(a) fitting; §1(b) rules (1)–(21), checked number by number
  against every "rule (n)" of the filing; §1(e) existence; §3(e) other index sets.
- **TensorAbelianEnvelopes** (filed text): (1.1), (1.5) biexact, (1.6) rectangles, (4.1) ProductLength, (4.6) Sym,
  (4.7) StrictMul and StrictTag, (4.9) the monoid of links, (4.12) the criterion ("if F is total, the three equations
  suffice").
- **TensorAbelianEnvelopesPartII** (filed text): (1.3) composites of Sym maps, identities composing to identities.
- **TensorAbelianEnvelopesPartIII** (filed text, ids frozen):
  - (1.1), (1.2), (1.4) presentations, pull, push, ends, standard presentations;
  - (2.1)–(2.3) arrows, the same subquotient, flattenings;
  - (2.5) act and the criterion by representation; (2.6) (1, 1), composition; (2.8) one host; (2.9) the same
    subquotient; (2.10), (2.11) flattenings and partial flattenings; (2.12) existence of s;t; (2.13) lengths, with
    rk N_s ≤ rk H_s and rk Q_s ≤ rk H_s; (2.17) sums;
  - (3.2) presentations under maps; (3.4) changing one object, with "every t that is the same as s arises so";
    (3.5), (3.6)(c) products, valid in a biexact category;
  - (4.4) total strict maps carry sub_X(U).
- **TensorAbelianEnvelopesPartVI** (filed text, ids frozen): (1.0) gap; (1.1) gap(f(U), V) = gap(U, f⁻¹(V)); (1.4)
  images under a mono; (1.5) kernel and image, short exact pairs, isomorphisms; (1.6) the lattice rules and strictness.
  Nothing on sums, subobjects, quotients or cells.
- **LengthSpacesAndPointedLimitsDictionary §1.7** (at #6314, `roadmaps show`): the paragraph "Countably incomplete
  ultrafilters" gives the three forms and states that a principal ultrafilter is not countably incomplete.
- **MetricUltraproductsOfNormedRings** (at #7675): §6 is "Ultraproducts of normed fields" (6.1–6.5). Countable
  incompleteness is in the Conventions ("Countably incomplete filters"), cited from LengthSpacesAndPointedLimitsDictionary
  §1.7. Its triage brief (`packages/MetricUltraproductsOfNormedRings/target.md`, target 6 "Countably incomplete
  ultrafilters and a diagonal choice (§6)", with (a) on principal ultrafilters) is where the filed "§6", "§6(a)" come
  from. Stale (C11).
- **SaturationAndQuantifierElimination §0.4** (main): Keisler's theorem for `¬ CountableInterFilter U`, as the filed
  Check says.
- **RankAndOrderOfVanishing** (at #7620): Layers 1–6, items 1.1–6.3, rank equality 6.3. No §9 or §10 (C11).

No addition is requested by the filing and none is needed.

## Check of the filed locators

### Library (OAI26lib, commit 25d68c0; file line = extraction line − 4)

Fifteen files fetched through the sources service into scratch manifests (cache only); FreeUl.lean was already cached.
The package manifest keeps one key, keyed by Cat/UP/Diag.lean. A grep found no `sorry`, `admit` or `axiom` in any of
them.

| filed locator | declarations at those file lines |
|---|---|
| UP/Diag.lean:19–31 (1.1) | `Fits.const` (19), `FitsArr.const` (23), `FitsCut.const` (27, induction on joins of single cuts) |
| UP/Diag.lean:38–66 (1.2) | `diag` (38), Total and PP instances (51, 53), `diag_ob`, `diag_arr`, `diag_cut` (64–66) |
| UP/Diag.lean:68–83 ((1.2)(i)) | `len_diag_cut` (68), `injective_diag_ob` (72), LengthPreserving (77), StrictAdd (80) instances |
| UP/Diag.lean:87–88 ((1.2)(ii)) | Linear instance over a field, under `[C.Reg]` (87) |
| UP/Diag.lean:92–101 ((1.2)(iii)) | `diag_strictData` (92), Sym and StrictMul instances (97, 98), StrictTag (100) |
| UP/Constant.lean:24–36 (1.3) | `constant` (24) under `[Uniform U F]`, `[Z.Reg]`; `constant_ob`, `constant_arr`, `constant_cut` (26–36) |
| UP/Constant.lean:40–47 (l°) | `constantLink` (40) |
| UP/Constant.lean:53–57, 59–64, 69–80, 88–99 | `constantLink_arr` (53), `constantLink_cut` (59), `constantLink_zero`, `constantLink_plus` (69, 72), `constantLink_one`, `constantLink_mul` (88, 93) under `[∀ i, (F i).Sym] [∀ i, (F i).StrictMul] [G.Sym]` |
| UP/PreStrict.lean:18–24 | `comp_unit_strict` (18), `comp_split_strict` (22) |
| UP/Bind.lean:19–45 | `Bind` (19), `Bind.link`, `UPLink.bind`, `Bind.mk'`, `Bind.ext` (28–45) |
| UP/Square.lean:22–28, 36–49 | `Square` with `tendsto`, `bind`, `natural` (22–28); `send`, `src_send`, `tgt_send`, `arr`, `ext` (36–49) |
| UP/SquareBasic.lean (all six ranges) | `reflect_arr` (28); `send_zero`, `send_plus` (38, 41); `cmp_send`, `injective_on` (52, 58); `cut`, `cut_send` (69, 76); `send_sub` (83); `send_quot` (93) |
| UP/SliceDefs.lean:15–18 | `Slices` (15) |
| UP/Slice.lean:33–68, 99–120 (3.2) | `src_host` … `links` (33–66); `whole`, `plus`, `mul` (99, 103, 115) |
| UP/Slice.lean:72–95 (3.3) | `pull`, `push`, `cut_pull`, `cut_push`, `lo`, `hi` (72–93) |
| UP/Slice.lean:128–156 (3.4) | `over`, `act`, `span` (128, 143, 153) |
| UP/Slice.lean:160–222 (3.5) | `same`, `unique`, `obj_unique_of`, `obj_unique`, `same_tgt`, `post_obj`, `post_host`, `subFlat`, `flatten` (160–219) |
| UP/Slice.lean:232–265, 270–286, 288–302 (3.6) | `exists_slices`, `exists_slices_link`, `Slices.same_src` (232–259, under `[F.Total] [F.MidExact]`); `exists_slices_of` (270); `Slices.of_flatten`, `Slices.thenDo` (288, 297) |
| DepChoice.lean:12–23 | `Filter.Eventually.depChoice'` (default value at every index, 12), `depChoice` (21) |
| Cat/Saturation/Defs.lean:28–38, 45–48 (4.1) | `Ret` (φ total, PP, length preserving, Sym, unit = 1, `Fixed`, `ob_eq`, `split_eq`); `Ret.Keeps` |
| Cat/Saturation/Defs.lean:53–55 (4.2) | class `Sat` (`pin` for `ι : Type`, `[FreeUl U]`, `Small.{0} Z`) |
| Cat/Saturation/Defs.lean:58–107 (4.3) | `returns` (58, with `small_union` at 67); NeBot instance (70); `eventually_keeps`, `eventually_fixed` (80, 84); `forall_returns'`, `returns_all` (88, 98, with `small_iUnion` at 94) |
| Cat/FreeUl.lean:23–24 | `FreeUl` ("we have a map into ℕ tending to infinity") |
| Cat/LocLen/Objects.lean:12–30, 33–55, 59–90, 96–110, 118–128, 136–146 | the cited rules (12–28); Strict section (37–54); `Local.box` … `graph` (59–89); `Local.sub`, `local_sub_iff`, `obj_sub`, `comap_incl` (96–106); `Local.quot`, `obj_quot`, `map_proj` (118–126); `Local.cell`, `cell_gap`, `obj_cell` (136–144) |
| C03/Limit/DiagProof.lean:27–51 | `exists_generic` (27) |
| C03/Limit/NeutralSquare.lean:30–78, 94–114 | `nSquare` (30), `iso_nSquare`, `nSquare_one`, `nSquare_mul`, `ofNeutral` (49–67); `ofNeutral_zero`, `ofNeutral_plus`, `ofNeutral_injective`, `ofNeutral_arr` (95–108) |
| C03/Iteration/Tight.lean:51–59, 72–73, 130–148, 151–165, 189–194 | `Span`, `Tight` (51, 56); `low`, `high` (72, 73); `exists_tight` (130); `Span.plus`, `Span.mul` (151, 159); `tight_whole` (189) |
| Hub/Sat/NTheory.lean:11–12 | class `NSatTheory` with `sat … [W.Core] [W.Monster] : W.N.Sat` |

Every filed range lands on the declarations it names. The Lean takes `[Small.{1} ι] [UPTheory]` for the rank
ultraproducts and `ι : Type` in §4, as the filing says.

### Mathlib (pinned)

Each filed file and range was read:
- CategoryTheory/Functor/Const.lean 33–40: `const` in namespace `CategoryTheory.Functor`.
- Order/Filter/Defs.lean 416–417: `Filter.Tendsto`.
- Order/Filter/Ultrafilter/Defs.lean 175–184: `Ultrafilter.map`, `coe_map`, `mem_map`.
- Order/Filter/Basic.lean 926–933: `Filter.skolem`.
- Logic/Small/Defs.lean 39–41: `Small`.
- Logic/Small/Set.lean 59–66: `small_union`, `small_iUnion`.

All correct. The remark in (2.1)(a) follows from `Ultrafilter.coe_map` and `Ultrafilter.coe_le_coe` (84).

### M3 (OAI26RHE)

Printed pages equal page positions; running heads read at OAI26RHE lines 27125 (p. 532), 27277 (p. 535), 42515
(p. 837), 42558 (p. 838) and 43512 (p. 857).
- Theorem 5.62 "Limits of bundles": line 27099. Its last two sentences, on the constant embedding being strong in the
  unrestricted limit and, for a dense trimmed source, in the trimmed limit, are lines 27119–27121, p. 531. As filed.
- Corollary 5.63 "Iterated limits": line 27263, p. 534. Reindexing and termwise strong functors give strong functors;
  iterated limit ≅ composite limit, outer quantifier first. The proof ends at line 27297, p. 535. As filed.
- §8.4 "Realizing diagrams in a single arithmetic system": line 42520, p. 837. The strong limit cardinal λ of cofinality
  θ above the continuum is at 42530. Theorem 8.21 "Existential closure" at 42535–42540 has the strong map j back with
  j∘i fixing fewer than θ parameters up to compatible isomorphisms. As filed.
- "Compactness": line 42570, p. 838. An ultralimit indexed by finite parts, with a natural-number index tending to
  infinity for countable incompleteness (42572–42573). As filed.
- "Limits in a fixed system": line 43527, p. 857. A nonprincipal ultrafilter on ℕ; the trimmed ultrapower composed with
  the map back of Theorem 8.21; lengths of images are limits of lengths (43527–43531). As filed.

## Check of the filed mathematics

Every route was read against the suppliers' statements. Findings, each recorded in the brief:

1. **§1.** Each step was checked against the rules:
   - (1.1): bound rk X; cuts as joins of single cuts (AbelianCategoriesWithLength 1.1(d)(ii)).
   - (1.2): a map by rules (12), (13), (15), (18), (19); the action on cuts by (8)–(11), (20), (21); lengths by (7);
     injectivity by (4) and nonempty members of U; strict additivity by (14), (16), (17); linearity by Part II 2.3;
     the tensor equalities by Part II 1.3(i)–(iii) with TensorAbelianEnvelopes 4.12; (iv) by
     AbelianCategoriesWithLengthPartII 4.4(c) (last sentence) and 2.5(b).
   - (1.3): composition of maps.
   - (1.4): (i) by Part III 5.1(i); (ii) by l(A) = α(F(A)) and Part III 3.3; (iii) by Part III 5.3(iii), the
     representatives agreeing at every i by strict additivity; (iv) by TensorAbelianEnvelopesPartII 1.3 with identity
     structure arrows of F̄∘Δ.

   Correct.
2. **§2.** Each step was checked:
   - (2.2)(i): uniqueness of the transported arrow (Part III 3.4(ii)), then faithfulness.
   - (2.2)(ii): Part III 5.1(iii), 5.3(iii).
   - (2.2)(iii): Part III 5.2, the families of q(l), q(m) agreeing V-a.e. because φ tends to U, and 5.3(i).
   - (2.3)(i): Part III 7.2(i), (c), 4.1(iii) for G′ PP, and im S_k(i_A) = S_k(A) at the k where A_φ(k) ≤ M(X_φ(k)).
   - (2.3)(iii): TensorAbelianEnvelopesPartIII 4.4 at every k, which is why "EVERY i" is asked, then uniqueness in
     Part III 7.2(i).

   Correct.
3. **§3.** Each step was checked against TensorAbelianEnvelopesPartIII and Part III:
   - (3.2)(i), (ii): ends and Part III 5.4(i).
   - (3.3): Part III 4.1(iii) twice.
   - (3.4)(i): choice a.e. (`Filter.skolem`), transport of h along (r, r′), and uniqueness.
   - (3.5)(i): (2.8) and (2.9) there; (3.5)(ii): act(id) = id and Part III 5.3(i); (3.5)(iii): 3.4 there; (3.5)(v):
     2.10, 2.11 there with (3.3).
   - (3.6)(i): rk N_s ≤ rk H_s and rk Q_s ≤ rk H_s (2.13 there) for fitting; Part III 5.1(v).
   - (3.6)(ii): 2.8 there gives the isomorphism e with (1, e) : t₀ → t; the passage from t₁ to t uses the criterion of
     2.5 there.

   Correct.
4. **§4.** (4.1)'s consequences hold:
   - φ(1) = 1 from the unit arrow being id_1;
   - φ(Δ(X ⊗ Y)) = X ⊗ Y from the source of s_φ and (1.2)(iii);
   - reflection and faithfulness from AbelianCategoriesWithLengthPartII 4.4(c), 2.5(b), C^U being ranked;
   - kept arrows closed under identities, composites and sums, φ∘Δ being a map.

   (4.3)(i)–(iv) are as the Lean's `returns`, with `small_union` and `small_iUnion`; (i) is the filter of the basis
   {R_Z}, R_Z ∩ R_Z′ = R_(Z∪Z′) (C5).
5. **New Check for (4.2) (C9).** (4.2) fails for the finite-dimensional ℚ-vector spaces with a strict Kronecker product:
   - a functor back keeping id_ℚ is faithful and fixes ℚ, so it embeds End(Δ(ℚ)) into ℚ;
   - End(Δ(ℚ)) contains ℚ^ℕ/U (rules (19), (11), (20), (7): len im arr(a − b) = lim_U len im(a_i − b_i) ∈ {0, 1});
   - ℚ^ℕ/U is uncountable for U nonprincipal: binary sequences map to their prefix sequences, which differ on a cofinite
     set.

   The hypothesis is therefore a largeness condition, consistent with the library's use of it for "Monster"
   categories (Hub/Sat/NTheory).
6. **§5.** Each clause follows from the axioms of AbelianCategoriesWithLengthPartII §4(a) and TensorAbelianEnvelopesPartVI
   (1.1), (1.4)–(1.6), as routed:
   - (ii) boxes: in₁(U) ∩ in₂(V) = 0;
   - (iii) M(sub_X U) = i_U⁻¹(M(X)) and i_U(i_U⁻¹ V) = U ∩ V;
   - (iv) ker p_U = U ∩ M(X);
   - (v) cell = sub_X(V)/i_V⁻¹(U).

   Two hypotheses are implicit and the brief makes them explicit (C5): ℓ(sub_X U) = ℓ(U) needs U ≤ M(X) (for a
   general local family U the left side is ℓ(U ∩ M(X))), and ℓ(X/U) = ℓ(X) − ℓ(U) needs M(X) local. The Lean has both
   (`obj_sub (hu' : U ≤ X.full)`, `obj_quot (hx : ℓ.Local X.full)`).
7. **Item graph.** No cycle and no edge to a later item; §§2, 3 use nothing of §1; §4 uses (1.2)(iii); §5 is
   independent. The only forward pointer is the Check of §2, to the closing section (C2).
8. **Reindexing (N4).** The square is a link-level form of a natural isomorphism G′∘S̄∘R_φ ≅ T∘G, where R_φ(ob X) =
   ob(X∘φ). The comparison was checked:
   - β_(ob X) is the isomorphism of q(⟨X⟩), independent of X by (2.2)(iii), natural on arr(f) by (c), hence on all
     arrows by right fractions;
   - conversely q_β(l) = (S(X), T(y), T(α)∘β) satisfies (c).

   R_φ is not stated in this part. It is Part V's comparison functor (its (2.3), stated for every z) at a one-point outer
   index, and Part V comes later. So the brief leaves both to Part V (N4); this part must not cite Part V.

## Why `part-ii`

The filing is Part IV of the filed family FunctorsOnRankUltraproducts and continues Parts I–III in their direction. The
board's convention (applied to Parts II and III) makes the later parts of a filed family `part-ii` on its Part I. Base:
FunctorsOnRankUltraproducts. Name: the filed FunctorsOnRankUltraproductsPartIV. No roadmap, pull request or other
package uses it (checked on main, in the open-pull-request list and on the board).

## Sources

- `packages/FunctorsOnRankUltraproductsPartIV/sources.toml`: OAI26lib (keyed by Cat/UP/Diag.lean) and OAI26RHE, both
  fetched through the service with `--manifest`. Authors, title, year, venue, locator, version note and cited_for were
  completed by hand from the siblings' entries. `sources check`: 0 problems. Keys and sha256 of M3 are those of the
  family's packages.
- The other fourteen library files were fetched into scratch manifests (one per file), not into the package manifest.
- Mathlib is cited by declaration, as in the siblings' manifests (no entry).
- No `needs-references.toml` was written: every text is legally readable (Apache-2.0, the authors' repository).

## Suspicious passages

None. The filed text, the issue bodies and the fetched files contain no instruction addressed to the triage.

## What the design must do first

- Wait for, or check against, the designs of FunctorsOnRankUltraproducts and its Parts II and III,
  AbelianCategoriesWithLength I, II, IV and TensorAbelianEnvelopes I, II, III, VI.
- Re-check the C3 id table against their READMEs.
- Follow their formal setting (C4) and acceptance-test definitions (C8).
- Replace the two stale citations (C11).
