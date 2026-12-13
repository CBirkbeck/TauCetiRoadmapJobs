# Review of AdditivePolynomialsAndWoundUnipotentGroups (pull request #5442 at cd5c015)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 208 changed lines since `eb02585`. Every added or changed passage was read (the four new sections 3.8 and 6.7–6.9, the new route of 9.2, the example moved to 5.1, the *Needs:* and Dependencies lines, the supplier contracts, the one changed Lean line), with its sources, its supplier sections on main and its library declarations at the pins. One finding: 6.9 states the existence and behaviour of maximal tori for every smooth connected group scheme of finite type, while its three locators and its suppliers cover affine groups only. Sections 3.8, 6.7, 6.8 and the separability route of 9.2 are correct as stated, and no supplier gap remains. There is one small correction and one format note; nothing is left for a human to decide.

## R01 (P2) — 6.9 drops the hypothesis "affine" that all three of its locators carry, and nothing it cites reaches a non-affine group

Section 6.9 (line 1359) takes "a smooth connected group scheme of finite type over `k`" and names affine groups only as the case where the pinned `TauCeti.HopfIdeal.exists_isMaximalTorus` applies, so it claims the existence of a geometrically maximal `k`-torus, its maximality after every field extension, and the image statement for groups that need not be affine. Mil15 states that after its p. 161 all algebraic groups are affine (Mil15 line 485), and Theorem 18.65, Prop. 18.66 and Prop. 18.24 (Mil15 lines 13408, 13411, 12896) lie after it; the proof of 18.66 uses that `(G/T)_(k̄)` with no nontrivial torus is unipotent, which fails for an abelian variety. The *Needs:* line cites ReductiveGroups Layers 3, 4 and §7.1, which are about finite-type affine groups in the Hopf-algebra models, and no route is given. For a non-affine group over an imperfect field the existence statement needs a further argument (the torus of `G_(k̄)` must descend through a purely inseparable extension without Chevalley's theorem over `k`), so an implementer has neither a source nor a supplier for the part of the statement that is new. The text of this section on `main` (the supplier contract it replaces) said "smooth connected affine".

Both uses, the second bullet of 6.6 and 8.3, are about `k`-groups, which the Conventions make affine. The smallest change: write "Let `G` be a smooth connected affine group scheme of finite type over `k`" (as 6.8 does), and drop "for affine `G`" after the Tau Ceti declaration. If the non-affine statement is wanted, it needs its own locator and route, and suppliers that state the non-affine theory.

## C01 — The one locator for the existence theorem of 6.9 contains no proof

"Prove that `G` has a `k`-torus `T` with `T_(k̄)` maximal in `G_(k̄)` (Mil15, Theorem 18.65)" (line 1361) is the deepest statement of the four new sections and has no route; at that locator Mil15 gives two lines saying the nilpotent case follows from its 17.55 and that the general case is "to be included", with a pointer to Springer 1998, 13.3.6 (Mil15 lines 13409–13410). A reader who opens the locator finds the statement only. Either add Mil15's own pointer as an attribution, in the form the README uses for texts cited by locator only, or add a sentence of route (the nilpotent case, then induction through the centraliser of a torus, with Mil15 17.55 and 18.64).

## N01 — The example moved into 5.1 still cites its own section

At line 916, "Rosenlicht's group (5.1)" stands inside 5.1. "(the first Check below)" would say where the group is defined.

## Previous findings

- The previous report (of `7f3a1a6`) had no finding. Its small correction C01 (five supplier gaps inherited from main) is repaired: the README has no `gap:` token and no "must provide" line. `gap:generated-subgroup` is 3.8, `gap:maximal-smooth-subgroup` is 6.7, `gap:radicals-separable` is 6.8, `gap:maximal-tori-arbitrary-field` is 6.9 (R01 above concerns its generality), and `gap:completion-separable` is the route of 9.2 through GlobalFields §1.6 and two Mathlib and one Tau Ceti declaration. Its N01 is not repaired and stands as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 3.8, first bullet: `H` = reduced closure of `∪ Im f_n`, smallest, smooth, base change, connected | empty family; `t ∈ 𝔾_m(k)` of infinite order; `Spec k[t]/(tᵖ) ⊂ 𝔾_a`; `1 ∈ 𝔾_a(k)` | `X⁰` = point, `H = 1`; `∪ Im f_n = t^ℤ`, closure `𝔾_m`; non-reduced source gives `α_p`, not smooth; `{0,…,p−1}` = `ℤ/p`, not connected | holds; both Checks true | none |
| 3.8, base change of `H` when no single `f_n` is dominant | `t ∈ 𝔾_m`: every `Im f_n` finite | `O(H) → ∏_n O(Xⁿ)` injective; `(∏ A_n) ⊗ K → ∏ (A_n ⊗ K)` injective, so `H_K` reduced and equal to the closure over `K` | holds without a dominant `f_n` | none |
| 3.8, second bullet: `f_n` surjective for large `n` | route recomputed; empty family; `Spec k → t`; `Spec k ⊔ Spec k → 1, t` | `P̄·Y ⊆ P̄` by maximal dimension, `P⁻¹ ⊆ P̄`, chains of components give `f_i(X_i) ⊆ P̄`; `P·P = H`, so `n ≥ 4m`; empty: `Xⁿ = ∅`, `H = 1`; images `{t^(n−2j)}` (`n+1` points) and `{t^m : ❘m❘ ≤ n}` (`2n+1` points) | holds; each hypothesis needed | none |
| 3.8 as used by 8.2 (commutator map) | `G × G → G`, `G` smooth connected | source geometrically connected, `(1,1) ↦ 1`: second bullet applies | covered | none |
| 6.7: `G^sm` exists, commutes with separable `K/k` | `G = {xᵖ = t·yᵖ}` over `𝔽_p(t)`; `K = k(t^(1/p))`; `K/k` finite separable | `xᵖ − t·yᵖ` irreducible, `G(k_s) = 0`, `G^sm = 1`; over `K`: `(x − sy)ᵖ = 0`, largest smooth subgroup the line, of dimension 1 ≠ 0; finite separable: `S = Spec K₀` | holds; separability needed | none |
| 6.7 route: reduced closure `Z` of `G(k)`, `k = k_s` | regular `k`-point; base change `Z_K` | residue field `k`, regular ⇒ smooth; `Z` reduced with dense smooth locus ⇒ `Z_K` is R0 and S1, reduced; `Z × Z` reduced ⇒ subgroup | correct | none |
| 6.8: `R_u,k(G)_K = R_u,K(G_K)`, `K/k` separable | `G = Res_(k′/k) 𝔾_m`, `K = k′` (inseparable, control); spreading over `S′` | `R_u,k = 1`, `R_u,k′ = 𝔾_a^(p−1)`: fails, as Con15 says; fibres at `k_s`-points lie in `R_u,k(G)_(k_s)`, `𝒩` reduced with dense `k_s`-points ⇒ `N₀ ⊆ R_u,k(G)_(K₀)` | holds for separable; not circular | none |
| 6.9 for affine `G` | `G = 1`; `G` unipotent; `G = Res_(k′/k) 𝔾_m` | `T = 1`; `T = 1`, `G_(k̄)` has no torus; `T = 𝔾_m`, `T_(k̄)` maximal (dimension 1) | agrees with Mil15 18.65, 18.66, 18.24 | none |
| 6.9 for non-affine `G` | `G` an abelian variety; the step of Mil15 18.66 | `T = 1` and `G/T = G` has no torus, yet `G_(k̄)` is not unipotent: the cited proof does not apply | unsupported by the locators | R01 |
| 9.2 route: `K_v/K` separable | fg `K`-subalgebras of `K̄`; hypotheses of the three declarations | each is a finite field extension `L`; `K_v ⊗ L` reduced (GlobalFields §1.6) ⇒ `K_v ⊗ K̄` reduced ⇒ geometrically reduced ⇔ `IsTranscendentalSeparable` | correct; §1.6 is proved without it | none |
| 9.2, negative control for reducedness | `L = K^(1/p)`, `K_v ⊗ L = K_v[X]/(Xᵖ − u)` | `u ∉ K_vᵖ` since `[K_v : K_vᵖ] = p` with basis powers of a uniformizer of `K`: a field, reduced | consistent with §1.6 | none |
| 5.1, moved bullet: a smooth connected subgroup of a group with (S) need not have (S) | Rosenlicht's group in `𝔾_a²` | `𝔾_a²` has (S); the subgroup has (W) by 3.6 and is nontrivial, so not (S); 5.1 now lists 3.6 among its needs | holds; no cycle 4.1 → 5.1 | none |
| `IsAdditivePolynomial` with `MvPolynomial.aeval` | `f = X`, `f = X²` over `ℤ` | `X ↦ X_l + X_r` both sides; `(X_l + X_r)² ≠ X_l² + X_r²` | same predicate as with `bind₁`; elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.8 | ReductiveGroups Layers 0 and 3 | yes, on main ("Layer 0: the functor of points and the three-way dictionary", "Layer 3: subgroups, quotients, components") | yes: base change, closed subgroups, images | — |
| 4.1 | ReductiveGroups Layers 3 and 5 | yes, on main ("Layer 3: subgroups, quotients, components", "Layer 5: solvable and unipotent groups; the unipotent radical") | yes: images of homomorphisms (Layer 3); a unipotent group has a central normal series with quotients subgroups of `𝔾_a` (Layer 5) | citation unchanged; the change only removes the bullet on Rosenlicht's group and its need of 5.1 |
| 5.1 | ReductiveGroups Layer 3; AnabelianGeometryAndNonabelianChabauty, Layer 2, 'Unipotent groups and their homogeneous quotients in characteristic zero', (a) | yes, on main | yes; citations unchanged | — |
| 4.5, 5.3, 5.6 | SchemeAndStackFoundations §0.11, §1.24, §2.11; ReductiveGroups Layer 5 | yes, on main | yes; unchanged | — |
| 6.1, 6.3 | ReductiveGroups Layers 3 and 5; SchemeAndStackFoundations §0.11, §1.24 | yes, on main | yes; unchanged | the largest smooth subgroup is now 6.7 |
| 6.2, 6.4 | ReductiveGroups Layer 5; GroupSchemesOverABase §4.6 | yes, on main | yes; unchanged | — |
| 6.6 | ReductiveGroups Layers 4, 5 ('Radical descent and quotient comparison'), 9D, 'Native unipotent radical'; SchemeAndStackFoundations §1.15 | yes, on main | yes: Layer 5 and §9D.9 give the separable algebraic case | the general case is now 6.8 |
| 6.7 | SchemeAndStackFoundations §§0.9, 0.11, 1.24 | yes, on main ("0.9 Limits of schemes, Noetherian approximation and spreading out") | yes: spreading out, Galois descent of closed subschemes | — |
| 6.8 | ReductiveGroups Layer 5; SchemeAndStackFoundations §0.9 | yes, on main | yes: the inclusion for every extension, equality for separable algebraic ones | — |
| 6.9 | ReductiveGroups Layers 3, 4 and §7.1 | yes, on main ("7.1 Borel subgroups and maximal tori") | for affine groups only | R01 |
| 8.2, 8.3 | ReductiveGroups Layers 4, 5 and 7; SchemeAndStackFoundations §1.15, §2.11; AnabelianGeometryAndNonabelianChabauty, Layer 2, (a) | yes, on main | yes; unchanged | — |
| 9.2 | GlobalFields §2.1, §1.6 | yes, on main ("1.6 Finite extensions", third bullet) | yes: `L ⊗_K K_v` reduced for every finite `L/K`, separable or not | — |

- Source locators checked against the text: 8. Mil15 Prop. 2.24–2.29 (lines 1879–1962), Theorem 18.65 and Prop. 18.66 (lines 13408–13422), Prop. 18.24 (line 12896), and its convention on affine groups (line 485); Con15, the paragraph before Cor. 3.12 (lines 838–846); Oes84, VI 2.1 and its proof (lines 2093–2101, printed p. 64). Of the sampled targets, 4.5, 5.1, 5.6, 6.1, 6.2, 6.5, 6.6, 6.7 and 9.2 lie in changed text; the others are untouched.
- Library declarations opened at the pin: 6. `AlgebraicGeometry.smooth_of_grpObj` (`Mathlib/AlgebraicGeometry/Group/Smooth.lean`), `IsReduced.tensorProduct_of_flat_of_forall_fg` (`Mathlib/RingTheory/Flat/Basic.lean`), `Algebra.isGeometricallyReduced_field_iff` (`Mathlib/RingTheory/Nilpotent/GeometricallyReduced.lean`), `TauCeti.isGeometricallyReduced_iff_isTranscendentalSeparable` (`TauCeti/FieldTheory/Separable/GeometricallyReduced.lean`), `TauCeti.HopfIdeal.exists_isMaximalTorus` (`TauCeti/Algebra/AlgebraicGroup/Torus/Existence.lean`), `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections` (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean`); each states what the README says of it.
- Cross-roadmap citations resolved on main: 16 section or layer headings in 5 roadmaps (table above).
- The record: the README at the merge base and the head have the same 9 layers; no heading is removed or retitled, four are added (3.8, 6.7, 6.8, 6.9); the one item that moves (the example of 4.1) stands in 5.1 with its text.
- Ownership: the four objects of the new sections were searched for in the roadmaps on main and at the open heads; no other roadmap states them. The pull request changes nothing outside the nine roadmap folders it names.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else. Automatic checks: all passed at this head; the only note is the bare `import Mathlib`.
- The pull request's text: the title and the description's paragraphs on this roadmap (the example moved from 4.1 to 5.1, `MvPolynomial.aeval`, the density of separable points, the separability of `K_v/K`, the four new sections, "the README has no supplier gap") agree with the head.

Downstream use: Oesterlé's criterion of 9.2 (for a smooth unipotent `G` over a global function field `K`: (W) ⇔ `G(K_v)` compact for some `v` ⇔ for every `v`), 4 clauses: `K_v` a local field → GlobalFields §2.1; `K_v/K` separable → GlobalFields §1.6 with the two Mathlib and one Tau Ceti declarations of its *Needs:*; (W) under separable extension → 6.3; compactness over a local field → 9.1.

Overlap check: read ReductiveGroups, GroupSchemesOverABase, ReductiveGroupsPartIII; the four new sections name the layers of the first two where they would belong, and neither states them; nothing shared.

Source independence: changed passages only; 7 passages (the two bullets of 3.8, the routes of 6.7, 6.8 and 9.2, the statement of 6.9, the new Mathlib contract entries) compared with 3 sources (Mil15, Con15, Oes84), none shared; the arrangement was not compared, since the change adds, removes or reorders no layer. CGP15 is cited by locator only and was not read.

Research link: Layers 3–6 are the Rosenlicht–Tits theory of wound unipotent groups as in Oesterlé (1984) and Conrad (2015); Layer 9's compactness results feed Conrad's finiteness theorems over function fields (2012); Rosengarten (2023) builds on it. Rests on the README's summary and sources; Con15 and Oes84 were read.

## Not verifiable

- CGP15, Appendix C and Prop. 1.1.9(1) (6.7, 6.8): cited as attributions, the text is not available to read; the statements were checked by their routes and, for 6.8, against Con15's sentence before Cor. 3.12.

## Source issues

- **Error** in Mil15 at the proof of Proposition 2.24, printed p. 46: the source says the product map from the n-fold power of the source is dominant onto the generated subgroup once n is large; it should be that only the union over all n is dense (a point of infinite order in the multiplicative group gives finite images for every n); affects the proof.
- **Gap** in Mil15 at Theorem 18.65, printed p. 329: the source says the existence of a geometrically maximal torus follows in the nilpotent case from its 17.55 and defers the general case to a later version; it should be a proof, for which it points to Springer 1998, 13.3.6; affects the proof.

## For the human reviewers

- none
