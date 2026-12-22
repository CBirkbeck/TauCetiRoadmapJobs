Verdict: design
Name: ToricLogarithmicAndTropicalGeometryDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap, as filed (board issue #41468; the whole filed text is
`packages/ToricLogarithmicAndTropicalGeometryDictionary/filed.md`). It states definitions in the
generality the cited research papers need, and with each definition a few checks: computed values,
degenerate cases, agreement with a familiar notion, non-examples. It states nothing else. A theorem
that a definition needs before it makes sense (that a quotient is a Deligne–Mumford stack, that open
gluing data glue, that a weight function is independent of the model) is a cited remark with a
locator, not a target.

The filed text has 26 definitions in four layers. None is owned by a roadmap on main, by an open
roadmap pull request, or by a board package (see the report for the searches). Several notions that
the filed Needs lines place elsewhere are owned by nobody, and get sections of their own here, as the
filed rule "No gaps" asks: stacky fans, Cox presentations with the sheafification of graded modules,
the local monodromy of an integral tropical manifold, log structures on algebraic stacks, Artin fans,
log curves, the tropicalization of an fs log scheme, superforms, weighted polyhedral currents,
δ-forms on Berkovich spaces (split from the filed δ-form), and weight functions with
Kontsevich–Soibelman skeleta. That gives 37 sections. The filed four layers become eight, each named
by its mathematics; within a layer the order is the order of construction.

- **Layer 1: toric stacks and their Frobenius morphisms.**
  - 1.1 Stacky fans and their morphisms (supporting).
  - 1.2 Toric stacks.
  - 1.3 Toric Frobenius morphisms.
  - 1.4 Fantastacks and toric Deligne–Mumford stacks.
- **Layer 2: Cox presentations and virtual resolutions.**
  - 2.1 Cox presentations, irrelevant ideals and the sheafification of graded modules (supporting).
  - 2.2 Virtual resolutions.
- **Layer 3: fan rings and integral tropical manifolds.**
  - 3.1 The monoid ring of a fan.
  - 3.2 Fan structures and integral tropical manifolds.
  - 3.3 Local monodromy of an integral tropical manifold (supporting).
  - 3.4 Multivalued piecewise linear functions and polarizations.
  - 3.5 Positive integral tropical manifolds.
  - 3.6 Monodromy polytopes.
  - 3.7 Simple and strongly simple integral tropical manifolds.
- **Layer 4: maximally degenerate Calabi–Yau spaces and their smoothings.**
  - 4.1 Open gluing data.
  - 4.2 Maximally degenerate Calabi–Yau spaces.
  - 4.3 Slab functions.
  - 4.4 Local models of toric degenerations.
- **Layer 5: log algebraic stacks, log curves and tropicalization.**
  - 5.1 Log structures on algebraic stacks (supporting).
  - 5.2 Artin fans (supporting).
  - 5.3 Log curves (supporting).
  - 5.4 The tropicalization of an fs log scheme or stack (supporting).
  - 5.5 Families of tropical maps and their types.
- **Layer 6: punctured maps and their moduli.**
  - 6.1 Punctured log curves.
  - 6.2 Punctured maps.
  - 6.3 Contact orders.
  - 6.4 Basic monoids and basic punctured maps.
  - 6.5 Logarithmic stable maps.
  - 6.6 Moduli stacks of punctured maps.
- **Layer 7: superforms, supercurrents and δ-forms on tropical spaces.**
  - 7.1 Superforms on open sets of ℝ^r and on piecewise linear spaces (supporting).
  - 7.2 Weighted polyhedral spaces and polyhedral currents (supporting).
  - 7.3 Supercurrents.
  - 7.4 δ-forms on tropical spaces.
  - 7.5 The wedge product of δ-forms.
- **Layer 8: δ-forms on Berkovich spaces and skeleta.**
  - 8.1 δ-forms on Berkovich analytic spaces.
  - 8.2 The integral of a δ-form.
  - 8.3 Weight functions and Kontsevich–Soibelman skeleta (supporting).
  - 8.4 The essential skeleton.

Dependencies across layers. Layer 2 uses 1.1–1.2. Layer 4 uses Layer 3. Layer 6 uses Layer 5. 8.1 uses
7.1–7.5. Layers 1–2, 3–4, 5–6 and 7–8 are otherwise independent of each other, so the design can be
written and reviewed in four blocks. 8.3–8.4 use none of 7.x–8.2.

### Already planned (cited, not restated)

1. **Toric schemes of fans over any ring.** WeilConjectures §6.2 owns `X(Σ, R)`, its base change,
   functoriality in lattice maps, and the smoothness and properness criteria. Tau Ceti has the fan
   carrier `TauCeti.Toric.Fan`, its morphisms `TauCeti.Toric.FanHom` and the scheme
   `Fan.algebraicRealization` with the functor `FanCat ⥤ Scheme`.
2. **Toric power maps of toric schemes.** AnalyticToricGeometryPartII §1.3 owns `φ_q` on `X_{Σ,A}`
   (χ^u ↦ χ^{qu}, coefficients fixed), with `φ_1 = id`, `φ_q ∘ φ_r = φ_{qr}`, and the comparison
   with relative Frobenius in characteristic p; Tau Ceti has `Fan.nsmulHom q` with
   `nsmulHom_one` and `nsmulHom_mul`. 1.3 extends these to toric stacks; it does not redefine them on
   schemes.
3. **Diagonalizable groups and quotients by them.** GroupSchemesOverABase §§1.1, 1.4 owns `D_S(M)`
   and kernels `ker D(φ) = D(M ⧸ φ.range)`; WeightedBlowUps §§0.2–0.3 owns gradings, actions and
   quotients of affine schemes by diagonalizable groups; WeightedBlowUps §§7.1–7.2 owns the
   multi-weighted blow-up `[(𝔸^{Σ_𝔞(1)} ∖ V(J_Σ))/D(ℤ^{E(𝔞)})]`, an instance of 1.2 (Checks there).
4. **Stacks.** SchemeAndStackFoundations owns stacks in groupoids (§1.18), algebraic and
   Deligne–Mumford stacks (§1.19), inertia (§1.20), quotient stacks and root stacks (§1.21),
   quasi-coherent modules on stacks (§1.22), coarse moduli spaces, Keel–Mori and tame stacks (§1.23).
5. **Cox rings in general.** MinimalModelProgramDictionary §5.1 (open pull request #6482) owns Cox
   sheaves and Cox rings of normal schemes with finitely generated class group. 2.1 states only the
   toric Cox presentation that a virtual resolution needs and compares it with §5.1 in a cited remark
   (Cox's theorem).
6. **Graded sheafification on projective space.** GroebnerGeometry §§4.9–4.10 owns graded free
   resolutions over a standard graded polynomial ring and sheafification on `ℙᴺ`. 2.1 is the
   multigraded toric generalization and cites §4.10 as its ℙᴺ case.
7. **Polyhedral complexes and integral-affine bases.** ScatteringDiagrams §1.1 owns rational
   polyhedra and finite polyhedral complexes allowing lineality, and *toFan*/*ofFan*; §1.5 owns the
   *IntegralAffinePolyhedralBase* (a polyhedral decomposition, a codimension-two discriminant `Δ`, an
   integral-affine atlas on `B ∖ Δ`), with the tangent lattice local system, the developing map and
   holonomy. ConeComplexesAndSubdivisions §9.1 owns finite lattice polytopal complexes (abstract
   gluings of lattice polytopes). Open pull request #7296 adds ScatteringDiagrams §1.6 (facet maps) and
   §1.7 (reconstruction of the affine structure from facet maps); it does not define fan structures.
   3.2 states the integral tropical manifold as additional data on these carriers and cites §1.5 for
   the affine structure it induces.
8. **Slab algebras.** ScatteringDiagrams §4.4 owns the *SlabAlgebra* `S[Λ_b][X, Y]/(XY − q)` with
   `q_b = z^{κ_b} f_b`; §6.3 is the focus-focus worked example. 4.3 cites both for its local check.
9. **Log structures on schemes.** CrystallineCohomology Layer CR.5:log-algebra owns monoids, prelog
   rings, étale log structures, charts, characteristic monoids (.1), strict, integral, Kummer morphisms
   and fs fibre products (.2), log smoothness and Kato's chart criterion (.3), divisorial log structures
   and log regularity (.4).
10. **Toric monoids, Kato fans and cone complexes of toroidal schemes.** ToroidalEmbeddings owns toric
    monoids (§0.1), the affine toric log schemes `A_P` (§1.1), Kato fans and the cone complex `Σ_X` of a
    toroidal scheme (§§3.2–3.4) and the generalized cone complex of a log regular pair (§8.1).
    ConeComplexesAndSubdivisions owns cone complexes (§1.1), lattice alterations (§2.4), conewise
    linear and convex functions (§4.1) and generalized cone complexes (§6.1).
11. **Metric graphs, tropicalization and tropical weights.** TropicalAndBerkovichArithmetic owns
    Berkovich analytification (§0.22), metric graphs with loops and vertex genus (§3.1), torus and
    extended tropicalization (§4.1), and weighted tropical cycles with balancing (§4.4).
12. **Models and skeleta over a complete discrete valuation ring.** NormalizedLinksAndModelFunctions
    (open pull request #4796) owns models and their generic fibres (§2.4), dual complexes of strict
    normal crossings divisors (§5.1) and skeleta of sncd-models with their retractions (§5.4). Its
    scope section explicitly leaves weight functions and the Kontsevich–Soibelman skeleton (Mustaţă–
    Nicaise §§4–6) to "roadmaps on these subjects": 8.3–8.4 are that roadmap.
13. **Discrepancies and dlt modifications.** LogCalabiYauPairs §2.2 and MinimalModelProgramDictionary
    §0.3 own discrepancies; MinimalModelProgramDictionary §3.2 owns dlt modifications.
14. **Stable maps.** AlgebraicGromovWittenTheory §3.1 (open pull request #1998) owns the stack
    `MbarMap g n X β` of stable maps to a projective variety over a field. Its scope excludes relative
    pairs and logarithmic maps, which Layer 6 supplies.
15. **Test functions and distributions.** Mathlib owns `TestFunction` (`𝓓^{n}(Ω, F)` with its LF
    topology) and `Distribution`; GeometricCurrents G1 transports them to test forms and currents.
    7.1 and 7.3 follow the same pattern for bigraded test superforms.

### Homonyms

- SymplecticFieldTheory §1.2 owns *stable punctured maps*: pseudoholomorphic curves with punctures
  asymptotic to Reeb orbits (cited by EmbeddedContactHomologyDictionary). They are not the punctured
  log maps of Layer 6; the design says so in 6.2.
- HabiroCohomologyFoundationsPartII and other roadmaps use "toric Frobenius" for the Frobenius lift
  `x ↦ x^p` of a δ-ring. It is the same monomial map on a torus chart, but in another role; 1.3 is the
  endomorphism of a toric stack for every ℓ ≥ 1.
- "Slab" in ScatteringDiagrams is a codimension-one wall with a non-unit label; the slab functions of
  4.3 are the functions `f_{vρ}` on the strata of the central fibre whose local equations those
  labels are.

### Corrections to the filed Needs lines

A design that copies the filed Needs lines would cite sections that do not contain what is cited.

- "Stacky fan (ConeComplexesAndSubdivisions unit after §2.4)": ConeComplexesAndSubdivisions has no
  stacky fans (§2.4 is lattice alterations), and WeightedBlowUps' triage records that stacky fans have
  no owner. 1.1 states them.
- "Quotient stack (SchemeAndStackFoundations §§1.13–1.23)": quotient stacks are §1.21;
  Deligne–Mumford stacks §1.19; coarse moduli spaces and Keel–Mori §1.23.
- "WeightedBlowUps (pr 4787)": WeightedBlowUps is now on main.
- "Cox ring (MinimalModelProgram, proposed; toric case here)": the owner is
  MinimalModelProgramDictionary §5.1 (open pull request #6482).
- "SchemeAndStackFoundations §§1.5–1.6 (gluing and quotients)" for the central fibre: §§1.5–1.6 are
  quotients of algebraic spaces by étale equivalence relations. Gluing schemes along open immersions
  is Mathlib's `AlgebraicGeometry.Scheme.GlueData`; 4.2 cites it.
- "PolyhedralAndCubicalComplexes (proposed; polyhedral complexes)": PolyhedralAndCubicalComplexesDictionary
  (open pull request #6414) owns metric polyhedral complexes in the sense of Bridson–Haefliger, not
  integral polyhedral complexes. The carriers are ScatteringDiagrams §§1.1, 1.5 and
  ConeComplexesAndSubdivisions §9.1.
- "LogCalabiYauPairs (integral affine structures on dual complexes)": LogCalabiYauPairs §6.4 is the
  integral affine structure of the tropicalisation of a cycle pair of a surface; it is an instance in a
  check of 3.2, not a supplier of the general notion.
- "Log curve (planned at CrystallineCohomology CR.5:log-algebra.3 by another assignment)":
  CR.5:log-algebra.3 is log smoothness; no roadmap plans log curves (LogCalabiYauPairs' scope excludes
  them; AnabelianGeometryAndNonabelianChabauty uses only stable log curves pulled back from the moduli
  of stable curves). 5.3 states them.
- "Artin fan (planned at ToroidalEmbeddings §8.1)": ToroidalEmbeddings §8.1 is the generalized cone
  complex of a log regular pair, and its scope section lists Artin fans as outside it. 5.2 states them.
- "Tropicalization of a log scheme (another list entry)": no filed entry defines it. 5.4 states it,
  citing ToroidalEmbeddings §§3.4, 8.1 for the toroidal and log regular cases.
- "Punctured map (LogarithmicGromovWittenTheory)": no such roadmap exists; the owner is 6.2 here.
- "Monodromy of an integral affine structure" (Needs of positivity, monodromy polytopes, open gluing
  data): ScatteringDiagrams §1.5 owns holonomy of an integral-affine base, but not the Gross–Siebert
  invariants `κ_{ωρ}`, `m^ρ_{vv′}`, `n^{σσ′}_ω`. 3.3 states them.
- "Superform", "Polyhedral weight", "Piecewise linear space", "Polyhedral current", "Balancing
  condition": no roadmap states superforms or polyhedral supercurrents. TropicalAndBerkovichArithmetic
  §4.4 owns balancing of weighted tropical cycles in `N_ℝ`; 7.1–7.2 state the rest.
- "DifferentialGeometry (forms, Stokes)" and "GeometricCurrents (currents on ℝⁿ)": superforms are
  sections of `Λ^p ⊗ Λ^q` of the dual space, not differential forms; both roadmaps are cited only for
  Stokes' theorem on ℝ^r and for the LF-topology pattern of G1.
- "MinimalModelProgram (Dlt modification)": MinimalModelProgramDictionary §3.2.

### Boundaries

As filed, left out: the reconstruction theorem and the consistency of wall structures; algebraicity,
obstruction theories, virtual classes and gluing formulas for punctured maps; the Mustaţă–Nicaise and
Nicaise–Xu theorems; Chow rings, K-theory and derived categories of toric stacks. Also left out, as
theorems a definition does not need: Geraschenko–Satriano's intrinsic characterization of toric
stacks; that `X₀(B, P, s)` exists and depends only on the cohomology class of `s`; that a slab-function
log structure is log smooth off `Z`; that `M(X/S, β)` is an algebraic stack; that the integral of a
δ-form is independent of charts; that the weight function is well defined and the essential skeleton
is a birational invariant. Each is a cited remark with its locator.

## Final targets

Section numbers are proposals for the design. Every section has its own *Needs* line and its checks.
Each filed check was verified during triage. A filed check that is false or imprecise is corrected
below, and the correction is a check of its own; no filed check is empty.

**Generality decisions** (each a final target beside the filed form, which stays a target as filed):

1. **Toric stacks over any base (1.2).** Geraschenko–Satriano work over an algebraically closed field
   (Toric stacks I, Remark 1.2, which notes that a stacky fan defines a toric stack over any base). 1.2
   defines `X_{Σ,β}` over any ring, from WeilConjectures §6.2's `X(Σ, R)` and GroupSchemesOverABase
   §1.4's kernel `G_β = D(coker β^*)`, and states the filed field case as a special case.
   Non-strict stacky fans (β to a finitely generated abelian group, Definitions 2.15–2.16) are
   included: they give the Borisov–Chen–Smith stacks with torsion in N.
2. **Toric Deligne–Mumford stacks (1.4).** Defined as Borisov–Chen–Smith do (§3), with N a finitely
   generated abelian group, Σ simplicial with rays spanning `N_ℚ`, and `b_i ∈ N` on the rays, but over
   any base ring. Over ℂ, Proposition 3.2 (Deligne–Mumford) and Proposition 3.7 (coarse space `X(Σ)`)
   are cited remarks. The filed "toric stack of the associated Geraschenko–Satriano stacky fan" is the
   fantastack `F_{Σ,β}` (Toric stacks I, Definition 4.1) when N is free, and a non-strict toric stack
   otherwise. On the checker's note: the BCS stack is locally `[𝔸^σ/(N_σ/N′_σ)]` with
   `N′_σ = ⊕_{ρ∈σ} ℤ b_ρ`, a lattice alteration (ConeComplexesAndSubdivisions §2.4) for which every
   cone is regular; a lattice alteration with singular altered cones does not give a BCS stack. Such
   stacks (singular charts, finite stabilizers) are toric stacks in the sense of 1.2 and the design
   says so in a remark, instead of the filed sentence.
3. **Virtual resolutions on Cox presentations (2.2).** Berkesch–Erman–Smith (Definition 1.1) state it
   for smooth projective toric varieties; Hanlon–Hicks–Lazarev use it for smooth projective toric
   varieties and for toric stacks covered by smooth stacky charts. 2.1 defines a *Cox presentation*
   `(S, B, G)`: `S = R[x_ρ : ρ ∈ Σ(1)] ⊗ R[M′]` graded by the character group of a diagonalizable `G`,
   with the Laurent factor `R[M′]` for a torus factor, and `B` the irrelevant ideal. 2.2 defines virtual
   resolutions of graded modules over any Cox presentation. This settles the checker's note: for
   `X = 𝔾_m`, `Σ(1) = ∅`, `S = R[t, t⁻¹]` and `B = S`, so every graded free complex whose
   sheafification is exact is a virtual resolution. The filed polynomial form is the case without torus
   factor.
4. **Fan rings of fans with lineality (3.1).** Chan–Leung–Ma (§2.3) apply `ℂ[Σ]` to localized fans
   `τ^{−1}Σ_v`, whose cones are convex but not strictly convex. 3.1 allows cones with lineality and any
   commutative ring R; the strictly convex case is the filed one.
5. **Integral tropical manifolds with boundary and unbounded cells (3.2).** As in Gross–Siebert, *From
   real affine geometry to complex geometry* (GS-F), Definition 1.2: cells may be unbounded, B may have
   boundary, and fan structures are given only at vertices; the fan structures along other cells are
   the induced ones (Definition 1.1 and the paragraph after it). The filed "fan structure along every
   cell, with equivalent induced fan structures" is equivalent and is stated as a check.
6. **Supercurrents and δ-forms on tropical spaces (7.3–7.4).** Mihatsch defines δ-forms on tropical
   spaces (weighted piecewise linear spaces with a sheaf of linear functions, §2, Definitions 2.34 and
   2.41) and on boundaryless Berkovich analytic spaces (§4, Definition 4.2). These are the general
   settings; ℝ^r with Lagerberg's forms is the case of one polyhedron of weight one.
7. **The integral of a δ-form (8.2), corrected.** The filed definition sums only over maximal cells.
   The checker is right: a δ-form of bidegree (n, n) can carry components supported on cells of lower
   dimension (a smooth (n − c, n − c)-form times the current of a codimension-c polyhedron). 8.2
   defines the integral as the value of the δ-current on the constant function 1 (Gubler–Künnemann
   Definition 5.8; Mihatsch Definition 4.10), so that every cell contributes in the dimension that
   matches its form.
8. **The weight function, corrected normalization (8.3).** Mustaţă–Nicaise (4.2.3) and Nicaise–Xu
   (3.2.1) take `μ_E` to be the order along E of ω as a rational section of
   `ω_{𝒳/R}^{⊗m}(m·𝒳_{k,red})`, so that `wt_ω(x_E) = μ_E/N_E = v_{x_E}(div_𝒳(ω) + m(𝒳_k)_red)`. The
   filed bundle `(ω_{𝒳/R}(𝒳_{k,red} − 𝒳_k))^{⊗m}` gives `μ_E/N_E − m`, which differs by the constant
   m. Skeleta are unchanged, but values are not: in filed Check 3 the value at the vertices is `m`
   (1 for a 1-form), not 0. 8.3 uses the source normalization and records the other as a remark.
   Mustaţă–Nicaise define the weight function over any complete discretely valued field K
   (for the extension to all of `X^an` they need residue characteristic zero or curves); 8.3 states the
   divisorial definition in that generality and the filed k((t)), char k = 0, setting where it is
   extended.

### Layer 1: toric stacks and their Frobenius morphisms

**1.1 Stacky fans and their morphisms (supporting).** A stacky fan is a pair (Σ, β) of a fan Σ on a
lattice L (Tau Ceti `TauCeti.Toric.Fan`) and a homomorphism β : L → N to a lattice with finite
cokernel; a non-strict stacky fan allows N any finitely generated abelian group and any cokernel. A
morphism (Σ, β) → (Σ′, β′) is a pair Φ : L → L′, φ : N → N′ with β′Φ = φβ and Φ(σ) inside a cone of Σ′
for every σ ∈ Σ. Source: Toric stacks I, Definitions 2.4, 2.15, 3.2. *Needs:* Tau Ceti
`TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom`.
Checks: (Σ, id_N) is a stacky fan for every fan Σ on N; composition of morphisms is a morphism;
β : ℤ → ℤ, multiplication by 0, is not a stacky fan (infinite cokernel) but is non-strict.

**1.2 Toric stacks.** For a stacky fan (Σ, β) and a ring R, `X_{Σ,β}(R) = [X(Σ, R)/G_β]`, with
`G_β = ker(T_L → T_N) = D(coker β^*)` acting through `T_L`, and torus `T_N = T_L/G_β`; for a non-strict
stacky fan `G_β` is the diagonalizable group of Toric stacks I, Definition 2.14. Toric morphisms are
those induced by morphisms of stacky fans. Toric stacks may be non-separated and have non-finite
stabilizers. Sources: Toric stacks I, Definitions 2.5, 2.16, 3.1, Remark 1.2; Hanlon–Hicks–Lazarev
§2.2. *Needs:* 1.1; WeilConjectures §6.2; GroupSchemesOverABase §§1.1, 1.4; WeightedBlowUps §§0.2–0.3;
SchemeAndStackFoundations §§1.19, 1.21.
Checks (all filed, all true):
- β = id_N: G_β is trivial and `X_{Σ,id}` is the toric scheme `X(Σ, R)` (Toric stacks I, Example 2.6).
- L = ℤ^{n+1}, Σ the proper faces of the orthant, β the quotient by ℤ(1, …, 1): `X_Σ = 𝔸^{n+1} ∖ 0`,
  `G_β` the diagonal 𝔾_m, the stack is ℙⁿ.
- L = ℤ, N = 0, Σ the ray: Θ = [𝔸¹/𝔾_m], whose point 0 has stabilizer 𝔾_m.
- Added: the non-separated line (Toric stacks I, Example 2.12) is a toric stack that is a scheme but not
  separated; WeightedBlowUps §7.1's multi-weighted blow-up is `X_{Σ̂, β}` for the fan Σ̂ of faces of the
  orthant indexed by `Σ_𝔞(1)` and `β(e_ρ) = b_ρ u_ρ`.

**1.3 Toric Frobenius morphisms.** For a stacky fan (Σ, β) and an integer ℓ ≥ 1, `F_ℓ` is the toric
endomorphism of `X_{Σ,β}` induced by the morphism of stacky fans (ℓ·, ℓ·). On a chart
`Spec R[σ^∨ ∩ M]` it is χ^m ↦ χ^{ℓm}, coefficients fixed; on the torus t ↦ t^ℓ. Over a ring of
characteristic p with ℓ = p it is the relative Frobenius of the 𝔽_p-structure on the charts, not the
absolute Frobenius. Sources: Hanlon–Hicks–Lazarev §5; on toric schemes AnalyticToricGeometryPartII §1.3.
*Needs:* 1.1–1.2; AnalyticToricGeometryPartII §1.3; Tau Ceti `Fan.nsmulHom`.
Checks (filed, true): on 𝔾_m, `F_ℓ` is t ↦ t^ℓ, finite flat of degree ℓ; on ℙⁿ, of degree ℓⁿ;
`F_ℓ ∘ F_m = F_{ℓm}`, `F_1 = id` (from `nsmulHom_one`, `nsmulHom_mul`); on the root stack
[𝔸¹/μ_m] (L = N = ℤ, β = m), `F_m` is x ↦ x^m on 𝔸¹ and ζ ↦ ζ^m = 1 on `G_β = μ_m`, so it is
trivial on the stabilizer at 0; over 𝔽_p, `F_p` on 𝔸ⁿ is x_i ↦ x_i^p. Added: on a toric scheme
(β = id) `F_ℓ` is AnalyticToricGeometryPartII §1.3's `φ_ℓ`.

**1.4 Fantastacks and toric Deligne–Mumford stacks.** For a fan Σ on a lattice N and β : ℤⁿ → N with
finite cokernel such that every ray of Σ contains some β(e_i) and every β(e_i) lies in |Σ|, the
fantastack `F_{Σ,β} = X_{Σ̂,β}`, with Σ̂ the fan on ℤⁿ generated by the cones
`σ̂ = cone{e_i : β(e_i) ∈ σ}`, equal to `[(𝔸ⁿ ∖ V(J_Σ))/D(coker β^*)]` (Toric stacks I, Definition 4.1,
Remarks 4.2–4.3). A stacky fan in the sense of Borisov–Chen–Smith is (N, Σ, β) with N finitely
generated, Σ simplicial in `N_ℚ` with rays ρ_1, …, ρ_n spanning `N_ℚ`, and `β(e_i) = b_i` with `b̄_i`
on ρ_i; the toric Deligne–Mumford stack is `[Z_Σ/G_Σ]`, `Z_Σ = 𝔸ⁿ ∖ V(J_Σ)`,
`G_Σ = D(DG(β))` with DG(β) the Gale dual (BCS §3). Over ℂ it is Deligne–Mumford (BCS Proposition 3.2)
with coarse space the simplicial toric variety X(Σ) (BCS Proposition 3.7), cited remarks. Over a base
ring its stabilizers are finite diagonalizable, and it is Deligne–Mumford where their orders are
invertible, a cited remark. *Needs:* 1.2; ConeComplexesAndSubdivisions §2.4;
SchemeAndStackFoundations §§1.19, 1.23.
Checks: ℙ(1, 2) with N = ℤ, b_1 = 2, b_2 = −1: `G_Σ = 𝔾_m` acting with weights (1, 2) on 𝔸² ∖ 0, and
[0 : 1] has stabilizer μ_2 (filed, true); N = ℤ, Σ the ray, b_1 = m: [𝔸¹/μ_m], the root stack of order
m along 0, coarse space 𝔸¹ (filed, true); Σ smooth, N free and b_i primitive: the stack is X(Σ) (Cox's
quotient) with trivial stabilizers (filed; true under "N free", which the filed check omits);
added from BCS Example 3.5: N = ℤ ⊕ ℤ/2 gives a μ_2-gerbe, a non-strict toric stack.

### Layer 2: Cox presentations and virtual resolutions

**2.1 Cox presentations, irrelevant ideals and sheafification (supporting).** For a fan Σ on N whose
rays span a saturated sublattice with complement M′ (a torus factor), the Cox presentation is
`S = R[x_ρ : ρ ∈ Σ(1)] ⊗ R[M′^*]`, graded by the character group of
`G = ker(D(ℤ^{Σ(1)} ⊕ M′) → T_N)`, with irrelevant ideal `B = (x^σ̂ : σ maximal)`, `x^σ̂ = ∏_{ρ∉σ} x_ρ`
(the `J_Σ` of WeightedBlowUps §7.1). More generally, every fantastack of 1.4 has the Cox presentation
(R[x_1, …, x_n], J_Σ, D(coker β^*)). A graded S-module M sheafifies to the quasi-coherent sheaf `M̃`
on `[(Spec S ∖ V(B))/G]` by descent (WeightedBlowUps §0.3, SchemeAndStackFoundations §1.22), pushed to
X(Σ, R) when the stack is X itself. A module is B-torsion when each element is killed by a power of B.
*Needs:* 1.2, 1.4; WeightedBlowUps §§0.2–0.3, 7.1; SchemeAndStackFoundations §1.22; GroebnerGeometry
§4.10; MinimalModelProgramDictionary §5.1.
Checks: for ℙⁿ, S = R[x_0, …, x_n] standard graded and B = (x_0, …, x_n), and sheafification is
GroebnerGeometry §4.10's; for 𝔾_m, S = R[t, t^{−1}], B = S and every module has nonzero
sheafification unless it is zero; agreement with MinimalModelProgramDictionary §5.1's Cox ring for a
smooth toric variety over an algebraically closed field without torus factor is Cox's theorem
(Cox, *The homogeneous coordinate ring of a toric variety*, Proposition 1.1, Theorem 2.1 and Proposition 3.1, over ℂ with rays spanning N_ℝ), a cited remark.

**2.2 Virtual resolutions.** For a Cox presentation (S, B, G) and a finitely generated graded S-module
M, a virtual resolution of M is a complex `F_0 ← F_1 ← ⋯ ← F_n ← 0` of finitely generated graded free
S-modules whose sheafification is a locally free resolution of `M̃`; equivalently, `H_i(F)` is
B-torsion for i > 0 and `H_0(F)~ ≅ M̃` compatibly with the augmentation. Its length is the largest i with
`F_i ≠ 0`. Sources: Berkesch–Erman–Smith Definition 1.1; Hanlon–Hicks–Lazarev §1 (Corollary C).
*Needs:* 2.1.
Checks: a graded free resolution of M is a virtual resolution (filed, true); on ℙⁿ the Koszul complex
on x_0, …, x_n has H_0 = S/B and no higher homology, so it is a virtual resolution of M = 0 (filed,
true: a virtual resolution need not resolve M as a module); S/B^k is B-torsion, so the zero complex is
a virtual resolution of it, while the complex S in degree 0 is not, because `S̃ = O_X ≠ 0`
(filed; the filed reason "the kernel B of S → S/B is not B-torsion" is replaced by this one).

### Layer 3: fan rings and integral tropical manifolds

**3.1 The monoid ring of a fan.** For a fan Σ of rational polyhedral cones, possibly with lineality,
in `M_ℝ` (M a lattice) and a commutative ring R, `R[Σ]` is the free R-module on `z^p`, `p ∈ |Σ| ∩ M`,
with `z^p z^q = z^{p+q}` if p and q lie in a common cone and 0 otherwise. Sources: Chan–Leung–Ma §2.3
(the ring `ℂ[Σ]`); GS-F Construction 1.17. *Needs:* ScatteringDiagrams §1.1 (conical complexes,
*ofFan*); ToroidalEmbeddings §1.1; Tau Ceti `TauCeti.Toric.Fan`, Mathlib `AddMonoidAlgebra`.
Checks (filed, all true): one cone σ with its faces gives the monoid algebra `R[σ ∩ M]`; the two rays
of ℝ give R[x, y]/(xy); the four quadrants of ℝ² give R[x, y, u, v]/(xu, yv), four planes glued along
four lines; the maps `R[Σ] → R[σ ∩ M]` killing `z^p` for p ∉ σ are ring homomorphisms (if p, q lie in a
common cone τ and p + q ∈ σ, then p, q ∈ σ ∩ τ, a face of τ) and jointly injective. Added: for
`τ^{−1}Σ_v` with lineality space `Λ_τ`, `R[τ^{−1}Σ_v] ≅ R[Λ_τ] ⊗ R[Σ_τ]` (Chan–Leung–Ma §2.3).

**3.2 Fan structures and integral tropical manifolds.** An integral polyhedral complex P is a gluing of
integral convex polyhedra along integral affine face maps, with at most one morphism between two cells
(GS-F §1.1). A fan structure along τ ∈ P is a continuous map `S_τ : U_τ → ℝ^k` on the open star with
`S_τ^{−1}(0) = Int τ`, integral affine submersions on the cells, whose cones form a finite fan `Σ_τ`;
two are equivalent if they differ by an integral linear map (GS-F Definition 1.1). An integral tropical
manifold of dimension n is P with a fan structure `S_v` at every vertex such that `|Σ_v|` is convex with
nonempty interior and, for vertices v, w of τ, the fan structures along τ induced from `S_v` and `S_w`
are equivalent (GS-F Definition 1.2). It carries an integral-affine structure on `B ∖ Δ` for the
discriminant Δ of GS-F §1.1, an *IntegralAffinePolyhedralBase* of ScatteringDiagrams §1.5. *Needs:*
ScatteringDiagrams §§1.1, 1.5; ConeComplexesAndSubdivisions §9.1; Tau Ceti `TauCeti.Toric.Fan`.
Checks: the boundary of a reflexive polytope Δ ⊂ ℝⁿ with its faces, and at a vertex v the projection
along v, whose fan is the normal fan of the facet v^* of the polar polytope, is a compact integral
tropical manifold homeomorphic to S^{n−1} (filed, true; GS I Example 1.18, with Batyrev duality in Example 1.53);
ℝⁿ with the unit cubes and the standard fan structures, Δ = ∅ (filed, true); equivalent fan structures
give the same charts (filed, true); added: the filed form (a fan structure along every cell, with
compatible induced ones) is equivalent to the vertex form.

**3.3 Local monodromy (supporting).** For an edge ω ⊆ ρ, ρ an interior codimension-one cell, the
change of charts around the discriminant gives `T_{ωρ}(m) = m + κ_{ωρ}⟨m, ď_ρ⟩d_ω` with
`κ_{ωρ} ∈ ℤ`; for vertices v, v′ of ρ the monodromy vectors `m^ρ_{vv′} ∈ Λ_ρ`, and dually the vectors
`n^{σσ′}_ω`. Sources: GS-F §1.1, (1.1)–(1.2); GS I §1.5. *Needs:* 3.2; ScatteringDiagrams §1.5
(holonomy). Checks: Δ = ∅ gives `κ_{ωρ} = 0` and all monodromy vectors zero; the focus-focus
singularity of ScatteringDiagrams §6.3 has κ = 1; `m^ρ_{v_+v_−} = κ_{ωρ} d_ω`.

**3.4 Multivalued piecewise linear functions and polarizations.** `MPL_P = PL_P/Aff`, piecewise
integral affine functions in the fan structures modulo integral affine ones; convex and strictly convex
at a vertex as filed; a polarization is a strictly convex section φ. Sources: GS I Definitions
1.43–1.48; GS-F, paragraph after Example 1.14 and Remark 1.15. *Needs:* 3.2;
ConeComplexesAndSubdivisions §4.1; ScatteringDiagrams §1.5.
Checks (filed, true): on ℝⁿ with a complete fan, MPL functions are piecewise linear functions modulo
linear ones and strictly convex ones are strictly convex support functions, which correspond to ample
line bundles on X(Σ) up to the sign convention of ConeComplexesAndSubdivisions §4.1; on the fan of ℙ¹,
max(0, x) is strictly convex and min(0, x) is not convex; affine functions give the zero section and
sums of convex sections are convex.

**3.5 Positive integral tropical manifolds.** κ_{ωρ} ≥ 0 for every bounded edge ω and every interior
codimension-one cell ρ ⊇ ω (GS-F Definition 1.4; GS I Definition 1.54). *Needs:* 3.3.
Check (filed, true): Δ = ∅ gives positivity. Added: the focus-focus base is positive.

**3.6 Monodromy polytopes.** `Δ(ρ) = conv{m^ρ_{vv′} : v′ ∈ ρ}` and its face `Δ_f(τ)`; dually
`Ď(ω)` and `Ď_e(τ)` from the vectors `n`; all well defined up to translation (GS I Definition 1.58;
GS-F (1.3)). *Needs:* 3.3. Checks (filed, true): no monodromy around ρ gives a point; changing the base
vertex translates Δ(ρ) by `−m^ρ_{v_0v_1}`; for a segment ρ, Δ(ρ) = [0, m^ρ_{v_0v_1}].

**3.7 Simple and strongly simple integral tropical manifolds.** GS I Definition 1.60, for cells τ with
1 ≤ dim τ ≤ n − 1: disjoint sets Ω_1, …, Ω_p of edges and R_1, …, R_p of codimension-one cells
(p ≥ 0, possibly empty) with (1) the monodromy vanishes for (e, f) unless e ∈ Ω_i, f ∈ R_i for some i,
(2) Ď_e(τ) and Δ_f(τ) independent of e ∈ Ω_i, f ∈ R_i up to translation, (3) `conv ⋃ Ď_i × {e_i}` and
`conv ⋃ Δ_i × {e_i}` elementary simplices. Strongly simple: Chan–Leung–Ma Definition 2.10. *Needs:*
3.5–3.6. Corrections to the filed wording: condition (1) is an implication, not "exactly when"; the
sets need not be nonempty; the condition is imposed on cells of dimension 1 to n − 1 only.
Checks (filed, true): Δ = ∅ gives p = 0; the standard simplex is elementary and [0, 2] is not; in
dimension 2 a segment of monodromy κ is simple exactly when κ = 1.

### Layer 4: maximally degenerate Calabi–Yau spaces and their smoothings

**4.1 Open gluing data.** PM(τ): piecewise multiplicative functions `Λ_v ∩ |τ^{−1}Σ_v| → R^×`
(equivalently toric automorphisms of `V(τ) = Spec R[τ^{−1}Σ_v]`); open gluing data
`s = (s_{ωτ})` with `s_{ττ} = 1` and `s_{ωρ} = s_{τρ} · s_{ωτ}|_ρ`; cohomologous data; the lifting
condition through `D(s, ρ, v)`. Sources: GS-F Definitions 1.18, 1.20; GS I Definition 2.25;
Chan–Leung–Ma Definitions 2.13, 2.15. *Needs:* 3.1–3.3. Checks (filed, true): s = 1 is open gluing
data; for τ maximal, PM(τ) = Hom(Λ_τ, R^×), the torus of V(τ); coboundaries satisfy the cocycle
condition and "cohomologous" is an equivalence relation.

**4.2 Maximally degenerate Calabi–Yau spaces.** For (B, P) and open gluing data s, `X_0(B, P, s)` is
the colimit of the `V(τ)` along the open embeddings `V(τ) → V(ω)` twisted by `s_{ωτ}^{−1}` (GS-F
Construction 1.17; Chan–Leung–Ma §2.3, analytic version), glued by Mathlib's
`AlgebraicGeometry.Scheme.GlueData`; existence and dependence on the class of s only are cited remarks
(GS I §2.2, Proposition 2.32). *Needs:* 3.1–3.2, 4.1; Mathlib `AlgebraicGeometry.Scheme.GlueData`.
Checks: for B the boundary of conv(e_1, …, e_n, −e_1 − ⋯ − e_n) and s = 1, X_0 is the union of the
coordinate hyperplanes of ℙⁿ (filed, true; the filed "standard reflexive simplex" is made explicit; GS I Example 4.2 is the hypersurface degeneration with this central fibre);
for compact B the components are the projective toric varieties of the maximal cells, meeting along the
strata of common faces (filed, true); cohomologous s give isomorphic X_0 (filed; a cited remark, not a
computed check).

**4.3 Slab functions.** On X_0, the sheaf `LS^+_pre = ⊕_ρ (κ_ρ)_* N_ρ` with `κ_ρ : X_ρ → ℙ^{r_ρ}`
given by Δ(ρ); normalized sections `(f_{vρ})`; the multiplicative condition at codimension-two cells;
the resulting log structure on `X_0 ∖ Z`. Sources: GS I §§3–4; GS-F Definition 1.23 (atlas of a log
smooth structure); Chan–Leung–Ma §2.4. *Needs:* 3.6–3.7, 4.1–4.2; CrystallineCohomology
CR.5:log-algebra.1–3; ScatteringDiagrams §4.4. Checks: Δ = ∅ gives N_ρ trivial and f = 1 normalized,
with the log structure of a toric degeneration (filed, true); the local model xy = t(1 + w) of
ScatteringDiagrams §4.4 with q = t(1 + w) has slab function 1 + w and Z = {w = −1} (filed, true; it is
also ScatteringDiagrams §6.3's focus-focus model); scaling by c ≠ 1 breaks normalization (filed, true).

**4.4 Local models of toric degenerations.** At a point of `X_0 ∖ Z` in V(v): `Spec R[P_v] → Spec R[q]`
with `P_v` the integral points of the cone over the graph of φ_v; at a point of Z in the stratum of τ:
`Spec R[P_{τ,x}] → Spec R[q]`, `P_{τ,x} = {(m, a_0, …, a_l) : a_i ≥ ψ_{x,i}(m)}`; the k-th order
thickening over `R[q]/(q^{k+1})` with its divisorial log structure. Source: Chan–Leung–Ma §2.4.
*Needs:* 3.4, 3.7, 4.2–4.3; CrystallineCohomology CR.5:log-algebra.4.
Checks (filed, true): B = ℝ, unit intervals, φ = max(0, m) near the vertex: P_v is generated by
(−1, 0), (1, 1), (0, 1) and the model is R[x, y, q]/(xy − q); over q ≠ 0 the model at a point of
X_0 ∖ Z is a torus (q = z^{(0,1)} is interior in the cone); the 0-th order thickening is the chart V(v)
with its log structure.

### Layer 5: log algebraic stacks, log curves and tropicalization

**5.1 Log structures on algebraic stacks (supporting).** Fine and fs log structures on an algebraic
stack on its lisse-étale (equivalently, for Deligne–Mumford stacks, étale) site, with characteristic
monoids, strict morphisms and fs fibre products; Olsson's stack `Log_S` of fine log structures, cited
for its algebraicity. Sources: Olsson, *Logarithmic geometry and algebraic stacks* (Ann. Sci. ÉNS 2003,
§§3, 5; recorded uncertified); Abramovich–Wise §1.5. *Needs:* CrystallineCohomology CR.5:log-algebra.1–2;
SchemeAndStackFoundations §§1.18–1.19. Checks: on a scheme it is CR.5:log-algebra.1's log structure;
[𝔸¹/𝔾_m] with the divisorial log structure of 0 has characteristic monoid ℕ at 0 and 0 elsewhere.

**5.2 Artin fans (supporting).** An Artin cone is a log algebraic stack isomorphic to `[V/T]`, V a
toric variety with its toric log structure and T its torus (a toric stack of 1.2 with `G_β = T`); an
Artin fan is a log algebraic stack with a strict, representable, étale cover by Artin cones; the Artin
fan of a log smooth X is `𝒜_X = π_0(X/Log)`, the relative connected components of the smooth map
`X → Log`, with its morphism `X → 𝒜_X`. Source: Abramovich–Wise §2.3, Definitions 2.2.3, 2.3.2, and
§1.5. *Needs:* 5.1; 1.2; ToroidalEmbeddings §1.1. Checks: [𝔸¹/𝔾_m] is the Artin cone of ℕ and the
Artin fan of (𝔸¹, 0), and of (X, D) for X connected and D a nonempty connected smooth divisor; a
connected scheme over a field k with trivial log structure maps to the open point of `Log`, and its
Artin fan is Spec k.

**5.3 Log curves (supporting).** A pre-stable marked log curve over an fs log scheme W: a proper,
log smooth, integral morphism of fs log schemes C → W with reduced connected one-dimensional fibres and
sections x_i, with `M_C = π^*M_W ⊕ ⊕ x_{i*}ℕ` off the critical locus. F. Kato's local description
(nodes `Q ⊕_ℕ ℕ²`, marked points `Q ⊕ ℕ`) is a cited remark. Source: Gross–Siebert, *Logarithmic
Gromov–Witten invariants* (GS13), Theorem 1.1 (Kato) and Definitions 1.3, 1.5; Kim §3. *Needs:*
CrystallineCohomology CR.5:log-algebra.1–3. Checks: a smooth curve over the trivial log point with
log structure at the marks only; the node xy = t over the standard log point.

**5.4 Tropicalization of an fs log scheme or stack (supporting).** The generalized cone complex Σ(X)
with a cone `Hom(M̄_{X,x̄}, ℝ_{≥0})` for every stratum, glued along generization maps; functorial in
morphisms. Sources: ACGS §2.2 (punctured maps paper); Gross–Siebert, *Intrinsic mirror symmetry* §2.1.
*Needs:* 5.1; ConeComplexesAndSubdivisions §6.1; ToroidalEmbeddings §§3.4, 8.1. Checks: for a
toroidal scheme with Zariski log structure, Σ(X) is ToroidalEmbeddings §3.4's Σ_X; for (𝔸¹, 0) it is
ℝ_{≥0}; for a nodal curve with self-intersection it is a cone with both rays identified (§8.1).

**5.5 Families of tropical maps and their types.** As filed: a graph G with genera, legs and edges,
edge lengths in the dual of a cone ω, maps h_s from the metric graphs `G_s` to Σ(X), integral affine on
edges and legs with slopes u_e, h(v′) − h(v) = ℓ_e(s)u_e; punctured legs are bounded segments; the type
records G, genera, cones and slopes. Sources: ACGS Definitions 2.22, 2.24; GS13 Definition 1.12.
*Needs:* 5.4; TropicalAndBerkovichArithmetic §3.1; ConeComplexesAndSubdivisions §§1.1, 6.1.
Checks (filed, true): to ℝ_{≥0} over a point, one vertex at 0 with legs of slopes c_i ≥ 0; over
ω = ℝ_{≥0}, one edge with ℓ_e(s) = s and slope 2 from h(v_1) = 0 gives h(v_2) = 2s, and the edge is
contracted on the face s = 0.

### Layer 6: punctured maps and their moduli

**6.1 Punctured log curves.** For an fs log scheme Y with `M_Y = M ⊕_{O^×} P`, a puncturing along P is
a fine `M_{Y°} ⊆ M ⊕_{O^×} P^gp` containing `M_Y`, with `α(m) = 0` for every new section (m, p)
(ACGS Definition 2.1); a punctured curve over W is a puncturing of a log curve along its marks (ACGS
Definition 2.11). *Needs:* 5.3. Checks (filed, true): the trivial puncturing is the log curve; over a
base with trivial log structure the only puncturing is trivial (a new section would need α(m) = 0 for a
unit m at a smooth point); at a punctured point over a log point with ghost monoid Q, the ghost stalk is
a submonoid of Q ⊕ ℤ containing Q ⊕ ℕ.

**6.2 Punctured maps.** A punctured map to X → B over W: a punctured curve C° → W with a log morphism
f : C° → X over B; pre-stable when `M_{C°}` is generated by `M_C` and `f^♭(f^*M_X)` (ACGS Definitions 2.6,
2.14, 2.15); stable when the underlying marked map is stable. The filed "papers 2" entry and the filed
"punctured log curve" are combined in 6.1–6.2 without loss. *Needs:* 6.1, 5.2; AlgebraicGromovWittenTheory
§3.1. Checks (filed, true): with no negative elements it is an ordinary log map; for a target with
trivial log structure pre-stability forces the trivial puncturing. Homonym: SymplecticFieldTheory §1.2.

**6.3 Contact orders.** At a marked or punctured point, `u_x : M̄_{X,f(x)} → ℤ` from f^♭ and the
projection Q ⊕ ℤ → ℤ; at a node the edge slope; global contact orders (ACGS Definition 2.18, §2.4).
*Needs:* 6.2, 5.4. Checks (filed, true): z ↦ z^k into (𝔸¹, 0) has contact order k; a mark off the
boundary has contact order 0; −1 is allowed at a puncture and not at a mark.

**6.4 Basic monoids and basic punctured maps.** The basic monoid `Q_τ` of a type, dual to the cone of
tropical maps of that type; basic when `Q_τ → M̄_{W,w}` is an isomorphism at every geometric point
(ACGS Definitions 2.31, 2.33; GS13 Definition 1.20). *Needs:* 5.5, 6.2–6.3. Checks (filed, true): a
smooth domain with trivial target log structure has Q_τ = 0; one node gives Q_τ = ℕ, the standard log
point; basicness is preserved by strict base change.

**6.5 Logarithmic stable maps.** A basic stable log map: a pre-stable log curve with a log morphism to X
over S whose underlying map is stable, with S carrying the basic log structure (GS13 Definitions 1.6,
1.20; Abramovich–Chen §§2–4); Kim's log stable maps to expansions as a remark (Kim §§3–8). *Needs:* 5.3,
6.3–6.4; AlgebraicGromovWittenTheory §3.1. Checks (filed, true): trivial target log structure gives
contact orders zero; z ↦ z^d on ℙ¹ marked at 0 has contact order d; at a smooth point of a boundary
divisor the contact order is the vanishing order of its equation.

**6.6 Moduli stacks of punctured maps.** `M(X/B, β)`: the category fibred in groupoids of basic stable
punctured maps of type β, with its universal curve and basic log structure; the prestable variant for
the Artin fan; algebraicity cited (ACGS §3, Definition 3.8, Theorem 3.10). *Needs:* 6.2–6.4, 5.2;
SchemeAndStackFoundations §1.18; AlgebraicGromovWittenTheory §3.1. Checks: with trivial log structures
and no punctures over a field, the underlying stack is AlgebraicGromovWittenTheory §3.1's `MbarMap`
(filed, true; the log structure is the one of the nodes); pull-back along W′ → W preserves objects, so
it is fibred in groupoids (filed, true).

### Layer 7: superforms, supercurrents and δ-forms on tropical spaces

**7.1 Superforms (supporting).** On an open U ⊆ ℝ^r, (p, q)-superforms are smooth sections of
`Λ^p(ℝ^r)^* ⊗ Λ^q(ℝ^r)^*` with d′, d″ and the wedge product; on a piecewise linear space with a sheaf of
linear functions, superforms are pulled back along local linear charts (Lagerberg §1; Chambert-Loir–
Ducros §§1–2, 4; Gubler, *Forms and currents*, §§2–3; Mihatsch Definitions 2.25, 2.27). Integration of compactly supported (r, r)-forms with
Lagerberg's sign. *Needs:* Mathlib `ExteriorAlgebra`, `ContDiff`, `TestFunction`; DifferentialGeometry
(Stokes on ℝ^r). Checks: d′d′ = d″d″ = 0 and d′d″ = −d″d′; ∫ φ d′x ∧ d″x = ∫ φ dx on ℝ.

**7.2 Weighted polyhedral spaces and polyhedral currents (supporting).** Weights of polyhedra, weighted
pwl spaces, integration currents `[σ, μ]`, polyhedral (super)currents and the balancing condition
(Mihatsch Definitions 2.7–2.13, 2.30; Gubler–Künnemann Definitions 2.3, 2.5). *Needs:* 7.1;
TropicalAndBerkovichArithmetic §4.4; ScatteringDiagrams §1.1. Check: a weighted tropical cycle of
TropicalAndBerkovichArithmetic §4.4 is balanced here exactly when it is balanced there.

**7.3 Supercurrents.** As filed: continuous linear functionals on compactly supported smooth
superforms of the complementary bidegree, for the LF topology; `(dT)(η) = (−1)^{p+q+1}T(dη)`; pushforward
dual to pullback (Lagerberg §1; Gubler–Künnemann Definition 3.2). *Needs:* 7.1–7.2; Mathlib
`TestFunction`, `Distribution`; GeometricCurrents G1 (pattern). Checks (filed, true): `d′[α] = [d′α]` by
Stokes with this sign (verified: both sides equal ∫ d′α ∧ η); integration over a weighted k-polyhedron is
an (r − k, r − k)-supercurrent and `[ℝ^r, 1] = [1]`; d′d′ = 0, d″d″ = 0, d′d″ = −d″d′.

**7.4 δ-forms on tropical spaces.** Polyhedral supercurrents whose d′ and d″ are polyhedral, with
tridegree (p, q, c) and bidegree (p + c, q + c) (Gubler–Künnemann Definition 2.9; Mihatsch Definition
2.41). *Needs:* 7.2–7.3. Checks (filed, true): smooth superforms are δ-forms of tridegree (p, q, 0); the
tropical line with rays −e_1, −e_2, e_1 + e_2 of weight 1 is balanced, giving a δ-form of tridegree
(0, 0, 1), while the two rays −e_1, −e_2 alone are not; `[σ] ∧ α` has bidegree (p + c, q + c).

**7.5 The wedge product of δ-forms.** Bilinear, graded commutative, extending the wedge of superforms
and the stable intersection of weighted polyhedra, with the lattice-index weight (Gubler–Künnemann §2;
Mihatsch §2; Jensen–Yu §2 for stable intersection). *Needs:* 7.4. Checks (filed, true): with
σ = τ = ℝ^r of weight 1 it is the wedge of superforms; lines of directions (1, 0) and (1, 2) meet in a
point of weight |det| = 2; the stable self-intersection of the tropical line is one point of weight 1.

### Layer 8: δ-forms on Berkovich spaces and skeleta

**8.1 δ-forms on Berkovich analytic spaces.** On a good Berkovich analytic space X with ∂X = ∅, the
sheaf of δ-forms glued from pullbacks `trop_f^*γ` along tropical charts, a bigraded sheaf of algebras
containing smooth forms (Mihatsch Definition 4.2; Gubler–Künnemann Definitions 4.4, 4.13 for
analytifications of varieties; Chambert-Loir–Ducros §§6–7 and Gubler, *Forms and currents*, §§4–5, 7, for smooth forms).
*Needs:* 7.4–7.5; TropicalAndBerkovichArithmetic §§0.22, 4.1, 4.4. Check: on `𝔾_m^an` the pullback of a
δ-form on ℝ along trop is a δ-form, and smooth forms are those of codimension 0.

**8.2 The integral of a δ-form.** For a compactly supported δ-form of bidegree (n, n) on a purely
n-dimensional X: the sum over tropical charts with a partition of unity of the δ-currents evaluated on 1,
every polyhedral component of matching dimension contributing (Gubler–Künnemann Definition 5.8;
Mihatsch Definition 4.10). Independence of choices, agreement with Chambert-Loir–Ducros on smooth forms
and the description on a skeleton are cited. *Needs:* 8.1. Checks (filed, true): on `𝔾_m^an`,
`∫ trop^*(φ d′x ∧ d″x) = ∫_ℝ φ dx`; for finitely many k-rational points, `∫ f = Σ_x f(x)`; for t ↦ t²,
`∫ f^*ω = 2∫ω = deg f · ∫ω`. Added (the checker's correction): on a tropical line, the δ-current
`δ_0` at the vertex has bidegree (1, 1) and integral 1 although it vanishes on the open edges.

**8.3 Weight functions and Kontsevich–Soibelman skeleta (supporting).** For X smooth over
K = Frac R, R a complete DVR, and a nonzero rational m-pluricanonical form ω: `wt_ω(x_E) = μ_E/N_E` at
divisorial points of regular models, μ_E as in generality decision 8 (Mustaţă–Nicaise (4.2.3),
Proposition 4.2.4); its extension to `X^an` (Mustaţă–Nicaise §4.4) and `Sk(X, ω)`, the closure of the
ω-essential points ((4.5.1)). *Needs:* NormalizedLinksAndModelFunctions §§2.4, 5.1, 5.4;
TropicalAndBerkovichArithmetic §0.22; LogCalabiYauPairs §2.2. Checks: `wt_{t^aω} = wt_ω + a`,
`wt_{ω^{⊗r}} = r·wt_ω`, so Sk(X, ω) is unchanged (filed Check 1 of 8.4, true in both normalizations).

**8.4 The essential skeleton.** For X connected, smooth and proper over k((t)), char k = 0,
`Sk(X) = ⋃_ω Sk(X, ω)` over nonzero regular pluricanonical forms, equal to Sk(X, Ω) for a volume form
when ω_X is trivial (Mustaţă–Nicaise Definition 4.6.2; Nicaise–Xu §3.3); the dlt description (Nicaise–
Xu) is a cited remark. *Needs:* 8.3; MinimalModelProgramDictionary §3.2. Checks: a smooth proper model
with irreducible special fibre and trivial canonical bundle gives Sk(X) one point; ℙ¹_K has no nonzero
pluricanonical forms, so Sk(ℙ¹_K) = ∅ (filed, true); a Tate curve of type I_n, n ≥ 2, has Sk(X) the
circle of the dual graph, with `wt_Ω` constant equal to 1 at the vertices in the source normalization
(filed value 0 corrected, see generality decision 8).

## Suppliers

All earlier in the merge order or on main.

- On main: WeilConjectures §6.2 (order 149); AnalyticToricGeometryPartII §1.3 (order 194);
  TropicalAndBerkovichArithmetic §§0.22, 3.1, 4.1, 4.4 (order 271); CrystallineCohomology
  CR.5:log-algebra.1–4 (order 34); ConeComplexesAndSubdivisions §§1.1, 2.4, 4.1, 6.1, 9.1 (order 495);
  ToroidalEmbeddings §§0.1, 1.1, 3.4, 8.1 (order 497); WeightedBlowUps §§0.2–0.3, 7.1–7.2 (order 500);
  GroupSchemesOverABase §§1.1, 1.4; SchemeAndStackFoundations §§1.18–1.23; GroebnerGeometry
  §§4.9–4.10; ScatteringDiagrams §§1.1, 1.5, 4.4, 6.3; LogCalabiYauPairs §2.2; DifferentialGeometry
  (Stokes); GeometricCurrents G1; Completed/AnalyticToricGeometry (Tau Ceti toric carriers).
- Open pull requests, earlier in the merge order: MinimalModelProgramDictionary §§0.3, 3.2, 5.1
  (#6482, order 404); NormalizedLinksAndModelFunctions §§2.4, 5.1, 5.4 (#4796, order 499);
  AlgebraicGromovWittenTheory §3.1 (#1998, reviewed and accepted, not on main). This roadmap must
  follow all three.
- Optional: ScatteringDiagrams §§1.6–1.7 of open pull request #7296 (facet maps), cited in a remark of
  3.2 only if merged.
- Libraries: Tau Ceti `TauCeti.Toric.Fan`, `FanHom`, `Fan.nsmulHom`, `Fan.algebraicRealization`,
  `TauCeti.Toric.IsIntegralLattice`, `TauCeti.Toric.dualSemigroup`; Mathlib `AddMonoidAlgebra`,
  `PointedCone`, `ExteriorAlgebra`, `TestFunction`, `Distribution`,
  `AlgebraicGeometry.Scheme.GlueData`.

## Consumers

- Later research roadmaps on the filed papers: intrinsic mirror symmetry and punctured Gromov–Witten
  invariants (Layers 5–6), the KSBA moduli of log Calabi–Yau surfaces (1.4, 6.2), Noether–Lefschetz
  cycles via log stable maps (6.5), smoothing of maximally degenerate Calabi–Yau spaces (Layers 3–4),
  resolutions by line bundles and virtual syzygies (Layers 1–2), δ-forms on Lubin–Tate spaces and
  non-archimedean Arakelov theory (Layers 7–8), intermediate complex structure limits (8.4).
- ScatteringDiagrams' out-of-scope "mirror gluing" (a Part II) would consume Layers 3–4.
- A TropicalAndBerkovichArithmetic Part II on forms and currents on Berkovich spaces, and
  ArakelovGeometryAndAbelianHeightsPartII's Chambert-Loir measures, could consume 7.1–8.2.
- A WeightedBlowUps Part II on stacky and logarithmic blow-ups could consume 1.1–1.4 and 5.1–5.2.

## Sources

All in `packages/ToricLogarithmicAndTropicalGeometryDictionary/sources.toml`; arXiv numbering is used
throughout, with the version recorded, and checked against the cited published numbering only where
stated in the report.

| key | work | locators used | status |
|---|---|---|---|
| geraschenko-satriano-toric-stacks-i | Geraschenko–Satriano, Toric stacks I (arXiv 1107.1906v4) | Remark 1.2; Defs 2.4, 2.5, 2.14–2.16, 3.1–3.2, 4.1, 5.1; Examples 2.6, 2.12 | certified |
| borisov-chen-smith-toric-dm | Borisov–Chen–Smith (arXiv math/0309229v3) | §3; Props 3.2, 3.7; Example 3.5 | certified |
| berkesch-erman-smith-virtual-resolutions | Berkesch–Erman–Smith (arXiv 1703.07631v2) | Def 1.1 | certified |
| hanlon-hicks-lazarev-resolutions | Hanlon–Hicks–Lazarev (arXiv 2303.03763v3) | §§2.2, 2.5 (Defs 2.25–2.27), §5; Cor. C | certified |
| cox-homogeneous-coordinate-ring | Cox (arXiv alg-geom/9210008) | Prop. 1.1, Thm 2.1, Prop. 3.1 | certified |
| gross-siebert-real-affine-complex | Gross–Siebert, GS-F (arXiv math/0703822v3) | §1.1, Defs 1.1, 1.2, (1.1)–(1.3), Def 1.4, Constr. 1.17, Defs 1.18, 1.20, 1.23 | certified |
| gross-siebert-log-degeneration-data-i | Gross–Siebert, GS I (arXiv math/0309070v3) | Examples 1.18, 1.53, 4.2; Defs 1.43–1.48, 1.54, 1.58, 1.60, 2.25; §§1.5, 2.2, Prop. 2.32 | certified |
| chan-leung-ma-fukaya-conjecture | Chan–Leung–Ma (arXiv 2205.09926v4) | §§2.1–2.4; Defs 2.10, 2.13, 2.15 | certified |
| acgs-punctured-log-maps | Abramovich–Chen–Gross–Siebert (arXiv 2009.07720v3) | Defs 2.1, 2.6, 2.11, 2.14, 2.15, 2.18, 2.22, 2.24, 2.31, 2.33, 3.8; §§2.2, 2.4; Thm 3.10 | certified |
| gross-siebert-log-gw | Gross–Siebert, GS13 (arXiv 1102.4322v2) | Thm 1.1; Defs 1.3, 1.5, 1.6, 1.12, 1.20 | certified |
| gross-siebert-intrinsic-mirror | Gross–Siebert, Intrinsic mirror symmetry (arXiv 1909.07649v3) | §2.1 | certified |
| abramovich-chen-df-pairs-ii | Abramovich–Chen (arXiv 1102.4531v2) | §§2–4 | certified |
| kim-log-stable-maps | Kim (arXiv 0807.3611v2) | §§3–8 | certified |
| abramovich-wise-birational-invariance | Abramovich–Wise (arXiv 1306.1222v3) | §1.5; §2.3, Defs 2.2.3, 2.3.2 | certified |
| olsson-log-geometry-stacks | Olsson, Logarithmic geometry and algebraic stacks (Ann. Sci. ÉNS 36, 2003) | §§3, 5 | uncertified (DOI paywalled; Numdam unreachable this run) |
| lagerberg-super-currents | Lagerberg (arXiv 1008.2856v1) | §1, Def 1.6 | certified |
| chambert-loir-ducros-formes | Chambert-Loir–Ducros (arXiv 1204.6277v2) | §§1–2, 4, 6–7 | certified |
| gubler-forms-currents | Gubler, Forms and currents (arXiv 1303.7364v3) | §§2–5, 7 | certified |
| gubler-kunnemann-tropical-arakelov | Gubler–Künnemann (arXiv 1406.7637v3) | Defs 2.3, 2.5, 2.9, 3.2, 4.4, 4.13, 5.8 | certified |
| mihatsch-delta-forms-lubin-tate | Mihatsch (arXiv 2112.10018v4) | Defs 2.7–2.13, 2.25–2.30, 2.34, 2.41, 4.2, 4.10 | certified |
| jensen-yu-stable-intersections | Jensen–Yu (arXiv 1309.7064v3) | §2 | certified |
| mustata-nicaise-weight-functions | Mustaţă–Nicaise (arXiv 1212.6328) | (4.2.3), Prop. 4.2.4, §4.4, (4.5.1), Def. 4.6.2 | certified (operator-local text) |
| nicaise-xu-essential-skeleton | Nicaise–Xu (arXiv 1307.4041v2) | (3.2.1), §3.3 | certified |
| yang-li-intermediate-complex-structure | Yang Li (Invent. Math. 240, 2025; arXiv) | Introduction (use of Sk(X)) | certified |
| alexeev-arguz-bousseau-ksba | Alexeev–Arguz–Bousseau (FMP 2025; arXiv) | Introduction, §5 (use of punctured maps) | certified |
| iribar-lopez-noether-lefschetz | Iribar López (FMP 2026; arXiv) | Introduction (use of log stable maps) | certified |

F. Kato, *Log smooth deformation and moduli of log smooth curves* (Internat. J. Math. 11, 2000), is the
origin of 5.3; its statements are restated in GS13 Theorem 1.1 and Definition 1.3, which are cited
instead. No text is requested.

## Risks

- **Log algebraic stacks and Artin fans (5.1–5.2).** No roadmap or library has log structures on
  algebraic stacks, and Mathlib has no algebraic stacks; SchemeAndStackFoundations supplies them only as
  roadmap targets. Olsson's paper is recorded uncertified (paywalled DOI; the Numdam copy could not be
  reached this run, so the design may refetch it under the same key). Layers 5–6 are README targets
  only; `Suggested.lean` cannot state them.
- **Open suppliers.** MinimalModelProgramDictionary (#6482), NormalizedLinksAndModelFunctions (#4796) and
  AlgebraicGromovWittenTheory (#1998) are not on main; section numbers there may change before merge.
- **Base fields.** Geraschenko–Satriano and ACGS work over an algebraically closed field (ACGS in
  characteristic 0); BCS over ℂ. The general-base forms of 1.2 and 1.4 rely on GS Remark 1.2 and on
  standard facts about diagonalizable groups; the design must keep the Deligne–Mumford statement a cited
  remark over ℂ.
- **Carriers in Lean.** `TauCeti.Toric.Fan` requires salient cones, so 3.1's fans with lineality need
  ScatteringDiagrams §1.1's conical complexes, or a statement for salient fans in `Suggested.lean` with
  the general case in the README. Quotient stacks are not in the libraries, so 1.2–1.4 are README
  targets; stacky fans (1.1), toric Frobenius on fans, the fan ring (3.1), superforms and supercurrents
  (7.1, 7.3) can be declared.
- **Size.** 37 sections in eight layers; the design should be written in the four independent blocks
  named in the Scope.
