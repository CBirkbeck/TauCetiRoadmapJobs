# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #10929 at 98c452b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `17c6c1f`. The checked material is the new defining sentence of §3.5, the Checks, API and downstream uses of `D₀` that depend on it, the text of the pull request, and the fingerprint record. The old sentence defined nothing: the pull request's counterexample holds (recomputed below). The corrected definition is word for word the object of BP12, Proposition 13.1, pp. 75–76 (read at its locator this round), and its existence argument is sound. The first and third Checks of §3.5 and every downstream use of `D₀` agree with it, and the second Check is justified by exactly the new socle condition. There is no finding. There are two small corrections, both about untouched text, and nothing is left for a human to decide.

## C01 — Untouched text: the first Example of Layer 3 describes `D₀(ρ̄)` with a condition that gives a different, larger module

In `### Examples` of Layer 3 (line 1237), "`D₀(ρ̄)` is the sum of the two largest multiplicity-free extensions with these socles inside their injective envelopes" describes two summands that each allow the other weight of `W(ρ̄)`. A reader who computes the example as written therefore gets the wrong module. For `p = 17`, `f = 1`, the envelope of `Sym^5` has middle layer `Sym^9 ⊗ det^6 ⊕ Sym^{11} ⊗ det^5`, and the envelope of `Sym^9 ⊗ det^6` has middle layer `Sym^5 ⊕ Sym^7 ⊗ det^{15}`. So the largest multiplicity-free submodules with these socles have dimensions 28 and 24. Their sum has dimension 52 and contains `Sym^5` and `Sym^9 ⊗ det^6` twice each. `D₀(ρ̄)` as §3.5 defines it is `(Sym^5 | Sym^{11} ⊗ det^5) ⊕ (Sym^9 ⊗ det^6 | Sym^7 ⊗ det^{15})`, of dimension 36.

The same words were on `main` before this pull request, and the change does not alter them. A repair for a separate pull request would say "the sum of the largest submodules of the two injective envelopes with simple socle `σ` in which `σ` occurs once and the other weight of `W(ρ̄)` does not occur: the nonsplit extensions `Sym^5 | Sym^{11} ⊗ det^5` and `Sym^9 ⊗ det^6 | Sym^7 ⊗ det^{15}`, of total dimension 36".

## C02 — Untouched text: one statement the roadmap uses is still declared as a supplier gap

In §1.6 (line 609), its *Needs* line, the Dependencies of Layer 1 (line 636) and the supplier contracts (line 2702), the README still carries `gap:ext1-finite-length-into-compact-induction`: finite-dimensionality of `Ext¹_{G′}(π, I(σ))` for `G′ = GL₂(ℚ_p)/p^ℤ`, `π` of finite length, and every prime `p`. A reader who looks for the proof of this finiteness finds a "must provide" contract that PadicLocalLanglandsForGL2Qp on `main` does not state. Its §6.13(iii) is the finiteness of `Ext¹` between absolutely irreducible modules with a fixed central character, not into `I(σ)`. The gap was on `main` before this pull request, and the change does not touch it.

A repair for a separate pull request: state the finiteness in PadicLocalLanglandsForGL2Qp as a new section at the end of its Layer 2 and cite that section from §1.6, the two lists and the contracts. Then drop the token and the contract bullet. If the statement is special to this roadmap, state it here instead.

## Verified sound

Previous remarks: the previous report (of another pull request changing this folder, accepted) had no finding. Its one small correction, the inherited gap, is not repaired, lies in untouched text and is C02 above.

Scope: mainstream mathematics — BP12 (Mem. Amer. Math. Soc. 216 (2012), no. 1016; venue not re-verified: the AMS page refused the fetch and the author's page did not answer) and BHHMS23 (Invent. Math. 234 (2023), no. 1, 1–128, verified on the arXiv abstract page) state §3.5. The change adds no section, target or source.

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §3.5, old definition (what the change repairs) | `f=1`, `p=17`, `𝒟={Sym^5, Sym^9⊗det^6}`; `N ⊂ Inj(Sym^5)` nonsplit, socle `Sym^5`, top `Sym^9⊗det^6` | `N` (dim 16) and socle `S` (dim 16) each have every weight of `𝒟` once; `N∩S=Sym^5` | `N+S`: dim 26, length 3, `Sym^9⊗det^6` twice: no largest member | Old sentence defined nothing; repaired |
| Same failure at another prime | `p=3`, `𝒟={1, det}`, `Ext¹(det,1)≠0` (§3.3 Check) | extension `E ⊂ Inj(1)` of `det` by `1`; `E` and `1⊕det` both admissible | `E+(1⊕det)` has `det` twice | The old definition fails at `p = 3` too; the new one is fine |
| §3.5, new definition: existence | `D, D′ ⊇ soc`, each weight once | `D/soc`, `D′/soc` have no constituent in `𝒟`; `(D+D′)/soc` is a quotient of their direct sum | BP12 Prop. 13.1 proof, p. 76: `dim Hom(τ₁+τ₂, inj σ)=1` from the same sum/intersection sequence | Agree; envelope finite-dimensional (`TauCeti.exists_isInjectiveEnvelope_of_finite`) |
| §3.5: socle is `⊕_𝒟 σ` | any submodule of `Inj(⊕σ)` containing its socle | `soc D ⊆ soc Inj = ⊕σ ⊆ D` | BP12 Prop. 13.1(i) | Agree |
| §3.5: `D₀ = ⊕ D_{0,σ}` | projections `π_σ` onto `Inj σ` | `π_σ(D₀)` has `σ` once and no other weight of `𝒟` (its kernel contains `⊕_{τ≠σ}τ`), so `D₀ ⊆ ⊕π_σ(D₀) ⊆ ⊕D_{0,σ} ⊆ D₀` | BP12 p. 76: idempotents `e_σ`, `τmax ↪ ⊕e_σ(τmax)` an isomorphism | Agree |
| Degenerate: `𝒟 = ∅` (Check 1) | `Inj(0)` | `0` | `D₀ = 0`, `D₁ = 0` | Agree |
| Degenerate: `𝒟` = all weights (Check 2) | `p=17`, `f=1` | `D₀/soc` has no constituent at all | `D₀ = ⊕σ` | Agree |
| Single weight | `p=17`, `𝒟={Sym^5}` | `soc² Inj(Sym^5) = Sym^5 | Sym^9⊗det^6 ⊕ Sym^11⊗det^5`, dim 28 | dims `6+10+12 = 28`; `Inj` has dim `34 = 2p` | Agree |
| `p = 2` | `GL₂(𝔽₂) ≅ S₃`, `𝒟 = {1, St}` | `Inj(1)` uniserial `1|1`, `St` projective | `D₀ = 1 ⊕ St`, dim 3 | Agree |
| §3.5 Check 3 (irreducible, `p=17`) | `𝒟 = {Sym^5, Sym^11⊗det^5}` | `Sym^5 | Sym^9⊗det^6` (`Sym^11⊗det^5` excluded); `Sym^11⊗det^5 | Sym^3⊗det` (`Sym^5` excluded) | `6+10+12+4 = 32`, as the Check says; summand at `Sym^5` is `N` | Agree |
| §3.5 API 1 (embedding) | `M` with socle `⊕σ`, each weight once | extend the socle embedding by injectivity; injective on the essential socle; image contains the socle | hence image `⊆ D₀` | Agree |
| Layer 3 Example 1 (C01) | `p=17`, `W(ρ̄)={Sym^5, Sym^9⊗det^6}` | as written: `28 + 24 = 52`, `Sym^5` and `Sym^9⊗det^6` twice each | §3.5: `(Sym^5|Sym^11⊗det^5) ⊕ (Sym^9⊗det^6|Sym^7⊗det^15)`, `18+18 = 36` | Differ; C01 |
| Uses of `D₀` (§2 Check, line 890; §§6.4, 6.7, 7.3; HilbertModularVarietiesAndShimuraCurvesPartII §3.4) | identification with BP12 Thm 13.8 / BHHMS23's `D₀` | all read `D₀` as the maximal module with socle `⊕σ`, each weight once | BP12 Prop. 13.1; BHHMS23 §1.3.1 (summand definition) and Remark 6.3.6(ii) | Agree; corrected definition is their object |
| §1.6 gap (C02) | PadicLocalLanglandsForGL2Qp on `main` | `Ext¹_{G′}(π, I(σ))` finite, every `p` | §6.13(iii): `Ext¹_{G,ζ}` between irreducibles only | Still a gap; C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.5 | RepresentationTheory/QuiverRepresentations §3.1 | yes, on `main` | yes: finite-dimensional injective envelopes of finite-dimensional modules over a finite-dimensional algebra, unique over `M` | `k[GL₂(k_F)]` is such an algebra; unchanged citation of the changed section |
| §3.5 | SmoothRepresentationsOfLocalGroups *compact-open-invariants* | yes, on `main` | yes: `V^U` and its functor, for `D₁ = D₀^{I₁}` | unchanged citation |

- Source locators checked against the text: 3. BP12 Proposition 13.1 with its proof, and Corollary 13.2, printed pp. 75–76 (BP12 line 3025–3064), states exactly the corrected definition. BHHMS23 §1.3.1 (line 225–227) defines the summand as the pull request describes. BHHMS23 Remark 6.3.6(ii), p. 63, and Lemma 6.4.3 with its proof, pp. 72–73 (line 3227–3233, 3673–3692), use BP12's `D₀`. None of the fifteen seeded targets lies in a changed or affected passage.
- Library declarations opened at the pin: `TauCeti.socle` (RingTheory/SimpleModule/Socle.lean), `TauCeti.exists_isInjectiveEnvelope_of_finite` (Algebra/Module/Injective/Envelope/FiniteDimensional.lean, finite-dimensional envelope), Mathlib `CompositionSeries.jordan_holder` (Order/JordanHolder.lean).
- Change against `main`: only `README.md` §3.5, lines 1197–1201; no heading, layer, item or declaration removed; `Suggested.lean` identical to `main`'s and mentions no `D₀`. Nothing outside the folder but the fingerprint record.
- Fingerprints: one unit, §3.5, recorded `strengthened` and read so by the check. That kind is right, since the section now also asks for the existence proof and adds the containment condition.
- Pull request text: every claim in the description holds at this head (the counterexample, the existence argument, "Citations, API items and Checks unchanged", the BHHMS23 reading, the fingerprint and section-check results).
- Dependency check: `depcheck: 160 roadmaps, 1130 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 17c6c1f0dce6`.
- Automatic checks: all passed at this head, the only notes being the bare `import Mathlib` and the inherited gap. Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214) and nothing else.
- Downstream use: `π^{K₁} ≅ D₀(r̄_v^∨)^{⊕r}` (HilbertModularVarietiesAndShimuraCurvesPartII §3.4) and `V^{K₁} = ⊕ D_{0,σ}(ρ̄)^{m_σ}` (§6.7), 5 clauses. The weight set comes from §§3.1, 3.4. The envelope comes from `TauCeti.exists_isInjectiveEnvelope_of_finite` and RepresentationTheory/QuiverRepresentations §3.1, the socle from `TauCeti.socle`, and multiplicity from Jordan–Hölder (`CompositionSeries.jordan_holder`). The existence and decomposition of `D₀` come from §3.5 as corrected.
- Filed text: none found.

Overlap check: read HilbertModularVarietiesAndShimuraCurvesPartII, PadicLocalLanglandsForGL2Qp, LocalGaloisDeformationRingsPartII, LocallyAnalyticRepresentationsOfLocalGroups and ScholzeFunctorAndModpCohomologyOfTheLubinTateTower. `D₀` has one owner, §3.5 here. HilbertModularVarietiesAndShimuraCurvesPartII cites it as the Breuil–Paškūnas representation and does not restate it, and no other roadmap on `main` or in the open pull requests defines it. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 1 passage (the defining sentence of §3.5 and its statement of what is proved) compared with 2 sources (BP12 Proposition 13.1; BHHMS23 §1.3.1). The wording is the roadmap's own, with nothing shared beyond the standard terms the definition forces. The largest share is BHHMS23, 53 of 201 source-key mentions. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: §3.5 is the Breuil–Paškūnas finite representation `D₀(ρ̄)` (BP12 §13), which BHHMS23 (Breuil–Herzig–Hu–Morra–Schraen, 2023) use for the `K₁`-invariants of mod `p` cohomology in their Gelfand–Kirillov bound (Theorem 6.4.7, Layer 7 here). Rests on the README and BHHMS23 §1.3.1.

## Not verifiable

- The venue of BP12 on the publisher's page: the AMS page refused the fetch and the author's page did not answer. The text itself was read from the cached author copy.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
