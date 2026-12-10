# Review of ReductiveGroups (pull request #2450 at 595adc5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 333 changed lines since `8d192db`. Checked: the new §3A.8 (homogeneous spaces `G/H` of affine groups as orbits in projective space) with its route, its six Checks and its Milne locators; the reworded passages on the pinned orbit library; §3A.2, which now names the pinned declarations that realise it, with its restatement taken out of `Suggested.lean`; the Kostant toral scheme-point comparison in the contracts and §9B.0; the citations of §3A.8 from Layer 7; and the description against this head. Both small corrections of the previous review are repaired. No finding: accepted, with one small correction (about untouched text) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: Downstream consumers cites QuadraticFormsOverABase, which is neither on main nor in an open pull request

The paragraph on the classical-group consumers of §§9B.5–9B.7 (line 6974) reads "QuadraticFormsOverABase §§1.1–1.3, 2.1–2.2 and 3.1–3.3 (the half-discriminant, the unit criteria for nondegeneracy and the orthogonal group scheme of a form on `Rⁿ`, as in §9B.6)". A reader who looks for that roadmap finds none: no folder of that name is on main, no open pull request carries one, and the pull request that proposed it (#1930) was closed unmerged on 2026-11-20. The pull request under review did not write this sentence. In a separate pull request, drop the clause, or name the roadmap on main that now states those objects.

## N01 — The third input of §3A.8's reduction does not repeat that `k′/k` is finite and purely inseparable

The bullet (line 2340) reads alone as a statement about any `k′`; Milne's Lemma 7.21 assumes a finite purely inseparable extension, and the bullet relies on the `k′` of the first bullet. "for `k′/k` finite and purely inseparable" would make it readable alone.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired. The scope sentence now ends "3A.2 is the item this local closedness realises"; Layer 3A's introduction lists "the reduced locally closed subscheme on an orbit over an arbitrary field (§3A.2)" as the target; §3A.2 reads "The same statement holds over every field `k`", carries the line "*In Tau Ceti:* `TauCeti.SchemeAction.isLocallyClosed_orbit`, `TauCeti.SchemeAction.isOpen_orbitClosure_preimage_orbit`" and says `orbitBaseChangeIso` "compares it under every extension of fields"; `StructureAcceptance.orbit_locallyClosed` is gone from `Suggested.lean`, whose docstring lists the theorem among those the pinned library proves, over every field.
- C02 — repaired. The contracts and §9B.0 now cite `TauCeti.CommHopfAlgCat.mapMulEquivOfPresentation` at the presentation `TauCeti.UniversalEnvelopingAlgebra.kostantToralGroupScheme_eq_hopfSpec`; both are in the pinned library, with the stated source and target.
- N01 — not repaired: the third bullet of §3A.8's reduction is unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3A.8: line stabilizer `H` exists (Chevalley) | pinned `exists_finite_subcomodule_exteriorPower_line_stabilizer`; Milne Thm 4.27 | Needs `I.toIdeal.FG` (holds: `O(G)` Noetherian); gives line in `⋀ⁿV`, `V ⊆ O(G)` finite, stabilizer on `A`-points for every `A` | matches | none |
| §3A.8: fibres of the orbit map are left cosets of `H(A)` | `GL₂`, `m = e₁`, `A` any | `g·e₁ = (g₁₁, g₂₁) ∈ A·e₁` iff `g₂₁ = 0`; then `g₁₁` a unit as `det = g₁₁g₂₂`. Stabilizer `B`, orbit `ℙ¹` | matches | none |
| §3A.8: `G/H ≅` points of `O`, immersion need not be closed | `𝔾_m`, `t·(x,y) = (x,ty)`, `m = (1,1)` | `(1,t) ∝ (1,1)` iff `t = 1`: stabilizer trivial; orbit `{[1:t]}` = `ℙ¹` minus 2 points, open, not closed | matches | none |
| §3A.8: nonreduced stabilizer | `t·(x,y) = (x,tᵖy)`, char `p` | Stabilizer `tᵖ = 1` = `μ_p`; `toOrbit` is `k[s,s⁻¹] → k[t,t⁻¹]`, `s ↦ tᵖ`, free of rank `p`; differential `ptᵖ⁻¹ = 0` | matches | none |
| §3A.8: `G` not geometrically reduced | `μ_{p²}` on `k²`, `m = (1,1)` | `k[s] → k[t]/(t^{p²}−1)` onto, kernel `((s−1)^{p²})`; `O` a fat point of length `p²`; `toOrbit` iso, so flat although `flat_toOrbit` needs `GeometricallyReduced` | matches | none |
| §3A.8: `H = G` | `V = k`, `m = 1` | `ℙ(V) = Proj k[x] = Spec k`; stabilizer `G`; orbit one point | matches | none |
| §3A.8: rational points over a nonclosed field | `GL₂` on real binary quadratic forms, `m = x² + y²` | Orbit = disc `≠ 0` in `ℙ²`; `GL₂(ℝ)·[m]` = definite classes; `[x² − y²]` real, nondegenerate, not reached | matches | none |
| §3A.8: `O(1)` restricted to `O` ample | pinned `isRelativelyAmple_one_iff`, `eventually_isAmple_mul_pullback_pow`, `IsAmple.of_pow`, `isAmple_twistingSheaf` | With `a = 1`, `b = O(1)`: `O(n)` restricted ample for large `n`; `of_pow` needs `0 < n`, available from "eventually"; `isAmple_twistingSheaf` needs `0 < n`, a finite module | route closes | none |
| §3A.8: reduction for nonreduced `G` | Milne 1.59, Lemmas 7.21–7.24, Props 5.25, 7.20 | 7.20 needs `X` separated: `ℙ(V)` is. `locallyClosedImageIsoOfFactorization` needs `p` surjective, scheme-theoretically dominant, `i` an immersion, `f` quasi-compact: `q` faithfully flat gives both | matches | N01 |
| Contract: `exists_fppfHomogeneousQuotient_iso_projectiveOrbitPoints` over closed `k`, reduced `G` | variable block of Quotient.lean | `[IsAlgClosed k] [Algebra.FiniteType k H] [IsReduced H]` | matches | none |
| Contract: recognition of a scheme representing `G/N`, any commutative ring | `fppfHomogeneousQuotientIsoPointsSheaf` | Hypotheses: right `N`-invariance, local surjectivity on fppf point sheaves, equal image ⇒ `g⁻¹g′ ∈ N(A)`; `R` any commutative ring | matches | none |
| §3A.2 and its *In Tau Ceti* line | `μ₃` on `𝔸¹` over `ℝ` at `1`; pinned section `Field` of LocallyClosed.lean | Orbit `{(t−1), (t²+t+1)}`, closed, open in its closure; both declarations under `[Field k]` with locally finite type and compact `G`, `X` | matches | none |
| Contracts and §9B.0: Kostant toral scheme points | `mapMulEquivOfPresentation`, `kostantToralGroupScheme_eq_hopfSpec` | `WithConv (H →ₐ[R] A) ≃* (Spec A ⟶ G.X)` given `G = hopfSpec H`; the presentation holds for the quotient of `O(GLₙ)` over `ℤ` by the defining ideal; `A : Type` since `R = ℤ` | matches | none |
| Layer 7: `G/B`, `G/P` quasi-projective, hence separated, by §3A.8 | `GL₂/B` | `ℙ¹`: quasi-projective, separated, complete | matches | none |
| Downstream consumers, QuadraticFormsOverABase clause (untouched) | main, the open heads | No such folder; its pull request closed unmerged | dangling | C01 |

Downstream use: `GLₙ/H` with a `GLₙ`-equivariant immersion into a projective space and a `GLₙ`-linearized ample `O(1)` (QuasicoherentSheavesOnPrestacks §8.4, from its supplier contract), 5 clauses: `H` a closed subgroup cut out by a Hopf ideal → Layer 3 and the opening of §3A.8; the fppf quotient sheaf → `CommHopfAlgCat.fppfHomogeneousQuotient`; representability by a quasi-projective scheme → §3A.8, second bullet; equivariant immersion → §3A.8, third bullet with `representedQuotientModObj`; linearized ample `O(1)` → §3A.6 and §3A.8, third bullet.

- Source locators checked against the text: 12 in Milne's book (1.39 p. 18, 1.59 p. 23, 1.65 pp. 26–27, 4.27 p. 94, 5.25 p. 105, 7.17, 7.18 and 7.19 p. 143, 7.20, 7.21, 7.22–7.23 and 7.24 p. 144), each at its printed page (file page minus 12), with hypotheses. The seeded targets §§1.1, 8.1 and 8.2 lie outside the changed and affected passages.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 26, all present under the cited names and files, among them the two new ones of §3A.2 and §9B.0, the Chevalley and coset theorems, the recognition theorem, the three ampleness lemmas, `flat_toOrbit` (`[GeometricallyReduced G.hom]`) and Mathlib's `IsQuasiAffine.of_isImmersion`.
- Cross-roadmap citations resolved: the new consumer sentence on QuasicoherentSheavesOnPrestacks §8.4 against that folder at this head (its contract states the same five clauses); one untouched citation found dangling (C01).
- Record: no heading, layer or item removed or retitled; §3A.2 keeps its statement and names the declarations. `Suggested.lean` loses `orbit_locallyClosed` only, which the pin proves; no roadmap cites that name.
- The pull request's text: the ReductiveGroups paragraph read against the diff and this head; no sentence contradicted. The four Layer 7 passages it says #4172 rewrites are in that head's README (§§7.1 and 7.2 there).
- Overlap check: read GroupSchemesOverABase, FlagVarieties, ClassicalGroupsPartII, NilpotentOrbits, ChevalleyGroups; shared object: representability of `G/H`, owned here for affine groups of finite type over a field (§3A.8). No cited id is dropped by an open pull request and this one drops none. Of the nine open heads that change this README, #4186, #4189 and #4349 carry the same file as #4355, and #4628 the same as #4396; the description's shared-folder order names #4172, #4355, #4396, #3027 and #4629. This head merges with main without conflict.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the pull request's three roadmap folders the diff against main is empty.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `Suggested.lean` gives 12 `sorry` warnings and nothing else; no `set_option`, no sorried data; the elaborated signatures show no lost binder.

Source independence: changed passages only; 8 passages compared with 2 texts (Milne's book at the 12 locators above, and the docstrings of the pinned Tau Ceti declarations), none shared beyond standard names and declaration names; largest share milne, 99 of the README's locators that name an author in parentheses; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3A.8 is Chevalley's theorem on homogeneous spaces in the form of Milne 2017, Theorem 7.18 and Proposition 7.20, which QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero (2010). Resting on the README's downstream-consumer sentence and that roadmap's supplier contract.

## Not verifiable

- none

## Source issues

- **Misprint** in milne at Lemma 7.23, p. 144: the source says that if the quotient of `S` by the smaller relation is an algebraic scheme then so is a quotient written with `G`; it should be the quotient of `S` by `R`; affects nothing.

## For the human reviewers

- none
