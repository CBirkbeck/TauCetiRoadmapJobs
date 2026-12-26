# Review of SchemeAndStackFoundations (pull request #8015 at 82de2f5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `d6212b7`. The one added section, §2.26 (universe invariance of sheaf cohomology), was checked against the previous review's findings, the pinned Mathlib and Tau Ceti, the sections it needs, the consumer that cites it and the supplier-addition rules. The previous finding is repaired (the site's morphism sets now lie in universe `u`), and so are the corrections on the inverse-image comparison, the second Check and the Needs line; no finding remains. Accepted, with one small correction (a step the route skips on a site without a terminal object) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — On a site without a terminal object the route does not yet give the vanishing of `Hⁱ(C, I↑)` that its δ-functor step uses

The route (lines 6724–6727) says the lift `I↑` of an injective sheaf "has vanishing higher Čech cohomology on those coverings, hence is acyclic by the Čech-to-cohomology spectral sequence of §2.2", and then that both sides are universal δ-functors. The second step needs `Extⁱ(ℤ, I↑) = 0`, Mathlib's `Sheaf.H` being `Ext` from the constant sheaf. §2.2's spectral sequence gives `Hⁱ(V, I↑) = 0` over each object `V`, which is the global statement only when the site has a terminal object, as the small étale site does. The hypothesis of §2.26 admits sites that have none: for a `u`-small group `Γ` as a one-object category with the trivial topology, sheaves are `Γ`-modules, every covering is trivial, so the Čech statement is empty, while `Hⁱ(Γ, I↑) = 0` is the whole content. The statement is true there (the bar complex commutes with the lift), so only the route is short.

One sentence closes it: the constant sheaf `ℤ`, like every sheaf with values in `u`, has a left resolution by `u`-small direct sums of the free sheaves `ℤ[U]` on objects of the dense subsite; `Extⁱ(ℤ[U], I↑) = Hⁱ(U, I↑) = 0` for `i > 0` by the Čech step; so `Extⁱ(ℤ, I↑)` is the cohomology of the lift of `Hom(P_•, I)`, which vanishes in positive degrees because `I` is injective.

## N01 — The second Check uses §2.11, which the Needs line does not list

The Kummer sequence of the Check at line 6746 is §2.11's, and the Needs line (line 6733) lists §§2.1, 2.2 and 2.5. §2.11 is earlier in the layer and does not need §2.26, so it could be listed, or a sentence outside the Needs line could say that it is used by the Check only, as Layer 4's Dependencies do for the same section.

## Previous findings

- R01 — repaired: "Let `C` be a site whose morphism sets lie in universe `u` and whose topology has a dense subsite that is essentially `u`-small, as for the small étale site of a scheme `X : Scheme.{u}`"; the route now derives the `u`-indexed refinement from it.
- C01 — repaired: "the map `f⁻¹(G↑) → (f⁻¹G)↑` adjoint to the lift of the unit `G → f_* f⁻¹ G` is an isomorphism, natural in `G`", with the compatibility of the maps of constant sheaves and the square through that isomorphism.
- C02 — repaired: the Check is now `Spec ℝ` with the Kummer connecting map of `−1`, and names a natural family that fails it.
- C03 — not repaired: deferred (D01)
- N01 — repaired: the Needs line names `Sheaf.isGrothendieckAbelian_of_essentiallySmall`, `Scheme.AffineEtale` and `exactAt_cechComplexFunctor_obj_obj_of_injective`.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| *H_ulift_iso*, degree 0 (Check 1) | one-point site, `G = ℤ` | `H⁰(G) = ℤ`, `H⁰(G↑) = ULift ℤ`; zero map not bijective | holds; Check discriminates | none |
| *H_ulift_iso* with δ (Check 2) | `(Spec ℝ)_ét`, `μ_2 → 𝔾_m → 𝔾_m` | `H¹(μ_2) = ℝ^×/ℝ^{×2} = ℤ/2` both sides (`H¹(𝔾_m) = 0`); `δ(−1) ≠ 0`; "lift, then zero" family gives `0` | Check true and can fail | none |
| hypothesis, repaired | `C = {P, X}`, `Hom(P, X) = S` not `u`-small | excluded by "morphism sets lie in `u`"; with it, index `Σ_U Hom(U, X)` over a `u`-small skeleton is `u`-small | route refinement true | R01 repaired |
| inverse-image comparison | generators `ℤ[U']`, `U'` in the subsite of `C'` | `f⁻¹(ℤ_{u+1}[U'])` and `(f⁻¹ℤ_u[U'])↑` both the free sheaf on the image of `U'`; both functors keep `u`-small colimits | isomorphism for every `G` | none |
| pullback square | `Spec ℂ → Spec ℝ`, `G = ℤ/2`, degree 1 | `ℤ/2 → 0` in both universes; square closes through `f⁻¹(G↑) ≅ (f⁻¹G)↑` | holds | C01 of the previous review repaired |
| constant-sheaf clause | canonical `c` of a morphism of sites, values `u` and `u + 1` | both are the inverse of `f⁻¹ℤ ≅ ℤ`; lift of one is the other under `ℤ↑ = ℤ` | holds for the canonical `c` of §2.1 | none |
| route, acyclicity step | one-object site of a `u`-small group `Γ`, trivial topology | Čech statement empty; needed `Hⁱ(Γ, I↑) = 0`, true by the bar complex | statement true, route skips a step | C01 |
| degenerate scheme | `X = ∅` | every sheaf `0`; both sides `0` | holds | none |
| "In particular" for schemes | `X : Scheme.{u}` | `X.Etale` has morphisms in `Type u`; `AffineEtale` essentially `u`-small and dense | hypothesis met | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.26 | §2.1 | yes | yes: `Sheaf.H.pullback` with the canonical map of constant sheaves for a morphism of sites, and its degree-zero form | own section |
| §2.26 | §2.2 | yes | yes: Čech-to-cohomology spectral sequence and Leray acyclicity over an object | own section; see C01 for the global step |
| §2.26 | §2.5 | yes | yes: `Hⁿ(C/U, F) = Hⁿ(U, F)` | own section |
| DivisorClassesOnSurfacesOverFiniteFields §10.2 | SchemeAndStackFoundations §2.26 | yes, at this head | yes: small étale site, connecting maps, pullback | consumer |

- Filed text: none found.
- Library declarations opened at the pins (6): Tau Ceti `CategoryTheory.Sheaf.H.pullback` with `map_app_pullback` (`TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean`), `TauCeti.CategoryTheory.exactAt_cechComplexFunctor_obj_obj_of_injective` (`TauCeti/CategoryTheory/Sites/SheafCohomology/Cech/Injective.lean`), `Scheme.preservesSheafification_smallEtaleTopology_addCommGrpCat_uliftFunctor` (`TauCeti/AlgebraicGeometry/Sites/Etale/ULift.lean`); Mathlib `Sheaf.isGrothendieckAbelian_of_essentiallySmall` (`Mathlib/CategoryTheory/Abelian/GrothendieckAxioms/Sheaf.lean`) and its use in `Mathlib/AlgebraicGeometry/Sites/AffineEtale.lean`. Neither pin compares `Sheaf.H` across coefficient universes.
- Source locators: §2.26 has no source line and the diff flags no unverified locator; §2.11's étale Kummer statement (Stacks, Lemma 59.28.1), which Check 2 uses, was read in the README.
- Seeded sample (§§0.5, 0.6, 0.7a, 0.14, 1.19, 2.11, 2.15, 2.16, 2.23a, 2.25, 4.8, 4.20, 5.2, 5.7, 5.13): all in untouched text the change does not affect; not re-checked, except §2.11 as above.
- Placement and form: §2.26 ends Layer 2 after §2.25 and before `### Examples`; 57 insertions, no deletion; no list line added; no hidden character, gap wording or HTML comment in the diff; no fingerprint change; nothing changed outside the three folders of the pull request.
- Automatic checks: dependency check `depcheck: 138 roadmaps, 703 edges, 0 problem(s)`; section check `sections: 0 finding(s) against d6212b789d01`; citation-sign check `signs: 0 problem(s)`; the worker's checks, with the targeted build, all passed at this head. `Suggested.lean` is unchanged from `main` and was not elaborated again.
- Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared. A search of every roadmap on main and at the open heads for a universe comparison of sheaf cohomology finds only §2.26 and its consumer; Layer 2 owns generic site cohomology over `Sheaf.H`.
- Downstream use: DivisorClassesOnSurfacesOverFiniteFields §10.2(b) universe comparison, 6 clauses: small étale site of `X : Scheme.{0}` → Mathlib `smallEtaleTopology`, `AffineEtale`; `μ_(ℓⁿ)` → EtaleCohomologyFoundations §§0.9, F.1; lift → Mathlib `sheafCompose`, `AddCommGrpCat.uliftFunctor`; `Hⁱ` on both sides → Mathlib `Sheaf.H`; isomorphism with δ → §2.26; pullback compatibility → §2.26 with §2.1.

Source independence: changed passages only; 1 passage (§2.26, 57 lines) compared with 4 texts (the docstrings of Tau Ceti's `Pullback.lean`, `Cech/Injective.lean` and `Etale/ULift.lean`, and §2.1 of this README); nothing shared beyond standard phrases; §2.26 cites no source; arrangement not compared (no layer added, removed or reordered).

Research link: §2.26 serves DivisorClassesOnSurfacesOverFiniteFields §10.2, which identifies the standard Kummer packages behind the Tate conjecture for divisors over finite fields (Tate 1966; Milne 1975) with Mathlib's étale cohomology taken one universe up; rests on this README's Layer 2 conventions and the consumer's README.

Scope: mainstream mathematics — §2.26 is the coefficient-universe form of the invariance of cohomology under change of universe. SGA 4 presupposes it (Springer LNM 269, 1972; venue checked via Crossref). The Stacks project proves it for partial universes (Lemma 59.20.6, read in the cached book).

## Not verifiable

- SGA 4's own locator for the independence of cohomology from the universe: not fetched; the scope line rests on the Stacks book's Lemma 59.20.6, as in the previous review.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
