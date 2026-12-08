# FIX-DESIGN-LocalUniformization~3: repair of the round-2 review

Review settled: `REV-DESIGN-LocalUniformization~2` (one finding F01, one question R01, small
corrections C01–C03, format notes N01–N03). Files changed: `packages/LocalUniformization/design/README.md`,
`packages/LocalUniformization/design/plan.json`, `packages/LocalUniformization/sources.toml`.

## F01 (P2) — applied

The finding is right. A blow-up along an effective Cartier divisor is an isomorphism, so "a finite
composite of blow-ups along nowhere dense closed subschemes" does not control the centre, and the
log definition (T24 Definition 2.1.6 (ii)) counts the centre: the review's instance (identity of
`A²_ℚ` = blow-up along `V(y² − x³)`, `f⁻¹(D ∪ W)` the cusp) meets the old contract and breaks the
route.

Old → new. §6.2 route: "apply §7.7 to the resolved `X₂` and the ideal of the preimage of `D` together
with the centre … realised by blow-ups … the composite is a log desingularization" → `J` is the ideal
of the preimage of `D ∪ Y₂`, the principalizing blow-ups are centred over `V(J)`, the composite's
centre is `Y₂` plus the images of these centres (Tag 080B (1)), so `D ∪ Y = D ∪ Y₂` and
`f⁻¹(D ∪ Y) = Supp(J·O_{X₃})`. Gap `needs` (plan), §6.2 *Needs:* and the contract under
ResolutionOfSingularitiesCharacteristicZero: "along nowhere dense closed subschemes" → "on a regular
`X`, … whose centres lie, as sets, over `V(J)`". The review's instance is a new §6.2 Check (and plan
test `cartier_centre`).

Where this differs from the suggested repair: the clause is restricted to regular `X`. §7.7 is
stated for reduced, possibly singular `X`, where `X′` must be regular; with `J = O_X` on a singular
`X` the centres must meet `Sing(X)`, which is not over `V(J) = ∅`, so the unrestricted clause would
ask the supplier for a false statement. §6.2 applies §7.7 only to the regular `X₂`.

Pattern repaired: §3.3, second bullet, whose route was silent on the boundary in the log case, now
says the composite of `Bl_{Z₁}` and `Bl_{Z₂}` is centred at `Z₁ ∪ f₁(Z₂)` (Tag 080B (1)), applies
the hypothesis to `(X₁, f₁⁻¹(D ∪ Z₁))`, and uses `f₁⁻¹(f₁(Z₂)) ⊆ Z₂ ∪ f₁⁻¹(Z₁)`. Other composites:
§6.2's non-log half and §7.3 (T24 Theorem 2.3.1, whose §7.2 input already names the centre in
`f⁻¹(V(t₁⋯t_n) ∪ Z)`) need no change; §6.3 uses JM12's proper birational `Y`, not a blow-up.

The plan's gap `detail` now gives this argument and the locator in Temkin 2008 (new manifest key
`T08`, below), also cited in the contract and in References.

## R01 (question) — applied

Answered from Temkin 2008 (arXiv v2, the refereed text, read from the sources service), the source of
ResolutionOfSingularitiesCharacteristicZero §7.7. Theorem 1.1 (iii) (T08 lines 88–93) gives semi-strict
embedded resolution; by Definition 2.2.6 (T08 lines 513–521) a desingularization of a pair `(X, Z)` is
a single blow-up making `X′` regular and `Z ×_X X′` monomial, and by Definition 2.2.10 (iii) (T08 lines
554–558; also the introduction, lines 83–87) semi-strict means centred in `(X, Z)ssing`, the complement
of the strictly monomial locus. That locus contains `X_reg ∖ Z`, so for regular `X` the centre lies in
`Z = V(J)`. Lemma 2.1.4 (T08 lines 300–302) keeps `T`-supported blow-ups closed under composition, and
the Bierstone–Milman theorem quoted there (Theorem 2.2.11, T08 lines 565–568) also centres every blow-up
over `(X, Z)sing`. So yes: on a regular ambient scheme the blow-ups are centred inside `V(J)`. The
gap asks for this ("centres over `V(J)`"), not for the review's weaker fallback.

The two are equivalent here anyway. §7.7 preserves `Reg(X)∖V(J)`, so on a regular `X₂` the
exceptional set lies over `V(J)`. A proper birational map is surjective. So if every centre's
preimage lies in the SNC support (which lies over `V(J)`), every centre lies over `V(J)`.

## Small corrections and format notes (all applied)

- C01: §3.5 now opens "let `E` be a function field over `K`, … `R ⊆ V_E ∩ K` a regular local ring
  with fraction field `K` dominated by `V_E`". This matches KK05 §1 (KK05 lines 87–92: `R ⊆ O_P` a
  subring of `K` with `Frac R = K`) and Lemma 5.1 (lines 570–576, `R`-models of `E` and `F`). The plan's
  3.5 hypotheses follow. The converse clause (`R′ ⊆ V_E` with fraction field `E`, KK09 Lemma 3.7) is
  unchanged.
- C02: the route of §5.4 now disposes of the trivial valuation before applying §5.3 with `t = 1`.
- C03: under "Owned here", after "No other roadmap states any of these", the README now names the two
  special cases. LogCalabiYauPairs §3.2 `v_{c,w}` is `val_{t,w}` at the generic point of a strict normal
  crossings stratum. IntegralClosureOfIdealsAndReductionsPartII §12.9 `v_w` (nonzero `w ∈ ℕ^d`) is
  `val_{X,w}` restricted to `k[X₁, …, X_d]`. Both were read at the heads of their open pull requests.
  LogCalabiYauPairs is named only in Scope, not as a supplier, and the dependency check reports no edge
  problem.
- N01: `TauCeti.IsIntegralClosure.isNoetherianRing` (Krull–Akizuki) is not used by any route. It is
  removed from the §0.3 *Needs:*, the Layer 0 Dependencies, the plan's 0.3 prerequisites, the
  "Already in the library" sentence and the Tau Ceti supplier contract. No other statement cited it.
- N02: the six code-font proposals are now prose: "the Abhyankar inequality for local rings" (§0.3);
  "existence and uniqueness of the monomial valuation" (§1.2); the italic terms *local blow-up* (§2.1)
  and *local uniformization* (§3.1), without their identifiers; "the smooth uniformization of
  valuations without transcendence defect" (§5.1); "the reduction to height one" (§7.1). The proposed
  Lean names stay in the plan's `name` fields. No backticked name of this roadmap's own remains in the
  README (the scratch gate below shows `readme-ids-missing=0`).
- N03: `K10`, `Te03`, `K04`, `Z44c`, `A56s` and `A66` are removed from `sources.toml`. The README cites
  none of them. K10's lemmas reach the roadmap only through DefectOfValuedFields §8.1. The four
  uncertified works have no exact locator and are used nowhere. No key was renamed; `T08` is new
  (F01).

## Checks

Dependency check (command of the brief), output in full:

    candidate: LocalUniformization is not in the merge order yet; checked as if placed after IntegralClosureOfIdealsAndReductionsPartII (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 233 edges, 0 problem(s)

No UPWARD or CYCLE line. The roadmap count rose from 51 to 52 with the Scope mention of
LogCalabiYauPairs; the edge count is unchanged.

- Plan: the worker's `design.validate_plan(plan, "LocalUniformization")` returns `[]`.
- Full gate on a scratch copy of the README (with a placeholder `Suggested.lean` and `metadata.toml`,
  since a design has neither): `latex=0 tex=0 readme-ids-missing=0 round-labels=0
  statement-hygiene=0 private-paths=0 prnum=0 layer-ids=0 target-ids=0 long-fences=0 source-material=0`.
  It fails only on `depcheck` ("NOT IN ORDER", expected for a design) and `git` (the scratch copy is
  not a repository).
- `roadmaps resolve` on the README: one unresolved citation, "DefectOfValuedFields §8.1", the same as
  before. That roadmap is an accepted design on the board and was read there. No Lean names are
  unresolved.
- Lean: there is no `Suggested.lean` at the design stage, so nothing was elaborated and no `#check`
  file was run.
- Ownership against open pull requests: no new construction is owned here. The only new object is a
  clause asked of the existing supplier. For C03, the monomial valuation was searched by object
  across the open heads and main with `roadmaps grep`. Only the two special cases named above and
  the uses listed by the review were found.

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §6.2 log route: `D ∪ Y = D ∪ Y₂`, `f⁻¹(D ∪ Y) = Supp(J·O_{X₃})` | `A²_ℚ`, `D = V(xy(x−y))`; `A²_ℚ`, `D = ∅`; cone `z² = xy`, `D = ∅`; `X` regular | `Y₂ = ∅`, `J = (xy(x−y))`, one blow-up at the origin ⊆ `V(J)`, `Supp = E ∪` three disjoint transverse lines, snc; `J = O`, no centres, `f = id`, `f⁻¹(∅) = ∅`; `Y₂` = vertex, `J` = ideal of the smooth conic `E`, already invertible snc, `f⁻¹(Y₂) = E`; `Y₂ = ∅`, `X₂ = X` | holds |
| §6.2 old contract (the review's instance) | identity of `A²_ℚ` as `Bl_W`, `W = V(y² − x³)` | `f⁻¹(D ∪ W)` = cusp, singular at the origin, not snc | fails under the old wording; now a Check |
| `J` nonzero at the generic point | `D ⊊ X` in integral `X`; `Y₂ ⊆ Sing(X)` (§7.5 centres avoid `Reg(X)`) | generic point of `X₂` maps to that of `X`, not in `D ∪ Y₂` | holds |
| Gap clause, restricted to regular `X` | §7.7's Checks: unit ideal on regular `X`; `(x²y³)` on `Spec k[[x,y]]`; singular `X` with `J = O` | identity (no centres); identity; centres needed in `Sing(X)`, not over `V(J) = ∅` | holds only with the restriction, which is stated |
| T08 semi-strict ⇒ centres in `V(J)` | `(X,Z)sreg ⊇ X_reg ∖ Z`; regular `X` | centre ⊆ `(X,Z)ssing ⊆ Sing(X) ∪ Z = Z` | holds |
| §3.3 log composite: `f₁⁻¹(f₁(Z₂)) ⊆ Z₂ ∪ f₁⁻¹(Z₁)` and the equality | `Z₁` = origin of `A²`, `Z₂ = {p}`, `p ∈ E`; `Z₂ = {q}`, `q ∉ E`; `Z₁ = ∅`; `D = V(xy)`, `p = E ∩` strict transform of `V(x)` | `f₁⁻¹(origin) = E ⊆ f₁⁻¹(Z₁)`; `f₁⁻¹(f₁(q)) = {q}`; `f₁ = id`, equality trivial; both sides `f₂⁻¹(x̃ ∪ ỹ ∪ E)` | holds |
| §3.5 with `E` over `K`, `R ⊆ V_E ∩ K`, `Frac R = K` | §5.1 (`R = K = k`, `E = k(T)`); §5.2 (`dim R ≤ 2`, `E = K(T)`); Check `E = ℚ(t)`, `R = ℚ`; `E = K`, `R = V_E` | `m_k = 0 = m_{V_E} ∩ k`; `Frac R = K` ✓; `V_E ∩ ℚ = ℚ` ✓; `R = V_E ∩ E` ✓ | every use satisfies it |
| §5.4 trivial case | `F = k(x)`, `v` trivial | only `R = F` (`m_R = m_v ∩ R = 0`); `0 + 0 = 0 = dim F`; `val_{∅,()}` trivial (§1.2, `α = 0`) | holds |
| C03: `v_{c,w} = val_{t,w}` | `A²`, `D = V(xy)`, origin, `w = (1,2)`; `f = x + y²` | both `min(α₁ + 2α₂)`: `min(1, 4) = 1` | holds |
| C03: `v_w = val_{X,w}` on `k[X]` | `w = (1,0)`, `f = x + y`; `w = (1,1)`, `f = y² − x³` | `0 = 0` (§1.2 Check); `2 = 2` | holds, including zero weights |
| N01 removal | the routes of §§0.1–7.3 | no step uses Krull–Akizuki | nothing depends on it |

## Sources

- New: `T08`, Michael Temkin, *Desingularization of quasi-excellent schemes in characteristic zero*,
  Adv. Math. 219 (2008), arXiv:math/0703678v2. It was fetched by the sources service from arXiv
  (open repository, certified) and recorded with locator "Theorem 1.1 (iii); Definitions 2.2.6,
  2.2.10 (iii)" and a version note on the numbering. It is cited in the supplier contract and in
  References.
- Removed: `K10`, `Te03`, `K04`, `Z44c`, `A56s`, `A66` (N03).
- No text is missing, so no `needs-references.toml` was written.

## For the maintainer

- The supplier gap `gap:principalization-by-blowups` now asks ResolutionOfSingularitiesCharacteristicZero
  §7.7 for more than before (centres over `V(J)`) but only on regular `X`. Temkin 2008 Theorem 1.1 (iii)
  with Definitions 2.2.6 and 2.2.10 (iii) proves it, which is the supplier's cited source.
- No name another roadmap cites changed. The six identifiers dropped from the README prose were
  proposals and remain in the plan.
- No suspicious instructions were found in the review or in the fetched text.
