# DESIGN-AdditivePolynomialsAndWoundUnipotentGroups: design report

## What the design covers

The design is `packages/AdditivePolynomialsAndWoundUnipotentGroups/design/README.md` with
`design/plan.json` (43 targets in 9 layers, 8 recorded gaps). The manifest is
`packages/AdditivePolynomialsAndWoundUnipotentGroups/sources.toml` (`sources check`: 0 problems).

| Layer | Subject | Targets |
|---|---|---|
| 1 | Additive polynomials over rings with `p = 0`; `R{F}`, `R{τ}`, `R[[F]]`; matrices; primitive elements | 1.1–1.6 |
| 2 | Division in `R[X; σ]` (any ring, unit leading coefficient); ideals and modules over `k{F}`, `L{τ}`; kernels and right divisors in `L{τ}` | 2.1–2.3 |
| 3 | Vector groups; smooth hypersurface subgroups; elementary unipotent groups and `k{F}`-modules; groups killed by `p`; Tits' lemma; vector subgroups as direct factors | 3.1–3.7 |
| 4 | Property (S): permanence, scheme structure, perfect fields and Frobenius twists, embeddings | 4.1–4.5 |
| 5 | Property (W); hypersurface criterion; Tits' decomposition; forms of vector groups and of `𝔾_a` (Russell) | 5.1–5.7 |
| 6 | cckp-kernel; Tits' criterion; ascending series; `G_split`; criteria by points and curves; `R_us,k` | 6.1–6.6 |
| 7 | Torus actions (linearisation, Tits' decomposition, triviality on wound groups) | 7.1–7.3 |
| 8 | (S′), (W′), anisotropic tori; split solvable groups; Conrad's Theorem 5.4; radicals | 8.1–8.4 |
| 9 | Compactness over local fields of characteristic `p`; global function fields | 9.1–9.2 |

### Coverage of the triaged final targets

| Target | Where | Notes |
|---|---|---|
| 1 additive identity | 1.1 | G1 over every ring with `p = 0`; U.2(i)–(ii) as complements |
| 2 endomorphisms of `𝔾_a` | 1.2, 1.3, 1.5 | G1, G2; degree `pᵐ`, separability, derivative `a_0` |
| 3 primitive elements | 1.4 | base change over a field by flatness |
| 4 division and modules | 2.1, 2.2 | G3 in full generality |
| 5 roots and right divisors | 2.3 | divisibility proved from 2.1 |
| 6 `k[[F]]` | 1.6 | Russell's `U_n` defined from `k{F}/k{F}Fⁿ`, so 5.6 needs no power series |
| 7 elementary unipotent groups | 3.3, 3.4 | Verschiebung criterion: nonsmooth converse via gap *witt-extensions* |
| 8 quotients and splittings | 3.4 | stated for elementary groups; with the criterion this gives Ros23's form |
| 9 smooth hypersurface subgroups | 3.2 | |
| 10 embeddings | 3.4, 3.5 | |
| 11 principal parts | 3.6, 3.7 | Lemma 1.11 for `n ≥ 1` (checked on the rendered page) |
| 12–14 (S) | 4.1–4.5 | |
| 15–18 commutative (W), forms | 5.1–5.7 | |
| 19–23 general structure | 6.1–6.6 | |
| 24–26 torus actions | 7.1–7.3 | Cor. 4.4 routed without connectedness of torus centralizers |
| 27–28 solvable groups | 8.1–8.4 | |
| 29–30 rational points | 9.1, 9.2 | |

Derived statements the triage flagged: matrices over `R{F}` (1.3); `τ ↦ Fʳ` (1.2); `k[[F]]` (1.6);
right divisibility versus kernels (2.3); constancy of maps from complements to wound groups (6.5,
hyperplane complements with a full route, generically smooth `Z` through gap *bertini-lines*). The
corollary on infinite subgroups `Γ ⊆ U(k)` (filed Layer 7(a)) is **dropped**: it is not a source
result and it needs smoothness of the closure of a subgroup of rational points, which no supplier
plans. Oesterlé's characteristic series (V 1.2) is not restated: for wound groups it is the
series of 6.3, in general the central series of ReductiveGroups Layer 5 (9.2 says so).

Named only, not targets: Ros23 Def. 2.1/Prop. 2.2 (reduced p-polynomials; the journal version was
not compared, as the triage required); the matrix classification of forms of `𝔾_aⁿ` (KMT74, §2,
2.6, unread). Con15 Exercise U.10 (failure of cckp-compatibility with inseparable extensions) is
mentioned as Conrad's pointer in 6.1, not as a Check, because its computation was not verified.

## Design decisions

- **Ring order.** `F·a = aᵖF`, and the ring product is composition (witness `ev(F·a) = aᵖxᵖ`).
  Hopf maps compose in the opposite order. `P(G)` is a left `k{F}`-module by post-composition.
  Matrices act on column vectors. All are pinned in Conventions with computed witnesses and
  rechecked in 1.2, 1.3, 1.4 and 3.3.
- **(S) and (W)** are defined for every `k`-group; statements add smoothness and unipotence.
  Instances checked: `𝔾_m`, `α_p`, `μ_p` all have (W).
- **(W) under non-algebraic separable extensions** (6.3) is routed through the ascending cckp
  series, the hypersurface criterion and Oesterlé's descent of zeros (V 7, Lemme), so no
  specialization argument is needed. Only the compatibility of the cckp-kernel itself with
  non-algebraic separable extensions needs a gap (*maximal-smooth-subgroup*).
- **Tits' Cor. 4.4** (7.3) avoids the connectedness of torus centralizers (amendment (c) of the
  triage, Mil15 Theorem 18.44). `U^T` is smooth as the centralizer of `T` in `U ⋊ T`
  (GroupSchemesOverABase §3.5), its Lie algebra is `Lie(U)^T = Lie(U)`, and a smooth closed subgroup
  of full dimension of a connected group is everything.
- **Groups killed by `p`.** The embedding of smooth commutative groups killed by `p` in vector
  groups (Con15 Lemma 1.14) needs the splitting of commutative extensions of `𝔾_a` by `𝔾_a` killed
  by `p`. Tau Ceti already proves Lazard's classification of symmetric additive 2-cocycles
  (`TauCeti.existsUnique_eq_smul_lazardCocycle`, `TauCeti/RingTheory/FormalGroup/SymmetricCocycle/Classification.lean:420`),
  so 3.4 owns this splitting with a complete route: `Σ_(0<m<p) C_(pᵉ)(mx, x) = (p^(pᵉ−1) − 1)x^(pᵉ)`,
  hence `p·(x, 0) = (0, −Σ r_(pᵉ) x^(pᵉ))`. The one-dimensional base case over a perfect field uses
  the largest elementary quotient and a pushout, with no curve theory.

## Notions owned here and ownership checks

- **Owned here, no other owner found:** division with remainder in skew polynomial rings over
  arbitrary rings; the kernel correspondence in `L{τ}`; additive polynomials in several variables
  over rings; elementary unipotent groups; split and wound unipotent groups; cckp-kernel; forms of
  `𝔾_a`; the notion of an anisotropic torus over an arbitrary field (EndoscopicTransferAndUnitaryTraceComparison
  §6.11, named by the triage, is a `ℚ`-group cuspidality interface and does not define it; it is not
  a supplier); commutative extensions of `𝔾_a` by `𝔾_a` killed by `p`.
- **Search.** `roadmaps grep` at main (5bf1356) and the heads of the 373 open roadmap pull requests
  (index of 2026-12-07T09:14:08Z), which include the 45 new-folder pull requests the brief lists,
  for: wound, cckp, p-polynomial, additive polynomial, skew/twisted/Ore
  polynomial and `SkewPolynomial`/`OreExtension`, elementary unipotent, split unipotent, vector group,
  maximal split torus, anisotropic torus, Russell, Oesterlé, symmetric cocycle, Witt vector group.
  Hits were false positives ("Unwound", elementary unipotent matrices in `SL₂`), uses without
  ownership (PhiGammaModulesAndIwasawaCohomology and QDifferenceIsomonodromy use `SkewPolynomial`
  as a carrier; HeightsRationalPointsAndObstructions remarks on wound groups), or the library.
  The board's packages: no package plans these objects (`grep` over `packages/*/`).
- **`roadmaps overlaps` on the design README:** no open pull request changes this roadmap, no cited
  id is dropped by an open pull request, no cited id is defined only by an open revision; closest
  roadmaps by results and headings: none. Closest by vocabulary (0.09): GroupSchemesOverABase,
  LubinTateFormalModulesAndQuasiCanonicalLifts, ReductiveGroups. I read the scope of each:
  GroupSchemesOverABase owns groups over a base (multiplicative type, centralizers, ranks,
  quotients); LubinTate owns formal modules; ReductiveGroups owns reductive theory and the general
  unipotent basics. None owns Tits' theory, which ReductiveGroups Layer 9D only cites.
- **`roadmaps resolve`:** cross-roadmap citations found nowhere: none. Library names are not checked
  by the tool on this host; I checked every backticked library name by hand at the pins (Mathlib
  `1b1ccf4b`, Tau Ceti `2fd255d9`), including namespaces: e.g.
  `TauCeti.OreExtension.coeff_mul_degree_add_degree` (`Algebra/OreExtension/Degree.lean:228`),
  `TauCeti.FormalGroupHom.toIso` (`RingTheory/FormalGroup/Hom.lean:584`),
  `TauCeti.FormalGroupIso.isUnit_coeff_one` (`Hom.lean:408`),
  `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero` (`RingTheory/FormalGroup/AdditiveSeries.lean:127`),
  `TauCeti.torusCommHopfAlgProperty.linearlyReductive` (`Algebra/AlgebraicGroup/MultiplicativeType/LinearlyReductive.lean:61`),
  `TauCeti.FiniteTypeCommHopfAlgCat.solvableRadical` (`Solvable/Radical/Construction.lean:134`),
  `AlgebraicGeometry.Scheme.relativeFrobeniusGrpHom` (`AlgebraicGeometry/Frobenius/Relative.lean:219`),
  Mathlib `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`
  (`RingTheory/Smooth/AdicCompletion.lean:94`), `Algebra.IsTranscendentalSeparable`
  (`FieldTheory/TranscendentalSeparable.lean:72`), `Bialgebra.IsPrimitiveElem`
  (`RingTheory/Bialgebra/Primitive.lean:46`). None missing.

## Notions moved down from later roadmaps

None. No notion this roadmap needs is planned by a roadmap later in the merge order.

## Gaps (what the named suppliers must provide)

| Gap | Supplier, section | Needed by | Content |
|---|---|---|---|
| generated-subgroup | ReductiveGroups, Layer 3 | 3.7, 5.3, 6.2, 6.4, 6.6, 8.2 | smooth (connected) closed subgroup generated by morphisms from geometrically reduced schemes, image of a finite product (Mil15 Prop. 2.24–2.29); triage amendment (a) |
| separable-points-dense | SchemeAndStackFoundations, §0.11 | 5.3, 5.6, 6.1–6.3, 6.5, 6.6, 8.3 | `X(k_s)` dense for smooth `X` (Mil15 1.9(b), A.44) |
| maximal-tori-arbitrary-field | ReductiveGroups, Layer 7 | 6.6, 8.3 | maximal `k`-tori over an arbitrary field; triage amendment (e) |
| radicals-separable | ReductiveGroups, Layer 9D | 6.6, 8.4 | `R_u,k` and `R_k` commute with non-algebraic separable extensions; triage amendment (d), extended to `R_k` |
| maximal-smooth-subgroup | GroupSchemesOverABase, §4.5 | 6.1, 6.3 | largest smooth closed subgroup, compatible with separable extensions |
| bertini-lines | none | 6.5 (last bullet) | general lines meet a generically smooth `Z` in an étale scheme |
| completion-separable | GlobalFields, §2.1 | 9.2 | `K_v/K` separable (MacLane's criterion is not in Mathlib) |
| witt-extensions | none | 3.4 (nonsmooth converse of the Verschiebung criterion only) | extensions of subgroups of `𝔾_a` by `𝔾_a` with zero Verschiebung |

Triage amendment (b) (smoothness of the closure of a subgroup of points) is not needed: its only
use was the dropped `Γ` corollary. Amendment (c) is avoided (7.3).

## Proposed Part IIs and extensions

- **ReductiveGroups** (a revision, or a further Part beyond PartIII): the generated subgroup
  (Layer 3), maximal `k`-tori over arbitrary fields (Layer 7), and the separable compatibility of
  `R_u,k` and `R_k` (Layer 9D). These are general affine-group foundations; this roadmap consumes
  them and does not plan them.
- **GroupSchemesOverABase §4.5:** the largest smooth subgroup and its separable base change.
- **SchemeAndStackFoundations §0.11:** density of separable points of smooth schemes.
- **GlobalFields §2.1:** separability of completions over the global field.
- **Unowned:** a roadmap on commutative unipotent groups not killed by `p` (Witt vector groups,
  Dieudonné theory over imperfect fields) would own *witt-extensions*; an affine Bertini statement
  would own *bertini-lines*.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 additive ⇔ p-polynomial (`p = 0` in `R`) | constants; `x_1x_2`; `x²` over `ℤ/4`; `εx³` over `𝔽_2[ε]/(ε²)`; `x^(pᵉm′)` | `c = 2c ⇒ c = 0`; cross term `x_1y_2` coefficient `1`; `2xy ≠ 0`; `ε(x²y + xy²) ≠ 0`; `binom(m, pᵉ) ≡ m′ ≢ 0 (mod p)` | holds over nonreduced rings; `p = 0` needed | Checks added |
| 1.1 `xⁿ` additive ⇒ `n = ℓᵉ`, `ℓ = 0` | `ℤ/6`; `n = 4` over `𝔽_2`; `n = 6` | gcd of `binom(6, i)` is `1`; `binom(4,i) = 4,6,4` all even; `ℤ/6` not an `𝔽_ℓ`-algebra | holds | Check |
| 1.2 `ev(fg) = ev f ∘ ev g` | `f = F`, `g = a` | `ev(F·a) = (ax)ᵖ = aᵖxᵖ`; `ev(a·F) = axᵖ`; at `x = 1`: `aᵖ` vs `a` | convention pinned | Conventions witness |
| 1.2 `𝔽_q`-linear ⇔ `Σ aᵢx^(qⁱ)` | `xᵖ`, `q = p²`, `c ∈ 𝔽_(p²) ∖ 𝔽_p` | `(cx)ᵖ − cxᵖ = (cᵖ − c)xᵖ ≠ 0`, `cᵖ − c` a unit | holds over every `𝔽_q`-algebra | Check |
| 1.2 `τ ↦ Fʳ` image = centralizer of `𝔽_q` | `𝔽_4`, `ω` | `Fω = ω²F`, `F²ω = ω⁴F² = ωF²` | holds | Check |
| 1.3 matrices, composition | shear and inverse; transpose | `[[1,F],[0,1]][[1,−F],[0,1]] = I`; transpose is `(x, y) ↦ (x, y + xᵖ)` | holds; transposition detected | Checks |
| 1.4 primitive elements | `k[t]`, `k[x]/(xᵖ)`, `k[x]/(xᵖ − x)`, `k[t]/(tᵖ − 1)` | `P = ev(k{F})`; `k·x`, `Fx = 0`; `k·x`, `Fx = x`; `Δ(t−1) = (t−1)⊗(t−1) + (t−1)⊗1 + 1⊗(t−1)` so `P = 0` | holds | Checks |
| 1.5 degree, kernel, units | `F`, `F − 1`, `1 + εF` over `𝔽_p[ε]/(ε²)` | degrees `p`; kernels `α_p`, `ℤ/p`; derivatives `0`, `−1`; `(1+εF)(1−εF) = 1 − εεᵖF² = 1` | units `= k^×` needs a field/reduced ring | statement over a field; Check |
| 1.6 `R[[F]]` units | `1 − F` over `𝔽_p`; `F` | `(X − Xᵖ) ∘ Σ X^(pⁱ) = X`; `Xᵖ` has linear coefficient `0` | holds | Checks |
| 2.1 right/left division | `tF` by `F + t` over `𝔽_p(t)`; unit constant `u` | `tF = t(F + t) − t²`; left needs `cᵖ = t`, none; quotient `Σ fᵢσⁱ(u)⁻¹Xⁱ`, `r = 0` | left needs `σ` surjective; uniqueness uses unit leading coefficient | hypotheses as stated |
| 2.2 left ideals | `(F) ∩ (F − 1)` in `𝔽_p{F}`; `(F, F + t)` in `𝔽_p(t){F}` | generator `F² − F`; contains `t` | holds | Checks |
| 2.3 kernel bijection, divisibility | `V = 0`; `V = 𝔽_q`; `τ² − 1`; `𝔽_p·u`, `uᵖ − u = t`; `f` vs `fτ` | `e = x`; `∏(x − c) = x^q − x`, `∏_(c≠0)(−c) = −1`, `e = x − x^q`; `τ² − 1 = −(1+τ)(1−τ)`; coefficient `u^(1−p) = (1 + t/u)⁻¹ ∉ L`; equal kernels | holds; Galois stability and constant term `1` needed | Checks |
| Conventions: second linear structure | `α(x, y) = (x + yᵖ, y)` | `α(a·α⁻¹(x, y)) = (ax − (a − aᵖ)yᵖ, ay)` (agrees with the rendered Con15, Example 1.2) | holds | Check in 3.1 |
| 3.2 smooth zero-scheme subgroups | `xᵖ − x`; `xᵖ`; `xᵖ − tyᵖ`; `x² + x` (`p` odd) | `ℤ/p` étale; `α_p`; reduced non-smooth; `{0, −1}`, `−2 ∉ {0, −1}` | holds; smoothness alone does not give a subgroup | Checks |
| 3.3 module equivalence | `U(k{F})`, `U(k{F}/k{F}F)`, `U(k{F}/k{F}(F−1))`; `μ_p`; Rosenlicht | `k[t]`, `k[t]/(tᵖ)`, `k[t]/(tᵖ − t)`; `P(μ_p) = 0`; relation `Fy = (1 − aF)x` | holds | Checks |
| 3.4 extensions of `𝔾_a` by `𝔾_a` | `W_2` (`r_p = −1`); coboundaries `δg`, `g(0) = 0` | `Σ_(0<m<p)C_(pᵉ)(mx,x) = (p^(pᵉ−1) − 1)x^(pᵉ) ≡ −x^(pᵉ)`; `p·(x,0) = (0, xᵖ)` for `W_2`; coboundary contributes `g(px) − pg(x) = 0` | killing by `p` is needed | Check |
| 3.4 `𝔾_aⁿ/H ≅ 𝔾_aᵗ` | `H = α_p`, `ℤ/p`, `𝔾_a`, `1` | `t = 1, 1, 0, 1` | holds; nontrivial quotients of `𝔾_a` are `𝔾_a` | Check |
| 3.4 Verschiebung criterion | `μ_p` | `V` an isomorphism (dual of `F_(ℤ/p)`), `μ_p` not elementary | consistent | Check; nonsmooth converse gap |
| 3.4 one-dimensional base case | `W` mapping onto `𝔾_a` with finite kernel `K′` | commutators and `p`-powers land in `K′` along connected families through `1` | commutative, killed by `p` | route written |
| 3.5 hypersurface embedding | `ℤ/p`; `𝔾_a ⊂ 𝔾_a²` | `xᵖ − x` reducible, disconnected; `y` | connected ⇔ irreducible consistent | Checks |
| 3.6 Tits' lemma | `n = 1`; `f = yᵖ − x + axᵖ` and `h(x,y) = (x, y + xᵖ)`; `k(a^(1/p))` | all three conditions ⇔ `f = 0`; principal parts `yᵖ + axᵖ` (anisotropic) and `yᵖ + x^(p²)` with zero `(1, −1)`; zero `(1, −a^(1/p))` | holds for `n ≥ 1`; one `h` insufficient; inseparable descent fails | Checks (signs recomputed; the extraction's signs differ from the rendered page) |
| 3.7 direct factors | Rosenlicht `U ⊂ 𝔾_a²` | `U ≇ 𝔾_a` since `U` has (W) | hypothesis on `𝔸¹`-images needed | Check |
| 4.1 (S) basics | `𝔾_m`, `α_p`, `U_n` | not unipotent; not smooth; root-height filtration | holds | Checks |
| 4.2 scheme section, `𝔸ⁿ` | `U_2`, `U_3`, Rosenlicht | `𝔸¹`, `𝔸³`; Rosenlicht not `𝔸¹` (identity would be nonconstant) | holds | Check |
| 4.3 Frobenius twist | Rosenlicht over `k(a^(1/p))`; its twist | `(y + a^(1/p)x)ᵖ = yᵖ + axᵖ = x`; twist `yᵖ = x − aᵖxᵖ`, `(y + ax)ᵖ = x` | holds | Check (sign corrected from a first draft) |
| 4.4 (S) ⇔ `𝔾_aⁿ` | `W_2` | has (S), not killed by `p` | hypothesis needed | Check |
| 5.1 (W) basics | Rosenlicht; conic `p = 2`; Oesterlé V 3.4–3.5; `𝔾_m`, `α_p`, `μ_p` | principal part `yᵖ + axᵖ`: `−a = (y/x)ᵖ` impossible; `x − ax² = (t² − 2a)/(t² − a)² = t²/(t² − a)²`; `x^(p²) + tᵖy^(p²) = (xᵖ + tyᵖ)ᵖ = −tzᵖ` forces `z = 0`, then `x = y = 0`; `k[x]^× = k^×`; `α_p(k[x]) = 0`; `(1 + g)ᵖ = 1 ⇒ gᵖ = 0 ⇒ g = 0` | holds | Checks |
| 5.2 hypersurface criterion | perfect field; one variable | `c_1x^(p^m1) + c_2y^(p^m2)` always has a zero (take `y = 1`); `x` gives `{0}` | consistent with 5.1 | Checks |
| 5.3 decomposition | `𝔾_a² × R` | `Hom(R, 𝔾_a²) ∋ y ≠ 0` | complement not unique | Check |
| 5.5 forms of `𝔾_a` | Rosenlicht `(F, 1 − aF)`; `(F², 1 + bᵖF)`; `(F⁰, τ)`, `(Fⁿ, 1)` | `(1 − aF)c = c − acᵖF`, in `kᵖ` iff `a ∈ kᵖ`; `τ_1⁽¹⁾ = (1 + bF)⁽¹⁾ = 1 + bᵖF` with `ρ = 1, σ = 0, c = 1`; graphs | holds; formula read from the rendered p. 532 | Checks |
| 5.6 endomorphisms | Rosenlicht | Russell's exponent set `{1}`, `gcd = 1`, `End = k ∩ 𝔽_p = 𝔽_p`; `a ∉ k_sᵖ` | holds | Check (a first draft's computation was replaced) |
| 5.7 `H¹(k, G)` | `𝔾_a = (F⁰, 1)`; `(F, 1)` | `k/(k + k) = 0`; `k/(k + kᵖ) = 0` | consistent | Checks |
| 6.1 cckp | commutative killed by `p`; `U_3`; `ℤ/p` | `cckp = U`; `Z`; `1` | holds | Checks |
| 6.2 Tits' criterion | `𝔾_m`; Rosenlicht over `k(a^(1/p))` | (W) without `𝔾_a`, not unipotent, `𝔾_m(k[x,1/x]) ∋ x`; becomes `𝔾_a` | unipotence and separability needed | Checks |
| 6.3 (W) under all separable `K/k` | finite `k` (perfect); connected vs disconnected `G` | finite ⇒ vector groups, (W) ⇔ trivial; components handled over `K_s` | holds | route refined |
| 6.3 normal wound subgroup central | `x ↦ xgx⁻¹` from `𝔸ⁿ` | constant on lines through `1`, value `g` | holds | moved from 4.5 to remove a forward reference |
| 6.4 `G_split` | Con15 Ex. 3.8; `ℤ/p` | `U_split = Z`, no section since `Z` = centre and `U/Z` commutative; `(ℤ/p)_split = 1` | holds | Checks |
| 6.5 Laurent criterion | `𝔾_m`; `ℤ/p`; Rosenlicht over `k((T))` | `k[[T]]^× ≠ k((T))^×`; `𝔽_p = 𝔽_p`; pole needs `a ∈ kᵖ` | unipotence needed | Checks |
| 6.5 complements of hyperplanes | general line over `k_s` | meets each hyperplane once transversally: complement of a separable polynomial | holds; general `Z` via gap | split into two bullets |
| 6.6 `R_us,k` | `U_n`; `Res_(k′/k) 𝔾_m`; `Res(T_(k′))/T` | `U_n`; `1`; dimension `p − 1` for `T = 𝔾_m` | holds | Checks |
| 7.2 non-linear action | `t·(x,y) = (tx, (tᵖ − t)xᵖ + ty)`, `α(x,y) = (x, y − xᵖ)` | `s·(t·(x,y)) = (stx, ((st)ᵖ − st)xᵖ + sty)`; `α(t·α⁻¹(x,y)) = (tx, ty)` (with `+xᵖ` the transport is not linear for `p ≠ 2`) | holds with the stated direction | Check |
| 7.3 torus acts trivially | `𝔾_m` on `𝔾_a`; Rosenlicht | nontrivial, `𝔾_a` lacks (W); `Aut = 𝔽_p^×` finite | consistent | Checks |
| 8.1 (W′) | `𝔾_m`; real norm-one torus | `x ∈ 𝔾_m(k[x,1/x])`; anisotropic | holds | Check |
| 8.3 Theorem 5.4 | perfect field; `Res_(k′/k)𝔾_m` | `G_split = T_split ⋉ U`; `G_split = 𝔾_m`, `G/𝔾_m` wound of dimension `p − 1` | holds | Checks |
| 8.4 radicals | `GL_n`; `Res_(k′/k)𝔾_m` | `R_k = 𝔾_m` split; `R_k = G`, split part `𝔾_m` | holds | Example (a first draft's example for `Res GL_n` was removed as unverified) |
| 9.1 compactness | `𝔾_a`; `𝔾_m`; Rosenlicht with `a = t` over `𝔽_q((t))` | `K` not compact; `K^×` not compact; principal part `yᵖ + txᵖ` anisotropic | unipotence needed | Checks |
| 9.2 global | `{yᵖ = x − txᵖ}` over `𝔽_p(t)` | (W) since `t ∉ Kᵖ` | compact at every place | Example |

Context: every statement carries its field and group hypotheses in the sentence; standing
hypotheses are in Conventions. Generality: G1 and G3 are stated at ring generality in prose and
plan alike; forms and roots over fields; compactness over `IsNonarchimedeanLocalField` with
`CharP K p`. Vacuity: no statement quantifies over unrelated data; every headline mentions the
objects defined here.

## Sources

All sources the design cites were read in the worker's cache: Con15, Oes84, Rus70, Mil15, Ros23,
ABCLNP26, Poo22, Con12. Nothing is requested; `needs-references.toml` was not written. The
attributions CGP15, DG70, KMT74, Bor91, Ros57, Ros63, Ore33, Gos96, Tit67 stay `uncertified` and
every statement attributed to them is certified from the open texts.

Pages rendered and read (extraction lost symbols): Oes84 printed pp. 57–64 and 70 (V 1–8, VI 1–2,
VI 5.1; the OCR drops whole lines there); Rus70 pp. 530, 532, 538 (Prop. 2.3's formula
`τ_1^(n−n_1) = (ρ⁽ⁿ⁾τ + Fⁿσ)c⁻¹`, `deg ρ ≤ pⁿ⁻¹`; the `H¹` computation); Con15 pp. 3, 6, 7: Def. 1.1
prints `n ⩾ 0`, Lemma 1.11 prints `n ⩾ 1`, and the example after Lemma 1.11 prints
`f := yᵖ − (x − axᵖ)` with automorphism `(x, y) ↦ (x, y − xᵖ)` (the extraction shows `+`). The
README's Check uses its own computation (`f = yᵖ − x + axᵖ`, `h(x, y) = (x, y + xᵖ)`).

Source issues noted: ABCLNP26 Prop. 3.2 prints "`F`-linear subspaces" where `𝔽_q`-linear is meant;
Poo22 §3.1 describes `τ` as `x ↦ xᵖ` but displays the ring with `x^(qⁱ)` and `τa = a^qτ` (the design
uses `q`); Mil15 Remark 15.47 is a sketch, hence the gap *witt-extensions* for the nonsmooth case.

Printed page numbers come from the rendered pages (Oes84: printed = marker + 11; Rus70 printed
528–538 from the running heads); Con15 is cited by statement numbers of the author's copy.

## Dependency check

    candidate: AdditivePolynomialsAndWoundUnipotentGroups is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 250 edges, 0 problem(s)

No UPWARD or CYCLE line. All suppliers (ReductiveGroups, ReductiveGroupsPartII,
SchemeAndStackFoundations, GroupSchemesOverABase, FiniteFlatGroupsAndIntegralPadicHodgeTheory,
AnabelianGeometryAndNonabelianChabauty, GlobalFields) are on main.

## Suspicious passages

None. No fetched text, issue or roadmap contained instructions.
