# Review of HermitianFormsAndLattices (pull request #3027 at f9436a3)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `61d121e`. The change is one substitution, made in all 19 places: the citation of the section on unitary groups of Hermitian spaces in ReductiveGroups follows it from §9D.1 to §9D.10, the number it has at this head now that §§9D.1–9D.9 are the sections ReductiveGroups has on main; §9D.10 states every clause the citing passages use. No finding and no small correction; two format notes carried from the previous review, not blocking. The human reviewers' decision on published theorems still applies to 3.4 and 5.3; nothing else is left for a human.

## N01 — 6.5 says only the case `k + 2 ≤ n` is also had as an identity of measures; the anisotropic case `k = n − 1` is had in that form too

Carried; the passage is unchanged (line 4005). "both also as identities of measures" would say so; the sentence is true as it stands.

## N02 — The list of supplier sections in the scope paragraph is out of order

Carried; the passage is unchanged. In "Consumed, not restated" (line 4331) the list reads "2.9.2, 2.9.3, 2.9.3a and 2.12.1–2.12.2, 2.12.3, 2.12.4, 2.9.6": an "and" in the middle and §2.9.6 after §2.12.4. "2.9.2, 2.9.3, 2.9.3a, 2.9.6, 2.12.1–2.12.4, 2a.1–2a.5" would read in order. Every id in it exists.

## Questions for the author

- 6.5, "for `k = n − 1` when `V` is anisotropic, with `Φ_∞` a Schwartz function" (carried, passage unchanged): where does the formal proof state this case for Schwartz functions, and without hypotheses? The measure identity found at an earlier review (`swMeas_lt`, `swMeas_edge_aniso`) is stated under two named statements (`OneVecBinary`, `OneVecBinaryMass`), and I did not find where they are supplied.

## Previous findings

- The previous report had no finding (R) and no small correction.
- N01 — not repaired: 6.5 still reads "the case `k + 2 ≤ n` also as an identity of measures"; written again as N01 (a format note; the sentence is true).
- N02 — not repaired: the scope paragraph still reads "2.9.3a and 2.12.1–2.12.2, 2.12.3, 2.12.4, 2.9.6"; written again as N02.
- The question on the description is settled: the description, read in full this time, names ReductiveGroups §9D.10, GeometryOfNumbersAndQuadraticArithmetic §2.12 (2.12.1–2.12.4), the new supplier PotentialAutomorphyDworkMotivesPartII §0.7 for 1.5, and the forms 3.4 and 5.3 now state.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (Tamagawa measure of `U(V)`) | ReductiveGroups §9D.10 | yes, at this head (last unit of its Layer 9D, after §9D.9) | yes: `X*(U(V)) = X*(U(1)) ≅ ℤ`, the nontrivial element of `Gal(K/k)` acting by `−1`, for `n ≥ 1` | the convention treats `n = 0` apart, as §9D.10's Check does |
| Conventions (which statements are the roadmap's own) | ReductiveGroups §9D.10 | yes | yes: names the section whose clauses 0.2 does not restate | bookkeeping sentence |
| 0.2 | ReductiveGroups §9D.10 | yes | yes: connected reductive, form of `GL_n` split by `K`, `SU(V)` simply connected form of `SL_n`, `det` smooth surjective with kernel `SU(V)`; separable quadratic field extension, Hermitian or skew-Hermitian | 0.2 treats `E = F × F` itself, which §9D.10 does not cover; same Platonov–Rapinchuk–Rapinchuk locator in both |
| Layer 0 Dependencies | ReductiveGroups Layer 6 and §9D.10 | yes | yes, as for 0.2 | |
| 2.5 (d) and its `*Needs:*` | ReductiveGroups §9D.10 | yes | yes: `SU(V)` is a simply connected semisimple form of `SL_n`, hence absolutely almost simple for `n ≥ 2` | used for both strong-approximation clauses |
| Layer 2 Dependencies | ReductiveGroups §9D.10 | yes | yes, as for 2.5 | |
| 6.0b route and `*Needs:*` | ReductiveGroups §9D.10 | yes | yes: character modules `ℤ` with action `−1` in dimension `≥ 1`; reductivity, giving `det Ad = 1` | the route keeps `dim x^⊥, dim W_0 ≥ 1`, matching `n ≥ 1` |
| 6.5 route and `*Needs:*` | ReductiveGroups §9D.10 | yes | yes: reductivity and equal character modules for `dim W ≥ 1` | |
| Layer 6 Dependencies | ReductiveGroups §9D.10 (6.0b, 6.5) | yes | yes, as above | |
| Scope and ownership (two sentences); supplier contract "From TauCetiRoadmap.ReductiveGroups" | ReductiveGroups §9D.10 | yes | yes: the contract's description (unitary group of a nondegenerate Hermitian space, reductive structure, `det`, character module) is what §9D.10 states | no citation of §9D.1 as the unitary-group section remains in the folder |
| 2.5 (d) route and `*Needs:*` | AdelicAlgebraicGroups §4.2 | yes, at this head (*strong-approximation-sufficiency*) | yes: `G` connected, absolutely almost simple, simply connected over a number field, `S` finite containing the archimedean places, `G_S` noncompact; strong approximation with respect to `S` | covers (d) only for `S ⊇ ∞`; 2.5 says so and takes the other `S` from the next row |
| 2.5 (d), its `*Corollary of:*` line | AdelicAlgebraicGroups §4.2a | yes, at this head (*strong-approximation-any-places*) | yes: any nonempty finite `S`, archimedean or not, with `G_S` noncompact; `G(F)·G_S` dense in `G(𝔸_F)` | the case `S = {v}` finite that 2.5's third Check needs for a totally definite `V`; `n ≥ 2` kept for almost simplicity |
| 2.5 (e) route and `*Needs:*` | GlobalNumberFields Layer 1 | yes, on main (completed roadmap) | yes: weak approximation in the mixed form, the diagonal image of `K` dense in a finite product of finite and infinite completions; `TauCeti.GlobalNumberFields.weakApproximation_denseRange` is in the pinned Tau Ceti (`NumberTheory/NumberField/Global/Approximation/Weak.lean`) | (e) uses only prescribed signs at the real places, a special case |
| 6.0b statement, route and `*Needs:*` | AdelicAlgebraicGroups §§2.2, 2.4 | yes, at this head | yes: §2.2 *quotient-measure* (invariant measure on a coset space) and unimodularity from finite covolume; §2.4 *convergence-factors* from the character module, Tamagawa measure and Tamagawa number of a connected reductive group | 6.0b's factors `L_v(1, η_v)` and coefficient `L(1, η)` are §2.4's for the character module `ℤ` with action `−1` |
| 6.0b route and `*Needs:*` | OrbitMeasuresOnAdelicGroups §2.6 (*homogeneous-gauge-measure*) | yes, at this head | yes: (i) the quotient form `ω_G/ω_H`, (iii) the quotient of `τ_G` by `τ_H` as a restricted product, under injective restriction of characters with finite cokernel, (iv) the fibre form of a morphism `Φ : A → B` | 6.0b applies (iii), (iv) with `A = V'`, `B = F`, `Φ = q_h`; the character hypothesis of (iii) holds since both modules are `ℤ` with action `−1` |
| 6.0b (a), route and `*Needs:*` | OrbitMeasuresOnAdelicGroups §3.4a (*tamagawa-number-unipotent-radical*) | yes, at this head | yes: for `H = M ⋉ N` it defines `τ(H)` and states `τ(H) = τ(M)`; `H(𝔸)` is unimodular when `M` has no nontrivial `F`-rational character | used for `U(W_0) ⋉ N`, `N` the Heisenberg group; `U(W_0)` has no nontrivial `F`-rational character |
| 6.5 statement, route and `*Needs:*` | AdelicAlgebraicGroups §§2.2, 2.4 | yes, at this head | yes: §2.2 the quotient measure on `H(𝔸)\G(𝔸)` and on `[G]`; §2.4 the Tamagawa measure with convergence factors | for `k ≤ n − 1` the stabilizer `U(W)` has `dim W ≥ 1`, so both Tamagawa measures carry the same factors |
| 6.5 route and `*Needs:*` | OrbitMeasuresOnAdelicGroups §2.6 (*homogeneous-gauge-measure*) | yes, at this head | yes: (iii), (iv) as in the 6.0b row | applied with `A = V^k`, `B = Herm_k`, `Φ : X ↦ T_X` |
| 6.5 statement and `*Needs:*` | AnalyticNumberTheoryPartII §§5.3g, 5.3h | yes, on main (bold labels in its Layer 5) | yes: §5.3g local characters, self-dual measures and Fourier inversion on a space with a nondegenerate pairing; §5.3h the adelic Schwartz–Bruhat space `S(V_𝔸)`, including functions that are not finite sums of products at several archimedean places, and Poisson summation | 6.5 takes `Φ_∞` Schwartz on `(V ⊗_F F_∞)^k`, as §5.3h's archimedean factor allows |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| ReductiveGroups §9D.10 as cited in the Conventions and 6.0b: `X*(U(V)) ≅ ℤ`, Galois acting by `−1` | `n = 1`, `K = ℚ(i)`; `n = 0`; ReductiveGroups §9D.1 at this head | `U(1)_K = {(z, z⁻¹)}`, the swap sends `z ↦ z⁻¹`: action `−1`; `τ(U(1)) = |H¹(ℤ/2, ℤ_sign)| = 2 = (4/π)·π·2/4` of Layer 6's example. `n = 0`: trivial group, module `0`, excluded on both sides. §9D.1 is now "Groups of multiplicative type over a base": the old number would cite the wrong section | agrees | none |
| 2.5 (d): `SU(V)` absolutely almost simple for `n ≥ 2` from §9D.10 | `n = 1`, `n = 2` | `n = 1`: `SU(V)` trivial (§9D.10's Check), so the clause rightly needs `n ≥ 2`; `n = 2`: form of `SL₂`, type `A₁`, simple | agrees | none |
| 6.0b: `G`, `U(x^⊥)` unimodular because reductive (§9D.10) | `U(1)`; `GL_n` after base change | `U(1)` commutative: `Ad` trivial, `det Ad = 1`; `GL_n`: `det Ad(g) = (det g)^n (det g)^{−n} = 1` | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `61d121e`.

- Source locators checked against the text: none; the change alters no source locator. The seeded sample falls in changed passages only at 2.5 and 6.5, where the changed words are the section number of ReductiveGroups; the Rapinchuk locator of 2.5 (Theorem 2.3, p. 12) is untouched.
- Library declarations opened at the pin: none; the change names none.
- Cross-roadmap citations resolved at this head: ReductiveGroups §9D.10 (19 occurrences, 17 passages); ReductiveGroups §§9D.1–9D.9 read by heading, to confirm that §9D.1 is now another section and that main's numbering is kept.
- Record comparison: no layer or heading removed, retitled or added since the previous review; against the merge base, 0 headings removed, 1 supplier heading added, 0 Lean declarations removed, added or restated.
- Changes outside the folder against the base: all in roadmap folders that are the pull request's own (ReductiveGroups among them, where §9D.10 is a supplier addition at the end of Layer 9D); none elsewhere.
- Automatic checks: every check passed. Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: two `sorry` warnings (lines 66 and 113), nothing else; the file is unchanged since the previous review.
- The pull request's text: read in full; it names ReductiveGroups §9D.10 and says nothing this head contradicts.
- Overlap check: read OrbitMeasuresOnAdelicGroups, ThetaLiftsForDefiniteUnitaryGroups, GeometryOfNumbersAndQuadraticArithmetic; ownership as in the previous review (the general Hermitian theory with GeometryOfNumbersAndQuadraticArithmetic, cited here; quotient measures with OrbitMeasuresOnAdelicGroups; ThetaLiftsForDefiniteUnitaryGroups only consumes); the change touches none of it. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; the 19 changed passages are one section number each and were compared with 1 text (ReductiveGroups §9D.10), no wording shared; largest share Kirschmer, 39 citations in the layers; contents not compared, because the change adds, removes or reorders no layer.

Research link: Layers 5–7 are the Hermitian mass formula, local densities and Siegel's main theorem (Shimura 1964, 1997; Gan–Hanke–Yu 2001; Weil 1965; Braun 1941), used by the family's theta lifts on definite unitary groups in the formal proof of GRH for Dirichlet L-functions; rests on the README's overview and labels and on Kirschmer 2016, Chapter 4.

## Not verifiable

- 6.5: that the formal proof has the anisotropic case `k = n − 1` for Schwartz `Φ_∞` unconditionally (carried; the passage is unchanged).

## Source issues

- none

## For the human reviewers

- The decision on published theorems in the general roadmaps was applied: 3.4's criterion for every `n` and 5.3's clauses (a)–(c) are cited from GeometryOfNumbersAndQuadraticArithmetic §§2a.3 and 2.4.7, which state them in full; the change since the previous review does not touch them.
