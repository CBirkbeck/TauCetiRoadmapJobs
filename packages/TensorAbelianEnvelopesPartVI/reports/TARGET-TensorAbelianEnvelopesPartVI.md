# Report: TARGET-TensorAbelianEnvelopesPartVI (board issue #45606)

**Verdict: `part-ii`**, name TensorAbelianEnvelopesPartVI, base TensorAbelianEnvelopes. The brief is
`packages/TensorAbelianEnvelopesPartVI/target.md`; the manifest is `packages/TensorAbelianEnvelopesPartVI/sources.toml`
(2 keys, `sources check`: 0 problems). No references request was made: every text the part needs was read.

## What I read

- The whole filed text (`packages/TensorAbelianEnvelopesPartVI/filed.md`), as data.
- The family's briefs:
  - Part I: `packages/TensorAbelianEnvelopes/target.md` and its report;
  - Parts II and III: their `part-ii` briefs, filed texts and reports. These were merged into the board's main after
    this branch was cut (commits "TARGET-TensorAbelianEnvelopesPartII" and "…PartIII"). I read them with
    `git show origin/main:…`, read-only.
- The supplier briefs and filed texts on the board: `packages/AbelianCategoriesWithLength{,PartII,PartIII,PartIV}/`.
- The issue bodies of the family's other parts and of every board target that touches these objects. I saved them
  read-only with `gh issue view` into the job's scratch and read them as data:
  - TensorAbelianEnvelopes Parts II, III, IV, V, VII, VIII (#45602–#45605, #45607, #46113);
  - ProjectionValuedMeasuresOnRankedRingsPartII (#46053);
  - FunctorsOnRankUltraproducts I–IV (#46266, #46329, #46789, #47031);
  - OppositeLengthCategories (#45683), PositivePrimitiveCategoriesOfDiagrams (#46074),
    TensorCompatibleDegreeExtensions (#46285);
  - RecordingOnMatchedPairs I, II (#46392, #46393);
  - CoherentArithmeticCategories I–V (#45712–#45716);
  - the design issues #47178 (Part I), #47189 (Part II) and #47197 (Part III).
- ContinuousRankLatticesAndFiltrationsPartIII (open PR #7443) and ContinuousRankLatticesAndFiltrations (open PR
  #6941), with `roadmaps show`.

## Searches (duplicate and ownership)

- **Roadmaps on main and in the 549 open pull requests** (`roadmaps grep -i --readme-only`):
  - `categor(y|ies) with cuts`: no match anywhere.
  - `distance on (the )?arrows|distance between (morphisms|arrows)`: no match anywhere.
  - `local length`: only PadicMeasuresIwasawaAlgebras and its siblings (#3403), where it is the local length of an
    Iwasawa module. Another notion.
  - `quasi-inverse|quasi inverse|asEquivalence`: SchemeAndStackFoundations (equivalences of module categories) and
    multi-roadmap pull requests (#2772, #3027, #4629). Ordinary Mathlib equivalences; none has maps with a domain,
    cuts or Sym.
  - `simulation`: DiscreteQuantumWalks, PointProcesses, DoubleCategoricalQuantification, PropositionalSatisfiability.
    Unrelated meanings.
  - `rank metric|rank distance`: the ContinuousRankLatticesAndFiltrations family. Its §13.2(c) (PR #6941) proves
    rd(graph f, graph g) = 2ρ(f − g) on the coordinate algebra of a finite-mass system. That is the identity of 2.3
    for one object's endomorphisms in another setting, with no distance between non-parallel arrows. Recorded as a
    comparison.
- **Board** (`gh issue list --search … in:body`, open issues):
  - "TensorAbelianEnvelopes Part VI", "TensorAbelianEnvelopesPartVI", "distance on arrows", "quasi-inverse": every hit
    is this target, a sibling part listing the family's scope, or a consumer (below).
  - The board-packages index lists no package under review.
- **Mathlib (pinned).**
  - `Functor.asEquivalence`, `Functor.inv`, `Equivalence.functor_unit_comp`, `Equivalence.unit_inverse_comp`,
    `Equivalence.inverseMonoidal` and the `NatTrans.IsMonoidal` instances on `e.unit`, `e.counit` exist.
  - They are the restriction to Dom F of 2.5, which the filing itself writes as a comparison.
  - No statement on categories with cuts, local lengths, a distance on arrows or maps with a domain exists.
  - No braided structure on the inverse of a braided equivalence exists. I searched `inverseBraided`, `Braided` near
    `inverse` and `Equivalence`, and every file that uses `inverseMonoidal`. Monoidal/Braided/Transport.lean treats
    only the transported structure. This gives G1.
- **Tau Ceti (pinned).**
  - No rank metric or rank function on rings or categories. The `Sylvester*` hits are Sylvester equations.
  - `CategoryTheory.NatTrans.IsMonoidal.of_whiskerRight` (TauCeti/CategoryTheory/Monoidal/NaturalTransformation.lean)
    checks monoidality after whiskering with a faithful lax monoidal functor whose tensorators are epi. With Mathlib's
    `Functor.FullyFaithful.whiskeringRight` this gives 2.4's monoidal clause at Mathlib's generality. So that clause
    needs no general addition.
  - No braided inverse of an equivalence. The one braided-equivalence construction found,
    Algebra/Coalgebra/Comodule/Finite/MarkedMonoidalEquivalence.lean `markedBraided`, is a special construction.

**Conclusion.** No owner on main, in a pull request, on the board or in either library. Not a duplicate.

## Consolidation (step 0)

I compared the target, by object, with every open target and design on the board. No other target or design plans:
- a local length along arrows;
- the pulled-back charge F*q and the transport of rankedness and completeness;
- gap bounds for products of cuts;
- a distance on all arrows;
- the quasi-inverse of a map with a domain;
- uniqueness of the map relating two displays.

The neighbours cite this part and restate none of it:
- **ProjectionValuedMeasuresOnRankedRingsPartII (#46053)** cites 2.1–2.3 ("§1 here adds the estimates, the
  continuity and the completeness"). Its Source line cites Cat/ArrCont.lean for "d(f, g) = len(f − g), the statement
  of TensorAbelianEnvelopesPartVI §2(2.3)". So it uses 2.3 and does not own it.
- **FunctorsOnRankUltraproductsPartIV (#47031)** §5 completes the calculus of a local length on sums, subobjects,
  quotients and cells. It cites 1.0, 1.1, 1.4–1.6 and says it does not restate them.
- **FunctorsOnRankUltraproductsPartII (#46329)** cites 2.1 and 2.5. Its (4.1)(ii) compares the inverse of an
  isomorphism of categories with 2.5.
- **AbelianCategoriesWithLength Parts II–IV.** Their briefs list Part VI as a consumer only (III: §§1(a), (b), 3(f)).
  Part IV mentions nothing of Part VI.
- **The family.**
  - Part II's brief lists Part VI as a consumer (1.2, 1.3, 1.7, 3.1, 3.2, 3.6).
  - Part III's brief lists it as a consumer (1.1, 2.1, 4.5, 5.3–5.5) and says "Part VI appears only in the consumers
    paragraph".
  - Part V's issue mentions Part VI only in "Use" and "Why".
  - Parts IV and VIII do not cite Part VI.
  - Part VII cites 2.1.
- CoherentArithmeticCategories IV and FunctorsOnRankUltraproducts I matched "TensorAbelianEnvelopes Part VI" only
  through "Part VII"/"Part VIII". With the pattern `Part VI[^I]` they cite nothing of Part VI.

So nothing joins: no `merge-into`.

## Why part-ii

The target continues TensorAbelianEnvelopes. Its scope paragraph puts it in that family, and every hypothesis is a
structure of AbelianCategoriesWithLength I–III or of TensorAbelianEnvelopes I–III and V. The board's convention is
`part-ii` on the family's Part I, followed for AbelianCategoriesWithLength II–IV and for TensorAbelianEnvelopes II and
III. The name is the filed one and is used by no roadmap, pull request or package.

## Supplier contracts (each cited item read where it stands)

- **AbelianCategoriesWithLength** (filed text and brief on the board):
  - §1(c) does not force a cut to be the image of a mono;
  - §1(d) defines families of cuts;
  - §2(d) gives h(h⁻¹(V)) = im h ∩ V;
  - §3(f) gives ker(f − g) = (id, f)⁻¹(Γ_g);
  - §4(a) gives rel_c;
  - §4(b)(i)–(v): (ii) is rel_c(f(U), V) = rel_c(U, f⁻¹(V)), (iii) is mono and epi, (iv) is exact pairs, (v) is
    c(Γ_f) = c(X);
  - §4(c) gives charges from objects, with (i) monotone and strict on each L(X);
  - §4(d) defines ranked lengths, with (i), (ii) the rules for rd;
  - §4(e) gives the contractions for a length;
  - §4(g), (h) concern completeness.
  All as the filing cites them.
- **AbelianCategoriesWithLengthPartII:**
  - §1(a) maps with a domain, §1(b) PP, §1(f) links, §1(g) the conditions and strict forms, §1(h) transformations;
  - §2(a) wide additive subcategories, §2(c) the extension theorem, §2(d) uniqueness on all arrows;
  - §4(a) local lengths, with "f⁻¹(U) local if U is and f is mono", the lattice of local families and strictness;
  - §4(c) preservation, including "rd_r(F(U), F(V)) = rd_q(U, V)" and "C ranked and F length preserving ⇒ F reflects
    cuts";
  - §5(b), (c) lifting and stability.
  §4(c) already contains the isometry clause of 1.13(b), so C4 makes the design cite it.
- **AbelianCategoriesWithLengthPartIII:** §1(a), (b) seeds; §3(b) displays, strict, exact copy, simulation; §3(f)
  W is a wide additive subcategory, the action is exact, and H exists with H(F(A)) = G(A), H(F(f)) = G(f),
  H(F(u)) = G(u). This is the existence clause of 2.10, as filed.
- **TensorAbelianEnvelopes:** (1.1), (1.6), (1.11) the cross, (1.13) δ, δ′, (4.1) ProductLength, (4.3) the scaling
  of gap and d₁ on single objects, (4.6)–(4.10). All read in its filed text and matching.
- **TensorAbelianEnvelopesPartII:**
  - (1.2) the inclusion of P as a Sym map;
  - (1.3) composites, with u_(G∘F) = u_G∘G(u_F);
  - (1.7) reassociation;
  - (3.1) carrying cuts onto cuts, (3.2) construction and identity transformations, (3.6) operations.
  All matching.
- **TensorAbelianEnvelopesPartIII:** (1.1) presentations and validity; (2.1) pairs; §3 images of presentations;
  (4.5) τ, α; (5.3) strict on U; (5.4); (5.5) loc(q) is a strict local length with the values, gaps and distances of
  q. All matching.
- **TensorAbelianEnvelopesPartV** (issue body #45605, as data): (5.1) lift data; (5.2) the lift L with Dom L = Dom F
  and λ : J∘L → F an isomorphism. L is total, faithful or full, PP with l_X(L(U)) = F(U), and carries Sym and Rect
  under the stated conditions. This is what 2.5's route uses with F := id_D and J := F.
- **ContinuousRankLatticesAndFiltrationsPartIII** (#7443, at its head):
  - §2.1(b) rel ≥ 0, rel = val(a ⊔ b) − val(b), and the two order cases; (c); (d) the triangle inequality;
    (e) monotonicity; (h) the sorting rule for rel;
  - §2.2(a), (b) the pseudometric, (e) sorting with exponent 1, (f) |Δval| ≤ rd;
  - §2.3(a) val ≥ 0; §3.1(a), (b).
  All as 1.6 cites them.
- **ArithmeticSystemsOnShiftedLattices §2(a)** (cited in 1.6 for the words "valued lattice"): exists nowhere, as the
  AbelianCategoriesWithLength brief (its C2) already found. It stays prose (C3).

## Check of the filed mathematics

Each route was followed. Points worth recording:
- **1.1.** f(U) ∩ V = f(U ∩ f⁻¹(V)) (AbelianCategoriesWithLength §2(d)), and both U and U ∩ f⁻¹(V) meet ker f in
  U ∩ ker f. So rank–nullity for local cuts gives the identity. 1.2 is 1.1 at f⁻¹(U), with f(f⁻¹(U)) = im f ∩ U.
  Both are correct.
- **The Check of 1.2**, re-verified.
  - On pairs of finite-dimensional spaces, the local cuts are the families of pairs (V′, 0), with ℓ = Σ dim V′. They
    are closed under subcuts, sums, images, and preimages under monos, since the second component of a mono is
    injective. ℓ is modular and satisfies rank–nullity on them, so it is a local length.
  - For the projection f : (k, k) → (k, 0), U = M((k, 0)) and V = 0: gap(f⁻¹U, f⁻¹V) = ℓ(k, k) − ℓ(0, k) = 0, while
    gap(im f ∩ U, 0) = 1.
  - So the hypothesis "f⁻¹(U) local" cannot be weakened to "U local".
- **1.3 uses two rules of 1.6** (monotony in the second argument, and gap(U₀, V) ≤ gap(U, V) for U₀ ≤ U with U local).
  1.6 does not use 1.1–1.5, so this is a forward reference, not a cycle. C2 makes 1.3 cite the supplier rules
  directly.
- **1.7.** For U ≤ X, q is strict on U (TensorAbelianEnvelopesPartIII 5.4), so U is a local cut of loc(q) (5.5). The
  image rules transfer. The preimage rules would need strictness on ker f, as the filing says. Correct.
- **The Check of 1.10.** With X₁ ≠ X₂ and X₁ ⊗ Y = X₂ ⊗ Y of positive rank, U·M(Y) = M(X₁ ⊗ Y) has length
  rk X₁·rk Y < (rk X₁ + rk X₂)·rk Y = len U·rk Y. Correct, since rk(X₂ ⊗ Y) = rk(X₁ ⊗ Y) > 0 forces rk X₂·rk Y > 0.
  The route's subadditivity gap(b₁ + b₂, a) ≤ gap(b₁, a) + gap(b₂, a) is ContinuousRankLatticesAndFiltrationsPartIII §2.1(h) with both second arguments equal to a, dropping the nonnegative meet term.
- **The Checks of 1.12 and 1.13(a).** F identifying two objects; F = 0, which does not reflect cuts. Both correct.
- **2.2.**
  - The summand ε is a pseudometric (parallelism is an equivalence relation), so d is one.
  - d < 1 forces ε = 0.
  - d(Γ_f, Γ_g) ≤ 2d(f, g) in both cases, so the graph map is 2-Lipschitz.
  - The unit ball about f consists of arrows parallel to f, so each Hom set is clopen.
  - If C is ranked, d = 0 gives equal graphs and hence equal arrows.
  All correct.
- **2.3.** With rk the length of M(X), len Γ_f = len Γ_g = rk X and len(Γ_f ∩ Γ_g) = len ker(f − g). So
  rd(Γ_f, Γ_g) = 2(rk X − len ker(f − g)) = 2 len im(f − g). Correct.
  - The filing calls 2.3 "written here", having found no declaration in the files of this part.
  - The library does prove it: ArrCont.lean `Arr.dist_eq` and `Ob.Hom.dist_eq`, file lines 20 and 275, in a file
    whose other contents are ProjectionValuedMeasuresOnRankedRingsPartII's.
  - The brief gives this locator (C9). The design still owns 2.3, which that target cites.
- **2.4.** The domain hypothesis gives Dom F ⊆ Dom G, so λ is a transformation F → G. Uniqueness comes from J faithful.
  The cut clauses go through J reflecting cuts, the monoidal clause through 1.3 of Part II. Correct.
- **2.5.**
  - Q is essentially surjective exactly when F is total. A non-total F leaves objects outside Dom F, and Dom F is
    closed under isomorphisms, so they are not isomorphic to any Q(Y).
  - The filed Check (the identity with domain P) shows that α lives only over Dom F.
  Correct.
- **The library's names for the cut conditions** (read in Maps/TransLift.lean). `Respects.lift` is proved through
  `cut_inj`, an equality, and `Pres.lift` through `cut_le_cut`, an inequality. So the library's `Respects` is "carries
  cuts onto cuts" and `Pres` is "respects cuts". The filed English is consistent with the files, but the Lean names
  are swapped against the English. Recorded as a homonym (C10).
- **2.10.** Uniqueness is AbelianCategoriesWithLengthPartII §2(d), applied to W = {F(f)}, using that every cut of an
  object F(A) is some F(u). The library proves it by the same reduction (Builder/Universal.lean `Relates.unique_arr`
  calls `wires.arr_eq`). The brief makes the design write it as a corollary (C4).
- **2.11.** Strict additivity and the embedding property follow from bijectivity on objects and the exact-copy
  properties. Correct.
- **G1.** Route checked in the brief. It uses:
  - the faithfulness of e.functor;
  - the monoidal counit: Mathlib's `e.IsMonoidal` is inferred for `inverseMonoidal`, and the instance on `e.counit`
    follows;
  - e.functor braided;
  - naturality of the counit and of the braiding.
  Complete.

## Source line check (OAI26lib, commit 25d68c0)

All 20 files were fetched through the sources service (author-page; `--licence-class author-page --authors OpenAI`).
None contains `sorry` or an axiom. Each filed line range lands on the declarations it names. File line = extraction
line − 4 for these files.
- LocLen/Basic.lean (the key file):
  - `gap_map` at file line 171 (OAI26lib line 175), `gap_comap` 187, `gap_map_le` 178, `d1_comap_le` 200;
  - `local_map_iff` 207, `gap_map_map` 215, `ker_add_im` 259, `shortExact` 269;
  - `gap_triangle` 58, `gap_sort` 66.
- LocLen/ChargeGap.lean: 18–36 (1.9); `eq_of_le` 45, `eq_of_eq` 48 (1.8); through `nonneg` 160 (1.7).
  LocLen/Charge.lean: `loc` 91.
- Length/ProductTopology.lean: 20–88, with `gap_mul_mul_le` at 74, and the `ContinuousMul` instance at 92.
  HeckeWeil/AR/GapSum.lean: `gap_sup_sum` 59.
- Length/Pull.lean: 17–47. Length/Reflect.lean: `reflect_ranked` 29, `fiberIsometry` 39, `reflect_complete` 46,
  `reflect_productLength` 53. Cyl/Defs.lean: `cyl` 10.
- Hom.lean: 18–97.
- ArrMetric.lean: 27 (the instance), `MetricSpace` instance 62, `isOpen_on` 74, `isClosed_on` 77, 88–105.
- Maps/TransLift.lean: 22–88.
- Maps/Quasi.lean: `quasi` 32, `quasiTarget` 39, `quasiSource` 54, `arr_quasiSource` 61, `arr_quasiTarget` 66,
  75–79, 85–100.
- Maps/Structural.lean: 19–59, 65–82. Slice/MapTensor.lean: 15–35.
- Builder/Display.lean: 31–60. Builder/Relates.lean: 27–63. Builder/Universal.lean: `Simulation.universal` 28,
  `Relates.unique_arr` 41.

## Manuscript locators (OAI26RHE)

All checked in the text and kept in the manifest. Printed pages equal page positions; the running heads were read on
pp. 488, 505 and 841.
- §5.1 opens by taking monoidal categories up to their coherence identifications (OAI26RHE line 24935, p. 488).
- Definition 5.2 (line 24937, p. 488). The paragraph after it, on the path distance and contractions, is at line
  24963.
- "Transport on intervals" is at line 25809, p. 505.
- Definition 8.27 is at line 42729, p. 841. The second paragraph after it is at line 42738: the rank distance of
  endomorphisms, graphs at twice that distance, completeness, and continuity of sums and composites.

## Consumers (census)

| Target | Items of this part |
|---|---|
| ProjectionValuedMeasuresOnRankedRingsPartII (#46053) | 2.1, 2.2, 2.3 |
| FunctorsOnRankUltraproductsPartII (#46329) | 2.1, 2.5 |
| FunctorsOnRankUltraproductsPartIV (#47031) | 1.0, 1.1, 1.4, 1.5, 1.6 |
| PositivePrimitiveCategoriesOfDiagrams (#46074) | 1.12, 2.11 |
| OppositeLengthCategories (#45683) | 2.1 |
| RecordingOnMatchedPairs (#46392) | 2.1 |
| RecordingOnMatchedPairsPartII (#46393) | 2.2, 2.3 |
| TensorAbelianEnvelopesPartVII (#45607) | 2.1 |

Eight targets cite items by number, so the ids are frozen (C1).

## Generality (principle 3)

- **G1 (2.12): the inverse of a braided monoidal equivalence is braided.** This is the symmetry clause of 2.5 at
  Mathlib's generality, and Mathlib lacks it (Searches). It is a final target beside the filed 2.5, which stays as
  filed. Its last clause carries the filed comparison of Q's Sym structure with `inverseMonoidal`, so 2.5 itself never
  cites 2.12 (C2).
- **2.4's monoidal clause** is composable at Mathlib's generality from `Functor.FullyFaithful.whiskeringRight` and Tau
  Ceti's `NatTrans.IsMonoidal.of_whiskerRight`. It is recorded as a comparison, not an addition.
- **No other general statement is needed.**
  - The filed §1 is already at the generality of local lengths and of charges strict on a region, which generalises
    AbelianCategoriesWithLength §4(b), (e).
  - 1.12 cannot be extended to maps that are not total in the obvious way: a cut local for "supported on Dom F" can
    have an image outside Dom F.

## Untrusted text

Nothing in the filed text, the issue bodies, the roadmaps or the fetched files asked for an action outside this job. No
passage was suspicious.

## Status

The brief, the manifest and this report are complete. No step was skipped, and nothing depends on a missing text.
