Verdict: part-ii
Name: RankGapsOnThickCrossesPartII
Base: RankGapsOnThickCrosses
Owner: none

## Scope

This is the second part of RankGapsOnThickCrosses (RGTC, "Part I"), filed as #40651. Part I's
design (DESIGN-RankGapsOnThickCrosses, submitted, not yet on main) owns Layers 0–7: boards, the
cochain model of twisted bundles, uniform bounds, regular alphabets, the threshold and the barrier,
the reservoir and the vacuum, and the slot and graph comparisons. Part II carries those comparisons to
the end. It owns:

- the description of the cohomology of a thickened curve by Laurent jets at its marked points (two
  lattices), with tiles over `R`-th powers;
- slots of twisted bundles over a band algebra, splittings, scalar bounds and graph defects;
- an abstract detection problem over a finite-dimensional algebra: one detector test for all
  comparisons, the charged and vacuum bounds, and the detection law;
- symbols and recovery on a board;
- the geometric gap law and the score gap on a board;
- the join with the rank test of RankTestsAndBlockApproximation (RT): bases along finite flat maps
  and the push law in coordinates, frames, letters and compressed carriers, and bounded exponent.

The counterpart in the formal library OAI26lib ends in the definition `Synthesis.BoundedExponent`
(`BoundedGerbeExponent/Exponent.lean`) and the theorem `boundedExponent`
(`BoundedGerbeExponent/UniformBound.lean`). The manuscript OAI26TCD reaches its Corollary 7.2
(p. 38) by another route, through its Theorem 5.1 (p. 25). Part II proves no statement of the
manuscript, and the README must say so (D8).

**Part II owns** (filed numbering kept, see D2):

- **Layer 0 additions** §§0.11–0.13 (D3): the two-lattice sequence, monomial bases over `R`-th
  powers, and frames of finite locally free direct images.
- **Layer 8, Laurent jets and the two lattices of a thickened curve.** Jets, bands, tiles, the
  expansion law, meromorphic jets, the principal law.
- **Layer 9, slots, splittings and graph defects.** Slots and `W`-detection, splittings and scalar
  bounds, adequacy, the slot and graph-defect identities, digits, scalar spaces and rows.
- **Layer 10, the detection interface.** Stages, pair and graph spans, recovery, vacuum structures,
  charged families, defects and domination.
- **Layer 11, the constraint system and its test.**
- **Layer 12, charged and vacuum bounds and the detection law.**
- **Layer 13, symbols and recovery on a board.**
- **Layer 14, the geometric gap and the score gap on a board.**
- **Layer 15, Frobenius pushes, frames and bounded exponent.**

### Decisions

- **D1. Verdict part-ii; no duplicate, no merge.**
  - Part I's target and design both exclude these objects and name this target as their owner.
  - No roadmap on main or in an open PR states Laurent jets at marks, the two-lattice sequence of a
    thickened curve, a detection law, recovery, a geometric gap law or bounded exponent of a board
    (report, searches).
  - RT owns slots, detector tests, scores, vaults and the detector exclusion. This target cites them
    (RT §§8.1, 8.2, 8.7) and does not restate them.
  - RankTestsAndBlockApproximationPartII (codes and extraction) is disjoint; its triage already
    records this target as an indirect consumer, not a merge.
  - DivisorClassesOnSurfacesOverFiniteFields (DCS) states the manuscript's frames and letters on a
    cross (its §8.2) and Theorem 5.1 as a named input (its §8.5). Those are other statements, on
    another configuration (D8).
  - TwistedBundlesAndHermitianPencils Parts IV and V (#40792, #40793) cite this target. They are
    consumers.
- **D2. Numbering is frozen.** Layers 8–15 are the filed §§8–15. Sections are numbered `k.n`, and,
  as in Part I, the filed `§k(x)` is the `k.n` at the position of the letter: §8(c) = 8.3,
  §14(c) = 14.3, §15(a)–(c) = 15.1–15.3. TwistedBundlesAndHermitianPencils IV and V cite these, so no
  section 8.1–8.5, 9.1–9.3, 14.1–14.3 or 15.1–15.3 may move. The changes are:
  - the detection law (filed §10(f)) moves to §12.4, after the bounds it is proved from. No consumer
    cites §10(f). §10 keeps 10.1–10.5 = filed (a)–(e);
  - filed §11 becomes 11.1 (the system) and 11.2 (the test); filed §12(i)–(iv) become 12.1–12.4;
    filed §13(a)–(b) become 13.1–13.2;
  - the route steps of filed §15(d) become own sections (D11);
  - filed §16 is not a section. It becomes a comparison paragraph in the Scope (D8);
  - the general inputs become Layer 0, numbered 0.11–0.13, continuing Part I's 0.1–0.10.

  Part I is cited by its design numbers (`§2.5`, `§6.3`, ...), checked against its latest README;
  the filed `Part I §2(e)` is `§2.5` by the same convention.
- **D3. General inputs are own Layer 0 sections, with their homes named.** The filing wrote four
  "additions" to SchemeAndStackFoundations (SSF). A target cannot write into a roadmap on main, and
  an addition cited before it exists stays unresolved. So:
  - **§0.11, the two-lattice sequence** (filed: addition to SSF §3.3). Home: SSF §2.7 with §3.3.
  - **§0.12, monomial bases over `R`-th powers** (filed: addition to SSF §0.29). Home: SSF §0.29.
  - **§0.13, frames of a finite locally free direct image** (filed: addition to SSF §0.4). Home:
    Part I §0.1. It is stated only if Part I §2.5, read at the level of representatives, does not
    already give it; the design checks this first.
  - The stalk formula (filed: addition to SSF §2.11) is already Part I §0.2 and Convention (iii)
    ((EB)). It is cited, not restated. Euler characteristics under injections are Part I §0.9, and
    divisor sequences are Part I §0.6.

  The statements are written at full generality (Final targets) and may later move to their homes.
- **D4. The planar input is the recipe exclusion.** The filing's "given the planar input" is the
  hypothesis of RT §8.7(b): the recipe exclusion (RT §6.2) over an algebraic closure. Here `k` is
  algebraically closed, so §15.3 assumes the recipe exclusion over `k`. Add the consequence that
  TwistedBundlesAndHermitianPencils V needs: by PC §6.4(c), every field carries a price system on
  `ℝ²` with Euclidean wires, so RT §6.2(a) gives the recipe exclusion over every algebraically
  closed field. Hence every board over every algebraically closed field of prime characteristic
  has bounded exponent. This rests on the inputs that PlanarPricesInPositiveCharacteristic §2.2 and
  ArithmeticTensorPricesPartII §8.1 state by locator, and the README says so.
- **D5. The push law is the coordinate form of Part I §2.5.** Part I §2.5 already owns direct
  images of classes along finite flat maps of constant rank, with `V(f_*A) = f_*V(A)` for neutral
  `A`. §15.1 states bases along `f` and the section criterion in coordinates, under the hypotheses
  of Part I §2.5 (finite, flat, rank `#D` at every point). No noetherian hypothesis is needed. A
  basis exists by Part I §0.2 and Mathlib `Module.free_of_flat_of_isLocalRing`. A "push of `E`"
  means a neutral representative of the class `f_*[E]` of Part I §2.5. OAI26lib's form (noetherian
  target, `Scheme.{0}`) becomes a Check.
- **D6. Bounded exponent loses a redundant hypothesis.** OAI26lib's definition assumes
  `g|_{D_m} = 1` for every `m`. For a level this is Part I §2.8(i), so the definition here drops it
  and records OAI26lib's form as a Check. "Hit" and "compressed" are defined for calm families
  (Part I §2.8: neutral on every `D_m`), and every family in the definition is calm by Part I
  §2.8(i). So the unspecified module that OAI26lib attaches to a non-neutral bundle never enters.
  One sentence of §15.2 records OAI26lib's caution about that module, because
  TwistedBundlesAndHermitianPencils IV cites §15(b) with it.
- **D7. Generality of the laws.** OAI26lib states the expansion and principal laws, and everything
  built on them, over algebraically closed fields, in universe 0. The design checks whether a
  separably closed `k`, or any `k` whose marked points are `k`-rational, suffices for §§8.3–8.5 and
  9.3. The completed local ring at a rational mark is `k[[t]][x]/(x^n)` in any case. It states the
  weakest form it can prove and records the algebraically closed form as a Check. Universe
  restrictions are dropped. Layers 10–12 are linear algebra over any field with a finite-dimensional
  commutative algebra `C`, and stay so.
- **D8. Filed §16 becomes a comparison paragraph in the Scope.** It names the manuscript's
  Theorem 5.1 (p. 25), Corollary 7.2 (p. 38), Theorem 3.11 (p. 21) and Lemmas 4.3–4.4 (pp. 23–24)
  by locator only. It lists the differences in this roadmap's own words: the configuration (cross
  versus one ample curve with `2d` marks), cohomology through two branches versus two lattices of
  jets, asymptotic rank fractions versus exact score inequalities, and the obstruction (Brauer
  order versus badness of a level). Part II restates neither Theorem 5.1 (that is DCS §8.5) nor
  Corollary 7.2, and discharges no DCS statement.
- **D9. DCS is neither supplier nor consumer by citation.** DCS is not in the merge order, and RT
  and PlanarPricesInPositiveCharacteristic (PC) already treat it as a consumer. Part II cites no DCS
  section and names DCS only in prose. DCS may cite §§8.3, 14.3, 15.1 and 15.3 in its provenance
  paragraph. This replaces the remark of Part I's triage (D7 there) that Part II follows DCS.
- **D10. README form.**
  - Layers are named by their mathematics (as above), not by OAI26lib's folders.
  - Routes are written as mathematics. The filing's outlines that only name OAI26lib's steps (§§8.3,
    8.5, 9.3, 11.2, 12.1–12.3, 13.2, 14.1, 14.3, 15.1(ii)) are written out in full.
  - OAI26lib is cited by folder, file and declaration, never by line; the filing's `file:line`
    locators are converted. The manuscript is cited by printed numbers and pages only, never by the
    lines or labels of its TeX source.
  - The word for RT's finite sets of tuples is "repertoire", as in RT.
- **D11. The route of bounded exponent is made of own sections.** The ten steps of filed §15(d) are
  statements, and several are general. They become:
  - step 1 (digits) → §9.4, after the slot notation it uses;
  - steps 2–3 (scalar spaces, rows; `row(E, f)` is defined there) → §9.5;
  - steps 4–10 → §§15.4–15.10: digit basis, transfer, vault, read-out, contradiction, pressing, and
    the choice of scale.

  The conditions on a family in bounded exponent are defined in §15.2, so §§15.4–15.10 cite §15.2
  and never §15.3. §15.3's route cites §§15.8–15.10. That forward reference inside Layer 15 is the
  only one, and it creates no cycle.
- **D12. Acceptance test.** `Suggested.lean` states the pure-algebra headlines: §0.12, §8.2, §11.2
  and §12.4. It restates RT §8.1's slots, detector tests and scores, since a roadmap file cannot
  import another. The geometric headlines §§8.3, 8.5, 14.3, 15.1 and 15.3 are stated in Lean only if
  Part I's cochain carriers can be restated there without sorry'd data; otherwise they stay README
  statements and the README says why. The "push laws" of TwistedBundlesAndHermitianPencils
  (HermitianEndpoint good pushes) are another notion; the README names this one "the push law along
  a finite flat map".

### Conventions

Those of Part I, including Convention (iii) ((EB), the theorems of Part I §0.2) and Convention (iv)
(`Pos q`, `sign`). For a neutral twisted bundle `E`, its vector bundle, `h^i(E)` and `χ(E)` are
those of Part I §2.3; `nh^i` and `nχ` divide by the rank (Part I §6.3). A *push* of `E` along `f`
(finite, flat, of constant rank) is a neutral twisted bundle whose class is `f_*` of the class of
`E` (Part I §2.5). `k` is algebraically closed where expansions occur, unless D7 weakens this.

## Final targets

Notation is the filing's (#40651). "OAI26lib: `Folder/File.lean`" gives the file, under
`AlgebraicGeometry/FunctionFieldBSD/`. The design converts each to declaration names where this
brief gives none. Manuscript counterparts are cited by printed number and page.

**Layer 0 additions** (D3).

- **§0.11, the two-lattice sequence.** Let `X` be a noetherian scheme, `S` a finite set of closed
  points with affine complement `U`, and `E` a quasi-coherent `O_X`-module. For `s ∈ S` let `Ô_s` be
  the completion of `O_{X,s}`, `Ê_s = E_s ⊗ Ô_s`, and `f_s ∈ Ô_s` an element whose zero locus in
  `Spec Ô_s` is the closed point and which is a nonzerodivisor on `Ê_s`. Then
  `0 → H⁰(X, E) → E(U) ⊕ ∏_s Ê_s → ∏_s Ê_s[1/f_s] → H¹(X, E) → 0` (middle map the difference of
  the two restrictions) is exact and natural in `E`, and `H^i(X, E) = 0` for `i ≥ 2`.
  Route: the localisation triangle and excision (SSF §2.7) give `H^i_S(X, E) = ⊕_s H^i_{m_s}(E_s)`,
  and `H^i(U, E) = 0` for `i > 0` as `U` is affine. Local cohomology at `m_s` does not change under
  the flat map to `Ô_s` (StacksDualizing Lemmas 0AM0 and 0956). On `Ô_s` it is computed by the
  extended Čech complex on `f_s` (Lemma 0A6R), so it is `Ê_s[1/f_s]/Ê_s` in degree 1 and zero in
  the other degrees. Checks: `ℙ¹` with one point; a non-reduced curve `Spec`-locally
  `k[x, y]/(x^n)`. AlgebraicCurves §4.2 (repartitions of a function field) is the global adelic
  counterpart and is named in prose only.
- **§0.12, monomial bases over `R`-th powers.** Let `A` be a commutative ring and `R ≥ 1`.
  - (i) `A[x_1, …, x_m]` is free over `A[x_1^R, …, x_m^R]` on the monomials with all exponents
    `< R`. The same holds for power series.
  - (ii) One variable: `A((x))` is free over `A((x^R))`, and `A[x]/(x^{Rn})` is free over the image
    of `A[x^R]` (a copy of `A[y]/(y^n)`), on `1, x, …, x^{R−1}`. A sum `Σ_{e<R} x^e g_e(x^R)` has
    `x`-order `≥ Rm` (`m ∈ ℤ`) if and only if every `g_e` has order `≥ m`.
  - (iii) Two variables: `A((t))[x]/(x^{Rn})` is free over the image of `A((t))[x]/(x^n)` under
    `x ↦ x^R`, `t ↦ t^R`, on `x^a t^b` with `0 ≤ a, b < R`.
  - (iv) Only if a route uses it: for `k` perfect of characteristic `p` and `R` a power of `p`, the
    completed local ring of a smooth `k`-scheme at a `k`-point is free over its subring of `R`-th
    powers on the monomials in local coordinates with exponents `< R`.

  Route: division of exponents with remainder. (i) in one variable is Tau Ceti
  `TauCeti.Polynomial.expandBasis`; (iv) from (i) for power series with Cohen's structure theorem,
  or from `TauCeti.sum_pow_mul_pMonomial_bijective`.
- **§0.13, frames of a finite locally free direct image** (only if D3's check fails). Let
  `f : X → Y` be finite locally free, `M` a vector bundle on `X`, and `V ⊆ Y` open. If `f_*O_X` has
  a basis `(b_d)` over `V` and `M` a frame `(e_i)` over `f^{−1}(V)`, then the products `b_d·e_i` form
  a frame of `f_*M` over `V`. For a line bundle `N` with a frame `ν` over `V`, the projection
  isomorphism `f_*(M ⊗ f^*N) ≅ f_*M ⊗ N` sends `b_d·(e_i ⊗ f^*ν)` to `(b_d·e_i) ⊗ ν`, and base change
  along `Y′ → Y` sends the frame to the pulled-back frame.

**Layer 8. Laurent jets and the two lattices of a thickened curve.** OAI26lib: `LaurentJets/`.
Manuscript counterpart: §7.1 (p. 35), where sections on the two branches of a cross agree on the
corner.

- **8.1 (definitions).** Over a field `k`, for a finite set `S` and `n, w ∈ ℕ`:
  - jets `𝒥_n(S)`, the maps `S → k((t))[x]/(x^n)`;
  - bands `ℬ_{n,w}(S)`, the maps `S → k[e, t]/(e^n, t^w)` with `e = x/t`, of dimension `n·w·#S`;
  - `x`-order, vertical order and horizontal order; the ring `𝒱` of jets of vertical order `≥ 0`;
  - the truncation `π_w`, thinning `𝒥_n → 𝒥_{n′}`, the maps `β_R` (both exponents times `R`) and
    inflation by `q`;
  - on `S = Mark_d` (Part I §1.1): the indicators `ℓ_b` and the units `α_b`, with `α_Y + α_W = 1`
    and `α_Yα_W = t(1 − t)`.

  Facts: `π_w` is multiplicative on horizontal order `≥ 0` and kills exactly horizontal order `≥ w`;
  `β_R` and inflation are `k`-algebra maps. OAI26lib: `Core.lean`, `Bounds.lean`, `Resize.lean`,
  `Inflate.lean`, `Band.lean`.
- **8.2 Tiles.** For `R ≥ 1`, with `c(p) = 1` when `p_1 + p_2 ≥ R` and `0` otherwise:
  `τ_R(f) = Σ_{p∈[R]²} x^{p_1} t^{p_2} β_R(f_p)` is a `k`-linear bijection `𝒥_n^{[R]²} → 𝒥_{Rn}`,
  semilinear over `β_R`. `τ_R(f)` has vertical order, `x`-order or horizontal order `≥ Rm` if and only
  if every `f_p` has vertical order `≥ m`, `x`-order `≥ m`, or horizontal order `≥ m − c(p)`. The
  band form (with `t^{p_2 − R·c(p)}`) is a bijection `ℬ_{n,w}^{[R]²} → ℬ_{Rn,Rw}` compatible with
  truncation. Route: §0.12(ii)–(iii). OAI26lib: `Tile.lean`.
- **8.3 The expansion law.** Let `P` be a panel over an algebraically closed `k` (D7) and `n ≥ 1`.
  Every `r ∈ C⁰(D_n)` (Part I §2.1) has exactly one expansion `e_n(r) ∈ 𝒥_n(Mark_d)`: a vertical jet
  such that, at every mark `s = (b, i)` and for every `m`, `a_b^m` divides `r` minus the part of the
  jet of `t`-degree `< m` (with `x ↦ x`, `t ↦ a_b`) in the strict henselisation at the geometric
  point `p_s`. Moreover `e_n` is a `k`-algebra map with `e_n(x) = x` and `e_n(a_b) = α_b`, it commutes
  with thinning, and `e_m(T^*r)` is the inflation by `q` of `e_n(r)` for every tilt `T` of scale `q`
  and `m ≤ qn` (Part I §1.3). Route: monomial bases of the strict local rings at the corners;
  uniqueness gives the compatibilities. OAI26lib: `Expansion.lean` (`Panel.Expansion`, class
  `ExpansionLaw`), `ExpansionProof.lean`.
- **8.4 Meromorphic jets.** For a twisted bundle `E` of index `I` on `D_n`, `M(E) ⊆ 𝒥_n^I` is the
  span of the jets `z` such that some section `r` of `E ⊗ H^{2m}` has `e_n(r_i) = (α_Yα_W)^m z_i`;
  `M_L` is the case of a twisted line bundle `L`. Facts (i)–(vii) of the filing: stability in `m`,
  functoriality in morphisms, products and pairings, the generators `x, α_Y, α_W, 1 ∈ M_H`, division
  by `α_b`, thinning and inflation, and the local statements at the points `p_s`. Route: §8.3 and
  Part I §2.3. OAI26lib: `Mer.lean`, `MerAlgebra.lean`, `MerTensor.lean`, `MerTilt.lean`,
  `AtMark.lean`, `MatrixMark.lean`.
- **8.5 The principal law.** For a panel over an algebraically closed `k` (D7) there are `k`-linear
  maps `δ_E : 𝒥_n^I → H¹(D_n, E)` such that, for neutral `E`: `e_n` is injective on sections with
  image `M(E) ∩ 𝒱^I`; `δ_E` is onto with kernel `M(E) + 𝒱^I`; thinning maps `M(E)` onto
  `M(E|_{D_m})`; `δ` is natural in morphisms of neutral bundles and compatible with tilts. Route:
  §0.11 for `X = D_n`, `S` the marked points and `f_s = a_b`, through §8.3 and the frames of a neutral
  bundle at the `p_s` (Part I §2.3); injectivity because `D` is integral and `x` a nonzerodivisor;
  the surjectivities by Serre vanishing (SSF §2.6). OAI26lib: `Principal.lean` (`PartsSystem`, class
  `PrincipalLaw`), `PrincipalProof.lean`.

**Layer 9. Slots, splittings and graph defects.** OAI26lib: `ThickenedCross/`. Manuscript
counterpart: Definitions 6.1–6.2 (p. 30), the pair graphs and the Frobenius graph.

- **9.1 (definitions).** Margins `m : ι → ℤ`, `inside(m)`, the tip `t_m`, the vertical side `V_m`;
  "fits `(n, w)`", "lies in `[b, b + 1]`", "matches". For `E` of index `ι` on `D_n`: the horizontal
  side `H_m(E)`, `E(T) = E ⊗ H^T`, the slot `σ_{T,m,w}(E) = (H_m(E), V_m, H_m(E(T)))` over
  `ℬ_{n,w}(Mark_d)` in the sense of RT §8.1, and `W`-detection at `(m, w)`. For a warp `G` on `J`
  (Part I §2.9): the merged margin, band graphs, `R_G(L)`, the graph defect `Δ_G(L)` and the bound
  `θ_G(K, C)`. OAI26lib: `Tip.lean`, `Margin.lean`, `SlotDefs.lean`, `Warp.lean`, `WarpRel.lean`.
- **9.2 (definitions).** Splittings of `E` with pole bound `C`; scalar bounds `K` on `D_n`.
  OAI26lib: `Split.lean`, `Parameters.lean`.
- **9.3 Statement.** For a panel over an algebraically closed `k` (D7):
  - (i) adequacy: finiteness of `h⁰`, `h¹` and `χ = h⁰ − h¹` for neutral `E`; splittings of uniform
    pole bound for all `E` on `D_n` bounded by `c` (Part I §6.3) and their twists `E(T)`; scalar
    bounds uniform for `n ≤ N`;
  - (ii) approximation modulo `inside(K + C)`, vanishing of meromorphic vectors of horizontal order
    `≥ K + C`, and `W`-detection when `2(b + 1 + K + C) ≤ w`;
  - (iii) for `m` fitting `(n, w)`: `H⁰(E)` maps onto `H_m(E) ∩ V_m` (injectively if `W`-detected),
    the codimension of `H_m(E) + V_m` is `h¹(E)` under approximation, and thinning is onto on
    horizontal sides;
  - (iv) on a board, `Δ_G` of the slots of the `E_j` is `nh¹` of their graph bundle (Part I §7.1)
    once `θ_G(K, C) ≤ b` and the merged margin fits.

  Route: §§8.4–8.5, coherent cohomology of the proper curve `D_n` (SSF §2.6), and a factoring of
  `E(−a) → E(a)` through a free module for `E` bounded by `c` and `a` large for `c`. Part I does not
  state that factoring (OAI26lib has it in `CoherentSheaves/BoundFactor.lean`); the design derives
  it from Part I §§0.4 and 2.6, and states it as a further Layer 0 section if it is general.
  OAI26lib: `Adequate.lean`,
  `Ready.lean`, `Detect.lean`, `SlotPP.lean`, `WarpSplit.lean`, `WarpApprox.lean`, `GraphPP.lean`.
- **9.4 Digits** (filed §15(d) step 1). The maps `𝔭 = τ_R` coordinatewise and `𝔰` (its inverse on
  bands), and the margins `μ_b(p, i) = b + c(p)`, satisfy the six identities of the filing:
  semilinearity, verticality, `inside`, chart linearity, tips, vertical sides. Route: §8.2.
  OAI26lib: `LaurentJets/Tile.lean`, `BoundedGerbeExponent/Pack.lean`, `Veil.lean`.
- **9.5 Scalar spaces and rows** (filed §15(d) steps 2–3). Define `𝔥_a(E)` (constant margin `a`),
  `𝔖_a(L)`, `row(E, f) = ⊗_{j∈J} E_{f(j)}` and `𝔖^±_t`. Statements: the product rules;
  `dim 𝔖_a(LH^g) ≤ dim 𝔖_a(L) + h·g·2d` (the band form of `h⁰(L(D)) ≤ h⁰(L) + h⁰(L(D)|_D)`, Part I
  §0.6); the word statement; and, when `row(E, f)` is correctable at `n³` (Part I §6.4), the
  correction statement. Route: §8.4. OAI26lib: `BoundedGerbeExponent/Row.lean`.

**Layer 10. The detection interface.** Over a field `k`, a commutative `k`-algebra `C` and `q ∈ ℕ`.
Slots, detector tests (positions `Pos q`) and scores are RT §8.1's. OAI26lib:
`FrobeniusGraphDetection/Spec.lean`, `Test.lean`.

- **10.1 Stages** (`Stage`): `q ≥ 2` a power of `p = char k`, an ideal `𝔞` with `𝔞^q = 0`, a
  `k`-algebra endomorphism `F` with `F(𝔞) = 0`, finitely many twists `μ_t`, and symbols `ζ_z` of
  weight `0 < wt(z) < q` with `ζ_z ∈ 𝔞^{wt(z)}`. Twist-stable slots.
- **10.2 Pair and graph spans** `Π(S, S′)` and `Γ(S)`.
- **10.3 Recovery** (`Recovery`): the pair test and the graph test force a family to be a symbol
  combination of `v` modulo `H + V`.
- **10.4 Vacuum structures and charged families** (`Vacuum`, `Charged`); the density `#σ/#ι`.
- **10.5 Defects and domination**: `dim_n`, the pair defect (`pairDefect`), the graph defect, and
  domination of a family by one slot.

**Layer 11. The constraint system and its test.** OAI26lib: `FrobeniusGraphDetection/` (`Tensor`,
`Tail`, `Shift`, `Twist`, `Pair`, `Full`, `Realize`, `System`). Manuscript counterpart:
Definitions 6.4–6.5 (pp. 32–33), whose complex is replaced here by unknowns and checks.

- **11.1 (definitions).** For a stage over a finite-dimensional `C`: the tensor space, boxes, strips,
  tails, the bags of symbols of mass `< q` with their room, the unknowns, the operators `λ_i, u_i, ν_i`,
  the cross, pair and full checks, `answers(S)`, `raw(S)`, `padding(S)` and `𝔱(ι)`.
- **11.2 Statement.** There is one detector test `T` with
  `rank_T(S) + dim answers(S) = raw(S) + padding(S)` for every finite `ι` and every family of slots
  `S` on `ι`. Route: a linear system that commutes with substituting vectors for scalar columns, and
  whose relations are generated uniformly by tagged columns, is realised by one test whose rank is
  the dimension of unknowns plus relations minus solutions.

**Layer 12. Charged and vacuum bounds; the detection law.** For a stage over a finite-dimensional
`C`. OAI26lib: `FrobeniusGraphDetection/` (`Charged`, `VacCode`, `VacTop`, `VacPropagate`,
`VacBase`, `Price`, `Match`, `PairSize`, `Gap`, `Law`). Manuscript counterpart: Corollary 6.7
(p. 35).

- **12.1** For charged `(S_i)` on `ι`: `padding(S) ≤ dim answers(S) + 𝔱(ι)`.
- **12.2** For a vacuum structure on `S₀` with `σ ≠ ∅`:
  `dim answers(S₀, …) + 𝔱(ι₀) + #σ^{q+1} ≤ padding(S₀, …)`.
- **12.3** If `S₀` dominates `S`: `(raw(S) + 𝔱(ι))/#ι^{q+1} ≤ (raw(S₀, …) + 𝔱(ι₀))/#ι₀^{q+1}`.
  Route: check by check; the cross checks by Hall's theorem (Mathlib
  `Finset.all_card_le_biUnion_card_iff_exists_injective`).
- **12.4 The detection law** (filed §10(f); `UniformGap`, class `DetectionLaw`). For every field
  `k`, finite-dimensional `C`, `q` and stage there is a detector test `T`, depending on the stage
  only, such that for all nonempty finite `ι₀, ι`, every slot `S₀` on `ι₀` with a vacuum structure
  of density `ρ > 0` and every charged family `(S_i)_{i∈Pos q}` on `ι` dominated by `S₀`:
  `score_T(S) + ρ^{q+1} ≤ score_T(S₀, …, S₀)`. Route: §11.2 with §§12.1–12.3.

**Layer 13. Symbols and recovery on a board.** OAI26lib: `ThickenedCross/Symbols.lean`,
`StageJ.lean`, `StageSlots.lean`, `SymbolExists.lean`; `EvaluationRecovery/`. Manuscript
counterparts: Lemma 6.3 (p. 30) and Proposition 6.6 (p. 33).

- **13.1 (definitions).** `N_n = M_O + 𝒱`; symbols for `A` (a basis of the kernel of
  `H¹(D_{qA}, O) → H¹(D_A, O)` adapted to the thicknesses `rA`, represented by jets); the stage
  `s(T, w)` of a board over `ℬ_{qA,w}(Mark_d)`.
- **13.2 Statement.** (i) Symbols exist for all large `A`. (ii) The recovery law: for a board over
  an algebraically closed `k`, symbols for `A`, a neutral `E` evaluation-good with data `(A, T)`
  (Part I §6.3), a basis of its sections and fitting margins, the slot `σ_{T,m,w}(E)` with the tips
  of the expansions of the basis satisfies the independence clause of §10.4 and Recovery for
  `s(T, w)`. Route: dual sections read coordinates; the pair tests link the obstruction classes at
  positions `0` and `i`; the graph test, contracted onto position 0, kills the class at 0 on `D_A`
  because `q = 0` in `k`; positive classes glue along powers of the coordinates.

**Layer 14. The geometric gap and the score gap on a board.** OAI26lib:
`ThickenedCross/GapSpec.lean`, `GapInternal.lean`, `GapProof.lean`, `Better.lean`;
`UniformRankGap/Master.lean`, `Gap.lean`. Manuscript counterpart: Theorem 5.1 (p. 25), which
differs (D8).

- **14.1 The geometric gap law** (`Board.GeometricGap`, class `GeometricGapLaw`). For every board
  over an algebraically closed `k` there is `A₀` such that for all `A ≥ A₀`, `T ∈ ℕ` and `c ∈ ℤ`
  there are `b, w` with `0 < b`, `b + 1 + qA ≤ w`, and a detector test over `ℬ_{qA,w}(Mark_d)` with
  (detect) `W`-detection of every `E` bounded by `c` and of `E(T)`, and (gap) the score inequality
  `score((σ_{T,m,w}(E_i))_i) + ρ^{q+1} ≤ score(σ_{T,m₀,w}(E₀), …)` for vacuum bases `E₀` with data
  `(A, c, ρ)` that are evaluation-good with data `(A, T)`, and charged data `E_i` with bound `c`
  ahead of `E₀` with twist `T` (Part I §§6.3, 7.1). Route: §13.2, §9.3, §12.4.
- **14.2 (definitions).** The row gap and the round gap (`Pushed`, `Correctable`, `RowGap`,
  `RoundGap`), with `row(E, f)` from §9.5, pushes along `U_{qA}` and along absolute Frobenius
  (Conventions), and correctability (Part I §6.4).
- **14.3 The score gap on a board** (class `MasterGap`). For every algebraically closed `k` of prime
  characteristic and every board over `k` there are `A, T, b, w > 0` with `b + 1 + qA ≤ w`, a
  detector test over `ℬ_{qA,w}` and `δ > 0` such that for all large `n` there are `R` with
  `n^40 ≤ R ≤ n^41`, a tilt `U` of scale `R` and `w_c ∈ ℕ` with the round gap at all these data.
  `(A, T, b, w, test, δ)` come before `n`, and `(R, U, w_c)` depend on `n` only. Route: Part I §6.2
  (supply), §14.1, Part I §§3.1, 3.3, 5.1–5.2, 6.3–6.4, 7.2, and regularisation (Part I §§4.1–4.2);
  (EB) is used.

**Layer 15. Frobenius pushes, frames and bounded exponent.** OAI26lib: `BoundedGerbeExponent/`,
`JetCompression/Frame.lean`, `JetCompression/Spec.lean`. Manuscript counterparts: Definition 3.6
and display (3.2) (p. 19), §3.5.1 (p. 22), §§7.2–7.3 and Definition 7.1 (p. 37).

- **15.1 Bases along `f` and the push law** (D5). Let `f : X → Y` be finite and flat, of rank `#D`
  at every point of `Y`. (i) A basis along `f` indexed by `D` exists: `b : D → C⁰(X)` with
  `v ↦ Σ_d b_d·f^*(v_d)` a bijection `C⁰(Y)^D → C⁰(X)`. (ii) For every such `b` and neutral `E` of
  index `I` on `X` there is a push `F` of `E` of index `D × I` such that, for every line bundle `L`
  on `Y`, `v` is a section of `F ⊗ L` if and only if `(Σ_d b_d f^*(v(d, i)))_i` is a section of
  `E ⊗ f^*L`. Route: (i) Part I §0.2 (stalks of `f_*O_X` at geometric points) and Mathlib
  `Module.free_of_flat_of_isLocalRing`; (ii) Part I §2.5 with §0.13 (or Part I §0.1). OAI26lib:
  `PushLaw.lean` (class `PushLaw`, `IsBase`), `PushLawProof.lean`.
- **15.2 Frames, letters and compressed carriers** (definitions). For a panel of degree `d`,
  `h ≥ 1`, `l ∈ ℕ` and finite `M`: the letter positions `Λ_{d,h,l}`, letters, `Tr_i(T)`, frames at
  the `Y` and `W` marks, and "framed by `T`". For `k` of characteristic `p > 0`, a repertoire on
  `Λ_{d,h,l}` (RT §1.1), approximability with error `1/N` (RT §1.3), a ring automorphism `σ` of `k`
  and `e ∈ ℕ`: "`G` is hit by `(h, N, C, σ, e)`" and "a calm family is compressed of degree `c`". An
  *admissible family* for a level `L = (N, g, c_L)` (Part I §2.8), degree `c` and `r ≥ 1` is
  `(G_i)_{i<N}` of index `{0, …, r − 1}` on `X` with `G_i` of charge `g^i`, compressed of degree `c`;
  it is calm by Part I §2.8(i). One sentence records OAI26lib's caution (D6). OAI26lib:
  `JetCompression/Frame.lean`, `JetCompression/Spec.lean` (`Carrier.HitsCarrier`,
  `Carrier.Compressed`).
- **15.3 Bounded exponent.** *Definition*: a board over a field of prime characteristic has
  bounded exponent if for every `c` there is `κ` such that for every level `L` and every admissible
  family for `(L, c, r)`, `L` is not bad at some `x ≠ 0` with `|x| ≤ κ`. *Statement*: (i) if `k` is
  algebraically closed of prime characteristic and the recipe exclusion (RT §6.2) holds over `k`,
  every board over `k` has bounded exponent, with `κ = 2^n` for an `n` given by RT §8.7(b); (ii)
  hence, by PC §6.4(c) and RT §6.2(a), every board over every algebraically closed field of prime
  characteristic has bounded exponent (D4). Route: §15.10 chooses the scale, §15.8 and §15.9 conclude,
  and RT §8.7(b) supplies `n`. OAI26lib: `Exponent.lean` (`Synthesis.BoundedExponent`, with the extra
  hypothesis of D6), `UniformBound.lean` (`boundedExponent`).
- **15.4 Digit basis** (step 4). For a tilt `U` of scale `R` and `n ≥ 1` there is a basis along
  `U_n : D_{Rn} → D_n` indexed by `[R]²` whose expansions are the tiles:
  `e_{Rn}(Σ_p b_p U_n^*(v_p)) = τ_R((e_n(v_p))_p)`. Route: §15.1(i), §§8.2–8.4. OAI26lib:
  `DigitBasis.lean`.
- **15.5 Transfer** (step 5). Stitched pushes; every neutral `E` on `D_{Rn}` has a transfer along `U`,
  and `W`-detection passes back. OAI26lib: `Transfer.lean`.
- **15.6 Vault** (step 6). The vault of RT §8.2 built from a transfer of `H^{w_c+n³}`, and its
  goodness under the size condition `𝔉`. OAI26lib: `Vault.lean`.
- **15.7 Read-out** (step 7). The matrix `Θ_w(T)`, affine in the letters with `ℓ_W·Θ_w(T) = ℓ_W·1`;
  if `T` frames `E` and `w + h ≤ l`, some bundle isomorphic to `E` has every column of `Θ_w(T)` in
  `𝔥_0(F(6))`. OAI26lib: `Letters.lean`.
- **15.8 Contradiction** (step 8). Under the round gap, `𝔉`, the absence of working detectors (RT
  §8.2) and light letters (RT §1.7), `L` is not bad at some `x ≠ 0` with `|x| ≤ 2^n`. OAI26lib:
  `Block.lean`.
- **15.9 Pressing** (step 9). The same conclusion from an admissible family (§15.2), through
  Frobenius pushes and hits. OAI26lib: `Press.lean`.
- **15.10 Choice of scale** (step 10). For `n ≥ max(6, d, m, w, 2d)` every `R ∈ [n^40, n^41]`
  satisfies the size conditions with `K = 82 + 52c`. OAI26lib: `UniformBound.lean`.

**Scope comparison paragraph** (filed §16, D8). Manuscript Theorem 5.1 (p. 25), Corollary 7.2
(p. 38), Theorem 3.11 (p. 21), Lemmas 4.3–4.4 (pp. 23–24), displays (2.1) (p. 9) and (3.2)
(p. 19). No target.

## Suppliers

- **RankGapsOnThickCrosses** (Part I; board design, not yet in the merge order, no PR):
  - Layer 0: §§0.1, 0.2 (with Convention (iii), (EB)), 0.4, 0.6, 0.8, 0.9;
  - §§1.1–1.4 (flags and marks, panels, tilts, boards);
  - §§2.1, 2.3–2.6, 2.8 (levels, calm, (i)), 2.9 (warps);
  - §§3.1, 3.3; §§4.1–4.2; §§5.1–5.2; §§6.1–6.4; §§7.1–7.2;
  - Conventions (i)–(iv).
- **RankTestsAndBlockApproximation** (merge order 513; board design): §1.1 (tuples and
  repertoires), §1.3 (approximability), §1.7 (lightness), §4.1 (Euclidean price systems), §6.2 (the
  recipe exclusion), §8.1 (slots, detector tests, scores), §8.2 (vaults, words, working detectors),
  §8.7(b) (the detector exclusion).
- **PlanarPricesInPositiveCharacteristic** (merge order 514; board design): §6.4(c).
- **SchemeAndStackFoundations** (main): §0.4 (direct images), §0.29 (scheme Frobenius), §2.6 (Serre
  vanishing and finiteness), §2.7 (local cohomology, localisation, excision), §3.3 (curves).
- **Mathlib:** `HahnSeries` and `LaurentSeries`, `PowerSeries`, `PiTensorProduct`, `Module.finrank`
  and quotients, matrices and units, `Module.free_of_flat_of_isLocalRing`, `Scheme.Hom.finrank`,
  Hall's theorem (`Finset.all_card_le_biUnion_card_iff_exists_injective`), rank–nullity.
- **Tau Ceti:** `TauCeti.Polynomial.expandBasis`, `TauCeti.sum_pow_mul_pMonomial_bijective`, the
  Kunz criterion (`TauCeti/RingTheory/RegularLocalRing/Kunz.lean`), and the strictly henselian rings
  Part I uses.

DCS is not a supplier (D9). Part II enters the merge order after RankGapsOnThickCrosses,
RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic, and before
TwistedBundlesAndHermitianPencils Parts IV and V.

## Consumers

- **TwistedBundlesAndHermitianPencils Part IV** (#40792): §15.2 (frames, letters, hit, compressed,
  and the caution).
- **TwistedBundlesAndHermitianPencils Part V** (#40793): §§8.3, 14.3, 15.1–15.3. It needs bounded
  exponent for every board over every algebraically closed field of characteristic `p`, which is
  §15.3(ii).
- **DivisorClassesOnSurfacesOverFiniteFields:** optional, prose provenance only (§§8.3, 14.3, 15.1,
  15.3), D9.
- **Later:** any roadmap that needs the two-lattice sequence (§0.11), monomial bases over `R`-th
  powers (§0.12), the principal law (§8.5) or the detection law (§12.4).

## Sources

Recorded in `packages/RankGapsOnThickCrossesPartII/sources.toml`. No text was requested.

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19,
  2026 edition, paper.pdf at commit 25d68c0 of openai/math. Author page, Apache-2.0, certified. Not
  refereed. Printed pages equal the PDF positions. Locators checked in the text: display (2.1),
  p. 9; Definition 3.6 and display (3.2), p. 19; Theorem 3.11, p. 21; §3.5.1, p. 22; Lemma 4.3,
  p. 23; Lemma 4.4, p. 24; Theorem 5.1, p. 25; Definitions 6.1–6.2 and Lemma 6.3, p. 30;
  Definition 6.4, p. 32; Definition 6.5 and Proposition 6.6, p. 33; Corollary 6.7 and §7.1, p. 35;
  §§7.2–7.3 and Definition 7.1, p. 37; Corollary 7.2, p. 38. The same key and file are used by
  the Part I and DCS packages.
- **OAI26lib.** The formal library in the same repository, at the same commit. Author page,
  certified. Machine-written, consulted as text only, nothing built. Every file the filing names
  exists at that commit (LaurentJets 31 entries, ThickenedCross 40, FrobeniusGraphDetection 29,
  EvaluationRecovery 13, BoundedGerbeExponent 14, JetCompression 19). Same key as Part I.
- **StacksDualizing.** The Stacks project, chapter Dualizing Complexes. Open, certified. Tags 0A6R,
  0AM0 and 0956, for §0.11.
- **Tree homes**, as listed under Suppliers.

## Risks

- **Board-only suppliers.** Part I, RT and PC are board designs without merged roadmaps or open
  PRs. The package section check will list their citations as unresolved until those roadmaps
  have PRs. Part I may also be renumbered in its review; the design re-checks every Part I citation
  against Part I's latest README.
- **Unrefereed sources.** The manuscript and OAI26lib are machine-written and not refereed. "Proved
  in the collection's Lean development" certifies nothing here. Each route must stand on its own
  mathematics.
- **Long outlines.** The recovery law (§13.2), the vacuum bound (§12.2) and the geometric gap law
  (§14.1) are the bulk of the design's work. If one of them cannot be given a complete route, it
  becomes an explicit gap of this roadmap, stated as its own section, and the README says which
  headlines depend on it.
- **The planar input.** §15.3(ii) rests on PC §6.4(c), whose characteristic-`p` route rests on the
  inputs of PC §2.2 and ArithmeticTensorPricesPartII §8.1. Those roadmaps state them with locators
  only, without routes. §15.3(i) does not depend on them.
- **Statability in Lean.** The cochain rings of Part I are heavy. The acceptance test may hold only
  the pure-algebra headlines (D12).
- **Size.** Eight layers plus three Layer 0 sections. Do not split: TwistedBundlesAndHermitianPencils
  cites §§8, 14 and 15 of this one roadmap.
- **Naming.** The word for RT's finite sets of tuples is "repertoire". "Push law" also names another
  notion in TwistedBundlesAndHermitianPencils (D12).
