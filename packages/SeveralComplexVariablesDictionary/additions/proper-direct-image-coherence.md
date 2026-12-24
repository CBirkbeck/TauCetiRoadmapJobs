### C1.10 Grauert's direct image theorem

Let `f : X → Y` be a proper holomorphic map of complex analytic spaces of §C-1.1 whose underlying
spaces are Hausdorff (nilpotents allowed), and let `F` be a coherent analytic module on `X` (§C0.1).
Prove that for every `q ≥ 0` the higher direct image `R^q f_* F`, the sheaf associated with
`W ↦ H^q(f⁻¹(W), F)` (SchemeAndStackFoundations §2.1 `Sheaf.higherDirectImage`, for the morphism of
ringed spaces underlying `f`), is a coherent analytic module on `Y` (Grauert 1960; Shen–Yu, *Grauert's
direct image theorem via superconnections and desingularizations*, arXiv:2511.12211v1, Theorem 0.1;
Grauert–Remmert, *Coherent analytic sheaves*, Grundlehren 265, Springer (1984), Chapter 10). For `Y` a
point, `R^q f_* F` is `H^q(X, F)` and the theorem is `cartanSerreFiniteness` of §C1.6.

*Route.* Coherence is local on `Y`. For `Y` a point the theorem is `cartanSerreFiniteness`, whose
proof runs: two finite covers `U'_α ⋐ U_α` of the compact space `X` by strongly 1-complete charts both
compute `H^q(X, F)` (`cartanTheoremB`, §C1.5), the restriction between their Čech complexes of Fréchet
spaces is compact (`montelTheorem`) and onto on cohomology, and `schwartzFiniteness` gives finite
dimension. That argument does not pass to an open `W ⊆ Y` that is not a point: `f⁻¹(W)` need not
be compact, a cover of `f⁻¹(W)` shrinks only to a cover of `f⁻¹(W')` for some `W' ⋐ W`, so the
restriction of Čech complexes computes `H^q(f⁻¹(W), F) → H^q(f⁻¹(W'), F)`, which is in general not an
isomorphism, and the finite codimension of a `ℂ`-linear image says nothing about finite generation
over `O_Y`. The passage from a point to a base is a relative finiteness theorem for complexes of
Fréchet modules over the algebra `O(W)` of a polydisc `W` in a local embedding of `Y` into some `ℂᴺ`,
from which the finite generation, and then the coherence, of `R^q f_* F` over a smaller polydisc
`W' ⋐ W` follow; it is part of this target and is not `schwartzFiniteness`. Most of the known proofs
work in this functional-analytic setting, with nuclear spaces and the homological algebra of Fréchet
complexes (Shen–Yu, the first paragraph after Theorem 0.1, which lists them; one is given in
Grauert–Remmert, Chapter 10). Shen–Yu give a route that avoids it, by antiholomorphic superconnections in the smooth
case and Hironaka's desingularization in general (Shen–Yu, the second paragraph after Theorem 0.1).

*Needs:* §C-1.1 (`ComplexAnalyticSpace` and holomorphic maps); §C0.1 (`CoherentAnalyticModule`,
`coherentOperations`); §C1.5 (`cartanTheoremA`, `cartanTheoremB`); §C1.6 (`montelTheorem`,
`frechetOpenMapping`, `schwartzFiniteness`, `cartanSerreFiniteness`); SchemeAndStackFoundations §2.1
`Sheaf.higherDirectImage`.

**Checks.**

- For the map from `P¹` to a point and `F = O(−2)`, `R¹f_*F = H¹(P¹, O(−2))` is one-dimensional, a
  coherent module on the point, and `R⁰f_*F = 0`.
- For `z ↦ w = z²` on `ℂ`, a finite map, `f_*O_ℂ` is free of rank two over `O_ℂ` with basis `1, z`, since
  every convergent series in `z` splits as `g(z²) + z h(z²)`, and `R^q f_*O_ℂ = 0` for `q ≥ 1`.
- Properness cannot be dropped: for the inclusion `j : ℂ^× → ℂ`, the stalk of `j_*O_{ℂ^×}` at `0` is
  the module of germs of functions holomorphic on punctured discs about `0`. It is nonzero and `z` acts
  on it invertibly, so by Nakayama's lemma it is not finitely generated over `ℂ{z}`, and `j_*O_{ℂ^×}`
  is not coherent.
- Hausdorffness cannot be dropped: the compact non-Hausdorff space obtained by gluing two copies of `P¹`
  along `P¹ ∖ {0}`, mapped to a point, has `H¹(O) ≅ O(ℂ)/ℂ`, which is infinite-dimensional (the
  Examples of Layer C1).
