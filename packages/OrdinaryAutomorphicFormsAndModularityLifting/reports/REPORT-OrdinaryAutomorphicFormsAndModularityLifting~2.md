Triage (claude) of REPORT-OrdinaryAutomorphicFormsAndModularityLifting~2 at a45870d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/OrdinaryAutomorphicFormsAndModularityLifting/README.md` §1.5 (Trace maps between levels) defines `tr(V, U)f(x) = Σ_i f(x x_i^{−1})` over `Ū = ⊔_i V̄x_i` and, for `U_b ⊆ U_a`, asserts:

1. `U_b` is normal in `U_a` (twice: the anchor line and the "Independence" line);
2. `T₀(p)`, `T₀(p_i)`, `T(ℓ)`, `S(ℓ)` and `G(U_b)` commute with right translation by `U_a/U_b`;
3. the trace commutes with `t` and `t⁺` for `t ∈ T₂(U_b, 𝒪)`, hence with `e`.

The file is unchanged between the commit the reporter read (`cdcf0f5c08b5`) and main (`a45870d`). `Suggested.lean` does not pin the normality claim.

**The groups.** PadicFamilies §5.2 sets `U_a = U ∩ U(p^a)` with `U_v = GL₂(𝒪_{F,v})` for `v | p`. I read the definition of `U(𝔫)` in the source: Skinner–Wiles §3.1, printed p. 27: `U₀(𝔫)` is `c ≡ 0 mod 𝔫`, `U₁(𝔫)` adds `a ≡ 1`, and `U(𝔫)` adds `d ≡ 1`; the entry `b` is free. So at `v | p`, `U_a` is the group of `(α β; γ δ)` with `γ ≡ 0`, `α ≡ δ ≡ 1 mod p^a` and `β` arbitrary.

**Claim 1 is false (checked by hand).** Take `b > a ≥ 1`, `k = (1 0; p^a 1) ∈ U_a` and `u = (1 1; 0 1) ∈ U_b` at a place above `p`. Then `k u k^{−1} = (1 − p^a, 1; −p^{2a}, 1 + p^a)`, whose diagonal entries are not `≡ 1 mod p^b`. So `U_b` is not normal in `U_a` for any `b > a ≥ 1`. (What is normal is `U_a` in `U⁰_a`, with quotient `G(U_a)`.)

**The source does not make the claim.** Skinner–Wiles §3.2, printed p. 35, says only that for `V = U_b`, `U = U_a` the trace "is independent of the chosen coset representatives" and is compatible "with the actions of `t` and `t⁺`"; it gives no reason. Normality is the roadmap's own justification.

**Independence of representatives does not need normality.** The representatives `x_i` lie in `U` by the definition `Ū = ⊔ V̄x_i`. Replacing `x_i` by `v x_i` with `v ∈ V` changes `f(x x_i^{−1})` to `f(x x_i^{−1} v^{−1})`, equal because `f` is right `V`-invariant. Replacing `x` by `xu`, `u ∈ U`, permutes the cosets `V x_i u^{−1}`. So the definition and its well-definedness stand for every `V ⊆ U`; only the stated reason is wrong.

**Claim 2 has no meaning.** Without normality, right translation by `u ∈ U_a` does not preserve right `U_b`-invariant functions, so "right translation by `U_a/U_b`" is not an action on `H⁰(X(U_b), R)`, and `U_a/U_b` is not a group.

**Claim 3 fails for `T₀(p)` and for `e` (checked by hand).** Work in the convention of §1.2 of this roadmap: `[UgU]f(x) = Σ_i f(x g_i)` over `UgU = ⊔ g_i U`. Put `h = diag(p, 1)` and `h′ = diag(1, p)` at the places above `p`; `h^{−1}` is `h′` times a central element.

- `U_c h U_c = ⊔_j (p j; 0 1) U_c` for every `c ≥ 1`, with the same representatives at every level (`h U_c h^{−1} ∩ U_c` is the condition `β ≡ 0 mod p`). So `[U_c h U_c]` commutes with pullback.
- `U_c h′ U_c = ⊔_j (1 0; p^c j 1) h′ U_c`, representatives depending on `c`. For `f` of level `U_a` and `b > a`, `h′^{−1} (1 0; p^b j 1) h′ = (1 0; p^{b−1} j 1) ∈ U_a`, so `[U_b h′ U_b](f|_{U_b})(x) = p·f(x h′)`, whereas `([U_a h′ U_a] f)(x) = Σ_j f(x (1 0; p^a j 1) h′)`. These differ; `[U h′ U]` does not commute with pullback.
- Iterating, `[U_b h′ U_b]^n = [U_b h′^n U_b]` has representatives `(1 0; p^b j 1) h′^n`, `j mod p^n`, and for `f` of level `U_a` and `n ≥ b − a` the value depends only on `j mod p^{n−(b−a)}`. Hence `[U_b h′ U_b]^n (f|_{U_b}) ∈ p^{b−a} H⁰(X(U_b), 𝒪)` for all such `n`, and the projector `e′_b` attached to `[U_b h′ U_b]` sends pulled-back forms into `p^{b−a} H⁰(X(U_b), 𝒪)`. If `e′_b ∘ pullback = pullback ∘ e′_a`, then, pullback being injective with saturated image, `e′_a H⁰(X(U_a), 𝒪) ⊆ p H⁰(X(U_a), 𝒪)`, which forces `e′_a H⁰(X(U_a), 𝒪) = 0` (an idempotent on a finite free module). So whenever the ordinary part at level `U_a` is nonzero, `e′` does not commute with pullback.
- By the adjunction of §1.4 and §1.5 (`⟨[UgU]f, h⟩ = ⟨f, [Ug^{−1}U]h⟩`, restriction adjoint to trace), at levels where both pairings are perfect (trivial effective stabilisers, the case §1.6 uses for large `a`): the trace commutes with `[UgU]` exactly when pullback commutes with `[Ug^{−1}U]`. Therefore `[U h′ U]` commutes with the trace and not with pullback; `[U h U]` commutes with pullback and not with the trace; and the same holds for the two projectors when the ordinary part is nonzero.

So no normalisation of `T₀(p)` makes both the pullback statement (PadicFamilies §5.2, §5.3: transition maps along pullback) and the trace statement of §1.5 true. What is true in the pullback-compatible normalisation is: `tr(U_b, U_a) ∘ t_b⁺ = t_a⁺ ∘ tr(U_b, U_a)`, hence `tr ∘ e_b⁺ = e_a⁺ ∘ tr`; the trace intertwines the adjoint actions, not the actions themselves.

**Note on the displayed matrix.** With the action formula of §1.2 as written (`f(x g_i)`, `UgU = ⊔ g_i U`), the displayed `g = (1 0; 0 ϖ_p)` is the operator that commutes with trace and not with pullback. The level-lowering identity of PadicFamilies §5.4 (`T₀(p)` maps level `U⁰_a` forms to level `U⁰_{a−1}`) holds under this action formula for `diag(p, 1)`: I checked `U⁰_{a−1} ⊆ U⁰_a · (h U⁰_a h^{−1})` for `h = diag(p, 1)` and its failure for `diag(1, p)`. So the matrix and the action formula are mismatched in §1.2 and PadicFamilies §5.2.

**Pinned library.** `TauCeti.levelTrace` exists at the pin in `TauCeti/GroupTheory/DoubleCoset/WeightedPairing.lean` (trace from `V \ α` to `U \ α` for arbitrary subgroups, with `stabilizerWeightedPairing_levelTrace` for the adjunction); it assumes no normality, consistent with the above. I did not read the linked pull request's `Transition.lean`; the verdict does not depend on it.

**From the reporter.** The statement that neither normalisation works and the adjunction argument are the reporter's; I re-derived each step above and take nothing on their word.

## Correction

Layer 1, `TauCetiRoadmap/OrdinaryAutomorphicFormsAndModularityLifting/README.md`, §1.5:

- Statement paragraph. Keep the definition of `tr(V, U)` and the adjunction `⟨f, tr(V, U)h⟩_U = ⟨f|_V, h⟩_V`. Say that `tr(V, U)` is independent of the representatives for every open compact `V ⊆ U`. Replace "commutes with `t` and `t⁺` for `t ∈ T₂(U_b, 𝒪)` …, hence with `e`" by: for each Hecke generator `t` whose level-`U_b` and level-`U_a` operators are intertwined by pullback, `tr(U_b, U_a) ∘ t_b⁺ = t_a⁺ ∘ tr(U_b, U_a)`; consequently `tr ∘ e_b⁺ = e_a⁺ ∘ tr`, and the trace maps `eH⁰(X(U_b), R)⁺ = e⁺H⁰(X(U_b), R)` to `eH⁰(X(U_a), R)⁺`. Add as a non-example that for `b > a` the trace does not commute with `T₀(p)` or with `e` when the ordinary part is nonzero.
- Anchor line and "Independence" line. Replace the normality reason by: the representatives lie in `U_a` by definition, and the sum is unchanged under `x_i ↦ v x_i` because `f` is right `U_b`-invariant; `U_b` is not normal in `U_a` for `b > a`.
- "Hecke compatibility" line. Replace by the adjunction argument: pullback commutes with `t`, restriction and trace are adjoint, and `t⁺` is the transpose of `t`, so the trace commutes with `t⁺`; where the pairing is not perfect, prove the identity directly from the double-coset decompositions (same representatives `(p j; 0 1)` at both levels for `T₀(p)`, and the analogous ones for `T₀(p_i)`, `T(ℓ)`, `S(ℓ)`, `G(U_b)`).

Layer 1, same file, §1.2: make the matrix and the action formula agree, so that `T₀(p)` is the operator commuting with pullback: with `T₀(p)f(x) = Σ_i f(x g_i)` over `U_a g U_a = ⊔ g_i U_a`, take `g = (ϖ_p 0; 0 1)` (representatives `(ϖ_p j; 0 1)`), or keep `(1 0; 0 ϖ_p)` and change the action formula to the inverse convention. The norm-form argument of §1.2 is unaffected.

Supplier items that carry the same claim and need the matching restatement (a person decides whether in the same pull request):

- PadicFamilies §5.2: the statement that `e` commutes "with pullback and trace between levels" and the listed item "`e` commutes with the trace `H⁰(X(U_b), R) → H⁰(X(U_a), R)`" become: `e` commutes with pullback, `e⁺` commutes with the trace; and the displayed `T₀(p) = [U_a (1 0; 0 p_p) U_a]` needs the same matrix/convention fix as §1.2.
- PadicFamilies §5.5: `M_∞(U) = lim eH⁰(X(U_a), 𝒪)⁺` along traces and `H_∞(U)` along pullbacks are consistent with the corrected statement. `M⁺_∞(U) = lim eH⁰(X(U_a), 𝒪)` along traces and `H⁺_∞(U) = lim eH⁰(X(U_a), K/𝒪)⁺` along pullbacks use the two compatibilities that fail; their transition maps need to be respecified. I have not determined the right replacement, and Skinner–Wiles p. 35 gives no detail; this part needs the corrector's judgement.
- ClassicalSerreModularity `I.1/ordinary-control-and-weight-change` ("the adjoint-action version has the same assertions") depends on the `M⁺_∞` item above.
