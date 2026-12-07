<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26699#issuecomment-7483915804 -->
Review (claude) of 921ae36

Verdict: accepted
Conditional on the announced gaps: `generated-subgroup`, `separable-points-dense`, `maximal-tori-arbitrary-field`, `radicals-separable`, `maximal-smooth-subgroup`, `completion-separable`

**Source independence:** 17 passages compared with 5 sources (Con15, Oes84, Rus70, Mil15, ABCLNP26), none shared: the longest common runs are the three conditions of Tits' lemma in 3.6 against Con15 Lemma 1.11 (about eight words, a statement the mathematics forces) and the steps of Gabber's argument in 4.5, condensed and reordered from Oes84 V 4.1; largest share Con15, 73 of 199 locators; contents compared with Con15: independent. Layers 3, 5, 6, 7, 8 come in the order of Con15 §§1–5, an order forced by the *Needs:* lines (5.2 needs 3.5–3.6, 6.2 needs 5.3, 7.3 needs 6.3, 8.3 needs 7.3); Layers 3, 5 and 6 have wider scope than §§1–3 (the `k{F}`-module classification, Russell's forms, Oesterlé's criteria), Layers 1, 2, 4 and 9 have no counterpart, and only Layers 7 and 8 share the scope of §4 and §5.

**Research link:** the structure theory of Tits (1967), Oesterlé (1984) and Conrad (2015) that Conrad–Gabber–Prasad (2015) use for pseudo-reductive groups and Rosengarten (2023) extends to permawound groups; Layers 1–2 serve Drinfeld modules (Poonen 2022; Armana et al. 2026). Rests on the README's references and Con15's introduction, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted, conditional on its six declared supplier gaps. The one finding of the first round (the false Check of 2.3 on `f·τ`) is repaired, and so are its two small corrections and two format notes; the repaired passages and the fifteen sampled targets were recomputed and read against the sources, and nothing false was found. `Suggested.lean` elaborates with `sorry` as its only warning and none of its nine theorems is padding. There is one small correction and two format notes, none blocking.

## The first round's remarks, one by one

- **F01 (P2), the Check of 2.3 on the constant term: repaired.** The Check now reads "`f` and `τ·f` have the same kernel, since `ev(τ·f) = ev(f)^q`, and so have `f` and `c·f` for `c ∈ L^×` (compare ABCLNP26, Remark 3.4). The right multiple does not: `ev(f·τ) = ev(f)(x^q)` …". Recomputed: for `f = 1 + t⁻¹τ` over `𝔽_q(t)`, `ev(τ·f) = (x + t⁻¹x^q)^q` has the zero set `{x^(q−1) = −t} ∪ {0} = ker f`; a nonzero `x ∈ L_s` with `x^q = c·u` is separable and purely inseparable over `𝔽_q(u)` (as `t = −u^(q−1)`), so `x ∈ 𝔽_q(u)` and `u = (x/c)^q` (using `c^q = c`), which is impossible since a `q`-th power in `𝔽_q(u)` has `u`-degree divisible by `q`. For `q = 2`: `ker f = {0, t}`, `ker(f·τ) = {x : x² ∈ {0, t}} = {0}`. The source's sentence (ABCLNP26 lines 698–703) is as the first round described it.
- **C01, the module docstring and the two results "along the way": repaired.** The docstring now says "The two results that the README's summary names as reached along the way are intermediate results, not headline theorems, and are not stated here", with what each would need.
- **C02, the gap listed by 8.4: repaired.** 8.4's route now uses `(R_k(G)_split)_K = (R_k(G)_K)_split` (8.3) and "Conjugation by `η` restricts to a `K`-automorphism of the normal subgroup `R_k(G)_K` of `G_K`, and every automorphism preserves the split part"; its *Needs:* lists `TauCeti.CommHopfAlgCat.isNormal_baseChangeHopfIdeal` and no gap. The gap `radicals-separable` now asks only for `R_u,k(G)_K = R_u,K(G_K)`, in the README contract and in the plan's `gaps` alike.
- **N01, the universe of `K` in 6.4: repaired.** The Conventions say "The separable extension `K` of the base-change statement of 6.4 is taken in that universe too", with the reason.
- **N02, the parenthesis after ABCLNP26, Prop. 3.2: repaired.** It now reads "which misprints the subspaces as linear over the base field".

The repaired patterns were looked for in the rest of the package: every other product with `τ` or `F` on a named side (`1 − τ` as a right factor of `τ² − 1` in 2.3; `Q = ker(g·Fʳ)` and `Q/α_p ≅ ker(g·Fʳ⁻¹)` in 3.4; `Fⁿ·τ = τ⁽ⁿ⁾·Fⁿ` in the Conventions; `ρ⁽ⁿ⁾·τ·c⁻¹` in 5.6) is on the correct side in the composition convention, and no other target lists a gap its route does not use (the remaining uses of `radicals-separable` are in 6.6, which needs it).

## C01 — The route of the perfect-field bullet of 3.3 lists three kinds of cyclic modules, and a cyclic module `k{F}/k{F}g` need not be one of them

In 3.3, "Perfect fields" (line 481), the route reads "the cyclic modules `k{F}`, `k{F}/k{F}Fʳ` and `k{F}/k{F}g` with `g(0) ≠ 0`". An implementer who follows it meets a fourth case: a generator `g = h·Fʳ` with `r ≥ 1`, `h(0) ≠ 0` and `deg h ≥ 1` (for instance `g = (F − 1)·F = F² − F`), which is none of the three. The statement itself is true: `ker(h·Fʳ) ⊆ 𝔾_a` has identity component `α_(pʳ)` and étale quotient `ker h`, and over a perfect field the connected–étale sequence of a finite commutative group splits, so the group is `α_(pʳ)` times an étale group. The cited proof (Mil15, Prop. 15.50; Mil15 lines 10882–10885) has the same three cases only.

The smallest change is one clause in the route: "and `k{F}/k{F}hFʳ ≅ k{F}/k{F}Fʳ ⊕ k{F}/k{F}h′` for `h(0) ≠ 0`, by the splitting of the connected–étale sequence over a perfect field" (or by left division, `k` being perfect). On `g = F² − F` over `𝔽_p` this gives `α_p × ℤ/p`, which is `ker(xᵖ² − xᵖ)`.

## N01 — 3.2 cites Con15, Lemma 1.9 and its proof, which is about quotients of split groups

The header of 3.2 (line 440) lists "Lemma 1.9 and its proof" beside Prop. 1.7 and Cor. 1.8. Lemma 1.9 states that a quotient of a split group is split; its proof applies Prop. 1.7 to a kernel in `𝔾_a`, but neither bullet of 3.2 is that statement. 3.4 and 4.1 already cite the lemma where it is used; the locator would be dropped here.

## N02 — The plan still lists the radical gap as a prerequisite of 8.4

`packages/AdditivePolynomialsAndWoundUnipotentGroups/design/plan.json` keeps `gap:radicals-separable` among the prerequisites of target 8.4, while the README's 8.4 no longer needs it and the gap's own `neededBy` is `["6.6"]`. Nothing breaks (the slug exists); whoever next may edit the plan's targets would drop the entry.

## Verified sound

**Elaboration.** `lake env lean` on `packages/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean`, run from the content repository: exit code 0; nine warnings, all `declaration uses sorry` (lines 94, 121, 137, 197, 206, 217, 229, 248, 268); no error. No `set_option`; the seven definitions have real bodies (`IsAdditivePolynomial`, `IsPPolynomial`, `twistedEval`, `vectorGroupHom`, `IsSplit`, `IsWound`, `IsSplitPart`); no sorried data. Since the first round only the module docstring changed.

**Padding probe.** On a copy, each of the nine `sorry`s was replaced by `first | rfl | (simp; done) | infer_instance | trivial | (intros; rfl) | (constructor <;> simp <;> done) | (exact?; done)`. All nine failed. Nothing is padding: no statement restates a definition, mirrors a Check or treats a boundary case.

**Signatures.** The elaborated types of the 16 declarations were compared with the README statements. Each theorem carries `[Fact p.Prime]`, its characteristic hypothesis, smoothness and unipotence, and connectedness where the README has it (6.5, 7.3); `isSplitPart_baseChange` has `K : Type u`, as the Conventions now say. Every backticked name the README gives as its own is declared in the file, and every name in the file appears in the README.

**Headline theorems** (from the Summary) and where they are stated: additive ⇔ p-polynomial (`isAdditivePolynomial_iff_isPPolynomial`); `Hom(𝔾_aⁿ, 𝔾_aᵐ)` = matrices over `R{F}` with composition the product (`vectorGroupHom_bijective`, `vectorGroupHom_mul`); the split part, its wound quotient, the scheme decomposition and separable base change (`exists_isSplitPart`, `isSplitPart_baseChange`); wound ⇔ no `𝔾_a` (`isWound_iff_forall_not_surjective`); wound ⇔ `U(k[x][1/h]) = U(k)` (`isWound_iff_bijective_localizationAway`); tori act trivially (`action_hom_eq_snd_of_isWound`); Oesterlé (`compactSpace_points_iff_isWound`). All statable and stated; the docstring names the two intermediate results that are not.

**Adversarial table** (the passages the repair changed, the sampled targets, the headlines, and the target of C01).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 Check, `ker(τ·f) = ker f`, `ker(c·f) = ker f` | `f = 1 + t⁻¹τ`, `q = 2`; `f = 1` | `τ·f = τ + t⁻²τ²`, `ev = (x + t⁻¹x²)²`, zeros `{0, t}`; `t·f = t + τ`, zeros `{0, t}`; `ker τ = 0 = ker 1` | true |
| 2.3 Check, `ker(f·τ) = 0` | `𝔽_q(t)`, `q = 2` and general `q` | `x² ∈ {0, t}` forces `x = 0` in `L_s`; `(x/c)^q = u` impossible in `𝔽_q(u)` by `u`-degree | true; right side matters |
| 2.3 bijection and inverse | `V = 0`; `V = 𝔽_q`; `V = 𝔽_p·u`, `uᵖ − u = t` | `e_V = x`; `∏_(c≠0)(1 − x/c) = 1 − x^(q−1)`, `e_V = x − x^q`, `f = 1 − τ`; `e_V = x − u^(1−p)xᵖ`, `u^(p−1) = 1 + t/u ∉ L` | true; Galois stability needed |
| 2.3 right divisibility | `g = q·f + r`; `g = τ² − 1`, `f = 1 − τ`; `g = 0` | `ev(r)` has `q^(deg r) < q^(deg f)` zeros unless `r = 0`; `(1 + τ)(1 − τ) = 1 − τ²`; both sides true | holds for every `g`, also with constant term `0` |
| 8.4 route without the gap | `GL_n`; `Res_(k′/k)𝔾_m`; `G` unipotent | `R_k = 𝔾_m` central, split; `R_k = G`, split part `𝔾_m`, characteristic in a commutative group; `R_k(G)_split = G_split`, normal by 6.4 | holds; uses only 8.3 and normality of `R_k(G)_K` |
| Conventions, `K` in the universe of `k` | `K = k(x_i : i ∈ I)`, `I` large; `H ⊆ G_K` split | `H` and its chain are defined over some `K_0 = k(x_(i_1), …, x_(i_n))`, of cardinality `max(|k|, ℵ_0)`; `H_0 ⊆ (G_split)_(K_0)` gives `H ⊆ (G_split)_K` | no generality lost |
| 1.1 `isAdditivePolynomial_iff_isPPolynomial` | constant `c`; `σ = ∅`; `x_1x_2`; `x²` over `ℤ/4`; `x^m`, `m = pᵉm′`; zero ring | `c = 2c ⇒ c = 0`, and `single i (pᵉ) ≠ 0` so `IsPPolynomial` fails for `c ≠ 0`; both sides `f = 0`; cross term `x_1y_2` with coefficient `1`; `2xy ≠ 0`; `binom(m, pᵉ) ≡ m′`, a unit; both sides true | holds |
| 1.1, `xⁿ` additive ⇒ `n = ℓᵉ`, `ℓ = 0` | `ℤ/6`; `n = 6`; `n = 4` over `ℤ/4` | gcd of `binom(6, i)` is `1`; gcd of `binom(4, i)` is `2 ≠ 0` in `ℤ/4` | holds |
| 1.6 `R[[F]]` | `1 − F` over `𝔽_p`; `F`; `aFⁿ·b` | `(1 − F)·ΣFⁱ = 1`; `Xᵖ` has zero linear coefficient, no inverse; `= a·b^(pⁿ)·Fⁿ`, so `R{F}Fⁿ` is two-sided | holds; matches Rus70 §2 |
| 3.1 linear structures | `α = (x + yᵖ, y)`; scaling twisted by `a ↦ aᵖ`; smooth `𝔾_m`-stable subgroup | `α(a·α⁻¹(x, y)) = (ax − (a − aᵖ)yᵖ, ay)`; acts on `Lie` by `aᵖ`; a smooth cone equals its tangent space at `0` | Checks true (Con15 transports by `α⁻¹`, hence its sign `+`) |
| 3.2 zero schemes | `xᵖ − x`; `xᵖ`; `xᵖ − t·yᵖ`; `x² + x`, `p` odd; `n = 0` | `ℤ/p`; `α_p`; all partials `0`, reduced as `t ∉ kᵖ`; `{0, −1}`, `−2 ∉ {0, −1}`; no nonzero `f` with `f(0) = 0` | holds; route: `f(x + y) − f(x) − f(y)` vanishes on `Z × 𝔸ⁿ ∪ 𝔸ⁿ × Z`, degree `< 2 deg f` |
| 3.5 hypersurfaces | `ℤ/p`; `y = 0`; `dim V − dim G = 0` | `xᵖ − x` reducible; separable; `𝔾_aⁿ ⊂ 𝔾_aⁿ⁺¹` as a coordinate hyperplane | matches Con15 1.14, 1.17, 2.5 |
| 3.6 Tits' lemma | `n = 1`; `f = yᵖ − x + axᵖ`, `h = (x, y + xᵖ)`; `yᵖ + axᵖ` over `k(a^(1/p))` | all three say `f = 0`; `f ∘ h = yᵖ + x^(p²) − x + axᵖ`, principal part `yᵖ + x^(p²)`, zero `(1, −1)` (also for `p = 2`); zero `(1, −a^(1/p))` | Checks true |
| 4.1 property (S) | `𝔾_m`; `α_p`; quotient of `𝔾_a` | not unipotent; not smooth; kernel `{f = 0}`, `f` separable after dividing out `α_p`, quotient `𝔾_a` | matches Mil15 15.55, 15.24, Con15 1.9 |
| 4.5 embeddings | `(1 − γ)(1 − δ)` | both sides `1 − γ − δ + γδ` | identity true; `n = dim G + 1` as Oes84 V 4.1 c) |
| 5.6 action and `n = 1` | `(ρ′, c′)·((ρ, c)·τ)`; pairs fixing constant term `1`; `p = 2`, `c = t`, `i = 1` | `(ρ′ρ)⁽ⁿ⁾·τ·(cc′)⁻¹`; `c = ρᵖ`, coefficient of `Fⁱ` times `ρᵖ·ρ^(−p^(i+1)) = ρ^(p(1−pⁱ))`; `t·t⁻² = t·(t⁻¹)² ∈ t·k²`, wrong multiplier gives `1 ∈ k²` | holds; matches Rus70 2.4–2.5 |
| 5.6 endomorphisms | Rosenlicht `(F, 1 − aF)` | exponents `{1}`, gcd `1`, `End_k = k ∩ 𝔽_p`; forms `k^×/(k^×)^(p−1)` | matches Rus70 3.1, 3.1.1 |
| 6.2 `isWound_iff_forall_not_surjective` | trivial group; `𝔾_a`; `ℤ/p`; `G = G° ⋊ P` disconnected; `𝔾_m` (outside the hypotheses) | no surjection `k → k[t]`, one point; identity surjective, `x` nonconstant; wound, no surjection onto an infinite-dimensional algebra; a `p`-group acts on `Hom(𝔾_a, V)` through unipotent matrices over the fraction skew field of `k{F}`, so it fixes a nonzero vector; `𝔾_m(k[x, 1/x]) ≠ 𝔾_m(k)` | holds, also for disconnected `G` as in Oes84 V 3.2 |
| 6.4 `exists_isSplitPart`, `isSplitPart_baseChange` | trivial group; `ℤ/p`; preimage `U` of Rosenlicht in `U_3`; `K/k` inseparable | `I = ⊥`, quotient `k`; `I` the augmentation ideal, `O(G) ≅ k ⊗ O(G)`; commutator `ab′ − a′b ≢ 0` on the curve, so no homomorphic section; Rosenlicht over `k(a^(1/p))` becomes split | holds; separability needed |
| 6.5 `isWound_iff_bijective_localizationAway` | `h` a nonzero constant; `h = 0`; `h = x² − a`, `p = 2` | `Localization.Away h = k[x]`, the definition; `0` is not separable; `x − ax² = t²/(t² − a)²`, a nonconstant point | holds; separability needed |
| 7.2 decomposition | `t·(x, y) = (tx, (tᵖ − t)xᵖ + ty)` | composite coefficient `sᵖtᵖ − st`; with `α = (x, y − xᵖ)`, `α(t·α⁻¹(x, y)) = (tx, ty)` | Check true |
| 7.3 `action_hom_eq_snd_of_isWound` | `𝔾_m` on `𝔾_a`; weight action on Rosenlicht; `μ_p` in place of a torus | nontrivial, `𝔾_a` not wound; `(ty)ᵖ = tᵖx − a·tᵖxᵖ` against `tᵖx − a·t^(p²)xᵖ`, needs `t^(p²−p) = 1`; `(x, y) ↦ (x, ty)`, `tᵖ = 1`, is a nontrivial action | holds; "torus" (smooth) cannot be weakened to multiplicative type |
| 8.1 (W′) | `𝔾_m`; `x² + y² = 1` over `ℝ`; pointed units of `F[x, 1/x]` | `x ∈ 𝔾_m(k[x, 1/x])` nonconstant; no nontrivial map from `𝔾_m`; the `xⁿ` | matches Con15 2.2, 5.1, 5.2 |
| 9.1 `compactSpace_points_iff_isWound` | trivial group; `ℤ/p`; `𝔾_a`; Rosenlicht, `a = t` over `𝔽_q((t))` | one point; finite discrete; `K` not compact; `v(x) < 0` forces `y_0ᵖ = −t·x_0ᵖ` in the leading terms, impossible | holds |
| 1.3 `vectorGroupHom_bijective`, `vectorGroupHom_mul` | `m = 0`; `n = 0`; `A = [F]`, `B = [a]` | one map out of `R`, one `0 × n` matrix; only the counit, one `m × 0` matrix; `[F][a] = [aᵖF]`, `y ↦ zᵖ ↦ (ax)ᵖ` | holds; order as in the Conventions |
| 3.3 perfect fields | `g = F² − F` over `𝔽_p` | `ker = α_p × ℤ/p`, not one of the three listed cyclic kinds | statement true; route incomplete: C01 |

**Sources: the seeded sample.** Read at the locator, hypotheses and printed page included:
- 1.1: Con15 Def. 1.5, Prop. 1.6 (a field, finitely many variables, as the README says), Exercise U.2(i)–(iii) (Con15 lines 1334–1343).
- 1.6: Rus70 §2, printed p. 530 (the ring `k[[F]]`, its units, the groups `U_n`).
- 2.3: ABCLNP26 Prop. 3.2, Prop. 3.3, Remark 3.4 (ABCLNP26 lines 677–703). Prop. 3.3 is stated there for constant term `1` on both sides; the README's wider statement has its own route, checked in the table.
- 3.1: Con15 Def. 1.1 and the sentence after it, Example 1.2.
- 3.2: Con15 Prop. 1.7 with its proof, Cor. 1.8; Oes84 V 6.1–6.2, printed p. 61.
- 3.5: Con15 Lemma 1.14, Prop. 1.17 and the sentence after it, Example 2.5; Oes84 V 4.1 c), printed p. 59.
- 3.6: Con15 Lemma 1.11 with its proof and the example after it, Lemmas 1.12–1.13; Oes84 V 7, Lemme, printed p. 62.
- 4.1: Mil15 Def. 15.55 and the next sentence, 15.59, Prop. 15.24; Con15 Lemma 1.9.
- 4.5: Oes84 V 4.1–4.2, printed pp. 59–60, with Gabber's argument; Mil15 15.66.
- 5.6: Rus70 §2.4, Theorem 2.5, the case `n = 1`, Prop. 2.6 (pp. 533–534), Theorem 3.1 (p. 536), Cor. 3.1.1 (p. 537).
- 6.2: Oes84 V 3.2 (pp. 58–59, for every unipotent group, connected or not), V 7 (p. 61); Con15 Def. 3.1, Prop. 3.2 with its proof and the paragraph after the statement; Mil15 15.63.
- 7.2: Con15 §4 introduction, Prop. 4.2 with its proof, Theorem 4.3.
- 7.3: Con15 Cor. 4.4 with its proof.
- 8.1: Con15 Def. 1.3, Remark 2.2, Def. 5.1, Lemma 5.2 and the paragraph after Remark 5.3.
- 8.4: Con15 Prop. 5.11 with its proof, Cor. 5.8.
Also read: Con15 Cor. 2.7–2.8, Example 2.9, Cor. 3.3–3.4, Remarks 3.5–3.6, Theorem 3.7, Cor. 3.9, Remark 3.10, Theorem 5.4, Lemma 5.7, Exercise U.8; Oes84 V 2.1–2.5, 3.1–3.5, 5, 6.3, 8, VI 1; Rus70 Theorem 2.1, Prop. 2.3, Cor. 2.3.1–2.3.2, Prop. 4.1; Mil15 Remark 15.47, 15.48–15.54, 15.57–15.67. Every statement is supported as written. The author flagged no locator as unverified. All 17 cited works are in the manifest, the nine paywalled ones as uncertified.

**Library at the pins.** Opened, by declaration and file: Mathlib `FormalGroup.𝔾ₐ` (`Mathlib/RingTheory/FormalGroup/Basic.lean`), `Algebra.IsTranscendentalSeparable` (`Mathlib/FieldTheory/TranscendentalSeparable.lean`), `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (`Mathlib/RingTheory/Smooth/AdicCompletion.lean`); Tau Ceti `RingHom.powersMulSemiringAction`, `TauCeti.OreExtension.skewPolynomialEquiv` (`TauCeti/Algebra/OreExtension/SkewPolynomial.lean`), `natDegree_mul`, `coeff_mul_degree_add_degree`, `isDomain` (`…/OreExtension/Degree.lean`), `AddSubgroup.additivePolynomial`, `aeval_additivePolynomial_add`, `separable_additivePolynomial`, `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero`, `TauCeti.FormalGroupHom`, `FormalGroupHom.toIso`, `FormalGroupIso.isUnit_coeff_one` (`TauCeti/RingTheory/FormalGroup/Hom.lean`), `lazardGcd`, `existsUnique_eq_smul_lazardCocycle`, `smoothUnipotentCommHopfAlgProperty` (smooth, and every geometric point unipotent; `…/Unipotent/Basic.lean`), `torusCommHopfAlgProperty.linearlyReductive` (`…/MultiplicativeType/LinearlyReductive.lean`), `unipotentRadical`, `solvableRadical` (both for `FiniteTypeCommHopfAlgCat.{u, u}`), `isNormal_baseChangeHopfIdeal` (`…/HopfIdeal/Normal/BaseChange.lean`), `baseChangeHopfIdeal`, `commonKernelHopfIdeal`, `derivedDefiningIdeal`, `HopfIdeal.exists_isMaximalTorus` (`…/Torus/Existence.lean`), `GrpObj.Action` (`hom : G ⊗ N ⟶ N`, a left action of `G` on `N`, so the torus is the first argument, as in the Lean statement), `AdditiveGroup.groupScheme`, `PointTopology.topology` (a scoped instance). All exist as cited. Neither pinned library has division with remainder for skew polynomials, a predicate for additive or p-polynomials, or wound groups; no pinned declaration states any of the nine theorems.

**Suppliers.** The dependency check printed `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`: no UPWARD or CYCLE line. The seven suppliers (ReductiveGroups, ReductiveGroupsPartII, SchemeAndStackFoundations, GroupSchemesOverABase, FiniteFlatGroupsAndIntegralPadicHodgeTheory, GlobalFields, AnabelianGeometryAndNonabelianChabauty) are on main, as are the two consumers and the two roadmaps named in the scope section (FunctionFieldArithmetic, BordismFormalGroups). ReductiveGroups Layer 9D on main proves the compatibility of `R_u,k` with separable algebraic extensions only, which is what the README assumes of it and why 6.6 keeps its gap.

**Declared gaps.** Six, with the same slugs, suppliers and sections in the plan and under the supplier contracts: `generated-subgroup` (ReductiveGroups Layer 3), `separable-points-dense` (SchemeAndStackFoundations §0.11), `maximal-tori-arbitrary-field` (ReductiveGroups Layer 7), `radicals-separable` (ReductiveGroups Layer 9D), `maximal-smooth-subgroup` (GroupSchemesOverABase §4.5), `completion-separable` (GlobalFields §2.1). Each `needs` is one statement with its hypotheses. I searched GroupSchemesOverABase for a largest smooth subgroup, SchemeAndStackFoundations for density of separable points and GlobalFields for separability of completions, and found none; the two pinned Tau Ceti declarations named in the gaps are weaker, as the README says. The acceptance is conditional on these six.

**Duplication.** Searched the roadmaps on main for wound groups (only the remark of HeightsRationalPointsAndObstructions, a consumer), anisotropic tori (used in ReductiveGroupsPartIII over `ℚ` and `ℝ`, not defined over an arbitrary field), the split unipotent radical (ReductiveGroups cites a source for it and plans nothing), and division in skew polynomial rings (ClusterAlgebras, QDifferenceIsomonodromy and PhiGammaModulesAndIwasawaCohomology use skew polynomial rings without a division theorem). No open pull request changes this roadmap, drops an id it cites, or defines one it cites.

Overlap check: read GroupSchemesOverABase, ReductiveGroups, ReductiveGroupsPartIII; nothing shared (their scope sections own group schemes over a base and multiplicative type, the reductive structure theory with the `k`-unipotent radical, and conjugacy quotients and global tori; none owns split or wound groups, `k{F}`-modules, forms of `𝔾_a` or the split part).

**Downstream use.**
- Downstream use: Oesterlé's criterion (the README's fourth headline), 5 clauses: local field of characteristic `p` → Mathlib `IsNonarchimedeanLocalField`, `CharP`; smooth unipotent group → Tau Ceti `smoothUnipotentCommHopfAlgProperty`; topology on `G(K)` → Tau Ceti `PointTopology.topology`; compact → Mathlib `CompactSpace`; wound → `IsWound`. Stated; elaborates.
- Downstream use: the split part and wound quotient (HeightsRationalPointsAndObstructions §3.3b), 5 clauses: closed subgroup → `TauCeti.HopfIdeal`; split → `IsSplit`; largest → `IsSplitPart`; wound quotient → `TauCeti.CommHopfAlgCat.coinvariants`, `IsWound`; scheme decomposition → tensor product of the two coordinate rings. Stated; elaborates.
- Downstream use: matrices over `L{τ}` with `τ·c = c^q·τ` (DrinfeldModulesAndTModulesPartII), 3 clauses: the ring → Mathlib `SkewPolynomial L` with Tau Ceti `RingHom.powersMulSemiringAction (iterateFrobenius L p r)`; matrices → Mathlib `Matrix`; division and kernels → 2.1, 2.3. The convention agrees with the consumer's.

Source independence: 17 passages compared with 5 sources (Con15, Oes84, Rus70, Mil15, ABCLNP26), none shared: the longest common runs are the three conditions of Tits' lemma in 3.6 against Con15 Lemma 1.11 (about eight words, a statement the mathematics forces) and the steps of Gabber's argument in 4.5, condensed and reordered from Oes84 V 4.1; largest share Con15, 73 of 199 locators; contents compared with Con15: independent. Layers 3, 5, 6, 7, 8 come in the order of Con15 §§1–5, an order forced by the *Needs:* lines (5.2 needs 3.5–3.6, 6.2 needs 5.3, 7.3 needs 6.3, 8.3 needs 7.3); Layers 3, 5 and 6 have wider scope than §§1–3 (the `k{F}`-module classification, Russell's forms, Oesterlé's criteria), Layers 1, 2, 4 and 9 have no counterpart, and only Layers 7 and 8 share the scope of §4 and §5.

Research link: the structure theory of Tits (1967), Oesterlé (1984) and Conrad (2015) that Conrad–Gabber–Prasad (2015) use for pseudo-reductive groups and Rosengarten (2023) extends to permawound groups; Layers 1–2 serve Drinfeld modules (Poonen 2022; Armana et al. 2026). Rests on the README's references and Con15's introduction, which I read.

## Not verifiable

- CGP15, DG70, KMT74, Bor91, Ros57, Ros63, Ore33, Gos96, Tit67: recorded as uncertified and cited as attributions; not opened.
- Poo22 §3.1, Con12 (the paragraph after Def. 7.1.1), Ros23 Prop. 2.4–2.5, Mil15 §13 j and Cor. 13.55: outside the sample; not opened in this round.
- The page of ABCLNP26 on which Prop. 3.2 and Remark 3.4 are printed could not be read reliably from the text (the page footers and markers disagree); the README cites them by number only.
- Con15 Lemma 1.11: whether the printed hypothesis is `n ≥ 1` could not be read from the text, which loses the sign; the README's `n ≥ 1` is mathematically right (its Check for `n = 1` was recomputed).

## Source issues

- **Error** in ABCLNP26 at Remark 3.4: the source says an Ore polynomial and its right multiple by `τ` have the same kernel, since Frobenius permutes each Galois-stable subspace; it should be the left multiple `τ·f`; affects nothing.
- **Misprint** in ABCLNP26 at Prop. 3.2: the source says the subspaces in the bijection are linear over the base field `F`; it should be linear over `𝔽_q`; affects a stated result.
- **Gap** in Mil15 at Prop. 15.50, proof: the source treats cyclic modules with generator `0`, `Fʳ`, or not divisible by `F`; it should also treat `h·Fʳ` with `h` not divisible by `F`, by the connected–étale splitting; affects the proof.

## For the human reviewers

- Con15, the source cited most (73 of 199 locators), was read in the author's copy of 7 April 2014; `sources.toml` says the published numbering was compared only through Prop. 1.7.
- Mil15 (40 locators) is a set of course notes, version 2.00, not the published book; `sources.toml` says the book numbers differently and is not cited.
- Layers 7 and 8 have the scope of Con15 §4 and §5, in the same order; I judged the order forced by 8.3's need of 7.3 and the rest of the organisation independent.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "921ae36cc1d2529a2c934d2a78902235546904db", "job": "REV-PKG-AdditivePolynomialsAndWoundUnipotentGroups~2", "model": "fable", "worker": "chris-x29"} -->
