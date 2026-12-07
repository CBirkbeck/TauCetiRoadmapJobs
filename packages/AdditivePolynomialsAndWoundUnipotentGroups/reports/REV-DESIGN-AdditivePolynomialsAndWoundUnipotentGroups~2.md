<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26615#issuecomment-7480040645 -->
Review (claude) of 8a47059

Verdict: accepted
Conditional on the announced gaps: `generated-subgroup`, `separable-points-dense`, `maximal-tori-arbitrary-field`, `radicals-separable`, `maximal-smooth-subgroup`, `completion-separable`

**Source independence:** 18 passages compared with 6 sources, none shared; largest share Con15, 74 of 215 locators; contents compared with Con15: Layers 3, 5, 6, 7, 8 correspond in order to its §§1–5, the order forced by the dependency lines, with material from Mil15, Rus70 and Oes84 in Layers 3, 5, 6 that Con15 lacks and no counterpart for Layers 1, 2, 4, 9; judged independent, with the coincidence of scope of Layers 7 and 8 with §§4 and 5 reported to the human reviewers.

**Research link:** The headline targets are Tits' structure theory of unipotent groups over imperfect fields (Tits 1967), as published by Oesterlé (1984) and Conrad (2015); Conrad's finiteness theorems over function fields (2012) use it and Rosengarten (2023) continues it. Rests on the README's sources Con15, Oes84, Con12, Ros23, read here.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted, conditional on its six declared supplier gaps. All four findings of the first round are repaired, and the passages the repairs added (the extension lemma for subgroups of `𝔾_a` in 3.4, the transversality of general lines in 6.5, the corrected action in 5.6, the smoothness hypothesis in 6.3) survive recomputation. The fifteen sampled sections agree with their sources at the cited locators. There are three small corrections and two format notes, none blocking.

## Repair of the first round, finding by finding

- **F01 (5.6, exponent of the action): repaired.** The text now reads "`c ∈ k^×` acts on `W_i` by multiplication by `c^(p(1 − pⁱ))`, an element of `kᵖ`", with the route "the elements of `U_1 × k^×` keeping the constant term `1` are the `(c, cᵖ)`, which send `τ` to `cᵖ·τ·c⁻ᵖ`". Recomputed: `cᵖ·aᵢFⁱ·c⁻ᵖ = cᵖ·aᵢ·c^(−p^(i+1))·Fⁱ`, exponent `p − p^(i+1) = p(1 − pⁱ)`. The plan's statement and test carry the same exponent.
- **F02 (3.4, nonsmooth Verschiebung converse): repaired.** The unowned gap is gone. 3.4 has a new bullet "Extensions of subgroups of `𝔾_a`" ("Every commutative extension `0 → 𝔾_a → E → Q → 0` with `V_E = 0` splits") with a complete route, and the criterion's general case now has its own route through it. Both routes are checked step by step in the table below.
- **F03 (6.5, general `Z`): repaired.** The unowned gap is gone. 6.5 has the new bullet "General lines are transversal" with a dimension count, and the general-`Z` bullet is derived from it.
- **F04 (6.3, central normal subgroups): repaired.** "A smooth normal subgroup with (W) of a smooth unipotent group with (S) is central (Oes84, V 4.2 b), p. 60, where algebraic groups are smooth)", with the negative control `α_p × α_p ⊂ U_3` as a Check. Oesterlé's statement is at `Oes84` lines 1940–1945.
- **C01–C08, N01–N03: all applied.** 8.3 cites 6.3 for the regular extension; 4.3 says "the fourth bullet of 4.1"; the scope leaves only "the basic theory of pseudo-reductive groups" to ReductiveGroups Layer 9D and lists Conrad's corollaries as unowned; FunctionFieldArithmetic is no longer named as a user of `L{τ}`; 5.5 writes `τ_1⁽ᵐ⁾` and `deg ρ < n` for `n ≥ 1`; 4.5 takes the `k̄`-span; the two `needs` sentences of the plan name both radicals and both properties of the largest smooth subgroup; the route of Tits' bullet proves `G°` unipotent through ReductiveGroups Layers 4 and 5 (Layer 5 on main does state `G = G_u ⋊ T` over `k̄`).

The repaired patterns were looked for in the rest of the text. Exponents and twists: 1.6 (`aFⁿ·b = ab^(pⁿ)Fⁿ`), the criterion of 5.5 and the first bullet of 5.6 are mutually consistent (table). Missing smoothness where (W) is defined for all groups: 5.1 (extensions, subgroups), 6.2, 6.4 and 6.5 were reread; each either holds for arbitrary `k`-groups by left exactness on points or carries its smoothness hypothesis. Unowned prerequisites: every remaining gap names a supplier and a section.

## C01 — The route of 4.1 cites 3.2 for the quotients of `𝔾_a`, while the fact stands in 3.4

In the second bullet of 4.1 the route ends "whose quotients are quotients of `𝔾_a` (3.2)". Section 3.2 treats zero schemes of p-polynomials and has no statement on quotients; "every quotient of `𝔾_a` by a closed subgroup scheme other than `𝔾_a` is isomorphic to `𝔾_a`" is the third bullet of 3.4, and the `*Needs:*` line of 4.1 lists 3.4 and not 3.2. An implementer following the pointer finds nothing to apply. Cite 3.4 there. (Conrad's own proof of his Lemma 1.9 does pass through his Prop. 1.7, which is 3.2, plus an induction on the Frobenius kernel; if that route is meant, add 3.2 to the `*Needs:*` line instead.)

## C02 — The third bullet of 5.3 is not in the results cited at the head of 5.3

5.3 cites Con15, Theorem 2.6, Cor. 2.7 and Cor. 2.8 for all three bullets. Those results compare `k` with `k_s` only (`Con15` lines 496–499). The third bullet, invariance of (W) under every separable extension, algebraic or not, for commutative groups killed by `p`, is the reduction step and Lemme of Oes84, V 7 (pp. 61–62; `Oes84` lines 1997–2008), and is contained in Con15, Prop. 3.2. The README's route (5.2 and the descent of zeros of 3.6) is correct; the bullet only lacks its locator. Add "(Oes84, V 7, pp. 61–62; Con15, Prop. 3.2)" to it.

## C03 — The route of 6.4 splits off a central `𝔾_a` by 6.2, which provides one only for connected groups

6.4 is stated for every smooth unipotent `G`, as in Oes84, V 5, but its route, "induction on `dim G`, splitting off a central `𝔾_a` (6.2)", uses the equivalence of 6.2 that is stated "for smooth connected `G`". For disconnected `G` the route needs one more clause: `G_split = (G°)_split`, which is characteristic in `G°`, hence normal in `G`, and `G/G_split` is an extension of the finite étale `G/G°` by the wound `G°/G_split`, so it has (W) by 5.1. No stated result changes.

## N01 — In the `*Needs:*` line of 4.5, "SchemeAndStackFoundations §1.24 (Galois descent of closed subschemes)" describes §0.11: on main, §1.24 states the descent of affine schemes and Hopf algebras, and closed subschemes with descent data descend in §0.11. What 4.5 descends is a Galois-stable subspace of `M_n(k_s)`; cite §0.11 beside §1.24, as 5.3 already does.

## N02 — In the route of the first bullet of 5.5, "a basis of `K` over `k^(pⁿ)`" leaves `K` unnamed. Russell's ring is `k` regarded as a `k`-algebra through the `pⁿ`-th power map, whose basis over its image `k^(pⁿ)` is meant; with `K = k^(p⁻ⁿ)` the same step reads "a basis of `K` over `k`". One clause naming `K` would settle it.

## Verified sound

**Dependency check.** Output on the design README:

    candidate: AdditivePolynomialsAndWoundUnipotentGroups is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 250 edges, 0 problem(s)

No UPWARD or CYCLE line. The seven supplier roadmaps are on main.

**Elaboration.** Not available (this lane does not elaborate), and a design has no `Suggested.lean`; the one-tactic probe and the `#check` comparison do not apply at this stage.

**Plan.** 43 targets, 84 tests, 6 gaps. Every `gap:` prerequisite has a `gaps` entry, every `neededBy` item lists the gap among its prerequisites, every `target:` prerequisite exists. The statements of 3.4, 4.5, 5.5, 5.6, 6.3, 6.5 and 8.3 in the plan agree with the README.

**Headline theorems** (from the Summary): the additive-polynomial criterion and `Hom(𝔾_aⁿ, 𝔾_aᵐ) = M_(m×n)(R{F})` (1.1, 1.3); Tits' split part and wound quotient (6.4); Tits' wound criteria and trivial torus actions (6.2, 6.5, 7.3); Oesterlé's compactness criterion (9.1). Each is stated in its layer with the hypotheses of the Summary.

**Adversarial table** (passages changed by the repairs, the sampled targets, the headlines).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 5.6, action of `V_n` | well-definedness; group law; `n = 0` | `(σFⁿ)⁽ⁿ⁾τ = Fⁿστ ∈ Fⁿk{F}`; `ρ⁽ⁿ⁾·Fⁿs = Fⁿρs`; `(ρρ′)⁽ⁿ⁾ = ρ⁽ⁿ⁾ρ′⁽ⁿ⁾`; `n = 0`: one class, one orbit, `E(k, 0) = {𝔾_a}` | an action; true |
| 5.6, `E(k, 1)` | `p = 2`, `k = 𝔽_2(t)`, `W_0 = t·k²`, `c = t`, `i = 1` | constant term `ρᵖc⁻¹ = 1` forces `c = ρᵖ`; multiplier `ρ^(p − p^(i+1))`; `t⁻²·t = t·(t⁻¹)² ∈ W_0`; with `c^(1−pⁱ)`: `t⁻¹·t = 1 ∉ W_0` | true; Check separates the exponents |
| 5.5, isomorphism criterion | `n = n_1`: `x_1 = cx`, `y_1 = ρ(y) + σ(x)`; `(F², 1 + bᵖF)` | `Fⁿy_1 = ρ⁽ⁿ⁾Fⁿy + Fⁿσx = (ρ⁽ⁿ⁾τ + Fⁿσ)x = τ_1·cx`; `u = yᵖ − bx`, `uᵖ = x`, `yᵖ = u + buᵖ` | convention agrees with 5.6; true |
| 5.5, bound on `ρ` | `ρ ↦ ρ + σFⁿ`; `n = 0` | change `Fⁿστ ∈ Fⁿk{F}`; at `n = 0` no `ρ` has degree `< 0`, excluded by `n ≥ 1` | true |
| 5.6, endomorphisms | `(F, 1 − aF)`, `a ∉ kᵖ` | `τc = ρᵖτ` mod `F·k{F}` gives `c = ρᵖ` and `(cᵖ − c)a ∈ kᵖ`, so `cᵖ = c`: `End_k = 𝔽_p` | true (Rus70, proof of Theorem 3.1) |
| 3.4, extensions of `𝔾_a` by `𝔾_a` | `W_2`; coboundaries | `Σ_(0<m<p) δg(mx, x) = p·g(x) − g(px) = 0`; `Σ_(0<m<p) C_(pᵉ)(mx, x) = (p^(pᵉ) − p)/p ≡ −1`; `W_2`: `r_p = −1`, `p·(x, 0) = (0, xᵖ)` | true |
| 3.4, extensions of `Q ⊆ 𝔾_a` (new) | `Q = 𝔾_a`; `Q = 0`; `Q` étale; `Q = α_p`, `p = 2, 3` and general; `Q = ker(g·Fʳ)` | proper `Q` is `ker(g·Fʳ)`, `g(0) ≠ 0`; `F(Q) = ker(g·Fʳ⁻¹)` by orders; degree `< p`: no truncation, Lazard applies; degree `p`: `δc_p` has no `xᵖ, x′ᵖ, x″ᵖ` term since `c_p` is normalized; degree `d ∈ [p+1, 2p−2]`: coefficient of `xⁱx′x″^(d−i−1)` gives `(d − i)aᵢ = (i + 1)aᵢ₊₁`, multipliers `d − i ∈ [d−p+1, p−1]` are units, start `a_p = 0`; `p = 3`, `d = 4`: `δ(x²x′²) = 2x²x′x″ − 2xx′x″² ≠ 0`; pushout of `W_2` by `s`: `V = (x, y) ↦ (0, sx)`, zero on `α_p` iff `s = 0` | true; route complete |
| 3.4, Check `W_2` over `α_p` | section `x ↦ (x, h(x))` | needs `δh = −C_p`; `deg h < p` gives no degree-`p` part; coefficient of `x·x′^(p−1)` in `C_p` is `binom(p, 1)/p = 1` | true: killed by `p`, `V ≠ 0`, not split |
| 3.4, Verschiebung criterion, general `G` | `μ_p`; `α_p`; `ℤ/p`; `W_2` over `α_p` | `μ_p`: `V` iso, excluded; `α_p`: dual algebra `k[t]/(tᵖ)` local; pushout `(G × 𝔾_a)/N` has `V = 0` as a quotient; kernel of `(χ_1, …, χ_r, G → G/N)` is trivial | true; no cycle (uses the extension bullet and the smooth case only) |
| 3.4, quotients of vector groups | `H = α_p`, `ℤ/p`, `𝔾_a` | `P(N) = k{F}ⁿ/K = P(H)` for `N` the common kernel of the maps vanishing on `H`, so `N = H` by the equivalence; `t = 1, 1, 0` | true, independent of the Verschiebung criterion |
| 3.3, exactness (new route) | `0 → α_p → 𝔾_a → 𝔾_a → 0` | `0 → k{F} →(·F) k{F} → k{F}/k{F}F → 0` | true |
| 6.5, general lines transversal (new) | `d = 0`; `d = 1`; `Z` a reduced point in `𝔸³`; `Z = {y = xᵖ}`; `Z = {x² = 0}` | lines through the non-smooth locus: `(d−2) + (d−1) + 2 = 2d − 1`; tangent lines at smooth points of local dimension `e`: `e + (e−1) + 2 ≤ 2d − 1`; both `< 2d`; `T_zL ∩ T_zZ = 0` gives a reduced point; `d = 0`: `Z = ∅`, no pairs; `d = 1`: no tangent direction, `X′` everything; `{x² = 0}` nowhere smooth, excluded | true |
| 6.5, general `Z` | `U` wound, `k = k_s` | `f(v) = f(v′)` on the `k_s`-points of a dense open of `V × V`; `V × V` reduced, `U` separated, so `f ∘ pr_1 = f ∘ pr_2` | true |
| 6.3, normal wound subgroups | `α_p × α_p ⊂ U_3`; `N = ℤ/p`; `N = 1` | conjugate of `(0, b, c)` is `(0, b, c + a′b)`; `(1,0,0)(0,ε,0) = (1, ε, ε)`, reversed `(1, ε, 0)`; a map `𝔸ⁿ → N` with `N` wound is constant on every line | true with smoothness; false without |
| 4.5, Gabber's span | identity; `1 + V` | `(1−γ) + (1−δ) − (1−γδ) = 1 − γ − δ + γδ`; `(1 + v)⁻¹ = Σ(−v)ⁱ ∈ 1 + V`; filtration by powers of `V` has vector-group quotients | true |
| 8.3, `G_split` for unipotent `G` | `U_3`; Rosenlicht | subgroups of unipotent groups are unipotent, so (S′) is (S); both definitions give `U_3` and `1` | agree |
| 1.1, 1.3 (headline) | `n = 0`; zero ring; `x_1x_2`; `ℤ/4`, `x²` | constant `c` additive iff `c = 0`; cross term `x_1y_2`; `2xy ≠ 0` in `ℤ/4`; `binom(m, pᵉ) ≡ m′` | true |
| 1.4, primitives | `α_p`, `ℤ/p`, `μ_p` | `Δ(xⁱ)` has the term `i·xⁱ⁻¹ ⊗ x`, `i` a unit for `1 < i < p`: `P = k·x`; `F·x = 0`, resp. `x`; `Hom(μ_p, 𝔾_a) = 0` | true |
| 1.5, degree and units | `F`, `F − 1`; `𝔽_p[ε]/(ε²)` | derivative `0`, `−1`; `(1 + εF)(1 − εF) = 1 − ε^(p+1)F² = 1` | true; reducedness needed |
| 3.7, direct factors | graph of `F`; Rosenlicht | `h(x, y) = (x − yᵖ, y)` carries `{yᵖ = x}` onto `{x = 0}`; Rosenlicht's group is wound, hypothesis fails | true |
| 4.1, permanence of (S) | `F : 𝔾_a → 𝔾_a`; `U_3` | image series has quotient `𝔾_a/α_p ≅ 𝔾_a`; `U_3 ⊃ {a = 0} ⊃ Z ⊃ 1` | true |
| 4.2, sections and torsors | `U_3 → 𝔾_a²` | `(g, n) ↦ (g, gn)` gives `G ×_(G/N) G ≅ G × N`; `(a, b) ↦ (a, b, 0)` is a section, not a homomorphism (`ab′ ≠ 0`) | true |
| 5.3, decomposition and separable invariance | `𝔾_a² × R`; `R` over `k(x)` | `V = 𝔾_a²`, `Hom(R, 𝔾_a²) ∋ (y, 0)`; `k(x)ᵖ ∩ k = kᵖ`, so `yᵖ + axᵖ` has no zero over `k(x)` | true |
| 6.1, cckp | `U_3`; `ℤ/p` | commutator coordinate `ab′ − a′b`, centre `a = b = 0`; `1` | true |
| 6.2, 6.5 (headline) | `𝔾_m`; conic, `p = 2` | `x ∈ 𝔾_m(k[x, 1/x]) ∖ k^×`; `x − ax² = t²/(t² − a)² = y²` | true; separability of `h` needed |
| 6.4, split part | `𝔾_a × R`; preimage of `R` in `U_3`; `ℤ/p` | `G_split = 𝔾_a × 0`; `Z`, with no homomorphic section since the group is not commutative; `1` | true |
| 7.2, non-linear action | `t·(x, y) = (tx, (tᵖ − t)xᵖ + ty)` | second entry of `s·(t·v)`: `(sᵖtᵖ − stᵖ + stᵖ − st)xᵖ + sty`; conjugate by `α(x, y) = (x, y − xᵖ)` is `(tx, ty)` | true |
| 7.3 (headline) | `𝔾_m` on `𝔾_a`; Rosenlicht | weight `t` on a split group; `Aut = 𝔽_p^×` finite | true |
| 8.3, structure theorem | perfect `k`; `Res_(k′/k) 𝔾_m` | `T_split ⋉ U`; `G_split = 𝔾_m`, wound quotient of dimension `p − 1` | true |
| 9.1, compactness | `𝔾_a`; Rosenlicht, `a = t`, `K = 𝔽_q((t))`; `𝔾_m` | `v(x) < 0` gives `v(x − txᵖ) = 1 + p·v(x) ≢ 0` mod `p`, so `G(K) ⊆ O²`, closed; `K` and `K^×` not compact | true |
| 9.2, global fields | `{yᵖ = x − txᵖ}` over `𝔽_p(t)` | `K_vᵖ ∩ K = Kᵖ` for separable `K_v/K`, so `t ∉ K_vᵖ` | true, conditional on *completion-separable* |

**Sources, the seeded sample.** All fifteen sampled sections were read against the cached texts at their locators.

- 1.4: Mil15, (106)–(107) and the paragraph after Example 15.40 (`Mil15` lines 10721–10750); Con15, proof of Prop. 4.1 (`Con15` lines 892–902).
- 1.5: Mil15, Example 15.40 (automorphisms are the constants); Rus70, §2, p. 530 (degree `pᵐ`, separable elements; `Rus70` lines 146–160); Poo22, §3.1.
- 3.4: Con15, Lemma 1.14 and proof (lines 278–325), proof of Lemma 1.9 (185–200), Cor. 2.8; Mil15, Remark 15.47, Cor. 13.55, §13 j (Verschiebung of `W_n` is `V` followed by truncation, lines 9112–9120), Prop. 15.50, Cor. 15.51, Prop. 15.52, Prop. 16.10, Cor. 16.11; Ros23, Prop. 2.4 and proof of Prop. 2.5 (lines 393–415); Oes84, V 4.1 c), p. 59.
- 3.7: Con15, Prop. 1.15, Cor. 1.16; Oes84, V 2.3, p. 58, citing Tits.
- 4.1: Con15, Lemma 1.9; Mil15, Def. 15.55, 15.59, Prop. 15.24.
- 4.2: Oes84, V 2.4 and 2.5, p. 58; Con15, Cor. 3.9 and proof (lines 763–772); Mil15, 15.60.
- 5.3: Con15, Theorem 2.6, Cor. 2.7, Cor. 2.8 (lines 465–504); see C02 for the third bullet.
- 5.5: Rus70, Lemma 1.1 (p. 528), Theorem 2.1 (p. 530), Prop. 2.3 (p. 532), Cor. 2.3.1–2.3.2 (p. 533); Mil15, Example 15.54, 15.63.
- 5.6: Rus70, §2.4, Theorem 2.5, the example after it (pp. 533–534), Prop. 2.6 (p. 534), Theorem 3.1 (p. 536), Cor. 3.1.1 (p. 537).
- 6.1: Oes84, V 3.2, p. 58; Con15, Def. 3.1 and the paragraph after it (lines 577–587).
- 6.4: Oes84, V 5, p. 60, and V 7 b), p. 62; Con15, Theorem 3.7, Example 3.8; Mil15, 15.67.
- 7.2: Con15, Prop. 4.2, Theorem 4.3 (lines 915–970).
- 8.3: Con15, Theorem 5.4 and proof, Example 5.5, Cor. 5.8 (lines 1038–1159).
- 9.1: Oes84, VI 1, pp. 63–64; Con15, Remark 3.5.
- 9.2: Oes84, VI 2.1, p. 64, and V 1.2, p. 57.

Theorem numbers, printed pages (Oes84 from the running heads, Rus70 from the page heads) and hypotheses agree with the README. The author flagged no locator as unverified.

**Library declarations opened at the pins** (file names under the pinned libraries). Mathlib: `SkewPolynomial` (`Algebra/SkewPolynomial/Basic.lean`), `iterateFrobenius` (`Algebra/CharP/Lemmas.lean`), `Bialgebra.IsPrimitiveElem` (`RingTheory/Bialgebra/Primitive.lean`, with `ε a = 0` in the definition), `Algebra.IsTranscendentalSeparable` (`FieldTheory/TranscendentalSeparable.lean`), `IsNonarchimedeanLocalField` (`NumberTheory/LocalField/Basic.lean`), `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (`RingTheory/Smooth/AdicCompletion.lean`), `Polynomial.card_roots'`. Tau Ceti: `TauCeti.lazardGcd` with `lazardGcd_eq_minFac_of_isPrimePow` and `lazardGcd_eq_one_of_not_isPrimePow`, `TauCeti.lazardCocycle` (`RingTheory/FormalGroup/SymmetricCocycle/Basic.lean`), `existsUnique_eq_smul_lazardCocycle` (`…/SymmetricCocycle/Classification.lean`, for `2 ≤ n`), `PowerSeries.subst_X_add_X_eq_add_iff` and `…_of_natCast_eq_zero` (`RingTheory/FormalGroup/AdditiveSeries.lean`), `RingHom.powersMulSemiringAction` and `TauCeti.OreExtension.skewPolynomialEquiv` (`Algebra/OreExtension/SkewPolynomial.lean`), `natDegree`, `leadingCoeff`, `coeff_mul_degree_add_degree`, `natDegree_mul`, `isDomain` (`Algebra/OreExtension/Degree.lean`), `AddSubgroup.additivePolynomial`, `aeval_additivePolynomial_add`, `separable_additivePolynomial` (`Algebra/Polynomial/AdditivePolynomial.lean`), `FormalGroupHom`, `FormalGroupHom.toIso`, `FormalGroupIso.isUnit_coeff_one` (`RingTheory/FormalGroup/Hom.lean`), `TauCeti.AdditiveGroup.groupScheme` and `coordinateHopfAlgebra` (`Algebra/AlgebraicGroup/AdditiveGroup/Scheme.lean`), `relativeFrobeniusGrpHom` (`AlgebraicGeometry/Frobenius/Relative.lean`), `CommHopfAlgCat.image` (`Algebra/AlgebraicGroup/HopfIdeal/Quotient/Image/Basic.lean`), `FiniteTypeCommHopfAlgCat.unipotentRadical` (`…/Unipotent/Radical/Construction.lean`), `solvableRadical` (`…/Solvable/Radical/Construction.lean`), `torusCommHopfAlgProperty.linearlyReductive` (`…/MultiplicativeType/LinearlyReductive.lean`), the namespaces `TauCeti.UpperUnitriangular` and `TauCeti.AlphaP`, the folders `Center/`, `Derived/FreeBaseChange.lean`, `Unipotent/SemidirectProduct.lean`. All exist. None of them states a result this roadmap plans: the libraries have no division in skew polynomial rings, no several-variable p-polynomial criterion and nothing on wound groups.

**Cross-roadmap citations resolved on main this round.** ReductiveGroups: 'Three synchronized models', Layers 0–5, 5P, 7, 9D, 'Native unipotent radical'; Layer 5 states the central series with quotients in `𝔾_a`, stability under extensions, coconnectedness, `G = G_u ⋊ T` over `k̄`, and the radical under separable algebraic extensions only (bullet 'Radical descent and quotient comparison'). FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1: `V∘F = p`, `F∘V = p`, naturality and base change, and "for finite `G`, the Verschiebung is the Cartier dual of the Frobenius of the dual". SchemeAndStackFoundations §§0.9, 0.11 (smoothness fpqc local on the base; closed subschemes with descent data), 0.29, 1.15, 1.24, 2.6, 2.9, 2.10, 2.11. GroupSchemesOverABase §3.5 (smooth centralizers of subgroups of multiplicative type), §4.5 (`exists_reduced_subgroup` over a perfect field), §4.6. ReductiveGroupsPartII RG2.0.1, RG2.0.2 with its three named statements, RG2.0a.1–2. GlobalFields §2.1. AnabelianGeometryAndNonabelianChabauty, the heading 'Unipotent groups and their homogeneous quotients in characteristic zero'. HeightsRationalPointsAndObstructions §3.3b (the remark on wound groups). DrinfeldModulesAndTModulesPartII (Anderson `t`-modules into `Mat_d(L[τ])`). BordismFormalGroups §§1.1, 1.4; FunctionFieldArithmetic §3.1. All exist with the content the README assumes.

**Declared gaps.** The six gaps are precise, name a supplier and a section, and carry the same slug in the README and the plan. None asks for something already provided: no roadmap on main states density of `k_s`-points, a largest smooth subgroup, the subgroup generated by images, or separability of `K_v/K`; ReductiveGroups Layer 5 has the unipotent radical under separable algebraic extensions only and nothing for `R_k`; GroupSchemesOverABase §5.2 gives maximal tori étale-locally on the base, which over a field is existence over a finite separable extension, not over `k`, so *maximal-tori-arbitrary-field* is not redundant. The acceptance is conditional on the six.

**Duplication and ownership.** Searched by object (wound, cckp, elementary unipotent, p-polynomial, forms of `𝔾_a`, anisotropic torus, division in skew polynomial rings) in the roadmaps on main, and with the search over the open heads. No second owner. "Anisotropic" is used as vocabulary by ReductiveGroupsPartII and AdelicAlgebraicGroups over local and global fields, glossed and not stated as a definition, so the ownership claim of Layer 8 stands. No open pull request changes this roadmap, drops an id it cites, or defines one it cites.

Overlap check: read GroupSchemesOverABase, ReductiveGroups, LubinTateFormalModulesAndQuasiCanonicalLifts; nothing shared (the first two are cited as suppliers for everything of theirs that is used, and are the addressees of four gaps; the third owns coefficient-ring actions on formal group laws, not the endomorphism ring of the additive law).

**Organisation.** No sentence says the roadmap follows a source and no layer is named after a chapter. Layers 3, 5, 6, 7, 8 run in the order of Con15 §§1–5; the dependency lines force it (5.2 needs 3.5–3.6, 6.2 needs 5.3, 7.3 needs 6.2–6.3, 8.3 needs 6.4 and 7.3), and Layers 1, 2, 4, 9 have no counterpart there.

**Copyright and wording.** Eighteen passages were set beside the sources at their locators: 1.2 with Poo22 §3.1; 1.4 with Mil15 (106)–(107); the criterion bullet of 3.4 with Mil15 Remark 15.47; the splitting bullet with Ros23 Prop. 2.4; 3.7 with Con15 Prop. 1.15; 4.5 with Oes84 V 4.1; 5.3 with Con15 Theorem 2.6; 5.5 and 5.6 with Rus70 Prop. 2.3 and §2.4; the route of 6.2 with the proof of Con15 Prop. 3.2; the fifth bullet of 6.3 with Oes84 V 4.2; 6.4 with Con15 Theorem 3.7; the two new bullets of 6.5 with the proof of Con15 Cor. 3.9; 7.2 with Con15 Prop. 4.2; the route of 7.3 with the proof of Con15 Cor. 4.4; 8.2 with Con15 Lemma 5.7; 8.3 with Con15 Theorem 5.4 and its proof; 9.1 with Oes84 VI 1; 9.2 with Oes84 VI 2.1. None reproduces a source sentence; the longest shared run is about eight words in a statement the mathematics forces (a maximal torus mapping isomorphically onto that of the quotient by the derived group). The new bullet of 6.5 replaces Conrad's appeal to Bertini by a dimension count of the README's own, and the route of the new bullet of 3.4 is the README's own computation.

Source independence: 18 passages compared with 6 sources, none shared; largest share Con15, 74 of 215 locators; contents compared with Con15: Layers 3, 5, 6, 7, 8 correspond in order to its §§1–5, the order forced by the dependency lines, with material from Mil15, Rus70 and Oes84 in Layers 3, 5, 6 that Con15 lacks and no counterpart for Layers 1, 2, 4, 9; judged independent, with the coincidence of scope of Layers 7 and 8 with §§4 and 5 reported to the human reviewers.

Research link: The headline targets are Tits' structure theory of unipotent groups over imperfect fields (Tits 1967), as published by Oesterlé (1984) and Conrad (2015); Conrad's finiteness theorems over function fields (2012) use it and Rosengarten (2023) continues it. Rests on the README's sources Con15, Oes84, Con12, Ros23, read here.

Downstream use: Tits' structure theorem (6.4, Summary), 7 clauses: smooth unipotent `k`-group → `TauCeti.FiniteTypeCommHopfAlgCat` with `TauCeti.smoothUnipotentCommHopfAlgProperty`; closed normal subgroup → Hopf ideals, ReductiveGroups Layer 3; (S) → Conventions, with `TauCeti.AdditiveGroup.groupScheme` and the quotients of Layer 3; (W) → Conventions, with the points functor of ReductiveGroups Layer 0; `G/G_split` → ReductiveGroups Layer 3; isomorphism of `k`-schemes → the group-object model of ReductiveGroups Layer 0; separable extension → Mathlib `Algebra.IsTranscendentalSeparable` with the base change of Layer 0.

Downstream use: Oesterlé's criterion (9.1), 5 clauses: `K` → Mathlib `IsNonarchimedeanLocalField` with `CharP K p`; smooth unipotent `K`-group → as above; topology on `G(K)` → ReductiveGroupsPartII RG2.0.1; compact → Mathlib `CompactSpace`; (W) → Conventions.

Downstream use: `Hom(𝔾_aⁿ, 𝔾_aᵐ) = M_(m×n)(R{F})` (1.3), 4 clauses: `R` with `CharP R p` → Mathlib; `R{F}` → Mathlib `SkewPolynomial` with Tau Ceti `RingHom.powersMulSemiringAction (frobenius R p)`; `𝔾_aⁿ` over `R` → `TauCeti.AdditiveGroup.groupScheme`; homomorphisms and their composition → Hopf algebra maps, ReductiveGroups Layer 0, with the order fixed by the witness `F·a ↦ aᵖxᵖ` of the Conventions.

## Not verifiable

- CGP15, DG70, KMT74, Bor91, Ros57, Ros63, Ore33, Gos96, Tit67: recorded as uncertified and cited as attributions only; not opened. Every statement they are attached to is also supported by a text read here.
- Mil15 was read in the course notes v2.00; the numbering of the published book was not compared (the manifest says so).
- Oes84 was read through optical recognition of a scan. A few lines of V 5 and of V 7 b) are illegible in it (`Oes84` lines 1947, 1995); those statements were checked against Con15, Theorem 3.7, and Mil15, 15.67. The exponent in Russell's example after Theorem 2.5 is damaged in the recognised text (`Rus70` line 277); the README's exponent was checked by computation from the action Russell displays (`Rus70` line 272).
- Elaboration: not available in this lane.
- Ownership against the open pull requests was checked through the search over their heads, not by reading each roadmap.

## Source issues

- **Misprint** in ABCLNP26 at Proposition 3.2 (arXiv v1): the source says the bijection is onto the finite-dimensional subspaces linear over the field written `F`; it should be the `𝔽_q`-linear subspaces; affects nothing.
- **Misprint** in Mil15 at Proposition 15.52 (notes v2.00, p. 265): the source says "commutative commutative"; it should be one "commutative"; affects nothing.

## For the human reviewers

- **Scope.** Tit67 (Tits' Yale lecture notes, unpublished) is the origin of most of Layers 3–7; it is cited as attribution only, and each statement is supported from Oes84, Con15 or Mil15.
- **Arrangement.** Layers 3, 5, 6, 7, 8 follow Con15 §§1–5 in order; the dependency lines force the order, and Layers 7 and 8 have the same scope as §§4 and 5.
- **Licence.** Mil15 is the author's course notes (v2.00) and Oes84 a scan held locally; both are recorded as operator-local in `packages/AdditivePolynomialsAndWoundUnipotentGroups/sources.toml`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8a47059a3ee19ccdf5467a055d07e9c8db7b36d5", "job": "REV-DESIGN-AdditivePolynomialsAndWoundUnipotentGroups~2", "model": "fable", "worker": "chris-x30"} -->
