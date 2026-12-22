# Triage report: TARGET-HyperfiniteLengthCategoriesPartIII (board issue #41554)

**Verdict: `part-ii`.**

- HyperfiniteLengthCategoriesPartIII is the third part of the six-part family whose Part I
  (HyperfiniteLengthCategories) is the Base.
- Its suppliers are Part I, Part II and ContinuousRankLatticesAndFiltrationsPartIII (CRLF-III). The
  filing asks CRLF-III for one addition: its rules of isotone and positive valuations read with
  values in a linearly ordered abelian group Γ. I searched for that statement and found it nowhere,
  so it stays an addition.
- The brief adds one general target, G1 (algebraic length categories with values in Γ), and nine
  binding corrections and conventions, C1–C9.
- The deliverable is `packages/HyperfiniteLengthCategoriesPartIII/target.md`.

## Searches

Each search was by mathematical object as well as by name.

- **Roadmaps on main and at the heads of the open roadmap pull requests** (`roadmaps grep -i`):
  - "length categor": only Gabriel-style finite-length abelian categories, in
    VectorBundlesAndIsocrystals, AdmissiblePairsAndPadicHodgeStructures, SmoothRepresentationsOfLocalGroups,
    GeometryOfNumbersAndQuadraticArithmetic, BGGCategoryO, ArtinAlgebras, StratifiedAlgebras and
    others. These are another notion, hence C7.
  - "additive relation": BordismFormalGroups, TangentialBordism, GrothendieckEulerForms,
    GowersInverseTheorem, DerivedModuleAlgebra. All are other senses: no subobjects of X × Y with
    lengths.
  - "leakage": quantum computation, second-order arithmetic and noncompact quantum symmetry. All are
    other senses.
  - "length function": length functions on groups (FreeGroupsAndLimitGroups,
    HyperbolizationOfHakenManifolds), Coxeter length (reductive groups), and RealisationOfMatrixRankFunctionals.
    None is a length on subobjects with rank–nullity.
  - "rank.nullity": ContinuousRankLatticesAndFiltrations §10, LatticeSystemsWithRealScalingAndPlaces
    §3.3, DimensionModulesAndDefinableSubspaces §4.6, ArakelovDegreesOnArithmeticGaussianGeometries
    (citing those), RealisationOfMatrixRankFunctionals, and classical linear algebra elsewhere. The
    closest are:
    - CRLF §10 (open PR #6941): measured submodule systems, read at its head. Finite arities,
      matrices over a ring, values in [0, ∞], and axiom (iv) rel(tA + D, D) = rel(A, t⁻¹D).
    - DimensionModulesAndDefinableSubspaces (open PR #7645): strict submodule calculi, finite
      arities, real values, with (P6) as an axiom.

    Neither has precisions, values in a residue field, abstract arrow groups, legality or
    products over internal index types. Both are comparisons, which is how the filing treats them.
  - "positive valuation": CRLF-III (PR #7443) is the owner of the lattice-theoretic notion. The
    other matches are valuations of fields.
  - "block.triangular": matrix theory roadmaps (SchurComplementsAndInertia, ReducibleNonnegativeMatrices
    and others). None works over internal index types with values in R_G.
  - "hyperfinite": von Neumann algebras and Borel equivalence relations only, another sense.
- **Open roadmap pull requests**: the 82 names of the job's list. The rank family among them
  (ContinuousRankLatticesAndFiltrations I–IV, DimensionModulesAndDefinableSubspaces I–II,
  LatticeSystems…, LogVolumes…, RealisationOfMatrixRankFunctionals, RankGapsOnThickCrosses I–II) was
  read for the objects above, and none owns them.
- **Board packages**: `ls packages`, and the packages index, which lists no package under review.
  - Only this package carries the name.
  - Part I's triage was read in full on its board branch (`chris-x63/TARGET-HyperfiniteLengthCategories`):
    its brief, report, manifest and filed text.
  - NonstandardExtensionsAndTransfer's target file names this part as a consumer of its §§3 and 6,
    as comparison.
- **Board issues** (read-only, as data): `gh search issues` for `HyperfiniteLengthCategoriesPartIII`,
  `HLC-III` and "length category", then `gh issue view --json body`. This gave the Part II text
  (#41553), the Parts IV–VI texts (#41555–#41557) and 39 further consumer targets, 42 in all, with
  the sections each cites (target.md, Consumers). Some texts use `HLC III` or `HLC Part III`; these were parsed too.
- **Pinned Mathlib**:
  - No valuations on lattices and no relative ranks.
  - `Order/ModularLattice.lean` has only order theory.
  - The classical model is present: `Module.length` (`RingTheory/Length.lean`, with
    `Module.length_eq_add_of_exact`) and `LinearMap.finrank_range_add_finrank_ker`
    (`LinearAlgebra/FiniteDimensional/Lemmas.lean`).
  - Names used by the filing were checked present:
    - `AddMonoidHom.fst`, `snd`, `inl`, `inr`, `prod` (`Algebra/Group/Prod.lean`);
    - `AddMonoidHom.single` (additive of `MonoidHom.mulSingle`, `Algebra/Group/Pi/Lemmas.lean`);
    - `AddMonoidHom.pi` (additive of `MonoidHom.pi`, `Algebra/Group/Pi/Hom.lean`);
    - `GaloisConnection` (`Order/GaloisConnection/Defs.lean`);
    - `IsModularLattice` (`Order/ModularLattice.lean`);
    - `Subgroup.gc_map_comap` (`Algebra/Group/Subgroup/Map.lean`).
- **Pinned Tau Ceti**:
  - `TauCeti.IsSubmodular` (`Order/Lattice/Submodular.lean`) is the submodular inequality for any
    ordered value type. It has none of the relative-rank laws.
  - There are no length functions, subquotient calculi or nonstandard objects.
- **Merge order** (`merge-order/ORDER.txt`):
  - CRLF-III is line 7 and DimensionModulesAndDefinableSubspaces line 11.
  - Parts I–VI and NonstandardExtensionsAndTransfer are not yet listed.

## Consolidation and verdict

- **Not a merge.**
  - Parts IV–VI and the other targets of the collection cite this part. None plans its objects. Part
    V, for example, proves that its rich families are closed under this part's constructions (its
    Needs cite §§6, 9–16, with `Ri/Zone.lean`, `Ri/Image.lean`, `Ri/Meet.lean` as Sources). It does
    not restate them.
  - NonstandardExtensionsAndTransfer is general ultrapower theory, a comparison only (its own triage
    agrees).
  - DimensionModulesAndDefinableSubspaces and CRLF §10 are classical, real-valued, finite-arity
    theories. The filing compares them and applies none of their sections, which is right: a length
    category is not a strict calculus (no matrices over a ring, values in R_G, internal index
    types).
  - A shared supplier (CRLF-III) is not an overlap.
- **Not a duplicate.** No roadmap, pull request, package or library declaration owns any of these:
  precisions, signatures, pins, zones with lengths in R_G and the axioms (D)/(RN)/(LI)/(T),
  subquotient objects with additive relations, hyperfinite products, sums and joins, the dimension of
  a hyperfinite product, or triangular rank over internal index types.
- **Part II of the family.** It continues the family in its direction: Parts I and II give the
  universe and residue fields; this part gives the categories that Parts IV–VI use. The board's
  convention for later parts makes Part I the Base.
- **Name.** `HyperfiniteLengthCategoriesPartIII` is used by no roadmap on main, no open pull request
  and no other package. About forty board targets already cite it under that name, so the name is
  kept.

## Generality (G1)

Layers 2–3 use R only as a linearly ordered abelian group, and vanishing only through (D) and
"vanishes at ⊤ iff = 0". Their routes use only the memberships of (Z), the axioms (E), (M), (D), (RN)
and the group laws. No route of §§5(a)–(b), 6–10, 11(a), (b), (d), 12(a)–(e), 13, 14 or 17(a) uses
legality, (LI), (T) or the field structure of R. The exceptions are §11(c) and §12(f), which lift
through (LI), and the "legal" clauses, which G1 drops. So G1 states them for every algebraic length
category over (Γ, P, (N_s)) with N_⊤ = {0}. The collection's length categories are an instance.
Finite-dimensional vector spaces with dim are another, and they check the axioms.

The filed hyperfinite parts (§§5(c)–(d), 15–20) need (T), legality and the residue sums of Part II,
and they stay as filed.

## Checks of the filed mathematics

Every clause was read against its route. Where the Lean was read, its declarations were compared.

- **§1.**
  - (a) Unfolding ≺_g of Part II §1(a) with y = val s.u > 0: for every standard n,
    val s.u > v^n·|val x|, which is s.q-tiny of val(x/s.u). With s_g = v(s.q), since v ≥ 2 (Part II
    §2(b)).
  - At ⊤ this is G-tiny, and a nonzero element of C_G is not tiny (Part II §5(a)). This matches
    `Obs.Vanish`, which is `x.val ≺ₐ[s.q.v] s.unit.val`, and `vanish_iff` / `vanish_top`.
  - (b) Of(v(s.q)) = s.q ≤ G gives moderation (Part II §2(d)), and smallness passes upward (§12(a)).
  - (c) Reflexivity comes from u ≤ u. Composition is transitivity after `of_le`. ≡[⊤] is equality by
    antisymmetry.
- **§2.** Coherence is a list of identities. The derived operations are composites of legal ones.
  The library's `Sig` extends `Knobs` and carries `Coherent`, which feeds C6.
- **§3.** T2 as filed. The outline names Mathlib's homomorphisms (checked above) and Part I
  §§5, 10(c), 11(a), 12(a)–(c).
- **§4.** The fields of `HX` match the filed axioms one for one (OAI26lib, extraction lines 21–104
  for file lines 17–100):
  - `ext` = (E), `length_mono` = (M), `detect` = (D);
  - `botZone`, `imageZone`, `cutZone`, `prodZone` with `repr_*` = (Z), `rank_length` = (RN);
  - the laws and `legal_*` = (L), `lift_image` over `Probe` = (LI);
  - `tuple`, `piZone`, `tuple_eval`, `tuple_ext`, `repr_pi` = (T), `rplot` = (O).

  The Check (strict length at ⊤) follows from (D) with §1(a) and (E).
- **§5.** Additivity of the action, and the biproduct identities on pins. Σ is codiag of the tuple,
  so f(Σx) = Σfx reduces to f∘codiag = codiag∘block(f) and evaluations.
- **§6.**
  - (b) The pins of A × A are determined by fst and snd (§5(b)), so ker(U × V, sub) consists of the
    pairs (x, x). The same pins give the elements of add(U × V) and of where.
  - (a) Test at ⊤: U ⊓ V and U have the same elements at ⊤, so they are equal by (E).
- **§7.** Each route was checked:
  - (a) (D) for U ⊓ V ⊆ U.
  - (b) (RN) on (⊥, id) gives dim ⊥ = 0, and strictness follows through (a).
  - (c) (RN) along snd on U × V. Its kernel {(x, 0)} is carried injectively onto U by fst.
  - (d) (RN) along add on U × V. Its kernel {(x, −x) : x ∈ U ⊓ V} is carried injectively onto U ⊓ V.
    The modular law also holds elementwise.
  - (e) The image of where(U, f, V) is f(U) ⊓ V and its kernel is ker(U, f). Apply (RN) twice.
- **§8.** (a)–(b) checked against CRLF-III, read where it stands:
  - D(⊥, U) = 0 and D(U, U) = 0: §2.1(b).
  - D(U, ⊥) = dim U: §2.1(b), as dim ⊥ = 0.
  - Monotonicity: §2.1(e). D ≤ dim U: §2.3(a).
  - dim U ≤ dim V + D(U, V): §2.1(b) and (M).
  - The identity for D(U, V ⊓ W) is the definition. The one for D(U ⊔ V, W) splits at dim(V ⊔ W).
  - The triangle inequality: §2.1(d).
  - The two lattice inequalities: §2.1(h), each term being ≥ 0.

  (c) is elementwise. (d) goes through §7(e) and where(R, g, Q) ≤ where(R, f, V). (e) is (d) with
  R = U, g = id. The library's own proofs of all of these (`RC/HX/Leak.lean`) are the C4 fallback.
- **The §8 addition to CRLF-III.** Each covered clause's route in CRLF-III (PR #7443 head and board
  copy, which agree in §§2–3) was read:
  - §§2.1, 2.2(a)–(d), (h), (i) and 2.3 use only (V1), (V2), finite induction and group laws.
  - §2.2(e): the inequality is two instances of §2.1(h).
  - §2.2(f): the absolute-value bound is §2.1(b)–(c). The two lattice bounds follow in Γ from (e) at
    (u, u, a, b), as the filing writes, in place of CRLF-III's route through §1.1(a) and real powers.
  - §3.1(a)–(b): strict increase gives "rd(a, b) = 0 ⇒ a = b" without any metric.
  - §3.2: (V1) and §3.1(a).

  The exclusions (§2.2(g), the topological sentences, §3.1(c), §3.3) are exactly the clauses that
  need ℝ's topology.
- **§9.** The subobject lattice is the interval [den, num] of a modular lattice, so it is bounded and
  modular. Dimensions shift by dim den, so D is unchanged. hull is a subobject.
- **§10.**
  - (a) pull(V) ≥ den_X because f(den_X) ≤ den_Y. The zone of U ⊓ pull ⊥ is where(U, f, den_Y). By
    §7(e) and §7(d), dim(U ⊓ pull ⊥) + dim push U = dim U after shifting by dim den_X and dim den_Y.
  - (b) Dimensions add.
- **§11.**
  - (b) R ⊓ pull_fst ⊥ = ⊥ × vert R.
  - (c) The retract of Part I §8(d) carries (LI) from probes to testable I. The law of elements is
    presented (Part I §12(d)).
  - (d) Uniqueness by subtraction. Graph at ⊤ implies graph at every s, because ≤ gives ⊆[s].
- **§12.**
  - (b) The identities f⁻¹(V ⊔ f(U)) = f⁻¹V ⊔ U and f(U ⊓ f⁻¹V) = f(U) ⊓ V hold elementwise
    without hypotheses.
  - (c) graph f ⊓ (U × ⊤) has dom U, vert ⊥, ker U ⊓ ker f and range f(U). Apply §11(b) twice.
  - (d) Expanding both sides with (c), the terms dim(U ⊓ ker f) cancel, because ker f ≤ f⁻¹V.
- **§13.**
  - (a) Injective iff dim ker f = 0, iff dim X ≤ rank f.
  - (b) Single-valuedness of (graph f)⁻¹∘graph g, resp. graph g∘(graph f)⁻¹.
  - (c) Standard.
- **§14.**
  - (a) dim X/U = dim num − dim U.
  - (b) The chain D(f(R), V) = D(R, f⁻¹V) ≤ D(R, g⁻¹Q) = D(g(R), Q), using R ⊓ g⁻¹Q ≤ f⁻¹V.
  - Relations through R ⊓ (U × ⊤) with snd and fst.
  - Preimages: D(f⁻¹U, f⁻¹V) = D(range f ⊓ U, V).
  - The equality cases follow from f⁻¹f = id (injective) and f f⁻¹ = id (surjective).
- **§15.**
  - (b) For X not legal, num = den, so 0 is the only element.
  - (c) The graph of Πf at ⊤ is single-valued by (b) at ⊤ (s.q = G, so G-small suffices). Its
    totality uses pi.
  - The order of the routes ((d) and (e) before (c)) has no cycle: (e) uses diag as a descending
    wire map (§15(f)), not Πf.
- **§16.**
  - (a) Z(p + i) ≤ Z(p) because subtotal_(p+i) = eval_i + subtotal_p and eval_i(ΠU) ≤ U. Part II
    §13(c) (exact form, g′ = G) then gives dim Z(I) ≤ dim U. As U ≤ Z(I), they are equal by §7(b).
    This is how the Lean (`image_codiag_le`) avoids an axiom of closure under internal sums.
  - (b)–(d) Checked as filed.
- **§17.**
  - (a) w(⊥) = 0 from grading on (⊥, id). The split case holds because every u is
    (u − g f u) + g(f u), and equality of zones then follows by (E) at ⊤.
  - (b) ker(P(p + i), eval_i) = P(p) by (T). Apply the split case with g = single_i, then Part II
    §13(d).
  - (d) Π⊤ = ⊤.
  - (e) W ≤ ⋀_i W and ⋁_i W ≤ W also cover I empty, as the library's `leak_meet` / `join_leak` do.
  - The Check is correct.
- **§18.**
  - (c) rank(u(p) − u(∅)) is legal and non-increasing.
  - (e) c(i + 1) = (id + id)∘c(i) by the boolean split of [2^(i+1)]. b is moderate since b ≤ 2^b.
    Descend (Part II §13(e)).
- **§19.**
  - (a) The order "w_i < w_j, or w_i ≤ w_j and e(i) < e(j)" is lexicographic in (w, e), hence a
    strict total order, as in `NSA.peel_chain`. Part II §13(a) is stated with predecessor sets, so
    it applies to the reversed order.
  - (b) ⋁_p ≤ ker f and §12(c) on ⋁_q.
  - (c)–(d) Σ dim A_i ≤ rank D and §17(d), then §13(a).
- **§20.**
  - (a) In T, the only off-diagonal block from j to i is −f_(i−1) at j = i − 1, where
    value(i) > value(j). So §19(d) applies.
  - (b) E_(i+1) = g_i∘E_i.
  - (c) The three claims with the triangle inequality and §14(b). Descend at k ≤ n, which is
    moderate.
  - (d) Telescoping, and Σ of a constant over [n].

**Cited sections of Parts I and II.** Each cited id was checked against the filed text of Part I (its
board branch) and the issue text of Part II (#41553). All agree in content:

- Part I §§4(c), 5, 6(d), 8(d), 9(b), (d), 10(a), (c), 11(a), (b), 12(a)–(e);
- Part II §§1(a), 2(b)–(d), 5(a), 6(a), 7(d), 12(a)–(b), 13(a), (c), (d), (e), 14(f).

Part II §13(a) uses predecessor sets where this part says "elements after i". The hypothesis is
symmetric, so this is harmless.

No mathematical error was found.

## Locator checks

**Manuscript** (OAI26TSF, the authors' `paper.pdf` at commit 25d68c0). Printed page numbers equal page
positions; the running heads were checked at OAI26TSF lines 3611, 6605, 6652, 6703 and 6762.

| Item | Extraction line | Printed page |
|---|---|---|
| Definition 5.1, with the remark on images after it | 3622, 3625 | 73 |
| Definition 7.10 | 6527 | 132 |
| §7.3.4; sums of short families of arrows | 6611; 6627 | 134 |
| join as image from the sum, meet as kernel to the sum of quotients | 6642 | 134 |
| paragraph on rank and invertibility of triangular matrices | 6649–6667 | 134–135 |
| partial products by one unipotent system | 6668 | 135 |
| Definition 7.12, contraction under relations | 6704, 6711 | 136 |
| §7.3.5 | 6758 | 136 |
| Definition 7.13 | 6763 | 137 |
| Definition 7.15, Lemma 7.16 | 6777, 6780 | 137 |

The filed descriptions agree with the text, in my reading:

- leakage is the length of the image of X in A/Y;
- coarsening keeps objects of g-moderate length with lengths at g;
- strictification is the Serre quotient by objects of length zero, and the lemma states that it
  keeps the axioms;
- the triangular paragraph treats a short legal lower-triangular matrix by leading blocks.

The filing's "PDF l." numbers come from another extraction. The roadmap cites printed numbers and
pages only (C2).

**Library** (OAI26lib at commit 25d68c0; file line = extraction line − 4). Filed locators confirmed:

- `RC/HX/Basic.lean`: `HX` :17–100.
- `RC/HX/Obs.lean`: `Obs.Vanish` :33, `Obs.vanish_iff` :36, `vanish_top` :39, `Obs.small` :44.
- `RC/HX/ObsOrder.lean`: `ObsOrder` :17, `LeAt.trans` :41.
- `RC/HX/Signature.lean`: `Knobs` :20, `Coherent` :115, `Sig` :193.
- `RC/HX/Wire.lean`: `StdWire` :20.
- `RC/HX/ZoneDim.lean`: `leak` :24, `dim_inf_add_sup` :121, `IsModularLattice` instance :137,
  `dim_whereIn` :145.
- `RC/HX/Leak.lean`: zone laws :30–98, subobject laws :119–205.
- `RC/HX/Weight.lean`: `IsWeight` :22, `split` :56, `pi` :81, `Zone.dim_pi` :125.
- `RC/HX/DimPi.lean`: `Obj.dim_pi` :83.
- `RC/HX/Codiag.lean`: `image_codiag_le` :30, `Pin.sum` :53.
- `RC/HX/Rel.lean`: `dom` :20, `dim_vert_add_dom` :103.
- `RC/HX/Image.lean`: `image` :22.
- `RC/HX/Iso.lean`: `Obj.Iso` :27.
- `RC/HX/Join.lean`: `Obj.Sub.join` :24.
- `RC/HX/Meet.lean`: `pi` :27, `diag` :98, `Obj.Sub.meet` :111.
- `RC/HX/Sub.lean`: :28–257.
- `ER/HX/Tel.lean`: `range_bot_iff` :22, `sum_of_steps` :65.
- `ER/HX/HSum.lean`: `sum_reindex` :20, `copies_two_ker` :63.
- `ER/HX/Peel.lean`: `NSA.peel_chain` :19.
- `ER/HX/Advance.lean`: `bijective_of_lower` :21, `advance` :135, `advance_succ` :147.
- `ER/HX/Journey.lean`: `Legal.pay_steps` :13.

A directory listing of `RC/HX` and `ER/HX` at the commit (GitHub contents API, read-only) shows
every other filed file present: Pin, WirePi, Zone, Object, External, Prod, Graph, Hom, Factor,
Quotient, Pi, PiMap, DescPi, Sum, SumHom. The sources service would not fetch `Hom.lean` ("no legal
source found"), so it was not read. The design rechecks the declarations it names in the unread files.

The same listing shows the HX files outside the filed scope (`Bar*`, `Roll*`, `Compact`, `Finite`,
`Hyper`, `Simp`). The consumer targets restate the ones they use (target.md, Scope).

## Supplier citations

- **CRLF-III §§2.1(b), (d), (e), (h), 2.3(a)** were read where they stand (board package and PR
  #7443 head). They are recorded as citations. The Γ-reading is recorded as an addition (C4),
  because no roadmap, Mathlib or Tau Ceti states it (Searches).
- **Other targets that need the same Γ-reading:**
  - IWC-I (#42777), VFR-I (#42191), EGF-IV (#42166) and HLC-IV/VI (#41555, #41557) cite it as
    "written in HLC-III §8".
  - OTM-I (#41706) writes an overlapping addition to §2.3 (C9).
  - EGF-IV's separate request (a section after §3.3, quotients by a convex subgroup) is not this
    part's.
- **DimensionModulesAndDefinableSubspaces** §§1.1 (P6), 3.4(d), 4.1 and 4.6(b) at PR #7645 match the
  filed comparison: (P6) as an axiom, the Galois connection, modularity from (P6), and rank–nullity
  with the contraction d(tA, tB) ≤ d(A, B). They stay comparisons.

## Sources

`sources.toml` records two certified entries, under the keys the board already uses for these works:

- **OAI26TSF**, author-page: `openai/math` is the authors' own repository (Apache-2.0).
- **OAI26lib**, author-page, keyed by `RC/HX/Basic.lean`.

`sources check` reports 0 problems. The other library files were read through the same service with
a scratch manifest kept outside the package, so the roadmap's manifest keeps one key per work. No
text is missing, so there is no `needs-references.toml`.

## Suspicious text

None. The filed text, the issue bodies of the sibling and consumer targets, and the library and
manuscript texts were read as data. They contain no instructions to the agent.
