# Review of DefectOfValuedFields (pull request #4714 at c161e7d)
**Verdict:** accepted

**Summary.** Accepted with no findings, on an incremental re-review of the 21 lines changed since `9f07653` and of the pull request's title and description. The two repairs are correct: the corrected Lemma 2.27 of K10a and the route for Lemma 2.31 now rest on §5.1 itself and on K11b Theorems 1.1 and 1.2, and I recomputed both; the description now lists the seven supplier roadmaps with the sections the README consumes, and I found nothing in the title or description that the head contradicts. One format note is carried over (a stronger Check for §1.5), not blocking; one point is left to the human reviewers (an unpublished book draft among the sources).

## N01 — Both Checks of §1.5 have residual defect `1`, so they also pass for the wrong formula `d(W/V) = d(W′/V′)`

In the Checks of §1.5 (README lines 384–386), `ℚ_p((t))` with `L = K(√t)` has `d = d′ = d̄ = 1`, and the composition with a trivial `V̄` has `d̄ = 1`. A Check that separates the product formula from `d = d′`: `k = 𝔽_p(t, sᵖ)ʰ` (`t`-adic), `K = k((π))` with the composite valuation, `L = K(s)`; then `e′ = 1`, `f′ = [k(s) : k] = p`, so `d(W′/V′) = 1`, while `d(W̄/V̄) = p` and `d(W/V) = p = 1·p`.

## Previous findings

The review of `9f07653` had no findings; its two small corrections and its format note are accounted for.

- C01 — repaired: the description's dependency paragraph now lists LocalFieldsRamificationPartII, AxKochenErshov, RigidAnalyticGeometry §8.2, ClassicalAdicEtaleCohomology §5.3, PadicallyClosedFields §§0.1–0.3, PerfectoidSpaces and DerivedModuleAlgebra §0.4, with the sections of the supplier contracts.
- C02 — repaired: "K10a Lemma 2.27, corrected: for `v(a) > 0` every root has value `≥ 0` and reduces to a root of `Xᵖ − X`"; "Route for unibranchedness, from K11b Theorems 1.1 and 1.2 (§3.5)"; the References entry no longer cites a version of 24 February 2020.
- N01 — not repaired: the two Checks of §1.5 are as before (N01 above).

## Verified sound

| Statement | Instances tried | README / Lean side | Source / computed side | Result | Change |
|---|---|---|---|---|---|
| §5.1, corrected Lemma 2.27 (`v(a) > 0`: one root of value `v(a)`, the other `p − 1` of value `0`) | `𝔽_p((t))`, `a = t`; `ℚ₃`, `X³ − X − 3` | values `1, 0, …, 0`; values `1, 0, 0` | reduction `Xᵖ − X` has simple roots `0, …, p−1`; root over `0`: `ϑ(ϑ^{p−1} − 1) = a`, second factor a unit. K10a line 895 prints `va ≥ 0 ⇒ vϑ = va` | holds | none |
| §5.1, route for Lemma 2.31 (unibranched when `dist(ϑ, K) ≤ 0⁻`) | `Γ = ℤ ×ₗ ℤ`, `Δ = 0 × ℤ`, `α = (−1, 0)`, `v(dϑ) = (0, k)`; `p = 2` | `α + Δ < 0 ⇒ α < Δ`; `(dϑ − η)ᵖ = dᵖ(ϑᵖ − a) = d^{p−1}·dϑ`; `p·v(dϑ − η) = (p − 1, k)` | `v(dϑ − η) = ((p−1)/p, k/p) > Δ`, `Δ` cofinal in `v(dϑ − K)`; `η ∉ K`, so K11b Thm 1.2 (line 60) applies with `z = η`, `a = dϑ` | holds | none |
| §5.1, shift `ϑ ↦ ϑ − c`, `a ↦ a − cᵖ + c` | characteristic `p` | `(ϑ − c)ᵖ − (ϑ − c) = a − cᵖ + c` | same shift as K10a Cor. 2.30 (line 948); `v((ϑ − c) − K) = v(ϑ − K)` | holds | none |
| References, K10a entry | text against §5.1 and §5.4 | "Lemma 2.27 is used in the corrected form stated in §5.1" | §5.1 states and justifies it; the remaining "corrected K10a Lemma 4.13" is K19c Lemma 3.1, a published text | holds | none |
| Description, supplier paragraph | seven bullets against the seven `From TauCetiRoadmap.…` subsections | sections listed agree item by item | 14 roadmaps named in the README, 14 in the description, all folders on main | holds | none |

The rows for untouched statements stand as in the previous review, of `9f07653`.

- Source locators checked against the text this round: 5 (K10a Lemma 2.27, Corollary 2.30, Lemma 2.31; K11b Theorems 1.1, 1.2). Of the seeded sample only §5.1 falls in the changed passages.
- Library declarations opened: none new; the change names none.
- Cross-roadmap citations: the change adds none; the 14 roadmaps the README names were confirmed present on main for the check of the description.
- Automatic checks: all passed. Dependency check: `depcheck: 44 roadmaps, 191 edges, 0 problem(s)`. The pull request changes nothing outside the folder; since `9f07653` only the README changed.
- Elaboration of `Suggested.lean` (unchanged since `9f07653`): 15 `sorry` warnings, no error, no other message.
- Title and description: read sentence by sentence against the head (summary block, prose, dependency list, comparison roadmaps, imports); no sentence contradicted, no removed section, declaration or supplier left unstated (the pull request adds the roadmap).

Overlap check: read LocalFieldsRamificationPartII, AxKochenErshov, PadicallyClosedFields, AdicCoefficientsAndComparisonsPartII, LogicAndDefinabilityInNumberTheoryPartII and AlgebraicCurves in the review of `9f07653`; the lists of closest roadmaps are the same and the change touches no shared object. Owners as recorded there: tame fields, LocalFieldsRamificationPartII §2.7; algebraically maximal fields, AxKochenErshov §2.3; Krasner's lemma in height one, LocalFieldsRamificationPartII §4.1; stability of analytic fields, AdicCoefficientsAndComparisonsPartII §5.2a; initial index of `p`-valued fields, PadicallyClosedFields §0.3. Nothing else is shared.

Source independence: changed passages only; 2 passages compared with 2 sources (K10a Lemmas 2.27, 2.31 and their proofs; K11b Theorems 1.1, 1.2), none shared: the route for Lemma 2.31 is the README's own computation and K10a's proof there is a reference to another paper. Largest share K10a, 75 of about 295 source mentions; contents compared with K10a in the previous review: independent; the change adds, removes and reorders no layer.

Research link: Layer 8 (stability, inertial generation) and §9.3 are the valuation-theoretic inputs of Knaf–Kuhlmann's local uniformization (2005, 2009); Layers 5 and 7 are the classification used for deeply ramified fields (Kuhlmann–Rzepka 2023; Cutkosky–Kuhlmann–Rzepka 2025); Layer 10 is Datta 2023 after Cutkosky–Novacoski 2021. Rests on the README and on KK05 §3, KK09 §1, KR23 §1, D23 §1.

## Not verifiable

- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81, KV14: settled as uncertified, no text held; none is cited in the changed passages.

## Source issues

- **Error** in K10a at Lemma 2.27 (arXiv v1): the source says `va ≥ 0` implies `vϑ = va` for every root `ϑ`; it should be so only for the root of positive value when `va > 0`, the other roots having value `0`; affects a stated result.

The other source issues recorded in the review of `9f07653` stand; no new one was found this round.

## For the human reviewers

- One source is an unpublished text of one author: Kbook (a book draft, Chapter 11, version of 14 July 2011), the only source cited for §2.1 (§11.2, Corollary 11.8) and for the finitely ramified case of §2.3 (Theorem 11.34).
