# Review of ComplexManifolds (pull request #6292 at 08ac3b5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 93 changed lines since `c50442c`. The change is the new §1.6 (an injective holomorphic map between complex manifolds of the same finite dimension is a biholomorphism onto its open image) and the bookkeeping around it; the folder is the same as at the head the previous review read. I recomputed the statement, each step of the route and the three Checks on explicit maps, opened the twelve cited library declarations at the pins, and read PELModuliPartII §10.2(i), which uses §1.6 at its hypotheses. There are no findings and four small corrections, the same four as in the previous review, none repaired and none blocking; no format notes. One point is left to the human reviewers: §1.6 cites no source, so it was compared with no published proof.

## C01 — The last step of §1.6's route is Tau Ceti's `IsLocalDiffeomorph.diffeomorphOfInjective`; as written it rests on a corestriction that no cited declaration provides

The route ends by applying Mathlib's `IsLocalDiffeomorph.diffeomorphOfBijective` "to `f` with codomain `range f`" (README line 256). That needs the corestriction `M → range f` to be a local biholomorphism for the open-submanifold structure, and no name on the *Needs:* line gives it: `Mathlib/Geometry/Manifold/LocalDiffeomorph.lean` at the pin has `isOpen_range` and the open set `IsLocalDiffeomorph.image`, but no corestriction lemma.

The pinned Tau Ceti has the whole step: `IsLocalDiffeomorph.diffeomorphOfInjective` (`TauCeti/Geometry/Manifold/LocalDiffeomorph/Injective.lean`) takes a local diffeomorphism `hf` and `Function.Injective f` and returns a diffeomorphism from `M` onto `hf.image`, and `coe_diffeomorphOfInjective_apply` says it evaluates as `f` (signature elaborated with `#check`; no nonemptiness hypothesis). Naming it in the route, on the *Needs:* line and in the "Holomorphic maps" entry of the From Tau Ceti contract (line 1147) closes the step; `diffeomorphOfBijective` then serves only the clause on holomorphic bijections.

## C02 — §1.6 states a classical theorem of several complex variables and gives no source

A reader who wants the hypotheses under which the literature proves the theorem, or an implementer who wants a second proof, has nothing to open. The route is complete and I found it correct, so no stated result is unsupported; one reference with its theorem number, entered among the roadmap's sources, would be enough. The roadmap's one readable text, Demailly's *Complex Analytic and Differential Geometry*, does not contain the statement (searched for injective maps with Jacobians and for biholomorphisms).

## C03 — The description says §1.6 has "a proof route from Mathlib declarations", but the route also uses four Tau Ceti declarations

The route takes the case `n = 1` from `TauCeti.deriv_ne_zero_of_injOn`, analyticity from `DifferentiableOn.analyticOnNhd_of_finiteDimensional`, and the inverse function theorem from `MDifferentiableOn.isLocalDiffeomorphAt_of_bijective_mfderiv` and `MDifferentiable.isLocalDiffeomorph_of_bijective_mfderiv`; the From Tau Ceti contract gains an entry for them. The sentence would be right as "with a proof route from Mathlib and Tau Ceti declarations, which the supplier contracts list".

## C04 — `Suggested.lean` says every statable headline is proved at the pins and so "this file states no theorem", but §1.6 is statable and not proved there

The module docstring (lines 9–10) tells a reader that nothing in the roadmap is both statable and unproved. §1.6 is now exactly that: the pinned Tau Ceti has the one-variable case and the inverse function theorem, not the several-variable statement. It can be stated with Mathlib alone; this elaborates with the `sorry` warning only:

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

If §1.6 is one of the roadmap's headline theorems, the file would state it and the docstring name it; if it is not, the docstring would say that the README's remaining unproved targets are not headlines. Either is a small change.

## Previous findings

The previous review (of `c7f9a4f`) raised no finding. Its four small corrections are C01–C04 above; the folder has not changed since that head, and the description's sentence on §1.6 still reads "a proof route from Mathlib declarations", so none is repaired.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result | Change |
|---|---|---|---|---|
| §1.6 local: injective holomorphic `f` on open `U ⊆ ℂⁿ` has `det f′ ≠ 0` | `n = 0`; `n = 1`, `z²` on `ℂ`; `(z₁ + z₂², z₂)`; `(z₁, z₁z₂)`; `(z₁³, z₂)` | empty det `1`; `z²` two-to-one, `f′(0) = 0`; inverse `(w₁ − w₂², w₂)`, det `1`; det `z₁`, non-injective; det `3z₁²`, 3-to-1 | holds; each map with a zero of `J` is non-injective | none |
| Route, step 1: `f′(a) ≠ 0 ⇒ J(a) ≠ 0` | `g = (w₁, g₂)`, `n = 2`; `(z₁, z₁z₂)` at `(0, 1)` | `det g′ = ∂g₂/∂w₂`, the slice derivative; `J(a) = det g′(φ(a))·det φ′(a)`; there slice `w′ ↦ 0`, not injective | block-triangular identity right; injectivity used where needed | none |
| Route, step 2: least order `m`, `h`, `J = 0` on `{t = 0}` | `J = z₁` (`m = 1`, `h = J`); `J = 3z₁²` (`m = 2`, `h = 6z₁`); `1/J` bound | `∂h/∂z₁ = 1`, `6`; zeros of `J` = `{h = 0}`; no zero would give `|J(w′,0)| > δ` against `< δ` | maximum-modulus contradiction as claimed; `n − 1 ≥ 1` needed and present | none |
| §1.6 manifold form, bijection clause | `ℂ ↪ OnePoint ℂ`; `z ↦ 1/z` on `OnePoint ℂ`; `M = ∅`; discrete `ℂ × ℂ → ℂ²` | range `ℂ` open, biholomorphic onto it; biholomorphism; empty diffeomorphism; holomorphic bijection, finrank `1 ≠ 2`, not open | holds; equal finrank necessary | none |
| Check: `x ↦ x³` | `x = 0` | derivative `0`; cube-root quotient `h^(−2/3) → ∞` | true | none |
| Check: `z ↦ (z², z³)` | `z = 2`, `w = −2`; `z = 0` | `(4, 8) ≠ (4, −8)`; `z = z³/z²` recovers `z`; derivative `(0, 0)` at `0` | true; separates unequal dimensions | none |
| Check: `(z₁, z₁z₂)` | `(0, 5)`, `(0, 7)`; `(2, 3)` | both to `(0, 0)`; `(2, 6) ↦ (2, 3)` under inverse; derivative rows `(1, 0)`, `(z₂, 0)` at `z₁ = 0`: rank 1 | true | none |
| Route's last step (C01) | corestriction to `range f` | Mathlib: `image`, `isOpen_range` only; Tau Ceti: `diffeomorphOfInjective : M ≃ₘ hf.image` | provided by an uncited Tau Ceti declaration | C01 |
| Downstream consumer sentence (line 1022) | PELModuliPartII §10.2(i) at this head | lift `V′ → 𝒟_Φ`, both of dimension `n − 1`, injective, holomorphic / conclusion: biholomorphism onto an open subset | matches §1.6's hypotheses | none |
| Build guide and Milestone 1 Dependencies, "no other milestone" | §1.6 *Needs:* line | 8 Mathlib names, 4 Tau Ceti names, 0 sections of this or another roadmap | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (line 1022) | PELModuliPartII §10.2 | yes, at this head (its lines 2110, 2154, 2329, 2557) | yes: §10.2(i) takes from §1.6 that the injective lift is a biholomorphism onto an open subset | a consumer, not a supplier; §1.6 itself cites no other roadmap |

- Source locators: the diff adds none; the README flags none as unverified. The seeded sample (§§1.2, 1.4, 2.3, 2.4, 3.1, 3.4, 4.3, 6.1–6.4, 7.2–7.4, 7.6) lies wholly in untouched text the change does not affect and was not re-read.
- Library declarations opened at the pins, 13: the 8 Mathlib names (`Analysis/Calculus/MeanValue.lean`, `Analysis/Calculus/FDeriv/Analytic.lean`, `Analysis/Analytic/Uniqueness.lean`, `Analysis/Complex/AbsMax.lean`, `Geometry/Manifold/LocalDiffeomorph.lean`), the 4 Tau Ceti names in the three files the contract gives, and `IsLocalDiffeomorph.diffeomorphOfInjective`. Namespaces and hypotheses agree with the use (the maximum modulus principle asks `DiffContOnCl` on a bounded set, which the disc `|t| ≤ r` gives; the inverse function theorem asks boundaryless models).
- Downstream use: PELModuliPartII §10.2(i), "the lift is a biholomorphism of `V′` onto an open subset", 4 clauses: `V′` and `𝒟_Φ` complex manifolds → Mathlib `IsManifold 𝓘(ℂ, E)`; equal dimension `n − 1` → §1.6's finrank hypothesis; lift injective and holomorphic → PELModuliPartII §10.2(i); biholomorphism onto an open image → §1.6.
- The record: all 7 milestones of the README at the merge base are kept under their ids and titles; one item added (§1.6), none removed; no heading or tag altered.
- Dependency check: `depcheck: 29 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no output; it declares nothing, so there is no signature to compare and nothing for the one-tactic probe. The statement in C04 elaborates with the `sorry` warning only.
- Overlap leads: no dropped id, no id only a revision defines; the one other open pull request touching this folder merges cleanly with this one.
- Description: the table row and the two sentences on §1.6 read against the head; they agree except for C03.

Overlap check: read ComplexTori, ComplexKahlerGeometry, SmoothBundlesConnections; nothing shared. Searched main and the open heads for injective holomorphic maps in several variables: only the completed ConformalMapping states injectivity results, in one variable, and §1.6 uses that case through `TauCeti.deriv_ne_zero_of_injOn`; ComplexManifolds is the owner of the several-variable statement.

Source independence: changed passages only; §1.6 and the changed bookkeeping sentences cite no source, so 0 passages compared with 0 sources, none shared; largest share demailly-agbook, unchanged since the diff adds no locator; the diff adds, removes and reorders no layer, so contents were not compared again.

Research link: foundational infrastructure for complex manifolds; §1.6 is the step PELModuliPartII §10.2(i) uses for the complex boundary charts of toroidal compactifications of unitary Shimura varieties (Bruinier–Howard–Kudla–Rapoport–Yang 2020, as cited there). Rests on the README and on PELModuliPartII's README.

## Not verifiable

- A published statement or proof of §1.6: none is cited and none is in the texts readable here.
- The roadmap's textbook references other than Demailly: not legally readable here; none is cited in a changed passage.

Automatic checks set aside as false positives: the citation resolver's one lead, `MulAction.isManifold_quotient_of_contMDiffConstSMul` in the References entry for the mathlib4 pull request on quotients of manifolds (untouched text); it is a declaration of that external pull request, not of the pins, so it is expected not to resolve.

## Source issues

- none

## For the human reviewers

- Not tested: §1.6, the only changed passage with mathematical content, cites no source, and demailly-agbook does not contain its theorem; its statement and route were checked by computation only, against no published proof.
