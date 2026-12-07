# Review of StableLocalLimitTheorems (pull request #4398 at 72f2423)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route and numerical Check was recomputed and holds, the Lean file elaborates at the pins with `sorry` as its only warning, and the supplier citations resolve on main with no upward or cyclic edge. There are no small corrections and two format notes, neither blocking. Six of the nine cited works (Durrett, Bingham–Goldie–Teugels, Ibragimov–Linnik, Gnedenko–Kolmogorov, Stone 1965 and 1967) could not be read from a legal place, so their locators, which include the general-case locators of 2.1 and 3.1, are listed as not verifiable and are left for the human reviewers.

## N01 — `Suggested.lean` imports the `Suggested` modules of two other roadmaps

Lines 4–5 of `TauCetiRoadmap/StableLocalLimitTheorems/Suggested.lean` import `TauCetiRoadmap.LocalLimitTheorems.Suggested` and `TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays.Suggested`, where the form rule for these files allows `import Mathlib` and individual `TauCeti.*` modules only. Both suppliers are on main and the file builds, and the module docstring states the reason (`HasMaximalSpanOne`, `IsDegenerate`, `IsStableLawWithIndex`, `IsRegularlyVarying`, `IsSlowlyVarying` are not in Tau Ceti at the pin). The file would be self-contained if the four predicates the headlines need were written out in the hypotheses, as `hnl` already does for the nonlattice condition; `hasMaximalSpan_one_iff` is the only declaration that needs `HasMaximalSpanOne`.

## N02 — Step (a) of the route of 1.3 takes "`|φ| ≡ 1` forces a point mass" from a textbook only

In 1.3, route (a) (lines 208–213), the step is cited to Durrett, Theorem 3.5.2 (iii). MathematicalStatisticsHigherOrderAndResampling 3.1, already a supplier of 3.1 and 4.1, states it (for a law that is not a point mass the frequencies with `|charFun| = 1` form `(2π/h)ℤ`); the `*Needs:*` line of 1.3 could name it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 `HasMaximalSpan` | Rademacher; uniform `{0,2,3}`; `δ_b`; zero measure; `d = 1` | Rademacher: carried by `1+2ℤ`, differences `2`, so `d = 2`; `{0,2,3}`: gcd `1`; `δ_b`: carried by `b+(d+1)ℤ`; zero measure fails clause 3 | holds | none |
| 1.1 `hasMaximalSpan_one_iff` | definition of `HasMaximalSpanOne` opened | `1 < h` is `2 ≤ h`; clause 2 at `d = 1` is `μ ∅ = 0`; proof elaborates | holds | none |
| 1.2 `exists_eq_stableMeasure`, sign of `β` | `α = 1/2, c = 1, β' = 1`; `α = 1`; `α = 2`; `s = 0` | `exp(−√(−2it)) = exp(−|t|^(1/2)(1 − i sgn t))` is Lévy(0,1); conjugate has `β = −1`, `m = −1`, `S₁` location `−1+1 = 0`; at `α = 1` `β = β'` | holds | none |
| 1.2 Checks | Gaussian, Cauchy, Lévy, `δ₀` control | `S₀(2,0,σ/√2,0) = N(0,σ²)`; `g(0) = 1/π`; `50·C(100,50)/4⁵⁰ = 3.9795` against `√(50/π) = 3.9894` | holds | none |
| 1.3 `exists_isSlowlyVarying_norming` | routes (a), (b), (c); `n = 0`; `√n`, `n²`, `(n log n)^(1/2)`; `α ≤ 0` junk | `|φ(u/a(nⱼ))|^(2mⱼ) → exp(−2t|su|^α)` gives `a₀ = t^(1/α)`; `L(⌈x⌉)`-form gives `L(n) = n^(−1/α) aₙ`; `α ≤ 0` forces a point mass, excluded by the definition | holds | none |
| 1.4 `potter_bound` | `U = x^ρ`; `L = log`, `ε = 1/10`; `ε = 0`; route | route: `L(y)/L(x) ≤ 4 exp(ε|log(y/x)|)`; `log x²/log x = 2 ≤ C x^(0.1)`; `ε = 0` fails as `y → ∞` | holds | none |
| 1.5 `exists_norm_charFun_pow_le_exp` | Cauchy; integer summands at `t = 2π aₙ`; route exponents | `exp(−|t|) ≤ exp(−|t|^(1/2))` for `|t| ≥ 1`; `(1−cos y)/y²` decreasing on `[0,π]`; exponent `2 − (2−α) − α/2 = α/2`; left side `1` at `2π aₙ` | holds | none |
| 2.1 `localLimit_stable_lattice` | passage times `Tₙ`, `n = 10, m = 100`; `d = 1` control; reduction (a); Gaussian case | `P(S₁₀₀ = 10) = 0.0484743`, left side `0.24237`, `g(1) = 0.24197`; with `d = 1`: `0.48474` and `0`; `(dRₙ + nc − bₙ)/aₙ = (Sₙ − bₙ)/aₙ` | holds | none |
| 3.1 `localLimit_stable_nonlattice` | Cauchy `n = 10, 100`; lattice control; Fourier signs; `δ' < 2π/h` | `0.15146`, `0.15836` against `1/(2π) = 0.15915`; control `0` against `0.12068 → 0.12099`; `ĥθ(u) = ĥ₀(u+θ)`; first zero of `h₀` at `2π/δ' > h` | holds | none |
| 4.1 `exists_mul_measureReal_Icc_le` | `n = 0`; `Tₙ`, `h = 1`; simple walk `n = 100` | `n = 0`: bound `a₀`; mode of `g` at `1/3`, `2g(1/3) = 0.92508`; `10·P(S₁₀₀ = 0) = 0.79589` against `0.79788` | holds | none |
| 4.2 `localLimit_firstHit` | simple walk `n = 100, k = 10`; `k = 0`; `n = 0`; even `n`, `k = 1` | `50·P(S₁₀₀ = −10) = 2.42371` against `10 g(−1) = 2.41971`; `k = 0`: both sides `0`; `d ∣ −k − nc ⇔ d ∣ k + nc` | holds | none |
| 4.3 tree-size example | `½δ₀+½δ₂`; centring control; `{0,4,6}` law; `α = 2` constant | `2/√(2π) = 0.79788`; `N(−1,1)` control `0.48394`; masses sum to `1`, mean `1`; `1/(2Γ(1/2)) = 1/(2√π) = 0.28209` | holds | none |
| Agreement with LocalLimitTheorems 1.4, 1.5, 2.1 | finite variance, `b = c`, `h = d`; de Moivre–Laplace on `Tₙ` | both read `(√n/d) P(Sₙ = k) − n_σ²((k − n m)/√n)`; `n³ m^(−3/2)(2π)^(−1/2) e^(−n²/2m) = g(m/n²)` | agree | none |

- Downstream use: 2.1 (Kortchemski 2013, Theorem 1 (ii), generalized), 6 clauses: i.i.d. integer summands → Mathlib `iIndepFun`, `IdentDistrib`; span → 1.1 `HasMaximalSpan`; norming, centring → explicit sequences; convergence → Mathlib `TendstoInDistribution`; nondegeneracy → InfinitelyDivisibleLawsAndTriangularArrays 1.3 `IsDegenerate`; density → Tau Ceti `Measure.charFunDensity`.
- Downstream use: 3.1 (Stone's theorem), 5 clauses: real i.i.d. summands → Mathlib; nonlattice → written out, equal to the negation of MathematicalStatisticsHigherOrderAndResampling 3.1 `IsLatticeLaw`; (DA) → as above; window `Set.Icc x (x + h)` → Mathlib; density → Tau Ceti.
- Downstream use: 4.2 (Kortchemski 2013, Lemma 3 (i), with span and centring), 4 clauses: steps `≥ −1` a.e. → hypothesis; first-passage event → the event of BranchingProcessesAndRandomGraphs 1.1 `natCast_mul_measure_firstHit_eq`, same form; span and (DA) → as in 2.1; conclusion → 2.1 at `−k`.
- Source locators checked against the text: 17 in three sources (Caravenna–Doney (1.2), (1.3), (2.2), (2.5)–(2.7): CaravennaDoney lines 33–57, 479–531; Kortchemski 2013 Propositions 2, 3, Theorem 1 (i)–(iii), Lemma 1 (i), Lemma 3 (i) and its proof: Kortchemski2013 lines 251, 271–273, 285–300, 307–317, 500–505, 778–783; Kortchemski 2012 Proposition 1.7, Theorem 1.10, Lemma 1.11, Remark 1.12: Kortchemski2012 lines 424–427, 441–503).
- Library declarations opened at the pin: 21 in Tau Ceti (`Analysis/Bochner/CharFun/Inversion.lean`, `Probability/Distributions/Stable/{Basic,Exponent,PDF,Operations,Levy}.lean`; `stableCharacteristicExponent`, `stableS1Location` and `stableMeasure` read in full) and 16 in Mathlib, each in the file the README names.
- Cross-roadmap citations resolved on main: LocalLimitTheorems 1.1–1.5, 2.1; InfinitelyDivisibleLawsAndTriangularArrays 1.2, 1.3, 3.2, 5.3, 6.1, 6.3, 7.1–7.4 (ids also present at both open revisions); StandardDistributions 15.1, 15.4; MathematicalStatisticsHigherOrderAndResampling 2.1, 3.1; BranchingProcessesAndRandomGraphs 1.1; BienaymeGaltonWatsonTrees 3.5, 4.2, 4.5. The imported definitions were read in the suppliers' Lean files.
- Dependency check: `depcheck: 48 roadmaps, 208 edges, 0 problem(s)`; no UPWARD or CYCLE line. All six suppliers are on main.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with eight `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `infer_instance`, `decide`) on a copy: none of the eight targets closes. `#check @name` on the eight theorems: the file has no section variables, every binder is in the signature, and each elaborated type equals its README statement.
- Automatic checks: all passed except the import rule (N01). No change outside the folder; the description agrees with the head (ten declarations, eight admitted; suppliers as listed).
- Duplication: no other roadmap on main or open states Potter's bounds, Stone's theorem, a local limit theorem in a stable domain or a span-`d` predicate on `ℤ`; LocalLimitTheorems and InfinitelyDivisibleLawsAndTriangularArrays both list them as outside their scope. No declaration name of the file occurs in another roadmap.

Overlap check: read LocalLimitTheorems, InfinitelyDivisibleLawsAndTriangularArrays (main and its two open revisions), SpectrallyPositiveLevyProcesses, ContinuumRandomTrees; nothing shared.

Source independence: 12 passages compared with 3 sources, none shared; largest share Durrett5, 15 of 52 locators; contents not compared with Durrett5, whose text and table of contents could not be read. Layer 1 (limit law, norming, Potter, characteristic-function bound) and Layer 4 (uniform bound, first passage) correspond to no run of sections of any cited work that was read.

Research link: Layers 2 and 4 generalize the local estimates (Theorem 1, Lemmas 1 and 3) that Kortchemski (2013) uses to prove Duquesne's theorem on conditioned BGW trees in stable domains; Caravenna–Doney (2019) use 2.1, 3.1 and 4.1, as their (2.6)–(2.7), for the strong renewal theorem. Rests on Kortchemski2013, CaravennaDoney and the README's consumers.

## Not verifiable

- Durrett (fifth edition, 2019), every locator (definition p. 161; Theorems 3.5.2–3.5.4; Theorem 3.8.2, Lemma 3.8.3, (3.8.12), Example 3.8.5, Theorem 3.8.8): the sources service did not accept the cited address as an author's page and found no other legal copy.
- Bingham–Goldie–Teugels (Theorems 1.5.6, 1.10.7, 8.3.1–8.3.2, 8.4.1–8.4.2, remark p. 353, §8.9.3): publisher page only, no open copy. Kortchemski 2013 and Caravenna–Doney cite Theorems 1.5.6, 1.10.7, 8.4.1 and 8.4.2 for the same statements.
- Ibragimov–Linnik ((2.1.4), (2.2.18), Theorem 4.2.1, (4.2.7), Appendix 1): no legal copy found. Kortchemski 2012 and 2013 cite p. 46 and Theorem 4.2.1 for the same statements.
- Gnedenko–Kolmogorov (§48, §50): no legal copy found.
- Stone 1965 (the Theorem, p. 546) and Stone 1967 (Theorem 1, p. 218): landing pages without an open file.
- The printed pages of Kortchemski 2013 (pp. 542–557) and Kortchemski 2012 (pp. 3134–3135): only the arXiv versions were read; the statement numbers agree, the page numbers could not be compared.
- The external Lean library named under "Prior work": not opened; the table of its declarations was not checked.

## Source issues

- **Misprint** in Kortchemski2012 at Theorem 1.10 and its proof, arXiv version 4, p. 10 (cited in the roadmap at printed p. 3134): the source says the norming for infinite variance and index below two carries the factor `Γ(1−θ)^(1/θ)`, and `G(aₙ) ∼ 1/(nΓ(1−θ))`; it should be `|Γ(1−θ)|`, since `Γ(1−θ) < 0` for `θ ∈ (1, 2)` (`Γ(−1/2) = −3.5449`); affects a stated result.

## For the human reviewers

- **Not tested.** Durrett's book has the largest share of the locators (15 of 52, `README.md` lines 102–452); its text and contents page could not be read, so wording and arrangement were not compared with it.
- **Sources.** The general-case locators of 2.1 and 3.1 (Ibragimov–Linnik Theorem 4.2.1; Bingham–Goldie–Teugels Theorems 8.4.1–8.4.2; Stone 1965, 1967) could not be read; the statements were checked mathematically, not against those texts.
- **Licence.** `README.md` lines 759–780 name the pull request author's own Lean library random-trees-lean (Apache-2.0) as prior work, with a table of its declarations. The repository was not opened; no name in that table equals a name in `Suggested.lean`.
- **Imports.** Whether `Suggested.lean` may import two other roadmaps' `Suggested` modules (N01), as some roadmaps on main do, is a project decision.
