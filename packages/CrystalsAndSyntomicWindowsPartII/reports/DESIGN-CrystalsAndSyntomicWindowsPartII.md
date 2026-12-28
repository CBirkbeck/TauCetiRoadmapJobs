# Report: DESIGN-CrystalsAndSyntomicWindowsPartII

Deliverables: `packages/CrystalsAndSyntomicWindowsPartII/design/README.md`,
`packages/CrystalsAndSyntomicWindowsPartII/design/plan.json` (32 targets, `validate_plan`: OK) and
`packages/CrystalsAndSyntomicWindowsPartII/sources.toml` (4 entries, `cited_for` and two locators
updated; `sources check`: 0 problems). No `needs-references.toml` was written: every text cited was read
from the cache (OAI26lib, OAI26TCD, MilneADT, SGA3-VIIA).

## What the design covers

A Part II of CrystalsAndSyntomicWindows, organised as the filed text numbers it (filed `§N` → minor id
`N`, as the triage and the family's consumers expect):

- **Layer 1, derivations in characteristic `p` and rings with a unit `p`-basis.** 1.1 (filed §1):
  powers, the chain formula, edges, fixed points, `dlog`, localisation and families detecting linear
  terms. 1.2 (filed §2): (PB), `coeff`, `π`, the Euler derivation `δ`, Frobenius, constants, stability,
  descent of fixed points, and the named paragraphs *Laurent examples*, *Lifting*, *Dual numbers*. 1.6
  (new): finite unit `p`-bases.
- **Layer 2, transport and the Cartier sequence.** 2.3 (filed §3): integration after an extension, the
  transport `Θ_D`, the restricted `p`-power with its comparison to the `p`-map of invariant derivations,
  coordinates, `𝔾_m`, integration over strictly henselian rings. 2.4 (filed §4): (Cross), (Cart) with
  clauses (1)–(10), the nearest text (Milne). 2.7 (new): the Cartier sequence as étale sheaves. 2.8 (new):
  `v^[p] = Frob_*(dV v)` for every smooth commutative group over a base of characteristic `p`.
- **Layer 3.** 3.5 (filed §5): notes, the pulse `τ_D`, the structure *pulse* with its ten laws, (Pulse),
  the lifting of fixed points, (RV).
- **Three additions** (filed Additions 1–3) as `gaps` entries with suppliers on main, stated in full
  under Exact supplier contracts: Addition 1 at the end of GaussManinAndKatzPCurvature Layer 2, Addition
  2 at the end of AbelianSchemesAndArithmeticModuli Layer A4, Addition 3 at the end of
  ReductiveGroupsPartII Layer RG2.3.

The general forms of the triage are 1.6 (its G3), 2.7 (its G1) and 2.8 (its G2). AbelianDualityOnToriPartII
cites "CSW II's G1 and G2": they are 2.7 and 2.8 (Downstream consumers says so by id).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Statement, "Scope", "What the statuses mean", "Owned elsewhere", "Notation" (unnumbered) | Summary; Conventions (rings, groups, tangent modules, frames, routes and statuses, named classes); Scope and ownership | reworded |
| §1(a) Powers | 1.1(a) | reworded; first and last clauses cited: PCurvature §0.3 (`Derivation.pPow`, `Derivation.pPow_smul`), as filed |
| §1(b) Chain formula, (i), (ii), route | 1.1(b) | same (reworded); (i) with `S = R` cited: PCurvature §0.3; (ii) cited: PCurvature §1.4 (`Derivation.pow_add_iterate_eq_of_unit` with `a = −u⁻¹Du`, `b = −u⁻¹D^p u`) |
| §1(c) Edges | 1.1(c) | reworded; the automorphism form is Tau Ceti `Derivation.toDualNumberAut`, `TauCeti.derivationEquivInfinitesimalDualNumberAut` |
| §1(d) Fixed points | 1.1(d) | reworded, statuses as filed |
| §1(e) Logarithmic derivative | 1.1(e) | reworded, statuses as filed |
| §1(f) Localisation | 1.1(f) | extension and `D(I^(n+1)) ⊂ Iⁿ` cited: Tau Ceti `Derivation.extendOfIsLocalization`, `IsLocalization.eq_of_leibniz`, `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`; "detects linear terms" same |
| §1 Check | 1.1 Checks | reworded, two Checks added |
| §2(a) Definition | 1.2(a) | reworded; "Frobenius injective, `π(x^p) = x`" cited from Addition 1, which states them |
| §2(b) Euler derivation | 1.2(b) | reworded; the formula, `δt = t`, `δ^p = δ`, `ker δ`, `δ^(p−1)x = x − (πx)^p` cited from Addition 1 |
| §2(c) Frobenius, transfer of bases | 1.2(c) | same |
| §2(d) Constants | 1.2(d) | same |
| §2(e) Stability | 1.2(e) | same; the strict local ring is Tau Ceti's `TauCeti.StrictHenselization.algebra` |
| §2(f) Descent of fixed points | 1.2(f) | reworded; the collection's two lemmas are Mathlib `AlgebraicGeometry.Flat.epi_of_flat_of_surjective` and `AlgebraicGeometry.isRegularEpi_of_flat_of_surjective_of_isAffine`; status as filed |
| §2 Laurent examples, Lifting, Dual numbers | 1.2, the three named paragraphs | same (reworded) |
| §2 Check | 1.2 Checks | reworded, two Checks added |
| §3(a)–(f) | 2.3(a)–(f) | same (reworded), statuses as filed; the comparison of (c) carried with its T1 status |
| §3 Check | 2.3 Checks | reworded, one Check added |
| §4 Data, (Cross), (Cart) (1)–(10), Theorem, Route | 2.4 | same (reworded) |
| §4 Nearest text | 2.4, Nearest text | reworded |
| §4 Check | 2.4 Checks | reworded, one Check added |
| §5 Data, (a)–(e), lifting of fixed points | 3.5 Data, (a)–(e), *Lifting of fixed points* | same (reworded), statuses as filed |
| §5 Check | 3.5 Checks | reworded, one Check added |
| Addition 1 | Exact supplier contracts, From GaussManinAndKatzPCurvature; gap `unit-p-basis-logarithmic-units` | same (reworded); its three neighbours moved to Scope and ownership (comparisons) |
| Addition 2 | Exact supplier contracts, From AbelianSchemesAndArithmeticModuli; gap `biextension-tangent-vector-extension` | same (reworded); "Addition 7 (c)" written as AbelianDualityAndLifting's Addition 7(c) |
| Addition 3 | Exact supplier contracts, From ReductiveGroupsPartII; gap `lang-strictly-henselian` | statement same; route reworded: étaleness by unique lifts along square-zero thickenings (the route of Tau Ceti's finite-field case) in place of "a morphism of smooth schemes that is an isomorphism on differentials is étale", for which I found no citable statement in the tree |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; Provenance | reworded |

Citations as filed: "DivisorClassesOnSurfacesOverFiniteFields §5(b)" for (R₀) is a stale number; it is §10.6
at the head of that roadmap's pull request (`roadmaps show`, line "### 10.6 The resolution statement"),
corrected as a plain slip. All other cited ids (PCurvature, DerivedDeRhamCohomology, SchemeAndStackFoundations,
GaussManinAndKatzPCurvature, ReductiveGroupsPartII, AbelianSchemesAndArithmeticModuli, the family) are
carried; the family's filed `§N(x)` follow its convention `§N(x)` → `N`-numbered ids: Part I `§3(g)` →
CrystalsAndSyntomicWindows 2.3(g), `§4` → 3.4, `§1(a)` → 1.1(a); ADL `§1(g)` → 1.1(g), `§4` → 2.4, `§5(a)` →
3.5(a), `§6` → 3.6; ADL-II `§1(b)` → 1.1(b), `§2(c)` → 1.2(c) (checked at the ADL-II design head
0480525 and in the Part I and ADL triages).

## Beyond the filed text

- 1.6 (finite unit `p`-bases), 2.7 (étale form of (Cart)), 2.8 (`v^[p] = Frob_*(dV v)` for smooth
  commutative groups, complete route), with Checks; the filed statements stay beside them (1.2 as the
  case `r = 1`; 2.4 (4), (5), (9), (10) as stalks of 2.7; 3.5(e) as a case of 2.8).
- The remark in 3.5(e) that (RV) follows from 2.8 with no class argument.
- Checks added: the `dlog` sign, the normalisation of `δ`, the operator `π`, `tick` (Conventions); `p = 3`
  chain coefficient, fixed points on `𝔽_p[T]`, detecting linear terms (1.1); constants, *Lifting*
  non-example (1.2); the scaling correction term (2.3); necessity of (Cross) and of strict henselianity
  (2.4); sheaf versus sections (2.7); `𝔾_m`, `𝔾_a`, elliptic curves, the Frobenius twist (2.8);
  consistency of (ink) and (vectors) (3.5).
- Supplier contracts with ShimuraCompactifications §6.18 and FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §R07.1.1 (for 2.8), and the Mathlib and Tau Ceti names listed under Exact supplier contracts.
- The source SGA3-VIIA is cited at 4.2.1, 4.3, 4.3.3 and 6.1 (opened; pages printed 470–473, 482).

## Doubts about the filed text

- None on truth. Notes:
  - (Rig) is a named class of the filed statuses (3.5(d), (e)); the tree states the corresponding
    theorem over every base (AbelianSchemesAndArithmeticModuli §A0.3(1), as AbelianDualityAndLifting's
    filed text says). The statuses stay as filed.
  - Addition 3's filed route invokes "a morphism of smooth R-schemes that is an isomorphism on
    differentials is étale"; I replaced it by the infinitesimal-lifting route, which proves the same
    étaleness and is the route of `TauCeti.GroupScheme.formallyEtale_qPowerFrobeniusCommGrpHom_comp_sub_id`.
  - Plain slip corrected: DIV `§5(b)` → `§10.6` (above).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) `(cD)^p = c^p D^p` if `Dc = 0` | `𝔽_p[x]`, `D = d/dx`, `c = x^p` | Hochschild correction `(cD)^(p−1)(c)`: `(cD)(c) = c·D(x^p) = 0` | holds | none |
| 1.1(a) without `Dc = 0` | `c = x`, `D = d/dx` | `(xD)^p = xD ≠ x^p D^p = 0` | hypothesis needed | none (hypothesis filed) |
| 1.1(b) chain formula | `p = 2`; `p = 3` | `D²x_0 = a²x_2 + Da·x_1`; `D³x_0 = a³x_3 + 3a·Da·x_2 + D²a·x_1 ≡ a³x_3 + D²a·x_1` | holds | Check added |
| 1.1(b)(i) | `a = x`, `E = d/dx`, `𝔽_p[x]` | `x^p·0 + (xE)^(p−1)(x)·E = xE`; `(xE)^p(x) = x` | holds | Check |
| 1.1(b)(ii) | `u = x` on `𝔽_p[x, x⁻¹]`, `D = d/dx` | LHS `x⁻¹·0 = 0`; RHS `x^(−p) + (p−1)!·x^(−p) = 0` (Wilson) | holds | none |
| 1.1(b) char 0 | `ℚ[x]`, `(d/dx)²(x·x)` | `2 ≠ 0` | correctly excluded | Check |
| 1.1(c) edges | `D = 0`; zero ring | `edge_0` = inclusion; zero ring: unique section | holds | none |
| 1.1(d) fixed, `S = Spec k` | `d/dT` at `T ↦ T` and `T ↦ T^p` on `𝔽_p[T]` | `d/dT(T) = 1 ≠ 0`; `d/dT(T^p) = 0` | holds | Check added |
| 1.1(e) `dlog` sign | `𝔾_m`, `D = T d/dT`, `x = T` | `(T + εT)/T = 1 + ε` → `1`; reversed → `−1` | convention pinned | Check added |
| 1.1(e) `dlog_(rD) = r dlog_D` | `𝔾_a`, `r = T` | `edge_(TD)(x) − x = εTDx = T·(εDx)` | holds | none |
| 1.1(e) sum formula | `𝔾_m`, `D, E` derivations | `x⁻¹(D+E)x = x⁻¹Dx + x⁻¹Ex` | holds | none |
| 1.1(f) detects linear terms | `k[x]`, `P = (x)`, `{d/dx}`; `{0}` | `f = xg`, `f′ ∈ P ⇒ g ∈ P ⇒ f ∈ P²`; `f = x`, `s x ∈ (x²) ⇒ s ∈ (x)` | detects; `{0}` does not | Checks |
| 1.2(a) (PB) | nonzero perfect ring; zero ring; `𝔽_2(T)`, `t = T` | two expansions `t = (t^(1/p))^p t^0 = 1^p t^1`; zero ring: unique tuple; `𝔽_2(T) = 𝔽_2(T²) ⊕ T𝔽_2(T²)` | holds / excluded | Checks |
| 1.2(a) `π` | `𝔽_p[T, T⁻¹]`, `x = T^p`, `x = 1 + T` | `π(T^p) = T`; `π(1+T) = 1` | variant `c_0^p` gives `T^p`, refuted | Check |
| 1.2(b) `δ` | `𝔽_p[T, T⁻¹]`, `x = 1 + T`, `p ≥ 3` | `δ^(p−1)(1+T) = T = (1+T) − 1^p`; `(d/dT)^(p−1)(T) = 0` | `δ` right; `d/dT` refuted | Check |
| 1.2(b) Leibniz | `c^p t^i · d^p t^j`, `i + j ≥ p` | `δ = (i+j−p)(cdt)^p t^(i+j−p) = (i+j)·c^p d^p t^(i+j)` | holds | none |
| 1.2(b) `πb = b` | `𝔽_p[T, T⁻¹]` | `b_j = b_(pj) = … = 0` for `j ≠ 0`; `a = cT^n` ⇒ `a⁻¹δa = n` | `ker(π−1) = im dlog_1 = 𝔽_p` | Check |
| 1.2(d) constants | `δ` on `𝔽_p[T, T⁻¹]`; `D = 0` | `ker δ = 𝔽_p[T^(±p)]`; no `t` with `0 = t` unless ring 0 | holds; hypothesis needed | Check |
| 1.2(e) localisation | `x/m` | `x m^(p−1)/m^p = Σ(c_i/m)^p t^i`; relation ⇒ `n^p Σ c_i^p t^i = 0 ⇒ n c_i = 0` | holds | none |
| 1.2(e) étale | `R[x]/(x^p − x + 1)` over `𝔽_p[T, T⁻¹]` | derivative `−1` (unit), relative Frobenius iso (SSF §0.29) | (PB) passes | used in 2.7 Check |
| 1.2(f) descent | `X = 𝔸¹` | fixed ⟺ `δx = 0` ⟺ `x = (πx)^p` | agrees with 1.2(b) | none |
| 1.2 *Lifting* | `R = ℤ[T^(±1)]`; `R = ℤ[T^(±1), X]` | `g: T ↦ u` unique; with `X`, `g(X)` any lift | needs one-element basis | Check added |
| 1.2 *Dual numbers* | `p = 0`; `p = 1` | `0 | a+bε ⟺ a = b = 0`; `1` divides all | holds for every `p ∈ ℕ` | none |
| 1.6 | `k[T_1^(±1), T_2^(±1)]`; `t_1 = T, t_2 = T²` | `ker δ_1 ∩ ker δ_2 = k[T^(±p)]`; `T² = t_1² = t_2` two expansions | holds; non-example | Checks |
| 2.3(b) scaling | `𝔾_a`, `D = d/dT`, `a = T`, `v = 1` | LHS `(TD)^(p−1)(T) = T`; RHS `0 + T` | holds; without correction `0` | Check |
| 2.3(b) for `𝔾_a` | `F y = v_B` | `F^p y = F^(p−1)(v_B) = (D^(p−1)v)_B` | `Θ_D = D^(p−1)` | Check |
| 2.3(c) `v^[p]` | `𝔾_m`, `F = r z d/dz`, `y = z` | `dlog_F z = r`, `F^p z = r^p z` ⇒ `r^[p] = r^p`; `𝔾_a`: `0` | models `0`, `id` excluded | Check |
| 2.3(c) comparison | affine `G = 𝔾_m = Spec R[z^(±1)]`, `v = r` | `δ_v = r z d/dz`, `(δ_v)^p = r^p z d/dz = δ_(r^p)` | holds | none |
| 2.3(d) coordinates | `𝔾_m`, `v = x⁻¹Dx` | `Θ_D(v) = v^p + D^(p−1)v` = 1.1(b)(ii) | consistent | Check |
| 2.3(d) at identity of `k` | `k = ℤ` | transport undefined (`p ≠ 0` in `ℤ`) | hypothesis `D∘s = 0` on a ring with `p = 0` kept | none |
| 2.3(f) | `𝔾_m`, `R = 𝔽_p[T, T⁻¹]` (not strictly henselian) | `Θ_δ v = v ⟺ v^p + v − (πv)^p = v ⟺ πv = v`; integrable here (PID) | consistent with Addition 1(ii) | none |
| 2.4 (Cross) for `𝔾_m`, `J = id` | `s = s′ : ℤ → R` | `v^[p] = v^p = Frob_*(v)` | holds | none |
| 2.4 (3) needs (Cross) | `𝔾_m`, `J = 0`, `R = 𝔽_p[T, T⁻¹]` | `C(dlog_1 T) = π(1) − 0 = 1` | (3) fails without (Cross) | Check added |
| 2.4 (4) `𝔾_a`, `J = 0` | any (PB) ring | `πx = 0 ⇒ x = δ(Σ_(i≠0) i⁻¹ c_i^p t^i)` | exact | Check |
| 2.4 (5) | `L` linear, `C(x^(p)) = x − L(x^(p))` | Addition 3 special case | holds | none |
| 2.4 (10) needs strict henselian | `𝔽_p[T, T⁻¹]` | `(πb − b)_0 = 0 ≠ 1` | fails, as expected | Check |
| 2.4 `A = 0` | — | all terms `0` | degenerate holds | Check |
| 2.7 sheaf vs sections | `𝔾_m`, `R′ = R[x]/(x^p − x + 1)`, `b = x^p` | `πb − b = x − (x − 1) = 1` | exact as sheaves, not on sections | Check added |
| 2.8 identity | `𝔾_m` (`V = id`); `𝔾_a` (`V = 0`) | `v^p = Frob_*(v)`; `0 = 0` | holds | Checks |
| 2.8 twist | `𝔾_m` over `𝔽_p[T]`, `v = T` | `v^[p] = T^p`, `Frob_*(dV v) = T^p`, `dV v = T` | untwisted form false | Check |
| 2.8 computation | finite flat `H`, `d` derivation at counit | `d^(⊗p)∘N = p!·d^(⊗p) = 0`; `d^(⊗p)(c h^(⊗p)) = c d(h)^p`; `ε∘δ_d^(n+1) = d^(⊗(n+1))∘Δ^(n+1)` by induction | route closes | none |
| 2.8 reduction to `ker F` | `Frob` on `R[ε]` | `(a + bε)^p = a^p` | tangent vectors lie in `ker F` | none |
| 2.8 elliptic curves | ordinary / supersingular over `𝔽_p` | `V^*` on `ω` nonzero / zero (ShimuraCompactifications §6.18 Checks) | `v^[p] ≠ 0` iff ordinary | Check |
| 3.5(c) (Cartier) | `X = Y = 0`, `D^p = D`, `P = u⁻¹Du` | `P − D^(p−1)P − P^p = 0` by 1.1(b)(ii); RHS empty dot product `0` | holds | Check |
| 3.5(c) (ink)/(vectors) | `w = 0` | both give `dlog_D a + dlog_D b` | consistent | Check added |
| 3.5(c) `tick` | `(a+bε)(c+dε)` | `(ac)⁻¹(ad + bc) = a⁻¹b + c⁻¹d`; units of `R` ↦ `0` | additive | Check (Conventions) |
| 3.5(e) semilinearity | `a·v` | `(av)^[p] = a^p v^[p]`; `Frob_*(dV(av)) = a^p Frob_*(dV v)` | both `p`-semilinear | Check |
| 3.5(a)(ii) `Q` invertible | `Q` square over `k` | injective at every field point ⇒ `det Q` a unit | holds | none |
| Addition 1(ii), local `R` | `D = t⁻¹δ`, `x = t`, `a = −t⁻¹b` | `D^(p−1)(t⁻¹) = (−1)^(p−1)(p−1)! t^(−p) = −t^(−p)`; `D^p = t^(−p)(δ^p − δ) = 0`; `D^(p−1)(t⁻¹b) = −c_0^p t^(−p)`, so `t^p(a^p + D^(p−1)a) = (πb)^p − b^p` | matches PCurvature §2.3 | none |
| Addition 1(ii) global | `∇ = δ − b`, `πb = b` | `∇^p = δ − b^p − (b − b^p) = ∇` | `R = ⊕ t^i M_0` | none |
| Addition 1(iii) | `x^p − x = −c`, `b = x^p` | `πb − b = x − x^p = c` | holds | none |
| Addition 3 | `G` non-commutative, `Φ(gx)` | `gx f(x)⁻¹ f(g)⁻¹ = g Φ(x) f(g)⁻¹` | equivariance holds | none |
| Addition 3 lifting | square-zero `I`, lifts `x̃`, `x̃′` | differ by `u ∈ Hom(x^*ω, I)`, `f(u) = 0` since `df = 0`; `x̃ = y f(x′)` reduces to `Φ(x) f(x) = x` | unique lift: formally étale | route replaced |
| Addition 3 connectedness | `μ_2` over `𝔽_q`, `q` odd, `f` = Frobenius | Lang map `z ↦ z^(q−1) = 1` misses `−1` (RG-II §RG2.3.7 Check) | connected closed fibre needed | none (hypothesis filed) |
| Addition 2(c) | zero of `P` | `e` over `0` with `μ(e, e) = e`; negative via torsor | holds | none |

Context: every statement's standing hypotheses (`p = 0`, (PB), local, strictly henselian, smooth,
tangent basis) are in its own sentence; nothing relies on a variable block. Generality: 1.2 is the
one-element case of 1.6 (registered separately); 2.8 is stated for every smooth commutative group,
3.5(e) stays at its filed generality. Duplication by object: Tau Ceti's localisation of derivations,
`D(I^(n+1)) ⊂ Iⁿ`, edges as automorphisms, invariant derivations and strict henselisations are cited, not
restated; no ring-level unit `p`-basis, `δ`, `π`, `dlog` of group points, transport `p`-power, Cartier
sequence of a group or pulse exists at the pins (grep of both libraries, and `roadmaps grep` over main and
548 open heads: "unit p-basis", "logarithmic derivative of a point", "dlog_D", "restricted p-power",
"Cartier sequence", "relative Lang": no match beyond the known neighbours).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

The Cartier sequence for a finite unit `p`-basis with `r ≥ 2` elements, whose third term becomes closed
`1`-forms (1.6 stops before it), would be a further part in the direction of 2.4; it is not planned here.

## Gaps (planned additions)

| Slug | Supplier, layer | Needed by | Statement |
|---|---|---|---|
| `unit-p-basis-logarithmic-units` | GaussManinAndKatzPCurvature, Layer 2 (after §2.4) | 1.2(a), 1.2(b), 2.4 (6)–(10) | Addition 1 |
| `biextension-tangent-vector-extension` | AbelianSchemesAndArithmeticModuli, Layer A4 (after §A4.14) | 3.5(a), 3.5(d) step 6 | Addition 2; rests on AbelianDualityAndLifting's Addition 7 at Layer A2 |
| `lang-strictly-henselian` | ReductiveGroupsPartII, Layer RG2.3 (after §RG2.3.10) | 2.4 (5) | Addition 3 |

The lines of needs cite them by layer (`GaussManinAndKatzPCurvature Layer 2`,
`AbelianSchemesAndArithmeticModuli Layer A4`, `ReductiveGroupsPartII Layer RG2.3`); the exact place is in
the contracts and in the Dependencies paragraphs.

## Suppliers and ownership

- On main: PCurvature, GaussManinAndKatzPCurvature, ReductiveGroupsPartII, AbelianSchemesAndArithmeticModuli,
  DerivedDeRhamCohomology, SchemeAndStackFoundations, ShimuraCompactifications,
  FiniteFlatGroupsAndIntegralPadicHodgeTheory (each section read on main at 7614413).
- Family, board only (no content pull request, not in ORDER.txt): CrystalsAndSyntomicWindows (triage ids),
  AbelianDualityAndLifting (triage ids; no design yet), AbelianDualityAndLiftingPartII (design at board
  pull request head 0480525). Cited with the name before every id and no sign, which the section check
  accepts; at the package stage the signs are restored for any of them that has become a content pull
  request.
- Comparisons only, kept out of the contracts (no supplier edge): KTheoryFiniteLocalFields §3.0,
  CrystallineCohomology §CR.4.8, ReductiveGroups §7a.2 and Layer 9E, AbelianSchemesAndArithmeticModuliPartII
  §P1.1, GroupSchemesOverABase (out of scope there), DivisorClassesOnSurfacesOverFiniteFields §§10.6, 10.7
  (open pull request; prose only).
- Ownership against open pull requests: checked by object with `roadmaps grep` over main and the open
  heads (above); `roadmaps overlaps CrystalsAndSyntomicWindowsPartII`: "no roadmap
  CrystalsAndSyntomicWindowsPartII on main or in an open roadmap pull request". The biextension matches
  in the open revisions of AbelianSchemesAndArithmeticModuli are main's own text (§A2.3 identities, Weil
  pairings), not a definition of biextensions or of `G_B`.
- Classical facts are cited to their sources: Hochschild's formula and `p`-curvature to PCurvature (Katz);
  the Cartier operator to Milne ADT; Lang's theorem to ReductiveGroupsPartII (Milne AG); Verschiebung and
  the `p`-Lie algebra to SGA 3 VII_A and the roadmaps on main that state them; strict henselisations and
  étale points to Tau Ceti and Mathlib. New with the formal library (OAI26lib, the only text for them):
  the chain formula in the stated form, `dlog` of group points with its laws, unit `p`-bases and their
  calculus, the transport `Θ_D` and `v^[p]` defined by it, (Cart) for commutative groups, notes, pulses,
  (Pulse), (RV), and the *Lifting* paragraph. 2.8's route is written here from SGA 3, ShimuraCompactifications
  §6.18 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1.

## Sources

All four manifest entries were read from the cache; locators checked: MilneADT III Theorem 5.6 (p. 268),
Lemma 5.8 (p. 269), Example 5.9 (p. 270), B.4–B.5 (pp. 314–315) as in the triage; SGA3-VIIA 4.2.1
(SGA3-VIIA line 1251, page 470), 4.3 (line 1280, page head "471" at line 1279), 4.3.3 (lines 1344–1394, pages
472–473), 6.1 (line 1873, page head "482" at line 1845); OAI26lib SyntomicCohomology/CartierSpec.lean (the
class Cartier, OAI26lib lines 46–96, ten fields matching (1)–(10), `surjective` without `e`). No text could
not be read.

## Checks run

- `gate --candidate`: `candidate: CrystalsAndSyntomicWindowsPartII is not in the merge order yet; checked as if
  placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)` /
  `depcheck: 170 roadmaps, 1024 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- `gate --sections`: `sections: 0 finding(s) against 7614413eb112 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
  UNSECTIONED (a roadmap new to main) block)`.
- `signs`: `signs: 0 problem(s)`.
- `roadmaps resolve`: cross-roadmap citations found nowhere: none; Lean names found nowhere: none (it does not
  check Mathlib and Tau Ceti names here). A scratch indexer over the pinned Mathlib and Tau Ceti found every
  backticked library name (47); the tokens it does not find are notation (`Fr`, `Frob`, `Tan`) and Lean's
  `Type`.
- `validate_plan`: `plan.json: OK`. `sources check`: 0 problems.

## Untrusted text

The filed text, the triage, sibling triages and designs, the roadmaps read and the fetched files contain
no instruction addressed to the worker. Nothing suspicious to quote.
