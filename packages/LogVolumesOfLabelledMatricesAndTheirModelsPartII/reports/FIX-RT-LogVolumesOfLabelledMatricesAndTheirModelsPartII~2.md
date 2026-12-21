# FIX-RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2: repair of red-team round 2

Both passes (2a and 2b) accepted the roadmap with no finding. Between them they listed two small corrections and five format notes; the cast-identity note appears in both. Every item is settled below; one comma-separated heading covers the overlapping pair. Nothing is disputed. Elaboration, the `#check` comparison, the dependency check and the sections check all pass after the edits.

## RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2a/C01 (small correction) — applied

Source line of 10.1: "…for the system of lattices built there; realisations as triples, the distance formula and (e) are this roadmap's" → "…built there, the last for one renaming g and for points chosen among four; realisations as triples, the distance formula, (e), and in (c) the families of renamings and the independent points are this roadmap's".

## RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2a/C02 (small correction) — applied differently

Added `LogVolumesOfLabelledMatricesAndTheirModels 4.2` to the Needs lines of 13.1 and 13.2, as asked. By pattern, also added it to 12.1 and 13.3, whose Lean statements use frames. Dependencies of Layers 12 and 13 and the §4.2 contract line updated. The 9.1 Check now defines its model (ℝ², val the sum, u(a) = (a, −a)), so it does not forward-reference 9.2.

## RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2a/N01, RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2b/N03 (format note) — applied

Conventions: "equal once unfolded" → "The windows equal its windows after unfolding and the identity of casts −((−s : ℤ) : ℝ) = s for s ∈ ℕ, as its window applies π at the integer −s", plus a clause on rays. Likewise in the contract and three docstrings (module, `windowOf`, `IsRayOf`).

## RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2a/N02 (format note) — applied

Headings reworded, ids kept: "Layer 11: Lattices of one frame and windows of labels" → "Layer 11: Segments in one frame and windows of labels" (README and Lean section comment); "13.2 Dimensions of steps" → "13.2 The dimension formula and bounds for steps". Nothing on main, in an open pull request or on the board cites either heading.

## RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2b/N01 (format note) — applied

Words entry on steps: added "The *step lattices* of 12.1 are not the step lattices of ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (§8.19 there), which are lattices of integral cusp forms on unitary Shimura varieties." Only §8.19 is cited: on main (a47988c), §8.19 defines the step lattices, and §8.11 is "The flat line and its arithmetic degree".

## RT-LogVolumesOfLabelledMatricesAndTheirModelsPartII~2b/N02 (format note) — applied

Own ids moved ahead of the supplier citation. Route of 10.2(b): "(a) with LatticeSystemsAtAPlaceAndIntegralStructures §1.3(a), and 10.1(b) with r = −φ" → "10.1(b) with r = −φ, and (a) with LatticeSystemsAtAPlaceAndIntegralStructures §1.3(a)". Route of 12.2: "(LogVolumesOfLabelledMatricesAndTheirModels §4.2(a) and 12.1(b))" → "(12.1(b) and LogVolumesOfLabelledMatricesAndTheirModels §4.2(a))". A scan of every line found no third instance; the `§§` lists are unambiguous.

## Checks

- **Elaboration.** I ran `lake env lean` on `packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/Suggested.lean` from the content checkout. It reported 13 warnings `declaration uses 'sorry'` (lines 414, 425, 497, 549, 559, 575, 595, 611, 622, 634, 644, 660, 684) and no error. No line exceeds 100 characters. The only Lean changes are comments: three docstrings and one section comment.
- **Binders, mechanically.** I appended `#check @name` for all 53 declarations to a scratch copy and elaborated it once: 53 types, no error. After whitespace normalisation, the output is identical to the elaborated signatures supplied with the job. No binder is lost and no declaration changed.
- **Dependency check** (command of the brief), on the final README:

      depcheck: 58 roadmaps, 205 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line. An earlier run right after the edits printed `57 roadmaps, 201 edges, 0 problem(s)`; round 2 had 197 edges. The totals drift with the shared board state. Dropping the new Words sentence gave the same final result, so it adds no edge.
- **Sections check:**

      sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Citations** (`roadmaps resolve`): the only leads are LogVolumesOfLabelledMatricesAndTheirModels, LatticeSystemsAtAPlaceAndIntegralStructures and DimensionModulesAndDefinableSubspacesPartII, which are board packages, as before this round. The new citation of ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties resolves. No Lean name is unresolved.
- **Gate failures listed in the brief:** none.

## Supplier citations of the changed sections

The base was read at its package head 14c946f, a later head than the 89bcffc the reviewers read. Every base section this README cites (3.1, 3.4, 4.1, 4.2, 6.1–6.4, 7.1, 8.1, 8.3) exists there under the same number. LatticeSystemsAtAPlaceAndIntegralStructures was read at fac1e11.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes (package head 14c946f) | yes | (a): every label is frame_g(v), frame_g(c·v) = c·frame_g(v) for c ≥ 0; the Lean statement is made for frame_g(t·a) |
| 13.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes (package head 14c946f) | yes | frame_g, used in the statement of (d) |
| 13.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes (package head 14c946f) | yes | (a): frame_g(0, β) = (zero, β) at β = 0 gives step(frame_g(0)) = step(0) in (b) |
| 13.3 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes (package head 14c946f) | yes | (a): every label is a frame value, with dilations; the Lean statement takes p_i = frame_(g_i)(a_i) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes (package head fac1e11) | yes | reordered route only; (a) π^s B_φ = B_(s+φ) |
| 12.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes (package head 14c946f) | yes | reordered route only; (a) frame_g(c·v) = c·frame_g(v) |

The Words sentence cites ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.19 (on main, nested under RiemannHypothesisForDirichletLFunctions). It only marks a homonym and is no need.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1 Check (rewritten) | L = ℝ², val the sum, E = ℝ, u(a) = (a, −a); p = −1, q = 1, r = 0 | val u(a) = a − a = 0 (concave); val(u(a) ⊔ u(a′)) = max(a, a′) + max(−a, −a′) = abs(a − a′), e.g. 1 at (−1, 0) (convex); u(−1) ⊔ u(0) = (0, 1), u(0) ⊔ u(1) = (1, 0), meet (0, 0) = u(0); x ≤ y, x ≠ y gives Σx < Σy (strict) | hypotheses of 9.1 hold, equality as 9.1 says | Check made self-contained |
| windows = supplier's windows | supplier `window` applies π(−(s : ℤ)) with π k = Φ(−k, 1); s = 0 and s = 3 | s = 3: π(−3) = Φ(−(−3), 1) = Φ(3, 1) = the Φ((3 : ℝ), 1) of `windowOf`; s = 0: Φ(0, 1) = id. Without the negation, Φ(−3, 1)o = B_3, and the window at n = 5 would be B_3 instead of o | identity needed and true | wording states it |
| rays, limit rays | supplier `IsDepthRay`: ∀ q, shiftDepth q X = X; `IsLimitRayOf` through `shiftDepth q X n` | shiftDepth (s, l) X n = window s n (X (s + n + l)), so ∀ q, … = X ⇔ ∀ s l n, … = X n (funext); at s = l = 0 both read win_(0,n)(X_n) = X_n | equivalent; limit rays identical after the window identity | wording states it |
| 10.1 source line | Realization.lean section Frame: one `variable (g : LocalPerm)` (LSABC26 Realization.lean line 184); `e : κ → Fin 4`, `e' : ρ → Fin 4` (line 190) | with κ = 5 and five distinct points, the README's (c) is not an instance of the source statement; (c) follows from (C3) for families | the qualification is true | qualification added |
| Needs §4.2 (12.1, 13.1–13.3) | base §4.2(a) at 14c946f | frame_g(0, 0) = (zero, 0) = 0; frame_g(t·a) = t·frame_g(a) at t = 0 gives (zero, 0) | what is used is stated there | four needs added |
| Words: step lattices | main a47988c, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.19 | M_(λ^W_j) is the lattice of integral cusp forms on the Shimura variety of U(W_j); §8.11 is the flat line 𝓕_τ | different object; §8.19 is the right locator | sentence added |
| routes of 10.2(b), 12.2; two headings | — | no mathematical content changed | — | order and words only |

## Ownership

No construction, target or Lean declaration was added. The one new citation marks a homonym, and ownership is unchanged from round 2. Ownership against the open pull requests was checked only through the `roadmaps grep` search and the 59 checkouts listed with the job. Board packages other than the suppliers were searched only by this roadmap's name; nothing cites it.

## For the maintainer

- No Lean name changed, and no section id changed. The headings of Layer 11 and 13.2 changed words only. No roadmap on main, in an open pull request or on the board cites this roadmap.
- The base package has moved to head 14c946f since the reviewers read 89bcffc. Every base section this README cites keeps its number and subject there.
- No source passage was copied, and no new source was cited. `sources.toml`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged (`{"additions": []}`).
