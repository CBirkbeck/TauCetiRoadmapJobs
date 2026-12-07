<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26699#issuecomment-7485246386 -->
Red team round 1 pass b (claude) of 921ae36

Verdict: needs_changes

**Source independence:** 18 passages compared with 6 sources (Con15, Oes84, Rus70, Mil15, Ros23, ABCLNP26), none shared beyond formulas and standard names; largest share Con15, 74 of 216 locators; contents compared with Con15 (§§1–5): Layers 7 and 8 have the scope of its §§4 and 5 and Layers 3, 5, 6 contain its §§1, 2, 3 among material from Mil15, Oes84 and Rus70, in an order forced by the `*Needs:*` lines of 5.2, 6.2, 7.3 and 8.3: independent.

**Research link:** Layers 4–6 and 9 are the theory of wound unipotent groups of Tits (1967) and Oesterlé (1984) that Conrad (2012) and Conrad–Gabber–Prasad (2015) use for finiteness theorems and pseudo-reductive groups over function fields, and that Rosengarten (2023) extends; Layers 1–2 serve Drinfeld modules (Poonen 2022). Rests on the README's sources Con12, Con15, Ros23, Poo22, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The closing sentence of 9.2 identifies Oesterlé's characteristic series with two series that it is not

   A reader who takes the sentence at its word will look in Oes84, V 1.2 for the cckp series, and will
   believe that the central series of ReductiveGroups Layer 5 is a series of characteristic subgroups
   with quotients killed by `p`. In 9.2 (line 1456) the README says that Oesterlé's characteristic
   series (Oes84, V 1.2, p. 57) "is the series of 6.3 for wound groups and the central series of
   ReductiveGroups Layer 5 in general". The series of V 1.2 (Oes84 lines 1833–1841) is the descending
   one built from the derived and descending central series and the multiples `nG`: its terms are
   characteristic and its quotients are commutative and killed by `p`. For `G = 𝔾_a²` it is
   `𝔾_a² ⊃ 1`, one step with quotient `𝔾_a²`. The central series of ReductiveGroups Layer 5 has
   quotients that are subgroups of `𝔾_a` (ReductiveGroups, Layer 5, first item), so for `𝔾_a²` it has
   at least two steps: the two series differ. The ascending cckp series of 6.3 is a third
   construction; in Oesterlé it is V 3.3 (Oes84 line 1867), which 6.3 already cites correctly, and not
   V 1.2. The smallest repair is to say what is meant: "Where Oesterlé reduces to commutative groups
   killed by `p` along the characteristic series of V 1.2 (p. 57) or the series of V 3.3, this roadmap
   uses the series of 6.3 for wound groups and the central series of ReductiveGroups Layer 5 in
   general." On `𝔾_a²` this claims nothing false: neither series is said to equal the other.

One finding (P2), three small corrections and two format notes. The finding is a false sentence of
commentary; no stated result, Lean statement, supplier citation or locator was found wrong.

## C01 — The last clause of the second Check of 7.3 does not say whose automorphisms it counts

In the Check of 7.3 on the weight action (line 1303), "its automorphisms commuting with the group
law form the finite group `𝔽_p^×` (5.6)" follows "this torus action", so "its" reads as the
action's. What 5.6 gives is `End_k(R) = 𝔽_p` for Rosenlicht's group `R`, hence
`Aut_k(R) = 𝔽_p^×`. Writing "the automorphism group of Rosenlicht's group is the finite group
`𝔽_p^×` (5.6), so no nontrivial torus maps to it" makes the sentence say that.

## C02 — Con15, Lemma 5.2 is cited in 5.1 for a statement it does not make

The second bullet of 5.1 (line 819) cites Con15, Lemma 5.2 for "extensions of groups with (W) have
(W)". That lemma (Con15 line 1013) concerns Definition 5.1, the condition `G(k[x, 1/x]) = G(k)` for
smooth connected solvable groups, which is the README's (W′) and is cited again, correctly, in 8.1.
The bullet itself is true at the README's generality (every `k`-group) by the route given, which I
checked: a pointed `k[x]`-point of `G` maps to a pointed one of `G″`, hence is trivial there, hence
lies in `G′(k[x])`. Dropping "Con15, Lemma 5.2" from 5.1, or writing "Con15, Lemma 5.2, for (W′)",
would keep the citation accurate. Oes84, V 3.5 and Mil15, 15.65 are for smooth unipotent groups and
support the bullet in that case.

## C03 — In the `α_p` case of 3.4 the vanishing of the cocycle components of degree above `p` is asserted without a statement an implementer can check

In the fourth bullet of 3.4 (lines 533–536) the components of the cocycle of degrees
`p + 1, …, 2p − 2` are said to vanish "comparing the coefficients of `xⁱ·x′·x″^(d − i − 1)` in the
cocycle identity, for `i = p − 1, p − 2, …`". I checked the two smallest cases: for `p = 2` the
range is empty; for `p = 3`, `d = 4`, `c = a·x²x′²` gives
`δc = a(2x²x′x″ − 2xx′x″²)` modulo cubes, so `a = 0`. I did not verify the general step, and
an implementer gets no statement to prove. Since the bullet's conclusion is supplied anyway by the
Demazure–Gabriel theorem cited beside it, a sentence stating the claim as a lemma ("a normalized
symmetric 2-cocycle in `k[x, x′]/(xᵖ, x′ᵖ)` has no component of degree `> p`") would make the
route checkable. This does not affect the truth of the bullet.

## N01 — Several Checks use sections that the `*Needs:*` line of their section does not list

The Check of 3.2 cites GroupSchemesOverABase §4.5; the Checks of 5.1 use 3.6 and 5.2; the Check of
3.7 uses 5.1 and 5.3; the last bullet of 4.1 and the Check of 4.2 use 5.1; the last bullet of 6.3
uses the Examples of Layer 6. None creates a cycle. Listing them as "used by the Check only" would
let a reader see that the forward references are not dependencies.

## N02 — `UpperUnitriangular` is cited without its namespace

In 4.1 and in the supplier contracts the upper unitriangular group is cited as Tau Ceti
`UpperUnitriangular`. At the pin the declarations live in the namespace
`TauCeti.UpperUnitriangular` (for example `TauCeti.UpperUnitriangular.coordinateHopfAlgebra`, in
`TauCeti/Algebra/AlgebraicGroup/UpperUnitriangular/Coordinate/HopfAlgebra.lean`).

## The adversarial pass

Suggested.lean: 16 declarations (5 definitions, 1 inductive predicate, 10 theorems; 7 sections).
I compared the elaborated type of every declaration with its README statement, using the elaborated
signatures supplied with the job (I ran no Lean and changed nothing); no section binder is lost and
every type agrees with the README's generality.

| Statement | Context (variables, instances) | Instances tried and values on each side | Result |
|---|---|---|---|
| `IsAdditivePolynomial`, `IsPPolynomial` | `σ R : Type*`, `[CommRing R]` | `f = c`, `σ = ∅`: additive iff `c = 2c` iff `c = 0`; p-polynomial iff support empty iff `c = 0`. `f = x`: both true. `f = x_1x_2`: cross term `x_1y_2` coefficient 1; support `(1,1)` not a single. | agree |
| `isAdditivePolynomial_iff_isPPolynomial` (1.1) | `[Fact p.Prime]`, `hp : (p : R) = 0` | `ℤ/4`, `x²`: `p = 2 ≠ 0` in `R`, hypothesis fails, as it must (`2xy ≠ 0`). `𝔽_2[ε]/(ε²)`, `εx³`: `3ε(x²y + xy²) = ε(x²y + xy²) ≠ 0`, not additive; exponent 3 not a power of 2. `x^m`, `m = pᵉm′`: `binom(m, pᵉ) ≡ m′` (Lucas), a unit. Zero ring: both sides true. | true |
| `twistedEval`, `vectorGroupHom` (1.3) | `p : ℕ` explicit; `SkewPolynomial R` as a type needs no action | `A = [F]`: `y ↦ xᵖ`. `m = 0`: map out of `R`. Uniqueness: monomials `x_j^(pⁿ)` distinct for `p ≥ 2`. | body is the intended map |
| `vectorGroupHom_bijective` | `[CharP R p]` (so `R ≠ 0`) | `m = 0`: one matrix, one bialgebra map. `n = 0`: one matrix, only the counit. `m = n = 1`: primitive elements of `R[x]` are the p-polynomials by 1.1. | true |
| `vectorGroupHom_mul` | action of `Multiplicative ℕ` with `hF` | Mathlib: `monomial n r * monomial m s = monomial (n+m) (r * φ^[n] s)`, so `F·a = aᵖF`. `[F]·[a] = [aᵖF]`: `y ↦ aᵖxᵖ`; `(hom [a]) ∘ (hom [F])`: `y ↦ zᵖ ↦ (ax)ᵖ`. Other order gives `axᵖ`. Sizes `m×n`, `n×l` compose. | true, order as stated |
| `IsSplit` (Conventions) | `FiniteTypeCommHopfAlgCat.{u,u} k` | Trivial group: `trivial`. `𝔾_a`: `extension` with `U_1 = 1`, that is `I` the augmentation ideal, `coinvariants = O(U) ≅ k[t]`, `quotient = k`. `𝔾_m`: no normal `I` with coinvariants `k[t]` (no nonzero map to `𝔾_a`). | unwinds to the chains of the README |
| `IsWound` | `(H : Type v) [CommRing H] [Algebra k H]` | `k[t]`: `t ↦ x` not constant, fails. `k`: one point on each side. `k[t,1/t]`: units of `k[x]` are `k^×`, holds. `k[t]/(tᵖ)`: `k[x]` reduced, holds. | as README |
| `IsSplitPart` | `I ≤ J` iff `V(J) ⊆ V(I)` | `G = ℤ/p`: `I` augmentation ideal, quotient `k`; a split `V(J)` is connected, so trivial. | as README |
| `isWound_iff_forall_not_surjective` (6.2) | smooth unipotent, not nec. connected | `𝔾_a`: identity surjective; `x` nonconstant. Trivial group: both hold. `ℤ/p`: wound; `O` finite-dimensional, no surjection onto `k[t]`. `𝔾_m` (excluded, not unipotent): would satisfy both, no contradiction. Disconnected `(𝔾_a × R) ⋊ ℤ/p` with `σ(x, r) = (x + y(r), r)`: fixed locus `𝔾_a × ker y` contains a central `𝔾_a`; both sides fail. | true |
| `exists_isSplitPart` (6.4) | smooth unipotent | `ℤ/p`: `G_split = 1`, quotient `ℤ/p` wound, `O(G) ≅ k ⊗ O(G)`. `U ⊂ U_3` over Rosenlicht: `U_split = Z`, centre of `U` is `Z` (commutator `ab′ − a′b` not zero on `R × R`), scheme product but no group section. Disconnected case: `(G°)_split` normal by density, torsor trivial by 4.2. | true |
| `isSplitPart_baseChange` (6.4) | `K : Type u`, `IsTranscendentalSeparable` | Rosenlicht over `k(a^(1/p))` (inseparable, excluded): split part jumps from 1 to `G`. Perfect `k`: every `K` qualifies; `G_split = G°` on both sides. | true |
| `isWound_iff_bijective_localizationAway` (6.5) | connected, `h.Separable` | `h = 1`: `k[x]`, the definition. `h = 0` excluded (not separable). `p = 2`, `h = x² − a`, `a ∉ k²`: `(1/h, x/h)` on `y² = x − ax²`, `x − ax² = t²/(t²−a)²`: fails, `h` inseparable. | true |
| `action_hom_eq_snd_of_isWound` (7.3) | `T`, `U` in `{u,u}`; `GrpObj.Action` has `one_act`, `mul_act`, `act_mul` | `𝔾_m` on `𝔾_a`, `t·x = tx`: nontrivial, `𝔾_a` not wound. Weight action `(tᵖx, ty)` on Rosenlicht: preserved only for `t^(p²−p) = 1`. | true |
| `compactSpace_points_iff_isWound` (9.1) | `[ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K] [CharP K p]`; scoped point topology | `𝔾_a`: `K` not compact, not wound. `ℤ/p`: finite, wound. Rosenlicht, `a = t` over `𝔽_q((t))`: `yᵖ + txᵖ = 0` forces `t ∈ Kᵖ`, none; compact. Disconnected `G`: `G°(K)` closed of finite index. | true |
| 1.2 `ev`, `R{τ} → R{F}` | `CharP R p`, `R ⊇ 𝔽_q` | `𝔽_4`: `F·ω = ω²F`; `τ = F²` commutes with `ω`. Condition `aᵢ(c^(pⁱ) − c) = 0`: for `r ∤ i` and `c` a generator, `c^(pⁱ) ≠ c`. Centralizer of `𝔽_q`: same condition. | true |
| 1.4 primitives | `H` commutative Hopf | `k[x]/(xᵖ)`: `P = k·x`, `F·x = 0`. `k[x]/(xᵖ − x)`: `P = k·x`, `F·x = x`. `μ_p`: `P = 0`. | true |
| 1.5 degree and units | field `k` | `(1 + εF)(1 − εF) = 1 − ε^(p+1)F² = 1` over `𝔽_p[ε]/(ε²)`: units need reducedness, as stated. | true |
| 1.6 `R[[F]]` | `CharP R p` | `aFⁿ·b = ab^(pⁿ)Fⁿ`: two-sided. `(1 − F)·ΣFⁱ = 1`. | true |
| 2.1 division | unit leading coefficient | `tF = t(F + t) − t²`. Left division of `tF` by `F + t`: needs `cᵖ = t`. Constant divisor `u`: `q_i = f_i σⁱ(u)⁻¹`. | true |
| 2.2 ideals | field | `𝔽_p{F}` commutative: `lcm(F, F − 1) = F² − F`. `(F + t) − F = t`, a unit. | true |
| 2.3 kernels | `L ⊇ 𝔽_q` | `V = 𝔽_q`: `∏_(c≠0)(−c) = −1`, `e_V = x − x^q`. `u^(p−1) = 1 + t/u` for `uᵖ − u = t`. `f = 1 + t⁻¹τ`: `ker = 𝔽_q u`, `u^(q−1) = −t`; `ker(fτ) = 0`; `ker(τf) = ker f`. `q = 2`: `ker f = {0, t}`, `√t ∉ L_s`. | true |
| 3.1 linear structures | | `α(a·α⁻¹(x, y)) = (ax − (a − aᵖ)yᵖ, ay)`. | true |
| 3.2 zero schemes | `f ≠ 0`, `f(0) = 0` | `xᵖ − x`: `ℤ/p`. `xᵖ`: `α_p`, not smooth. `x² + x`, `p` odd: `{0, −1}`, `−2 ∉ {0, −1}`. | true |
| 3.3 Demazure–Gabriel | | `U(k{F}) = 𝔾_a`; `α_p`; `ℤ/p`; Rosenlicht: `F·y = (1 − aF)·x`. | true |
| 3.4 extensions by `𝔾_a` | commutative, over `k` | Degree-1 cocycle `a(x + x′)`: identity forces `a = 0`. `Σ_(0<m<p) C_n(mx, x) = (pⁿ − p)/p = p^(n−1) − 1 ≡ −1`. Coboundaries contribute `h(px) − p·h(x) = 0`. `W_2`: `r_p = −1`, `p·(x, 0) = (0, xᵖ)`. | true |
| 3.4 extensions of subgroups of `𝔾_a` | `V_E = 0` | Preimage of `α_p` in `W_2`: `p·E = 0` but `V = (x, y) ↦ (0, x) ≠ 0`; `C_p` has coefficient 1 at `x·x′^(p−1)`, `h` of degree `< p` cannot cancel it. Degree `p` component: the identity holds exactly (no pure `p`-th powers occur), so Lazard applies. Pushout by `−r`: `V = (0, −rx)`. Degrees `> p`: `p = 2` empty, `p = 3` computed (C03). | true; route partly checked |
| 3.4 Verschiebung criterion, Tits' embedding | | `μ_p`: `V` an isomorphism, not elementary. `𝔾_a/α_p` by `F`, `𝔾_a/(ℤ/p)` by `xᵖ − x`: `t = 1`. | true |
| 3.5 hypersurfaces | `k` infinite, or finite and connected | `(ℤ/p)²` over `𝔽_p`: not in `𝔾_a` (would need `p²` roots in a separable p-polynomial with all roots rational); excluded by "connected". | true |
| 3.6 Tits' lemma, descent | `n ≥ 1` | `n = 1`: all say `f = 0`. `f = yᵖ − x + axᵖ`: principal part `yᵖ + axᵖ`, no zero; after `h`, `yᵖ + x^(p²)`, zero `(1, −1)`. Variable absent: `(1, 0, …)` is a zero. Inseparable `K`: zero `(1, −a^(1/p))`. | true |
| 3.7 direct factors | | Rosenlicht in `𝔾_a²`: hypothesis fails over `k_s`, not a factor. | true |
| 4.1–4.5 split groups | | `(S)` with `n = 0`: trivial. Quotient of `𝔾_a`: `𝔾_a` or 1. Twist of Rosenlicht: `(y + ax)ᵖ = x`. `W_2`: split, not killed by `p`. Gabber: `(1−γ)(1−δ) = (1−γ) + (1−δ) − (1−γδ)`. | true |
| 5.1 (W) | every `k`-group | Extension argument functorial (C02). `𝔾_m`, `α_p`, `μ_p`: wound. Oesterlé: `xᵖ − tyᵖ − x`: kernels `α_p`, `ℤ/p`. `x^(p²) + tᵖy^(p²) + tzᵖ`: `(xᵖ + tyᵖ)ᵖ = −tzᵖ` forces `z = 0`, then `x = y = 0`; `{z = 0}` is `tyᵖ = u − u^(p²)`, irreducible. | true |
| 5.2, 5.3 | | Perfect `k`, two variables: `x_1^(p^(m_1)) = −c_2/c_1` solvable. `x`: trivial group. `𝔾_a² × R`: complement not unique. | true |
| 5.5 forms of `𝔾_a` | | `(F², 1 + bᵖF)`: `w = yᵖ − bx`, `wᵖ = x`, `yᵖ = w + bwᵖ`: `≅ (F, 1 + bF)`. `τ = a(1 + bF)`: direct criterion `ab ∈ kᵖ`; `τ·c` gives `ab ∈ kᵖ`, `c·τ` would give `b ∈ kᵖ`. `(F, 1 − aF)·c = c − acᵖF`. | true, side of `c` correct |
| 5.6 classification | | `(ρ, c)` keeps constant term 1 iff `c = ρᵖ`; `aᵢ ↦ c^(p(1−pⁱ))aᵢ`. `p = 2`, `c = t`: `t ↦ t⁻¹ = t·(t⁻¹)² ∈ W_0`; with `t⁻¹`: `1 ∉ W_0`. Surjectivity for purely inseparable `K`: `(Fⁿ⁺ʳ, τ⁽ʳ⁾)`. | true |
| 5.7 torsors | | `G = {y^(pⁿ) = f(x)}` is the kernel of `𝔾_a² → 𝔾_a`: `H¹ = k/(f(k) + k^(pⁿ))`. `f = x`: 0. | true |
| 6.1 cckp | smooth unipotent | `U_3`: `Z`. `ℤ/p`: 1. Nilpotent `σ − 1` on a vector group: image of the last nonzero power lies in the fixed locus. | true |
| 6.3 series, centrality | | `U_3`, `N = α_p × α_p`: conjugate `(0, b, c + a′b)`; `(1,0,0)(0,ε,0) = (1,ε,ε)`, reverse `(1,ε,0)`. | true |
| 6.5 general lines | | Bad pairs: `(d−2) + (d−1) + 2` and `(d−1) + (d−2) + 2`, both `2d − 1 < 2d`. | true |
| 6.6 radicals | | Gabber: `X = xx′ᵖ − xᵖx′`, `Y = xy′ᵖ − x′yᵖ`: `Xᵖ + aYᵖ = xᵖx′ − x′ᵖx = −X`, values in `C_−`. `Res 𝔾_m`: `dim G/T = p − 1`. | true |
| 7.1–7.2 | | `s·(t·(x, y)) = (stx, ((st)ᵖ − st)xᵖ + sty)`; `α(t·α⁻¹(x, y)) = (tx, ty)`. | true |
| 8.1–8.4 | | `𝔾_m`: (W), not (W′). Split torus in `G` lies in `G_split` (image in a (W′) quotient trivial). `Ext(𝔾_a, μ_p)`: Kummer and `Hom(𝔾_a, 𝔾_m) = 0`, `Ext(𝔾_a, 𝔾_m) = 0`. `GL_1`: `R_k = 𝔾_m`. | true |
| 9.2 | | Equivalence via 6.3 and the separability gap: values as 9.1. Closing sentence: R01. | theorem true; sentence false |

Dependency check (the brief's command, read-only): `depcheck: 50 roadmaps, 249 edges, 0 problem(s)`.
No UPWARD, CYCLE or `moved:` line for this roadmap.

Headline theorems (README summary) against Suggested.lean: 1.1, 1.3 (two statements), 6.2, 6.4
(existence, base change), 6.5, 7.3, 9.1 are all stated. The one-tactic probe on each of the ten
theorems: none follows from a library lemma or by unfolding (the nearest library facts are the
one-variable power-series criterion `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero` and
`TauCeti.AdditiveGroup.frobeniusBialgHom`, neither of which gives 1.1 in several variables or
1.3). No padding found. The docstring's treatment of Russell's classification and of 8.3 as
intermediate was settled in the previous round and is not raised again.

## Verified sound

- Declarations read: 16 of 16 in Suggested.lean, each against its README statement and its
  elaborated type. Imports: `Mathlib` and eleven `TauCeti.*` modules, in the module form the
  roadmaps on main use; no `set_option`, `lemma`, `#eval`, sorry'd data or machine path.
- Targets read: all 43 sections 1.1–9.2 (all 1703 lines), with every Check and Example recomputed
  (98 Check and Example bullets; values in the table above); one false sentence (R01).
- Locators verified against the texts: Con15 — Def. 1.3, 1.5, Prop. 1.6–1.7, Cor. 1.8, Lemma 1.9,
  Def. 1.10, Lemmas 1.11–1.14 with the proof of 1.14, Prop. 1.15, Cor. 1.16, Prop. 1.17, Def. 2.1,
  Remarks 2.2–2.3, Examples 2.5, 2.9, 2.10, Thm. 2.6, Cor. 2.7–2.8, Def. 3.1 and the paragraph
  after it, Prop. 3.2, Cor. 3.3–3.4, Remark 3.6, Thm. 3.7, Cor. 3.9, Remark 3.10, Cor. 3.11–3.12,
  Prop. 4.1–4.2, Thm. 4.3, Cor. 4.4, Def. 5.1, Lemma 5.2, Thm. 5.4, Example 5.5, Lemma 5.7,
  Cor. 5.8–5.9, Prop. 5.11, Exercises U.2, U.8, U.10 (42). Oes84 — V 1.2, 2.1–2.5, 3.1–3.5,
  4.1–4.2, 5, 6.1–6.3, 7, 8, VI 1, VI 2.1, VI 5.1, each with its printed page (20). Rus70 —
  Lemmas 1.1–1.2, §2 p. 530, Thm. 2.1, Prop. 2.3, Cor. 2.3.1–2.3.2, §2.4, Thm. 2.5 and the
  example after it, Prop. 2.6, Thm. 3.1 and its proof, Cor. 3.1.1, Prop. 4.1 and the computation
  after it, with printed pages (14). Mil15 — (106)–(108), Example 15.40, Prop. 15.41, Remark
  15.42, Lemmas 15.43–15.44, Def. 15.45, Thm. 15.46, Remark 15.47, Prop. 15.48–15.50, Cor. 15.51,
  Prop. 15.52, Cor. 15.53, Example 15.54, Def. 15.55, 15.57–15.67, Prop. 15.24, Cor. 13.55,
  Prop. 16.10, Cor. 16.11, Prop. 2.24 and 2.29, 1.9, A.44 (36). Ros23 — Prop. 2.4, proof of
  Prop. 2.5. ABCLNP26 — Def. 3.1, §3.1, Prop. 3.2–3.3, Remark 3.4. Poo22 — §3.1. Con12 — the
  paragraph after Def. 7.1.1. Total 122, none wrong.
- Sibling citations checked on main, each section opened: ReductiveGroups (Conventions 'Three
  synchronized models', Layers 0, 1, 2, 3, 4, 5 with 'Radical descent and quotient comparison',
  5P, 7, 9D, 'Native unipotent radical'), ReductiveGroupsPartII (RG2.0.1, RG2.0.2 with its three
  labels, RG2.0a.1–RG2.0a.2), SchemeAndStackFoundations (§§0.9, 0.11, 0.29, 1.15, 1.24, 2.6, 2.9,
  2.10, 2.11), GroupSchemesOverABase (§§3.5, 4.5 with the Check on `Yᵖ = tXᵖ`, 4.6),
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1, GlobalFields §2.1,
  AnabelianGeometryAndNonabelianChabauty Layer 2 (a), HeightsRationalPointsAndObstructions §3.3b,
  DrinfeldModulesAndTModulesPartII (matrices over `L[τ]`), BordismFormalGroups §§1.1 and 1.4,
  FunctionFieldArithmetic §3.1: every cited section is present and saying what is claimed.
- Library declarations checked at the pins: all 48 Tau Ceti names and the Mathlib names of the
  supplier contracts exist where cited; `SkewPolynomial` multiplies as the README says;
  `smoothUnipotentCommHopfAlgProperty` is smoothness plus unipotence of geometric points and does
  not include connectedness; `Algebra.IsTranscendentalSeparable` is the finitely generated
  subextension condition; `existsUnique_eq_smul_lazardCocycle` holds over any commutative ring.
- Declared gaps: the six slugs agree between the plan and the README, each names one supplier and
  section, and none is already provided there (ReductiveGroups Layer 9D proves the radical
  compatibility for separable algebraic extensions only; no supplier states density of separable
  points, the largest smooth subgroup, or separability of completions).
- Ownership: no roadmap on main states wound or split unipotent groups, forms of `𝔾_a`, division
  in skew polynomial rings, or defines anisotropic tori as a notion. Against the open pull
  requests I searched the heads for the same objects and found no roadmap that owns them; the
  only hits are in pull requests that touch many folders at once and do not plan these objects.
- The pull request changes only the package folder.

## Not verifiable

- The locators into the nine sources held by locator only (CGP15, DG70, KMT74, Bor91, Ros57,
  Ros63, Ore33, Gos96, Tit67): no text. DG70 IV §3 6.6–6.8, CGP15 1.1.9(1), KMT74 §2 2.6, Gos96
  §1.2, Bor91 15.4 and Ros63 are confirmed only at second hand, by the citations of Mil15, Ros23,
  Con15 and ABCLNP26; KMT74 p. 147, Ros57 p. 46, CGP15 Appendix C and Ore33 not at all.
- The exponent of the action for `n = 1` as printed in Rus70 after Theorem 2.5: the text
  recognition of that formula is unreadable (Rus70 line 277). The README's `c^(p(1 − pⁱ))` is
  what Russell's displayed action `ρ^(n)·τ·ε(ρ)^(−pⁿ)` gives, which I computed.
- Whether Con15, Lemma 1.11 prints `n ≥ 1`: the recognised text shows `n > 1` (Con15 line 205),
  probably a lost `≥`; the README's `n ≥ 1` is the true range (`n = 1` checked).
- The vanishing of the cocycle components of degree `p + 1, …, 2p − 2` for general `p` (C03).
- That the file still elaborates: no Lean was run in this pass.

## Source issues

- **Error** in ABCLNP26 at Remark 3.4: the source says an
  Ore polynomial `f` and its right multiple `fτ` have the same kernel, since Frobenius permutes
  each Galois-stable subspace; it should be that `τf` and `f` share a kernel, while `ker(fτ)` is
  the Frobenius preimage of `ker f`; affects nothing.
- **Misprint** in ABCLNP26 at Proposition 3.2: the source says the subspaces of the separable
  closure are linear over the base field `F`; it should be linear over `𝔽_q`; affects a stated
  result.

Source independence: 18 passages compared with 6 sources (Con15, Oes84, Rus70, Mil15, Ros23, ABCLNP26), none shared beyond formulas and standard names; largest share Con15, 74 of 216 locators; contents compared with Con15 (§§1–5): Layers 7 and 8 have the scope of its §§4 and 5 and Layers 3, 5, 6 contain its §§1, 2, 3 among material from Mil15, Oes84 and Rus70, in an order forced by the `*Needs:*` lines of 5.2, 6.2, 7.3 and 8.3: independent.

Research link: Layers 4–6 and 9 are the theory of wound unipotent groups of Tits (1967) and Oesterlé (1984) that Conrad (2012) and Conrad–Gabber–Prasad (2015) use for finiteness theorems and pseudo-reductive groups over function fields, and that Rosengarten (2023) extends; Layers 1–2 serve Drinfeld modules (Poonen 2022). Rests on the README's sources Con12, Con15, Ros23, Poo22, which I read.

## For the human reviewers

- Scope: Layers 7 and 8 contain the same results as Con15 §§4 and 5, in the roadmap's own wording and routes; 74 of 216 locators point to Con15.
- Licence: Con15 is cited by the numbering of the author's copy of 7 April 2014 (`sources.toml`, `version_note`); the published numbering was compared only through Prop. 1.7.
- Licence: Mil15 is the author's online course notes (iAG, version 2.00, 2015), not the published book; 41 locators use the numbering of the notes.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "921ae36cc1d2529a2c934d2a78902235546904db", "job": "RT-AdditivePolynomialsAndWoundUnipotentGroups~1b", "model": "fable", "worker": "chris-x52"} -->
