# TARGET-WeightedBlowUps: triage report

**Verdict: design**, name `WeightedBlowUps`, no base, no owner. Output: `packages/WeightedBlowUps/target.md`
and `packages/WeightedBlowUps/sources.toml` (13 keys, 10 certified, 3 uncertified; no
`needs-references.toml`).

This is the second run of the job. The first run stopped after its searches and the manifest; its
`sources.toml` (kept in the job's `unsubmitted/` folder) was restored into the package, relabelled
(`cited_for` now names layers) and extended with one key. Every ownership and supplier fact the first
run noted was checked again in this run before it was used; the checks are listed below.

## Input

The brief truncates the filed statement. The full text is board issue #26496 (statement of about
36 000 characters: Layers 0–9, "Consumed from existing roadmaps", "Not in scope", "Why it matters"
and the list of known sources), read in full. No passage of it, or of any other issue, pull request,
README or source read for this job, asks for an action outside the job; nothing suspicious to report.

## 0. Consolidation with the open targets and designs

Compared by object (structures, statements, suppliers), from the full issue texts of the sibling
targets (board issues #26506, #26516, #26543, #26535, #26497) and the board files of the designs in
the toroidal family.

| Open job | Objects it plans | Relation to this target |
|---|---|---|
| WeightedResolutionCharacteristicZero (#26506) | invariant of an ideal, admissible centres, maximal contact, coefficient ideals, principalization and resolution by weighted blow-ups | consumer: cites "valuative ℚ-ideals, centres and stack-theoretic weighted blow-ups as specified in WeightedBlowUps", Layers 3 (a), 4 (d), 5 (a)–(e), 7 (a), (b), (d), 9; its "Required from owners" asks this roadmap for the preimage of a valuative ℚ-ideal (ATW Definition 2.2.1 (3)) covering smooth morphisms with several components, the unit centre, and the weighted blow-up over a Deligne–Mumford base. No shared object. |
| WeakFactorizationOfBirationalMaps (#26543) | birational cobordisms, torification, weak factorization | consumer of 5 (c), (f) (coarse spaces of weighted blow-ups, toric model); lists "Stack-theoretic weighted blow-ups: WeightedBlowUps" as outside its scope. |
| ToroidalEmbeddings (#26516) | toroidal embeddings, cone complexes of them, toroidal modifications | consumer of Layer 9 ("destackification of a standard pair with diagonalizable stabilisers … is WeightedBlowUps Layer 9"); declines weighted toroidal blow-ups and toroidal destackification and records their owner as unsettled. |
| ToroidalSemistableReduction (#26535) | semistable reduction by toroidal methods | no citation of this target; shares suppliers (cone complexes) only. |
| NormalizedLinksAndModelFunctions (#26497) | spaces of semivaluations, links, model functions | no citation; shares suppliers (integral closure, Zariski–Riemann) only. |
| ConeComplexesAndSubdivisions (board package, PR #4702) | cone complexes, subdivisions, star subdivisions, normal fans | supplier; its consumer list names WeightedBlowUps (multiplicities, star subdivisions, order functions of monoid ideals). |
| IntegralClosureOfIdealsAndReductionsPartII (board package, PR #4686; filed as ReesValuationsAndNormalizedBlowUps) | integral closure, valuative criterion, Rees valuations, rational powers (ring level) | supplier; *Outside this roadmap* lists "Rees algebras of filtrations as objects, weighted blow-ups and valuative ℚ-ideals"; consumers list names "roadmaps on weighted blow-ups and Rees algebras of filtrations" (§§7.4, 11.4, 12.9, 12.10). |
| LocalUniformization (board design) | local uniformization, monomial valuations (§1.2) | supplier of §1.2; its consumer list names roadmaps on weighted blow-ups. |
| ToricWeakFactorization (board design) | weak factorization of fans | not consumed; its target file records that this target names it as the owner of the fan theorem without consuming it. |

No two designs would plan the same theory, so no merge.

## 1. Is it planned already?

Searches with `roadmaps grep` (main and the heads of the open roadmap pull requests), by object:

- stack-theoretic Proj (`stack-theoretic Proj`, `𝒫roj`, `stacky Proj`): no match anywhere.
- destackification: no match anywhere.
- weighted blow-ups (`weighted blow`): only IntegralClosureOfIdealsAndReductionsPartII (#4686) lines
  that exclude them or name them as consumers, and ConeComplexesAndSubdivisions (#4702) citing
  Abramovich–Quek in its references.
- valuative ℚ-ideals / idealistic exponents: only the exclusion line of #4686.
- multi-weighted blow-ups: only the reference line of #4702.
- weighted projective spaces (`weighted projective`): 19 hits on main, all instances or citations:
  HyperellipticCurves §0.2 (the curve in weights `(1, g+1, 1)`, built by its own graded Proj),
  NeronModelsAndSemistableAbelianVarieties (the curve in `ℙ(1, 1, g+1)`, "construct the weighted
  projective scheme by its graded Proj"), HypergeometricMotives §6.3 (point counts of a weighted
  projective torus), SymplecticGeometry/ConvexityToric and HamiltonianReduction (weighted projective
  lines as symplectic orbifolds), EffectiveDiophantineMethods and ClassicalArithmeticCompletion (a
  model curve and a remark), and two bibliography lines. No roadmap owns weighted projective stacks
  or schemes as objects.
- good moduli spaces (`good moduli`): uses inside proofs only (AlgebraicModuliForArithmeticGeometry,
  EquivariantIntersectionTheory, RiemannHypothesisForDirichletLFunctions/ProjectiveModelsAndPeriodBoundsOnShimuraVarieties) and the Alper bibliography line of
  SchemeAndStackFoundations. SchemeAndStackFoundations §1.22a defines cohomologically affine morphisms
  and linearly reductive groups with Alper's §§3, 12 but not Alper's Definition 4.1. Owned by nobody.
- root stacks: SchemeAndStackFoundations §1.21 (`rootStack n (L, s)`, one line bundle with a section)
  and FunctionFieldArithmeticPartII §2.1 (over an algebraic-stack base); nothing for families of
  divisors.
- graded rings by a finitely generated abelian group / multihomogeneous spectra: no roadmap plans
  Brenner–Schröer's `Proj`; EquivariantIntersectionTheory §§0.1–0.4 treats ℤ-graded rings only.

Libraries (grep of the pinned Mathlib and Tau Ceti): `reesAlgebra` (Mathlib),
`MvPolynomial.weightedGradedAlgebra`, `Proj`, `AlgebraicGeometry.Scheme.Hom.normalization`
(Mathlib); `Scheme.IdealSheafData.blowup` and `.reesAlgebra`, `GradedQuasicoherentAlgebra`,
`TauCeti.coeffSubalgebra`, `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`, `puncturedAffineSpace`,
`TauCeti.Toric.Fan` with `algebraicRealization` (over ℂ only: `affineCoordinateRing` is a monoid
algebra over ℂ) and star subdivisions of regular cones at faces (Tau Ceti). No algebraic stack,
quotient stack, root stack, coarse space, `IsGeometricQuotient` or `homogeneousUnitDegrees` in
either library: Tau Ceti's `AlgebraicGeometry/Stack/Basic.lean` has only `SchPseudofunctor`.

So no owner: not a duplicate.

## 2. New roadmap or Part II?

No roadmap on main is continued in the same direction. SchemeAndStackFoundations provides the stack
foundations and stops at quotient stacks, single root stacks and coarse spaces; EquivariantIntersectionTheory
uses graded rings for Picard and Chow groups; IntegralClosureOfIdealsAndReductionsPartII (not on main)
is ring-level commutative algebra and excludes this subject. A new design.

## 3. Generality (decisions D1–D9 of target.md)

- **D1, stack base.** quek2022 line 786 states the setting of §4.1 as a scheme or, more generally, an
  algebraic stack; line 803 states base change (item (e)) for morphisms of schemes or algebraic stacks.
  abramovich-temkin-wlodarczyk2024 lines 374–376 extend the constructions to Deligne–Mumford stacks
  by étale descent; line 487 makes `Y` a smooth Deligne–Mumford stack for §3; lines 489–498 define
  `𝒫roj` there. The filing restricted Layers 1 and 4 to schemes because Olsson was unread; the
  published sources support the stack base, and the consumer #26506 asks for it.
- **D2, coarse space of `𝒫roj`.** quek-rydh-weighted-blowups lines 380–384 (Proposition 1.6.1 (iii))
  state it for any graded algebra. Own check of the route: on `D_+(f)`, `f` of degree `d`, the stack is
  `[Spec(R_f/(f−1))/μ_d]` and the `μ_d`-invariants of `R_f/(f−1)` are the image of `(R_f)_0`, so the
  coarse space is `Spec (R_f)_0 = D_+(f)` of `Proj`; `μ_d` is diagonalizable, hence linearly
  reductive in every characteristic, so the stack is tame. The printed instances are Abramovich–Hassett
  after Definition 2.1.1, ATW §3.4 (stated without proof) and Abramovich–Quek Remark 3.11.
- **D3, extended presentation.** Own check: for `f = g t^n`, `g ∈ I_n`, `n ≥ 1`, `g t^{n−1} ∈ I_•`
  because `I_n ⊆ I_{n−1}`, so `t⁻¹ = g t^{n−1}/f` lies in `(I_•)_f`, and `(I^ext_•)_f = (I_•)_f`.
  quek-rydh-weighted-blowups lines 1293–1298 (Remark 3.2.4) argue the same way. Published instance:
  abramovich-quek2024 line 960 (Remark 3.5, monomial case).
- **D4, any base for weighted regular parameters.** Own check: the monomials `x^b t^m` with
  `m ≤ Σ w_i b_i` of the extended Rees algebra of the weighted monomial filtration of `ℤ[x_1, …, x_k]`
  are exactly the `x′^b u^{w·b − m}` with `x′_i = x_i t^{w_i}`, `u = t⁻¹`, so that algebra is the
  polynomial ring `ℤ[u, x′]`; the model is `[(𝔸^{k+1} ∖ V(x′))/𝔾_m]`, smooth over any base; its
  stabilisers are the `μ_{w_i}` (and subgroups), étale exactly when the `w_i` are invertible. The
  chart formula of 5 (b) was checked for invariance (`ζ^{−w_i}·ζ^{w_i} = 1`). The integral-closure
  item of 5 (a) is restricted to normal `Y`: over a ring with nilpotents `n`, `n t^m` is integral, so
  the filtration is not the closure there.
- **D5, Layer 7 additions.** abramovich-temkin-wlodarczyk2024 lines 406–408 (Definition 2.2.1 (3),
  preimage under a dominant morphism), 450–454 (Definition 2.4.3, centres on Deligne–Mumford
  stacks), 457 (Lemma 2.4.4, preimage of a centre under a regular morphism of regular schemes).
  Componentwise preimage under flat morphisms of reduced Noetherian schemes: a flat morphism sends
  generic points of components to generic points of components, so each component dominates one;
  this is the form #26506 asks for. The smooth-pullback identity of 7 (e) is restricted to
  idealistic exponents `γ_R`, where `f⁻¹γ_R = γ_{f^*R}` follows from the definition and smooth base
  change of integral closure (IntegralClosureOfIdealsAndReductionsPartII §6.7) does the rest.
- **D6, two filed "to be established" items settled** (own arguments in target.md D6). For H4 at ring
  level: with `e` from the Veronese lemma, `R` is integral over `A[I_e t^e]` and `γ_{R,v} = v(I_e)/e`
  (every `g t^m ∈ R` has `g^e ∈ I_e^m`), so the valuative criterion for ideals in a domain gives the
  statement; no Noetherian hypothesis is needed.
- **D9.** brenner-schroer2003 lines 239–256 (Lemma 2.1 and its proof through GIT Theorem 1.1 and
  Amplification 1.3) and 279–282 (geometric quotient after Definition 2.2): proved here in the form of
  SchemeAndStackFoundations §1.17, so the uncertified GIT text is attribution only.

Other locator checks: brenner-schroer2003 lines 289–295 (Lemma 2.4, as filed), 357–358
(Proposition 2.5), 449–455 (the non-separated example after Proposition 2.5 and Proposition 3.1,
affine diagonal, which the filing did not cite and target.md adds); abramovich-quek2024 lines
2462–2490 (Lemma A.1 in the appendix, equal to Quek–Rydh Lemma 1.3.1; its proof identifies
`Spec R` with `Spec(R/(r−1)) ×^{D(A/⟨a⟩)} D(A)`, which is the change of group of
EquivariantIntersectionTheory §1.4; the proof uses no characteristic hypothesis), line 448
(Example 2.10), line 487 (Example 2.11); abramovich-hassett2011 lines 262 (Lemma 2.1.3), 401
(Lemma 2.3.6); bergh2017 lines 83 (Theorem 1.1), 113 (Theorem 1.2), 1870 (end of its proof).
Note: line 827 of abramovich-quek2024 cites "[Que20, Lemma A.1]", which is Quek's appendix on
Zariski–Riemann spaces, not Abramovich–Quek's Lemma A.1; the filing's citation of the latter is
right.

## 4. Name

`WeightedBlowUps`, as suggested: no roadmap on main, no open roadmap pull request (`roadmaps list`,
`open-pull-requests.md`), no board package (`packages/` and `board-packages-index.txt`) uses it.

## 5. Suppliers (each section heading checked)

On main: SchemeAndStackFoundations README headings §0.1 (line 737), §0.2 (794), §0.3 (823), §1.17
(3826), §1.18 (3947), §1.19 (4021), §1.20 (4047), §1.21 (4156), §1.22 (4209), §1.22a (4245), §1.23
(4389), §4.11 (7388), §4.17 (7975); its open revisions (#2531, #4172–#4629) drop none of these ids
(`roadmaps overlaps SchemeAndStackFoundations`: no dropped or renumbered ids). EquivariantIntersectionTheory Conventions
item 2, §0.1 (`homogeneousUnitDegrees` for ℤ-gradings only), §0.3, §0.4, §1.4 (change of group
`[G ×^H Y/G] ≅ [Y/H]`). GroebnerGeometry §4.2 (extended Rees algebras), DerivedDeRhamCohomology
§1.16, AlgebraicModuliForArithmeticGeometry §4.1 (gerbes), FunctionFieldArithmeticPartII §2.1 (root
stacks over an algebraic-stack base), AdicCoefficientsAndComparisonsPartII Layer PA.1 (§§1.1–1.8,
Riemann–Zariski spaces of pointed qcqs schemes), WeilConjectures §6.2 and ShimuraCompactifications
§0.16 (both: toric schemes of finite fans over any commutative ring; merge-order positions 136 and
176; WeilConjectures chosen as the earlier).

Not on main (merge order: IntegralClosureOfIdealsAndReductionsPartII 430, LocalUniformization 431,
ConeComplexesAndSubdivisions 459): ICP2 §§5.2, 6.1 (graded closure), 6.2 (closure of a submodule
of an algebra and of `R[Jt]`), 6.3, 6.4 (monomial ideals, Newton polyhedron), 6.7, 7.3, 7.4, 11.4
(finiteness over Nagata rings, including finitely generated graded subalgebras of `R[t]`), 12.9,
12.10; its design report's table maps the filed labels (Layer 0 (k), Layer 7 definition and the
sheaf part of Layer 3 (h) to an unfiled "Part III"). ConeComplexesAndSubdivisions §1.4 (complex of a
fan), §3.2 (index formula), §3.3 (star subdivisions at a lattice point), §7.1 (normal fan), §7.2
(support function; "Ideals of the dual monoid": the Newton polyhedron of a monomial ideal and its
fan, citing Abramovich–Quek §2.1.1). LocalUniformization §1.2 (monomial valuations of a regular local
ring with weights in `ℝ_{≥0}`). These three must merge before this roadmap; list them in the design's
merge-order paragraph whether or not the gate flags them.

Gaps for the design to file: SchemeAndStackFoundations §1.22a (good moduli spaces);
EquivariantIntersectionTheory §0.1 (`M`-gradings); possibly SchemeAndStackFoundations §1.22 (affine
morphisms over stacks; target.md Risks 2). No cycle: none of the suppliers consumes this roadmap.

## 6. Consumers

WeightedResolutionCharacteristicZero, WeakFactorizationOfBirationalMaps and ToroidalEmbeddings (open
targets, all after this roadmap). The filing also listed HyperellipticCurves §0.2 as a consumer; it
is on main and builds its own instance, so it is recorded as a Check (D8).

## 7. Sources

All texts the filing cites were fetched by the first run through the sources service (manifest
statuses unchanged). This run added `mumford-fogarty-kirwan1994` (DOI 10.1007/978-3-642-57916-5):
the service recorded it `uncertified` (Springer, paywalled), which settles it. Olsson (DOI
10.1090/coll/062, publisher answers HTTP 403) and Włodarczyk 2023 (DOI 10.1007/978-3-031-32115-3_6)
stay `uncertified`. No text needs to be requested, so no `needs-references.toml` was written.
Numbering notes: ATW is cited in its journal numbering (arXiv differs); Quek in its published
numbering (§4.1 items (a)–(e), where arXiv v7 has (i)–(v); Definition 2.5 for arXiv's (2.5));
Bergh as arXiv v1 (journal numbering not compared). Abramovich–Olsson–Vistoli, quoted by
Abramovich–Hassett for Lemma 2.3.6, is not in the manifest; a design that proves 2 (d) may need it.

## 8. What the design inherits

- The filed text with the changes D1–D9; filed item letters are kept and new items appended, so the
  siblings' citations stay valid.
- Design obligations left open: comparison of Brenner–Schröer's quotients with
  SchemeAndStackFoundations §1.17; 5 (e) filtration equality at the generic point; AH §1.5
  (substacks cyclotomic); 8 (c) infinite stabilisers (Example 2.11); 9 root stacks along several
  divisors; the base generality of Layer 8.
- The main risks: no stacks at the pins (thin `Suggested.lean`, H1–H4); algebras over a stack base;
  good moduli spaces unowned; the size of Layer 9.

## 9. Resolver

`roadmaps resolve packages/WeightedBlowUps/target.md` (main 86e5fe9, 384 open heads) lists one
citation found nowhere: LocalUniformization §1.2. LocalUniformization is a board design (merge-order
position 431, `packages/LocalUniformization/design/README.md`, §1.2 "Monomial valuations"), not yet
a roadmap pull request; the design must cite it as such and expect the gate to note it. No Lean
name is unresolved.
