# Review of PDE (pull request #6706 at e91680b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `750d48d`, and a check of the pull request's title and description against this head. The changes are the repairs the previous review suggested: §1.3 and §5.4 now name the Tau Ceti declarations that prove them, §3.2a's route takes the monotonicity of sphere means from the pinned comparison principle on a ball, and the description now states what the pull request does to PDE beyond its two new sections. Every declaration named was opened at the pin and says what the text says of it; `Suggested.lean` elaborates. No finding; one small correction (carried, in text this change does not touch) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean` still restates with `sorry` five theorems the pinned Tau Ceti proves, two of which §5.4 now records as proved

§5.4 now carries an *In Tau Ceti:* line naming `TauCeti.PDE.exists_holderOnWith_preciseRepresentative_of_isUniformlyEllipticAE` and `TauCeti.PDE.exists_ae_ae_value_le_mul_value_of_isUniformlyEllipticAE`, while `Suggested.lean` still states the same two results as `exists_holderOnWith_of_isWeakSolution_ball` and `harnack_of_isWeakSolution_ball` with `sorry`, and its docstring lists §5.4 among the headlines it states. A reader of the two files gets two answers to whether §5.4 is open. The same holds, as the previous review said, for `exists_poincare_wirtinger` (§1.5), `exists_extension` and `isCompactOperator_valueL_of_isLipschitzDomain` (§1.6), which the pin proves for `Set.IsLipschitzDomain` (`TauCeti.W1p.exists_eLpNorm_value_sub_setAverage_le_of_isLipschitzDomain`, `TauCeti.W1p.exists_extensionL_of_isLipschitzDomain`, `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomain`); §§1.5–1.6 have no *In Tau Ceti:* line, and §1.6 still says "the target is the statement up to the boundary".

For a later pull request: drop the two §5.4 restatements from `Suggested.lean` and list them in its docstring with the theorems proved at the pin, as was done for §1.3; for §§1.5–1.6, name the declarations on *In Tau Ceti:* lines, keeping the statements, and keep in `Suggested.lean` only what is left (the agreement of the roadmap's chart predicate with the library's).

## N01 — Two line numbers in the Mathlib contract bullet are off by one at the pin

In the bullet on upper semicontinuous functions of the Mathlib supplier contract (README lines 242–243), `UpperSemicontinuous` is at line 316 of `Mathlib/Topology/Semicontinuity/Defs.lean`, not 317, and `EReal` at line 36 of `Mathlib/Data/EReal/Basic.lean`, not 35. The name and the file alone would stay true.

## N02 — §3.2a is added by this pull request and by #3027

Both add PDE §3.2a (and §3.4a); the second to merge renumbers its addition and its citations, unless, as the description says of #3027, it merges `main` and no longer carries the section.

## Previous findings

- The previous review (of `750d48d`) had no finding (no R01). Its small corrections and format note, at this head:
- C01 (§5.4 planned what the pin proves) — repaired in the README: "*In Tau Ceti:* `TauCeti.PDE.exists_holderOnWith_preciseRepresentative_of_isUniformlyEllipticAE` (the ball statement, for the precise representative), …"; the restatements in `Suggested.lean` remain (C01 above).
- C02 (§1.3 proved at the pin) — repaired: §1.3 has its *In Tau Ceti:* line, the scope bullet reads "the Bessel comparison with equivalent norms", and the docstring lists §1.3 with the theorems proved at the pin.
- C03 (Gauss's formula unsupplied in §3.2a's route) — repaired, by another route than the one offered: "`u ∗ ρ_ε` lies on `B̄(x, r)` below the Poisson integral `h` of its values on `∂B(x, r)` (`SubharmonicOn.le_of_le_sphere`)"; all inputs are on the *Needs:* line.
- C04 (description silent on the contract changes) — repaired: the description's PDE entry now lists the renamed declarations, the *In Tau Ceti:* lines, the `n ≥ 1` statement and the `Suggested.lean` changes.
- C05 (five restated headlines) — not repaired: untouched text; C01 above.
- N01 (line numbers) — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2a route: sphere means of smooth subharmonic `v = u ∗ ρ_ε` nondecreasing, by comparison with the Poisson integral `h` | `v = |x|²` on `ℝ²` and on `ℝ`; `v = x₁² − x₂²`; `r ≤ 0` | `h ≡ r²`: mean over `∂B(0, r′)` is `r′² ≤ r² = h(0)`; `n = 1`: `(r′² + r′²)/2 ≤ r²`; harmonic `v`: `h = v`, both means `0`; pinned lemma treats `r ≤ 0` (closed ball inside sphere) | step valid; pinned `SubharmonicOn.le_of_le_sphere` has exactly these hypotheses (subharmonic on the ball, both continuous on the closed ball, `v ≤ h` on the sphere) | none |
| §3.2a route: `h` exists, `h(x)` is the sphere mean of `v` | pin | `exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` gives `h`; mean-value property (§3.1) gives mean of `h` over `∂B(x, r′)` and over `∂B(x, r)` equal `h(x)` | supplied by §3.1 and `TauCeti.ballPoissonIntegral`, both on the *Needs:* line | none |
| §1.3 record line: agreement | `k = 0`; `p = 1`, `p = ∞` | `k = 0`: both sides "`u ∈ Lᵖ`"; binders `1 < p`, `p ≠ ⊤` exclude the endpoints where the scales differ | `MeasureTheory.Lp.memSobolev_natCast_iff_exists_wkp_value_eq` states the iff for every natural `k` | none |
| §1.3 record line: norms, derivatives, multipliers | pin | `toBesselPotentialSpace : W^{k,p} →L[ℝ] H^{k,p}` (upper bound `‖J‖`); `‖u‖ ≤ C‖Ju‖` (lower); `J(∂^m u) = ∂^m(Ju)`; multiplier `Σ cᵢ(2πi)^{jᵢ}∏⟨ξ, mᵢₗ⟩` | as described; "constants not made explicit" is accurate (existential `C`) | none |
| §5.4 record line: ball Hölder | `u = x₁`, `a = I`, radius `r`; `r ≤ 0` | seminorm on `B_r` of order `r^{1−α}`; bound `C r^{−α} r^{−n/2}·r^{1+n/2} = C r^{1−α}`; `r ≤ 0`: empty ball | consistent; pinned statement has `B(x₀, 2r)`, `Λ ≤ ratio·λ`, precise representative | none |
| §5.4 record line: weak Harnack, "`s > 0` with `(n − 2)s < n`", `B(x₀, 8√n r) ⊆ Ω` | `n = 1, 2, 3`; `u ≡ 1` | `n = 1`: `−s < 1`, every `s`; `n = 2`: `0 < 2`, every `s`; `n = 3`: `s < 3 = n/(n−2)`; `u ≡ 1`: `1 ≤ C` | matches the pinned binders `hs`, `hsn`, the ball hypothesis and `[Nonempty ι]` (`n ≥ 1`) | none |
| §5.4 record line: Harnack | `u ≡ 1`; `u ≡ 0`; `n = 0` | `1 ≤ C`; `0 ≤ 0`; pin treats empty `ι` with `C = 1` | pairwise a.e. form on `B(x₀, r)`, solution on `B(x₀, 4r)`, as §5.4 states | none |
| §5.4 route sentence ("operator-bound theorems, with constants `1` and a bound for `Λ/λ`, to `a/λ` changed on a null set") | the three pinned proofs | each calls the operator-bound theorem at `lam := 1`, `Lam := ratio`, after `exists_uniformlyEllipticOn_energyFormH1_…` | true | none |
| `Suggested.lean` docstring: §1.3 "proved at the pin … not restated" | file | no declaration on the Bessel scale in the file; both names exist at the pin | true | none |

Statements the diff does not touch stand as in the previous review, of `750d48d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.3, 3.2a, 5.4 (the changed passages) | no other roadmap: this roadmap's §§1.1, 1.4–1.5, 3.1, 4.1 and pinned Tau Ceti only | — | — | the change adds, drops or alters no cross-roadmap citation |

- Library declarations opened at the pinned Tau Ceti: 9 (`MeasureTheory.Lp.memSobolev_natCast_iff_exists_wkp_value_eq` in `Analysis/Sobolev/BesselPotential/Basic.lean`; `TauCeti.Wkp.toBesselPotentialSpace`, `…exists_norm_le_mul_norm_toBesselPotentialSpace` in `NormEquivalence/Basic.lean`; the two of `NormEquivalence/PolynomialMultiplier.lean`; the three of `Analysis/PDE/Regularity/InverseCoercive.lean`; `SubharmonicOn.le_of_le_sphere` in `Analysis/InnerProductSpace/Harmonic/Subharmonic.lean`), plus the Poisson-integral existence theorem of `Analysis/PDE/PoissonIntegral/Ball.lean`. At the pinned Mathlib: `UpperSemicontinuous` (line 316), `EReal` (line 36).
- Source locators: the diff adds none. Of the seeded sample, 5.4 lies in the change: its Gilbarg–Trudinger locators are untouched text and the changed lines cite only pinned declarations. The other sampled targets (1.6, 1.7, 3.3, 3.4, 3.4a, 4.2, 4.5, 4.6, 6.1, 6.7, 6.8, 7.3, 8.1, 8.3) are untouched and unaffected and were not re-read. The README flags no locator as unverified in the changed passages.
- Pull request text against the head: the title and the PDE sentences of the description (two new sections; declarations renamed to the pin in the contracts and §§1.3, 1.6, 5.1, 5.4; *In Tau Ceti:* lines in §§1.3 and 5.4; every dimension `n ≥ 1`; one proof shortened and §1.3 listed as proved in `Suggested.lean`) each agree with the diff against `main`: 2 headings added, none removed, no Lean declaration added, removed or restated, no supplier added or dropped. No sentence contradicted; no change left unstated.
- Record of the README at the merge base: no layer or item removed or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file changed outside the roadmap folders the pull request owns.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean` exits 0; `declaration uses sorry` (26) is the only warning. The diff changes only the module docstring, so no signature changed and the `#check @name` comparison was not rerun; the elaborated signatures show no lost binder.
- Other pull requests on this folder: #3027 conflicts with this head in `TauCetiRoadmap/PDE/README.md`; the description states the order (this part merges first, #3027 then merges `main` and no longer carries these files). #5417 merges cleanly.

Overlap check: read CapacityAndFinePotentialTheory, EllipticSystemsAndElasticity and RealVariableHarmonicAnalysis. One object is shared with the first: upper semicontinuous subharmonic functions with their Riesz measure on balls; its owner is PDE §§3.2a and 3.4a, which CapacityAndFinePotentialTheory (on main) cites. Nothing else shared in the changed text.

Source independence: changed passages only. 4 passages (the §1.3 and §5.4 record lines, the §5.4 route sentence, the §3.2a route sentence) compared with 1 source, `demailly-agbook` (proof of Theorem 4.18): none shared; the new §3.2a sentence departs from the source's argument (comparison with a Poisson integral in place of Gauss's formula). Largest share of the README's locators: Gilbarg–Trudinger. Contents not compared: no layer added, removed or reordered.

Research link: §§3.2a and 3.4a are the potential-theoretic base (Demailly, *Complex Analytic and Differential Geometry*, 2012, Ch. I §4; Hörmander 1990, Theorem 4.1.9) under the Riesz decomposition of CapacityAndFinePotentialTheory and the plurisubharmonic theory of ComplexComparisonPartII; Layers 3–5 are the elliptic theory of Gilbarg–Trudinger. Rests on the README's overview and references and on `demailly-agbook`.

Scope: mainstream mathematics — elliptic and parabolic PDE; headlines in Gilbarg–Trudinger (Springer, 1983), Evans (AMS, GSM 19, 2010), Stein (Princeton, 1970), Hörmander (Springer, Grundlehren 256, 1990). Venues as the standard bibliographic record gives them, not re-read on publishers' pages; Demailly's open book read in the cache. No cited author matches the pull request's author; the pinned Tau Ceti already proves several layers.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I*, Theorem 4.1.9 (§3.4a (b), untouched by this change): no legal open copy and no text in the sources cache, as in the previous review.

Automatic checks set aside as false positives: the citation resolver reports the name `CalderonZygmundOperator.weakType_one` (README line 1355) as found nowhere, but `Suggested.lean` declares it inside `namespace TauCetiRoadmap.PDE`.

## Source issues

- **Misprint** in demailly-agbook at proof of Theorem 4.18, p. 35: the source says the inequality `u ⋆ ρ_ε ≥ u` follows from (4.19); it should cite (4.11) with the sub-mean-value inequality 4.12 b), since Corollary 4.19 is derived from 4.18; affects nothing.
- **Misprint** in demailly-agbook at proof of Theorem 4.12, p. 33: the source says implications b) ⇒ c) and d) ⇒ e) follow from (4.10); it should cite (4.9), ball means as averages of sphere means, since (4.10) concerns `C²` functions; affects nothing.

## For the human reviewers

- none
