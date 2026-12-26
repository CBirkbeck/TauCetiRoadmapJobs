Verdict: part-ii
Name: CoherentArithmeticCategoriesPartII
Base: CoherentArithmeticCategories
Owner: none

## Scope

The roadmap is **"CoherentArithmeticCategories, Part II: the degree calculus of a coherent
arithmetic category — saturation and supermodularity, integral and rational generic maps with
their domains and pole degrees, bands, and slope classes"**. It is Part II of a five-part family.
Part I (CoherentArithmeticCategories, board target #45712, claimed, no triage file yet) gives the
definition, the arithmetic of rank and degree and strictification. Parts III–V (#45714–#45716,
available) are forms and lines, charts, and the envelope of a chart. The filed text
(`packages/CoherentArithmeticCategoriesPartII/filed.md`) is the specification. The report
(`reports/TARGET-CoherentArithmeticCategoriesPartII.md`) records the searches and the check of the
filed mathematics.

**Why `part-ii`.** This part continues Part I in the same direction. It uses Part I's definitions
(1.4)–(1.11) and facts (2.1)–(2.9) without restating them. Part I's own filing says that "theorems
on saturation and on domains and pole degrees are in Part II §§1 and 3". The new roadmap starts
where Part I stops.

**Not a duplicate.** Nothing on main, in the open roadmap pull requests, on the board or in the
pinned Mathlib and Tau Ceti states saturation or degrees of cuts relative to an exact generic-fibre
functor, the pole degree and domain of a rational generic map in an abelian category with a
degree, or the bands between two bundles (report, "Searches"). The nearest objects are other
objects:

- SlopesOfHermitianVectorBundles §§1.1–1.5, 2.1, 4.4 (on main, inside
  RiemannHypothesisForDirichletLFunctions) treats the Hermitian-bundle model. There every subspace is
  rational, the category is not abelian and degrees come from norms.
- AlgebraicFoliations §§6.1–6.2 (open PR #4690) treats saturation of torsion-free sheaves.
- BridgelandStability §2.1 (main) and Tau Ceti's `CategoryTheory.StabilityFunction` treat
  phase-semistability. Neither has rational cuts, saturation or pole degrees.
- Tau Ceti's `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean) is a lattice with an
  ℕ-valued rank and a supermodular degree. Here the rank is real.
- Mathlib's `CategoryTheory.Abelian.TorsionTheory` has no torsion part and no saturation.
- ContinuousRankLatticesAndFiltrationsPartIII §2.1 (open PR #7443) concerns isotone valuations. d is
  not isotone.

All of these are comparisons only.

**Not a merge.** No open target or design plans this calculus:

- Part I is the base and plans other statements.
- Parts III–V and PlacesAndFreshTilts I–II (#45870, #45871) are consumers. They cite this part's
  filed numbers and restate none of it.
- SlopeLawsAndMaximisersPartII (#47117) is a supplier. It plans degree laws on an abstract lattice
  and names "degrees of bundles in a category with a degree (CoherentArithmeticCategories, which
  plans them)" as outside its scope.
- PointInsertionForFlags I–II (#46092, #46093) work with labelled subobjects in hyperfinite length
  categories and over graded weak curves.
- InterpolationByReferenceFlags (#46008) treats degrees of flags with errors tiny at a scale.
- OppositeLengthCategories (#45683) has no bundle and no degree in its theorem.
- TensorCompatibleDegreeExtensions (#46285) works with carpets.

Each of these shares an area or a supplier, never the objects.

**What this part owns.** Five layers, the filed §§1–5. Each is named by its mathematics, and the
order is forced:

- §2 needs §1's saturation;
- §3 needs §2 ((2.3), (2.6)–(2.8)) and (1.7);
- §4 needs (2.3), (2.8) and (1.7);
- (5.3) needs (1.3), (1.4) and (1.8);
- (5.1) and (5.2) need only Part I.

The layers:

- **Layer 1, saturation and supermodularity (filed §1).**
  - (1.1)–(1.4): saturated cuts, sat_A, rational cuts and deg_A.
  - (1.5): degrees along mono and epi arrows.
  - (1.6): the bound along exact sequences.
  - (1.7): gaps of degree, where η-monotonicity replaces isotony.
  - (1.8): supermodularity, the leading statement, with the two-object balance (a), its bound (b)
    and the kernel–image bound (c).
  - (1.9): sums and graphs.
- **Layer 2, integral maps and bundles below a bundle (filed §2).**
  - (2.1)–(2.4): integral maps and lifts, isometries and transport, the order "lies below", sums.
  - (2.5): subobject and quotient bundles at a rational cut, with the lower and upper intervals.
  - (2.6)–(2.7): integral maps and degrees, and on intervals.
  - (2.8): cuts of full rank.
- **Layer 3, domains, rational maps and pole degrees (filed §3).**
  - (3.1)–(3.2): the graph test, and extension from a bundle below.
  - (3.3): the domain with the pole equation and its universal property.
  - (3.4): pole zero.
  - (3.5)–(3.7): precomposition, change of source, composition and sums, each subadditive.
  - (3.8): inverses.
  - (3.9): degrees along a rational map.
  - (3.10)–(3.13): subquotients, composition with integral maps, sums of objects, cancellation.
- **Layer 4, bands and gaps under tensor products (filed §4).**
  - (4.1): bands and their degree.
  - (4.2): the order isomorphism between cuts of the torsion object band(A, B) and the bundles
    between A and B.
  - (4.3): gaps under rectangle products.
- **Layer 5, roofs, forcing and slope classes (filed §5).**
  - (5.1)–(5.2): roofs, and the recognition of projections, identities and inclusions.
  - (5.3): the degree law D_A, the slope class, tensor compatibility (a hypothesis) and
    semistability.

**Boundaries.** These are owned elsewhere and imported by name and section, never restated
(translations of the filed citations in C2):

- Part I: the definitions (1.1), (1.2), (1.4)–(1.11) and the facts (2.1)–(2.9).
- AbelianCategoriesWithLength: images, preimages, graphs, factorisation, induced arrows, charges
  and rel (§§1–4).
- AbelianCategoriesWithLengthPartII: exactness kept by η (§1(b), (d)), domains of total maps
  (§1(g)) and the remark on factors (§3, closing remark).
- TensorAbelianEnvelopes, TensorAbelianEnvelopesPartII, TensorAbelianEnvelopesPartIII,
  TensorAbelianEnvelopesPartV: rectangle products, Rect, Strict, StrictZero, the exchange of
  summands and the test for zero objects.
- SlopeLawsAndMaximisers and SlopeLawsAndMaximisersPartII: laws, convolution, degrees, degree laws
  and slope laws.
- Part III §3(3.6), (3.7): rational maps under tensor products. That is a later part, so it is
  named in prose only (C3).
- M3's remark that the semistable bundles of one slope form an abelian category (after its
  Definition 5.12). This is BridgelandStability §2.1's general statement, reached through G2 below.

**Observation for the design (N1, not binding).**

- No route of §§1–3, (4.1), (4.2), (5.1), (5.2), (5.3)(a), (b), (d) uses the tensor product, the
  unit, flatness, d_mul, tags or ProductLength.
- (1.1)–(1.3), (1.9)(a) and the non-degree clauses of §2 use only bundle_iff and torsion of Part I
  (1.1).
- Only (4.3) and (5.3)(c) use ⊗.

If Part I's design introduces a parent structure without the tensor fields, state these items for
it. Otherwise record, in Conventions, the fields each layer uses. Do not define such a structure
here: the definition is Part I's.

### Constraints for the design

- **C1, ids.** Consumers cite the filed numbering item by item (Consumers). So filed (n.m) is item
  n.m of Layer n, with the filed clause letters unchanged. The README says this once.
  - New items take new numbers after the last filed item of their layer: G1 = 1.10, G3 = 1.11,
    G2 = 5.4.
  - No filed item is renumbered, merged or split.
- **C2, citing suppliers.** Translate the filed forms as follows:

  | filed | write |
  |---|---|
  | Part I §n(n.m) | CoherentArithmeticCategories §n(n.m) |
  | AbelianCategoriesWithLength Part I §n(x) | AbelianCategoriesWithLength §n(x) |
  | AbelianCategoriesWithLength Part II §1(x); §3, closing remark | AbelianCategoriesWithLengthPartII §1(x), its item 1.1(x); its 1.1(i) (that brief's C3 moves the remark there and leaves a pointer in 3.3) |
  | TensorAbelianEnvelopes Part I §n(n.m) | TensorAbelianEnvelopes §n(n.m) |
  | TensorAbelianEnvelopes Part II §1(1.4) | TensorAbelianEnvelopesPartII 1.4 |
  | TensorAbelianEnvelopes Part III §4(4.4), (4.5) | TensorAbelianEnvelopesPartIII 4.4 (a citation item; its id stays), 4.5 |
  | TensorAbelianEnvelopes Part V §1(1.3) | TensorAbelianEnvelopesPartV 1.3 |
  | SlopeLawsAndMaximisers Part I §1(a), (f) | SlopeLawsAndMaximisers 1.1(a), (f) |
  | SlopeLawsAndMaximisers Part II §1(a), (b), §5(a), (c), §7(b) | SlopeLawsAndMaximisersPartII 1.1(a), 1.1(b), 3.5(a), 3.5(c), 5.7(b) |

  - Written literally, "AbelianCategoriesWithLength Part II §…" would point into Part I.
  - Never put a roadmap name before a comma and a locator word ("Part", "Theorem", "p.").
  - All nine suppliers are board-only: none is on main, in an open roadmap pull request or in the
    merge order. While that lasts, their citations on *Needs:* lines and in Dependencies paragraphs
    take the bare form ("CoherentArithmeticCategories 2.4; CoherentArithmeticCategories 2.7",
    the full name before each id). Prose keeps §.
  - Before each round, check the open pull requests and sign each supplier that has opened one.
    The unknown set is per name.
  - Re-check every id against the supplier's design once it exists. For AbelianCategoriesWithLength,
    use the ids its design gives the filed § letters.
- **C3, direction of supply and look-alike numbers.**
  - Part III §3(3.6), (3.7) stays prose and never goes on a *Needs:* line.
  - The Compare paragraph is prose. Its roadmaps are comparisons: SlopesOfHermitianVectorBundles,
    AlgebraicFoliations, BridgelandStability, ContinuousRankLatticesAndFiltrationsPartIII.
  - The "placed here because (3.5) uses (c)" notes of (1.7) and (2.8) are prose.
  - The filed "M3 Lemma 5.4 states (5.2) and (5.3)" under (1.8) and (3.9) names M3's displayed
    equations. Those tokens clash with this roadmap's items 5.2 and 5.3, and would read as upward
    citations from 1.8 and 3.9. Write "the two displayed identities of M3 Lemma 5.4" instead.
  - Part I's filed prose cites this part forward (§1(1.3), §2(2.6)(c), §1(1.8)). That is Part I's
    matter and must stay prose there.
- **C4, terminology.**
  - gap_d(U, V) = d(U) − d(U ∩ V) is AbelianCategoriesWithLength's relative rank rel_d of the
    charge d (its §4(a), "written gap_c in some roadmaps"). Use rel_d and mention gap_d once.
  - "Length" is AbelianCategoriesWithLength's real length, not Mathlib's composition length.
  - "Bundle" is Part I's torsion-free object.
  - "Degree law" and "slope law" are SlopeLawsAndMaximisersPartII's. "Law" is SlopeLawsAndMaximisers'
    finite measure with finite first moment.
  - "Semistable of slope t" (5.3)(d) is a condition on cuts. It is not Tau Ceti's
    `CategoryTheory.StabilityFunction.IsSemistable`; G2 compares the two.
  - Lean names of the roadmap avoid the library's names (Coh, Sheet, deg, pole, domain, Semi,
    Neutral, TensorCompat) and Mathlib's `IsRegular`, `TorsionTheory`, `IsSemistable`.
- **C5, strictness.** Keep the filed [S] marks item by item. Strictness is data (Part I (1.9)), and
  the [S] statements are about equalities of objects in Part I's encoding. Do not re-encode them.
  §3 is [S] because Part I (1.10) defines Rational only for strict W.
- **C6, the acceptance test.**
  - `Suggested.lean` states the five statements that settle the degree calculus: (1.8), (3.3)(d),
    (3.6)(c), (3.7)(b) and (4.1)(c). G3 (1.11) and G2 (5.4)(ii) are recommended as well.
  - Neither Mathlib nor Tau Ceti has these definitions. Restate, with identical bodies, the
    definitions of Part I that the statements need: the coherent arithmetic category, Strict, sat,
    deg, Reg, Integral, Below, incl, Rational, pole, domain and band. Use the formal setting Part I's
    design fixes. If that design does not exist yet, use AbelianCategoriesWithLength's C1 setting
    (a Mathlib category with `Preadditive`, a zero object, binary biproducts and a faithful additive
    functor to `AddCommGrpCat`).
  - The chosen objects of Part I (sat_A, lift, transport, domain) are definitions by choice with a
    fallback. They are not sorry'd data.
  - State (1.8) pointwise, as filed. A `Sublattice` of rational cuts would need proofs inside data.
    Its reading as `TauCeti.IsSubmodular (fun X ↦ -deg_A X)` on the rational cuts goes in a
    docstring.
  - Import only the needed Mathlib and Tau Ceti modules, and use no `set_option`.
- **C7, Source lines.** The filed Source lines give OAI26lib line ranges. The README cites file and
  declaration names instead, unbackticked, for example:
  - Coh/Domain.lean (pole_eq, integral_comp_iff, pole_comp, pole_add);
  - Coh/Saturation.lean (supermod, map_balance);
  - Coh/Band.lean (d_band, d_bandForm);
  - Slope/CohDefs.lean (D, slope, TensorCompat, Semi, Neutral).

  Never write `line N`. The ranges checked agree with the files at commit 25d68c0 (report).
- **C8, Checks and comparisons.**
  - The curve-model Checks of (1.5), (3.13) and (5.3) are illustrations and are not proved. Keep
    them so worded.
  - Each comparison with M3 takes one line and cites a definition or lemma number with its printed
    page (C3 for Lemma 5.4).

## Final targets

W is a coherent arithmetic category (CoherentArithmeticCategories §1(1.2)), with category W.C,
generic fibre η, degree d and bundles. A, B, C, D are objects of W.C and f an arrow; X, Y are cuts
of G; "rational for A" is Part I (1.5); [S] means W strict. All filed items are T1 and are proved in
OAI26lib (closed terms), as filed.

1. **Saturation and rational cuts** (filed (1.1)–(1.4); Coh/Saturation.lean). For any object A:
   - a cut U ≤ M(A) is saturated iff V ≤ U ⇔ η(V) ≤ η(U) for all V ≤ M(A), iff it is maximal in
     its η-fibre above it;
   - saturated cuts are closed under preimages and meets, and under images along f with ker f ≤ U
     and im f saturated;
   - every cut lies in a unique saturated cut with the same image, so sat_A(η(U)) is it;
   - sat_A(0) is the torsion part: A is torsion iff sat_A(0) = M(A), and a bundle iff
     sat_A(0) = 0.

   For a bundle A, sat_A is an injective lattice embedding of the rational cuts
   (sat_A(X ∩ Y) = sat_A(X) ∩ sat_A(Y)). deg_A(X) ≥ d(U) for every U with η(U) = X, with equality
   exactly when U = sat_A(X). T1.
2. **Degrees along arrows, exact sequences, gaps** (filed (1.5)–(1.7)).
   - Mono f: deg_A(X) ≤ deg_B(η(f)(X)), with equality when im f is saturated.
   - Epi f with ker η(f) ≤ X: deg_B(η(f)(X)) = deg_A(X) − d(ker f).
   - Preimages: the two formulas of (1.5)(c), (d).
   - Exact (f, g) with f mono: deg_B(X) ≤ deg_A(η(f)⁻¹(X)) + deg_D(η(g)(X)).
   - Rules (1.7)(a)–(e) for rel_d when η(U) ≤ η(V).

   The curve Check O(−P) → O shows that (1.5)(a) can be strict. T1.
3. **Supermodularity, the leading statement** (filed (1.8); Coh/Saturation.lean supermod,
   map_balance). Let A be a bundle and X, Y rational for A. Then
   deg_A(X) + deg_A(Y) ≤ deg_A(X ∩ Y) + deg_A(X + Y).
   - (a) For f : A → B, X rational for A and Y rational for B: the exact balance
     deg_A(X) + deg_B(Y) = deg_A(X ∩ η(f)⁻¹(Y)) + d(sat_B(Y) + f(sat_A(X))).
   - (b) Its bound with deg_B(Y + η(f)(X)).
   - (c) For B a bundle and any A: d(A) ≤ deg_A(ker η(f)) + deg_B(im η(f)).

   Headline. T1.
4. **Sums and graphs** (filed (1.9); Coh/Plus.lean).
   - Saturation of boxes U ⊞ V and of graphs Γ_f into a bundle.
   - Under [S], for bundles: rationality, sat and deg of X ⊞ Y are componentwise, with the bounds
     through in_i⁻¹ and pr_i, and deg(Γ_η(f)) = d(A).

   T1.
5. **Integral maps, isometries, "lies below", sums** (filed (2.1)–(2.4); Coh/Integral.lean,
   Coh/IntAdd.lean).
   - lift is the unique arrow over an integral map. Integral maps form an additive subcategory and
     lift is additive and functorial.
   - Isometries, and transport [S].
   - "Lies below" is a partial order up to [S]-equality. A below B gives d(A) ≤ d(B), and A = B
     when d(B) ≤ d(A) [S].
   - Integrality is transported along "lies below" and isometries. Sums are formed under [S].

   T1.
6. **Bundles at a rational cut, integral maps on intervals, full cuts** (filed (2.5)–(2.8);
   Coh/Interval.lean, Coh/IntervalIntegral.lean, Coh/Band.lean).
   - pre_A(X) and post_A(X), with their degrees and ranks, the lower and upper interval
     correspondences [S], the ends and the induced arrows.
   - Cancellation of integrality along saturated monos and along epis (2.6)(a), (b).
   - deg_A ≤ deg_B for A below B (2.6)(d), and deg_B(X) − deg_A(X) ≤ d(B) − d(A) (2.7)(c).
   - Full cuts: under [S] the bundles below C correspond to the full cuts of C, order-preservingly
     (2.8)(d).

   T1.
7. **The domain and the pole equation** (filed (3.1)–(3.4); Coh/Domain.lean pole_eq,
   integral_comp_iff). Assume [S]. Let p be rational from A to B, with S = sat_(A⊞B)(Γ_p) and
   A₀ = domain(A, B, p).
   - pr₁(S) is a full cut and A₀ lies below A.
   - (3.3)(d) pole(A, B, p) = d(A) − d(A₀).
   - (3.3)(e) For a bundle C and q integral C → A: p∘q is integral C → B iff q is integral C → A₀.
   - (3.3)(f) A₀ is the greatest bundle below A on which p is integral.
   - (3.4) pole ≥ 0, with pole = 0 iff p is integral. p is rational iff it is integral on some
     bundle below A.

   Headline (3.3)(d). T1.
8. **The pole calculus** (filed (3.5)–(3.8); Coh/Domain.lean pole_precomp, pole_extend, pole_comp,
   pole_add; Coh/Rational.lean). Assume [S].
   - (3.5)(c) pole(C, B, p∘q) = rel_d(im lift(q), im incl_(A₀,A)) for q integral C → A.
   - (3.6)(a), (b) Change of source.
   - (3.6)(c) pole(C, B, p∘q) ≤ pole(A, B, p) + pole(C, A, q) for q rational from C to A.
   - (3.7)(b) pole(A, B, p ± q) ≤ pole(A, B, p) + pole(A, B, q).
   - (3.8) For p iso: pole(B, A, p⁻¹) = pole(A, B, p) + d(B) − d(A), and p is an isometry between the
     two domains.

   Headlines (3.6)(c), (3.7)(b). T1.
9. **Rational maps: degrees, subquotients, composites, sums, cancellation** (filed (3.9)–(3.13);
   Coh/Rational.lean). Assume [S] except (3.9)(e).
   - (3.9)(b) deg_A(X) + deg_B(Y) ≤ deg_A(X ∩ p⁻¹(Y)) + deg_B(Y + p(X)) + pole(A, B, p), with the
     mono and kernel–image forms. (3.9)(e) is the integral case in every W.
   - (3.10) The poles of p_sub and p_quot sum to at most pole(p).
   - (3.11) Invariance under epi integral precomposition, and under postcomposition with saturated
     integral monos.
   - (3.12) Additivity on A ⊞ C → B ⊞ D, with domain A₀ ⊞ C₀, and subadditivity for pairs and
     copairs.
   - (3.13) Cancellation of epi and mono rational maps.

   T1.
10. **Bands and the bundles between two bundles** (filed (4.1), (4.2); Coh/Band.lean d_band,
    d_bandForm). For A below B:
    - band(A, B) is a torsion object with d(band(A, B)) = d(B) − d(A) (4.1)(c);
    - bandCut is monotone, with q⁻¹(bandCut(A, B, C)) = im incl_(C,B);
    - under [S], U ↦ bandForm(A, B, U) and C ↦ bandCut(A, B, C) are inverse order isomorphisms
      between the cuts of band(A, B) and the bundles C with A below C below B, and
      d(bandForm(A, B, U)) = d(A) + d(U) (4.2).

    Headline (4.1)(c). T1.
11. **Gaps under tensor products** (filed (4.3); Coh/Gap.lean).
    - rel_d(U·M(B), V·M(B)) = rel_d(U, V)·r(B) for a bundle B.
    - Symmetry under the exchange.
    - Bounds by r(S) along f with a bundle source S, and by r(D) for an epi D → B with D a bundle.
      The bound by r(D) also holds for the distance, and for d(U·Z) when η(U) = 0.

    T1.
12. **Roofs and forcing** (filed (5.1), (5.2); Coh/Roof.lean, Coh/Force.lean). Assume [S] except
    (5.1)(c).
    - A torsion object is the quotient of its roof's source by the roof's kernel, as an equality.
    - η of any arrow into a torsion object is 0, in every W.
    - An epi, an iso or a mono with the stated kernel, image, generic fibre and roof compatibility is
      p_U, id or i_U, and its target is A/U.

    T1.
13. **Degree law, slope class, semistability** (filed (5.3); Slope/CohDefs.lean D, slope,
    TensorCompat, Semi, Neutral; Slope/CohLaw.lean). No strictness is used.
    - D_A is the degree on the cuts of G with the rational cuts of A as regular elements and value
      deg_A.
    - For a bundle A, D_A is a degree law (SlopeLawsAndMaximisersPartII 1.1(b)), by (1.3), (1.4)(a)
      and (1.8).
    - slope(A) is the chosen slope law (SlopeLawsAndMaximisersPartII 3.5(a)).
    - Tensor compatibility, slope(A ⊗ B) = slope(A)·slope(B), is a hypothesis, never asserted.
    - Semistable of slope t: A is a bundle, d(A) = t·r(A), and deg_A(X) ≤ t·len X for every rational
      X. Neutral means slope 0.
    - Checks: a zero object is semistable of every slope; O ⊞ O(P) is not semistable.

    T1 (definitions, and the degree-law clause).

General statements (principle 3). Each is a final target beside the filed ones, which stay as
filed.

- **G1 (item 1.10), the calculus on every object.**
  - The bundle hypothesis in "rational for A" is used by no route of (1.3)(c), (1.5), (1.6) and
    (1.8).
  - Statement: for every object A (bundle or not), the cuts η(U), U ≤ M(A), are closed under ∩
    and +, and sat_A(X ∩ Y) = sat_A(X) ∩ sat_A(Y).
  - (1.5) and (1.6) hold for arbitrary objects, with "rational for" read as "the image under η of a
    cut of".
  - Supermodularity deg_A(X) + deg_A(Y) ≤ deg_A(X ∩ Y) + deg_A(X + Y) holds for all such X, Y.
    The balance (1.8)(a) and the bound (1.8)(b) hold for any f : A → B, X = η(U′), Y = η(V′).
  - Route: as filed. Saturated cuts of an arbitrary object are closed under meets and preimages
    ((1.1)(d)), every image of a cut has its saturation ((1.2)(a)), and (1.4)(b) is for any object.
  - The filed forms are the case of bundles. T1 (written here).
- **G3 (item 1.11), the defects are degrees of torsion objects.** This is M3 Lemma 5.4's own form
  (its two displayed identities, p. 489), which the Lean weakens to inequalities.
  - Let A be a bundle, X, Y rational for A, U = sat_A(X), V = sat_A(Y). Then U + V ≤ sat_A(X + Y),
    and the subquotient T = sat_A(X + Y)/(U + V) is a torsion object. Moreover
    deg_A(X ∩ Y) + deg_A(X + Y) − deg_A(X) − deg_A(Y) = d(T) ≥ 0, with equality iff U + V is
    saturated in A.
  - Likewise, in (1.8)(a)–(b) the defect is d(sat_B(Y + η(f)(X))/(sat_B(Y) + f(sat_A(X)))), zero
    iff that sum is saturated in B.
  - In (1.8)(c), for B a bundle, the defect is d(sat_B(im η(f))/im f), zero iff im f is saturated
    in B.
  - Route: the two cuts have the same image under η, so the subquotient has rank 0; Part I (2.3)
    gives its degree as the difference, and pos with (2.4) gives the equality case. T1 (written
    here).
- **G2 (item 5.4), the stability function and the semistable bundles of one slope.** Let W.C
  carry Mathlib's abelian structure (AbelianCategoriesWithLength §3(g)) and be essentially small.
  - (i) d and r are additive on short exact sequences (Part I (2.1), (2.3)). So Z = −d + i·r is a
    `TauCeti.AbelianK0.AdditiveInvariant` W.C ℂ, and its image under `TauCeti.AbelianK0.lift` is a
    `CategoryTheory.StabilityFunction` on W.C: a nonzero object has r > 0, or is torsion with
    d > 0 by pos.
  - (ii) A bundle A that is not a zero object is semistable for Z
    (`CategoryTheory.StabilityFunction.IsSemistable`) iff it is semistable of slope d(A)/r(A) in
    the sense of (5.3)(d).
  - (iii) For each real t, the objects semistable of slope t in the sense of (5.3)(d) (zero objects
    included) are exactly `Z.slice φ_t`, where φ_t ∈ (0, 1) is the phase of −t + i. Hence they are
    closed under extensions, kernels and cokernels (the instances on
    `CategoryTheory.StabilityFunction.slice`; BridgelandStability §2.1). So they form an abelian
    full subcategory with exact inclusion: M3's remark after Definition 5.12 (p. 493).
  - Route for (ii): subobjects of a bundle are bundles, phase is increasing in d/r for r > 0, and
    a subobject with image X under η has degree at most deg_A(X), with equality at sat_A(X)
    ((1.4)(b), (2.5)(a)).
  - Route for (iii): an object of phase φ_t < 1 has no torsion subobject (phase 1), so it is a
    bundle.
  - If Part I's design states (i) (its filed Compare names −d + i·r as a stability function), cite
    it there. Written here.

## Suppliers

The filing asks no supplier for an addition. Each cited supplier statement was read where it stands
(report, "Supplier contracts"). None of the nine is on main, in an open roadmap pull request or in
the merge order (C2).

- **CoherentArithmeticCategories** (base; board target #45712, claimed, no triage file). Its filed
  numbering:
  - §1: (1.1) bundle_iff, pos, torsion, cover; (1.2); (1.3) rank and Tor; (1.4) saturation and
    sat_A; (1.5) Host, Reg and deg_A; (1.6) Integral, lift, Below, incl; (1.7) transport; (1.9)
    Strict with rename, compare and the roof rules; (1.10) Rational, pole, domain; (1.11) band,
    bandProj, bandCut, bandForm.
  - §2: (2.1) rank; (2.2) torsion objects; (2.3) degree; (2.4) monotonicity; (2.6) bundles; (2.7)(a),
    (c)–(e) arrows and bundles; (2.9) d(U·M(B)) = len η(U)·d(B) + d(U)·r(B).
- **AbelianCategoriesWithLength** (board design #46901):
  - §1(a), (c): categories with cuts, chosen subobjects and quotients;
  - §2: images and preimages;
  - §3(b)(i): boxes, U ⊞ V = pr₁⁻¹(U) ∩ pr₂⁻¹(V);
  - §3(c): the graph criterion and the rule on squares;
  - §3(d): factorisation;
  - §3(e): induced maps;
  - §3(g): Mathlib's `Abelian`, for G2;
  - §4(a), (b): charges, rel_c and rank–nullity, giving (C1)–(C5).
- **AbelianCategoriesWithLengthPartII** (board design #46900):
  - §1(b), (d): exact maps keep 0, M, +, ∩, images and preimages;
  - §1(g): domains of total maps are closed under subobjects;
  - the remark on factors (filed §3, closing remark; its brief's 1.1(i)): A/ker f ≅ im f, and epis
    with one source and kernel are isomorphic under the source.
- **TensorAbelianEnvelopes** (board design #47178):
  - (1.6) rectangle products;
  - (1.9) StrictZero;
  - (2.2) the first rules, im(f ⊗ g) = im f·im g;
  - (4.7) Rect and Strict.
- **TensorAbelianEnvelopesPartII** (board design #47189): 1.4, Rect for symmetric monoidal PP
  maps.
- **TensorAbelianEnvelopesPartIII** (board design #47197):
  - 4.4, a citation item: for a total map the conditions on domains are void, so the statements on
    PP and symmetric monoidal maps it points to (AbelianCategoriesWithLengthPartII §1, §5(e),
    TensorAbelianEnvelopes §4(4.5)–(4.11), TensorAbelianEnvelopesPartII 1.4) apply to η. The filing
    uses it for induced arrows under η ((2.5)(f)) and for η(U·P) ≅ η(U)·η(P) ((4.3)(b));
  - 4.5, the exchange of summands (Mathlib `CategoryTheory.Limits.biprod.braiding`), for (3.8)(a).
- **TensorAbelianEnvelopesPartV** (board target #45605, triage submitted): 1.3, the rules under
  StrictZero and the test for zero objects, for (2.5)(e).
- **SlopeLawsAndMaximisers** (board design #47119): 1.1(a), (f), laws and their convolution
  product, for (5.3)(c).
- **SlopeLawsAndMaximisersPartII** (board design #47117):
  - 1.1(a), (b): degrees and degree laws;
  - 3.5(a): the slope law;
  - 3.5(c): its comparison with "deg ≤ t·len";
  - 5.7(b): the cuts of a category with cuts and a length as a lattice with an isotone valuation.
  - Follow its C7 encoding of degrees (`WithBot ℝ`, with the pair form translated in Conventions).
- **Tau Ceti** (pinned):
  - `CategoryTheory.StabilityFunction` with `phase`, `IsSemistable`, `slice` and the instances
    `IsClosedUnderExtensions`, `IsClosedUnderKernels`, `IsClosedUnderCokernels` on `slice`
    (TauCeti/CategoryTheory/Abelian/StabilityFunction.lean);
  - `TauCeti.AbelianK0`, `TauCeti.AbelianK0.AdditiveInvariant`, `TauCeti.AbelianK0.lift`
    (TauCeti/CategoryTheory/GrothendieckGroup/Abelian.lean), for G2;
  - `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean), for the reading of (1.8);
  - comparison only: `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean).
- **Mathlib** (pinned):
  - `CategoryTheory.Abelian`, `CategoryTheory.Mono`, `Subobject`,
    `CategoryTheory.Limits.biprod.braiding`, `Complex.arg`;
  - comparison only: `CategoryTheory.Abelian.TorsionTheory`
    (Mathlib/CategoryTheory/Abelian/TorsionTheory/Basic.lean).
- **Main, cited for G2:** BridgelandStability §2.1 (semistable objects of one phase form an abelian
  subcategory).

## Consumers

Each board issue was read as data, and the ids it cites are listed. All are filed items of this
part.

- **CoherentArithmeticCategoriesPartIII** (#45714):
  - (1.1), (1.2), (1.4), (1.8);
  - (2.1)–(2.8), with (2.3) cited 13 times;
  - (3.2)–(3.9), (3.11), (3.12);
  - (4.1), (4.2);
  - (5.1), (5.2).
- **CoherentArithmeticCategoriesPartIV** (#45715): (1.8).
- **CoherentArithmeticCategoriesPartV** (#45716): (1.1), (1.3), (1.8), (2.1), (2.2), (2.5), (3.4),
  (5.2).
- **PlacesAndFreshTilts** (#45870): (2.1), (2.3)(a), (b), (5.2)(a), (b).
- **PlacesAndFreshTiltsPartII** (#45871):
  - (1.2), (1.3)(a)–(d), (f), (1.4)(a), (b), (1.8)(a)–(c);
  - (2.3)(a), (c), (2.5)(a), (2.8)(c), (d);
  - (4.1)(d).
- **CoherentArithmeticCategories** (Part I): forward prose pointers only (C3).
- **End goal named by the filing:** RankAndOrderOfVanishing (open roadmap pull request), through
  Parts IV–V and limits of such categories along ultrafilters.

## Sources

Both sources are recorded in `packages/CoherentArithmeticCategoriesPartII/sources.toml`. Both are
legal (the authors' public repository, Apache-2.0, licence class author-page), certified, at commit
25d68c0.

- **OAI26RHE** (M3 of the filing): OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and
  their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition. Machine-written
  and not peer reviewed. Printed pages equal the page positions. The locators are checked in its
  text:
  - Definition 5.3 (p. 488);
  - Lemma 5.4 with its two displayed identities (p. 489);
  - Definition 5.6 and the text after it, on domains, subadditivity, inverses and tensoring by a
    bundle (pp. 489–490);
  - Definition 5.8 (p. 490);
  - Definition 5.12 and the paragraph after it (p. 493);
  - Definition 5.13 (p. 493).

  Compared only. No statement of this roadmap rests on it.
- **OAI26lib**: the formal library in openai/math, folder lean/, keyed by
  BSD/RADCOM/C03/Coh/Domain.lean. The files of the filed Source lines are under
  lean/OAI/NumberTheory/BSD/RADCOM/C03. Seven more files were read at the same commit, with no sorry
  and no axiom: Coh/Saturation, Band, Rational, Gap, Roof and Slope/CohDefs, CohLaw. They are cited
  by file and declaration name (C7).
- No book or paper is needed. The comparisons are roadmaps on main or in open pull requests, and
  the Mathlib and Tau Ceti declarations named above. There is no references request.

## Risks

- **R1, a board-only base and suppliers.** Part I is still in triage, and the eight other suppliers
  are board designs or targets. None is in the merge order.
  - Citations stay bare until each opens a pull request (C2). Placement in the merge order comes
    after all nine.
  - A renumbering by Part I's design would break this part and its five consumers. All of them cite
    Part I's filed (n.m), so this is unlikely. Re-check at design time.
- **R2, the size of the acceptance test.**
  - The five headlines need Part I's definition of a strict coherent arithmetic category, restated
    (C6): a structure with many fields over AbelianCategoriesWithLength's and
    TensorAbelianEnvelopes' encodings, none of them in the libraries.
  - If those encodings are not fixed when the design runs, it must fix them as
    AbelianCategoriesWithLength's C1 recommends and say so. N1 would shrink the test if Part I
    offers a tensor-free parent structure.
- **R3, encoding of strictness.** The [S] statements are equalities of objects (C5). A design that
  moves to statements up to isomorphism would change the theorems the consumers cite. Keep Part I's
  encoding.
- **R4, G2's bridges.** G2 needs W.C with Mathlib's abelian structure (AbelianCategoriesWithLength
  §3(g)), essential smallness, and d, r as `TauCeti.AbelianK0.AdditiveInvariant`. If the suppliers'
  bridges are not delivered, G2 writes the additive invariant from the additivity on short exact
  sequences itself. The libraries contain everything else.
- **R5, section-check pitfalls.**
  - M3's displayed equation numbers (C3).
  - The forward pointer to Part III (C3).
  - "Name, Part …" forms (C2).
  - Citations of the board-only names in Conventions bullets that contain the *Needs:* marker.
- **Sources.** These are machine-written and unrefereed. Every filed statement is a closed term of
  OAI26lib, and every route is written in the filing; the report spot-checks the mathematics. No
  text is missing.
