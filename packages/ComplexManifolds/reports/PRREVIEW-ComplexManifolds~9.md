# Review of ComplexManifolds (pull request #6292 at c7f9a4f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 93 changed lines since `c50442c`. The change adds §1.6, which says that an injective holomorphic map between complex manifolds of the same finite dimension is a biholomorphism onto its open image, and updates the bookkeeping around it. I checked the statement and every step of the induction-and-hypersurface route on explicit maps and found them correct; the twelve library declarations it cites exist at the pins with hypotheses that cover the use; and PELModuliPartII §10.2(i) uses §1.6 at its hypotheses. There are no findings, four small corrections and no format notes. The small corrections are: Tau Ceti's `IsLocalDiffeomorph.diffeomorphOfInjective` already provides the route's last step; §1.6 gives no source; one sentence of the description is inaccurate; and `Suggested.lean` says nothing about §1.6, which is statable. The human reviewers should know that the changed passage was not compared with any published proof.

## C01 — The last step of §1.6's route is Tau Ceti's `IsLocalDiffeomorph.diffeomorphOfInjective`. As written, the step rests on a codomain restriction that no cited declaration provides

The route ends by applying Mathlib's `IsLocalDiffeomorph.diffeomorphOfBijective` "to `f` with codomain `range f`" (README line 255). For that, the corestriction `M → range f` must itself be a local biholomorphism. Neither the *Needs:* line nor Mathlib at the pin gives this: `Mathlib/Geometry/Manifold/LocalDiffeomorph.lean` has only the open set `IsLocalDiffeomorph.image`, and no lemma that corestricts a local diffeomorphism.

The pinned Tau Ceti already has the whole step. `IsLocalDiffeomorph.diffeomorphOfInjective` (`TauCeti/Geometry/Manifold/LocalDiffeomorph/Injective.lean`) turns an injective local diffeomorphism into a diffeomorphism `M ≃ hf.image`, and `coe_diffeomorphOfInjective_apply` says that it evaluates as `f`. It needs no nonemptiness hypothesis; I confirmed its signature with `#check`. Citing it in the route, in the *Needs:* line and in the From Tau Ceti contract (line 1147) closes the step. `diffeomorphOfBijective` is then needed only for the clause about holomorphic bijections.

## C02 — §1.6 states a classical theorem of several complex variables but gives no source

A reader who wants to see the hypotheses under which the literature proves this theorem has nothing to open. The same goes for an implementer looking for a second proof. The route is complete and correct, so no stated result is unsupported, and the description says that no source was consulted. One reference with its theorem number, recorded among the roadmap's sources, would be enough. The roadmap's one readable text, Demailly's *Complex Analytic and Differential Geometry*, does not contain the statement: I searched it for injective maps, Jacobians and biholomorphisms.

## C03 — The description says §1.6 has "a proof route from Mathlib declarations", but the route also rests on four Tau Ceti declarations

At this head the route uses `TauCeti.deriv_ne_zero_of_injOn` for the case `n = 1`, `DifferentiableOn.analyticOnNhd_of_finiteDimensional`, and both forms of the holomorphic inverse function theorem. The From Tau Ceti contract also gains a "Holomorphic maps" entry. The sentence would be correct as: "with a proof route from Mathlib and Tau Ceti declarations, which the supplier contracts list".

## C04 — `Suggested.lean` says that this file "states no theorem" because every statable headline is proved at the pins, but §1.6 is statable and the pins do not prove it

The module docstring (lines 9–10) tells a reader that nothing left in the roadmap is both statable and unproved. §1.6 is now exactly that. Neither Mathlib nor Tau Ceti has the several-variable statement (searched by object: injectivity together with a derivative or determinant over `ℂ`). It can be stated with `import Mathlib` alone, and the statement below elaborates with only the `sorry` warning:

```lean
theorem injective_holomorphic {E F M N : Type*}
    [NormedAddCommGroup E] [NormedSpace ℂ E] [FiniteDimensional ℂ E]
    [NormedAddCommGroup F] [NormedSpace ℂ F] [FiniteDimensional ℂ F]
    [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℂ, E) ∞ M]
    [TopologicalSpace N] [ChartedSpace F N] [IsManifold 𝓘(ℂ, F) ∞ N]
    (hdim : Module.finrank ℂ E = Module.finrank ℂ F) {f : M → N}
    (hf : ContMDiff 𝓘(ℂ, E) 𝓘(ℂ, F) ∞ f) (hinj : Function.Injective f) :
    ∃ h : IsOpen (Set.range f), ∃ Φ : Diffeomorph 𝓘(ℂ, E) 𝓘(ℂ, F) M
      (⟨Set.range f, h⟩ : TopologicalSpace.Opens N) ∞, ∀ x, (Φ x : N) = f x := by
  sorry
```

If §1.6 counts among the roadmap's headline theorems, the file would state it and the docstring would name it. If it does not, the docstring could say that the README's remaining unproved targets are not headlines. Either is a one-line change.

## Previous findings

The previous review of this folder (of `3b21fc4`, on another pull request) raised no finding, so nothing here needed repair. Its carried question, about SmoothBundlesConnections §B2.1 over a complex base, concerns untouched text and is listed under Not verifiable.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
|---|---|---|---|---|
| §1.6 local: injective holomorphic `f` on open `U ⊆ ℂⁿ` has `det f′ ≠ 0` | `n = 0`; `(z₁+z₂², z₂)`; `(z₁, z₁z₂)`; `(z₁, z₂³)` | empty determinant `1`; inverse `(w₁−w₂², w₂)`, det `1` / non-injective, det `z₁` / 3-to-1, det `3z₂²` | holds; every map with a zero of `J` is non-injective | none |
| Route, first step: `f′(a) ≠ 0 ⇒ J(a) ≠ 0` by slices | `(z₁, z₁z₂)` at `a = (0,1)` | `f′(a)` rows `(1,0),(1,0)`, nonzero; `J(a) = 0`; slice at `c = 0` is `w′ ↦ 0`, not injective | injectivity used exactly where needed | none |
| Route, second step: least-order zero, `h`, `J = 0` on `{t = 0}` | `J = z₁` (`m = 1`, `h = J`); `J = 3z₁²` from `(z₁³, z₂)` (`m = 2`, `h = 6z₁`) | `∂h/∂z₁ = 1`, resp. `6`; zero set `{z₁ = 0} = {h = 0}`; `f(0, z₂) = (0, 0)` in first | straightening and constancy as claimed | none |
| §1.6 manifold form and its bijection clause | `z ↦ 1/z` on `OnePoint ℂ`; `ℂ ↪ OnePoint ℂ`; identity from `ℂ_discrete × ℂ` to `ℂ²`; `M = ∅` | biholomorphism / open range `ℂ` / holomorphic bijection, not biholomorphic, finrank `1 ≠ 2` / empty diffeomorphism | holds; equal finrank is necessary | none |
| Check: `x ↦ x³` | `x = 0` | derivative `3·0² = 0`; cube-root difference quotient `h^(−2/3) → ∞` | true | none |
| Check: `z ↦ (z², z³)` | `z = 2, w = −2`; `z = 0` | `(4, 8) ≠ (4, −8)`; derivative `(0, 0)` at `0` | true | none |
| Check: `(z₁, z₁z₂)` | `(0,5)`, `(0,7)`; `(2,3)` | both map to `(0,0)`; inverse sends `(2,6)` to `(2,3)`; derivative rows `(1,0),(z₂,0)`, rank 1 | true | none |
| Route's last step (C01) | corestriction to `range f` | Mathlib: only `IsLocalDiffeomorph.image`; Tau Ceti: `diffeomorphOfInjective : M ≃ hf.image`, no nonemptiness | step provided by Tau Ceti, not by cited names | C01 |
| Downstream consumer sentence | PELModuliPartII §10.2(i) at this head | lift `V′ → 𝒟_Φ`, both of dimension `n − 1`, injective, holomorphic; conclusion: biholomorphic onto open | matches §1.6's hypotheses | none |
| Build guide and Milestone 1 Dependencies: "no other milestone" | §1.6 *Needs:* | 8 Mathlib names, 4 Tau Ceti names, no section of this roadmap | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (line 1022) | PELModuliPartII §10.2 | yes, at this head (its lines 2110, 2329, 2557) | yes: §10.2(i) takes from §1.6 that the injective lift is biholomorphic onto an open subset | consumer, not supplier; §1.6 cites no other roadmap |

- Source locators: §1.6 adds none. Demailly's book, the roadmap's only readable text, was searched for the theorem and does not contain it. The seeded sample (§§1.2, 1.4, 1.5, 2.4, 3.1, 3.2, 3.4, 4.3, 4.4, 5.2, 6.3, 6.6, 7.1, 7.3, 7.5) lies in untouched text that the change does not affect, so it was not re-checked. The README flags no locator as unverified.
- Library declarations: all 12 that §1.6 cites resolve at the pins, with the files that the contracts name. Ten were elaborated with `#check`. The two inverse-function theorems (`TauCeti/Geometry/Manifold/Complex/InverseFunction.lean`, whose object file is not built) were read at the source: they need boundaryless models, a finite-dimensional source and `IsManifold _ 1`, all of which §1.6 has. I also opened `IsLocalDiffeomorph.diffeomorphOfInjective`, `IsLocalDiffeomorphAt.of_comp_left` and `TauCeti.isLocalDiffeomorph_subtype_val`.
- Downstream use: PELModuliPartII §10.2(i), "the lift is a biholomorphism of `V′` onto an open subset", has 4 clauses. Complex manifolds `V′` and `𝒟_Φ` → Mathlib `IsManifold 𝓘(ℂ, E) ∞` (PELModuliPartII's construction). Equal dimension `n − 1` → §1.6's finrank hypothesis. Injective holomorphic lift → PELModuliPartII §10.2(i). Biholomorphism onto an open image → §1.6, through Tau Ceti `MDifferentiable.isLocalDiffeomorph_of_bijective_mfderiv` and `IsLocalDiffeomorph.diffeomorphOfInjective`.
- Cross-roadmap: the overlap leads list no dropped id and no id that only a revision defines. The meta pull request that also changes this roadmap merges cleanly with this one.
- The record: the head keeps all 7 milestones of the README at the merge base under their ids, none retitled. One item (§1.6) is added, with one *Needs:* line, and none is removed.
- Dependency check: `depcheck: 27 roadmaps, 114 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with exit code 0 and no output. It declares nothing, so there were no signatures to compare and nothing for the one-tactic probe. The Lean statement of §1.6 given in C04 elaborates.
- The description was read in full. The pull request's current head on GitHub has the same `TauCetiRoadmap/ComplexManifolds/` as `c7f9a4f`. The table row, the §1.6 note and the open-points line ("no source was opened") agree with the head, except for C03.

Overlap check: read ComplexTori, ComplexKahlerGeometry and SmoothBundlesConnections; nothing shared. ComplexKahlerGeometry §1.2 cites Tau Ceti's implicit-function theorem, not injectivity. I searched by object for injective holomorphic maps in several variables on main and at the 320 open heads, and no other roadmap states them; the completed ConformalMapping roadmap owns the one-variable case, which §1.6 uses through `TauCeti.deriv_ne_zero_of_injOn`. ComplexManifolds is the owner.

Source independence: changed passages only. §1.6 (statement, route, three Checks) and the four changed bookkeeping sentences cite no source, so 0 passages could be compared with a source, and none shares wording with one. The largest share is still demailly-agbook, 4 of 15 locators, since the diff adds no locator. The diff adds, removes and reorders no layer, so the arrangement was not compared again (previous result: independent).

Research link: foundational infrastructure for complex manifolds. §1.6 is the step that PELModuliPartII §10.2(i) uses to identify complex boundary charts of toroidal compactifications of unitary Shimura varieties (Bruinier–Howard–Kudla–Rapoport–Yang 2020, cited there as BHKRY20, Propositions 3.3.3 and 3.5.1). The other milestones serve ComplexKahlerGeometry, ComplexTori and FuchsianOrbifolds. This rests on the README and on PELModuliPartII's README.

## Not verifiable

- A published statement of §1.6: none is cited, and none is readable here.
- The seven textbooks (Kobayashi–Nomizu, Huybrechts, Bott–Tu, Forster, Lee, Bourbaki, Steenrod): not legally readable here. None is cited in a changed passage.
- Carried from earlier reviews, untouched text: whether SmoothBundlesConnections §B2.1 intends its tensor and exterior-power carriers over a complex base, as the contract of this roadmap assumes.

Automatic checks set aside as false positives: the citation resolver's one lead, `MulAction.isManifold_quotient_of_contMDiffConstSMul` in the References entry for mathlib4#40727 (untouched text). It is a declaration of that external pull request's file (mathlib4-pr-40727, line 155), not of the pins, so it is expected not to resolve there.

## Source issues

- none

## For the human reviewers

- Not tested: §1.6, the only changed passage with mathematical content, cites no source, and the roadmap's only readable text (demailly-agbook) does not contain its theorem. So its statement and route were compared with no published proof, for wording or otherwise.
