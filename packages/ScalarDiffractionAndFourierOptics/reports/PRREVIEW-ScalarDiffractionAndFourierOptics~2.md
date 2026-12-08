# Review of ScalarDiffractionAndFourierOptics (pull request #4783 at ad126ca)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review, the Check of 2.4 that was false at `k = 0`, is repaired, and the repair and the other changed passages (the new source locators, the extended `*Needs:*` lines, the `k = 0` qualifications in the examples and the new paragraph on intended use) were recomputed and are correct. There are no findings, no small corrections and no format notes. Four points remain for the human reviewers: the notes cited most (Stamnes) and the Bempp page could still not be read from a legal place, and the scope and licence questions of the previous review stand.

## Previous findings

- R01 — repaired: the Check of 2.4 now says "For `k ≠ 0` the conclusion fails for it … For `k = 0` it is `u ≡ 1`, and the conclusion holds … being radiating is sufficient, not necessary", which agrees with the Check of 2.2.
- N01 (format note) — repaired: 2.4 lists 2.1 and 2.3; 2.2, 3.1, 3.2, 4.1 and 4.2 list 2.1; 3.1 lists `integral_image_eq_integral_abs_deriv_smul` for the substitutions of Step 0.
- N02 (format note) — repaired: Scope has an "Intended use" paragraph (composition of propagations from 2.4, the transfer function from 3.2, the resolution limit from 4.2 and 4.3).
- N03 (format note) — repaired: 1.1, 2.2 and 2.3 carry source locators; those into Mansuripur were read and support the statements.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Check of 2.4 (plane wave `e^(ik⟪v, x⟫)`) | `k ≠ 0`; `k = 0` | `k ≠ 0`: `|K_k| ~ z|k|/(2π‖y‖²)`, not integrable on the plane, Bochner integral `0 ≠ e^(ikz)`; `k = 0`: `∫ P = 1 = u`; `‖x‖·|u| = ‖x‖` unbounded | true; agrees with Check of 2.2 | none |
| Scope, intended use: 2.4 applied to `x ↦ RS_k g(x + z₁v)` | hypotheses of 2.4 after translation, `x′ = x + z₁v` | smooth on `z > −z₁` (2.1); `‖x′‖ ≥ ‖x‖ − z₁` keeps `O(1/‖x‖)`; `‖x̂′ − x̂‖ = O(1/‖x‖)` so the extra gradient term is `O(1/‖x‖²)`; conclusion `RS_k g(x + z₁v) = RS_k(RS_k g|_{z₁})(x)` | true | none |
| Layer 2 example, disc on the axis | `z → ∞` for `k ≠ 0` and `k = 0` | `√(a² + z²) = z + a²/(2z) + …`: difference `−(ika²/(2z)) e^(ikz)` for `k ≠ 0`; `k = 0`: `1 − z/√(a² + z²) = a²/(2z²) + O(z⁻⁴)` | true | none |
| Check of 4.3 on the axis | `θ = v`, `Λ(0) = 1` | `(k/(2πi)) (e^(ikr)/r) πa² = −(ika²/(2r)) e^(ikr)`; equals the Layer 2 asymptotic only for `k ≠ 0` (at `k = 0` it is `0` against `a²/(2z²)`, inside the bound `4a²/r²`) | true | none |
| 3.1, Step 0 ("three integrals", `a > 0`) | both `a`-derivatives | `∂_a √(π/b) e^(−2√(ab)) = −√(π/a) e^(−2√(ab))`; `∂_a √(π/a) e^(−2√(ab)) = −√π a^(−3/2)(1/2 + √(ab)) e^(−2√(ab))`; used at `a = z²/4`, `R²/4 > 0` | true | none |
| Layer 1 example and Layer 4 rectangle (`k = 0` readings) | `k = 0`; `θ₁ = 0` | `∫_S dω = 4π = lim 4π sin k/k`; `∫_{−α}^{α} e^(−ikθ₁y) dy = 2α sinc(kαθ₁)`, `= 2α` at `0` | true | none |
| 1.1, normalisations quoted from the sources | Mansuripur §3 | `G = e^(ikr)/r` there, `(∇² + k₀²)G = −4πδ` in Eq. (20); `Φ_k = e^(ikr)/(4πr)`, so `G = 4πΦ_k` | agrees | none |
| 2.3, radial form quoted from Mansuripur §4 | text before Eq. (23) | source: `ψ ~ f e^(ik₀r)/r`, `∂_nψ ~ (ik₀ − 1/r)ψ`; README's gradient form gives `∂_r u − iku = o(1/r)` | consistent | none |

The rows for the untouched statements stand as in the previous review, of `4dc7f59`.

- Source locators checked against the text: 3 new, all in Mansuripur2020 (§3 Eqs. (20)–(21), lines 102–123; §4 the paragraph before Eq. (23), lines 211–218; Eq. (23), line 218); each supports what it is cited for.
- Library declarations opened at the pin: 1 new, `integral_image_eq_integral_abs_deriv_smul` in `Mathlib/MeasureTheory/Function/JacobianOneDim.lean`, with the hypotheses the supplier contract states.
- Cross-roadmap citations: none changed; the resolver finds none unresolved. The 13 names it lists as found nowhere are declarations of outside libraries credited in the prior-work paragraph, not suppliers.
- Dependency check: `depcheck: 47 roadmaps, 172 edges, 0 problem(s)`; no change outside the roadmap folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else; the file is unchanged since `4dc7f59`.
- Pull request text: title and description read against this head; the sources list names the new locators (§0.5.2, §3 Eqs. (20)–(21), the paragraph before Eq. (23)) and nothing in it is contradicted.
- Overlap check: read NewtonianPotentialAndKelvinTransform, HalfSpaceElasticityAndHertzContact, SpecialFunctionsAiry, GeometricalOpticsAndPerfectImaging, DiracScatteringAndNonlinearFourierTransform, QuaternionicAnalysis; nothing shared (GeometricalOpticsAndPerfectImaging lists Huygens' principle as not treated and owns no wave-optics object).

Source independence: changed passages only; 4 passages compared with 1 source (Mansuripur2020), none shared; largest share StamnesPHYS261, 9 of 16 target citations, its text and table of contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: none found to current research. The headline targets are the classical Kirchhoff, Rayleigh–Sommerfeld and Weyl formulas as surveyed in Mansuripur 2020, §§4–5 and Appendix J (source read); the README's new paragraph on intended use names Fourier-optics applications but no research result that uses them. Flagged to the human reviewers.

## Not verifiable

- Stamnes, PHYS 261 notes: the new locators §0.5.2 (0.5.33)–(0.5.35) (for 1.1, with the sign `G = −Φ_k`) and (0.1.6), (0.1.9) (for 2.2), like the earlier ones, could not be read: the only copy named is on a university page under another user's directory.
- Bempp handbook, Green's representation theorem (cited for 1.2): host not classified by the sources service; not read.
- The "Prior formalization" paragraph: the declarations of the three outside Lean libraries named there are outside the pins and were not opened.

## Source issues

- **Misprint** in Mansuripur2020 at §4, the paragraph before Eq. (23): the source says the normal derivative on the far sphere is asymptotically `(ik₀ − 1/r)ψ`, with normals pointing into the volume; it should be the negative of that for an inward normal (the stated form is the outward radial derivative); affects nothing.

## For the human reviewers

- **Scope.** Sources are lecture notes (Stamnes, 2005), a tutorial (Mansuripur, arXiv:2009.06706v1, whose first page gives publication in Nanophotonics, doi 10.1515/nanoph-2020-0348) and a software handbook page; the README's intended use names applications, no later theory or roadmap.
- **Licence.** The Stamnes notes are cited from a URL under another person's directory on a university host; whether that is a legal place to read them was not settled. The licence of the Bempp handbook page was not read.
- **Not tested.** StamnesPHYS261 has the largest share of locators (9 of 16); its text and table of contents were not read, so wording and arrangement were not compared with it. By the README's own locators, 4.1–4.3 follow its §0.2.1–0.2.4 in order.
- **Licence.** The README credits three outside Lean libraries (two named as Apache-2.0, one with no licence named in the README) and says its definitions differ; `Suggested.lean` was not compared with them.
