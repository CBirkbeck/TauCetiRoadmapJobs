# Review of ReductiveGroupsPartII (pull request #4856 at 805936a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 56 changed lines since `cc01c42`. I checked the new §RG2.3.8 (statement, both criteria, the comodule route and the two Checks, each recomputed), its citation of ReductiveGroups §1.1, the Kisin–Zhou and Milne locators, the four restated declarations of `Suggested.lean` (elaborated and probed), the three list lines the change adds, the consumer's use in ShimuraVarietiesPartII §5.4, and the description's sentences on this folder. Accepted: the four findings and two small corrections of the previous review are repaired, and this round has no finding, no small correction and no format note. Nothing is left for a human to decide.

## Verified sound

Earlier findings, against this head:

| Earlier remark | Passage at this head | Status |
|---|---|---|
| R01, building route asserted for every `ρ` | "[Kisin–Zhou] … attached to a Hodge embedding, which is faithful; this roadmap does not state that Galois equivariance, and the route above does not use it" | repaired |
| R02, `G_m` building called a point | "`x` any point of `B(G_m,K)=ℝ`, each of which has fixer `O^×`" | repaired |
| R03, restricted to finite extensions of `ℚ_p` | "Let `K` be a `ModelField` with valuation ring `O`"; criterion over `O^sh`, and over `O_L` for `K = E` | repaired |
| R04, finiteness step not supplied | the lattice `Λ = {v : ρ(v) ∈ ϖ^{−N}Λ₀ ⊗_O O(𝒢_x)}` is derived from flatness, counit and coassociativity; ReductiveGroups §1.1 cited for the dictionary | repaired |
| C01, id §RG2.3.8 shared with other open pull requests | the description names the eight pull requests, the renumbering and the four citations that move | repaired |
| C02, lists lacked the new edges | Layer RG2.3 Dependencies, Downstream consumers and the ReductiveGroups contract each gained a sentence | repaired |
| N01, `Fintype`/`letI` in four declarations | `[Finite F]` with `Nat.card F`; `[MeasurableSpace …] [BorelSpace …]` binders | repaired |

Adversarial table:

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| §RG2.3.8 existence of `Λ` | `G_m`, weights 0, 1, 2; `V = 0`; trivial `G` | `𝒢_x = G_{m,O}`, `Λ = O` stable for each weight; `Λ = 0`; `𝒢_x = Spec O`, every lattice stable | holds | none |
| §RG2.3.8 route, lattice `Λ` | `GL₂`, edge midpoint, `Λ₀ = ϖO⊕O` (not stable) | `N = 1`, `M = O⊕ϖ⁻¹O`; conditions `xa+yb ∈ A`, `xϖc′+yd ∈ ϖ⁻¹A` give `Λ = O²`; `Λ₀ ⊂ Λ ⊂ M`, `Λ` stable | agrees | none |
| route, counit inclusion | general | `v = (id⊗ε)ρ(v) ∈ M·ε(A) = M`, as `ε(A) ⊂ O` | `Λ ⊂ ϖ^{−N}Λ₀` | none |
| route, subcomodule step | general | `Λ⊗A = ker(ρ⊗id` into `(V⊗A⊗A)/(M⊗A⊗A))`; `(ρ⊗id)ρ(v) = (id⊗Δ)ρ(v) ∈ M⊗A⊗A` | `ρ(Λ) ⊂ Λ⊗A` | none |
| route, `ρ` with kernel | trivial representation of `SL₂` | `Λ₀ = O`, `N = 0`, `Λ = O`; extension is the trivial morphism | holds without faithfulness | none |
| criterion over `O^sh` | `GL(Λ)(O^sh)` against stability | group stable ⇒ `g`, `g⁻¹` preserve `Λ⊗O^sh` ⇒ `g ∈ GL(Λ⊗O^sh)`; *extension-principle* (2) applies, `𝒢_x`, `GL(Λ)` smooth affine | equivalent | none |
| criterion over `O_L`, `K = E` | descent `O → O_L` | `O_L` strictly henselian; Hopf map lands in `A_K ∩ (A⊗O_L) = A⊗(K∩O_L) = A` by flatness | equivalent | none |
| first Check | `G_m`, weight 1 | `ρ(v) = v⊗t`; `O` and `ϖO` both subcomodules of `O[t,t⁻¹]` | true, non-unique | none |
| second Check | `GL₂`, edge midpoint | fixer with unit determinant = `[[a,b],[ϖc,d]]`; `O²`, `O⊕ϖO` stable; `(0,1) ↦ (1,1) ∉ ϖO⊕O` | true | none |
| generality | `K = 𝔽_q((t))`; henselian non-complete `O` | route uses flatness of `O(𝒢_x)` and a DVR only; Iwahori example identical with `t` for `ϖ` | holds for every `ModelField` | none |
| `Lang.lang_surjective` | trivial group; `μ₂`, `q` odd; `[Finite F]` | one point, surjective; `z ↦ z^{q−1} = 1` misses `−1`, excluded by geometric connectedness; `Nat.card F = q ≠ 0` | equivalent to `main`'s statement | none |
| `Lang.lang_proAlgebraic_surjective` | constant system | reduces to the finite-type statement; hypothesis `σ z = z ^ Nat.card F` unchanged in meaning | equivalent to `main`'s | none |
| `modularCharacter_eq_adjointModulus`, `modularCharacter_eq_one` | binders against `letI` | `BorelSpace` forces the σ-algebra to be `borel _`; elaborated types quantify `μ` over that space | equivalent to `main`'s | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §RG2.3.8 | ReductiveGroups §1.1 | yes, on `main` | yes: action/comodule dictionary for a group scheme over a ring `R` with flat coordinate Hopf algebra, on arbitrary `R`-modules, both directions | used with `R = O`, module `Λ` |
| Layer RG2.3 Dependencies | ReductiveGroups §1.1 | yes | yes | same use |
| contract "From TauCetiRoadmap.ReductiveGroups" | ReductiveGroups §1.1 | yes | yes | same use |
| Downstream consumers | ShimuraVarietiesPartII §5.4 | yes, at this head | yes: its proof sketch and *Needs:* line cite §RG2.3.8 for `G_2^fix → GL(Λ_0)` over `ℤ_p` | `ℚ_p` is a `ModelField` |

- Source locators checked against the text: 3. Kisin–Zhou §4.3.5, printed p. 40 (arXiv 2103.09945v2 lines 1751–1766): Landvogt's `G_2(ℚ_p^ur)`- and Galois-equivariant embedding for a Hodge embedding, then a self-dual lattice after replacing the embedding. Milne, Prop. 27.54, p. 487, and Cor. 27.55, p. 488 (v2.00 lines 20248–20268).
- Seeded sample: of the 15 targets only "Lang's theorem" lies in changed text (its Lean statement); its locators are the Milne ones above. The Lang map there is `g ↦ gF(g⁻¹)`, the roadmap's `g⁻¹F(g)` after `g ↦ g⁻¹`.
- Library declarations opened at the pin: none new; ReductiveGroups §1.1 names `TauCeti.Comodule.endOfPoint` and `TauCeti.HopfAlgebra.pointRepresentationEquivComodule` for the dictionary.
- Cross-roadmap citations resolved: 4 (table above); ReductiveGroups is on `main` and unchanged by this pull request.
- Dependency check: `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings and no error. `#check @` of the two Haar statements shows the `MeasurableSpace` and `BorelSpace` binders in the elaborated types. The one-tactic probe (`simp`, `rfl`, `infer_instance`) closes none of the four restated theorems.
- Automatic checks: all passed; the note on the bare `import Mathlib` is no remark.
- Record and placement: no layer or item of the README at the merge base is removed or retitled; §RG2.3.8 stands after the last unit of RG2.3.7 and before `### Examples`, and no old line changes except by the added sentences in the three lists.
- Downstream use: ShimuraVarietiesPartII §5.4 (existence of the Hodge data), 4 clauses: full fixer scheme of a very special point → *bruhat-tits-group-scheme*; base `ℚ_p` → `ModelField` (*ModelField.padic*); lattice `Λ_0` with `G_2^fix → GL(Λ_0)` → §RG2.3.8; the Hodge embedding → the consumer's own datum.
- Pull request text: the description's paragraph on this folder's `Suggested.lean`, its row of new units, its sentence on the shared id §RG2.3.8 and its merge order for this folder agree with this head.

Overlap check: read AdelicAlgebraicGroups, HeckeStacksAndLocalShtukasPartII, ReductiveGroupsPartIII; nothing shared. No roadmap on `main` states a lattice to which a representation extends from a fixer or parahoric scheme (the mentions of `GL(Λ)` in FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII and DiamondsAndVStacksPartII assume a closed immersion `𝒢 ↪ GL(Λ)` as data). The id §RG2.3.8 is also added by eight other open pull requests, with another subject; the description states the renumbering.

Source independence: 4 passages compared with 2 sources (changed passages only: the statement, the route and the remark on the source against Kisin–Zhou §4.3.5; the Lang docstring against Milne 27.54–27.55), none shared beyond the phrase "equivariant embedding of buildings"; largest share of the change's locators Kisin–Zhou, 1 of 1; contents not compared, as no layer is added, removed or reordered.

Research link: §RG2.3.8 gives the lattice that Kisin–Zhou (2021 preprint, §4.3.5) use to extend the Siegel map of integral models of abelian-type Shimura varieties at very special level; the layer's fixer and parahoric schemes are those of Bruhat–Tits (1984). Rests on the README's references and on Kisin–Zhou §4.3.5, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
