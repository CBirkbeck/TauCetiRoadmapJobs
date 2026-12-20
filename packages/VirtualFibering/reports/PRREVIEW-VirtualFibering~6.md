# Review of VirtualFibering (pull request #7240 at b3d7122)
**Verdict:** needs changes

**Summary.** Changes are still needed: the two P2 findings of the previous review stand, because the only change since then is eight lines of the Downstream consumers list. The opening Summary still states the fibred-face description and the virtual depth-one theorem without the restrictions the layers carry (`T³` and `(S³, ∅)` refute them, by the roadmap's own Checks), and Tischler's theorem is still neither stated in `Suggested.lean` nor named there as not statable. The changed lines are accurate about TamenessAndTheCoveringTheorem; one of the deletions removes a use that VirtualPropertiesOfThreeManifoldGroups does make. There are five small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — Two headline statements of the Summary are false as written, each refuted by a Check of the roadmap

A reader who stops at the Summary takes away two theorems that the layers do not prove and that are false. This head leaves both sentences as they were.

- The third headline (lines 29–31) says the classes represented by nowhere-vanishing closed forms "fill the open cones over a symmetric union of top-dimensional faces of the unit ball of the Thurston norm (the fibred faces)". On `T³` the norm vanishes, the unit ball is all of `H¹` and has no face, while every nonzero class is represented by such a form; §3.3's Check "A kernel cone that is not convex" says "On `T³` the fibred cone is `H¹ ∖ {0}`". The same holds for `S¹ × D²`, `T² × [0, 1]` and the other manifolds of §2.5.
- The last headline (lines 43–45) says "A taut sutured manifold with RFRS fundamental group has a finite cover carrying a taut foliation of depth at most one". §6.2 (line 944) proves it for `R(γ) ≠ ∅`, and its Check "Empty `R(γ)`" gives `(S³, ∅)`: taut, with trivial and hence RFRS fundamental group, and no taut foliation.

Smallest change: in the third headline, "fill a symmetric union of top-dimensional Thurston cones (the fibred cones): the open cones over fibred faces of the unit ball of the Thurston norm, or, when the norm vanishes identically, all of `H¹(M; ℝ) ∖ {0}`"; in the last, "A connected taut sutured manifold `(M, γ)` with `R(γ) ≠ ∅` and RFRS fundamental group".

## R02 (P2) — Tischler's theorem, a headline, can be stated at the pins and is absent from `Suggested.lean`

The acceptance test omits one of the roadmap's named theorems (Summary, third headline; §3.3), and the module docstring's list of what is not statable (lines 27–33) does not mention it, so an implementer cannot tell whether the omission is intended. This head changes neither the file nor the docstring.

The pinned Tau Ceti has smooth forms and their closedness: `TauCeti.SmoothForm` (`TauCeti/Geometry/Manifold/DifferentialForm/Smooth.lean`) and `TauCeti.SmoothForm.IsClosed` (`TauCeti/Geometry/Manifold/DifferentialForm/Closed/Basic.lean`). Elaborated again at this head, the following gives `sorry` as its only warning:

```lean
import Mathlib
import TauCeti.Topology.MappingTorus.Basic
import TauCeti.Geometry.Manifold.DifferentialForm.Closed.Basic
open scoped Manifold ContDiff
open TauCeti
theorem tischler {N : Type} [TopologicalSpace N] [T2Space N] {n : ℕ}
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) N] [IsManifold (𝓡 n) ∞ N] [CompactSpace N]
    [Nonempty N] (w : SmoothForm (𝓡 n) N ℝ 1) (hclosed : w.IsClosed)
    (hne : ∀ x, w.val x ≠ 0) : FibersOverCircle N := by
  sorry
```

This is Tischler's own setting, a closed manifold. Repair: state it, and say in the docstring what of §§3.3–3.4 remains unstated and why (the boundary form needs the restriction of a form to `∂N`; the perturbation to rational periods and the set `Σ(M)` need the period homomorphism).

## Deferred findings

- D01 — stands

## C01 — The consumer list no longer names §6.1, which VirtualPropertiesOfThreeManifoldGroups uses

This head deletes "It may use §6.1 for the abundance of fibrations and §3.4 for `Σ¹`" from the first bullet of Downstream consumers (line 1024). Dropping `Σ¹` is right: that roadmap uses nothing of §3.4. But its §3.2 deduces, for closed hyperbolic manifolds, finite covers with at least `k` fibred faces, from its §0.12, whose second item is the many-fibred-faces theorem and which says of itself that it belongs to VirtualFibering, Layers 5 and 6. So §6.1 is a real use, not an optional one. Would read: "… `π₁` infinite and virtually RFRS, and from §6.1 the covers with many fibred faces."

## C02 — The second clause of Lemma 2.1 in §3.1 fails for one value of `k`

Unchanged at this head (lines 531–532): "there is `m` with `φ` subordinate to `mφ + ψ`, and then to `kφ + ψ` for all `k ≥ m`". With `x(φ) = 0`, a kernel of dimension at least two (`Σ₂ × S¹`) and `ψ = −5φ`, `m = 1` works but `5φ + ψ = 0`, to which nothing is subordinate. Would read: "there is `m` such that for every `k ≥ m` the class `kφ + ψ` is nonzero and `φ` is subordinate to it."

## C03 — The route for fibred cones over faces in §3.3 does not say why the hypotheses of the supplier sections it cites hold

Unchanged. Three clauses would do: a fibre with `χ < 0` is incompressible and `∂`-incompressible, its complement being a product (for SuturedManifoldsAndTautFoliations §6.2); a sphere or disc leaf of `ker ω` would make `M` a solid torus, where `x ≡ 0` (for its §6.3); the flow of a field `ξ` with `ω(ξ) = 1` gives a closed transversal through every leaf (tautness of the kernel foliation).

## C04 — The route of §6.3 is not Friedl–Kitayama's proof

Unchanged (line 995: "Route (Friedl–Kitayama, proof of Proposition 3.3(1))"). Their proof uses the equivariant sphere theorem and Gabai's results; the route written here gets irreducibility from `π₂ = 0` and the Poincaré conjecture. Would read "Route (after Friedl–Kitayama's proof, with irreducibility from the Poincaré conjecture in place of the equivariant sphere theorem)".

## C05 — `metadata.toml` lacks the core key

Unchanged: the file holds only `topic = "math.GT"`. A roadmap in topology is core and needs `core = true` on the next line; without it, workers that choose a roadmap for themselves pass this one over.

## N01 — §2.1 still cites no text for its two theorems

Ehresmann's theorem for a submersion to the circle on a manifold with boundary, and the dual surface lemma, carry only supplier citations.

## Previous findings

- R01 — not repaired: lines 29–31 and 43–45 are as before ("fill the open cones over a symmetric union of top-dimensional faces"; "A taut sutured manifold with RFRS fundamental group has a finite cover"). Written again as R01.
- R02 — not repaired: `Suggested.lean` is unchanged; no declaration and no docstring line names Tischler's theorem. Written again as R02.
- C01 — not repaired: "and then to `kφ + ψ` for all `k ≥ m`" (lines 531–532). Written again as C02.
- C02 — not repaired: the route of §3.3 is unchanged. Written again as C03.
- C03 — not repaired: "Route (Friedl–Kitayama, proof of Proposition 3.3(1))" (line 995). Written again as C04.
- C04 — not repaired: `metadata.toml` holds `topic = "math.GT"` alone. Written again as C05.
- N01 — not repaired: §2.1 unchanged. Written again as N01.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| Summary, fibred-face headline (R01) | `T³` | `x ≡ 0`, ball `= H¹`, no faces; classes with nowhere-zero forms `= H¹ ∖ {0}` | false as written → R01 |
| Summary, depth-one headline (R01) | `(S³, ∅)` | taut, `π₁ = 1` RFRS, no taut foliation; §6.2 assumes `R(γ) ≠ ∅` | false as written → R01 |
| Tischler in Lean (R02) | closed `N`, probe re-elaborated at this head | elaborates on `SmoothForm`, `IsClosed`, `FibersOverCircle`; one `sorry` warning | absent → R02 |
| §2.2 as cited by the new consumer bullet | Tameness §1.5 Lemma 5.6: `π₁(R) → π₁(X)` iso, `R` closed surface not a sphere | hypotheses of §2.2 met (`F` component of `∂W`, iso); annulus of index 3 in `∂(S¹ × D²)` excluded | bullet true ✓ |
| §2.3 as cited by the new consumer bullet | Tameness Conventions: `K ⊴ Γ₀` f.g., `Γ₀/K ≅ ℤ`, cusps removed | `ker φ = K` f.g. ⇒ fibration with `π₁(fibre) = K`; compact, irreducible | bullet true ✓ |
| §3.1 Lemma 2.1 second clause (C02) | `x(φ) = 0`, `dim V ≥ 2`, `ψ = −5φ` | `m = 1` works, `k = 5` gives `0` | C02 |

The rows for the untouched statements stand as in the previous review, of `7dc3c3e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | TamenessAndTheCoveringTheorem (consumer; cites §§2.2, 2.3 here) | #7244 head | yes | its §1.5 Needs and its Conventions; its supplier list names both sections |
| Downstream consumers | VirtualPropertiesOfThreeManifoldGroups (consumer) | #7251 head | partly | its §0.12 restates §§5.4 and 6.1 as belonging here; §6.1 no longer named (C01) |
| Downstream consumers | GeometricTopology §7.4 | main | yes | unchanged line |

- Changed passages read: the 8 changed lines (Downstream consumers, lines 1020–1029); no section, target, source or Lean statement is added or changed.
- Cross-roadmap citations resolved for the change: 3 (table above), TamenessAndTheCoveringTheorem and VirtualPropertiesOfThreeManifoldGroups at their open heads.
- Library declarations opened at the pin: `TauCeti.SmoothForm`, `TauCeti.SmoothForm.IsClosed`, `TauCeti.FibersOverCircle` (through the probe of R02).
- Automatic checks rerun: the dependency check gives `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`, no UPWARD or CYCLE line. The section check reports 36 lines, all citations of suppliers that are open pull requests, and no cycle. No file outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else.
- The pull request's title and description: no sentence is contradicted by this head; the consumer list is not part of what they describe.

Overlap check: read TamenessAndTheCoveringTheorem, VirtualPropertiesOfThreeManifoldGroups, SuturedManifoldsAndTautFoliations (open); the rest as in the previous review. The product theorem and Stallings' theorem: this roadmap (TamenessAndTheCoveringTheorem's scope says so and cites §§2.2, 2.3). Agol's criterion and many fibred faces: this roadmap (VirtualPropertiesOfThreeManifoldGroups §0.12 states them as belonging here, this roadmap being a pull request). Tischler's theorem: this roadmap, attribution elsewhere deferred (D01).

Source independence: changed passages only: 2 sentences of the consumer list, which cite no source and share no wording with one; the arrangement was not compared again, no layer being added, removed or reordered. Largest share as before, Bieri–Neumann–Strebel, about 19 of 75 locators.

Research link: Agol's criterion (Agol 2008, Theorem 5.1) is the fibering half of the virtual Haken theorem (Agol 2013, Theorem 9.2), which VirtualPropertiesOfThreeManifoldGroups assembles from §5.4; §3.4 is Bieri–Neumann–Strebel 1987, Theorem E and Corollary F. Rests on the README's overview and Downstream consumers and on Aschenbrenner–Friedl–Wilton (G.20), read.

Scope: mainstream mathematics — Bieri–Neumann–Strebel, Invent. Math. 90 (1987) (GDZ scan, running head read); Agol, J. Topol. 1 (2008) and Friedl–Kitayama, Enseign. Math. 60 (2014) (arXiv texts read; venues from Crossref in the previous round); Aschenbrenner–Friedl–Wilton, EMS 2015. No cited work is the pull request author's.

## Not verifiable

- As in the previous review (Thurston 1986, Tischler 1970, Long–Reid, Tollefson–Wang, Hempel, Stallings 1962: no open copy); none bears on the changed lines.

Automatic checks set aside as false positives: the section check reports 36 citations of six roadmaps as naming no roadmap, because those suppliers are open pull requests that the checked tree does not contain, although the description lists each under "Depends on"; the citation resolver reports `IsRFRS.exists_surjective_int` as found nowhere, although `Suggested.lean` declares it; the signature extract flags four declarations as having dropped an orientability binder, which is present as `TauCeti.Orientable`.

## Source issues

- none

## For the human reviewers

- none
