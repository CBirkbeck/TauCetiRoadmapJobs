# Review of FunctionFieldArithmetic (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 241 changed lines since `b1afaa5`. I checked the four new sections against the sections they cite on `main` and against Dor23, and checked the mathematics by computation: the rational theta characteristic (§0.4), the unipotent factorization of `SL₂(𝔸)` (§6.8), the determinant fibres and pushforward (§6.9) and the automorphy of Eisenstein constituents for `GL₂` (§7.7). I also checked the added dependency, consumer, supplier-contract and reference sentences. No finding: every statement and Check holds, and the consumer roadmap's three former gap contracts match what these sections state. This leaves two small corrections, one of them in untouched text, two format notes, one question for the author and one fact for the human reviewers, none blocking.

## C01 — The hypothesis "`p` odd" in §0.4 is not needed: in characteristic 2 every such curve has a rational theta characteristic

A reader takes the restriction (line 219) for a real limit of the theorem, so an implementer who needs all finite constant fields finds no statement to use. In characteristic 2, take a separating `f ∈ F`. At a place `P` with uniformizer `t`, write `f = Σ a_i t^i` in `F_P = κ(P)((t))`; `d/dt` kills `κ(P)`, so `df/dt = Σ_{i odd} a_i t^(i−1)` has only even exponents. Every local order of `df` is therefore even, and `(df) = 2D`. The odd case is the one Dor23 covers, so the restriction follows the source. You could drop "let `p` be odd" and add this one-sentence argument for `p = 2`. Alternatively, say in one clause that the statement is restricted to the case its consumer uses.

## C02 — Untouched text: §5.1 names a Tau Ceti declaration that the pin does not have

In §5.1 (lines 1618 and 1650), the finiteness of effective divisors of bounded degree is attributed to `TauCeti.Divisor.finite_setOf_isEffective_degree_le`. That name occurs nowhere in the pinned Tau Ceti, so a reader who searches for it finds nothing. The pin states the same fact (over a finite constant field, `{D | 0 ≤ D ∧ degree D ≤ n}` is finite) as `TauCeti.Divisor.finite_setOf_nonneg_degree_le`, in `FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean`. Use that name, in a separate pull request: this one does not touch §5.1.

## N01 — The Arm67 reference ends with a manifest status, not bibliographic information

In the References (lines 3966–3967), "the text is uncertified and cited by locator alone" describes the state of the source manifest. "Cited through Dor23, Remark A.2, p. 50, for the existence statement of §0.4" would say the same thing in timeless terms.

## N02 — §§6.8, 6.9 and 7.7 neither cite a source nor say that they are derived here

One clause per section would tell a reader not to look for the statement in a source, for example "derived here from the sections on its *Needs* line" (§0.4 already says this of its other assertions).

## Questions for the author

- Which numbered result of Arm67 gives a divisor `D` with `2D − K` principal, and does that result cover characteristic 2? The README cites the article's whole page range (pp. 238–246). I could not read the article: it is paywalled, and no legal copy was found under its DOI or by author and title.

## Verified sound

| Statement | Instances | Values computed (both sides) | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4 existence, `deg D = g − 1` | `𝔽_q(t)`; `y² = x³+x+1` over `𝔽₅`; pointless real conic | `(dt) = −2∞`, `D = −∞`, `2D − K = 0`, `−1 = g − 1`; `N₁ = 9`, `K ~ 0`, `D = 0`; conic: all degrees even, `deg K = −2` | Pass | None |
| §0.4 coset of `Cl(F)[2] = Cl⁰(F)[2]` | `2D ~ K ~ 2D′` | `2(D − D′) ~ 0` forces degree 0, since classes of nonzero degree have infinite order; `h = 9` odd gives `Cl⁰[2] = 0` | Pass | None |
| §0.4 hypothesis `p` odd | `p = 2`, separating `f` | `df/dt` has only even powers of `t` at every place, so `(df) = 2D` | Holds without it | C01 |
| §6.8 factorization `g = u⁻(−s)u(x)u⁻(c)u(y)` | 2000 random rational `g`, `det g = 1`, lower-left entry `0` in 30% of cases | product equals `g` every time; `w u(b) w⁻¹ = u⁻(−b)` for `b = −5…5`; `w² = −1` | Pass | None |
| §6.8 integrality at almost all places | 2449 matrices in `SL₂(ℤ₍₅₎)` | `c + s a` a 5-adic unit; `(a′−1)/c′`, `c′`, `(d′−1)/c′` 5-integral every time | Pass | None |
| §6.8 generated subgroup `= det⁻¹(Kˣ)`; Checks | `g = 1`; `diag(π_v, 1)` | `1 = u⁻(−1)u(0)u⁻(1)u(0)`; `det` has degree `d_v ≠ 0`, so it is not in `Kˣ` | Pass | None |
| §6.9(1) fibres | `g′ = h₁·diag(c, 1)·g` | `Γ¹h ↦ Γh` injective (`det γ = 1` gives `γ ∈ Γ¹`); fibre is the right translate of the closed saturated set `Γ∖ΓG¹(𝔸)` | Pass | None |
| §6.9(2) conjugation preserves `dh` | modulus `G(𝔸) → ℝ_{>0}` | trivial on `G¹(𝔸)` and `Z(𝔸)`, so it factors through `𝔸ˣ/(𝔸ˣ)²`, of exponent 2, and is trivial | Pass | None |
| §6.9(3) `p(f)` independent of `g` | `γ = diag(c, 1)`, `h₁ ∈ G¹(𝔸)` | `f(hg′) = f((γ⁻¹hγ)(γ⁻¹h₁γ)g)`; both substitutions preserve `dḣ` | Pass | None |
| §6.9(4) disintegration | `Γ = ⊔_{c∈Kˣ} diag(c, 1)Γ¹` | folding over `Kˣ`, then `Γ¹`, gives `∫_{C_K} φ p(f) d^×ȧ`; `φ∘det` is finite-valued on `supp f` | Pass | None |
| §6.9 Checks | `z = b·1₂`; `dh ↦ c·dh` | `det z = b²`, `deg a₁² = 2`; `d^×a ↦ c⁻¹d^×a`, `p ↦ c·p`, so (4) is unchanged; `∫_{G¹} = #Γ¹·∫ dḣ ∈ {0, ∞}` | Pass | None |
| §7.7 reduction to `μ₁μ₂` unitary | `μ₁ = μ₂ = \|·\|^σ` | `r = q^(−2σ)`, `ν = q^(−σ deg) = \|·\|^σ`, `μ′ = (1, 1)`; `ζ₀^(deg t₂ − deg t₁) = \|μ₁\|(t₁)\|μ₂\|(t₂)` for `ζ₀ = s⁻¹` | Pass | None |
| §7.7 order of `βζ⁻¹ − αζ` | `(α, β) = (1, 1), (e^(0.7i), e^(−1.3i)), (i, −1)` | derivative at each zero: `−2`, `−1.5297 − 1.2884i`, `−2i`, equal to `−2α` | Pass | None |
| §7.7 final filtration step | `A ⊆ X^(m+2)` mapping onto irreducible `π` | for the least such `j`, `A ∩ X^(j−1)` maps to `0`, so `π` is a quotient of a submodule of `X^j/X^(j−1) ≅ X` | Pass | None |
| §7.7 Check 1 | `μ = (\|·\|^(−1/2), \|·\|^(1/2))` | `μδ_B^(1/2) = 1`, so constants lie in `I(μ)`; the constant term of a constant is itself, nonzero | Pass | None |
| §7.2 (sample, imported by §7.7) | Morris I §4.8 Theorem (iii), p. 134; §5.2 Theorem, p. 160; §3.4, p. 168 | `E` is rational once `M(w)` is; poles of `E` bounded by those of `M` on a finite-dimensional level space | Supports uniform `D` | None |
| §6.3 Check (sample, cited by §7.7) | nonzero constant on `GL₂` | Borel constant term equals the constant (unipotent volume 1), nonzero | Pass | None |
| New supplier sentences | AdelicAlgebraicGroups §1.5; AnalyticNumberTheoryPartII §5.3k on `main` | §1.5: `Δ` trivial on compact subgroups and on the centre; §5.3k: right quotient measure, stages, fibre averages | Agree | None |
| Downstream-consumers sentence | ExoticMonoidalStructuresAndAbstractAutomorphicity at this head | §8.5 *Needs* §§6.8–6.9; §10.5 route cites §7.7; §11.1 *Needs* §§0.3–0.4 | Agree | None |
| §5.1 Tau Ceti name (untouched) | pinned Tau Ceti | cited name absent; `Divisor.finite_setOf_nonneg_degree_le` states finiteness of `{D \| 0 ≤ D ∧ degree D ≤ n}` | Wrong name | C02 |

Downstream use (the former gap contracts of the consumer):

- Downstream use: determinant pushforward of ExoticMonoidalStructuresAndAbstractAutomorphicity §8.5, 3 clauses: the map `C_c^∞(Γ∖GL₂(𝔸)) → C_c^∞(C_K)` → §6.9(3); compatible Haar disintegration → §6.9(2) and (4); quotient measures → AnalyticNumberTheoryPartII §5.3k.
- Downstream use: `SL₂(𝔸) ⊆ ⟨N(𝔸), GL₂(F)⟩` of its §8.5, 1 clause → §6.8.
- Downstream use: Eisenstein constituents of its §10.5, 3 clauses: smooth character of `T(F)∖T(𝔸)` → §7.7 (continuous characters, here locally constant); unrestricted smooth carrier → §7.7's `C^∞(Γ∖GL₂(𝔸))`; odd characteristic → §7.7's `p ≠ 2`.
- Downstream use: spin structure of its §11.1, 2 clauses: `L` with `L ⊗ L ≅ Ω_C` → §0.4 through JacobianChallenge §§A.2 and B.2; finite field of odd characteristic → §0.4's hypotheses.

Counts:

- Previous review: no finding was open. The change is the README alone (237 insertions, 4 deletions); `Suggested.lean` and `metadata.toml` are unchanged, and nothing outside the pull request's own roadmap folders changed. No layer or item of the merge-base README is removed or retitled; every edit to an existing line appends a closing sentence.
- Source locators checked against the text: 6. Dor23 Remark A.2 and Definition A.1, printed p. 50 (Dor23 line 2512); bibliography item [1] (Dor23 line 2574); the standing hypothesis of characteristic ≠ 2 (Dor23 line 1907); Morris I pp. 134, 160 and 168 (morris1 lines 1605, 2498–2536, 2806–2818). Arm67 is unreadable.
- Library declarations opened at the pins: `TauCeti.Divisor` (`FieldTheory/FunctionField/Divisor/Basic.lean`); `TauCeti.degree_weilDifferentialDivisor` (`FieldTheory/FunctionField/Differential/CanonicalDivisor.lean`); `TauCeti.Divisor.degree_principal` (`FieldTheory/FunctionField/Divisor/ProductFormula.lean`); the point topology as the topology induced by evaluations, `topology_eq_induced` (`Topology/Algebra/PointTopology/Basic.lean`), which makes every algebra map continuous on points, as §6.9(1) uses; `TauCeti.Divisor.finite_setOf_nonneg_degree_le`.
- Cross-roadmap citations resolved on `main`: AlgebraicCurves §4.3; JacobianChallenge §§A.2 and B.2; AnalyticNumberTheoryPartII §5.3k; AdelicAlgebraicGroups §1.5; ReductiveGroupsPartII §RG2.4.4 (unimodularity of `G(E)`; Iwasawa); ArithmeticGaloisDuality §R02.3.2 (compact degree-zero idele classes). Also ExoticMonoidalStructuresAndAbstractAutomorphicity §§8.5, 10.5 and 11.1 at this head, and its contract with this roadmap. All exist and say what is cited. AnalyticNumberTheoryPartII does not cite this roadmap.
- Automatic checks, rerun on this head: every counter is 0 except ten TeX hits in §6.9 and the 22 other changed folders, both set aside below. Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 16 `declaration uses 'sorry'` warnings and nothing else. The file is unchanged since `main`, so the elaborated signatures were not compared again.
- Ownership: I searched `main` and the open heads for rational theta characteristics of curves, adelic unipotent generation of `SL₂`, determinant pushforward or disintegration on `Γ∖GL₂(𝔸)`, and automorphy of Eisenstein constituents over function fields. None has another owner; the pinned Mathlib's transvection and `SL(2, ℤ)` generation results are for fields and `ℤ`, not adeles.

Overlap check: I read AlgebraicCurves, GlobalFields and AutomorphicLFunctionsAndLocalFactors (closest by vocabulary, open and on `main`; no list of roadmaps close in results), plus AdelicAlgebraicGroups, AnalyticNumberTheoryPartII and AutomorphicSpectralTheory. Nothing is shared: none of them owns any of the four new objects, and the open pull requests that edit this roadmap conflict only in other folders.

Source independence: changed passages only; 4 passages compared with 2 sources (§0.4 statement and source note against Dor23 Definition A.1 and Remark A.2; the References entry against Dor23's item [1]; §7.7's continuation step against Morris I pp. 134 and 160). None shares wording beyond the forced formula `L ⊗ L ≅ Ω`. The largest share among the added locators is Dor23 and Arm67, 2 each. The arrangement was not compared: no layer was added, removed or reordered.

Research link: Layer 7 states the nonsingular-coefficient formula of Feng–Yun–Zhang (2021) for the higher Siegel–Weil formula. The new §§0.4, 6.8–6.9 and 7.7 are inputs to Dor's abstract automorphy for `GL(2)` over function fields (Dor, Forum Math. Pi 2023, Proposition 4.19 and Appendix A). This rests on the README's summary and Dor23 pp. 46–50.

## Not verifiable

- Arm67 (J. V. Armitage, Invent. Math. 2 (1967), 238–246): paywalled at the publisher; the sources service found no legal copy under the DOI or by author and title. The existence in §0.4 rests on it through Dor23 Remark A.2, which I verified.
- The sources settled as uncertified or waived (rosen, goss, stichtenoth, hess, sga4half, harder, sga3, roquette): not reopened, since no changed passage cites them.

Automatic checks set aside as false positives: the ten TeX-syntax hits in §6.9 are subscripts inside inline code spans that continue across a line break. Markdown joins such a span into one, so the formulas render as code. The 22 other changed folders are this pull request's own roadmaps, each with its own review.

## Source issues

- none

## For the human reviewers

- Dor23 and Arm67, newly cited in §0.4 (lines 228–229) and the References (lines 3961–3967), are not in this roadmap's source manifest. Dor23 is publisher open access (Forum Math. Pi, version of record); Arm67 is paywalled and was not read.
