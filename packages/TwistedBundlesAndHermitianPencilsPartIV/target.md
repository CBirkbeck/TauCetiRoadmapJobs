Verdict: part-ii
Name: TwistedBundlesAndHermitianPencilsPartIV
Base: TwistedBundlesAndHermitianPencils
Owner: none

## Scope

**TwistedBundlesAndHermitianPencils, Part IV: classes carried by cochain gerbes, codes of sheaves at
marked points, and the compression of jets.**

This is the fourth of five parts, filed as #40792. The other parts:

- Part I, TwistedBundlesAndHermitianPencils (#40654). Content pull request #7673 (draft), accepted at
  review; merge order 307.
- Part II, TwistedBundlesAndHermitianPencilsPartII (#40708). Design submitted (job #41635), with ids
  1.1–4.3.
- Part III, TwistedBundlesAndHermitianPencilsPartIII (#40712). Design submitted (job #41617, board PR #41865), with
  ids 17.1–25.1.
- Part V, TwistedBundlesAndHermitianPencilsPartV (#40793). Target with no file yet.

The series runs in one direction: I → II → III → IV → V. Part IV continues it, so the verdict is
`part-ii` with Part I as Base, as for Parts II and III. Several roadmaps already name this part as the
home of their deferred material:

- Part I's Scope and ownership;
- RankGapsOnThickCrosses' Scope and ownership;
- RankTestsAndBlockApproximationPartII's Downstream consumers and Scope;
- Part III's Downstream consumers.

**Part IV owns** five layers. The filed sections keep their numbers (D2).

- **Layer 0, cochain gerbes: carried classes, the 𝔾_m bridge and pointed gerbes (new, D4).**
  - 0.1–0.4: classes and pair classes carried by cochain gerbes along a root datum. This is the filed
    Part I §6(a)–(d), which Part I's README moved here.
  - 0.5: the bridge of a cochain gerbe to a 𝔾_m-banded gerbe and its twisted modules (filed §7(b′)).
  - 0.6: the comparison of cochain pair classes with pointed gerbes. It is the bridge of filed Part I §6,
    conditional as in D4.
- **Layer 1, modules and the endpoint statements (§§1–3).**
  - §1: x-flat, fit and good modules; iterated extensions; hits on jets.
  - §2: jet templates, admissible gerbes, sampling, and the availability statement.
  - §3: the push laws and the dilation laws, with the good-pushes and vanishing statements.
- **Layer 2, codes (§§4–6).**
  - §4: nodes, codes of modules and suitability.
  - §5: support of a setup and the goodness of the code of a good module.
  - §6: codes on jets and the catalogue of templates.
- **Layer 3, carriers and synthesis (§§7–9).**
  - §7: Frobenius pushes of calm bundles; the common-rank theorem (Gabber's theorem in cochain form);
    packets of carriers.
  - §8: slices, readiness and interpolation along the base curve of a dilated family.
  - §9: stability, reach and synthesis.
- **Layer 4, output and compression (§§10–12).**
  - §10: channels, models, section transitions and the output.
  - §11: requests and parameters.
  - §12: the compression statement and its derivation from the three endpoint statements.
- **Supplier additions**, delivered in `additions/` (D6).

**Boundaries.** These are not owned here.

- **Part I.** Root data and c₁ (Conventions (iii), (v); §1.1), pairs and relative groups (§4.3),
  curve-zero classes (§4.4), injectivity at the generic point (§3.1), and the exclusion statement
  (§4.5).
- **Part II.** Line bundles trivial along a closed subscheme (Conventions (i)).
- **Part III.** Paths and jets (20.1), dilated families (20.2), evaluations (20.3), travels (20.4),
  deformation data (24.1), sufficiency (24.2), and the geometric deformation statement (25.1).
- **Part V.** The routes of the three endpoint statements (§§2.4, 3.1, 3.2), the unconditional
  compression statement, and the instance of the exclusion statement. Part IV asserts none of them.
- **RankGapsOnThickCrosses (RGTC).**
  - Flags, D_m, corners K_(b,m,n), panels and marked points (§§1.1–1.2).
  - The cochain rings, twisted lines, curvature, Gerb(X), twisted bundles, charge, neutrality, V(A)
    (§§2.1–2.3), classes and direct images (§§2.4–2.5).
  - The μ_n bridge (§2.7), lifting of roots and calm bundles (§2.8), and (EB) (Conventions (iii)).
- **RankGapsOnThickCrossesPartII (RGTC II).** Pushes along finite flat maps (15.1), and letters, frames,
  framing, hits and compressed families with their caution (15.2). The filing calls these "§15(b)",
  which is 15.2 by RGTC II's own convention.
- **RankTestsAndBlockApproximation (RT).** Tuples, repertoires (the filing's "catalogues") and their
  size, nearness and approximability (§§1.1–1.3).
- **RankTestsAndBlockApproximationPartII (RT II).**
  - Corners and tails (2.1); setups (3.1); codes, laws, size, layering and goodness (3.2).
  - Morphisms, extensions, Iter and products (3.3); framing and agreement (3.4); extractors (3.5).
  - Goodness (4.1–4.4); the extraction theorem (6.4) and its consequences (6.5).
- **Classical inputs**, cited at their homes (Suppliers).

**Comparison paragraphs, not targets.**

- The filed §13 (differences from the manuscript) becomes a comparison paragraph in Scope and
  ownership, as in Parts I and III.
- So do the filed "Relation to DivisorClassesOnSurfacesOverFiniteFields" and the filed comparison
  remark of §7 (order prime to p on reduced schemes). That remark becomes a Check of 7.2.

### Decisions of this triage (binding on the design)

- **D1. Verdict `part-ii`, no merge, no duplicate.**
  - **Search.** Searched main, the 71 open roadmap pull requests in the job index (including Part I
    #7673, RGTC #7685 and RT #7661), every board package, and the open targets and designs.
  - **Objects searched for.** x-flatness to an order, fit and good modules, codes of sheaves at marked
    points, compressed families, jet compression, dilated families, Frobenius pushes and goodness,
    common rank of twisted sheaves, carried and pair classes, H²(X, j_!j^*A) classification, and pointed
    gerbes.
  - **Result.** No roadmap states these objects.
  - **TARGET-TwistedBundlesAndHermitianPencilsPartV (#40793)** is this part's consumer.
    - It cites §§2(a)–(d), 3(a)–(b), 12, 12(a)–(b) and filed Part I §6(c)–(d) (now 0.3–0.4 here).
    - It gives the routes of §§2–3 and does not restate their notions. There is no overlap.
  - **RGTC II** owns frames, hits and compressed families. This part produces compressed families,
    and Part V combines them with RGTC II's bounded exponent.
  - **RT II** owns abstract codes and extraction. Its own Downstream consumers place "codes of sheaves
    at marked points … and the compression of jets" in this series.
  - **DivisorClassesOnSurfacesOverFiniteFields (DCS)** states the manuscript's joint J7 (DCS §8.4), a
    different statement. The two are compared, not merged.
- **D2. Numbering.** Sections are numbered k.n, with the family's convention that §k(x) is §k.n for
  the n-th letter x.
  - The filed letters map in order:
    - §1(a)–(b) → 1.1–1.2; §2(a)–(d) → 2.1–2.4; §3(a)–(b) → 3.1–3.2;
    - §4(a)–(c) → 4.1–4.3; §5(a)–(c) → 5.1–5.3; §6(a)–(c) → 6.1–6.3;
    - §7(a), (b), (c), (d) → 7.1, 7.2, 7.3, 7.4;
    - §8(a)–(d) → 8.1–8.4; §9(a)–(e) → 9.1–9.5;
    - §10(a)–(d) → 10.1–10.4; §11 → 11.1; §12(a)–(b) → 12.1–12.2.
  - §7(b′) moves to Layer 0 as 0.5. It is a statement on the cochain model, used by 7.2, and placing it
    there avoids a forward reference.
  - Part V cites §§2(a)–(d), 3(a)–(b), 12(a)–(b), so 2.1–2.4, 3.1–3.2 and 12.1–12.2 are frozen. New ids
    go only after the frozen ones in a layer.
  - Layer 0 is new:
    - filed Part I §6(a)–(d) → 0.1–0.4;
    - §7(b′) → 0.5;
    - the pointed-gerbe bridge → 0.6.

    Part V's citations "Part I §6(c)", "Part I §6(d)" are read as 0.3, 0.4 here; the design says so in
    a Conventions sentence.
- **D3. Locators of other roadmaps.** The filing uses ids that the designs have changed. The design
  uses the right-hand column.

  | Filed | Use in the design |
  |---|---|
  | RGTC §1(a)–(b), §2(a)–(c), §2(g), §2(h) | §§1.1–1.2, 2.1–2.3, 2.7, 2.8 |
  | RGTC "§2 Needs" (direct images along affine morphisms) | SchemeAndStackFoundations §0.32 (RGTC's addition, carried by #7685) |
  | RGTC "§5 Needs" (multiples of a Cartier divisor) | SchemeAndStackFoundations §2.28 (#7685) |
  | RGTC "§7 Needs" (Euler characteristics under injections) | SchemeAndStackFoundations §2.29(b) (#7685) |
  | Conventions (iii), Frobenius on thickenings | SchemeAndStackFoundations §0.34(b), applied to x and to the jet parameter t (#7685) |
  | RGTC II §15(b) | RGTC II 15.2 (with 15.1 for pushes) |
  | RT §1 ("catalogues") | RT §§1.1–1.3 (repertoires) |
  | RT II §1, §3, §4, §5, §6, §13, §14 | 2.1; 3.1; 3.2–3.3 and 4.1–4.4; 3.4; 3.5, 6.4, 6.5; 6.4 (#k ≥ 2d); Scope comparison table |
  | RT II §6(b)(i), (iii), (iv), (v); §6(c) | 4.1; 4.4; 4.3; 6.4; 3.5 and 6.5 |
  | Part I §3(a), §4(c)–(e), §6 | 3.1, 4.3–4.5, Layer 0 here (D4) |
  | Part III §20(a)–(d), §24(a)–(b), §25 | 20.1–20.4, 24.1–24.2, 25.1 |
  | DCS §7, §11 | DCS §8.4 (J7) and the DCS Scope paragraph "Provenance of the formal statements" (prose only) |
  | SchemeAndStackFoundations §5.9 (in §5's Needs) | §5.9 is the relative intersection pairing on surfaces and does not apply; the divisor sequences are §2.28 |
  | MS "printed number with the line of build/main.tex" | printed number and page only (Sources) |
  | Lean "file:line" | file and declaration name, never a line |

  - The filing's universe convention (Conventions (i): schemes in universe 0) becomes Part II's: schemes
    are arbitrary, and the universe-0 forms are special cases.
  - RT II writes L for the setup's l. The design keeps l and says so once.
- **D4. Layer 0 is owned here.**
  - Part I's README places all of the following in Part IV:
    - carried classes and pair classes, with existence and uniqueness, products and pullbacks;
    - the Kummer reading of Brauer images and of Chern classes;
    - triviality along the closed subscheme, and the generic-line vanishing;
    - the comparison with pointed gerbes;
    - the relative-gerbe classification.
  - RGTC's Scope places the readout through a root of unity and Gabber's theorem in cochain form here.
  - Part I's PR review left this placement open (deferred finding D01 of the review of #7673). If Part I
    adds a Layer 6 before this design is accepted, this part cites it instead and drops 0.1–0.4. There
    is one home only.
  - **0.1–0.3** are stated on every scheme with a root datum of order n.
    - "g carries x along ζ" means that ζ maps a 2-cocycle of the Godement complex of ℤ/n with class x
      to g (SchemeAndStackFoundations §2.27).
    - For pair classes, the complex is that of j_!j^*ℤ/n, which computes Part I §4.3's
      H²(X, Z; ℤ/n).
    - The clauses that are RGTC §2.7(i), (iii) read through ζ are derived on every scheme, since RGTC
      §2.7 assumes X noetherian.
  - **0.5** is a general statement on RGTC's model. Its natural home is RGTC Layer 2, after §2.7, and
    RGTC is still an open pull request. So it is stated here, with a sentence naming that home.
  - **0.6** becomes a target only with a complete route: it needs addition A5 (D6). Otherwise it stays a
    comparison paragraph. No statement of this part may depend on it.
- **D5. Generality.** Each filed form stays a final target. Beside it:
  - **G1 (0.4).** X noetherian, integral and regular, with a root datum ζ of order n. If g carries x
    and has a generic line, then exp_ζ(x) = 0.
    - The route is filed Part I §6(d) with Part I §3.1, which holds at this generality.
    - The filed form (k algebraically closed, X smooth integral over k, n ≠ 0 in k) is a special case.
  - **G2 (7.2).** Every scheme X with an ample invertible sheaf, and every finite family
    (g_i) ⊂ Gerb(X) of torsion elements. Then there are r ≥ 1 and, for each i, a twisted bundle of
    index {0, …, r − 1} and charge g_i.
    - The filed route (0.5 with A1–A2) uses neither noetherianity nor finite dimension, as the filing
      says.
    - The filed form, the formal library's class (noetherian, of finite Krull dimension), is a
      special case.
  - **Hypotheses discharged by suppliers.**
    - "Given the extraction statement" is not a hypothesis anywhere. The goodness results (RT II
      4.1–4.4) hold over every field, so 5.3, 6.2, 6.3, 8.3, 9.1 and 9.4–9.5 cite them as theorems.
    - An extractor exists over every algebraically closed field (RT II 6.4, as #k ≥ 2d).
    - The common-rank input is 7.2, proved here.
    - So 12.2 takes exactly three hypotheses: availability (2.4), good pushes (3.1) and vanishing on
      dilated families (3.2).
    - 12.1 is proved here given the same three. Its unconditional form is assembled in Part V, which
      proves them.
  - Layers 0, 1 (definitions) and 2 are stated over every field (k any field in §§4–5; codes of nodes
    on any k-scheme). §§7.1, 7.3–7.4, 8–12 keep k algebraically closed of characteristic p, as filed.
- **D6. Supplier additions.** The design states each as a unit at the end of a supplier layer, with
  ids fixed at design time. Two SchemeAndStackFoundations §2.26 units collide at the open heads (D10).
  - **A1. HeightsRationalPointsAndObstructions** (main; merge order 168), at the end of Layer 2.
    - Twisted modules of weight w ∈ ℤ on a 𝔾_m-banded gerbe over any scheme, with pullback, tensor,
      dual, hom, weight-zero descent and the Azumaya endomorphism algebra, beside §2.6a (μ_n-banded,
      noetherian).
    - The tautological module of the gerbe of local splittings of an Azumaya algebra
      (SchemeAndStackFoundations §2.22) is locally free of weight one, of rank the degree.
  - **A2. PurityForFlatCohomology** (main; 256), at the end of Layer 7, beside §7.10. Let X have an
    ample invertible sheaf, and let 𝒢_1, …, 𝒢_m be 𝔾_m-gerbes on X_ét with torsion classes.
    - The ranks of twisted sheaves of constant positive rank on each 𝒢_i form a nonempty set closed
      under positive multiples.
    - Some rank serves all the 𝒢_i.
    - End(E) descends to an Azumaya algebra of class ±α_i, with the sign convention of
      AlgebraicModuliForArithmeticGeometry §4.20.
  - **A3. SchemeAndStackFoundations** (main), Layer 2, after §2.29 (#7685). This generalises §2.28 from
    vector bundles to quasi-coherent modules.
    - (restriction) Let s be a section of a line bundle A, regular on the stalks of a quasi-coherent M.
      Then 0 → M ⊗ A⁻¹ → M → i_*i^*M → 0 is exact.
    - (layers) A quasi-coherent module on nD that is x-flat to order n is filtered by the x^j·M, with
      layers M|_D ⊗ O(−jD). The converse holds.
  - **A4. SchemeAndStackFoundations**, at the end of Layer 3 (curves), beside §3.3. The filed clauses
    (1)–(3) on X proper of dimension ≤ 1:
    - (1) χ(M ⊗ A^n) = χ(M) + n·r·dim Γ(Z, O_Z) for M free of rank r along the zero scheme Z of a
      regular section;
    - (2) sections with germs prescribed modulo u_i^(l_i) when h⁰ is large;
    - (3) restriction onto Γ(Z, M|_Z) when H¹(M ⊗ A⁻¹) = 0.

    They rest on §2.29(b) and §3.3. AlgebraicCurves §5.3 is a comparison only.
  - **A5 (only if 0.6 is a target). AlgebraicModuliForArithmeticGeometry** (main; 45), after §4.3.
    - A-gerbes with a neutralisation along a closed subscheme Z are classified by H²(X, j_!j^*A). This
      is compatible with the forgetful map, the five-term sequence and pullback.
    - Neutralisations extend uniquely along universal homeomorphisms Z → Z′ (EtaleCohomologyFoundations
      §F.0.4).
  - Every addition cites only roadmaps earlier in the merge order than its host. A2 cites A1 (HRPO 168
    < PFC 256).
- **D7. Calm, not "pointed"; no unspecified module.**
  - Filed "pointed" (G|_(D_m) neutral for every m) is RGTC §2.8's *calm*. The design uses that word.
  - The filing's "module of G" for non-neutral G (an unspecified module) is junk data and is not
    defined. Every use is at a neutral restriction:
    - in 2.3, g′ ∈ Gerb(X_(jp^q)) with g′^n = 1 (n prime to p) and g′|_D = 1 restricts to 1 on the
      thickening C_(jp^q, mp^q) of D, by RGTC §2.8 (L2), so G′ is neutral there;
    - in 7.1, 9 and 10, G is calm.
  - This is RGTC II 15.2's caution, discharged.
- **D8. Hits need smooth panels.**
  - RGTC II 15.2 defines hits and compression only for panels with π smooth (then F_e is finite and
    flat, and pushes exist).
  - So 10.4 and 12.1–12.2 are stated for panels U with U.X smooth over k. This covers every use:
    - the panel of Part III 25.1 has U.X and D_U smooth;
    - availability (2.4) already asks X and D smooth.
  - The filed all-panels form is the formal library's reading (pushes as modules) and is recorded in
    the comparison.
  - Over algebraically closed k the Frobenius rank is ρ_e = p^(2e), as the filing writes.
- **D9. Names.**
  - RT §1.1 calls the members of a repertoire "templates". This part's templates (2.1) are modules on
    C_(j,m), so the design writes *jet templates* and keeps the filed definitions.
  - "Catalogue" is RT's *repertoire*.
  - Library identifiers appear only in Locator lines.
- **D10. Routes and statuses.**
  - Status words are not routes. The filed T2 sections get complete routes: 5.3, 8.1, 8.3, 9.3, 10.3(ii)–(iii).
  - The formal library's own route for 7.2 (GabberTheorem, through HeightsRationalPointsAndObstructions
    §§2.6b–2.6d) is a comparison paragraph. The applied route through 0.5, A1, A2 and
    PurityForFlatCohomology §7.10 is the route.
  - The error budget of 12.2 (nine steps of 1/(9N)) and the table of uses of RT II are kept as
    Checks.
  - A three-way id collision is pending:
    - Part I (#7673) adds SchemeAndStackFoundations §2.26 (the ℓ-adic Kummer sequence);
    - RGTC (#7685) adds a different §2.26 (étale integral direct images; (EB));
    - RGTC's §§2.27–2.29 follow it.

    The design must recheck these ids when it starts.

## Final targets

Notation:

- Panels, flags, D_m, corners and marked points are RGTC §§1.1–1.2.
- Gerb(X), twisted lines, twisted bundles, charge, neutral, V(A) and calm are RGTC §§2.2–2.3 and 2.8.
- Setups q = (c, h, l, N, b), with P = b², m = hP, B = lP and s = (h + 6)P, are RT II 3.1.
- Paths, jets, dilated families, evaluations, travels, deformation data and sufficiency are Part III
  20.1–20.4 and 24.1–24.2.
- k is algebraically closed of characteristic p > 0 wherever Frobenius maps occur.
- Locators name the file of OAI26lib (commit 25d68c0) under lean/OAI/AlgebraicGeometry/FunctionFieldBSD,
  and the declaration.

**Headlines.**

- **12.1, the compression statement** (proved here given 2.4, 3.1, 3.2; unconditional in Part V).
  - Setting: k algebraically closed of characteristic p, U a panel of degree d over k with U.X smooth
    over k (D8), and D deformation data for U.
  - Then there is A ∈ ℕ with the following property.
  - Take any n ≥ 1 prime to p with D sufficient at n, any root datum z of order n on Spec k, and any
    curve-zero α ∈ H²(U.X, D_U; ℤ/n). Then there are:
    - g ∈ Gerb(U.X) carrying the pair class c_D·α along z (0.3);
    - r ≥ 1, and twisted bundles G_i (i < n) of index {0, …, r − 1} with G_i of charge g^i;
    - such that the family (G_i) is compressed of degree A (RGTC II 15.2).

    The G_i are calm by 0.3.
  - Locator: JetCompression/Spec.lean (Compression); the instance in JetCompression/Proof.lean
    (compression); the closed term in Assembly/TateSurface.lean (Carrier.Compression.functionBSD).
- **12.2, compression of packets.**
  - Given 2.4, 3.1 and 3.2, for k, U, D as in 12.1 there is A such that, for every n and every packet
    of D at n (7.3), the carriers are compressed of degree A.
  - Route: availability for (S, R_S, L_•); 11.1(ii); q = setup(p, overhead(D, c)); σ the a-th power of
    Frobenius; an extractor by RT II 6.4; 9.5; 10.4.
  - Locator: JetCompression/Proof.lean (compressed).
- **7.2, common rank (Gabber's theorem in cochain form).**
  - General form (G2): for every scheme X with an ample invertible sheaf and every finite family (g_i)
    in Gerb(X) with g_i^(n_i) = 1 for some n_i ≥ 1, there are r ≥ 1 and twisted bundles of index
    {0, …, r − 1} and charge g_i.
  - Filed form: X noetherian of finite Krull dimension.
  - Route: 0.5, A1, A2, PurityForFlatCohomology §7.10.
  - Locator: GabberTheorem/Statement.lean (Gabber); instance in GabberTheorem/TwistedVectorBundles.lean.
- **7.4, packets.**
  - Let z be a root datum of order n on Spec k, D sufficient at n, and α ∈ H²(U.X, D_U; ℤ/n)
    curve-zero.
  - Then there are g ∈ Gerb(U.X) carrying c_D·α along z and a packet of D at n (7.3) whose carriers have
    charge g^i.
  - Route: Part III 24.2 (transport and lattice clauses), 0.1–0.3, 7.2.
  - Locator: JetCompression/Packet.lean (Packet, Packet.GU, packet).
- **Layer 0, carried classes.**
  - **0.1.** Let X be a scheme and ζ a root datum of order n.
    - Every x ∈ H²(X, ℤ/n) is carried by some g ∈ Gerb(X).
    - Every g with g^n = 1 carries exactly one x.
    - Carrying is additive, compatible with powers, and pulls back.
  - **0.2.**
    - exp_ζ(x) = 0 iff g is a curvature.
    - x = 0 iff g = curv T with T^n = 1.
    - x = c₁(L) through ζ iff g = curv T with T^n the twisted line of L.
  - **0.3.** Pair classes for a pair (X, Z) (Part I §4.3).
    - Existence, uniqueness and π-compatibility; products and pullback along maps of pairs.
    - h^*g = 1 for every h with image in Z; the class 0 has a trivialising twisted line that is 1 along
      Z.
  - **0.4.** G1 with the filed form as a special case.
  - Locator: Gerbes/AbsClass.lean, Gerbes/HasClass.lean, Gerbes/Carries.lean, Gerbes/GenericClass.lean.
- **0.5, the 𝔾_m bridge.** For every scheme X and g ∈ Gerb(X):
  - the fibred category of twisted lines T with curv T = g|_U is a 𝔾_m-banded gerbe whose class is
    [g], and n kills the class if g^n = 1;
  - twisted bundles of index I and charge g are equivalent to the locally free twisted modules of rank
    #I and weight ±1 on it (A1).
  - No formal counterpart; ingredients in Gerbes/Gerb.lean, Line.lean, Cover.lean, Neutral.lean.
- **5.2 and 5.3, codes of good modules** (k any field).
  - 5.2: if cost(c) ≤ q.c, then U supports (q, c).
  - 5.3: if M on D_m is good (c, r) and U supports (q, c), then M ⊗ H_m^s is suitable and code_U(M) is
    good of rank r (RT II 3.2).
  - Locator: JetCompression/PanelCode.lean, JetCompression/Support.lean, SurfaceFlags/Interpolate.lean,
    FitEuler.lean, Basis.lean.
- **4.2, codes of modules** (T1, any field): the exactness, Iter, base-change, sum and site-injectivity
  clauses (i)–(iv). Locator: JetCompression/CornerCodes, JetCompression/Nodes.lean.
- **6.2–6.3, codes on jets** (6.3 with k algebraically closed and the push laws 3.1):
  - strong modules (6.2);
  - the catalogue size λ·(j·λ·P²) and App(catalogue, 5/N, x(code_R(M))) for modules covered by jet
    templates (6.3).
  - Locator: JetCompression/EndpointCode.lean.
- **8.3–8.4, interpolation.**
  - 8.3: a ready M whose codes on jets are good of rank j·r gives outbound agreeing with the product of
    the inbound codes at rank long·r, with the App clause.
  - 8.4: given the dilation laws (3.2), (Fr_(e,m))_*M is ready for all large e.
  - Locator: JetCompression/SheafCodes.
- **9.1–9.5, stability, reach and synthesis**, given 3.1 and 3.2. One repertoire K of size
  ≤ ceiling(D, A, q) serves, for infinitely many e, every carrier code_U(pushed(GU_i, e, m)) with
  error 9/N (9.5). Locator: JetCompression/Boundary.lean, Synthesis.lean, Project.lean.
- **10.3–10.4, the output.** Let P = p^a and σ(c) = c^P. If code_U(pushed(G, e, m)) is good of rank
  r·p^(2e) and App(K, 1/N, x(…)), then G is hit by (h, N, K, σ, e + a) (RGTC II 15.2). Locator:
  JetCompression/Channel.lean, Reify.lean, Coordinates.lean, Output.lean.
- **11.1, parameters.**
  - setup(p, c) is a setup (RT II 3.1) with P a power of p.
  - ceiling(D, A, setup(p, c)) ≤ (h + l + N)^E for one E and every request.
  - Locator: JetCompression/Proof.lean (Request, Request.setup, Request.polynomial).

**Named statements, stated exactly and not asserted** (routes in Part V):

- availability (2.4; HermitianEndpoint/Spec.lean, Available);
- good pushes (3.1; HermitianEndpoint/PushSpec.lean, PushGood);
- vanishing on dilated families (3.2; HermitianEndpoint/DilateSpec.lean, DilateVanish).

The definitions of §§1, 2.1–2.3, 3.1–3.2 (the laws), 4.1, 4.3, 5.1, 6.1, 7.1 (stated with its proof),
7.3, 8.1–8.2, 10.1–10.2 and Layer 0 are the API of these targets, each with its Checks. The filed
Checks of §§1, 2 are kept.

**Acceptance test.** `Suggested.lean` states what the pins allow, with simple definitions and without
sorry'd data. Part I's precedent: one statement in Lean, the rest in the module docstring.

- The natural candidate is 11.1, which is pure arithmetic of naturals (Nat.log, powers). State it
  with the setup and ceiling written as functions of (p, d, κ, c, A, h, l, N).
- Panels, Godement cochains, Gerb(X) and twisted bundles are in no pinned library. So 12.1, 7.2 and
  Layer 0 stay in the docstring, which says what each lacks.

## Suppliers

| Supplier | Status | Sections | Used for |
|---|---|---|---|
| Part I, TwistedBundlesAndHermitianPencils | content PR #7673 (draft), accepted; merge order 307 | Conventions (iii), (v); §§1.1, 3.1, 4.3, 4.4, 4.5 (prose) | root data, c₁, pairs, curve-zero, generic point |
| Part II, TwistedBundlesAndHermitianPencilsPartII | design submitted (job #41635) | Conventions (i) | line bundles trivial along D |
| Part III, TwistedBundlesAndHermitianPencilsPartIII | design submitted (job #41617, board PR #41865) | 20.1–20.4, 24.1–24.2, 25.1 (prose) | paths, jets, dilated families, travels, deformation data |
| RankGapsOnThickCrosses | content PR #7685 (draft); 169 | Conventions (i)–(iii); §§1.1–1.2, 2.1–2.5, 2.7, 2.8 | flags, panels, cochain model, μ_n bridge, calm, (EB) |
| RankGapsOnThickCrossesPartII | board package; 522 | 15.1, 15.2 | pushes, letters, frames, hits, compressed |
| RankTestsAndBlockApproximation | content PR #7661; 519 | §§1.1–1.3 | tuples, repertoires, nearness, App |
| RankTestsAndBlockApproximationPartII | design submitted (job #40693; review round 14) | 2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5 | corners, setups, codes, goodness, extraction |
| SchemeAndStackFoundations | main (+ #7685 units) | §§0.4, 0.29, 0.32, 0.34, 2.6, 2.11, 2.22, 2.27–2.29, 3.3 (+A3, A4) | direct images, Frobenius on thickenings, cohomology, Godement cochains, divisor sequences, Riemann–Roch |
| PurityForFlatCohomology | main; 256 | §7.10 (+A2) | Gabber–de Jong |
| HeightsRationalPointsAndObstructions | main; 168 | §2.6a (+A1); §§2.6b–2.6d (comparison) | twisted modules |
| AlgebraicModuliForArithmeticGeometry | main; 45 | §§4.1–4.3, 4.20 (+A5 if 0.6) | gerbes, bands, classification, sign |
| WeightedBlowUps | main; 496 | §6.2 | monomial ideals along regular parameters (the basis x^a t^b of 5.3) |
| EtaleCohomologyFoundations | main | §§0.7, F.0.4 | extension by zero; topological invariance (0.3, A5) |
| DivisorClassesOnSurfacesOverFiniteFields | design submitted (job #40552, board PR #40568) | §8.4; Scope "Provenance" | comparison prose only |

From the libraries:

- **Mathlib:**
  - schemes, smooth, flat and finite morphisms;
  - `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last` (4.2(i));
  - Nakayama's lemma (10.3(i));
  - `Nat.ModEq.pow_totient` (9.5);
  - `iterateFrobeniusEquiv` and perfect fields (12.2);
  - `Nat.log`.
- **Tau Ceti:** invertible sheaves, `LineBundleClass.IsAmple`, and the quasi-coherent cohomology
  `Scheme.Modules.Cohomology`.

**Merge order.** This part comes after every roadmap in the table except DCS, which is cited in prose
only. In particular it comes after RGTC II (522), RT II (not yet placed; after RT 519) and Part III (not
yet placed). It comes before Part V.

## Consumers

- **Part V (#40793).** It uses:
  - 2.1–2.4 and 3.1–3.2, whose routes it gives;
  - 12.1–12.2, for the instance of Part I §4.5 with Part III 25.1 and RGTC II's bounded exponent;
  - 0.3–0.4 (its filed "Part I §6(c)–(d)").
- **RGTC II** reaches this part only through Part V. Its 15.3 quantifies over compressed families,
  which 12.1 produces.
- **DCS** comes earlier and names this part in prose only.
- **Later consumers.** Any roadmap that needs:
  - classes and pair classes on the cochain model (Layer 0);
  - the 𝔾_m bridge (0.5) or twisted sheaves of a common rank (7.2, A2);
  - layers of flat modules on multiples of a divisor (A3), or Riemann–Roch along a divisor with jet
    interpolation (A4);
  - codes of coherent modules at marked points (§§4–5).

## Sources

They are recorded in `packages/TwistedBundlesAndHermitianPencilsPartIV/sources.toml`. Both were fetched
through the sources service and are certified. The keys are the family's.

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math
  Release preprint, December 19, 2026 edition.
  - openai/math at commit 25d68c0, Apache-2.0; licence class author-page. Not peer reviewed.
  - Cited for the comparison paragraph only, by printed number and page:
    - Definitions 3.5–3.6 (pp. 19–20) and Theorem 3.11 (p. 21);
    - Definition 10.1 (p. 48), Definition 10.2 and Lemma 10.3 (p. 49), Lemma 10.5 and Definition
      10.6 (p. 50), Propositions 10.7–10.8 (p. 51);
    - Definition 11.1 and Lemma 11.2 (p. 53), Proposition 11.3 (p. 54), Definitions 11.4–11.5 and
      Lemma 11.6 (p. 55);
    - §12.1 with display (12.1) (p. 56), Lemma 12.1 (p. 57), display (12.2) and §12.2 (p. 58), §12.3
      (from p. 59).
  - §12.3 is a subsection, not Remark 12.3 (p. 61).
- **OAI26lib.** The formal library in the same repository (lean/OAI); licence class author-page.
  - Machine-written and not refereed. It was consulted as text, and nothing was built.
  - Cited by file and declaration, never by line.
  - The filed file:line locators were checked against commit 25d68c0 in eight files (listed in the
    report).

No other book or paper is needed: the classical inputs are supplier sections. No text was requested,
so there is no `needs-references.toml`.

## Risks

- **Suppliers in flight.** Most suppliers are not on main yet:
  - RGTC (#7685), RT (#7661) and Part I (#7673) are draft content pull requests;
  - RGTC II is a board package;
  - RT II has been in design review for fourteen rounds;
  - Parts II and III are submitted designs.

  The design should start after RT II's and Part III's designs are accepted, so that it can cite fixed
  ids. Renumbering there changes Layers 2–4 here.
- **Id collisions.** SchemeAndStackFoundations §2.26 is claimed by both #7673 and #7685 (D10). (EB), the
  Godement cochains (§2.27) and the divisor sequences (§§2.28–2.29) may be renumbered when they merge.
- **Placement of Layer 0.** Part I's review left the placement open (D01). If Part I takes it back,
  Layer 0 shrinks to 0.5–0.6.
- **Conditional headline.** 12.1 rests here on three named statements that only Part V proves. Part IV
  alone proves 12.2 and 12.1 under them, and the unconditional result needs Part V.
- **Hits on smooth panels only** (D8). If a consumer needs compression on a non-smooth panel, RGTC II
  15.2 must first define pushes there.
- **Length of the routes.** The longest are:
  - 5.3 (the monomial basis, layering);
  - 8.3 (codimension, the signal section, detection);
  - 9.4 (the error budget).

  The formal library's routes span about thirty files of JetCompression. The filed outlines name every
  step; the design writes them out.
- **Statability.** Panels, cochain rings, Gerb(X), codes of sheaves and dilated families are far above
  the pins. Expect only 11.1 in Lean.
- **Relation to DCS.** The filed paragraph quotes a "four further inputs" sentence that the current DCS
  design no longer has. The design rewrites the paragraph against DCS §8.4 and its provenance
  paragraph.
