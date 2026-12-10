# Review of HodgeTateAndCanonicalSubgroups (pull request #5144 at 389e90f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 61 changed lines since `280fad0`. I checked the new sections 5.14 and 5.15 (the characteristic-p Hilbert Igusa tower and its monodromy) against Deligne–Ribet §4, printed pp. 254–258, together with every supplier section and library declaration they cite and the four old lines that gain a sentence. The mathematics holds as stated, including at `p = 2` and, in 5.14, at ramified p; the restriction of 5.15 to unramified p is justified, since Deligne–Pappas (1994) shows that the compactification Deligne–Ribet rely on is not proper at ramified primes. Accepted with no finding: two small corrections (a sentence of the description and a cross-reference in a Check of 5.15), no format notes, and nothing left for a human to decide.

## C01 — The description says that 5.14 cites H2.10, but only 5.15 does

A reader who follows the new edge between the two roadmaps looks for H2.10 in 5.14 and finds nothing. The description's note "HodgeTateAndCanonicalSubgroups 5.14 and 5.15 cite HilbertModularVarietiesAndShimuraCurves H2.10" does not match the head. The needs line of 5.14 (README line 1555) cites H2.2, H2.2b, H2.5 and H2.6 only, and 5.14's text never mentions H2.10. Only the needs line of 5.15 (line 1577) and its proof route cite it. The sentence would read: "HodgeTateAndCanonicalSubgroups 5.15 cites HilbertModularVarietiesAndShimuraCurves H2.10."

## C02 — The F = ℚ Check of 5.15 restates a monodromy statement that AlgebraicModularFormsAndSerreWeights §3.5 owns, without citing it

The first Check of 5.15 (line 1581) says that every Igusa curve has "monodromy all of `(ℤ/p^m)^×`". AlgebraicModularFormsAndSerreWeights §3.5 (on main) states this for the elliptic tower in its API ("modulo `p^m`, the full unit monodromy `(ℤ/p^m)ˣ` on the tower"). It uses the Verschiebung-generator cover of ModularCurvesPartII §11.1, whereas 5.14 trivialises `E[p^m]^et`. Without a citation, an implementer cannot see that the Check is meant to agree with that roadmap's statement on another carrier. A clause at the end of the Check would tie them together: "(the elliptic statement is AlgebraicModularFormsAndSerreWeights §3.5, on the cover of ModularCurvesPartII §11.1)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.14: étale-local form `A[p^m]^et ≅ 𝒪_F/p^m` | F = ℚ(√2), p = 2 ramified, ordinary point; the non-free module `(𝔽₂[π]/π)²` | Rapoport: `dim A[𝔭^∞] = 2`, étale height 2, `T_p(A^et)` torsion-free of ℤ₂-rank 2, so free of rank 1 over `𝒪_𝔭`; non-free module excluded | holds at ramified p and at p = 2 |
| 5.14: the annihilator of `A[p^m]^0` is `A^∨[p^m]^0` | ranks under the perfect pairing `e_{p^m}` | annihilator rank `p^{2mg}/p^{mg} = p^{mg}`, equal to the rank of `A^∨[p^m]^0`; inclusion from vanishing on fibres (R07.1.4 (iii)) | equality holds |
| 5.14: torsor degree `#(𝒪_F/p^m)^×` | F = ℚ, p = 5, m = 1; ℚ(√5), p = 2, m = 1, 2; real quadratic, p = 3 inert | 4; 3 and 12 (`16 − 4`); 8 against `#GL₂(𝔽₃) = 48` | matches the first and third Checks |
| 5.14: multiplicative form | `t_{ψ∘u}`; `t_ψ(bx)`; wrong model `u⁻¹∘t_ψ` | `t_{ψ∘u}(x)(a) = e(uax, ψ(1)) = (u·t_ψ(x))(a)`; `t_ψ(bx) = b·t_ψ(x)`; inverse convention excluded | holds |
| 5.14: moduli interpretation | supersingular E (p-rank 0); real quadratic F, p split, p-rank 1 | `p^m ≤ p^0` fails; `p^{2m} ≤ p^m` fails; ordinary: closed immersion of equal rank `p^{mg}`, hence an isomorphism | holds; the second Check is right |
| 5.14: tower map `ψ′(x mod p^m) = [p]ψ(x)` | well-definedness; kernel; ℚ(√5), p = 2 | `[p]ψ(p^m y) = ψ(p^{m+1}y) = 0`; kernel of order `p^g`; `12/3 = 4 = 2²` | holds |
| 5.15: monodromy character `ρ_m` | commutative torsor; compare a `GL₂`-torsor | `σ(y·h) = y·ρ(σ)h` is independent of y only because the group is commutative; `ρ(στ) = ρ(σ)ρ(τ)` | holds |
| 5.15: `ρ_m` surjective ⇔ `Ig_m ⊗ 𝔽̄_p` connected | fibre is a torsor | orbit is `y·im ρ_m`, transitive iff the image is the whole group; fibre nonempty, as Mathlib's lemma requires | holds |
| 5.15 Checks | split p = 3, p = 5; ℚ(√5), p = 2; 2 split completely; F = ℚ, p = 2 | p = 3: diagonal = ker(norm) = {(1,1), (−1,−1)}; p = 5: two distinct subgroups of order 4; 12; `{±1}^g`; `#(ℤ/4)^× = 2` | all true |
| 5.15 against DR80 (4.5), (4.6) | DR80 lines 1188–1212, 1296–1323 (pp. 255–258) | DR80: p∤N, N ≥ 3, any p, full level or `𝒪⊗μ_N`, no evaluation condition; README: p unramified, N ≥ 4, Deligne–Pappas datum | narrower, and the README says why; DP94 p. 59 confirms the obstruction |
| 5.15 proof route (transfer through κ) | a nonempty open and closed part of `Ig_m ⊗ 𝔽̄_p` | finite étale over connected `X^ord ⊗ 𝔽̄_p` ⇒ surjective ⇒ nonempty pullback to Z′, contradicting DR80 (4.5) | sound |
| Appended sentences (Scope, Layer 5 Dependencies, two supplier contracts, Tau Ceti list) | the sections and declarations they name | every named section exists and says what is attributed to it; `fiber` needs a separably closed Ω, `monodromyEquivalence` a connected S | true |
| Headline of Suggested.lean (unchanged) | `#check @` of both declarations | `p ≠ 2`, `‖a‖^(p−1) ≤ ‖p‖`, finite projective cocommutative Hopf algebra of rank `p^n` over `O_C` | agrees with §0.5 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.14 | HilbertModularVarietiesAndShimuraCurves H2.2 | main, line 460 | yes: the Deligne–Pappas model over `ℤ_(p)` with universal HBAV and `𝔡⁻¹⊗μ_N` level (H1.6) | |
| 5.14 | HilbertModularVarietiesAndShimuraCurves H2.2b | main, line 500 | yes: `X_DP` is a scheme | |
| 5.14 | HilbertModularVarietiesAndShimuraCurves H2.5 | main, line 534 | yes: `X_R` open, smooth of relative dimension g | |
| 5.14 | HilbertModularVarietiesAndShimuraCurves H2.6 | main, line 570 | yes: the ordinary locus is open and lies in `X_R`, for every p | |
| 5.14 | AbelianSchemesAndArithmeticModuli A3.5 | main, line 1076 | yes: `e_n` for every n ≠ 0, Cartier-perfect, natural for homomorphisms | used at `n = p^m` in characteristic p |
| 5.14 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.4 | main, line 398 | yes: (iii) the vanishing locus of a map out of a multiplicative group is open and closed | |
| 5.14 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.1 | main, line 2685 | yes: the multiplicative summand over a perfect field | |
| 5.14 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.2 | main, line 2714 | yes: `G^m ⊂ G^0` for a `BT_N` of constant étale and multiplicative ranks | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.2 | main, line 460 | yes | as for 5.14 |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.5 | main, line 534 | yes: at unramified p, `X_DP = X_R` is smooth | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.6 | main, line 570 | yes | |
| 5.15 | HilbertModularVarietiesAndShimuraCurves H2.10 | this pull request's head, line 658 | yes: (ii) `X^ord` nonempty and geometrically irreducible; (iii) κ surjective on `𝔽̄_p`-points, with ordinary preimage | supplier addition, reviewed with its own folder |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.fiber` | `TauCeti/AlgebraicGeometry/FiniteEtale/Fiber.lean:271` | yes, for Ω separably closed | |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.monodromyEquivalence` | `TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Monodromy.lean:83` | yes, under `ConnectedSpace S` | |
| 5.15 | Tau Ceti `TauCeti.FiniteEtaleScheme.isConnected_iff_connectedSpace` | `TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Connected.lean:76` | yes | |
| 5.15 | Mathlib `CategoryTheory.FintypeCat.Action.isConnected_iff_transitive` | `Mathlib/CategoryTheory/Galois/Examples.lean:156` | yes, for `Action FintypeCat G`; the route transports it to continuous actions | |

- Previous review of this folder (at `c6ed07f`) accepted it with no findings, so there was nothing to repair. The record against the merge base holds: no layer is removed or retitled, 2 headings are added, and the four old lines change only by a sentence appended at their end.
- Source locators checked: all 6 DR80 locators of the change (5.14: p. 255, pp. 255–256; 5.15: p. 255, pp. 255–256, (4.5) pp. 256–258, (4.6) p. 258), DR80 lines 1121–1323. Also DP94, introduction p. 59 and §2.4 p. 65, for the ramified range. None of the 15 seeded-sample targets lies in the changed text.
- Library declarations opened at the pins: `TauCeti.FiniteEtaleScheme` (`Basic.lean:67`), the three Tau Ceti declarations and the Mathlib lemma in the table, and the `FiberFunctor (fiber x)` instance (`Galois/Category.lean:107`, under `PreconnectedSpace S`). The contract's commit hashes equal the pins.
- Cross-roadmap citations resolved: 10, as in the table, plus H1.6 (`𝔡⁻¹⊗μ_N` level). For ownership I also read AlgebraicModularFormsAndSerreWeights §3.5, ModularCurvesPartII §11.1, AlgebraicModularFormsAndSerreWeightsPartII line 1296 (which gives the ordinary Igusa tower to this roadmap) and ShimuraCompactifications' downstream-ownership paragraph.
- Automatic checks: every check passes on this folder, and my rerun reports no failure in it. The dependency check prints `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at line 55. `#check @` of both declarations shows every binder of the README statement. The pull request does not change the file, and 5.15 is not statable at the pins (no Hilbert–Blumenthal moduli), so no headline is missing.
- Open pull requests: the seven broad revisions that the overlap report lists change only line 817 of this README (§2.7's needs line). They conflict with this pull request only in AutomorphicGaloisRepresentationsPartII, so no order is needed for this folder. No id cited here is dropped elsewhere.
- Overlap check: read PerfectoidShimuraVarieties, AutomorphicBundles, CohomologyComparisons (closest lists), and AlgebraicModularFormsAndSerreWeights, ModularCurvesPartII, ShimuraCompactifications. One object is shared: the full unit monodromy of the elliptic (F = ℚ) Igusa tower, whose owner is AlgebraicModularFormsAndSerreWeights §3.5 (C02). The characteristic-p Hilbert Igusa tower and its monodromy are this roadmap's (5.14–5.15); no open roadmap pull request I could read mentions it.

Source independence: changed passages only; 8 passages compared with 1 source (5.14's opening, torsor and moduli bullets; 5.15's three assertions, scope paragraph and proof route, against DR80 pp. 255–258), with nothing shared beyond formulas and phrases of at most four words. The proof route of 5.15 transfers (4.5) through H2.10 (iii) and does not follow DR80's Frobenius-element proof. Largest share is DLLZ-adic, 43 of the README's citation marks. Contents were not compared, since the change adds, removes or reorders no layer.

Research link: Layers 0–5 are the Hodge–Tate and canonical-subgroup inputs of Scholze (2015) and of Birkbeck–Heuer–Williams (2019) for overconvergent Hilbert modular forms. 5.15 is Deligne–Ribet (1980) Theorem (4.5), whose Corollary (4.6) gives their q-expansion principle (5.4)–(5.5), p. 260. Rests on the README's summary and on DR80 §§4–5.

## Not verifiable

- DR80 is an image-only scan read through recognised text. The OCR garbles some symbols (the polarization module appears as "の"), but the theorem numbers, printed pages and hypotheses of pp. 254–258 are legible, and every statement above was read there.

Automatic checks set aside as false positives: my rerun of the automatic checks, which did not know this pull request's own folders, reports its four other changed roadmap folders (ArithmeticFuchsianGroups, AutomorphicGaloisRepresentationsPartII, QuaternionArithmetic, QuaternionicModularForms) as changes outside the folder; each is this pull request's own and has its own review. The citation resolver reports the two declarations named in "How to read the build" as found nowhere; they are declared in this roadmap's `Suggested.lean`, which elaborates.

## Source issues

- **Error** in DR80 at §4, printed p. 255: the source says Rapoport's full-level moduli space has a compactification proper and smooth over `ℤ[1/N]`, so its geometric components agree with those over ℂ; it should be restricted to primes not dividing the discriminant of K, where Rapoport's space is not proper; affects a stated result ((4.5)–(4.6) at ramified primes); corrected in print at Deligne–Pappas, Compositio Math. 90 (1994), introduction p. 59 and §2.4 p. 65.

## For the human reviewers

- none
