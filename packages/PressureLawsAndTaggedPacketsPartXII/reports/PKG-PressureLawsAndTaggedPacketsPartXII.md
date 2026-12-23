# PKG-PressureLawsAndTaggedPacketsPartXII: package report

Deliverables: `packages/PressureLawsAndTaggedPacketsPartXII/README.md` (1623 lines, 5 layers, 30
sections), `packages/PressureLawsAndTaggedPacketsPartXII/Suggested.lean` (8 definitions, 2 theorems),
`packages/PressureLawsAndTaggedPacketsPartXII/metadata.toml` (`topic = "math.NT"`, `core = true`, as
PressureLawsAndTaggedPackets), `packages/PressureLawsAndTaggedPacketsPartXII/additions.json` (17 records,
all sections of this roadmap; no unit under `additions/`), and `sources.toml` (OAI26lib locator and
`cited_for` updated). `design/plan.json` is unchanged: no `gaps` entry turned out to be stated
elsewhere. No `needs-references.toml` was written: no source is missing.

The README is the accepted design written out, with the review's three corrections and its format note
applied (below) and the changes this report lists. Every target, Check and worked example of the design
stays, under the design's ids.

## Headline theorems

| Headline | README | Status |
| --- | --- | --- |
| The scalarised two-objective programme, coarse clause | 0.12(b) | stated: `exists_reach_coarse` |
| The scalarised two-objective programme, sharp clause | 0.12(b) | stated: `exists_reach_sharp` |
| The coarse step `Studio(P, κ, C) ⇒ Coarse(κ)` | 2.10(b) | not statable at the pins |
| Calibration and `P(1/2)` from the coarse step, `K` totally complex | 2.10(c) | not statable at the pins |
| The cut, and its general form under calibration | 3.11(c), 3.11(c′) | not statable at the pins |
| The payload; the packet estimates from payloads | 3.13(d), 3.14(e) | not statable at the pins |
| The propagation theorem, with its general forms | 4.15(b), (b′), (c′) | not statable at the pins |

What the unstatable ones lack: the carriers of PressureLawsAndTaggedPackets Layers 1 and 2 (setups of
desks over a number field with tickets, entropies and heights; worlds and tags; batches and their
excess; the interfaces WAPI, the pressure laws, harvest, Gaussian coupons, Gates, Engines, Caps,
Coarse, Calibrated, destruction, Packets). Neither Mathlib nor Tau Ceti has them at the pins (that
roadmap's own `Suggested.lean`, at the head of its open pull request, also declares none of them and
says so), and a roadmap file imports no other roadmap. The module docstring says this, per headline.

The programme of 0.12 is the one headline free of those carriers: regions of pairs in `ℝ²` indexed by
a parameter and a width. It is the analytic engine of the coarse step (2.10(b), via 2.9(b)) and of the
cut (3.11), and OAI26lib proves it (`Sharp/LP/Solution.lean`, `solution`, which I opened: no `sorry` in
`Sharp/LP.lean`, `Sharp/LP/{Exchange, Reach, Coarse, Iterate, Solution}.lean`). The definitions it
needs (`Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft`) are predicates and one
two-field structure on native carriers. I added a fourth headline bullet to the Summary for it, with
the hypotheses of 0.12(b).

## Suggested.lean: elaboration

`lake env lean` on the file, from the content checkout: **2 warnings, both `declaration uses 'sorry'`**
(lines 125 and 137, the two theorems); no other message. Header: `module`, then
`public import Mathlib.Analysis.SpecialFunctions.Log.Basic`; `#min_imports` on a scratch copy printed
"Imports are minimal." No `set_option`, no sorry'd data, no `example`.

`#check @`/`#print` of every declaration in one scratch file, compared with the README:

- `Exchange : ℝ → ℝ → Pair → Pair → Pair → Pair → ℝ → Prop`, fields as 0.12(a) (`t ≥ 0`, cost, copy,
  high shift, low shift).
- `AtWidth : (ℝ → Set Pair) → (ℝ → Set Pair) → ℝ → ℝ → Prop`, high/low/exchange as 0.12(a), the
  exchange slack `Θ * log (8 / (v - u))` for `v ∈ Set.Ioc u 2`.
- `Seed`, `Reach`, `Hard`, `Soft : Region → …`: bodies as 0.12(a) (`Hard` writes `1/M` as `M⁻¹`).
- `exists_reach_coarse`: `∀ {C}, 1 ≤ C → ∃ D, 1 ≤ D ∧ ∀ᶠ t in atTop, ∀ M, rexp (t / 10) ≤ M → ∀ R X Θ,
  0 ≤ X → X ≤ C * t → 1 ≤ Θ → Θ ≤ C * t → Seed R X Θ → Hard R M C (fun g => C * (t + g)) →
  Reach R (D * t) (rexp (-10 * t))`, the README's coarse clause with the same quantifier order.
- `exists_reach_sharp`: `∀ {C}, 1 ≤ C → ∃ D, 1 ≤ D ∧ ∀ M p, 1 ≤ M → 0 < p → p ≤ 1 → ∀ R X Θ, 0 ≤ X →
  1 ≤ Θ → Seed R X Θ → Hard R M C (fun _ => 0) → Soft R p C → ∀ g, 1 ≤ g →
  Reach R (X + D * (p * log (3 / p) + g ^ 6 / M)) (rexp (-g))`, the README's sharp clause.

Every binder is in the declaration's own signature (the file has no `variable`); nothing changed after
the check. The statements match the library's structure `Solution` (`Sharp/LP.lean`, OAI26lib lines
75–91 of the extraction) clause for clause.

Non-vacuity, checked in Lean on a scratch non-module copy (all proved, no `sorry`): the constant region
`R(u, w) = {(0, 0)}` satisfies `Reach R 0 0`, `Seed R X 1` for `X ≥ 0`, `Hard R M C c` for `C ≥ 0`,
`M > 0`, `c ≥ 0`, and `Soft R p C` for `C, p ≥ 0`; and `¬ Reach R x d` for `d < 0`. So the hypotheses
of both theorems can hold together and `Reach` is not trivially true. The README Check of 0.12 now
records the `Seed` and `Soft` instances too.

Text scanners of the gate (run locally on the README and `Suggested.lean`): every count 0, including
`readme-ids-missing`, `sorry-data`, `imports`, `residue`, `statement-hygiene`.

## Review notes applied

| Note | Where | Change |
| --- | --- | --- |
| C01 | 3.14, Checks | `2e^(−8) ≈ 0.00067` replaced by the route's bound `n_K e^(−2n_K g) = 2e^(−4) ≈ 0.0366 ≤ e^(−1)`, with the quantity itself `≤ 2e^(−6) ≈ 0.0050` (`λ_K ≥ 6` at `n_K = 2`) |
| C02 | 4.15, "Where the inputs are proved" | destruction credited to PressureLawsAndTaggedPackets §5.8 alone (its caps to §2.13 there); Gaussian coupons credited to the planned PressureLawsAndTaggedPacketsPartIV (from the sensor laws at a degree-one place), as the filed text itself says ("the coupons themselves are Part IV §9") and Part IV's design (its 4.9(a), read at the head of its board submission) states. The review's wording "no roadmap states it yet" was not used: it is a claim about the whole project and a dated phrase |
| C03 | 0.12, route of (c) | the infimum over `h` first, then `(1 − z)` times it plus `z` times `B_T((1 − z)s) ≤ l.x + (1 − z)s(l.d + 1)`, the affinity in `s` (`(1 − z)(2 − z)s + z(1 − z)s = 2(1 − z)s`, the concavity of `B_T`), then the infimum over `l`; also the use of `(3 − z)sk ≤ 3sk`. This is the library's proof (`Sharp/LP/Exchange.lean`, `exchange`, a combination `(1 − z)·main + z·extra`) |
| N01 | Conventions (Numbering), Layer 0 opening, 3.13 route, 4.15, 4.16, Scope and ownership | every "filed §k" removed; later parts named by roadmap name and content only ("the planned PressureLawsAndTaggedPacketsPartX", "its statement that WAPI holds"), never with a § id; the numbering explained by what it is |

## Other changes to the design's text

- Summary: fourth headline, the programme of 0.12(b) (above).
- Conventions: `Pair` and `Region` named; "The analytic input" says that PressureLawsAndTaggedPackets
  §2.13 (at the head of its pull request: caps from the pressure laws and rebates, `K` Galois) derives
  the caps clause.
- 0.12(b): the Lean names of the two clauses and of the carriers of (a).
- Scope and ownership: §§1.3–1.4 of the base listed (signal models, ghost components: used in 0.1,
  0.2(d)); §2.13 and §5.8 listed as named in prose. Supplier contracts: §2.13 added to "named in prose
  and not a prerequisite".
- Line wrapping of the paragraphs touched.

## Gaps and additions

The plan's three `gaps` entries all name this roadmap as supplier (their statements belong to parts that
are not consumable suppliers: PressureLawsAndTaggedPacketsPartXI is later in the merge order, Parts IV
and V are not in it). Each is stated in Layer 0, and `additions.json` records them as sections of this
roadmap, no unit file:

| `gaps` slug | Record(s) |
| --- | --- |
| `working-layer-of-part-xi` | 0.1 "Tags and power tags"; extra records `working-layer-of-part-xi-0-2` … `-0-14` for §§0.2–0.14 |
| `flow-consequences-and-boxes` | 0.2 "Reveals, merges, holding and vanishing" (clause (e)); extra record `flow-consequences-and-boxes-chests` for 0.4 "Chests" (clause (b)) |
| `ruzsa-for-flow-entropy` | 0.8 "Independent sums, rigs and swaps" (clause (a)) |

`additions.package_problems` (worker venv, local): `[]`. No entry was found stated elsewhere, so the
plan is unchanged. The README names no `gap:` and no "must provide".

## Notions moved down from later roadmaps

| Here | Belongs with | What |
| --- | --- | --- |
| §§0.1–0.14 | PressureLawsAndTaggedPacketsPartXI (merge order 64, after this roadmap at 63) | the working calculus: tags, reveals, merges, Holds, vanishing, batches, marks, chests, cold costs, tapes, receipts, docks, combine, rigs, swaps, bids, wings, flights, Slim, clip, stains, the radix register and descent, the programme of 0.12, order-one batches, band costs, the floor, kites, Gap, seeder, seed exchange, seed law |
| 0.2(e) | PressureLawsAndTaggedPacketsPartIV (not in the merge order) | consequences of the flow laws |
| 0.4(b) | PressureLawsAndTaggedPacketsPartIV | lattice points of `𝒪_K` in Hartley boxes, the rounding, the chest count |
| 0.8(a) | PressureLawsAndTaggedPacketsPartV (not in the merge order) | the Ruzsa inequality for flow entropies |
| Conventions | PressureLawsAndTaggedPacketsPartIV | `RMS(y, r)` |

The README says where Layer 0 belongs (its opening and Scope and ownership), by roadmap name and
without § ids.

## Duplication sweep and ownership against open work

Nothing was deleted: no statement of the README is stated by Mathlib, Tau Ceti or a roadmap that is on
main or earlier in the merge order. Checked by object:

- `roadmaps grep` (main and the open heads, the 95 sibling pull requests included): "two-objective",
  "AtWidth", "perturbation plan", "radix register": no match. "scalaris": only the scalarised class of
  CohomologyOfGroups (group cohomology, unrelated). "Ruzsa inequality": FourierAnalyticAdditiveCombinatorics
  (Plünnecke–Ruzsa for sumsets, not flow entropy). "Hartley": the Hartley coordinate of
  PressureLawsAndTaggedPackets (cited), the Fourier element of GeometryOfNumbersAndQuadraticArithmetic
  and Hartley–Turull in other roadmaps (other objects). "square root of −1": ArithmeticKTheory's
  exceptional fields (another notion); nothing states that a field with `√−1` is totally complex.
- Mathlib and Tau Ceti at the pins (grep of `IsTotallyComplex` lemmas): Mathlib has
  `IsCyclotomicExtension.isTotallyComplex` (`n > 2`) and `NumberField.isTotallyComplex_of_algebra`, from
  which the first claim of 4.15(a) follows; neither states it, and 4.15(a) keeps its route. Lattice
  counts in Mathlib are asymptotic (`ZLattice` covolume limits), not the explicit two-sided box bounds
  of 0.4(b).
- Board packages: the accepted design of PressureLawsAndTaggedPacketsPartXI states the same working
  calculus (its Layers 1–5, ids whose second number is the number of the matching section here: 1.1–1.4,
  2.5–2.7, 3.8–3.10, 4.11–4.12, 5.13–5.14 ↔ 0.1–0.14). That part is later in the merge order (64 against
  63), so this roadmap is the owner, and Part XI's package should cite Layer 0 (a decision for that
  package or the maintainers; the design review raised it for the human reviewers). The design of
  PressureLawsAndTaggedPacketsPartIV, an open board submission not in the merge order, states the
  consequences of the flow laws (its 1.1) and tilings and lattice points (its 4.8), the subjects of 0.2(e)
  and 0.4(b): when Part IV is ordered before this roadmap, those clauses become citations of it.
- No declaration of `Suggested.lean` takes the fully qualified name of a declaration of a roadmap I can
  read (namespace `TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXII`).

## Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10, 2.1 | yes (open PR head 4300cfd) | yes | cut law, `branch(v, 0)`, Tag, PowerTag, batches, tag rule |
| 0.2 | PressureLawsAndTaggedPackets §§1.3–1.9, 2.2, 2.3, 2.9 | yes | yes | product rule, ghosts, worlds, flows and flow laws, Probing, Grading (kernel, block, merge), Upgrade |
| 0.3 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5, 2.6 | yes | yes | harvest's clause through `κ : L → K` for `L` Galois |
| 0.4 | PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5, 2.12 | yes | yes | `ent ≤ rangeLog`, the tiling of radius `r_F` and volume `abs(d_F)^(1/2)` |
| 0.5 | PressureLawsAndTaggedPackets §§1.8, 2.3 | yes | yes | |
| 0.6 | PressureLawsAndTaggedPackets §§2.3, 2.9 | yes | yes | |
| 0.7 | PressureLawsAndTaggedPackets §§2.1, 2.5 | yes | yes | sensor clause, loss `≤ ℓ_b` |
| 0.8 | PressureLawsAndTaggedPackets §§1.7, 2.3, 2.9 | yes | yes | contexts, Free |
| 0.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.6, 2.9 | yes | yes | Scale, Fit (`b ≤ 1.7a`), `rate` |
| 0.11 | PressureLawsAndTaggedPackets §2.12 | yes | yes | `r_K` |
| 0.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.6, 2.8, 2.11 | yes | yes | edge, target, Gaussian, Caps (cube clause) |
| 0.14 | PressureLawsAndTaggedPackets §§2.8, 2.9, 2.11 | yes | yes | SeedGate, Caps |
| 1.1 | PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8, 2.10 | yes | yes | designs, Good |
| 1.2 | PressureLawsAndTaggedPackets §§2.3, 2.5, 2.11 | yes | yes | both clauses of Caps |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8, 2.10 | yes | yes | alphabets, the coupon desk |
| 1.4 | PressureLawsAndTaggedPackets §2.10 | yes | yes | Works |
| 1.5 | PressureLawsAndTaggedPackets §§2.3, 2.6, 2.10 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §§2.10, 2.11 | yes | yes | destruction's caps |
| 2.8 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Calibrated at `m = 1` (`m² = 1`) |
| 2.9 | PressureLawsAndTaggedPackets §§2.10, 2.11 | yes | yes | Gates with the perturbation clause |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.10, 2.11 | yes | yes | Coarse: `e^(0.4t) ≤ m ≤ 2e^(t/2)`, band within `e^(−2t)`, `Cm²e^(−t)t` |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes (open PR head 12317da) | yes | `P(σ)`, one constant on `[1, ∞)` |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | yes | yes | `discFactor` |
| 3.14 | PressureLawsAndTaggedPackets §2.12 | yes | yes | both clauses of Packets (`w ≥ 0` in the second) |
| 4.15 | PressureLawsAndTaggedPackets §§2.10, 2.11, 2.12 | yes | yes | Engines: Galois totally complex `K` |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPackets §2.12 | yes | yes | |

Named in prose only (not prerequisites): PressureLawsAndTaggedPackets §2.13 (caps from Laws and
Rebates, `K` Galois), §5.8 (destruction under WAPI from Laws, Harvest, Rebates; route "caps are 2.13"),
§§5.3–5.4. All read at the head of the base's pull request.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `exists_reach_coarse` (0.12(b) coarse) | constant region `{(0, 0)}`; `C = 1` | Seed, Hard hold (Lean); conclusion `0 ≤ Dt`, `0 ≤ e^(−10t)`; library `D = 122C + 406C⁶ = 528`; width lemma at `n = 2`: `Y ≤ Ct + 50·2Ct = 101Ct`, `Y/z² = 404Ct` | holds, not vacuous | none |
| `exists_reach_sharp` (0.12(b) sharp) | constant region; `p = 1`; `p → 0` | Seed, Hard (`c = 0`), Soft hold (Lean); `p log(3/p) = log 3 = 1.0986 > 0` at `p = 1`; library `D = 16 + 20CA`, `G = 2A log(3/p)` | holds | none |
| `Reach` (0.12(a)) | constant region, `d = −1` | `¬ Reach R x (−1)` proved in Lean | not trivially true | Check extended |
| `Seed` with the junk value `log(8/0)` | `v = u` excluded by `v ∈ (u, 2]` | slack `Θ log(8/(v − u)) ≥ Θ log 4 = 1.386Θ` | no junk case | none |
| `Hard` with `M = 0` (`M⁻¹ = 0`) | hypotheses `M ≥ e^(t/10)` resp. `M ≥ 1` | `M > 0` in both theorems | junk excluded | none |
| 0.12(c) route (C03) | 200000 random `z ∈ (0, 1)`, `s ∈ (0, 1]`, `k ≥ 0`, pairs, `t` | max of (summed left side − right side) `= −0.00069 ≤ 0`; `(1 − z)(2 − z)s + z(1 − z)s = 0.98 = 2(1 − z)s` at `z = 0.3`, `s = 0.7`; `min(wd(2s) − wd(s) − zs − 3sΘ log(8/(zs))) = 0.0172 ≥ 0` over 100000 samples | route complete | rewritten |
| 0.12 Check (Seed, Soft on the constant region) | `X ≥ 0`, `Θ ≥ 0`; `C, p ≥ 0` | cost `0 ≤ v − u`, slack `≥ 0`; Soft with `t = 0`: `0 ≤ e^(−g)`, `0 ≤ Cg`, `0 ≤ Cpg` (Lean) | true | added |
| 3.14 Check (C01) | `n_K = 1, 2`, `g = 1` | `e^(−4) = 0.0183`, `2e^(−4) = 0.0366`, `2e^(−6) = 0.0050`, `e^(−1) = 0.3679`; old `2e^(−8) = 0.00067` was not the route's bound | true | corrected |
| 3.14(d) Check | `ℚ`, `r = 1`, `C = 1` | `C + 8λ + Cλ⁶ = 1 + 32 + 4096 = 4129` | as stated | none |
| 4.15 inputs (C02) | base §5.8 and §2.13 at head 4300cfd; Part IV design 4.9(a) | §5.8: destruction from Laws, Harvest, Rebates under WAPI, caps by §2.13; §2.13: `K` Galois, Laws, Rebates ⇒ `Caps(κ, m, T)`; Part IV 4.9(a): Sensors and a place with `r : 𝒪_F → ℤ/p` give Gaussian with `B = 2(r_K + p)` | attribution now matches | rewritten |
| Conventions, analytic input | §2.13 | caps clause of destruction = `Caps(κ, m, T)` for all `m`; §2.13 gives it from Laws and Rebates | true | sentence added |
| Summary, fourth headline | 0.12(b) sharp | hypotheses `C ≥ 1`, `X ≥ 0`, `Θ ≥ 1`, `0 < p ≤ 1`, `M ≥ 1`, `g ≥ 1`; conclusion `e^(−g)`, `X + D(p log(3/p) + g⁶/M)` | same as 0.12(b) and the Lean | added |
| 1.1(d) feeG identity (spot check) | `ℚ(i)`, `(1, 3/2)`, `w = 0` | edge `0.318257`, target `0.098844`, `vol = 2.144730`; both sides `0.388721`; without `−R/2`: `0.504246` | holds | none |
| 0.13 Checks (spot) | `(1, 3/2)`, `ℚ(i)` | edge bound `0.349769`, target bound `1.580341`, `R/2 + 10 = 10.3466` | holds | none |
| 0.1(d), 0.4, 0.11, 0.14 Checks (spot) | as stated | `log(3/2) + log(4/3) = 0.693147 = log 2`, `16 log(4/3) = 4.603`; `log 101 − log 100 = 0.00995` vs `0.698`; `10/18 = 0.556`; `p(wing(1)) = 0.3333815 ≤ 0.3336`, `(10/3)log 9 = 7.3241`, `(p + 16r)/2 = 0.16693` | holds | none |
| 2.6, 2.7, 2.8, 2.10 Checks (spot) | as stated | `1.367879 ≤ 1.444668`; `log 20 = 2.9957`; `(1 + log 2π)/2 = 1.418939`; `e^(8.8) = 6634`, `2e^(11) = 119748`, `22³ = 10648`, `2^13 = 8192`, `2^14 = 16384`; `e^(−40) = 4.25·10⁻¹⁸`, `log 3 + 50 = 51.10` | holds | none |
| 3.11, 3.12, 3.13 Checks (spot) | as stated | `(1/3)log 9 = 0.7324`, `3/e = 1.1036`, `log 2/6 = 0.1155`; `load = 2.502355`, `8⁶·64 + 13 = 16777229`; `√2`, `2√2 = 2.828`, `e^(2.3466)/2 = 5.225` | holds | none |
| Context (item 2) | `Suggested.lean` | no `variable`; every hypothesis in the signature (`#check @`) | in scope | none |
| Generality (item 3) | README 0.12(b) vs Lean vs OAI26lib `Solution` | same quantifiers, order and constants | equal | none |

## Dependency check

```
depcheck: 93 roadmaps, 390 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line: the roadmap is at merge order 63, after its suppliers
PressureLawsAndTaggedPackets (62) and RankAndOrderOfVanishing (61).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against 64174d6fef27 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
`sources check` on `sources.toml`: 0 problems.

## Sources

- OAI26RHE and OAI26lib, both certified, keys unchanged. To match the Lean statement with the library I
  read `Sharp/LP.lean` and `Sharp/LP/{Solution, Coarse, Exchange, Reach, Iterate}.lean` at commit 25d68c0
  through the sources service, into a scratch manifest (the package keeps one OAI26lib key). Witnesses:
  `Sharp/LP.lean` extraction lines 27–87 (Exchange to Solution), `Sharp/LP/Solution.lean` lines 17–47,
  `Sharp/LP/Coarse.lean` lines 66 and 95–107 (`factor C = 122C + 406C⁶`), `Sharp/LP/Exchange.lean`
  lines 101–132 (the combination of C03), `Sharp/LP/Iterate.lean` lines 49–156 (the sharp route).
- The classical facts the README states are cited to Mathlib declarations, re-checked at the pin:
  `Polynomial.SplittingField.lift`/`.splits` (FieldTheory/SplittingField/Construction.lean 273, 279),
  `Polynomial.SplittingField.instNormal` (FieldTheory/Normal/Basic.lean 91),
  `Algebra.IsSeparable.of_integral` (FieldTheory/Separable.lean 711), `AlgHom.bijective`
  (LinearAlgebra/FiniteDimensional/Basic.lean 672), `NumberField.RingOfIntegers.rank`
  (NumberTheory/NumberField/Basic.lean 443), `MeasureTheory.measure_mono` (MeasureTheory/OuterMeasure/
  Basic.lean 49), and the others of the supplier contracts by search. Everything else is stated with the
  collection as its source; I take it to be new with OAI26RHE/OAI26lib, as the design report says.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope (preamble) | Summary, layer openings, `## How to read the build` | reworded |
| The analytic input (preamble) | Conventions, "The analytic input"; 2.10(c) | reworded; "Part I §15(b)" is Mathlib `Chebyshev.tendsto_theta_div_atTop` (slip corrected at the design, kept); "Part I §16(d)" is PressureLawsAndTaggedPackets §5.8; the caps clause now also points at its §2.13 |
| What the statuses mean (preamble) | Conventions, "Statuses" | reworded; T1/T2 carried at every route |
| Owned elsewhere (preamble) | Scope and ownership; supplier contracts | Part I citations at its README ids; Part XI items, Part IV §§1, 8(c) and Part V §2(e) stated in Layer 0 (the section check refuses the filed citations: the plan's three gaps, here own sections); Part IV §8 (RMS) in Conventions; Part III §9 and Part V §9 named in prose by roadmap name |
| Notation and conventions (preamble) | Conventions | reworded with the design's renamings (`u → uₑ`, plan's `h → uₕ`, `θ → ω`, refund `rate → ρ₀`, `ρ_i → dep_i`, extra `x → η`, tuning `u → τ`, `m : N → M` → `ν`, bid parameters → `(e₀, h₀, …, sp, …)`, `Λ → Θ`) |
| §1 Plans and their quantities | 1.1 | reworded |
| §2 Addresses and padded envelopes | 1.2 | reworded |
| §3 Raw sources and tallies | 1.3 | reworded |
| §4 Trials and the slim specialisation | 1.4 | reworded |
| §5 Finance and margins | 1.5 | reworded |
| §6 Readiness and one advance | 2.6 | reworded |
| §7 Tuning; the hard and the soft step | 2.7 | reworded |
| §8 Margins at order one from calibration | 2.8 | same, reworded; status "proved in the collection's Lean development" carried |
| §9 Kites: the two steps | 2.9 | reworded; status carried |
| §10 The coarse step | 2.10 | reworded; statuses carried; the manuscript comparison kept |
| §11 The cut | 3.11 | reworded; (c′) added beside the filed (c); status carried |
| §12 Load and masks | 3.12 | same, reworded |
| §13 Dyeing and the payload | 3.13 | reworded; the note on `Sharp/Payload/{Mix, Beacon}.lean` names the planned PressureLawsAndTaggedPacketsPartX without a section |
| §14 Recoding and the packets | 3.14 | reworded; a Check value corrected (C01, not a filed statement) |
| §15 Propagation | 4.15 | reworded; (b′), (c′) added beside the filed (b); status carried. "What closes Part I §10": the filed attribution "Gaussian and Destruction, Part I §16(d)" is carried as destruction by PressureLawsAndTaggedPackets §5.8 and Gaussian coupons by the planned Part IV, as the same filed paragraph says of "the coupons themselves" (review note C02); the other inputs by roadmap name |
| §16 The manuscript's statements and the Lean's | 4.16 | reworded; comparison, no target; Parts VII and X named without sections |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- Layer 0 (§§0.1–0.14), from the filed texts of Parts XI, IV and V (moved down, above).
- The Lean statement of the programme (0.12(b)) with its carriers, and the Summary bullet for it.
- General forms 3.11(c′), 4.15(b′), 4.15(c′) (design); the postage computation in 1.2(b); Checks in 0.1,
  0.4, 0.10–0.14, 1.1, 1.2, 2.6–2.8, 2.10, 3.11–3.14, 4.15, the 0.12 Check extended here with `Seed` and
  `Soft` on the constant region.
- The pointer to PressureLawsAndTaggedPackets §2.13 for the caps clause.
- `## Downstream consumers` (planned SimultaneousArithmeticRealization and InterpolationAtRetainedPlaces).

## Doubts about the filed text

- "Part I §15(b)" (the qualitative prime number theorem) does not exist in PressureLawsAndTaggedPackets;
  it is Mathlib's `Chebyshev.tendsto_theta_div_atTop`. A slip, corrected.
- "Gaussian and Destruction, Part I §16(d) (for F Galois, from Laws, Harvest and Rebates …)":
  PressureLawsAndTaggedPackets §5.8, its destruction section, states destruction only; Gaussian coupons
  are Part IV's (its design 4.9(a): from Sensors at a degree-one place, any number field). Carried as
  the review asked; no statement of this roadmap depends on it.
- The filing says Part XI takes nothing from Part XII. With Part XI after this roadmap in the merge order
  and Layer 0 stated here, Part XI's own design (which restates the same calculus) should cite Layer 0;
  the direction "Part XI takes nothing from Part XII" can hold only if Layer 0 moves to Part XI and Part
  XI is ordered first.
- The statuses "proved in the collection's Lean development" (filed §§8, 9, 10(b), 11, 15(b)): read as
  text, not built. For the programme of 0.12, the files I opened carry no `sorry`.
- No filed statement was found false.

## Untrusted text

No passage of the filed text, the triage, the base roadmap, the board designs, the library or the
manuscript asked for any action outside this job.
