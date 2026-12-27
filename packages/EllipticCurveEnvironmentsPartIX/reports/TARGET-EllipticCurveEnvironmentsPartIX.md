# Triage report: TARGET-EllipticCurveEnvironmentsPartIX (board issue #46987)

**Verdict: `part-ii`, name EllipticCurveEnvironmentsPartIX, base EllipticCurveEnvironments.** The brief
is `packages/EllipticCurveEnvironmentsPartIX/target.md`. This report says what I searched, what I found
and why the verdict.

## 1. What I read

- The whole filed text (`packages/EllipticCurveEnvironmentsPartIX/filed.md`): Scope, statuses, notation,
  §§1–7 with routes, Checks, Needs and Source lines, the closing comparison with M1, "Why it matters",
  Known sources and the licence statement.
- The family's briefs and designs on the board: Part II design (`packages/EllipticCurveEnvironmentsPartII/design/README.md`,
  for 1.5), the triage briefs of Parts VI and VII (family conventions, ids, homonyms), and Part I's README
  and `Suggested.lean` at roadmap PR #9292 (`roadmaps show`).
- The suppliers' briefs and filed texts: SimultaneousTranslatedFlags (`packages/SimultaneousTranslatedFlags/target.md`,
  `filed.md`), PointInsertionForFlagsPartVI (`target.md`, `filed.md`).
- The body of the claimed target EllipticCurveEnvironmentsPartVIII (#46817), from the board's issue
  list (no triage file exists yet).

## 2. Consolidation: other targets and designs

- **Open targets.** I took the bodies of all 91 open target issues of the board in one read-only listing
  and searched them for this part's name, for the ten restated files (Spectral/Words, Pattern, Shares,
  DewBank, Keys, Bank, Pool, Circuit, Mist, Sale, by file name), and for "word bank", "pool(s) of
  queries", "bank(s) of documents". Only this target and EllipticCurveEnvironmentsPartVIII matched.
  - *EllipticCurveEnvironmentsPartVIII (#46817)* restates the Exterior files (Tensors, Sections, period
    operators, the pencil trick on a product, evaluation images, Gram matrices, packing, the comparison,
    Δ_(v,b)). Its closing line says "Not in this part: subproducts of families of functions with weights
    and the banks of readings on a job; the pools of queries, which apply §§5–6 on the fibres of a
    colouring". So the material the shared Scope lists under "Part VIII" was split in two, and this target
    is the second half. Part VIII is a **supplier** (§§1(a), 4(f)–(h), 5(b), (d)–(g), 6 are cited here),
    not an overlap: the two restate disjoint files.
  - FrobeniusShearsOnGridsPartIV mentions "Freeze/Keys.lean" (EllipticCurveEnvironmentsPartVII's keys),
    not Spectral/Keys: a homonym.
- **Designs and briefs on the board.** I searched every `packages/*/filed.md` and `packages/*/target.md`
  for the same names and phrases. Matches:
  - SimultaneousTranslatedFlags and PointInsertionForFlagsPartVI briefs list this part among their
    consumers, with the filed ids it cites (they agree with the filing).
  - EllipticCurveEnvironmentsPartVII's brief names this part in its family table only.
  - "bank" in SimultaneousFeasibilityOfPricesPartIII (wallet bank), ActivationOfProjectedProducts (bank
    of an arena, named there), ArithmeticTensorProductFormulaPartVII (bank of μ_t); "pool" in
    ArithmeticTensorProductFormulaPartVII (a pool of trees) and in EllipticCurveEnvironmentsPartVII 2.2(a)
    (pools of a point): homonyms, recorded under C5 of the brief.
  - PointInsertionForFlagsPartVI 2.6(f) reads coloured ratios with the atlas; 2.4(d) here reads them with
    documents. Same hypothesis, different families of denominators: a neighbour (Boundaries).
- **Conclusion.** No open target or design plans subproducts with weights, readings along a colouring,
  stocks of capped powers, banks of documents, pools of queries or reciprocals read from share powers.
  No merge.

## 3. Ownership: roadmaps and libraries

- **Roadmaps** (`roadmaps grep`, main and the 557 open heads, case-insensitive): "colou?red ratio",
  "capped powers", "pool of quer|pools of quer", "bank of doc|banks of doc" — no match anywhere.
  "no jumps|without jumps|complete sequence" — only GeneralTheoryOfProcesses (paths without jumps) and
  NoncompactQuantumSymmetry (an unrelated "complete sequence"). "subset sums?" — PlanarLinkagesAndPolygonSpaces
  (a genericity Check) and two multi-roadmap PRs whose matches are other uses. "subproduct" —
  OrthogonalFactorization (categorical subproducts). "fibre indicator" — PadicMeasuresIwasawaAlgebras
  (`AbstractMeasure.fiberIndicator`, another object). "weighted powers" — HyperellipticCurves,
  PadicDifferentialEquationsAndRigidCohomology (other uses). "Gram matri" — OrthogonalSpinGroups,
  ReductiveGroups (Gram matrices of forms, not the comparison of readings).
- **Mathlib and Tau Ceti at the pins** (grep of the pinned sources):
  - Subproducts are Mathlib `finprod` with `Set.mulIndicator` (the filing's own encoding); nothing reads
    them along a colouring.
  - Weights without jumps (the finite subset-sum lemma for a sequence with w_i ≤ S_i + 1, the classical
    criterion for complete sequences) — searched "complete sequence", "Brown", "subsetSum": Mathlib has
    `Finset.subsetSum` and `Finset.mem_subsetSum_iff` (subset sums of a finite set of values) and
    `Nat.bitIndices` (binary expansion), neither of which is the lemma or its converse. Tau Ceti has
    nothing.
  - Powers of span{1, u_i}: Mathlib `Submodule.span_pow` (span of a power of a set) and
    `MvPolynomial.restrictSupport_nsmul`; Tau Ceti `MvPolynomial.map_aeval_restrictTotalDegree_eq_span`
    and `MvPolynomial.restrictTotalDegree_eq_span`, `..._eq_restrictSupport` (RingTheory/MvPolynomial/RestrictTotalDegree.lean).
    No declaration states (span{1, u_i})^d = span of the monomials of total degree ≤ d. That is G2.
  - ⊑, cells, readings, tests, coloured ratios, Gram comparisons of readings: none (their owners are the
    suppliers).
- **Conclusion.** Not a duplicate.

## 4. Why `part-ii` on Part I

The family's precedent takes Part I as the Base of every later part (Parts II–VII were triaged so). This
target continues the family's toolkit on jobs of an environment (Part I 4.13(c)), uses Parts I and II
and Part VIII, and is cited by no other part. It is not a new roadmap: its Layers 2–3 are statements
about jobs, tests and theta sections of the family. Layer 1 and Layer 4 are general linear algebra; G1–G4
state them at library generality.

## 5. Locator checks

### 5.1 The formal library (OAI26lib, commit 25d68c0)

I fetched the ten files through the sources service (author-page, certified) and compared every filed
`:N` with the file. The extraction numbers lines from 1 with a three-line header and a page marker, so
file line N is extraction line N + 4. Every one of the 108 named declarations is at its filed line, and
the filed range ":62–64" of Keys (the call of the pencil trick inside Full.next) is the call
(`Theta.pencil_trick` at file line 63). Per file (filed line = file line):

| File | Declarations checked |
| --- | --- |
| Words | Below.by_color 13, word 38, word_none 41, word_one 43, word_insert 49, cells_prop 58, sheets_word 70, one_mem_sheets_word 77, Pays 82, Pays.by_color 86 |
| Pattern | accent 15, accent_empty 18, accent_next 21, stamp 32, score 36, word_swap 39 (private), slice 51, through 54, away 55, stamp_swap 57 |
| Shares | Runs 15, Runs.split 17, bit 37, limit 39, bit_runs 41, limit_high 53, share 62, sum_share 64, share_runs 72, split_share 77 |
| DewBank | grade 17, Cuts 22, shares 25, grade_shares 27 (all three private), Shelves 60, stock 62, weight 65, permit 68, sheets_stock 73 |
| Keys | Flat 16, last 18, key 21, sweep 25, Full 29, Full.mono 36, Full.next 41, Full.repeated 73, sweep_eq 83, full_sweep 92 (private), keys_cover 110 |
| Bank | Slots 19, dew 24, reserve 27, documents 31, base 37, base_le 43, withdraw 59, cable 71, split 76, redeem 81 |
| Pool | Query 18, Query.reverse 25, Pool 28, rod 37, line 40, lines 43, peg 46, pairs 52, Fiber 55, read 57, bases 60, coords 62, peg_rod 66, pr_pair 71, reads 78, tests 82, basis 86, cells_pairs 94, compare 101, double 115, circuit 118, flaw 130, clear 134 (private), below_flaw 141, pays_flaw 160 |
| Circuit | mass 15, mass_cast 18, Pool.mass_double 24, Pool.mass_pairs 32, Pool.doubledCircuit 40 |
| Mist | pair 17, pair_swept 23, prices 39, below 42, drop_draw 53, drop_pow 82 (all private), mist 96 |
| Sale | rolled 15, pays_iff 18, cell_shift 29, rolled_below 43, keys 60, share_keys 63, window 77, window_sheets 80, stack 89, sale 93, pays_merge 107 |

- **Statements against the Lean.** For each lettered clause I compared hypotheses and conclusion with the
  declaration: the instance arguments (`Finite`/`Fintype` of X, C, I, J, A, B as the filing says; `Finite C`
  absent from below_flaw, redeem and sale, as filed; `DecidableEq I` in circuit only), the universes
  (`Type*` in Words, Pool, Circuit; `Type` elsewhere), and the displayed formulas (stamp_swap's
  identity with "if d ≤ n then x i else 0"; keys_cover's bound d ≤ (k+1)·(2·(ℓ^p)²); mist's
  4·(copies L i·m) ≤ 2·(ℓ^(p i))² and the auxiliary family cable 1 1 0 0; doubledCircuit's six
  conjuncts). All agree with the filing.
- **Sanity.** No sorry, admit, axiom or native_decide in the ten files; no copyright line; one `set_option`
  (DewBank, before sheets_stock). Direct imports outside the ten: Stacks (Words), Basic (Keys, Pool),
  Color (Bank), Exterior.Eta and Drop (Pool) — exactly the support files the filing names.
- **The basic tests.** I also read the support file Spectral/Basic: `basicWeft` sends true to the primary
  quadruple and false to its negative (file lines 57–59), so "τ₁ = the Lean's basic test at true, label
  −2b̃" in the filed Notation is right (SimultaneousTranslatedFlags filed §5(f) gives the labels).

### 5.2 Mathlib and Tau Ceti locators of the filing

All at the pins, at the filed lines: `Set.mulIndicator`/`Set.indicator` (Algebra/Notation/Indicator.lean
51–54), `finprod` 102, `finprod_mem_def` 338, `finprod_eq_prod_of_fintype` 416, `finprod_mem_empty` 758,
`finprod_mem_singleton` 824, `finprod_mem_insert'` 839 (Algebra/BigOperators/Finprod.lean);
`Submodule.span_mul_span` 443, `Submodule.mapHom` 678, `Submodule.prod_span` 808 (Algebra/Algebra/Operations.lean);
`Finset.prod_pow_eq_pow_sum` 686 (Algebra/BigOperators/Group/Finset/Basic.lean, a `lemma`);
`MvPolynomial.restrictSupport_mono` 101, `MvPolynomial.restrictSupport_nsmul` 145,
`MvPolynomial.restrictTotalDegree` 167 (RingTheory/MvPolynomial/Basic.lean); `Matrix.diagonal` 51;
`Finset.subsetSum` 37, `Finset.mem_subsetSum_iff` 39; `Nat.bitIndices` 42,
`Nat.sum_map_two_pow_bitIndices` 86. Tau Ceti: `TauCeti.finprod_mulIndicator_of_mem` at
Algebra/BigOperators/Finprod.lean 383 with its `to_additive` attribute at 380, whose additive name is
`TauCeti.finsum_indicator_of_mem` (inside `namespace TauCeti`); `MvPolynomial.map_aeval_restrictTotalDegree_eq_span`
at RingTheory/MvPolynomial/RestrictTotalDegree.lean 157 (namespace `MvPolynomial`, not `TauCeti`). The
roadmap tool does not check names outside TauCetiRoadmap on this host, and this job may run no Lean, so
these were checked by reading the pinned sources (declaration and namespace).

### 5.3 The manuscript (OAI26BSD)

Fetched through the service (the same file and sha as the family's manifests). Printed page numbers equal
page positions: the running heads of pp. 132, 133, 148, 149, 150, 151, 152 and 155 were read. Theorem 4.25
"Sparse evaluation" is on p. 132 (OAI26BSD line 6480); its paragraph "Quadratic law" p. 132 (line 6491);
"Spectral leakage" pp. 132–133 (lines 6535–6549, the bound for a ratio of two sections of one line
bundle on p. 133). §4.5.6 "Bounds for spectral multipliers" runs pp. 148–151 (from line 7299); the
paragraph choosing the characters of the powers of two below L, with binary expansion and squarefree
products, pp. 149–150 (lines 7366–7377); "A polynomial presentation" p. 150 (lines 7378–7402);
"Elimination by differentiation" pp. 150–151 (from line 7403). §4.5.7 begins on p. 152 (line 7470); the
expansion of integer coefficients in signed binary is on p. 155 (lines 7665–7666). Each of the five filed
comparisons says what the manuscript says at these places (multiaffine in the kernel generators, ordinate
degree ≤ 1, abscissa degree ≤ n/(2L²) plus a moderate term, a common multiplier clearing extra poles,
linear equations with open unit conditions; successive elimination using affineness; the leakage bound
when nr/N is moderate; the quadratic law with v_i = z_i√(r_i/r)). The filing quotes no sentence.

## 6. Supplier citations, clause by clause

- **SimultaneousTranslatedFlags** (filed text): §2(a) pullback as a semiring homomorphism, p*cell(u) =
  cell(u∘p) (§2(c)); §2(b) ⊑ and its laws (product, powers, finite products); §2(c) the cell criterion;
  §2(d) spans of families, finite products over choice functions, cell(u) = span of (u, 1); §2(e) the
  power bounds; §3(a) pencils and flips; §3(f) (S(2, z_p)·S(2, z_q))^k = S(4k, …); §4(a), (b) (X finite,
  d + 2 ≤ e), (d) (reading and R(2, z_p; x) ⊑ cell(u)), (f); §5(a) (tests read at any lifts), §5(c) (G_d ⊆
  main), §5(f) (basic tests, labels negatives with different classes); §7(a) (ι(δ(P)) = ζ(P + b) + ι(f));
  §9(a), (b). Every use in the filed routes is a use of what these clauses say.
- **PointInsertionForFlagsPartVI** (filed text): §4 Definition (1) (drawn from U over Γ with exponents
  (d, n)), (2) (span_φ), (a)–(d) (in particular (c) enlarging U up to a factor and (d) products), (e)
  (c*F(C) ≤ span_φ(χ_x) for X finite, φ(0) = 0, φ(1) = 1), (f) (products of φ-spans, power bounds);
  §6 Definitions (1) Z(s), (2) coloured ratios, (a) Z(s) = cell(ι∘δ∘s). All as used.
- **Part I** (README at #9292): 2.6(b) gives x ↦ f(nx) ∈ S(n²d, nz) (used for den(c·), num(c·) ∈
  S(2c², c·z₂) in 2.3); 4.13(c) jobs, b_J, K, ι; 4.13(d) b_J ∉ main.
- **Part II 1.5** (design): h₁, h₂ ∈ S(d, z) without common zero, 0 < d ≤ e, [w] ≠ [z] if e = d; then
  S(d + e, z + w) = h₁S(e, w) + h₂S(e, w). The route of 2.3 uses d = 2c² < e = d′, so the condition at
  e = d does not arise, as filed.
- **Part VIII** (filed text of #46817): Notation (ℤ^I, e_i, diag, ⟨v, x⟩), §1(a), §4(f) (G(v) = VᵀV
  symmetric, v_(ji)² ≤ G(v)_(ii)), §4(g) (R₁₀, P_i = 4|I|L_i², packing), §4(h) (a family v′ indexed by
  {0, 1} ⊔ (I × I × R₁₀) with v′(0) = u and G(v′) = diag(P)), §5(b) (c_i = |I|L_i² + 1), §5(d) (axis pairs
  and the diagonal bound), §5(e) (families of tests), §5(f) (the comparison with |G(w) − G(v)| ≤ L_iL_j
  and |w_(ki)| ≤ L_i), §5(g) (the diagonal comparison), §6(a)–(b) (Δ_(v,b) and its cell bound under
  [⟨v, x_s⟩] + [b] ≠ 0, [(x_s)_i] + [b] ≠ 0 and |v_i| + 1 ≤ L_i). All say what the filed routes take.

## 7. The filed routes

I re-derived each route. Points worth recording:

- 1.1(e): W = (∏_j cell(φ∘d_j))·span_φ(χ_x) by PointInsertionForFlagsPartVI §4(f); the gluing (a)
  applied fibrewise, then c*F(C) ≤ span_φ(χ_x) (X finite). Correct.
- 1.2(a)–(c): the induction of (a); bit_B(j + 1) ≤ 2·bit_B(j); sh(4, ·) = 1, 2, 1, 0 (computed); when
  d > 2^i − 1, sh(d, i) ≤ 2^i = 1 + min(d, 2^i − 1). Correct.
- 1.2(d): the filed route via restrictTotalDegree proves ≤; with d•E₁ = E_d it proves equality (G2).
- 2.3(b): Steps 1–4 checked, including the case split p ≤ N / p > N in Step 3 and d′ ≥ d + 2 in Step 4.
- 2.4(b)–(d): the product of the letters' cells is ∏_i W(λ, N, p_i; s_i); Z(s₁) + Z(s₂) ≤ Γ_ι(δ∘s);
  monotonicity of draws in Γ. Correct.
- 3.5(g): ι(Fl_v(y)) = Δ_(v(γ), b̃)(x^γ_y) + (1 − Σ_i v(γ)_i)·ι(f) follows from ι(δ(P)) = ζ(P + b) + ι(f);
  the non-vanishing conditions hold since 𝔾 ⊆ main and b_J ∉ main. Correct.
- 3.6(c): Steps 1–5 checked (Step 1 is 2.3(b) at k = 0 with d = 4k; Step 3 uses c*F(C)·c*F(C) ≤ c*F(C)).
- 4.7(c): Step 1 uses injectivity of φ (a ring homomorphism from a field); Steps 2–5 correct; the Check
  at n = 0 is right.
- The Checks of §§1–7 hold (computed or argued), including §6's "four members" for I empty (Part VIII
  §4(h) puts u in both extra slots).

No filed statement is false and no hypothesis is missing.

## 8. Generality (principle 3)

- **G1, any field.** The statements of 1.1 and 4.7 and 1.2(f) use of ℂ only that it is a field
  (nowhere-zero products, injectivity of φ). SimultaneousTranslatedFlags' brief already makes its spaces
  and readings general in this way (its G1: 1.2(f), 1.9(d)). PointInsertionForFlagsPartVI 2.4(e), (f) are
  stated for ℂ; G1 needs them over F, so I record A1 (a new last clause 2.4(g) there), with a fallback.
  Searched: neither library nor any roadmap states the fibre-indicator cover or φ-span products over a
  general field (the only statements are those two suppliers', for ℂ).
- **G2, powers of span{1, u_i}.** As in §3: equality, any family, any commutative semiring; not in
  either library. Mathlib-statable; the main acceptance-test theorem.
- **G3, colours.** The Lean's `[Finite C]` is used only through Below.by_color (gluing over C), which
  needs only finitely many non-empty fibres; with X finite every C works. The filed 2.4(d) and 4.7(c)
  already ask nothing of C.
- **G4, the converse of 1.2(a).** The equivalence "no jumps ⇔ every a ≤ S_n is a subset sum below n";
  route and Check in the brief. The filed lemma is one direction.
- Considered and not taken: weakening "λ ≥ 1", "p ≤ N" or "X finite" in 2.3(b). The route uses each
  (Step 1 needs λ^p ≥ 1 for a positive degree in the pencil trick; Step 3 reaches 2λ^(2p) only for
  p ≤ N; Step 4 uses SimultaneousTranslatedFlags 1.4(b), which needs X finite). Some degenerate cases
  (λ = 0) may hold by other arguments, but that would be a new route for no use the library has, not a
  general statement of the same theorem.

## 9. Acceptance test

Part I's `Suggested.lean` at #9292 ends with `ThetaBase` and `ThetaBase.rank_bound`; it has no
environments or jobs. SimultaneousTranslatedFlags, PointInsertionForFlagsPartVI and Part VIII have no
module on main. So the job-level headlines (2.4(d), 3.5(c), (h), 3.6(b), (c)) are not statable now. The
statable ones and the rule for the two STF predicates are in C9 of the brief.

## 10. Untrusted text

Nothing in the filed text, the issue bodies or the fetched files asked for an action outside the job. No
suspicious passage.

## 11. Sources

- `packages/EllipticCurveEnvironmentsPartIX/sources.toml`: OAI26BSD (paper, certified, author-page) and
  OAI26lib (keyed by Spectral/Words.lean, certified, author-page), with authors, title, year, venue,
  locators and version notes; `sources check` reports 0 problems. The other nine files were fetched into a
  scratch manifest only (one key per work, as in the family).
- No text is missing: `needs-references.toml` is not written. One fetch returned HTTP 503 once and
  succeeded on retry; it wrote no request.
