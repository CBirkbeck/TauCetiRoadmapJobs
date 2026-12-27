# Report: TARGET-FunctorsOnRankUltraproductsPartV (board issue #47188)

Verdict: **part-ii** on FunctorsOnRankUltraproducts, name FunctorsOnRankUltraproductsPartV. Brief:
`packages/FunctorsOnRankUltraproductsPartV/target.md`. Sources: `packages/FunctorsOnRankUltraproductsPartV/sources.toml`
(OAI26lib, OAI26RHE; `sources check`: 0 problems). No references request was made.

## Why the verdict

- The filing is the fifth and last part of the filed family FunctorsOnRankUltraproducts (Parts I–IV are #46266,
  #46329, #46789, #47031). Parts II and III were triaged `part-ii` on Part I by the same board convention. This part
  cites Parts I–III item by item and extends them in their direction: Φ is Part I's universal property applied to
  X ↦ ob_U(X^z); J composes Part III's F̄ with Φ; composites of links lift Part III's links at families to two levels.
- Not a duplicate: no roadmap, open pull request, board package or pinned library states the comparison of a rank
  ultraproduct along a composite ultrafilter with an iterated one, links through two levels, or limits along a bind of
  filters beyond `nhds_bind_nhds` (Searches).
- Not a merge: the open targets and designs that touch these objects are the family (base and suppliers; Part IV a
  sibling that hands this subject to this part explicitly) and SlopeLawsAndMaximisersPartIII, whose brief (R6) keeps
  only the composite of pairs and leaves the reindexed composite and its general limits here (Consolidation).

## Searches

### Roadmaps (main and the open pull requests, `roadmaps grep`)

| query | result |
|---|---|
| `Ultrafilter.bind` | NonstandardExtensionsAndTransfer (#8484) §1.1(d), (e) only: image ultrafilters and products along a well-order for first-order structures |
| `Filter.bind` | #8484; ActivationOfProjectedProducts (#9034) 3.6 (iterated atTop filters for its horizon); InterpolationAtRetainedPlacesPartV (#9376) 4.21(f) (an eventuality rule along atTop.bind F) |
| `nhds_bind_nhds` | no match |
| `iterated ultra` | MeasurableCardinalsAndUltrapowers (main) Layer 4: iterated ultrapowers of models of ZFC; ZeroSharpAndTheCoveringLemma (#7262) names them; #8484 "not treated here: iterated ultrapowers" |
| `composite ultrafilter` | no match |
| `join_distrib`, `Ultrafilter.join` | no match |
| `tendsto_of_forall_tendsto` | PositiveOperatorsAndMuntzTheorems (main) `tendsto_of_forall_tendsto_test` (Korovkin), unrelated |
| `bind_mono` | RestrictionToSynchronizedIntervalsPartV (#9491): a library name of another collection file, unrelated |
| `eventually_bind` | #9376 4.21 only |

Each hit was read where it stands (NonstandardExtensionsAndTransfer §1.1 at #8484, InterpolationAtRetainedPlacesPartV 4.21
at #9376, ActivationOfProjectedProducts 3.6 at #9034, MeasurableCardinalsAndUltrapowers Layer 4 on main): none has
limits along a bind in a topological space, countable incompleteness of a bind, an ultraproduct of categories, or links.

### Board

- All 260 open `[Target]`/`[Design]` issues of TauCetiProject/TauCetiRoadmapJobs read (read-only) and grepped for
  `FunctorsOnRankUltraproducts Part V`/`PartV`, `Ultrafilter.bind`, `iterated ultra`, `iterated limit`, `iterated rank`,
  `composite ultrafilter`, `composite of an ultrafilter`, `comp(U, V)`, `Filter.bind`, `ultrafilter of ultrafilters`,
  `disjoint union`, `two levels`, `Fubini`, `reindex`, `bind`. Only the family (#47031, #47924, #47956, #48028) and
  SlopeLawsAndMaximisersPartIII (#47931) mention iterated ultraproducts or iterated limits; the "Fubini", "reindex" and
  "disjoint union" hits elsewhere are other objects (Lebesgue measure, sums, matrices).
- Briefs read: FunctorsOnRankUltraproducts I, II, III; SlopeLawsAndMaximisersPartIII; AbelianCategoriesWithLength II,
  IV; TensorAbelianEnvelopes I, II, VII (for the cited ids).
- The name FunctorsOnRankUltraproductsPartV is used by no roadmap, open pull request (open-pull-requests list) or board
  package (board-packages index) other than this job's folder.

### Pinned Mathlib and Tau Ceti

- Mathlib, statements mentioning `bind`/`join` with `Tendsto`, `nhds`, limits or `CountableInterFilter` in
  Mathlib/Order/Filter and Mathlib/Topology: the only limit statement along a bind is `nhds_bind_nhds` (and
  `nhds_bind_nhdsWithin`). Found and used: `Filter.map_bind`, `Filter.bind_map`, `Filter.eventually_bind`, `Filter.mem_bind`,
  `Filter.bind_le`, `Filter.bind_mono`, `Filter.Tendsto.curry`, `Filter.curry_le_prod`, the unnamed instance of
  `CountableInterFilter` for `Filter.map`, `CountableInterFilter.curry`, `Compactum.join_distrib`,
  `Compactum.lim_eq_str`. No countable-incompleteness statement for a bind.
- Tau Ceti: every `bind` is `Sieve.bind`/`bindOfArrows` (sites). `Filter.Tendsto.tendsto_of_forall_tendsto`
  (TauCeti/Topology/Separation/Regular.lean) is the product-filter comparison the filing names. No ultraproduct of
  categories.

## Consolidation

| open item | relation |
|---|---|
| DESIGN-FunctorsOnRankUltraproducts #47924 (base) | supplier; its brief lists "iterated ultraproducts (Part V)" outside it |
| DESIGN-FunctorsOnRankUltraproductsPartII #47956 | supplier (1.1, 1.3, 1.5, 2.3, 2.5, 4.1); lists this part as consumer |
| DESIGN-FunctorsOnRankUltraproductsPartIII #48028 | supplier (1.2(iii), 1.5, 1.6, 2.3, §§3–6); lists this part as consumer |
| TARGET-FunctorsOnRankUltraproductsPartIV #47031 (claimed) | sibling; squares over φ with U = image of V (its §2); its filing: "a functor induced by reindexing is not among its statements", the composite equivalence "belongs to ... a later part of this roadmap"; its Δ (1.2)(iii) proves the monoidal form for a functor out of one category, needing no (2.2) |
| DESIGN-SlopeLawsAndMaximisersPartIII #47931 | supplier (1.1(b)(i), (c), (d)); its R6 leaves the reindexed composite and general limits here |
| AbelianCategoriesWithLength I, II, IV; TensorAbelianEnvelopes I, II, VII designs | suppliers; no ultrafilter composite |
| RecordingOnMatchedPairs I, II; TensorCompatibleDegreeExtensionsPartII; ProjectionValuedMeasuresOnRankedRingsPartII; HeightBoundedTensorPrices | mention rank ultraproducts or ultrafilter limits; no composite, no iterated ultraproduct, no two-level link; none cites this part |

## Consumer census

No open board target or design cites this part (grep of all 260 issue bodies; the only hits for the name are #47188
itself). SlopeLawsAndMaximisersPartIII's brief names this part as owner of the reindexed composite (its R6, its consumer
list cites "FunctorsOnRankUltraproducts Part V: Conventions, §1(c), (d)" in the other direction, i.e. this part consumes
those). The filing's own use (§4(b)) is a roadmap on limits of categories of bundles along ultrafilters at two levels,
filed nowhere (the base's N3 found the same). End goal RankAndOrderOfVanishing, open pull request #7620.

## Supplier contracts (what each cited item says, read where it stands)

- **SlopeLawsAndMaximisersPartIII** (brief, final target 1): 1.1(b)(i) "an ultrafilter V on K with some f : K → I
  tending to U along V is countably incomplete when U is" (Mathlib's instance for images, `Ultrafilter.eq_of_le`);
  1.1(c), (d) comp(U, V) = bind of U with the images of V_i under k ↦ (i, k), eventuality rule, first projection,
  countable incompleteness whatever the V_i, forward iterated limits; for constant V_i, `Filter.Tendsto.curry`. Its
  library form is Cat/FreeUl.lean (FreeUl.of_tendsto, fubiniUl), which this part's FubiniOn.lean (free) calls.
- **LengthSpacesAndPointedLimitsDictionary §1.7** (head of #6314), paragraph "Countably incomplete ultrafilters": a
  sequence of sets of the ultrafilter with empty intersection; equivalently some n : I → ℕ tending to infinity;
  equivalently not a Mathlib `CountableInterFilter`; a principal ultrafilter is not countably incomplete.
- **MetricUltraproductsOfNormedRings** (head of #7675): Conventions, "Countably incomplete filters" (the same notion,
  citing §1.7 above for the ultrafilter forms); its §6 is "Layer 6: Ultraproducts of normed fields" (6.1 algebraic
  closedness … 6.5 finite p-bases). The filed "§6" and "§6(a)" are stale; SlopeLawsAndMaximisersPartIII's R4 flagged
  the same.
- **FunctorsOnRankUltraproducts** (brief): 1.1 functors on families with (F1)–(F6), 1.2 their conditions, 2.1 right
  fractions, 3.2 the universal property with uniqueness (iii), 4.3(ii) inversion for exact-in-the-middle length
  preserving P into a ranked D, 4.5 the PP action, 4.6 length preservation, reflection, faithfulness; G1, G3.
- **FunctorsOnRankUltraproductsPartII** (brief and filed text): 1.1 bounded rank of termwise products; 1.3 the tensor
  product with ob(X) ⊗ ob(Y) = ob(X ⊗ Y), arr(f) ⊗ arr(g) = arr(f ⊗ g), c = arr(c); 1.5(ii) the symmetric monoidal
  structure of P̄ by the same fraction reduction as (2.2); 2.3 linear structures with a_(ob X) = arr(a_X); 2.5 tags with
  e_r(ob X) = arr(e_r(X)); 4.1 for F total, full, faithful, bijective on objects: the strict inverse, PP and an
  equivalence for a PP embedding (iv), symmetric monoidal with identities when F's structure arrows are (v).
- **FunctorsOnRankUltraproductsPartIII** (brief): 1.2(iii) length preserving F_i are uniform with L = 1; 1.5 the induced
  F̄ with F̄(ob X) = ob(F(X)), F̄(arr f) = arr(F(f)), F̄(cut A) = cut(F(A)); 1.6(iii)–(v) surjectivity on cuts,
  ordinary links of F̄ from links of the F_i, essential surjectivity, embedding, equivalence; 2.3 the symmetric
  monoidal structure of F̄; 3.1–3.4 links at families, ≈, canonical, zero and sum links, transports and ⇝, first rules;
  5.1 the transport calculus, 5.3(iii) zero and sum links characterised; 6.1 unit and products of links.
- **AbelianCategoriesWithLengthPartII** (brief and filed text): 1.1(b), (d), (f), (g) PP maps, the composite action,
  ordinary links, the conditions on maps; 4.4(c) length preserving maps; filed §5(b) = 2.5(b): "a PP map that reflects
  cuts is faithful; if it is moreover surjective on cuts, it is full" (so the filed (2.4) deduction is exactly this);
  filed §5(c) = 2.5(c): stability of all these conditions under composition.
- **AbelianCategoriesWithLengthPartIV** (brief): 1.1(a), (b) fitting and presentations with rules (1)–(21), 1.1(d)–(k)
  existence, induction principle, closure, order and lifting, transfer, lengths, subobjects (1.1(k), with G2 for almost
  all i), 1.1 Checks (1), (3) (vector spaces; principal U), 3.3(e) small sets and the chosen rank ultraproduct.
- **TensorAbelianEnvelopes** (brief): 4.12 "the criterion for a strict symmetric monoidal structure from F(1) = 1,
  F(f ⊗ g) = F(f) ⊗ F(g) and F(c) = c"; 1.1, 1.6, 1.10, 4.1, 4.6, 4.7, 4.9 as named. **TensorAbelianEnvelopesPartII**
  (brief, final target 3–4): 1.3 composite Sym, 1.5 m∘l and its calculus, 1.6 compositions (l, m, n), n determined by
  l, m and m by l, n, with the factorisation. **TensorAbelianEnvelopesPartVII**: 1.2, 1.4 (linear structures and maps).

## Check of the filed mathematics

Every route was followed; all are complete from the cited items, with the repairs recorded in the brief.

- **(1.1).** S ∈ W iff {i : z_i⁻¹(S) ∈ V_i} ∈ U (`Filter.mem_bind'`, `Ultrafilter.mem_map`). Image of comp(U, V): with
  φ(i, k) = z_i(k), map φ (bind U g) = bind U (map φ ∘ g) (`Filter.map_bind`, definitional) and
  map φ (map (k ↦ (i, k)) V_i) = map z_i V_i. Correct.
- **(1.2).** Correct; for (1.4) only disjointness of the images is used (G2).
- **(1.3)(i).** map f (bind L M) = bind L (map f ∘ M) ≤ bind L (𝓝 ∘ g) (`Filter.bind_mono`, the second hypothesis an
  L-eventual inequality) = bind (map g L) 𝓝 (`Filter.bind_map`) ≤ bind (𝓝 x) 𝓝 (`Filter.bind_mono`) = 𝓝 x
  (`nhds_bind_nhds`). No properness needed. Correct.
- **(1.3)(ii).** ⇐ is (i). ⇒: closed T in a neighbourhood of x (`exists_mem_nhds_isClosed_subset`); f⁻¹(T) ∈ M_i for
  L-most i; M_i proper and f → g(i) give g(i) ∈ T (`IsClosed.mem_of_tendsto`). Correct; L need not be proper.
- **(1.3)(iii).** Compact Q ∈ 𝓝 x; for L-most i, map f M_i is an ultrafilter containing Q, converging in Q
  (`IsCompact.ultrafilter_le_nhds`); choose g; (ii) applies (ultrafilters are proper). Correct.
- **Checks of §1.** Principal U: bind (pure i₀) M = M i₀. Principal V_i: f∘z_i → f(z_i(j_i)) along pure j_i. Improper
  M_i: bind(L, ⊥) = ⊥, so every limit holds. Cofinite L, M_i principal on {(i, 0), (i, 1)}, f = ±1/(i + 1): f → 0
  along the bind; map f M_i is principal on two distinct reals, so no limit in the T1 space ℝ. Sierpiński space
  {a, b}: the only neighbourhood of b is the whole space, so the constant a tends to b; g ≡ b does not tend to a; the
  space is not regular (a ∉ closed {b}, no disjoint neighbourhoods). ℚ with f(i, k) within 1/(k + 1) of √2/(i + 1):
  f → 0 along comp(U, V) for nonprincipal U, V on ℕ (both contain the cofinite sets); a limit of f(i, ·) in ℚ would be
  √2/(i + 1) by uniqueness in ℝ. Ω a point: W principal; a principal ultrafilter is countably complete. All correct.
- **(1.4).** g with g(z_i(j)) = i by (1.2); for S ∈ U and i ∈ S, z_i⁻¹(g⁻¹(S)) = κ_i, so g⁻¹(S) ∈ W; so g tends to U
  along W, and SlopeLawsAndMaximisersPartIII 1.1(b)(i) concludes (the filed second half is that item's route; the
  library does the same: FubiniOn.lean free via FreeUl.of_tendsto). Correct. Only disjointness of the images is used
  (G2).
- **(2.1).** (i) by (1.1) and the three generating clauses of fitting cuts; (ii) rk ob_i(X∘z_i) = lim_(V_i) rk
  X_(z_i(j)) ≤ r (`le_of_tendsto`), and for s > r the limit ≤ r gives V_i-eventually < s. Check: lengths
  (1 + 1/(j + 1))·dim on κ_i = ℕ, X = k¹: every rank exceeds 1, the inner limits are 1. Correct.
- **(2.2).** (a ⊗ b)∘(arr s ⊗ arr t) = arr f ⊗ arr g by bifunctoriality; apply T, (b) twice, cancel the isomorphism
  T(arr s ⊗ arr t). Uses no product structure of the C_i beyond the existence of a tensor product on C (G6). Correct.
- **(2.3).** (F1)–(F6) by (1.1), (2.1) and the rules at both levels; exact in the middle by transfer twice; length
  preserving by (1.3)(i) for real numbers; Φ by FunctorsOnRankUltraproducts 4.3(ii), 3.2; PP, lengths, reflection by its
  4.5, 4.6; (iii) by the induction principle; strict additivity by rules (14), (16), (17); injectivity on objects by
  rule (4) twice and (1.1). Correct for every z.
- **(2.4).** Objects: rule (5) twice, (1.2), (2.1)(ii). Cuts: order and lifting twice, (1.2), (2.3)(iii), rule (3).
  Embedding with reflection; essential surjectivity from bijectivity on objects; faithful and full by
  AbelianCategoriesWithLengthPartII 2.5(b) (filed §5(b) says exactly this). Check: Ω a point, V nonprincipal, lines A_j
  in k²: a = cut_U(cut_1(A)) has length 1, every Φ(cut_W(B)) with dim B = 1 meets it in length lim dim(A_j ∩ B) = 0.
  There Φ is the diagonal functor C → C^V. Correct. The a.e. form (G2) follows the same route with the extension on
  {z_i(j) : i ∈ S, j ∈ T_i} and 0 elsewhere.
- **(2.5).** (i) scalars a_(ob X) = arr(a_X) at the three levels; (ii) (2.2) with Part II 1.3(i)–(iii) at the three
  levels and (2.1)(i); (iii) e_r(ob X) = arr(e_r(X)). Correct.
- **§3.** (3.1) by (2.3), Part III 1.5, (2.1)(ii); (3.2) by (2.4), Part III 1.6(iii), (v), ACWL II 2.5(c); (3.4) by
  (1.1), rule (1), (2.1)(ii), Part III 1.6(iv); (3.5) by rule (4), (1.1) and TAE II 1.6; (3.6)(i) via Part III 3.2(i) and
  TAE II 1.5; (ii) via the factorisation of TAE II 1.6; (iii) via (1.2); (iv), (v) via rules (2), (4) and TAE II 1.6;
  (3.7) via Part III 5.1(i), rule (18), (3.4)(iii), TAE II 1.5(a), (b), Part III 3.4(i), (iii); (3.8) via (3.6)(i),
  (3.7)(i), Part III 5.3(iii), 6.1, Part II 1.3, TAE II 1.3, 1.6. All correct.
- **Forward pointer.** (3.3) says "the ends in (d) match, by (3.4)": with total composition (d) is an equation of arrows
  and needs no matching, so the sentence moves to (3.4) (brief C2). No other filed route points forward.
- **Checks of §3.** Canonical links with G the identity give ⟨X⟩ (TAE II 1.6's composition (⟨X⟩, ⟨F(X)⟩, ⟨X⟩)); ≈ in
  (3.6)(iv) because (b) fixes R only W-mostly; with length 0 the family S(j) = k^j fits, and no single object equals
  k^j for V-most j. Correct.
- **General statements G1–G6** (brief): routes checked as written there; G2's example (z_i(j) = (i, ⌊j/2⌋)) checked:
  images {i} × ℕ disjoint, z injective on S = ℕ, T_i = evens.

## Locators checked

### OAI26lib (commit 25d68c0; extraction line = file line + 4; `OAI26lib line N` is the extraction line of the named file)

| filed | file: declarations (file lines; witness) |
|---|---|
| FubiniOn 20–22, 39–42 (1.1) | fubiniOn (20; line 24), eventually (39; line 43) |
| FubiniOn 27–35, 54–66 (1.2) | Inj (27; line 31), inj_sigma (30), inj_prod (32), Inj.extend (54; line 58) |
| FubiniOn 44–52 ((1.3)(i)) | tendsto (44; line 48) |
| FubiniOn 68–76 (1.4) | free (68; line 72), via FreeUl.of_tendsto |
| FubiniLimit 13–19, 22–32 | tendsto_iff (13; line 17), tendsto_inner (22; line 26) |
| Fubini 26–40, 44–71 | Fits.inner (26; line 30), FitsArr.inner, FitsCut.inner; Fits.outer (44; line 48), fits_fubini (50), FitsArr.outer, FitsCut.outer |
| Fubini 77–99, 106–136 | private functor on families (77; line 81) with its two instances; fubini (106; line 110), fubini_ob, fubini_arr, fubini_cut (118–126) |
| Fubini 138–161, 166–202 | StrictAdd instance (138), injective_fubini_ob (153; line 157); bijective_fubini_ob (166; line 170), fubini_cutSurj (179), fubini_isEquiv (198; line 202) |
| FubiniTensor 16–47, 59–64, 68–84, 86–90 | strictData (29; line 33); the Linear instance (59; line 63); fubini_strictData (68; line 72) with Sym, StrictMul; StrictTag instance (86; line 90) |
| Join 16–32, 34–47, 49–65, 70–74 | join (32; line 36); join_ob, join_arr, join_cut (34–44); join_cutSurj, join_embeds, join_isEquiv (49–61); Glue (70; line 74) |
| Glue 31–33 … 198–224 | notations (31, 33); fits_src_iff, fits_iff, fits_iso, innerLink (38–56); seq, of_seq (66, 70); exists_flat, exists_outer, exists_flat_any (81–98); unique_flat, unique_outer (106, 113); same, congr (116, 130); iso_innerLink, arr_iff (135, 140); cut_iff (165); cut (187); zero, plus (198, 205; lines 202, 209) |
| GlueTensor 36–39, 41–74 | the hypotheses (36–39; lines 40–43); one (41; line 45), mul (52; line 56) |

All land. No `sorry`, `admit` or axiom in any of the seven files. GitHub blob shas of the seven files are identical
at 25d68c0 and at the repository's head 0364b3e (checked read-only with the contents API).

### OAI26RHE (M3; printed page = page position, running heads read)

- Corollary 5.63 "Iterated limits", p. 534, proof to p. 535 (OAI26RHE lines 27263–27297; page markers 27227, 27276).
- Definition 6.28 "Rank ultraproduct", p. 556 (line 28306); the iterated paragraph with rescalings multiplied is the
  third paragraph after it (lines 28322–28327).
- Proposition 4.26 "Integral matrix graphs", p. 330 (line 16894); its proof forms the ultrafilter on a disjoint union
  of index sets and says limits along it are iterated limits (lines 16907–16909).

### Mathlib and Tau Ceti (pins)

Every filed range lands: Ultrafilter/Defs.lean 80–81 `Ultrafilter.eq_of_le`, 175–176 `Ultrafilter.map`, 183–184
`Ultrafilter.mem_map`, 267–269 `Ultrafilter.bind`; CountableInter.lean 216–219 the unnamed `Filter.map` instance;
Map.lean 173–179 `Filter.map_bind`, `Filter.bind_map`, 938–940 `Filter.eventually_bind`, 974–979 `Filter.bind_mono`;
Filter/Defs.lean 416–417 `Filter.Tendsto`; Curry.lean 72 `Filter.curry_le_prod`; Separation/Regular.lean 79–82
`RegularSpace`, 171–174 `exists_mem_nhds_isClosed_subset`; Neighborhoods.lean 146–148 `nhds_bind_nhds`, 357–359
`IsClosed.mem_of_tendsto`; Topology/Defs/Filter.lean 313–317 `WeaklyLocallyCompactSpace` with the exported
`exists_compact_mem_nhds`; Compactness/Compact.lean 137–144 `IsCompact.ultrafilter_le_nhds` (alias); Filter/Basic.lean
920–924 `Filter.Eventually.choice`; Logic/Function/Basic.lean 841–843 `Function.extend`, 864–866
`Function.Injective.extend_apply`; Category/Compactum.lean 151–155 `Compactum.join_distrib`, 347 `Compactum.lim_eq_str`;
Order/OrderClosed.lean 132–135 `le_of_tendsto`; TauCeti/Topology/Separation/Regular.lean 38–44
`Filter.Tendsto.tendsto_of_forall_tendsto`. Namespaces checked (Filter, Ultrafilter, Compactum, Function).

## Notes for the maintainer

- The family (Parts I–III and SlopeLawsAndMaximisersPartIII) is held by the operator for the December 25 re-plan
  (comments on #47924, #47956, #48028, #47931); expect this part's design to be held too (brief R1). The verdict does
  not depend on it.
- SlopeLawsAndMaximisersPartIII's design should add 1.1(b)(i) to its consumer list for this part (route of (1.4)).
- No suspicious instructions were found in the issue, the briefs, the fetched files or the pages read.
