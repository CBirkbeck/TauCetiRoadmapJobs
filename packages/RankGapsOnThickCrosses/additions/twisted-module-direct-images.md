### 2.30 Direct images of twisted modules

For noetherian X, a μ_n-banded fppf gerbe 𝒢 on X, n>0, a finite locally free f : X′→X, 𝒢′ = 𝒢 ×_X X′ and the projection f_𝒢 : 𝒢′→𝒢, own `TwistedModule.pushforward`: f_{𝒢*} sends twisted modules of weight i on 𝒢′ (§2.6a) to twisted modules of weight i on 𝒢, the weight not being multiplied by the degree; if f has constant degree d and the source is locally free of constant rank r, the image is locally free of constant rank d·r; the projection formula f_{𝒢*}(F′ ⊗ f_𝒢^*E) ≅ f_{𝒢*}F′ ⊗ E holds for locally free twisted modules E on 𝒢; and f_{𝒢*} commutes with base change along every X̃→X. Route: f_𝒢 is a base change of f, so the inertia of 𝒢′ is pulled back from that of 𝒢 and the band acts compatibly with the direct image; local freeness, rank and the projection formula are checked on a flat presentation of 𝒢 by SchemeAndStackFoundations §0.32 and descend. Sources: Lieblich Lemma 3.1.3.5 and Proposition 4.1.1.1, proofs. *Needs:* §2.6a; AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2 (gerbes and bandings); SchemeAndStackFoundations Layer 0 (its section on direct images along finite locally free morphisms: ranks and the projection formula).

**Checks.**

- On the trivial gerbe Bμ_n × X a weight-i module is an O-module on which μ_n acts through ζ↦ζ^i; its direct image along X′→X carries the same action, so the weight is not multiplied by the degree: for n=3, i=2 and a two-point étale cover, rank 1 pushes to rank 2 and inertia still acts by ζ², not ζ^{2·2}=ζ.
- The empty cover pushes every module to 0, of rank 0 = 0·r.
