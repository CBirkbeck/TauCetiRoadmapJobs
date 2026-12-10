# Review of HodgeTateAndCanonicalSubgroups (pull request #5144 at 8fac427)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `15d8cfd`, all in 5.15, the scope sentence and the supplier contract for HilbertModularVarietiesAndShimuraCurves. The one finding of the previous review is repaired: 5.15 is now stated at every prime not dividing the level, including the primes dividing disc(F), and I checked its new sentences against H2.10 at this head and against Deligne–Ribet §4, pp. 255–258. Both earlier small corrections are repaired. No finding remains; there is one small correction and one format note, neither blocking, and nothing for a human to decide.

## C01 — 5.15 takes the indexing of the components of the full-level space from the proof route and a Check of H2.10, which H2.10 places outside its target

An implementer of 5.15 at a prime dividing disc(F) needs that the geometric connected components of `M_N(c)⊗𝔽̄_p` are indexed by the generators of a free rank-one `𝒪_F/N𝒪_F`-module, since that is what lets Deligne–Ribet's proof of (4.5) pass between components through `GL₂(𝒪_F/N𝒪_F)` (DR80 p. 256, lines 1237–1243). 5.15 (README line 1573) and the supplier contract (line 3169) say truthfully where this is: "The route of H2.10 (i) derives that indexing at every `p∤N` from the Deligne–Pappas compactification, and its second Check states the count." But H2.10 says of itself "the target is (i)–(iii)" (line 666 of that README), and none of (i)–(iii) asserts the indexing, so a proof of H2.10 by another route need not provide it. The indexing does not follow from (i)–(iii) alone: they give that the stabiliser `Γ_{j₀}` permutes the components transitively, not that its determinant-one part fixes each of them.

Either of two changes would close this. H2.10 (iii) could gain a clause stating the indexing and its equivariance under `α↦α∘γ⁻¹` through the determinant, which its route already proves. Or 5.15's route could say that the Frobenius-element argument of (4.5) may be run on `X^ord` itself, geometrically irreducible by H2.10 (ii), with the points supplied by κ over finite fields containing the N-th roots of unity (Deligne–Ribet's condition `q^b≡1 mod N`), so that no comparison of components is needed.

## N01 — "`X^ord` is open in `X_R`" in the proof route of 5.15 (line 1575) means open in `X_R⊗𝔽_p`

`X^ord` is a subscheme of the special fibre (5.14: `X^ord⊂X_DP⊗𝔽_p`); smoothness of `X^ord⊗𝔽̄_p` follows as stated once the fibre is written.

## Previous findings

- R01 — repaired: "These statements include `p=2` and the primes dividing disc(F)" (line 1573); the opening hypothesis on p is gone; the route has κ onto the `𝔽̄_p`-points of `X_R⊗𝔽̄_p`; scope, contract and first Check agree.
- C01 — repaired: the description now reads "HodgeTateAndCanonicalSubgroups 5.15 cites HilbertModularVarietiesAndShimuraCurves H2.10" and "5.15 is stated at the same primes".
- C02 — repaired: the first Check of 5.15 ends "(the elliptic statement is AlgebraicModularFormsAndSerreWeights §3.5, on the cover of ModularCurvesPartII §11.1)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.15 range against H2.10 at this head | `F=ℚ(√2)`, `p=2`, odd `N≥5` | H2.10: "c, N and p as in §H2.2", (ii) `X^ord` nonempty, geometrically irreducible; (iii) κ onto `X_R` points; 5.15: every p∤N | agree |
| 5.15 new Check, ramified case | `𝒪_F/2=𝔽_2[π]/(π²)`; `𝒪_F/4=𝒪_F/π⁴` | units of the first: `{1,1+π}`, order 2; residue field `𝔽_2` has 1 unit; second: 16 elements, 8 in `(π)`, `16−8=8` units | true; separates `𝒪_F/p` from the residue field |
| 5.15 route: nonempty ordinary locus of `M_N(c)⊗𝔽̄_p` at ramified p | a point of `X^ord(𝔽̄_p)` | lies in `X_R` (H2.6, every p), so in the image of κ (H2.10 (iii)); its preimage is ordinary since the locus is `κ⁻¹(X^ord⊗𝔽̄_p)` | holds |
| 5.15 route: disconnection argument | two nonempty open-closed parts of `Ig_m⊗𝔽̄_p` | each finite étale over connected `X^ord⊗𝔽̄_p`, so surjective; pullbacks to a nonempty Z′ both nonempty, against (4.5) | holds; surjectivity of κ not used here |
| 5.15: where Deligne–Ribet's proof of (4.5) depends on p | `x²+cx+q`, `c≡−u⁻¹ mod p^m` a unit at p, p ramified, also `p=2` | discriminant `c²−4q≡c²` is a unit at p; roots mod 𝔭 are 0 and −c, distinct; Hensel splits over `𝒪_F⊗ℤ_p`; components enter only at DR80 lines 1179–1187, 1237–1243 | README's sentence true |
| 5.15: smoothness of `X^ord⊗𝔽̄_p` | ramified p | H2.5: `X_R` smooth of relative dimension g; H2.6: ordinary locus inside `X_R` at every p | holds (N01 on wording) |
| 5.15 first Check, `F=ℚ` | `p=2`, `m=1,2` | `#(ℤ/2)^×=1`, so `Ig_1=X^ord`; `#(ℤ/4)^×=2`, double cover; AMFSW §3.5 states full unit monodromy `(ℤ/p^m)ˣ` | true, citation resolves |
| 5.14 (seeded sample; unchanged, used by 5.15) against DR80 pp. 255–256 | covering J, its group, the moduli form | DR80 lines 1199–1208: isomorphisms from `μ_{p^n}⊗𝒪` to the connected part, torsor under `(𝒪/p^n)^×`, immersion `𝒪⊗μ_{p^n}→X`; 5.14 the same up to a generator of `𝔡⁻¹/p^m` | agree |
| H2.10 second Check, cited by 5.15 for the count | `F=ℚ` | `#(ℤ/N)^×=φ(N)` components of `Y(N)⊗𝔽̄_p`; `Γ_{j₀}` matrices `[[1,b],[0,u]]` have every unit as determinant | count stated as 5.15 says |

The rows of the previous review for untouched statements stand as in that review, of `15d8cfd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.2 | this head, line 482 | yes: the model with `μ_N` level at every p∤N | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.5 | this head, line 556 | yes: `X_R` open, smooth | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.6 | this head, line 592 | yes: ordinary locus inside `X_R` for every p | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.10 | this head, line 658 | (ii), (iii): yes, at every p∤N; component indexing: in its route and second Check only | C01 |
| 5.15 (Check) | AlgebraicModularFormsAndSerreWeights §3.5 | main, line 661 | yes: full unit monodromy `(ℤ/p^m)ˣ` of the elliptic tower | |
| 5.15 (Check) | ModularCurvesPartII §11.1 | main, line 2890 | yes: the generator cover of `ker V^r` over the ordinary locus | |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.fiber` | `TauCeti/AlgebraicGeometry/FiniteEtale/Fiber.lean` | yes | |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.monodromyEquivalence` | `TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Monodromy.lean` | yes | |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.isConnected_iff_connectedSpace` | `TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Connected.lean` | yes | |
| 5.15 | Mathlib `CategoryTheory.FintypeCat.Action.isConnected_iff_transitive` | `Mathlib/CategoryTheory/Galois/Examples.lean` | yes, with a nonempty fibre | |

- Source locators checked: DR80 §4, pp. 255–258 (lines 1170–1323): the full-level space and its components, the ordinary locus, the covering, (4.5) with its proof, (4.6). Of the seeded sample only 5.14 touches the changed text; it is in the table.
- Library declarations opened at the pins: the three `TauCeti.FiniteEtaleScheme` declarations and the Mathlib lemma of the table; the pins did not change since `15d8cfd`.
- Cross-roadmap citations resolved: 6 (four Hilbert sections at this pull request's head, two elliptic sections on main).
- Record against the merge base: no layer or item removed or retitled; two headings added (5.14, 5.15).
- Automatic checks: all pass on this head. Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file outside the pull request's six roadmap folders changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at line 55; the file is unchanged. 5.15 is not statable at the pins (no Hilbert–Blumenthal moduli), so no headline is missing.
- Pull request text: title and description agree with this head for this folder (5.15 at every prime not dividing the level; one new edge, 5.15 to H2.10); no layer, heading or declaration removed.
- Overlap check: read PerfectoidShimuraVarieties, AutomorphicBundles, CohomologyComparisons (closest lists) and AlgebraicModularFormsAndSerreWeights; one object shared, the full unit monodromy of the elliptic Igusa tower, owner AlgebraicModularFormsAndSerreWeights §3.5, now cited in the first Check of 5.15. The open pull requests listed as overlapping conflict only in other folders of this pull request; no cited id is dropped elsewhere.

Source independence: changed passages only; 5 passages compared with 1 source (the range paragraph of 5.15, its proof route, its first and third Checks and the supplier-contract sentence, against DR80 pp. 255–258), nothing shared beyond formulas and phrases of at most four words; largest share DLLZ-adic, 43 of the README's citation marks; contents not compared again, since the change adds, removes or reorders no layer.

Research link: Layers 0–5 are the Hodge–Tate and canonical-subgroup inputs of Scholze (2015) and of Birkbeck–Heuer–Williams (2019) for overconvergent Hilbert modular forms. 5.15 is Deligne–Ribet (1980) Theorem (4.5), whose Corollary (4.6) feeds their q-expansion principle. Rests on the README's summary and on DR80 §4.

## Not verifiable

- DR80 is an image-only scan read through recognised text; the condition numbered (3) in the proof of (4.5), p. 257, is illegible and was read from the sentence after it as "c is a unit at p".
- Deligne–Pappas (1994) §2.4 was not opened: that its compactification gives the component indexing at the primes dividing disc(F) is taken from the route and second Check of H2.10 at this head, which has its own review.

Automatic checks set aside as false positives: none (every check passed on this head).

## Source issues

- **Error** in DR80 at §4, printed p. 255: the source says the full-level moduli space has a compactification proper and smooth over `ℤ[1/N]`, so its geometric components in characteristic p match those over ℂ; it should be restricted to primes not dividing the discriminant, or use the Deligne–Pappas space; affects the proof; corrected in print at Deligne–Pappas, Compositio Math. 90 (1994), introduction p. 59 and §2.4 p. 65.

## For the human reviewers

- none
