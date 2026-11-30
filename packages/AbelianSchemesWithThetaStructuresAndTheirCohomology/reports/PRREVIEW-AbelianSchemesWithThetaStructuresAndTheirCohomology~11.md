# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3298 at 1baa1ad)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 87 lines changed since `9b3fcb6`: the conditions on `h_J` in 10.1 (a), and the Hodge–Tate statement of 9.8 (c), 10.11 (c) and 10.12, now tied to the base embedding `Φ_{v₀}` through the local data of GaloisRepresentationsOfUnitaryEigenforms §1.3. Both were recomputed and hold; 9.8 (c) agrees with the formal statement it cites, and 10.1 (a) with the conditions of PELModuli §§M0.5, M5.5. No finding, so this folder is accepted; no small correction and one format note (carried over), not blocking. For the humans: the scope of [ShortProof], as before.

## N01 — Ragged line breaks remain in untouched passages: "integral lattice whose dual" alone on line 527, "this section give the / unitary data of" on lines 693–694, "is," alone on line 2219, and "`X_β` be the set of reflections" on line 2272

## Previous findings

The previous review, of `9b3fcb6`, had no finding; its two small corrections and its format note are accounted for here.

- C01 — repaired: the description now reads "gains six suppliers, all on main … The sixth, PELModuli, it named before only in its Summary and in remarks, never as a need", with the sections of 10.1–10.3, 10.6 and the six further sections of AbelianSchemesAndArithmeticModuli, as the *Needs:* lines have them.
- C02 — repaired: the description now reads "Its Hecke algebra maps onto the double-coset ring, compatibly with the actions on invariants (10.5)" and "inject with open and closed image into the double coset spaces" (10.2).
- N01 — not repaired: the four ragged passages stand, now at lines 527, 693–694, 2219 and 2272 (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.1 (a): `h_J(z̄) = h_J(z)^*` for `ψ_β` | general: `Φ_v(ξ) = √−1·t_v`, `t_v > 0`; `z = a + b√−1` | `ψ_β(Ay, y′) = 2Re(√−1·t·(A†y′)ᴴβy)`, `A†` the `β`-adjoint; `(a + b√−1·J)† = a − b√−1·J` as `(βJ)ᴴ = βJ`; at `v ≠ v₀`: `z̄` | holds | none |
| 10.1 (a): `h_J(z)` multiplies `ψ_β` by `|z|²`; symmetry and positivity | `E` imaginary quadratic, `n = 2`, `β = J = diag(1, −1)`; `n = 1`, `J = 1` | `h_J(z) = diag(z, z̄)`, `h_J(z)^* = diag(z̄, z)`, product `|z|²`; `ψ_β(y, h_J(√−1)y) = 2t(|y₁|² + |y₂|²)`; wrong model `h = √−1`: `2t(|y₁|² − |y₂|²)`, indefinite | holds; the wrong model is excluded by positivity | none |
| 10.1 (a) against PELModuli §§M0.5, M5.5 | conditions (1), (2) of §M0.5 with `⟨·,·⟩ = 2π√−1·ψ_β`; `h(√−1)` of §M5.5 | (1) is `ψ_β(h(z)y, y′) = ψ_β(y, h(z̄)y′)`; (2) is `2π·ψ_β(y, h(√−1)y′)` symmetric positive; `(r, s) = (1, n − 1)` gives `diag(√−1, −√−1·1_{n−1})` | agrees | none |
| 9.8 (c) (sampled) against [ShortProof] `New.Variety.Model.exists_galois_rep` | the jump function of the formal statement | formal: `J` at `τ = algebraMap E ℂ`, `0` elsewhere, relation "occurs", over all local data and `g`, at `ι_ℓ⁻¹∘g⁻¹∘e|_E`; README: the same | agrees | none |
| 9.8 (c): which `(A, g)` the condition selects | `E` imaginary quadratic; `ℓ` split, `ℓ` inert | split: `E_w = ℚ_ℓ`, `g⁻¹∘e|_E = e|_E`: all `g` at the places over one of `w, w̄`, none over the other; inert: the `g` fixing `E_w`, index 2 | consistent | none |
| 10.11 (c): the action on `W_γ`, and the multiplicities | `ρ_L = ℚ_ℓ(−h)`, `L = ℚ_ℓ`; `ρ_L = ℚ_ℓ(1)` | `W_γ = ℂ_ℓ(−h)`, `D_γ = D_A`; jump equation `χ^{−h}f = χ^{−u}·s(f)` solvable only for `u = h`: jump `1` at `h`, weight `h` (cyclotomic `−1`), `−h` (cyclotomic `+1`); cyclotomic: jump `−1` | agrees with §7.3 (b) of CrystallineRepresentationsAndKisinModules | none |
| 10.11 proof route: independence of `(e, j, g)` | `(g⁻¹∘e, g⁻¹jg, 1)`; `(e∘d, j(d·d⁻¹))`, `d ∈ D_A` | first: `j′(s)e′(x) = g⁻¹e(sx) = e′(sx)`, `f′ = g⁻¹∘f` has `χ(g⁻¹j(s)g) = χ(j(s))`; second: `f′ = f∘ρ(d)` satisfies the equation for `j(dsd⁻¹)`; `d = e⁻¹∘e′` exists as `Ω` is algebraic over `ℚ` | holds | none |
| 10.12 (a), (b) restated through `W_γ` | read against 10.11 (c) and its converse | (a): occurrence of `ℂ_ℓ(−h)` in `W_γ` for the `(e, j, g)` over `Φ_{v₀}`; (b): the same as hypothesis, turned into 9.8 (c) by the multiplicity statement of 10.11 (c) | consistent | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `9b3fcb6`.

- Change since the previous review: 87 lines of `README.md` (61 insertions, 26 deletions) in the Summary, 9.8, 10.1, 10.11, 10.12 and one line of "Results taken from other roadmaps"; `Suggested.lean` unchanged; no layer or heading added, removed or renamed.
- Seeded sample: 9.8 and 10.1 fall in the changed passages and were checked (rows above); the other thirteen sampled sections are untouched. Source locators checked this round: 2, both in [ShortProof] (`Lib/Shimura/Eigenspace`, `New.Variety.Model.exists_galois_rep`; `Lib/GaloisRep/Main/LocalConditions`, `New.GaloisRep.JumpsRelAt`).
- Cross-roadmap citations resolved this round: 9. At this head: GaloisRepresentationsOfUnitaryEigenforms §1.3 (local data, jumps, "every member occurs"), CrystallineRepresentationsAndKisinModules §3.1, §7.2 (d), §7.3 (b)–(d), §7.4 (b), (c), IdelicReciprocityCountsAndCyclotomicClassGroups (`Ω` an algebraic closure of `ℚ`); on main: PELModuli §M0.5, §M5.5. Each says what the README takes from it.
- Pull request's text: title and the bullets on this roadmap read against the head; the supplier bullet agrees with the *Needs:* lines (six suppliers; §§A2.4, A3.6, A3.7, A4.1 in 10.3; §§A0.1, A5.1 in 10.4). The change adds §1.3 of GaloisRepresentationsOfUnitaryEigenforms, a supplier section already cited by 9.8, to the *Needs:* line of 10.11: nothing the description must state.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 46; the file and the elaborated type of its one theorem are as in the previous review.
- Automatic checks: all passed in the worker's run; run again here, every text check is at 0.

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms; nothing shared: local data and jumps are owned by GaloisRepresentationsOfUnitaryEigenforms §1.3 and cited by 9.8 and 10.11, unitary PEL data by PELModuli §M5.5 and cited by 10.1.

Source independence: changed passages only. 2 passages compared with 1 source ([ShortProof], the docstrings at the two locators above), none shared beyond the formula `ι_ℓ⁻¹∘g⁻¹∘e`; largest share [ShortProof], one closing line per route section, none in Layer 10; arrangement not compared again (no layer added, removed or reordered).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, the subject of Harris–Taylor (2001), and Layer 10 compares them with PEL moduli and étale cohomology. This rests on the README's Origins of 8.3 and 9.8.

## Not verifiable

- The part of the description after the point where the quoted text is cut (after the bullet on SecondMomentsOfPoincareSeries's suppliers) was not read.
- The description's statements about the 21 other folders were read only where they name this roadmap.
- Mumford (1966) and Shimura (1971), as in the previous reviews: not read; no changed passage cites them.

Automatic checks set aside as false positives: a run of the checks without the list of the pull request's own folders reports the 25 files of the sibling roadmaps of the family as changes outside the folder; they are the pull request's own folders.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the copy of [ShortProof] read here carries an Apache 2.0 licence file at its root; whether that covers the declaration names and file paths that close every route section is for a human to read.
- Not tested: [ShortProof], the source with the largest share of locators, was read only at the two locators of 9.8 (c); its other closing lines are untouched by the change, and none occurs in Layer 10.
