# Review of AllenCahnPhaseTransitions (pull request #7207 at 65f850c)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review, and I found no false statement in the changed passages. The two geometric lemmas behind the recovery sequence of §3.3 are now targets with routes, and every section and declaration they cite exists and states what is used. There is one small correction (attributions without a theorem or page, carried over) and one format note, neither blocking. One point remains for the human reviewers: the most-cited source could not be read.

## C01 — Several attributions still give no theorem or page

Carried from the previous review; the README is unchanged here. These have neither a theorem number nor a page:

- Modica 1985 (§2.3) and Modica 1989 (§2.4);
- Modica–Mortola 1977 and Modica 1987 (§§3.1–3.3, and now the route for the approximation in §3.3), Sternberg 1988 (§3.3), Modica 1979 (§3.4);
- Caffarelli–Córdoba 1995 (§4.1);
- Ghoussoub–Gui 1998 (§5.3).

I could read none of them, so I can suggest no numbers.

## N01 — The translation step of the approximation route does not say why the perimeter in `Ω` survives

In "Route for the approximation" of §3.3 (the sentence "Finally translate each set by a small vector"), a translation can raise `P(F_j; Ω)` by as much as `Hⁿ⁻¹(∂F_j ∩ ∂Ω)`. The step is sound, because the same semicontinuity argument gives `Hⁿ⁻¹(∂F_j ∩ ∂Ω) = P(F_j) − P(F_j; Ω) − P(F_j; E ∖ closure Ω) → 0`. A clause saying so would help an implementer.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: "*approximation by smooth sets.* … *level sets of the signed distance.*" are targets of §3.3 with routes; the *Needs:* line adds GeometricMeasureTheory §§2.3, 4.3, 6.3 and RiemannianManifoldsWithConvexBoundary §4.3.
- C01 — repaired: the *Needs:* line of §1.2 and "From Tau Ceti" name `TauCeti.exists_isIntegralCurve_tendsto_of_pos` and `TauCeti.exists_eq_comp_add_of_isIntegralCurve_of_tendsto`.
- C02 — repaired: "`ψ(t) = ∫_0^t θ √(2W)`; `ψ` is `C¹`, Lipschitz, bounded, nondecreasing and strictly increasing on `[−M, M]`".
- C03 — repaired: "for `n ≥ 2` the relative isoperimetric inequality … For `n = 1` … the energy inequality of §1.2"; the line adds §1.2 and `TauCeti.totalVariationOn_eq_lintegral_perimeter`.
- C04 — not repaired: the attributions are unchanged (C01 above).
- C05 — not repaired: deferred (D01).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 `existsUnique_heteroclinic`, new route | `W₀`, `V = √(2W₀)` on `[−1, 1]` | `V = (1−x²)/√2`, Lipschitz constant `√2`, `V(±1) = 0`, `V > 0` inside; solution `tanh(t/√2)`, value `0` at `0` | route fits both pinned theorems | none |
| 1.2 classification, added sentence | `c = 0`, `g' ≠ 0` | `g'² = 2W(g)`, `g' > 0` since `g` goes from `−1` to `1`; translate by pinned uniqueness | true | none |
| 3.2 compactness, `ψ` | `W₀`, `M = 2`; `t > M` | `ψ'(M±) = 3/√2` both sides (old clamp: `3/√2` and `0`); `√(2W)‖∇u‖ ≤ ε‖∇u‖²/2 + W/ε`; `g(ψ(t)) = M` for `t > M` since `ψ(t) ≥ ψ(M)` | true; chain rule applies | none |
| 3.2 growth clause | `W ≥ c|t|` for `|t| ≥ M` | `∫_{|u_k|>M}|u_k| ≤ c⁻¹∫W(u_k) ≤ c⁻¹ ε_k sup J` | true | none |
| 3.3 approximation by smooth sets | `F = Ω` unit ball; `F ∩ Ω = ∅`; translation | `F_j` = ball of radius `2`: `P(F_j; Ω) = 0`, `∂F_j ∩ ∂Ω = ∅`; `limsup P(F_j; Ω) ≤ P(G) − P(G; ext) = P(G; Ω)`; `∫ Hⁿ⁻¹((∂F_j + v) ∩ ∂Ω) dv = 0` | true | N01 |
| 3.3 level sets of the signed distance | unit sphere, `f = 1 − ‖x‖²`; `U` half-space; `U` open unit ball; `n = 1` | `d = 1 − ‖x‖`, `Hⁿ⁻¹({d = t}) = nω_n(1−t)^{n−1} → nω_n`, `δ ≤ 1`; half-space: half of it; `U` = ball: `nω_n` for `t > 0`, `0` for `t < 0`, limit fails and `Hⁿ⁻¹(Σ ∩ ∂U) > 0`; `n = 1`: `H⁰ = 2` | true; hypothesis on `∂U` needed | none |
| 3.3 recovery sequence | `d < √ε` region; join region | `ε‖∇u‖²/2 + W(u)/ε = w₀'(d/ε)²/ε`; coarea with `t = εs` gives `∫ w₀'(s)² Hⁿ⁻¹({d = εs} ∩ Ω) ds`; `∫ w₀'² = c_W`; join term `≤ C ε^{−1/2} e^{−2μ/√ε} → 0` | true | none |
| 4.1 consequences, `n = 1` | `W₀`; `u = w₀` | `φ_W(1/2) − φ_W(−1/2) = (11/12)/√2 ≈ 0.648 > 0`; `J(w₀; B_r) → c_W ≈ 0.943 ≥ 0.648`; `r^{n−1} = 1` | true | none |
| 4.1 consequences, `n ≥ 2` | pinned inequality | hypothesis `2 ≤ finrank ℝ E`; exponent `1 − 1/n`; both phases `≥ c rⁿ` give `P({u > s}; B_r) ≥ c r^{n−1}` | true | none |

The rows for the untouched statements stand as in the previous review, of `11f636f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | GeometricMeasureTheory §3.2 | yes | yes | variation of a Sobolev function |
| 3.3 | GeometricMeasureTheory §2.3 | yes | yes | tangential area formula on a rectifiable set, Lipschitz map |
| 3.3 | GeometricMeasureTheory §2.4 | yes | yes | coarea formula for Lipschitz maps |
| 3.3 | GeometricMeasureTheory §4.2 | yes | yes | compactness on bounded Lipschitz domains |
| 3.3 | GeometricMeasureTheory §4.3 | yes | yes | `P({u > t}; Ω) = Hⁿ⁻¹({u = t} ∩ Ω)` at a regular level, `u` of class `C¹` on `Ω` |
| 3.3 | GeometricMeasureTheory §6.2 | yes | yes | `Hⁿ⁻¹(∂Ω) < ∞` for a bounded Lipschitz domain |
| 3.3 | GeometricMeasureTheory §6.3 | yes | yes | the *Extension* item: no variation on `∂Ω` |
| 3.3 | RiemannianManifoldsWithConvexBoundary §4.3 | yes | yes | tube with constant radius for compact `Σ`, sign of `f`, unit gradient, `|r_Σ| = d(·, Σ)` near `Σ`; ambient Hausdorff, second countable, boundaryless |
| 4.1 | GeometricMeasureTheory §3.2 | yes | yes | |

- **Source locators checked against the text: 0.** The changed passages carry one attribution (Modica 1987, for the approximation), which is not readable.
- **Library declarations opened at the pin: 8.** Tau Ceti: `MeasureTheory.NullMeasurableSet.exists_smooth_perimeter_approximation` (`Analysis/BoundedVariation/SmoothApproximation.lean`; levels in `(0, 1)`, regular, compact closure, frontier equal to the level set), `TauCeti.totalVariationOn_eq_lintegral_perimeter` (`Analysis/BoundedVariation/Coarea.lean`), `TauCeti.perimeter_le_liminf` (`Analysis/BoundedVariation/Perimeter.lean`), the two theorems of `Analysis/ODE/Heteroclinic.lean`, `TauCeti.min_measure_inter_measure_sdiff_rpow_le_perimeter` (hypothesis `2 ≤ finrank ℝ E`), `TauCeti.HasWeakFDerivOn.contDiff_comp_of_lipschitzWith`. Mathlib: `MeasureTheory.lintegral_lintegral_swap`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.
- **Cross-roadmap citations resolved: 9 rows above**, GeometricMeasureTheory and RiemannianManifoldsWithConvexBoundary on main; the latter is earlier in the merge order.
- **Dependency check:** `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`. **Section check:** `sections: 0 finding(s)`.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else; the file is unchanged since the previous review.
- **Automatic checks:** all passed; no change outside the pull request's own folders.
- **Pull request text:** the description names RiemannianManifoldsWithConvexBoundary §4.3 as a supplier for the signed distance; no sentence contradicts this head.
- **Ownership of the two new targets:** searched the roadmaps on main and the open pull requests by object (level sets of the signed distance, parallel hypersurfaces, smooth sets transversal to a boundary); no other owner.

Overlap check: read GeometricMeasureTheory, RiemannianManifoldsWithConvexBoundary, Isoperimetry; nothing shared. RiemannianManifoldsWithConvexBoundary owns the tube and the signed distance, which §3.3 cites; the convergence of the areas of the level sets is stated here only.

Source independence: changed passages only; 3 added routes and 2 added targets, whose one attribution (Modica 1987) could not be read, so none compared; largest share Alberti–Ambrosio–Cabré 2001, 12 of 53 source mentions as counted in the previous review (the change moves one attribution and adds none), its text and contents not readable; no layer added, removed or reordered.

Research link: Layers 1–5 are the inputs of De Giorgi's conjecture in dimensions 2 and 3 (Ghoussoub–Gui 1998; Ambrosio–Cabré 2000; Alberti–Ambrosio–Cabré 2001) and of Savin's theorem through dimension 8 (Savin 2009). This rests on the README's references and on the introduction of del Pino–Kowalczyk–Wei, which I read.

Scope: mainstream mathematics — Ann. of Math. 169 (2009) (Savin; DOI resolves to the Annals site), Acta Appl. Math. 65 (2001) (Alberti–Ambrosio–Cabré; Springer DOI), J. Amer. Math. Soc. 13 (2000) (Ambrosio–Cabré; AMS DOI), Ann. SNS Pisa (4) 25 (1997), read on Numdam; pull-request author is none of the authors.

## Not verifiable

- Modica 1987, cited for the approximation by smooth sets in §3.3: no legal copy; the route was checked by computation instead.
- The items of the previous review stand: Savin 2009, the Savin survey, Ambrosio–Cabré 2000, Alberti–Ambrosio–Cabré 2001, Caffarelli–Córdoba 1995, Modica 1985, Modica–Mortola 1977, Modica 1979 and 1989, Sternberg 1988, Ghoussoub–Gui 1998 and Dang–Fife–Peletier 1992 could not be read.

Automatic checks set aside as false positives: when the checks are run by hand without the list of this pull request's own folders, they report the four other roadmap folders of the pull request as changes outside the folder, and the roadmap as not yet in the merge order; both are as expected for a pull request that adds several roadmaps.

## Source issues

- none

## For the human reviewers

- Not tested: the most-cited source, Alberti–Ambrosio–Cabré 2001 (12 source mentions in `README.md`), is paywalled. Its wording and table of contents were not compared with the roadmap.
