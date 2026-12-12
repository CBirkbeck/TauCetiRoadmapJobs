# Review of ReductiveGroupsPartII (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 56 changed lines since `c62fffa`. I checked the new §RG2.3.10 (statement, both stability criteria, the comodule route and the two Checks, each recomputed), its citation of ReductiveGroups §1.1, the Kisin–Zhou and Milne locators, the four restated declarations of `Suggested.lean` (elaborated and probed), the three list lines the change adds, the consumer's citations in ShimuraVarietiesPartII §5.4, and the description's sentences on this folder. Accepted: the previous review had no open remark, the unit differs from the text it read only in its id (§RG2.3.10, after the §§RG2.3.8–RG2.3.9 that `main` now has), and this round has no finding, no small correction and no format note. Nothing is left for a human to decide.

## Verified sound

Earlier remarks, against this head: the previous review (at `805936a`) accepted with no finding, small correction or format note, so none is open. The repairs it recorded stand word for word: the unit at this head equals the unit it read except for the id in the heading (`RG2.3.8` → `RG2.3.10`), and `Suggested.lean` is unchanged since that head. The rest of the 565 lines changed since then is `main`'s text, merged in.

Adversarial table:

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| §RG2.3.10 existence of `Λ` | `G_m` weights 0, 1, 2; `V = 0`; trivial `G` | `𝒢_x = G_{m,O}`, `Λ = O` stable for each weight; `Λ = 0`; `𝒢_x = Spec O`, every lattice stable | holds | none |
| route, choice of `N` | general | `ρ(Λ₀)` finitely generated in `V ⊗_K O(G) = ⋃_N ϖ^{−N}Λ₀ ⊗_O A`, `A = O(𝒢_x)` | `N` exists | none |
| route, lattice `Λ` | `GL₂`, edge midpoint, `Λ₀ = ϖO⊕O` (not stable) | `N = 1`, `M = O⊕ϖ⁻¹O`; `Λ = O²`; `Λ₀ ⊂ Λ ⊂ M`, `Λ` stable | agrees | none |
| route, counit inclusion | general | `v = (id⊗ε)ρ(v) ∈ M·ε(A) = M`, as `ε(A) ⊂ O` | `Λ ⊂ ϖ^{−N}Λ₀` | none |
| route, subcomodule step | general | `Λ⊗A = ker` of `ρ̄⊗id` by flatness; `(ρ⊗id)ρ(v) = (id⊗Δ)ρ(v) ∈ M⊗A⊗A` | `ρ(Λ) ⊂ Λ⊗A` | none |
| route, `ρ` with kernel | trivial representation of `SL₂` | `Λ₀ = O`, `N = 0`, `Λ = O`; the extension is the trivial morphism | holds without faithfulness | none |
| criterion over `O^sh` | stability against `GL(Λ)(O^sh)` | a group stabilising `Λ⊗O^sh` acts by automorphisms; *extension-principle* (2) applies to smooth affine `𝒢_x`, `GL(Λ)` | equivalent | none |
| criterion over `O_L`, `K = E` | descent along `O → O_L` | `O_L` strictly henselian; the Hopf map lands in `A_K ∩ (A⊗O_L) = A` by flatness | equivalent | none |
| first Check | `G_m`, weight 1 | fixer of any point of `ℝ` is `O^×` (translation by valuation); `O` and `ϖO` both subcomodules of `O[t,t⁻¹]` | true, non-unique | none |
| second Check | `GL₂`, edge midpoint | unit-determinant fixer `[[a,b],[ϖc,d]]`; `(x,ϖy) ↦ (ax+ϖby, ϖ(cx+dy))`; `(0,1) ↦ (1,1) ∉ ϖO⊕O` | true | none |
| generality | `K = 𝔽_q((t))`; henselian non-complete `O` | route uses only a DVR and flatness of `A`; Iwahori example identical with `t` for `ϖ` | holds for every `ModelField` | none |
| `Lang.lang_surjective` | trivial group; `μ₂`, `q` odd; `[Finite F]` | one point, surjective; `z ↦ z^{q−1} = 1` misses `−1`, excluded by geometric connectedness; `Nat.card F = q` | equivalent to `main`'s statement | none |
| `Lang.lang_proAlgebraic_surjective` | constant system | reduces to the finite-type statement; the hypothesis on `σ` unchanged in meaning | equivalent to `main`'s | none |
| `modularCharacter_eq_adjointModulus`, `modularCharacter_eq_one` | binders against `letI` | `BorelSpace` forces the σ-algebra to be `borel _`; elaborated types quantify `μ` over that space | equivalent to `main`'s | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §RG2.3.10 | ReductiveGroups §1.1 | yes, on `main` | yes: the action/comodule dictionary for a group scheme over a ring `R` with flat coordinate Hopf algebra, on arbitrary `R`-modules, in both directions | used with `R = O`, module `Λ` |
| Layer RG2.3 Dependencies | ReductiveGroups §1.1 | yes | yes | same use |
| contract "From TauCetiRoadmap.ReductiveGroups" | ReductiveGroups §1.1 | yes | yes | same use |
| Downstream consumers | ShimuraVarietiesPartII §5.4 | yes, at this head | yes: its proof sketch and *Needs:* line cite §RG2.3.10 for the lattice `Λ_0` | `ℚ_p` is a `ModelField` |

- Source locators checked against the text: 3. Kisin–Zhou §4.3.5, printed p. 40 (arXiv 2103.09945v2 lines 1751–1766): Landvogt's `G_2(ℚ_p^ur)`- and Galois-equivariant embedding for a Hodge embedding, then a self-dual lattice after replacing the embedding. Milne, Prop. 27.54, p. 487, and Cor. 27.55, p. 488 (v2.00 lines 20248–20268), with the Lang map `g ↦ gF(g⁻¹)`, the roadmap's after `g ↦ g⁻¹`.
- Seeded sample: none of the 15 targets lies in a passage the change adds, alters or affects, so none was due; the README flags no locator as unverified in the changed text.
- Library declarations opened at the pin: none new; ReductiveGroups §1.1 names `TauCeti.Comodule.endOfPoint` and `TauCeti.HopfAlgebra.pointRepresentationEquivComodule` for the dictionary.
- Cross-roadmap citations resolved: 4 (table above); the targets *bruhat-tits-group-scheme*, *extension-principle* and *smooth-affine-model* of the *Needs:* line are in RG2.3.1 and RG2.3.3, earlier in the layer, the first stated for every `ModelField`.
- Dependency check: `depcheck: 37 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings and no error. `#check @` of `Lang.lang_surjective` and the two Haar statements shows `[Finite F]`, `Nat.card F` and the `MeasurableSpace` and `BorelSpace` binders in the elaborated types. The one-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 11 theorems.
- Automatic checks: all passed; the note on the bare `import Mathlib` is no remark.
- Record and placement: no layer or item of the README at the merge base is removed or retitled; §RG2.3.10 stands after RG2.3.9, the layer's last unit, and before `### Examples`, with the next free id; the three other added lines are sentences in the Layer RG2.3 Dependencies, the downstream consumers and the ReductiveGroups contract.
- Pull request text: the description's row `ReductiveGroupsPartII | §RG2.3.10`, its sentence that `main` keeps §§RG2.3.8–RG2.3.9 and the new section is §RG2.3.10 with four citations in ShimuraVarietiesPartII (found: proof sketch and *Needs:* line of §5.4, Layer 5 dependencies, supplier contract), and its paragraph on the four restated declarations agree with this head.
- Downstream use: ShimuraVarietiesPartII §5.4 (existence of the Hodge data), 4 clauses: full fixer scheme of a very special point → *bruhat-tits-group-scheme*; base `ℚ_p` → `ModelField` (*ModelField.padic*); lattice `Λ_0` with `G_2^fix → GL(Λ_0)` → §RG2.3.10; the Hodge embedding → the consumer's own datum.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroupsPartIII, ReductiveGroups; nothing shared. AdelicAlgebraicGroups states that a compact subgroup of `GL_n(ℚ_p)` preserves a lattice, a statement about abstract compact groups with no group scheme or extension of a morphism; no roadmap on `main` states a lattice to which a representation extends from a fixer scheme. No other open pull request adds an id §RG2.3.10 to this roadmap, and none conflicts with this pull request in this folder.

Source independence: 4 passages compared with 2 sources (changed passages only: the statement, the route and the remark on the source against Kisin–Zhou §4.3.5; the Lang docstring against Milne 27.54–27.55), none shared beyond the phrase "equivariant embedding of buildings"; largest share of the change's locators Kisin–Zhou, 1 of 1; contents not compared, as no layer is added, removed or reordered.

Research link: §RG2.3.10 gives the lattice that Kisin–Zhou (2021 preprint, §4.3.5) use to extend the Siegel map of integral models of abelian-type Shimura varieties at very special level; the layer's fixer and parahoric schemes are those of Bruhat–Tits (1984). Rests on the README's references and on Kisin–Zhou §4.3.5, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
