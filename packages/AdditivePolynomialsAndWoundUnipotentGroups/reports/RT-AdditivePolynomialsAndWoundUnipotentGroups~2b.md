<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26699#issuecomment-7487142897 -->
Red team round 2 pass b (claude) of 21ebb11

Verdict: accepted

**Source independence:** 18 passages compared with 5 sources (Con15, Oes84, Rus70, Mil15, ABCLNP26), none shared beyond formulas, standard names and statements of universal properties; largest share Con15, 73 of 215 locators; contents compared with Con15 (§§1–5): Layers 7 and 8 have the scope of its §§4 and 5, Layers 3, 5 and 6 contain its §§1–3 among material from Mil15, Oes84 and Rus70, in an order forced by the *Needs:* lines of 5.2, 6.2, 7.3 and 8.3: independent.

**Research link:** Layers 4–6 and 9 are the theory of wound unipotent groups of Tits (1967) and Oesterlé (1984) that Conrad (2012, 2015) and Conrad–Gabber–Prasad (2015) use for solvable and pseudo-reductive groups over function fields, and Rosengarten (2023) extends; Layers 1–2 serve Drinfeld modules (Poonen 2022). Rests on the README's sources Con12, Con15, Ros23, Poo22, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; two small corrections, none blocking. No finding (S-numbered) is raised in this round.
The one finding of round 1 is repaired. No stated result, Lean statement, Check, supplier citation
or locator was found wrong.

## Round 1 remarks, verified at this head

| Round 1 remark | State | Witness at this head |
|---|---|---|
| Pass b F01 = pass a C03 (P2): the closing sentence of 9.2 identified Oesterlé's series of V 1.2 with the series of 6.3 and with the central series of ReductiveGroups Layer 5 | repaired | 9.2 now reads "The second is the series of 6.3. In place of the first this roadmap uses the central series of ReductiveGroups Layer 5 (4.1, 4.3), which is a different series: for `𝔾_a²` the series of V 1.2 is `𝔾_a² ⊃ 1`". Recomputed: `D¹ = C² = 1`, `p·𝔾_a² = 0`, one step; quotients inside `𝔾_a` force at least two steps. Oes84 line 1833 (V 1.2) and line 1882 (V 3.3) say what is now attributed to them. See C02 for one clause of the new paragraph. |
| Pass a C01: the 2.3 Check sent the reader to ABCLNP26, Remark 3.4 for a claim the remark gets wrong | repaired | "The right multiple does not, although that remark asserts it for `f·τ` as well". Recomputed over `𝔽_4`, `q = 2`, `f = 1 + ω²τ`: `ev(f) = x + ω²x²`, roots `0, ω`; `ev(f·τ) = x² + ω²x⁴ = (x + ωx²)²`, roots `0, ω²`; `ev(τ·f) = (x + ω²x²)²`, roots `0, ω`. The remark does assert it (ABCLNP26 line 701). |
| Pass a C02: 3.3 gave a wrong reason for finite generation of `B = k[P(G)]` | repaired for smooth `G`; partly for general `G` | The reason is now the Takeuchi correspondence and "Mil15, 3.52, for smooth `G`". Mil15 line 2737 is that statement, for smooth groups only. See C01. |
| Pass a C04: `frobeniusBialgHom`, `comul_ι_pow` not named | repaired | Both in the *Needs:* of 1.3 and in the Tau Ceti contract; both exist at the pin in `TauCeti/Algebra/AlgebraicGroup/AdditiveGroup/Frobenius.lean`. |
| Pass a N01 = pass b N01: Checks using sections outside the *Needs:* line | repaired | 3.2, 3.7, 4.1, 4.2, 5.1, 6.3 now carry "for the Checks only" or "for the example of the last bullet only". |
| Pass a N02: summary credited Tau Ceti with the twisted polynomial carrier | repaired | "Mathlib supplies the twisted polynomial carrier, and Tau Ceti its degree theory". |
| Pass b C01: unclear referent in the second Check of 7.3 | repaired | "the automorphism group of Rosenlicht's group is the finite group `𝔽_p^×` (5.6)". |
| Pass b C02: Con15, Lemma 5.2 cited in 5.1 | repaired | 5.1 cites Oes84, V 3.5 and Mil15, 15.65 only; Lemma 5.2 stays in 8.1, where it belongs (Con15 line 1013). |
| Pass b C03: vanishing of cocycle components of degree `p+1 … 2p−2` not stated | repaired | Lemma stated in 3.4. Recomputed: in `δc`, the coefficient of `xⁱx′x″^(d−i−1)` gets `−(i+1)b_(i+1)` from `−c(x+x′, x″)` and `(d−i)bᵢ` from `c(x, x′+x″)`; `c(x′, x″)` has no `x` (`i ≥ d−p+1 ≥ 2`) and `c(x, x′)` no `x″` (`d−i−1 ≥ 1`). At `i = p−1`: `(d−p+1)b_(p−1) = 0` with `2 ≤ d−p+1 ≤ p−1`. Then `d−i ∈ [d−p+2, p−1]` is a unit for `d−p < i < p−1`. `p = 3, d = 4`: `2b₂ = 0`. |
| Pass b N02: `UpperUnitriangular` without namespace | repaired | `TauCeti.UpperUnitriangular.groupScheme` and `…finiteTypeCoordinateHopfAlgebra`, both present at the pin. |

No repair introduced a false statement. `Suggested.lean` is unchanged from the head reviewed in
round 1.

## C01 — The finite generation of `k[P(G)]` in 3.3 is supported only for smooth `G`, while the bullet is stated for every commutative `k`-group

An implementer who follows the third bullet of 3.3 (lines 482–488) for a nonsmooth `G` has no
supplier for the step "which is a `k`-group": the citation given is Mil15, 3.52, which the text
itself marks "for smooth `G`" (Mil15 line 2737: Hopf subalgebras of `O(G)` are finitely generated
for smooth affine `G`). ReductiveGroups Layer 3 gives the Takeuchi bijection and a quotient that is
"an affine group scheme", and the pinned `TauCeti.CommHopfAlgCat.coinvariants` is an object of
`CommHopfAlgCat`, not of `FiniteTypeCommHopfAlgCat`; neither says the coinvariants are finitely
generated. The statement is true, and the Takeuchi correspondence already cited proves it with one
more sentence: for finite `S ⊆ P(G)` the algebras `k[S]` are finitely generated Hopf subalgebras;
the ideals `O(G)·k[S]⁺` increase with `S` and stabilise because `O(G)` is Noetherian; since
`B ↦ O(G)·B⁺` is injective on Hopf subalgebras, the `k[S]` stabilise, so `B = k[S]` for a finite
`S`. On the nonsmooth instance `G = α_p × μ_p` this gives `P(G) = k·x`, `S = {x}`,
`B = k[x]/(xᵖ)`, the coordinate ring of the quotient `α_p`. Adding that sentence would close the
route for every commutative `G`.

## C02 — 9.2 says that Oesterlé reduces to commutative groups killed by `p` along two series; in the four proofs this roadmap cites he uses only the second

The new closing paragraph of 9.2 (lines 1473–1480) opens "Oesterlé reduces to commutative groups
killed by `p` along two characteristic series", and its place in 9.2 suggests that the series of
V 1.2 enters the proofs of 9.1 and 9.2. In the proofs of V 7, V 8, VI 1 and VI 2.1 the reduction is
by V 3.3 (with V 3.5 in V 7): Oes84 lines 1999, 2027, 2066 and 2119. V 1.2 only records that the
descending series exists. Writing "Oesterlé has two characteristic series with commutative
quotients killed by `p`; the proofs cited in this roadmap (V 7, V 8, VI 1, VI 2.1) reduce along the
second" would say what the source does. The rest of the paragraph is correct as it stands.

## The pass: declarations of `Suggested.lean`

16 declarations (5 `def`, 1 `inductive`, 10 `theorem`), 7 sections. Each elaborated type was
compared with its README statement (the elaborated signatures were read; no Lean was run in this
pass). No declaration lost a binder: every theorem carries `p`, `[Fact p.Prime]`, and `[CharP _ p]`
or `hp` in its own signature.

| Declaration (section; context) | README | Instances tried, values on each side | Result |
|---|---|---|---|
| `IsAdditivePolynomial`, `IsPPolynomial` (Additive; `σ R : Type*`, `[CommRing R]`) | 1.1, Conventions | `f = c`: `c = 2c` iff `c = 0`; support empty iff `c = 0`. `x_1x_2`: `x_1y_2` has coefficient 1; exponent `(1,1)` is not `single i (pᵉ)`. `σ = ∅`: both say `f = 0`. | real bodies, intended objects |
| `isAdditivePolynomial_iff_isPPolynomial` (`hp : (p : R) = 0`) | 1.1 | `x^m`, `m = pᵉm′`: `binom(m, pᵉ) ≡ m′`, a unit. `ℤ/4`, `x²`: hypothesis fails (`2 ≠ 0`), and `2xy ≠ 0`. `𝔽_2[ε]/(ε²)`, `εx³`: cross term `ε(x²y + xy²) ≠ 0`, exponent 3 not a power of 2. Zero ring: both sides true. | true; same generality as README |
| `twistedEval`, `vectorGroupHom` (VectorGroup; `p` explicit, no action needed) | Conventions, 1.3 | `A = [F]`: `y ↦ xᵖ`. `A = [a]`: `y ↦ ax`. `m = 0`: map out of `R`. | intended map |
| `vectorGroupHom_bijective` (`[CharP R p]`) | 1.3 | `m = 0` or `n = 0`: one matrix, one bialgebra map. `m = n = 1`: primitives of `R[x]` are p-polynomials by 1.1 (no reducedness used); monomials `x^(pᵉ)` distinct, so the matrix is unique. | true |
| `vectorGroupHom_mul` (`[MulSemiringAction (Multiplicative ℕ) R]`, `hF`) | 1.3 | Mathlib: `monomial n r * monomial m s = monomial (n+m) (r * φ^[n] s)`, so `F·a = aᵖF`. `[F]·[a] = [aᵖF]`: `y ↦ aᵖxᵖ`; `(hom [a]) ∘ (hom [F])`: `y ↦ zᵖ ↦ (ax)ᵖ`. Reverse order gives `axᵖ`. Sizes: `A` is `m×n`, `B` is `n×l`, `Sym(m) → Sym(n) → Sym(l)`. | true, order as README |
| `IsSplit` (Split; `FiniteTypeCommHopfAlgCat.{u,u} k`) | Conventions | Trivial group: `trivial`. `𝔾_a`: `extension` with `I` the augmentation ideal, coinvariants `k[t]`, quotient `k`. `𝔾_m`: no normal `I` with coinvariants `≅ k[t]`. `α_p`: none either (a quotient of `α_p` is finite). | unwinds to the chains |
| `IsWound` (Wound; any `k`-algebra `H`) | Conventions | `k[t]`: `t ↦ x` not constant. `k[t, 1/t]`: units of `k[x]` are `k^×`, holds. `k[t]/(tᵖ)`, `k[t]/(tᵖ − 1)`: `k[x]` reduced, holds. | as README |
| `IsSplitPart` (Structure) | 6.4 | `I ≤ J` iff `V(J) ⊆ V(I)`. `ℤ/p`: `I` the augmentation ideal. | as README |
| `isWound_iff_forall_not_surjective` (smooth unipotent, not nec. connected; `{u,v}`) | 6.2 | `𝔾_a`: identity surjective, `x` not constant. Trivial group, `ℤ/p`: both sides hold. Disconnected `G` with `G°` not wound: the unipotent `G(k_s)` is nilpotent, so iterated commutators of a nonconstant curve end in a central one; both sides fail. | true |
| `exists_isSplitPart` (`{u,u}`) | 6.4 | `ℤ/p`: `I` augmentation, quotient wound, `O(G) ≅ k ⊗ O(G)`. Preimage of Rosenlicht's group in `U_3`: `U_split = Z`; commutator `ab′ − a′b` is not zero on `R × R`, so no group section, scheme product holds. Disconnected: `(G°)_split` normal by density of `G(k_s)`, torsor trivial by 4.2. | true |
| `isSplitPart_baseChange` (`K : Type u`, `[Algebra.IsTranscendentalSeparable k K]`) | 6.4 | Rosenlicht over `k(a^(1/p))` (excluded, inseparable): split part jumps from `1` to `G`. Perfect `k`: `G_split = G°` on both sides. `K = k`: identity. | true |
| `isWound_iff_bijective_localizationAway` (connected, `h.Separable`) | 6.5 | `h = 1`: the definition. `h = 0`: excluded, `Separable 0` is false over a field. `p = 2`, `h = x² − a`: `(1/h, x/h)` lies on `y² = x − ax²` since `x − ax² = t²/(t² − a)²`; `h′ = 0`, not separable. | true |
| `action_hom_eq_snd_of_isWound` (Torus; `T U` in `{u,u}`) | 7.3 | `TauCeti.GrpObj.Action` at the pin has `one_act`, `mul_act`, `act_mul`: an action by automorphisms. `𝔾_m` on `𝔾_a`, `t·x = tx`: `𝔾_a` not wound. `(tᵖx, ty)` on Rosenlicht: `(ty)ᵖ = tᵖx − atᵖxᵖ` against `tᵖx − at^(p²)xᵖ`, equal only for `t^(p²−p) = 1`. | true |
| `compactSpace_points_iff_isWound` (Local; `[ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K] [CharP K p]`, scoped point topology) | 9.1 | `𝔾_a`: `K` not compact, not wound. `ℤ/p`: finite, wound. Rosenlicht with `a = t` over `𝔽_q((t))`: `yᵖ + txᵖ = 0` forces `t ∈ Kᵖ`. Disconnected `G`: `G(K)/G°(K)` embeds in the finite `(G/G°)(K)`. | true |

Headline theorems of the README summary: additive = p-polynomial (1.1); homomorphisms of vector
groups are matrices, composition the product (1.3, two statements); Tits' split part with
normality, wound quotient, scheme product and separable base change (6.4, two statements); the
wound criterion (6.2); the `k[x][1/h]` criterion (6.5); triviality of torus actions (7.3);
Oesterlé's criterion (9.1). All are stated; none through a stand-in. One-tactic probe on the ten
theorems: none follows from a pinned lemma or by unfolding (the nearest pinned facts are the
one-variable power-series criterion and `TauCeti.AdditiveGroup.frobeniusBialgHom`). No padding.

## The pass: README targets

| Target | Instances tried, values computed | Result |
|---|---|---|
| 1.1 | `xⁿ` additive, `R ≠ 0`: gcd of `binom(n, i)` is `ℓ` for `n = ℓᵉ`, else 1; `ℤ/6`: no `ℓ` vanishes. | true |
| 1.2 | `aᵢ(c^(pⁱ) − c) = 0`: for `r ∤ i` and `c` a generator of `𝔽_q^×` the factor is a nonzero element of `𝔽_q`. `𝔽_4`: `F·ω = ω²F`, `F²·ω = ωF²`. Centralizer of `𝔽_q`: same condition. | true |
| 1.4 | `α_p`: `binom(i, j) ≠ 0` for `0 < j < i < p`, so `P = k·x`, `F·x = 0`. `ℤ/p`: `P = k·x`, `F·x = x`. `μ_p`: `Δ(t − 1)` has the term `(t−1) ⊗ (t−1)`. | true |
| 1.5, 1.6 | `(1 + εF)(1 − εF) = 1 − ε^(p+1)F² = 1`. `aFⁿ·b = ab^(pⁿ)Fⁿ`. `(1 − F)·ΣFⁱ = 1`. | true |
| 2.1 | Leading coefficient of `cXʲ·g` is `c·σʲ(b)`; of `g·cXʲ` is `b·σ^(deg g)(c)`. `tF = t(F + t) − t²`. Left division of `tF` by `F + t` needs `cᵖ = t`. | true |
| 2.2 | `𝔽_p{F}` commutative: `lcm(F, F − 1) = F² − F`. `(F + t) − F = t`. | true |
| 2.3 | `a_V(cx) = c^|V|a_V(x) = c·a_V(x)`. `V = 𝔽_q`: `e_V = x − x^q`. `uᵖ − u = t`: `u^(p−1) = 1 + t/u`. `(1 + τ)(1 − τ) = 1 − τ²`. `𝔽_4` instance as in the table above. `f = 1 + t⁻¹τ`: `ker = 𝔽_q·u`, `u^(q−1) = −t`, `ker(f·τ) = 0`. | true |
| 3.1 | `α(a·α⁻¹(x, y)) = (ax − (a − aᵖ)yᵖ, ay)`. `a ↦ aᵖ` scaling on `𝔾_a`: automorphisms of `𝔾_a` are scalars, so it is not a transported scaling. | true |
| 3.2 | Con15, Prop. 1.7 has the same hypotheses (`f ≠ 0`, `f(0) = 0`). `x² + x`, `p` odd: `−2 ∉ {0, −1}`. | true |
| 3.3 | `U(k{F}) = 𝔾_a`, `α_p`, `ℤ/p`. Rosenlicht: `F·y = (1 − aF)·x`. Finite generation: C01. | true |
| 3.4 extensions | Degree 1: `a(x″ − x) = 0` forces `a = 0`. `Σ_(0<m<p) C_n(mx, x) = (pⁿ − p)/p·xⁿ ≡ −xⁿ`. Coboundary of `h`: `h(px) − p·h(x) = 0`. `W_2`: `r_p = −1`, `p·(x, 0) = (0, xᵖ)`. | true |
| 3.4 quotients of vector groups | The step "`𝔾_aⁿ/H` is elementary" follows from 3.3 alone: `P(𝔾_aⁿ) → P(H)` is onto with kernel `P′`, so `H = U(k{F}ⁿ/P′)` is the kernel of `𝔾_aⁿ → U(P′) = 𝔾_aᵗ`, which is onto. No use of the Verschiebung criterion, so no cycle with the two bullets after it. `𝔾_a/α_p`, `𝔾_a/(ℤ/p)`: `t = 1`. | true, order sound |
| 3.4 `α_p` case, Verschiebung, Tits | Lemma recomputed (table of round 1 remarks). Degree `p`: `δc` has no pure `p`-th power, so the identity holds in `k[x, x′, x″]`. `μ_p`: `V` an isomorphism. | true |
| 3.5 | Étale `G` over infinite `k`: a Galois module embeds in `𝔽_p[Γ]ᵐ ⊆ k′ ≅ k[Γ]`. | true |
| 3.6 | `n = 1`: all three say `f = 0`. `f = yᵖ − x + axᵖ`: principal part `yᵖ + axᵖ`; after `h`, `yᵖ + x^(p²)` with zero `(1, −1)` (also for `p = 2`). | true |
| 4.1–4.5 | 4.3 route: `G_(i+1)/H_(i+1)` finite, so `H_i/H_(i+1) → G_i/G_(i+1) ⊆ 𝔾_a` has finite kernel. Twist of Rosenlicht: `(y + ax)ᵖ = x`. `(1−γ)(1−δ) = (1−γ) + (1−δ) − (1−γδ)`. | true |
| 5.1 | Rosenlicht: `∂/∂x = −1`, smooth; `ker y = {x = axᵖ}` étale. Conic computed above. Oesterlé: `(xᵖ + tyᵖ)ᵖ = −tzᵖ` forces `z = 0`, then `x = y = 0`; subgroup `z = 0` is `tyᵖ = u − u^(p²)` with `u = xᵖ + tyᵖ`, irreducible. | true |
| 5.2, 5.3 | Perfect `k`, two variables: `x_1 = (−c_2/c_1)^(p^(−m_1))`. `𝔾_a² × R`: graph of `y` is a second complement. | true |
| 5.5 | `τ = a_0(1 + bF)`: `τ·c` in `kᵖ` iff `a_0b ∈ kᵖ`; direct: `x′ = a_0x` gives `yᵖ = x′ + a_0^(1−p)b·x′ᵖ`, trivial iff `a_0b ∈ kᵖ`. Automorphism `ζ ∈ 𝔽_p^×` of Rosenlicht satisfies the criterion with `ρ = c = ζ`. `Θᵐ` consistent with the criterion at `ρ = 1`, `σ = 0`, `c = 1`. | true |
| 5.6 | Stabiliser of constant term 1: `(r, rᵖ)`; `aᵢ ↦ r^(p(1−pⁱ))aᵢ`, multiplier in `kᵖ`. Surjectivity: `(Fⁿ⁺ʳ, τ⁽ʳ⁾)`, as in Rus70, proof of Prop. 2.6. | true |
| 5.7 | `G` is the kernel of `(x, y) ↦ y^(pⁿ) − f(x)` on `𝔾_a²`: `H¹ = k/(f(k) + k^(pⁿ))`. | true |
| 6.1–6.3 | `U_3`: conjugate of `(0, b, c)` is `(0, b, c + a′b)`; `(1,0,0)(0,ε,0) = (1,ε,ε)`, reverse `(1,ε,0)`. Oes84, V 3.2 is stated for unipotent groups without connectedness. | true |
| 6.4 | Largest wound quotient: the image of `G_split` in a wound `G/N` is split and wound, so trivial, for any normal `N`. | true |
| 6.5 | `k_s[[T]] ∩ k((T)) = k[[T]]`. Dimension count: `(d−2) + (d−1) + 2` and `(d−1) + (d−2) + 2`, both `2d − 1`. A line inside `Z` through smooth points is tangent, so it is excluded. | true |
| 6.6, Examples | Gabber: `Xᵖ + aYᵖ = xᵖ(x′^(p²) + ay′^(p²)) − x′ᵖ(x^(p²) + ay^(p²)) = xᵖx′ − x′ᵖx = −X`, so values in `C_−`; swap of arguments changes the sign. `Res 𝔾_m`: `dim G/T = p − 1`. | true |
| 7.1–7.3 | `s·(t·(x, y)) = (stx, ((st)ᵖ − st)xᵖ + sty)`; `α(t·α⁻¹(x, y)) = (tx, ty)`. | true |
| 8.1–8.4 | `𝔾_a → G` nonconstant gives a nonconstant point of `G(k[x]) ⊆ G(k[x, 1/x])`. 8.2: the base of each torsor is `𝔸¹` or `𝔸¹ ∖ 0`, a principal ideal domain. Con15, Thm. 5.4, Lemma 5.7 and Cor. 5.8 state what 8.2–8.3 take from them (regular extension included). | true |
| 9.1, 9.2 | Values as in the Lean table. `G(K)/G′(K)` homeomorphic to an open subgroup of the compact `G″(K)`. Closing paragraph: C02. | true |

Dependency check (the prescribed command):

    depcheck: 50 roadmaps, 249 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Verified sound

- Declarations read: 16 of 16, each against its README statement and its elaborated type. Imports:
  `Mathlib` and eleven `TauCeti.*` modules, all present at the pin, in the module form the roadmaps
  on main use. No `set_option`, `lemma`, `#eval`, sorry'd data, `True` placeholder or machine path.
- Targets read: all 43 sections 1.1–9.2, the Conventions, the scope section and the contracts
  (1732 lines), every Check and Example recomputed (values above).
- Locators verified in this round against the texts (31): Con15 Prop. 1.7, Cor. 1.8, Lemma 1.9,
  Remark 2.2, Examples 2.9 and 2.10, Prop. 3.2, Cor. 3.3, Cor. 3.4, Remarks 3.5 and 3.6, Thm. 3.7,
  Cor. 3.9, Thm. 5.4, Example 5.5, Lemma 5.7, Cor. 5.8; Oes84 V 1.2, 2.1–2.5, 3.1–3.5, 4.1, 4.2, 5,
  6.1–6.3, 7, 8, VI 1 with their printed pages (57–64); Rus70 Lemma 1.2, Prop. 2.6, Thm. 3.1,
  Cor. 3.1.1, Prop. 4.1; Mil15 3.52, Lemma 15.44, Def. 15.45, Thm. 15.46, Remark 15.47; ABCLNP26
  Prop. 3.2, Prop. 3.3, Remark 3.4. None wrong.
- Checks tested: all of them (about 100 Check and Example bullets); none false, none vacuous.
- Sibling citations checked on main in this round: ReductiveGroups Layer 3 (quotients without
  smoothness, monomorphisms are closed immersions, the Takeuchi correspondence, identity
  component), Layer 5 (central series with quotients in `𝔾_a`, `G = G_u ⋊ T` over `k̄`, 'Radical
  descent and quotient comparison' with separable algebraic extensions only), Layer 9D;
  GroupSchemesOverABase §3.5; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1. All eleven
  cited roadmaps are on main, so no citation depends on the merge order.
- Library declarations opened at the pins: `TauCeti.smoothUnipotentCommHopfAlgProperty` (smooth and
  geometric points unipotent; no connectedness), `TauCeti.geometricallyConnectedCommHopfAlgProperty`,
  `TauCeti.torusCommHopfAlgProperty` (universe `{u,u}`, as the docstring says),
  `TauCeti.GrpObj.Action`, `TauCeti.PointTopology.topology` (scoped, induced from the product),
  `TauCeti.CommHopfAlgCat.commonKernelHopfIdeal` (families of Hopf algebra maps only, as the gap
  says), `TauCeti.HopfIdeal.exists_isMaximalTorus` (maximal among `k`-tori only, as the gap says),
  `SkewPolynomial.monomial_mul_monomial`, `SkewPolynomial.sum`,
  `Algebra.IsTranscendentalSeparable`.
- Declared gaps: the six slugs agree between the plan and the README, each with one supplier and
  section and a single precise sentence; none asks for what a supplier or the pins already give.
- Ownership: searched main and the open heads for wound and split unipotent groups, forms of `𝔾_a`,
  p-polynomials, twisted polynomial rings, division in skew polynomial rings and the six Lean
  names of this file. No other roadmap states these objects, and no fully qualified name collides.
- The pull request changes only the package folder.

## Not verifiable

- Locators into the nine works held by locator only (CGP15, DG70, KMT74, Bor91, Ros57, Ros63,
  Ore33, Gos96, Tit67): no text.
- Whether Oesterlé uses the series of V 1.2 anywhere outside the four proofs named in C02: the
  later sections of his chapter VI were searched only for citations of V 3.3.
- That the file still elaborates: no Lean was run in this pass; the file is byte-identical to the
  one elaborated in the repair round.

## Source issues

- **Error** in ABCLNP26 at Remark 3.4 (printed p. 15): the source says an Ore polynomial `f` and its
  right multiple `fτ` have the same kernel, Frobenius permuting each Galois-stable subspace; it
  should be that `τf` and `f` share a kernel, `ker(fτ)` being the Frobenius preimage of `ker f`;
  affects nothing.
- **Misprint** in ABCLNP26 at Proposition 3.2: the source says the Galois-stable subspaces are
  linear over the base field `F`; it should be linear over `𝔽_q`; affects a stated result.
- **Misprint** in ABCLNP26 at Proposition 3.3 and Remark 3.4: the source refers to the bijection of
  "Theorem 3.2"; it should be Proposition 3.2, the label the statement carries; affects nothing.

Source independence: 18 passages compared with 5 sources (Con15, Oes84, Rus70, Mil15, ABCLNP26), none shared beyond formulas, standard names and statements of universal properties; largest share Con15, 73 of 215 locators; contents compared with Con15 (§§1–5): Layers 7 and 8 have the scope of its §§4 and 5, Layers 3, 5 and 6 contain its §§1–3 among material from Mil15, Oes84 and Rus70, in an order forced by the *Needs:* lines of 5.2, 6.2, 7.3 and 8.3: independent.

Research link: Layers 4–6 and 9 are the theory of wound unipotent groups of Tits (1967) and Oesterlé (1984) that Conrad (2012, 2015) and Conrad–Gabber–Prasad (2015) use for solvable and pseudo-reductive groups over function fields, and Rosengarten (2023) extends; Layers 1–2 serve Drinfeld modules (Poonen 2022). Rests on the README's sources Con12, Con15, Ros23, Poo22, which I read.

## For the human reviewers

- Scope: Layers 7 and 8 hold the same results as Con15 §§4 and 5, in the roadmap's own wording and routes; 73 of 215 locators point to Con15 (`packages/AdditivePolynomialsAndWoundUnipotentGroups/README.md`).
- Licence: Con15 is cited by the numbering of the author's copy of 7 April 2014 (`sources.toml`, `version_note`); the published numbering was compared only through Prop. 1.7.
- Licence: Mil15 is the author's online course notes (version 2.00, 2015), not the published book; 42 citations use the numbering of the notes.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "21ebb110afabdf82f6f960bf5ef523966066b059", "job": "RT-AdditivePolynomialsAndWoundUnipotentGroups~2b", "model": "fable", "worker": "chris-x55"} -->
