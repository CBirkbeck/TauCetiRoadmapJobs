# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `0383a67`. Accepted, with no finding. Two of those lines are this pull request's own: the scope bullet now names the unitary lowest-weight modules of `Sp_{2g}(ℝ)` and their Enright–Howe–Wallach criterion, which repairs the previous small correction on that bullet. The other 24 arrived by merging `main`, where the declared gap for same-type root numbers is now a citation of ModularityAndLanglandsExtensions §3.33; I checked that §3.33 on `main` states what §1.8 takes from it, under the same premises. One small correction and one format note on untouched text stand from the previous review; neither blocks. Two bookkeeping facts are left to the human reviewers.

## C01 — Untouched text: `gap:split-orthogonal-regular-form` asks ReductiveGroups for an identification that its §9B.6 already states

The contract "What ReductiveGroups must provide (gap:split-orthogonal-regular-form)" (lines 3230–3233) and the phrase "ReductiveGroups Layer 9 with the identification requested there" in the *Needs:* line of §1.3 (lines 230–231) present as missing something ReductiveGroups on `main` supplies. Its §9B.6, under "Split forms and the pinned models", identifies `SO(q_{2n+1})` with the pinned model of the adjoint `B_n` datum and `SO(q_{2n})`, `n ≥ 2`, with that of the `D_n` datum, for the contract's two forms (`q₃ = x₁x₃ + x₂²`, `q₄ = x₁x₄ + x₂x₃`); both sides are group schemes over `ℤ`, so the comparison of `ℤ₂`-points is base change. For a separate pull request: replace the contract by a citation of ReductiveGroups §9B.6, and "with the identification requested there" by "§9B.6".

## N01 — Untouched text: the heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1476) and the label "4.17 The masses of Sp₁₆" (line 1555) name masses the text says are not determined

§4.13 says the masses of `SO₁₅`, `Sp₁₄`, `SO₁₆`, `SO₁₇` and `Sp₁₆` "are not determined in this roadmap" (line 1480). The headings could read "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## Previous findings

The previous review (at `0383a67`) had no finding. Its three non-blocking remarks:

- C01 (scope bullet omits what §6.9 provides) — repaired: the bullet now reads "holomorphic discrete series, the unitary lowest-weight modules of `Sp_{2g}(ℝ)` and their Enright–Howe–Wallach criterion, the `GL₂` adelization …" (lines 2882–2887). No new problem.
- C02 (`gap:split-orthogonal-regular-form` already provided by ReductiveGroups §9B.6) — not repaired: lines 230–231 and 3230–3233 unchanged; stands as C01.
- N01 (headings 4.13 and 4.17) — not repaired: lines 1476 and 1555 unchanged; stands as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.8 same-type root number = ModularityAndLanglandsExtensions §3.33 | `Δ₁₁ × Δ₁₅` (both symplectic) | `I₁₁ ⊗ I₁₅ = I₂₆ + I₄`; `ε(I_w) = i^{w+1}`: `i²⁷ · i⁵ = i³² = 1`; §3.33 asserts `1` | agree | none |
| Same, opposite type | `Δ₁₇ × 1`; §3.33's weight-18 Check | README: `ε(I₁₇) = i¹⁸ = −1`; supplier: `(−1)^{18/2} = −1`; same form, same sign | agree; same-type hypothesis needed in both | none |
| Same, generality | `F = ℚ`, ranks `n, m ≥ 1` | §3.33: any number field, `N, N′ ≥ 1`, unitary self-dual cuspidal, type of §3.4; contract bullet is its case `F = ℚ` | supplier at least as general | none |
| Same, normalisation | centre and `ε`-factor | §3.33: `ε` of §AL.3.6.2, centre `s = 1/2`; README Conventions: unitary normalisation, centre `1/2`; §1.8 *Needs:* cites §AL.3.6.2 | agree | none |
| Same, premises | standing premises | §3.33 *Needs:* includes [Trace inputs]; README carries the supplier's premises for "the type and same-type root-number assertions of §1.8" (lines 125–131) | agree | none |
| §1.8 type assertion against §3.4 | `N = 2`, `ω = 1` | §3.4: `∧²π = ω_π` gives symplectic; README: `w(Δ_w)` odd gives symplectic | agree | none |
| Scope bullet, lowest-weight clause, against AutomorphicFormsOnReductiveGroups §6.9 | `g = 1`, `k = 0`; `g = 3`, `k = (1,0,0)` | `u = 1, v = 0`: bound `0`, module exists, `k_g > g` false so not a discrete series; `u = 2, v = 1`: bound `½`, `0 ≥ ½` false | topic now named; §6.9 present at this head | none |

The rows of the previous review for untouched statements stand as in that review, of `0383a67`.

- Source locators checked against the text: none of the fifteen seeded targets lies in a changed passage, and the diff changes no source locator. The Arthur locator in the §3.33 contract bullet, Theorem 1.5.3(b), is the supplier's own heading locator.
- Library: no declaration opened; `Suggested.lean` is unchanged since `0383a67` and since the merge base.
- Cross-roadmap citations resolved: ModularityAndLanglandsExtensions §§3.4 and 3.33 on `main` (README headings at lines 1376 and 1967; its consumer list names this roadmap's §1.8 for §3.33); AutomorphicFormsOnReductiveGroups §§6.7–6.9 at this head; ReductiveGroups §9B.6 on `main` (for C01). The citation resolver lists nothing unresolved.
- Automatic checks: all passed, including the targeted build. Dependency check output: `depcheck: 34 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line. ModularityAndLanglandsExtensions is on `main` and earlier in the merge order.
- Elaboration with `lake env lean`: `sorry` the only warning (lines 92, 135, 148, 160). No declaration changed, so no signature comparison or one-tactic probe was due.
- The roadmap as a record: against the merge base the folder differs by 22 lines (the §6.9 citations and the scope bullet); 8 layers at both, no heading or id removed. The §3.33 lines are `main`'s text, identical at the merge base.
- Pull request's text: for this folder the description's row for AutomorphicFormsOnReductiveGroups §6.9 and its sentence that another open pull request edits this README for other gaps hold at this head (that head changes the spinor-norm contract only; the two do not conflict in this file). The pull request changes 39 files, all in its own roadmap folders.
- Declared gaps: seven remain in the README (siegel-adelic-lift, gross-volume-rationality, scalar-lowest-weight-packet-character, boecherer-theta-image, integral-spinor-norm-units, conway-group-average-charpoly, split-orthogonal-regular-form); the acceptance is conditional on them.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions, OrthogonalTamagawaAndLatticeMass (on `main`; the closest open ones are revisions of the last, and the list by results and headings is empty); nothing shared. Same-type root numbers are owned by ModularityAndLanglandsExtensions §3.33, `ρ_k` by AutomorphicFormsOnReductiveGroups §6.9.

Source independence: changed passages only; 6 passages (the §1.8 *Needs:* line, three dependency lines, the two scope bullets, the §3.33 contract bullet) compared with 1 source (CT20 §2.2 and footnote 7), none shared; largest share CT20, 122 of 182 source-key citations; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice. §3.4 is the archimedean input of CT20 §5.2. Rests on the README's sources.

## Not verifiable

- Arthur's book at Theorem 1.5.3(b) was not opened (it is not among this roadmap's recorded texts); the contract bullet was checked against the supplier's §3.33, which carries that locator.

## Source issues

- **Error** in CT20 at §5.2, p. 42: the source says the eigenvalues `0, ±(k_i − i)` of the infinitesimal character of `ρ_k` are distinct exactly when `k_g > g`; it should be that they are distinct when `k_g > g`, the converse failing for `g = 1`, `k = 0` (eigenvalues `0, ±1`); affects nothing.

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `same-type-pair-root-number` (supplier section 3.4), which the README on `main` and at this head replaces by a citation of ModularityAndLanglandsExtensions §3.33.
- **Supplier overlap.** The discrete-series clause of the supplier's new §6.9 is also stated by RiemannHypothesisForDirichletLFunctions/DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 on `main`, and by the §6.8a an open revision adds to AutomorphicFormsOnReductiveGroups. This roadmap's citation is unaffected.
