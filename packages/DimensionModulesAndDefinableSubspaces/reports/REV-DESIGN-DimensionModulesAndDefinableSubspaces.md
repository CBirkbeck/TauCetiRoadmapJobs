<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39845#issuecomment-7874661642 -->
Review (claude) of ea508b3

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra (lattices of submodules, rank functions). All four headlines and the central notions are carried only by LSABC26, a GitHub repository (2026, unrefereed, read at its commit); it is a rewriting of the Alpöge et al. release, not that repository, so I do not apply the maintainers' decision 1. Li21 (J. Lond. Math. Soc. 103, 2021, venue as the manifest gives it; arXiv v2 read) is a comparison only. Seven statements are the design's own.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 2 sources (the 15 sampled sections and 9 further Checks, remarks and conventions, against the docstrings of the eleven LSABC26 files and Li21 §2); two short sentences follow the source (C03), none other shared; largest share LSABC26, 30 of 31 source citations; contents compared with LSABC26's folder and its stated reading order: independent (Layers 5 and 6 have no counterpart file, Layer 3 spans three files, Layer 4 precedes the maps and formulas which there come first, and the order 1 → 2 → 3 → 4 → 7 → 8 is forced by the needs of 2.1, 3.1, 4.1, 7.2 and 8.2).

**Research link:** dimension modules give Sylvester matrix rank functions (Li 2021, Definition 2.2), and the source presents the calculus as the base of its Lean proofs of arithmetic theorems (Sernau, with Alpöge et al., 2026). The README states no published result that uses the headlines; this rests on the Check of 6.1 and on the source's README.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on an unrefereed Lean repository that is not one of the two developments the maintainers' decision names. The design is accepted: I recomputed every statement, route and Check of the eight layers and found no false, vacuous or unowned statement, and every sampled locator, supplier citation and library name resolves. There are four small corrections and two format notes, none blocking. The scope question is for the maintainers and does not change the verdict.

## C01 — "Exactly the finite-mass systems of mass one" is proved in one round trip only, and on a different module

The Summary (third headline) and the heading of 6.2 say that dimension modules *are* the finite-mass systems of mass one. What the layers prove is 6.2(a), 6.2(b) and the round trip calculus → system → calculus of 5.3(d). The other round trip is not stated: a finite-mass system (W, D, rel) of mass one gives the calculus of 5.3, whose system of 5.2 lives on the module of points W′ of 2.3, not on W (the third Check of 2.4 already notes that the representing module is not unique: the field calculus of K is represented by W = K and by its much larger module of points). So a reader who wants to transport a statement back to the original system has no sentence to cite.

The smallest change is one more part in 6.2: "(c) For a finite-mass system (D, rel) of positive mass on W, A ↦ points(A) is a rank-preserving isomorphism (ContinuousRankLatticesAndFiltrations §§9.3 and 12.1) from D to the system of 5.2 of the calculus of 5.3", with route 5.1 and 5.2(a) applied to that calculus; and "exactly" in the Summary then reads "up to this isomorphism". The proposed name of 6.2 in the plan suggests an equivalence, and would then match.

## C02 — The Check of 3.1 counts five subspaces without fixing n

In the first Check of 3.1 (line 285) the sentence about the field calculus of K^n continues "In arity two over K = 𝔽₂ there are five". That is the count for n = 1 (0, three lines, 𝔽₂²). For n = 2 arity two is 𝔽₂⁴, which has 1 + 15 + 35 + 15 + 1 = 67 subspaces. The Check of 3.2 says "in the field calculus of 𝔽₂" for the same count; say "for n = 1" here too.

## C03 — Two Check sentences follow the source's docstrings clause by clause

The second Check of 1.1 (line 94: the lattice O, the matrix (π), the lattice π²·O, "both operations give π·O", and the law read as an equation between −1, −1, 0 and −2) is the example sentence of the module docstring of LSABC26, RM/Premodule.lean (its paragraph on the file's contents), with six consecutive words shared and the same clauses in the same order. The second Check of 2.2 (line 194) shares eight consecutive words with the module docstring of RM/Points.lean, second paragraph (the remark that chains form a forest and not a directed set). Both are short and the mathematics is not in question, but the wording should be the roadmap's own. For 1.1, a different instance does the same work, for example A = π·O, t = (1) and B = O in arity one: tA + B = O and A ∩ t⁻¹B = π·O, so (P6) reads 0 + (−1) = (−1) + 0 (I computed both sides). For 2.2, "two chains that start from different objects have no common extension, so the chains are not directed" says it without the phrase.

## C04 — The supplier contract places the filter declarations in the wrong Mathlib file

Under "From Mathlib" (line 954), `Filter`, `Filter.NeBot` and `Filter.Eventually` are placed in `Order/Filter/Basic.lean`. At the pin they are declared in `Mathlib/Order/Filter/Defs.lean` (the structure `Filter`, the class `Filter.NeBot`, the definition `Filter.Eventually`); `Basic.lean` only uses them. Every other file named in that list holds the declarations it is cited for (I opened each). Replace the file name.

## N01 — The witness for the two operations asks for characteristic not 2 without need

In the Conventions (line 35) both computed values hold in every characteristic: for t = (1 −1), tA + B = 0 and A ∩ t⁻¹B = A also when 1 = −1. The restriction can go, or say that it only keeps (1 −1) distinct from the (1 1) of the Check of 1.1.

## N02 — The manifest's note on LSABC26 narrates how the files were read

The `version_note` of LSABC26 in `sources.toml` says the files were read "under scratch keys" and lists two files the design does not cite. A reader of the manifest needs the commit, the licence and the list of cited files; the rest is process.

## Questions for the author

- Does the release of Alpöge et al. itself (the development the source says it rewrites) contain the element-free calculus, the module of points and the codimension count, under other names? I read only LSABC26, whose RankModule folder presents them as its own base layer. If the release has them, citing it beside LSABC26 would settle the scope question below.
- 4.1(a)–(d) state the rules of rel and the metric for the subspace lattice of a strict calculus. A board design that continues ContinuousRankLatticesAndFiltrations is said to plan the same rules for positive valuations on lattices in general; I could not read it in this checkout. If it enters the merge order first, should 4.1(a)–(d) cite it and keep only what is special to calculi?

## Verified sound

**Principles.** No route-specific shortcut (the design widens the source: least and greatest subspaces from arity one, a well-founded relation in 4.3, a localisation in 8.5, every exact map in 8.4(a)); no re-planned roadmap; supply runs one way; no algorithm; no gap, no "must provide"; no machine path, pull-request number or `set_option` in the three files. There is no Lean file at the design stage, so nothing was elaborated: this lane does not elaborate.

**Sources: the seeded sample.** The manifest's single text for LSABC26 is the repository README, so I fetched the eleven cited files at commit 6b1a33c through the sources service (author's repository) into a scratch manifest and opened every declaration cited in the fifteen sampled sections; the package's `sources.toml` is unchanged. All exist in the files named, with the hypotheses the design reports:

- 1.3: `exists_pi` (RM/Premodule.lean), for a bijection from a sigma type.
- 2.4: `points_injective`, `Sub.toCarrier_comp_mem`, `Sub.mem_hom`, `Sub.mem_infComap`, `Sub.mem_mapSup` (RM/Points.lean).
- 4.1: the `MetricLattice` instance and `val_mapSup_add_val_infComap` (RM/Defs.lean); `relVal` … `exists_tendsto_of_antitone` (Lib/ValuedLattice/Basic.lean), twelve names.
- 4.3: `relVal_le_sum` (RM/Continuity.lean), stated there with a map g into a linear order, as the design says; the well-founded form is the design's and its route is checked below.
- 4.6: `dim_bot` … `dim_comap_of_right_inverse` (RM/Dimension.lean), eleven names, for rank modules.
- 5.1 and 5.3: the design claims these as its own; the one pointer (the module docstring of RM/Defs.lean, rank modules as modules with chosen submodules of the powers) is accurate.
- 7.2: `Reduction`, `dist_app_le`, `continuous_app`, `dist_app_infComap`, `app_pow` (RM/Hom.lean).
- 7.3: `Hom` (a reduction along the identity that commutes with relative preimages, as in the design), `Hom.ext`, the monoid, `app_mapSup`, `app_inf`, `app_sup`, `Reduction.IsEquivariant`.
- 7.4: `Reduction.dim_app`, `app_bot`, `app_top`, `app_comap_le`, `map_app_le`, `app_infKer_le`, `Hom.app_map`, `Hom.app_infKer` (RM/Dimension.lean), for rank modules.
- 8.1–8.4: `PPFormula`, `box`, `relabel`, `rows`, `surjective_eqn`, `infComap`, `mapSup`, `eval`, `eval_box`, `eval_mapSup`, `eval_infComap`, `IsDefinableFrom` and its nine lemmas (RM/Definable.lean); `Hom.app_eval`, `IsDefinableFrom.app`, `IsDefinableFrom.exists_app_eq` (RM/Dimension.lean).
- 8.5: `PPFormula.exists_eval_eq`, stated there for `IsFractionRing` with a field and a rank module, as the design says; `Matrix.exists_mapAlgebraMap_eq_smul`; `mapSup_smul_of_isUnit`, `infComap_smul_of_isUnit`.
- Li21, Definition 2.2, printed page 4 (Li21 line 142, under the running head "4 HANFENG LI"): the four conditions are those the Check of 6.1 verifies. I recomputed condition (4): for T = [A C; 0 B], projecting T⊤ to the block of B has image B⊤ and a kernel that contains A⊤ ⊕ 0, so rank–nullity gives rk T ≥ rk A + rk B.

The author flagged no locator as unverified.

**Adversarial pass.** Values computed by me on each side.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 (P6) and Checks | lattice calculus A = O, t = (π), B = π²O; val = dim², A = K², t = (1 0), B = 0; two-object calculus | −1 + (−1) = 0 + (−2); 1 + 1 ≠ 4 + 0; 0 + 0 = 0 + 0 with (P3), (P4) true on both sides | holds; non-examples fail as claimed | C03 (wording only) |
| 1.2(b) contraction | arity one, t = 1, A = K, A′ = B = B′ = 0; K², A = B′ = ℓ₁, A′ = B = ℓ₂ | 1 + 0 ≤ 1 + 0; 0 + 0 ≤ 2 + 2 | holds, sharp | none |
| 1.3 products | J empty; two-object calculus; field calculus | any object serves; a and b both serve; only ∏A_j | holds; non-unique without strictness | none |
| 2.1(b) sums split on a cover | route recomputed: val(jA + Y) ≥ val A + val Y − val(A ∩ t⁻¹B) = val Y + val(tA + B) − val B ≥ val S | chain of three uses of (P6) closes | holds | none |
| 2.2 filter | two incomparable points; directed order | tails filter contains ∅; the design's filter is {whole set}; agrees with `Filter.atTop` when directed | holds | C03 (wording only) |
| 2.4 representation (headline) | trivial calculus; two-object calculus; zero ring; field calculus of K | W = 0; points(a) = points(b) = 0 so (c) fails and (b), (d), (e) hold; one object per arity; W = K also represents | holds; strictness needed exactly for (c), (e) | none |
| 3.1 Check | 𝔽₂, n = 1 and n = 2, arity two | 5 and 67 subspaces | the count holds for n = 1 only | C02 |
| 3.4(a) ⊥ and ⊤ from arity one | lattice calculus; trivial calculus | no ⊥ (ker (π) on O would be 0); ⊥ = ⊤, W = 0 | holds | none |
| 4.1 relative values, (e) | lines of K²; O and πO; dyadic calculus, dimensions ⌊4ⁿ/3⌋ of 4ⁿ | rel(ℓ₁, ℓ₂) = 1, rel(ℓ₁, K²) = 0; rel(O, πO) = 1, rel(πO, O) = 0; 4⌊4ⁿ/3⌋ ≤ ⌊4ⁿ⁺¹/3⌋, limit 1/3 not dyadic | holds; (iii) fails without completeness | none |
| 4.2(a), (b) | X = K², t = (1 0), C = K, B = 0; X = K, C = B = 0; S = U = K, T = V = 0, t = (1) | 1 ≤ 1; 1 > 0 without the hypothesis; 1 + 0 > 0 + 0 without the hypothesis | holds; hypotheses needed | none |
| 4.3 codimension count (headline) | X = {x₁ − x₂ ∈ ℓ} in (K²)², 2 ≺ 1 and empty relation; cycle 1 ≺ 2 ≺ 1 on X = K; s empty | 3 ≤ 2 + 1 and 3 ≤ 2 + 2; (i), (ii) hold and 1 > 0; 0 ≤ 0 | holds; well-foundedness needed; induction step rechecked for s ∖ {j} | none |
| 4.6 mass and dimension formulas | additivity of val ⊤ − val ⊥ from two uses of (P6); val = dim + 5·#ι; A = K², k = (1 −1), p = (1 0); t = (0) on K; t = (2) on ℤ/4 | additive; same val₀ and m, val ⊥ = 5·#ι; 1 = 2 − 1; val₀(t⁻¹0) = 1 against 0; 1/2 against 0 | holds; right inverse needed in (e); (c) needs ⊤, (b), (d) only ⊥ | none |
| 5.1 system of points | trivial calculus; lattice calculus | D(ι) = {0}; no 0 among the points | holds | none |
| 5.2 measured system | axioms (i)–(iv) from 4.1(b) and (P6); dyadic calculus | (iv): val(tA + D) − val D = val A − val(A ∩ t⁻¹D); strict, mass 1, not complete | holds | none |
| 5.3 calculus of a measured system | W^∅; rel ≡ 0 on W ≠ 0; K[x] | rank 0; 0 ⊊ W with equal value, not strict; rank(W) = ∞ | holds; both hypotheses needed | none |
| 6.1 dimension modules | ℤ/4; K^n unnormalised; c_ι = 0 for #ι ≤ 1, else 1; zero ring | dims 0, 1/2, 1; val ⊤ = n; val ⊥ = 1 and val ⊤ = 3 in arity two; 1 = dim ⊤ ≤ dim ⊥ = 0 | holds; each axiom needed | none |
| 6.2 bridge (headline) | mass m > 0, val = rank/m; W = 0; E = ℤ/4 | val ⊤ = #ι; mass 0, no dimension module; the ℤ/4 calculus | (a), (b) hold; the converse round trip is not stated | C01 |
| 7.2 reductions | reduction mod π, A = K, t = (π), B = 0 | both distances 1: 0 against k, and k against 0 | holds | none |
| 7.3 exact maps | A ↦ A × A over 𝔽₂; A ↦ πA; A ↦ A × K^ι | misses the three lines; values drop by #ι; ⊥ ↦ 0 × K^ι | holds | none |
| 7.4 maps and masses | A ↦ A × K^ι (mass 1 to 2), t = 0 and A = K, t = (1); reduction mod π, t = (π) | φ(0A) = 0 × K against 0; φ(A ∩ ker t) = 0 × K against 0; the two unconditional inclusions hold; 0 ⊊ k | holds; equal masses needed where stated | none |
| 8.1 labelled formulas | k = (1 1), p = (1 0); k = 0 over R ≠ 0; zero ring | det −1; not surjective; every pair is a formula | holds; surjectivity of both operations rechecked | none |
| 8.2 values | the formula above; U_a = 𝔽₂(1, 0), U_b = 𝔽₂(1, 1); sign of the second block | U_a ∩ U_b; 0; qY = (−q)Y | holds | none |
| 8.3 definable subspaces | field calculus of 𝔽₂², from ∅; ℤ/4 | only the A × A, so 0 and 𝔽₂² in arity one; 0, 2·ℤ/4, ℤ/4 | holds; agrees with the supplier's generated family | none |
| 8.4 transport | φ : A ↦ A × 𝔽₂^ι, U_a = U_b = 0; φ(⊥) | both sides 0 × 𝔽₂; 0 × 𝔽₂ is not of the form A × A | (a) holds without φ⊥ = ⊥; (b) needs it | none |
| 8.5 clearing denominators (headline) | ℚ over ℤ, the line ℚ·(1, 1/2); ℚ(√2) over ℤ; R = O; submonoid containing 0 | p = [2 1 0; 1 0 1] is onto ℤ² with value ℚ·(2, 1); values over ℤ are rationally spanned; trivial; zero ring, one subspace | holds; localisation needed | none |

The remaining seventeen sections were recomputed the same way (every route step and every Check); nothing failed.

**Supplier citations.** Each resolved at the head of the supplier's open pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (i)–(iv) |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins, (c) completeness of the rank distance |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | contains 0, closed under ∩, +, images, preimages |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | direct sums, products, powers |
| 5.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms, completeness, strictness, completeness of δ |
| 5.3 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | monotonicity and triangle inequality of rel |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity in every measured system, stated there in that generality |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (d) complete lattice |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | finite-mass systems; contraction of rel by images and preimages |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | used through 5.3(a) |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | total rank card(ι)·mass; joins and meets |
| 7.4 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms carry no map of modules, as 7.4(c) needs |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | (a): the five conditions the route of 7.4(c) matches |
| 8.3 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated family and normal form with U_j ∈ 𝒰 ∪ {W} |
| 2.1 (Check) | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes | yes | (L2), (L3) |
| 2.1 (Check) | LatticeSystemsWithRealScalingAndPlaces §3.2 | yes | yes | (a) rel = ind − ind(· ∩ ·); (b) strict increase; no ⊥ since ind(shift_s A) = ind A + s·card ι |
| 2.1 (Check) | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axiom (iv) |
| 6.2 (Check) | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | its Check on GL(V) |
| 8.2 (Check) | RealisationOfMatrixRankFunctionals §2.1 | yes | yes | lattice words |
| 8.2 (Check) | RealisationOfMatrixRankFunctionals §2.3 | yes | yes | data (g; k; p), [k; p] right-invertible, every g_j ∈ Λ |

The Scope's pointers also resolve on main: Equipments §§3.4 and 4.1, VonNeumannAlgebras Layer 7, the linear codes of the completed AlgebraicCodingTheory, and §§11.6 and 12.3 of ContinuousRankLatticesAndFiltrations. The Conventions' claim that the supplier lets the module live in any universe holds: its `IsSubmoduleSystem` takes `W : Type v` and families indexed by `Type`.

**Supplier order.** Output of the dependency check:

    candidate: DimensionModulesAndDefinableSubspaces is not in the merge order yet; checked as if placed after RealisationOfMatrixRankFunctionals (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 181 edges, 0 problem(s)

No upward citation and no cycle: the three suppliers are the sixth to eighth roadmaps of the merge order. Every `*Needs:*` line was read against its statement and route (32 sections); each lists what the route uses, forward uses by Checks are marked in the Dependencies paragraphs, and every cross-roadmap citation carries the full name and a section sign.

**Duplication audit.** Searched the open roadmap pull requests and main by object (calculus of submodules, module of points, relative preimage, labelled or positive primitive formula, dimension or rank module, clearing denominators): no second owner. The pinned Tau Ceti has none of these objects. Mathlib declarations are cited, not restated; I opened each of the 30 declarations that the contract cites with a file, at the pin (C04 is the one wrong file). 4.1(b)–(c) and 4.6 restate rules that the supplier proves for real-valued lattices and finite-mass systems, in a strictly wider setting (no completeness, no ⊥), and the Scope says so. Ownership against open pull requests was checked through the search of their heads.

Overlap check: read RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces; normal forms of words: RealisationOfMatrixRankFunctionals (§2.3), cited in 8.2; generated families, lax and rank-preserving morphisms of systems: ContinuousRankLatticesAndFiltrations (§§9.4, 12.1, 12.4), cited in 8.3 and 7.4(c); lattice systems: LatticeSystemsWithRealScalingAndPlaces (§3.1), cited in 2.1; labelled formulas as data along a ring map, and reductions of calculi: this roadmap.

**Headline theorems.** Four, from the Summary: representation (2.4), codimension count (4.3), the bridge (6.2), clearing denominators (8.5). Each is a numbered target with hypotheses equal to the Summary's.

- Downstream use: representation theorem, 6 clauses: strict calculus → 2.1; module W → 2.3; points → 2.3; injectivity → 2.4(c); hom criterion → 2.4(b); the two operations → 2.4(d), (e).
- Downstream use: codimension count, 6 clauses: strict calculus → 2.1; rel → 4.1; x ∈ X → 2.4 and Layer 3; well-founded relation → Mathlib `WellFounded`; conditions (i), (ii) → 4.3; bound → 4.3.
- Downstream use: dimension modules are finite-mass systems of mass one, 5 clauses: dimension module → 6.1; finite-mass system and rank → ContinuousRankLatticesAndFiltrations §10.1; system of points → 5.1, 5.2; calculus of a system → 5.3; "exactly" → 5.3(d) for one round trip, no provider for the other (C01, where the two readings agree up to an isomorphism that 5.1 and 5.2(a) already give).
- Downstream use: clearing denominators, 6 clauses: localisation → Mathlib `IsLocalization`; strict calculus with ⊥ and ⊤ → 3.4; definable from 𝒰 → 8.3; labelled formula over O → 8.1; value along O → R → 8.2; unit multiples → 3.3(c).

**Organisation.** Layers are named by their mathematics; no sentence says the roadmap follows a source.

Source independence: 24 passages compared with 2 sources (the 15 sampled sections and 9 further Checks, remarks and conventions, against the docstrings of the eleven LSABC26 files and Li21 §2); two short sentences follow the source (C03), none other shared; largest share LSABC26, 30 of 31 source citations; contents compared with LSABC26's folder and its stated reading order: independent (Layers 5 and 6 have no counterpart file, Layer 3 spans three files, Layer 4 precedes the maps and formulas which there come first, and the order 1 → 2 → 3 → 4 → 7 → 8 is forced by the needs of 2.1, 3.1, 4.1, 7.2 and 8.2).

Research link: dimension modules give Sylvester matrix rank functions (Li 2021, Definition 2.2), and the source presents the calculus as the base of its Lean proofs of arithmetic theorems (Sernau, with Alpöge et al., 2026). The README states no published result that uses the headlines; this rests on the Check of 6.1 and on the source's README.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra (lattices of submodules, rank functions). All four headlines and the central notions are carried only by LSABC26, a GitHub repository (2026, unrefereed, read at its commit); it is a rewriting of the Alpöge et al. release, not that repository, so I do not apply the maintainers' decision 1. Li21 (J. Lond. Math. Soc. 103, 2021, venue as the manifest gives it; arXiv v2 read) is a comparison only. Seven statements are the design's own.

## Not verifiable

- Elaboration: there is no Lean file at the design stage and this lane does not elaborate.
- The board design that continues ContinuousRankLatticesAndFiltrations with metric lattices: its text is not in this checkout, so its overlap with 4.1(a)–(d) was not checked (second question above).
- The release of Alpöge et al.: not read; only its rewriting LSABC26 was.
- The published version of Li21: I read arXiv v2, whose numbering the design cites; the journal's pages were not opened.
- Automatic checks set aside as false positives: the check of the sections' needs printed sixteen lines of the form "ContinuousRankLatticesAndFiltrations §1.1: no roadmap has that name" (for §§1.1, 1.3, 9.1–9.4, 10.1–10.3, 12.1, 12.4 on the needs lines of 4.1, 5.1–5.3, 6.2, 7.4 and 8.3). It reads main only; that roadmap is a new roadmap in an open pull request earlier in the merge order, and I resolved each of these sections at its head (table above). It printed no cycle and no section without needs.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline (2.4, 4.3, 6.2, 8.5) cites only LSABC26, the repository lsernau/abc-lean (unrefereed, machine-written by its own description). Maintainers' decision 1 names the Alpöge release, of which this is a rewriting: does it extend to it?
- **Scope.** Seven statements are marked as the design's own with no source: 4.1(e), 5.1–5.3, 6.2, 7.4(c), 8.3(b), and the wider forms of 3.4, 4.3, 8.4(a), 8.5. I checked their routes in full.
- **Licence.** LSABC26 states Apache-2.0 (copyright Anthropic PBC) in its README; the manifest classes it as an author's page. The design takes statements and examples, no code.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ea508b36df31fece225cbf0b86b1c9665c7931f5", "job": "REV-DESIGN-DimensionModulesAndDefinableSubspaces", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
