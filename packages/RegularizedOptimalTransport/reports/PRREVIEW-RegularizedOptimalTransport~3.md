# Review of RegularizedOptimalTransport (pull request #9345 at 2e3d8a2)
**Verdict:** accepted

**Summary.** Both mathematical findings are repaired: the total-variation estimate now carries the moment and growth hypotheses, and the optimizer-stability constant is finite. This incremental review leaves no blocking finding, two small corrections and one format note. The earlier questions for human reviewers about ownership and the preprint-based layers remain.

## C01 — The non-absolutely-continuous penalty target only unfolds its definition

The earlier padding correction remains. In `TauCetiRoadmap/RegularizedOptimalTransport/Suggested.lean`, line 466, `densityPenalty_of_not_absolutelyContinuous` closes with the single tactic `simp [densityPenalty, hπ]`: line 90 defines precisely that branch to be `∞`. This asks for no theorem beyond the definition. Keep the fact as README API or identify it as a sanity check rather than a headline acceptance target.

## C02 — The description still calls the f-divergence supplier unmerged

The description says “#9236, not yet merged” and “This roadmap therefore depends on #9236.” `TauCetiRoadmap/FDivergencesAndStatisticalInformation/README.md` is now on main, including the cited §§1.1–1.2 and 2.1–2.4. Replace those sentences by “The roadmap consumes FDivergencesAndStatisticalInformation on main.”

## N01 — The acceptance file still imports another roadmap's module

`TauCetiRoadmap/RegularizedOptimalTransport/Suggested.lean`, line 23, imports `TauCetiRoadmap.FirstOrderOptimization.Suggested`. The added attribution is accurate, but the import-form rule permits only Mathlib and Tau Ceti modules; affected headlines whose carriers are absent from those pins belong in the module docstring's not-statable list.

## Previous findings

- R01 — repaired: `lintegral_totalVariation_sq_le`, lines 2630–2636, now explicitly binds finite `p`, both finite moments and `hgrowth`; all survive elaboration.
- R02 — repaired: `wassersteinEDist_optimal_le`, line 2693, chooses `K` with codomain `ℝ≥0`, coercing its value into `ℝ≥0∞` only in the bound.
- C01 — repaired: the convention at README lines 192–193 now points to the identification with `fDiv` in §0.2.
- C02 — repaired: README lines 1648–1650 and 1722–1723 name both imported declarations, as requested; the remaining import-form issue is N01 above.
- C03 — not repaired: the API and Check declarations remain; the verified one-tactic example is C01 above.
- N01 — repaired: the Mathlib bullet at README line 2665 is indented consistently.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.1 item 1, `lintegral_totalVariation_sq_le` | Uniform two-point marginals; diagonal π; product π*; c=0, ε=1, h=quadratic, ρ=1 | Penalty difference=1/2; TV²=1; RHS=4·3·(1/2)=6 | 1≤6; the old Cauchy example has p-moment ∞ and is excluded | R01 repaired |
| §10.1 item 1, zero/infinite weights | Same π, π*; ρ=0 or ρ≡∞; also π=π* | ρ=0: 0≤0; ρ≡∞: ∞≤∞; identical plans: 0≤0 | Extended-value boundary cases agree | none |
| §10.1 item 5, `wassersteinEDist_optimal_le` | p=q=1, c=0, L=0; δ₀ marginals, first marginal moved to δ₁ or unchanged | Move: W₁=Δ=1, RHS=1+K·0=1; unchanged: 0≤0; K is finite | Nonvacuous finite coefficient; zero-displacement case agrees | R02 repaired |
| §0.2 bridge cited by changed convention | P=(1/2,1/2), π=(3/4,1/4), h(t)=t log t, a=1 | Both integrals=(3/4)log 3−log 2=0.1308120359; affine correction integrates to 0 | Signed and shifted conventions agree | C01 repaired |
| §§9.1, 9.4 imported smoothness and iteration | f(x)=x²/2; K=1; x₀=2, η=1/2 | Taylor remainder=(y−x)²/2=K·dist²/2; gradientDescent₁=1 | Both names denote the cited objects | Attribution repaired |
| C01, penalty outside absolute continuity | π=δ₀, P=δ₁ | Definition=∞; theorem RHS=∞ | One `simp` closes the copied declaration | Nonblocking padding |

Rows for untouched statements stand as in the previous review of `46021f9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FDivergencesAndStatisticalInformation §§1.1–1.2 and 2.1 | yes, main | yes | Real-function construction, infinite slope and divergence formula; README lines 111, 150, 249 |
| 0.2, prose | FDivergencesAndStatisticalInformation §§2.2–2.4 | yes, main | yes | Comparison, data processing and joint convexity; lines 277, 300, 331 |
| 9.1 | FirstOrderOptimization §1.1, §2.1 | yes, main | yes | Smoothness and sufficient decrease; README lines 75, 208; definitions in Suggested.lean lines 38, 106 |
| 9.4 | FirstOrderOptimization §1.1, §2.2 | yes, main | yes | Convex gradient-descent rate; README lines 75, 229 |
| 10.1 | OptimalTransport §0.3, §1.5, §3.1 | yes, main | yes | Disintegration, primal attainment and Wasserstein distance; README lines 321, 510, 799 |

- Source checks: Bayraktar–Eckstein–Zhang, arXiv:2212.00367v2, §2.2 (p. 7), Lemma 3.2 (p. 10), Theorem 3.3 (p. 12): finite moments, growth and finite-constant dependence agree; unchanged OCR limitations below.
- Elaboration: targeted build and direct `lake env lean` succeeded; direct elaboration emitted 203 `sorry` warnings only. All 234 declarations were checked with `#check @name` in one copy; the two changed types retain the required binders.
- Padding probe: the copied file elaborated with `simp [densityPenalty, hπ]` replacing one `sorry`, leaving 202 `sorry` warnings and no errors.
- Automatic checks: no substance failure reported, including the supplier-gap check; `depcheck: 179 roadmaps, 1066 edges, 0 problem(s)`; `sections: 0 finding(s) against 2ebd1c337688 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Library witness opened: `TauCeti/Data/Matrix/EntropicTransport.lean:396`, `Matrix.hasGradientAt_entropicTransportValue`; README §3.4 correctly attributes it to Tau Ceti.
- Change and metadata: 33 changed lines, no new section, target or source; no change outside the folder; 29 definitions, one structure, 204 theorems; `core = true` is present; no existing-unit fingerprint record is required.
- Filed text: none found.

Overlap check: read OptimalTransport, FirstOrderOptimization, FDivergencesAndStatisticalInformation, OnlineConvexOptimization, EntropyMethodAndProductConcentration and ConvexAnalysisAndDuality on main; the changed text cites the first three as owners of transport foundations, gradient methods and f-divergences. No new object is claimed; the previous open-roadmap ownership audit stands, and the current overlap data lists no conflicting change or dropped citation.

Source independence: changed passages only — two mathematical docstrings compared with one source, Bayraktar–Eckstein–Zhang, at three locators; no copied expression found. Largest share among this round’s checked locators: Bayraktar–Eckstein–Zhang, 3 of 3. The four changed README passages are attribution or formatting, checked against their referenced files. No layer was added, removed or reordered; the previous arrangement audit stands.

Research link: Layers 1–5 state the theory of divergence-regularized transport of Bayraktar–Eckstein–Zhang (2025) and Eckstein–Nutz (2024); Layers 6 and 8–11 that of Nutz (2025) and González-Sanz–Nutz with coauthors (2025–2026); README references and the texts read.

Scope: mainstream mathematics — Eckstein–Nutz (Math. Oper. Res. 49, 2024), Nutz (SIAM J. Math. Anal. 57, 2025), Bayraktar–Eckstein–Zhang (Bernoulli 31, 2025); the PL, stability and sample-complexity layers rest on arXiv preprints beside them; no cited author is the pull request's author; `metadata.toml` has `topic = "math.OC"` and `core = true`, which is right for optimal transport.

## Filed text

Filed text: none found.

## Not verifiable

- Bayraktar–Eckstein–Zhang's cached OCR leaves the unchanged metric factor in Theorem 3.3 and part of Definition 3.1 illegible; the moment hypotheses and constant dependence are legible. This round verifies the repairs, not those unchanged displays.
- The earlier limitations on the untouched preprint constants, the sample-complexity source, and the dimension dependence in §11.3 stand; they were not reopened in this incremental review.

Automatic checks set aside as false positives: the check of the README's own declaration names flags `Matrix.hasGradientAt_entropicTransportValue`, but §3.4 explicitly cites Tau Ceti's theorem, present at the pin in `TauCeti/Data/Matrix/EntropicTransport.lean:396`.

## Source issues

- none

## For the human reviewers

- §§1.1 and 1.3 state lemmas about OptimalTransport's signed cost of a coupling in this roadmap; OptimalTransport is on main. The description asks whether they should move there.
- Layers 8–10 and 12 rest on 2026 arXiv preprints, read here by OCR where at all. The description lists the roadmap's own formulations without locator; the previous review recomputed their constants, and no specialist has reviewed them.
