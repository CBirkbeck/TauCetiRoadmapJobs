# Review of ReductiveGroups (pull request #2450 at 2bc86d6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 333 changed lines since `c62fffa`. Checked: the new §3A.8 (homogeneous spaces `G/H` of affine groups as orbits in projective space) with its route, its six Checks and its Milne locators; the reworded passages on the pinned orbit library; §3A.2, which names the pinned declarations that realise it, with its restatement taken out of `Suggested.lean`; the Kostant toral scheme-point comparison in the contracts and §9B.0; and the citations of §3A.8 from §§7.1 and 7.3 and from Layer 7's Dependencies, as they now sit in the sections that main's reordering of Layer 7 introduced. The change itself is line for line the one the previous review accepted; only the surrounding text of Layer 7 moved. No finding: accepted, with two small corrections (one about untouched text, one about the description) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: Downstream consumers cites QuadraticFormsOverABase, which is neither on main nor in an open pull request

The paragraph on the classical-group consumers of §§9B.5–9B.7 (line 6997) reads "QuadraticFormsOverABase §§1.1–1.3, 2.1–2.2 and 3.1–3.3 (the half-discriminant, the unit criteria for nondegeneracy and the orthogonal group scheme of a form on `Rⁿ`, as in §9B.6)". A reader who looks for that roadmap finds none: no folder of that name is on main and no open pull request carries one. The pull request under review did not write this sentence. In a separate pull request, drop the clause, or name the roadmap on main that now states those objects.

## C02 — The description still presents the reordering of Layer 7 as a change waiting to merge

The description says that the reordering of Layer 7's sections "rewrites four passages of Layer 7 that this pull request also changes" and ends "Whichever of the two merges second is rebased onto the other, keeping §3A.8's citations in those passages and #4172's sections 7.1 and 7.2." That change is on main, and this head has merged it: the Borel item is §7.1, the parabolic item §7.3, and both, with the layer's Dependencies, cite §3A.8. A reader is told of a rebase still to come that has been done. Text that would be right: "Layer 7 is in main's sections: the *Needs:* line of §7.1, the representability sentence and the *Needs:* line of §7.3, and the layer's Dependencies cite §3A.8."

## N01 — The third input of §3A.8's reduction does not repeat that `k′/k` is finite and purely inseparable

The bullet (line 2344) reads alone as a statement about any `k′`; Milne's Lemma 7.21 assumes a finite purely inseparable extension, and the bullet relies on the `k′` of the first bullet. "for `k′/k` finite and purely inseparable" would make it readable alone.

## Previous findings

The previous report had no finding (R); its small correction and format note are accounted for here.

- C01 (untouched text, QuadraticFormsOverABase) — not repaired, and not this pull request's to repair: the sentence is unchanged. Written again as C01.
- N01 — not repaired: the third bullet of §3A.8's reduction is unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3A.8: line stabilizer `H` exists (Chevalley) | pinned `exists_finite_subcomodule_exteriorPower_line_stabilizer`; Milne Thm 4.27, p. 94 | Needs `I.toIdeal.FG` (`O(G)` Noetherian); gives rank-one `L ⊆ ⋀ⁿV`, `V ⊆ O(G)` finite, stabilizer on `A`-points for every `A`; field only | matches | none |
| §3A.8: fibres of the orbit map are left cosets of `H(A)` | `GL₂`, `m = e₁`, any `A` | `g·e₁ = (g₁₁, g₂₁) ∈ A·e₁` iff `g₂₁ = 0`; `det = g₁₁g₂₂` a unit, so `g₁₁` is. Stabilizer `B`, orbit `ℙ¹` | matches | none |
| §3A.8: immersion need not be closed | `𝔾_m`, `t·(x,y) = (x,ty)`, `m = (1,1)` | `(1,t) = u(1,1)` forces `u = t = 1`: trivial stabilizer; orbit `{[1:t]}` = `ℙ¹` minus two points, open, not closed | matches | none |
| §3A.8: nonreduced stabilizer | `t·(x,y) = (x,tᵖy)`, char `p` | Stabilizer `tᵖ = 1`, i.e. `μ_p`; `toOrbit` is `s ↦ tᵖ`, `k[t,t⁻¹]` free of rank `p` over `k[s,s⁻¹]`; differential `ptᵖ⁻¹ = 0` | matches | none |
| §3A.8: `G` not geometrically reduced | `μ_{p²}` on `k²`, `m = (1,1)` | `k[s] → k[t]/(t^{p²}−1)` onto, kernel `(s^{p²}−1) = ((s−1)^{p²})`; `O` a point of length `p²`; `toOrbit` an isomorphism | matches | none |
| §3A.8: `H = G` | `V = k`, `m = 1` | `ℙ(V) = Proj k[x] = Spec k`; stabilizer `G`; orbit one point | matches | none |
| §3A.8: rational points over a nonclosed field | `GL₂` on real binary quadratic forms, `m = x² + y²` | Orbit = disc `≠ 0` in `ℙ²`; `GL₂(ℝ)·[m]` = definite classes; `[x² − y²]` real, nondegenerate, not reached | matches | none |
| §3A.8: `O(1)` restricted to `O` ample | pinned `isRelativelyAmple_one_iff`, `eventually_isAmple_mul_pullback_pow`, `IsAmple.of_pow`, `isAmple_twistingSheaf` | With `a = 1`, `b = O(1)`: `O(n)` restricted ample for large `n`; `of_pow` needs `0 < n`, as does `isAmple_twistingSheaf` | route closes | none |
| §3A.8: reduction for nonreduced `G` | Milne 1.59, Lemmas 7.21–7.24, Props 5.25, 7.20 | 7.20 needs `X` separated: `ℙ(V)` is. `H′ = G′ ∩ H_{k′}` nilpotent in `H_{k′}`. Pinned factorization lemma needs `p` surjective, scheme-theoretically dominant, `i` immersion, `f` quasi-compact | matches | N01 |
| Contract: recognition of a scheme representing `G/N` | `fppfHomogeneousQuotientIsoPointsSheaf` | Hypotheses: right `N`-invariance, local surjectivity on fppf point sheaves, equal image ⇒ `g⁻¹g′ ∈ N(A)`; `R` any commutative ring | matches | none |
| Contract: which orbit theorems hold over every field | variable blocks of the orbit files | `[Field k]` only: orbit scheme, `toOrbit`, local closedness, boundary closed and dimension bound, `isProper_orbitToBase_iff`, `flat_toOrbit` with `GeometricallyReduced`; `[IsAlgClosed k]`: closed points, closed orbits | matches | none |
| §3A.2 and its *In Tau Ceti* line | `μ₃` on `𝔸¹` over `ℝ` at `1` | Orbit `{(t−1), (t²+t+1)}`, closed, open in its closure; both declarations in the `[Field k]` section | matches | none |
| Contracts and §9B.0: Kostant toral scheme points | `mapMulEquivOfPresentation`, `kostantToralGroupScheme_eq_hopfSpec` | `WithConv (H →ₐ[R] A) ≃* (Spec A ⟶ G.X)` given `G = hopfSpec H`; presentation is the quotient of `O(GLₙ)` over `ℤ` by the defining ideal | matches | none |
| §7.1: `G/B` complete, represented by §3A.8 | `GL₂/B`; Milne Thm 17.9, p. 354 | `ℙ¹`: quasi-projective, separated, complete; 17.9(a) completeness, (b) conjugacy by `G(k)` | matches | none |
| §7.3: parabolic iff `G/P` complete; `G/P` quasi-projective by §3A.8 | Milne Def 17.15, Thm 17.16, p. 356; Thm 7.18, p. 143 | 17.15 over any field, `P` a subgroup variety; 7.18: smooth affine `G`, separated quotient; §3A.8 gives quasi-projective, which implies separated | matches | none |
| Downstream consumers, QuadraticFormsOverABase clause (untouched) | main, the open heads | No such folder on either | dangling | C01 |

Downstream use: `GLₙ/H` with a `GLₙ`-equivariant immersion into a projective space and a `GLₙ`-linearized ample `O(1)` (QuasicoherentSheavesOnPrestacks §8.4, from its supplier contract), 5 clauses: `H` a closed subgroup cut out by a Hopf ideal → Layer 3 and the opening of §3A.8; the fppf quotient sheaf → `CommHopfAlgCat.fppfHomogeneousQuotient`; representability by a quasi-projective scheme → §3A.8, second bullet; equivariant immersion → §3A.8, third bullet with `representedQuotientModObj`; linearized ample `O(1)` → §3A.6 and §3A.8, third bullet.

- Source locators checked against the text: 16 in Milne's book (1.39 p. 18, 1.59 p. 23, 1.65 p. 26, 4.27 p. 94, 5.25 p. 105, 7.17–7.19 p. 143, 7.20–7.24 p. 144, 16.33 pp. 335–336, 17.6 p. 353, 17.9 and 17.10 p. 354, 17.15 and 17.16 p. 356), each at its printed page (running head; `milne` lines 1134, 1314, 1461, 4189, 4571, 6096–6156, 13793, 14503–14608), and 3 in Conrad–Feng (H.1.1 and H.1.2 p. 238, 12.3.1 p. 127; `conrad-feng` lines 10356, 10359, 5345). Of the seeded sample, §§7.1 and 7.3 fall in changed passages and were checked; §§1.1, 7.2, 7.4, 8.1 and 8.2 are untouched and unaffected.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, unchanged since the previous review): 33, all present under the cited names and files, with the stated field and reducedness hypotheses; `kostantToralSchemePointMulEquiv`, which the change stops citing, is not in the pinned library. Mathlib's `IsQuasiAffine.of_isImmersion` is in `Mathlib/AlgebraicGeometry/QuasiAffine.lean`.
- Cross-roadmap citations resolved: the consumer sentence on QuasicoherentSheavesOnPrestacks §8.4 against that folder at this head (its contract states the same five clauses); one untouched citation dangling (C01).
- Record: no heading, layer or item removed or retitled; §3A.2 keeps its statement and names the declarations. `Suggested.lean` loses `orbit_locallyClosed` only, which the pin proves; on main only this roadmap's own files name it. No declaration is added or restated, so the one-tactic probe had nothing to try.
- The pull request's text: the ReductiveGroups paragraph read against the diff and this head; one sentence out of date (C02), none contradicted otherwise.
- Overlap check: read GroupSchemesOverABase, FlagVarieties, ChevalleyGroups; shared object: representability of `G/H`, owned here for affine groups of finite type over a field (Layer 3 and §3A.8); GroupSchemesOverABase §4.1 cites this roadmap for the affine case and extends it, and FlagVarieties consumes the pinned orbit quotient. No cited id is dropped by an open pull request and this one drops none. Three open heads conflict with this README (#4396, #4628, #4629); the description's shared-folder order places this pull request among them.
- Dependency check: `depcheck: 27 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the pull request's three roadmap folders the diff against main is empty.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `Suggested.lean` gives 12 `sorry` warnings and nothing else; no `set_option`, no sorried data; the elaborated signatures show no lost binder.

Source independence: changed passages only; 11 passages compared with 2 sources (Milne's book and Conrad–Feng at the locators above) and with the docstrings of the pinned declarations, none shared beyond standard names; largest share milne, 78 of the README's locators of the form "Milne, <item> <number>"; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3A.8 is Chevalley's theorem on homogeneous spaces in the form of Milne 2017, Theorem 7.18 and Proposition 7.20, which QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero (2010). Resting on the README's downstream-consumer sentence and that roadmap's supplier contract.

## Not verifiable

- none

## Source issues

- **Misprint** in milne at Lemma 7.23, p. 144: the source says that if the quotient of `S` by the smaller relation is an algebraic scheme then so is a quotient written with `G`; it should be the quotient of `S` by `R`; affects nothing.

## For the human reviewers

- none
