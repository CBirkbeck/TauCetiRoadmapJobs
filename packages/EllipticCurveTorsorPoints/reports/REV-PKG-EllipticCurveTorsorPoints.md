<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47660#issuecomment-8116296149 -->
Review (claude) of 2cfe5a6

Verdict: accepted

**Source independence:** 28 passages compared with 2 sources (the statements of the 15 sampled sections against the declarations of OAI26lib, 5 module and declaration docstrings of OAI26lib, the 8 comparisons of "Relation to the manuscript" against OAI26TSF), none shared; largest share OAI26lib, 17 of 25 locators (17 locator lines against the 8 comparisons with OAI26TSF); contents compared with OAI26lib's list of files: 17 sections against 29 files, five sections merging two to five files (2.5, 3.6, 3.7, 3.12, 4.16), the section division being the filed text's and the order inside each layer forced by the needs lines (2.2 → 2.3 → 2.4 → 2.5; 3.6 → 3.7 → 3.8 and 3.9 → 3.10 → 3.11 → 3.12; 4.14 → 4.15 → 4.16 → 4.17): independent.

**Research link:** The README's Summary and OAI26TSF (Theorem 1.1, §1.2, Definition 2.2, Proposition 2.4) place these heights, twists and bounded periods under OpenAI's 2026 manuscript on finiteness of Tate–Shafarevich groups; OAI26lib proves the elliptic case over ℚ through them, and TateShafarevichFiniteness states the finiteness from named inputs. Rests on both.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, folder lean/OAI, commit 25d68c0, unrefereed), which carries every headline and central notion; I read 29 of its files. Field: number theory. No cited author matches the package's author. Tau Ceti's Tate–Shafarevich group and canonical height are at the pin.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unsupported statement, `Suggested.lean` elaborates with `sorry` as its only warning, and every filed section is carried. The 15 sampled sections agree with the declarations of the collection's Lean files at their locators, and every supplier section cited on a needs line exists and states what is used (for one supplier only its filed text could be read). There are five small corrections, all about how suppliers are cited or ordered, and three format notes; none blocks.

Source independence: 28 passages compared with 2 sources (the statements of the 15 sampled sections against the declarations of OAI26lib, 5 module and declaration docstrings of OAI26lib, the 8 comparisons of "Relation to the manuscript" against OAI26TSF), none shared; largest share OAI26lib, 17 of 25 locators (17 locator lines against the 8 comparisons with OAI26TSF); contents compared with OAI26lib's list of files: 17 sections against 29 files, five sections merging two to five files (2.5, 3.6, 3.7, 3.12, 4.16), the section division being the filed text's and the order inside each layer forced by the needs lines (2.2 → 2.3 → 2.4 → 2.5; 3.6 → 3.7 → 3.8 and 3.9 → 3.10 → 3.11 → 3.12; 4.14 → 4.15 → 4.16 → 4.17): independent.

Research link: The README's Summary and OAI26TSF (Theorem 1.1, §1.2, Definition 2.2, Proposition 2.4) place these heights, twists and bounded periods under OpenAI's 2026 manuscript on finiteness of Tate–Shafarevich groups; OAI26lib proves the elliptic case over ℚ through them, and TateShafarevichFiniteness states the finiteness from named inputs. Rests on both.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published and personal mathematics and of importance for OAI26lib (openai/math, folder lean/OAI, commit 25d68c0, unrefereed), which carries every headline and central notion; I read 29 of its files. Field: number theory. No cited author matches the package's author. Tau Ceti's Tate–Shafarevich group and canonical height are at the pin.

## C01 — The needs lines cite four suppliers without a section sign, so a section that one of them later renumbers is dropped silently instead of being reported

On every `*Needs:*` line and in every Dependencies paragraph, LocalDifferentsThroughEmbeddings, its Part II and EllipticCurveEnvironmentsPartII and PartIII are written as a name followed by a bare id ("LocalDifferentsThroughEmbeddings 1.1; LocalDifferentsThroughEmbeddings 1.2", first at line 99 of the README, 55 times on the needs lines and again in the Dependencies paragraphs), while EllipticCurveEnvironments, which has an open roadmap pull request, is written with its sign. The content repository's tools read a bare id only where the cited roadmap defines it. So no edge is lost today (each id is preceded by its roadmap's name, and I confirmed each cited section in the supplier's text, table below), but an id that a supplier renumbers before it reaches main will vanish from the dependency graph with no message, where a signed citation would be reported as unresolved. Of the 55, 28 are also ids of this roadmap (1.1, 2.3, 2.4, 3.8, 3.10, 3.11, 3.13, 4.14, 4.17), which makes the lines hard to read.

The smallest change is to restore the house form when the four suppliers are in the tree: "LocalDifferentsThroughEmbeddings §§1.1 and 1.2", "EllipticCurveEnvironmentsPartIII §§3.10, 3.11, 3.13 and 4.17", and so on, one roadmap name and one sign per list. The prose citations in the routes already have their signs.

## C02 — The needs line of 2.4 cites a whole layer of HeightsRationalPointsAndObstructions where one section is used

The statement of 2.4(c), the scope paragraph and the supplier contracts all cite HeightsRationalPointsAndObstructions §0.36, the unit this package adds; the needs line of 2.4 (line 157) and the Dependencies paragraph of Layer 2 (line 198) cite "HeightsRationalPointsAndObstructions Layer 0 (its section on Cauchy–Schwarz for nonnegative quadratic functions)". Read mechanically, 2.4 then waits for every section of that layer. Once the unit is in the supplier, write "HeightsRationalPointsAndObstructions §0.36" in both places.

## C03 — Two texts add a section 0.36 to HeightsRationalPointsAndObstructions

The accepted design of EllipticCurveEnvironmentsPartII plans its own HeightsRationalPointsAndObstructions §0.36 (a quadratic limit under an approximate upper parallelogram inequality; `packages/EllipticCurveEnvironmentsPartII/design/README.md`, the Remark of its 2.8), and this package's addition carries the same id. The supplier on main ends its Layer 0 at §0.35, so only one of them can take 0.36: the second to merge renumbers its addition and its citations. EllipticCurveEnvironmentsPartII is earlier in the merge order, so the renumbering is likely to fall on this roadmap (2.4(c), the scope paragraph, the contract entry, and the needs line of C02).

## C04 — EllipticCurveEnvironmentsPartIII, cited in 3.10, 3.11 and 4.15, is not in the merge order yet

Six clauses rest on it: §1.1(e) in 3.10(b), §2.9(d) in 3.11(a), and §§3.10, 3.11, 3.13(b)–(c) and 4.17(a) in the frame of 4.15(b). That roadmap is on the board with its design still under review; it is neither on main, nor an open roadmap pull request, nor a line of the merge order, and its design text is not in the checkout I had. I could check the six clauses only against its filed text, where each is stated as this README uses it (the six rows of the table below). The citations are the filed ones and I found nothing wrong with them; what remains is order. Before this roadmap is ported, EllipticCurveEnvironmentsPartIII has to stand before it in the merge order, and the six ids have to be resolved again against its accepted text.

## C05 — The Summary says "for j through a real closure", but the field is the algebraic closure of ℝ, and the restriction on j is not needed

In the first headline of the Summary (line 9) the embedding j₀ of 4.16(d) is described as "j through a real closure". ℝ̄ in 4.16 is Mathlib's algebraic closure of ℝ, which is not a real closure of anything; a reader who takes the phrase literally looks for a real closed subfield that the layers never use. The sentence is still true, because the map does not depend on j at all: for j′ = j∘τ with τ ∈ Gal(ℚ̄/ℚ) one has ι_(j′) = ι_j∘τ and ρ_(j′)(g) = τ⁻¹ρ_j(g)τ, and the cocycle law gives τ·a(τ⁻¹στ) = a(σ) + σ·a(τ) − a(τ), so the two lifted cocycles differ by the boundary of ι_j(a(τ)) and λ_(j′) = λ_j. Write "for the embedding j₀ that factors through the chosen embedding of ℚ̄ into the algebraic closure of ℝ"; or, if the author prefers, state the independence of j as a clause of 4.16 and drop the restriction.

## N01 — The first Lean headline states a bare bijection

`nonempty_equiv_sha_twistClasses` says that two sets have the same cardinality, while 4.16(f) proves that the classes of twists form a subgroup onto which λ_(j₀) is an injective homomorphism. A form with an additive equivalence onto that subgroup would test more; 4.16(i) and the Lean file agree as they stand, so this is an offer.

## N02 — "(added)" in ten clause titles

The titles of 3.8(d), 3.10(e), 3.12(d), 4.15(c)–(d), 4.16(f)–(i) and 4.17(e) carry "(added)". The Conventions explain the lettering, so the word could go, or read "not in the family's numbering".

## N03 — "the filing" in the manifest

The `version_note` of both entries of `sources.toml` speaks of "the filing"; a reader of the manifest does not know what was filed. "The roadmap's locators" says the same.

## Verified sound

**Elaboration.** `lake env lean` on `packages/EllipticCurveTorsorPoints/Suggested.lean`, from the content checkout: exit 0, three warnings `declaration uses sorry` (lines 141, 147, 156), nothing else. No `set_option`, no sorried data, no `lemma`, two proved examples. The 11 elaborated signatures were compared with 4.15(d), 4.16(i) and 4.17(e): `coc (h.trans g) = coc g + autAct W g (coc h)` is c(gh) = c(g) + g·c(h); `ctr p (g.trans e)` is ctr(e∘g); every theorem carries `(W : WeierstrassCurve ℚ) [W.IsElliptic]` in its own signature; no section variable is used.

**Padding probe.** Each of the three sorried theorems was tried with `simp`, `rfl`, `infer_instance`, `exact Set.toFinite _`, `exact ⟨Equiv.refl _⟩` and `aesop` on a copy: 18 attempts, 18 errors. None is padding.

**Headline theorems.** From the Summary and the filed text: Ш inside classes of twists (4.16(d)–(e)), bounded periods (4.17(c)), reduction to unbounded periods (4.17(d)). Each is stated on a metrized theta model, whose carriers (the theta model, its torus with the action of the automorphisms of ℂ, Class(E)) are EllipticCurveEnvironments' and are in neither pinned library; the module docstring names both obstacles. Their transports to Mathlib's points, 4.16(i) and 4.17(e), are stated. Nothing statable is absent.

**Library declarations opened at the pins** (file, and the line where I read it): Mathlib `NumberField.finite_of_discr_bdd` (NumberTheory/NumberField/Discriminant/Basic.lean, 497), `Subgroup.exists_index_le_card_of_leftCoset_cover` (GroupTheory/CosetCover.lean, 358), `MulAction.index_stabilizer` (GroupTheory/Index.lean, 950), `Finset.sum_mul_sq_le_sq_mul_sq`, `WeierstrassCurve.Affine.Point.naiveHeight_eq_logHeight₁` (NumberTheory/Height/EllipticCurve.lean, 43), `NumberField.absLogHeight₁`, `NumberField.instAdmissibleAbsValues`, `RingHom.toRatAlgHom`, `WeierstrassCurve.Affine.Point.map`, `Rat.denseRange_cast`, `discrim_le_zero` (Algebra/QuadraticDiscriminant.lean, 125: nonnegativity for every x of a linearly ordered field), `LinearMap.BilinForm.apply_sq_le_of_symm` (LinearAlgebra/SesquilinearForm/Basic.lean, 810: a form with values in the ring of scalars, as the unit says), `Real.tendsto_log_atTop`, `Filter.tendsto_pow_atTop`, `IntermediateField.fixingSubgroup`. Tau Ceti `WeierstrassCurve.sha` and `mem_sha_iff` (AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean, 65 and 76: a subgroup of H¹ of `TauCeti.AbsoluteGaloisGroup K`, local triviality at every place of `Place.Completion`, for any family of embeddings of separable closures; no ellipticity asked), `WeierstrassCurve.finite_torsionBy_sha` (93, m ≠ 0), `WeierstrassCurve.pointRes`, `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff` (CanonicalHeight/Limit.lean, 87: a ℤ-quadratic map at bounded distance from the naive height is the canonical one), the four canonical-height laws, `NumberField.absLogHeight₁_eq_div` and `_ratCast`, `TauCeti.QuadraticMap.ofParallelogram` and `map_nsmul_of_parallelogram` (the latter asks f(0) = 0, as the contract says), the three inertia theorems, `WeierstrassCurve.divisionField`, `isGalois_divisionField`, `TauCeti.groupCohomology.index_nsmul_eq_zero_of_map_eq_zero`, `WeierstrassCurve.quadraticTwist`. All exist under the names the README gives.

**Sources, the seeded sample.** For 1.1, 2.2–2.5, 3.6–3.12, 4.15, 4.16 and 4.17 I read the files of OAI26lib named at each locator (29 files at commit 25d68c0; only ShaFiniteness/Twist/Defs.lean was already in the cache, the others were fetched from the same repository). Every declaration name in the 17 locator lines is declared in the file named (292 names, none missing). Hypotheses compared: the bound `Real.exp 1e100 ≤ t`, the constants 200, 2000, 2·10⁷, 2·10⁸ and the exponents 100·B, 10000, 6000100 of 1.1; `exists_depth` with n > 0 and value (p⁻¹)ⁿ; `Hard.disjoint` with #A·#B·[K : ℚ] < r; `finrank_gridField_dvd` and the bound m⁴; goodness and p ∤ m in the six statements of 3.10; `rdLog_bound`, `rdLog_gridField` (5 log m), `finrank_splitting` (m⁶), `rdLog_splitting` (7 log m), `zero_cost` (P²¹⁰, for S with every prime outside it good); `Input`, `Fine`, `Often` and `Approx` field by field; `exists_frame` for elliptic W; `finite_period` and `reduceToUnbounded` (eventually in m, as "there is N"). The class of laws of local differents is an instance argument exactly where the README says (the file of 3.10, `localDiff_gridField_pow`, `rdLog_gridField`, `unram_splitting`, `rdLog_splitting`, `zero_cost`, the last two statements of 4.17) and absent from `diffLog_gridField_pow` and `rdLog_bound`, as 3.11 says. The manuscript's locators: Definition 1.2 and (1.1) are on printed page 2, Definition 2.2 on page 17, Proposition 2.4 on page 18 (OAI26TSF lines 93, 99, 830, 858), and the eight differences listed after Layer 4 agree with those passages (1 ≤ D ≤ P^B, the bound P/D² with probability 1 − P^(−200), the period above C·D^(2g)·l^g, f = P^(−2/5), log[L_z : ℚ] ≪ P^103).

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) sizes | t = 1 | D = 2^(2·10¹⁰); log #Γ = 2·100B·log 2 = 4·10¹⁰·log 2 = 200B·h; P^B = X^(100B) = D; log D = B·log P | holds | none |
| 1.1(c) tag | b = 0 | Σ x_i q_i + z = horiz + z; difference b·Σ e_i q_i | holds | none |
| 2.2 Checks | y² = x³ + 1 | roots of x³ + 1: −1, (1 ± √−3)/2; 2·(2, 3): slope 12/6 = 2, x = 4 − 4 = 0, y = 2·2 − 3 = 1, so (0, 1), of order 3 | (2, 3) has order 6 | none |
| 2.3(a) | P = 0 | Z = 1·max(1, 0) = 1 ∈ [1/s_w, s_w], as s_w ≥ 1 | holds | none |
| 2.3(b) independence of lifts | u ↦ u + l; v ↦ v + l | μ(l, u+v)μ(l, u−v)/μ(l, u)² = φ(l, v)φ(l, −v) = 1; μ(l, u+v)μ(−l, u−v)/μ(l, v)² = (ε(−l)/ε(l))·φ(l, 2v)/φ(l, v)² = 1 | holds in both variables | none |
| 2.3(b) Check | l = (1, 0), v = (0, 1/2) | φ(l, v) = exp(πi/2) = i in the supplier's Conventions | three-factor quotient depends on lifts | none |
| 2.3(d) rigidity | constant 1; q = −x² on ℤ | 2 ≠ 4 at x = y = 0; −x² ≤ 0 everywhere | law needed; conclusion q ≤ 0, not q = 0 | none |
| 2.3(e) bound | two worlds | green′²/green² ∈ [1/(s s′), s s′], so 2 abs f ≤ log s + log s′ | f quadratic and bounded, so 0 | none |
| 2.4(b) torsion, sums | nT = 0; empty family | n²h(P + T) = h(nP) = n²h(P); h(0) = 0 ≤ 0 | holds | none |
| 2.4 normalisation | y² = x³ + 1, K ⊇ ℚ | Z ∈ [1/s, s] gives −log green = ½log⁺ abs x ± ½log s; naive height over K is [K : ℚ]·ht(x); so q = 2[K : ℚ]·height is within [K : ℚ]·asum(log s) of it | 4.15(c) and the Conventions agree (half the height for 2(O)) | none |
| 2.5(a) | bad p; good p | abs N ≤ p^(−n) ≤ 2^(−n) < 1/s_e; abs N ≤ 1 = 1/s_e | holds | none |
| 2.5(b) | p = 2, n = 1; p = 5 | abs t = 2: product ≥ abs t⁶/4 = 16 against ≤ abs t² = 4; ρ = 25^(−1/2) = 1/5 | the case g·P = −P is excluded also at p = 2 | none |
| 3.6 conventions | ∂Q; g conjugation, h(∛2) = ζ₃∛2 | ghQ − Q = (gQ − Q) + g(hQ − Q); gh(∛2) = ζ₃²∛2, hg(∛2) = ζ₃∛2 | left-action law; the other one fails | none |
| 3.6(b) centres | e, e′ with one absolute value | g = e′⁻¹e fixes padQ e, e′g = e: ctr(e′) = g∗ctr(e′g) = g∗ctr(e) = ctr(e) | holds | none |
| 3.7 Checks | trivial twist, x(P) = (1 + √−3)/2; shift by Q | degree 2 = 2·1; g∗Q = gQ + Q − gQ = Q | holds | none |
| 3.8(d) | ℤ/2 on {1, 2}, A = {1}, B = {2} and {1, 2} | 2 > 1: h = 1 works; 2 = 1·2: every h·1 ∈ B | strict inequality needed | none |
| 3.9(b) | m = 1, 2; y² = x³ + x + 1 | 1 divides 1; ℚ(√−3), 2 divides 6; discriminant −4 − 27 = −31, no root at ±1, degree 6 > 2² | holds; m⁴ not m² | none |
| 3.10(e) | y² = x³ + x at 3; y² = x³ + 1 at 3 | 4a³ + 27b² = 4, Δ = −64, 3 ∤ Δ; 27, 3 divides Δ | the supplier's 2.7(b)–(c) ask no goodness, and abs Δ = 1 iff p ∤ Δ | none |
| 3.11(b), (c) | ℚ(i), S = {2}, m = 1 | R = (log 4)/2 = log 2 ≤ log 2 + log 2 + 0; −log ‖n‖_p = v_p(n)·log p ≤ log n | holds | none |
| 3.12(b), (d) | trivial twist; M = 1 | orbit of 0 inside G_m: m²·m⁴ = m⁶; 6 log m + log m = 7 log m; 100·7² + 8 = 4908 ≤ P⁴; adelicCost ℚ = 100 | holds | none |
| 4.14(b) | orbit O of size n, s = ΣO | s = g·s + n·c(g), so n·c = ∂(−s) | period divides n; period ≥ 1 from the orbit of 0 | none |
| 4.14(c), (d) | shift by P; m·c = ∂Q, Q = mP′ | first law: g(ctr(e∘g) + P) + c(g) − (gP − P) = ctr(e) + P; m(c − ∂P′) = 0 | holds | none |
| 4.15(c) Checks | K ⊇ ℚ; P = 0 | ĥ_K = [K : ℚ]·ĥ_ℚ; (0, 0): 0 ≠ 1 on y² = x³ + 1 | the division by [K : ℚ] is needed; the point at infinity is | none |
| 4.16(d) centres | h_e = e⁻¹e₀ | h_(e∘g) = g⁻¹h_e; h_e⁻¹gh_e fixes e₀⁻¹(ℚ_p) when g fixes e⁻¹(ℚ_p) | both laws hold | none |
| 4.16(f) | a twist T | second law: c(g) = ∂(−ctr(e₀))(g) for g fixing padQ e₀; ctr(e₀) ∈ E(padAlg e₀); at ℝ, g is 1 or conjugation | local classes vanish; the image is exactly the classes of twists | none |
| 4.16(h) | a = ∂Q, j′ = jτ | τ·a(τ⁻¹στ) = a(σ) + σa(τ) − a(τ) | restrictions differ by a coboundary; also λ_(j′) = λ_j (C05) | C05 |
| 4.16(i), Lean | class 0; the trivial twist | the trivial twist is a term of `Twist W` (proved example); both sides nonempty | not vacuous | N01 |
| 4.17(a) Check | d = 2, r = (log 13)/2 | −3, −4, −7, −8, −11, 5, 8, 12, 13 and ℚ: ten; ℚ(√17) excluded | holds | none |
| 4.17(c), Lean | m = 1; m = 0 | {0}; m = 0 would be finiteness of all classes | 1 ≤ m is in the signature | none |
| 4.17(d), (e), Lean | N = 0, 1, 3 | m = 1: trivial twist has period 1 and is killed by 1, so the hypothesis fails for N ≤ 1; N = 3: periods 1, 2 divide 6; `KilledBy 0` is always true and no class has order 0 | hypothesis consistent, conclusion follows from (c) with m = N! | none |
| §0.36 (the added unit) | ℤ, n²; ℤ², x² − y²; ℤ², (x − y)²; a finite group | (2xy)² = 4x²y²; b = 0 against −4; b((1,1),(1,0)) = 1 − 0 − 1 = 0 ≤ 0; q = 0 | holds; q ≥ 0 needed; b is the supplier's form of §0.21, so the bound there is 2√ĥ(P)√ĥ(Q) | none |

**Duplication and ownership.** Searched by object, on main and at the open heads: cocycles on the automorphisms of ℂ with centres, the splitting field of a killed cocycle, Cauchy–Schwarz for a quadratic function, the approximation property, Ш_loc, and the eight Lean names of the file. The only hit is the open revision of TateShafarevichFiniteness, whose section "Provenance" records Ш_loc, (LE), edges and tags and says that they are the collection's and are not planned there. Tau Ceti's `WeierstrassCurve.sha`, canonical height, division field and inertia theorems are cited, not restated. No declaration of the Lean file has the qualified name of another roadmap's.

Overlap check: read EllipticCurveEnvironments (open), TateShafarevichFiniteness (main and its open revision), PressureLawsAndTaggedPacketsPartIII (open), EllipticCurves (main); nothing shared: metrized theta models are EllipticCurveEnvironments', Ш(W/K) and the finiteness statement TateShafarevichFiniteness', Unram and diffLog PressureLawsAndTaggedPacketsPartIII's, Selmer groups and Ш[m] EllipticCurves', and this roadmap cites each.

**Supplier order.** The dependency check:

```text
depcheck: 174 roadmaps, 1018 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 9a87dd4de362 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither sees the bare citations of C01, so I resolved them by hand. No supplier cites this roadmap back: the accepted designs of LocalDifferentsThroughEmbeddings, its Part II and EllipticCurveEnvironmentsPartII name it only as a consumer, and the filed text of EllipticCurveEnvironmentsPartIII does not name it. The citations of the changed sections (all of them, the roadmap being new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | LocalDifferentsThroughEmbeddings 1.1 | accepted design on the board | yes | (d) z ∈ K iff fixed by every g fixing K; (e) fixing a generated field, conjugates, elements fixed by all of AutC are rational |
| 2.2 | LocalDifferentsThroughEmbeddings 1.2 | accepted design on the board | yes | (a) number fields and finite orbits under fixer alg; (b)–(c) restrictions, index [K : ℚ]; (e) hull; (f)–(h) actions, fld_K, orb_K, Stab, degree formula |
| 2.2 | EllipticCurveEnvironments §§1.1 and 3.10 | open roadmap pull request, at its head | yes | 1.1(b) grids; 3.10(c)–(d) the action through coordinates |
| 2.3 | EllipticCurveEnvironments §§1.1, 2.5, 2.6, 3.10 and 4.11 | open roadmap pull request, at its head | yes | 2.5 lead, ε, μ; 2.6(c) lead has no zero, lead(l + x) = μ(l, x)lead(x); 4.11(c)–(d) the laws of δ_w, N_w and N_w(0) = 0 |
| 2.3 | EllipticCurveEnvironmentsPartII 2.7 | accepted design on the board | yes | (a)–(c) hold at every place over a prime, no goodness asked; (d) x is onto, |Δ|_w = 1 over a good prime |
| 2.3 | EllipticCurveEnvironmentsPartII 2.8 | accepted design on the board | yes | (a) quadratic functions: f(0) = 0, f(nx) = n²f(x), polar biadditive, zero on torsion |
| 2.3 | EllipticCurveEnvironmentsPartII 3.11 | accepted design on the board | yes | (a) transport ratio; (b) r(x + y)r(x − y) = r(x)²r(y)² |
| 2.3 | EllipticCurveEnvironmentsPartII 4.14 | accepted design on the board | yes | (b) slack; (c) Z ∈ [1/s_w, s_w], δ ≤ s_w; (d) the product law of δ |
| 2.3 | LocalDifferentsThroughEmbeddings 1.1 | accepted design on the board | yes | (d) z ∈ K iff fixed by every g fixing K; (e) fixing a generated field, conjugates, elements fixed by all of AutC are rational |
| 2.3 | LocalDifferentsThroughEmbeddings 4.10 | accepted design on the board | yes | (a) |n|_w = 1 over p iff p ∤ n; |p|_w = 1/p |
| 2.3 | LocalDifferentsThroughEmbeddings 4.11 | accepted design on the board | yes | (a) w·g, place_K with its fibres; (b) Over, field-finite; (c) averages |
| 2.4 | LocalDifferentsThroughEmbeddings 4.12 | accepted design on the board | yes | (a)–(b) asum linear, monotone and invariant on field-finite functions; (c) asum(log|x|_w) = 0 for algebraic x |
| 2.4 | EllipticCurveEnvironmentsPartII 2.8 | accepted design on the board | yes | (a) quadratic functions: f(0) = 0, f(nx) = n²f(x), polar biadditive, zero on torsion |
| 2.4 | EllipticCurveEnvironmentsPartII 4.14 | accepted design on the board | yes | (b) slack; (c) Z ∈ [1/s_w, s_w], δ ≤ s_w; (d) the product law of δ |
| 2.4 | HeightsRationalPointsAndObstructions Layer 0 (its section on Cauchy–Schwarz for nonnegative quadratic functions) | the unit this package adds (§0.36) | yes | yes; C02 on the form of the citation |
| 2.5 | LocalDifferentsThroughEmbeddings 2.3 | accepted design on the board | yes | (a) padQ, padAlg ⊇ alg; (d) pads with one absolute value; (e) isometry on padAlg; (f) density |
| 2.5 | LocalDifferentsThroughEmbeddings 4.10 | accepted design on the board | yes | (a) |n|_w = 1 over p iff p ∤ n; |p|_w = 1/p |
| 2.5 | EllipticCurveEnvironments §§3.9 and 3.10 | open roadmap pull request, at its head | yes | 3.9(c) x(P) = x(Q) iff P = ±Q; 3.10(a) the coordinate isomorphism |
| 2.5 | EllipticCurveEnvironmentsPartII 2.7 | accepted design on the board | yes | (a)–(c) hold at every place over a prime, no goodness asked; (d) x is onto, |Δ|_w = 1 over a good prime |
| 2.5 | EllipticCurveEnvironmentsPartII 4.14 | accepted design on the board | yes | (b) slack; (c) Z ∈ [1/s_w, s_w], δ ≤ s_w; (d) the product law of δ |
| 3.6 | LocalDifferentsThroughEmbeddings 1.1 | accepted design on the board | yes | (d) z ∈ K iff fixed by every g fixing K; (e) fixing a generated field, conjugates, elements fixed by all of AutC are rational |
| 3.6 | LocalDifferentsThroughEmbeddings 1.2 | accepted design on the board | yes | (a) number fields and finite orbits under fixer alg; (b)–(c) restrictions, index [K : ℚ]; (e) hull; (f)–(h) actions, fld_K, orb_K, Stab, degree formula |
| 3.6 | LocalDifferentsThroughEmbeddings 2.3 | accepted design on the board | yes | (a) padQ, padAlg ⊇ alg; (d) pads with one absolute value; (e) isometry on padAlg; (f) density |
| 3.7 | LocalDifferentsThroughEmbeddings 1.2 | accepted design on the board | yes | (a) number fields and finite orbits under fixer alg; (b)–(c) restrictions, index [K : ℚ]; (e) hull; (f)–(h) actions, fld_K, orb_K, Stab, degree formula |
| 3.8 | LocalDifferentsThroughEmbeddings 1.2 | accepted design on the board | yes | (a) number fields and finite orbits under fixer alg; (b)–(c) restrictions, index [K : ℚ]; (e) hull; (f)–(h) actions, fld_K, orb_K, Stab, degree formula |
| 3.9 | EllipticCurveEnvironments §1.1 | open roadmap pull request, at its head | yes | 1.1(b) G_m ≅ (ℤ/m)², #G_m = m² |
| 3.9 | LocalDifferentsThroughEmbeddings 1.1 | accepted design on the board | yes | (d) z ∈ K iff fixed by every g fixing K; (e) fixing a generated field, conjugates, elements fixed by all of AutC are rational |
| 3.9 | LocalDifferentsThroughEmbeddings 1.2 | accepted design on the board | yes | (a) number fields and finite orbits under fixer alg; (b)–(c) restrictions, index [K : ℚ]; (e) hull; (f)–(h) actions, fld_K, orb_K, Stab, degree formula |
| 3.10 | LocalDifferentsThroughEmbeddings 2.3 | accepted design on the board | yes | (a) padQ, padAlg ⊇ alg; (d) pads with one absolute value; (e) isometry on padAlg; (f) density |
| 3.10 | LocalDifferentsThroughEmbeddings 2.4 | accepted design on the board | yes | (a) localDiff(K, e); (b) inertia e, whose elements fix padQ e |
| 3.10 | LocalDifferentsThroughEmbeddings 4.10 | accepted design on the board | yes | (a) |n|_w = 1 over p iff p ∤ n; |p|_w = 1/p |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.1 | accepted design on the board | yes | (a) laws 2 and 9; (c) Unram(K, p) iff inertia e′ fixes K for every pad e′ at p |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.3 | accepted design on the board | yes | the class of laws holds, so 1.1(c) holds without hypothesis |
| 3.10 | EllipticCurveEnvironmentsPartII 2.7 | accepted design on the board | yes | (a)–(c) hold at every place over a prime, no goodness asked; (d) x is onto, |Δ|_w = 1 over a good prime |
| 3.10 | EllipticCurveEnvironmentsPartIII 1.1 | its filed text only (board issue for that part); design not readable at this head | yes | §1(e): |n|_w = 1 gives ρ_w = 1 on nonzero points of G_n |
| 3.11 | LocalDifferentsThroughEmbeddings 3.8 | accepted design on the board | yes | (a) adelicCost; (b) statements 7 and 8, as the README quotes them |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII 1.1 | accepted design on the board | yes | (a) laws 2 and 9; (c) Unram(K, p) iff inertia e′ fixes K for every pad e′ at p |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII 1.2 | accepted design on the board | yes | (e) and (e′): statement 7 for Galois fields from the sharp extension bound, statement 8 from it |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII 1.3 | accepted design on the board | yes | the class of laws holds, so 1.1(c) holds without hypothesis |
| 3.11 | EllipticCurveEnvironmentsPartIII 2.9 | its filed text only | yes | §9(d): a multiplicative map H → A is trivial on a subgroup of index dividing [G : H]·#A |
| 3.12 | LocalDifferentsThroughEmbeddings 3.8 | accepted design on the board | yes | (a) adelicCost; (b) statements 7 and 8, as the README quotes them |
| 3.12 | LocalDifferentsThroughEmbeddingsPartII 1.1 | accepted design on the board | yes | (a) laws 2 and 9; (c) Unram(K, p) iff inertia e′ fixes K for every pad e′ at p |
| 3.12 | LocalDifferentsThroughEmbeddingsPartII 1.3 | accepted design on the board | yes | the class of laws holds, so 1.1(c) holds without hypothesis |
| 3.13 | LocalDifferentsThroughEmbeddings 1.2 | accepted design on the board | yes | (a) number fields and finite orbits under fixer alg; (b)–(c) restrictions, index [K : ℚ]; (e) hull; (f)–(h) actions, fld_K, orb_K, Stab, degree formula |
| 3.13 | LocalDifferentsThroughEmbeddings 2.3 | accepted design on the board | yes | (a) padQ, padAlg ⊇ alg; (d) pads with one absolute value; (e) isometry on padAlg; (f) density |
| 3.13 | LocalDifferentsThroughEmbeddings 2.4 | accepted design on the board | yes | (a) localDiff(K, e); (b) inertia e, whose elements fix padQ e |
| 3.13 | EllipticCurveEnvironmentsPartII 2.7 | accepted design on the board | yes | (a)–(c) hold at every place over a prime, no goodness asked; (d) x is onto, |Δ|_w = 1 over a good prime |
| 3.13 | PressureLawsAndTaggedPackets Conventions | open roadmap pull request, at its head | yes | R_K = log|d_K|/n_K |
| 3.13 | PressureLawsAndTaggedPacketsPartIII Conventions | open roadmap pull request, at its head | yes | Unram(K, p) and diffLog(K, p) |
| 4.14 | LocalDifferentsThroughEmbeddings 1.2 | accepted design on the board | yes | (a) number fields and finite orbits under fixer alg; (b)–(c) restrictions, index [K : ℚ]; (e) hull; (f)–(h) actions, fld_K, orb_K, Stab, degree formula |
| 4.15 | EllipticCurveEnvironments §§3.9, 3.10 and 4.11 | open roadmap pull request, at its head | yes | 3.9(c)–(d), 3.10(a)–(d) as used by the frame; 4.11(c) metrized theta models |
| 4.15 | EllipticCurveEnvironmentsPartII 3.13 | accepted design on the board | yes | every theta model carries a metric datum |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.10 | its filed text only | yes | §10: Mathlib's short curve is a curve of type (a, b) |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.11 | its filed text only | yes | §11: a change of variables is an additive bijection of points (elliptic case) |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.13 | its filed text only | yes | §13(b)–(c): naturality of that bijection in the field |
| 4.15 | EllipticCurveEnvironmentsPartIII 4.17 | its filed text only | yes | §17(a): every elliptic curve over ℚ has a short integral model through a change over ℚ |
| 4.15 | LocalDifferentsThroughEmbeddings 1.1 | accepted design on the board | yes | (d) z ∈ K iff fixed by every g fixing K; (e) fixing a generated field, conjugates, elements fixed by all of AutC are rational |
| 4.15 | LocalDifferentsThroughEmbeddings 3.5 | accepted design on the board | yes | (c) ht = absLogHeight₁ = psum of log⁺ |
| 4.15 | LocalDifferentsThroughEmbeddings 4.12 | accepted design on the board | yes | (a)–(b) asum linear, monotone and invariant on field-finite functions; (c) asum(log|x|_w) = 0 for algebraic x |
| 4.16 | LocalDifferentsThroughEmbeddings 1.1 | accepted design on the board | yes | (d) z ∈ K iff fixed by every g fixing K; (e) fixing a generated field, conjugates, elements fixed by all of AutC are rational |
| 4.16 | LocalDifferentsThroughEmbeddings 1.2 | accepted design on the board | yes | (a) number fields and finite orbits under fixer alg; (b)–(c) restrictions, index [K : ℚ]; (e) hull; (f)–(h) actions, fld_K, orb_K, Stab, degree formula |
| 4.16 | LocalDifferentsThroughEmbeddings 2.3 | accepted design on the board | yes | (a) padQ, padAlg ⊇ alg; (d) pads with one absolute value; (e) isometry on padAlg; (f) density |
| 4.16 | PadicPeriodRings §1.1 | main | yes | every K-automorphism of K̄ extends to an isometric automorphism of the completion |
| 4.17 | LocalDifferentsThroughEmbeddings 1.2 | accepted design on the board | yes | (a) number fields and finite orbits under fixer alg; (b)–(c) restrictions, index [K : ℚ]; (e) hull; (f)–(h) actions, fld_K, orb_K, Stab, degree formula |

The roadmaps cited for comparison only were opened as well: HeightsRationalPointsAndObstructions §§0.19–0.21 (the form b(P, Q) = ĥ(P + Q) − ĥ(P) − ĥ(Q), the sum bound, O(O) giving half the canonical height), §0.24 and §1.18; EllipticCurves Layer 2 and §§4.2, 4.3 and 7.1; ExplicitNumberFields §0.7; SchemeAndStackFoundations §3.6; TateShafarevichFiniteness §3.1 with its Checks (the group of the collection's statement file, and the curve y² = −(x⁴ + 1)). Each exists on main under the id cited.

**The supplier addition.** `additions/quadratic-cauchy-schwarz.md` goes to the end of Layer 0 of HeightsRationalPointsAndObstructions, whose last unit on main is §0.35 and which mentions no 0.36. It has the form of that layer's units (a heading, one paragraph ending in its needs, a list of Checks), the generality of the subject (any abelian group, any nonnegative real function with the parallelogram law), no source line, no record line and no gap. Its statement follows from what it cites: nonnegativity of q(mx + ny) gives a real quadratic polynomial nonnegative at every rational, hence at every real, and `discrim_le_zero` gives b² ≤ 4q(x)q(y). Neither pinned library nor any roadmap states it. The supplier's `Suggested.lean` has 11 declarations for more than a hundred sections, so no signature is owed. The two adders of the id are C03.

**Downstream use.** The statements taken: the three of `Suggested.lean` (the Summary's last paragraph), and the two the family's later parts take from this one (Downstream consumers).

- Downstream use: `WeierstrassCurve.sha` W is in bijection with the classes of twists of W(ℂ), 4 clauses: W elliptic over ℚ → Mathlib; `W.sha` → Tau Ceti, Selmer/NumberField.lean; a twist of W(ℂ) and its class → 4.15(d), `Twist`, `Twist.cls`; the bijection → 4.16(d), (f), (g), 4.15(b), (d).
- Downstream use: for m ≥ 1 the classes x of twists of W(ℂ) with m·x = 0 are finitely many, 3 clauses: the set of classes → `Set.range Twist.cls` in `TwistClassGroup W`; m ≥ 1 → hypothesis; finiteness → 4.17(c) through 4.15(d).
- Downstream use: if no twist of W(ℂ) of period m ≥ N is killed by m, `WeierstrassCurve.sha` W is finite, 4 clauses: period → `addOrderOf T.cls`; killed by m → `Twist.KilledBy`; the bound N → hypothesis; finiteness → 4.14(d), 4.17(c), 4.16(d), (g).
- Downstream use: the approximation property (3.13(d)), which EllipticCurveTorsorPointsPartIV proves, 7 clauses: metrized theta model → EllipticCurveEnvironments §4.11(c); large u, P, D, X → 1.1; Input, Fine → 3.13(a)–(b); Often → 3.13(c); height → 2.4; ρ_e → EllipticCurveEnvironmentsPartII §2.7; ctr(e), G_D → 3.6, EllipticCurveEnvironments §1.1.
- Downstream use: the reduction of (LE) to unbounded periods (4.17(d)), which EllipticCurveTorsorPointsPartV uses, 3 clauses: (LE) and Ш_loc → 4.16; period and killed → 4.14, 3.6; every metrized theta model → EllipticCurveEnvironments §4.11(c).

**Copyright and reuse.** The README's statements are in its own words. Compared mechanically with the comments of the 29 files and with the manuscript, the README, the Lean file and the added unit share no run of six words with a docstring of OAI26lib; with the manuscript the longest shared run is its title, which the Summary uses as the name of the result (ten words), and otherwise standard phrases of at most seven words ("a smooth projective geometrically connected curve"). No table, figure or list is taken over. The Lean structure `Twist` has the shape of the collection's structure of that name on another carrier (see the last section).

**Filed text.** Compared section by section with the filed text of board issue 42643: §§1–18, the scope paragraph, the statuses and the citations. Every statement is carried with its hypotheses and its status (T1; definitions for §13; the hypotheses of §16(e) and §17(d) as hypotheses). Four citations differ from the filed ones, none by a departure: §§1, 6, 8 and 14 state here what the filed text takes from AbelianTorsorPointsPartV §1 and AmbientAbelianVarietiesPartV §2 (rows `corrected: F01` of the design's repair; I confirmed the reason: the board's triage of both roadmaps takes these notions from this one, so the filed citations were circular, and the definitions here are the filed formulas and the collection's cocycle presentation); §13(c) states Often here, the filed LocalDifferentsThroughEmbeddingsPartIII being a name that exists on no main, open head, merge order or board package, while the later parts' filed texts cite this roadmap's §13(c) for it; and §4(c) is the filed addition to HeightsRationalPointsAndObstructions, written by this package, AmbientAbelianVarietiesPartIII's triage saying that this roadmap owns it. The filed end goal opens the Summary.

Filed text: 18 sections compared; departures: none

## Not verifiable

- The design text of EllipticCurveEnvironmentsPartIII: it is on another branch of the board and the list of packages under review that I was given is empty, so its six cited clauses were checked against its filed text only (C04).
- OAI26lib was read, not built: that its theorems are proved by closed terms is the filed status, which I carry and did not test.
- Automatic checks set aside as false positives: the five citations reported as found nowhere (the four family suppliers, which are board designs, and HeightsRationalPointsAndObstructions §0.36, which is the unit this package adds).

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s structure `Twist` (fields for a cocycle, centres at pads, a real point) follows the structure Twist of openai/math, lean/OAI/NumberTheory/ShaFiniteness/Twist/Defs.lean, on Mathlib's points; that repository's lean/LICENSE is Apache-2.0.
- Licence: ShaFiniteness/Comparator.lean of the same repository carries a copyright header of The Formal Conjectures Authors; the README only locates two of its declarations and restates nothing of it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2cfe5a61c9eaad9c0cbe6c297fcbec6e4134c2d3", "job": "REV-PKG-EllipticCurveTorsorPoints", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
