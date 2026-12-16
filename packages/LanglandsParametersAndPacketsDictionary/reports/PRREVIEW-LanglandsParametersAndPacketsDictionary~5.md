# Review of LanglandsParametersAndPacketsDictionary (pull request #6318 at a1be041)

**Verdict:** needs changes

**Summary.** Changes are needed, for one sentence: the new Check on supercuspidal parameters in §4.1 says that the principal parameter of `GLₙ` is not supercuspidal, which is false for `n = 1`. Everything else added since the last review (the sets `Φ(ᴸG)` and `Φ(G')`, assignments modulo pinned outer automorphisms, unitary parameters as conjugate self-dual representations, the isobaric representation `π_ψ` and its localizations) was recomputed and read against Gross–Reeder, Gan–Gross–Prasad, Mok, Arthur and Shahidi, and holds; the previous small correction is repaired. There is one small correction (the description and the open revision of AutomorphicLFunctionsAndLocalFactors) and two format notes; two points are left for the human reviewers.

## R01 (P2) — The Check of §4.1 says the principal parameter of `GLₙ` is not supercuspidal, which is false for `n = 1`

The last Check of §4.1 (lines 831–834) is quantified over n: "For `GLₙ` over a p-adic field the supercuspidal parameters are the irreducible n-dimensional representations of `W_F` … The principal parameter is discrete, its centralizer being the centre, but not supercuspidal". A reader testing the new definition (discrete and trivial on `SL₂(ℂ)`) on the smallest case finds the two sentences in contradiction.

For `n = 1` the principal parameter, as §3.2 defines it (trivial on `W_F`, the irreducible n-dimensional representation on `SL₂(ℂ)`), is the trivial character: it is discrete, it is trivial on `SL₂(ℂ)`, and it is an irreducible 1-dimensional representation of `W_F`, so by the definition and by the first sentence of the same Check it is supercuspidal. The second example of the Check, `χ ⊕ χ'`, is already a statement about `n = 2`.

The smallest change: "For `n ≥ 2` the principal parameter is discrete, its centralizer being the centre, but not supercuspidal", as the Check of §7.2 now does for its own boundary case.

## C01 — The description's sentence on the open revision of AutomorphicLFunctionsAndLocalFactors covers the Asai factors only; since this head §6.2 also defines the conjugate self-dual sign that the same revision defines

The description says of #4856 that it "adds there a §AL.4.2.5 that defines signed Asai factors of Weil–Deligne representations by tensor induction" and settles how the two Asai statements are joined. At the head of #4856 that section is titled "Conjugate-dual parameters and signed Asai factors" and also defines, for a quadratic extension of local fields of characteristic 0, a Weil–Deligne representation to be conjugate self-dual of sign b by the same two conditions on a bilinear form that §6.2 (lines 1049–1052) now states for representations of `L_E × SL₂(ℂ)` over any local field, both after Gan–Gross–Prasad, §3. The two definitions agree; nothing is wrong in either. §AL.4.2.5 is not on main, so this roadmap cannot cite it now, and §6.2 is the wider statement (any characteristic, the Arthur `SL₂(ℂ)` included).

The description's sentence would be complete with one clause more: that §6.2 and §AL.4.2.5 of #4856 give the same definition of the sign of a conjugate self-dual representation, and that whichever of the two merges second refers to the other's definition.

## N01 — §6.2 reads `χ_κ` on `W_E` "by class field theory" and its *Needs:* line names no section for that

The twisted bijection `ψ ↦ ψ_E ⊗ χ_κ` (lines 1055–1057) uses the correspondence between characters of `Eˣ` and of `W_E`, which is §0.1 with the Conventions (the Artin map; over fields of positive characteristic ClassFieldTheory Layer 9, the equivalence named in the Conventions being for characteristic 0). The line would list §0.1.

## N02 — GanGrossPrasadUnitaryGroups §3.1 could stand among the narrower forms

That section on main uses, for tempered parameters over local fields of characteristic 0, the centralizer of a unitary parameter as the form-preserving centralizer of its conjugate-dual restriction, its orthogonal, symplectic and general linear factors, the sign `(−1)^{m−1}` and the central element `[−Id]`: the conventions of the new §6.2. A line under "Narrower forms" in the Scope section would record the agreement.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the route for (i) in §7.2 now reads "at an archimedean place Proposition 3.2, like Theorems 4.1 and 5.1, asks that the inducing representation be fine in Shahidi's sense, which `μ_v` is, being unitary: Shahidi, §1.3, p. 301, and the example after Theorem 4.1, p. 344"; both places read (shahidi-certain-l-functions lines 178–188 and 1534–1539).

## Verified sound

| target | README claim | other side (computed, or source read) | verdict |
|---|---|---|---|
| §0.2 (sample) | `Ad(d(w)) e = ‖w‖ e`; Weil–Deligne group `w z w⁻¹ = ‖w‖ z` | `diag(a,a⁻¹) e diag(a⁻¹,a) = a²e`; `q = 3`: `3e`, opposite choice `e/3`; Haines p. 9 (line 348), §5.1 p. 10 (lines 407–409) | agrees |
| §0.4 (sample) | semisimplicity independent of K; `(1, w)` semisimple | unipotent of finite order over ℂ is 1; image of `(1,w)` has finite order; Haines p. 9 (lines 353–355); Borel unread | agrees |
| §1.2 (sample) | classes `H¹(F, G)`; automorphisms are `G'(F)`-conjugations | `ψ₂⁻¹σ(ψ₂) = Ad(g z₁(σ) σ(g)⁻¹)`; `H¹(F, PGL₂) = Br(F)[2] = ℤ/2`; Kaletha p. 2 (lines 92–95), Fact 5.1 p. 28, GGP p. 30 | agrees |
| §1.4 (sample) | `B(ℝ, G_m)`: only even m; `GL₂`: `J_b = ℍˣ` | `x(j)·conj(x(j)) = \|x(j)\|² > 0` must be `(−1)^m`; `J² = −I = ν(−1)`; Kottwitz §2.3 p. 8 (lines 359–364), Def. 10.2 p. 48, Prop. 10.4 p. 50, §11.5 p. 53, §13.4 p. 66 | agrees |
| §1.6 (headline) | `H¹(Γ,u) = 0`; `H²(Γ,u)` is `ℤ̂`, `ℤ/2`, 0 | level `(E,n)`: order `(n,[E:F])`; ℝ: `(n,2)`, limit `ℤ/2`; ℂ: `u = 1` | agrees |
| §1.7 (sample) | finite; split torus trivial; `SL₂/ℝ`, `Z = μ₂`: 3 classes | fibres `1 + 2` over `H¹(ℝ, PGL₂)`; Kaletha (3.5), Fact 3.4, Prop. 3.5, 3.6 p. 13, Cor. 3.8 and remark p. 15 (lines 599–733), §5.1 p. 28 | agrees |
| §1.9 (sample) | `X^*(Z(Ĝ)^Γ) = π₁(G)_Γ`; `GL₂` slope ½ gives identity character | `κ = 1 ∈ ℤ`; `PGL₂`: `Z(Ĝ)^Γ = μ₂`, nontrivial class ↦ nontrivial character; Kaletha §5.4 p. 41; isocrystals p. 12 (lines 557–559) | agrees |
| §2.3 (sample) | `D^×`: only `ᴸG` relevant; quasi-split: all relevant | split centre torus of `D^×` gives no proper F-parabolic; `U(3)`: Galois-stable J is ∅ or all; Haines p. 9 (line 356–358); Arthur *Unipotent* printed p. 26, 37 | agrees |
| §2.4 (sample) | diagonal-torus homomorphism not `D^×`-relevant; irreducible one relevant | image in `T̂ × W_F`, Levi of `B̂ × W_F`, not relevant; irreducible image lies in no proper Levi; Kaletha §5.5 p. 44 | agrees |
| §3.1 (sample, changed) | `Φ(G') ⊂ Φ(ᴸG*)`, `Φ(G*) = Φ(ᴸG*)` | quasi-split: every Galois-stable J is the type of an F-parabolic (§2.3); Haines p. 9 (lines 350–361); Gross–Reeder §3.2 pp. 14–15 | agrees |
| §3.2 (headline, changed) | bijection from `Φ(ᴸG)`, restricting to `Φ(G')`; `(1⊕1, 0)` not `D^×`-relevant | `Ad(φ(w))Ad(φ(d(w)))dφ(e) = ‖w‖N`; trivial φ gives `ρ = 1`, `N = 0`, image in `T̂ × W_F`; Gross–Reeder Lemma 2.1 p. 9, Prop. 2.2 p. 10 | agrees |
| §3.3 (sample) | Weil parameters over Λ, no semisimplicity | Fargues–Scholze Def. VIII.1.1 p. 278 (line 10767); `Λ = ℂ`: finite image on inertia (no small subgroups) | agrees |
| §4.1 (sample, changed; R01) | supercuspidal = discrete and trivial on `SL₂(ℂ)`; `GLₙ` examples | `GL₁`: principal parameter is the trivial character, discrete and trivial on `SL₂`, so supercuspidal; `n = 2`: `χ ⊕ χ'` in the torus; Gross–Reeder Conj. 7.1(4) p. 49 (lines 1809–1812) | definition and locator agree; Check false at `n = 1` |
| §4.2 (headline, sample) | essentially tempered iff a central twist is tempered | polar splitting of `(Ĝ/Ĝ_der)(ℂ)` is Γ-equivariant; `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` finite kernel; `GL₂`: `diag(‖w‖^{2s},1)` unbounded in `PGL₂`; Arthur outline p. 3 (lines 74–82) | agrees |
| §5.1 (sample) | Whittaker data of `SL₂` are `Fˣ/Fˣ²` | `diag(t,t⁻¹)`: `a ↦ t²a`; 4, 2, 1 classes; GGP §9 pp. 30–31 (line 1111); Kaletha §5.4 p. 41 (line 1984) | agrees |
| §5.2 (sample, changed) | Θ-orbits in `Φ(SO_{2n})` are `O_{2n}(ℂ)`-orbits | under `(g,w) ↦ (g ε^{[w]}, w)`, `(θ̂(g), w) ↦ ε(g ε^{[w]})ε⁻¹`; `SO₂`: `χ ↦ χ⁻¹`; Arthur outline pp. 2–3 (lines 38–42, 67–72); Haines Conj. 4.0.1 p. 9 | agrees |
| §5.3 (changed) | `SO₂`: trivial Θ separates χ, `χ⁻¹` which the supplier identifies | ModularityAndLanglandsExtensions §3.13 Check: `Hom(Fˣ,ℂˣ)/(χ∼χ⁻¹)`; Ĝ commutative, classes differ for `χ² ≠ 1` | agrees |
| §6.1 (sample) | `φ_ψ(x) = ψ(x, d(w))`; `Ψ⁺` without boundedness | `ν_n(d(w)) = diag(‖w‖^{(n−1)/2−j})`; Mok (2.2.9) p. 14, `Ψ⁺` p. 14 (lines 551–558), (2.2.10) p. 15; Arthur outline pp. 3, 5 | agrees |
| §6.2 (changed) | `ψ ↦ ψ_E` onto sign `(−1)^{N−1}`; twist by `χ_κ` gives `(−1)^{N−1}κ`; `S_ψ ≅ ∏O × ∏Sp × ∏GL` | `ψ(s) = (A,s)`, `B(u,v) = uᵗ(AJ)⁻¹v`: `B(ρ(x)u, ρ(sxs⁻¹)v) = B(u,v)`, `B(v,u) = (−1)^{N−1}B(u,ρ(s²)v)` since `Jᵗ = (−1)^{N−1}J`; GGP pp. 10, 14, Thm 8.1 pp. 26–28; Mok Lemma 2.2.1 p. 12 | agrees |
| §6.2, Check `N = 1` | `Φ(U(1))` = characters of `Eˣ` trivial on `Fˣ`; `S_φ = {±1}`, `S̄_φ = 1` | sign `(−1)⁰ = +1`; GGP Lemma 3.4 p. 12 (lines 424–425); `−1 ∈ Z(Ĝ)^Γ` maps onto `O(1)` | agrees |
| §7.1 (changed) | `π_ψ = ⊞ ℓ_i ⊞_j μ_i\|det\|^{(b_i−1)/2−j}`; Satake class of ψ is that of `π_ψ` | exponents `{(b−1)/2, …, −(b−1)/2}` = eigenvalue exponents of `ν_b(diag(q^{1/2}, q^{−1/2}))`; Mok (2.3.1) p. 15 (lines 613–627), p. 16 | agrees |
| §7.2 (changed Checks) | `(1 ⊠ ν_{2n−1}) ⊞ 1 ∉ Ψ(SO_{2n+1})` for `n ≥ 2`; `n = 1`: `2·(1 ⊠ ν₁) ∈ Ψ` | parity `+1·(−1)^{2n−2} = +1 ≠ −1`, multiplicity 1; `n = 1`: multiplicity 2, even | agrees |
| §7.2 (i), fineness clause | unitary `μ_v` is fine | Shahidi §1.3 p. 301: unitary representations of `GLₙ(ℝ)` and of complex groups are fine; p. 344 example; here `GL_m(ℂ)` or `GL_m(ℝ)²` | agrees |
| §7.3 (changed) | parameter of `π_{ψ,w}` is `φ_{ψ_w}`; `ψ = 1 ⊠ ν₂`: trivial representation, `N = 0` | `rec(π\|det\|^e) = rec(π)·‖·‖^{−e}` (`\|Art⁻¹(w)\| = ‖w‖⁻¹`); `⊕_j ‖·‖^{−((b−1)/2−j)} = ν_b(d(·))`; supplier §10.26 Check: trivial `GL₂` ↦ `(ω^{−1/2} ⊕ ω^{1/2}, 0)` | agrees |
| ReductiveGroupsPartII §RG2.5.1, *galoisAction_unitary* | J antidiagonal `1, −1, 1, …` | `Jᵗ = (−1)^{N−1}J`; with the symmetric antidiagonal the sign would be `+1` for all N and `t θ(t) = (−1)^{N−1}` shows the two groups differ for even N | agrees with §6.2 |

Downstream use: Hansen–Kaletha–Weinstein's Kottwitz conjecture (named under "Downstream consumers"), 6 clauses: basic b and `G_b` → §1.3; discrete φ → §§3.1, 4.1; `ρ ∈ Π_φ(G_b)` → §5.2; the `S_φ`-representation attached to `(π, ρ)` → §5.3(c) with §4.1 (`S♮_φ = S_φ` for discrete φ); the refined correspondence → §5.3, as data; shtuka cohomology and `r_μ` → outside this roadmap.

Downstream use: Mok's global classification for `U_{E/F}(N)` (the statement the Jiang–Zhang consumers need), 6 clauses: `Ψ₂(U_{E/F}(N), ξ_{χ_κ})` → §7.2; the sign of a constituent → §7.2 (the pole dichotomy, with §AL.4.1.3 and AutomorphicSpectralTheory §§2.4–2.5); `π_ψ` → §7.1; `ψ_v` as an element of `Ψ⁺(G_v)` → §7.3 with §6.2; local packets and pairings → EndoscopicTransferAndUnitaryTraceComparison §11.0d; the multiplicity formula → §11.0e there.

Downstream use in Lean: the three headlines need the dual group with its Galois action or the group u. The pinned Tau Ceti (f98bd9c) has the root-datum flip and crossed-cocycle twists (`LinearAlgebra/RootSystem/Flip.lean`, `GroupTheory/CrossedCocycle/Twist.lean`) but no dual group, L-group or inner twist of a reductive group, so no probe statement can be written and the docstring's reasons hold.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2; LanglandsParameterStacks §0.1; SmoothRepresentationsOfLocalGroups SR.0.4; AutomorphicFormsOnReductiveGroups §2.4 | on main | yes | subject lines read at this main |
| 0.1 | ClassFieldTheory Layer 9 | on main | yes: the local Weil group | — |
| 0.3 | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2 (*l-group*) | on main | yes | — |
| 0.4 | ReductiveGroups §4.1 | on main | yes: Jordan decomposition | — |
| 1.1 | ReductiveGroups §9D.10 | added here | yes | number shared with #3027 (D01) |
| 1.1 | ReductiveGroups §7.2; ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*), §RG2.5.2 (*l-group-change-of-pinning*) | on main | yes | — |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1; ReductiveGroups §9D.10 | on main; added here | yes | — |
| 1.3 | BunGAndNewtonStrata §0.6, §1.11, §1.12, §1.13, §1.18, §1.44; ReductiveGroupsPartII §RG2.1.1 | on main | yes | subject lines read |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.2; ReductiveGroupsPartII §RG2.1.5; ReductiveGroups §4.3 | on main | yes | — |
| 1.6 | ArithmeticGaloisDuality §R02.1.2, §R02.1.5, §R02.4.2; ClassFieldTheory Layers 5, 8; ProfiniteCohomology Layer 7; ReductiveGroups §9D.1 | on main | yes | subject lines read |
| 1.7 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.9, §1.11; ReductiveGroups §9D.10 | on main; added here | yes | — |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.2, §1.9, §1.11; ArithmeticGaloisDuality §R02.1.5; ReductiveGroupsPartII §RG2.5.2 | on main | yes | — |
| 1.9 | BunGAndNewtonStrata §1.11, §1.18; EndoscopicTransferAndUnitaryTraceComparison §1.11; ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §9D.1 | on main | yes | — |
| 2.1 | ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*); ReductiveGroups §7.3 | on main | yes | — |
| 2.2 | FlagVarieties §3.1, §3.2; ReductiveGroups §7.3; ReductiveGroupsPartII §RG2.5.1 | on main | yes | — |
| 2.3 | FlagVarieties §2.2, §3.1; ReductiveGroups §7.1, §7.2, §7.3; ModularCurves §0.5 | on main | yes | — |
| 3.1 | LanglandsParameterStacks §0.1 | on main | yes | — |
| 3.2 | NilpotentOrbits Layer 2; ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*) | on main | yes | — |
| 3.3 | ReductiveGroupsPartII §RG2.5.2; LanglandsParameterStacks §0.1 | on main | yes | — |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5; ReductiveGroupsPartII §RG2.5.2 | on main | yes | — |
| 4.2 | ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §4.3 | on main | yes | — |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3; AutomorphicFormsOnReductiveGroups §§2.6–2.7; ReductiveGroupsPartII §RG2.1.2 | on main | yes: §2.6 defines `HasWhittakerModel` on the globalizations of §2.7 | text read |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4; AutomorphicFormsOnReductiveGroups §2.4 | on main | yes | — |
| 5.2 | ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*, *pinned-automorphisms*) | on main | yes: `Aut(Ψ₀) ≅ Aut(Ψ₀^∨)` by transpose-inverse; `Aut(Ĝ, pinning) ≅ Aut(Ψ₀(G)^∨, Δ^∨)` | new; text read |
| 5.2 | ReductiveGroups §7.2 | on main | yes: root datum compatible with isomorphisms of pairs `(G, T)` | new; text read |
| 5.3 | ModularityAndLanglandsExtensions §3.13 (Check) | on main | yes: "even SO retains outer orbits"; `SO₂` Check | text read |
| 6.2 | ReductiveGroups §9B.6 | on main | yes: orthogonal groups | — |
| 6.2 | ReductiveGroupsPartII §RG2.5.1 (*galois-action-on-dual-group*, *galoisAction_unitary*) | on main | yes: `g ↦ J(gᵗ)⁻¹J⁻¹`, J with alternating signs, pinned | new; text read |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2 | on main | yes | — |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4, §AL.3.7.2 | on main | yes: isobaric sum of cuspidal representations with norm twists as a Langlands quotient; Satake polynomial the product | text read |
| 7.2 | ModularityAndLanglandsExtensions §3.4; AutomorphicLFunctionsAndLocalFactors §AL.4.1.3, §AL.4.1.2, §AL.3.3.8, §AL.3.4.2, §§AL.3.6.1, AL.3.6.3; AutomorphicSpectralTheory §§1.2–1.15a, §2.4, §2.5 | on main; §AL.4.1.3 added here | yes, as in the previous review | unchanged since `1d8a5d9`; sections present at this main |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | on main | yes: `rec`; uniformizer to arithmetic Frobenius; geometric sources transported by inversion | text read |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | on main | yes: `recGL` commutes with contragredients and character twists, built by normalized induction and Langlands quotients; twist Check `\|z\|^{2s}` | text read |
| 7.3 | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | on main | yes: the quotient is specified by the local Langlands classification | text read |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §10.26, §10.30 | on main | yes: parameter of `L(δ₁,…,δ_t)` is the sum of the block parameters; equals the classical correspondence in the geometric normalization | new; text read |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, §§11.0g–11.0h | on main | yes | — |
| AL.4.1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2, AL.3.2.3, AL.3.3.8; ReductiveGroupsPartII §RG2.5.2 | on main | yes, as in the previous review | addition unchanged |
| 9D.10 | SchemeAndStackFoundations §§1.13–1.16, §2.3; ModularCurves §0.5 | on main | yes, as in the previous review | addition unchanged |

- Source locators checked against the text this round: 56, in kaletha-rigid, kaletha-rigid-isocrystals, kottwitz-bg-all-fields, haines-stable-bernstein, gross-reeder, ggp, mok-unitary, arthur-endoscopic-classification (the outline), arthur-unipotent-conjectures, fargues-scholze, hkw-kottwitz and shahidi-certain-l-functions: the seeded sample of 15 targets and every locator the changed passages add. All hold.
- Library declarations: the 27 `TauCeti.*` names the README cites are present at the pin f98bd9c (for example `weilDegreeAbelianization_weilArtinMap` in `NumberTheory/ClassFieldTheory/WeilGroup/ArtinMap.lean`, `IsBoundedParameter` in `NumberTheory/ClassFieldTheory/WeilGroup/BoundedParameter.lean`, `diagonalRootsOfUnity` in `Algebra/AlgebraicGroup/NormTorus/Basic.lean`); no dual group or L-group of a reductive group at the pin.
- Cross-roadmap citations resolved: every row above; 72 cited sections and layers of 17 roadmaps are present at main ea07cc6 with the subject cited, and the ten new or changed citations were read in full.
- Lean: `Suggested.lean` elaborates with no error and no warning; it declares nothing (no `sorry`, no `set_option`), so there is nothing for the one-tactic probe or the signature comparison.
- Dependency check: `depcheck: 35 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: run again at this head, all passed; outside the folder the pull request changes only the two supplier READMEs (22 and 69 added lines, unchanged since the previous review).
- Description read against the head: the folder's three files, the two supplier additions with their two list lines, the Lean file declaring nothing, the AutomorphicSpectralTheory sections of §7.2 all agree; one clause missing (C01). No section removed or renumbered, no supplier roadmap added or dropped by this head.
- Principles: no algorithm, no sorry'd data, no route-specific restriction; rigid inner twists stay in characteristic 0 with the reason stated in the Scope section.

Overlap check: read LocalLanglandsCorrespondenceForG2, EndoscopicTransferAndUnitaryTraceComparison, TwistedAutomorphicDescents and GanGrossPrasadUnitaryGroups on main, and AutomorphicLFunctionsAndLocalFactors at the head of #4856. Shared: the sign of a conjugate self-dual representation, defined in §6.2 here and in §AL.4.2.5 of #4856 (not on main; identical conditions; C01); GanGrossPrasadUnitaryGroups §3.1 and HodgeClassesForJacquetLanglands §8.1, both later in the merge order, use the unitary centralizer and the conjugate-orthogonal sign with the conventions of §§6.2 and 7.2 and define neither in general (N02). Nothing else shared; the general statements are this roadmap's.

Source independence: 11 passages compared with 8 sources (§0.2 with Haines pp. 9–10; §1.2 and §1.7 with Kaletha pp. 2, 12, 28; §1.4 with Kottwitz p. 8; §4.1 with Gross–Reeder p. 49; §5.2 with Arthur's outline pp. 2–3; §5.3 with Kaletha p. 41; §6.2 with GGP pp. 10, 14 and 27–28; §7.1 with Mok pp. 15–16; §7.2 with Shahidi pp. 301, 344), none shared: the longest common runs are the defining conditions of an algebraic 1-cocycle and of a conjugate-dual form, which can be written in one way only. Largest share kaletha-rigid, about 42 of 165 source mentions; contents compared with kaletha-rigid: independent (only §§1.6–1.8 run parallel to its §§3–4, in the order the dependencies force: u, then the cohomology set, then the duality).

Research link: the vocabulary is that of Kaletha's rigid inner forms (2016) and rigid inner forms vs isocrystals (2018), Kottwitz's B(G) (2014), Gan–Gross–Prasad (2012) and the endoscopic classifications of Arthur (2013) and Mok (2015); the README names Hansen–Kaletha–Weinstein (2022), Lust–Stevens (2020) and Jiang–Zhang (2020) as results later roadmaps would state with it. Rests on the README and the sources read.

## Not verifiable

- Borel, *Automorphic L-functions*: cited by section, no text available; it supports §0.4, §§2.1–2.4, §3.1 and §4.2 beside other sources, and §2.2 alone (its statement was recomputed).
- Arthur, *The endoscopic classification*, §1.4 of the monograph (§§7.1, 7.2): the monograph was not read; the locators into the outline were.
- Shahidi's text is an OCR of a scan: the displayed formula of Theorem 4.1 is not legible in it; §1.3 and the example on p. 344 are.
- #3027: its §9D.10 was not read again; the two adders of that id are as the overlap list gives them.

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the left kernel of the pairing on H¹(u→W, Z→G) is trivial for every local field; it should be trivial for p-adic F or tori, and over ℝ equal to the image of H¹(ℝ, G_sc), as for SU(2) with Z = 1; affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says the quotient of S_φ by the image of [S_φ ∩ Ĝ_sc]° differs from S_φ/[S_φ ∩ Ĝ_der]° when Z(G) is disconnected; it should be that they coincide, the two identity components having the same image; affects nothing.

## For the human reviewers

- ReductiveGroups §9D.10 (added here) states over any field what EndoscopicTransferAndUnitaryTraceComparison §1.6 on main states in characteristic 0 (classes in `H¹(F, G_ad)`, the quasi-split inner form); this README's Scope section calls §1.6 a special case.
- §6.2 here and §AL.4.2.5 of the open #4856 both define the sign of a conjugate self-dual representation (same conditions, after Gan–Gross–Prasad §3); which text keeps the definition after both merge is a decision between the two pull requests.
