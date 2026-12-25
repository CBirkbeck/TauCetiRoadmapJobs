# FIX-RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2

This round repairs red-team round 2 (passes a and b) on `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/`.
Pass a raised one finding (F01, P2), three small corrections and one format note. Pass b raised one
small correction and one format note. All of them are applied. The two format notes overlap on the
Layer 3 Dependencies, so they are settled together. Only `README.md` and one locator string in
`sources.toml` changed. `Suggested.lean`, `metadata.toml`, `additions.json`, the unit under
`additions/` and `design/plan.json` are unchanged.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2a/F01 (P2) — applied

Old → new. §5.8: the invariance bullet now begins "For `Q` without loops"; the comparison with
quiver mutation needs `Q` without loops or oriented 2-cycles (DWZ08, Proposition 7.1); the
definition says that with loops only the chosen representative is mutated. §5.10's mutation clause,
the scope sentence and the Summary bullet are restricted likewise.

Evidence. The finding holds. DWZ08 Definition 4.1 requires condition (4.1), "Q has no loops"
(DWZ08 line 531). Theorem 5.2, Corollary 5.4 and Corollary 6.11 (DWZ08 lines 928, 1076, 1373) are
statements about such QPs. Corollary 5.4 also uses Theorem 4.6, which needs no loops. So, with a
loop away from `k`, the "cited" bullets had no source behind them. Example: the reviewer's
`a : 1 → 2`, `b : 2 → 3`, a loop `x` at `3`, `W = x³`, `k = 2`.

I took the first of the two repairs the reviewer offered. It states exactly what DWZ08 proves, and
it matches the filed scope paragraph. That paragraph lists "the splitting theorem and
well-definedness of mutation" among results "cited or left out". With this repair, well-definedness
of mutation is cited for quivers without loops and left out with loops. The second repair would make
the loop case a target. That needs the cyclic-equivalence descent in the proof of Lemma 5.3 checked
with loops, and no consumer of the roadmap uses mutation with loops. Neither CG24 nor §5.9 has loops,
and BW25 does not mutate.

The definition with loops is still well posed for a fixed representative. A degree-two cycle
`a₁a₂` with `t(a₁) = h(a₂) = k` would be a 2-cycle or a loop through `k`, which (5.1) excludes. So the
premutation has no term of degree one, and `Δ_k` has degree three. §5.7 (in characteristic `≠ 2`)
therefore applies to the premutation.

Third bullet: Proposition 7.1 (DWZ08 line 1387) assumes "a 2-acyclic reduced QP". For a quiver
without loops, 2-acyclic already forces `W^{(2)} ∼ 0` and `W^{(1)} = 0`, which is what the added
parenthesis says. Fomin–Zelevinsky mutation (ClusterAlgebras §1.1, `TauCeti.IceQuiver.mutation`) is
a mutation of 2-acyclic quivers without loops. On a quiver with a loop, such as `a : 1 → 2` with a
loop at `1` mutated at the sink `2`, the old wording compared the result with a mutation that cannot
produce the loop.

Pattern. I searched every DWZ08 §§4–8 citation in Layer 5:
- Proposition 4.5 (§5.5, and §5.7's first fact) is not marked cited. Its proof (DWZ08 lines
  570–580) uses only `∂T = C` for the trivial summand and holds with loops. No change.
- Definition 4.3's equivalence (§5.5) is argued in the text itself, through `𝔪/𝔪²`. No change.
- Definitions 4.2, 4.13 and 6.10 are definitions. No change.
- Proposition 8.1 (§5.10) is already stated without loops. No change.
- §5.9 is loop-free throughout, so its third Check (Theorem 5.2) stands.
- Changed: the scope sentence ("the well-definedness of mutation of quivers with potential without
  loops") and the Summary's second bullet ("and with it, for quivers without loops, mutation").

`sources.toml`: the DWZ08 locator now lists Proposition 7.1.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2a/C01 (small correction) — applied

Old → new. §2.1: "`ε_G = ε_{G*}`: the transpose … has a fixed space of the same dimension" →
"taking `T₀` maximally split (in an `F`-stable Borel subgroup), as one may, `T₀*` lies in an
`F*`-stable Borel subgroup, and the transpose … has a fixed space of the same dimension, the common
`𝔽_q`-rank."

Evidence. On `GL₂` with the nonsplit `T₀`, the fixed space has dimension `1` while the rank is `2`,
so the old argument was wrong there. The transpose carries the simple roots to simple coroots, which
puts `T₀*` in an `F*`-stable Borel subgroup. The "as one may" rests on the bijection of rational tori
already stated in §2.1, and on ReductiveGroups §7a.5. Pattern: no other place in the README argues a
sign from a fixed space.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2a/C02 (small correction) — applied

Old → new. §1.3, last bullet: "… with `c_E ≠ 0` and `a = a(E)` of §1.4" → "The lowest term of
`D_E` in `v` is `c_E v^{2a}` with `c_E ≠ 0` and `a ≥ 0` an integer, so the order of `D_E` in `v` is
even (Lus03, Proposition 20.6 (a) and Corollary 20.7, cited)."

Evidence. Lus03 Corollary 20.7 gives `f_{E_v} = f_{E♠} v^{−2a_E} + …`, with `a_E ≥ 0` an integer by
Proposition 20.6 (a) (Lus03 lines 3974, 4002). §1.4 already defines `a(E)` as half that even order.
Pattern: §1.4 makes no other reference back to §1.3.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2a/C03 (small correction) — applied

Old → new. §5.10 *Needs:* "§§5.1, 5.3, 5.6" → "§§5.1, 5.3, 5.4, 5.6, 5.8".

Evidence. §5.8 needs §§5.4 and 5.7, and nothing below §5.10 needs §5.10, so the addition creates no
cycle. The section check reports 0 findings. Pattern: the facts of §5.9 rest on §5.8, which is on its
*Needs:* line already.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2a/N01, RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2b/N01 (format note) — applied

Old → new. Layer 3 Dependencies now list each section's *Needs:* items exactly (details below).
Layer 5 Dependencies: "All sections use RepresentationTheory/QuiverRepresentations Layer 0" →
"§§5.1, 5.3, 5.4, 5.6 and 5.7 use … (its section on the completed path algebra). §§5.2, 5.5,
5.8–5.10 and 5.12 use it through them, and §5.11 does not use it". The sentence break keeps these
own ids out of a list after QuiverRepresentations' name.

Details for Layer 3:
- §3.2 gains RepresentationTheory/InductionRestriction §7.5.
- §3.5 gains ModularCharactersAndBlocksPartII §1.1.
- §3.6 gains ModularCharactersAndBlocksPartII §1.1 and RepresentationTheory/ModularCharactersAndBlocks
  §§4.2, 6.2 and 7.1.
- FiniteGroupInvariants §1.5 is attached to §3.7 only.

Nothing else in either paragraph changed, and no *Needs:* line changed.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2b/C01 (small correction) — applied

Old → new. §7.7: "Let `char k = 0`" → "Let `k` be a field of characteristic `0`, algebraically
closed as the de Rham context of §6.1 requires (`e = k`)". §7.10: the same, keeping its `e = k`.

Evidence. The hypothesis is the one §6.1's de Rham line imposes. Layer 6 also fixes `e` as
algebraically closed, so the statement in force does not change. I kept the words "a field of
characteristic 0" so that the filed wording of §7.7 still reads in the text. AG15 also works with
`k` algebraically closed of characteristic `0` (AG15 line 616).

Pattern: §6.5 already says "Work in the de Rham context". No other section of Layers 6–7 states
`char k = 0` alone.

## The adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §5.8 definition with loops | `a : 1 → 2`, `b : 2 → 3`, loop `x` at `3`, `W = x³`, `k = 2`, char `≠ 2` | premutation arrows `[ba] : 1 → 3`, `a* : 2 → 1`, `b* : 3 → 2`, `x`; `W̃ = x³ + [ba]a*b*`, degree-1 part `0`, degree-2 part `0`: reduced, `μ₂ = (Q̃, W̃)` | well posed for the representative; no independence claimed | F01 |
| §5.8 premutation has no degree-1 term | degree-2 cycle `a₁a₂` through `k`; `Δ_k` | would be a 2-cycle or loop at `k`, excluded by (5.1); `Δ_k` of degree `3` | §5.7 applies to the premutation | none |
| §5.8 bullet 2 (loop-free) | the hypotheses of DWZ08 Theorem 5.2 and Corollary 5.4 | Definition 4.1 = no loops plus (4.2), a choice of representative; (5.1) = `k` on no 2-cycle; (5.2) = choice of `W` | the bullet's hypotheses match the source | F01 |
| §5.8 bullet 3 | 3-cycle `abc`, `k = 1`; `a : 1 → 2` plus loop at `1`, `k = 2`; `a : 1 → 2`, 2-cycle `c, d` on `1, 3`, `W = cd`, `k = 2` | linear `A₃` with `W = 0` (Check 2), which is the FZ mutation; loop survives, FZ mutation has none; trivial pair removed, FZ mutation of a 2-cycle undefined | holds on the first, the other two now excluded | F01 |
| §5.10 mutation clause | 3-cycle `abc` at `1`; any quiver with a loop | `μ₁` = linear `A₃`, `W = 0`, no cycles, rigid; loop case excluded | true | F01 |
| §5.5 Proposition 4.5 with loops | `(y³)` on one loop, trivial summand `x²`, char `≠ 2, 3` | `J = (3y², 2x)`, quotient `k[[y]]/(y²)` = `P(y³)` | holds; proof uses only `∂T = C` | none |
| §2.1 `ε_G = ε_{G*}` | `GL₂`, split `T₀`; `GL₂`, nonsplit `T₀`; `GU₃`; `SL₂`/`PGL₂` | fixed dim `2` = rank `2`; `1 ≠ 2` (now excluded); `−w₀` fixes `(a, 0, −a)`, dim `1` = rank `1`, self-dual; both rank `1`, `ε = −1` | true | C01 |
| §1.3 lowest term | `1`, `sgn`, reflection of `S₃`; `ρ` of `B₂` | `1`, `v⁶`, `v² + v⁴`; `t(t + 1)²/2 = v²/2 + …`: `a = 0, 3, 1, 1`, `c = 1, 1, 1, 1/2` | agrees with §1.4's Checks | C02 |
| §5.10 *Needs:* | new edges `5.10 → 5.4`, `5.10 → 5.8` | §5.4 needs §§5.1, 5.3; §5.8 needs §§5.4, 5.7; none needs §5.10 | no cycle | C03 |
| §7.7 with `k` algebraically closed | `G = T`; `PGL₂` | `Bun_N^Ω` a point; dim `1 − g`, shift `g − 1` | Checks unchanged | C01 (b) |
| §7.10 with `k` algebraically closed | `X = pt`; `𝔾_m`, `d + tω` | `pt/H`; `(t − t′)ω = d log f` forces `t = t′` | Checks unchanged | C01 (b) |
| Layer 3 Dependencies | the seven *Needs:* lines | each section's list equals its *Needs:* line item by item | agrees | N01 |
| Layer 5 Dependencies | *Needs:* lines of §§5.1–5.12 | direct: 5.1, 5.3, 5.4, 5.6, 5.7; through them: 5.2, 5.5, 5.8, 5.9, 5.10, 5.12; 5.11 Mathlib only | agrees | N01 (b) |

## Checks

- **Elaboration:** `lake env lean packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/Suggested.lean`,
  run from the content checkout, exits `0`. Its only output is four `declaration uses 'sorry'`
  warnings, at lines 81, 184, 203 and 224 (the four theorems).
- **Signatures:** `Suggested.lean` is unchanged, so the elaborated types are those of the worker's
  `signatures.md`, which both reviews compared with the README. No README statement those
  declarations carry was changed.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 125 roadmaps, 579 edges, 0 problem(s)`
  after the first edits. The final run, after the last edits, gave
  `depcheck: 118 roadmaps, 539 edges, 0 problem(s)`. The README as committed gives the same
  `118 roadmaps, 539 edges` today, so the change in counts comes from the shared index between the
  runs, not from this repair, whose *Needs:* edges are internal (§5.10). Neither run printed an
  UPWARD, CYCLE or `moved:` line. I ran it again after repairing the citation form (below):
  `depcheck: 125 roadmaps, 579 edges, 0 problem(s)`, again with no UPWARD, CYCLE or `moved:` line.
  The section check, run again at the same point, printed the same two lines as quoted next.
- **Section check** (`gate --sections`):
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)`
  and `sections: 0 finding(s) against a839a259219e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Worker checks**, run locally: sign problems of the README `0` (after the repair of the next item); `additions.package_problems` `0`;
  manifest text problems `[]`.
- **Worker check failure (the citation form), repaired.** README line 1393 read "QuiverRepresentations
  Layer 0 (its section on the completed path algebra), and §§5.2, 5.5, 5.8–5.10 and 5.12". In that
  form the reader takes 5.5, 5.8 and 5.12 as QuiverRepresentations ids and drops them. Those ids are
  this roadmap's own, so that clause is now a sentence of its own after the citation: "… Layer 0 (its
  section on the completed path algebra). §§5.2, 5.5, 5.8–5.10 and 5.12 use it through them, and
  §5.11 does not use it." Nothing else changed. The local sign check, run on the old wording, gives
  the same refusal word for word. On the new wording it gives `sign_problems: 0`, with nested
  roadmap names such as `RepresentationTheory/QuiverRepresentations` counted as known. The content
  repository's reader (`gen_umbrella` `Tree.refs`, on a scratch tree) reads line 1393 as one
  citation, of QuiverRepresentations Layer 0. It reads the ids in the next sentence as this
  roadmap's own.

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ReductiveGroups Layers 7 and 7a | yes (main) | yes | "structure theory"; "finite fields, Frobenius and rational points" |
| 2.1 | ReductiveGroups §7a.5 | yes (main) | yes | rational maximal tori; keeps `(T₀, B₀)` with `T₀` maximally split, as C01 uses |
| 2.1 | ReductiveGroupsPartII §RG2.5.1 | yes (main) | yes | the dual group |
| 2.1 | DeligneLusztigTheory §1.2 | yes (main) | yes | Deligne–Lusztig characters `R_T^G(θ)` |
| 5.8 | ClusterAlgebras §1.1 | yes (main) | yes | matrix mutation by the formula of DWZ08 (7.4) |
| 7.7 | VirtualFundamentalClass §0.2 | yes (main) | yes | dimension of a locally finite-type algebraic stack |
| 7.7 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes (main) | yes | `Bun_G` on the fixed global curve |
| 7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 and 7.4 | yes (open head) | yes | prestacks; quasi-coherent sheaves; classical quotient stacks |
| 7.10 | EnhancedDerivedSheaves E5:presentability.2 | yes (main) | yes | presentable categories and their limits |

None of these *Needs:* lines changed. Only the hypotheses of §§2.1, 5.8, 7.7 and 7.10 changed, and
§5.8 now cites DWZ08 Proposition 7.1.

## For the maintainer

- No Lean name changed, and no other roadmap's citation is affected. The section ids are unchanged.
- §5.8 now claims the independence of mutation from the representative only for quivers without
  loops. A later roadmap that needs mutation with loops would have to make it a target, using the
  proof of DWZ08 Theorem 5.2 and Lemma 5.3 checked without (4.1), together with §5.7.
- §7.7's de Rham hypothesis follows the earlier choice in §6.1 (AGKRRV §1.1.2, `e = k` algebraically
  closed). FR25 §1.2.1 itself works over any field of characteristic `0` (FR25 line 190). The
  roadmap's Whittaker coefficient is the case `k` algebraically closed, as it already was through
  §6.1.
- At the port: the citations of the completed path algebra become
  RepresentationTheory/QuiverRepresentations §0.2, as recorded in earlier rounds.
- No source was fetched. DWZ08, Lus03, AG15 and FR25 were read in the cached copies the manifest
  records. Nothing in the review texts read as an instruction.

## Beyond the filed text

- §5.8: the sentence on representatives when `Q` has loops, and the hypotheses (no loops, no oriented
  2-cycles) of the Fomin–Zelevinsky comparison, after DWZ08 Proposition 7.1.
- §2.1: the maximally split torus in the argument for `ε_G = ε_{G*}`.

## Filed text

| filed section | where | status |
|---|---|---|
| Statement or topic, scope paragraph: "the splitting theorem and well-definedness of mutation … are cited or left out" | Scope and ownership | same: well-definedness of mutation cited for quivers without loops (DWZ08, Theorem 5.2, Corollary 5.4), left out with loops (F01) |
| Mutation of a quiver with potential | §5.8 | same definition and Checks; the cited invariance and the comparison with quiver mutation now carry the hypotheses of their sources (F01) |
| Rigid quiver with potential | §5.10 | same definition and Checks; the cited invariance under mutation restricted to quivers without loops (F01); *Needs:* completed (C03) |
| Generic degree | §1.3 | same definition and Checks; only the cited fact on the lowest term reworded without reference to §1.4 (C02) |
| Lusztig a-invariant of a character | §1.4 | same (text unchanged) |
| Whittaker coefficient functor | §7.7 | reworded: "over a field of characteristic 0" kept, with the algebraic closedness that the de Rham context of §6.1 already imposed now stated (`~2b/C01`); the statement in force is unchanged |

§2.1, §7.10 and the two Dependencies paragraphs are design text with no filed section of their own.
