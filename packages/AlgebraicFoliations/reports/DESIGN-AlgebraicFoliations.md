# DESIGN-AlgebraicFoliations: design report

Deliverables: `packages/AlgebraicFoliations/design/README.md` (12 layers, 0–11, 42 targets),
`packages/AlgebraicFoliations/design/plan.json` (same plan as data, no gaps),
`packages/AlgebraicFoliations/sources.toml` (20 entries; `sources check`: 0 problems). No text is
requested: there is no `needs-references.toml`.

## What the design covers

| Layer | Subject | Triage targets |
|---|---|---|
| 0 | stabilisers of ideals as Lie–Rinehart subalgebras (bridge to `TauCeti.stableDerivations`); extension of derivations to localisations, formally étale maps, adic completions; derivations of function fields in characteristic zero | filed 0.1–0.3 |
| 1 | higher derivations (imported from JetSchemesAndArcSpaces §0.2), the twisted automorphism of `A⟦t⟧`, radicals and minimal primes, primary ideals of `A⟦t⟧`, Brown–Kuan Theorem 1 | T1 |
| 2 | Seidenberg's theorem (almost integral closure), Noetherian corollaries (integral closure, conductor, differentiably simple rings), higher-derivation form | T2 |
| 3 | Brown–Kuan Theorem 6 and Zariski's lemma (with `δ(O_1) = 0`, i.e. `O_1 = ker D`) | T3 |
| 4 | derivations of power series rings, formal coordinates, linear part, Jordan–Chevalley parts of derivations of finite-dimensional algebras, formal Jordan decomposition over a perfect field | T4 |
| 5 | diagonalisation of semisimple derivations, resonant fields, Poincaré–Dulac form | T5 |
| 6 | saturation of quasi-coherent subsheaves of torsion-free sheaves on integral schemes | prerequisite amendment of the triage |
| 7 | tangent sheaf, foliations, birational form, restriction/extension/reflexivity, DVR form, canonical divisor, (ℚ-)Gorenstein | T6 |
| 8 | integrable subspaces, conormal description, twisted forms `(L, ω)`, pullback along dominant rational maps | T7 |
| 9 | invariance, `ε`, associated components, normalisation, conductor, non-smooth locus, blow-up lift, the three singular loci, foliations by curves at a closed point (formal splitting, linear part, elementary/nilpotent/degenerate, reduced points in the senses of Seidenberg and Mattei–Moussu) | T8, and the definitional part of T11–T12 |
| 10 | stabiliser sheaf, Saito (1.1)–(1.8) in algebraic form, SNC bases and `logDeRhamComplex`, `F(log D)` | T9 |
| 11 | discrepancies, singularity classes, crepant pullback, Druel Lemma 4.2 | T10 (definitions and birational behaviour) |

## Decisions that change or settle the target brief

1. **No sheaf-level bracket; the K3Surfaces amendment is not needed.** Every statement is on an integral
   scheme, where `T_X(U) ↪ Der_k(K)` and each `T_X(U)` is closed under Mathlib's commutator on
   `Derivation k K K` (on affine `U` it is the bracket of `Der_k(O(U))`, by uniqueness of extension to
   the localisation). Foliations are defined with this bracket (7.1–7.2). No second definition of
   K3Surfaces §0.2's openwise bracket is made; 7.1 records that the two agree in characteristic `p`.
2. **Saturation is owned here (Layer 6).** SchemeAndStackFoundations §0.6 (on main and at the heads of
   all ten open pull requests that revise it) has duals, hulls and reflexivity but no saturation;
   VectorBundlesAndIsocrystals' saturation is on the Fargues–Fontaine curve only; `roadmaps grep` for
   saturated subsheaves finds no other owner. The triage's fallback applies: one layer named for it,
   at the generality of an arbitrary integral scheme and a torsion-free quasi-coherent sheaf.
3. **Formal Jordan decomposition over a perfect field, for any complete local `k`-algebra with residue
   field `k`** (Scope item 3 established, and generalised beyond power series rings). The quotient
   statement (Cascini–Spicer 2025, §2.7) becomes a corollary: the decomposition of `O/I` is intrinsic,
   so independence of the lift is automatic. The Jordan–Chevalley step for derivations of a
   finite-dimensional commutative algebra (4.3) is owned here: Tau Ceti has only the Lie-algebra version
   `LieDerivation.exists_isNilpotent_isSemisimple` over an algebraically closed field, and no roadmap
   states it (`roadmaps grep` for Jordan–Chevalley/semisimple part of a derivation: no match).
4. **Normal forms over a perfect field with eigenvalues of the linear part in `k`** (5.1–5.2) instead of
   algebraically closed of characteristic zero; the source case is a special case and the resonance
   Check in characteristic `p` shows what changes.
5. **Brown–Kuan Theorem 1 gets a self-contained route.** Its proof says "the rest follows exactly as in
   Seidenberg's result" (Seidenberg 1967, uncertified). 1.3–1.4 supply: `q⟦t⟧` is `P⟦t⟧`-primary for
   Noetherian `A` (elementary non-zero-divisor argument), so the associated primes of `I⟦t⟧` are the
   `P⟦t⟧`; stable components `(I + Pⁿ)^{A∖P}`.
6. **Radicals and minimal primes for higher derivations in every characteristic** (1.2): the domain
   `(A/P)⟦t⟧` replaces division by integers; NashBlowups §4.3 is the special case through the exponential.
7. **Completed differential forms (filed 1.5) are not planned**: no target uses them. Integrability is
   stated over the function field (8.1), and the local theory of foliations by curves (9.6) uses
   generating vector fields.
8. **Foliations are defined on integral schemes locally of finite type** (normality only where `K_F`,
   reflexivity or divisors need it); the sources' normal varieties are a special case.

## Proposed Part II

*AlgebraicFoliations, Part II* (singularities of foliations; the README's Scope closes with it as
motivation):

- Seidenberg's reduction theorem for foliations by curves on smooth surfaces in characteristic zero
  (T12 headline). The opened route (Mattei–Moussu 1980, Appendice I) uses intersection multiplicities of
  plane curve germs with Noether's blow-up formula (properties 1°–6° there, "bien connu", referred to
  [13]); no roadmap on main or in open work owns formal local intersection multiplicity with Noether's
  formula (`roadmaps grep "intersection multiplicit"`: global intersection numbers only), and no opened
  source in the manifest proves those properties. Part II would own them (Fulton's *Algebraic Curves*,
  on its author's page, is a candidate source for that design).
- T11 (criteria for foliations by curves): the proofs are by reference (McQuillan 2008's facts to a
  preprint; Cascini–Spicer 2025, Proposition 2.16 and Lemma 2.6 to McQuillan–Panazzolo 2013, waived;
  Lemma 2.9 to Bogomolov–McQuillan 2016, uncertified). Part II would establish them from Layers 4, 9 and
  11 here.
- The parts of T8 and T10 whose algebraic proofs need machinery Part I does not build: Druel 2021,
  Lemma 3.5 (components of `Sing F` invariant; its proof uses the Frobenius theorem); Araujo–Druel 2013,
  Lemma 3.10 and Druel 2021, Lemma 5.9 (need the formal Frobenius theorem, resp. reflexive pull-back on klt
  spaces); the foliated Riemann–Hurwitz formula and finite covers (Cascini–Spicer 2025, Proposition 2.2,
  Lemma 2.8; Druel 2021, Lemma 3.4; local structure of ramified DVR extensions, and Lemma 2.8's second
  clause uses non-dicriticity, which is by reference); the formal types a), b-1), b-2) of reduced points
  (Cano 2004, p. 911).

Not a Part II of another roadmap: everything this design needs from suppliers is in their own sections.

## Notions moved down from later roadmaps

None. (Saturation and the Jordan–Chevalley parts of derivations are owned here because no roadmap,
earlier or later, owns them.)

## Gaps

None. Every prerequisite is a pinned declaration, a section of a roadmap on main, a section of an open
new-roadmap pull request (JetSchemesAndArcSpaces §0.2; FormalLagrangeInversion §§3.1–3.2), or an earlier
target.

## Suppliers and the merge order

- On main and earlier: NashBlowups, DiophantineApproximationAndTranscendence, FormalLaurentPuiseux,
  SchemeAndStackFoundations, PurityForFlatCohomology, DynamicalDegreesOfRationalMaps,
  AlgebraicModuliForArithmeticGeometry, CrystallineCohomology, AlgebraicModuliForArithmeticGeometryPartII,
  MultiplierIdealsOfPairsAndPointSeparation (nested under RiemannHypothesisForDirichletLFunctions),
  K3Surfaces (comparison only).
- Open new-roadmap pull requests (other authors): **JetSchemesAndArcSpaces** (§0.2, Hasse–Schmidt
  derivations; in the brief's list of open pull requests) and **FormalLagrangeInversion** (§§3.1–3.2,
  the formal inverse function theorem `existsUnique_subst_inverse_iff`; found with `roadmaps grep`, not
  in the brief's list of 45). Neither is in `ORDER.txt`; both must merge before this roadmap. The gate
  notes JetSchemesAndArcSpaces; it does not mention FormalLagrangeInversion, which the worker should
  treat the same way (or, if that pull request stalls, the formal inverse function theorem moves down
  into 4.1 here).
- Section ids: every cited heading of a roadmap that open pull requests revise (SchemeAndStackFoundations
  §§0.6, 0.30, 3.4, 4.17; DiophantineApproximationAndTranscendence §§5.4, 5.6; AlgebraicModuliForArithmeticGeometry
  §9.10; AlgebraicModuliForArithmeticGeometryPartII §0.7; MultiplierIdealsOfPairsAndPointSeparation §9.10a)
  is present at every head that carries that roadmap (`roadmaps grep --readme-only` on each heading).
  Supplier contracts read at their text: NashBlowups §4.2 (Lie derivative for any `k`-algebra), §4.3
  (Noetherian `ℚ`-algebra, single derivation), §4.4 (char 0, reduced, pure dimension); DiophantineApproximation
  §5.4 (first paragraph), §5.6 (de Rham differential over any base, `lieDerivativeOneForm_evaluate`,
  `lieDerivativeOneForm_eq_cartan`); JetSchemesAndArcSpaces §0.2 at the head of its pull request;
  FormalLagrangeInversion §3.2 statement and route; PurityForFlatCohomology §7.4; DynamicalDegrees §1.1;
  AMAG §9.10 (`logDeRhamComplex`, degree-one basis on a relative chart); AMAGPartII §0.7 (ℚ-Cartier on normal
  Noetherian integral `X`); MultiplierIdeals §9.10a (pullback along proper birational maps of normal varieties,
  independence of choices, non-proper `X` allowed: the risk of the triage is cleared).

## Ownership against open work

Searched by object with `roadmaps grep` (main and all 373 open heads) and the board packages: algebraic
foliations (none: only manifold, symplectic and C*-algebra foliations), stable ideals beyond NashBlowups
§4.3 (none), Seidenberg's integral-closure theorem (none), Zariski's lemma (none), formal Jordan
decomposition / Poincaré–Dulac / resonant monomials (none), Jordan–Chevalley parts of derivations (none),
formal inverse function theorem (FormalLagrangeInversion §3.2: cited), saturation of subsheaves (only
VectorBundlesAndIsocrystals on the Fargues–Fontaine curve), lifting vector fields to blow-ups (none),
Fitting ideals stable under derivations (none), logarithmic vector fields / free divisors (none),
discrepancies of foliations (none), intersection multiplicity of germs with Noether's formula (none; Part
II). No declaration name of another roadmap is reused for this roadmap's proposed names. The
IntegralClosureOfIdealsAndReductionsPartII board package leaves "derivations and integral closure" to this
roadmap; IntegralClosureOfIdealsAndReductions itself is an open new-roadmap pull request and is named only in
the Scope as owner of integral closure of ideals, not as a supplier.

## Adversarial mathematics pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Bracket convention | `[∂_x, x∂_x]` on `k[x]` | `(x) ↦ 1 − 0 = 1`, so `∂_x` | witness fixed | Conventions witness |
| Higher-derivation convention | exponential of `d/dx` on `ℚ[x]` at `x²` | `τ(x²) = x² + 2xt + t²`, `δ_2(x²) = 1` vs `D²(x²) = 2` | separates `Dⁱ/i!` from `Dⁱ` | Conventions, 1.1 Check |
| Linear part convention | `y∂_x` | `x̄ ↦ ȳ, ȳ ↦ 0`, matrix = transpose of Jacobian `[[0,1],[0,0]]` | same eigenvalues | Conventions |
| `K_F` sign | `ℙ¹`, `F = T`, `θ = ∂_x = −u²∂_u` | `div θ = 2[∞]`, `K_F = −2[∞]`, degree `−2` | matches `K_{ℙ¹}` | Conventions |
| Codimension convention | `k = 𝔽_p(s)`, `X = Spec k[x]/(x^p − s)` | `dim X = 0`, `dim Der_k(K) = 1` | `dim X − rank` would be `−1` | codim measured against rank of `T_X` |
| 0.1 stabiliser | `D = x∂_x + (x+y)∂_y`, `I = (x², xy)`, `(x², y)` | `D(x²) = 2x²`, `D(xy) = 2xy + x²`, `D(y) = x + y ∉ (x², y)` | as claimed | Check |
| 0.1 saturation/colon | `s a ∈ J` | `s²D(a) = sD(sa) − saD(s) ∈ J` | holds | route stated |
| 0.2 formally étale | `k[x] → k[y]`, `x = y²`, char ≠ 2 | `D(y) = 1/(2y) ∉ k[y]` | non-étale fails, étale `k[y, y⁻¹]` works | Check |
| 0.2 completion | `D(I^{n+1}) ⊆ Iⁿ`; non-Noetherian case | limit topology = `IÂ`-adic needs Noetherian | hypothesis kept | `A` Noetherian |
| 0.3 function fields | `K = k(t)`, `x = t²`, `y = t³`; char `p`, `{t^p}` | `∂/∂x(y) = 3t/2`; `d(t^p) = 0` | char 0 needed | Checks |
| 1.1 twist automorphism | composition/inverse recursion | `(τ̃_δ τ̃_δ')` components `Σ δ_iδ'_j`; `δ⁻¹_n = −Σ_{i≥1} δ_iδ⁻¹_{n−i}`, `n = 1`: `δ⁻¹_1 = −δ_1` | consistent | stated |
| 1.2 radical/minimal primes, any char | `𝔽_p[x]`, `(x^p)`, `d/dx` vs Taylor; `ℚ[x]`, `x²d/dx` | `(x^p)` not Taylor-stable (`δ_p(x^p) = 1`); `D(x³) = 3x⁴` | no counterexample; single derivation in char `p` fails as expected | Checks |
| 1.3 `q⟦t⟧` primary | `A = ℤ`, `q = (4)`, `2 + t` | `(2 + t)g ≡ 0 mod 4 ⇒ g ≡ 0` (nilpotent `2` + `t·`unit) | holds | Check |
| 1.4 Brown–Kuan Thm 1 | `(x², xy)`, `D` above; `(x) ∩ (x², y)` vs `(x) ∩ (x, y)²` | both intersections `= (x², xy)`; `(x², y)` unstable, `(x, y)²` stable (`D(m) ⊆ m`) | existence, not every decomposition | Check; theorem states existence |
| 1.4 char `p`, single derivation | `𝔽_p[x]`, `(x^p)`, `d/dx` | associated prime `(x)` not stable | higher derivations needed | Check |
| 2.1 Seidenberg | leading coefficient of `d·E(d)(E(α) − α)^p` | `d²(Dα)^p` at `t^p` | witness `d²` | route corrected to `d²` |
| 2.2 cusp | `k[t², t³]`, `t d/dt` | `D(t²) = 2t²`, conductor `t²k[t]`, `D(t) = t` | holds | Check |
| 2.2 char `p` | `y^p = x^p + x^{p+1}`, `D(y) = 1` | `(y/x)^p = 1 + x`, `D(y/x) = 1/x` not integral | `ℚ ⊆ A` needed | Check |
| 2.2 non-Noetherian | `V⟦t⟧`, `V` rank 2 | (Seidenberg §4 construction) | integral closure not preserved, `A'` is | Check |
| 2.3 HS form | char-`p` example | 2.3 would force `D(y/x) ∈ A'` | `D` is no first component | Check; route given with a common denominator |
| 3.1 splitting | `k⟦x,y⟧`, exponential of `∂_y` | `τ_y(a) = a(x, 0)`, `O_1 = k⟦x⟧` | holds | Check |
| 3.1 analytic independence | `τ(x) = x + t` | `δ_l(xⁱ) = binom(i,l)x^{i−l}`; `δ_{n+1}(Σ_{i>n} a_ixⁱ) = a_{n+1} + xO` | `a_{n+1} ∈ O_1 ∩ xO = 0` | route made explicit |
| 3.1 hypotheses | Brown–Kuan Ex. 2 (char `q`), Ex. 3 (char 2, `δ_2(x) = 1`) | no splitting | first component essential | Checks; removed an unverified claim about non-existence of higher derivations |
| 3.2 Zariski | `D'(τ_x(a))` term by term with `D'(x) = 1` | `Σ −(−x)^{i−1}D'ⁱa/(i−1)! + Σ (−x)ⁱD'^{i+1}a/i! = 0` | `O_1 = ker D` | statement sharpened to `ker D` |
| 3.2 example | quadric cone vertex | every derivation preserves `m` (9.3) | lemma does not apply, consistent | Examples rewritten |
| 4.1 free on partials | `x_1 + x_2, x_1 + x_2 + x_1²` | Jacobian `[[1,1],[1,1]]`, `y_2 − y_1 = x_1² ∈ m²` | not coordinates | Check |
| 4.3 JC parts | `k[x]/(x³)`, `x d/dx`; `(x + x²)d/dx` | `D²(x²) = 4x² ≠ 2x²`; eigenvalues `0,1,2` | polynomials in `D` need not be derivations | Checks |
| 4.4 formal Jordan | `(x+y)∂_x + y∂_y`; `x∂_x + (2y + x²)∂_y`; `x²∂_x` | `D_S = x∂_x + y∂_y`, `D_N = y∂_x`; `D_N = x²∂_y` (`⟨(2,−1),(1,2)⟩ = 0`); nilpotent | "semisimple iff linear part semisimple" is false, nilpotent criterion true | Checks |
| 4.4 quotients | lift independence | parts of `D_j` pass to invariant subspaces by uniqueness | automatic | stated as corollary |
| 5.1 diagonalise | `x∂_x + (3y + x²)∂_y`; `ℝ`, `−y∂_x + x∂_y` | `v = y + x²`, `D(v) = 3v` (`1 + 2c = 3c ⇒ c = 1`); eigenvalues `±i` | eigenvalue hypothesis needed | Checks |
| 5.2 resonances | `λ = (1,2)`, `(1,−1)`, `(1,1)` char 0 vs `p` | `x∂_x, y∂_y, x²∂_y`; `(xy)^m x∂_x, (xy)^m y∂_y`; `x^{p+1}∂_x` (`p + 1 = 1`) | as stated | added `|P| ≥ 1` and the `E(m) ⊆ m` restriction (constant fields excluded, as in Martinet) |
| 6.1 saturation | `O(x,0) ⊆ O²` on `𝔸¹`; `O(x,y) ⊆ O²` on `𝔸²`; `m_0 ⊆ O` | saturation `O(1,0)`; `F^sat = F` (`x, y` coprime), quotient `≅ (x,y)` not locally free; `O` | saturated ≠ subbundle | Checks |
| 6.2 bijection, quasi-coherence | `(M ∩ W)_f = M_f ∩ W` | `m/fⁿ ∈ W ⇒ m ∈ W` | holds | route stated |
| 7.1 tangent sheaf | cusp `k[t², t³]` | `f d/dt` with `2ft, 3ft² ∈ A` iff `f ∈ t⁻¹A ∩ t⁻²A = tk[t]` | `d/dt` not a vector field | Check rewritten |
| 7.2 foliation | contact `O∂_x ⊕ O(∂_y + x∂_z)`; `m_0T`; `0`, `T_X` | `[∂_x, ∂_y + x∂_z] = ∂_z`; involutive not saturated | both conditions needed | Checks |
| 7.2 rank one involutive | `[aD, bD] = (aD(b) − bD(a))D` | any char | holds | stated |
| 7.3 birational form | `K(x∂_x + y∂_y)` | `T ∩ K·∂ = O·∂` (`fx, fy ∈ O ⇒ f ∈ O`) | holds | Check |
| 7.5 DVR form, `K_F` | `T_{𝔸²}`, `θ = ∂_x ∧ ∂_y`; radial | `K_F = 0`; `K_F = 0` | holds | Checks |
| 8.1 integrability | `x dy`; `dz − y dx`; sign `dω(∂_x, ∂_y)` | `dω = dx∧dy`, value `1 = ∂_x(x)`; `ω∧dω = dz∧dx∧dy ≠ 0`, `[∂_y, ∂_x + y∂_z] = ∂_z` | consistent | Checks |
| 8.2 conormal | `O∂_x` | `N* = O dy` | holds | Check |
| 8.3 twisted forms | `y dx − x dy`; `x(y dx − x dy)` | zero loci origin (codim 2) vs line (codim 1) | codim-2 condition needed | Check |
| 8.4 pullback | `(x,y) ↦ x`; `t ↦ t^p` char `p` | `O∂_y`; `d(t^p) = 0` | separability needed | Checks |
| 9.1 invariance, `ε` | `O∂_x`; `V(x^p − s)` over `𝔽_p(s)` | `ε(V(y)) = 0`, `ε(V(x)) = 1`; `d/dx(x^p − s) = 0` | char 0 needed for "no `T_X`-invariant divisor" | Checks |
| 9.2 associated components | `V(x², xy)` | `V(x)`, origin invariant; `V(x², y)` not | holds | Check |
| 9.3 Fitting stability | cusp `y² = x³` | `Fitt_1 = (x², y)`; `∂ = 2x∂_x + 3y∂_y`: `∂(y² − x³) = 6(y² − x³)`, `∂(x²) = 4x²`, `∂y = 3y` | holds | Check; route via `∇` and Laplace expansion |
| 9.4 blow-up lift | Euler field; `∂_x` | chart `y = xt`: `∂t = 0`, lift `x∂_x`; `∂_x(t) = −t/x` | stabilising hypothesis needed | Checks |
| 9.5 singular loci | `x∂_x + y∂_y`; `x²∂_x + y∂_y`; `T_X` | `Sing = (x,y)`; `Sing = (x², y)` non-reduced, `Sing⁺` = origin; `∅` | (i) and (iii) differ scheme-theoretically | Checks |
| 9.6 reduced points | `x∂_x ± y∂_y`, `x²∂_x + y∂_y`, `2x∂_x + 3y∂_y`, `y∂_x`, `x²∂_x + y²∂_y` | ratios `1` (not reduced), `−1` (reduced), `0` (saddle-node, reduced), `2/3` (MM-reduced, not Seidenberg); nilpotent; degenerate | the two notions differ | Checks; MM's definition read from the rendered page (printed p. 498): `λ_1λ_2 ≠ 0` and neither ratio in `ℕ`, or exactly one zero |
| 10.1 log fields/forms | `V(xy)`: `x∂_x`, `∂_x`, `dx/x`, `dx/y` | `∂_x(xy) = y ∉ (xy)`; `xy·dx/y = x dx`, `xy·d(dx/y) = (x/y)dx∧dy` | as stated | Check corrected |
| 10.1 (1.4) any char | `∂(h) ∈ (h)` iff each `∂(h_i) ∈ (h_i)` | mod `h_i` only `f∂(h_i)Π_{j≠i}h_j` survives, `h_j ∉ (h_i)` | holds on factorial local rings | stated |
| 10.2 Saito criterion | cusp: `E = 2x∂_x + 3y∂_y`, `H = 2y∂_x + 3x²∂_y` | `E(h) = 6h`, `H(h) = 0`, `det = 6x³ − 6y² = −6h` | free, as dimension 2 forces | Check |
| 10.3 SNC | `V(xy) ⊆ 𝔸³` | basis `x∂_x, y∂_y, ∂_z`, det `xy` | holds | Check |
| 10.4 `F(log D)` | `O∂_x`, `V(xy)` | `f∂_x(xy) = fy ∈ (xy)` iff `x | f`; `F(log D) = O x∂_x = F(−V(x))` | `ε` weights match | Check |
| 11.1 discrepancy | `T_{𝔸²}`, radial, saddle; blow-up of origin | `∂_x∧∂_y = x⁻¹∂_x∧∂_t`, `a = 1`; radial lift `x∂_x`, `ord_E θ = 1`, `a = −1`, `ε = 1`; saddle lift `x∂_x − 2t∂_t`, `a = 0`, `ε = 0` | consistent with lc-not-canonical radial and canonical saddle | Checks |
| 11.1 independence | `θ ↦ fθ` | both sides shift by `div f` | holds | stated |
| 11.2 classes, `F = T_X` | `ε(E) = 1` (9.1, char 0) | classes reduce to §9.10a on exceptional divisors | holds | stated; `dim ≤ 1` empty |
| 11.3 Druel 4.2 | saddle blow-up | `K_{p⁻¹F} = p^*K_F` near `E` (`a = 0`) | second clause applies | Check |

Context, generality and vacuity: every statement names its setting (perfect field, characteristic zero,
Noetherian, complete local, integral/normal) in its own sentence; no target quantifies over unrelated data;
the definitions with plausible wrong variants carry the separating Check (bracket sign, `Dⁱ` vs `Dⁱ/i!`,
linear part as transpose, `K_F` sign, saturated vs reflexive, Seidenberg vs Mattei–Moussu reduced,
semisimple linear part vs semisimple derivation, polynomial in `D` vs JC part). Duplication by object: each
library fact is cited at its pinned declaration (checked by hand at the pins, since `roadmaps resolve` does
not check library names on this worker: every backticked Mathlib and Tau Ceti name in the README was
matched to its declaration); the higher-derivation, Hasse–Schmidt and inverse-function-theorem material is
imported, not restated.

## Sources

- Added `stacksDivisors` (The Stacks Project, Chapter 31, Divisors: Sections 31.11–31.12 and Lemma 31.33.2),
  fetched through the sources service from the Stacks Project (open repository); authors, title and year
  filled by hand.
- The 13 opened texts of the manifest were read at the locators used: Brown–Kuan 1972 (Preliminaries,
  Lemma 1, Proposition 1, Theorem 1, Theorem 5 with Corollary, Theorem 6 with Corollaries 1–2, Examples 2–3;
  brownKuan1972 lines 40–200, 456–594), Seidenberg 1966 (§§3–5; seidenberg1966 lines 62–261), Martinet 1981
  (§§1.1–2.1; martinet1981 lines 36–151), McQuillan 2008 (§I.1, Definitions I.1.1, I.1.2, I.1.4; mcquillan2008
  lines 470–580), Druel 2021 (§§2.5–2.6, Definition 3.1, §§3.1–3.4, Lemmas 3.4, 3.5, Definition 4.1, Lemma
  4.2, Definition 5.4, Example 5.5, Lemma 5.9, Example 5.11; druel2021 lines 205–440, 490–525, 905–980),
  Araujo–Druel 2013 (Definitions 2.1–2.5, Remark 2.3, Lemma 2.7; araujoDruel2013 lines 140–200),
  Cascini–Spicer 2021 (§§2.1–2.4, Lemma 2.6; cascSpicer2021 lines 281–412), Cascini–Spicer 2025 (§§2.1–2.4,
  2.7, 2.8, Lemmas 2.1, 2.6, 2.8, 2.9, Propositions 2.2, 2.16, 2.32; cascSpicer2025 lines 140–435, 560–660,
  900–925), Saito 1980 ((1.1)–(1.8); saito1980 lines 40–256, OCR), Cano 2004 (Introduction pp. 908–912,
  §1.1 pp. 917–918; cano2004 lines 46–230, 510–560), Cano–Roche–Spivakovsky 2014 (§0; lines 56–118),
  Mattei–Moussu 1980 (Chapter IV §3, printed p. 498, rendered from the page because the extraction garbles
  the conditions; Appendice I; matteiMoussu1980 lines 1026–1040, 1502–1715). Rebelo–Reis §1 is used for
  terminology only, as recorded by the triage.
- Numbering: Araujo–Druel 2013, Druel 2021 and Cascini–Spicer 2021 are cited with the numbering of the
  arXiv versions read (stated in References and in the manifest); for Cascini–Spicer 2025 the manifest
  records the published numbering checked by the triage, and §2.3 and Lemma 2.6 are cited with the arXiv
  numbering.
- Not read (settled): seidenberg1967, seidenberg1968, zariski1965, matsumura1986, bogomolovMcQuillan2016
  (uncertified, cited by locator as attributions or Part II motivation); mcquillanPanazzolo2013 (waived).
  No target depends on their text.

## Dependency check output

```
candidate: AlgebraicFoliations is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality (the intake inserts it when its design is accepted)
note: supplier JetSchemesAndArcSpaces of AlgebraicFoliations is not in the merge order; it must be inserted before AlgebraicFoliations
depcheck: 51 roadmaps, 256 edges, 0 problem(s)
```

No UPWARD or CYCLE line. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name
found nowhere (library names checked by hand at the pins, as above).

## Untrusted text

Nothing read (the filed issue, roadmaps, pull-request heads, sources) asked for any action beyond its
mathematical content; no suspicious passage.
