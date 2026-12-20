# Repair report: ContinuousRankLatticesAndFiltrationsPartIV, design round 2

Files changed: `packages/ContinuousRankLatticesAndFiltrationsPartIV/design/README.md`, `packages/ContinuousRankLatticesAndFiltrationsPartIV/design/plan.json`. `sources.toml` is unchanged (no new source).

## F01 (P2) — applied

Route of 1.4(b), abs(a) ≤ A: "it vanishes, as x_a and x_b are comparable" → "it vanishes at every b other than b = a = −A (comparability); there it is val(⊤) − val(x_(−A)), possibly positive, so its integral over b is 0". The statement is unchanged. The review's summary calls this R01.

## Evidence for F01

- The finding is right. Take −A ≤ a ≤ A. For b < a the gap is rel(x_a, (x^A)_b), with (x^A)_b = ⊤ or x_b ≥ x_a, so 0. For a ≤ b with b > −A it is rel(x_b, x_a) or rel(⊥, x_a), so 0. For a ≤ b ≤ −A we get a = b = −A, where it is rel(⊤, x_(−A)).
- Witness: L = {⊥ < ⊤}, val(⊤) = v, x = const_(−1), A = 0: G(0, 0) = v, but ∫ G(0, b) db = 0 = (0 − 0)⁺·τ_x(0).
- Brute force (scratch script, two-element lattice, all X, a, b, A on a half-integer grid): the 10 nonzero gaps with abs(a) ≤ A all lie at a = b = −A.
- Same pattern elsewhere: the six-term identity of 4.1(a), claimed "for all a, b", was brute-forced on the same grid. X, Y and Z took every grid value, so a = X, b = Y, a + b = Z, a = b, a = 0 and a + b = 0 all occur. There were 0 failures. 3.1's G_(x,x) = 0 holds at every point. The other two cases of 1.4(b)'s route were checked endpoint by endpoint (b = a, b = A, b = −A). No other change was needed.

## C01 (small correction) — applied

Route of 1.2(b), squeeze: "Then apply the first criterion with g(a) = abs(a)·(τ_x(a) + τ_y(a)) and R = 0" → "abs(a)·τ_s(a), measurable, is at most abs(a)·(τ_x(a) + τ_y(a)) for almost every a, integrable by (a) for x and y; hence integrable (`MeasureTheory.Integrable.mono'`)". The exponential-tail step keeps the first criterion, now with w(a) = a and R = 0 written out.

## Evidence for C01

The criterion as stated does not apply. Witness: in {⊥ < ⊤} take x = y = const_(−1), and s_a = ⊤ for a < −1, ⊥ for a ≥ −1. Then s is decreasing, and the squeeze fails only at a = −1. There abs(a)·τ_s(a) = v > 0 = abs(a)·(τ_x + τ_y)(a), although abs(−1) > R = 0. The conclusion still holds: abs(a)·τ_s(a) is v·abs(a) on [−1, 0) and 0 elsewhere. The new route gives it.

## C02 (small correction) — applied

4.2: its *Needs:* line and the 4.2 sentence of Layer 4's Dependencies now read `ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 7.1, 7.2 and 8.1`. plan.json 4.2 prerequisites synced. Pattern: 1.1 (its (b) reads condition (2) of §3.1) gains §3.1. 2.3 (its statement uses the d of §5.1) gains §5.1. Their Dependencies, plan.json and supplier-contract lines were synced too.

## Evidence for C02

A scratch script listed, for each section, the supplier sections its statement and route cite, and compared them with the section's *Needs:* line. The text before **Checks.** was read; the Needs line itself was excluded. Missing before the edit:

- 4.2: ContinuousRankLatticesAndFiltrations §3.1 (the finding).
- 1.1: §3.1.
- 2.3: §5.1.

The other hits are not needs:

- 1.2: a remark reading §5.1(c) in this notation.
- 2.2 and 3.2: sentences saying where the section belongs.
- 3.3: the remark on a second proof of §6.2.

After the edit, plan.json prerequisites equal the README Needs lines for all 16 sections.

## C03 (small correction) — applied

First Check of 5.1: flag "𝔽₂² for a ≤ 2, line on (2, 5], ID_val = 2·2 + 3·1 = 7" → "𝔽₂² for a ≤ 1, line on (1, 4], ID_val = 1·2 + 3·1 = 5, its first moment (rank measure: mass 1 at 1 and at 4)". Layer 5's Examples line and the plan.json test were synced.

## Evidence for C03

The coincidence is real: LSABC26, RealFiltration/Basic.lean, the docstring of the structure RealFiltration (LSABC26 Basic.lean lines 117–118) uses levels 2 and 5 and mean 7. The new values were computed three ways. Formula 5.1(a): 1·2 + 3·1 = 5. A Riemann sum of the two integrals of ID_val gives 5. The mean from the rank measure (mass 1 at 1, mass 1 at 4) is 1 + 4 = 5.

## N01 (format note) — applied

Route of 1.3(b): "at most rd(x_c, y_c), which is integrable by (a) with χ = val" → "nonnegative, measurable as in (a), since rel is continuous (ContinuousRankLatticesAndFiltrations §1.2(a)), and at most rd(x_c, y_c) ≤ τ_x(c) + τ_y(c), which is integrable by 1.2(c), as in the route of (a)". The needs are unchanged: 1.2 and ContinuousRankLatticesAndFiltrations §1.2 were already listed.

## N02 (format note) — applied differently

At the design stage there is no `Suggested.lean`, so nothing changes. 5.1(b) stays in the README as a rule of the calculus, with its Check that f(⊤) = ⊤ is needed. The note binds the package stage: 5.1(b) is not to be stated in the Lean file. It is recorded under "For the maintainers" below.

## For the maintainers

- **Questions for the author.**
  - *Carrier for the subsets of α (5.3(b)).* At the pin, `Finset α` has `Finset.booleanAlgebra` (Mathlib `Data/Finset/BooleanAlgebra.lean`, line 107), which needs `DecidableEq α`. It has no complete-lattice instance. `Fintype.toCompleteLattice` (Mathlib `Data/Fintype/Order.lean`, line 89, a noncomputable abbrev) supplies one whose order, ⊔, ⊓, ⊥ and ⊤ are the given ones, which is what the Conventions ask. `Set α` carries the instance directly. MatroidOptimization's `lovaszExtension` takes `Finset α → ℝ`. The package can use `Finset α` with that local structure, or `Set α` with χ transported; no statement changes.
  - *Steps.* The source's file docstring says steps 3 to 8 (LSABC26 Filtration.lean line 11). In its README outline, step 3 is the Gaussian model and step 8 is the Witt vanishing theorem (LSABC26 README lines 111 and 117). So the Downstream consumers sentence "its steps from the Gaussian model on" now reads "the steps of its outline from the Gaussian model to the Witt vanishing theorem".
- **Not findings, nothing changed.** The scope warning and the three items "For the human reviewers" are for the humans who decide.
- **Names and ids.** No section id, Lean name or headline changed, so other roadmaps are unaffected.
- **Ownership against open pull requests.** No new object was introduced, so there was nothing new to check. The suppliers' sections cited by the added Needs were confirmed:
  - ContinuousRankLatticesAndFiltrations §3.1 (conditions (1)–(6)), §5.1 (d through I) and §1.2(a) (rel triangle inequality, monotonicity): at its open head, read with `roadmaps show`.
  - ContinuousRankLatticesAndFiltrationsPartIII §2.2: in its accepted board package.
- **No Lean file, no elaboration.** A design has no `Suggested.lean`, so there was no `#check` comparison to run.

## Checks run

Dependency check (after the last edit):

    candidate: ContinuousRankLatticesAndFiltrationsPartIV is not in the merge order yet; checked as if placed after LatticeSystemsWithRealScalingAndPlaces (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 181 edges, 0 problem(s)

No UPWARD or CYCLE line.

Sections check (after the last edit): 68 lines, every one of the form

    UNRESOLVED: TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV/README.md:<line>: <Roadmap> §<id>: no roadmap has that name
    sections: 68 finding(s) against f4b57605b6c4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- By supplier: 48 for ContinuousRankLatticesAndFiltrations, 9 for ContinuousRankLatticesAndFiltrationsPartIII, 11 for LatticeSystemsWithRealScalingAndPlaces. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- These lines are structural. The check reads a clone of main, and none of the three suppliers is on main: two are open new-roadmap pull requests, and one is an accepted board package. All three are earlier in the merge order.
- Each cited section exists there. They cannot be cleared by editing this README.
- The count rose from 65 to 68 by exactly the three Needs added under C02: line 48 (§3.1), line 195 (§5.1) and line 327 (§3.1).

Citation resolver: one lead, line 43 `ContinuousRankLatticesAndFiltrationsPartIII §2.2`. That roadmap is a board package, not on main or in a pull request, and its §2.2 exists there (heading at line 142 of its design README). There are no Lean names found nowhere.

Plan validation (`design.validate_plan`): `[]`. `design_summary`: design of ContinuousRankLatticesAndFiltrationsPartIV: 5 layers, 16 targets, 48 tests, 0 gaps. plan.json still round-trips in its indent-2 format.

## Adversarial pass on changed statements

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.4(b) route, abs(a) ≤ A | {⊥ < ⊤}, x = const_(−1), A = 0 and A = 1/2, a = b = −A | G(0, 0) = rel(⊤, ⊥) = v; G(−1/2, −1/2) = v; every other b: 0 | pointwise claim false at one point | sentence fixed |
| 1.4(b) route, x_(−A) = ⊤ | x = const_1, A = 0, a = b = 0 | G(0, 0) = rel(⊤, ⊤) = 0 | gap may be 0, hence "may be positive" | none |
| 1.4(b) statement | grid X ∈ [−2, 2], A ∈ {0, …, 2}, a on a half-integer grid, Riemann sums in b with step 1/8 | ∫ G(a, b) db against (abs(a) − A)⁺·τ_x(a): agree within one cell everywhere | holds | none |
| 1.4(b) route, a > A and a < −A | endpoints b = a, b = A, b = −A | a > A: b = a gives rel(⊥, x_a) = 0, b = A gives 0; a < −A: b = a and b = −A give v − val(x_a) | route's intervals exact | none |
| 4.1(a) identity (pattern) | {0, 1} copies; X, Y, Z, a, b on a half-integer grid incl. a = X, b = Y, a + b = Z, a = b, a = 0, a + b = 0 | T = 2·(six gaps): 0 failures in 9³·13² cases | holds at every point | none |
| 1.2(b) squeeze route | {⊥ < ⊤}, x = y = const_(−1), s right-continuous at −1 | at a = −1: abs(a)·τ_s = v, bound 0; a.e. bound holds; ∫ abs(a)·τ_s = v/2 | old step inapplicable; new route proves it | route fixed |
| 1.2(b) exponential tails | w(a) = a, R = 0, g = abs(a)·e^(C − abs(a)) | ∫ g = 2e^C; hypothesis abs(a)·τ_s ≤ g at every a | first criterion applies | w, R written out |
| 1.3(b) route | {⊥ < ⊤}, x = const_1, y = const_0 | rel(x_c, y_c) = rd(x_c, y_c) = v on (0, 1]; τ_x + τ_y = v + 0 there; ∫ = v | bound and integrability hold | route fixed |
| 1.3(b), rel ≤ rd | u = ℓ₁, v = ℓ₂ in K², dimension | rel = 1 − 0 = 1, rd = 2 − 0 = 2 | rel ≤ rd, strict | none |
| 5.1 flag Check | levels 1 < 4, 𝔽₂² ⊃ line, val = dim | formula 1·2 + 3·1 = 5; Riemann sum 5; rank-measure mean 1·1 + 4·1 = 5 | holds | numbers changed |
| 5.1(a) against the new flag | ID_val = m (CRLF Layer 8) | 5 = 5 | consistent | none |
| 4.2 Needs (C02) | route steps | "condition (2) for y" is §3.1(2); left-continuity of s needs it | §3.1 is a need | added |
| 1.1, 2.3 Needs (pattern) | 1.1(b) "condition (2) of §3.1"; 2.3 "the distance d of §5.1" | §3.1(2) is x_a = ⨅_(b<a) x_b; §5.1 defines d by I(x, y, r) | both are needs | added |
| Downstream consumers sentence | source README outline, Filtration.lean docstring | step 3 Gaussian model, step 8 Witt vanishing; docstring "steps 3 to 8" | old "from … on" too wide | sentence fixed |
