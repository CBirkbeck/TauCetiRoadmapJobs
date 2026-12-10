# Review of HodgeTateAndCanonicalSubgroups (pull request #5144 at 4f8d072)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `8fac427`: the range paragraph and proof route of 5.15 and the supplier-contract sentence for HilbertModularVarietiesAndShimuraCurves. The small correction of the previous review is repaired: the route of 5.15 now runs the Frobenius-element argument on `X^ord` itself and no longer takes the indexing of the components of the full-level space from the route of H2.10; I checked each step of the new route against H2.10 (ii)–(iii) at this head and against Deligne–Ribet §4, pp. 256–258. The title and description agree with this head. No finding and no small correction; one format note, carried over, not blocking; nothing for a human to decide.

## N01 — "`X^ord` is open in `X_R`" in the proof route of 5.15 (line 1575) means open in `X_R⊗𝔽_p`

`X^ord` is a subscheme of the special fibre (5.14: `X^ord⊂X_DP⊗𝔽_p`); smoothness of `X^ord⊗𝔽̄_p` follows as stated once the fibre is written. Carried over from the previous review.

## Previous findings

- C01 — repaired: "the proof route runs the Frobenius-element argument of their proof of (4.5) on `X^ord` itself, which is geometrically irreducible by … H2.10 (ii)"; the contract sentence no longer cites the route or second Check of H2.10.
- N01 — not repaired: "which is smooth because `X^ord` is open in `X_R` (H2.5–H2.6)" (line 1575); written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.15 route: the arithmetic character extends `ρ_m` | torsor `Ig_m→X^ord` over `𝔽_p`, commutative group | automorphisms of a simply transitive `G`-set commuting with abelian G are G itself; restriction to geometric `π₁` is `ρ_m` | holds |
| 5.15 route: image over `𝔽_{p^e}` equals image of `ρ_m` | `F=ℚ`, `p=3`, `m=1`: `e=2`; `F=ℚ(√2)`, `p=2`, `m=1`: `e=2` | `χ(φ^e)=χ(φ)^e=1`; `π₁(X^ord⊗𝔽_{p^e})` is the closure of `⟨φ^e⟩·π₁`, so `χ` of it is `ρ_m(π₁)` | holds; needs `X^ord` geometrically connected, H2.10 (ii) |
| 5.15 route: Frobenius elements over `𝔽_Q⊇𝔽_{p^e}` lie in that group | x in `X^ord(𝔽_Q)` | image in `Gal(𝔽̄_p/𝔽_p)` is the Q-Frobenius, in `Gal(𝔽̄_p/𝔽_{p^e})`; value u or `u⁻¹` (DR80 lines 1230–1236, p. 256) | holds; both conventions hit every unit |
| 5.15 route: Deligne–Ribet's points exist over fields containing `𝔽_{p^e}` and the N-th roots of unity | `x²+cx+q^b`, `c≡−2 mod N²`, `c≡−u⁻¹ mod p^m` | conditions on b (DR80 lines 1292–1295): `q^b≡1 mod N²`, `p^m∣q^b`, `c²−4q^b≪0`, closed under multiples of b; `F≡1 mod N` gives `Q=det F≡1 mod N` and α rational | holds; b may be taken divisible by e |
| 5.15 route: `(A, λ⁻¹, α∘j₀)` is a point of `X^ord(𝔽_Q)` | `Q≡1 mod N` | `μ_N` constant over `𝔽_Q`, so `j₀` is defined there; evaluation an isomorphism on all of `M_N(c)` over `ℤ[1/N]` (H2.10 (iii)); ordinary, hence Rapoport (H2.6) | holds; uses only the formula of κ, not its surjectivity |
| 5.15 range sentence: the component indexing is not used | p dividing disc(F), `F=ℚ(√2)`, `p=2` | route cites H2.10 (ii)–(iii) only; no component of `M_N(c)⊗𝔽̄_p` appears; DR80's use of components is lines 1237–1243 | true of the route |
| Supplier-contract sentence against H2.10 at this head | (ii), (iii) | (ii): nonempty, geometrically irreducible at every p∤N; (iii): formula `(A, λ, α)↦(A, λ⁻¹, α∘j₀)`, evaluation isomorphism on `M_N(c)` | agree |
| 5.14 (seeded sample; unchanged, cited by the changed route for its multiplicative form) | `ψ∘u↦u∘t_ψ` | DR80 lines 1199–1204: trivialisations of the connected part, torsor under `(𝒪/p^n)^×`; Frobenius acts by `Q·u` on `A[p^m]^0`, by Q on `μ_{p^m}`: ratio u | agree |

The rows of the previous review for untouched statements stand as in that review, of `8fac427`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.2 | this head, line 482 | yes: the model with `μ_N` level at every p∤N and its moduli description on T-points | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.5 | this head, line 556 | yes: `X_R` open, smooth of relative dimension g | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.6 | this head, line 592 | yes: the ordinary locus is open and lies in `X_R` at every p | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.10 | this head, line 658 | yes: (ii) geometric irreducibility of `X^ord`; (iii) `j₀`, the formula of κ, the evaluation isomorphism on `M_N(c)` | the route uses nothing outside (ii)–(iii) |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.fiber` | `TauCeti/AlgebraicGeometry/FiniteEtale/Fiber.lean` | yes | |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.monodromyEquivalence` | `TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Monodromy.lean` | yes | |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.isConnected_iff_connectedSpace` | `TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Connected.lean` | yes | |
| 5.15 | Mathlib `CategoryTheory.FintypeCat.Action.isConnected_iff_transitive` | `Mathlib/CategoryTheory/Galois/Examples.lean` | yes, with a nonempty fibre | |

- Source locators checked: DR80 p. 256 (the Frobenius formula `Q·u`, lines 1230–1236) and pp. 257–258 (the construction, lines 1246–1295), the two locators the changed route adds; both printed page numbers read from the running heads.
- Library declarations opened at the pins: the three `TauCeti.FiniteEtaleScheme` declarations and the Mathlib lemma of the table; the pins did not change since `8fac427`.
- Cross-roadmap citations resolved: 4 (H2.2, H2.5, H2.6, H2.10 at this pull request's head). H2.10 cites nothing of this roadmap, so the edge creates no cycle.
- Record against the merge base: no layer or item removed or retitled; two headings added (5.14, 5.15); `Suggested.lean` unchanged.
- Automatic checks: all pass on this head. Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file outside the pull request's six roadmap folders changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at line 55. 5.15 is not statable at the pins (no Hilbert–Blumenthal moduli), so no headline is missing.
- Pull request text, read in full against this head: the table lists 5.14 and 5.15 with their titles; "it runs their Frobenius-element argument on the ordinary locus of the Deligne–Pappas model itself … with the points over finite fields containing the N-th roots of unity supplied through the comparison of H2.10" is what 5.15 says; "README files only (6)", twelve sections and "5.15 cites … H2.10" hold; no heading, layer or declaration removed.
- Overlap check: read PerfectoidShimuraVarieties, AutomorphicBundles, CohomologyComparisons; nothing shared beyond the elliptic Igusa monodromy, owner AlgebraicModularFormsAndSerreWeights §3.5, cited in the first Check of 5.15. The open pull requests that conflict with this one do so only in other folders of it; no cited id is dropped elsewhere.

Source independence: changed passages only; 3 passages compared with 1 source (the range paragraph of 5.15, its proof route and the supplier-contract sentence, against DR80 pp. 256–258), nothing shared beyond formulas and phrases of at most four words; largest share DLLZ-adic, 43 of the README's citation marks; contents not compared again, since the change adds, removes or reorders no layer.

Research link: Layers 0–5 are the Hodge–Tate and canonical-subgroup inputs of Scholze (2015) and of Birkbeck–Heuer–Williams (2019) for overconvergent Hilbert modular forms. 5.15 is Deligne–Ribet (1980) Theorem (4.5), whose Corollary (4.6) feeds their q-expansion principle. Rests on the README's summary and on DR80 §4.

## Not verifiable

- DR80 is an image-only scan read through recognised text; the condition numbered (3) in the proof of (4.5), p. 257, is illegible and was read from the sentence after it as "c is a unit at p".
- Deligne–Pappas (1994) §2.4 was not opened; 5.15 no longer depends on it except through H2.10 (ii), which has its own review.

Automatic checks set aside as false positives: none (every check passed on this head).

## Source issues

- **Error** in DR80 at §4, printed p. 255: the source says the full-level moduli space has a compactification proper and smooth over `ℤ[1/N]`, so its geometric components in characteristic p match those over ℂ; it should be restricted to primes not dividing the discriminant, or use the Deligne–Pappas space; affects the proof; corrected in print at Deligne–Pappas, Compositio Math. 90 (1994), introduction p. 59 and §2.4 p. 65.

## For the human reviewers

- none
