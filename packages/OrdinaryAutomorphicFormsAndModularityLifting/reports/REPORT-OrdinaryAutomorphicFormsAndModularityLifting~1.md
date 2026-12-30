Triage (claude) of REPORT-OrdinaryAutomorphicFormsAndModularityLifting~1 at a1eb846
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is still on main, in §1.5 of `TauCetiRoadmap/OrdinaryAutomorphicFormsAndModularityLifting/README.md` (Layer 1, "Trace maps between levels"). For `U_b ⊆ U_a`, `b ≥ a`, it says that `tr(U_b, U_a)` commutes with `t` and with `t⁺` for every `t ∈ T₂(U_b, 𝒪)`, hence with `e`. The two supporting sentences say that `U_b` is normal in `U_a`, and that `T₀(p)`, `T₀(𝔭_i)`, `T(ℓ)`, `S(ℓ)` and `G(U_b)` commute with right translation by `U_a/U_b`. The objects are those of §1.2–§1.4 and of PadicFamilies §5.2–§5.3: `U_a = U ∩ U(p^a)` with `U` maximal at `p`; `T₀(p) = [U_a (1 0; 0 p_p) U_a]`, with §1.2 giving the action as `Σ_i f(x g_i)` over `U_a g U_a = ⊔ g_i U_a`; `t⁺` the adjoint for the stabiliser-weighted pairing, so `[UgU]⁺ = [Ug⁻¹U]` (§1.4); trace and restriction adjoint (§1.5).

**The level groups (checked in the source).** SW99 §3.1, p. 28 (SW99 lines 806–808) defines `U₀(𝔫)` by `c ≡ 0`, `U₁(𝔫)` by also `a ≡ 1`, and `U(𝔫)` by also `d ≡ 1` mod `𝔫`; the upper right entry is free. So at `v | p` the group `U_a` is the upper triangular unipotent group modulo `p^a`, not the principal congruence subgroup.

**The claim is false in either normalisation of `T₀(p)` (my own computation).** Work at one `v | p`; `q` is the residue cardinality, `j` runs over residues, and conjugation by `diag(1,p)` is `diag(1,p)⁻¹ (a b; c d) diag(1,p) = (a, pb; c/p, d)`. In the convention of §1.2 (`[UhU]f(x) = Σ f(x h_i)`, `UhU = ⊔ h_i U`):

- `A = [U_a diag(p,1) U_a]` has left coset representatives `(p j; 0 1)` at every level `a ≥ 1`, because `U_a ∩ diag(p,1) U_a diag(p,1)⁻¹` is cut out by `b ≡ 0 mod p`. The representatives do not depend on the level, so `A` commutes with restriction `H⁰(X(U_a)) → H⁰(X(U_b))`.
- `B = [U_a diag(1,p) U_a]`, which is the adjoint of `A` up to a central translation, has representatives `(1 0; p^a j 1)·diag(1,p)`, which depend on the level. For `b > a` and `f` of level `U_a`, `diag(1,p)⁻¹ (1 0; p^b j 1) diag(1,p) = (1 0; p^{b−1} j 1) ∈ U_a`, so `B_b(f|_{U_b})(x) = q·f(x·diag(1,p))`.
- Hence restriction does not commute with the ordinary projector `e_B` of `B` over `𝒪` whenever `e_B ≠ 0` at level `U_a`. Take `f ∈ e_B H⁰(X(U_a), 𝒪)` not divisible by `ϖ`. If `f|_{U_b}` lay in `e_B H⁰(X(U_b), 𝒪)`, then `B_b(f|_{U_b})` would lie in `q·H⁰ ∩ e_B H⁰ = q·e_B H⁰`. Since `B_b` is invertible on `e_B H⁰(X(U_b), 𝒪)`, `f|_{U_b}` would be divisible by `q`, and so would `f` (restriction is composition with a surjection of finite sets). That is a contradiction. So restriction does not commute with `B` either.
- When both pairings are defined, trace and restriction are adjoint (§1.5). So `tr` commutes with `[UhU]` at the two levels exactly when restriction commutes with `[Uh⁻¹U]`. By the two points above, `tr` commutes with `B` and `e_B`, and does not commute with `A` or `e_A` when the ordinary part is nonzero.
- A coset count agrees: `tr∘A_b` is `q` times the sum over `U_a diag(p,1) U_b / U_b`, which has `[U_a:U_b]` cosets, while `A_a∘tr` is the sum over `U_a diag(p,1) U_a / U_b`, which has `q·[U_a:U_b]` cosets.

The anchor asks `tr` to commute with both `t` and `t⁺` for `t = T₀(p)`, that is with both `A` and `B` up to the centre. That fails whichever of the two is called `T₀(p)`, for every `b > a ≥ 1` with nonzero ordinary part.

**Which normalisation is the right one (source).** SW99 §3.2, pp. 30–31 (SW99 lines 922–924) states that the inclusion of level `U_a` forms into level `U_b` forms is compatible with `T₀(p)` and the `T₀(𝔭_i)`, and PadicFamilies §5.3 builds the transition maps `T₂(U_b, 𝒪) → T₂(U_a, 𝒪)` from pullback. So `T₀(p)` must be the pullback-compatible operator `A` up to the centre. This matches SW99 (3.1) if it is read with inverse representatives, as the trace formula on p. 35 and (3.17) are; the extraction of (3.1) at SW99 line 877 has lost its superscripts, so I infer this reading from pp. 30–31 and did not read it off the page. With `T₀(p) = A`:

- `tr` commutes with `t⁺` and with `e⁺`. This is the adjoint of the pullback compatibility and it is true.
- `tr` does not commute with `T₀(p)`, the `T₀(𝔭_i)` or `e`.
- The formula of §1.2 read literally (`Σ f(x g_i)`, `U_a g U_a = ⊔ g_i U_a`, `g = diag(1, ϖ_p)`) is `B`, which does not commute with pullback. It contradicts PadicFamilies §5.2 ("`e` commutes with pullback") and §5.3.

SW99 p. 35 (SW99 lines 1068–1070) has, as far as the garbled extraction shows, the same sentence as the roadmap ("compatible with the actions of `t` and `t⁺`"). What SW99 then uses (SW99 lines 1075–1089) is the identification of `M_∞(U)` with the dual of `H_∞(U)` through the pairing of `eH⁰` with `eH⁰⁺`. That needs only the `t⁺` half.

**The two supporting sentences are false.**

- `U_b` is not normal in `U_a` for `b > a ≥ 1`. With `u = (1 0; p^a 1) ∈ U_a` and `v = (1 1; 0 1) ∈ U_b`, `u v u⁻¹ = (1−p^a, 1; −p^{2a}, 1+p^a)`, whose upper left entry is not `1` mod `p^b`. Normality is not needed: for `U_a = ⊔ U_b x_i`, replacing `x_i` by `v x_i` changes `f(x x_i⁻¹)` to `f(x x_i⁻¹ v⁻¹)`, which is the same value because `f` is right `U_b`-invariant, and right translation of `x` by `U_a` permutes the cosets.
- `T₀(p)` does not commute with translation by `U_a/U_b`; this is the failure above. The operators that do commute with `tr` directly are `T(ℓ)`, `S(ℓ)` and `G(U_b)`, and I checked both. For `ℓ ∤ p` with `U_ℓ` maximal, the coset representatives of `U_b` in `U_a` can be taken at `p` and commute with the double coset at `ℓ`. An element of `U⁰_b` normalises both `U_a` and `U_b`, so conjugation by it permutes `U_b\U_a`.

**The named declarations.** They are newer than the pinned Tau Ceti (`9843f4f`), so I read `TauCeti/GroupTheory/DoubleCoset/WeightedPairing/Transition.lean` at the merged commit `b4828eb` as data. Its module docstring describes `levelTrace_adjointAlgEquiv_heckeTransition` as `tr (t⁺ h) = (t_U)⁺ (tr h)` with no condition on the inverses, `levelTrace_adjointAlgEquiv_factorialIdempotent` as the same for `e⁺`, and `levelTrace_heckeTransition` as `tr (t h) = t_U (tr h)` under the extra condition `V ∩ gᵢ⁻¹Ugᵢ ≤ gᵢ⁻¹Vgᵢ`. That agrees with the computation above: the witness `(1 0; p^b 1)` it gives for the failure of the extra condition is the one behind `B_b(f|_{U_b}) = q·f(x·diag(1,p))`. I read the docstring and the declaration list, not the proofs; the verdict rests on the computation and the source, not on these names.

From the reporter I take only the pointer to the commit. The mathematics above is my own check.

## Correction

Layer 1, `TauCetiRoadmap/OrdinaryAutomorphicFormsAndModularityLifting/README.md`:

- **§1.5, statement.** Replace the sentence containing the anchor. For `b ≥ a ≥ 1` and `Ū_a = ⊔_i Ū_b x_i`, `tr(U_b, U_a)f(x) = Σ_i f(x x_i⁻¹)` is independent of the representatives. For `t ∈ T(U_b, 𝒪)` with image `t_a` under the transition map of PadicFamilies §5.3, and whenever both pairings are defined, `tr ∘ t⁺ = (t_a)⁺ ∘ tr`. Hence `tr ∘ e⁺ = e⁺ ∘ tr`, and `tr` maps `eH⁰(X(U_b), R)⁺ = e⁺H⁰(X(U_b), R)` to `eH⁰(X(U_a), R)⁺` as a map of `T₂(U_b, 𝒪)`-modules for the `⁺`-action. The trace also commutes with `t` itself for `t` among `T(ℓ)`, `S(ℓ)` and `G(U_b)`. For `b > a` it does not commute with `T₀(p)`, the `T₀(𝔭_i)` or `e` when the ordinary part is nonzero: `tr ∘ T₀(p)` is `N(p)` times the operator of `U_a diag(p,1) U_b`. The adjunction `⟨f, tr(V,U)h⟩_U = ⟨f|_V, h⟩_V` stays as it is.
- **§1.5, hypothesis paragraph.** Drop "`U_b` is normal in `U_a`"; it is false for `b > a ≥ 1`. The representatives are any right coset representatives of `Ū_b` in `Ū_a`.
- **§1.5, "Independence".** Restate: `f` is right `U_b`-invariant, so `f(x x_i⁻¹)` depends only on the coset `U_b x_i`; right translation of `x` by `U_a` permutes these cosets.
- **§1.5, "Hecke compatibility".** Restate: compatibility with `t⁺` is the adjoint, under the two weighted pairings, of the compatibility of pullback with `t` (PadicFamilies §5.2–§5.3). Compatibility with `T(ℓ)`, `S(ℓ)` and `G(U_b)` themselves holds because the coset representatives of `U_b` in `U_a` lie at `p` and are permuted by conjugation by `U⁰_b`.
- **§1.5, check "The traces are the transition maps of `M_∞`".** Add that `M_∞(U)` is the limit of the `eH⁰(X(U_a), 𝒪)⁺ = e⁺H⁰(X(U_a), 𝒪)`, with `T_∞` acting through `t⁺`. This is what the duality with `H_∞` uses.
- **§1.2, the formula for `T₀(p)`.** State the normalisation that commutes with pullback: `T₀(p)f(x) = Σ_i f(x g_i⁻¹)` over `U_a g U_a = ⊔ U_a g_i` with `g = (1 0; 0 ϖ_p)`; equivalently, up to a central translation, `f ↦ Σ_j f(x (ϖ_p j; 0 1))`. The present wording (`Σ f(x g_i)` over `⊔ g_i U_a`) gives the adjoint operator, which does not commute with pullback. The conclusion of §1.2 is unaffected, since the index `N` is a positive power of `p` in both normalisations.

For the person correcting: the same two points sit in `TauCetiRoadmap/PadicFamilies/README.md`, Layer 5, §5.2. The displayed `T₀(p) = [U_a (1 0; 0 p_p) U_a]` needs the action convention above to be the pullback-compatible operator. The statement and bullet "`e` commutes with the trace `H⁰(X(U_b), R) → H⁰(X(U_a), R)`" should read "`e⁺` commutes with the trace" (equivalently, the trace maps `eH⁰⁺` to `eH⁰⁺`). §1.5 here cites that section, so the two should be corrected together.
