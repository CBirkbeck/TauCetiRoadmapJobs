# Design report: DESIGN-ToroidalSemistableReduction

The design is in `packages/ToroidalSemistableReduction/design/README.md` (README shape) and
`packages/ToroidalSemistableReduction/design/plan.json`: 9 layers (0–8), 32 targets, 55 tests, 2 gaps, both for
suppliers (`design.validate_plan`: no problem; `design_summary`: "9 layers, 32 targets, 55 tests, 2 gaps (2 for
suppliers)"). One roadmap carries all six target families of `target.md`; the cut of D10 was not needed.

## 1. What the design covers

The layers come from the final targets worked backwards. Over a regular base a toroidal morphism is, stalkwise, a
homomorphism `ℕ^r → P` of monoids, so the cone criteria for integrality, reduced fibres and saturation (Layer 0)
are the base of the weak semistability dictionary (Layer 4), of the combinatorial reductions (Layers 1–2) and of
the stability of weak semistability under base change, which every reduction theorem uses. Base change (Layer 3)
precedes the dictionary because the stability statement of 4.1 uses 3.1. Models over a discrete valuation ring
(Layer 5) are the case of a one-dimensional base and feed Layer 6. Layer 7 (covers over a field of characteristic
0) is needed only by Karu's geometric theorem in Layer 8.

| layer | mathematics | targets |
|---|---|---|
| 0 | integral and saturated homomorphisms from a free monoid | 0.1–0.3 |
| 1 | weakly semistable maps of cone complexes; half-line | 1.1–1.3 |
| 2 | combinatorial weak semistable reduction; Karu combinatorial | 2.1–2.3 |
| 3 | fine saturated base change, lattice alterations, local Kummer covers | 3.1–3.3 |
| 4 | weakly semistable morphisms, dictionary, comparisons, coordinate form | 4.1–4.4 |
| 5 | semistable pairs over a DVR, comparison with SSF, log/fan form, residue char 0 | 5.1–5.4 |
| 6 | dimension one: T. Saito, residue char 0, global, KKMS | 6.1–6.4 |
| 7 | Kawamata and Cartier covers | 7.1–7.3 |
| 8 | toroidalization forms, IT 3.7, IT 3.10, Abramovich–Karu, Karu | 8.1–8.5 |

Final targets of `target.md` and where they are:

| target | here | target | here |
|---|---|---|---|
| S1 (a) | 5.2 | S4 (a) | 6.1 (with 1.2, 1.3) |
| S1 (b) | 5.1, 5.2 | S4 (b) | 6.2 (with 5.4) |
| S1 (c) | 5.3 | S4 (c) | 6.3 |
| S2 (a) | 1.1 | S4 (d) | 6.4 |
| S2 (b) | 4.1, 4.3 | S5 (a) | 8.1 |
| S2 (c) | 4.2 | S5 (b) | 2.1, 2.2 |
| S2 (d) | 4.4 | S5 (c) | 8.2 |
| S3 (a) | 3.1, 3.2 (with 0.3, 4.1) | S5 (d) | 8.3 |
| S3 (b) | 7.1, 7.2 | S5 (e) | 8.4 |
| S3 (c) | 7.3 | S6 (a), (b) | 2.3, 8.5 |

The filed layer letters map through `target.md`'s table (its "here" column) and the table above.

## 2. Decisions beyond the triage, with evidence

- **ToroidalEmbeddings is a design-stage supplier.** Its design (board commit of DESIGN-ToroidalEmbeddings; README
  1516 lines, Layers 0–9) is not in `ORDER.txt` and not on main; the board package index lists no package under
  review. It owns toroidal schemes, Σ_X, the dictionary and toroidal blow-ups, which this roadmap must not plan
  again, so the design cites it by section (its design README numbering). `roadmaps resolve` flags only this
  ("ToroidalEmbeddings §2.2: no roadmap … on main or in an open pull request"); the gate does not know it and
  reports no edge. The intake must place this roadmap after ToroidalEmbeddings; if that design is renumbered the
  citations here (§§0.1, 2.1–2.3, 3.1–3.5, 4.1, 5.2–5.4, 6.1, 7.1–7.3, 8.1, 8.3, 9.1–9.3) must follow it.
- **The dictionary in every characteristic (Layer 0, 4.2).** `target.md` left "the general case to be established"
  for integral ⇔ flat ⇔ equidimensional. The design proves a monoid criterion instead: for `θ : ℕ^r → P`, θ is
  integral exactly when no primitive ray generator is positive on two `t_i` (0.1), by a direct verification of
  Kato's criterion as CrystallineCohomology CR.5:log-algebra.2 states it (both directions written in the route);
  no Cohen–Macaulayness of semigroup rings (Hochster) is needed, and none is owned on main
  (`roadmaps grep -i Hochster`: only DeformationAndDerivedPatchingAlgebra's local cohomology notes and
  DiamondsAndVStacks' Hochster duality). Reduced fibres are 0.2 (AK Lemma 5.2's toric computation, made
  characteristic free); 0.3 proves that such θ have saturated pushouts, which gives the stability of weak
  semistability under arbitrary fine saturated base change (4.1) and lets the main routes avoid saturated
  morphisms, so the gap D6 serves only the comparison 4.3.
- **Gap D5 dropped.** The comparison 5.2 (Zariski chart condition ⇔ `Formal.DeJong.SemistableConditions`, over any
  DVR) has a direct route: flatness makes `πO_X = ∏ I_{D_i}` invertible, so each `I_{D_i}` is invertible and X regular
  along `X_s`; transversality makes the local equations part of a regular system of parameters; the chart lemma of
  5.1 (unramified + equal dimension + Stacks Tag 00R4) gives étaleness. SchemeAndStackFoundations' trait-context
  API (`.isRegular`, `.smooth_over_model`) is not used; 5.2 says that for a trait it contains them, and the Scope
  leaves them to SchemeAndStackFoundations. No request is made of SchemeAndStackFoundations §4.20.
- **D7 confirmed.** With the fine saturated base change of 3.1 (normal by construction) the Cartier cover 7.3 needs
  no mildness, and Abramovich–Karu §6 (rational Gorenstein singularities) is not planned. Karu's geometric theorem
  does not even need 7.3: Karu's construction keeps the base regular (AK 4.4 makes it regular; the `(M_i)`-sublattices
  and barycentric subdivisions of a regular complex are regular), so only Kawamata covers (7.1) are needed; 7.3 is
  kept because it is a final target of `target.md`.
- **Fine saturated base change is Zariski (3.1).** A first route through the Galois action on characteristic stalks is
  insufficient: the nodal cubic has trivial Galois action at the node yet its boundary log structure is not Zariski
  (the obstruction is henselian, not Galois). The route uses Zariski-local charts of morphisms of Zariski log schemes
  (`Q → M̄_x ⊕ Q^gp`, corrected by the unit homomorphism `Q^gp → O(V)^×`), so the fs product has charts on Zariski opens.
- **Illusie–Temkin 3.7 without Illusie–Kato–Nakayama (8.2).** Steps: ToroidalEmbeddings §8.3 to make the base a
  regular toroidal scheme; strict étale toroidal pieces of X (§8.1); 2.1 and toroidal blow-ups for integrality; local
  Kummer covers (3.3) for the lattice step; closure to projective alterations, domination, universal resolvability;
  stability (4.1). The local Kummer covers need not be regular (see the catch on 3.3); only their characteristic
  monoids enter. No characteristic hypothesis.
- **AK Proposition 4.4 rebuilt.** Its partition of the base by the sets `S_x` assumes surjectivity and complexes whose
  cells meet in one face. 2.1 instead makes every image a union of cones of the subdivision of a convex function built
  from `|ℓ|` over facet forms (ConeComplexesAndSubdivisions §§4.1, 4.2, 4.4), which works for non-surjective maps
  (needed in 8.2) and for complexes of ConeComplexesAndSubdivisions. Karu's construction (2.3) is cellwise, so no
  passage to complexes with the intersection property is needed (the triage asked to establish it).
- **Saito's Lemma 2.3 (2), horizontal part.** Saito writes the image of 1 as `(1, …, 1, 0, …, 0)` in a regular fan before
  the saturation step; multiplicities are arbitrary there, but the reduction to the generically trivial fan (projection
  killing the horizontal rays of each regular cell) works with them. 1.2 states the general form with all multiples
  (needed for T. Saito's Theorem 1.8 and for KKMS), derived from ConeComplexesAndSubdivisions §§9.2, 11.1, 2.4;
  §11.2 alone gives one c.
- **Generality of 6.1.** The fine saturated base change depends only on `e(R′/R)`, so 6.1 is stated for every extension
  of DVRs with e dividing the ramification index (finite separable extensions of K, Saito's setting, are a special case;
  completions and inseparable extensions are included).
- **KKMS in its published form (6.4).** The blow-up form needs: resolution centred in the singular locus
  (ResolutionOfSingularitiesCharacteristicZero §§5.5–5.6) and principalization centred over the fibre (§5.1),
  LocalUniformization §3.2 for composites, flat base change of blow-ups (Tau Ceti
  `IdealSheafData.isPullback_blowupMap_of_flat`), and a computation that the normalization `Spec A` of an integral Y with
  `s^N A ⊆ O_Y` is the blow-up of `s^N A` (Rees algebra `A[s^N T]`). The choice of B′ (linear disjointness from the
  algebraic closure L of k(B) in k(X), via a simple zero of g at a point unramified in L) is in the route.
- **Toroidalization (8.1).** Only the classical forms are stated, from AdicCoefficientsAndComparisonsPartII §6.1.
  Abramovich–Denef–Karu's conclusion (4) (the source modification an open immersion on the toroidal interior) does not
  follow from §6.1 and its only route is ADK's full proof (de Jong families of curves, torification of group actions),
  a second proof of toroidalization; no target here needs it, so it is not planned (proposed below). Quasi-projectivity
  in ADK's form follows from Chow's lemma and ACC2 §0.5.
- **Coordinate form (4.4) without Kato's structure theorem.** In characteristic 0 the coordinates are regular systems of
  parameters (Zariski local), from the semistable monoid structure and the smoothness of strata maps
  (ToroidalEmbeddings §7.1); the formal form of Karu, Conjecture 1.3, is its completion. The ToroidalEmbeddings gap
  `kato-local-structure` is not needed here.

## 3. Ownership checks

- Searched (`roadmaps grep -i`, main and the open heads): `weakly semi-?stable` (no match), `Kawamata` (only
  Kawamata–Viehweg vanishing, klt, AHK), `cyclic cover.{0,40}(ramif|normal crossing)` (none),
  `Cohen.Macaulay.{0,30}(semigroup|toric|monoid)` (none), `projective (birational|modification) … blow.?up` (none),
  `Hochster` (unrelated). The triage's searches (semistable reduction, KKMS, Abramovich–Karu, toroidalization,
  saturated morphism, Kummer base change) stand.
- Owners cited (Scope and ownership): ToroidalEmbeddings, ConeComplexesAndSubdivisions, CrystallineCohomology
  CR.5:log-algebra.1–4, AdicCoefficientsAndComparisonsPartII (§§0.2–0.9, 4.1, 4.5, 4.8, 6.1–6.2),
  SchemeAndStackFoundations (§§0.21, 4.12, 4.13, 4.17, 4.20), ResolutionOfSingularitiesCharacteristicZero (§§5.1,
  5.5–5.6, 7.7), AbhyankarLemma §0.2, LocalUniformization §3.2, StableReduction §§2.5, 4.1.
- Shared objects settled: equidimensionality and reduced fibres in characteristic 0 over arbitrary toroidal bases are
  ToroidalEmbeddings §§7.2–7.3; this roadmap owns integrality and saturation over a regular base in every
  characteristic (4.2), compared in 4.3. The semistable half-line theorem is ConeComplexesAndSubdivisions §11.2; 1.2
  extends it to horizontal rays and all multiples in this roadmap's direction, by citing §§11.1, 9.2, 2.4.
- Open pull requests: the open-PR list gives names only; ownership was checked through `roadmaps grep` and
  `roadmaps show` at the open heads (ConeComplexesAndSubdivisions #4702, LocalUniformization #4741,
  SchemeAndStackFoundations at main). `roadmaps overlaps ToroidalSemistableReduction` answers "no roadmap … on main or in
  an open roadmap pull request" (a design), so the dropped-id and second-copy checks do not apply yet; the ids cited
  from ConeComplexesAndSubdivisions and LocalUniformization were read at those heads.
- No declaration names of other roadmaps' `Suggested.lean` are given to this roadmap (there is no `Suggested.lean` at
  the design stage; the README names its own constructions in prose).

## 4. Notions moved down, proposed Part IIs, gaps

- Moved down from later roadmaps: none.
- Proposed (not planned here): (a) Abramovich–Denef–Karu, Theorem 1.1 (4), as a refinement of the log smooth
  desingularization of morphisms (AdicCoefficientsAndComparisonsPartII §6.1's line); (b) the semistable reduction
  conjecture over a base of any dimension (Adiprasito–Liu–Temkin, preprint) as a Part II of this roadmap once a
  published text exists; (c) semistable reduction in positive or mixed residue characteristic beyond the log smooth
  case (not treated).
- Gaps (both listed under "Exact supplier contracts"):
  - `canonical-refinement-without-intersection` on ConeComplexesAndSubdivisions §10.1, needed by 1.3 (and through it
    the second bullet of 6.1): the canonical refinement, its projectivity and unimodularity without the intersection
    property of Layer 10's standing hypothesis (only §10.3 uses it). Witness: the Néron I₂ configuration gives two
    quadrants glued along both rays.
  - `saturated-log-morphisms` on CrystallineCohomology CR.5:log-algebra.2 (D6), needed only by the comparison 4.3.

## 5. Adversarial pass

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| Conventions witness | `xy = π`, `R′ = R[ϖ]/(ϖ² − π)` | `N^(2) = {a + b even}`; quadrant multiplicity 2; (1, 1) primitive in `N^(2)`, ℓ = 2; in basis (1,1), (1,−1): `det((2,0),(1,1)) = −1`, `det((1,1),(0,2)) = −1` | consistent (1.1, 3.2, 5.3, 6.1) | none |
| Conventions: ramification | `ℤ_(3) → ℤ_(3)[√3]` | e = 2 | as AbhyankarLemma §0.2 | none |
| 0.1 integrality | `ℕ → ℕ², 1 ↦ (1,1)`; blow-up chart `(1,0),(1,1)`; log diagonal; r = 1; `θ(e₁) = 0` | one positive coordinate per ray; `(1,0)^*` positive on both, `xv ≡ 0 mod x`; image of ℝ≥0 the diagonal; any θ from ℕ integral; `θ(e₁) = θ(0)` | criterion holds; injectivity fails if some `t_i = 0` | injectivity clause restricted to sharp P with all `t_i ≠ 0` |
| 0.1 route (i) ⇒ (ii) | `α = u(t₁)`, `β = u(t₂)` | `θ(βe₁) + f = θ(αe₂) + b₂`, `a₃` second coordinate ≥ α, `u(f) ≥ αβ > 0` vs `u(f) = 0` | contradiction as claimed | none |
| 0.2 reduced fibres | `x²y`; `t₁ = x₁x₂, t₂ = x₃x₄`; `P = ℕ ⊕ ℤ/p`, char p | value 2, non-reduced along x = 0; union of four planes, reduced; `K[u]/(u^p − 1) = K[u]/((u−1)^p)` | holds for sharp P | hypothesis "P toric" added, Check added |
| 0.3 saturation | `t = x²` along `s²`; `t = xy` along `s²`; `t_i` a unit | `2(x − s) = 0`, `x − s ∉ M`; `x + y = 2s` saturated, `xy = s²` normal; `m_i = ⌈a_i/n⌉` gives `nm_i − a_i ≥ 0` | holds | unit case added to the route |
| 1.1 definition | quadrant `a + b` with ℤ² and `N^(2)`; `a + 2b`; `Bl₀A²`; AK §8.2 cone | `(2,0),(0,2)` with ℓ = 2: weakly semistable, mult 2; `(0,1) ↦ 2`: fails; `⟨e₁, e₁+e₂⟩` not a cell; AK cone: `e_i` primitive (half-integers need all coordinates), image `ℤ² + ℤ(1,1) = ℤ²`, mult 2 | consistent | none |
| 1.1 lattice on every cell | `⟨(2,1),(1,2)⟩ → ℝ≥0` by `x + y` | lattice of σ onto ℤ, but no lattice point with `x + y = 1` in σ; rays map to 3 | the condition must hold on rays too | definition asks it on every cell |
| 1.2 all multiples | `a + 2b`, m = 1, 2; `t = x` horizontal | `c₀ = 2`; `[ℤ²: N^(4)] = 4`, `(4,0),(0,2)` span index 8 (mult 2); star at (2,1): dets 4 and 4, regular in `N^(4)`, ℓ = 4 | multiples need subdivisions §11.2 does not give | derived from §§11.1, 9.2, 2.4 |
| 1.3 dilation | running witness m = 2; Néron I₂ | dets −1; two quadrants glued along both rays | needs §10.1 without intersection property | gap |
| 2.1 | `(xy, y)` | image `⟨(1,0),(1,1)⟩`; fibre over 0 is the x-axis (dim 1 > 0) | holds after star at (1,1) | AK's `S_x` partition replaced |
| 2.2 | `a + 2b` | m = 2, induced lattice `2ℤ × ℤ`, `(2,0),(0,1) ↦ 2`; normalization of `xy² = s²` is `(w, y)`, `x = w²` | holds | none |
| 2.3 | AK §8.2 (rel dim 2); Karu Ex 5.1 (rel dim 4) | `½Σe_i ↦ (1,1)`; `½Σv ↦ 2u₁ + u₂` | method stops at rel dim 4 | none |
| 3.1 normalization | `x²` along `s²`; `xy` along `s²`; `xy` along `s^p` (char p) | two lines; `xy = s²` normal; `xy = s^p` normal (`A_{p−1}`) | holds without characteristic hypothesis | none |
| 3.1 Zariski | nodal cubic | trivial Galois action at the node, non-Zariski | Galois argument insufficient | route via Zariski charts of morphisms |
| 3.2 lattices and count | running witness; `t = x^a`, d multiple of lcm; ℚ, `t = x³` along `s³` | `(1,1,−2)` primitive: one cell; `T = ℤ/gcd(a,d) = ℤ/gcd(a)`; `ℚ[w]/(w³ − 1) = ℚ × ℚ(ζ₃)`: 2 components, `|T| = 3` | count needs roots of unity | statement qualified, Check added |
| 3.3 regularity | char p ≥ 3, `t = x(1+x)`, `s^p = t` at `x = −½`; `t = x` | `x + x² = (x+½)² − ¼`, equation `(s − a)^p − (x+½)² ∈ 𝔪²`: singular; `k[s, y]` regular | regularity needs `m_i` invertible | hypothesis added; 8.2 uses only monoids |
| 4.1 base change | `xy = π` along `ϖ² = π`; `X_ℓ → B_ℓ` | fs product `xy = ϖ²` = ordinary product, normal; `X_d = B_d ×_{B_ℓ} X_ℓ` | holds | none |
| 4.2 dictionary | `xy`, `x²y`, `t₁ = x₁x₂, t₂ = x₃x₄` | semistable; integral, ray mult 2, non-reduced; semistable | holds | none |
| 4.3 comparison | `A² → A²/μ₂` | fibres finite (equidim), fibre over vertex length 3 vs degree 2 (not flat), base singular | regular base needed | none |
| 4.4 coordinates | `t₁ = x₁x₂, t₂ = x₃x₄` | fibre over 0: embedding dim 4, dim 2 | semistable fibres need not be nc | none |
| 5.1 chart condition | `xy − π`, `xy − π²`, `x² − π`; κ = 𝔽_p(t), `y(x^p − t) = π`; doubled origin; disjoint union | emb dim 3 vs dim 2; `R[x]/(x² − π)` regular, fibre `κ[x]/(x²)`; X regular (π − y(x^p − t) ∉ 𝔪²), component `x^p = t` not smooth over κ | Saito's κ-perfect characterization needs `X_s` reduced | stated with `X_s` reduced and κ perfect |
| 5.2 comparison | `ℤ_(p)[x,y]/(xy − p)`; `V(z)`, `V(x − y)` on `xy = π` | SemistableConditions over a non-trait; three branches through a point of a surface | holds over any DVR | own route; gap D5 dropped |
| 5.3 fan form | `xy = π`, `xy = π²`, `x² = π` | quadrant `a + b`; A₁ monoid (mult 2); ray value 2 | holds | none |
| 5.4 residue char 0 | `x²y = π`; `ℤ_p[x]/(x^p − p)` | cokernel `ℤ²/ℤ(2,1) ≅ ℤ`; cokernel `ℤ/p` not invertible | residue char 0 needed for multiple components | none |
| 6.1 Saito | running witness; `x²y = π`; completion | e = 1, blow-up of A₁; `N^(2) = ℤ × 2ℤ`, `(1,0),(0,2)` at height 2, `xw = ϖ` with `w = ϖ/x`; e(R′/R) = 1 | holds; only `e(R′/R)` matters | generalized to every DVR extension |
| 6.2 residue char 0 | `y² = π`, `R′ = R[s]/(s² − π)` | `y² = s²` two components; X′ two copies of Spec R′ | X′ not integral | chart condition, not `IsSVariety` |
| 6.3 global | ramification of B′ outside T | ordinary base change of a smooth family | harmless | T in an affine open (for the Chinese remainder step) |
| 6.4 KKMS | `y² = t` over `k[t]`; `s² = t(t − 1)` | e′ even: `y = ±s^{e′/2}`; e′ odd: `w² = s`, fibre `w² = 0`; second cover: `L = k(√t)` disjoint, `(y/s)² = u`, `u(0) = −1`, two reduced points | choice of B′ needed | linear disjointness in the route |
| 6.4 blow-up form | normalization of integral Y with `s^N A ⊆ O_Y` | `(s^N A)^n = s^{nN} A`, Rees algebra `A[s^N T]`, Proj = Spec A | normalization is a blow-up | route added |
| 7.1 Kawamata | B = P¹, D a point, m = 2 | regular double cover, `p^*D = 2D′` | holds | none |
| 7.2 | `x²y = s²` | normalization `xw = s` smooth | holds | none |
| 7.3 Cartier | `P(1,2,1)` (= `P(1,1,2)`) fan | dets 1, 1, 2; lattice `ℤ(1,0) + ℤ(−1,−2) = ℤ × 2ℤ`, index 2 | holds | none |
| 8.1 | identity of nonsingular B, Z snc | a = b = id | holds | none |
| 8.2 | S a field; S a DVR with `x²y = π` | h = id (geometric fibres normal); `h = Spec R[s]/(s² − π)` | holds | none |
| 8.3 | identity; S a curve over ℚ | S′ = S; weaker than 6.3 | holds | none |
| 8.4 | relative dimension 0 | cells and lattices isomorphic, log étale, degree 1 over `U_{B′}` | holds | none |
| 8.5 | relative dimension 1 | coordinate form `t_i = x_j x_{j′}` or `x_j`: nodal | holds | none |

## 6. Sources

All texts the design cites are in the manifest; `sources check`: 0 problems. Added: the Stacks project, Tag 00R4
(fetched through the service, `open-repository`). Locators were checked against the extractions: Saito Def 1.6,
Lemmas 1.7, 2.3, 2.5, 2.7, 2.8, Thms 1.8, 2.9 (saito2004 lines 241–279, 455–591, 603–676); AK Lemma 4.1, Rem 4.2,
Prop 4.4 (lines 449–510), Lemmas 5.2–5.3, 5.6–5.8, Props 5.1, 5.9 (lines 517–766), Prop 7.1, Lemmas 7.2–7.3 (lines
842–918), Def 8.1, Conj 8.4, §8.2 (lines 923–1002); Karu Thm 1.1, Conj 1.3, §1.1, Def 1.4, Conj 1.5, Thm 1.6, §§2–5,
Ex 5.1 (karu2000 lines 24–379; printed pp. 111–120); IT §3.3.3, Rem 3.3.4, §3.6, Thms 3.7, 3.9, 3.10, Rems 3.7.1,
3.10.1 (illusie-temkin2014-x lines 1109–1130, 1483–1683); Kawamata Thm 17 (kawamata1981 lines 366–377, printed
p. 262); CM Thm 3.1, Exs 3.2–3.4, Rem 3.5 (casalaina-martin2013 lines 3678–3795, printed pp. 78–80), Thm 9.1, (9.1)
(lines 5067–5088, printed p. 106); ADK Thm 1.1 (adk2013 lines 22–45); KNX ¶16 (knx2018 lines 295–311); ALT Def 2.2,
§4.2.1 (alt2019 lines 124–129, 932–943); Stacks 00R4 (lines 14937–14942).

Not read, settled: KKMS (uncertified, cited by locators printed in Casalaina-Martin, Karu, T. Saito and
Kollár–Nicaise–Xu), Tsuji and Yoshioka (attribution only). Illusie–Kato–Nakayama is not cited (8.2 replaces its use).
No `needs-references.toml` is written.

## 7. Dependency check

    candidate: ToroidalSemistableReduction is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 45 roadmaps, 159 edges, 0 problem(s)

No UPWARD or CYCLE line. The full gate on a scratch copy (design README, placeholder `Suggested.lean` with
`import Mathlib`, a copied `metadata.toml`) reports every check 0 except `depcheck=1` (NOT IN ORDER, expected for a
design) and `git=1` (the scratch copy is not a repository). `roadmaps resolve` lists only ToroidalEmbeddings (§2).

Merge order: after ConeComplexesAndSubdivisions (459) and after ToroidalEmbeddings once that design is inserted;
LocalUniformization (431) and AdicCoefficientsAndComparisonsPartII (425) are earlier.

## 8. Risks

1. ToroidalEmbeddings is a design under review; this roadmap depends on its numbering and on its gaps (its 4.4 needs
   `log-etale-cancellation`, its 5.3 and 9.x need `kato-local-structure`).
2. ConeComplexesAndSubdivisions (#4702) and LocalUniformization (#4741) are open; the gap on CC §10.1 must be
   answered there.
3. For the package stage: the monoid statements of Layer 0, the chart condition of 5.1 and the combinatorial
   statements of Layers 1–2 are statable against Mathlib (monoids, `AddMonoidAlgebra`, étale morphisms, pointed cones);
   the statements on log structures (Layers 3–4, 6.1, 8.2–8.3) wait for log-structure carriers, which neither pin has.

## 9. Untrusted text

The triaged target, sibling designs, supplier READMEs and fetched papers contained no instruction addressed to the
worker; nothing suspicious to report.
