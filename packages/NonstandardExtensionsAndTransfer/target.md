Verdict: design
Name: NonstandardExtensionsAndTransfer
Base: none
Owner: none

## Scope

A new roadmap: the ultrapower model of a nonstandard extension along an arbitrary ultrafilter,
and the elementary tools of nonstandard analysis that rest on transfer and saturation. Nothing on
main, in the open roadmap pull requests, on the board or in the pinned Mathlib and Tau Ceti states
many-sorted ultrapowers with Łoś's theorem, internal sets, the internal definition principle,
overspill, hyperfinite sets and sums, saturation of internal sets, comprehension, or standard parts
of hyperfinite sums (see the report). The filed text (`packages/NonstandardExtensionsAndTransfer/filed.md`)
is the specification. Every section is T1 with a complete route, and triage checked the mathematics
of every section (report, "Checks of the filed mathematics").

The roadmap owns, for an ultrafilter `U` on an arbitrary nonempty set `I` (countable incompleteness
and goodness only where a section assumes them):

- Layer 1, ultrapowers and transfer (filed §§1–2): ultrapowers of many-sorted structures with
  nonempty carriers, Łoś's theorem, the diagonal elementary embedding, principal ultrafilters,
  image ultrafilters with the induced elementary embeddings, directed unions of elementary
  substructures, and products of ultrafilters along a well-order (§1). Also the nonstandard extension
  `*𝔉 = 𝔉^U` of the full structure of a standard universe `𝒮` (nonempty sets with `ℕ, ℝ ∈ 𝒮`,
  closed under `A × B` and `P(A)`), with the standard embedding, transfer, the coordinatewise
  description, the map `ext : *P(A) → P(*A)`, properness and its equivalence with countable
  incompleteness, and `*ℝ` as Mathlib's `Filter.Germ` field (§2).
- Layer 2, internal objects (filed §3): internal, standard and external sets and maps; the internal
  definition principle; closure properties and internal choice; transfer for internal objects; the
  standard external sets.
- Layer 3, overspill and hyperfinite objects (filed §§4–6): overspill, underspill, internal
  induction, infinitesimal prolongation and uniform bounds (§4); hyperfinite sets, internal
  cardinality, extrema and near-maxima (§5); hyperfinite sums, averages and weighted sums with the
  finite laws and exchange (§6).
- Layer 4, saturation (filed §§7–9): countable saturation along every countably incomplete
  ultrafilter, with its converse and comparisons (§7); λ-saturation and κ⁺-goodness, with
  "countably incomplete and κ⁺-good implies κ⁺-saturated" (§8); comprehension, countable
  comprehension and hyperfinite approximation (§9).
- Layer 5, standard parts (filed §§10–12): finite, infinitesimal and infinite elements of `*ℝ`
  and the standard part, through ValuationsOfOrderedFields and Mathlib (§10); standard parts of
  hyperfinite weighted sums and averages of bounded internal families, the same laws for residues at
  every convex subring of `*ℝ`, and internal null sets (§11); densities of internal subsets of
  hyperfinite sets (§12).

The five layers are the filer's and are named by their mathematics. The order is forced: §2 is §1
for the full structure; Layer 2 needs `ext` and transfer (§2(c), §1(a)); Layer 3 needs internal
sets and the definition principle; Layer 4 needs internal sets (§3(a)) and the hyperfinite sets of
§5 (§§8(b), 9(c)); Layer 5 needs extrema (§5), sums (§6) and uniform bounds (§4(e)).

Boundaries (owned elsewhere, imported by name and section, never restated):

- Mathlib: `Ultrafilter` (with `map`, `bind`), `Filter.hyperfilter`, `CountableInterFilter`;
  `Filter.Germ` with `Germ.const`, `compTendsto` and, along an ultrafilter, `Germ.instField`,
  `instLinearOrder`, `instIsStrictOrderedRing`, `Germ.const_lt_iff` (`Order/Filter/FilterProduct.lean`);
  `Hyperreal`; the one-sorted Łoś theorem `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`,
  `realize_formula_cast`, `sentence_realize` (`ModelTheory/Ultraproducts.lean`) and
  `Substructure.isElementary_of_exists`; `ArchimedeanClass.mk`, `FiniteElement`,
  `FiniteResidueField`, `ArchimedeanClass.stdPart` with its lemmas (`Algebra/Order/Ring/StandardPart.lean`);
  the `Finset` sum and cardinality lemmas the filing names (all present at the pin).
- Limits along an ultrafilter, the finite part of an algebraic ultraproduct, countably complete
  ultrafilters and the diagonal choice along a countably incomplete filter:
  MetricUltraproductsOfNormedRings (PR #7675), its Conventions and §§3.1, 3.5, 3.6, 5.1. The
  characterisations of countable incompleteness are LengthSpacesAndPointedLimitsDictionary §1.7
  (PR #6314), which those Conventions cite.
- The natural valuation, the finite elements, the infinitesimals and the standard part of an
  ordered field, convex subrings with their maximal ideals and ordered residue fields, the ring at
  a scale, and property (S): ValuationsOfOrderedFields (board design #42657), filed §§2, 3, 5, 10.
- κ-saturated elementary extensions by elementary chains and Keisler's theorem on the
  ℵ₁-saturation of first-order ultraproducts: SaturationAndQuantifierElimination §§0.3–0.4 (on
  main), for the comparison of §7(c) only.
- The ultrapower of `ZFSet` with Łoś's theorem and well-foundedness iff countable completeness, and
  iterated ultrapowers: MeasurableCardinalsAndUltrapowers §2.1 and Layer 4 (on main), for comparison
  only.
- The source collection's own universe (directed unions of ultrapowers along image ultrafilters,
  germs of types as internal types, legal families) is HyperfiniteLengthCategories Part I and its
  later parts, consumers of this roadmap. The collection's Lean forms are cited as analogues in that
  universe, never as inputs.
- Not in this roadmap, as filed: convex valuation rings other than the finite elements and their
  residue fields (ValuationsOfOrderedFields); Loeb measures; the existence of countably incomplete
  κ⁺-good ultrafilters (DGL Theorem 2.80 is named, not stated); iterations of ultrafilters; the
  superstructure presentation and its collapse.

## Final targets

Each filed section is a final target at the filed generality. The locator `filed §k(x)` is the
section and clause of the filed text; the printed source locators were checked in triage against
the cached copies (report). Notation: `[x]` is the class of `x : I → A`; for a family `S` of
subsets of `A`, `[S]` is the set of `[x]` with `x(i) ∈ S(i)` for `U`-most `i`; `ext σ` is the set of
`x ∈ *A` with `(x, σ) ∈ *E_A`, where `E_A ⊆ A × P(A)` is membership.

1. **Many-sorted ultrapowers** (filed §1). Let `L` be a many-sorted language, `M` an `L`-structure
   with nonempty carriers, and `U` an ultrafilter on `I`. (a) Łoś: for every formula `φ(v_1, …, v_n)`
   and families `x_k : I → M_(s_k)`, `M^U ⊨ φ([x_1], …, [x_n])` iff `M ⊨ φ(x_1(i), …, x_n(i))` for
   `U`-most `i`. (b) The diagonal maps are injective and form an elementary embedding. (c) If `U` is
   principal, every diagonal map is a bijection. (d) For `p : I → I′`, `[y] ↦ [y ∘ p]` is an
   elementary embedding `M^(Ultrafilter.map p U) → M^U` commuting with the diagonals. The union of a
   nonempty directed family of elementary substructures is elementary. For a nonempty family of maps
   out of `I` in which any two members factor through a third for `U`-most `i`, the classes `[y ∘ p]`
   form an elementary substructure of `M^U` containing the diagonal image. (e) For a well-ordered
   `(C, <)` and ultrafilters `W_c` on sets `X_c`, some ultrafilter `V` on `∏ X_c` has the following
   property. For every `c ∈ C` and every `p(a, x)` that, for each `a`, depends only on the coordinates
   of `x` below `c`: `p(x(c), x)` holds for `V`-most `x` iff, for `W_c`-most `a`, `p(a, x)` holds for
   `V`-most `x`. Hence the iterated form for `c_1 < … < c_n`. Sources: GN Theorem 2.19, p. 16 (one
   sort) and §8.1, pp. 47–48; DGL Theorem A.12 and Corollary A.13, p. 110 (bounded ultrapower of a
   superstructure); Mathlib `ModelTheory/Ultraproducts.lean` (one sort). Clauses (c)–(e) are written
   in the filing.
2. **The nonstandard extension of a standard universe** (filed §2). Let `𝒮` be a set of nonempty
   sets with `ℕ, ℝ ∈ 𝒮`, closed under `A × B` and `P(A)`. Let `𝔉` be its full structure (one sort per
   member, a symbol for every relation, map and element), and `*𝔉 = 𝔉^U`. (a) Transfer.
   (b) Hyper-extensions of sets and maps act coordinatewise, and `*(A × B) ≅ *A × *B` through the
   projections. (c) `ext[S] = [S]`; `ext` is injective; `ext(*S) = *S`. (d) `d_ℕ` is onto iff `U` is
   countably complete. If `U` is countably incomplete, `d_A` is not onto for every infinite `A ∈ 𝒮`,
   and `*ℕ` has an element above every `*n`. For every `U`, an element of `*ℕ` below some `*n` is
   standard. (e) `*ℝ` is the ordered field `Filter.Germ U ℝ`, with `d_ℝ = Germ.const` an
   ordered-field embedding; it is `Hyperreal` for the hyperfilter on `ℕ`. `*ℤ` is a subring and `*ℚ`
   a subfield, and `*ℕ` is the nonnegative part of `*ℤ`. Sources: GN §§8.1–8.2, pp. 47–51, with
   Lemmas 8.6–8.7, p. 49; DGL Definitions 2.32, 2.34, 2.36, 2.37 and Proposition 2.33, pp. 11–12, and
   Proposition 2.41, p. 14 ((d) for `ℕ`).
3. **Internal sets and maps** (filed §3; every `U`). `X ⊆ *A` is internal if `X = ext σ` with
   `σ ∈ *P(A)`; a map between internal sets is internal if its graph is. (a) The internal sets are
   the `[S]`, with `[S] = [T]` iff `S(i) = T(i)` for `U`-most `i`. The internal maps are those given
   coordinatewise by maps `F_i : S(i) → T(i)`. (b) Internal definition principle: a set defined in
   `*𝔉` by a formula with internal parameters `[y_k]` is `[S]`, where `S(i)` is the set defined by
   the formula at the parameters `y_k(i)`. (c) Internal sets are closed under finite Boolean
   operations, finite products, finite sets, images, preimages, composites, restrictions and inverse
   bijections. The internal subsets of an internal `X` form an internal subset of `*P(A)`. Internal
   choice holds. (d) Transfer for internal objects: nonempty internal subsets of `*ℕ` have least
   elements, and greatest ones when bounded. Nonempty internal subsets of `*ℝ` that are bounded above
   have suprema. (e) If `U` is countably incomplete, then `ℕ`, `*ℕ ∖ ℕ`, the finite elements and the
   infinitesimals of `*ℝ`, and `d(A)` for infinite `A`, are external. Sources: DGL Definition 2.44
   and Theorem 2.46, p. 15; Proposition 2.47(1)–(2), Definition 2.48, Example 2.49 and Proposition
   2.50, p. 16; §5.1 with Definitions 2.51–2.52, pp. 16–17. GN Definition 8.8, p. 49; Example 8.9 and
   Theorem 8.11, p. 50; Definition 8.14, p. 51.
4. **Overspill** (filed §4; `U` countably incomplete, `B ⊆ *ℕ` internal). (a) If `B ∩ ℕ` is
   infinite, then `B` has an infinite element; if `ℕ ⊆ B`, then `{0, …, N} ⊆ B` for some infinite
   `N`. (b) Underspill, in both forms. (c) Internal induction (for every `U`). (d) The forms in `*ℝ`
   and infinitesimal prolongation. (e) An internal map with finite values on an internal set is
   bounded by a standard `n`. Sources: DGL Propositions 2.66–2.67, p. 19; GN Theorems 8.24–8.27,
   pp. 53–54; (e) is written in the filing.
5. **Hyperfinite sets** (filed §5; every `U`). `X = [S]` with `S(i)` finite for `U`-most `i`;
   `|X| = [i ↦ #S(i)] ∈ *ℕ`. (a) `|X|` is well defined. Hyperfinite sets are closed under internal
   subsets, images, finite unions and products. `*S` is hyperfinite iff `S` is finite. An internal
   subset of `*ℕ` is hyperfinite iff it is bounded. `|{N, …, M}| = M − N + 1`. (b) `|X| = ν` iff
   there is an internal bijection `{1, …, ν} → X`; inclusion–exclusion; products; monotonicity, with
   equality only for equal sets; internal injections. (c) `X` is finite iff `|X| ∈ ℕ`. Along a
   countably incomplete `U`, `{0, …, N}` with `N` infinite is hyperfinite and infinite.
   (d) Extrema for transferred linear orders and for internal `F : X → *ℝ`. (e) Near-maxima: an
   internal `F` bounded above on a nonempty internal `X` has a supremum `s` in `*ℝ`, and for every
   `ε > 0` some `x` has `F(x) > s − ε`. Sources: DGL Definition 2.53 and Proposition 2.55, p. 17;
   Example 2.56, Definitions 2.57–2.58 and Propositions 2.59–2.60, p. 18. GN Definition 8.15 and
   Exercise 8.16, p. 51; (e) is written in the filing.
6. **Hyperfinite sums** (filed §6; every `U`). For hyperfinite `X = [S]` and internal `F = [F_i]`,
   `Σ_X F = [i ↦ Σ_(a ∈ S(i)) F_i(a)]`, with averages and weighted sums. (a) It is well defined. It is
   the hyper-extension of the finite-sum map, the ordinary sum on finite `X`, and gives the
   hyper-extension of partial sums of a standard sequence. (b) The finite laws: linearity, constants,
   monotonicity and the triangle inequality, the bound by `|X| · max |F|`, and the weighted
   Cauchy–Schwarz inequality `(Σ wFG)² ≤ (Σ wF²)(Σ wG²)` for every internal weight `w ≥ 0`. Also the
   union–intersection identity, reindexing along internal bijections, telescoping, and
   `min ≤ E ≤ max`. (c) Exchange: the partial sums over a hyperfinite product are internal, and the
   double sum equals both iterated sums. The same holds for averages and for product weights.
   Sources: DGL Definition 2.64 and Remark 2.65, p. 19; the laws are written in the filing.
7. **Countable saturation** (filed §7; `U` countably incomplete). (a) A countable family of internal
   subsets of one `*A` with the finite intersection property has a common element. (b) For
   countably complete `U` this fails at `A = ℕ`, so (a) holds for every `A ∈ 𝒮` iff `U` is countably
   incomplete. (c) Comparisons, without use: it is a case of Keisler's theorem
   (SaturationAndQuantifierElimination §0.4) in the reduct `(A, P(A), E_A)`. It is another notion
   than MetricUltraproductsOfNormedRings §5.3. ValuationsOfOrderedFields filed §10(b) is its case for
   polynomial sign conditions. Source: route written in the filing (through
   MetricUltraproductsOfNormedRings §5.1); the notion: GN Definition 8.17, p. 52, and DGL
   Definition 2.73, p. 20.
8. **Good ultrafilters and κ⁺-saturation** (filed §8). The extension is λ-saturated if fewer than
   λ internal subsets of one `*A` with the finite intersection property meet. `U` is κ⁺-good if every
   antitone `f` from the finite subsets of κ to `U` is refined by sets `G_α ∈ U` with
   `G_(α_1) ∩ … ∩ G_(α_k) ⊆ f({α_1, …, α_k})`. (a) If `U` is countably incomplete and κ⁺-good, the
   extension is κ⁺-saturated. (b) If the extension is κ⁺-saturated, every infinite internal set has
   more than κ elements. So along a nonprincipal ultrafilter on `ℕ` the extension is not
   𝔠⁺-saturated, and the ultrafilter is not 𝔠⁺-good. Sources: the definitions of κ-saturation in
   DGL Definition 2.73, p. 20, and GN Definition 8.17, p. 52; (a), (b) and goodness are written in
   the filing. DGL Theorem 2.80, p. 22 (existence) is neither stated nor used.
9. **Comprehension and hyperfinite approximation** (filed §9; the extension λ-saturated, λ
   uncountable). (a) A map of fewer than λ points of an internal `X` into an internal `Y` extends to
   an internal map `X → Y`, provided `Y ≠ ∅` or `X = ∅`. (b) For λ = ℵ₁: sequences of internal
   elements, or of internal sets, extend to internal sequences on `*ℕ`. (c) Fewer than λ points of an
   internal `X` lie in a hyperfinite `H ⊆ X`. (d) For λ = ℵ₁: countably many infinite elements of
   `*ℕ` have an infinite lower bound. Sources: GN Theorem 8.21, p. 52 (printed without the proviso
   on `Y`, which the filing adds); Definition 8.22 and Corollary 8.23, p. 53; Theorem 8.28, p. 54;
   Exercise 8.19, p. 52. DGL Exercise 2.72, p. 20, and Proposition 2.75, p. 21.
10. **Standard part on `*ℝ`** (filed §10). Through ValuationsOfOrderedFields filed §2 and Mathlib
    `ArchimedeanClass.stdPart` with `f = d_ℝ`: (a) the standard part is the unique real infinitely
    close to a finite element, and an ordered ring map from the finite elements onto `ℝ` with kernel
    the infinitesimals. The order transfers one way only, and `st x ≤ st y` does not give `x ≤ y`
    along countably incomplete `U`. (b) `U` is countably complete iff `d_ℝ` is onto iff `*ℝ` has no
    nonzero infinitesimal and no infinite element. The finite elements of `*ℕ` are `ℕ`. (c)
    `st[x] = lim_U x(i)` for families bounded for `U`-most `i` (MetricUltraproductsOfNormedRings
    §§3.1, 3.6). (d) Along countably incomplete `U`, `x ↦ st F(x)` attains its supremum for internal
    finite-valued `F`, and the maximum of an infinitesimal-valued internal map on a hyperfinite set is
    infinitesimal. Sources: DGL Definition 2.1, p. 4, and Theorem 2.6, p. 5; GN Theorem 1.9, p. 6,
    Exercise 1.10, pp. 6–7, and Theorem 1.11, p. 7; Mathlib `StandardPart.lean`,
    `Hyperreal.stdPart_coe`. (b)–(d) are written in the filing.
11. **Standard parts of hyperfinite weighted sums** (filed §11; every `U`). `X` is nonempty and
    hyperfinite, `w ≥ 0` is internal with finite mass, `F, G` are internal and bounded by a real `C`,
    and `I(F) = Σ_X wF`. (a) Linearity, with `|I(F)| ≤ C · m(w)`. (b) Monotonicity in `st F`.
    (c) `(st I(FG))² ≤ st I(F²) · st I(G²)`. (d) Exchange of two weighted sums. (e) The same laws
    for the residue map `π_A` at every convex subring `A` of `*ℝ`, with mass and values in `A`.
    (f) Internal null sets at `A`: they are closed under internal subsets and finite unions; residue
    inequalities hold off a null set; `F ≥ 0` with `I(F) ∈ m_A` lies in `m_A` off a null set;
    equality off a null set; nullity passes from `A′ ⊇ A` to `A`. Source: written in the filing,
    with ValuationsOfOrderedFields filed §§2, 3(a), 3(b), 3(d) and 5(a).
12. **Densities** (filed §12). For nonempty hyperfinite `X` and internal `A`,
    `d_X(A) = st(|A ∩ X| / |X|)`. (a) `d_X` is a finitely additive probability on the internal
    subsets of `X`. (b) Products, and the fibre formula `d_(X×Y)(C) = st E_x δ(C_x, Y)`. (c) If `|X|` is
    infinite, every `r ∈ [0, 1]` is a density, positive density forces infinitely many points, and
    finite sets have density 0. Source: DGL Notation and Conventions, p. iv (the definition of δ);
    the statements are written in the filing.

General statements beside the filed ones (principle 3). The filed forms stay final targets as
filed, with these added:

- **G1, nonstandard extensions in general** (general form of targets 3–6 and 9–12). Let
  `e : 𝔉 → 𝔐` be any elementary embedding of the full structure of `𝒮` into a structure `𝔐` in its
  language: a nonstandard extension in the sense of GN §8.1, pp. 47–48. Call `ext σ ⊆ 𝔐_A` for
  `σ ∈ 𝔐_(P(A))` internal, and define `|X|` and `Σ_X F` as the values at `σ` of the
  hyper-extensions of the cardinality map on finite sets and of the finite-sum map. Then every clause
  of targets 3–6 and 9–12 whose route uses only transfer holds in `𝔐`. That is all of them except
  3(a), 10(b), 10(c) and the coordinatewise formulas. The hypothesis "`U` countably incomplete" is
  replaced by properness at `ℕ` (`𝔐_ℕ ≠ e(ℕ)`), and λ-saturation is kept as a hypothesis in target 9.
  The ultrapower is the case `𝔐 = 𝔉^U`: it is proper exactly when `U` is countably incomplete
  (target 2(d)), and it is then ℵ₁-saturated (target 7). This is the setting of GN §8, whose
  Theorems 8.11, 8.21 and 8.24–8.28 assume only an elementary embedding, properness and, where
  stated, saturation. It lets a consumer whose universe is an elementary extension of `𝔉` but not an
  ultrapower cite these sections instead of proving them again. Such a universe is, for instance, an
  elementary substructure of `𝔉^U` containing `d(𝔉)`, as target 1(d) produces it, which is the
  shape of HyperfiniteLengthCategories Part I's universe. The design states G1 and derives the
  ultrapower forms from it, or states the ultrapower forms with routes that use transfer only and
  records G1 as their reading. Either way each clause of G1 carries its hypothesis (properness,
  saturation) exactly.
- **G2, hyperfinite sums with values in a commutative monoid** (general form of target 6). For a
  commutative monoid `M ∈ 𝒮` (its operation a map of `𝔉`), `Σ_X F ∈ *M` is defined for internal
  `F : X → *M` as in target 6(a). The algebraic laws of 6(b)–(c) hold for every commutative monoid:
  additivity, union–intersection, reindexing and exchange. The constant law `Σ cF = c Σ F` holds for
  commutative semirings, telescoping for commutative groups, and monotonicity for ordered additive
  monoids. The triangle inequality and the weighted Cauchy–Schwarz inequality hold for linearly
  ordered commutative rings, the class of Mathlib's `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul`. In
  particular `|X| = Σ_X 1` in `*ℕ`. The route is the filed one, coordinatewise.
- **G3, residues at convex subrings of `*K`** (general form of target 11(e)–(f)). For every ordered
  field `K ∈ 𝒮`, target 11(e) and 11(f)(1), (4) hold for every convex subring `A` of `*K`.
  11(f)(2)–(3) hold when `K` is real closed. Then `*K` is real closed by transfer, and the square root
  that the filed route of (2) takes exists; for other `K` the design either finds a route without it
  or keeps (2)–(3) at real closed `K`. ValuationsOfOrderedFields filed §3 is stated for every ordered
  field, so no new supplier is needed.

## Suppliers

On main:

- **SaturationAndQuantifierElimination** §0.3 (κ-saturated elementary extensions) and §0.4
  (Keisler's theorem, naming Mathlib's Łoś theorem): comparison only, in target 7(c) and the
  Scope.
- **MeasurableCardinalsAndUltrapowers** §2.1 (the ultrapower of `ZFSet`, Łoś, well-foundedness iff
  countable completeness) and Layer 4 (iterated ultrapowers): comparison only. Target 2(d) is the
  analogue for `ℕ`.
- Mathlib, at the pin: the declarations listed under Scope.

Open, earlier in the merge order:

- **LengthSpacesAndPointedLimitsDictionary** (PR #6314, `merge-order/ORDER.txt` line 511) §1.7:
  countable incompleteness and its characterisations, through the Conventions of
  MetricUltraproductsOfNormedRings.
- **MetricUltraproductsOfNormedRings** (PR #7675, line 512). The filing cites it by the filer's
  numbering, which the PR head renumbers. The design cites the head:
  - the Conventions, for the filed "§6" and "§6(a)" (countable incompleteness, its equivalent
    forms, and nonprincipal ultrafilters on countable sets);
  - §5.1, for the filed "§6(b)" (the diagonal choice; targets 2(d), 7(a));
  - §3.1, for the filed "Notation and §1(c)" (limits along `U`; target 10(c));
  - §3.5, for the filed "§3(c)" in target 10(b) (countably complete ultrafilters);
  - §3.6, for the filed "§3(c)–(d)" in target 10(c) (the finite part modulo the infinitesimals is
    the metric ultrapower; its Check names `Hyperreal` and `stdPart`);
  - §5.3, for the filed "§7" (countable saturation for norm conditions; comparison in target 7(c)).

On the board (must precede this roadmap in the merge order):

- **ValuationsOfOrderedFields** (design #42657, not yet in the merge order): filed §2 (finite
  elements, infinitesimals, standard part, `FiniteResidueField K ≅ ℝ`) for target 10; filed
  §§3(a), 3(b), 3(d) (convex subrings, convexity of the maximal ideal, the order of the residue
  field) and §5(a) (the ring at a scale, as an example) for target 11(e)–(f); filed §10(b) (property
  (S)) for the comparison in target 7(c). Its triage names this roadmap a consumer and excludes
  internal sets and hyperfinite sums from its own scope.

Possible supplier, to be settled by the design:

- **LogicFibrations** (open PR #3576, not in the merge order) §6.1 defines many-sorted signatures,
  terms and formulas, and §6.3 interprets them in a fibration. Its Check says the powerset fibration
  gives Tarski semantics. Target 1 needs many-sorted formulas and their satisfaction in set-valued
  structures, which neither Mathlib nor Tau Ceti has. The design either imports LogicFibrations
  §§6.1, 6.3 (then it must precede this roadmap), or reduces target 1(a) to Mathlib's one-sorted
  theorem through the disjoint union of the carriers with one predicate per sort, as the filed route
  allows. It must never define a second many-sorted syntax beside LogicFibrations.

Merge order: after MetricUltraproductsOfNormedRings and ValuationsOfOrderedFields (and
LogicFibrations if imported); before HyperfiniteLengthCategories Part I, its first consumer.

## Consumers

- **HyperfiniteLengthCategories** (target #41552, Part I): takes filed §1(a), §1(d) and §1(e) as
  inputs. It compares with filed §§2(d), 2(e), 3(a), 4(a), 5(a)–(b), 7(a), 9(b) and the Notation.
- **HyperfiniteLengthCategoriesPartII** (#41553): states the counterparts, in the collection's
  universe, of filed §§3(c), 4–7, 9, 10(d) and 11.
- **HyperfiniteLengthCategoriesPartIII** (#41554): filed §§3 and 6, as comparison.
- **HyperfiniteLengthCategoriesPartV** (#41556): filed §5(e) (near-maxima), as comparison.
- **HyperfiniteLengthCategoriesPartVI** (#41557): filed §11(f) (null sets), as comparison.
- **SimultaneousNearMinimizers** (#41572): filed §7(a), as comparison.
- **VerticalFluxReductionPartII** (#42192): names filed §8 among its cited roadmaps.
- Any later roadmap that works in an ultrapower or an elementary extension of a full structure: for
  example nonstandard proofs in combinatorics of the kind DGL collects, or the general form G1 for
  universes that are not ultrapowers.

All consumers cite the filed section letters (`§k(x)`); see Risks.

## Sources

- **GN**: Isaac Goldbring, *Lecture notes on nonstandard analysis*, UCLA Summer School in Logic,
  dated 10 November 2014, from the author's page. Licence class author-page, certified in
  `sources.toml` (answered by the earlier references request). Every filed locator was checked
  against the copy, whose printed page numbers are cited: Theorem 1.9, p. 6; Exercise 1.10, pp. 6–7;
  Theorem 1.11, p. 7; Theorem 2.19, p. 16; §8.1, p. 47; §8.2, p. 48; Lemmas 8.6–8.7 and
  Definition 8.8, p. 49; Example 8.9 and Theorem 8.11, p. 50; Definitions 8.14–8.15 and Exercise 8.16,
  p. 51; Definition 8.17, Exercise 8.19 and Theorem 8.21, p. 52; Definition 8.22, Corollary 8.23 and
  Theorems 8.24–8.27, p. 53; Theorem 8.28, p. 54. §8.1 presents nonstandard extensions of
  many-sorted structures as elementary embeddings with properness assumed, which is the setting of
  G1.
- **DGL**: Mauro Di Nasso, Isaac Goldbring, Martino Lupini, *Nonstandard Methods in Ramsey Theory
  and Combinatorial Number Theory*, arXiv:1709.04076v2 (19 August 2018). Read from the operator's
  local copy of the arXiv version, licence class operator-local, certified in `sources.toml`. Pages
  are as printed in that version; the Springer book (Lecture Notes in Math. 2239, 2019) was not
  compared, so the roadmap cites the arXiv numbering. Every filed locator was checked and agrees:
  Definition 2.1, p. 4; Theorem 2.6, p. 5; Definitions 2.32, 2.34 and Proposition 2.33, p. 11;
  Definitions 2.36–2.37, p. 12; Proposition 2.41, p. 14 (properness iff countable incompleteness);
  Definition 2.44 and Theorem 2.46, p. 15; Proposition 2.47, Definition 2.48, Example 2.49,
  Proposition 2.50 and §5.1, p. 16; Definitions 2.51–2.53 and Proposition 2.55, p. 17;
  Example 2.56, Definitions 2.57–2.58 and Propositions 2.59–2.60, p. 18; Definition 2.64,
  Remark 2.65 and Propositions 2.66–2.67, p. 19; Exercise 2.72 and Definition 2.73, p. 20;
  Proposition 2.75, p. 21; Theorem 2.80, p. 22; Theorem A.12 and Corollary A.13, p. 110; Notation
  and Conventions, p. iv.
- **OAI26lib**: the formal library of the public repository openai/math, folder `lean/OAI`, at
  commit 25d68c0 (Apache-2.0; machine-written, not refereed; licence class author-page, certified).
  `NumberTheory/RankCircuits/NSA/Saturation.lean` was fetched, and the filed lines 31, 63, 92 and
  118 match. The other NSA files of the filed Source lines (Boot, Hull, Runtime, Internal,
  StrongSat, Extrema, HMeasure, REval, StdPart) are cited at the same commit by the filing. The
  design rechecks each line it keeps. These are analogues in the collection's universe, never inputs.
  The key is the same as in MetricUltraproductsOfNormedRings and ValuationsOfOrderedFields.
- Mathlib files: `ModelTheory/Ultraproducts.lean`, `ModelTheory/ElementarySubstructures.lean`,
  `Order/Filter/Germ/Basic.lean`, `Order/Filter/FilterProduct.lean`, `Analysis/Real/Hyperreal.lean`,
  `Algebra/Order/Ring/StandardPart.lean`, `Algebra/Order/BigOperators/Ring/Finset.lean`,
  `Data/Finset/Card.lean`.
- No text is missing, so there is no `needs-references.toml` request. Routes for which the filing
  names no printed source (§1(c)–(e), internal choice, §4(e), §5(e), the laws of §6, §7 for an
  arbitrary countably incomplete ultrafilter, §8, §10(b)–(d), §11, §12 beyond the definition) are
  the roadmap's own. Triage checked them (report).

## Risks

- **Section ids.** Seven consumers cite the filed letters (`§1(a)`, `§5(e)`, `§11(f)`, …). The
  worker reads only `### k.n` headings as targets, so the design numbers sections `k.n`. It records a
  convention that maps each filed `§k(x)` to its section, keeping the filed numbers `k` for the
  sections (`### 1.1` … for §1, and so on), as ValuationsOfOrderedFields does.
- **Supplier ids.** The filing cites MetricUltraproductsOfNormedRings and ValuationsOfOrderedFields
  by their filed numbering. The design cites the PR head of the first (mapping under Suppliers) and
  the design of the second once it exists. It rechecks both if PR #7675 is revised or the
  ValuationsOfOrderedFields design renumbers.
- **Merge order.** ValuationsOfOrderedFields is still a design on the board and absent from
  `merge-order/ORDER.txt`; this roadmap must come after it. If that design stalls, target 10 can cite
  Mathlib's `stdPart` lemmas directly: each clause of 10(a) except its closing example is a named
  lemma (`mk_sub_pos_iff`, `mk_sub_stdPart_pos`, `stdPart_add`, `stdPart_mul`, `stdPart_monotoneOn`,
  `stdPart_map_real`, `stdPart_eq_zero`, `stdPart_le_of_le`, `lt_of_stdPart_lt`). Target 11(e)–(f)
  cannot, since it needs convex subrings with ordered residue fields.
- **Many-sorted logic is not in the library.** Mathlib's model theory is one-sorted, and Tau Ceti
  has no many-sorted semantics. LogicFibrations (PR #3576) plans many-sorted syntax but is not in the
  merge order. The design must pick one owner (import, or the one-sorted reduction) and must not
  define a second syntax. The full structure has a symbol for every relation and map of `𝒮`, so its
  language lives one universe up from the carriers; `Suggested.lean` must state target 1(a) without
  sorry'd data. That is feasible with the one-sorted reduction, or with the concrete germ
  description (`Filter.Germ`) of targets 2–12, which needs no syntax at all.
- **Statability.** Internal sets, `ext`, internal cardinality and hyperfinite sums are definitions
  on germs (`Filter.Germ U (Set A)`, `Filter.Germ U (Finset A)`), and they must be real definitions,
  not sorry'd data. The ordered residue field of a convex subring (target 11(e)) is
  ValuationsOfOrderedFields' data, imported by name.
- **Direction of supply.** ValuationsOfOrderedFields and the HyperfiniteLengthCategories family name
  this roadmap as their consumer, respectively supplier. The design never cites
  HyperfiniteLengthCategories, SimultaneousNearMinimizers or the collection's universe in a Needs
  line. Target 7(c)'s comparison with ValuationsOfOrderedFields filed §10(b) runs one way only.
- **Vacuity of target 8(a).** The existence of countably incomplete κ⁺-good ultrafilters is
  excluded from scope (DGL Theorem 2.80 is only named). Target 8(a) is a true implication whose
  hypothesis no roadmap yet supplies. This is not a design defect, but `Suggested.lean` should not
  present 8(a) as giving saturated extensions outright.
- **Printed source deviations.** GN Theorem 8.21 is printed without the proviso "`Y ≠ ∅` or
  `X = ∅`", which the filing adds; the roadmap states the corrected form. GN Theorem 2.19 leaves its
  proof as an exercise, and DGL Theorem A.12 is stated without proof, so the Łoś route is the
  roadmap's own (Mathlib's one-sorted proof).
- No foundation far above the library: every route uses Mathlib, the named supplier sections and
  earlier sections. The heaviest new infrastructure is the many-sorted structure of target 1 and the
  ultrafilter product along a well-order of 1(e).
