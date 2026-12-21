# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~3

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~2
(at c6c7045), which has four findings (F01–F04) and two small corrections (C01, C02). I checked each
on the mathematics, and all of them hold. All six are applied. Three files changed:
`packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`,
`packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json` and
`packages/SymplecticContactAndFloerTopologyDictionary/sources.toml`. No section was added, removed or
renumbered, and no Needs line changed. The plan still has 39 targets.

## F01 (P2) — applied

§1.2. Old: "`1`-normalized is normalized." New: "A normalized relative capacity is `1`-normalized
(ABE25 §1). The converse holds for `n = 1`, where `Z(1) = B(1) = E(π)`, and fails for every
`n ≥ 2`: a Check of §1.4 gives a `1`-normalized relative capacity with value `2π` on `Z(1)`."

Evidence. ABE25 line 206 states the direction now used: normalized implies 1-normalized. The
review's counterexample works. For `n ≥ 2`, take `d = c_Z` on bounded sets and `d = 2c_Z` on
unbounded sets. A symplectomorphism of `ℂⁿ` and its inverse preserve boundedness, so no relative
embedding takes an unbounded set into a bounded one. In the other three cases monotonicity follows
from that of `c_Z`. Then `d(B(1)) = π`, `d(Z(1)) = 2π` and `d(E(a)) = min a_j`. For `n = 1`,
`Z(1) = B(1)` is bounded and the example collapses, which is why the converse is restricted to
`n ≥ 2`. Two Checks were added: §1.2 proves the implication from `B((m/π)^{1/2}) ⊂ E(a) ⊂
Z((m/π)^{1/2})`, using a coordinate permutation, and §1.4 gives the counterexample. In the plan, the
statement of target 1.2 is updated and two tests are added, `normalized_one_normalized` (1.2) and
`one_normalized_not_normalized` (1.4).

## F02 (P1) — applied

§6.2. Old: "`µ_D(L) = (L ∖ Φ(A_{σ₊})) ∪ Φ(A_{σ₋})`", with `Φ` defined near `A_{σ₊} ∪ A_{δ₊}`.
New: a **surgery model** has curves `ℓ₊, ℓ₋` that are equal for `|t| ≥ T`, arcs `δ_±`, and a loop
`C` that winds `±1` about `0` and is **balanced**, `∫ wind_C |w|^{−1} dA = 0`. **Surgery data**
`(U, Φ)` satisfy `U ⊃ A_C ∪ A_{δ±}`, `Φ^{−1}(L) = U ∩ A_{ℓ₊}` and `Φ^{−1}(D) = A_{δ₊}`. Then
`µ_D(L) = (L ∖ Φ(U)) ∪ Φ(U ∩ A_{ℓ₋})`.

Evidence. The seam defect is real. With `ε = 1` and `L` the annulus over
`{e^{iθ} : −α ≤ θ ≤ π + α}`, the old formula returns `A_{σ₋}`, whose boundary lies over `±1`. This
recomputation is now a Check. In the new model the replaced annulus over `ℓ₊([−T, T])` and its
replacement over `ℓ₋([−T, T])` have the same collars beyond `±T`. So `µ_D(L)` is equal to `L`
outside the compact set `Φ(A_C)`, the replacement lies in the chart image `Φ(U)`, and every seam
circle has points of `µ_D(L)` on both sides.

While checking exactness I found a second defect that the review did not raise. On `µ^{−1}(0)`,
`λ₀ = π*(½|w| d arg w)`. Simply mirroring `ℓ₊` therefore changes the `β`-period of a loop of `L`
that meets `∂D` once, by `½∫_{Ω₁} |w|^{−1} dA ≠ 0`. For the Clifford configuration this is `πε`. So
the mirror is not exact, and the balance condition is needed. It is the local form of the
equal-area condition for exact tori in PT20 Lemmas 4.12–4.14 (PT20 lines 1142–1179). The
neighbourhood theorem is PT20 Lemma 4.11 (line 1105) and the placement of the Chekanov-type torus
is Lemma 4.15 (line 1201). CG24 §4.4 (lines 1480–1507) is the surgery itself. Remark 4.5 (line 1503)
is kept.

The new text derives several facts:
- surgery data exist, using properness of `(π, µ)` and a star-shaped `N`;
- the model is balanced for exactly one `s > 0`, with explicit graphs;
- intersections are clean and `D′` is compressing;
- exactness is kept, with the sign fixed during the adversarial pass;
- surgery is undone exactly, with the same `(U, Φ)`.

Independence of the data and the smooth isotopy stay cited (CG24 §4.4; PT20 Lemma 4.14 and
Definition 4.18, line 1267). In the plan:
- the statement of target 6.2 and its locator are updated;
- `modelAnnulus`, `diskSurgery`, `clifford_torus` and `model_involution` are restated;
- `surgeryModel`, `balanced_graphs`, `seam_two_sided` and `balance_exactness` are added.

## F03 (P1) — applied

§5.1. Old: "the Reeb chords are the pairs of strands `f₊ > f₋` … with a critical point of
`f₊ − f₋`, and `Λ` is chord-generic exactly when these critical points are nondegenerate." New:
this is stated only for chords with no endpoint at a cusp. The equivalence is asserted only "if no
Reeb chord ends at a cusp and no three points of `Λ` have the same Lagrangian projection". The
definition's exclusion of higher multiple points is kept as a separate condition.

Evidence. The strands `0, 1 + x², 2 + 2x²` have pairwise differences with second derivatives
`2, 4, 2` at `0`, so all are nondegenerate. Yet `(0,0,0)`, `(0,0,1)` and `(0,0,2)` all project to
`(0, 0)`: a triple point with three chords, of lengths `1, 1, 2`. This is now a Check. Two chords
`(x₀, f_±′(x₀))` cross transversely exactly when `f₊″(x₀) ≠ f₋″(x₀)`, so the restricted equivalence
holds. EN18 lines 315–327 assume a generic projection with only transverse double points. In the
plan, the statement of target 5.1 and `chords_eq_critical` are restated and the test `triple_point`
is added.

## F04 (P2) — applied

§2.2. Old: "for smooth boundary, the agreement `c_EHZ(K) = c_SH(int K)`", with `c_SH` defined only
on smooth star-shaped domains. New: `c_SH(U) = sup{c_SH(W) : W ⊂ U a smooth star-shaped domain}`
for nonempty open `U`. Then "for every convex body `K`, `c_EHZ(K) = c_HZ(int K) = c₁(K) =
c_SH(int K)`": this is cited for smooth boundary and derived in general by a sandwich.

Evidence. AK22 lines 184–191 give the definition of `c_SH` and record its extension to all open
sets (citing FHW94). AK22 lines 200–201 give the smooth convex Corollary. AAO08 line 160 is Theorem
1.3 (smooth case), and AAO08 lines 296–301 give approximation of convex bodies by smooth ones.
AAO14 lines 252–257 and 301 give Lemma 2.4 and Proposition 2.7.

The derivation sets `K_s = p + s(K − p)` with smooth `K′` and `K″` such that `K_s ⊂ K′ ⊂ int K` and
`K ⊂ int K″ ⊂ K″ ⊂ K_t`. Then `s² c_EHZ(K) ≤ c(int K) ≤ t² c_EHZ(K)`, and letting `s, t → 1`
gives equality. The same sandwich shows that any monotone extension of `c_SH` gives this value.

The same pattern also repairs `c_HZ` and `c₁`, which were previously cited only for smooth boundary.
`c₁(K) = c₁(int K)` holds because §2.5 computes both from Hamiltonians vanishing near the closure
`K`. The polydisc Check now asserts `c_EHZ(P̄(π, π)) = c_SH(P(π, π)) = c₁(P̄(π, π)) = π`, using
`B⁴(1) ⊂ P(π, π) ⊂ Z(1)`; this matches EH90 Proposition 5. The README's polydisc is `P̄(π, π)`,
with area parameters. In the plan:
- the statement of target 2.2 and its locator are updated;
- `shCapacity` and `agreement_nonsmooth` are added;
- `ehz_polydisc` is restated as an equality.

## C01 (correction) — applied

§§8.3, 8.4, 10.3 and the Layer 8 Examples. Old: "with a flat reference `B₀`", "`B₀` flat", "for flat
`B₀`". New: "a reference Spinᶜ connection `B₀` whose induced connection on `det S` is flat,
`F_{B₀^t} = 0` (one exists since `c₁(s)` is torsion)". Elsewhere it reads "`F_{B₀^t} = 0`". The CSD
conversion Check is unchanged in value: `−⅛∫ 2a ∧ 2da = −½∫ a ∧ da`, so the factor is still `1`. In
the plan, the statements of targets 8.3 and 8.4 and the test `conversion` are updated.

## C02 (correction) — applied

§10.2. Old: "the colimit over `k ∈ ℕ^r`". New: "the colimit, over the cofinal set of `k ∈ ℕ^r` with
`k_i ≥ max(0, q′_i − q_i)` for every `i`". For `r = 1`, `q = 0`, `q′ = 1` the index set starts at
`k = 1`, where the target has `0` copies of `V₁`. The value `k = 0` would need `−1` copies and is
excluded. The statement of target 10.2 in the plan is updated.

## Checks

Dependency check (`gate --candidate … --only SymplecticContactAndFloerTopologyDictionary --order
merge-order/ORDER.txt`), run after the last edit:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 245 edges, 0 problem(s)
```

Sections check (`gate --sections … --name SymplecticContactAndFloerTopologyDictionary`), run after
the last edit:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check returned an UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The edge
count rose from the review's 238 to 245 and the roadmap count from 66 to 67. This roadmap's Needs
lines did not change, so the increase comes from the board's other roadmaps.

Other checks:
- `sources check` on `sources.toml` reports 0 problems.
- `roadmaps resolve` on the README lists no cross-roadmap citations and no Lean names that were found
  nowhere.
- `plan.json` parses and has 39 targets.

## Adversarial pass

| § | Statement | Instances tried | Computed values | Result | Change |
|---|---|---|---|---|---|
| 1.2 | normalized ⇒ `1`-normalized | `E(1, 2) ⊂ ℂ²`, `m = 1` | ball of area `1` inside; contained in `Z` of area `1`; `c = 1 = N₁` | holds | Check added |
| 1.2 | converse for `n = 1` | `E(π) ⊂ ℂ` | `E(π) = B(1) = Z(1)`, all values `π` | holds | stated |
| 1.4 | `d` is `1`-normalized, not normalized | `n = 2`: `B(1)`, `Z(1)`, `E(1, 2)`; `n = 1` | `π`, `2π`, `1`; for `n = 1`, `Z(1)` is bounded, so `d(Z(1)) = π` | holds for `n ≥ 2` only | restricted to `n ≥ 2` |
| 2.2 | sandwich | `K = P̄(π, π)`, `p = 0`, `s = 1/2`, `t = 2` | `π/4 ≤ c(int K) ≤ 4π`; limit `π`; `c_HZ = π` from `B⁴(1) ⊂ P ⊂ Z(1)`; `c₁ = 1·min(π, π) = π` | holds | polydisc Check is now `= π` |
| 2.2 | `c₁(K) = c₁(int K)` | any convex body | closure of `int K` is `K`; same Hamiltonians vanish near both closures | holds | stated |
| 2.2 | `c_SH` extension | `U = ∅`; `U = W` smooth star-shaped | `sup ∅` undefined; for `W`, monotonicity gives `c_SH(W)` | first fails | restricted to nonempty `U` |
| 5.1 | triple point | `0, 1 + x², 2 + 2x²` | second derivatives `2, 4, 2`; multiplicity `3`; chord lengths `1, 1, 2` | old equivalence false | criterion restricted; Check |
| 5.1 | degenerate pair | `f₊ − f₋ = 1 + x³` | slopes differ by `3x²`, so the curves are tangent at `x = 0` | not chord-generic, as the criterion says | none |
| 6.2 | `λ₀` on `µ^{−1}(0)` | `x = a e^{iφ₁}`, `y = a e^{iφ₂}` | `λ₀ = ½a² d(φ₁ + φ₂)`, `\|w\| = a²`, `arg w = φ₁ + φ₂` | holds | Check |
| 6.2 | Clifford period | circle `\|w\| = ε` | `½ε·2π = πε = ½∫_{\|w\|<ε} \|w\|^{−1} dA` | holds | Check |
| 6.2 | balanced graphs | `ℓ₊ = t + ih`, `ℓ₋ = t + i(sg − h)` | crossings `±iε` with derivative `1`; winding `−1` on `Ω₁`, `+1` on `Ω₂(s)`; `∫_{Ω₂(s)}` rises from `0` to `∞` | unique `s > 0` | Check |
| 6.2 | seam | model; semicircles with `ε = 1` | `µ_D(A_{ℓ₊}) = A_{ℓ₋}`, equal for `Re w ≤ −ε` and `≥ 2ε`; old result has boundary over `±1`, not `e^{−iα}`, `e^{i(π+α)}` | new holds, old fails | Check |
| 6.2 | exactness | mirror `s = 0` | change `−∮_C = −½∫ wind_C \|w\|^{−1} dA = +½∫_{Ω₁} \|w\|^{−1} dA > 0` | my first draft had the sign of `∮_C` | sign corrected |
| 6.2 | properness of `(π, µ)` | `(1, 0)`, `(1, 1)` | `1 = 2(¼)^{1/2}`; `2 = 2(1)^{1/2}` | holds | stated |
| 6.2 | `N` star-shaped | convex hull of `B(0, ρ) ∪ B(iε, ρ)` | convex; within `ρ` of `δ₊`; contains an arc of `ℓ₊` | holds | stated |
| 6.2 | undo | `(ℓ₋, ℓ₊, δ₋, δ₊)` | loop reversed, winding `∓1`, integral `−0 = 0`; `µ_{D′}(µ_D(L)) = L` exactly | holds | Check |
| 8.4 | conversion with `F_{B₀^t} = 0` | `β = 2a` | `−⅛∫ 2a ∧ 2da = −½∫ a ∧ da`; factor `1` | holds | wording only |
| 8.3 | existence of `B₀` | `S³` | `H²(S³) = 0`, so `det S` is trivial and the product connection is flat; the round spin curvature is nonzero, so `S` itself is never flat | holds; supports C01 | wording |
| 10.2 | index set | `r = 1`; `(q, q′) = (0, 1)` and `(1, 0)` | `k ≥ 1` with `k − 1` copies; `k ≥ 0` with `k + 1` copies | holds | C02 |

## Supplier citations

Paths are below `TauCetiRoadmap/` at main 784cd2c. Line numbers refer to the README of that head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | HeegaardFloer §4.1 | main | yes, symplectic foundations | unchanged; not used by the new text |
| 1.4 | HeegaardFloer §4.6f | main | yes, ball-into-cylinder nonsqueezing gives `c_Z(B(1)) = π` for the new Check | `HeegaardFloer/README.md:3292` |
| 5.1 | ContactGeometry §5.3 | main | yes, Legendrian immersions and the graph criterion `σ = du`, which gives `y = dz/dx` | `SymplecticGeometry/ContactGeometry/README.md:679` |
| 6.2 | CotangentLagrangian §2.2 | main | yes, exact Lagrangian maps and primitives | `SymplecticGeometry/CotangentLagrangian/README.md:417` |
| 6.2 | CotangentLagrangian §4.7 | main | yes, for each compact Lagrangian piece; the version for a disk with a collar is PT20 Lemma 4.11's argument, cited | same file, line 1121 |
| 6.2 | HamiltonianReduction §R1a.1 | main | partly: it supplies Hamiltonian isotopies on compact manifolds and the zero-flux criterion, not compact support on a noncompact `W` | `SymplecticGeometry/HamiltonianReduction/README.md:477`; citation unchanged, independence of data is cited to CG24 and PT20 |
| 8.3 | SmoothBundlesConnections §B4.2 | main | yes, gauge action | `SmoothBundlesConnections/README.md:1247` |
| 8.3 | SeibergWittenTheory §§1.2, 4.1, 4.3 | main | used as four-dimensional comparison only | `SeibergWittenTheory/README.md:177, 551, 591` |
| 8.4 | SpinGeometry §6.1 | main | yes, Dirac operator of a compatible connection | `SpinGeometry/README.md:1905` |
| 8.4 | SeibergWittenTheory §1.4 | main | yes, `c₁ = [iF/2π]` and independence of the reference connection; with torsion `c₁` this gives `F_{B₀^t} = 0` | `SeibergWittenTheory/README.md:225` |
| 10.2 | GeneralizedCohomology §§2.4, 5.1 | main | yes, stable category and finite spectra | `GeneralizedCohomology/README.md:551, 3403` |
| 10.3 | SpinGeometry §6.3 | main | yes, Lichnerowicz formula | `SpinGeometry/README.md:2037` |

## Notes for the maintainer

- plan.json changes:
  - names added: `normalized_one_normalized`, `one_normalized_not_normalized`, `shCapacity`,
    `agreement_nonsmooth`, `triple_point`, `surgeryModel`, `balanced_graphs`, `seam_two_sided`,
    `balance_exactness`;
  - entries restated: `ehz_polydisc`, `chords_eq_critical`, `modelAnnulus`, `diskSurgery`,
    `clifford_torus`, `model_involution`, `conversion`;
  - statements changed for targets 1.2, 2.2, 5.1, 6.2, 8.3, 8.4 and 10.2, and locators for 2.2 and
    6.2.

  No target, section number or name that another roadmap cites was removed. The `gaps` list and the
  `gap:` prerequisites are untouched; they still assign this roadmap's own sections.
- sources.toml: locators and `cited_for` are updated for ABE25, AAO08, AAO14, AK22 and PT20. No
  source was fetched or added.
- §6.2 now defines the surgery from explicit data. Two facts remain cited: independence of the data
  up to Hamiltonian isotopy, and smooth isotopy to `L`. The `surgeryModel` API carries the planar
  data, including the balance integral, which exactness needs.
- The review's source issues do not affect this design:
  - the README never uses ABE25's upper ellipsoid envelope;
  - §6.2 asks for pairwise disjoint disks, so the CG24 Definition 4.1 misprint is avoided.
- The pre-existing HamiltonianReduction §R1a.1 citation in §6.2 covers compact manifolds only. A
  supplier of compactly supported Hamiltonian isotopy on noncompact `W` would be the precise
  citation. It is left as filed.
- Several lines longer than 100 characters were in the README before this round. I left them alone.

## Beyond the filed text

- Normalized relative capacities are `1`-normalized; the converse fails for `n ≥ 2` (§§1.2, 1.4).
- `c_SH` is extended to nonempty open sets. The agreement of the four capacities is derived for
  every convex body by a sandwich.
- §5.1 restricts the chord-genericity criterion and adds the triple-point Check.
- §6.2 gives the balanced surgery model and surgery data, with the following Checks:
  - existence of the data;
  - the explicit balanced graphs;
  - the two-sided seam and the failure of the semicircle formula;
  - the exactness computation;
  - exact undoing of the surgery.
- `F_{B₀^t} = 0` and the existence of `B₀` (§8.3); the cofinal index set of the suspension colimit
  (§10.2).

## Doubts about the filed text

- Check 1 of the filed Chern–Simons–Dirac entry says "flat `B₀`" for a Spinᶜ connection on the
  rank-two bundle `S`. On round `S³` no compatible connection on `S` is flat, because the spin
  curvature does not vanish. What the calculation uses is `F_{B₀^t} = 0` (C01).

## Filed text

| filed section | README | status |
|---|---|---|
| Cylindrical capacity | §1.4 | same; a Check is added for a `1`-normalized relative capacity that is not normalized (F01) |
| Ekeland–Hofer–Zehnder capacity | §2.2 | reworded (F04), restoring the filed scope. Filed: "on convex domains c_EHZ agrees with the Hofer–Zehnder, first Ekeland–Hofer and symplectic homology capacities (theorems)". New: "For every convex body `K` … `c_EHZ(K) = c_HZ(int K) = c₁(K) = c_SH(int K)`", cited for smooth boundary, derived by approximation, with `c_SH` extended to open sets. Checks 1–3 same |
| Lagrangian disk surgery | §6.2 | reworded (F02). Filed: "replaces an annular neighbourhood of ∂D in L by the other Lagrangian annulus of the standard local model near D". New: "the annulus of `L` over `ℓ₊([−T, T])` is replaced by the annulus over `ℓ₋([−T, T])`, which has the same boundary circles and agrees with `L` beyond them". "Embedded exact" is now derived (balance); "surgery along D′ recovers L" is now exact; "well defined up to compactly supported Hamiltonian isotopy" is cited; filed Checks 1–2 carried |
| Chern–Simons–Dirac functional | §8.4 | corrected: C01. Filed Check 1: "for flat B₀". New: "for `F_{B₀^t} = 0`". Rest same |
| Seiberg–Witten configuration space | §8.3 | same for the filed definition and Checks 1–4; the global Coulomb sentence, which is not filed, is reworded (C01) |
| Seiberg–Witten Floer homotopy type | §10.3 | same; the standing hypothesis "`B₀` flat", which is not filed, is reworded (C01) |
| Legendrian contact differential graded algebra ("chord-generic") | §§5.1, 5.4 | same. Legendrian link and Reeb chord are filed only as Needs; §5.1's own criterion is restricted (F03) and the definition of chord-generic is unchanged |
| capacity axioms and model domains (filed only as Needs) | §1.2 | not a filed entry; F01 changes the roadmap's own implication |
| spectra and suspension (filed only as Needs of the homotopy type) | §10.2 | not a filed entry; C02 changes the index set |
