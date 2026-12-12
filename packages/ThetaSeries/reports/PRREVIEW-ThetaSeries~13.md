# Review of ThetaSeries (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 72 lines changed since `6f088b9`: accepted, with no finding. The Setting of Layer 9 now names the type that carries the form `2 Re h`, and the second Example says that its `ℂ` carries the doubled form; both were recomputed and the carrier sentence was checked against Mathlib at the pin. The description now states that ThetaSeries gains Layer 9. Two format notes of the previous review stand, none blocking; for the humans, the two sources of Layer 9 remain unread.

## N01 — The two targets of the Setting have no section id, and `L^s` is not related to the binary orthogonal sum

`(L^s)^∨ = (L^∨)^s` and `covolume (L^s) = (covolume L)^s` are asked for in the Setting of Layer 9 (line 1664), outside any `### 9.n`, so they cannot be cited by id. The Dependencies line sends the reader to Convention 17, whose orthogonal sum is binary (`ZLattice.orthSum` in `WithLp 2 (E × F)`, with `dual_orthSum` and `covolume_orthSum`, TauCeti/Algebra/Module/ZLattice/OrthSum.lean), while the Setting uses `PiLp 2` over `Fin s`. A numbered item, or a clause saying that the `PiLp` product lattice is a new construction, would help.

## N02 — The *Needs:* line of §9.2 omits two inputs of its route

The route diagonalises `Y` by a unitary matrix and then takes the transform of a product of `s` Gaussians with different coefficients `d_k` on `W^s`. The first is Mathlib's `Matrix.IsHermitian.spectral_theorem` (Mathlib/Analysis/Matrix/Spectrum.lean); the second is not §1.6 as it stands (one coefficient for the whole space) and needs either a product formula for the transform on `PiLp 2` or `GaussianFourier.integral_cexp_neg_sum_mul_add` (Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean). Naming both would complete the line.

## Previous findings

- The previous review (at `6f088b9`) had no finding; its small corrections and format notes are accounted for here.
- C01 — repaired: "As a type, `W` is a complex inner product space whose inner product is `2h`, made a real inner product space by `InnerProductSpace.rclikeToReal ℂ W`"; the Example now reads "`W = ℂ` carrying the doubled inner product `2x̄y`".
- C02 — repaired: the description now says "ThetaSeries gains Layer 9 (§§9.1–9.2): the Hermitian theta series of degree `s` … and its inversion law under `Z ↦ −Z^{-1}`", with the citing section of HermitianFormsAndLattices.
- N01 — not repaired: the Setting still asks for the dual and covolume of `L^s` without an id (written again above).
- N02 — not repaired: "*Needs:* §§1.1, 1.5, 1.6, 2.1, 2.3 and 9.1; the Setting" (written again above).

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|
| Setting, carrier sentence: complex inner product `2h`, real structure `InnerProductSpace.rclikeToReal ℂ W`, real part `2 Re h` | general `W` (Lean probe); `x = y` | probe: real inner `= re ⟪x, y⟫_ℂ` closes by `real_inner_eq_re_inner`; so `⟪x,y⟫_ℝ = 2 Re h`, `‖x‖² = 2h(x,x)`; with `h` itself: `Re h` | true | none |
| Example, parenthesis: on Mathlib's `ℂ`, `ℤ[i]` is self-dual with covolume `1` | `Re(x̄y)`, basis `1, i` | Gram matrix identity: dual `ℤ[i]`, covolume `1` | true | none |
| Example: with `2x̄y`, `L^∨ = ½ℤ[i]`, covolume `2`; §9.2 at `z = i` | Gram `2·I₂`; `z = i` | covolume `√det = 2`; `∑e^{-2πm²} = 1.0037348855 = 2^{-1/2}∑e^{-πm²/2}`; squares `1.0074837203` both sides | true | none |
| §9.1 (seeded; rests on the changed Setting), `s = 1` | `x ∈ W` | `e(h(x,x)z) = exp(πi‖x‖²z)` under the named carrier, modulus `exp(−π‖x‖² Im z)`: the §3.1 bound | true | none |
| `exists_modularForm_coe_eq_thetaSeries` (the one Lean statement whose text differs from `6f088b9`, as on `main`) | elaboration | `TauCeti.modFormCharSpace` is the definition of TauCeti/NumberTheory/ModularForms/DiamondOperators.lean; type unchanged | elaborates | none |

The rows of the previous review for untouched statements stand as in the previous review, of `6f088b9`.

- Change read: two hunks of the README (the Setting and the second Example of Layer 9). The lines of `PROGRESS.md`, `STATUS.md` and `Suggested.lean` that differ from `6f088b9` are those of `main`: against `main` the folder differs in `README.md` only (94 insertions, 8 deletions), no heading removed, no layer added, removed or reordered since `6f088b9`.
- Seeded sample: of its fifteen targets only §9.1 lies in or depends on changed text; it carries no source locator. Source locators checked against the text: 0 (the changed passages add none).
- Library declarations opened at the pin: Mathlib 3 (`Inner.rclikeToReal`, `InnerProductSpace.rclikeToReal`, `real_inner_eq_re_inner`, Mathlib/Analysis/InnerProductSpace/Basic.lean); Tau Ceti 1 (`TauCeti.modFormCharSpace`).
- Cross-roadmap citations: the changed passages cite no other roadmap, so there is no citation table. The one roadmap citing Layer 9, HermitianFormsAndLattices 7.1 (its *Corollary of:* line and its supplier list), still quotes 9A and 9B as this head states them, for `F = ℚ`.
- Overlap check: read HalfIntegralWeightModularForms, LatticePackingsAndPerfectForms, OrthogonalTamagawaAndLatticeMass, IntegralLattices; nothing shared (the change adds no object). The other open pull request touching this folder merges cleanly with this one; no id cited here is dropped by an open pull request and this one drops none.
- Dependency check: `depcheck: 38 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier.
- Automatic checks: all passed. `Suggested.lean` elaborates with 10 `sorry` warnings and nothing else. No file outside `TauCetiRoadmap/` differs from the merge base.
- Description read against the head: its sentence on ThetaSeries (Layer 9, convergence and holomorphy, the inversion law, the citation from HermitianFormsAndLattices 7.1 for `F = ℚ`) agrees with the folder; nothing contradicts it.

Source independence: changed passages only; 2 passages compared with 0 sources, since the changed text cites none and neither work Layer 9 cites (Cohen–Resnikoff 1978, Resnikoff 1975) could be read; largest share of the README's locators: Ebeling, 6 of the body's citations, all in untouched text; contents not compared again (no layer added, removed or reordered).

Research link: Layer 9 states the functional equation of the Hermitian theta function of Cohen and Resnikoff (1978), the analytic input to Hermitian modular forms of degree `s`; HermitianFormsAndLattices 7.1 uses it. Layers 6–7 are the Hecke–Schoeneberg theory (Schoeneberg 1974; Ebeling 2013). Rests on the README's references and overview.

## Not verifiable

- Cohen–Resnikoff 1978, formulas (2)–(4) and (3), p. 330 (§9.2, untouched by this change): not read, as in the previous review; not searched again.
- Resnikoff 1975, Theorem 2.2 (§9.2): resolves only to a paywalled page.
- Ebeling, *Lattices and Codes*: table of contents not read.

## Source issues

- none

## For the human reviewers

- Not tested: neither source of Layer 9 was readable (Cohen–Resnikoff 1978 on an unclassified publisher host, Resnikoff 1975 paywalled), so the wording of §9.2 and its three locators were checked by computation only, not against the texts.
- The two recorded decisions for this pull request do not bear on this folder: nothing leaves ThetaSeries, and HermitianFormsAndLattices 7.1 keeps its statement while citing Layer 9.
