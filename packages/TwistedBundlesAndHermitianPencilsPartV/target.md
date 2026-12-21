Verdict: part-ii
Name: TwistedBundlesAndHermitianPencilsPartV
Base: TwistedBundlesAndHermitianPencils
Owner: none

## Scope

**TwistedBundlesAndHermitianPencils, Part V: Frobenius on jets, the three endpoint statements, and the
exclusion statement.**

This is the last of five parts, filed as #40793. The other parts:

- Part I, TwistedBundlesAndHermitianPencils (#40654). Content pull request #7673 (draft), accepted at
  review; merge order 307.
- Part II, TwistedBundlesAndHermitianPencilsPartII (#40708). Design submitted (job #41635, board PR
  #41841), with ids 1.1–4.3.
- Part III, TwistedBundlesAndHermitianPencilsPartIII (#40712). Design submitted (job #41617, board PR
  #41865), with ids 17.1–25.1.
- Part IV, TwistedBundlesAndHermitianPencilsPartIV (#40792). Triaged (board PR #41942); its design job
  #41948 is available, with no design yet.

The series runs in one direction, I → II → III → IV → V. Part V continues it, so the verdict is
`part-ii` with Part I as Base, as for Parts II–IV. The other parts already name this one as the home of
what they leave open:

- Part I's Downstream consumers and Scope plan "an instance of the exclusion statement of §4.5" here.
- Part IV's triage (D5 and Boundaries) puts here the routes of its three named statements (its 2.4,
  3.1, 3.2), the unconditional compression statement, and the instance of the exclusion statement.
- Part III's Downstream consumers: "Part V proves the exclusion statement … from the geometric
  deformation statement (25.1) and the compression statement of Part IV".
- RankGapsOnThickCrosses (#7685) and RankGapsOnThickCrossesPartII (board PR #41415) list this part as a
  consumer of their §§1.2, 1.4, 2.3, 2.6, 2.8, 3.1 and 8.3, 14.3, 15.1, 15.3.

**Part V owns** four layers. The filed section numbers are kept (D2).

- **Layer 1, Frobenius and the endpoint statements (§§1–5).**
  - §1: Frobenius on thickenings and jets (1.1); returns from jets (1.2).
  - §2: the notions of Part IV used here, cited and not restated (2.1).
  - §3: good pushes, the route of Part IV 3.1's named statement (3.1).
  - §4: vanishing on dilated families, the route of Part IV 3.2's named statement (4.1).
  - §5: availability, Part IV 2.4's named statement, with its route in §11 (5.1).
- **Layer 2, roots, rounding and comparison (§§6–8).** Root transport (6.1–6.3); rounding of charges
  (7.1–7.3); the regularity budget and the comparison at the marks (8.1–8.4).
- **Layer 3, stabilisers, sampler and availability (§§9–11).** Stabilisers (9.1–9.2); the sampler on a
  curve, clouds and tame payloads (10.1–10.3); the proof of availability (11.1); the three endpoint
  statements and the compression statement without hypotheses (11.2, new).
- **Layer 4, the exclusion statement (§§12–13).** The filed statements 12.1–12.4; the exclusion
  statement for every prime (12.5, new); the Tate conjecture for divisors on surfaces over finite
  fields (13.1, new) and, under the merge-order condition of D4, its function-field consequence (13.2).
- **Supplier additions** B1–B7 (D6): general statements written in the filed Needs lines, each stated as
  a unit at the end of a supplier layer.

**Boundaries.** These are not owned here.

- **Part I.** Root data and c₁ (Conventions (iii), (v); §1.1); injectivity at the generic point (§3.1);
  Frobenius germs, the strong property, pairs and relative classes, curve-zero classes and the bound,
  the exclusion statement Excl(k) and Excl(p) as definitions (§§4.1–4.5); the deductions 5.1–5.3.
- **Part II.** Line bundles trivial along a closed subscheme (Conventions (i)); the endpoint sheet (4.3,
  filed "§16"), named in prose only.
- **Part III.** Paths and jets (20.1), dilated families (20.2), deformation data (24.1), sufficiency
  (24.2) and the geometric deformation statement (25.1).
- **Part IV.** Its Conventions; carried classes and pair classes (0.1–0.4); modules, x-flatness, fit and
  good modules, iterated extensions and hits on jets (§1); jet templates, admissibility, sampling and
  the availability statement (2.1–2.4); the push laws, the dilation laws and the two named statements
  (3.1–3.2); common rank (7.2); the compression statement given the three named statements (12.1).
- **RankGapsOnThickCrosses (RGTC).** Conventions (i)–(iii), with (EB) as theorems; flags, panels, marked
  points (1.1–1.2) and boards from Frobenius (1.4); the cochain model, twisted lines, Gerb(X), twisted
  bundles, charge and neutrality (2.1–2.3); bounds (2.6); lifting of roots and levels (2.8); the rules of
  regularity applied (3.1).
- **RankGapsOnThickCrossesPartII (RGTC II).** The expansion law (8.3), the score gap (14.3), the push law
  (15.1), frames, hits and compressed families (15.2) and bounded exponent (15.3).
- **DivisorClassesOnSurfacesOverFiniteFields (DCS).** Its predicates and joints; prose only, except 13.2
  (D4).
- **The tree and the libraries.** Cited at their homes (Suppliers).

**Comparison paragraphs, not targets.** The filed §13(a) (what this part discharges of DCS) and §13(b)
(the manuscript's §12 against §§1–11) become comparison paragraphs in Scope and ownership, as in Parts I,
III and IV. §13(a) is rewritten against the current DCS design (D3).

### Decisions of this triage (binding on the design)

- **D1. Verdict `part-ii`; no merge, no duplicate.**
  - **Search.** Main; the 72 open roadmap pull requests of the job index (with Part I #7673, RGTC #7685,
    RT #7661, PlanarPricesInPositiveCharacteristic); every board package (with Parts II–IV, RGTC II
    #41415, DCS #40568); and every open target and design on the board.
  - **Objects searched for.** Returns from jets and Frobenius factorisation through thickenings; push
    laws and goodness of Frobenius pushes; dilation laws and torsion-freeness over a base curve;
    availability and abundance of jet templates; transport of n-th roots of twisted lines; rounding of
    charges by Euclidean division of digits; uniform regularity budgets; hits at marked points;
    stabiliser bundles lifted through jets with fixed determinant; a bundle tracking every degree-0
    line on a curve; kernel (syzygy) bundles; simultaneously nonspecial twists; general position over
    an infinite field; and instances of the exclusion statement.
  - **Result.** No roadmap or package states these, apart from the suppliers named in Boundaries.
    LefschetzPencilsAndVanishingCycles has a kernel bundle of evaluation at a point (a different
    object); AlgebraicCurves on main puts nonspecial refinements outside its scope;
    AlgebraicModuliForArithmeticGeometry §1.9 (#7685) has negative vanishing for powers of one ample
    bundle only.
  - **DESIGN-TwistedBundlesAndHermitianPencilsPartIV (#41948)** is this part's supplier. Its triage
    states the three endpoint statements as definitions and leaves their routes, the unconditional
    compression statement and the instance of the exclusion statement to this part. Part V is not
    narrower than that design: it holds a different set of statements. No merge.
  - **TARGET-DivisorClassesOnSurfacesOverFiniteFieldsPartII and PartIII (#41544, #41545)** concern
    Picard functors, Jacobian retracts and the ℓ-primary part of Ш. They share no object with this part.
  - **RGTC II** owns bounded exponent; this part only applies it (12.2–12.5).
- **D2. Numbering.** Sections are numbered k.n, with the family's convention that §k(x) is §k.n for the
  n-th letter x.
  - §1(a) → 1.1 (with clauses (i), (ii)); §1(b) → 1.2 (the definition and clauses (iii)–(v)); §2 → 2.1;
    §3 → 3.1; §4 → 4.1; §5 → 5.1; §6(a)–(c) → 6.1–6.3; §7(a)–(c) → 7.1–7.3; §8(a)–(d) → 8.1–8.4;
    §9(a)–(b) → 9.1–9.2; §10(a)–(c) → 10.1–10.3; §11 → 11.1; §12(a)–(d) → 12.1–12.4.
  - New ids: 11.2 (the endpoint statements and compression), 12.5 (exclusion for every prime), 13.1 and
    13.2 (D4).
  - No other roadmap cites a numbered section of this part yet, so no id is frozen by a citer; the
    filed order is kept for traceability.
- **D3. Locators of other roadmaps.** The filing uses ids that the designs have changed. The design
  uses the right-hand column and re-checks it when it starts.

  | Filed | Use in the design |
  |---|---|
  | Part I §3(a); §4(a)–(e); §5(b) | Part I 3.1; 4.1–4.5; 5.2 (and 5.3(b) for 13.1) |
  | Part I §6(c)–(d) | Part IV 0.3–0.4 (Part IV D4: Layer 0 moved there; if Part I takes it back, its new ids) |
  | Part II Conventions (i); §16 | Part II Conventions (i); Part II 4.3 (prose) |
  | Part III §20(a)–(b); §24(a)–(b); §25 | Part III 20.1, 20.2; 24.1, 24.2; 25.1 |
  | Part IV §1; §2(a)–(d); §3(a)–(b); §12(a) | Part IV §1; 2.1–2.4; 3.1–3.2; 12.1 |
  | RGTC §1(a)–(d); §1(d)(ii) | RGTC 1.1–1.4; 1.4(ii) |
  | RGTC §2(a)–(c), (f), (h); §3(a); §3(a)(i), (vii) | RGTC 2.1–2.3, 2.6, 2.8; 3.1; 3.1(i), 3.1(vii) |
  | RGTC "§2 Needs" (affine pushforward, projection formula, base change) | SchemeAndStackFoundations §0.32 (#7685) |
  | RGTC "§3 Needs" (rules of regularity), filed under AMAG §1.5 | AlgebraicModuliForArithmeticGeometry §1.8 (#7685) |
  | RGTC "§5 Needs" (layers of multiples of a Cartier divisor), filed as SSF §5.9 | SchemeAndStackFoundations §2.28 (#7685); §5.9 is the relative intersection pairing and does not apply |
  | RGTC "§7 Needs" (onto on top cohomology; subframes) | SchemeAndStackFoundations §2.29(a), (c) (#7685) |
  | SSF §0.29 "with the addition (Frobenius and thickenings)" | SchemeAndStackFoundations §0.34(a), (b) (#7685) for two clauses; B1 for the third |
  | SSF §0.29 (relative Frobenius of a smooth morphism, rank) | SchemeAndStackFoundations §0.29 (main) and §0.34(e) (#7685) |
  | RGTC II §§8(c), 14(c), 15(a)–(c) | RGTC II 8.3, 14.3, 15.1–15.3 |
  | DCS §6; §7; §8; §11 | DCS 7.3 (J6, with the planar input 6.1); 8.4 (J7); 8.5 (J8); Scope paragraph "Provenance of the formal statements", 9.1 and 10.7–10.8 (prose) |
  | MS "printed number with the line of build/main.tex" | printed number and page only (Sources) |
  | Lean "file:line" | file and declaration name, never a line |

  - The filed §13(a) quotes a DCS sentence ("a strong form with four further inputs … seven inputs")
    that the current DCS design no longer has. The design rewrites it against DCS's provenance
    paragraph, 9.1 and 10.7–10.8.
  - The filing's universe convention (schemes in universe 0) becomes Part II's and RGTC's: schemes are
    arbitrary, and the universe-0 forms are special cases.
- **D4. Hypotheses discharged by suppliers; the unconditional targets.**
  - **(EB) is not a hypothesis.** RGTC Conventions (iii) makes the facts of (EB) theorems of
    SchemeAndStackFoundations §§2.11, 2.26 and EtaleCohomologyFoundations §F.0.4. Statements of §§5–7 and
    11 that the filing writes "given (EB)" are stated without it; their routes say "(EB) used". The
    formal library's class EtIntegralBC in universe 1 is a comparison remark.
  - **Injectivity at the generic point is not a hypothesis.** It is Part I 3.1, a theorem (through
    PurityForFlatCohomology §7.9), and Part IV 0.4 (its G1) uses it. 12.1–12.4 cite it.
  - **Compression is not a hypothesis.** Part IV 12.1 is proved there given Part IV 2.4, 3.1 and 3.2;
    this part proves those three (5.1/11.1, 3.1, 4.1). 11.2 states the compression statement with no
    hypothesis. This is the assembly Part IV's D5 assigns here.
  - **Exclusion for every prime (12.5).** The seven inputs of the formal library's instance are, in the
    tree, theorems of sections earlier in the merge order: RGTC II 8.3, 15.1, 14.3 and 15.3(ii) (whose
    planar input is PlanarPricesInPositiveCharacteristic §6.4(c) with
    RankTestsAndBlockApproximation §§6.2(a), 8.7(b)); Part I 3.1; 11.2; Part III 25.1. So Excl(p) holds
    for every prime p. The formal library has the same closed term (Assembly/TateSurface.lean,
    SurfaceTate.Exclusion.functionBSD).
  - **The surface statement (13.1).** Part I 5.3(b) gives, from Excl(p), the Tate conjecture for divisors
    on every smooth projective scheme of dimension at most two over a finite field of characteristic p.
    13.1 states it for every p. The formal library's closed terms are Mu.SurfaceStrong.functionBSD and
    Mu.FinishSurface.functionBSD, whose further class inputs Part I 5.2–5.3 replaces by theorems.
  - **13.2 (merge-order condition).** DCS Layer 5 (its 5.2 and 5.4) proves finiteness of Ш and the Birch
    and Swinnerton-Dyer formula for abelian varieties over global function fields given SurfaceTate(p).
    DCS cites no part of this series. If DCS precedes this part in the merge order when the design
    starts, 13.2 states these for every characteristic, from 13.1, after checking that 13.1 is DCS's
    SurfaceTate(p) (Part I's Scope identifies it with DCS's (C_ℚ)). Otherwise 13.2 is not a target and the
    same sentence goes to Downstream consumers.
  - **The departure from the filing.** The filing says that nothing here asserts the strong statement or
    the exclusion statement without its inputs. That sentence describes the formal library's class
    form. In the tree every input is a theorem of a supplier, and principle 3 (the general statement
    beside the filed one) asks for the unconditional forms. The filed conditional forms stay final
    targets (12.3, 12.4). If any supplier section in this chain becomes a named hypothesis, 12.5, 13.1
    and 13.2 name it as their hypothesis and stay targets in that form.
- **D5. Generality.** Each filed form stays a final target. Beside it:
  - **G1 (1.1(ii)).** For every scheme Y of characteristic p and every closed subscheme Z whose ideal I
    has s^(p^a) = 0 for all local sections s of I, the a-th absolute Frobenius of Y factors uniquely
    through Z, as ρ : Y → Z with ρ∘i = F_a of Z, and ρ is affine. The jet case (1 ≤ j ≤ p^a) is the
    filed form. This is addition B1.
  - **G2 (3.1).** The push laws hold for every panel over every perfect field of characteristic p. The
    filed form (k algebraically closed) is the named statement of Part IV 3.1. The filing records that
    its proof needs only perfectness (dimensions kept by Frobenius pushes; NashBlowups §5.3 at the marks,
    where D is regular with residue field k). The design checks each step over a perfect field; a step
    that needs more sets the general form at what it needs.
  - **G3 (4.1).** The dilation laws hold for every dilated family over every perfect field of
    characteristic p, with the same check (the flat Frobenius of the base curve, SchemeAndStackFoundations
    §0.34(e)). The filed form (k algebraically closed) is the named statement of Part IV 3.2.
  - **G4 (5.1).** The hypothesis "X smooth over k" is implied by the others: the total space of the path
    is smooth of relative dimension 2 over its base, and X is its fibre over the k-point b (Part III
    20.1). The design states availability without it and records this as a Check. The formal library
    asks only π of the path smooth of relative dimension 2 and D smooth
    (HermitianEndpoint/Proof.lean, abundant).
  - **G5 (8.1, 8.3).** 8.1 holds for every polarised (X, L) (AlgebraicModuliForArithmeticGeometry §1.8).
    8.3 holds over every infinite field, in every characteristic (general position needs only
    infinitely many scalars).
  - **G6 (10.1).** The sampler on a curve holds over every algebraically closed field, in every
    characteristic.
  - **G7 (6.1).** Its first two clauses hold for elements of any commutative group (written as twisted
    lines up to isomorphism); the third needs a scheme of prime characteristic.
- **D6. Supplier additions.** The filed Needs lines write seven general statements as additions to the
  tree. The design states each as a unit at the end of a supplier layer (as Part IV's D6 does), with ids
  fixed at design time; the package delivers them in `additions/`. Each cites only roadmaps earlier in
  the merge order than its host.
  - **B1. Frobenius through a thickening** (SchemeAndStackFoundations Layer 0, after §0.34 of #7685): G1.
    The other two filed clauses (F^*L ≅ L^(p^q); the preimage of V(x^m)) are §0.34(a)–(b) and are cited.
  - **B2. Regularity under a fixed pullback** (AlgebraicModuliForArithmeticGeometry Layer 1, after §1.8
    of #7685). For (X, L) and (Y, K) polarised, f : Y → X and b ∈ ℤ there is C, depending on f and b,
    such that f^*M is K-regular at C for every locally free M that is L-regular at b, with no relation
    between f^*L and K; with the tensor rule, N ⊗ f^*A is K-regular at d + C′. §1.8(d) asks f^*L ≅ K^q
    and is the uniform case.
  - **B3. Negative twists and kernel bundles on proper curves** (SchemeAndStackFoundations Layer 3,
    after §3.3): (a) on an integral proper curve, for a vector bundle E there is c with
    H⁰(E ⊗ N) = 0 for every line bundle N of degree at most c; (b) syz(M), the kernel of evaluation,
    with its exactness, onto and bijectivity clauses, rank and determinant for globally generated
    bundles, and syz(A/A(−rz)) as an iterated extension of r copies of O(−z). AlgebraicModuliForArithmeticGeometry
    §1.9 (#7685) covers only twists by powers of one ample bundle.
  - **B4. Simultaneously nonspecial twists** (SchemeAndStackFoundations Layer 3, after §3.2): on a smooth
    proper geometrically connected curve of genus g over an algebraically closed field, finitely many
    L_i and δ with deg L_i + δ ≥ g − 1 admit one A of degree δ with every H¹(L_i ⊗ A) = 0.
  - **B5. General position and affine covers by unit loci** (SchemeAndStackFoundations Layer 2, after
    §2.6): a morphism of vector bundles of equal rank bijective at finitely many given points, over an
    infinite field, when M^∨ ⊗ N is globally generated; a cover of a noetherian Z of dimension δ with an
    ample bundle by δ + 1 affine unit loci trivialising finitely many given line bundles, with Čech
    cohomology computing quasi-coherent cohomology when Z is separated.
  - **B6. Generation along thickenings** (filed under SchemeAndStackFoundations §4.6; the design may
    place it after §2.28 of #7685, whose layers it uses): iterated extensions of globally generated
    modules with vanishing H¹ are globally generated with vanishing H¹, and its consequence along V(t^j)
    for a function t that is a nonzerodivisor in every local ring.
  - **B7. Deformation with fixed determinant** (SchemeAndStackFoundations Layer 4, after §4.6): a vector
    bundle lifts along a square-zero thickening with a prescribed determinant when the Čech H² of
    traceless endomorphisms twisted by the ideal vanishes on an affine cover with affine
    intersections. §4.6 has the line-bundle case only.
  - The cited (not added) units of #7685 are SchemeAndStackFoundations §§0.32, 0.34, 2.26–2.29 and
    AlgebraicModuliForArithmeticGeometry §1.8. Their ids may change when #7673 and #7685 merge (D10 of
    Part IV: two different §2.26 units).
- **D7. Routes and statuses.**
  - Status words are not routes. The filed T2 sections get complete routes: 3.1, 4.1, 8.3, 8.4, 9.1,
    10.1 and 10.3. The filed outlines name every step and the files that carry them.
  - The T1 routes (1.1–1.2, 6.1–6.3, 7.1–7.3, 8.1–8.2, 9.2, 10.2, 11.1, 12.1–12.4) are written out as
    filed, with the ids of D3.
  - 11.2, 12.5, 13.1 (and 13.2) are assemblies of one or two lines each.
- **D8. Statement corrections the design makes.**
  - 12.2 (filed §12(b)) adds that the panel of the board has U.X smooth over k. Compression and hits are
    defined only for such panels (Part IV D8; RGTC II 15.2). The route of 12.3 applies 12.2 only to
    boards on the panel of Part III 25.1, which is smooth, so 12.3 and 12.5 are unchanged.
  - 12.1–12.4 drop "given injectivity at the generic point" and 11.2 replaces "the compression statement"
    as a hypothesis (D4); the filed conditional forms stay as records of the formal library's classes.
  - 8.4's "module of G′|_C′" is defined only at a neutral restriction (Part IV D7: calm, not
    "pointed"; the caution of RGTC II 15.2 is discharged there).
  - Hits and tracking at points (filed Conventions (i)) are Part IV §1's if its design defines them; the
    design checks and cites them rather than defining them twice.
  - Library identifiers appear only in Locator lines.
- **D9. Names.** Part IV's: *jet templates* for the templates on C_(j,m) (RankTestsAndBlockApproximation
  §1.1 calls the members of a repertoire templates), *repertoire* for the filing's other word, *calm*
  for "pointed".
- **D10. Timing.** The design should start after Part IV's design is accepted, so that it cites Part
  IV's ids for §1 and Layer 0 (2.1–2.4, 3.1–3.2 and 12.1–12.2 are frozen by Part IV's D2 already).

## Final targets

Notation:

- k is a field of characteristic p > 0; F_q is the absolute p^q-Frobenius.
- Panels, flags, D_m, corners and marked points are RGTC 1.1–1.2; boards, tilts and their scales are
  RGTC 1.3–1.4; Gerb(X), twisted lines, curvature, twisted bundles, charge, neutral and calm are RGTC
  2.1–2.3 and 2.8; bounds are RGTC 2.6 (AlgebraicModuliForArithmeticGeometry §1.8).
- Paths, jets X_j, dilated families, deformation data and sufficiency are Part III 20.1, 20.2, 24.1,
  24.2. C_(j,m), Fr_(q,m), Fr_(q,j,m), modules, fit and good modules, iterated extensions, jet templates,
  admissibility and sampling are Part IV Conventions, §1 and 2.1–2.3.
- Locators name files of OAI26lib (commit 25d68c0) under lean/OAI/AlgebraicGeometry/FunctionFieldBSD,
  with declarations.

**Headlines.**

- **11.2, the endpoint statements and compression.**
  - (a) The three named statements of Part IV hold: availability (2.4), good pushes (3.1) and vanishing
    on dilated families (3.2), by 11.1, 3.1 and 4.1 here.
  - (b) The compression statement of Part IV 12.1 holds with no hypothesis. Let k be algebraically
    closed of characteristic p, U a panel of degree d over k with U.X smooth over k, and Δ deformation
    data for U. There is A ∈ ℕ such that, for every n ≥ 1 prime to p at which Δ is sufficient, every root
    datum z of order n on Spec k and every curve-zero α ∈ H²(U.X, D_U; ℤ/n), there are g ∈ Gerb(U.X)
    carrying the pair class c_Δ·α along z (Part IV 0.3), r ≥ 1, and twisted bundles G_i (i < n) of index
    {0, …, r − 1} and charge g^i forming a family compressed of degree A (RGTC II 15.2).
  - Route: Part IV 12.1 with (a).
  - Locator: Assembly/TateSurface.lean (Endpoint.PushGood.functionBSD, Endpoint.DilateVanish.functionBSD,
    Endpoint.Available.functionBSD, Carrier.Compression.functionBSD).
- **12.5, the exclusion statement for every prime.**
  - For every prime p, Excl(p) of Part I 4.5 holds. That is: for every algebraically closed field k
    algebraic over 𝔽_p, every integral surface Y over k and every prime ℓ ≠ p, there are an integral
    surface X over k, a k-morphism g : X → Y that is an isomorphism over a nonempty open of Y, and a
    closed subscheme D ⊂ X that is a curve over k, such that for all sufficiently divisible n the bound
    holds for (F_n, ℓ, p^n) on the pair (X, D) (Part I 4.4).
  - Route: 12.3, with Part III 25.1, 11.2(b) and RGTC II 15.3(ii) (D4).
  - Locator: BoundedGerbeExponent/UniformBound.lean (exclusion); Assembly/TateSurface.lean
    (SurfaceTate.Exclusion.functionBSD).
- **13.1, the Tate conjecture for divisors on surfaces over finite fields.**
  - For every finite field F of characteristic p, every smooth projective F-scheme X₀ of dimension at
    most two and every prime ℓ ≠ p, the cycle class map CH¹(X₀) ⊗ ℚ_ℓ → H²(X₀ ×_F F̄, ℚ_ℓ(1))^(Gal(F̄/F)) is
    surjective. Also: over an algebraic closure k of 𝔽_p, every smooth projective k-scheme of
    dimension at most two is strong at every ℓ ≠ p (Part I 4.2).
  - Route: Part I 5.2 and 5.3(b) with 12.5.
  - Locator: Assembly/TateSurface.lean (Mu.SurfaceStrong.functionBSD, Mu.FinishSurface.functionBSD), as
    comparison: the library's further class inputs there are theorems of Part I.
- **13.2 (only under D4's merge-order condition).** For every global function field K and every abelian
  variety A over K, Ш(A/K) is finite and the Birch and Swinnerton-Dyer formula holds, by DCS 5.2 and
  5.4 with 13.1.
- **3.1, good pushes.**
  - General form (G2): for every panel U over a perfect field k of characteristic p, the push laws of
    Part IV 3.1 hold: (flat), (good) with goodness (3, r·p^(2q)) for all large q, (layers) and
    (Frobenius layers).
  - Filed form: the named statement of Part IV 3.1 (k algebraically closed).
  - Locator: HermitianEndpoint/PushSpec.lean (PushLaws, PushGood); proof PushProof.lean (laws, the
    instance); PushFit.lean, PushBasis.lean, FrobLayers.lean, PowLayers.lean, Fit.lean, PathLayers.lean.
- **4.1, vanishing on dilated families.**
  - General form (G3): for every dilated family over a perfect field of characteristic p, the dilation
    laws of Part IV 3.2 hold: (regular), (corner), (positive) and (negative).
  - Filed form: the named statement of Part IV 3.2 (k algebraically closed).
  - Locator: HermitianEndpoint/DilateSpec.lean (DilateLaws, DilateVanish); proof DilateProof.lean
    (torsionFree, split, pos, corner_square, baseFlat, laws, the instance); DilatePolarize.lean,
    RegularPull.lean, DilateCorner.lean, Vanishing.lean.
- **5.1 with 11.1, availability.**
  - For every algebraically closed k of characteristic p, every panel U over k, every path R of U whose
    total space is smooth of relative dimension 2 over its base, with D smooth over k, and all line
    bundles L_1, …, L_β on X trivial along D (Part II Conventions (i)), there are c ≥ 3 and A ∈ ℕ such
    that (R, L) is abundant with (c, A) (Part IV 2.4, verbatim). No hypothesis (EB) (D4); "X smooth" is
    implied (G4).
  - Route 11.1: the constants d₁ (8.4), D₁ (9.2), N, c, r₀ (10.2), C (10.3) and
    A = (t + p)·max(β, N + 2) with t = max(r₀, 3); then a return (1.2(iii)), the rounding of 7.3, one cloud
    (10.2), shifted stabilisers B_u (9.2), the templates model_u = div^*V ⊗ B_u restricted to C_(j,m), and
    8.4 for each g_ι.
  - Locator: HermitianEndpoint/Spec.lean (Abundant, Available); Proof.lean (shifted, scale, abundant, the
    instance).
- **12.1–12.4, the exclusion statement from bounded exponent (as filed, with D8).**
  - 12.1: on a board, a level (N, g, c), a root datum ζ of order N, g carrying u·v through ζ (Part IV
    0.3) and L not bad at x give (abs(x)·u)·β_ζ(v) = 0.
  - 12.2: for k algebraically closed, a prime ℓ ≠ p, a board B with bounded exponent (RGTC II 15.3)
    whose panel is smooth, deformation data Δ for that panel sufficient at ℓ^t for all t, and an
    endomorphism f of the pair with underlying morphism the tilt, the bound holds for (f, ℓ, q_B) with
    constant κ·c_Δ (κ from bounded exponent at the degree A of 11.2(b)).
  - 12.3: Part III 25.1, compression and bounded exponent for every board over every algebraically closed
    field of characteristic p give Excl(p).
  - 12.4: the formal library's instance from its seven inputs.
  - Locator: BoundedGerbeExponent/Arithmetic.lean (br_kill, bound_of_exponent,
    exclusion_of_boundedExponent), UniformBound.lean (boundedExponent, exclusion);
    SurfaceTate/Exclusion.lean (absBr, Bound, Exclusion).

**The lemmas of Layers 1–3**, each a final target with the filed statement and the generality of D5:

- 1.1 Frobenius on thickenings and jets (HermitianEndpoint/Frob.lean: thickFrob, thickFrob_sq, frobD,
  jetFrob, jetFrobD, jetFrobD_sq; Retreat.lean: exists_retreat, retreat, retreat_closed, closed_retreat).
- 1.2 Returns (LatticeRepresentatives/Root.lean: Return, jet_closed, extend, return_exists).
- 6.1–6.3 Root transport (Root.lean: tl_iso_coprime, neutral_root, neutral_frob, Return.neutral_match,
  Return.lift_root, Matches, Return.match_line; Gerbes/LiftRoot.lean, SheafUnit.lean).
- 7.1–7.3 Rounding (LatticeRepresentatives/Compare.lean: lattice, lattice_round, Small, curvature_pow,
  rounded).
- 8.1–8.4 Budget and comparison (Compare.lean: Le, box, budget, compare_jet, compare_samples;
  LatticeRepresentatives/Jet.lean: eventually_bijective, hit_generated, hit_copies, generated_jet).
- 9.1–9.2 Stabilisers (SteinerBundles/Theorem.lean: stabilizers; HermitianEndpoint/Proof.lean: shifted).
- 10.1–10.3 Sampler, clouds, tame payloads (JacobianSampling/Theorem.lean: exists_sampler;
  LatticeRepresentatives/Tame.lean: Cloud, cloud_regular, Return.tracks, tame, sampler).

The definitions of 1.2 (returns), 6.3 (matching), 7.2 (small), 8.1 (cost of a twist), 10.2 (clouds) and
the hits and tracking of Conventions (D8) are the API of these targets, each with its Checks.

**Acceptance test.** `Suggested.lean` states what the pins allow, with simple definitions and without
sorry'd data. Part I's precedent: one statement in Lean, the rest in the module docstring.

- 7.1 (rounding in a commutative group: u_i < r, w_i < n and lattice(v)^r·(lattice(u)^(−1))^n =
  lattice(w)) is pure algebra and statable with Mathlib's commutative groups and `Fin`.
- The scale arithmetic of 11.1 (for l > 1 and T, b, N there is A such that every h > 1 has a power
  r = l^a with h ≤ r, T ≤ r, r^b ≤ h^A and r^N·3r ≤ h^A) is statable over ℕ.
- G1 (B1) may be statable with Tau Ceti's `AlgebraicGeometry.Scheme.iterateFrobenius` and Mathlib's
  ideal sheaves; the design checks.
- Panels, jets, Gerb(X), twisted bundles, templates, c₁ and ℓ-adic cohomology are in no pinned library
  (Part I Conventions (vi), Part IV's statability note). 11.2, 12.5, 13.1 and Layers 1–3 otherwise stay in
  the docstring, which says what each lacks.

## Suppliers

| Supplier | Status | Sections | Used for |
|---|---|---|---|
| Part I, TwistedBundlesAndHermitianPencils | content PR #7673 (draft), accepted; merge order 307 | Conventions (iii), (v); 3.1; 4.1–4.5; 5.2; 5.3 | root data, generic point, germs, pairs, bound, Excl, the deductions |
| Part II, TwistedBundlesAndHermitianPencilsPartII | design submitted (job #41635, board PR #41841) | Conventions (i); 4.3 (prose) | line bundles trivial along D |
| Part III, TwistedBundlesAndHermitianPencilsPartIII | design submitted (job #41617, board PR #41865) | 20.1, 20.2, 24.1, 24.2, 25.1 | paths, jets, dilated families, deformation data, the geometric deformation statement |
| Part IV, TwistedBundlesAndHermitianPencilsPartIV | triaged; design job #41948 available | Conventions; 0.3–0.4; §1; 2.1–2.4; 3.1–3.2; 7.2 (through 12.1); 12.1 | modules, jet templates, the named statements, compression |
| RankGapsOnThickCrosses | content PR #7685 (draft); 169 | Conventions (i)–(iii); 1.1–1.4; 2.1–2.3, 2.6, 2.8; 3.1 | panels, boards, cochain model, bounds, lifting of roots, levels |
| RankGapsOnThickCrossesPartII | package accepted, board PR #41415; 524 | 8.3, 14.3, 15.1, 15.2, 15.3 | expansion law, score gap, push law, hits and compression, bounded exponent |
| SchemeAndStackFoundations | main (+ #7685 units; + B1, B3–B7) | §§0.29, 0.32, 0.34, 2.6, 2.26, 2.28, 2.29, 3.2, 3.3, 4.6 | Frobenius, affine pushforward, cohomology, divisor layers, curves, deformations |
| AlgebraicModuliForArithmeticGeometry | main; 45 (+ §1.8 of #7685; + B2) | §1.8 | regularity, bounds, tensor, generation, pull-back rules |
| EtaleCohomologyFoundations | main; 56 | §F.0.4 | topological invariance (through RGTC 2.8) |
| NashBlowups | main; 47 | §5.3 | F_*O free at a smooth closed point over a perfect field |
| DivisorClassesOnSurfacesOverFiniteFields | design submitted (job #40552, board PR #40568) | 5.2, 5.4 for 13.2 only; 7.3, 8.4, 8.5, 9.1, provenance paragraph (prose) | the comparison of 13; the function-field corollary |

Through RGTC II 15.3(ii), the chain of 12.5 also rests on PlanarPricesInPositiveCharacteristic §6.4(c) and
RankTestsAndBlockApproximation §§4.1, 6.2, 8.7; this part does not cite them directly.

From the libraries:

- **Mathlib:** `Nat.gcd_eq_gcd_ab` (Bézout, 6.1); Euclidean division (`Nat.div_add_mod`, 7.1);
  determinants (`Matrix.det`, 8.3, 9.1); `exists_nat_pow_near` (11.1); schemes, smooth, flat and
  finite morphisms.
- **Tau Ceti:** `AlgebraicGeometry.Scheme.iterateFrobenius`; invertible sheaves and
  `LineBundleClass.IsAmple`; `Scheme.Modules.Cohomology`; `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`
  and its pull-back formulas (10.3).

**Merge order.** This part comes after every roadmap in the table, DCS included when 13.2 is a target.
In particular it comes after Part IV (not yet placed), RGTC II (524) and Part III (not yet placed). It is
the last part of the series.

## Consumers

- **DivisorClassesOnSurfacesOverFiniteFields** and its Part III. DCS states Layers 3 and 5 given
  SurfaceTate(p); 13.1 supplies it. The filed route of DCS Part III (#41545) takes the strong statement
  of Part I 5.2 as an input, which 12.5 discharges. If DCS precedes this part, 13.2 records the
  function-field corollary here; otherwise a roadmap later than this part cites 13.1 for it.
- **Any roadmap that needs** the general additions B1–B7 (Frobenius through thickenings, regularity
  under a fixed pullback, kernel bundles and negative twists on curves, nonspecial twists, general
  position, generation along thickenings, deformation with fixed determinant), the sampler of 10.1 (one
  bundle tracking every degree-0 line on a curve), or the push and dilation laws over perfect fields.
- **No part of this series** consumes Part V: it is the last.

## Sources

They are recorded in `packages/TwistedBundlesAndHermitianPencilsPartV/sources.toml`. Both were fetched
through the sources service and are certified. The keys are the family's.

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math
  Release preprint, December 19, 2026 edition.
  - openai/math at commit 25d68c0, Apache-2.0; licence class author-page. Not peer reviewed.
  - Cited for the comparison paragraph only, by printed number and page: §12 (pp. 56–61) with §12.1 and
    display (12.1) (p. 56), Lemma 12.1 (p. 57), §12.2 (p. 58), Definition 12.2 and §12.3 (p. 59), §12.4
    (p. 61); Theorem 2.7 (p. 9); Theorem 3.11 (p. 21); Lemma 10.3 (p. 49); Proposition 10.7 (p. 51).
  - §12.3 is a subsection, not Remark 12.3 (p. 61).
- **OAI26lib.** The formal library in the same repository (lean/OAI); licence class author-page.
  - Machine-written and not refereed. Consulted as text; nothing was built.
  - Cited by file and declaration, never by line.
  - The filed file:line locators were checked against commit 25d68c0 in fifteen files (listed in the
    report); all agree.

No other book or paper is needed. The additions B1–B7 are classical, and the filing writes a complete
route for each; the design may add a standard reference it reads at a legal place. No text was requested,
so there is no `needs-references.toml`.

## Risks

- **Suppliers in flight.** Most suppliers are not on main:
  - Part I (#7673) and RGTC (#7685) are draft content pull requests;
  - RGTC II is an accepted board package (#41415), not yet a roadmap pull request;
  - Parts II and III are submitted designs, Part IV has no design yet, DCS is a submitted design.

  Renumbering in any of them changes the citations of D3. Part IV's §1 and Layer 0 ids are not fixed
  (D10).
- **Id collisions in SchemeAndStackFoundations.** #7673 and #7685 both add a §2.26; §§0.32–0.34 and
  2.27–2.29 come from #7685 only. The design rechecks them, and the additions B1, B5–B7 take ids after
  whatever those pull requests leave.
- **The unconditional targets rest on a long chain.** 12.5 and 13.1 depend on every link of D4,
  including RGTC II's bounded exponent (outlined route of 14.3), Part III 25.1 (through Part II's
  statements) and PlanarPricesInPositiveCharacteristic §6.4(c). The whole chain is the formal library's
  claim: machine-written, not refereed, with outlined (T2) steps. If any link becomes a named hypothesis
  in its roadmap, these targets carry it (D4).
- **Length of the outlined routes.** The longest T2 routes are 3.1 (good pushes: layers, χ under
  Frobenius pushes, freeness at the marks), 4.1 (two free twist parameters, corners), 8.4 (the
  comparison of samples), 9.1 (the stabiliser presentation, the traceless Čech H², lifting through jets
  with fixed determinant) and 10.1 (the sampler). The filed outlines name every step and file; the design
  writes them out.
- **Statability.** Panels, jets, Gerb(X), twisted bundles, templates and ℓ-adic cohomology are far above
  the pins. Expect 7.1 and the scale arithmetic of 11.1 in Lean, perhaps G1.
- **13.2 depends on the merge order** of DCS (D4).
