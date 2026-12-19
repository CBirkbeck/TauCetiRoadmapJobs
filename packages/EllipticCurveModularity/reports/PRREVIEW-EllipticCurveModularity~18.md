# Review of EllipticCurveModularity (pull request #7218 at 3f5f37d)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 688 changed lines since `f50dae0`. I checked that this head repairs both findings and all five small corrections of the previous review, recomputed every computation and Check of Layer R29.7 (the subgroup enumerations in `GL₂(𝔽₃)` and `GL₂(𝔽₅)`, the two modular-curve computations, the seven j-invariants, the two Skinner–Wiles curves), elaborated `Suggested.lean` with the new `seven_exceptional_j`, and reopened the supplier sections the repairs cite. No finding remains: accepted, with one small correction and two format notes on untouched text, none blocking. The maintainers still decide whether the project wants this second route to modularity over ℚ beside EllipticCurveModularityTotallyReal §4.4.

## C01 — The supplier contracts do not list NeronModelsAndSemistableAbelianVarieties §§1.3 and 1.5, which §R29.7.3 now needs

The *Needs:* line of §R29.7.3 (README line 1602) now cites NeronModelsAndSemistableAbelianVarieties §§1.3, 1.5, 3.10, 5.1, 5.1a and 6.11, the first two for extending the action of inertia to the Néron model. The paragraph of "Exact supplier contracts" that lists what Layer R29.7 takes from that roadmap (line 2198) still reads "§§3.10, 5.1, 5.1a and 6.11 the criteria of good and potentially good reduction and the connected–étale filtration", so a reader of the contracts does not learn that the extension property is used.

Suggested wording: "§§1.3 and 1.5 the extension of morphisms and homomorphisms to Néron models, and §§3.10, 5.1, 5.1a and 6.11 the criteria of good and potentially good reduction and the connected–étale filtration".

## N01 — Untouched text: three links in the README point at ModularForms headings that no longer exist

README lines 495, 582 and 1363 link to the anchors `#layer-5-strong-multiplicity-one-and-…`, `#layer-8g-galois-stability-…` and `#layer-7-l-functions`; ModularForms's Layers 5, 7 and 8 now carry other titles.

## N02 — Untouched text: "Scope and ownership" names RankZeroOneBSD, which is not a roadmap

README line 2029. The roadmap on `main` is RankZeroOneBSDPartII.

## Previous findings

- R01 (the monomial sentence of the third Check of §R29.7.5): repaired. Line 1741 now reads "every monomial contains y or z"; of the eleven monomials every one contains x or y and every one contains y or z.
- R02 (`seven_exceptional_j` missing): repaired. `Suggested.lean` states it on `WeierstrassCurve.torsionGaloisRepresentation` and `Representation.IsAbsolutelyIrreducible`, with `cyclotomicSubgroup` and the instance `fact_prime_five`; §R29.7.6, the module docstring and the list of definitions in the README name them. Mathlib at the pin has `Nat.fact_prime_three` and no instance for 5 on ℕ, so the instance duplicates nothing.
- C01 (Skinner–Wiles Theorems A and B): repaired, "Theorem A of §4.5, p. 74, is the version over a totally real abelian field, and Theorem B, p. 75, the version over any totally real field under their Hypothesis H".
- C02 (the omitted hypothesis of ClassicalSerreModularity §I.1): repaired in the contract ("an unramified quotient on the decomposition group whose reduction is the trivial constituent 1") and in §R29.7.7 ("the unramified quotient reduces to the constituent 1"), with the reason (`φ₁` is ramified at p).
- C03 (faithful action of inertia): repaired. Item 2 of §R29.7.3 states the embedding, the route derives it from the Néron mapping property, and the *Needs:* line adds §§1.3 and 1.5 of the supplier; this brings out C01 above.
- C04 (Zywina's Theorem 1.2 is for curves without complex multiplication): repaired in §R29.7.4, in the reference and in the docstring of `three_pair_j`.
- C05 (the description omits the three new suppliers): repaired; the description names them with their sections.
- N01 (Elkies reference): repaired. N02, N03: untouched text, carried as N01 and N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §R29.7.1, items 1–3 | `y²=x³+1`, `y²=x³+2`; determinant of `V_p(E)⊗ψ` | twist of `x³+D` by d is `x³+d³D`; 2 is not a cube times a sixth power; determinant `ε·ψ²` | holds; exclusion of j = 0 needed | none |
| §R29.7.2, item 2 | all 55 subgroups of `GL₂(𝔽₃)`, all 466 of `GL₂(𝔽₅)` | hypotheses hold for 33 and 162 subgroups; each fixes an `𝔽_p`-line or is conjugate to `M_p`: 0 exceptions | holds | none |
| §R29.7.2, Checks | `M_p`, `M_p∩SL`, `N_s(5)`, `N_ns(3)`, `N_ns(5)`, `⟨[[0,1],[2,0]]⟩` | 3 and 15 conjugates; both `∩SL` of order 4; 32 with `∩SL` nonabelian of order 8; 16 with `∩SL` nonabelian of order 8; 3 Sylow 2-subgroups, all conjugate to `M₅`; order 8, det 3, `∩SL` of order 2 | all true | none |
| §R29.7.3, item 2 (restated) | cyclic subgroups of `SL₂(𝔽₃)`; `y²=x³−x`, `y²=x³+1` over `𝔽₅` | orders {1,2,3,4,6}; 8 points (trace −2, ordinary); 6 points (trace 0); `1728 ≡ 3 mod 5`; `M₃` has element orders {1,2,4}, `M₅` {1,2,4,8} | holds: only supersingular j in characteristic 5 is 0, automorphism group of order 6 | C01 |
| §R29.7.4; `five_isogeny_three_pair_j` | discriminant in t; quartic invariants; rational roots of both relations | `(w⁶+10w³+6w+5)²+108w² = A(w)²B(w)` identically; I = 241, J = −7378; v = −8 with t = 9/2, −2/3; v = −125/8 with t = −32/3, 9/32 | holds | none |
| `three_pair_j` | j = 0, 1728, 8000, −3375, −32768; the four values of R29.1 | t = −1, 3; none; 9, −1/3; none; −9, 1/3; none for the four | holds for every curve; CM clause now stated | none |
| §R29.7.5; `three_isogeny_five_pair_j` | `E₀`: `c₄`, `c₆`, Δ; `#E₀(𝔽₇)`; `s²` at the seven affine points | 241, −3689, 225; 8; 185/4, 8, 0 at (2,−4), pole at (1,−1) with numerator −11, 5/4, 17, −15 | holds; no nonzero value is a square | none |
| §R29.7.5, third Check (changed) | the eleven monomials; (1:−1:2), (1:0:0), (0:0:1) | terms 6, −3, 20, 3, −38, 4, 24, 2, −14, −28, 24, sum 0; both other points give 0; every monomial has x or y, and y or z | true | none |
| §R29.7.6; `seven_exceptional_j` | the seven values against both relations of R29.1 and the relation at 3; 1728 | 11³/2³, −29³41³/2¹⁵: v only and t; last four: u and v, no t; 0: u = −3, −27, t = −1, 3, no v; 1728: none | holds; Lean hypotheses are the README's (Burnside form, rank 2) | none |
| §R29.7.6, Checks | factorisations; `j − 1728` | 29³·41³ = 1680914269; `−13·31²/2³`, `−11²·13·1051²/2¹⁵`: 13-adic valuation 1 in both | true | none |
| §R29.7.7 | `E₀(j)` for −25/2 and 11³/2³; `y²=x³−x²−8x+112` | j recovered, Δ = `j²/(j−1728)³` in both; `j−1728 = −59²/2`, `−13·31²/2³`; `c₄ = 400`, Δ = `−2¹³·5⁴`, j = −25/2 | holds; the supplier's hypothesis on the unramified quotient is met | none |
| §R29.7.8 | 11a1 at 2 | `X²+2X+2` mod 3: companion matrix of order 8; `M₃` has no element of order 8 | holds | none |
| §R29.3, existence | its inputs | EllipticCurveModularityTotallyReal §4.2 exists at this head and starts from one modular curve | holds | none |
| Hauptmodul relations (seeded sample) | Barrios, Theorem 2.3 and Table 1 (barrios lines 250–259) | `j₃,₂ = (t+27)(t+3)³/t`, `j₅,₂ = (t²+10t+5)³/t`, any field of characteristic 0 | locator verified | none |
| The 15-isogeny boundary (seeded sample) | DDT, proof of Theorem 3.48, printed p. 102 (ddt lines 3769–3781) | four non-cuspidal points of `X₀(15)`; each of the four values has rational u and v | verified | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R29.7.1 | EllipticCurveModularityTotallyReal §2.1 | yes, this head | yes | change of coefficient prime |
| §R29.7.1 | AutomorphicGaloisRepresentations §§1.5, 3.10 | yes, main | yes | newform realisation; Hilbert constructor |
| §R29.7.1 | GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2 | yes, main | yes | newform dictionary |
| §R29.7.1 | EllipticCurves Layer 5; ArithmeticGaloisRepresentations §§5.3, 6.1–6.2 | yes, main | yes | twists; recognition; Tate module |
| §R29.7.2 | ArithmeticGaloisRepresentations §§4.1–4.2, 6.1–6.2 | yes, main | yes | complex conjugation; Borel and Cartan subgroups |
| §R29.7.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.2–R07.5.4 | yes, main | yes | inertia on `E[p]` by reduction type |
| §R29.7.3 | NeronModelsAndSemistableAbelianVarieties §§1.3, 1.5 | yes, main | yes | extension of generic morphisms from smooth schemes; extension of homomorphisms; not in the contracts (C01) |
| §R29.7.3 | NeronModelsAndSemistableAbelianVarieties §§3.10, 5.1, 5.1a, 6.11 | yes, main | yes | the faithful action is now derived in the section |
| §R29.7.3 | EllipticCurves Layers 1, 3, 4, 5 | yes, main | yes | |
| §§R29.7.4–R29.7.5 | ModularCurvesPartII §§3.9, 5.6, 9.4, 9.7 | yes, main | yes | §9.7: a curve with image in H gives a point of `Y_H` for every j; the converse excludes 0 and 1728 |
| §§R29.7.4–R29.7.5 | AdelicImagesAndModularCurves §§2.1, 5.2 | yes, main | yes | Cartan subgroups; points and images |
| §§R29.7.4–R29.7.5 | EllipticCurves Layers 2, 6 | yes, main | yes | torsion; Mordell–Weil |
| §R29.7.7 | EllipticCurveModularityTotallyReal §4.3 | yes, this head | yes | CM curves |
| §R29.7.7 | ClassicalSerreModularity §I.1 | yes, main | yes | all hypotheses of `I.1/residually-reducible-ordinary-lifting` now in the contract and met |
| §R29.7.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.2–R07.5.3; NeronModelsAndSemistableAbelianVarieties §6.11 | yes, main | yes | ordinary shape on inertia |
| §R29.7.7 | FaltingsFinitenessAndIsogenyTheorems §§R28.6.2–R28.6.3 | yes, main | yes | semisimplicity; Tate Hom |
| §R29.7.7 | EllipticCurves Layers 1, 4 and 5 | yes, main | yes | |
| §R29.7.8 | EllipticCurveModularityTotallyReal §§2.4, 2.5 | yes, this head | yes | the two seeds |
| §R29.3, existence | EllipticCurveModularityTotallyReal §4.2 | yes, this head | yes | |
| §R29.3, existence | GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2; AutomorphicGaloisRepresentations §3.10 | yes, main | yes | unchanged |

- Changed passages: Layer R29.7, the overview and build guide, the existence section of R29.3 and its Dependencies, Downstream consumers, Scope and ownership, supplier contracts, References, and seven Lean declarations. The merge base has six layers and the head seven; no layer or item is removed or retitled.
- Source locators read against the text this round (2): barrios Theorem 2.3 and Table 1; ddt proof of Theorem 3.48, p. 102. The 16 locators of flhs, cdt, bcdt, elkies, zywina and skinner-wiles were read by the previous round; the passages citing them are unchanged except as listed under "Previous findings".
- Library declarations opened at the pin (3): Tau Ceti `WeierstrassCurve.torsionGaloisRepresentation` (`TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/Representation.lean`, a `Representation (ZMod n) (K ≃ₐ[F] K)` on the n-torsion points); `Representation.IsAbsolutelyIrreducible` (`TauCeti/RepresentationTheory/Irreducible/Absolute.lean`: positive `finrank` and span of the image equal to all endomorphisms); Mathlib `Nat.fact_prime_three` (no counterpart for 5).
- Cross-roadmap citations resolved: the 20 rows above, each heading found on `main` or at this head; the texts of NeronModelsAndSemistableAbelianVarieties §§1.3 and 1.5, ClassicalSerreModularity §I.1 and ModularCurvesPartII §9.7 reread.
- Dependency check: `depcheck: 52 roadmaps, 192 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` gives 16 `sorry` warnings and nothing else. `#check` of `seven_exceptional_j`, `cyclotomicSubgroup`, `HasRationalSubgroupPair` and `three_pair_j`: the elaborated types match the README and lose no binder. The four new theorems close with none of `simp`, `rfl`, `decide`. Every automatic check passed.
- Title and description against this head: the eight sections, the seven declarations, the three new suppliers and their sections, the sections of EllipticCurveModularityTotallyReal used (§§2.1, 2.4, 2.5, 4.2, 4.3; §4.4 not used) all agree. The other open pull request that changes this README is named in the merge-order block with the rule for which is rebased.
- Files changed outside the two roadmap folders of the pull request: none.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, EllipticCurveModularityTotallyReal, AlgebraicModularFormsAndSerreWeights; none states the points of `X₀(45)/w₉` or `X₀(75)/w₂₅` or the seven j-invariants, so this roadmap owns them. Modularity over ℚ is stated both here (§R29.7.8) and as the case K = ℚ of EllipticCurveModularityTotallyReal §4.4, with different routes and the division of ownership stated in both; this is for the human reviewers.

Source independence: changed passages only: the 9 passages compared with 6 sources by the previous round are unchanged, and the 5 passages this head rewrites (item 2 of §R29.7.3 and its route, the CM clause of §R29.7.4, the twist paragraph of §R29.7.7, two reference entries) cite no new locator and reproduce no source sentence; largest share flhs, 14 of 31 locators in the changed text; contents of the new layer compared with flhs: independent, the order being forced by the Needs lines R29.7.2 → R29.7.3 → R29.7.6 → R29.7.7 → R29.7.8.

Research link: Layer R29.7 is the Breuil–Conrad–Diamond–Taylor proof (2001; Conrad–Diamond–Taylor 1999, Lemma 7.2.3) of modularity over ℚ, organised as Freitas–Le Hung–Siksek (2015) organise it, with Skinner–Wiles (1999) for the residually reducible curves. This rests on the README's References and the texts read.

Scope: mainstream mathematics — the new targets are stated in Conrad–Diamond–Taylor, J. Amer. Math. Soc. 12 (1999); Breuil–Conrad–Diamond–Taylor, J. Amer. Math. Soc. 14 (2001); Skinner–Wiles, Publ. Math. IHÉS 89 (1999); Freitas–Le Hung–Siksek, Invent. Math. 201 (2015). The JAMS venues were read on the authors' copies, IHÉS on Numdam, and Freitas–Le Hung–Siksek on arXiv; no author matches kim-em.

## Not verifiable

- Serre–Tate 1968 (§2, Theorem 2 and Corollary 2, pp. 496–498): no legal copy found; §R29.7.3 now derives the faithful action from the supplier's Néron mapping property, so the step no longer rests on the citation alone.
- Wiles 1995 (Chapter 5); Langlands 1980; Tunnell 1981; Breuil–Diamond 2014, Théorème 3.2.2; Kisin 2009, Theorem (3.5.5): not fetched; cited for background of supplier sections.
- The volume data added to the Elkies reference (editors, series number 7, 1998) were not checked against the publisher's page.
- Seeded targets "Curve-level residual attachment", "Conductor specialization", "R29.1" beyond the two relations above, "Exhaustive Γ₀ decomposition", "Elliptic coefficient summability" and "Quadratic base change factorization": untouched text the change does not affect; not re-checked.

## Source issues

- **Misprint** in cdt at Lemma 7.2.3, p. 34 of the author's copy: the source says the third j-invariant is 5·29³/2⁵; it should be −5·29³/2⁵, as bcdt, Introduction, case (3) has it; affects a stated result.
- **Error** in cdt at Lemma 7.2.3, p. 34 of the author's copy: the source concludes that j_E lies in a three-element set; it should conclude that E is isogenous to such a curve, since j = −29³·41³/2¹⁵ meets the hypotheses; affects a stated result.
- **Error** in cdt at the proof of Lemma 7.2.3, p. 35 of the author's copy: the source says that X₀(45)/W₉ has at most four rational points; it should say at most four non-cuspidal points, since the curve has eight, four of them cusps; affects the proof.

## For the human reviewers

- Modularity over ℚ is planned twice: EllipticCurveModularityTotallyReal §4.4 (case K = ℚ) and §R29.7.8 here (the refereed Breuil–Conrad–Diamond–Taylor route); README lines 1852–1854. The maintainers decide whether both are wanted.
