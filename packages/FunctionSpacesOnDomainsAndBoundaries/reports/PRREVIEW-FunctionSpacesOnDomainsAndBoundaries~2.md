# Review of FunctionSpacesOnDomainsAndBoundaries (pull request #4808 at 29f3e74)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review, the overlap with SobolevPolynomialApproximation, by citing that roadmap for the compact embedding, the composition with `C^m` diffeomorphisms, the density on star-shaped domains and the polynomial Poincaré inequality on cubes, and the new route of §10.2 through its Bramble–Hilbert lemma is correct. No new problem was found in the changed passages; `Suggested.lean` elaborates with `sorry` as its only warning and no supplier is upward. One small correction remains (theorems still cited by a chapter or a year only), no format note, and one question; the books cited most could still not be read, which is left to the human reviewers.

## C01 — Several theorems are still cited by an author, a year or a chapter only

Gagliardo's two theorems now carry their numbers (Teorema 1.I and 1.II, pp. 289–290, which agree with the text). The principal results of §8.4 ("Lions–Magenes I, Chapter 2"), §9.2 (Rychkov 1999), §9.4 ("McLean, Chapter 3"), §9.5 (Jonsson–Wallin 1984; Jerison–Kenig 1995), §10.1 and §10.2 (Jones 1981) and §10.3 (Maz'ya–Poborchi, no place at all), and the second citations of §3.1 and §3.2 ("Nečas, Chapter 2"; "Leoni, Chapter 18"), still cannot be found in their sources without reading a chapter or a whole article. Each needs the theorem or section number from the text; I could not read these texts, so I cannot supply the numbers.

## Questions for the author

- §10.2 allows a disconnected `Ω` whose components have diameter at least `r`. Is that Jones' own hypothesis (his radius of `Ω`), or an extension of his theorem for connected domains? The article's page was again not readable from here.

## Previous findings

- R01 — repaired: §6.4 says the compact embedding "is SobolevPolynomialApproximation §4.3's"; §5.3 cites its §2.1 for `C^m` maps; the density item names §5.2; step 2 of §10.2 derives the inequality from §4.1, on the `*Needs:*` line and in the contracts.
- C01 — repaired: the route of §1.2 and the reference list read "Lemma 5.1" and "Lemma 5.2", as in the arXiv text.
- C02 — partly repaired: "Gagliardo 1957, Teorema 1.I" and "Teorema 1.II" with pp. 289–290; the other citations are unchanged (C01 of this report).
- C03 — repaired: the four names are now given "from revision `947c3088c0e` on", "`a4eec2ff116`", "`8f2d417937d`"; each revision of Tau Ceti adds the named declaration, and the body of `slobodeckijEnergy` there equals the one in `Suggested.lean`.
- C04 — repaired: the contract reads "`[H^{s₀,p₀}, H^{s₁,p₁}]_θ = H^{s_θ,p_θ}` for `1 < p₀, p₁ < ∞`", as the supplier states it.
- C05 — repaired: the Conventions define `X(Ω)` as "the quotient `X(ℝ^d)/X_{ℝ^d∖Ω}`", with the restriction map as an identification; §9.4 uses the same quotient.
- N01 — repaired: the heading is a plain comment.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 10.2 step 2, Poincaré of order `k` on a cube from SobolevPolynomialApproximation §4.1 | cube of side `ℓ`; `d=1,k=1,u=x` on `(0,ℓ)`; `|α|=k`; `p=∞` | `diam=√d·ℓ`, `ρ=ℓ/2`, `γ=2√d` (supplier's Check: `γ=2` at `d=1`); `ℓ^{k−|α|}+ℓ^{−|α|}·ℓ^k`; `‖x−ℓ/2‖_∞=ℓ/2`; `∂^α π_S u=0`; supplier covers `1≤p≤∞`, `j≤m=k−1` | true | none |
| 6.4 compact embedding, cited | supplier §4.3 with `k+1 → k` against `k → k−1`, `k≥1` | same map after the shift; supplier: bounded Lipschitz, `1≤p<∞`, as now stated | true | none |
| 5.3 integer orders for `C^m` maps, cited | supplier §2.1 at `k=m` | supplier: `Φ` of class `C^k`, derivatives of orders `1..k` bounded, inverse `C¹` bounded; gives boundedness, applied to `Φ` and `Φ⁻¹` | true | none |
| 6.4 density, comparison with supplier §5.2 | an annulus | bounded Lipschitz, star-shaped with respect to no point; so the statement here is not the supplier's | true | none |
| Conventions, restriction space as a quotient | `Ω=∅`; `Ω=ℝ^d`; `X=H^s` | subspace is `X`, quotient `0`; subspace `0` (density of `C_c^∞` in the Schwartz space), quotient `X`; equals §9.4's `H^s_{ℝ^d∖Ω}` | true | none |
| Conventions and 1.1, Gagliardo energy | Lean body against Tau Ceti at `947c3088c0e` | both: `∫⁻ z, ‖f z.1 − f z.2‖ₑ^p.toReal / ‖z.1 − z.2‖ₑ^(finrank + s·p.toReal) ∂μ.prod μ` | equal | none |
| 1.2 route, lemma numbers | DNPV Lemmas 5.1, 5.2 | 5.1: zero extension for support in a compact subset; 5.2: even reflection across `x_n=0` | true | none |
| 3.1, 3.2 Gagliardo's theorems | Teorema 1.I, 1.II | 1.I: `p>1`, trace space with two-sided bounds, printed pp. 289–290; 1.II: `p=1`, traces are `L¹(Γ)`, p. 290 | true | C01 |
| PseudodifferentialOperators §5.3 contract | supplier text | complex identity with `p₀≠p₁`, `1<p₀,p₁<∞`; real identity at one `p` | true | none |

The rows for the untouched statements stand as in the previous review, of `2e01f2c`.

- Source locators checked against the text: 4 (Di Nezza–Palatucci–Valdinoci Lemmas 5.1 and 5.2 at `DNPV2012` lines 1771 and 1831; Gagliardo Teorema 1.I and 1.II at `Gagliardo1957` lines 172 and 199, printed pages 289 and 290).
- Library declarations opened: Tau Ceti at `947c3088c0e` (`TauCeti/Analysis/Sobolev/Fractional/Basic.lean`: `slobodeckijEnergy`, `FractionalSobolev`), at `a4eec2ff116` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Trace/Infinity.lean`: `W1p.frontierTraceTop`), at `8f2d417937d` (`TauCeti/Analysis/FunctionalSpaces/BesovSpace.lean`: `TemperedDistribution.MemBesov`); each file is added by that revision, and all three are later than the pin `2fd255d`.
- Cross-roadmap citations resolved: SobolevPolynomialApproximation §2.1, §4.1, §4.3 and §5.2 on main, and PseudodifferentialOperators §5.3; all exist with the cited content.
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates with 34 `sorry` warnings and nothing else; the change removes one `#check` line and alters no statement, so the signature comparison of the previous review stands.
- Pull request text: the title and description name SobolevPolynomialApproximation §4.1 as a supplier, the scope boundary against it and the revisions of the declarations newer than the pin; nothing the head contradicts. No file outside the folder is changed.

Overlap check: read PDE, ClassicalApproximationSpaces, SobolevPolynomialApproximation; the compact embedding `W^{k+1,p}(Ω) → W^{k,p}(Ω)`, composition with `C^k` diffeomorphisms, density on star-shaped domains and the Bramble–Hilbert lemma are owned by SobolevPolynomialApproximation and are now cited, not restated; nothing else shared. No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages compared with 2 sources (Di Nezza–Palatucci–Valdinoci, Gagliardo), none shared; largest share Di Nezza–Palatucci–Valdinoci, 12 of about 40 numbered locators; contents not compared again, since the change adds, removes and reorders no layer. The books of Grisvard and Stein, next in share, could not be read.

Research link: Layers 9 and 10 state the extension theorems of Jones (1981) and Rychkov (1999) and the Besov trace theorem used by Jerison–Kenig (1995) for the inhomogeneous Dirichlet problem on Lipschitz domains; GalerkinMethodsAndLagrangeFiniteElements lists fractional spaces on domains as what its estimates lack. Rests on the README's references and scope section.

## Not verifiable

- Jones 1981 (§10.1, §10.2, in the sample and in the question above) and McShane 1934: the cached copies hold only the publisher's refusal page, not the articles.
- Grisvard, Stein (Chapter VI), Triebel 1978, Adams–Fournier, Leoni, Nečas, McLean, Lions–Magenes, Maz'ya–Poborchi, Rychkov 1999, Jonsson–Wallin 1984, Jerison–Kenig 1995: books or paywalled; not read. In particular the changed locator "Stein, Chapter VI, §3, Theorem 5" and the citation of Adams–Fournier, Theorem 3.41, for `C^m` maps were not checked against the books.

## Source issues

- none

## For the human reviewers

- **Not tested.** Grisvard's and Stein's books, second and third in share of the locators, and every other book cited, could not be read; wording and arrangement were compared only with Di Nezza–Palatucci–Valdinoci and Gagliardo. Layer 6 treats Whitney cubes, the regularized distance, the function `ψ`, special and then general domains, the order of Stein's Chapter VI, §1 to §3.
- **Licence.** The description of the pull request says that the theorem, section and page numbers cited from books and papers were not checked against the sources by the author.
- **Scope.** The supplier EllipticSystemsAndElasticity §7.1 is still an open pull request; the description names it as a dependency.
