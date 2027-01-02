# FIX-DESIGN-OperatorCostsGaugesAndLogVolume~2: repair of the design, round 2

One review: REV-DESIGN-OperatorCostsGaugesAndLogVolume. It has one finding, F01 (the
review's "Verified sound" section also calls it R01), five small corrections (C01–C05) and one
format note (N01). All were checked against the sources. F01 and every small correction and note
are applied. C03 is applied in the second form the review offers, because the filed text carries
the hypothesis.

## F01 (P2) — applied

Verified. GrowthBoundsAndRankEstimatesForDepthMatrices is not under `TauCetiRoadmap/` on main
(content checkout at c36cd47), not in `merge-order/ORDER.txt`, and not in
`scratch/open-pull-requests.md`. On the board, `packages/GrowthBoundsAndRankEstimatesForDepthMatrices`
holds `filed.md`, `target.md`, `sources.toml` and a triage report, and no design. So no heading `1.1`
or `1.2` exists, the six section-check lines were real, and `plan.json` had `"gaps": []`. The supplier
is not a roadmap on main, so an addition to it cannot be written (brief, "Writing an addition", step
2). Its statements are therefore planned in this roadmap, in a section of their own.

Change: Needs of 2.5–2.8 cited `GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1/1.2` → they now
cite the new **§2.12 Polynomial allowances and scaled bounds**, placed last in Layer 2. It has the
next free minor id, so nothing is renumbered. §2.12 says it belongs with Layer 1 of that planned
roadmap. It states:

- (a) allowances, closed under sums, products, powers, composition and the shift;
- (b) polynomial bounds, their single-majorant form through `Asymptotics.IsBigOWith` and
  `isBigOWith_top`, and rules (i)–(vi);
- (c) moderate size;
- (d) `σ` and moderate size at a scale, with its equivalent form.

It gives OAI26lib W/Defs, W/Growth, W/Basic and W/Scale locators, three Checks and a Needs line. The
`plan.json` now has a `gaps` entry `polynomial-allowances-and-scaled-bounds` with supplier
OperatorCostsGaugesAndLogVolume and section "2.12 (a section of its own …)". It also has a target
2.12, and `target:2.12` and `gap:polynomial-allowances-and-scaled-bounds` among the prerequisites of
2.5–2.8. The GrowthBounds row left `suppliers`.

Same pattern repaired at every other occurrence:

- the Summary ("provides" → "belong with the planned roadmap …; stated here");
- the Conventions bullets "Polynomial bounds", "Statuses", "Numbering" and "Citation form";
- the Check of 2.5 ("§1.2" → "2.12 (d)");
- Layer 2 `### Dependencies`;
- the Scope bullet ("are stated by" → "belong with …; this roadmap states what Layer 2 uses in
  2.12");
- `### From TauCetiRoadmap.GrowthBoundsAndRankEstimatesForDepthMatrices`, which now says that no
  section of the supplier is cited and that the content is planned in 2.12 above;
- the provenance list (§2.12 line);
- `sources.toml` (OAI26lib locator and `cited_for`).

Every rule the routes of 2.5–2.8 invoke is now a clause of 2.12, matched route by route in the table
below. Example: 2.7 (h) needs `h′ = (σ(T′∘r)/σ(T∘r))·h`, which uses (iii), (v) and the product in
(iv).

## Small corrections and the format note (applied; none disputed)

- **C01** (verified: Mathlib `NormedGroup.ofMulDist'` at Mathlib/Analysis/Normed/Group/Defs.lean:413
  asks `dist (z * x) (z * y) ≤ dist x y`). 1.1 now defines translation invariance as
  `ω_r(z + x, z + y) = ω_r(x, y)`. The route of 1.2 (b) already translated on the left. The other
  uses are on the commutative `Hom(X, Y)` and were left as they were.
- **C02** (verified: no OperatorCostsGaugesAndLogVolumePartII–V on main, in the open-PR list, in
  `ORDER.txt` or among the board packages). The Scope now reads "outside this roadmap; planned as
  OperatorCostsGaugesAndLogVolumePartII" (III, IV, V likewise). Two more places were repaired on the
  same pattern: the provenance bullet "OperatorCostsGaugesAndLogVolumePartIII treats it" → "outside
  this roadmap, planned as …", and the Names convention "the gauges of …PartII" → "the gauges planned
  for …PartII".
- **C03** (verified: along `⊥`, the liminf in `[0, ∞]` is `∞` and the limsup is `0`). The filed §3
  (c) has "if l is nontrivial", and the statement is true, so I took the review's second option. The
  hypothesis stays, with a deduction sentence: the inequality also holds along `⊥`, and nontriviality
  is kept for its use in (e). The Check "The filter must be nontrivial" now says where (e) uses it.
  `plan.json` 1.3 matches.
- **C04** (the manuscript, OAI26SAC2 lines 19094–19098, p. 389, compared). The "four further facts"
  bullet is rewritten from the roadmap's side. Each clause now names the statement here first, and
  the runs "does not change the estimate", "nonzero scalar λ adds log|λ| to" and "part of the index
  set" are gone.
- **C05**. The Scalars convention now carries the four sentences:
  - ring maps send negatives, differences, integer casts and units, with units going to
    automorphisms;
  - intertwiners are added and negated in Mathlib's preadditive structure on `CategoryTheory.Action`
    (instance at Mathlib/CategoryTheory/Action/Limits.lean:328);
  - for commutative `R`, each operator of the action intertwines it with itself;
  - the same cancellation checks intertwining, and the inverse of an intertwining isomorphism
    intertwines.

  The filed "unbundled endomorphisms" sentence was already carried in its form at the pin
  (`End.homEquiv`, in the Conventions and the provenance section).
- **N01**. "The filed text of this roadmap names these planned roadmaps as using it" → "Planned
  roadmaps that use this one:". "the family members that cite it most often" → "among further
  roadmaps of the same family".

## Adversarial pass on the added and changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.12 (a) constants, `x⁺`, `P + Q` | `c = 5`; `P = Q = x⁺` | `5 ≤ 2³ ≤ (2+x)³`; `2x ≤ (2+x)²` on `x ≥ 0` | true | none |
| 2.12 (a) `P∘Q`, shift | `P = (2+x⁺)², Q = x⁺`; `P = x⁺` shifted, at `x = 0, −3` | `P(Q(x)) = (2+x)²`; `P(1) = 1 ≤ 4`, `P(−2) = 0 ≥ 0`; generally `(3+x)^n ≤ (2+x)^(2n)` as `3 + x ≤ 4 + 4x + x²` | true | none |
| 2.12 (a) degenerate `n = 0` | zero allowance; constant `1` | `0 ≤ 1`, `1 ≤ (2+x)⁰ = 1` | true | none |
| 2.12 (a) Check | `e^x`, `n = 1, 2`; identity | `e² ≈ 7.39 > 4`; `e⁶ ≈ 403 > 64`; `−1 < 0` at `x = −1` | both excluded; `x⁺` passes | Check added |
| 2.12 (b) single-majorant form | `f_k = k, v_k = k`; `(2 + x⁺)^n` at `x = −1` | `k ≤ (2 + k)¹`; `2^n ≥ 0`, nondecreasing | true | none |
| 2.12 (b)(i) | `K = ∅`; constant `c` | vacuous; `|c| ≤ |c|` | true | none |
| 2.12 (b)(iv) | `f = g = v` on `ℕ` | `f·g = k² ≤ (x⁺)²`; `|max|, |min| ≤ |f| + |g| ≤ 2x⁺` | true | none |
| 2.12 (b)(v) direction | `f_k = k², v_k = k, v′_k = k²` | `k² ≤ (x⁺)²`; `k ≤ k²` on `ℕ` (`0 ≤ 0` at `k = 0`); composite `k² ≤ (k²)²` | true | none |
| 2.12 (b)(vi), wrong variant | composing with `exp` (not an allowance) | `f_k = k` gives `e^k`, not polynomially bounded in `k` | the power bound is needed | none |
| 2.12 (b) Check: one majorant | `f_k = k` in `v = k` and in `v = 0` | `k ≤ k`; `k ≤ P(0)` fails for `k > P(0)` | true | Check added |
| 2.12 (c) both forms | `f_k = e^k, v_k = k`; `a = 0` in the route | `log(1 + e^k) ≤ k + log 2 ≤ x⁺ + 1`; `log(1 + e⁰) = log 2 ≤ 0 + log 2` (equality) | true | none |
| 2.12 (d) scale and its form | `T = 0, 1/2, 1, 1.5, 3`; `f_k = e^k, T_k = k, v = 0` at `k = 0, 1, 10` | `σ = 1, 1, 1, 1.5, 3`; `ℓ/σ ≈ 0.693, 1.313, 1.0000045`, all `≤ 1 + log 2 ≈ 1.693`; `e^k ≤ exp(σ(k)·1)` | true; not moderate at scale `0` | Check added |
| 2.5 Check (form of 2.12 (d)) | `Q(x) = P(x+1)` with `P = 2 + x⁺`, `x = 0` | `P(1) = 3 ≤ 4 = (2+0)²` | true | citation to 2.12 (d) |
| Routes of 2.6–2.8 against 2.12 | 2.6 (a) `p = P(|u∘r| + max(1, h))`; 2.6 (e) `P_m`; 2.7 (a), (c), (e), (g), (h), (i); 2.8 (a), (d), (e) | (i)+(iv)+(vi); (a); (iii)+(v); (iii)+(v)+(iv); (iv)+(i); (c); (iii)+(v)+(iv) and `max(1, T)` by (i)+(iv); `P + 1` by (a); constants by (c) and (i) | every step has its rule | Needs → 2.12 |
| 1.1 left translation invariance (C01) | left word metric on `S₃` with generators `(12), (23)`; discrete modular | `|(23)(12)(23)| = |(13)| = 3 ≠ 1 = |(12)|`, so left- but not right-invariant; 1.2 (b): `ω_(2r)(x+y, 0) ≤ ω_r(y, 0) + ω_r(x, 0)`, `ω_r(−x, 0) = ω_r(0, x) = ω_r(x, 0)`; modular space `{0}` | 1.2 (b) true under the new form, matching `ofMulDist'` | definition changed |
| 1.3 (c) along `⊥` (C03) | `l = ⊥` | limsup `= 0 ≤ ω_r(x, y)`; liminf `= ∞ ≥ ω_R(x, y)`; (e) would give `c_f(t) ≤ 0` | (c) holds, (e) fails | deduction sentence; Check extended |
| Scalars convention (C05) | `ρ : ℤ → End(X)`; `ℤ[t]`; `ℍ` acting on itself by left multiplication | `ρ(−1) = −id`, `ρ(2 − 3) = −id`, `ρ(±1) = ±id`; `ρ(t)ρ(t²) = ρ(t³) = ρ(t²)ρ(t)`; `ρ(i)ρ(j) = ρ(k) ≠ ρ(−k) = ρ(j)ρ(i)` | commutativity needed and stated; inverse: `φ∘a = b∘φ ⇒ a∘φ⁻¹ = φ⁻¹∘b` | sentences added |

No `Suggested.lean` exists at the design stage, so there was no elaboration or `#check` pass. No Lean
name was added to the README: 2.12 writes the library's declarations as plain file names, and the
only new backticked names are Mathlib's `Asymptotics.IsBigOWith` and `Asymptotics.isBigOWith_top`,
checked at the pin (Defs.lean:72, Lemmas.lean:63, namespace `Asymptotics`).

## Checks

Dependency check:

    candidate: OperatorCostsGaugesAndLogVolume is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1121 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check:

    sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The six UNRESOLVED lines of the review are gone.

Citation resolver (`roadmaps resolve`) on the README: no cross-roadmap citation and no Lean name
found nowhere.

`plan.json` parses as JSON and `sources.toml` as TOML.

## For the maintainer

- **Ownership.** §2.12 states material that belongs with GrowthBoundsAndRankEstimatesForDepthMatrices,
  Layer 1. I searched by object (`roadmaps grep` for "polynomial allowance", "moderate size in" and
  "polynomially bounded in") on main and at the open heads: the only hit is an unrelated sentence in
  ComplexMultiplicationAndExplicitReciprocityPartII, and there is no other owner. This roadmap states
  the material because its owner is a triaged package that cannot be cited. When that roadmap has a
  design or reaches main, the package stage should cite its sections and drop the `gaps` entry.
  Section id 2.12 is then kept, never reused.
- **Names.** No name that another roadmap cites changed. The section ids 1.1–3.11 are unchanged;
  2.12 is new.
- **Library past the pin.** `TauCeti/Analysis/Calculus/MeanValue/PolynomialGrowth/Prod.lean` at
  16d634309d holds one theorem on polynomial growth on a compact product, unrelated to allowances.
  Nothing there replaces 2.12.
- **Source files read.** OAI26lib W/Defs.lean, W/Growth.lean, W/Basic.lean and W/Scale.lean were read
  from the worker's cache; the OAI26lib entry's `version_note` already records them. No new source
  and no `needs-references.toml` entry.

## Beyond the filed text

- §2.12 as a section of this roadmap. The filed text cites the supplier's §1(a), (b) and the opening
  of its §2 for these statements and does not state them. The section also has the shift `P(x + 1)`,
  the single-majorant form (this carries the filed sentence on `Asymptotics.IsBigOWith` along `⊤` with
  constant 1) and three Checks.
- The deduction in 1.3 (c) that the liminf inequality also holds along `⊥`, and the matching
  sentence in its Check.
- The explicit quantifier "for all `x, y, z`" and the left form of translation invariance in 1.1.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| General inputs: "GrowthBoundsAndRankEstimatesForDepthMatrices §1(a),(b) and the opening of §2 supply the conventions on bounds and scales", and the "Polynomial bounds" paragraph | Conventions ("Polynomial bounds", "Citation form"); §2.12 | reworded. The section check refuses the filed citation (no roadmap of that name on main or in an open pull request), so it is recorded as a planned gap (`gaps` entry `polynomial-allowances-and-scaled-bounds`). The statement stands in §2.12, said to belong with that roadmap's Layer 1. The `IsBigOWith` sentence is now carried in 2.12 (b) |
| General inputs: "Scalar actions" | Conventions, "Scalars" | reworded; the four sentences C05 names are now carried |
| Statement or topic: what Parts II–V treat | Scope and ownership; provenance bullet on Definition 55.1; Names convention | reworded: "outside this roadmap; planned as …" (C02) |
| §3 (c) | 1.3 (c) | same (hypothesis "if l is nontrivial" kept), with an added deduction (C03) |
| §5, with its Check and Needs | 2.5 | reworded; the citation of GrowthBoundsAndRankEstimatesForDepthMatrices §1(a),(b), the opening of §2 and §2 is recorded as the planned gap above, cited as 2.12 and 2.12 (d) |
| §6 Needs | 2.6 | reworded; the same planned gap, cited as 2.12 |
| §7 Needs | 2.7 | reworded; the same planned gap, cited as 2.12 |
| §8 Needs | 2.8 | reworded; the same planned gap, cited as 2.12 |
| §12, the bullet on four further facts | Provenance, fifth bullet | reworded (C04) |
| Why it matters: the parts that use this one | Downstream consumers | reworded (N01) |
