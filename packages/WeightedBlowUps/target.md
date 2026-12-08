Verdict: design
Name: WeightedBlowUps
Base: none
Owner: none

# Weighted blow-ups: multigraded rings, the stack-theoretic Proj, weighted projective stacks, Rees algebras of filtrations, valuative ℚ-ideals, multi-weighted blow-ups and destackification

**Why a new roadmap.** Nothing on main, at the head of an open roadmap pull request, on the board
or in the pinned libraries plans the stack-theoretic Proj, weighted projective stacks, Rees algebras
of filtrations as objects, stack-theoretic weighted blow-ups, valuative ℚ-ideals, idealistic
exponents, multi-weighted blow-ups or destackification (searches in
`reports/TARGET-WeightedBlowUps.md`). The two closest designs leave these subjects out by name:
IntegralClosureOfIdealsAndReductionsPartII (open roadmap pull request #4686) lists "Rees algebras of
filtrations as objects, weighted blow-ups and valuative ℚ-ideals" under *Outside this roadmap*, and
names "roadmaps on weighted blow-ups and Rees algebras of filtrations" among its consumers;
ConeComplexesAndSubdivisions (open roadmap pull request #4702) names WeightedBlowUps as a consumer of
its multiplicities, star subdivisions and normal fans. The open targets
WeightedResolutionCharacteristicZero (#26506), WeakFactorizationOfBirationalMaps (#26543) and
ToroidalEmbeddings (#26516) cite this target by layer as the owner of these objects and consume
them; they plan resolution invariants, birational cobordisms and toroidal embeddings, which are other
objects, so none of them is a merge. NormalizedLinksAndModelFunctions (#26497) and
ToroidalSemistableReduction (#26535) share suppliers only. No roadmap on main is continued in the
same direction: SchemeAndStackFoundations supplies quotient stacks, root stacks and coarse spaces as
foundations and stops there; EquivariantIntersectionTheory treats graded rings only for Picard and
Chow groups of quotient stacks. So the verdict is a new design, not a merge, a duplicate or a Part II.

## Scope

### What the roadmap owns

1. *Rings graded by a finitely generated abelian group* (Layer 0): the Noetherian criterion and its
   Veronese consequence, periodic rings and their geometric quotients, the homogeneous spectrum
   `Proj(S)` of a multigraded ring (Brenner–Schröer), and the change-of-group comparison of
   quotient stacks of graded rings.
2. *The stack-theoretic projective spectrum* `𝒫roj_𝒳(R) = [(Spec_𝒳 R ∖ V(R_+))/𝔾_m]` of an
   ℕ-graded quasi-coherent algebra over a scheme or an algebraic stack (Layer 1): its twisting sheaf,
   comparison with `Proj` in degree one, properness, base change, charts, and its coarse space
   relative to the base, which is `Proj_𝒳(R)`.
3. *Weighted projective stacks, schemes and bundle stacks* over any base, cyclotomic stacks, and
   their functor of points (Layer 2).
4. *Rees algebras of filtrations* of ideals (Quek's finitely generated graded subalgebras of
   `𝒪_X[t]`), their Veronese behaviour, their extended Rees algebras, and their integral closure in
   `𝒪_X[t]` on schemes (Layer 3). The last item is the sheaf form of ring-level results of
   IntegralClosureOfIdealsAndReductionsPartII, which leaves sheaf forms to an unfiled "Part III";
   this roadmap owns it only for graded subalgebras of `𝒪_X[t]`.
5. *The stack-theoretic weighted blow-up* `𝒫roj_𝒳(I_•)` along a Rees algebra, over a scheme or an
   algebraic stack (Layer 4): exceptional divisor, the ideal case, properness, base change, the
   extended presentation for every Rees algebra, charts of monomial Rees algebras, and the coarse
   space as an ordinary blow-up of a Veronese ideal.
6. *Weighted blow-ups along weighted regular parameters* (Layer 5): the model over `𝔸^k_S`, its
   charts, smoothness, Deligne–Mumford locus, exceptional divisor, root stacks for proportional
   weights, the toric model and the associated monomial valuation.
7. *Valuative ℚ-ideals, idealistic exponents and centres* (Layer 7), on integral Noetherian schemes,
   on reduced Noetherian schemes componentwise, and (centres) on Deligne–Mumford stacks; their
   preimages, their Rees algebras and blow-ups.
8. *Multi-weighted blow-ups of affine space* along monomial ideals and monomial Rees algebras
   (Layer 8).
9. *Smooth stacky blow-up sequences and destackification* of standard pairs with diagonalizable
   stabilisers (Layer 9, Bergh).

The filed Layer 6 (cobordant blow-ups and deformation to the weighted normal cone) has no published
target; its one published part, the presentation of `𝒫roj_X(I_•)` through the extended Rees algebra,
is Layer 4 (f) below. The design records the subject as awaiting publication and plans no layer for
it.

### Owned elsewhere, or not treated

- Quotient stacks, algebraic stacks, Deligne–Mumford stacks, root stacks of one line bundle with a
  section, quasi-coherent modules on stacks, cohomologically affine morphisms, linearly reductive
  groups, categorical and geometric quotients, coarse moduli spaces, Keel–Mori and tame stacks:
  SchemeAndStackFoundations §§1.17–1.23 (with §1.22a). Strict normal crossings divisors: §4.17.
  Strict transforms on schemes: §4.11. Relative Spec and relative Proj over a scheme:
  §§0.1–0.3 and Tau Ceti (`CategoryTheory.CommMon.relativeSpec`, `relativeProj`).
- Good moduli spaces (Alper, Definition 4.1) are owned by nobody; the design asks
  SchemeAndStackFoundations §1.22a for them by a gap (Risks 3). They are a foundation, not a subject
  of this roadmap.
- Root stacks over an algebraic-stack base: FunctionFieldArithmeticPartII §2.1. Gerbes:
  AlgebraicModuliForArithmeticGeometry §4.1.
- Degree groups of homogeneous units (`homogeneousUnitDegrees`), shift classes, the ℤ-grading of a
  homogeneous localization, change of group `[G ×^H Y / G] ≅ [Y/H]`, Picard and Chow groups of
  quotient stacks: EquivariantIntersectionTheory §§0.1, 0.3, 1.4 and Layer 2.
- Integral closure of ideals and graded rings at ring level, values of valuations on ideals, the
  valuative criterion, Nagata finiteness, Newton polyhedra and Rees valuations of monomial ideals,
  rational powers: IntegralClosureOfIdealsAndReductionsPartII §§5.2, 6.1–6.4, 6.7, 7.3, 7.4, 11.4,
  12.9, 12.10. Normalized blow-ups in general and integral closures of ideal sheaves: the unfiled
  continuation of that roadmap; here the one normalized blow-up used (Layer 8 (c)) is Mathlib's
  relative normalization `AlgebraicGeometry.Scheme.Hom.normalization` of the blow-up morphism.
- Extended Rees algebra of an ideal: GroebnerGeometry §4.2. Rees description of a filtration, with
  the opposite grading: DerivedDeRhamCohomology §1.16.
- Fans, star subdivisions at a lattice point, multiplicity and the index formula, normal fans of
  rational polyhedra and the Newton-polyhedron fan: ConeComplexesAndSubdivisions §§1.4, 3.1–3.3,
  7.1–7.2. The fan theorem of weak factorization: ToricWeakFactorization (not consumed here).
- Toric schemes of finite fans over a commutative ring: WeilConjectures §6.2 (earlier in the merge
  order; ShimuraCompactifications §0.16 plans the same object, see Risks 7). Over ℂ, Tau Ceti's
  `TauCeti.Toric.Fan.algebraicRealization`.
- Monomial valuations of regular local rings: LocalUniformization §1.2 (board design).
- Zariski–Riemann spaces of pointed quasi-compact quasi-separated schemes: AdicCoefficientsAndComparisonsPartII
  Layer PA.1 (§§1.1–1.8). The sheaf of value groups on it, and valuative ℚ-ideals, are this
  roadmap's.
- The invariant, admissibility, maximal contact, coefficient ideals, principalization and resolution
  by weighted blow-ups: target WeightedResolutionCharacteristicZero. Birational cobordisms, torification
  and weak factorization: target WeakFactorizationOfBirationalMaps. Toroidal embeddings and log
  structures: target ToroidalEmbeddings.
- *Weighted toroidal (logarithmic) blow-ups* (Quek's main subject, §§3–5 and §§4.4–4.6 with
  non-trivial log structure) and toroidal destackification: not here. They need toroidal embeddings,
  and ToroidalEmbeddings consumes Layer 9 of this roadmap, so placing them here would make a cycle.
  Their owner is not settled (ToroidalEmbeddings' filing declines them too); the natural owner is a
  later `WeightedBlowUpsPartII` on logarithmic weighted blow-ups, after ToroidalEmbeddings, or the
  logarithmic layer of WeightedResolutionCharacteristicZero.
- Lifting of derivations and vector fields to weighted blow-ups: the planned roadmap on reduction of
  singularities of foliations (named so by the target AlgebraicFoliations).
- The general theory of toric stacks and stacky fans: no owner; only explicit quotient presentations
  are used here. Infinite root stacks: FunctionFieldArithmeticPartII Layer 3.
- The cobordant blow-up as an object of its own, weighted normal cones, quasi-regular weighted
  embeddings, the universal property of weighted blow-ups, normalised weighted blow-ups, strict
  transforms in general: treated only in the Quek–Rydh manuscript and the Włodarczyk preprint;
  recorded by locator, not planned.

### Carriers and conventions

- Mathlib: `GradedRing`/`GradedAlgebra` over any index monoid, `Ideal.IsHomogeneous`, `Proj`,
  `MvPolynomial.weightedGradedAlgebra` (`weightedHomogeneousSubmodule`), `reesAlgebra`,
  `AlgebraicGeometry.Scheme.Hom.normalization`, `ValuationSubring`.
- Tau Ceti: `AlgebraicGeometry.Scheme.IdealSheafData` with `IdealSheafData.blowup` and
  `IdealSheafData.reesAlgebra` (a `GradedQuasicoherentAlgebra`), `TauCeti.coeffSubalgebra` (the
  sections of a Rees algebra on an affine open), `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`
  (Veronese), `TauCeti.puncturedAffineSpace`, `TauCeti.Toric.Fan` and its star subdivisions of
  regular cones, the diagonalizable group schemes of `TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup`.
- There are no algebraic stacks, quotient stacks, root stacks or coarse spaces at the pins (Tau Ceti
  has only the pseudofunctor `SchPseudofunctor`); they are SchemeAndStackFoundations Layer 1
  specifications. See Risks 1.
- Conventions fixed by the filing and kept: a 𝔾_m-action on `Spec A` is the ℤ-grading in which `a`
  has degree `d` exactly when the coaction sends `a` to `a·t^d` (EquivariantIntersectionTheory,
  Conventions item 2); an extended Rees algebra contains `t⁻¹` in degree `−1` and `I_n t^n` in
  degree `n` (GroebnerGeometry §4.2). Terminology: *stack-theoretic weighted blow-up* for the
  quotient stack and *Proj of the Rees algebra* for the scheme; *weighted projective stack* and
  *weighted projective scheme*.

### Decisions of this triage (changes to the filed text)

The filed statement (board issue #26496) is the design's input, with these changes, which take
precedence. Filed item letters are kept; new items are appended with new letters, so that the
citations of the sibling targets (WeightedResolutionCharacteristicZero cites 3 (a), 4 (d), 5 (a)–(e),
7 (a), (b), (d) and 9; WeakFactorizationOfBirationalMaps cites 5 (c), (f); ToroidalEmbeddings cites 9)
stay valid.

- **D1 (stack base).** The published Quek §4.1 states the construction and items (a)–(e) for a base
  that is a scheme or an algebraic stack, and Abramovich–Temkin–Włodarczyk §3.1 defines `𝒫roj` over a
  smooth Deligne–Mumford stack and use it there. The filing restricted Layers 1 and 4 to scheme
  bases because Olsson §10.2.7 was not read. The target is the stack form: Layers 1, 3 and 4 hold
  over an algebraic stack, by smooth descent from the scheme case (base change, 1 (d), gives the
  descent datum). WeightedResolutionCharacteristicZero asks exactly for this ("the stack-theoretic
  weighted blow-up over a Deligne–Mumford base").
- **D2 (coarse space of `𝒫roj`).** Abramovich–Hassett (after Definition 2.1.1), ATW §3.4 and
  Abramovich–Quek Remark 3.11 each assert a special case of one statement: the coarse space of
  `𝒫roj_X(R)` relative to `X` is `Proj_X(R)`. Its general form is Quek–Rydh, manuscript,
  Proposition 1.6.1 (iii), with a short proof (the charts of 1 (e) and Brenner–Schröer's geometric
  quotient). The general form is the target (1 (f)); the printed instances become Checks and
  corollaries (2 (a), 4 (g), 5 (c), 8 (f)). The design writes its own proof.
- **D3 (extended presentation for every Rees algebra).** The filing states the presentation
  `𝒫roj(I_•) = [(Spec I^ext_• ∖ V(I^ext_+))/𝔾_m]` only for monomial Rees algebras (Abramovich–Quek
  Remark 3.5). It holds for every Rees algebra by one identity: for a homogeneous `f = g·t^n` with
  `g ∈ I_n`, `n ≥ 1`, one has `t⁻¹ = (g·t^{n−1})/f` in `(I_•)_f`, because `I_n ⊆ I_{n−1}`, so the
  two algebras have the same localization at `f` (Quek–Rydh, manuscript, Remark 3.2.4, argues the
  same way). Target 4 (f).
- **D4 (weighted regular parameters over any base).** The chart, smoothness and root-stack
  computations of ATW §§3.4–3.5 and Quek Lemmas 4.1–4.6 are identities of graded rings over ℤ:
  the extended Rees algebra of the weighted monomial filtration of `ℤ[x_1, …, x_k]` is the
  polynomial ring `ℤ[u, x′_1, …, x′_k]` (`u = t⁻¹`, `x′_i = x_i t^{w_i}`). The target is the model
  `B_w → 𝔸^k_S` over any base `S` and its flat base changes; characteristic zero enters only where
  the source uses it (Deligne–Mumford exactly when every `w_i` is invertible on `S`; the valuative
  items). The char-0 smooth case of the filing is a corollary (5 (g)).
- **D5 (what the consumer asks of Layer 7).** Added: the preimage of a valuative ℚ-ideal under a
  dominant morphism (ATW Definition 2.2.1 (3)) and, componentwise, under a flat morphism of reduced
  Noetherian schemes; preimages of centres under regular morphisms (ATW Lemma 2.4.4); centres on
  Deligne–Mumford stacks (ATW Definition 2.4.3); the unit centre `v(𝒪_Y) = 0`, whose Rees algebra is
  `𝒪_Y[t]` and whose blow-up is the identity. Items 7 (e)–(g).
- **D6 (settled "to be established" items).** Two filed items are easy and become targets with own
  proofs: the valuative ℚ-ideals `γ_R` are exactly those locally of the form `(f_1^{a_1}, …,
  f_k^{a_k})` (7 (h): generators `g_j t^{n_j}` give `(g_1^{1/n_1}, …)`; conversely a common
  denominator `N` gives the algebra generated by the `f_i^{N a_i} t^N`); and `I_{m·c·v(I)}` is the
  rational power `I_{mc}` of IntegralClosureOfIdealsAndReductionsPartII §12.10 (7 (i)), by the
  valuative criterion of its §7.3. The remaining marked items (Layer 0 comparison with
  SchemeAndStackFoundations §1.17; 5 (e) filtration equality; 8 (c) infinite stabilisers; 9 root
  stacks along several divisors) stay design obligations; the report records why each is expected to
  hold.
- **D7 (supplier names).** "ReesValuationsAndNormalizedBlowUps" became
  IntegralClosureOfIdealsAndReductionsPartII. Its design report maps the filed labels: Layer 0 (k)
  (graded subalgebras on schemes), the sheaf part of Layer 3 (h) and the Layer 7 definition
  (normalized blow-ups) are its unfiled "Part III"; Layer 1 (f) is §7.4; the ring part of Layer 3 (h)
  is §11.4; Layer 4 (k) is §§6.4 and 12.9; Layer 4 (l) is §12.10. "ConeComplexesAndSubdivisions
  Layer 1 (e), (f), Layer 2 (c)" are its §3.3 (star subdivision at a lattice point, with §1.4 for a
  fan), §3.2 (index formula) and §§7.1–7.2 (normal fan; the Newton-polyhedron fan of a monomial ideal
  under "Ideals of the dual monoid"); the filing's caveats that these definitions were unsettled are
  resolved. "LocalUniformization (2.2)" is its §1.2. "WeilConjectures §6.2 or
  ShimuraCompactifications §0.16" is settled as WeilConjectures §6.2.
- **D8 (HyperellipticCurves).** HyperellipticCurves §0.2 (on main) builds its weighted projective
  curve itself, as do NeronModelsAndSemistableAbelianVarieties (the curve in `ℙ(1, 1, g+1)`) and
  HypergeometricMotives §6.3. They are neither suppliers nor consumers; Layer 2 cites them as Checks,
  and a later revision of them may import Layer 2.
- **D9 (geometric quotients without GIT's text).** Brenner–Schröer's quotient claims (Lemma 2.1, the
  text after Definition 2.2) refer to Mumford's definition. The design proves them directly in the
  form `IsGeometricQuotient` of SchemeAndStackFoundations §1.17, so that no statement rests on the
  unread GIT text (recorded `uncertified`).

## Final targets

### Definitions used by the targets

- `S = ⊕_{m∈M} S_m` graded by a finitely generated abelian group `M`; *periodic*: the degrees of the
  homogeneous units form a subgroup of finite index; *relevant* homogeneous `f`: `S_f` periodic;
  `Proj(S)` glued from `D_+(f) = Spec (S_f)_0` over relevant `f`; `S_+` the ideal of relevant elements.
- For an ℕ-graded quasi-coherent `𝒪_𝒳`-algebra `R` on a scheme or algebraic stack `𝒳`:
  `𝒫roj_𝒳(R) = [W/𝔾_m]`, `W = Spec_𝒳(R) ∖ V(R_+)`, `R_+ = ⊕_{n≥1} R_n`, with the grading action.
- *Rees algebra* on `X` (Quek, Definition 2.5): a finitely generated quasi-coherent graded
  `𝒪_X`-subalgebra `I_• = ⊕_{n≥0} I_n t^n` of `𝒪_X[t]` with `I_0 = 𝒪_X` and `I_{n+1} ⊆ I_n`; the zero
  Rees algebra (`I_n = 0`, `n ≥ 1`) is allowed. *Extended* Rees algebra `I^ext_• = I_•[t⁻¹] ⊆
  𝒪_X[t, t⁻¹]`. Stack-theoretic weighted blow-up: `Bl_{I_•} 𝒳 = 𝒫roj_𝒳(I_•) → 𝒳`.
- *Weighted monomial filtration* for `x_1, …, x_k` and positive integers `w_i`: `I_m` generated by
  the `x^b` with `Σ w_i b_i ≥ m`.
- *Valuative ℚ-ideal* on an integral Noetherian `Y` (ATW §2.1, Definition 2.2.1): a global section of
  the sheaf of non-negative elements of `Γ ⊗ ℚ` on the Zariski–Riemann space of `Y` (pointed by its
  generic point), `Γ` its sheaf of value groups; `v(I)`; `(f_1^{a_1}, …, f_k^{a_k})`; `I_{mγ}`;
  `R_γ = ⊕ I_{mγ} t^m`; idealistic exponents; centres and reduced centres on regular schemes
  (Definition 2.4.1).

### Headline targets (candidates for `Suggested.lean`)

Algebraic stacks do not exist at the pins, so the acceptance test can state only the ring- and
scheme-level headlines. Candidates, each statable with Mathlib and Tau Ceti as pinned:

- **H1** (0 (a), Brenner–Schröer Lemma 2.4). For a commutative ring graded by a finitely generated
  abelian group `M` (Mathlib `GradedRing 𝒜`, `𝒜 : M → AddSubgroup S`), the following are
  equivalent: ascending chain condition on homogeneous ideals; `S` Noetherian; `𝒜 0` Noetherian and
  `S` of finite type over `𝒜 0`. Then `⊕_{m∈N} 𝒜 m` is Noetherian for every finitely generated
  submonoid `N`.
- **H2** (2 (b), scheme half). For positive weights `w : Fin (n+1) → ℕ`, `d ≥ 1` and a commutative
  ring `A`, `Proj` of `A[x_0, …, x_n]` graded by `d·w` is isomorphic over `Spec A` to `Proj` of the
  same ring graded by `w` (Mathlib `Proj`, `weightedHomogeneousSubmodule`).
- **H3** (4 (g), scheme form on an affine base). For a Noetherian ring `A` and a Rees algebra
  `I_•` on `Spec A` (as `TauCeti.coeffSubalgebra` of a decreasing multiplicative family of ideals,
  finitely generated), there is `d ≥ 1` with `Proj(I_•) ≅ Proj(reesAlgebra (I_d))` over `Spec A`.
- **H4** (7 (c) at ring level). For a domain `A` with fraction field `K` and a finitely generated
  graded subalgebra `R ⊆ A[t]` with `R_0 = A`, an element `Σ f_n t^n` of `A[t]` is integral over `R`
  iff `v(f_n) ≥ n·γ_{R,v}` for every `n` and every valuation subring `V ⊇ A` of `K`, where `γ_{R,v}`
  is the minimum of `v(g)/m` over the non-zero `g·t^m ∈ R`, `m ≥ 1` (Quek Proposition 2.9,
  generalised from varieties to domains: by the Veronese lemma `R` is integral over `A[I_e t^e]`
  with `γ_{R,v} = v(I_e)/e`, and the valuative criterion of IntegralClosureOfIdealsAndReductionsPartII
  §7.3 finishes).

The stack-level theorems (1 (c)–(f), 4 (e)–(g), 5 (b)–(d), 8 (c), 9) are the roadmap's real
headlines; they are README-only until SchemeAndStackFoundations Layer 1 is in the library, and the
design says so in its *How to read the build*.

### Targets by layer

Locators are to the published versions read (see Sources); "QR" is the Quek–Rydh manuscript, cited
only for routes of the generalisations D1–D4.

**Layer 0: graded rings.**
- (a) H1 (Brenner–Schröer, Lemma 2.4).
- (b) Periodic `S`: `Spec S → Spec S_0` is a geometric quotient for the action of the diagonalizable
  group of `M` (Brenner–Schröer §2 and Lemma 2.1), stated as `IsGeometricQuotient`
  (SchemeAndStackFoundations §1.17; D9).
- (c) `Proj(S)` (Brenner–Schröer, Definition 2.2 and the text after it): the relevant locus maps
  affinely onto `Proj(S)` as a geometric quotient; for ℕ-gradings it is Mathlib's `Proj`; for
  Noetherian `S`, `Proj(S) → Spec S_0` is universally closed and of finite type (Proposition 2.5);
  its diagonal is affine (Proposition 3.1); it need not be separated (the example after
  Proposition 2.5: `k[X, Y]` with degrees `1, −1` gives the affine line with doubled origin).
- (d) Change of group (Abramovich–Quek, Lemma A.1, whose appendix proof is on graded rings and
  needs no characteristic hypothesis): for homogeneous `r` of degree `a`, `R → R/(r − 1)` induces
  `[Spec(R/(r−1))/D(M/⟨a⟩)] → [Spec R/D(M)]`, an isomorphism when `r` is a unit and `a` has infinite
  order. The isomorphism is the instance `Spec R ≅ D(M) ×^{D(M/⟨a⟩)} Spec R/(r−1)` of
  EquivariantIntersectionTheory §1.4; the design proves that identification and imports the rest.
- *Needs:* EquivariantIntersectionTheory §0.1 for `M`-gradings (gap: its `homogeneousUnitDegrees`
  is stated for ℤ; the definition and `mem_homogeneousUnitDegrees_iff` are the same for any additive
  group), §§0.3, 1.4; SchemeAndStackFoundations §§1.17, 1.21.

**Layer 1: the stack-theoretic projective spectrum** (over a scheme or algebraic stack `𝒳`, D1).
- Definition and `W → 𝒫roj_𝒳(R)` a 𝔾_m-torsor (ATW §3.1; Quek §4.1 (a)).
- (a) `𝒪(1)` from the graded module `R(1)` (ATW §3.1; Quek §4.1 (c)).
- (b) If `R_1` is coherent and generates `R` over `R_0`, `𝒫roj_𝒳(R) = Proj_𝒳(R)` (ATW §3.1; Quek
  §4.1 (b)).
- (c) If `R` is a finitely generated `𝒪_𝒳`-algebra with coherent components, `𝒫roj_𝒳(R) → 𝒳` is
  proper (ATW §3.1; Quek §4.1 (d)). Check: `k[u, z]`, `u` of degree `0`, `z` of degree `1`, gives
  `𝔸¹`, so the hypothesis on components is needed.
- (d) Base change along every morphism of algebraic stacks (Quek §4.1 (e)).
- (e) Charts: for homogeneous `f` of degree `d ≥ 1`, `D_+(f) = [Spec_𝒳(R_f)/𝔾_m] ≅
  [Spec_𝒳(R_f/(f−1))/μ_d]` (0 (d)); `D_+(f) ∩ D_+(g) = D_+(fg)`; the `D_+(f_i)` cover when `R_+` lies
  in the radical of `(f_i)` (ATW §3.5; Quek, proof of Lemma 4.1).
- (f) *(new, D2)* Over a scheme `X`, the morphism `𝒫roj_X(R) → Proj_X(R)` is a coarse moduli
  space (SchemeAndStackFoundations §1.23), the geometric stabilisers are groups `μ_d`, and
  `𝒫roj_X(R)` is tame (QR Proposition 1.6.1 (iii) for the general statement; route: on `D_+(f)` the
  coarse space of `[Spec(R_f/(f−1))/μ_d]` is `Spec (R_f)_0`, by 0 (c) and the coarse space of a
  quotient by a finite flat linearly reductive group). The relative form over a stack base needs
  relative coarse spaces, which SchemeAndStackFoundations does not plan; it is not a target.

**Layer 2: weighted projective stacks and schemes** (over `ℤ` and by base change over any base;
Abramovich–Hassett, Definitions 2.1.1, 2.1.2).
- Definitions: `𝒫(w) = 𝒫roj` of `ℤ[x_0, …, x_n]`, `deg x_i = w_i > 0`, i.e. `[(𝔸^{n+1} ∖ 0)/𝔾_m]`
  (Tau Ceti `puncturedAffineSpace`); `P(w) = Proj` of the same ring; weighted projective bundle
  stacks of a positively graded locally free `V = ⊕ V_{w_i}`.
- (a) `P(w)` is the coarse space of `𝒫(w)` (AH, text after Definition 2.1.1; now a corollary of
  1 (f)).
- (b) `P(dw) ≅ P(w)` (H2); `𝒫(dw)` is a gerbe banded by `μ_d` over `𝒫(w)` (AH, text after
  Definition 2.1.1). Gerbes: AlgebraicModuliForArithmeticGeometry §4.1.
- (c) Over a non-empty base, `𝒫(w)` is an algebraic space iff every `w_i = 1`, and has a non-empty
  open substack that is an algebraic space iff `gcd(w) = 1` (AH, text after Definition 2.1.1).
- (d) Cyclotomic stacks (AH Definition 2.3.1): tame, flat coarse space, coarse space commutes with
  base change along the coarse space (AH remark after Lemma 2.3.4, Lemma 2.3.6, which quote
  Abramovich–Olsson–Vistoli). AH §1.5 asserts without proof that substacks of weighted projective
  stacks are cyclotomic: a design obligation, not a target.
- (e) Functor of points of the weighted projective bundle stack: line bundles `L` with `φ_i :
  V_{w_i} → L^{⊗w_i}` not vanishing simultaneously (AH Lemma 2.1.3).
- (f) `𝒫(w)` is proper; its chart `D_+(x_i)` is `[𝔸^n/μ_{w_i}]` with weights `w_j`, `j ≠ i` (1 (c),
  (e)).
- Checks: HyperellipticCurves §0.2 (`(1, g+1, 1)`), the curve in `ℙ(1, 1, g+1)` of
  NeronModelsAndSemistableAbelianVarieties, HypergeometricMotives §6.3 (D8).

**Layer 3: Rees algebras of filtrations.**
- (a) Definition (Quek, Definition 2.5 and the text after it): the `I_n` are ideals of finite type,
  `I_n I_m ⊆ I_{n+m}`; ideals of finite type correspond to Rees algebras generated in degree 1
  (`IdealSheafData.reesAlgebra`); on an affine open the sections are `TauCeti.coeffSubalgebra` of
  `n ↦ I_n`. Rees algebras on an algebraic stack by smooth descent (D1).
- (b) Veronese: on quasi-compact `X` there is `e ≥ 1` with `I_{rd} = (I_d)^r` for all `r ≥ 1` and
  all multiples `d` of `e` (from `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`, EGA II §2.1).
- (c) Extended Rees algebras: the ideal case is GroebnerGeometry §4.2; the monomial case is
  Abramovich–Quek Remark 3.5.
- (d) *(new)* The extended Rees algebra `I^ext_•` of every Rees algebra, with its comparison with
  GroebnerGeometry §4.2 for `I_n = I^n` and with DerivedDeRhamCohomology §1.16 (opposite grading)
  for the filtration `(I_n)`.
- (e) *(new, D7)* On a scheme, the integral closure of a quasi-coherent graded subalgebra of
  `𝒪_X[t]` is quasi-coherent and graded, computed on affine opens (IntegralClosureOfIdealsAndReductionsPartII
  §§5.2, 6.1, 6.2), and is a Rees algebra when `X` is reduced, locally Noetherian and Nagata and the
  algebra is (its §11.4).

**Layer 4: the stack-theoretic weighted blow-up along a Rees algebra** (over a scheme or algebraic
stack, D1; Quek §4.2; ATW Definition 3.3.1).
- (a) `𝒪(1) ⊆ 𝒪` is the ideal of an effective Cartier divisor `E` (Quek §4.1 (c)). The zero Rees
  algebra gives the empty stack.
- (b) For the Rees algebra of an ideal of finite type, `Bl_{I_•}` is `IdealSheafData.blowup` (Quek
  §4.2; ATW §3.2; 1 (b)).
- (c) Proper over a locally Noetherian base (1 (c)).
- (d) Base change along every morphism; for flat `f`, the blow-up along `I_•·𝒪_{X′}` is the base
  change (Quek §4.1 (e); ATW §3.3, the note after Definition 3.3.1).
- (e) Monomial Rees algebras on `𝔸^n_k` (Abramovich–Quek, Definition 3.4, §3.1.1, Remark 3.5): for a
  non-zero integrally closed monomial `𝔞_•` and `ℓ` with `𝔞_•` the closure of the algebra generated
  by `𝔞_ℓ t^ℓ`, `𝒫roj(𝔞_•)` is Deligne–Mumford, covered by the charts `D_+(x^v t^ℓ)`, `v` a vertex of
  the Newton polyhedron of `𝔞_ℓ`; `t⁻¹` presents the exceptional divisor on each chart.
- (f) *(new, D3)* For every Rees algebra, `𝒫roj_𝒳(I_•) = [(Spec_𝒳 I^ext_• ∖ V(I^ext_+))/𝔾_m]`,
  `I^ext_+` generated by the homogeneous elements of positive degree, with `E` cut out by `t⁻¹`
  (Abramovich–Quek Remark 3.5 is the monomial instance; QR Remark 3.2.4 the general one).
- (g) *(new, D2)* The coarse space of `𝒫roj_X(I_•)` relative to `X` is the blow-up of `I_d` for every
  `d` such that `I_{rd} = (I_d)^r` for all `r` (1 (f), 3 (b), Veronese invariance of `Proj`); H3.
  Abramovich–Quek Remark 3.11 is the instance printed for `𝔞_•` generated in degree `ℓ`.

**Layer 5: weighted regular parameters** (D4).
- (a) The weighted monomial filtration of `x_1, …, x_k` is a Rees algebra, the integral closure in
  `𝒪_Y[t]` of the algebra generated by the `x_i t^{w_i}` when `Y` is normal (ATW §3.4; Quek, Notation
  2.12 and §4.4; the model by IntegralClosureOfIdealsAndReductionsPartII §6.4, smooth base change by
  its §6.7); on integral Noetherian `Y` it is `R_γ` for `γ = (x_1^{1/w_1}, …, x_k^{1/w_k})`.
- (b) Charts (ATW §§3.4–3.5; Quek Lemma 4.1): `D_+(x_1 t^{w_1})` is the base change of
  `[Spec ℤ[u, x′_2, …, x′_n]/μ_{w_1}]`, with `x_1 = u^{w_1}`, `x_i = u^{w_i}x′_i` (`2 ≤ i ≤ k`),
  `x_i = x′_i` (`i > k`), `ζ·u = ζ⁻¹u`, `ζ·x′_i = ζ^{w_i}x′_i` (`i ≤ k`), trivial for `i > k`.
- (c) `Y′ → Y` is proper and birational; over a field of characteristic zero with `Y` smooth, `Y′`
  is a smooth Deligne–Mumford stack; `E` is generated by `u` on the charts and `v(E) =
  (x_1^{1/w_1}, …, x_k^{1/w_k})` there; the coarse space of `Y′` is the classical weighted blow-up
  (ATW §3.4, without proof there; here a corollary of 4 (g)); Quek, text after Lemma 4.2, Lemma 4.3.
- (d) Weights `c·w` give the `c`-th root stack of `Y′` along `E` (ATW Lemma 3.4.1; Quek Lemma 4.6 (i)).
- (e) At the generic point `ξ` of each component of `V(x_1, …, x_k)`, the centre is the monomial
  valuation of LocalUniformization §1.2 with weights `w_i` (ATW Remark 2.4.2), and `I_m 𝒪_{Y,ξ} =
  {f : ν(f) ≥ m}` (design obligation; the graded ring of a regular local ring is polynomial).
- (f) Toric model (ATW §3.6; Abramovich–Quek, Example 2.10): for `Y = 𝔸^n_k` the coarse space is the
  toric scheme (WeilConjectures §6.2) of the star subdivision (ConeComplexesAndSubdivisions §3.3) of
  the orthant at `v = Σ_{i≤k} w_i e_i`; `Y′` carries on the cone spanned by `v` and the `e_j`, `j ≠ i`,
  the sublattice of index `w_i` (its §3.2); for `k = n`, `Y′ = [(𝔸^{n+1} ∖ V(x′))/𝔾_m]` with weights
  `w_i` on `x′_i`, `−1` on `u`, `x_i = x′_i u^{w_i}`, `E = V(u)`.
- (g) *(new, D4)* For any base `S`, the model `B_w = 𝒫roj_{𝔸^k_S}(I_w) = [(𝔸^{k+1}_S ∖ V(x′_1, …,
  x′_k))/𝔾_m]` is smooth over `S`, Deligne–Mumford iff each `w_i` is invertible on `S`, and for every
  flat `Y → 𝔸^k_S` the weighted blow-up of `Y` is `Y ×_{𝔸^k_S} B_w` (4 (d), 4 (f)); (a)–(d) and (f)
  for smooth `Y` over a field of characteristic zero are its instances.

**Layer 6:** none (see Scope).

**Layer 7: valuative ℚ-ideals and idealistic exponents.**
- (a) Definitions on an integral Noetherian `Y` (ATW §2.1, Definition 2.2.1 and the two paragraphs
  after it): Zariski–Riemann space from AdicCoefficientsAndComparisonsPartII Layer PA.1 (`Y` pointed
  by its generic point), the sheaf `Γ` of value groups, `v(I)` (minimum on stalks,
  IntegralClosureOfIdealsAndReductionsPartII §7.4), `(f_1^{a_1}, …)`, `I_{mγ}`, `R_γ`; for reduced
  Noetherian `Y`, the disjoint union over the components (ATW §2.1).
- (b) Idealistic exponents (ATW §2.3); centres on regular schemes, reduced centres, every centre a
  positive rational power of a unique reduced one (ATW Definition 2.4.1 (1), (3)).
- (c) Quek §2.2 (Definition 2.7, Lemma 2.8, Proposition 2.9, Corollary 2.11), generalised from
  integral separated schemes of finite type over a field to integral Noetherian schemes, with the
  Nagata hypothesis where the finiteness of Layer 3 (e) is used: `γ_R`; `R_γ` integrally closed in
  `𝒪_Y[t]`; `R_{γ_R}` the integral closure of `R` (H4); inverse bijections between non-zero
  integrally closed Rees algebras and valuative ℚ-ideals of the form `γ_R`.
- (d) Blow-up of an idealistic exponent: `𝒫roj_Y(R_γ)` (ATW Definition 3.3.1 (2); Quek §4.3), with
  flat base change (ATW, the note after Definition 3.3.1); for reduced centres it is Layer 5.
- (e) *(new, D5)* Preimages: `f⁻¹γ` for dominant `f` (ATW Definition 2.2.1 (3)), componentwise for
  flat morphisms of reduced Noetherian schemes; `f⁻¹` of a centre under a regular morphism of regular
  schemes is a centre (ATW Lemma 2.4.4); for an idealistic exponent `γ = γ_R` and smooth `f`,
  `f⁻¹γ = γ_{f^*R}` and `R_{f⁻¹γ} = R_γ·𝒪_{Y′}` (with 3 (e), 7 (c) and
  IntegralClosureOfIdealsAndReductionsPartII §6.7, smooth base change of integral closure).
- (f) *(new, D5)* Centres on a Deligne–Mumford stack as compatible families on its étale scheme
  covers (ATW Definition 2.4.3); their blow-ups by étale descent of (d) (D1).
- (g) *(new, D5)* The unit centre `v(𝒪_Y) = 0`: `R = 𝒪_Y[t]`, blow-up the identity.
- (h) *(new, D6)* On the schemes of (c), the `γ_R` are exactly the valuative ℚ-ideals locally of the
  form `(f_1^{a_1}, …, f_k^{a_k})`.
- (i) *(new, D6)* For `γ = c·v(I)`, `c ∈ ℚ_{>0}`, `I_{mγ}` is the rational power `I_{mc}`
  (IntegralClosureOfIdealsAndReductionsPartII §§7.3, 12.10).

**Layer 8: multi-weighted blow-ups of affine space** (Abramovich–Quek §§2–3, over a field `k` of
characteristic zero as printed; the design states each item over any base ring where the toric
proof does not use the field, D4's principle).
- (a) ℤ^E-graded Rees algebras (Abramovich–Quek §2.4.1).
- (b) `Bl_{𝔞,b} 𝔸^n = [(𝔸^{Σ_𝔞(1)} ∖ V(J))/𝔾_m^{E(𝔞)}]` with the filed degrees and morphism
  (Abramovich–Quek §2.1.1, Definitions 2.1, 2.5, Remark 2.2, §2.1.3, §2.4.1); `Σ_𝔞` from
  ConeComplexesAndSubdivisions §§7.1–7.2, the Newton polyhedron from
  IntegralClosureOfIdealsAndReductionsPartII §6.4.
- (c) Smooth with trivial generic stabiliser, charts `[U_σ/𝔾_m^{E(𝔞)}]`; good moduli space to the
  toric scheme of `Σ_𝔞` (gap on SchemeAndStackFoundations §1.22a), which is the normalization of the
  blow-up of `𝔞` (Mathlib `Scheme.Hom.normalization`); birational, surjective, universally closed;
  exceptional divisors `E_ρ = V(x′_ρ)` with ideal `𝒪(e_ρ)`; total transforms and the Newton-polyhedron
  criterion (Definition 2.13); root stacks along the `E_ρ` when `b` is scaled (Remarks 2.3, 2.4, 2.6,
  2.12, §2.3.1, Proposition 2.14, Remark 3.11). Check: stabilisers need not be finite
  (Example 2.11).
- (d) Proper and weak transforms (Definitions 2.17, 2.18, Remark 2.19).
- (e) Relation with Layer 5 (Example 2.10): `𝔞 = (x_i^{ℓ/w_i})`, `ℓ = lcm(w)`, `b = gcd(w)`.
- (f) Along a monomial Rees algebra (Remark 2.9, Definition 3.1, Lemma 3.2, Definition 3.4, Remarks
  3.3, 3.9–3.11): `Bl_{𝔞_•} 𝔸^n`, independent of `ℓ` and of integral closure; the morphism to
  `𝒫roj(𝔞_•)` for integrally closed `𝔞_•`; coarse space of `𝒫roj(𝔞_•)` = blow-up of `𝔞_ℓ` and good
  moduli space of `Bl_{𝔞_•}` (Remark 3.11; the coarse-space half is 4 (g)).

**Layer 9: smooth stacky blow-up sequences and destackification** (Bergh, arXiv v1).
- Definitions (Bergh §2.2, Definitions 2.1–2.3): standard pairs over a scheme `S`; smooth stacky
  blow-ups (blow-ups in smooth centres with simple normal crossings with `E`, via Layer 4 (b) over a
  stack base, and root stacks along subfamilies, FunctionFieldArithmeticPartII §2.1); sequences;
  destackifications.
- Target (Bergh Theorem 1.2): for a standard pair over a quasi-compact `S` with diagonalizable
  stabilisers there is a destackification, functorial for arbitrary base change `S′ → S` and for
  gerbes and smooth stabiliser-preserving morphisms (Bergh §§2.2, 2.5). Supporting: divisorialification
  (Bergh Theorem 1.1).
- Design obligation: a root stack along several divisors is a composite of root stacks along one
  divisor and need not be one weighted blow-up.

## Suppliers

On main (merge-order position in `merge-order/ORDER.txt` where listed):

- **SchemeAndStackFoundations**: §§0.1–0.3 (quasi-coherent algebras, relative Spec, Proj and
  relative Proj, through Tau Ceti), §1.17 (`IsGeometricQuotient`), §§1.18–1.21 (stacks, algebraic and
  Deligne–Mumford stacks, quotient stacks `actionQuotient`, `rootStack`), §1.22 (`Stacks.QCoh`),
  §1.22a (cohomologically affine morphisms, linearly reductive groups; gap for good moduli spaces),
  §1.23 (coarse moduli spaces, Keel–Mori, `IsTame`), §4.11 (strict transforms), §4.17 (strict normal
  crossings).
- **EquivariantIntersectionTheory**: Conventions item 2, §0.1 (gap for `M`-gradings), §0.3, §1.4.
- **GroebnerGeometry** §4.2; **DerivedDeRhamCohomology** §1.16.
- **AlgebraicModuliForArithmeticGeometry** §4.1 (gerbes) (37).
- **WeilConjectures** §6.2 (toric schemes of finite fans over a ring) (136).
- **FunctionFieldArithmeticPartII** §2.1 (root stacks over an algebraic-stack base) (421).
- **AdicCoefficientsAndComparisonsPartII** Layer PA.1 (Zariski–Riemann spaces) (425).

Not yet on main; they must merge first (the gate may not flag all of them):

- **IntegralClosureOfIdealsAndReductionsPartII** (open roadmap pull request #4686; 430): §§5.2,
  6.1–6.4, 6.7, 7.3, 7.4, 11.4, 12.9, 12.10.
- **LocalUniformization** (board design; 431): §1.2.
- **ConeComplexesAndSubdivisions** (open roadmap pull request #4702; 459): §§1.4, 3.1–3.3, 7.1–7.2.

Libraries: Mathlib and Tau Ceti carriers listed under *Carriers*. Gaps to request: SchemeAndStackFoundations
§1.22a (good moduli spaces, Alper Definition 4.1, and the good moduli space of `[Spec A/G]` for a
linearly reductive, in particular diagonalizable, `G`); EquivariantIntersectionTheory §0.1 (`M`-gradings);
and, unless the design builds `𝒫roj` over a stack by descent, SchemeAndStackFoundations §1.22 (affine
morphisms of algebraic stacks and quasi-coherent algebras), see Risks 2.

So the roadmap is placed after ConeComplexesAndSubdivisions. No supplier consumes it (checked:
ConeComplexesAndSubdivisions, IntegralClosureOfIdealsAndReductionsPartII and LocalUniformization
list it only as a consumer; ToricWeakFactorization is not consumed).

## Consumers

- **WeightedResolutionCharacteristicZero** (target #26506): Layers 3, 4, 5 (a)–(e), 7 (a), (b), (d),
  9, and the items it requests from this roadmap, now 1/4 over a stack base (D1) and 7 (e)–(g) (D5).
- **WeakFactorizationOfBirationalMaps** (target #26543): 5 (c), (f) (coarse spaces of weighted
  blow-ups, toric model), 4 and 9.
- **ToroidalEmbeddings** (target #26516): Layer 9.
- Later: a logarithmic Part II (weighted toroidal blow-ups, multi-weighted logarithmic resolution);
  the foliation-reduction roadmap (lifting vector fields to weighted blow-ups); revisions of
  HyperellipticCurves, NeronModelsAndSemistableAbelianVarieties and HypergeometricMotives that import
  Layer 2.

## Sources

Manifest: `packages/WeightedBlowUps/sources.toml`. Every cited work is recorded; nothing is requested
(no `needs-references.toml`).

| Key | Work | Status | Used for |
|---|---|---|---|
| `brenner-schroer2003` | Brenner–Schröer, Pacific J. Math. 208 (2003); arXiv math/0012082v3 | certified | 0 (a)–(c) |
| `abramovich-quek2024` | Abramovich–Quek, Épijournal Géom. Algébrique 8 (2024), Art. 15 | certified | 0 (d), 3 (c), 4 (e), 5 (f), 8 |
| `abramovich-temkin-wlodarczyk2024` | ATW, Algebra Number Theory 18 (2024) 1557–1587 (journal text; arXiv numbering differs) | certified | 1, 4, 5, 7 |
| `quek2022` | Quek, Algebr. Geom. 9 (2022) 311–363 (published numbering; arXiv v7 numbers §4.1 (i)–(v)) | certified | 1, 3, 4, 5, 7 |
| `abramovich-hassett2011` | Abramovich–Hassett, EMS Ser. Congr. Rep. 2011 (numbering agrees with arXiv v1) | certified | 2 |
| `alper2013` | Alper, Ann. Inst. Fourier 63 (2013) | certified | good moduli spaces (8 (c), gap) |
| `bergh2017` | Bergh, Compos. Math. 153 (2017); read as arXiv v1 | certified | 9 |
| `bergh-rydh2019` | Bergh–Rydh, arXiv:1905.00872v1 | certified | named only |
| `quek-rydh-weighted-blowups` | Quek–Rydh manuscript (2022-03-29), second author's page | certified | routes of D2, D3 |
| `wlodarczyk2025-torus-actions` | Włodarczyk, arXiv:2203.03090v4 | certified | named only |
| `wlodarczyk2023` | Włodarczyk, Oberwolfach Semin. 50 (2023) | uncertified | named only |
| `olsson2016` | Olsson, AMS Colloq. Publ. 62, §10.2.7 | uncertified | attribution of `𝒫roj` |
| `mumford-fogarty-kirwan1994` | GIT, Definition 0.6, Theorem 1.1, Amplification 1.3 | uncertified | attribution (D9) |

Bergh's journal numbering was not compared with arXiv v1: the design cites the arXiv version.
Unpublished works (Quek–Rydh, Bergh–Rydh, Włodarczyk 2025) support no target statement; Quek–Rydh is
cited only for the short routes of D2 and D3, whose proofs the design writes out.

## Risks

1. **No stacks at the pins.** SchemeAndStackFoundations Layer 1 specifies algebraic stacks,
   quotient stacks, root stacks and coarse spaces; none is in Mathlib or Tau Ceti. Every stack
   statement here is README-only until that layer is built, and `Suggested.lean` is thin (H1–H4).
   This is the main risk to the acceptance test, not to the plan.
2. **Algebras over a stack base.** Relative Spec exists only over schemes. D1 needs either `𝒫roj`
   over a stack built by smooth descent from the scheme case (1 (d) gives the descent datum;
   SchemeAndStackFoundations §1.18 gives descent of stacks) or a gap asking §1.22 for affine morphisms
   of algebraic stacks. The design must choose one and say so.
3. **Good moduli spaces are unowned.** 8 (c), (f) need Alper's notion and the quotient of an affine
   scheme by a diagonalizable group; SchemeAndStackFoundations §1.22a has the ingredients but not
   the definition. Gap on §1.22a; 1 (f) can avoid it through Keel–Mori (§1.23).
4. **Sheaf-level integral closure.** IntegralClosureOfIdealsAndReductionsPartII proposes, but nobody
   has filed, a Part III owning integral closures on schemes and normalized blow-ups. This roadmap
   owns only the graded-subalgebra case (3 (e)); if that Part III is filed first, 3 (e) moves there.
5. **Size and depth of Layer 9.** Bergh's proof is long (43 pages on arXiv) and needs blow-ups of
   stacks in smooth centres, strict transforms of divisors on stacks and root stacks over stack
   bases. If the design is too large, Layer 9 (and possibly Layer 8) is the natural cut to a Part II.
6. **Statements without proof in the sources.** AH §1.5 (substacks cyclotomic), AH's remarks after
   Definition 2.1.1 and ATW §3.4 (coarse space) assert without proof; D2 replaces the last two by
   1 (f) with its own proof, and the first stays an obligation. AH Lemma 2.3.6 and the remark after
   Lemma 2.3.4 quote Abramovich–Olsson–Vistoli, which is not in the manifest; if the design proves
   them it may need that text.
7. **Two plans of toric schemes over a ring.** WeilConjectures §6.2 and ShimuraCompactifications
   §0.16 (both on main) plan the same object; Tau Ceti has it over ℂ only. This roadmap cites the
   earlier, WeilConjectures §6.2; the duplication is for the board, not this design.
8. **Generality claims of D4 and Layer 8.** That the charts and root-stack statements hold over any
   base, and which items of Layer 8 survive over a ring, is argued here, not printed; the design
   checks each item (DM-ness and the valuative items keep their hypotheses).
9. **Weighted toroidal blow-ups have no owner** (Scope). Not a risk to this design, but consumers of
   logarithmic resolution will need a later Part II.
