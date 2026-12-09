# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 112 changed lines since `a0d9a08`. I checked the repair of the previous review's finding and three corrections, the new §1.7 with its proof route, the two supplier contracts it now declares on PadicDifferentialEquationsAndRigidCohomology, the citation of ArithmeticGaloisRepresentations §1.15 in §9.2, and the new scope, consumer and reference lines; every statement in them holds on the instances I computed, and no finding remains. There is one small correction (the name given to Wan's theorem) and no format note; nothing is left for a human to decide.

## C01 — The facial decomposition of contract (a) is called "the boundary decomposition theorem of Wan93", a name the cited passage of XZ does not use

A reader who looks for the theorem behind (a) is given two names for it and a pointer that does not carry the second one. In the contract `gap:toric-exponential-sum-ordinarity` (lines 2825–2832) the statement is headed "Facial decomposition" and then "(a) is the boundary decomposition theorem of Wan93"; the reference entry (lines 3050–3052) says the theorem "is cited by name, as XZ apply it in the proof of Lemma 5.4.3, p. 63". At that place (XZ line 3006, p. 63) Xu–Zhu call it Wan's criterion for ordinariness and give the locator: their [84], compared with Theorem 3.1 of their [85] (Wan, *Variation of p-adic Newton polygons for L-functions of exponential sums*, Asian J. Math. 8 (2004)), with Corollary 2.6 of [85] for the diagonal criterion (b). The words "boundary decomposition" occur nowhere in XZ. I could not read Wan93 to see which of its theorems carries that name, and Wan's papers use "facial" and "boundary" for different decompositions.

Would cite (a) as XZ do: "Wan's ordinarity criterion (Wan93; restated as Theorem 3.1 of Wan's 2004 *Variation* paper), and (b) as Corollary 2.6 there", and keep "boundary decomposition" only if Wan93 itself gives the facial statement that name. KloostermanSheavesAndBesselIsocrystals already cites the 2004 theorem numbers for the same contract. The statement of (a) is unaffected.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.7 identity `det(1 − F_a T) = L(f_a, T)^{(−1)^r}` | trace `(−1)^{r−1}S_m`; `r = 2`, `𝔽₂`, `a = 1` | `exp(−(−1)^{r−1}Σ S_m T^m/m) = L^{(−1)^r}`; `(−1)^r = (−1)^{N−1}` for `N = r − 1`; `S₁ = 1`, `1 + T + 2T²` | holds |
| §1.7 polytope: degree | simplex `e₁, …, e_N, −Σe_i`; `N = 1, 2` | `N + 1` unimodular cones, volume `(N + 1)/N!`, so `N!·Vol = r`; `N = 1`: `[−1, 1]`, length `2` | holds |
| §1.7 facets diagonal with `det = ±1` | `N = 2`: `(e₁, e₂)`, `(e₁, −e₁−e₂)`, `(e₂, −e₁−e₂)` | determinants `1, −1, 1`; `S(V)` trivial, exponent `1`, so `p ≡ 1 (mod 1)` for every `p` | holds |
| §1.7 nondegeneracy at small `p` | `N = 2`, `p = 2, 3`, facet `x + a/(xy)` | log derivatives `x − a/(xy)`, `−a/(xy)`; second never zero on the torus; facet `x + y`: `x`, `y` | holds |
| §1.7 Hodge numbers | `N = 1`: `w(u) = |u|` on `ℤ` | `Σ t^{|u|} = (1 + t)/(1 − t)`; times `(1 − t)`: `1 + t`; general `(1 + t + ⋯ + t^N)`, slopes `0, …, r − 1` once | holds |
| §1.7 normalization `Kl_r⁰` | `q = p^m`, degree `d`; `r = 2, 3` | `χ_c(F_a) = c^{−dm(r−1)}`, `v(c^{dm}) = 1/2`, shift `−(r − 1)/2`: `±1/2`; `−1, 0, 1`; `r = 3`: `c^{−2dm} = q^{−d}`, the twist `(1)` | holds |
| §1.7 Checks 1–2 | `𝔽₂`, `a = 1`; `𝔽₃`, `a = 1, 2` | sums `1`; `ψ(2) + ψ(1) = −1`, `2ψ(0) = 2`; polynomials `1 + T + 2T²`, `1 − T + 3T²`, `1 + 2T + 3T²`; slopes `0, 1` each | holds |
| §1.7 Check 3 | `xyz = 1` in `(𝔽₃ˣ)³` | `(1,1,1)`, three permutations of `(1,2,2)`; `(2,2,2)` has product `2`; trace `1 + 3ψ(2) ≡ 1`, a unit | holds |
| §1.7 Check 4 and unit claim | slope sums; `Kl₂(a)` over `𝔽_q` | `0 + ⋯ + (r−1) = r(r−1)/2`; sum of `q − 1` roots of unity `≡ −1 mod (1 − ζ_p)` | holds |
| §1.7 locators | Sperber p. 26, p. 15; XZ p. 62, p. 63 | Sperber: `p ≥ n + 3`, `r = n + 1`, so `p ≥ r + 2`; XZ 5.4.2 (ii)(a): slopes `−(n−1)/2, …, (n−1)/2` at every closed point | holds |
| Contract hodge-bound | `f = Σ a_i x_i` (unimodular simplex at the origin) | `S_m = (−1)^N`; `exp(Σ S_m T^m/m)^{(−1)^{N−1}} = 1 − T`; degree `N!·Vol = 1`; `H(k)`: coefficients of `(1−t)^N/(1−t)^N = 1` | holds |
| Contract ordinarity (b), "exactly when `p ∤ det`" | diagonal `f`, kernel vector of `V mod p` with support `J` | a common zero on the face spanned by `J` (monomial map of tori is surjective on `𝔽̄_q` points); no kernel if `p ∤ det`; `|S(V)| = [ℤ^N : Vℤ^N] = |det V|` | holds |
| Contract ordinarity (a), name and locator | XZ p. 63 | XZ: Wan's criterion, [84] with [85] Thm 3.1; README: "boundary decomposition theorem of Wan93" | C01 |
| §9.2 changed sentence | `g* = χ(g)^{−k−1}g⁻¹`; ArithmeticGaloisRepresentations §1.15 at this head | `(gh)* = h*g*`, `g** = g`; §1.15: characteristic `0`, `ε`-symmetric `*`-compatible nondegenerate form passes to `M^ss`; same hypotheses as the contract text | holds |

- Previous review, finding by finding. R01 (route of §1.7 unowned): repaired; the proof sketch (lines 529–544) derives the slopes from `gap:toric-exponential-sum-hodge-bound` and `gap:toric-exponential-sum-ordinarity`, both on the *Needs* line and stated under "From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology" with the slugs the plan declares. C01 (Sperber's range): repaired, "for `p ≥ r + 2`". C02 (Wan93 pages and locator): pages repaired (249–293); no theorem number, see C01 above. C03 (scope): repaired, both items now name §1.7 and §1.15.
- Merge base against head: 12 layers at both; no layer, section or item removed or renumbered; one heading added (§1.7). The removed contract text is replaced by a citation of the same content.
- Source locators checked against the text: 6. Sperber abstract (line 37), Proposition (2.1) (line 334, printed p. 15), Theorem (2.35) (line 537, printed p. 26); XZ Theorem 5.4.2 (ii) (lines 2941–2944, p. 62), Lemma 5.4.3 and its proof (lines 2948–3007, pp. 62–63), reference [84] (line 3393). Of the seeded sample only §9.2 falls in changed text, and its changed sentence carries a cross-roadmap citation, not a source locator.
- Cross-roadmap citations resolved at this head: ArithmeticGaloisRepresentations §1.15; KloostermanSheavesAndBesselIsocrystals §11.3 (cites this §1.7) and its two contracts of the same slugs, whose statements agree with the ones here; PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (§§RD.6.4, RD.6.7 present; no toric Hodge bound or ordinarity criterion stated there, so the contracts ask for nothing already provided).
- Declared gaps: both new slugs are in the plan's `gaps` and in the README with the same supplier; each `needs` gives its hypotheses (dimension `N`, nondegeneracy on faces away from the origin, every `p`).
- Library declarations: none in the diff; `Suggested.lean` is unchanged since the merge base.
- Elaboration: `lake env lean` on `Suggested.lean`: five "declaration uses `sorry`" warnings, nothing else. Automatic checks: all passed; the only note is the bare `import Mathlib`.
- Dependency check: `depcheck: 36 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's text: its paragraph on §1.7 (two contracts under the names KloostermanSheavesAndBesselIsocrystals uses, simplex with facets of determinant `±1`, Sperber's Proposition (2.1)) agrees with this head; the table of new units lists §1.7. Other open pull requests changing this README: none conflicts in this folder.

Overlap check: read KloostermanSheavesAndBesselIsocrystals (main and this head), MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology. Frobenius slopes of `Kl_r`: owner this roadmap (§1.7), cited by KloostermanSheavesAndBesselIsocrystals §11.3. Toric Hodge bound and Wan's criteria: owned by neither Kloosterman roadmap; both declare the same two contracts on PadicDifferentialEquationsAndRigidCohomology. Nothing else shared by the change.

Source independence: changed passages only; 5 passages compared with 2 sources (the §1.7 theorem and proof sketch against XZ Theorem 5.4.2 and the proof of Lemma 5.4.3 and against Sperber's abstract and Theorem (2.35); the two contracts against XZ p. 63), none shared beyond formulas and forced lists of hypotheses; largest share FSY, unchanged; no layer added, removed or reordered, so the arrangement was not compared again. AS89 and Wan93 could not be read.

Research link: the roadmap proves Fresán–Sabbah–Yu's (2018) theorems on motives of Kloosterman moments, with functional equations through Patrikis–Taylor potential automorphy; Yun (2013) is a further source. The new §1.7 is the ordinarity of Kloosterman sheaves after Sperber (1980) and Wan (1993), as Xu–Zhu (2019, Theorem 5.4.2) use it. README summary and references; XZ.

## Not verifiable

- Wan93 (Ann. of Math. 137): paywalled, recorded as uncertified; neither the name nor the number of the theorem behind contract (a) was read in it (C01 rests on XZ's citation of it).
- AS89 (Ann. of Math. 130): paywalled, recorded as uncertified; the degree and Hodge bound were checked only on computed instances and against XZ's use of them, p. 63.
- Wan's 2004 *Variation* paper (Theorem 3.1, Corollary 2.6): no legal copy found through the sources service; known only through XZ's citation.

## Source issues

- **Misprint** in XZ at reference [84], p. 71 (arXiv v2): the source gives the first page of Wan's Annals article as 247; it should be 249 (the publisher's record of the DOI, as the roadmap's manifest records it); affects nothing.

## For the human reviewers

- none
