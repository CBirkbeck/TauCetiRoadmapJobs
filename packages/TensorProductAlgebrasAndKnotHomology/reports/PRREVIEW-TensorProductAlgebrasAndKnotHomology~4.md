# Review of TensorProductAlgebrasAndKnotHomology (pull request #4041 at 88fce6b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 143 lines changed since `f8a6c66`: the three small corrections of the previous review are repaired (the route to `η` now has a spanning argument in 0.1 and a rank count for injectivity, category `O` for `gl_N` is taken from LocallyAnalyticRepresentationsOfLocalGroups §§4.2–4.3, and the Ringel dual of Layer 6 is Webster's own), and `Suggested.lean` no longer imports another roadmap's module: it keeps local copies of the eight KLRAlgebras definitions it uses, which agree with the originals. The pull request's title and description agree with this head. Two format notes are carried over, neither blocking; the two points for the human reviewers stand.

## N01 — Two sentences stay close to their sources' wording

Unchanged at this head: the route of Losev–Webster's Prop. 3.2 in 5.1 (lines 570–577) runs through the source's five steps in its order, and the regrading sentence of 9.1 (lines 761–762) is the source's with the pronouns replaced. A formula would say the second: Webster's bidegree (homological `i`, internal `j`) is Bar-Natan's homological degree `i + j` and internal degree `j`.

## N02 — The dependency line of 0.3 omits what the stringy structure uses

Unchanged at this head: the stringy standard basis of 0.3 uses the string parametrizations of the crystals `B(λ_r)` (KacMoodyPartII §3.2), the map `η` (Layer 3) and the basis statement of Layer 10, and the *Needs:* line (lines 238–239) lists none of them; the last two would be marked as forward references.

## Previous findings

- none: the review of `f8a6c66` had no finding (R). Its other remarks, at this head:
- C01 — repaired: 0.1 "Prove that the `p(w)` also span `V_𝒜(λ)` over `𝒜`, by induction on `ℓ`"; Layer 3 "It is injective because, by induction on `ℓ`, `T^λ(ν)` has at most `rank V_𝒜(λ)_{|λ|−ν}` indecomposable projectives".
- C02 — repaired: 9.4 "are those of LocallyAnalyticRepresentationsOfLocalGroups §§4.2–4.3 for `GL_N`"; the contract for unwritten roadmaps keeps only block decompositions, the functors, Koszul gradings and `gl_{n|m}`.
- C03 — repaired: Layer 6 "the category of modules over the endomorphism algebra of a tilting generator … is `T^{τλ}`-mod (Webster, Cor. 6.19, from Thm. 6.14)"; S5.1–S5.2 are no longer cited anywhere.
- N01 (import of another roadmap's module) — repaired: the imports are `Mathlib` and two `TauCeti.*` modules; the carriers are local copies, each docstring naming its KLRAlgebras section.
- N02, N03 — not repaired: written again above as N01 and N02.

## Verified sound

| Statement | Instances tried | README / Lean side | Computed or source side | Result |
| --- | --- | --- | --- | --- |
| 0.1 spanning of the `p(w)` (changed) | `sl₂ (ω,ω)`, `u = F`; `u = F^(2)`; induction on degree of `u` | `u(x ⊗ v) = x ⊗ uv +` terms `u′x ⊗ u″v`, `u″` lower | `F(v⊗v) = v⊗Fv + q Fv⊗v`; `Δ(F^(2))`: `1⊗F^(2)`, `F⊗K⁻¹F`, `F^(2)⊗K⁻²`, coefficients in `𝒜` | holds |
| Layer 3 route to `η` (changed) | `(ω,ω)` weight 0; `(2ω)`, `ν = 2α` | surjection, then at most `rank V_𝒜(λ)_{|λ|−ν}` indecomposable projectives | rank 2, projectives `P(1,i,2)`, `P(1,2,i)`; rank 1, one projective `P(1,i^(2))`; Webster-KI lines 2495–2527 | holds |
| Layer 6 Ringel dual (changed) | definition before Thm. 6.14; text before Cor. 6.19 | filtration by `𝕊(P)`, `P` projective; `M^★` by `𝕊(Q)`; modules over `End` of a tilting generator | Webster-KI lines 3694–3697 and 3779–3786: same two conditions (`Q` arbitrary), same definition | holds |
| 9.4 category `O` supplier (changed) | LocallyAnalyticRepresentationsOfLocalGroups §§4.2, 4.3 on main; `GL_N` over `ℂ` | `O`, `O^𝔭`, generalized Verma modules, simples with weights in `ℤ^N` | §4.2 defines `O`, `O^p`, `O^p_alg` (abelian, noetherian, artinian); §4.3 `M_P(W)`, simples `L(λ)`, `λ ∈ X`; `X = ℤ^N` for `GL_N` | holds |
| Local copies of KLRAlgebras' definitions (new Lean) | field by field against KLRAlgebras' `Suggested.lean` on main | `SymmetrizedCartanMatrix`, `KLRParameters`, `Q`, `braidDefect`, `evalComm`, `height` | identical bodies; `IsHomogeneous` has `Enters` unfolded (`i ≠ j`, `p < −aᵢⱼ`, `q < −aⱼᵢ`): same predicate | holds |
| `CycRel`, `CyclotomicKLRAlgebra` (new Lean) | `ℓ = 0`: `red_dot`, `red_cross` vacuous, `pairQ = P.Q`; `ν = 0` | quotient of `T̃^∅(ν)` by `y₀^{Λ(i₀)} e(w)` | `StendhalRel` with no red letter is KLRAlgebras' `Rel` under `ν.support ⊕ Fin 0 ≃ ν.support`; `ν = 0`: no relation, `k` | holds |
| `nonempty_cyclotomicEquiv` (restated) | `ν = 0`; `ν = αᵢ` with `Λ(i) = 0`, `1`; one-tactic probes | `T^{(Λ)}(ν) ≅ R^Λ(ν)` | `k ≅ k`; `e(r,i) = σ²e(r,i) = 0` so `0 ≅ k[y]/(1)`; `k ≅ k[y]/(y)`; `AlgEquiv.refl`, `infer_instance`, `simp` all fail | holds; not padding |

The rows for the untouched statements stand as in the previous review, of `f8a6c66`.

- Source locators checked against the text: 4 in Webster-KI (arXiv:1309.3796v3): Lemma 4.37 and the proof of Thm. 4.38 (lines 2471–2527), the definition before Thm. 6.14 (line 3694), Cor. 6.19 (line 3782). Sampled targets touched by the change: 0.1 and 1.4; the rest of the sample stands as in the previous review.
- Library and supplier declarations opened: the eight KLRAlgebras definitions in `TauCetiRoadmap/KLRAlgebras/Suggested.lean` on main (`SymmetrizedCartanMatrix`, `KLRParameters`, `KLRParameters.IsHomogeneous`, `KLRParameters.Q`, `braidDefect`, `evalComm`, `height`, `CycRel` with `CyclotomicKLRAlgebra`). No declaration of this file has the fully qualified name of one of another roadmap.
- Cross-roadmap citations resolved in the changed passages: LocallyAnalyticRepresentationsOfLocalGroups §§4.2–4.3 (on main, earlier in the merge order), KLRAlgebras §§1.1, 6.2 and Conventions, StratifiedAlgebras S1.2, S1.3, S2.2, S2.3 (contract as shortened); all found.
- Dependency check: `depcheck: 51 roadmaps, 233 edges, 0 problem(s)`; no upward or cyclic supplier. The pull request changes nothing outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TensorProductAlgebrasAndKnotHomology/Suggested.lean` gives eight `sorry` warnings and nothing else; no `set_option`, no sorry'd data. Elaborated types of the changed declarations compared with the README: `KLRParameters.IsHomogeneous` does not carry `[DecidableEq ι]`, which its statement does not need; nothing else lost.
- Automatic checks: all passed at this head.
- The pull request's text: title and each sentence of the description read against the head (new roadmap; suppliers named, including LocallyAnalyticRepresentationsOfLocalGroups §§4.2–4.3; the unwritten roadmaps; imports; local copies; `R^Λ(ν)` as a quotient of `T̃^∅(ν)`): no sentence contradicted, no change left unstated.

Overlap check: read TwoKacMoodyAlgebras, KLRAlgebras (main and its open revision), EquivariantGlNLinkHomology, KhovanovArcAlgebras (open), KacMoodyPartII, DiagrammaticCoherence (main) as in the previous review, and LocallyAnalyticRepresentationsOfLocalGroups and StratifiedAlgebras for the changed passages. Owners: the KLR parameters, `Q`, `R(ν)`, `R^Λ(ν)`: KLRAlgebras (this file's copies are marked as copies and the contract says so); `O`, `O^𝔭` and their simple objects: LocallyAnalyticRepresentationsOfLocalGroups; tilting modules and the Ringel dual of `T^λ` over a general field: this roadmap, after Webster (StratifiedAlgebras S5.2 is no longer cited); the others as in the previous review. None is owned twice.

Source independence: changed passages only: 4 passages compared with 1 source (Webster-KI), none copied (the tilting definition shares its two conditions with the source, as the mathematics forces; longest shared run four words); largest share Webster-KI, about 130 of 194 locators; the change adds, removes and reorders no layer, so the contents were not compared again: independent, as in the previous review.

Research link: the headline targets are Webster's categorification of Reshetikhin–Turaev invariants (Webster, Mem. AMS 2017) and Losev–Webster's uniqueness theorem (Selecta 2015), used by Brundan–Losev–Webster (IMRN 2017) for super category `O` and by Mackaay–Webster (Adv. Math. 2018) to compare type A homologies; rests on the README's references and the texts read.

## Not verifiable

- Nothing in the changed passages. The items of the previous review stand (Lusztig's book, 27.3.1–27.3.2; the locators outside the sample; the comparison with the public formalization named under Provenance).

## Source issues

- none

(None found this round; the five reported by the review of `f8a6c66` are not repeated.)

## For the human reviewers

- Scope of supply: 9.4 and the symmetric-type item of Layer 10 rest on three roadmaps the README itself lists as not yet written (category `O` functors and Koszul grading, the Brundan–Kleshchev isomorphism, geometric KLR algebras); README, "From roadmaps not yet written".
- Licence: the Provenance section of the README names a public Apache-2.0 formalization, `apellis/categorification-lean`, with `Stendhal.TensorProductAlgebra`; `Suggested.lean` declares `TensorProductAlgebra` by a `RingQuot` presentation. The two were not compared.
