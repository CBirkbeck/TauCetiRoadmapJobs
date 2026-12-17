# Review of DiscreteSeriesCoefficientsAndAutomorphicMetrics (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/DiscreteSeriesCoefficientsAndAutomorphicMetrics/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `2eed295`. Accepted: no finding. I recomputed the new hypothesis of 10.1–10.2 (representations of the stabilising parabolic, trivial on its unipotent radical and unitary on `K_∞¹`) and the Conventions paragraph that defines `K_∞¹`, on `GL₂`, on the modular curves `X(N)` and their products, on Hilbert modular data and on unitary similitude groups, read Mumford (1977) at the four locators of Layer 10, and opened every supplier section that 10.1 and 10.2 cite. The change is a real correction: the old hypothesis "unitary on `K_∞`" excluded `ω`, which the Checks of 10.1 and 10.2 use. There are three small corrections (two in the changed text, one in untouched text) and one format note; none blocks, and nothing is left for the human reviewers.

## C01 — The routes of 10.1 and 10.2 cite Mumford's Main Theorem 3.1 and Proportionality Theorem 3.2 for the wider hypothesis, but Mumford states both for a semisimple adjoint group and representations of its maximal compact subgroup

A reader of the routes takes 10.1–10.2 to be Mumford's theorems as he states them, while the cases this change admits are outside his statement. Mumford sets `D = K\G` with `G` semisimple adjoint and `K` maximal compact (mumford-1977 line 579, p. 254); the bundle comes from a representation of `K`, extended to the parabolic by killing the unipotent radical, and the invariant metric exists because `K` is compact (lines 672–679, p. 256); Main Theorem 3.1 (line 681, p. 256) and Proportionality Theorem 3.2 (lines 902–912, p. 262) are for these bundles. For `X(N)` the adjoint group is `PSL₂(ℝ)`, whose maximal compact subgroup `SO(2)/{±1}` has only the characters `e^{2ikθ}`; the character of `ω` is `e^{iθ}` on `K_∞¹ = SO(2)`, where `−1` acts by `−1`. The same holds for the Lie eigen-bundles the new sentence of the Downstream consumers names (the centre of `U(p) × U(q)` acts on the standard representations by nontrivial scalars).

The route of 10.1 could read "(Mumford 1977, Main Theorem 3.1, p. 256, for a semisimple adjoint group and representations of its maximal compact subgroup; the computation below runs his argument for `G(ℝ)¹`, `K_∞¹` and `Γ ⊂ G(ℝ)¹`)", and the sentence of 10.2's route "For one bundle and an adjoint group this is Mumford 1977, Proportionality Theorem 3.2, …". The description's "(Mumford's setting)" has the same scope, and could read "(Mumford's setting, with `G(ℝ)¹` in place of the adjoint group)".

## C02 — 10.1 now cites AutomorphicBundles §0.5 for the parabolic subgroup and its representations, but its *Needs:* line does not list §0.5

The changed statement of 10.1 (line 341) takes `J` to be a representation of "the parabolic subgroup stabilising a point of `X̌` (AutomorphicBundles §0.5)", while the *Needs:* line of 10.1 (line 345) lists AutomorphicBundles §§5.1–5.3 and 6.1 only. The *Needs:* line of 10.2 and the Dependencies of Layer 10 do list §0.5. Adding "AutomorphicBundles §0.5" to the *Needs:* line of 10.1 completes it.

## C03 — Untouched text: README, 9.1, route (discrete), line 320 — Müller's Corollary 8.8 is for a group over `ℚ` on the discrete spectrum of `L²(Z(ℝ)⁰G(ℚ)\G(𝔸))`, which is the `[G]¹` space only when `Z(ℝ)⁰ = A_G(ℝ)⁰`

The route cites "Müller 1989 for `K_∞`-finite `f` (Corollary 8.8 …, p. 84)" for a connected reductive group over a number field on `L²_disc([G]¹)`. Müller's §8 takes `G` over `ℚ` (muller-1989 lines 2066–2071) and the quotient by `Z(ℝ)⁰` (lines 2102–2106); Corollary 8.8 is on printed p. 84 (lines 2108–2117). Restriction of scalars handles the field, but `Z(ℝ)⁰ ≠ A_G(ℝ)⁰` for `Res_{F/ℚ}GL_n` when `[F:ℚ] > 1`. The stated result is unaffected, since Müller (1998) covers general `f`. Adding "for a group over `ℚ`, modulo `Z(ℝ)⁰`" after the citation would make it exact. This is for a separate pull request.

## N01 — 10.1 and headline (4) take the parabolic subgroup at "a point of `X̌`" and `K_∞¹` at "a point of `X`"

Restricting `J` to `K_∞¹` makes sense only when the first point is the image of the second under the Borel embedding. "The parabolic subgroup stabilising the image of that point in `X̌`" would say so.

## Previous findings

The previous review read this same head and had no finding, so there is nothing to repair. Of its remarks, the ones on Mumford's scope, on the *Needs:* line of 10.1, on Müller's Corollary 8.8 and on the two base points stand and are C01, C02, C03 and N01 above. Its remark that the description fixed no order against #3027 is not raised again: the description's paragraph on shared folders now says that no order is fixed and that whichever of the two merges second is rebased onto the first (the two heads do conflict in this README, and the changed lines of this folder read the same, line for line, at the head of #3027 that I could read).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions: `K_∞¹` for `GL₂` | stabiliser of `i` in `GL₂(ℝ)` on `ℍ^±` | `g·i = i` forces `a = d`, `b = −c`: `ℝ_{>0}·SO(2)`; `\|det\| = a² + b² = 1` gives `SO(2)` | true | none |
| Conventions: transitivity; arithmetic subgroups | general `G`; `GL₂` | `G(ℝ) = G(ℝ)¹·A_G(ℝ)⁰`, `A_G` central so trivial on `X`; `χ(Γ) ⊂ ℤ^× = {±1}` | true | none |
| Conventions: compactness of `K_∞¹` | `GL₂`; `Res_{F/ℚ}GL₂`, `F` real quadratic | centre ranks ℝ/ℚ `1/1`: `SO(2)` compact; `2/1`: `(t, t⁻¹)` in `K_∞¹`, unbounded, and `O_F^×` infinite so `Z(ℚ)` not discrete | true as stated ("when") | none |
| 10.1: hypothesis admits the bundles of its Checks | `ω` on `X(N)`; `(𝔤/𝔮)^∨` | `ω`: `e^{iθ}` on `SO(2)`, but `t ↦ t` on `ℝ_{>0} ⊂ K_∞` (old form excluded it); `[𝔭⁻, 𝔭⁺] ⊂ 𝔨_ℂ ⊂ 𝔮`: radical trivial on `𝔤/𝔮` | new form admits both | none |
| 10.1: metric well defined on `Sh_K(ℂ)` | component `Γ_i\X⁺`, `Γ_i = G(ℚ)_+ ∩ g_iKg_i⁻¹` | `χ(Γ_i) ⊂ ℚ^× ∩ compact = {±1}`, so `Γ_i ⊂ G(ℝ)¹`; choice of `g_i` rescales by a constant, goodness unchanged | descends | none |
| 10.1: Check, `X(N)` | frame `dz` near a cusp | `‖dz‖² = Im τ = −(1/2π)log\|q\|`; `∂log(−log\|q\|) = dq/(q log\|q\|)`, Poincaré growth; for `ω(−cusps)` frame `q·dz`, norm `→ 0` faster than any `log` power, `(det H)⁻¹` unbounded | true | none |
| 10.1, 10.2 routes against Mumford | mumford-1977 lines 579, 672–681, 902–912, 993 | adjoint `G`, representation of compact `K`; `−1 ∈ SO(2)` acts on `ω` by `−1`, trivial in `PSL₂(ℝ)` | cited theorems narrower than the statements | C01 |
| 10.1 *Needs:* | line 341 against line 345 | statement cites AutomorphicBundles §0.5; *Needs:* has §§5.1–5.3, 6.1 | §0.5 missing | C02 |
| 10.2, first Check | `X(3)`, `X(4)`, `X(5)`, `X(7)` | `(g, cusps) = (0,4), (0,6), (0,12), (3,24)`; `κ = −1, −2, −5, −14`; `κ·deg O(−1) = 1, 2, 5, 14 = g − 1 + cusps/2` from `dim M_k(Γ(N))` | true | none |
| 10.2, second Check | `X(N)²`, datum `GL₂ × GL₂` | `χ(ℙ¹ × ℙ¹) = 4`, `κ_{K×K} = χ(Y)²/4 = κ²`; right `κ²·(−1)(−1)`, left `(deg ω)² = κ²` | true | none |
| 10.2: sign of `κ_K` against Mumford 3.2 | curve | Mumford: `(−1)^{dim X}·vol`, `= −vol < 0`; README: `χ(Y(N))/2 < 0` | agree | none |
| 10.2: curvature comparison with a centre | `G` with central torus | `[𝔭⁺, 𝔭⁻] ⊂ 𝔨 ∩ 𝔤^der`: curvature at the base point sees only the derived part, where `K_∞¹` is compact | route unaffected by the centre | none |
| Headline (4) and the `Suggested.lean` docstring | README lines 5, 21, 341, 354; docstring lines 47–57 | same `K_∞¹`, same parabolic, radical and unitarity conditions in all five places | consistent | none |
| Downstream consumers, new sentence (line 380) | Lie eigen-bundles on unitary Shimura varieties | standard representations of the Levi `GL_p × GL_q`: trivial on the radical; unitary on `U(p) × U(q) = K_∞¹` | true | none |
| 9.1, route (discrete) | muller-1989 §8 | group over `ℚ`, quotient by `Z(ℝ)⁰`; `Res_{F/ℚ}GL_n`: `Z(ℝ)⁰ = ℝ_{>0}^{[F:ℚ]}` vs `A_G(ℝ)⁰ = ℝ_{>0}` | citation narrower; untouched text | C03 |

Downstream use: 10.2 as ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties uses it (§10.2 at its lines 739, 862, 1028, 1112; §10.1 at 257, 679, 700, 706), 5 clauses: unitary Shimura datum and neat level → ShimuraData Layer 2; smooth projective toroidal model → ShimuraCompactifications §§2.3, 2.6, 2.7; eigen-bundles and canonical extensions → AutomorphicBundles §§0.5, 5.3; flag bundles → CharacteristicClasses C2.6; equality of Chern numbers with `κ_K` → 10.2 with 10.1 and SingularHermitianMetricsAndL2Methods §5.4.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.1, 10.2 | AutomorphicBundles §0.5 | yes, on main | yes | representations of `P_Hᶜ`, also with nontrivial unipotent action; `GL₂`: tautological character gives `O(−1)`, as the Check of 10.2 uses |
| 10.1 | AutomorphicBundles §5.1 | yes | yes | coefficients on degeneration charts |
| 10.1 | AutomorphicBundles §5.2 | yes | yes | gluing |
| 10.1, 10.2 | AutomorphicBundles §5.3 | yes | yes | canonical extension, boundary frames |
| 10.1, 10.2 | AutomorphicBundles §6.1 | yes | yes | general data |
| 10.1 | ShimuraCompactifications §§1.1, 1.3 | yes | yes | boundary datum, boundary torsors |
| 10.1 | ShimuraCompactifications Layer 2, §§2.3, 2.6, 2.7 | yes | yes | toroidal gluing; smooth with normal crossings at neat level; algebraization |
| 10.1 | ShimuraCompactifications §6.7 | yes | yes | universal degeneration on a cusp chart |
| 10.1 | ShimuraCompactifications §7.12 | yes | yes | logarithmic Kodaira–Spencer, PEL |
| 10.1 | ShimuraData Layer 2 | yes | yes | complex structure; §2.2 the Hermitian group |
| 10.1 | ShimuraVarieties §2.1 | yes | yes | rational boundary components |
| 10.1 | SingularHermitianMetricsAndL2Methods §§5.1, 5.2, 5.3 | yes | yes | Poincaré growth, good forms, good metrics; (b) uniqueness |
| 10.1 | SingularHermitianMetricsAndL2Methods §5.5 | yes | yes | Poincaré-type metrics |
| 10.2 | SingularHermitianMetricsAndL2Methods §5.4 | yes | yes | Chern–Weil for good metrics |
| 10.2 | CharacteristicClasses C2.3, C2.5, C2.6 | yes | yes | Euler number, fibre integration, flag bundles |
| 10.2 | CharacteristicClasses C4.1, C4.2 | yes | yes | Chern–Weil forms |

- Source locators checked against the text: 6 (mumford-1977 Theorem 1.4 p. 242, setting p. 254, Main Theorem 3.1 p. 256, Proportionality Theorem 3.2 p. 262, Proposition 3.4 a) p. 264; muller-1989 Corollary 8.8 p. 84), each printed page read from the running head.
- Library at the pins: searched Mathlib and Tau Ceti for Shimura data and Chern classes; only attribution comments mention them, no declaration, as the changed docstring says.
- Cross-roadmap citations resolved: the 16 rows above, on main, in suppliers this pull request does not change.
- Record: no heading removed or added, no layer id or subject changed; `Suggested.lean` declares nothing before or after the change, so no `#check` comparison and no one-tactic probe applies.
- Headlines: four (formal degree 8.3; coefficients 2.4a (b), (c); mass and dimension 7.5a, 7.5c; goodness and proportionality 10.1–10.2); none statable at the pins, each named in the module docstring with what it lacks.
- Automatic checks: all pass on this head; dependency check `depcheck: 39 roadmaps, 145 edges, 0 problem(s)`; elaboration of `Suggested.lean` exits 0 with no output.
- Changes outside the folder: only the twelve other roadmap folders the pull request revises (14 files changed in all).
- The pull request's text for this folder (the bullet on 10.1–10.2, "No section is added, renumbered or relabelled", the docstring sentence) agrees with the head, apart from the scope in C01.

Overlap check: read the scope of AutomorphicBundles, BesselPoincareSeriesAndGramBounds, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties on main; one object shared, the goodness of invariant metrics and proportionality, owned here (10.1–10.2) and cited by ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties; AutomorphicBundles owns the bundles and canonical extensions only.

Source independence: changed passages only; 5 passages compared with 1 source (mumford-1977, §3, pp. 254–264), none shared; largest share [FormalProof], 27 citations; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: Layer 10 is Mumford's proportionality theorem in the non-compact case (Mumford 1977); Layer 8 Harish-Chandra's formal degree (1966), Layer 9 Müller's trace-class theorem (1989, 1998), Layer 7 Gross's algebraic modular forms (1999). The family uses them for the formal proof announced by Alpöge (2026). Rests on the README's References and on mumford-1977, muller-1989.

## Not verifiable

- Sampled targets outside the change (2.4a, 2.4b, 6.8, 6.8a, 7.5a–7.5c, 8.1–8.3, 9.1): untouched and unaffected by the change; not read against their sources this round, apart from the route of 9.1.
- Gross (1999), Harish-Chandra (1966), Müller (1998): recorded as uncertified; cited by locator.
- [FormalProof] declarations named in 10.2: not opened; those lines are unchanged.
- The head of #3027: read from a local copy of its branch dated 2026-12-14, which may not be its current head.

## Source issues

- none

## For the human reviewers

- none
