# Review of FoliationCStarAlgebras (pull request #3408 at 31f75e6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `887bd4e`. Accepted: the generalisation of Fo6.3 from the universal cover to a free proper action of a discrete group `Γ` on a connected `B̂` is correct in each changed statement (the source fibres of `G_φ` are copies of `B̂`, the isotropy is the stabiliser `Γ_f`, `h_{G_φ}` is an isomorphism exactly for simply connected `B̂`, and neither the Morita equivalence with `C₀(P) ⋊_r Γ` nor the germ-faithfulness criterion uses simple connectivity), the new Check "Rational rotation" was recomputed and agrees with Fo6.1 and Fo6.2, and both source locators of the changed text were read at their pages. There is one small correction and one format note, neither blocking; nothing new is left for a human to decide.

## C01 — The Check "Torus" of 6.3 asserts `G_φ = Hol` without saying that `θ` is irrational, and the next Check now applies it to rational `θ`

The new Check "Rational rotation" (line 726) begins "For `θ = a/b` … the foliated torus of the previous check", so a reader takes the Check "Torus" (line 724) at a rational `θ`; there its conclusion "`G_φ = Hol = T² × ℝ`" fails, as the new Check itself computes: over the universal cover the rotation by `a/b` is not germ-faithful (`φ(b) = id`), `G_φ = Mon` has isotropy `bℤ`, and `Hol = M_φ ×_{S¹} M_φ`. The Check "Torus" is correct only for the irrational `θ` of Fo6.2, which it cites but does not restate. Writing "`θ` irrational" in the Check "Torus", and "the torus with the lines of slope `a/b` (the Check 'Rational slope' of Fo6.2)" in place of "the foliated torus of the previous check", removes the clash.

## N01 — "exactly when `B̂` is simply connected" in the second bullet of 6.3 (line 712) needs `P` nonempty

For `P = ∅` the suspension and both groupoids are empty and `h_{G_φ}` is an isomorphism for every covering; "for nonempty `P`" would make the equivalence literal. The same holds for "not germ-faithful when `Γ ≠ 1`" in the Check "Trivial action".

## Previous findings

The previous review (of the pull request that added this roadmap, at `c231df0`) had no finding; its one small correction concerned that pull request's description and does not apply to this one.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.3 setting: free proper `Γ` on connected `B̂` is a regular covering with deck group `Γ` | `Γ = 1`; `ℤ` on `ℝ`; `ℤ/b` on `ℝ/bℤ` | free action on nonempty `B̂` is faithful; connected `B̂` gives deck group exactly `Γ`; `Γ × (B̂ × P)` action free and proper through the first factor | true | none |
| 6.3 bullet 1: fibre is a complete transversal, holonomy `φ(γ)^{±1}` | path `(b,f) → (γb,f)` | end `[γb, f] = [b, φ(γ)⁻¹f]`; in the chart `f ↦ [b,f]` the germ is `φ(γ)⁻¹` at `f`; every slice projects onto `B` | true; sign as stated depends on the identification | none |
| 6.3 bullet 2: `G_φ` Hausdorff, source fibre `≅ B̂`, `h_{G_φ}` iso iff `B̂` simply connected | `[b',b,f] = [b'',b,f]`; isotropy at `[b,f]`; `Γ = ℤ/2` on `ℝ/2ℤ` | equality forces `γb = b`, so `γ = e`, `b' = b''`; isotropy `= Γ_f`, discrete; orbit `= {[b',f]}` = leaf; Fo3.3: iso iff source fibres simply connected; circle fibres: not iso | true for `P ≠ ∅` | N01 |
| 6.3 bullet 3: `G_φ` restricted to a fibre is `Γ ⋉ P` | arrows `[γb, b, f]` | `[b,f] → [γb,f] = [b, φ(γ)⁻¹f]`; one arrow per `(γ, f)`; no use of `π₁(B̂)` | true | none |
| 6.3 bullet 4: `hol_{G_φ}` iso iff germ-faithful | `γ, γ'` with equal germs at `f`; trivial `φ`; free `φ` | equal germs iff `φ(γ'γ⁻¹)` is the identity near a point; trivial `φ`, `Γ ≠ 1`: kernel `Γ`; free: injective | true; no simple connectivity used | none |
| Check "Rational rotation" | `a/b = 1/2`; general coprime `a, b ≥ 2` | `(ℝ × P)/ℤ = ((ℝ/bℤ) × P)/(ℤ/b)`; `ka/b ∉ ℤ` for `b ∤ k`: free; `dim G_φ = 3 = 2 + 2 − 1`; leaf `≅ ℝ/bℤ`; `P/Γ = S¹`; universal cover: `[x', x, f] ↦ ([x,f], x' − x)`, isotropy `bℤ` | true; agrees with Fo6.1 and the Check "Rational slope" of Fo6.2 | none |
| Check "Torus" | `θ = √2 − 1`; `θ = 1/2` | irrational: `φ(n)` free for `n ≠ 0`, `G_φ = Hol = Mon`; `θ = 1/2`: `φ(2) = id`, `G_φ ≠ Hol` | true only for irrational `θ` | C01 |
| Check "Analytic holonomy" | `φ(n) = (u ↦ 2ⁿu)` | identity near a point only for `n = 0`; leaf of `0` a circle with holonomy `ℤ` | true | none |
| Check "Trivial action" | `Γ = 1`; `Γ = ℤ/2` | `G_φ = (B̂ × B̂)/Γ × P`, `Hol = B × B × P`; kernel of `hol` the isotropy `Γ`; `Γ = 1`: equal | true for `P ≠ ∅` | N01 |
| 6.4 opening sentence and Check "Isotropy jump" | universal cover `ℝ → S¹` | `G_h = (ℝ × ℝ × ℝ)/ℤ`, source fibres `ℝ`, simply connected, so `G_h = Mon`; `(G_h)_u^u = ℤ` for `u ≤ 0` since `h(u) = u` there | agrees with the Checks of Fo3.2 and Fo3.3 that cite it | none |
| 6.3 last clause: `C*_r(V,F) ≅ K ⊗ (C₀(P) ⋊_r Γ)` for `dim B ≥ 1` | rational rotation, `Γ = ℤ/b` | `K ⊗ (C(ℝ/ℤ) ⋊ ℤ/b) ≅ K ⊗ C(S¹)`, as Fo6.1 gives for the fibration by closed leaves | consistent | none |

- Source locators checked against the text: 2 (Connes1994 lines 8900–8910, printed and file page 239, §4.α: free proper action, the quotient of the square by the diagonal action, the universal-cover case; Kordyukov2008 lines 242–254, Example 2.7, p. 6, universal cover only, as the README now says).
- Library declarations opened: none; the change names no library declaration.
- Cross-roadmap citations resolved on main: LieGroupoidsPoisson §G0.2 (README line 273) and §G0.3 (line 318, action and gauge groupoids); OperatorAlgebraDynamics D5–D6 unchanged. No roadmap on main cites Fo6.3.
- Untouched passages that cite the suspension groupoid were reread against the new statement: Conventions (arrows witness), the Checks of Fo3.2 and Fo3.3 on the flat shift, the summary and the scope list; each names a universal cover or a group that forces it, and none is contradicted.
- Elaboration of `TauCetiRoadmap/FoliationCStarAlgebras/Suggested.lean`: 5 `sorry` warnings (lines 101, 111, 119, 138, 219), nothing else; the file is unchanged and has no `set_option`. The worker's automatic checks all passed.
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: no layer or item removed or renumbered; the former statement `G_φ ≅ Mon` is kept as the simply connected case of the second bullet. No file outside the folder changed.
- The pull request's title and description agree with the head: one README changed, Fo6.3, its Checks, the first sentence of Fo6.4, the Fo6 examples and the Connes 1994 reference.

Overlap check: read LongitudinalIndexTheory (open), LieGroupoidsPoisson, Orbifolds, OperatorAlgebraDynamics; nothing shared. LongitudinalIndexTheory Lo5.3 consumes the suspension groupoid over a regular covering from Fo6.3 and takes the gauge groupoid from LieGroupoidsPoisson §G0.3; this roadmap owns `G_φ`.

Source independence: changed passages only: 4 passages (the setting sentence, the definition of the suspension, the second bullet on `G_φ`, the universal-cover sentence) compared with 2 sources, none shared beyond the formulas; largest share Kordyukov2008, 25 of 103 locators; arrangement not compared (no layer added, removed or reordered).

Research link: The headline targets are Connes's `C*_r(V,F)` (1982; 1994, II.8) and the Hilsum–Skandalis stability theorem (1983); the changed section's groupoid of a covering is the one Connes (1994, III.4) uses for the higher index theorem for covering spaces. Rests on the README's sources and Connes1994 as read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
