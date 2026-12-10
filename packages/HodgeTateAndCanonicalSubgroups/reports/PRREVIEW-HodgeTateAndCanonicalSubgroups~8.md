# Review of HodgeTateAndCanonicalSubgroups (pull request #5144 at 15d8cfd)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 61 changed lines since `280fad0`. This folder's text is the one the previous review read, but the pull request has since widened its supplier section HilbertModularVarietiesAndShimuraCurves H2.10 to every prime not dividing the level, so I reread 5.14 and 5.15 against H2.10 as it now stands and against Deligne–Ribet §4, pp. 254–258. One finding: 5.15 still excludes the primes dividing disc(F), and the reason it gives for doing so is no longer true of H2.10, which now supplies what 5.15 needs at those primes, while Deligne–Ribet state (4.5) at every prime not dividing N. There are two small corrections, both carried over from the previous review, no format notes, and nothing for a human to decide.

## R01 (P2) — 5.15 excludes the primes dividing disc(F) for a reason that H2.10 no longer supports, although its source and its supplier cover them

5.15 opens "assume moreover that p is unramified in F" (README line 1567) and justifies this at line 1573: "Primes dividing disc(F) are not covered: the irreducibility of `X^ord⊗𝔽̄_p` and the comparison taken from `HilbertModularVarietiesAndShimuraCurves` H2.10 are stated only at primes not dividing `N·disc(F)`." At this head that sentence is false. H2.10 (line 658 of that README) takes "c, N and p as in §H2.2", that is, every p∤N. Its part (ii) gives `X^ord` nonempty and geometrically irreducible at every such p, its part (iii) states κ at every such p, mapping the `𝔽̄_p`-points of `M_N(c)⊗𝔽̄_p` onto those of `X_R⊗𝔽̄_p`, and its closing paragraph says "These statements include `p=2` and the primes dividing disc(F)". So the monodromy theorem is restricted to good primes with no remaining obstruction, and an implementer who needs the ramified case (for instance `F=ℚ(√2)`, `p=2`, where `(𝒪_F/2)^×` has order 2 and `(𝒪_F/4)^×` order 8, so `Ig_1` is a double cover whose irreducibility is not stated) is told that the supplier lacks what it in fact states.

The route of 5.15 goes through at a ramified p as written, with one clause changed. `X^ord⊂X_R` at every p (H2.6), so κ still maps the ordinary locus of `M_N(c)⊗𝔽̄_p` onto the `𝔽̄_p`-points of `X^ord⊗𝔽̄_p`. `X^ord⊗𝔽̄_p` is connected by H2.10 (ii), so a nonempty open and closed part of `Ig_m⊗𝔽̄_p` still surjects onto it and still pulls back to a nonempty part over each component Z′. `X^ord` is smooth because it lies in `X_R` (H2.5). Deligne–Ribet state (4.5) for every prime not dividing N (DR80 lines 1194 and 1216–1218, pp. 255–256). The one place where their proof uses the prime is the indexing of the geometric components of the full-level space, which they take from the compactification of p. 255 (lines 1179–1186). At a prime dividing disc(F) that indexing is what the route of H2.10 (i) derives from the Deligne–Pappas compactification, and its second Check states it. The rest of their proof (Frobenius elements of ordinary HBAVs over finite fields, built from a quadratic polynomial whose linear coefficient is a unit at p) does not depend on ramification.

The smallest repair has four parts:

- Delete "assume moreover that p is unramified in F".
- Replace the sentence quoted above by one saying that the statements include the primes dividing disc(F). There κ reaches the `𝔽̄_p`-points of `X_R⊗𝔽̄_p`, which contains `X^ord⊗𝔽̄_p` (H2.6), and the component indexing that the proof of (4.5) uses is the one in the route of H2.10 (i).
- In the proof route, replace "surjective on `𝔽̄_p`-points" by "onto the `𝔽̄_p`-points of `X_R⊗𝔽̄_p`, hence onto those of `X^ord⊗𝔽̄_p`".
- Bring into line the three sentences that repeat the range: "at primes unramified in F" in Scope and ownership (line 3080), "at primes not dividing `N·disc(F)`" in the supplier contract (line 3169), and "where every `p∤N` is unramified" in the first Check of 5.15.

A Check at `F=ℚ(√2)`, `p=2` (`ρ_1` onto a group of order 2, `ρ_2` onto one of order 8) would pin the ramified case. If the author knows of a step that fails at ramified p, the repair is instead to name that step in place of the sentence about H2.10.

## C01 — The description says that 5.14 cites H2.10, but only 5.15 does

A reader who follows the new edge between the two roadmaps looks for H2.10 in 5.14 and finds nothing. The description's note "HodgeTateAndCanonicalSubgroups 5.14 and 5.15 cite HilbertModularVarietiesAndShimuraCurves H2.10" does not match the head: the needs line of 5.14 (README line 1555) cites H2.2, H2.2b, H2.5 and H2.6 only. The sentence would read: "HodgeTateAndCanonicalSubgroups 5.15 cites HilbertModularVarietiesAndShimuraCurves H2.10." If R01 is repaired by widening 5.15, the description's "5.15 is stated for primes dividing neither the level nor the discriminant" changes with it.

## C02 — The F = ℚ Check of 5.15 restates a monodromy statement that AlgebraicModularFormsAndSerreWeights §3.5 owns, without citing it

The first Check of 5.15 (line 1581) says that every Igusa curve has "monodromy all of `(ℤ/p^m)^×`". AlgebraicModularFormsAndSerreWeights §3.5 (on main, line 661) states the full unit monodromy of the elliptic tower on the cover of ModularCurvesPartII §11.1, whereas 5.14 trivialises `E[p^m]^et`. Without a citation an implementer cannot see that the Check is meant to agree with that statement on another carrier. A clause at the end of the Check would tie them together: "(the elliptic statement is AlgebraicModularFormsAndSerreWeights §3.5, on the cover of ModularCurvesPartII §11.1)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.15 range against H2.10 at this head | `F=ℚ(√2)`, `p=2` ramified, odd `N≥5` | H2.10 (ii): `X^ord⊗𝔽̄_2` irreducible; (iii): κ onto `X_R` points ⊇ `X^ord`; README: "stated only at primes not dividing `N·disc(F)`" | README sentence false; R01 |
| 5.15 against DR80 (4.5), (4.6) | DR80 lines 1194, 1216–1218, 1311–1312 | DR80: every p∤N, `N≥3`; README: p∤N·disc(F), `N≥4` | README narrower than source and supplier; R01 |
| 5.15 route at ramified p | nonempty open-closed part of `Ig_m⊗𝔽̄_p`; `(𝒪_F/2)^×`, `(𝒪_F/4)^×` for ℚ(√2) | finite étale over connected `X^ord⊗𝔽̄_p` ⇒ surjective ⇒ nonempty over Z′; orders 2 and `16−8=8` | route survives with κ onto `X_R` points |
| DR80 proof of (4.5): dependence on p | polynomial `x²+cx+q`, c a unit at p, at a ramified prime | roots mod 𝔭 are 0 and −c, distinct, so Hensel splits it over `𝒪⊗ℤ_p`; only the component indexing uses the p. 255 compactification | ramification enters only via components |
| 5.15 route at unramified p (as stated) | H2.10 (iii) with p∤disc(F) | `X_R=X_DP`, κ surjective on `𝔽̄_p`-points, ordinary locus `κ⁻¹(X^ord⊗𝔽̄_p)` | sound as stated |
| 5.15: `ρ_m` surjective ⇔ `Ig_m⊗𝔽̄_p` connected | fibre a torsor under a commutative group | orbit of y is `y·im ρ_m`; transitive iff image is everything; fibre nonempty as the Mathlib lemma requires | holds |
| 5.15 Checks | split p = 3 and 5; ℚ(√5), p = 2; 2 totally split; F = ℚ, p = 2 | p = 3: diagonal = norm kernel = {(1,1),(2,2)}, order 2 < 4; p = 5: two distinct subgroups of order 4; `16−4=12`; `{±1}^g`; `#(ℤ/4)^×=2` | all true |
| 5.14: torsor degree `#(𝒪_F/p^m)^×` | F = ℚ, p = 5, m = 1; real quadratic, p = 3 inert | 4; 8 against `#GL₂(𝔽₃)=48` | matches the Checks |
| 5.14: annihilator of `A[p^m]^0` | ranks under the perfect pairing | `p^{2mg}/p^{mg}=p^{mg}` = rank of `A^∨[p^m]^0`; inclusion by vanishing on fibres | holds, any p∤N |
| 5.14: multiplicative form | `t_{ψ∘u}`; wrong model `u⁻¹∘t_ψ` | `t_{ψ∘u}(x)(a)=e(uax,ψ(1))=(u·t_ψ(x))(a)` | holds; inverse convention excluded |
| 5.14: moduli | supersingular E; quadratic F, p split, p-rank 1 | `p^m ≤ p^0` fails; `p^{2m} ≤ p^m` fails | holds |
| Headline of Suggested.lean (unchanged) | elaborated types of both declarations | `p ≠ 2`, `‖a‖^(p−1) ≤ ‖p‖`, finite projective cocommutative Hopf algebra of rank `p^n` over `O_C` | agrees with §0.5 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.14 | HilbertModularVarietiesAndShimuraCurves H2.2 | this head, line 482 | yes: Deligne–Pappas model over `ℤ_(p)` with `μ_N` level | |
| 5.14 | HilbertModularVarietiesAndShimuraCurves H2.2b | this head, line 522 | yes: `X_DP` is a scheme | |
| 5.14 | HilbertModularVarietiesAndShimuraCurves H2.5 | this head, line 556 | yes: `X_R` open and smooth | |
| 5.14 | HilbertModularVarietiesAndShimuraCurves H2.6 | this head, line 592 | yes: ordinary locus open, inside `X_R`, every p | |
| 5.14 | AbelianSchemesAndArithmeticModuli A3.5 | main, line 1076 | yes: Weil pairings `e_n` with Cartier-dual kernels | |
| 5.14 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.4 | main, line 398 | yes: rigidity out of multiplicative groups | |
| 5.14 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.1 | main, line 2685 | yes: canonical decomposition over a perfect field | |
| 5.14 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.2 | main, line 2714 | yes: multiplicative–connected–étale filtration | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.2 | this head, line 482 | yes | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.5 | this head, line 556 | yes | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.6 | this head, line 592 | yes | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.10 | this head, line 658 | yes, and more: (ii) and (iii) at every p∤N | 5.15 describes it as narrower than it is (R01) |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.fiber` | `TauCeti/AlgebraicGeometry/FiniteEtale/Fiber.lean` | yes | |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.monodromyEquivalence` | `TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Monodromy.lean` | yes | |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.isConnected_iff_connectedSpace` | `TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Connected.lean` | yes | |
| 5.15 | Mathlib `CategoryTheory.FintypeCat.Action.isConnected_iff_transitive` | `Mathlib/CategoryTheory/Galois/Examples.lean` | yes, with a nonempty fibre | |

- Previous review (at `389e90f`): accepted with no finding and two small corrections. Neither is repaired, since the folder and the description's sentence are unchanged; they are C01 and C02 above. The folder's text is identical to the head it read. What changed is H2.10 in the supplier folder of the same pull request, which is the source of R01.
- Record against the merge base: no layer removed or retitled, 2 headings added, and the four old lines change only by a sentence appended at their end.
- Source locators checked this round: DR80 §4, pp. 254–258 (lines 1133–1329): p. 255 moduli space and ordinary locus, pp. 255–256 covering, (4.5) and its proof, (4.6). None of the 15 seeded-sample targets lies in the changed or affected text.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): the three `TauCeti.FiniteEtaleScheme` declarations and the Mathlib lemma of the table. The pins equal the hashes the contract names.
- Cross-roadmap citations resolved: 12, as in the table. The Hilbert sections were read at this pull request's head, the others on main.
- Automatic checks: all pass on this head. The dependency check prints `depcheck: 33 roadmaps, 168 edges, 0 problem(s)`, with no UPWARD or CYCLE line. No file outside the pull request's six roadmap folders changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at line 55. The file is unchanged by the pull request. 5.15 is not statable at the pins (no Hilbert–Blumenthal moduli), so no headline is missing.
- Open pull requests: the seven broad revisions listed as overlapping conflict with this pull request only in AutomorphicGaloisRepresentationsPartII, not in this folder. No id cited here is dropped elsewhere, and no added id is added twice.
- Overlap check: read PerfectoidShimuraVarieties, AutomorphicBundles, CohomologyComparisons (closest lists) and AlgebraicModularFormsAndSerreWeights. One object is shared: the full unit monodromy of the elliptic (F = ℚ) Igusa tower, owner AlgebraicModularFormsAndSerreWeights §3.5 (C02). The characteristic-p Hilbert Igusa tower and its monodromy are this roadmap's (5.14–5.15). PerfectoidShimuraVarieties mentions the Igusa tower only as a `g = 1` example of its perfectoid covers.

Source independence: changed passages only; 8 passages compared with 1 source (5.14's opening, torsor and moduli bullets; 5.15's three assertions, scope paragraph and proof route, against DR80 pp. 255–258), nothing shared beyond formulas and phrases of at most four words. The route of 5.15 transfers (4.5) through H2.10 (iii) and does not follow DR80's Frobenius-element proof. Largest share is DLLZ-adic, 43 of the README's citation marks. Contents were not compared, since the change adds, removes or reorders no layer.

Research link: Layers 0–5 are the Hodge–Tate and canonical-subgroup inputs of Scholze (2015) and of Birkbeck–Heuer–Williams (2019) for overconvergent Hilbert modular forms. 5.15 is Deligne–Ribet (1980) Theorem (4.5), whose Corollary (4.6) feeds their q-expansion principle. Rests on the README's summary and on DR80 §4.

## Not verifiable

- DR80 is an image-only scan read through recognised text. Some symbols are garbled (the condition numbered (3) in the proof of (4.5), p. 257, is illegible, and I read it from the sentence after it as "c is a unit at p"). The theorem numbers, printed pages and hypotheses of pp. 254–258 are legible.
- Deligne–Pappas (1994) §2.4 was not reopened this round. The statement that its compactification gives the component indexing at primes dividing disc(F) is taken from the route and second Check of H2.10 at this head, which has its own review.

Automatic checks set aside as false positives: none this round (every check passed on this head).

## Source issues

- **Error** in DR80 at §4, printed p. 255: the source says the full-level moduli space has a compactification proper and smooth over `ℤ[1/N]`, so its geometric components in characteristic p match those over ℂ; it should be restricted to primes not dividing the discriminant, or use the Deligne–Pappas space; affects the proof; corrected in print at Deligne–Pappas, Compositio Math. 90 (1994), introduction p. 59 and §2.4 p. 65.

## For the human reviewers

- none
