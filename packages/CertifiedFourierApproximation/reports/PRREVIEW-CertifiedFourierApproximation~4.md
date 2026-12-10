# Review of CertifiedFourierApproximation (pull request #4975 at 112fa41)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 2 lines changed since `cd0b686`: the change deletes the duplicated sentence on norm conventions in 3.2, which was the previous review's only remark, and the sentence that remains still fixes the norms (sup norm on vectors, induced row-sum norm on matrices), so no statement changes. There are no small corrections and no format notes. One question of scope is left to the human reviewers.

## Previous findings

The previous report had no finding (R); its one format note is accounted for here.

- N01 — repaired: 3.2 now reads "Supply exact approximations A₀,b₀,R,c̃ and nonnegative bounds a,β,η₀,δ₀,s in the complex infinity vector and induced row-sum matrix norms"; the conventions are given once.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.2 / `coefficient_enclosure_of_approximate_system` (the changed passage introduces its hypotheses) | `n` a point, `A₀ = R = 1`, `b₀ = 1`, `a = β = 1/2`: (i) `A = b = 3/2`, `c = 1`, `c₀ = 0`; (ii) same with `c₀ = 1`; (iii) boundary `A = b = 2`, `a = β = 1`, `c = c₀ = 1` | (i) `η = 1/2`, `|1−RA| = 1/2`; `δ₀ = 1`, `δ = 3/2`, `|R(b−Ac₀)| = 3/2`; `|c−c₀| = 1 ≤ 3`. (ii) `δ₀ = 0`, `δ = 1`, `0 ≤ 2`. (iii) `η = 1 = |1−RA|`: no enclosure claimed | holds; both first bounds attained in (i); the Check of 3.2 on `η ≥ 1` agrees with (iii) | none |
| 3.2, norm conventions after the deletion | the sentence left at this head; the Lean norms | README: "complex infinity vector and induced row-sum matrix norms"; Lean file opens `Matrix.Norms.Operator` (row-sum), `‖c − c₀‖` on `n → 𝕜` is the sup norm | conventions still stated once and equal to the Lean's | none |

The rows for the untouched statements stand as in the previous review, of `cd0b686`; the diff changes no Lean statement (`Suggested.lean` is byte-identical).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | IntervalArithmeticAndVerifiedEnclosures §5.1 | yes, on main ("5.1 Norm and spectral tests") | yes | residual bound for `‖I − RA‖ < 1` in an induced norm and its row-sum matrix form, with the remark that the norm must be compatible with the vector norm, as 3.2 says |

- Source locators checked against the text: 0 new; the diff adds no locator and removes none.
- Library declarations opened at the pin: 2 (Tau Ceti `Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one`, `[SeminormedRing α]`, rectangular; `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`, `[NormedField 𝕜]`, square; both in `TauCeti/Analysis/Matrix/ApproximateInverse.lean`), as 3.2 uses them.
- Cross-roadmap citations resolved on main: 1 (the row above); the others are untouched.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates, four `sorry` warnings only; no `set_option`, no sorried data. The four elaborated signatures were compared with the README statements and are those of `cd0b686`.
- Pull request text: read against this head; nothing contradicted. It adds a new roadmap with four `Suggested.lean` statements, and its first sentence (the duplicated norm-convention sentence removed, hypotheses, formulas and `Suggested.lean` unchanged) is what the diff shows.
- Seeded sample: of its nine targets only 3.2 lies in the changed passage; no locator of 3.2 changed.

Overlap check: read CertifiedModularFunctionComputation, ExponentialRieszBasesAndKadec, ModularCovariantDifferentialEquations, FastAndNonequispacedFourierTransforms, IntervalArithmeticAndVerifiedEnclosures (scopes as in the previous review; the diff changes no ownership); the aliasing identity is owned by FastAndNonequispacedFourierTransforms §5.1 and the residual theorem by IntervalArithmeticAndVerifiedEnclosures §5.1, both cited here; nothing else shared.

Source independence: changed passages only; the change deletes one sentence and adds no text, so 0 passages were compared with 0 sources; largest share DLMF, 3 of 5 locators; no layer added, removed or reordered, so the contents were not compared again (independent in the earlier full review).

Research link: Layer 3 is a conditional form of the residual enclosure of Rump 2010, Theorem 10.2; Layers 1–2 give the tail and sampling bounds that the open roadmap CertifiedModularFunctionComputation uses for certified Fourier collocation of modular functions. Rests on the README's references and that roadmap's text.

## Not verifiable

- Serre, *A Course in Arithmetic*, Chapter VII §3.2: no legal copy; untouched by this change, and no target rests on it.
- The description's statement that hosted CI passed at this head: not checked (the elaboration was run locally instead, and succeeds).

## Source issues

- **Gap** in Rump2010 at Theorem 10.2, p. 339: the source says the bound holds when the defect has norm below one in some matrix norm; it should be a matrix norm compatible with the vector norm of the error; affects nothing.

## For the human reviewers

- **Scope.** The README calls its bounds "explicit elementary deductions"; no refereed source states them. Sources: DLMF §§1.8–1.9, Rump 2010 Theorem 10.2, Serre for one example. Consumers found: three open roadmaps by the same author.
