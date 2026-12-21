# Triage report: TARGET-ArithmeticTensorProductFormulaPartIX (board issue #40875)

**Verdict: `part-ii`, name ArithmeticTensorProductFormulaPartIX, base ArithmeticTensorProductFormula.** The brief is `packages/ArithmeticTensorProductFormulaPartIX/target.md`. The sources are recorded in `packages/ArithmeticTensorProductFormulaPartIX/sources.toml` (`sources check`: 0 problems). No text is missing, so there is no `needs-references.toml`.

## What I read

- The whole filed text, `packages/ArithmeticTensorProductFormulaPartIX/filed.md` (§§1–8, the additions in the Needs of §§4–5, Known sources, licence).
- **Part I.** The README of the package in review, on branch `chris-x23/PKG-ArithmeticTensorProductFormula`: Conventions, 2.4, 4.4, 5.3–5.4, 7.1, "Downstream consumers" and "Scope and ownership". Its `additions.json` is empty.
- **Part III.** The submitted design README at the head of board pull request #41682 (6f1316b): Layers 1, 2 and 15, "Downstream consumers", "Scope and ownership". Also the triage brief `packages/ArithmeticTensorProductFormulaPartIII/target.md`.
- **Part V.** The triage brief `packages/ArithmeticTensorProductFormulaPartV/target.md`.
- **Part VII.** My earlier triage brief, on branch `chris-x23/TARGET-ArithmeticTensorProductFormulaPartVII`.
- **Parts IV and VI.** Their triage briefs, read with `gh api` (read-only) at the heads of the merged board pull requests #42068 and #42073. Both were merged after this job's board snapshot.
- **Parts IV, VI, VIII and X.** The filed texts, the bodies of board issues #40862, #40867, #40870 and #40876 (`gh issue view`, read-only). I searched them for every citation of "Part IX".
- **Suppliers.**
  - ArithmeticTensorPricesPartII at open pull request #6991 (`roadmaps show`): 1.1–1.3, 2.3, 8.1, 8.4, 9.0, 9.3.
  - PlanarPricesInPositiveCharacteristic at #7654: 1.2, Layer 2, 2.4, 4.3, "Downstream consumers" and "Scope and ownership".
  - The BooleanCircuitsAndBitArithmetic package README (branch `chris-x23/PKG-BooleanCircuitsAndBitArithmetic`): Layers 3, 8 and 10, consumers.
  - ArithmeticTensorPrices 8.1 on main. LargeDeviations 6.1, OnlineConvexOptimization 3.2 and BooleanFunctionAnalysis 1.1 on main.
- **Neighbours.**
  - The NoPatchRuleByDiagonalization design README (accepted).
  - The GaussianModelsFromPlanarPrices design README (E-flats).
  - The filed texts of PressureLawsAndTaggedPacketsPartII and PartIV, and of GlobalAndLocalRegistersPartII and PartIII (#40893, #40900, #41567, #41568).
  - RankAndOrderOfVanishing at #7620.

## Searches and what they found

- `roadmaps grep` (main and every open head; mega-PRs #4629, #7284, #3027, #5447 and #2772 filtered):
  - "strip inequality", "residue functional" and "thermal famil": no match.
  - "strip theorem": only the flat strip theorem of CAT(0) spaces and unrelated uses.
  - "backing": only an unrelated use in GraphSearchStructure.
  - "residue price": only ArithmeticTensorPricesPartII §§1.3 and 2.3, and mentions of them.
  - "every dimension" and "flat over": nothing on tensor prices.
  - "Walsh": the Walsh characters of BooleanFunctionAnalysis and Tau Ceti, and unrelated uses.
- "ArithmeticTensorProductFormula|RADCOM|arithmetic tensor product formula": only RankAndOrderOfVanishing (#7620) and TateShafarevichFiniteness (#7619), which cite the library's BSD/RADCOM files for other statements. RankAndOrderOfVanishing has no "price", "tensor" or "(AP)": the end-goal roadmaps take the collection's statements as named inputs and cite no part of this family.
- **Hölder for soft maxima.**
  - ArithmeticTensorPrices 8.1 (main) has bounds, monotonicity, homogeneity, associativity and the mean bound, but no Hölder inequality.
  - Tau Ceti `TauCeti.softMaximum` (Analysis/SpecialFunctions/Log/SoftMaximum.lean) has derivatives and the max bounds only.
  - Mathlib has `Real.inner_le_Lp_mul_Lq` and `Real.inner_le_Lp_mul_Lq_of_nonneg`, with no case of equality.
  - "log-sum-exp" finds nothing in any roadmap.
- **Flats of dimension ≥ 3.**
  - PlanarPricesInPositiveCharacteristic's "Scope and ownership" lists "spectral flats of dimension at least 3 and Euclidean prices on infinite-dimensional Hilbert spaces" as owned by no roadmap.
  - ArithmeticTensorPricesPartII §9.3 records OAI26's claim of them as unrefereed and unused.
  - Part III's design says the existence of flats in dimension ≥ 3 belongs to "later parts of the family".
- `roadmaps overlaps ArithmeticTensorPrices` found no dropped ids, and the open pull requests that touch it (#5447, #7134, #7654) merge cleanly. On the board, Part I's design had planned ArithmeticTensorPrices §8.6–§8.7 as additions and then kept them as its own 2.5(e) and 7.4(m) (its package `additions.json` is empty). So the id of the Hölder addition is left to the design (target.md G6).

## Why `part-ii`, and why no merge

- **Part I has already assigned this content to the later parts.**
  - Its "Scope and ownership" names "the diagonal step and the induction" and "reduction and the strip theorem".
  - Its 5.4(c) ends: "That every law on Site at a nonarchimedean tariff is good is the strip theorem. It belongs to a later part of the family."
  - Its "Downstream consumers" names this part (Layers 1–8, especially 4.4(h), 5.4 and 7.1).
- **Part III's design** leaves the unconditional (AP) and (BAP) to a later part. Its 15.2 says the library's theorems in HeckeWeil/T/Arithmetic.lean supply the class of flats by a term this roadmap "does not state".
- **Part IV's filing** (§8) names "Part IX §1" as the route of (D) and "Part IX §2(a)" as the induction step. Its triage lists "the induction itself: Part IX §2" as not owned there.
- **Overlap.** Each other open target and design was compared by object (target.md, "No merge"). Parts III–VIII are suppliers and Part X is a consumer. NoPatchRuleByDiagonalization supplies only the status chain of the planar statement. No other family has strips, backings, reductions of prices at tariffs, systems or thermal families.

## Locators checked

**OAI26lib at commit 25d68c0.** I fetched 30 files through the sources service. Close.lean, the file recorded in `sources.toml`, was fetched with the manifest; the other 29 without it, for spot checks. In the service's extraction, file line N is extraction line N + 4. The witnesses:

| Filed locator | Witness | Found |
| --- | --- | --- |
| Fl/Diag/Close.lean:136 (diagonal), 158–162 (instance) | OAI26lib line 140; lines 162–166 | diagonal (Feedback and Speed at one scale give Trip, no hypothesis on k); the instance diagonalAPI |
| Fl/Goal.lean:12–20 | Goal.lean extraction lines 16–24 | SpeedAPI (2 ≤ k), DiagonalAPI (2 ≤ k), BarrierAPI (2 ≤ k, Flat k) |
| Fl/Induction.lean:16–26, 28–47, 35 | lines 20–30, 32–51, 39 | step (classes at k only, kpos from 2 ≤ k); subspace and inductionAPI; the call of the planar field at ℚ |
| Fl/Proof.lean:21–25; Fl/Spec.lean:11–12 | lines 25–29; 15–16 | api, with hwAssembled, boxAPI and speedAPI in scope; class API (exists_price for every k) |
| Fl/Scale.lean:100–125 | lines 104–106, 129 | Large; exists_scale (1 ≤ k) |
| T/Arithmetic.lean:13–20, :27, :30 | lines 17–24, 31, 34 | arithmetic, extended, arithmeticPrices, bigArithmeticPrices |
| T/Prices.lean:21–68 (29–39, 58–68) | lines 25–72 | actual, completion_dense (IsTotallyComplex), big_dense, anchor, the TargetAPI instance |
| T/ReductionAPI.lean:19–39, 41–72, 74–89 | lines 23–43, 45–76, 78–93 | Residue, red, red_eq; Lower, Upper; ReductionAPI, lower, upper |
| T/Reduction.lean:111–113 | lines 115–117 | the ReductionAPI instance (nearLower, farUpper) |
| T/Backing/Defs.lean:28–40, 107; Make.lean:24–64 | lines 32–44, 111; 28, 44, 60 | choi, Backing, dense_choi; far_mass, backing_nonarch, Compatible.backing |
| T/Strip.lean:22–55, 57–66 | lines 26, 49, 61 | mean_bound, Law.good_of_backing, the StripAPI instance |
| T/VolAPI.lean:168–182; T/Compare.lean:212–235 | lines 172–186; 216–237 | StripAPI (strip_left asks a full tariff); stripIndex, Law.Good (no fullness of the tariff) |
| T/Strip/Soft.lean:27 | line 31 | boost (the clause of the Hölder addition that the Lean uses) |
| T/Bridge/PF.lean:53–79 | lines 57–83 | pf, for every number field K (variables at lines 20–27; τ a thermal family for the extended family, big) |
| T/System.lean:72–121, 124–130; T/Proof.lean:27–45, 48–57; T/API.lean:13–19 | lines 76, 81, 93, 128, 133; 31, 46, 52; 17–23 | Admissible, MatchesMeasure, System, SystemAPI, system; make, systems, api; TargetAPI, API |
| T/Exact/Laws.lean:26–46 | lines 30–50 | hwAssembled, built from Host, CrossingImpliesPatch, HasNames, HasPanelCert, HasOpenLift, SparseGenus, HasSeparator, PatchImpliesCompression, Numeric, HasMeso, CompressionImpliesPhaseA, Recut, NoCrossing, then the block obstruction and the robust price |
| TP/Basic.lean:332–423, plane :371 | lines 336, 375, 427 | class Laws; its planar field, for every number field K; move |
| RAD/Join/Part02.lean:228 | line 232 | the term api of HeckeWeil/T |
| Fl/TripSpec.lean:16–57; Fl/Barrier.lean:58–61; Fl/Press/Result.lean:11–14; Fl/Speed/Assemble.lean:45 | lines 20–61; 62–65; 15–18; 49 | pole, railView, Trip; the BarrierAPI instance; the FeedbackAPI instance; speedAPI |
| Fl/Diag/Dispatch.lean:56–80, 153; Machine.lean:137–146; T/Cool/Far.lean:27–100 | lines 60, 157; 141; 31–91 | echo, test_graph; runs; v_cross, far, farUpper |

All match. I did not check the filed import-closure counts (587, 597, 691 files) or the word searches of the Scope (target.md C9).

**Manuscripts.** Each page is the page marker of the extraction, checked against the running head; the printed numbers equal the positions.

| Item | Witness | Page |
| --- | --- | --- |
| ATG Definition 5.1 | ATG line 577 | 12 |
| ATG Proposition 5.7 | ATG line 740 | 15 |
| ATG Theorem 5.8; Corollary 5.9 | ATG lines 768, 777 | 16 |
| ATG Corollary 8.5 | ATG line 1669 | 33 |
| ATG Section 9 | ATG line 1688 | 34 |
| ATG Section 15.4; the Kleene paragraph | ATG lines 3647, 3695 | 72; 73 |
| OAI26RHE Definition 3.1 | OAI26RHE line 5703 | 113 |
| OAI26RHE Theorem 3.5 | OAI26RHE line 5738 | 114 |
| OAI26RHE Definition 3.22 | OAI26RHE line 6162 | 121 |
| OAI26RHE Theorem 3.27; Definition 3.28 | OAI26RHE lines 6342, 6369 | 125 |
| OAI26RHE Section 3.2.1.2 | OAI26RHE line 6400 | 126 |
| OAI26RHE Section 3.2.2, which takes a rational modular d-flat from ATG Theorem 5.8 | OAI26RHE line 7209 | 141 |
| OAI26RHE Definition 3.53 | OAI26RHE line 9015 | 175 |
| OAI26RHE Section 3.10 | OAI26RHE line 15368 | 301 |
| OAI26RHE Definition 3.151; Lemma 3.152 | OAI26RHE lines 15491, 15506 | 304 |
| OAI26RHE Section 4.47; the Walsh change of basis | OAI26RHE lines 23592, 23648 | 462; 463 |
| ACT Theorem A.1 | as in Part III's manifest (same file, same sha256) | 6 |

## Decisions in the brief, with reasons

- **G1–G2 (per scale, per dimension).** The Lean's diagonal takes one scale, and step uses each class only at k (witnesses above). So the general forms cost nothing, and the filed class forms remain as corollaries.
- **G3 (flats on every real inner product space, every field of characteristic 0).** The filing stops at finite-dimensional E. Compactness of the dual-test prices with d_p ≤ D on any set of sites (ArithmeticTensorPricesPartII §8.4(c)) gives the infinite-dimensional case. So do pull-backs along any map of sites (PlanarPricesInPositiveCharacteristic 1.2, API "Pull-backs and multiples"; I read its text) and the orthogonal projection onto the finite-dimensional span of a finite set (Mathlib `Submodule.starProjection`, `Submodule.starProjection_norm_le`, `Submodule.HasOrthogonalProjection.ofCompleteSpace`), with the finite intersection property (`IsCompact.inter_iInter_nonempty`). Positive characteristic is not reachable by change of field from ℚ, so it is recorded as not decided.
- **G5 (reductions along every residue datum).** The filed route already uses a general "limit datum" (step 2), and ArithmeticTensorPricesPartII §1.3 is stated for one.
- **G6 (staging of the additions).** ArithmeticTensorPrices is on main, so the Hölder addition is planned as a `gaps` addition at the design stage. ArithmeticTensorPricesPartII is a pull request, so the dilation limits become an own section beside its §1.3, as Part III's design did for its additions to ArithmeticTensorPricesPartII.
- **C2 (Part IV §§3–4 missing from §1's Needs).** The route of §1 uses Part IV's circuits and checks-and-guesses vocabulary and lane-parallel sorting and lookup. Part IV's brief (G2) makes sorting and lookup BooleanCircuitsAndBitArithmetic's.
- **C3 (NoPatchRuleByDiagonalization).** The law class term hwAssembled is assembled from exactly the steps that family restates; Part IV's brief C7 checked the same. The filing's remark on the status of the planar chain ("locators only", "status T3") predates that family's designs.
- **C5 (full tariffs).** Part I states Layers 4 and 6–8 at full tariffs, while filed §5(c) is at every tariff. The Lean's Good asks no fullness, but its strip_left asks a full tariff. The design must reconcile this as Part III's C8 did.
- **Merge-order position.** After every supplier: Parts III–VIII (not yet in the merge order) and BooleanCircuitsAndBitArithmetic (544); before Part X, its one consumer.

## Untrusted text

Nothing in the filed text, the issue bodies, the READMEs or the fetched files asked for an action outside this job.

## Files written

- `packages/ArithmeticTensorProductFormulaPartIX/target.md`
- `packages/ArithmeticTensorProductFormulaPartIX/sources.toml` (ATG, OAI26RHE, ACT, OAI26lib; the keys the family already uses)
- this report
