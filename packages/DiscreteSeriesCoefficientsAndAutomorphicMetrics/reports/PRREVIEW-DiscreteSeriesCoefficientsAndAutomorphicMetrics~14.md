# Review of DiscreteSeriesCoefficientsAndAutomorphicMetrics (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/DiscreteSeriesCoefficientsAndAutomorphicMetrics/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `2eed295`. Accepted. I recomputed the new hypothesis of 10.1–10.2 (representations of the stabilising parabolic, trivial on its unipotent radical and unitary on `K_∞¹`) and the Conventions paragraph that defines `K_∞¹` on `GL₂`, on the modular curves `X(3)`–`X(7)` and their products, and on Hilbert modular and unitary similitude data. I also checked them against Mumford (1977) and against the supplier sections they cite on `main`. Nothing false was found. The change brings `ω` and the Lie eigen-bundles that ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties uses within the statement, which the old hypothesis "unitary on `K_∞`" excluded. There are three small corrections to the changed text: the routes cite Mumford's theorems, which he states for adjoint groups, for the wider hypothesis; 10.1's *Needs:* line omits §0.5; the description gives no merge order relative to #3027. There is also one correction to untouched text and one format note. None of them blocks, and nothing is left for the human reviewers.

## C01 — The routes of 10.1 and 10.2 cite Mumford's Main Theorem 3.1 and Proportionality Theorem 3.2 for the wider hypothesis, but Mumford states both for a semisimple adjoint group and representations of its maximal compact subgroup

A reader of the routes takes 10.1–10.2 to be Mumford's theorems as stated. The cases that this change admits are not in his statement. These are `ω` on `X(N)`, which the Check of 10.1 and both Checks of 10.2 use, and the Lie eigen-bundles that the new sentence of the Downstream consumers names. Mumford's setting is as follows (mumford-1977 line 579, p. 254): `G` is semisimple adjoint and `K` is a maximal compact subgroup. The bundle comes from a representation `σ` of `K`, extended to `P₊·K_ℂ` by killing `P₊`, and the invariant metric exists because `K` is compact (lines 672–679, p. 256). Main Theorem 3.1 (line 681, p. 256) and Proportionality Theorem 3.2 (lines 902–912, p. 262) are stated for these bundles. For `X(N)` the adjoint group is `PSL₂(ℝ)`, whose maximal compact subgroup `SO(2)/{±1}` has only the characters `e^{2ikθ}`. The bundle `ω` restricts to `e^{iθ}` on `K_∞¹ = SO(2)`, so `−1` acts by `−1`. Before the change, the hypothesis "unitary on `K_∞ = ℂ^×`" admitted only the characters `z^a z̄^{−a}`, which restrict to `e^{2iaθ}`. Those even weights lie inside Mumford's statement, so this change is what opens the gap.

The route of 10.1 could read "(Mumford 1977, Main Theorem 3.1, p. 256, for a semisimple adjoint group and representations of its maximal compact subgroup; the computation below runs his argument for `G(ℝ)¹`, `K_∞¹` and `Γ ⊂ G(ℝ)¹`)". The sentence of 10.2's route could read "For one bundle and an adjoint group this is Mumford 1977, Proportionality Theorem 3.2, …". The description's "(Mumford's setting)" has the same scope, and could read "(Mumford's setting, with `G(ℝ)¹` in place of the adjoint group)".

## C02 — 10.1 now cites AutomorphicBundles §0.5 for the parabolic subgroup and its representations, but its *Needs:* line does not list §0.5

The changed statement of 10.1 (line 341) defines `J` through "the parabolic subgroup stabilising a point of `X̌` (AutomorphicBundles §0.5)". Its *Needs:* line (line 345) lists AutomorphicBundles §§5.1–5.3 and 6.1 only. 10.2's *Needs:* line and the Dependencies of Layer 10 do list §0.5. Adding "AutomorphicBundles §0.5" to the *Needs:* line of 10.1 would make it complete.

## C03 — The description does not say in which order this pull request and #3027 merge, although both change this README and their heads conflict in it

At both heads the wording of the summary's headline (4), the Conventions paragraph, 10.1 and 10.2 is the same, line for line. At its head, #3027 also changes the surrounding lines of 10.1–10.2 (it adds origin and corollary lines), and the two heads do not merge cleanly in this README. "#3027 stays open and is unchanged" leaves the order open. One sentence, for example "#3027 will be rebased on this part once it merges", would settle it.

## C04 — Untouched text: README, 9.1, route (discrete), line 320 — Müller's Corollary 8.8 is for a group over `ℚ` on the discrete spectrum of `L²(Z(ℝ)⁰G(ℚ)\G(𝔸))`, which is the `[G]¹` space only when `Z(ℝ)⁰ = A_G(ℝ)⁰`

The route cites "Müller 1989 for `K_∞`-finite `f` (Corollary 8.8 …, p. 84)" for a connected reductive group over a number field on `L²_disc([G]¹)`. Müller's §8 takes `G` over `ℚ` (muller-1989 lines 2066–2071) and the quotient by `Z(ℝ)⁰` (lines 2102–2106). Corollary 8.8 is on printed p. 84 (lines 2108–2117). Restriction of scalars handles the field, but `Z(ℝ)⁰ ≠ A_G(ℝ)⁰` for `Res_{F/ℚ}GL_n` whenever `[F:ℚ] > 1`. The stated result is unaffected, since Müller (1998) covers general `f`. Adding "for a group over `ℚ`, modulo `Z(ℝ)⁰`" after the citation would make it exact. This is for a separate pull request.

## N01 — 10.1 and headline (4) take the parabolic subgroup at "a point of `X̌`" and `K_∞¹` at "a point of `X`"

Restricting `J` to `K_∞¹` makes sense only when the first point is the image of the second under the Borel embedding. "The parabolic subgroup stabilising the image of that point in `X̌`" would say so.

## Previous findings

The previous review read the head of #3027, of which this pull request is a part. It had no finding.
- Its C01, on the origin label of 10.1 crediting Mumford with the `K_∞¹` form, does not apply as worded: this head carries no origin labels. The scope gap it described now lies in the routes and is C01 above.
- Its C02, on Müller's Corollary 8.8, lies in untouched text that the change does not affect: C04 above.
- Its C03, on a sentence of #3027's description, and its N01, on a method label of 7.5b, do not apply: this description has no such sentence and this head has no method labels.
- Its question, on the Labels paragraph, does not apply: this head has no such paragraph.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions: `K_∞¹` for `GL₂` | stabiliser of `i` in `GL₂(ℝ)` | `K_∞ = {[[a,b],[−b,a]]} = ℝ_{>0}·SO(2)`; `\|det\| = a² + b² = 1` gives `SO(2)` | true | none |
| Conventions: transitivity, arithmetic subgroups | general `G`; `GL₂` on `ℍ^±` | `G(ℝ) = G(ℝ)¹·A_G(ℝ)⁰`, `A_G` central fixes `X`; `diag(1,−1) ∈ G(ℝ)¹` swaps `ℍ^±`; `χ(γ) ∈ ℤ^× = {±1}` | true | none |
| Conventions: compactness of `K_∞¹` | `GL₂`; `Res_{F/ℚ}GL₂`, `F` real quadratic | centre ranks ℝ/ℚ: 1/1, `SO(2)` compact; 2/1: scalars `(t, t⁻¹)` in `K_∞¹`, unbounded; `O_F^×` not discrete in `𝔸_f` | true | none |
| 10.1: hypothesis admits intended bundles | `ω` on `X(N)`; `(𝔤/𝔮)^∨`; Lie eigen-bundles of `GU(p,q)` | `ω`: `z ↦ z`, `e^{iθ}` on `SO(2)`; `[𝔭⁻,𝔭⁺] ⊂ 𝔨_ℂ ⊂ 𝔮` so radical acts trivially; standard of `U(p)×U(q)` unitary | admitted; old form excluded both (`t ↦ t` on `ℝ_{>0}`) | none |
| 10.1: noncompact `K_∞¹` | Hilbert modular, `Z_s(ℝ)⁰ ≅ ℝ_{>0}^{d−1} ⊂ K_∞¹` | algebraic character unitary on `ℝ_{>0}` iff trivial; so `J` factors through `P_Hᶜ` of AutomorphicBundles §0.5 | consistent with supplier | none |
| 10.1: metric well defined | `G(ℝ)¹ ×_{K_∞¹} J → V(J)\|_X`; `Γ` arithmetic | transitive, stabiliser `K_∞¹`; `\|χ(γ)\| = 1` so `Γ ⊂ G(ℝ)¹` | descends to `Sh_K` | none |
| 10.1, 10.2 routes against Mumford | mumford-1977 lines 579, 672–681, 902–912 | adjoint `G`, `σ` of compact `K` killing `P₊`; `−1 ∈ SO(2)` acts on `ω` by `−1`, trivial in `PSL₂(ℝ)` | theorems narrower than statements | C01 |
| 10.1 *Needs:* line | line 341 against line 345 | statement cites AutomorphicBundles §0.5; *Needs:* §§5.1–5.3, 6.1 | §0.5 missing | C02 |
| 10.2, first Check | `X(3)`, `X(4)`, `X(5)`, `X(7)` | `(g, c) = (0,4), (0,6), (0,12), (3,24)`; `κ = −1, −2, −5, −14`; `κ·(−1) = 1, 2, 5, 14 = μ/12 = deg ω` | true | none |
| 10.2, second Check | `X(N)²`, datum `GL₂ × GL₂` | `χ(ℙ¹×ℙ¹) = 4`, `κ_{K×K} = κ²`; right `κ²·(−1)(−1) = (deg ω)²` = left | true | none |
| 10.2, sign of `κ_K` | Mumford Theorem 3.2, p. 262 | `(−1)^{dim X}·vol`; curve: `−vol < 0`; `κ_K = χ(Y)/2 < 0` | agree | none |
| Headline (4) and `Suggested.lean` docstring | README lines 5, 21, 341, 354; docstring lines 47–57 | same `K_∞¹`, same parabolic, radical and unitarity conditions | consistent | none |
| Downstream consumers sentence, line 380 | ArithmeticVolumes… lines 679, 700, 739, 1112 | uses `Lie_σ`, graded pieces, flag lines; trivial on radical, unitary on `∏_τ U(p_τ)×U(q_τ)` | true | none |
| 2.4a (sample), first Check | `U(1,1)`, gap `h` | `log cosh t` vs `min(t²/4, t/8)`: `t = .5`: `.120 ≥ .0625`; `t = 1`: `.434 ≥ .125`; `t = 4`: `3.31 ≥ .5`; integrable iff `h > 1` | true | none |
| 2.4b (sample), (a) | `SU(1,1)`, `D_k ⊗ ℂ²` | `= D_{k+1} ⊕ D_{k−1}`; parameters `μ + e_s` change the gap by `±1`, as `S⁺` | true | none |
| 6.8 (sample) | `SU(1,1)`, lowest weight `k` | `𝔭⁺` of weight `2`; `K`-types `k + 2ℕ`, each once, `= S(𝔭⁺) ⊗ V_k` | true | none |
| 6.8a (sample) | `p = q = f = 1`; `f = 0`; `q = 0` | threshold `2fn² = 8` vs critical exponent `1`; `f = 0`: sum `1`; `q = 0`: `ρ = 0`, `\|Γ\|` bounded by `c` | true | none |
| 7.5a, 7.5c (sample) | one class, `Γ = {±1}`, `M` trivial or sign | `dim = (1+1)/2 = 1`, `(1−1)/2 = 0`; mass form `1/2 + 1/2 = 1`, `1/2 − 1/2 = 0` | true | none |
| 7.5b (sample) | one class each, `Γ = {±1}`, kernel `1` | `K_k 1 = 1/2`; `N_J = 2`, `N_J·K_k 1 = 1` integral | true | none |
| 8.1, 8.2 (sample) | `SU(1,1)`, `D_k` | `K`-finite vectors polynomials on the disc; coefficient `cosh(t)^{−k}` real-analytic; Cayley transform: unitary iso of the two models | true | none |
| 8.3 (sample) | `U(1,1)`, parameter gap `h`; Check `c_{1,1}` | `d = h/1 = h` = dimension for `SU(2)` of infinitesimal character `h`; `c_{1,1} = 0!·1!/(π·0!·0!) = 1/π` | true | none |
| 9.1 (sample) | `GL₁/ℚ`; Müller §8 | `[G]¹` compact, trace `Σ_χ χ̂(f)`; Corollary 8.8 over `ℚ`, modulo `Z(ℝ)⁰` | true; route citation narrower | C04 |

Downstream use: 10.2 as ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §§8.15b, 8.15e, 8.18 use it (10.1 in §8.15), 5 clauses: unitary Shimura datum and neat level → ShimuraData Layer 2, AdelicAlgebraicGroups §4.3; smooth projective toroidal model → ShimuraCompactifications Layer 2; eigen-bundles and canonical extensions → AutomorphicBundles §§0.5, 5.3; flag bundles → CharacteristicClasses C2.6; equality of Chern numbers with `κ_K` → 10.2 with 10.1 and SingularHermitianMetricsAndL2Methods §5.4.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.1 | AutomorphicBundles §0.5 | yes, on main | yes | `P_Hᶜ`-representations, also with nontrivial unipotent action |
| 10.1 | AutomorphicBundles §5.1 | yes | yes | chart coefficients, frames |
| 10.1 | AutomorphicBundles §5.2 | yes | yes | gluing, uniqueness |
| 10.1, 10.2 | AutomorphicBundles §5.3 | yes | yes | canonical extension, boundary frames |
| 10.1, 10.2 | AutomorphicBundles §6.1 | yes | yes | general data |
| 10.1 | ShimuraCompactifications §§1.1, 1.3 | yes | yes | boundary datum, torsors |
| 10.1 | ShimuraCompactifications Layer 2, §§2.3, 2.6, 2.7 | yes | yes | gluing charts; smooth, normal crossings; projective for projective `Σ` |
| 10.1 | ShimuraCompactifications §6.7 | yes | yes | universal degeneration, PEL |
| 10.1 | ShimuraCompactifications §7.12 | yes | yes | logarithmic Kodaira–Spencer, PEL |
| 10.1 | ShimuraData Layer 2 | yes | yes | complex structure, Hermitian group (§2.2) |
| 10.1 | ShimuraVarieties §2.1 | yes | yes | rational boundary components |
| 10.1 | SingularHermitianMetricsAndL2Methods §§5.1, 5.2, 5.3 | yes | yes | Poincaré growth, good forms, good metrics, (b) uniqueness |
| 10.1 | SingularHermitianMetricsAndL2Methods §5.5 | yes | yes | Poincaré-type metric, quasi-isometric to `ω_P` |
| 10.2 | SingularHermitianMetricsAndL2Methods §5.4 | yes | yes | Chern–Weil for good metrics |
| 10.2 | CharacteristicClasses C2.3, C2.5, C2.6 | yes | yes | Euler number, fibre integration, flags |
| 10.2 | CharacteristicClasses C4.1, C4.2 | yes | yes | Chern–Weil forms |

- Source locators checked against the text: 7 (mumford-1977 Theorem 1.4 p. 242, Main Theorem 3.1 p. 256, Proportionality Theorem 3.2 p. 262, Proposition 3.4 a) p. 264, setting pp. 254–256; muller-1989 §8 and Corollary 8.8 p. 84).
- Library declarations opened at the pins: Mathlib `FDRep.average_char_eq_finrank_invariants` (`RepresentationTheory/Character.lean`), `LieAlgebra.Orthogonal.indefiniteDiagonal` (`Algebra/Lie/Classical.lean`); Tau Ceti `TauCeti.OperatorIdealFamily.traceClass` (`Analysis/OperatorIdeal/Family/TraceClass.lean`). Neither pin has Shimura data, toroidal compactifications or Chern classes (searched), as the changed docstring says.
- Cross-roadmap citations resolved: the 16 rows above, on main, in suppliers this pull request does not change; consumers of 10.1–10.2 read at this head: ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (13 citations), SingularHermitianMetricsAndL2Methods (2).
- Record: no heading is removed or added, no layer id or subject changes, and `Suggested.lean` declares nothing before or after the change, so no `#check` comparison or one-tactic probe applies.
- Headlines: four (formal degree 8.3; coefficients 2.4a (b), (c); mass and dimension 7.5a, 7.5c; goodness and proportionality 10.1–10.2). None is statable at the pins, and the module docstring names each with what it lacks.
- Automatic checks: all pass on this head; dependency check `depcheck: 38 roadmaps, 152 edges, 0 problem(s)`; elaboration of `Suggested.lean` exits 0 with no output.
- Changes outside the folder: none beyond the twelve other roadmap folders and the family index that the pull request revises.
- The changed passages read as they do at the head of #3027 (compared line for line).

Overlap check: I read the scope sections of AutomorphicBundles, BesselPoincareSeriesAndGramBounds, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, ProjectiveModelsAndPeriodBoundsOnShimuraVarieties and ThetaKernelsForUnitaryDualPairs (on main and at the open heads). One object is shared: the goodness of invariant metrics and proportionality, which this roadmap owns (10.1–10.2) and ArithmeticVolumes… cites. ProjectiveModels… owns only the Gram-entry bounds of §6.2a. AutomorphicBundles on main owns neither.

Source independence: changed passages only; 6 passages compared with 1 source (mumford-1977, §3, pp. 254–262), none shared; largest share [FormalProof], 27 of about 50 citations; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: Layer 10 is Mumford's proportionality theorem in the non-compact case (Mumford 1977). Layer 8 is Harish-Chandra's formal degree (1966), Layer 9 Müller's trace-class theorem (1989, 1998) and Layer 7 Gross's algebraic modular forms (1999). The family uses them for the formal proof announced by Alpöge (2026). This line rests on the README's References and on mumford-1977 and muller-1989.

## Not verifiable

- Sampled targets outside the change (2.4a–9.1): checked by the computations above, not against their sources this round; their text is unchanged since `main`.
- Harris (1989), cited for canonical extensions without a locator: not opened.
- Gross (1999), Harish-Chandra (1966), Müller (1998): recorded as uncertified; cited by locator.
- [FormalProof] declarations named in 10.2: not opened; those lines are unchanged.

Automatic checks set aside as false positives: the check for changes outside the roadmap folder, run by hand without the list of the pull request's other roadmap folders, flags the 13 files of those folders, each of which the pull request revises as its own.

## Source issues

- none

## For the human reviewers

- none
