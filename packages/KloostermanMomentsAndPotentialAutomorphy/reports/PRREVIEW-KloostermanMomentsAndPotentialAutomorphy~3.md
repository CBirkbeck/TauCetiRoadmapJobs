# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #4867 at bc16063)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 53 changed lines since `a0d9a08`. I checked the new §1.7, the replacement of the declared gap by ArithmeticGaloisRepresentations §1.15 in §9.2 and in the supplier contracts, the new consumer line and the two new references, and every statement in them holds on the instances I computed. One finding blocks: §1.7 is proved by Sperber's and Wan's `p`-adic (Dwork) theory of exponential sums, which neither this README nor any supplier it names provides, and its *Needs* line lists only definitions. There are three small corrections and no format notes, and nothing is left for a human to decide.

## R01 (P2) — The route of §1.7 needs the `p`-adic Hodge bound and Wan's ordinarity criteria for toric exponential sums, and neither this roadmap nor any supplier it names provides them

An implementer of §1.7 has nothing in the plan to build the proof on. The section says "The theorem is not derived from the sections above; it rests on the two cited results" (line 528). Its *Needs* line (line 546) lists §1.1, §0.2, §1.2 and CongruenceSpectralGap §4.2b. None of these contains a `p`-adic estimate. I read CongruenceSpectralGap §4.2b on main and PadicDifferentialEquationsAndRigidCohomology §§RD.6.95–RD.6.97 (the Kloosterman F-isocrystal) on main: they contain purity and local monodromy but no Frobenius slopes. The general inputs, the Adolphson–Sperber bound "Newton polygon on or above the Hodge polygon" and Wan's facial decomposition with his diagonal criterion, are stated nowhere in the project except as two supplier contracts that KloostermanSheavesAndBesselIsocrystals places on PadicDifferentialEquationsAndRigidCohomology (`gap:toric-exponential-sum-hodge-bound` and `gap:toric-exponential-sum-ordinarity`, at this head in that README under "From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology"). That roadmap now cites §1.7 for the scalar case in place of its own gap, so as things stand the need has moved to §1.7 without being met.

The smallest repair is to name the inputs. In §1.7's route and *Needs* line, and in the existing subsection "From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology" of the supplier contracts, cite the same two contracts on PadicDifferentialEquationsAndRigidCohomology, with the same slugs, and add one sentence of route along these lines. By §1.1 and the trace formula, `det(1 − F_a T | Kl_r)` is the `(−1)^r`-th power of the `L`-function of `x₁ + ⋯ + x_{r−1} + a/(x₁⋯x_{r−1})` on the torus. The facets of its Newton polytope are unimodular simplices, so the diagonal criterion holds at every `p`, and the facial decomposition gives Newton polygon = Hodge polygon, with slopes `0, 1, …, r − 1`. Stating the two results as targets of this roadmap would also repair it.

## C01 — Sperber's theorem covers `p ≥ r + 2`, not only `p > r + 2`

At line 526, "Sperber, Theorem (2.35), for `p > r + 2`" understates the source. Sperber works with `n` variables, so rank `r = n + 1`. Theorem (2.35) (p. 26) is a corollary of Proposition (2.1) (p. 15), which assumes `p ≥ n + 3`, and the abstract (p. 3) states the result for `p ≥ n + 3`. That is `p ≥ r + 2`, so `r = 3, p = 5` is in Sperber's range. Would write "for `p ≥ r + 2`". The Check at line 540 is unaffected, since `p = 3` fails both forms.

## C02 — The Wan93 citation gives no theorem or section, and its first page is 249

"Wan93, by the boundary decomposition" (line 526) and the reference entry (line 3009) name no theorem, section or page, so a reader cannot find the result that removes the condition on `p`. The Crossref record for DOI 10.2307/2946539 gives the article's first page as 249, not 247 (the 247 is also in Xu–Zhu's bibliography, entry [84]). Would give the number of the boundary decomposition theorem and of the Kloosterman application, and the pages as 249–293.

## C03 — Scope and ownership does not mention the new section or the new supplier section

The Layer 1 item of "This roadmap owns" (lines 2520–2525) lists normalization, local structure, monodromy, cohomology, integrality and local monodromy at `∞`. It does not list the Frobenius slopes of `Kl_r` and `Kl_r⁰` at every closed point in every rank and characteristic (§1.7), which KloostermanSheavesAndBesselIsocrystals §11.3 now consumes. Likewise, the ArithmeticGaloisRepresentations item (line 2647) lists §§1.7, 2.5–2.7, 3.3, 5.3 and 7.4 but not §1.15, which §9.2 now uses. Would add "the Frobenius slopes of the Kloosterman sheaves (§1.7)" to the first and "forms on semisimplifications (§1.15)" to the second.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.7 theorem, `r = 2`, degree-one points | `p = 2, a = 1`; `p = 3, a = 1, 2` | `1 + T + 2T²`: `v₂` of coefficients `0, 0, 1`, slopes `0, 1`; `1 − T + 3T²`, `1 + 2T + 3T²`: slopes `0, 1` | holds |
| §1.7 theorem, closed point of degree `d = 2` | `p = q = 3`, `a = 1` seen over `𝔽₉`, `v(9) = 1` | `α² + β² = 1 − 6 = −5`, so `1 + 5T + 9T²`; normalized slopes `0, 1` | holds |
| §1.7 theorem, `r = 3`, outside Sperber's range | `p = 2, a = 1`: raw sums `−1` over `𝔽₂` and `5` over `𝔽₄` (nine triples), `det = 8` | `1 + T − 2T² − 8T³ = (1 − 2T)(1 + 3T + 4T²)`; slopes `1` and `0, 2`; roots of absolute value `2` | holds; also checks the weight |
| §1.7 Check 3, `r = 3, p = 3` | triples in `(𝔽₃ˣ)³` with product `1` | `(1,1,1)` and three permutations of `(1,2,2)`; trace `1 + 3ψ(2) ≡ 1 mod 3`, a unit; `Kl₃⁰`: slopes `−1, 0, 1` | holds |
| §1.7 Checks 1, 2, 4 | `𝔽₂`, `𝔽₃`; slope sums | `Kl₂(1) = 1` over `𝔽₂`; `−1`, `2` over `𝔽₃`; slope sums `r(r−1)/2 = 1, 3`, matching `v(det)` `1, 3` | holds |
| §1.7 normalization `Kl_r⁰` | `q = p^m`, degree `d` | `χ_c(Frob_a) = c^{−dm(r−1)}`, `v(c^{dm}) = 1/2`; shift `−(r−1)/2`: `r = 2` gives `±1/2`, `r = 3` gives `−1, 0, 1` | holds |
| §1.7 "independent of `v`" | coefficients in `ℤ[ζ_p]`, `p` totally ramified | one valuation on `ℚ(ζ_p)` above `p`, so one Newton polygon; `v(1 + 3ζ₃) = 0` for every `v` | holds (as a multiset) |
| §1.7 Sperber locator | abstract p. 3, Prop. (2.1) p. 15, Thm (2.35) p. 26 | source `p ≥ n + 3`, `ord_q γ_i = i − 1`; README `p > r + 2`; at `r = 3, p = 5` source yes, README no | C01 |
| §1.7 route and *Needs* | §§0.2, 1.1, 1.2; CongruenceSpectralGap §4.2b; PadicDifferentialEquations §§RD.6.95–97 | no `p`-adic estimate in any; Hodge bound and Wan criteria are only contracts of another roadmap | R01 |
| §9.2 changed route | `g* = χ(g)^{−k−1}g⁻¹`; `k = 5, 6` | `(gh)* = h*g*`, `g** = g`; `⟨gx, gy⟩ = χ(g)^{−k−1}⟨x, y⟩` ↔ `ℚ_ℓ(−k−1)`; multipliers `χ^{−6}` even (orthogonal), `χ^{−7}` odd (symplectic) | holds; FSY §5.3.3 p. 58 same route |
| AGR §1.15 contract | contract vs ArithmeticGaloisRepresentations §1.15 at this head vs Serre §4 | all three: finite-dim module, nondegenerate `*`-compatible symmetric/alternating form; contract and §1.15 ask char 0, Serre only char ≠ 2 for symmetric; pp. 9 (§4.1), 10 (4.2.1, 4.2.4) | holds |
| Downstream consumer line | KloostermanSheavesAndBesselIsocrystals at this head | §11.3 "Everywhere ordinarity" sends types `A`, `C` to this §1.7 | holds |
| Wan93 reference | Crossref metadata of DOI 10.2307/2946539 | first page `249`; README `247` | C02 |

- Merge base against head: 12 layers at both, no layer, subsection or item removed or renumbered; §1.7 added at the end of Layer 1; the replaced text is a supplier contract (now a citation of the same content), not a layer item.
- Source locators checked against the text: 7. Sperber: abstract (line 37, p. 3), Prop. (2.1) (lines 334–335, p. 15), Thm (2.35) (lines 537–539, p. 26). Serre-orthogonal: §4.1 (lines 362–374, p. 9), Thm 4.2.1 (line 382, p. 10), Lemma 4.2.4 (line 397, p. 10). FSY §5.3.3 (lines 2604–2624, pp. 57–58). Wan93: metadata only.
- Cross-roadmap citations resolved: ArithmeticGaloisRepresentations §1.15 (this head) and §§1.7, 7.4; KloostermanSheavesAndBesselIsocrystals §11.3 and its contracts on PadicDifferentialEquationsAndRigidCohomology (this head); CongruenceSpectralGap §4.2b and PadicDifferentialEquationsAndRigidCohomology §§RD.6.95–RD.6.98 (main).
- Library declarations: none in the diff. `Suggested.lean` is unchanged since the merge base, so the earlier one-tactic probe and signature comparison stand.
- Elaboration: `lake env lean` on `Suggested.lean`: five "declaration uses `sorry`" warnings, nothing else.
- Automatic checks rerun: every text check `0`. Dependency check: `depcheck: 48 roadmaps, 200 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Other open pull requests changing this README: one changes a single citation in Layer 11 that this change does not touch; the heads do not conflict in this folder.
- Previous review of this folder (of the pull request that added it): accepted, no open finding. Its note that KloostermanSheavesAndBesselIsocrystals expected scalar ordinarity from this roadmap is now answered by §1.7.

Overlap check: read KloostermanSheavesAndBesselIsocrystals (main, this head and its three open revisions), MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology. Frobenius slopes of `Kl_r`: owner this roadmap (§1.7), cited by KloostermanSheavesAndBesselIsocrystals §11.3. Toric Hodge bound and Wan criteria: contracts of KloostermanSheavesAndBesselIsocrystals on PadicDifferentialEquationsAndRigidCohomology, not cited here (R01). Characteristic-zero Adolphson–Sperber dimension theorem: MixedHodgeModulesAndIrregularHodgeTheory, not used by the change.

Source independence: changed passages only; 6 passages compared with 3 sources. These are the §1.7 theorem, route and Checks against Sperber's abstract, introduction and Thm (2.35); §9.2's changed sentence against FSY §5.3.3; the §1.15 contract against Serre-orthogonal §4.1–4.2. At most three consecutive words are shared, beyond formulas and a forced list of hypotheses. Largest share FSY, unchanged. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: the roadmap proves Fresán–Sabbah–Yu's (2018) theorems on Kloosterman moment motives: Hodge numbers, and functional equations through Patrikis–Taylor potential automorphy; Yun (2015) is a further source. The new §1.7 is the Sperber (1980)–Wan (1993) ordinarity that Xu–Zhu (2019, §1.3.4) use for Bessel F-isocrystals. README summary and references; XZ.

## Not verifiable

- Wan93 (Ann. of Math. 137): the DOI resolves only to JSTOR; read the Crossref metadata (first page) and nothing else. Neither the boundary decomposition theorem nor a Kloosterman application was checked in it.
- Saito-orthogonal: uncertified, untouched by the change.

Automatic checks set aside as false positives: when the checks are rerun without the list of this pull request's folders, they report its edits to its other 30 roadmap folders as changes outside the folder. Those folders belong to this pull request.

## Source issues

- **Misprint** in XZ at reference [84], p. 71 (arXiv v2): the source gives the first page of Wan's Annals article as 247; it should be 249 (Crossref record of the DOI); affects nothing.

## For the human reviewers

- none
