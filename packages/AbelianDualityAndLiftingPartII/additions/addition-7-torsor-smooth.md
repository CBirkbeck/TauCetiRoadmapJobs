### 1.35 Torsors under smooth group schemes are smooth

Prove *Torsor.smooth_of_smooth*: for a group space `G` over `S` whose structure morphism is smooth,
in particular a smooth group scheme over `S`, and a `G`-torsor `P` in the sense of `IsTorsor` (§1.15),
the projection `P → S` is smooth, as a morphism of algebraic spaces (étale locally on `P` a smooth
morphism of schemes). The route: choose an fppf covering `{S_i → S}` over which `P` has sections
(§1.15), so that `P ×_S S_i ≅ G ×_S S_i` is smooth over `S_i`; for an étale atlas `V → P` by a scheme,
`V ×_S S_i → S_i` is then smooth for every `i`, so `V → S` is smooth because smoothness of morphisms
of schemes is fpqc local on the base (Stacks, Lemma 35.23.29 (02VL)), and `P → S` is smooth.
*Needs:* §1.15.

**Checks.**
- Smoothness of `G` is needed: in characteristic `p` the trivial `μ_p`-torsor `μ_p = Spec k[s]/(sᵖ − 1)`
  over `Spec k` is not smooth, since `sᵖ − 1 = (s − 1)ᵖ`.
- The trivial torsor `G` itself is smooth over `S` exactly when `G` is.
