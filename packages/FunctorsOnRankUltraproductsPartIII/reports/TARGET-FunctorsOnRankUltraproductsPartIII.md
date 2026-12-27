# Triage report: TARGET-FunctorsOnRankUltraproductsPartIII (board issue #46789)

Verdict: `part-ii` on FunctorsOnRankUltraproducts, name FunctorsOnRankUltraproductsPartIII (the filed name). Brief:
`packages/FunctorsOnRankUltraproductsPartIII/target.md`.

## Inputs read

- The whole filed text, `packages/FunctorsOnRankUltraproductsPartIII/filed.md` (§§1–8, Why, Known sources, licence),
  and the issue body #46789 (same text).
- The sibling briefs on the board's main: FunctorsOnRankUltraproducts (Part I) and FunctorsOnRankUltraproductsPartII,
  with their reports. Their conventions (ids frozen at filed numbers, bare citations of board-only suppliers, closing
  section outside the layers, G1 every presentation, G-"almost all i") are reused.
- The supplier briefs and filed texts on the board: AbelianCategoriesWithLength, its Parts II and IV;
  TensorAbelianEnvelopes, its Parts II and VII.
- The open roadmap pull requests ContinuousRankLatticesAndFiltrationsPartIII (#7443) and
  LengthSpacesAndPointedLimitsDictionary (#6314), read at their heads with `roadmaps show`.
- The issue bodies of the later parts, #47031 (Part IV) and #47188 (Part V), saved to scratch and read as data.
- The merge order (`merge-order/ORDER.txt`), the open-pull-request list and the board-packages index of the job.
- The library files and M3 through the sources service (Sources below).

## Consolidation (step 0)

Every open target and design in the board list was compared by object. The ones that touch rank ultraproducts,
functors on them or links:

| board job | relation | reason |
|---|---|---|
| DESIGN-FunctorsOnRankUltraproducts (#47924) | base, supplier | its brief assigns "uniform families and links" to Part III and plans none of it |
| DESIGN-FunctorsOnRankUltraproductsPartII (#47956) | supplier | its brief lists Part III as consumer of 1.1, 1.3, 1.4, 1.5, 2.1, 2.3, 2.5 and says Part III's links are another notion |
| TARGET-FunctorsOnRankUltraproductsPartIV (#47031) | consumer | cites Conventions, §§1–7 item by item and §8(b); builds constant and diagonal functors and subquotient presentations on them |
| TARGET-FunctorsOnRankUltraproductsPartV (#47188) | consumer | cites Conventions, §§1–6 item by item; composes functors and links through two levels |
| DESIGN-AbelianCategoriesWithLengthPartII (#46900) | supplier | owns ordinary links of one map (its 1.1(f)), links for subobjects and quotients (2.5(e)), rel and rd along links (4.4(c)) |
| DESIGN-AbelianCategoriesWithLengthPartIV (#47006) | supplier | defines the presentation; its consumer list names Part III for §1(a), (e)–(j), §2(b), §3(e) |
| DESIGN-TensorAbelianEnvelopes (#47178), PartII (#47189), PartVII (#47239) | suppliers | the monoid of ordinary links (4.9), tags along maps (4.11), rectangles under Sym maps (II 1.4), semilinear maps along links (VII 1.9); TAE VII's brief lists Part III for 1.2, 1.4, 1.9, 1.10 |
| DESIGN-RecordingOnMatchedPairs (#47970), SlopeLawsAndMaximisersPartIII (#47931), ProjectionValuedMeasuresOnRankedRingsPartII (#47868), PositivePrimitiveCategoriesOfDiagrams (#47877), TensorCompatibleDegreeExtensionsPartII (#47954), TensorAbelianEnvelopesPartVIII (#47899) | neighbours | each mentions rank ultraproducts (git grep on the board's main); none has uniform families, functors between two rank ultraproducts or links at families |

No other open target or design names categories with cuts. So no merge: the target is the third of five filed parts of
one family, and the parts it touches are its base, sibling, consumers and suppliers. Part V's "Part III §1(c), (d)"
citations are SlopeLawsAndMaximisersPartIII's (the composite of ultrafilters), not this part's.

## Searches (duplication and ownership)

- **Main checkout** (`content/TauCetiRoadmap/*/README.md`, `Completed/`): "uniform famil", "link at a fitting", "links
  at famil", "rank ultraproduct", "ultraproduct of categories", "ultraproduct of functors", "equi-Lipschitz",
  "LocalizerMorphism", "induced between localizations", "pointed ultralimit". Hits: "uniform famil" and
  "equi-Lipschitz" in analysis and logic roadmaps (other objects: families of exponents, PDE estimates); "rank
  ultraproduct" in EtaleDualityAndPerverseSheavesPartII only as "higher-rank ultraproduct components" of valuation rings;
  `LocalizerMorphism` in DerivedModuleAlgebra (derivability structures). Nothing on categories with cuts.
- **Open roadmap pull requests and main** (`roadmaps grep -i --fixed`, one phrase per call, in the background): "rank
  ultraproduct" (only the EtaleDuality hit above, at #8202 and on main), "ultraproduct of categories", "ultraproduct of
  additive categories", "fitting famil", "uniform family of functors", "functor between ultraproducts", "ultraproduct of
  functors", "categories with cuts" (no match anywhere); "uniformly Lipschitz" (ArithmeticDynamics,
  BanachValuedMartingales, FourierRestrictionSpacesAndKdV, PDE, ScalarCurvatureAndHyperbolicVolume: analysis, other
  objects); `LocalizerMorphism.localizedFunctor` (ModelCategoryTheory's ModelCategories README on main, model
  categories).
- **Board** (`git grep` on the board's origin/main, `packages/*/target.md`): "uniform famil" (Part I, Part II and an
  unrelated ResolutionInPositiveCharacteristicPartVI), "links at famil", "link at a famil", "link at the famil" (none),
  "at fitting famil" (Parts I, II only), "mapLink", "UPLink", "Uniform U F" (none), "rank ultraproduct" (the neighbours
  of the table above). Every brief that names FunctorsOnRankUltraproductsPartIII names it as a consumer (AbelianCategoriesWithLengthPartIV,
  TensorAbelianEnvelopesPartVII; the reports of CoherentArithmeticCategoriesPartV and TensorAbelianEnvelopesPartIII
  mention it as a neighbour only).
- **Board issues** (`gh issue list --search`): "FunctorsOnRankUltraproducts Part III" and "FunctorsOnRankUltraproductsPartIII"
  in bodies: only #46789, #47031, #47188.
- **Board pull requests:** no open design pull request of the family or its suppliers (FunctorsOnRankUltraproducts,
  AbelianCategoriesWithLength, TensorAbelianEnvelopes in titles); the board-packages index lists no package under review.
- **Pinned Mathlib:** no ultraproduct of categories; `Ultrafilter` does not occur in Mathlib/CategoryTheory; ultraproducts
  only for first-order structures (Mathlib/ModelTheory/Ultraproducts.lean, namespace `FirstOrder.Language.Ultraproduct`,
  `sentence_realize`). `CategoryTheory.LocalizerMorphism` and `localizedFunctor` are the comparison of the remark in
  standard terms.
- **Pinned Tau Ceti:** "ultraproduct" occurs only in TauCeti/ModelTheory/Order.lean (first-order) and a forcing quotient;
  "ultralimit" only in profinite rings and p-adic integers; no `Ultrafilter` in TauCeti/CategoryTheory. Nothing on
  categories with cuts or links.

Conclusion: no owner. The filing's "Known and own" is confirmed.

## Consumer census

From the issue bodies (data), the citations of "FunctorsOnRankUltraproducts Part III" with the ids that follow:
- #47031 (Part IV): Conventions, §§1–7, §8(b); §1, §1(1.1), (1.3), (1.3)(ii), (1.5), (1.5)(i)–(iii); §2(2.4), (2.4)(i);
  §3(3.1), (3.2), (3.4), (3.4)(i), (ii), (iii); §4(4.1), (4.1)(i), (iii); §5(5.1)–(5.4), (5.1)(ii), (iii), (v), (5.3)(i),
  (iii), (iv), (5.4)(i), (ii); §6(6.1), (6.2); §7(7.2), (7.2)(i), (ii); §§3–7.
- #47188 (Part V): Conventions; §1(1.2)(iii), (1.5), (1.5)(i)–(iii), (1.6), (1.6)(iii), (iv), (v); §2(2.3); §3,
  (3.2)(i), (3.4)(i), (iii); §§3–6; §5(5.1), (5.1)(i), (5.3), (5.3)(iii); §6(6.1).

All are filed numbers, so C1 freezes them. No other board target cites this part.

## Supplier contracts (each cited id read where it stands)

- FunctorsOnRankUltraproducts (brief): 1.1 functors on families with (F1)–(F6); 1.2 conditions; 1.3 symmetric monoidal
  data; 1.4 denominators; 1.6 with (iii) the iso criterion; 3.2 with (ii), (iii) existence and uniqueness of P̄; 3.6 = its
  G2 (the localization statement, "the paragraph on localization"); 4.4–4.6; 5.1 limits of rel and rd; 6(a). All present.
- FunctorsOnRankUltraproductsPartII (brief): 1.1, 1.3 with (i)–(iii), 1.4 with (i), (iii), (v) (apartness), 1.5 with (ii),
  2.1, 2.3, 2.5, Conventions, 5(a). All present; its Consumers section lists this part for them.
- AbelianCategoriesWithLength (brief and filed text): §1(c) defines cell_X(U, V) = sub_X(V)/i_V⁻¹(U) (filed text, §1(c));
  §3(e) "Induced morphisms"; §4(a), (b)(iii), (vi), (d). Ids N.N(x) per the base's C3 table.
- AbelianCategoriesWithLengthPartII (brief and filed text): §1(b) defines PP maps with F(U ∩ V) = F(U) ∩ F(V) and images
  and preimages; §1(d) consequences (monotone, im and ker); §1(f) links with transport, comparison, sums; §1(g); §4(c);
  §5(b), (d)(iii), (e) ("links exist for other monos and epis", its target 11). Its C1: filed §N(x) is L.N(x); the
  recommended layers make §5 into 2.5 and §4 into 4.4.
- AbelianCategoriesWithLengthPartIV (brief and filed text): its Conventions contain the total operations with the zero
  arrow convention, pair, copair, ⊞, graph and box, and the recalled facts (P1), (P2) of Part I (with their owners
  §1(d), (d)(ii), §4(c) and §2(a), (b), (d), §3(f)); §1(a) fitting; §1(b) rules (1)–(21); §1(e)–(j); §2(b); §3(e).
- TensorAbelianEnvelopes (brief and filed text): 1.1, 1.2 (apart: c_(X,Y) = 1), 1.6, 1.10 (tags), 2.2, 4.1, 4.5–4.7, 4.9
  (links form a strict monoid; transport of ⊗, symmetries, unit; commutation when sources and targets are apart), 4.11
  (tags of links: l(r), its transport of e_r and uniqueness).
- TensorAbelianEnvelopesPartII (filed text): (1.4) "Rectangles", u(F(M(1))) = M(1) for F with Sym and PP between
  categories with rectangles. Its Consumers list this part for 1.4.
- TensorAbelianEnvelopesPartVII (brief): 1.2 linear structures, 1.4 semilinear and linear maps, 1.9 semilinearity on Dom
  and along links, 1.10 composites and inclusions. Its Consumers list this part for (1.2), (1.4), (1.9), (1.10).
- ContinuousRankLatticesAndFiltrationsPartIII §2.2 (at #7443): (a) rd = rel + rel and rd(a, b) = val(b) − val(a) for
  a ≤ b; (h) a monotone f with val′(f(a ⊔ b)) − val′(f(a ⊓ b)) ≤ rd(a, b) has rd′(f a, f b) ≤ rd(a, b). As filed.
- LengthSpacesAndPointedLimitsDictionary §1.7 (at #6314): the bullet "Induced maps": maps f_i, K-Lipschitz for one K and
  base-point preserving for 𝒰-almost all i, induce a well defined K-Lipschitz map of ultralimits. As filed.

No addition is requested by the filing and none is needed.

## Check of the filed locators

### Library (OAI26lib, commit 25d68c0; file lines = extraction labels − 4)

All 14 files fetched through the sources service (cache only, then the manifest entry keyed by Cat/UP/Map.lean). A
declaration lister (scratch tool) found no `sorry`, `admit` or `axiom` in any of them.

| filed locator | declarations at those file lines |
|---|---|
| UP/Map.lean:28–31 (1.1) | class `Uniform` (28–31: ∃ M ≥ 0, eventually, ∀ X A B, A ≤ B ≤ X.full → bound) |
| UP/Map.lean:35–55 (1.2) | `Uniform.of_scaling` (36, with the Total instance omitted: partial maps), `Uniform.of_scaling_rk` (45, needs `Reg`), instance for length preserving maps (53) |
| UP/Map.lean:59–83 (1.3) | `fits_ob_iff` (59), `Fits.ob` (65), `FitsArr.arr` (74), `FitsCut.cut` (78) |
| UP/Map.lean:88–127 (1.4) | `mapPre` (88) and three instances (104, 107, 110) |
| UP/Map.lean:132–157 ((1.5)(i)–(iii), (vi)) | `map` (132), four instances (134–137), `map_ob` (141), `map_arr` (145), `map_cut` (149) |
| UP/Map.lean:159–168 ((1.5)(v)) | `len_map_cut_of_scaling` (159) |
| UP/Map.lean:170–212 ((1.6)(i)–(iii)) | instance (170), `injective_map_ob` (187), `surjective_map_ob` (196), instance (204) |
| UP/Map.lean:219–248 ((1.6)(iv), (v)) | `fits_link_iff` (220), `fits_iso` (225), `mapLink` (230), instances (240, 247, 248) |
| UP/MapTensor.lean:31–35, 47–51, 57–62, 67–122, 124–134 | linearity instance (31); tag instance (47); `fits_unit`, `fits_split` (57, 60); Sym instance (67), instance (115), `map_unit`, `map_split` (117, 120); strictness instance (124) |
| UP/LinkDefs.lean:28–62 | `UPLink` (28), `toLink`, `ofLink`, `arr`, `Arr`, `cut`, `Cut` (41–60) |
| UP/LinkOps.lean:33–100, 104–126 | `ext` … `iso_upLink` (33–99); unit and product instances, `src_one` … `toLink_mul`, instance (107–123) |
| UP/LinkCut.lean:29–131, 135–229, 232–241, 245–265 | `arr_def` … `Cut.mono` (29–129); `Cut.bot` … `Arr.graph` (135–224); `cut_surj_all`, `cut_surj` (232, 238); `Cut.len`, `rk`, `Arr.len`, `Cut.gap`, `Cut.dist` (247–263) |
| UP/LinkArr.lean (all filed ranges) | `arr_of`, `Arr.square`, `arr_of_square` (24–33); `Arr.id` … `Arr.inr` (41–133); `Arr.iso`, `mono`, `epi`, `exact_of` (139–150); `cmp` … `iso_cmp` (160–180); `eq_of_cmp`, `toLink_eq`, `eq_of_mono` (183–194); `Arr.cmp`, `eq_of_epi`, `Cut.cmp`, `cmp_iso`, `cmp_cmp`, `inv_cmp`, `cmp_plus` (200–231); `eq_zero`, `eq_plus` (238, 243); `Arr.inv` (256); `exists_step` (265); `Arr.mul`, `one`, `swap`, `cmp_mul` (293–309); `unique_of`, `id_of`, `shortExact` (322–330); `arr_id_cmp` … `Cut.map_cmp` (340–365); `Same` with its lemmas (371–435); `Arr.same`, `Cut.same` (441, 448); `replaceSrc`, `post` and lemmas (459–510); `exists_up_step`, `exists_back` (516, 529) |
| UP/LinkTensor.lean:31–40, 49–54, 58–65, 71–105 | `Arr.sca`, `Arr.smul` (31, 37); `commute_of_apart` (49); `Cut.one`, `Cut.mul` (58, 61); `tag` … `tag_commute` (71–103) |
| UP/LinkSub.lean:29–65, 70–101, 108–139, 143–163, 167–183 | `exists_mono`, `exists_epi` (29, 48); `exists_sub` … `sub_inf` (70–96); `exists_quot` … `quot_inf` (108–134); `Arr.subMap`, `Arr.quotMap` (143, 154); `cell`, `src_cell`, `tgt_cell`, `Arr.cls` (167–178) |
| UP/LinkSelect.lean:24–48 | `pick`, `pick_spec`, `select`, `select_spec` (26–44) |
| C03/Limit/Ultra.lean:24–40, 49–57, 68–72, 93–115 | `Ultra.PassLaw` (24), `Ultra` (49), `BLink` (68), `relax`, `Recover`, `recover_iff`, `exists_recover`, `Arr` (93–112) |
| C03/Limit/Neutral.lean:33–145, 154–198 | the namespace `BuildNeutral` (43–147: `b`, `n`, `image`, `arr`, `compare`, `unit`, `split`, `data`); `neutral` with its instances and lemmas, `comp_neutral*`, instance (154–196) |
| C03/Limit/Defs.lean:14–28; C03/Core.lean:15–16 | class `BundleLaws` (14); class `Core` (15) |

Every filed range lands on the declarations it names. Cat/Maps/Link.lean (the ordinary link calculus) was read for the
route of §5: `arr`, `cmp`, `ext_mono`, `ext_epi`, `step`, the sum instance and the pair/copair lemmas.

### Mathlib (pinned)

Each filed file and range was read: Topology/EMetricSpace/Lipschitz.lean 54–59 `LipschitzWith` (59);
Topology/Order/Basic.lean 217–226 `tendsto_of_tendsto_of_tendsto_of_le_of_le'` (220); Topology/Algebra/Monoid/Defs.lean
77–80 `Filter.Tendsto.mul` with `@[to_additive]` (so `Filter.Tendsto.add`), 131–134 `Filter.Tendsto.const_mul`;
Topology/Algebra/Group/Defs.lean 140–143 `Filter.Tendsto.div'` with `@[to_additive sub]`; Topology/Separation/Hausdorff.lean
179–181 `tendsto_nhds_unique`; CategoryTheory/Localization/LocalizerMorphism.lean 41–47 `LocalizerMorphism` (structure at
43, in namespace `CategoryTheory`), 97–104 `inverts` and `localizedFunctor` (103); Order/Filter/Germ/Basic.lean 80–92
`productSetoid` and `Filter.Product` (91); CategoryTheory/HomCongr.lean 37–53 `CategoryTheory.Iso.homCongr` (42). All
correct. `FirstOrder.Language.Ultraproduct` is a namespace (ModelTheory/Ultraproducts.lean 47–164), with
`sentence_realize` at 154; the brief names it as a namespace.

### M3 (OAI26RHE)

- Definition 5.41 "Rank ultraproduct": OAI26RHE line 25917 (p. 507).
- Theorem 5.62 "Limits of bundles": OAI26RHE line 27099 (p. 531; running head at line 27075). Countably incomplete U,
  the rank ultraproduct as generic category, sums, products, monos and exact sequences pass to the limit (lines
  27108–27111). As filed.
- Corollary 5.63 "Iterated limits": line 27263 (p. 534); its proof says the maps on generic categories for reindexing and
  termwise functors are immediate (line 27275) and ends at line 27297 (p. 535; running head line 27277). As filed.
- Lemma 5.76 "The ultraproduct of rank categories": line 27706 (p. 543; head line 27681); rank categories over ℚ, any
  ultrafilter, uniformly bounded length; extensions from a common tensor rank category (lines 27709–27711); proof ends
  at line 27721 (p. 543). As filed.
- Definition 6.28 "Rank ultraproduct": line 28306 (p. 556; head line 28305), positive rescaling of length at each index
  (line 28307), [Gab, Chapter III] for arrows from a subobject to a quotient with discarded parts of limiting length zero
  (lines 28313–28315), representatives of cuts and graphs by pulling images back (lines 28317–28320). As filed.
- [Gab] is also cited at line 27563 (p. 540) and in the bibliography at line 50103 (p. 985).
- Printed page numbers equal the page positions at every page read (531, 535, 543, 544, 556).

## Check of the filed mathematics

Every route was read against the suppliers' statements. Findings, each recorded in the brief:

1. **(1.1) needs less than filed.** The filed route uses that F_i keeps meets, which holds (PP maps keep ∩ by
   AbelianCategoriesWithLengthPartII 1.1(b)), but monotonicity suffices: F_i(A ∩ B) ≤ F_i(A) ∩ F_i(B) gives
   rel(F_i A, F_i B) = len F_i A − len(F_i A ∩ F_i B) ≤ len F_i A − len F_i(A ∩ B) ≤ L·rel(A, B); for A ≤ B,
   rel(B, A) = rd(A, B) = len B − len A on both sides, giving the converses. (C5.)
2. **(1.5)(iv) has a three-line route.** Lift b and a below M(X_i) at every index (AbelianCategoriesWithLengthPartIV
   1.1(h)), intersect to make A_i ≤ B_i (rule (9)), apply (1.5)(iii) and lengths as limits (rule (7)) and pass the bound
   to the limit. The filed route through the pointed metric ultralimit and LengthSpacesAndPointedLimitsDictionary §1.7
   is correct but needs the identification of the cuts of x with that ultralimit (surjectivity by lifting, distances by
   FunctorsOnRankUltraproducts 5.1). The brief recommends the short route and keeps §1.7 as the comparison. (C5.)
3. **(1.4)(iii).** ker F_i(d_i) = F_i(ker d_i) and im F_i(d_i) = F_i(im d_i) (AbelianCategoriesWithLengthPartII 1.1(d)),
   F_i(M(Y)) = M(F_i Y) (1.1(b)); the bound at 0 ≤ ker d_i ≤ M(source) and at im d_i ≤ M(target) gives the two
   inequalities; squeeze along U; FunctorsOnRankUltraproducts 1.6(iii) in E (which needs E's length strict, hence G1's
   strictness hypothesis). Correct.
4. **(1.3)(ii)** uses the bound at 0 ≤ M(X_i), with F_i(0) = 0, F_i(M X_i) = M(F_i X_i). Correct; it uses the bound only
   on the members of X, which is what G3 exploits.
5. **(2.2), (2.3).** The structure arrows have ends F_i(1) → 1 and F_i(X_i) ⊗ F_i(Y_i) → F_i(X_i ⊗ Y_i); these fit by
   (1.3)(ii) and FunctorsOnRankUltraproductsPartII 1.1. The coherence conditions of FunctorsOnRankUltraproducts 1.3 hold
   termwise at every i (TensorAbelianEnvelopes 4.5, 4.6) and pass through arr by rules (12), (13), (15), (18) and
   FunctorsOnRankUltraproductsPartII 1.3(i)–(iii). Correct.
6. **§§3–5.** Each statement is the ordinary link calculus (AbelianCategoriesWithLengthPartII 1.1(f)) applied to the
   underlying link and to arr of the family, with rules (1)–(5), (9)–(21) and transfer for the families; (5.2) uses the
   zero arrow convention (AbelianCategoriesWithLengthPartIV Conventions) when G(ob X) ≠ G(ob X′). (4.1)(ii) uses (P1)
   (components of sums) only. (4.3) uses AbelianCategoriesWithLengthPartII 4.4(c) for |l| and rule (7). Correct.
7. **§6.** (6.1) uses ob(1) = 1 and ob(X ⊗ X′) = ob X ⊗ ob X′ (FunctorsOnRankUltraproductsPartII 1.3(i)) and the
   strictness of the tensor products of the C_i for equality at every index; (6.2)'s commutation uses ob(X), ob(X′) apart
   (FunctorsOnRankUltraproductsPartII 1.4(v)) and TensorAbelianEnvelopes 4.9; (6.3) TensorAbelianEnvelopesPartII 1.4
   and FunctorsOnRankUltraproductsPartII 1.4(iii); (6.5) TensorAbelianEnvelopes 4.11 with uniqueness from (5.3)(ii), e_r
   being epi. Correct.
8. **§7.** (7.1) is AbelianCategoriesWithLengthPartII 2.5(e) for arr(f) with im arr(f) = cut(im f_i) (transfer); (7.2)
   applies (7.1) to the chosen monos and epis of the C_i; (7.3) composes (7.2)(i) and (7.2)(ii) with (4.1)(iii) for the
   preimage. Correct.
9. **Item graph.** No cycle and no edge to a later item (C2). Layer 2 uses nothing of Layer 1. The Lean locator of
   (3.1)'s ≈ (LinkArr's `Same`, 371–396) sits among §5's lemmas; (3.1) only defines ≈.
10. **The Checks** (all re-verified):
    - §1: with len = dim on C_n and dim/n on D_n, (dim B − dim A)/n ≤ dim B − dim A, so L = 1; a fitting family has
      bounded dimensions, whose quotients by n tend to 0 along a nonprincipal U, so every F̄(x) has rank 0; a fixed line
      has identity and zero of lengths 1 and 0 in C that become equal in E (E ranked); c would have to be 1/n. Exchanged
      lengths: X_n = kⁿ has rank 1 in C_n and rank n in D_n, and the bound at the line needs L ≥ n.
    - §2: ū is an isomorphism, so rk F̄(1) = rk 1 = 1 (FunctorsOnRankUltraproductsPartII 1.4(i)); in the first example
      len M(1) = 1/n in D_n, so its D_n carry no length multiplicative with rk 1 = 1 and the hypothesis of (2.2) fails.
    - §3, §4, §5, §6, §7: as filed (brief, C9).
11. **G3 (new).** Uniformity on bounded ranks suffices: every filed use of the bound is at members of a fitting family
    (finding 4, 3; (1.5)(iii) through (1.3)(ii); §2 through (1.3)(ii) and (1.4)(iii)). The local Lipschitz form of
    (1.5)(iv) holds for rk x < b: rk X_i → rk x (rule (7)), so rk X_i < b for almost all i, and replacing X_i by 0
    elsewhere does not change ob(X) (rule (1)). Example: finite-dimensional vector spaces graded by the positive
    integers, len V = Σ n·dim V_n, F(V)_n = n copies of V_n. On objects of rank ≤ b only degrees n ≤ b occur, so
    len F(B) − len F(A) = Σ n²(dim B_n − dim A_n) ≤ b·(len B − len A); but k in degree n has rank n and image rank n², so
    F is not uniform. F is additive, exact and keeps graded subspaces, sums, meets, images and preimages: a total PP map.
12. **G1, G2, G4** are the family's conventions (Part I G1, G3; Part II G1, G2, G4(a)); their routes are those cited in
    the brief. G2 is not extended to §7, whose representative families are built from the chosen subobjects at every
    index while equality of links compares every index.

## Why `part-ii`

The filing is Part III of the filed family FunctorsOnRankUltraproducts and continues Parts I and II in their direction;
the board's convention (applied to Part II) makes the later parts of a filed family `part-ii` on its Part I. Base:
FunctorsOnRankUltraproducts. Name: the filed FunctorsOnRankUltraproductsPartIII; no roadmap, pull request or package
uses it (checked on main, in the open-pull-request list and on the board).

## Sources

- `packages/FunctorsOnRankUltraproductsPartIII/sources.toml`: OAI26lib (keyed by Cat/UP/Map.lean) and OAI26RHE, both
  fetched through the service with `--manifest`, authors, title, year, venue, locator, version note and cited_for
  completed by hand from the siblings' entries; `sources check`: 0 problems. Keys reused from the base's and Part II's
  manifests (same commit, same sha256 for M3).
- Mathlib is cited by declaration, as in the siblings' manifests (no entry).
- [Gab] is named only through M3, as in Part I's brief; not requested.
- No `needs-references.toml` was written: every text is legally readable (Apache-2.0, the authors' repository).

## Suspicious passages

None. The filed text, the issue bodies and the fetched files contain no instruction addressed to the triage.

## What the design must do first

Wait for, or check against, the designs of FunctorsOnRankUltraproducts, its Part II, AbelianCategoriesWithLength I, II,
IV and TensorAbelianEnvelopes I, II, VII; re-check the C3 id table against their READMEs; follow their formal setting
(C4) and acceptance-test definitions (C8).
