# Review of GeometricWaveEquations (pull request #4399 at 2c1911b)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and the repairs introduce no new defect. The Summary now restricts the null-form claim to the wave maps and the gauge fields, and §11.1 cites the two estimates that YangMillsConnectionsAndCaloricGauge contracts from PDE for `k = 0` and proves only the `H²` case, by a route that was recomputed and is sound. There are one small correction and one format note, none blocking, and three points for the human reviewers.

## C01 — The route of §5.3 uses Rellich's theorem, and no `*Needs:*` line or supplier contract names its owner

The route of §5.3 (line 1034) passes to rough solutions by "weak limits with Rellich's theorem", while the `*Needs:*` line of §5.3 (lines 1046–1047) and the Dependencies of Layer 5 list no section for it. Until this head the supplier contracts carried PDE §1.6 (Rellich's compactness theorem), marked as consumed in §11.1 only; the head removes that entry, correctly for §11.1, so the README no longer names Rellich's theorem's owner anywhere. Add PDE §1.6 to the `*Needs:*` line of §5.3 and to the Dependencies of Layer 5, and keep its entry under the contracts from PDE with "Consumed in §5.3" (local compactness on balls is what the route uses).

## N01 — Line numbers after the names of library declarations

The supplier contracts still give a line after each Mathlib and Tau Ceti file (for example `Mathlib/Analysis/Distribution/Sobolev.lean:153`); they drift with the next commit, and the declaration's name and file suffice.

## Previous findings

- R01 — repaired: "The quadratic terms of the first four are **null forms** …; the Zakharov system, whose coupling `nu`, `Δ|u|²` is not a null form, is solved in the restriction spaces of the paraboloid and the cone (Layer 12)." The description has the same restriction.
- R02 — repaired: "For `k = 0` these are the gaps `lp-neumann-ball` and `lp-divcurl-normal-ball` that YangMillsConnectionsAndCaloricGauge contracts from PDE, at `p = 2` and `d = 3` …; prove the case `k = 1`." Scope, `*Needs:*`, Dependencies and contracts agree.
- C01 — repaired: "For `d ≥ 2` and `s > d/2`, data in `H^s × H^{s−1}` have unique local wave maps".
- C02 — repaired: "the Lorentz gauge of NoncommutativeIntegration §1.6 for the algebra `L^∞(E)` of its §1.5, which Tau Ceti realises from revision `34bc930` on as `TauCeti.eLorentzNorm`".
- C03 — repaired: the module docstring lists the Besov theory (§8.3), the Lorenz-gauge theorem (§10.3), the finite-energy Yang–Mills developments (§11.3), the Zakharov local theory (§12.2) and the rough-data statements, each with its missing carrier.
- C04 — repaired: "its components are compact smooth submanifolds without boundary, possibly of different dimensions, which changes nothing here, since a wave map takes values in one component"; Layer 5 defines `k` on that component.
- N01 — not repaired: the line numbers remain (N01 above).
- Question on KM95D, Theorem 2 (iii) — answered in the text: "the counterexample for `Q₁₂` on pp. 123–126, whose proof says that the case `Q_{0i}` is the same"; KM95D could not be read (below).
- Question on the page of BHHT — unchanged: §12.3 still cites p. 4 of arXiv version 1; not a required change.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary, opening sentence (R01) | Zakharov coupling on parallel plane waves; `Q₀` on parallel waves | `nu = cos(·)e^{i(·)} ≠ 0`; `Q₀ = 2π²(\|η\|\|ζ\| − η·ζ)(…) = 0` for `η ∥ ζ` | true as restricted | none |
| §11.1, `k = 0` as the contracted gaps (R02) | `p = 2`, `d = 3` in the two contracts on main | `W^{1,2} = H¹`; `\|da\|² = Σ_{i<j}(∂_ia_j − ∂_ja_i)² = \|curl a\|²`; `∂_ν = x·∇` on `∂B`; existence and uniqueness up to constants are in the Neumann contract | the `k = 0` items are the contracts verbatim | none |
| §11.1, `k = 1` Neumann route | `L = x_i∂_j − x_j∂_i` applied to the problem | `Δ(Lu) = Lf ∈ L²`; `x·∇(Lu) = x·Ṽ`, `Ṽ = LV + (rotated V) ∈ H¹`, norm `≤ C‖V‖_{H²}`; compatibility automatic; `∂_r³u` from `∂_r` of the radial equation | `‖∇u‖_{H²} ≤ C(‖f‖_{H¹} + ‖V‖_{H²})` follows from `k = 0` | none |
| §11.1, `k = 1` div–curl route | Lie derivative along rotations; `a = (−y, x, 0)` | `ℒ_X` commutes with `curl`, `div`, keeps `x·a = 0`; `Δa = ∇div a − curl curl a ∈ L²`; Check: `8π/3 = 16π/3 − 8π/3` | follows from `k = 0` | none |
| §11.1, balls `B_r`, `½ ≤ r ≤ 1` | rescaling `x ↦ rx` | `H^k` norms change by factors `r^{j−3/2}`, `0 ≤ j ≤ 2`, bounded on `[½, 1]` | `C` independent of `r` | none |
| `IsSmoothRetract` (C04, Lean docstring) | point ⊔ circle in `ℝ²`; idempotent `r` | `r∘r = r` on `U`, rank of `dr` locally constant on `N`; dimensions `0` and `1` | components are submanifolds, dimensions may differ | none |
| Layer 5, `k` | `u` continuous on connected `I × E` | image in one component | `k` well defined | none |
| Summary, local theory (C01) | against §3.5 and Lean | §3.5 "Let `d ≥ 2`"; Lean `2 ≤ finrank ℝ E` | agree | none |
| §5.3 route | inputs against `*Needs:*` | Rellich's theorem used; no owner listed | unowned in the lists | C01 |

The rows of the previous review for the untouched statements stand as in that review, of `b5ee447`.

- Source locators checked against the text this round: none new could be read (the two changed citations are under "Not verifiable").
- Library: the pin is Tau Ceti `2fd255d`; revision `34bc930` is a commit of the same history; the six Tau Ceti names of §5.1 are absent at the pin, as the README now says.
- Cross-roadmap citations resolved on main: the two contracts of YangMillsConnectionsAndCaloricGauge headed "What PDE must provide" (`gap:lp-neumann-ball`, `gap:lp-divcurl-normal-ball`), consumed by its §4.1; NoncommutativeIntegration §1.5, §1.6, §2.5 as before; no citation of PDE §1.6 or §4.5 remains.
- Dependency check: `depcheck: 51 roadmaps, 230 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` elaborates, 21 `sorry` warnings and nothing else; one `import Mathlib`, no `set_option`; the diff changes two docstrings and no statement.
- The pull request changes nothing outside the folder; title and description agree with this head (the suppliers listed no longer include PDE §1.6 and §4.5, the gaps are named, Layer 11 owns the `H²` estimates).
- The automatic checks all passed.

Overlap check: read SemilinearWaveEquations, YangMillsConnectionsAndCaloricGauge, CriticalDispersiveScattering, FourierRestrictionSpacesAndKdV, IntegrableDispersiveEquations, PDE; shared: the `L^p` Neumann and div–curl estimates on the unit ball, owner PDE by the contract of YangMillsConnectionsAndCaloricGauge, now cited here; nothing else shared.

Source independence: changed passages only: 6 passages compared with 2 sources' restatements (the contracts of YangMillsConnectionsAndCaloricGauge and the previous notes on KM95), none shared beyond formulas; largest share KS02, about 28 of about 270 source mentions, unchanged; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The headline targets are the theorems of Klainerman–Machedon (1993–95), Klainerman–Selberg (2002), Tao (2001), Tataru (2001, 2005), Shatah–Struwe (2002), Eardley–Moncrief (1982) and Bourgain–Colliander (1996); the README's consumers name the threshold theorem for energy-critical wave maps and critical Yang–Mills theory. Rests on the README and the sources read.

## Not verifiable

- KM95D, pp. 123–126 (§2.5, the added clause that the proof says the case `Q_{0i}` is the same): Project Euclid's page offers no open file.
- The erratum to KM93 (§1.4, References): the address the README now gives on Machedon's page could not be fetched through the sources service, which did not recognise it as an author's page.
- The sources listed as not verifiable in the previous review remain so.

## Source issues

- none

## For the human reviewers

- Scope: Layer 12 (the Zakharov system) uses no section of Layers 1–11 and its nonlinearity is not a null form, as the Summary now says; whether it belongs in a roadmap of geometric wave equations is yours to decide.
- Licence: the erratum to KM93 that §1.4 rests on is unpublished; the References now locate it on Machedon's page at the University of Maryland (`math.umd.edu/~matei/Errata2.pdf`); I could not read or classify it.
- Licence: Tataru 2001 and Tataru 2005 were read as preprints on the author's own page at Berkeley; the README cites the 2001 article by the pages of that preprint.
