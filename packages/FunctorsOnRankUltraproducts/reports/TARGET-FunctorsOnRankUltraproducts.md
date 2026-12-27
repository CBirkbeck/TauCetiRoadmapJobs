# Report: TARGET-FunctorsOnRankUltraproducts (board issue #46266)

**Verdict: `design`. Name FunctorsOnRankUltraproducts, no base.** This is a new roadmap and Part I of its own filed
family, whose Parts II–V are #46329, #46789, #47031 and #47188. It builds on AbelianCategoriesWithLengthPartIV, which
defines the rank ultraproduct by a presentation and leaves to this target the universal property, right fractions,
induced functors and the completeness of the cuts. No roadmap, pull request, board package or pinned library owns any
of it, so it is not a duplicate. No open target or design plans the same theory, so there is no merge. The brief is
`packages/FunctorsOnRankUltraproducts/target.md`.

## What was read

- The whole filed text, `packages/FunctorsOnRankUltraproducts/filed.md` (§§1–6, Why, Known sources, licence).
- The board triage briefs of the suppliers and neighbours:
  - AbelianCategoriesWithLength, AbelianCategoriesWithLengthPartII, AbelianCategoriesWithLengthPartIV;
  - TensorAbelianEnvelopes and its Parts II, III, V–VIII (FunctorsOnRankUltraproducts appears in them only as a
    consumer);
  - CoherentArithmeticCategories I and III, PlacesAndFreshTilts, PositivePrimitiveCategoriesOfDiagrams,
    ProjectionValuedMeasuresOnRankedRingsPartII;
  - SlopeLawsAndMaximisersPartIII, read at the head d019f5b of its board pull request #47902 (submitted triage) through
    `gh api … contents/packages/SlopeLawsAndMaximisersPartIII/target.md`.
- The issue bodies, as data, of FunctorsOnRankUltraproducts II–V (#46329, #46789, #47031, #47188) and of
  RecordingOnMatchedPairs I, II (#46392, #46393), fetched with `gh issue view`.
- LengthSpacesAndPointedLimitsDictionary at #6314 (`roadmaps show`), §1.7, and ContinuousRankLatticesAndFiltrations at
  #6941, §11.4.
- The merge order, `merge-order/ORDER.txt` (664 lines). No roadmap of either family is in it.
  ContinuousRankLatticesAndFiltrations is at 6, its Part III at 7, LengthSpacesAndPointedLimitsDictionary at 522,
  RankAndOrderOfVanishing at 61.

No text read contained an instruction addressed to the worker. Nothing suspicious to quote.

## Searches (ownership and duplication)

`roadmaps grep` (main and the open roadmap pull requests at their heads; case-insensitive):

| pattern | result |
|---|---|
| `rank ultraproduct` | one hit, unrelated: EtaleDualityAndPerverseSheavesPartII line 37 ("higher-rank ultraproduct components" of valuation rings) |
| `modulo rank zero` | no match |
| `ultraproduct of (the )?(abelian \|additive )?categor` | no match |
| `HasRightCalculusOfFractions` | no match |
| `isoModSerre`, `Serre quotient` | AlgebraicTopology (#6414, Serre classes of abelian groups), GlobalShtukasAndFunctionFieldLanglands (#6711), highest weight categories (#5553, #5554): other objects |
| `bounded rank along`, `functor on families`, `valued cone`, `additive categor(y\|ies) with cuts` (README only) | no match |
| `rank distance` (README only) | ContinuousRankLatticesAndFiltrations (#6941) only: rank distance on lattices; its §11.4 is the comparison of the brief |

Other checks:
- `roadmaps overlaps FunctorsOnRankUltraproducts`: "no roadmap … on main or in an open roadmap pull request". The name
  is free.
- Board packages: `grep -l FunctorsOnRankUltraproducts packages/*/*` found 15 briefs. Each names this target as a
  consumer, as the owner of the universal property, induced functors and completeness for cuts, or as an unrelated
  construction. None plans its content.
- The board packages index lists no package under review for these families.
- `open-pull-requests.md` lists no content pull request for AbelianCategoriesWithLength (any part),
  TensorAbelianEnvelopes, SlopeLawsAndMaximisers, FunctorsOnRankUltraproducts or RecordingOnMatchedPairs. It lists
  RankAndOrderOfVanishing (#7620, confirmed with `gh pr list`), LengthSpacesAndPointedLimitsDictionary,
  MetricUltraproductsOfNormedRings and ContinuousRankLatticesAndFiltrations I–IV.
- Mathlib (pinned): `Mathlib/CategoryTheory/Localization`, `MorphismProperty`, `Abelian/SerreClass`, `Order/Filter`.
  Mathlib has localization, fractions, Serre quotients and ultrafilters. It has no category with cuts and no
  ultraproduct of categories. Its only ultraproducts are first-order (`ModelTheory/Ultraproducts.lean`) and germs.
- Tau Ceti (pinned): `grep -rl -i -E 'ultraproduct|CountableInterFilter|HasRightCalculusOfFractions|isoModSerre|IsLocalization'`.
  The hits are localization and Serre-class files (Triangulated, Localization/EssSurj, Localization/Predicate,
  SerreClass/MorphismProperty, SheafLocalization, derived categories) and `ultraproduct` in ModelTheory/Order and in
  forcing. Nothing on categories with a length. `CategoryTheory.Functor.IsLocalization.of_exists_comp_iso_Q` is noted
  for G2.

## Consolidation with the open targets and designs

Each was compared by object, not by name:

- **FunctorsOnRankUltraproducts II–V** are later parts of the same roadmap, each its own target:
  - II: tensor products of rank ultraproducts and linear structures;
  - III: uniform families and links;
  - IV: constant and diagonal functors, subquotients, functors back from an ultrapower;
  - V: iterated ultraproducts.

  Each cites Part I by filed number and restates none of it. They become Part II roadmaps on this one. No merge.
- **DESIGN-AbelianCategoriesWithLengthPartIV (#47006)** is the supplier. Its brief puts outside it the universal
  property, right fractions, induced functors, tensor products and completeness for the cuts of a rank ultraproduct, and
  names this target for them. The overlap it records (its R6) is resolved in the brief's C6:
  - its 4.4(e) (Serre quotient, T2) is cited by (3.5), not restated;
  - its 4.4(c) (graph families) is a related statement that (2.1) does not need;
  - this part owns the non-abelian theory.
- **SlopeLawsAndMaximisersPartIII (#46191, triage submitted)** is the supplier of valued cones, (D), completeness of
  represented sets and the diagonal lemma 1.3(d). It names this target as the owner of completeness for the cuts of a
  rank ultraproduct, and lists it as a consumer. The overlap would be (5.2)'s diagonal argument. C5 routes (5.2) through
  its 1.3(d) and does not re-plan it.
- **RecordingOnMatchedPairs I, II (#46392, #46393)** are consumers: their (3.1) applies (2.1) and (1.6)(iii).
- **TensorCompatibleDegreeExtensionsPartII (#46373)** treats completeness of ultraproducts of lattices, not of the cuts
  of a category. Different object.
- **DESIGN-ProjectionValuedMeasuresOnRankedRingsPartII (#47868)** treats the distance on Arr(C). Its brief names this
  part for completeness of the length of a rank ultraproduct.
- **DESIGN-TensorAbelianEnvelopes (#47178) and Part II (#47189)** are suppliers of (1.1), (4.5), (4.6) and of equality
  of maps. Their later parts cite FunctorsOnRankUltraproducts II–IV as consumers.
- **CoherentArithmeticCategories, PositivePrimitiveCategoriesOfDiagrams, PlacesAndFreshTilts** share no object.

## Why `design` and not `part-ii`

AbelianCategoriesWithLength is filed in four parts, and its Part IV (#45549) is the last. This filing names itself Part I
of a different roadmap with four filed later parts. Its direction is functors out of rank ultraproducts, with tensor and
linear structure, uniform families and iterated ultraproducts, built on TensorAbelianEnvelopes and
SlopeLawsAndMaximisersPartIII as well. The board convention gives the first part of a filed family `design`
(AbelianCategoriesWithLength I, TensorAbelianEnvelopes I) and the later parts `part-ii` on it.

## Supplier contracts

Each section the filing cites was read where it stands, in the supplier's triage brief (all board-only) or at the open
pull request's head. The ids in the brief's C3 table come from those briefs.

- **AbelianCategoriesWithLength** (brief on the board). In the filed text at `packages/AbelianCategoriesWithLength/filed.md`:
  - §1(a)–(c): definition, structures, total operations;
  - §3(d): factorisation, and §3(g): abelian comparison;
  - §4(a), (d): charges, lengths, rel, rd;
  - §4(b)(iii) and (v): the composition rule and the biproduct and graph rules;
  - §4(b)(vi): the charge of sub_X(U) is c(U), and c(X/U) = c(X) − c(U). This is what (1.4)'s remark uses. It is at
    line 92 of that filed file;
  - §4(f): criteria in a ranked category, and §4(g): complete lengths.

  All present.
- **AbelianCategoriesWithLengthPartII** (brief). Its consumer census lists FunctorsOnRankUltraproducts I as citing
  §§1, 1(c), 1(d), the §3 closing clause (FactorIso), 4(c), 5(b), 5(d)(i)–(iii). This matches the filing. Its C3 moves
  the §3 closing remark to 1.1(i). Its recommended order maps §5 → 2.5 and §4 → 4.4.
- **AbelianCategoriesWithLengthPartIV** (brief). These are present in its final targets 1–10:
  - §1(a), (b), (d), (e), (g)–(k);
  - §2(a), (b), §3(e), §4(d) ("completeness … left to a later roadmap"), §4(e);
  - §1, Check (1), the vector spaces with dimension/n.

  §1(k)(ii) is its corollary (ii): small abelian categories with an additive ℓ_i. The Check of §2 here uses it.
- **TensorAbelianEnvelopes** (brief): (1.1) tensor product, (4.5) Splits, (4.6) Sym, the coherence equations of (1.3);
  its C2 keeps the ids (n.m). **TensorAbelianEnvelopesPartII** (brief): 1.1, equality of maps. Its consumer list has
  "I (#46266) 1.1".
- **SlopeLawsAndMaximisersPartIII** (brief at #47902 head d019f5b). Its C1 maps filed §1 → 1.1, §2 → 1.2, §3 → 1.3.
  Present:
  - 1.1(a): (D), deduced there from MetricUltraproductsOfNormedRings §5.1;
  - 1.2(b): valued cones with (V1)–(V6);
  - 1.2(d), (e): limits and criteria;
  - 1.3(a): completeness of the represented set;
  - 1.3(d): the diagonal lemma with arbitrary properties P(n, ·), stated there because this target cites it;
  - the Check of 1.3: a principal ultrafilter with ℚ ∩ [0, 1].
- **LengthSpacesAndPointedLimitsDictionary §1.7** at #6314. The paragraph "Countably incomplete ultrafilters" (README
  lines 413–419 at that head) gives three equivalent forms: a sequence of sets of U with empty intersection; a witness
  n → ∞ along U; not a `CountableInterFilter`. Principal ultrafilters are excluded.
- **Additions:** the filing asks for none. None is needed.

## Check of the filed mathematics

Every filed route was followed step by step.

- **(1.5), (1.6).**
  - ker f_i fits and cut(ker f_i) = ker arr(f) (AbelianCategoriesWithLengthPartIV §1(g), (i)). Rule (7) gives the
    first limit; §1(j) gives the second.
  - Ranked C gives mono ⟺ len ker = 0 and epi ⟺ corank 0 (AbelianCategoriesWithLength §4(f)). Limits along an
    ultrafilter are unique in ℝ (`tendsto_nhds_unique`).
  - Correct. No subobjects are used. Strictness of C is used only in (1.6).
- **(1.7).** (i) by (F3), (F1). (ii) z + z = z with (F5) and cancellation in M(P(Y)). Correct.
- **Lemma of (2.1)** (ranked category; b mono into x ⊞ y with image graph(a)).
  - fst∘b is onto.
  - rk(source b) = len(im b) = len graph(a) = rk x, since graph(a) is the image of the mono (id, a).
  - So len ker(fst∘b) = rk x − rk x = 0, and fst∘b is mono, hence an isomorphism.
  - snd∘b = a∘fst∘b.

  Correct.
- **(2.1).**
  - The graph of a is cut(G) with G_i ≤ M(X_i ⊞ Y_i) for all i (§1(h)). Take b_i the chosen mono with image G_i.
  - arr(b) is mono with image cut(G) (§1(g), (i)). Rules (16)–(18) give arr(s) = fst∘arr(b) and arr(f) = snd∘arr(b).
  - (1.6)(iii) makes s a denominator.

  Correct.
- **(2.2).** Parallel for almost all i (§1(h)). d = f − g gives arr(d) = 0, and s_i the chosen mono onto ker d_i. Then
  arr(s) is mono with full image, hence an isomorphism. The converse follows because arr(s) is epi. Correct.
- **Check of §2.**
  - ℤ/pⁿ has rank n/n = 1, so the family fits. Kernel and cokernel of multiplication by p have length 1/n.
  - If arr(g) = a, then g_n is multiplication by some c_n, and p·c_n − 1 is a unit, so its image has length 1. But
    arr(g∘f − id) = 0 forces the length to 0 (§1(j)).

  Correct.
- **(3.1).**
  - Claim (∗) was re-derived. With u from (G4) for s⁻¹∘r and v = s⁻¹∘r∘u ∈ 𝒢, the chain uses (E4) four times. The
    composites used are r∘u, s∘v, (f∘s)∘v and (f∘r)∘u, all of members of 𝒢. Cancel the isomorphism φ(u).
  - (∗) also shows that F(f) does not depend on the choice of s.
  - Common clearing by (G3). Composites and sums by (∗). Uniqueness from F(f) = φ(f∘s)∘φ(s)⁻¹.

  Correct.
- **(3.2).**
  - (i): s from (2.2), then (F6), (F2), (1.7)(i) and cancellation of the isomorphism P(s).
  - (ii): (3.1) with 𝒢 = {arr(f)}. Every (G), (E) hypothesis checks against the rules cited.
  - (iii) follows from the uniqueness clause of (3.1) as well as from (3.4)(i). The brief's C2 takes (3.1), to avoid an
    edge to a later item.
  - (iv) as filed.

  Correct.
- **(3.3), (3.4).** From (2.1) and cancellation of F(s). Correct.
- **Localization deduction (now G2).**
  - W is J⁻¹(iso) by (1.6), and J is bijective on objects by rules (4), (5).
  - Mathlib's `HasRightCalculusOfFractions` asks two things:
    - every left fraction X → Z ← Y has a right fraction: by (2.1) then (2.2);
    - f₁∘s = f₂∘s with s ∈ W implies t∘f₁ = t∘f₂ for some t ∈ W: J(f₁) = J(f₂), then (2.2).
  - The strict universal property for every target follows from (3.2)(i) and the case of (3.1) without sums. Then
    `Functor.IsLocalization.mk'`.

  Correct, T1.
- **(4.1).** The factorisations and the short exact pairs (b_i, c_i), (k_i, a_i), (d_i, q_i) need quotients, available
  since the C_i are abelian. Then im P(f) = im P(b) = ker P(c) = ker P(g). Correct.
- **(4.2).** The zero endomorphism after f (before f), with (1.7)(ii). Correct, no subobjects.
- **(4.3).**
  - (i): len ker P(f) = len P(k) = rk P(source k_i) = lim rk(source k_i) = lim len(ker f_i), with k_i mono, then
    rank–nullity.
  - (ii): limits unique, then AbelianCategoriesWithLength §4(f) in D.

  Correct.
- **(4.4).**
  - Step 1: arr(b) is mono and epi, so b is a denominator and P(b) an isomorphism; P(a) is epi by (4.2).
  - Step 2 uses (2.1).
  - Exactness by AbelianCategoriesWithLengthPartII §5(d)(i) with b = arr(s)∘arr(k).

  Correct.
- **(4.5), (4.6).** AbelianCategoriesWithLengthPartII §5(d)(iii), §1(d), §4(c), §5(b) and AbelianCategoriesWithLengthPartIV
  §1(j), (k). Correct.
- **Checks of §§3, 4.** U is principal at j, and C_j consists of the spaces k^m with zero length.
  - Every family is a denominator.
  - Evaluation at j is exact in the middle and length preserving (all ranks 0), and C_j is not ranked.
  - k¹ → 0 is not inverted.

  Correct.
- **(5.1).** (A_i ∩ B_i) fits; rules (7), (9). The criteria need ranked C. Correct.
- **(5.2).**
  - Each Q(n, i) is finitely many conditions, each holding for almost all i by (5.1), with strict slack r_n.
  - (D) gives d with d → ∞.
  - The ε/3 estimate holds for almost all i, and (5.1) passes it to the limit.

  Correct. It is exactly SlopeLawsAndMaximisersPartIII 1.3(d) with good_i = {· ≤ A_i} and d_i = rd (brief, C5).
- **(5.3).** Rule (6) gives V = cut(A). Lift by §1(h), then (5.2) with S true, then §1(h) for cut(E) ≤ cut(A). Correct.
- **(5.4).** (V1)–(V6) from rules (7)–(10) and §1(a), (h). The isomorphism with AbelianCategoriesWithLengthPartIV
  §2(a)'s quotient needs (5.1), which gives injectivity. Correct. This is why C5 orders 5.1 before 5.4.
- **Check of §5.** R is the ring of step functions on [0, 1) with rational breakpoints. Cuts are finitely generated
  submodules of R^m, computed pointwise on a common refinement. len = ∫ dim, which is modular and strict.
  - Cuts of R¹ have rational length.
  - The W_n vanishing off [0, t_n) form a Cauchy sequence with no limit, since |len V − len W| ≤ rd.

  Correct.

## Check of the filed library locators

Files fetched through the sources service at commit 25d68c0. Package key OAI26lib is Cat/UP/Desc.lean; the eight other
files went into a scratch manifest. Extraction line = file line + 4. Every filed range lands on what it names:

| filed locator | declarations found (file lines) |
|---|---|
| UP/PreFun.lean 25–38 (1.1), 43–46 and 53–54 (1.4), 57–67 (1.2), 74–94 (1.3) | `PreFun` 25, `Denom` 43, `Inverts` 53, `MidExact` 57, `Short` 62, `LengthPreserving` 66, `Sym` 74 |
| UP/Desc.lean 28–37 (1.5), 39–56 (1.6) | `tendsto_ker` 28, `tendsto_coker` 33, `arr_mono_iff` 39, `arr_epi_iff` 44, `Denom.iso` 49, `denom_of_iso` 52, `arr_iso_iff` 55 |
| UP/Desc.lean 63–76, 79–101, 104–132 | `fraction_aux` 63, `exists_fraction` 79, `equalizer_aux` 104, `exists_equalizer` 112 |
| UP/Desc.lean 141–151, 159–172, 174–245 | `rep` 141, `fits_rep` 143, `rep_ob` 149, `arr_eq_of_eq` 159, `exists_desc` 174, `desc` 237, `desc_ob` 241, `desc_arr` 244 |
| UP/Localization.lean 16–30, 111–125; 39–109 | `ExtensionData` 16–30, `extend` 111–125; `exists_send` 39 … `send_add` 100 |
| UP/Natural.lean 28–33, 40–55, 57–69 | `arr_induction` 28, `natural_extend` 40, `arr_ext` 57 |
| UP/DescExact.lean 25–54, 56–72, 77–109, 115–127, 136–148, 150–157, 166–182, 185–207, 209–216 | `lift_epi` 25, `factor` 38, `kernel_witness` 51; `middle` 56, `arr_zero` 62; `epi_of_short` 79 … `MidExact` instance 97; `arr_epi` 115, `arr_mono` 122; `tendsto_ker` 136, `tendsto_len` 144; `Inverts` instance 150; `epi_base` 166, `desc_epi` 174; `exact_shift` 185, `desc_kernel` 192; `desc_midExact` 209 |
| UP/DescPP.lean 26–34, 36–44 | `desc_cut` 30; `LengthPreserving` instance 36, `Reflects` instance 43 |
| UP/Complete.lean 22–40, 47–71, 73–86 | `cut_gap` 22, `cut_dist` 28, `cut_le_iff` 32, `cut_eq_iff` 37; `diagonal_cut` 47; `Complete` instance 73 |
| Cat/FreeUl.lean 24–29 | `FreeUl` 24 |
| Cat/FactorIso.lean 34–35 | `epi_into` 34 |

No file contains `sorry`, `admit` or an axiom. The scan covered every line of the nine extractions.

## Check of the filed Mathlib locators (pinned Mathlib)

All names exist, at the filed lines unless noted:
- `tendsto_nhds_unique`: Topology/Separation/Hausdorff.lean 179.
- `MorphismProperty.IsInvertedBy`: MorphismProperty/IsInvertedBy.lean 37.
- `ObjectProperty.isoModSerre`: Abelian/SerreClass/MorphismProperty.lean 68, inside the filed 54–69.
- In Localization/CalculusOfFractions.lean: `HasRightCalculusOfFractions` 200, `Localization.exists_rightFraction` 942,
  `MorphismProperty.map_eq_iff_precomp` 961.
- In Localization/Construction.lean: `MorphismProperty.Q` 100, `Construction.lift` 150, `fac` 157, `uniq` 165.
- In Localization/Predicate.lean: `Functor.IsLocalization` 53, `StrictUniversalPropertyFixedTarget` 76,
  `IsLocalization.mk'` 117, `natTrans_ext` 288, `lift` 306, `fac` 312 (an isomorphism, not an equality),
  `liftNatTrans` 328, `liftNatTrans_app` 334, `of_equivalence_target` 407.
- `ObjectProperty.IsSerreClass`: Abelian/SerreClass/Basic.lean 45.
- In Abelian/SerreClass/Localization.lean: the right calculus instance 116, `map_eq_zero_iff` 144, `mono_map_iff` 185,
  `epi_map_iff` 219, `abelian` 418 (tag stacks 02MS), `isIso_map_iff` 442, `preservesFiniteLimits_comp_iff` 454,
  `preservesFiniteColimits_comp_iff` 475.
- **Exception:** `ObjectProperty.SerreClassLocalization` is a namespace (`namespace SerreClassLocalization`, line 103),
  not a declaration. The filed lines 38–41 are a variable block (brief N2).
- `Functor.exact_tfae`: Algebra/Homology/ShortComplex/ExactFunctor.lean 215, inside 207–221.
- `ShortComplex.ab_exact_iff_range_eq_ker`: Ab.lean 133.
- `Filter.Tendsto`: Order/Filter/Defs.lean 416. `Ultrafilter`: Order/Filter/Ultrafilter/Defs.lean 44.
- `CauchySeq`: Topology/UniformSpace/Cauchy.lean 185. `Metric.cauchySeq_iff`: Topology/MetricSpace/Cauchy.lean 62.
- `Metric.tendsto_atTop`: Topology/MetricSpace/Pseudo/Defs.lean 941.
- `CountableInterFilter`: Order/Filter/CountableInter.lean 46.
- Added for G2: `MorphismProperty.inverseImage` (MorphismProperty/Basic.lean 125), `MorphismProperty.isomorphisms` (437),
  `MorphismProperty.IsMultiplicative` (MorphismProperty/Composition.lean 204).
- Tau Ceti: `CategoryTheory.Functor.IsLocalization.of_exists_comp_iso_Q` (TauCeti/CategoryTheory/Localization/Predicate.lean 34).

## Check of the manuscript locator

OAI26RHE (M3), the same file and sha256 as in the AbelianCategoriesWithLength packages.
- Definition 5.41 "Rank ultraproduct" is on page 507 (OAI26RHE line 25917; page marker at line 25878).
- The two paragraphs after it run onto page 508 (marker at line 25925, running head "508" at line 25926), up to
  Definition 5.42 (line 25941).
- Printed numbers equal positions.
- The paragraphs contain the items that filed §6(a) compares: the Serre quotient, countable incompleteness, limits of
  ranks, isomorphisms represented by maps with kernel and cokernel of limiting rank zero, lifting of subobjects, descent
  of the action, tensor categories, distances of represented cuts, completeness, and the diagonal argument.
- Read only to check the locator. Nothing is copied.

## Consumer census

Citations of Part I counted in the issue bodies (data):
- **#46329 (Part II):** §1(1.1) ×4, §3(3.2) ×3, §6(a) ×2, §3(3.4)(ii) ×2, §1(1.6) ×2, §1(1.3) ×2, §3(3.5), §3(3.4),
  §3(3.3), §3(3.2)(ii), §2(2.1), §1, §3.
- **#46789 (Part III):** §5(5.1) ×4, §3 ×3, §1(1.3) ×3, §6(a) ×2, §1(1.6) ×2, §1(1.1) ×2, §4(4.6), §4(4.5),
  §3(3.2)(ii), §3(3.2), §1(1.6)(iii), §1.
- **#47031 (Part IV):** §1 ×2. Otherwise it cites Parts II, III.
- **#47188 (Part V):** §1(1.1) ×2, §4(4.3)(ii), §2(2.1).
- **#46392 (RecordingOnMatchedPairs I):** §§1, 2, §1(1.4), (1.6), (1.6)(iii) (in a route), §2(2.1).
- **#46393** cites through #46392.

These fix C1: the filed numbers must be kept, including §6(a).

## Sources

- `packages/FunctorsOnRankUltraproducts/sources.toml`: OAI26lib (author-page, certified, keyed by Cat/UP/Desc.lean) and
  OAI26RHE (author-page, certified). The keys are reused from the AbelianCategoriesWithLength packages. `sources check`:
  0 problems.
- The first OAI26lib fetch failed with HTTP 503 from raw.githubusercontent.com. The retry 30 seconds later succeeded.
- The eight further library files were fetched into a scratch manifest so that the package keeps one OAI26lib key.
- No text is missing. `needs-references.toml` was not written.
- [Gab] is reported from M3's bibliography only. The filing says it is not a source.

## Why the general statements

- **G1.** The filing's own Conventions say that the statements hold for every rank ultraproduct ("written here"). The
  routes use only the rules, AbelianCategoriesWithLengthPartIV 1.1(g)–(k) and strictness, checked above. Honest meets
  never occur. Part V compares two rank ultraproducts, so a statement about the chosen one is not enough.
- **G2.** The filing writes the deduction out, but the source library has no instance of Mathlib's predicate. Making it
  a target gives consumers Mathlib's localization API.
- **G3.** This follows AbelianCategoriesWithLengthPartIV's G2. The routes use the chosen structure only componentwise
  and only for almost all i.

## Leads from `roadmaps resolve` on the brief

One citation is found nowhere: "AbelianCategoriesWithLength §1", a board-only roadmap with a brief and no README
(expected, brief C3). It finds no Lean name missing; names outside TauCetiRoadmap were checked by hand (above).
