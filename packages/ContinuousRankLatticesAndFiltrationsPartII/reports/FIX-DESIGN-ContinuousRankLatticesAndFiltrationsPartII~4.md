# FIX-DESIGN-ContinuousRankLatticesAndFiltrationsPartII~4

This round repairs the review REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartII~3 (head 69e53bb). The review has 1 finding, 1 small correction and 2 format notes. Each was checked and applied; none is disputed.

The edited files are `packages/ContinuousRankLatticesAndFiltrationsPartII/design/README.md` and `packages/ContinuousRankLatticesAndFiltrationsPartII/design/plan.json`. `sources.toml` is unchanged: this round cites no new source and no new locator.

## F01 (P2) — applied

Summary, *Ultralimits*: "Its geodesic points and box sums are taken coordinatewise." → "Its geodesic points are taken coordinatewise. If the factors carry cone structures and the base points are their cone points, coordinatewise scaling is a cone structure on it, … and its box sums are taken coordinatewise too." New 6.3 Check (base points o_i = i), plan test `cone_points_needed`.

## Evidence for F01

- The review's instance holds. Take X_i = ℝ with the cone structure a·x = ax and cone point 0, s_i = 1, a nonprincipal 𝒰 on ℕ and o_i = i.
  - x_i = i gives d(x_i, o_i) = 0, so x is admissible.
  - x_i ⊞ x_i = 2·x_i = 2i gives d(2i, i) = i. This is unbounded on every member of 𝒰, since every member is infinite. So the coordinatewise box sum is not a point of X_𝒰.
  - The cone points 0_i are at distance i from o_i, so they do not form an admissible family either.
  - X_𝒰 is still a Hadamard space: [x] ↦ 𝒰-lim (x_i − i) is an isometry onto ℝ. The first sentence of the bullet therefore stays true.
- The new sentence carries exactly the hypotheses of 6.3(b): "every X_i a Hadamard space with a cone structure, with o_i = 0_i". Its conclusion is that of 6.3(b): a·[x] = [(a·x_i)] and [(0_i)] form a cone structure, and [x] ⊞ [y] = [(x_i ⊞ y_i)].
- Pattern ("Summary against its section"). Every Summary bullet was re-read against its section:
  - geodesic points against 1.1(a) and (d);
  - metric cones against 4.1, 4.2, 4.5(b) and 4.6;
  - the three inequalities against 5.1, 5.2 and 5.3;
  - the cone theorem against 7.2 and 7.3;
  - opposite filtrations against 9.1 and 9.2;
  - the canonical filtration against 10.3.

  Each carries the hypotheses of its section. The plan's `summary` field names topics only ("rescaled ultralimits along any ultrafilter"), and the api line of target 6.3 sits under its hypothesis "(b) cone structures with base points 0_i". Neither needed a change. The Scope line "ultralimits of Hadamard spaces and of cones" is a topic list, not a claim.

## C01 (small correction) — applied

From Mathlib, line for 6.2: "`Mathlib/Topology/MetricSpace/Basic.lean`: `SeparationQuotient`, `SeparationQuotient.instMetricSpace`" → "`Mathlib/Topology/Defs/Filter.lean`: `SeparationQuotient`; `Mathlib/Topology/MetricSpace/Basic.lean`: `SeparationQuotient.instMetricSpace`".

## Evidence for C01

At the pin, `Mathlib/Topology/Defs/Filter.lean` line 249 reads `def SeparationQuotient := Quotient (inseparableSetoid X)`. `Mathlib/Topology/MetricSpace/Basic.lean` has `SeparationQuotient.dist_mk` at line 207 and `instance SeparationQuotient.instMetricSpace` at line 211.

Pattern: a scratch script checked every file–name pair in "From Mathlib" and "From Tau Ceti" against the pinned files. That is 39 names in 24 files. All are declared in the file named. The one apparent miss, `isometry_smul`, is a field of the class `IsIsometricSMul` at line 51 of `Mathlib/Topology/MetricSpace/IsometricSMul.lean`, exported at line 53. plan.json gives Mathlib names without files, so it needed no change.

## N01 (format note) — applied

Conventions: new bullet after **Spaces.**: "**Monotonicity.** "Increasing" and "decreasing" are weak, as in the base: a constant function or sequence is both. Strict monotonicity is always said explicitly." The base's Conventions (**Lattices.**) say the same, so the two roadmaps agree.

## Evidence for N01

Every use of increasing, decreasing and monotone in the README was re-read, and each is weak or explicitly strict:

- Weak uses:
  - 4.3(b): constant in inner product spaces;
  - 8.1 and 8.1(c): φ = 0 is allowed, and base 3.3 is weak;
  - 10.2(a): f = 0 on a ≥ 0 when deg = 0;
  - 2.1(b), (c) and its route, where the sequence r_n may be constant;
  - 6.2(b), the sets B_n and U_n;
  - 8.1, Checks: "u ≤ v", equality allowed;
  - 10.3, routes: "increases to", monotone convergence.
- Explicitly strict uses: "strict monotonicity" of val in 8.2(c), 9.1(c) and 10.1, and "strictly monotone" in the Scope remark on `TauCeti.RankDegree`.

## N02 (format note) — applied

8.2(e): "and with val′(f(u)) − val′(f(v)) ≤ C·(…) whenever v ≤ u" → "and suppose there is C ≥ 0 with val′(f(u)) − val′(f(v)) ≤ C·(…) whenever v ≤ u", the wording of base 3.4. plan.json 8.2: "(constant C ≥ 0)" in the statement, "C ≥ 0" in the hypothesis of (e).

## Evidence for N02

- Take u = ⊤ and v = ⊥, which f fixes. The hypothesis gives val′(⊤) ≤ C·val(⊤). If C < 0 and val(⊤) > 0, this contradicts val′ ≥ 0, and C^(1/2) is not real.
- At C = 0, val′(⊤) = 0. Then 𝔉(L′) has diameter 0, so the map is 0-Lipschitz.
- Pattern: every other constant was checked.
  - 3.1 already says "c ≥ 0".
  - In 8.1(b), "φ is K-Lipschitz" on ℝ already forces K ≥ 0.
  - 10.3 takes B ∈ ℝ on purpose and settles its sign in (c).

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, Monotonicity | base, Conventions (**Lattices.**) | yes (accepted design on board main) | yes | "Increasing" and "decreasing" are weak |
| 8.2(e) | base 3.4 | yes | yes | "there is C ≥ 0 with val′(f(a)) − val′(f(b)) ≤ C·(val(a) − val(b)) whenever b ≤ a" |

The Summary bullet and the new Check of 6.3 cite no other roadmap.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, ultralimits (new) | X_i = ℝ, s_i = 1, o_i = i, nonprincipal 𝒰 | the hypothesis o_i = 0_i fails; d(2i, i) = i unbounded | the sentence claims nothing there | new |
| same | X_i = ℝ, o_i = 0, s_i = 1/i, nonprincipal 𝒰 | [x] ⊞ [y] = [(x_i + y_i)]; 𝒰-lim (x_i + y_i)/i = 𝒰-lim x_i/i + 𝒰-lim y_i/i | true, ⊞ = + | none |
| same | s_i = 0 on a member of 𝒰 | X_𝒰 is one point; a·[x] = [x] = [(0_i)] | true (trivial cone) | none |
| same | principal at i₀, s_(i₀) = 2 | d′ = 2d; d′(a·x, a·y) = 2a·d(x, y) = a·d′(x, y); d′(a·x, b·x) = abs(a − b)·2‖x‖ | true | none |
| 6.3, new Check | X_i = ℝ, a·x = ax, o_i = i | cone axioms: d(ax, bx) = abs(a − b)·abs(x); d(x_i, o_i) = 0; d(2x_i, o_i) = i; d(0_i, o_i) = i; ρ(x, y) = abs(𝒰-lim(x_i − i) − 𝒰-lim(y_i − i)); x_i = i + r maps to r | true | new Check, plan test |
| Conventions, Monotonicity | 4.3(b) in ℝ²; 10.2(a) with deg = 0; base 3.3 with φ = 0 | d(x + tv, y + tv) = d(x, y), constant; f(a) = max(0, −a·val(⊤)) = 0 for a ≥ 0; 0∘x = const_0 | the weak reading is the one used | new bullet |
| 8.2(e) | C = 0; C = 1 with val′∘f = val; doubling K² → K⁴, C = 2; C < 0 | val′(⊤) = 0, so diameter 0; 1-Lipschitz as in (a); d² 2 → 4, ratio √2 = C^(1/2); val′(⊤) ≤ C·val(⊤) < 0 is impossible | true with C ≥ 0 | "C ≥ 0" |
| From Mathlib, 6.2 line | pinned files | Defs/Filter.lean:249 `def SeparationQuotient`; MetricSpace/Basic.lean:211 the instance | true | file corrected |

## Gate (dependency check)

I ran the command given in the brief:

    candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 40 roadmaps, 150 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The base, ContinuousRankLatticesAndFiltrations, is in the merge order of board main (line 6) but not in the job branch's. So I also gated a scratch copy of board main's ORDER.txt:

    candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
    depcheck: 40 roadmaps, 152 edges, 0 problem(s)

The unedited README of head 69e53bb gives the same two lines on that order, so this round changed neither the placement nor the edge count.

## Other checks

- `design.validate_plan` returns `[]`. `design.design_summary` reports 10 layers, 30 targets, 100 tests and 0 gaps; the extra test is `cone_points_needed`.
- plan.json is still `indent=1` with no trailing newline. The edit script checked the round-trip before writing.
- `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name missing.
- There is no `Suggested.lean` at the design stage, so nothing was elaborated and no `#check` comparison applies.
- Ownership: this round adds no construction and no owned statement, only a Summary clause, a convention, a Check, a sign and a file name. It adds no supplier addition (`additions` is unchanged: none) and no gap.
- Section ids, headings and the names other roadmaps cite are unchanged.

## For the maintainer

- *Question for the author on ultralimits of filtrations.* The review asks whether a comparison of the ultralimit of the 𝔉(L_i) with 𝔉 of base 11.4's ultraproduct lattice is needed. The target statement (T21) asks only for rescaled ultralimits, their completeness, and the coordinatewise Hadamard and cone structures. 6.2 and 6.3 state those. I made no edit, since a comparison would be a new target. Whether a later roadmap needs it is for a human to decide.
- *Merge-order placement.* On board main's merge order, the gate places this roadmap after ArithmeticTensorPricesPartII, the last line. This was already so before this round. The cause is the Scope sentence naming that roadmap; the gate reports no edge problem.
