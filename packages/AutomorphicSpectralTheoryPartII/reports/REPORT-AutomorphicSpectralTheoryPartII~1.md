Triage (claude) of REPORT-AutomorphicSpectralTheoryPartII~1 at ad6fdf3
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is still present on main, in §0.10 of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/README.md` (Layer 0). It asserts, for each `S∈S_pol`, one additive widening `M_S` valid for every `M>0`: `p_{1,M,r}(Sμ)≤C_{S,M,r}p_{1,M+M_S,r+r_S}(μ)`, and the same for `max_{ϑ∈θ}p_{ϑ,·,·}`. The seminorms are those of §0.5, whose definition uses `‖Re α‖≤M` and `(1+‖α+ϖ‖)^r` without naming a norm. The only norm convention is in "Conventions": finite-dimensional parameter spaces carry "their usual real or complex topology, with equivalent Euclidean norms". I searched the README for a Weyl-invariant norm on h*: there is none (the only "invariant inner product" is the K∞-invariant one on 𝔤∞ in §3.2). `Suggested.lean` does not pin §0.10. So the roadmap asserts the additive estimate for an arbitrary norm in the equivalence class.

**The additive form is not invariant under norm equivalence, and fails for a non-invariant norm.** Checked by hand, inside the roadmap's own conventions (a Euclidean norm, a root datum):

- Take the GL₂ root datum, h*=ℝ², W={1,s} with s(z₁,z₂)=(z₂,z₁), ℓ_s=z₁−z₂, and the Euclidean norm ‖(x,y)‖²=x²+4y², which s does not preserve. Let S=(1−s)/ℓ_s, which §0.9 lists in S_pol.
- For N≥1 let μ_N(z)=exp(Nz₂), entire. On the strip ‖Re z‖≤M′ one has Re z₂≤M′/2, so with r=0, `p_{1,M′,0}(μ_N)=exp(NM′/2)`, finite.
- Sμ_N(z)=(exp(Nz₂)−exp(Nz₁))/(z₁−z₂). The real point z=(M,0) has ‖Re z‖=M, and there |Sμ_N(z)|=(exp(NM)−1)/M. Hence `p_{1,M,0}(Sμ_N)≥(exp(NM)−1)/M`.
- Suppose M_S, r_S and constants as in the anchor exist. Since r_S≥0 only enlarges the right side by a polynomial factor, test r=−r_S, so the right side is `C·p_{1,M+M_S,0}(μ_N)=C·exp(N(M+M_S)/2)`, while the left side is at least `(1+‖z‖)^{−r_S}(exp(NM)−1)/M` at z=(M,0), i.e. a positive constant times exp(NM). For M=M_S+1 this requires `c·exp(N(M_S+1))≤C·exp(N(M_S+1/2))` for all N, false as N→∞.

So no `C_{S,M,r}` exists for M>M_S: the statement is false for this Euclidean norm. The same mechanism applies to Tau Ceti's pinned `TauCeti.eVerticalStripSeminorm` (`TauCeti/Analysis/Complex/VerticalStrip/Seminorm.lean`), which I read: it is defined with sup norms on coordinates, `⨆ z, ‖Re z‖≤M, ‖μ z‖(1+‖z‖)^r`. In a basis where a reflection is not a sup-norm isometry (A₂ in fundamental-weight coordinates: s₁ sends (1,1) to (−1,2)) the additive form fails likewise.

**The source has the hypothesis.** I read the source at the roadmap's locator (bplzz, §2.4, p.13, opening of the subsection; my extraction of pp.13–16, line 22): the authors fix a W-invariant Euclidean norm on h*_ℂ before defining `p_{ϑ,M,r}`, and Lemma 2.20 (p.14) and Lemma 2.21 (p.15, with `M_s:=‖α_s‖`, resp. `‖α_s‖+‖α′_s‖`) are stated for that norm. Definitions 2.3 and 2.8 use "some, hence every, Euclidean norm", which is where the roadmap's convention comes from; it is right for membership in MΘ and NΘ but not for the quantitative Lemma 2.20. The roadmap dropped the W-invariance.

**What survives for a general norm.** If ‖·‖₀ is W-invariant and a‖·‖₀≤‖·‖≤b‖·‖₀, then the ‖·‖-strip of width M lies in the ‖·‖₀-strip of width M/a, the ‖·‖₀-strip of width M/a+M_S⁰ lies in the ‖·‖-strip of width (b/a)M+bM_S⁰, and the weights (1+‖z‖)^r are comparable up to constants. So for every norm the estimate holds with an affine widening `c·M+M_S`, c=b/a≥1 depending only on the norm; this is the form the reporter says the linked pull request proves (I did not read that pull request's declarations; the verdict does not rest on them). The pinned `Differentiable.exists_eq_sum_mul_sub_mul_eVerticalStripSeminorm_le` (`TauCeti/Analysis/Complex/VerticalStrip/Division.lean`) confirms that the division estimate for the trivial involution (the last sentence of §0.10, for ϑ=1) is additive in the sup norm, widening by 2/‖ℓ‖; that sentence is not affected for ϑ=1.

From the reporter I take only the pointer to the mechanism (exponentials tested against a non-isometric reflection); the counterexample above, the reading of the roadmap, of the pinned seminorm and of the source are my own.

## Correction

Layer 0, `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/README.md`:

- **§0.10 (restated, not deleted).** State the two estimates with the norm hypothesis the source uses, and give the norm-independent form:
  - Fix a W-invariant Euclidean norm on h* (extended to h*_ℂ) in the seminorms of §0.5. Then for every S∈S_pol there are M_S>0 and r_S≥0 such that for every M>0 and r∈ℝ there is `C_{S,M,r}>0` with `p_{1,M,r}(Sμ)≤C_{S,M,r}p_{1,M+M_S,r+r_S}(μ)` for every entire μ, and likewise `max_{ϑ∈θ}p_{ϑ,M,r}(Sμ)≤C_{S,M,r}max_{ϑ∈θ}p_{ϑ,M+M_S,r+r_S}(μ)` for a real-form coset θ (BPLZZ §2.4, p.13 for the norm; Lemmas 2.20–2.21, pp.14–16).
  - For an arbitrary norm on h* (in particular the coordinate sup norm of `TauCeti.eVerticalStripSeminorm`), the same holds with the width `M+M_S` replaced by `c·M+M_S`, where c≥1 depends only on the norm (c=1 when every Weyl reflection is an isometry of the norm); the additive form is false in general, as the swap on ℝ² with ‖(x,y)‖²=x²+4y² and μ=exp(Nz₂) shows.
  - The sentence on μ/ℓ_s: keep it, with the widened strip read in the same sense (additive for ϑ=1 in any norm; for the coset version under the W-invariant norm, affine otherwise).
  - Add a check recording the counterexample above.
- **§0.5 (clarification).** Where `p_{ϑ,M,r}` is defined, say that the norm is any norm on h* for the definitions of MΘ and NΘ (the finiteness predicates do not depend on it), and that quantitative statements with an additive strip widening (§0.10) are for a W-invariant Euclidean norm. The "Conventions" sentence on "equivalent Euclidean norms" may stay, with a pointer that §0.10 fixes a W-invariant one.

No other item needs a change: the consumers of §0.10 that I checked (§0.5 pullback, which already multiplies the width by an operator norm; §1.6, which asks only for some `M_D`) use only finiteness or an existential width, which the affine form also supplies. `Suggested.lean` is unaffected.
