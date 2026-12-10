# Review of ProfiniteCohomologyPartII (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `32c9f79`. The change replaces the declared gap for the independence of Massey values from their representatives (in §0.4, the Layer 0 Dependencies, the scope and the supplier contracts) with citations of DGAInfinity §8.5, which this pull request adds. §8.5 is at this head and proves what §0.4 uses: a unital DG algebra over `ℤ`, `1 × 1` blocks and gauges of degree zero. Its route was checked by hand, and the invariance by enumerating 32,768 changes of representative; the build and the dependency check are clean. Accepted with no finding, two small corrections (the citation should say that §8.5 assumes `n ≥ 2` and gives each value the opposite sign; and, in untouched text, the characteristic-`p` gap inherited from `main`) and no format notes; nothing is left for a human to decide.

## C01 — §0.4 calls itself the specialization of DGAInfinity §8.5, but §8.5 assumes `n ≥ 2` and gives each defining system the negative of the value of §0.3

An implementer who proves §0.4 by specializing §8.5 runs into two mismatches that the text does not mention. §8.5 fixes `n ≥ 2` (its normalization `δ_{0n} = 0` clashes with the adjacent entry when `n = 1`), and it takes as the value the class of `Σ_{0<m<n} δ_{0m}δ_{mn}`. §0.3 has the same defining equations but takes the value `−Σ a_0m ∪ a_mn`. Over `Γ = (ℤ/3)²`, `R = 𝔽₃`, `n = 2` with the coordinate characters `x, y`, §0.3 gives `{−[x ∪ y]}` and §8.5 gives `{[x ∪ y]}`, and these differ because `x ∪ y` is not a coboundary (all 2187 coboundaries enumerated). Neither mismatch affects the truth of §0.4: negation is a bijection of `H²`, and for `n = 1` every defining system has value `0` (an empty sum).

Smallest repair: in §0.4 (lines 276–277), replace "This is the specialization to `C•_cts(Γ, R)` of DGAInfinity §8.5." with something like "For `n ≥ 2` this is DGAInfinity §8.5 for `1 × 1` blocks in `C•_cts(Γ, R)`, whose values are the negatives of those of 0.3; for `n = 1` every value is `0`." In the supplier contract for §8.5 (line 2075), add "for `n ≥ 2`".

## C02 — Untouched text: §7.4 (lines 1203 and 1209), the Layer 7 Dependencies (line 1322), the scope (line 1945) and the ProfiniteCohomology contract (line 2060) still declare the characteristic-`p` vanishing of `H²(Γ_K, ℤ/p)` as a gap against ProfiniteCohomology Layer 9

The characteristic-`p` half of the easy local case of 7.4 rests on a statement that no supplier makes. On `main`, ProfiniteCohomology has no Artin–Schreier sequence and no characteristic-`p` bound, either in Layer 9 (sections 9.1–9.8, Hilbert 90 and Kummer theory) or in Layer 11 (cohomological dimension). This text came from `main` and the change does not touch it, so the remark does not block. The repair is the usual one for a gap. Either state it in ProfiniteCohomology as a new section at the end of Layer 9 and cite that section in place of the token, or state it in this roadmap. The statement: for every field `K` of characteristic `p`, the Artin–Schreier sequence `0 → ℤ/p → Kˢ → Kˢ → 0` and the vanishing of `H^q(Γ_K, Kˢ)` for `q ≥ 1` give `H²(Γ_K, ℤ/p) = 0`, so `cd_p(Γ_K) ≤ 1`.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| §0.4, independence of representatives (citation changed) | `Γ = ℤ/2` swapping `x, y` in `R = 𝔽₂[x,y]/(x,y)²`; `n = 3`; all 64 cocycle triples × 512 gauges `u ∈ R³` | `d⁰x(σ) = x + y ≠ 0`, so representatives vary; `H² = 𝔽₂`; value sets of sizes 0, 1, 2 occur (24, 16, 24 triples) | `V(a) = V(a + du)` in all 32,768 pairs; 0 differences | holds | none |
| §0.4, a sample pair | same ring; `a = (χ, d⁰x, χ)` against `(χ, 0, χ)`, `χ(σ) = 1` | `V = {0, c} = H²` | `V = {0, c}`; and `⟨χ, χ, χ⟩ = ∅` for both representatives, as `χ ∪ χ ≠ 0` | holds | none |
| §0.4 against §8.5, sign of the value | `Γ = (ℤ/3)²`, `R = 𝔽₃`, `n = 2`, coordinate characters `x, y` | §0.3: `{−[x ∪ y]}` | §8.5: `{[x ∪ y]}`; `x ∪ y ∉ B²` (2187 coboundaries), so the sets differ | invariance unaffected; citation imprecise | C01 |
| §0.4 at `n = 1` | any `Γ, R`, `a₀₁` and `a₀₁ + du` | §0.3: one entry, value the empty sum `0`, so `V = {0}` for every representative | §8.5: not stated (`δ₀₁ = a₁` against `δ₀ₙ = 0`) | §0.4 true; not covered by §8.5 | C01 |
| §8.5 route, curvature under the gauge (used by §0.4) | `G = 1 + U`, `|δ| = 1`, `|G| = 0`, matrix Leibniz rule | `d(G⁻¹δG + G⁻¹dG) + (…)²`: the eight cross terms cancel in pairs | `= G⁻¹(dδ + δ²)G`; `(G⁻¹E₀ₙG) = E₀ₙ` since row 0 of `G⁻¹` and column `n` of `G` are unit vectors | holds | none |
| §8.5 Check at `n = 2` against §0.4 Check | `G⁻¹ = 1 − U + U²`, `U² = u₁u₂E₀₂` | `δ′₀₂ = a₁u₂ − u₁a₂ − u₁du₂` | cleared value `a₁a₂ + d(u₁a₂ − a₁u₂ + u₁du₂)`; §0.4's Check is its negative with `(u₀, u₁)` | holds | none |
| §0.4 Check, no division over `ℤ/8` | `n = 2` | `(1 + U)(1 − U + U²) = 1 + U³` | `U³ = 0`, so `G⁻¹` has integer coefficients | holds | none |
| Contract entry §8.5 (line 2075, changed) | against §8.5's hypotheses | contract: unital DG algebra or DG category over any commutative ring | §8.5: with or without unit, `n ≥ 2`, `p_i ≥ 1` | narrower in the unit, silent on `n ≥ 2` | C01 |
| Headline: Dwyer's criteria (1.6), Summary example | `Γ = ℤ/2`, `R = 𝔽₂`, `n = 2`, `χ` nonzero | `(χ ∪ χ)(σ, σ) = 1`; a coboundary `d¹f` with `f(1) = 0` has value `2f(σ) = 0` there, so `χ ∪ χ ≠ 0` | lift of `σ` to `U₃(𝔽₂)` is `I + N`, `N = E₀₁ + E₁₂ + tE₀₂`; `(I + N)² = I + E₀₂ ≠ I` | consistent | none |
| §7.4, characteristic-`p` case (inherited gap) | `K = 𝔽_p((t))` | needed: `H²(K, ℤ/p) = 0` | no provider on main (ProfiniteCohomology 9.1–9.8, Layer 11) | unowned since `main` | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | DGAInfinity §8.5 | yes, added at this head (Layer 8, after §8.4) | yes for `n ≥ 2`: unital DG algebra over `ℤ` (0.1 builds `C•_cts` as one), `1 × 1` blocks, degree-zero `u_i ∈ C⁰ = R` | value sign opposite; `n = 1` trivial (C01) |
| §0.4 | ProfiniteCohomology Layer 2 | yes, on main | yes: the explicit low-degree complex (unchanged) | — |
| Layer 0 Dependencies | DGAInfinity Layers 1 and 8 | yes, on main and at this head | yes: §§1.1–1.2 carriers, §8.5 | — |
| Scope (line 1948) | DGAInfinity §8.5 | yes | yes: integral independence of representatives | — |
| Contract (line 2075) | DGAInfinity §8.5 | yes | yes, omitting `n ≥ 2` | C01 |

- Previous review (of the pull request that added this roadmap): no finding of its own, so nothing to check for repair.
- Record: the README at `32c9f79` and at this head have the same 12 layers and the same headings; the change removes only the gap token and its contract text, which become citations of §8.5. No item, layer id or statement removed.
- Source locator checked: the locator of the changed §0.4 (HW, §7, p. 26; printed page 26, HW line 1096–1099: changing the cocycles conjugates the adjacent character). Also HW, proof of Proposition 5.3, p. 19, behind C02 (HW lines 843–846). The other 14 sampled targets lie in untouched, unaffected text.
- Library opened at the pin: Tau Ceti `TauCeti.AInfinityAlgebra.masseyProduct` (`Algebra/Homology/AInfinity/Algebra/Massey/Higher.lean`) is the union over representatives and has no gauge-invariance theorem, so §8.5 duplicates nothing at the pin. Tau Ceti and Mathlib have no characteristic-`p` vanishing of `H²(Γ_K, ℤ/p)` (the Artin–Schreier files are about function-field genus).
- Cross-roadmap citations resolved: DGAInfinity at this head, on main and at the head of the other open revision of DGAInfinity (which has no §8.5, so the id has one adder); ProfiniteCohomology on main (Layers 2, 9, 11).
- Elaboration: `Suggested.lean` is unchanged since the merge base; `lake env lean` gives no error and exactly 8 `sorry` warnings. A copy of the file with `#check @name` for all 16 top-level declarations elaborates without error, with no lost binder.
- Automatic checks, rerun on this head: every check of this folder passes. The check for changes outside the folder flags six other folders of this pull request, which this review takes as the pull request's own; each has a review of its own.
- Dependency check output: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Downstream use: not run (review of the change); the headline statements and `Suggested.lean` are untouched.

Overlap check: read ProfiniteCohomology (main), ArithmeticGaloisDuality (main and its open revisions), DGAInfinity (main, this head, the other open revision). Only one object in the changed text is shared: the gauge invariance of degree-one matric Massey products, which DGAInfinity owns (§8.5) and this roadmap cites. Continuous cohomology and cups are ProfiniteCohomology's, and torsor and Sha duality are ArithmeticGaloisDuality's; the change does not touch either.

Source independence: changed passages only; 4 changed passages (the §0.4 sentence and its needs line, the Layer 0 Dependencies, the scope line, the §8.5 contract) compared with 1 source (HW §7), none shared, as they hold citations and a restatement of §8.5 only; largest share HW, 76 of 94 locators; no layer added, removed or reordered, so the arrangement was not reopened.

Research link: Layers 7–8 prove the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019, Duke 2023) use in their proof of Massey vanishing over number fields; Layer 1 is Dwyer's (1975) dictionary, Layer 4 rests on Michailov (2013) and Moravec (2012). Rests on the README's Summary and References, and on HW §§5, 7.

## Not verifiable

- Dwyer, Theorem 2.4: no legal open copy is recorded, so it is cited by its locator only; the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
