# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #3298 at c985849)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 36 lines changed since `7660caf`, with the title and description read against this head. The three repairs in the folder are correct: the determinant exponents in the closing paragraph of 9.9 now agree with the Fock datum of 8.1 and with WeilRepresentationsOnBanachSpacesOfData §2.4 (b) and §6.2 (b) (recomputed below), 9.4 cites the general projector theorem it is a case of, and the docstring of `Suggested.lean` names the Layer 9 comparisons as not statable. One small correction (the description still does not name the suppliers this roadmap gains) and two format notes remain, none blocking. The two points left for the human reviewers are unchanged.

## C01 — The description names no supplier that this roadmap gains, although Layer 9 adds eight

The description has a bullet "X gains N suppliers" for most roadmaps of the family and none for this one, so a reader cannot tell from it which roadmaps on `main` this revision makes HolomorphicDiscreteSeriesOfUnitaryGroups depend on. The *Needs:* lines of Layer 9 name, all on `main`: AutomorphicFormsOnReductiveGroups §§2.1, 2.2, 2.4 (9.3); VonNeumannAlgebras Layer 9 (9.3, 9.5); EndoscopicTransferAndUnitaryTraceComparison §2.3 (9.5); RepresentationTheory/LieGroups §§8.3, 8.5, 8.6 and AutomorphicBundles §§0.5, 0.8 (9.8); DiscreteSeriesCoefficientsAndAutomorphicMetrics §§2.4a (b), 6.8, 8.3 (9.3, 9.5, 9.8), which the README on `main` names only in remarks and Origin lines. Within the pull request, 9.9 also needs WeilRepresentationsOnBanachSpacesOfData §§10.3, 10.7 (d) and 9.4 refers to AdelicUnitaryGroupsAndAlgebraicModularForms §8.5; and 9.4 now names RowTowerAndRallisIdentities §5.2a, without using it.

A bullet of the same form as the others would be right, for example: "HolomorphicDiscreteSeriesOfUnitaryGroups gains five suppliers, all on main and named only by its Layer 9: AutomorphicFormsOnReductiveGroups (§§2.1, 2.2, 2.4), VonNeumannAlgebras (Layer 9), EndoscopicTransferAndUnitaryTraceComparison (§2.3), RepresentationTheory/LieGroups (§§8.3, 8.5, 8.6) and AutomorphicBundles (§§0.5, 0.8); Layer 9 also needs DiscreteSeriesCoefficientsAndAutomorphicMetrics (§§2.4a, 6.8, 8.3), named before on no *Needs:* line, and the sections this pull request adds to WeilRepresentationsOnBanachSpacesOfData (§§10.3, 10.7 (d)); its 9.4 names RowTowerAndRallisIdentities §5.2a, of which it is a case, without using it."

## N01 — The overview's list of what Layer 9 cites (lines 71–73) and the section "Results taken from other roadmaps" omit DiscreteSeriesCoefficientsAndAutomorphicMetrics (§2.4a (b) for 9.3 (e), §8.3 for 9.5, §6.8 for 9.8); the second list also omits WeilRepresentationsOnBanachSpacesOfData §§10.3, 10.7 (d) (9.9) and, since this change, RowTowerAndRallisIdentities §5.2a (compared with 9.4).

## N02 — The *Needs:* line of 9.4 (line 2286) omits 5.3: its proof route writes `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which uses `c_λ(1) = 1` and `c_λ(x⁻¹) = conj c_λ(x)` (5.3 (a), (c)).

## Previous findings

The review of `7660caf` had no finding (R); its small corrections and format notes are accounted for here.

- C01 (9.9 exponents) — repaired: "When `σ = 1`, the pair of … §2.4 (b) with exponents `γ` and `γ′ − |R|` is an oscillator pair for `T`"; twists `det^γ`, `det^{γ′−|R|}`; weights `γ`, `|R| − γ′`.
- C02 (docstring of `Suggested.lean`) — repaired: a fifth bullet lists the comparisons 9.3–9.5, 9.7, 9.9, and a closing sentence says they need `U(J)`, `c_λ` and the discrete series `π_λ`, "which neither pinned library has".
- C03 (suppliers in the description) — not repaired: the description still has no bullet for this roadmap's new suppliers; written again as C01.
- C04 (RowTowerAndRallisIdentities §5.2a) — repaired: "The first statement of (a), with the surjectivity in (b), is the case `σ = π_λ`, `w = υ_λ` of RowTowerAndRallisIdentities §5.2a … proved here from 6.1 (a) and 9.3 without Godement's theorem."
- N01 (lists of cited roadmaps) — not repaired: written again as N01.
- N02 (*Needs:* of 9.4) — not repaired: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 9.9 closing: column action on `E_aa` | `η = 1` (`A = z`, `B = ∂`); `η = −1` (`A = −∂`, `B = z`) | `∂z = z∂ + 1`; `z(−∂) = (−∂)z + 1`; so 8.1 (b) gives `−Σ_r A_{ra}B_{ra} + γ′ − |R|` | holds |
| 9.9 closing: §2.4 (b) pair with exponents `(γ, γ′ − |R|)` is a pair for `T`, `σ = 1` | diagonal, off-diagonal, rows | §2.4 (b): `π′`: `−Σ_r A_{rb}B_{ra} + (γ′−|R|)δ_ab`; 8.1 (b), `a ≠ b`, `s′ = 1`: `−Σ_r B_{ra}A_{rb}` (commute); rows `Σ_c A_{ac}B_{bc} + γδ_ab`, `s = 1` | equal |
| 9.9 closing: need for `σ = 1` | `σ = −1` | §2.4 (b) has `η = ε_rε′_c`; 8.1 (a) has `η = σε_rε′_c`: they differ unless `σ = 1` | hypothesis needed, stated |
| 9.9 closing: weights at an infinite place | Weil §6.2 (b) | `ω_∞ = det(y)^{γ_w}det(x)^{−γ′_w}ω(z ↦ yzx⁻¹)`; `−γ′_w = γ′ − |R|` ⇒ weight `|R| − γ′`; first weight `γ` | holds |
| 9.9 closing against 8.2 (a) | rows `T`, `|R| = n′`, weights `γ, γ′` | column shift `γ′_T = |R| − γ′_w = n′ − γ′`, as 8.2 (a) states | consistent |
| 9.4 new sentence against RowTowerAndRallisIdentities §5.2a (on `main`) | `σ = π_λ`, `w = υ_λ` | §5.2a: `e_σ = d(σ)·conj⟨w, σ(g)w⟩ ∈ L¹` ⇒ `ρ(e_σ)` projects onto closure of `{T(w)}`; `e_λ = deg_λ·conj c_λ`, integrable (5.4 (c)); §5.2a's route uses Godement, 9.4's uses 6.1 (a) | case as stated |
| Docstring of `Suggested.lean`: Layer 9 not statable | pinned Mathlib and Tau Ceti searched for discrete series | only hits: discrete series of finite `GL₂` (character tables) in Tau Ceti; no `U(p, q)`, no `π_λ` | claim true |
| Headline 6.2 (a), `integral_mul_translate_eq_zero_of_idempotent_kernel` (statement unchanged) | elaborated signature read | binders `G`, Haar `μ`, `e`, `H`, `ℓ`, `D`, `f` all present; conclusion `∫ e g * f (x * g) = 0` not among hypotheses | matches 6.2 (a) |

The rows of the previous review, of `7660caf`, stand for the untouched statements.

- Source locators checked against the text: 0; the changed passages carry none, and no target of the seeded sample (1.6, 2.6, 3.1–3.3, 3.5, 4.1, 4.4, 5.5, 7.1, 8.2, 8.3, 9.3, 9.6, 9.7) falls in them. 8.2 (a) was recomputed against the changed paragraph (row above).
- Library declarations: the changed text names none; the docstring's claim was checked by search of both pinned libraries.
- Cross-roadmap citations resolved: RowTowerAndRallisIdentities §5.2a on `main` (title and statement as cited); WeilRepresentationsOnBanachSpacesOfData §§2.4 (b), 6.2 (b), 10.3, 10.7 at this head. RowTowerAndRallisIdentities does not cite this roadmap, and 9.4 does not use it: no new edge.
- Elaboration: `lake env lean` on `Suggested.lean`: one warning, `declaration uses sorry` at 61:8. No declaration changed, so no tactic probe was repeated.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`.
- Automatic checks: all passed on this head.
- Title and description read in full against the head: the Layer 9 bullets (9.1–9.10), "22 roadmaps", the sentence on the five `Suggested.lean` docstrings (9.3–9.5, 9.7, 9.9) and the SecondMoments 3.1 correction (9.3 (d), (e)) agree with the head; the one gap is C01.
- Record: 0 headings removed, 0 layer ids changed against the merge base; the diff adds no layer.

Overlap check: read DiscreteSeriesCoefficientsAndAutomorphicMetrics, ThetaKernelsForUnitaryDualPairs, BesselPoincareSeriesAndGramBounds, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, PairsOfFramesAtOnePlace, SecondMomentsOfPoincareSeries, RemainingAndMainTermsOfSecondMoments (as in the previous review; the change bears only on the fifth). RowTowerAndRallisIdentities §5.2a owns the projector of an integrable discrete series in general; 9.4 (a), (b) is its case for `π_λ`, proved independently, and now says so. No object has two owners.

Source independence: changed passages only; 3 changed passages compared with the 2 roadmap sections they cite (RowTowerAndRallisIdentities §5.2a, WeilRepresentationsOnBanachSpacesOfData §2.4 (b)), none shared; they cite no published source. Largest share of pointers `[ShortProof]`, as in the previous review; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 9 identifies Flensted-Jensen's `c_λ` (Flensted-Jensen 1980; Sun 2007) with the lowest-`K`-type coefficient of Harish-Chandra's discrete series of `U(p, q)`, with its formal degree and character (Harish-Chandra 1966), the cusp condition (Godement 1947; Wallach 1988) and the theta correspondence of discrete series (Li 1990); it rests on the README's Origin lines.

## Not verifiable

- The published sources on Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Weil 1965, Knapp 1986, Wallach 1988, Godement 1947, Li 1990) were not readable legally at the previous review; the changed passages cite none of them, and they were not sought again.

## Source issues

- none

## For the human reviewers

- Not tested: the published sources of Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Godement 1947, Li 1990, Weil 1965) could not be read legally, so wording and arrangement were not compared with them.
- Scope: the README's opening (lines 3–6) states a route to the Riemann hypothesis for Dirichlet L-functions following `[ShortProof]`, a formal development in a GitHub repository (References). Layer 9 compares that route's objects with refereed theory.
