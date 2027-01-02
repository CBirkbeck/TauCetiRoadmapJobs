# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #10929 at 98c452b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `17c6c1f`. What was checked is the new defining sentence of §3.5, the API items, Checks and later uses of `D₀` that rest on it, the pull request's text and the fingerprint record. The old sentence defined no module (the counterexample is recomputed below). The new one is the object of BP12, Proposition 13.1, read at its locator, and the existence, socle and decomposition claims it asks for are true. There is no finding. There are two small corrections, both about text the change does not alter, and nothing is left for a human to decide.

## C01 — Untouched text: the first Example of Layer 3 describes `D₀(ρ̄)` by a condition that gives a larger module

In `### Examples` of Layer 3 (`README.md`, line 1237), "`D₀(ρ̄)` is the sum of the two largest multiplicity-free extensions with these socles inside their injective envelopes" lets each summand contain the other weight of `W(ρ̄)`, so a reader who computes the example as written gets a module that is not `D₀(ρ̄)`. For `f = 1`, `p = 17`, the envelope of `Sym^5` has middle layer `Sym^9 ⊗ det^6 ⊕ Sym^{11} ⊗ det^5` and the envelope of `Sym^9 ⊗ det^6` has middle layer `Sym^5 ⊕ Sym^7 ⊗ det^{15}`. The largest multiplicity-free submodules with these socles therefore have dimensions `6 + 10 + 12 = 28` and `10 + 6 + 8 = 24`, and their sum contains `Sym^5` and `Sym^9 ⊗ det^6` twice each. The module §3.5 defines is `(Sym^5 | Sym^{11} ⊗ det^5) ⊕ (Sym^9 ⊗ det^6 | Sym^7 ⊗ det^{15})`, of dimension `18 + 18 = 36`.

The sentence stands on `main` in the same words and disagreed with the definition there in the same way, so the change neither wrote it nor made it wrong. A separate pull request could say: "the sum, over the two weights `σ`, of the largest submodule of the envelope of `σ` in which `σ` occurs once and the other weight of `W(ρ̄)` does not occur: `Sym^5 | Sym^{11} ⊗ det^5` and `Sym^9 ⊗ det^6 | Sym^7 ⊗ det^{15}`, of total dimension 36".

## C02 — Untouched text: one statement the roadmap uses is still declared as a supplier gap

§1.6 (line 609), the Dependencies of Layer 1 (line 636) and the supplier contracts (line 2702) carry `gap:ext1-finite-length-into-compact-induction`: finite-dimensionality of `Ext¹_{G′}(π, I(σ))` for `G′ = GL₂(ℚ_p)/p^ℤ`, `π` of finite length and every prime `p`. A reader looking for who proves this finds a "must provide" line and no section of PadicLocalLanglandsForGL2Qp on `main` that states it. The gap is on `main` and the change does not touch it.

A separate pull request would state the finiteness in PadicLocalLanglandsForGL2Qp as a new section at the end of its Layer 2 and cite that section from §1.6, the Layer 1 Dependencies and the contracts, dropping the token and the contract line; or state it in this roadmap if it is special to it.

## Verified sound

Previous remarks: the previous report read this same head, was accepted and had no finding. Its two small corrections concern untouched text, are not repaired (no change since) and are C01 and C02 above.

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §3.5, definition on `main` (what the change repairs) | `f=1`, `p=17`, `𝒟={Sym^5, Sym^9⊗det^6}`; `N ⊂ Inj(Sym^5)` nonsplit, socle `Sym^5`, top `Sym^9⊗det^6`; `S` the socle | `N` and `S` (dim 16 each) have each weight of `𝒟` once; `N∩S = Sym^5` | `N+S`: length `2+2−1 = 3`, dim 26, `Sym^9⊗det^6` twice | No largest member; the old sentence defined nothing |
| §3.5, new definition: the largest submodule exists | `D, D′ ⊇ soc`, each weight once | `D/soc`, `D′/soc` have no constituent in `𝒟`; `(D+D′)/soc` is a quotient of their direct sum | BP12 Prop. 13.1, proof p. 76: `dim Hom(τ₁+τ₂, inj σ) = 1` | Agree; family nonempty (`soc`), envelope finite-dimensional |
| §3.5: socle is `⊕_𝒟 σ` | any `D` with `soc Inj ⊆ D ⊆ Inj` | `soc D ⊆ soc Inj = ⊕σ ⊆ D` | BP12 Prop. 13.1(i) | Agree |
| §3.5: `D₀ = ⊕ D_{0,σ}` | projections `π_σ` to `Inj σ` | `ker π_σ ⊇ ⊕_{τ≠σ} τ`, so `π_σ(D₀)` has `σ` once, no other weight of `𝒟`; `D₀ ⊆ ⊕π_σ(D₀) ⊆ ⊕D_{0,σ} ⊆ D₀` | BP12 p. 76 (idempotents `e_σ`); BHHMS23 §1.3.1 | Agree |
| "multiplicity one" against BP12 "at most once" | given socle `⊕σ` | each `σ` occurs at least once in the socle | at most once + socle = exactly once | Same object |
| Check 1: `𝒟 = ∅` | `Inj(0) = 0` | `D₀ = 0`, `D₁ = 0` | `0` | Agree |
| Check 2: `𝒟` all weights | any `p`, `f` | `D₀/soc` has no constituent | `D₀ = ⊕σ` | Agree; true by the socle condition |
| Check 3: irreducible, `p=17` | `𝒟={Sym^5, Sym^{11}⊗det^5}` | `Sym^5 | Sym^9⊗det^6` (the other partner `Sym^{11}⊗det^5` excluded); `Sym^{11}⊗det^5 | Sym^3⊗det` (partner `Sym^5` excluded) | `6+10+12+4 = 32`, as stated | Agree |
| Single weight | `p=17`, `𝒟={Sym^5}` | `Sym^5 | (Sym^9⊗det^6 ⊕ Sym^{11}⊗det^5)`, dim 28 | `Inj` has dim `34 = 2p`; top `Sym^5` excluded | Agree |
| `p = 2`, `f = 1` | `GL₂(𝔽₂) ≅ S₃`, `𝒟={1, St}` | `Inj(1)` uniserial `1|1`; `St` injective | `D₀ = 1 ⊕ St`, dim 3 | Agree |
| API 1: embedding into `D₀` | `M` with socle `⊕σ`, each weight once | socle embedding extends to `M → Inj`, injective since the socle is essential; image contains `soc Inj` | image lies in the family, so in `D₀` | Agree |
| Layer 3 Example 1 (C01) | `p=17`, `W(ρ̄)={Sym^5, Sym^9⊗det^6}` | as written: `28 + 24 = 52`, two weights twice | §3.5: `18 + 18 = 36` | Differ, on `main` too; C01 |
| §1.6 gap (C02) | PadicLocalLanglandsForGL2Qp on `main` | finiteness of `Ext¹_{G′}(π, I(σ))`, every `p` | no section states it | Inherited; C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.5 | RepresentationTheory/QuiverRepresentations §3.1 | yes, on `main` | yes: a finite-dimensional module over a finite-dimensional algebra has a finite-dimensional injective envelope, unique over it | citation unchanged by the diff |
| §3.5 | SmoothRepresentationsOfLocalGroups *compact-open-invariants* | yes, on `main` | yes: invariants under a compact open subgroup, used for `D₁ = D₀^{I₁}` | citation unchanged by the diff |

- Source locators checked against the text: 4. BP12 Proposition 13.1 with its proof and Corollary 13.2, printed pp. 75–76 (BP12 line 3025–3064); BHHMS23 §1.3.1 (line 224–227); Remark 6.3.6(ii), p. 63 (line 3231–3233); Lemma 6.4.3, pp. 72–73 (line 3673–3680). None of the fifteen seeded targets lies in a changed or affected passage.
- Library declarations opened at the pin: `TauCeti.exists_isInjectiveEnvelope_of_finite` (Algebra/Module/Injective/Envelope/FiniteDimensional.lean), `TauCeti.socle` (RingTheory/SimpleModule/Socle.lean).
- Change against `main`: `README.md` §3.5 only; no heading, layer, item or Lean declaration removed or added; `Suggested.lean` does not mention `D₀`. Outside the folder only the pull request's own fingerprint record.
- Fingerprints: one unit, §3.5, recorded `strengthened` and read so; right, since the section now asks for the existence proof and adds a condition.
- Pull request text: the counterexample, the existence argument, "the defining sentence only", the reading of BHHMS23 and the fingerprint and section results all hold at this head.
- Dependency check: `depcheck: 160 roadmaps, 1130 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 17c6c1f0dce6 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214), nothing else.
- Filed text: none found.

Overlap check: read HilbertModularVarietiesAndShimuraCurvesPartII, PadicLocalLanglandsForGL2Qp, LocalGaloisDeformationRingsPartII; `D₀` is owned by §3.5 here alone, and HilbertModularVarietiesAndShimuraCurvesPartII §3.4 cites it without restating it. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 1 passage (the defining sentence of §3.5 with what is to be proved) compared with 2 sources (BP12 Proposition 13.1, BHHMS23 §1.3.1), none shared beyond the terms the definition forces. Largest share of locators: BHHMS23. Arrangement not compared: no layer added, removed or reordered.

Research link: §3.5 is the Breuil–Paškūnas module `D₀(ρ̄)` (BP12 §13), which Breuil–Herzig–Hu–Morra–Schraen (2023) use for the `K₁`-invariants of mod `p` cohomology and their Gelfand–Kirillov bound (BHHMS23 Theorem 6.4.7, Layer 7 here). Rests on the README and BHHMS23 §1.3.1.

Scope: mainstream mathematics — BP12 (Mem. Amer. Math. Soc. 216 (2012), no. 1016; venue not re-verified: the AMS page refused the fetch and the author's page did not answer) and BHHMS23 (Invent. Math. 234 (2023), no. 1, 1–128, verified on the arXiv abstract page) state §3.5. The change adds no section, target or source.

## Not verifiable

- The venue of BP12 on the publisher's page (the line above repeats the previous report); the text was read from the cached copy.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
