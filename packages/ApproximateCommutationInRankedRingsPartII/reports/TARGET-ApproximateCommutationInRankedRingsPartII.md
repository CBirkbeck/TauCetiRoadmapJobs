# Report: TARGET-ApproximateCommutationInRankedRingsPartII (board issue #46269)

**Verdict: `part-ii`, name ApproximateCommutationInRankedRingsPartII, Base ApproximateCommutationInRankedRings.** This is
Part II of a filed family of three. Part I (#46124) was triaged `design` (brief on the board, design #47901 blocked).
Part III (#46344) is this part's consumer.

The brief is `packages/ApproximateCommutationInRankedRingsPartII/target.md`. Its points:
- ten constraints C1–C10;
- three general targets: G1, inputs at a tolerance and a rank (item 1.4, with "L is nonempty" as 1.4(a)); G2,
  conditioning with one choice of W and U for all pairs (item 3.4); G3, the solution theorem with the plan's data
  (item 8.8);
- no addition requested of any supplier.

I read the whole filed text (§§1–9 and the five other fields), Part I's filed text and brief, and Part III's issue body
(saved to scratch, read as data).

## Searches

Tools: `roadmaps grep -i --fixed` (main and every open roadmap pull request), direct greps of the main checkout's
READMEs, the board's `packages/*/filed.md` and `target.md` (also at the board's `origin/main`), board issue bodies
through `gh issue view` (read as data), the board package index, the open-pull-request index, the merge order, and the
pinned Mathlib and Tau Ceti.

**Phrases through `roadmaps grep`** (main and all open heads):
- `pseudo-rank`, `ApproximateCommutation`, `two-set edge`, `localised idempotent`, `triangle test`, `renamed copy`,
  `ranked ring`: no match anywhere.
- `projection-valued measures on`: OperatorTheory/SelfAdjointSpectralTheory (line 13) and
  OperatorTheory/UnboundedOperators (line 181). These are spectral measures on Hilbert spaces, another setting.
- `almost commuting`: AmenableTracesOnCStarAlgebras (lines 20, 1779) and FactorRigidity (lines 378–380): finite-rank
  projections and L² closeness, another setting.
- `holonomy of a triangle`: CoboundaryExpansion line 236 only, which is the filed comparison.
- `complete orthogonal idempotents`: spectral decompositions in GraphSpectra and CharacteristicPolynomialsAndStarComplements,
  unrelated.

**Direct greps of the main READMEs** for `multiplicative along`, `corner ring`, `index pairs`, `readout`, `rank metric`,
`Ulam stab|approximate homomorphism`, `sofic|hyperlinear`, `von Neumann regular`, `conditioning`: every hit is another
object (class field theory, Floer readouts, Riemannian rank, sofic entropy, NoncommutativeFlatness §3.3, statistics).

**Pinned libraries.** `pseudo.?rank|PseudoRank|SylvesterRank|rankFunction` in Tau Ceti and Mathlib hit only anodyne
extensions of simplicial sets. No projection-valued measure in a ring is defined. Mathlib has no von Neumann regular
ring; Tau Ceti has `TauCeti.IsVonNeumannRegularRing` (used through Part I).

**Name.** `ApproximateCommutation` occurs in no roadmap on main or at an open head. The board holds only this package and
Part I's. The suggested name is free.

## Board (merge and duplicate check)

I compared the target with every open target and design listed in the brief, by object and by the collection files each
restates (board issue bodies of #46344, #46392, #46393, #47852 saved to scratch):
- **ApproximateCommutationInRankedRingsPartIII** (#46344): restates C08/Approx files Stock, Test and Quality, and says
  that nothing of Parts I and II is restated. It cites this part as "Part II §k.m". Consumer, no overlap.
- **ApproximateCommutationInRankedRings** (#47901): the base. Its brief names this entry a consumer.
- **ProjectionValuedMeasuresOnRankedRings Parts I–II** (#47861, #47868): their briefs (board `origin/main`) list this
  entry as a consumer of 1.1(a), (f)(4), 2.2(a), 2.2 Check (5) through Part I. Suppliers of the base.
- **StabilityOfCocyclesOnExchangeableArrays** (#47852): restates C08/Split and M1 §12.7. No shared object.
- **RecordingOnMatchedPairs I–II** (#46392, #46393): restate the folders RADCOM/MRP and RADCOM/Cat. Another setting.
- A grep of every board `filed.md` and `target.md` for `C08/Approx|RADCOM/C08` finds only this family and
  StabilityOfCocyclesOnExchangeableArrays; for M1's Definition 12.8 and §§12.3–12.5, only Parts I and II.
- The board package index lists no package under review; the board's `origin/main` has no Part III package yet.

None plans these objects, so this is not a merge and not a duplicate.

## Part I items

Every Part I item the filing cites exists in Part I's filed text with the letters and numbered conditions used here:
1.1, 1.1(b), 1.2(a)–(d), 1.5; 2.1(a), (d), 2.2(d), 2.3(a)–(e), 2.4(a)–(h), 2.5(a), (b), 2.6(a)–(c); 3.1(a)–(c), 3.2;
5.1–5.3, 6.4–6.6; 7.1–7.3, 7.5 and the Check of §7; 8.1, 8.2(c), 8.3, 8.4(a), (b); 9.1, 9.3; 10.1, 10.2, 10.3(b),
10.5, 10.6 with (1)–(13) and 10.6(a), 10.7, 10.8. I read each statement and each says what this filing uses, for
example:
- Part I 7.2's bound dim U ≤ Σ_x dim J_x + |L|^|I|·|I|²·z gives 5.2(f)'s m⁸·8² at eight tags;
- Part I 10.3(b) is exactly the three-distance step of 5.2(e);
- Part I 10.8's hypothesis, agreement via some h on edges between good vertices with probability ≥ 1 − ξ, is what
  6.2's route produces with h = label(i, j);
- Part I 6.6's hypotheses match 8.6's list item by item (k = b, n = N, rk A, rk B > 0, y ∈ wing, B supported in
  wing∖{y}, c(F) + 6κ ≤ ηθ², ζ + 3κ ≤ μθ).

Part I's brief (its C1) lists the items Part II cites. It omits 2.2(d) (used in 8.5(e)) and 1.2(a) (used by G1); the
brief here says so (C2).

## Suppliers checked where they stand

- **CoboundaryExpansion** (main), Conventions, "Norms" and "Cochains, defect and gauge" (README lines 64–95): holonomy
  α u v · α v w · α w u with α v u = (α u v)⁻¹; every bi-invariant metric is d(g, h) = ℓ(g⁻¹h) for the conjugation-invariant
  ℓ(g) = d(1, g). With α(x, y) = k(λ), α(y, z) = k(μ), α(x, z) = k(ω) the holonomy is k(λ)k(μ)k(ω)⁻¹, whose norm is
  dist(k(λ)k(μ), k(ω)) by right invariance. Filed 1.1's comparison is correct.
- **Mathlib** (pinned): `IsIdempotentElem.mul_of_commute` (`Algebra/Group/Idempotent.lean` line 58, a semigroup lemma);
  `OrthogonalIdempotents`, `CompleteOrthogonalIdempotents` (`RingTheory/Idempotents.lean` lines 52, 129);
  `IsIdempotentElem.Corner` (same file, line 555); `mul_meas_ge_le_integral_of_nonneg`
  (`MeasureTheory/Integral/Bochner/Basic.lean` line 1183).
- **Tau Ceti** (pinned): `Finset.sum_filter_one_le_le_sum_mul`
  (`TauCeti/Algebra/Order/BigOperators/Ring/Finset.lean` line 120), nonnegative c and g, Σ_(1≤g_i) c_i ≤ Σ c_i g_i, in a
  partially ordered semiring. This is the form 7.2(c) uses, as filed.
- **ProjectionValuedMeasuresOnRankedRings**: through Part I only (above).
- **RankAndOrderOfVanishing**: open pull request #7620, merge order line 61; its result is stated given named inputs.
  No direct edge.

No supplier addition is requested by the filing ("Owned elsewhere" names only statements that exist where it says).

## The source library and its locators

All fourteen files were fetched at commit 25d68c0 through the sources service: the nine restated files (Input, Rows,
Condition, Nice, Square, Shadow, Plan, Rig, Solve), the application files Contest and Comm, and the Part I files
CutFacts, Graph and Predict; I also fetched Part I's other files (Ring, Cut, Amplify, Correct, Mix, Readout, Repair,
Tune, Web) for reference. `Input.lean` is recorded in the package manifest (key OAI26lib); the others are in the cache
only. In every extraction, file line N is `OAI26lib line N + 4`. A declaration lister flagged no sorry, admit or axiom
in any of them.

**Imports.** Input imports Tune and Mix; Rows imports Input and Web; Condition imports Rows; Nice imports Rows and
Correct; Square imports Nice and Readout; Shadow imports Square; Plan imports Condition and Nice; Rig imports Plan and
Shadow; Solve imports Rig and Repair. So the nine import Mathlib, one another and six Part I files, as filed.

**Every filed locator was checked** (file line → declaration):
- §1 Input: 17 `Triangle`, 29 `Input` (six fields: p, k, loc, rename, meas, tests), 48 `rk_reverse`, 63 `on`,
  67 `same`, 72 `pair`, 94 `square`.
- §2 Rows: 22 `Arena`, 30 `test`, 36 `penalty`, 45 `row`, 49 `on`, 67 `ren_row`, 77 `cost`, 91 `lower`,
  94 `leak_bound`, 98 `pen_bound`, 105 `move_cost`, 110 `feasible`, 126 `mean`, 129 `cost_mean`, 135 `low`,
  140 `high`, 147 `Away`, 165 `extend`, 176 `fresh`.
- §3 Condition: 21 `condition`, 24 `score`, 29 `Peak`, 38 `peak`, 48/50/53/58/65 `U`, `pin`, `mem`, `pos`, `loc`,
  69 `loss`, 81 `control`, 107 `four`, 114 `edge_comm`, 120 `leakage`, 157 `complete`, 192 `arena`, 198 `bad_bound`,
  222 `cost_bound`, 242 `feasible`. CutFacts 144 is `mass_inf_kers` (dim U ≤ dim(U ∩ ⋂ N(a_i)) + Σ rk_U(a_i)).
- §4 Nice: 17 is `@[ext]` with `Corner` at 18 (six fields: zone, p, fin, on, idem, pos), 32 `cut`, 38 `move`,
  45 `join`, 53/57/61/67, 82 `Nice`, 91 `Arena.cost_same`, 103 `move`, 114 `row_join`, 120 `mean_join`, 125 `join`,
  136 `join_right`, 140 `pen`, 144 `leakage`, 151 `link_pair`, 163 `link_external`, 177 `bad`.
- §5 Square: 16/21 `start`, `stop`, 34–35 `obs₁`, `obs₂`, 55 `Square`, 69 `site`, 77 `p`, 81 `joint`, 86 `direct`,
  89 `sub`, 92 `fix`, 97 `tol`, 100 `ext_small`, 120 `leakage`, 132 `error`, 156 `ext_square`, 168 `sync`,
  187 `heavy`, 189 `heavy_sync`, 193 `heavy_bound`.
- §6 Shadow: 17 `both`, 19 `Readout.Separator.both`, 24 `Pick`, 30 `Pick.of_meas`, 34 `Pick.both`, 58 `Direct.move`,
  69 `shadow_law`, 100 `pick`, 105 `Labelling`, 114 `probe`, 119 `separator`, 128 `comm`, 151 `rename`, 180 `shadow`,
  200 `predict`. Predict 54 is `event_sum` (P(E) = Σ_(x∈E) w(x)); Shadow 83 rewrites with it.
- §7 Plan: 19 `grid_min`, 71 `Plan` (nineteen fields, hits … ok), 95 `enclose`, 109 `Arena.nice`, 128 `make_plan`,
  164 `Input.plan`. Plan 120 applies Graph 142 `markov`; Plan 175 uses the `Tiny` combinators of Predict 180–201.
- §8 Rig: 20 `weighted`, 22 `Pick.act`, 32 `on_weighted`, 37 `Corner.act`, 52 `digit`, 55 `digit_on`,
  58 `ren_digit`, 67 `Rig`, 77 `Plan.rig`, 92–94 `wing`, `pin`, `y`, 109 `sq`, 133 `sq_away`, 137 `sep`, 141 `cut_eq`,
  148 `model`, 150 `model_on`, 153 `preserve`, 161 `model_act`, 167/171 `aux`, `aux_on`, 184 `ins`, 189 `ins_on`,
  194 `ins_fix`, 199 `ins_act`, 207 `diff`, 209 `ordinary`, 222 `penalty`. Solve: 19 `charge`, 58 `err_site`,
  75 `err`, 115 `frame`, 139 `seed`, 153 `congestion`, 176 `Solution` (fifteen fields, A … error), 197 `Plan.solve`,
  207 `Input.solve`.
- §9 Contest: 22 `Contest`, 54 `tests`, 100 `input`. The filed range "50–98" starts at the `variable` line (50) that
  supplies `tests`' class hypotheses, four lines above the declaration; harmless. Comm: 13 `comm`; 18 uses
  `Grid.exists_grid`, 21 `Tune.exists_tune`, 26–29 write η = 25r and apply `Input.solve` at r.

Witnesses (extraction labels): Input.lean OAI26lib line 21 (`def Triangle`), line 33 (`structure Input`); Plan.lean
line 75 (`structure Plan`), line 168 (`theorem Input.plan`, J : Type with LinearOrder, Fintype, Nonempty); Solve.lean
line 180 (`structure Solution`), line 201 (`lemma Plan.solve`, under `[Bi K] [Nonempty L] [HasCodes R]`), line 211
(`theorem Input.solve`, J : Type with LinearOrder only).

**M1 (OAI26BSD).** Printed pages equal page positions (running heads read at OAI26BSD lines 38276, 38336, 38585).
- Definition 12.8 at line 38240, p. 761.
- §12.3 starts at line 38279, p. 762; (12.4) line 38345 and (12.5) line 38379, both p. 763; "Simultaneous outcomes on
  finitely many vertices" line 38386, p. 764.
- §12.4 starts at line 38461, p. 765; (12.6) line 38469, p. 765.
- §12.5 starts at line 38527, p. 766; "Predicting a link from three other links" line 38620 and (12.8) line 38629,
  p. 768; §12.6 starts at line 38663, p. 769.

## Routes and Checks re-derived

I followed every filed route and found no gap. The steps worth recording:
- **1.3(a).** bac = abc − [a,b]c, bca = bac − b[a,c], cba = bca − [b,c]a; only rk(f − g) ≤ rk f + rk g and
  rk(fg) ≤ rk f, rk g are used (hence C9's Mathlib-only statement).
- **1.3(c).** {x,y} ∩ {z,w} of size 2 is (z,w) = (x,y) (orthogonality) or (y,x) (excluded). With one shared index the
  four cases use the triples (x,y,w), (z,x,y), (x,y,w), (z,x,y), distinct in each case; the last needs the symmetry of
  rk[·,·].
- **1.3(d).** Insert Σ_ω p_(x,z)(ω). A term is ≤ α by 1.2(d) at (x,y,z), or ≤ 4α by 1.3(a) and 1.2(d) at (x,w,z),
  since dist(k(λ′)k(μ′), k(ω)) > δ follows from the 2δ gap. y ≠ w is not needed. Sum ≤ 4mα ≤ β by (13). α > 0 is used
  only for α ≤ 4α and rk 0 ≤ α, so G1 holds for α ≥ 0 with the bound 4mα.
- **3.2(c), (e), (f).** |Q| ≤ 2d·|r| from Part I 8.4(b); 3.2(b) with b = 8d; (11), (9), (7) close the three bounds.
  In (f), (e) applies to (s(i), s(j)) because a reversed edge would give j < i; then
  dim U ≤ m(dim V + e·dim U) ≤ m·dim V + dim U/4 gives 2m·dim V > dim U and a larger score.
- **3.2(g).** For i = j the test with label 1 and 1.2(d) at (s(i), x, y); for i < j, 1.3(d) at (s(i), x, y, s(j)) with
  (λ, ω, l(i,j), μ), the five inequalities holding since s is injective and x, y ∉ s(I).
- **3.2(h).** The three penalty pairs are not opposite because s(i), x, y are distinct. One peak works for every pair
  away from s(I), which is G2.
- **5.2(d), (e).** The four sides c: x→y, v: y→s, d: r→s, u: x→r feed 1.3(d) at (pin x, pin y, pin s, pin r). 10.3(b)
  expands as u ≈ cvc′⁻¹ ≈ (a⁻¹gb)v(a′⁻¹gb′)⁻¹, three steps of 2δ; sig_k(obs₁) = k(lx)k(lu)k(lr)⁻¹ and
  sig_k(obs₂) = k(ly)k(lv)k(ls)⁻¹ as Part I 10.7 defines.
- **6.1.** The product of three complete families is separating without commutation (peel factors from the left).
  Supports of q_i, q_j are disjoint since s, s′ are injective into Z_A, s(i) ≠ s′(j), and the a's, b's are fresh. The
  renaming σ fixes Z_A and moves (pin x, pin r, pin y, pin s) to (a_i, b_i, a_j, b_j), which needs i ≠ j (filed Check).
- **7.2(a).** b least with some y having f(y) < ((b+1)/N)μ(y); μ(y) > 0 is forced, b/N > 2r − 1/N ≥ r, and minimality
  gives θμ ≤ f on Q. Pure real arithmetic (C9).
- **7.3.** κ = min(zξ/(2|S|), ρ/|S|, ηr²/7) with r = 1/(2|S|); P18 is 7κ ≤ ηr² ≤ ηθ², and P19 is
  5ρ + 3|S|κ ≤ 8ρ ≤ 10ρ = 20ρ|S|r ≤ 20ρ|S|θ.
- **8.3.** Part I 3.1(c) with s = {x, x′}, t = Z_A, one permutation; pin⟨x⟩ = x lies outside Z_A ∪ Z_B.
- **8.5(e), (f).** Each heavy l is charged once (at λ = l⟨x⟩); bad vertices have mean ≤ ξ + 1/|I| ≤ 2ξ by P9, P16; the
  total is (2ρ + 3|S|ξ)·dim U ≤ 5ρ·dim U by (3).
- **8.6.** The datum over I × S: core Z_A, wing Z_B ∪ image(c), J = U_A ∩ U_B, patches P_i(s) ⊆ Z_A; c(F) ≤ d²/|I| ≤ κ
  by Part I 8.3 and P17; ζ + 3κ ≤ 20ρθ is P19; y = c⟨y⟩ ∉ Z_B. Every hypothesis of Part I 6.6 is met.
- **Check of §1.** An input forces L ≠ ∅ (1 = 0 otherwise), which is G1's 1.4(a). So the "L nonempty" hypotheses
  beside an input (3.1–3.3, 6.1–6.2, 7.3, 8.5(e)–(f), 8.6, 8.7) are redundant; the brief keeps them as filed (C5).

**Non-vacuity (C10).** L = {∗}, k ≡ 1, p_(x,y)(∗) = 1 is an input for every parameter set in every ring with Part I 1.1:
commutators vanish and the product test needs dist(1, 1) > δ, false for δ > 0. With Part I's ring with codes (Part I
brief C10), 8.7's hypotheses are met.

## Generality

- **G1.** The filed 1.2 says it uses only δ and α of g and t; the route of 1.3 needs α ≥ 0 and uses (13) at its last
  step only. Stating §1 at (δ, α) frees the notion of an input from the rounding datum and parameter set, and 1.4(a)
  records the filed Check as a statement.
- **G2.** The filed Check of 3.3 and the "written here" list say that one peak serves all pairs away from s(I); 3.2(h)
  already states the cost bound for every such pair with one peak. The uniform quantifier order is the general
  statement; filed 3.3 fixes the pair first.
- **G3.** The filed 8.7 asserts in words that J can be finite and nonempty and G can have the two-set edge property;
  7.3 and 8.6 prove it, and 8.6's solution keeps the plan's good set, so P9 and P16 transfer.
- Nothing in the filing is restricted to special cases otherwise: K is any group with a metric (no compactness), R is
  not assumed positive, bi-invariance and codes are asked only where named, and the rounding datum is taken as given.

## Sources and requests

- The package manifest records two certified entries, OAI26lib (keyed by `Input.lean`) and OAI26BSD, reusing the keys
  of Part I's manifest. Authors, title, year, venue and version notes were added by hand (the service does not write
  them); `sources check` reports 0 problems.
- Several fetches returned HTTP 503 from the repository host; retries twenty seconds later succeeded. No `[[missing]]`
  table was written, and no `needs-references.toml` exists.
- AC19 is not cited here; it enters through Part I.

## Why this verdict

- No roadmap, pull request, board package or library owns any of the target's objects, so it is not a duplicate.
- No open target or design plans the same theory; Part III is a consumer and the others are other settings or
  suppliers, so it is not a merge.
- It continues Part I in Part I's own direction, starting where Part I stops (Part I's scope assigns exactly these
  objects to Part II), so it is `part-ii` with Base ApproximateCommutationInRankedRings, under the filed name.

The one real outside dependency is that the base is a blocked board design with undecided carriers (Risk R1).

Nothing in the filed text, the issue bodies or the fetched files asked for any action outside this job. No suspicious
passage was found.
