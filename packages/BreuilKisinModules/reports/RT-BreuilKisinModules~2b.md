<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/25490#issuecomment-7447104865 -->
Red team round 2 pass b (claude) of 2a20d91

Verdict: needs_changes

**Source independence:** 8 passages compared with 4 sources (Du–Liu, Liu 2018, Liu 2008, Kisin 2006), none shared beyond the axiom lists of definitions (Du–Liu, Definitions 3.3.2 and 5.0.6; Liu 2018, §§2.2–2.3), where the longest common run is about eight words; largest share DuLiu2026, 30 of 97 citations; contents compared with DuLiu2026: independent.

**Research link:** Layers 1, 3, 5 and 6 are the theorems on lattices in semistable representations of Kisin (2006) and Liu (2008, 2010, 2018); Layers 4, 5 and 7 are Du–Liu's prismatic `(φ, Ĝ)`-modules and log prismatic F-crystals (2021; J. Eur. Math. Soc. 2026), extending Bhatt–Scholze (2021). Rests on the README's sources, read at the locators above.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filtration of `D = D_st(V)` is never fixed, and with the embedding of `B_st` in `B_dR` that the cited supplier fixes, 3.2 (b) and the identification behind `M_dR(T)` in 6.3 are false for non-crystalline `V`

   Layer 3 takes `D = D_st(V)` as "an effective weakly admissible filtered `(φ, N)`-module" and
   *Conventions* pins its monodromy against PadicHodgeTheory §0.5, but nothing pins its filtration. The
   filtration of `K ⊗_{K₀} D_st(V)` is pulled back along an embedding `K ⊗ B_st → B_dR`, which depends on a
   branch of the logarithm: PadicPeriodRings §4.1 says so ("A chosen logarithm branch fixes the
   injective `B_st→B_dR` and its pullback filtration"), and PadicHodgeTheory §0.5, cited here for `B_st`,
   fixes `log_K(p) = 0`. Breuil's and Kisin's theorems are for another branch, the one with
   `log[π♭] ↦ log([π♭]/π)`, an element of `Fil¹B⁺_dR`: in `Â_st` the element `log(1 + X)` lies in `Fil¹`
   (the filtration of 3.1), and Kisin's comparison reduces `ℓ_u ↦ 0` at `u = π` and then sends
   `ℓ_u ↦ log[π♭]` (Kisin 2006, proof of Lemma 1.2.1 and of Proposition 2.1.5; `Kisin2006` lines 262,
   997). Writing `ι_β` for the embedding with `log[π♭] ↦ log([π♭]/π) + β`, one has on `K ⊗ D_st(V)`
   `ι_β = ι_0 ∘ exp(βN)` (expand `y = Σ_n γ_n(log[π♭]) s(N^n y)` with `s` of 3.3 (d)), so
   `Fil_β = exp(−βN)·Fil_0`, and the supplier's branch is `β = log_K(π)` with `log_K(p) = 0`.

   The instance: `K = ℚ_p`, `p` odd, `π = p(1 + p)`, so `β = log(1 + p) ≠ 0`, and `V` any semistable,
   non-crystalline representation with weights `{0, −1}` (the Kummer lattice of Layer 3, *Examples*):
   `D = K₀y₀ ⊕ K₀y₁`, `N(y₁) = y₀`, `Fil¹D_K = K(y₁ + L y₀)`. Then `exp(−βN)` moves the line to
   `K(y₁ + (L − β)y₀)`, a different filtered module on the same `(D, φ, N)`. The filtration of `𝒟_𝔐` is
   intrinsic to `𝔐`, so the isomorphism `ι_S : 𝒟_𝔐 ≅ 𝒟(D)` of 3.2 (b), "compatible with Kisin's
   identification of `D` with `𝓜/u𝓜`", exists for `Fil_0` only; an implementer who takes `D_st(V)` from
   the suppliers named under *Exact supplier contracts* gets `Fil_β` and a false target. The same
   choice enters 3.3 (b) (through "by 3.1, `V^∨ = Hom_{S,Fil,φ,N}(𝒟(D), B̂⁺_st)`") and 6.3: there
   `M_dR(T)` is defined in `𝒟/Fil¹S·𝒟 ≅ D_K` and then placed in `D_dR(V)` by "`D_dR(V) = K ⊗_{K₀} D_st(V)`".
   With `ι_0` for each `π` this is the image of `φ*𝔐` under `θ`, which does not depend on `π` by 6.2; with
   one fixed branch it is that lattice moved by `exp(log_K(π)N)`, and for two uniformisers the two
   results differ by `exp(log_K(π/π′)N)`, which need not preserve a lattice (the valuation of `log_K` of a unit is
   unbounded below as `e` grows: `log(1 + π)` has valuation `1 − m` for `e = p^m`, `m ≥ 2`).

   The smallest repair is one sentence in the *Monodromy* item of *Conventions* and one clause in 6.3.
   In *Conventions*: "The filtration of `K ⊗_{K₀} D_st(V)` is the one pulled back along the embedding
   `K ⊗ B_st → B_dR` with `log[π♭] ↦ log([π♭]/π)` (the branch `log π = 0` of PadicPeriodRings §4.1); it is
   `exp(log_K(π)N)` applied to the filtration for the branch `log_K(p) = 0` of PadicHodgeTheory §0.5, and
   the two agree when `N = 0` or `log_K(π) = 0`." In 6.3: "`D_dR(V) = (V ⊗ B_dR)^{G_K}`, identified with
   `K ⊗_{K₀} D_st(V)` by that embedding, which depends on `π`; the independence is of the lattice in
   `(V ⊗ B_dR)^{G_K}`." On the instance above the repaired 3.2 (b) is Liu's and Kisin's statement, and
   `M_dR(T)` is `θ(M₁(T)) ∩ D_dR(V)` for both uniformisers. A Check with the Kummer lattice and
   `π = p(1 + p)` would keep the branch pinned, as the third Check of 3.3 pins the sign of `N`.

2. **F02** (P2) Step (i) of the proof route of 5.3 gives the comparison the target `W(C♭) ⊗ T̂(M̂)`, for which the cokernel statement is false

   In 5.3, proof route, step (i) (line 864) says that the comparison
   `W(R) ⊗_{R̂} (R̂ ⊗_φ M̂) ↪ W(C♭) ⊗ T̂(M̂)` has "cokernel killed by `φ(𝔱)^h`". For `M̂` the unit and
   `h = 0` the map is `A_inf → W(C♭)`, whose cokernel is not zero. What 1.3 (c) gives after applying `φ`
   is `μ^h(A_inf ⊗ T) ⊆ M₁(T) ⊆ A_inf ⊗ T`, that is, the cokernel in `A_inf ⊗ T̂(M̂)` is killed by
   `φ(𝔱)^h`; and that form is the one the route of 6.2 uses ("5.3 (i) gives `φ(𝔱′)^h X` over `A_inf`").
   Write the target as `A_inf ⊗ T̂(M̂)` (and `A_inf` for `W(R)`, the notation of the rest of the README).
   Tested on the unit: `A_inf → A_inf`, cokernel `0`; on `ℤ_p(−1)`, `h = 1`: image `μ(A_inf ⊗ T)`,
   cokernel killed by `μ`.

Two findings (both P2), one small correction and four format notes. The whole of
`packages/BreuilKisinModules/README.md` (1335 lines) and of
`packages/BreuilKisinModules/Suggested.lean` (42 lines) was read. Every repair of round 1 is in place
and none introduced an error (first section). The two findings are new: neither earlier pass
tested the filtration of `D_st(V)` against the embedding of `B_st` in `B_dR` that the suppliers fix.
The acceptance of everything else is conditional on the two declared supplier gaps
(`gap:bk-twist-frobenius-pole`, `gap:breuil-ast-general-K`), which are precise, each have one named
supplier section, carry the same slug in `design/plan.json` and in the README, and are not raised.

## Round 1 repairs, item by item

| Round 1 remark | Repaired passage at this head | Status |
|---|---|---|
| pass a, C01 (1.3 route, the step of Bhatt–Morrow–Scholze, Lemma 4.26) | 1.3, proof route: "is the dual of the first step of the proof of that lemma (which gives `A_inf ⊗ T ⊆ M` when the inverse Frobenius preserves `M`), applied to `M₁(T)^∨` and transported by `φ^{−1}`" | repaired; recomputed on `ℤ_p(−1)`: `M₁^∨ = μ^{−1}(A_inf ⊗ T^∨)`, `φ^{−1}(μ^{−1}) = ξμ^{−1}`, so the step applies and gives `M₁ = μ(A_inf ⊗ T) ⊆ A_inf ⊗ T` |
| pass a, C02 (first Check of 1.3) | "the left inclusion of (c) is an equality and the right one is strict, because `φ^{−1}(μ)` is not a unit of `A_inf` (`θ(φ^{−1}(μ)) = ζ_p − 1`); for `T = ℤ_p` and `h = 0` both are equalities" | repaired |
| pass a, C03 (1.2 (a)) | "for crystalline `V` and `T` stable under `G_K`"; *Conventions* now defines "crystalline lattice" | repaired |
| pass a, C04 (fourth Check of 3.1) | "So Liu 2008, Theorem 2.2.1, and Liu 2018, §2.3, which state an equivalence with the category as defined, are to be read with this essential image." | repaired; Liu 2018, §2.3 does state an equivalence (`Liu2018` lines 272–274) |
| pass a, N01 and pass b, N02 (the letter `c`) | twist unit `c_E` in *Conventions*, the table, 1.2 and 3.2; exponent `n₀` in 5.2 | repaired; no paragraph now uses two meanings |
| pass a, N02 (gap line) | "Needed first by 1.2." | repaired |
| pass b, C01 (Layer 6, *Examples*) | "`S ⊗_{φ,𝔖} 𝔐 ⊂ 𝒟_𝔐` with `Fil¹` its intersection with `Fil¹𝒟_𝔐` (3.2)" | repaired; `(Fil¹S_{K₀} ⊗ 𝔐) ∩ (S ⊗ 𝔐) = Fil¹S ⊗ 𝔐` because `S/Fil¹S = 𝒪_K` is `p`-torsion free |
| pass b, C02 (`B_dR` contract) | "both come from PadicPeriodRings §4.1 (§1.5 for finite `K/ℚ_p`)" | repaired |
| pass b, C03 (Check of 1.4) | "`ℤ_p(−1)` has weight `−1` here and weight `+1` for Gao; its module `𝔖{−1}` is effective with zero order exactly `1` … dually `𝔖{1}` … is not effective" | repaired |
| pass b, N01 (third Check of 3.1) | "is a derivation over `N`, as Breuil's definition requires, and not `S_{K₀}`-linear" | repaired |
| pass b, N03 (6.3, Gao's Proposition 7.1.11) | "its statement only: the independence is Liu 2018, Proposition 4.2.1" | repaired; Proposition 4.2.1 is the independence statement (`Liu2018` lines 712–714) |
| pass a, question (weak admissibility in 3.1) | "For every effective `D` there is a `G_K`-equivariant isomorphism" | repaired; agrees with `Liu2018` lines 281–286; on `D = K₀e`, `φ(e) = e`, jump `1` both sides are `(B⁺_cris)^{φ=1} ∩ Fil¹ = 0` |
| pass b, question (4.5 (b)) | parenthetical now names Du–Liu's diagram (14), Remark 2.4.2 and Theorem 4.2.11 (2) | repaired; the directions agree: the base change of `c` goes from the `ι₀`-tensor to the `γ∘ι₀`-tensor, and `a ⊗ m ↦ aγ(m)` is well defined on the `γ∘ι₀`-tensor and lands in the `ι₀`-tensor |

No repair changed a section id, a `*Needs:*` line or a supplier citation.

## C01 — The constant `c₀` in the proof route of 3.2 is not defined, and with the `c₀` of the supplier it cites the identity is off by a factor `p`

The route of 3.2 (a) (line 481) uses `E·(1 ⊗ φ)(N x) = (c₀p/φ(λ))·N_∇((1 ⊗ φ)(x))`. The README defines
no `c₀`; the only definition a reader finds is in FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.6,
listed in the same *Needs* line, where `c₀ = E(0)` (`N_∇φ = (p/c₀)E(u)φN_∇`). The identity is Liu's
(3.2.2), with Liu's `c₀ = E(0)/p` (`Liu2008` line 389). Recomputed on `x = s ⊗ m`: from
`λ/φ(λ) = E/E(0)` and `N_∇φ = (pE/E(0))φN_∇`, the factor is `E(0)/φ(λ)`. Write
`(E(0)/φ(λ))·N_∇((1 ⊗ φ)(x))`, which needs no extra symbol.

## N01 — 4.7, proof route of (a), names "Koshikawa's exactification" with no reference; the exactification of a surjection of integral monoids is stated in PrismaticCohomologyPartIV §8.0a. Cite that section there, or add the paper to *References*.

## N02 — In *Conventions*, *Lattices*, "An `𝒪`-lattice for a finite extension `E/ℚ_p`" reuses `𝒪` (Kisin's ring of the open disc) and `E` (the Eisenstein polynomial), and the notion is used nowhere else in the README. Rename the coefficient field, or drop the sentence if no target needs it.

## N03 — 6.1 writes "`ν ∈ (𝒪_C♭)^×`, so `log[ν] ∈ B⁺_cris`"; for a unit with nontrivial residue class the series does not converge, and the logarithm meant is the one that vanishes on the Teichmüller lifts of `k̄^×` (PadicHodgeTheory §0.5). Naming it would also explain why `log[ν]` plays no part in the second Check.

## N04 — `Suggested.lean` begins with the keyword `module` before `import Mathlib`; the files of the roadmaps on main begin with the import. Harmless for a file with no declaration; would drop it for uniformity.

## The pass: declarations and targets

`Suggested.lean` has no declaration (an empty `namespace TauCetiRoadmap.BreuilKisinModules`), so there
is no instance context to tabulate and no `#check @name` file was elaborated; I ran no Lean. Its
docstring names six headline theorems as not statable.

| Suggested.lean item | Checked at the pins | Result |
|---|---|---|
| §1.2, §2.1, §2.2 | `BDeRhamPlus`, `BDeRham` are bare types (`Mathlib/RingTheory/Perfectoid/BDeRham.lean`), `PreTilt` and `fontaineTheta` exist; no Galois action on `WittVector` of a tilt, no `B_cris`, `B_st`, `D_st` | not statable, as said |
| §§5.4–5.5, §6.2, §7.3 | no δ-ring, prism, log prism or Breuil–Kisin module in Mathlib or Tau Ceti (searched by object) | not statable, as said |
| padding, stand-ins | none | — |

Headline theorems from the README: 1.2, 2.1, 2.2, 5.4 with 5.5, 6.2, 7.3. All six are in the
docstring with the missing carrier; none is statable; none is replaced.

| Target | Instances tried | Values computed | Result |
|---|---|---|---|
| *Conventions*, embeddings and twist | `ι₁(E)`; `ℤ_p(±1)` | `ι₁(E) = φ(ι₀(E))` generates `ker θ̃`; `φ(μ^{−1} ⊗ ε) = ξ̃^{−1}(μ^{−1} ⊗ ε)`; table rows `(0,1)`, `(1,0)` | true |
| *Conventions*, monodromy | `u = [π♭](1+X)^{−1}` | `N(u) = −u` from `N(X) = 1+X`; `N(log(1+X)) = 1` | true; branch missing (S01) |
| 1.1 | `u𝔖`; unramified `φ(e) = ae`; two embeddings | cokernel `𝔖/u^{p−1}`, `E(0)^m ≠ 0`; `ι₁`-tensor is `φ*` of the `ι₀`-tensor, same invariants | true |
| 1.2 | `ℤ_p(1) ⊕ ℤ_p(−1)`; weights `{1,2}`; rank 0 | orders `(1,1)`; `(0,2)`; `(0,0)`; cokernel of `φ*𝔑 → 𝔑` has projective dimension 1, so no `p`-torsion and the order over `𝒪` is the order over `𝔖`; weight `−a` of `V` is weight `a+b` of `V^∨(b)` | true |
| 1.3 | `ℤ_p(±1)` | `𝔐₁ = (φ⊗1)(𝔐₀)` is the image of `φ_𝔐(𝔐)` under the `ι₀`-comparison; `M₁(ℤ_p(1)) = ι₀(E)^{−1}M₀ = μ^{−1}` | true |
| 1.4 | `ℤ_p(−1)` | zero order 1, effective; Gao's weight `+1` | true |
| 2.1 (a), (b) | `u^k𝔐`; `𝔐 + v𝔐`; `𝔖(1+v)`; uniqueness of the étale lattice | `E^{m+b}𝔐 ⊆ u^{(p−1)k}𝔐` impossible; rank `2d`; `(1+u)/(1+v) ∉ Frac 𝔖`; two `G_∞`-fixed étale `𝒪_ℰ`-lattices inducing the identity on `T` are equal, since a `φ`-map of the `W(C♭)`-modules is determined on `φ`-invariants | true |
| 2.2 (a)–(c) | `ℤ_p(1)`, `ℤ_p(−1)` | `φ^n(y) ∈ ξM ⊗ B⁺_dR ⟺ y ∈ φ^{−n}(ξ)M`; `v(φ(μ)μ) = 2`; `θ(φ^{−1}(μ)) ≠ 0` | true |
| 3.1 | jump 1; constant filtration; section | `Fil^i = Fil^{i−1}S·e`; `det` of `S ⊗ D → 𝒟` is a unit because `φ^n(δ) → δ(0)`; `E ∉ S_{K₀}^×` although `E(0) ≠ 0` | true |
| 3.2 (a)–(c) | `x = s ⊗ m`; radii | factor `E(0)/φ(λ)` (C01); `p^{−1/((p−1)e)} < p^{−1/(pe)}`, and `𝒪_{[0,r)} ⊂ S_{K₀}` above the first radius | true; (b) needs S01 |
| 3.3 (a)–(d) | `y`, `N²y = 0`; `g ∈ G_∞` | `N(Σγ_n(−L)N^n y) = 0`; `g(s(y)) = Σγ_i(−ℓ_g)s(N^i y)` | true |
| 4.1, 4.2 | `z ↦ xw`; retraction | `z = x𝔶/E = xw`; `𝔶, w ↦ 0` respects `φ(𝔶)` and `Ew = 𝔶` | true |
| 4.3 | `g(E)/E`; `ι_A(z)` | Taylor expansion with `([ε]^c − 1)/E ∈ w·ℤ_p⟦𝔶⟧`; `[π♭]μ/ι₀(E)` | true |
| 4.4 | `g(u)`; `t^n/n!`; `p = 2` | `Σ(−1)^i u(−ℓ)^i/i! = [ε(g)]u`; `v_p(n!) = ⌊n/p⌋ + v_p(⌊n/p⌋!) ≤ q + v_p(q!)`; `t = 2t^{{1}}` | true |
| 4.5–4.7 | direction of `c_γ`; `M₂` | as in the repair table; `(1,−1) ↦ (1+𝔶)^{−1}` | consistent |
| 5.1 | `ℚ_p(ζ_p)`, `π = ζ_p − 1`; `p = 2` | `H_K` trivial on `T = 𝒪_{K₁}`, action on `W(k) ⊗ T` nontrivial; `K₁ = ℚ_2(√−2)` | true |
| 5.2 | relation between `X_g`, `Y_g` | `g(1⊗e) = (1⊗e)φ(X_g)`, `Y_g = B^{−1}φ(X_g)g(B)`, `X_g = r^{−h}Y_g` | true |
| 5.3 | step (i) on the unit; sign in (iii) | cokernel of `A_inf → W(C♭)` nonzero (S02); `exp((L+t)N)exp(−tN) = exp(LN)` | S02 |
| 5.4, 5.5 | twist `𝔖{1}`; sufficiency | `τ(𝔱)/𝔱 ≡ 1` modulo `I₊`, a unit of `A^{(2)}` since the PD ideal of `D_z/p` is nil; coefficient vector in `(uR_{K₀} ∩ K₀⟦t⟧)^d = 0` | true |
| 6.1 | (c); `p`, `p(1+p)` | `θ(φ^n(μ^r a)) = 0`, `n ≥ 0`; `ℚ_p^×/p` has rank 2, `Hom(P, μ_p)^Δ = 0`, unique degree-`p` subextension `F(p^{1/p})` | true |
| 6.2 | `ℤ_p(1)` | both `μ^{−1}(A_inf ⊗ T)` | true |
| 6.3 | Kummer lattice, `π`, `π′` | `M_dR` under a fixed branch moves by `exp(log_K(π/π′)N)` | S01 |
| 7.1–7.3 | `O_Δ{1}`; diagonal | value `𝔖{1}`; identity on the diagonal | true |

## Dependency check

    depcheck: 50 roadmaps, 247 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The citation resolver finds no cross-roadmap citation and no Lean
name that is found nowhere; no open pull request changes this roadmap or drops an id it cites.

## Verified sound

- Declarations read: 0 (none exist); docstring claims checked: 6 of 6.
- Targets read: 27 sections in 7 layers, with every proof route and all 64 Checks; 41 Checks
  recomputed this round (table), the rest reread against the statements they test.
- Generality of the suppliers, which the earlier passes checked only for PadicHodgeTheory §0.6:
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1 fixes a perfect `k` and `K/K₀` finite totally
  ramified, and §§R07.4.6, R07.4.12, R07.4.13 are stated in that frame; §R07.3.1 and
  PadicLocalLanglandsForGL2Qp §0.2 take any complete discretely valued `K` of characteristic `0` with
  perfect residue field; PadicHodgeTheory §3.5 takes the semistable equivalence from §0.2 at that
  generality. So the only finite-`K` restriction met is the declared `gap:breuil-ast-general-K`.
- Sibling citations opened and read this round: 14 (FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §§R07.3.1, R07.4.1, R07.4.6, R07.4.10, R07.4.12, R07.4.13, R07.4.18 (i); PadicLocalLanglandsForGL2Qp
  §0.2; PadicHodgeTheory §§0.5, 0.6, 3.4, 3.5; PadicPeriodRings §4.1; PrismaticCohomologyPartIV §8.0a).
  The other cited sections of these roadmaps were found under their numbers and not reread.
- Locators opened this round: 19 (Du–Liu, Definition 3.3.2, Theorem 3.3.3, Corollary 3.3.4,
  Definition 5.0.6, Proposition 5.0.8, Example 5.0.9, Lemma 5.0.10, and the formula for `φ(w)` in the
  proof of Lemma 3.3.1; Liu 2018, §2.2, Theorem 2.2.1, Remark 2.2.2, §2.3, Remark 2.3.1, §4.2,
  Proposition 4.2.1; Liu 2008, §2.2, Proposition 3.2.1, (3.2.2), Lemma 3.2.2; Kisin 2006, proofs of
  Lemma 1.2.1 and Proposition 2.1.5). All support the statements they are cited for, subject to S01.
- Ownership: `(φ, Ĝ)`-modules, `A^{(2)}_st`, `R̂` and the strict log prismatic site of `𝒪_K` were searched
  by object among the roadmaps on main and the open heads listed for this pass; no second owner. The
  closest open roadmap, CrystallineRepresentationsAndKisinModules, is named as a consumer only.
- Arrangement: Du–Liu has the largest share (30 of 97 citations). Its §§2.1–2.4 are spread over 4.1–4.3,
  its §3 over 5.1, 5.2, 5.4, 5.5 (after Layer 3, which is Liu's), its §4.2 is 4.5, its §5 is 4.6, 4.7
  and Layer 7; Layers 1, 2 and 6 have no counterpart. The order 4.1, 4.2, 4.3 is forced by the
  *Needs* lines of 4.2 and 4.3. The route of 5.5 is not Du–Liu's (theirs goes through Ozeki's
  criterion; the README's through the expansion of 4.4 (c)), and it is sound.
- Policy: the pull request changes only the package folder; no pull-request number, process word,
  machine path, extraction line number, `lemma` or `set_option` in the README or the Lean file.

Source independence: 8 passages compared with 4 sources (Du–Liu, Liu 2018, Liu 2008, Kisin 2006), none shared beyond the axiom lists of definitions (Du–Liu, Definitions 3.3.2 and 5.0.6; Liu 2018, §§2.2–2.3), where the longest common run is about eight words; largest share DuLiu2026, 30 of 97 citations; contents compared with DuLiu2026: independent.

Research link: Layers 1, 3, 5 and 6 are the theorems on lattices in semistable representations of Kisin (2006) and Liu (2008, 2010, 2018); Layers 4, 5 and 7 are Du–Liu's prismatic `(φ, Ĝ)`-modules and log prismatic F-crystals (2021; J. Eur. Math. Soc. 2026), extending Bhatt–Scholze (2021). Rests on the README's sources, read at the locators above.

## Not verifiable

- Breuil 1997, §6 and Proposition 6.2.1.1, and Liu 2007, Lemmas 7.1.2, 7.1.3, 7.3.1: uncertified,
  cited by locator; read only through Liu 2018 (Example 2.2.3, §2.3) and Liu 2010.
- Step (iii) of the route of 5.2: that `B^{(2)}_st[1/p]` embeds in `W(C♭)[1/p]`, which the intersection
  `B^{(2)}_st ∩ A^{(2)}_st[1/p] = A^{(2)}_st` needs in order to apply to the matrix `X_τ̃`, was not
  traced through Du–Liu, §4.3.
- The lattice computation behind the last sentence of S01's second paragraph (that
  `exp(log_K(π/π′)N)` fails to preserve `M_dR(T)` for a specific `K`) was carried only as far as the
  valuations: `M_dR` of the Kummer lattice is `𝒪_K y₀ ⊕ 𝒪_K(p·v·y₁ + g y₀)` with `v` a unit (from
  `t = p^{−1}φ(λ)φ(𝔱)`), so a failure needs `log_K(π/π′)` of valuation `< −1`, which first occurs for
  `e = p³`; `g` was not computed. The finding does not rest on it: the filtration witness over `ℚ_p`
  is complete.
- What CrystallineRepresentationsAndKisinModules would obtain "once the identification is made"
  (*Downstream consumers*): conditional on a comparison neither roadmap states.

## Questions for the author

- FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.13 (a) says that Kisin's bijection gives the
  representation of PadicLocalLanglandsForGL2Qp §0.2's equivalence, without naming a branch. Is the
  branch `log π = 0` meant there too? If so, the sentence proposed in S01 could cite it; I could
  not tell from the supplier's text.

## Source issues

- **Error** in Liu2018 at Remark 2.2.2 (1), printed p. 5: the source says that when the ratio of the uniformisers is a unit of `W(k)` the roots can be arranged so that the two copies of `S` coincide; it should be only when the ratio is a Teichmüller representative (for `p` and `p(1+p)` over `ℚ_p` they differ); affects nothing.
- **Error** in Liu2018 at §2.3, printed p. 6: the source says positive filtered `(φ, N)`-modules and Breuil modules as defined there are equivalent categories; it should be fully faithful, the constant filtration on `S[1/p]` being a Breuil module in no essential image; affects nothing.
- **Misprint** in Liu2018 at §2.2, first paragraph, printed p. 5: the source says the second uniformiser is `ν` times the first; it should be the reverse, as its Remarks 2.2.2 and 2.3.1 and the proof of Lemma 3.1.1 use; affects nothing.

## For the human reviewers

- **Licence.** `sources.toml` records Kisin2006 with licence class `operator-local` (a text the operator holds); Liu2007 and Breuil1997 are `uncertified`, cited by locator only.
- **Scope.** Nothing to flag: the headline theorems are refereed results of Kisin, Liu, Bhatt–Morrow–Scholze and Du–Liu.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2a20d9105c4e990c650f8321df2f8b24bb9e3ea9", "job": "RT-BreuilKisinModules~2b", "model": "fable", "worker": "chris-x26"} -->
