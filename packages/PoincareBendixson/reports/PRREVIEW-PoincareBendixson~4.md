# Review of PoincareBendixson (pull request #3293 at 11a25c2)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 140 lines changed since e5ad41f, and the three findings of the previous review are repaired without new defects. The Check of 4.1 on the closed half plane is now true, the statement on periodic orbits that bound discs (with the two sides on the sphere as its case `W = S²`) is in `Suggested.lean` and is true, and the quotation in the Scope section is replaced by a paraphrase that agrees with the source. There is one small correction and no format note; left for a human are the sources that could not be read (Ciesielski, Smith) and the Scope section's assessment of a published proof.

## C01 — The hypothesis `hW : IsOpen W` of `Flow.exists_fixed_mem_of_closure_subset` is not used by the statement's truth or by the route of 7.3

The route uses `W` only through `closure A ⊆ W`: the orbit is a Jordan curve of the sphere because `W` is a Hausdorff subspace, `A` is invariant because an orbit starting in `A` is a connected subset of `W` off the curve, and Brouwer's theorem with the no-small-returns statement of 3.1 is applied on the compact disc `closure A`. So the statement holds for a flow on any subset `W` of the sphere containing `closure A`. The hypothesis matches the standing assumption of 7.3 ("Let `W ⊆ S²` be open") and does no harm; it would be equally right to drop it from the Lean statement, or to keep it and say in the docstring that it is the setting of 7.3 and not an input.

## Previous findings

- R01 — repaired: "A definition asking only for two disjoint nonempty open sets covering the complement would admit the closed half plane, …: for a Jordan curve `J` in it, the open lower half plane lies outside `J`" (4.1, lines 583–588).
- R02 — repaired: `Flow.exists_fixed_mem_of_closure_subset` is stated in Layer 7 of `Suggested.lean` (lines 399–409) and named in 7.3 (lines 1158–1161), "whose case `W = S²` is the statement of 7.2".
- R03 — repaired: "They point out (p. 10) that a continuous flow on the whole plane has transversal curves, whereas theirs lives only on the image under `π` of an orbit closure, a compact invariant set that may have empty interior" (Scope).
- C01 of the previous review — repaired: the two unpinned Tau Ceti names are gone from 3.1 and from the Tau Ceti contract; 4.2, step 5 cites ArcwiseConnectedness 4.1 (chains) with Mathlib's `Path.symm` and `unitInterval.symm_bijective`.
- N01 of the previous review — repaired: the seven undeclared names are now prose, `field_eq_zero_iff_forall_apply_eq_self` has its declared form, and every declaration of the file is named at its README item.
- N02 of the previous review — repaired: Teschl's example on p. 224 is listed, Section 5 of van den Berg–Munaò–Vandervorst reads pp. 14–22, the docstring of `Flow.exists_isSection` says "another point of its orbit", and the description says "which must merge first" once.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 Check, closed half plane `H` (changed) | square `[0,1]²`; unit semicircle with upper half of `x² + 4y² = 1` | square: `H \ J` has 2 components, half disc at `(1/2, 0)` misses outside, so no pair of sides; arches: 3 components, yet lens and `H \ filledHull J` are 2 disjoint nonempty open sets | both sentences true |
| 4.1 Check: lower half plane outside `J` | any `J ⊆ H` | `{Im z < 0}` connected, unbounded, misses `J`: in the unbounded component; inside ⊆ `H`, open; `H \ filledHull J` unbounded, open in `H` | holds |
| 7.3 `Flow.exists_fixed_mem_of_closure_subset` (new) | `i(z − 5)‖z‖²/(1 + ‖z‖²)` on `ℂ \ {0}`, radius 2 and 7; axis rotation, `W = S²`; rotation on `S²` minus the poles | radius 2: `closure A` at distance 3 from 0, fixed point 5 ∈ A; radius 7: neither closed side in `W`, hypothesis fails; equator: N ∈ A, S ∈ B; without `hsub`: no fixed point | true; `hsub`, `hy` needed, `hW` not (C01) |
| 7.3 route for the new statement | `closure A ⊆ A ∪ J`; orbit of `a ∈ A`; `φ(1/n) yₙ = yₙ` | `Bᶜ` closed, contains `A`: `closure A = A ∪ J`; orbit connected in `A ⊔ (B ∩ W)`: stays in `A`; cluster point fixed, off `J` since `0 < minimalPeriod y` | holds |
| 4.2 step 5 (changed citation) | chain of two paths; `Path.symm` | ranges of reversed `κ₁` and reversed `λ` meet in `{p}` since first point of `λ` on `range κ₁` is `p`; `symm = γ ∘ σ`, `σ` bijective | supplier statement covers it |
| 1.1, 2.1, 2.2, 3.1, 3.2, 4.1, 7.4, 8.2 (names added) | each name against its declaration | compactness: 4-part conjunction as README; metric form: `dist … < ε`; ℕ-flow; `Ioc 0 τ`; `R1Space` + `LocallyCompactSpace`; open embedding `W → X`; `finrank ℝ P = 2`; `filledHull K = K` | names attached to the right statements |

The rows for the statements the change does not touch stand as in the previous review, of `e5ad41f`.

- Source locators checked against the text: 3 (van den Berg–Munaò–Vandervorst, arXiv v1: the remark of p. 10 at lines 387–396; Section 4 begins p. 8, Section 5 p. 14, Section 6 p. 23; the solution space is a compact Hausdorff space, Proposition 2.1, so the projected orbit closure is compact). Teschl's example on p. 224 was read by the previous review; the change only lists it.
- Library declarations opened at the pin: `Path.symm` (Mathlib/Topology/Path.lean 153, `toFun := γ ∘ σ`), `unitInterval.symm_bijective` (Mathlib/Topology/UnitInterval.lean 94), `Flow.minimalPeriod_pos_iff` (TauCeti/Dynamics/Flow/ClosedOrbit.lean 200). No occurrence of the two unpinned path names remains in the folder.
- Cross-roadmap citations resolved: ArcwiseConnectedness 4.1 at its open head (chains, `exists_injective_path_of_chain`, for `n + 1` paths, so two paths are the case `n = 1`; first hitting). ConesOfRankKAndMonotoneFlows cites 5.1 as `HasTransversal ψ j p`, which is the declared form.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 43 `sorry` warnings and nothing else. `#check` of the new theorem: every hypothesis is an explicit binder, nothing lost.
- One-tactic probe on the new theorem (`simp_all`, `rfl`, the periodic point as witness with `simp_all`): none closes.
- Headline theorems: all those of the Summary are now stated, including planar domains and the two sides on the sphere; the module docstring names none as not statable, correctly.
- The pull request's title and description read against this head: no sentence contradicted, no change left unstated.

Overlap check: read ConesOfRankKAndMonotoneFlows, LyapunovStabilityOfODEs, ArcwiseConnectedness, EvolutionaryGameTheory, PlanarTopology (open); HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, Isoperimetry (main), as in the previous review; the change adds no object. The ω-limit set of a bounded forward solution: owner this roadmap, LyapunovStabilityOfODEs 2.2 to cite it (D01). Injective paths, their reversal and concatenation: owner ArcwiseConnectedness and the libraries, cited. Nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (the Scope paraphrase and the References entry with van den Berg–Munaò–Vandervorst, p. 10), none shared (longest common run 3 words); largest share Teschl, 15 of 36 locators; contents not compared again, the change adding, removing or reordering no layer.

Research link: 2.2 and 6.3 are the planar input of Feng–Wang–Wu (2017, proof of Theorem 5.1) for semiflows monotone with respect to cones of rank 2; van den Berg–Munaò–Vandervorst (2016, Theorem 3.1) state the extension to compact planar subsets that the Scope leaves out. Rests on README 2.2, 6.3, Scope and both texts.

## Not verifiable

- Ciesielski 2012 (7 locator sites: 3.2, 4.1, 6.1, 6.2, 7.1, 7.2, Scope) and Ciesielski 1994 (7.2, Scope): not read by the previous review (unclassified host, paywall, time-out); the change touches none of these sites and they were not fetched again.
- Smith 1995 (cited through Feng–Wang–Wu in 2.2 and 6.3): a paywalled monograph.
- The published versions of Feng–Wang–Wu and of van den Berg–Munaò–Vandervorst: only the arXiv v1 texts were read; the README says it cites their numbering.

Automatic checks set aside as false positives: the citation resolver lists as found nowhere 18 names that this roadmap's own `Suggested.lean` declares, the module path of Brouwer's theorem, which exists at the pin, and one name that ArcwiseConnectedness declares; the signature lister reports section hypotheses as dropped from 13 declarations, but each is present in the elaborated type.

## Source issues

- none

## For the human reviewers

- Licence: Ciesielski 2012 (7 sites in the README) and Ciesielski 1994 (2 sites) could not be fetched from a classified host; Smith 1995 is paywalled; none of their locators was compared with the text.
- Scope: the Scope section states that the published proof of van den Berg–Munaò–Vandervorst has two unjustified steps (recorded as source gaps by the previous review); whether a roadmap should carry that assessment is yours to decide.
- Ownership: the description asks that PlanarTopology and this roadmap agree on the surface convention (boundaryless charts here, half-plane charts there); nothing in this folder settles it.
- Ownership: LyapunovStabilityOfODEs 2.2 at its open head (README lines 213–217) still states the ω-limit set of a bounded solution without citing this roadmap (D01).
