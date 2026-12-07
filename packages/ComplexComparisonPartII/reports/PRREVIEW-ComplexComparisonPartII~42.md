# Review of ComplexComparisonPartII (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `f141f54`. I checked the one changed passage, the *Needs:* line of `CurrentCalculus` in C5.4. It now sends the distributional operator action to ComplexKahlerGeometry 5.11 (K5a.DistributionalAction), which this pull request adds, and keeps the test and distribution carriers, density bundle, comparisons and gluing with K5a's 5.1. Both sections state what they are cited for, the operator action gives the current sign that `CurrentCalculus` uses, and no supply edge is upward or cyclic. There is no finding. One small correction carries the previous review's point about C3.2d.3 into untouched text; it is for a separate pull request and does not block. Nothing is left for a human to decide.

## C01 — Untouched text: C3.2d.3 (README line 1714) cites a DVR criterion that assumes a locally Noetherian target, but C3.2d.3 has no Noetherian hypothesis

An implementer who follows "SchemeAndStackFoundations §1.20 (properness from DVR lifts)" finds `IsProperStack.ofDVRLifting`. It is stated for `f : X → Y` with "`Y` is locally Noetherian, `f` is separated and of finite type", and its Noetherian reduction is from valuation rings to DVR tests over that Noetherian `Y` (SchemeAndStackFoundations, §1.20, README lines 3735–3739 at this head). C3.2d.3 would apply it to the diagonal `P → P ×_B P` over an arbitrary base `B` (proper, flat, finitely presented `X → B`). For `B = Spec k[x₁, x₂, …]`, `P ×_B P` is not locally Noetherian. SchemeAndStackFoundations states no other valuative criterion for spaces over non-Noetherian bases (only the perfect one, `perfect_valuative_criterion`), so for such a `B` the line names nothing that closes the step.

The statement is not affected (Stacks, Lemma 99.11.9). Adding SchemeAndStackFoundations §0.9 (`noetherian_approximation`, `finite_presentation_limits`) to the line, with the words "reduction to a Noetherian base", would close the gap. This is the previous review's C01, still unrepaired. It lies outside the change, so it belongs to a separate pull request.

## Previous review's remarks

- C01 (C3.2d.3 *Needs:* line): not repaired. It is untouched text that the change does not affect, so it is carried over as C01 above.
- N01 (the C7.9 sentence "Given the continuity of evaluation, both are Hilbert-space theory"): does not apply. Layer C7 is not in this head, which is `main`'s text plus the 3-line change; that passage belongs to another open pull request's text of this roadmap.
- The previous review raised no findings.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| `CurrentCalculus`, `(dT)(η) = (−1)^{k+1}T(dη)` via 5.11's transpose (the changed citation) | `M = ℂ`, `k = 0`, `α = f`, `η` a test 1-form; `k = 1`, `η` a test function | Stokes gives `∫df∧η = −∫f dη = (−1)^1 T_f(dη)` and `∫dα∧η = +∫α∧dη = (−1)^2 T_α(dη)`; matches `d^t = (−1)^{k+1}d` under wedge pairing | holds |
| Check of C5.4: chart derivative is Mathlib's negative transpose | `T = δ₀` on `ℝ`, `v = 1` | `Distribution.lineDerivCLM_apply` (Mathlib `Analysis/Distribution/Distribution.lean`): `−T(∂_v f)`, so `−f′(0)`; transpose of `∂_v` by parts: `−∂_v`, so `−f′(0)` | holds |
| K5a items kept in the changed line | ComplexKahlerGeometry 5.1 at this head | `BundleTest`, `BundleDistribution`, `DensityBundle`, complex extension of real tests, frame/chart/restriction/gluing comparisons: all in 5.1; operator action only in 5.11 | citation correct |
| ComplexKahlerGeometry 5.11 (K5a.DistributionalAction), cited | heading and *Needs:* at this head | constructs the action on 5.1's distributions by bilinear transpose on `E*⊗density` tests; needs 5.1 and PseudodifferentialOperators P1.0 only | states what is cited |
| `CurrentCalculus`, `d[Z] = (−1)^{2n−dim_ℝ Z+1}[∂Z]` (demailly-agbook I (2.7), p. 15) | `Z` the closed unit disc in `ℂ`: `m = 2`, `p = 2` | README sign `(−1)^1 = −1`; direct: `d[Z](u) = (−1)^{0+1}∫_Z du = −∫_{∂Z}u`; Demailly `(−1)^{m−p+1} = −1` | holds |
| Supply direction of the changed line | ComplexComparisonPartII (order 44) ← ComplexKahlerGeometry 5.11 ← PseudodifferentialOperators P1.0 (order 16) | all three on `main`; P1.0 consumes only 5.1's density bundle; no edge back to this roadmap | no cycle |
| C3.2d.3 *Needs:* §1.20 (C01) | `B = Spec k[x₁, x₂, …]`, diagonal `P → P ×_B P` | criterion needs `Y` locally Noetherian; `P ×_B P` over `B` is not; §0.9 gives the reduction | C01 |
| `montelTheorem` (unchanged) | `E = ℂ`, `f_n = zⁿ`; `Ω` = unit disc, then `Ω = ℂ` | disc: `|zⁿ| ≤ 1`, limit `0` locally uniformly; `ℂ`: bound on `|z| ≤ 2` needs `C ≥ 2ⁿ` for all `n`, hypothesis fails | consistent |
| `schwartzFiniteness` (unchanged) | `E = F = ℂ`, `g = id`, `h = −id` | `h` compact; `g + h = 0`; range `{0}` closed; quotient `ℂ`, dimension 1 | holds |
| `holomorphicPoincare` (unchanged) | `M = ℂ*`, `k = 0`, `α = dz/z` | type `(1,0)`, `∂̄α = 0`, `dα = 0`; no global primitive, local primitive a branch of `log z` | stalkwise form holds |
| `nonempty_sheafSingularComparison` (unchanged) | `T = S¹`, `A = ℤ`, `q = 0, 1, 2` | sheaf: `ℤ, ℤ, 0`; singular: `ℤ, ℤ, 0` | holds |

- The diff is 3 lines of the README: one *Needs:* line of C5.4 `CurrentCalculus` (lines 2970–2972). `Suggested.lean` is unchanged, and no layer, heading or declaration is added, removed or retitled.
- Seeded sample: only `CurrentCalculus` falls in the changed passage. I checked its locators against demailly-agbook: I §2.A–B, pp. 13–16 (lines 497–648, (2.6) and (2.7)); I §2.D.3, p. 19 (line 818); I (3.20), p. 25 (line 1095); III (1.1)–(1.14), pp. 129–133 (§1 opens on p. 129, (1.1) is on p. 130); (1.21)–(1.22), pp. 135–136; (2.2)–(2.3) with proof, pp. 138–140 (lines 6444–6977). All as stated. The other 14 targets lie outside the changed passages.
- Library declarations opened at the pin: `Distribution.lineDerivCLM` and `lineDerivCLM_apply` (Mathlib `Analysis/Distribution/Distribution.lean`).
- Cross-roadmap citations resolved: ComplexKahlerGeometry 5.1 and 5.11 at this head; SchemeAndStackFoundations §§0.9 and 1.20 at this head (for C01). Elsewhere, the README's "K5a's operator action" (lines 2932–2933, 2981, 4765) stays true, since 5.11 carries a K5a label and 5.1 points to it.
- Dependency check: `depcheck: 51 roadmaps, 253 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: four `sorry` warnings and nothing else. Elaborated signatures: unchanged from `main`, with no dropped binder.
- No file outside the pull request's own roadmap folders is changed.
- Pull request text: this folder's change falls under "a citation follows the material it uses to its new number". It matches the new ComplexKahlerGeometry §5.11 entry, and nothing in the description is contradicted for this folder. The downstream-use check was not run, as it belongs to a full review.

Overlap check: read ComplexKahlerGeometry (this head, Layer 5), Hyperfunctions (`main`, §2.0c and scope) and EtaleCohomologyFoundations (`main`, scope). The operator action on bundle distributions belongs to ComplexKahlerGeometry 5.11, and this roadmap consumes it. Hyperfunctions §2.0c's compact currents are a different carrier, compared with ComplexKahlerGeometry §5.3, not with this roadmap's currents. Nothing else is shared with the changed passage. Open pull requests that change this roadmap merge cleanly with this one inside the folder; no cited id is dropped, and no id of this roadmap is dropped.

Source independence: changed passages only. I compared 2 passages (the changed *Needs:* line and the `CurrentCalculus` paragraph it closes) with 1 source (demailly-agbook); nothing is shared beyond forced formulas. The largest share is demailly-agbook, about 39 citations in the layers by a rough count. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: The roadmap proves the classical comparison theorems that algebraic and arithmetic geometry rest on: Serre's GAGA (1956) in Grothendieck's relative form, Grothendieck's algebraic de Rham theorem (1966), Riemann existence (SGA 1 XII) and Artin's comparison (SGA 4 XI, XVI), consumed by LefschetzPencilsAndVanishingCycles and MotivesAndAlgebraicCycles. This rests on the README's overview and references.

## Not verifiable

- none for the changed passage.

## Source issues

- none

## For the human reviewers

- none
