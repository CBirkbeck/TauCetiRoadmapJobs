# Review of CohomologyOfGroupSchemesAndCurrentAlgebras (pull request #7144 at e430a79)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 59 lines changed since `4c0f596`. The change states the arc-group theorem of 5.4 in `Suggested.lean` (`Hⁿ(L⁺G, k) = 0` for `n > 0`, `G` connected semisimple, characteristic zero) on Tau Ceti's coordinate Hopf algebra of the positive loop group; the statement agrees with 5.4, elaborates, and survives the degenerate cases tried. The small correction and the format note of the previous review are repaired. One new small correction (a docstring clause on loop rotation) and one carried question remain, neither blocking. Nothing is left for a human to decide.

## C01 — The docstring says neither library has loop rotation on `L⁺G`; the pin has it on points, exactly as it has evaluation at `0`

In `TauCetiRoadmap/CohomologyOfGroupSchemesAndCurrentAlgebras/Suggested.lean`, the last bullet of the module docstring (lines 72–75) is careful about evaluation at `0` (a homomorphism of point groups, not a Hopf algebra map) and then says the weights "are those of loop rotation, an action of `𝔾_m` on `L⁺G` that neither pinned library has". The pinned Tau Ceti has that action at the same level as the evaluation: `TauCeti.FormalCoordinate.homothety : Rˣ →* FormalCoordinate R` (`RingTheory/PowerSeries/Coordinate/Basic`) and the action of formal coordinates on the points `G(R⟦X⟧)` by group automorphisms, `TauCeti.FormalCoordinate.instMulDistribMulActionWithConv` (`Algebra/AlgebraicGroup/LoopGroup/CoordinateAction/Basic`), natural in `R`. A reader concludes that loop rotation is to be built from nothing.

What is missing is the coaction of `O(𝔾_m)` on `O(L⁺G)`, that is the weight grading of the coordinate Hopf algebra and of its cohomology. Saying that (for instance "which at the pins acts on points only, with no grading of `O(L⁺G)`") makes the clause true and parallel to the one before it.

## Questions for the author

- Carried from the previous review, the text being unchanged: the docstring does not state the comparison of 5.2 for want of Levi complements of arbitrary smooth connected groups, but for `G` reductive 5.2 takes `𝔩 = 𝔤`, the constant jets. Is the reductive case with trivial coefficients, say `Hⁿ(J_N SL₂, k) ≅ Hⁿ(𝔰𝔩₂[t]/t^N, 𝔰𝔩₂; k)`, wanted in the file? I did not write the statement in this round.

## Previous findings

- C01 — repaired: the 1.5 bullet no longer calls the Hochschild complex absent; 5.4 is stated as `subsingleton_rationalCohomology_positiveLoop`; the 5.5 bullet names what is missing (its clause on loop rotation is C01 here).
- N01 — repaired: "the statements of Layer 1 hold in every characteristic, while the cohomology groups they are about depend on it."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `subsingleton_rationalCohomology_positiveLoop` (new) against 5.4 | `G = SL₂`, `n = 1` | `H¹(L⁺G, k) = H¹(K₁, k)^G = (𝔰𝔩₂^*)^{SL₂} = 0` | true |
| same, trivial group | `O(G) = k` | `positiveLoopHopfAlgebraSelfAlgEquiv`: `O(L⁺G) = k`; `Extⁿ(k, k) = 0` in vector spaces, `n > 0`; trivial group satisfies the predicate | true |
| same, hypothesis needed | `G = 𝔾_m` | `H¹(L⁺𝔾_m, k) = ⊕_{m ≥ 1} k ≠ 0`; `𝔾_m` is its own smooth connected normal solvable subgroup, so the predicate fails | excluded |
| same, `n = 0` | `H⁰ = k` | not subsingleton; excluded by `0 < n` | sound |
| same, elaborated signature | `#check` | `[Field k] [CharZero k] (G) (semisimple G) [HasExt …] (n) (0 < n)`; no binder lost | agrees with 5.4 |
| same, one-tactic probe | `infer_instance`, `simp`, `subsingleton`, `exact inferInstance` | all four fail | not padding |
| `semisimpleCommHopfAlgProperty` against "connected semisimple" | `semisimpleCommHopfAlgProperty_iff` opened | smooth ∧ geometrically connected ∧ every normal, connected, smooth, solvable subgroup of the geometric fibre is the identity (ideal = augmentation) | the intended notion; docstring agrees |
| `Module.Flat` instance (new) | body read | `Module.Free.of_divisionRing`, `Module.Flat.of_free`: real body, true over a field | sound |
| docstring, 5.5: evaluation at `0` only on points | `LoopGroup/Jet` declarations listed | `positiveLoopEvalZero : G(R⟦X⟧) →* G(R)`; no bialgebra map `O(G) → O(L⁺G)` declared | sound |
| docstring, 5.5: no loop rotation | pin searched by object | `FormalCoordinate.homothety`, `instMulDistribMulActionWithConv` act on points | C01 |
| Layer 1 Examples (changed) | `𝔾_a` over `ℚ` and `𝔽_p` | `H²(𝔾_a, ℚ) = 0`, `H²(𝔾_a, 𝔽_p) ≠ 0`; Layer 1 has no characteristic hypothesis | sound |

The rows for untouched statements stand as in the previous review, of `4c0f596`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | FormalConnectionsOpers §F3.1 | yes, main (heading "3.1 … (F3.1)") | yes: `exp_N : (t^N 𝔤_R[[t]], BCH) ≃* K_N(R)` in characteristic zero, natural in `R` | used for the isogeny `SL₂ → PGL₂` on `K₁` |
| 5.4 | FormalConnectionsOpers §F4.3 | yes, main (heading "4.3 … (F4.3)") | yes: `V^G = V^𝔤` for connected `G` in characteristic zero, `V` finite-dimensional | applied weight by weight, each weight space finite-dimensional |

- Source locators checked against the text: none; the change alters no locator (Jantzen I.4.27 stands in the rewritten sentence as before).
- Library declarations opened at the pin: `semisimpleCommHopfAlgProperty` and its `_iff` (`Algebra/AlgebraicGroup/Semisimple/Basic`), `positiveLoopHopfAlgebra`, `positiveLoopEvalZero`, `positiveLoopHopfAlgebraSelfAlgEquiv` (`LoopGroup/Jet`), `FormalCoordinate.homothety`, the coordinate action on arcs and loops.
- Cross-roadmap citations resolved: FormalConnectionsOpers §§F3.1 and F4.3 on `main`.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f08197e432f6 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: six warnings, all `sorry`; no error. The worker's automatic checks all passed.
- No file outside the three roadmap folders of the pull request is changed; no layer or item of the README at `f08197e` is removed, retitled or renumbered.
- The pull request's title and description against this head: the arc-group theorem, its two Tau Ceti carriers and the contracts entry are stated; the conflict with the pin-bump pull request is in the merge-order paragraph. Nothing contradicted.
- Duplication: the arc-group statement is in no other roadmap's `Suggested.lean` and not in the pinned libraries (which have the carrier, not its cohomology).

Overlap check: read KacMoody, ReductiveGroups, AffineLieAlgebras; the positive loop group's carrier is Tau Ceti's and FormalConnectionsOpers §F3.1's, its rational cohomology is owned here (5.3–5.5); nothing else shared.

Source independence: changed passages only; 5 passages compared (the Layer 1 Examples sentence, the sentence added to 5.4, the two contracts entries, the new theorem's docstring, the rewritten 5.5 bullet) with no source text, none of them restating a source; Kac's book, Gabber–Kac 1981, Kostant 1961 and Kumar could not be read, as before. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 is Garland and Lepowsky's theorem (1976, Theorems 8.5–8.6) by Kostant's Laplacian in Kumar's form (1984, 2002), resting on the Gabber–Kac theorem (1981); its finite-type case, Kostant 1961, is consumed by ArithmeticLocallySymmetricSpaces ALS.4.5 for boundary cohomology. Rests on the README's References and that roadmap.

Scope: mainstream mathematics — the change adds no target; its new source is Gabber–Kac, Bull. Amer. Math. Soc. (N.S.) 5 (1981), verified from its Crossref record; Kostant, Ann. of Math. 74 (1961) and Garland–Lepowsky, Invent. Math. 34 (1976) as the previous review verified them. The pull request's author matches no cited author.

## Not verifiable

- Kac, *Infinite-dimensional Lie algebras*; Gabber–Kac 1981; Kostant 1961; Kumar 1984, 2002; Jantzen I.4.27: not read (no legal copy), as in the previous reviews.
- The seeded sample (1.1, 1.5, 2.1–2.3, 2.5, 3.1, 3.2, 4.1, 4.2, 4.5, 5.1, 5.2, 5.4, 5.5): the change alters no locator in these sections; in 5.4 it adds one sentence naming the Lean statement and two items of the `*Needs:*` line, checked above.

## Source issues

- none

## For the human reviewers

- none
