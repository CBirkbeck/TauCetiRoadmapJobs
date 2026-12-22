<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42122#issuecomment-7931987254 -->
Review (claude) of 85831cd

Verdict: accepted

**Source independence:** 21 passages compared (the 15 sampled locators and six prose passages: 1.3(d), 9.1, 16.1 clauses (1)–(3), 8.1, 11.1, Lemma A.6) with 4 sources. The longest run shared with a source is about 5 words, in 16.1's list of the clauses of ACT Theorem A.1, which a statement's hypotheses force. The largest share is OAI26lib, 34 of 57 keyed locators. Contents compared with the library's folder layout (Core, Exact, Coffer, Cube, Extract, Cloud, Parity): independent. The layer order 4→5→6→7 and 8→…→14 is forced by the Needs lines, and no layer maps one-to-one onto a folder run.

**Research link:** Layers 4–14 restate the comparison route of ACT Theorem A.1 (OpenAI, 2026) and of the Euclidean product formula, OAI26RHE Theorem 3.27 (OpenAI, 2026). These enter the collection's proofs toward the Riemann hypothesis and rank statements for elliptic curves over ℚ. Basis: README Summary and the two manuscripts read at the locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published- and personal-mathematics and importance tests. The headline targets are formalised in openai/math (HeckeWeil/T: `Anchor.thermal`, `ArithmeticPrices`); ACT and OAI26RHE are unrefereed. Field: number theory. No author name matches the pull request's author. 8.1 compared with Fritz, arXiv 2112.05949.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding survived verification. `Suggested.lean` elaborates at the pins with `sorry` as its only warning, the dependency and section checks report nothing, and every sampled locator and supplier citation I opened holds. The three supplier additions (ArithmeticTensorPrices §11.4, PadicFunctionalAnalysis §1.5, ConvexAnalysisAndDuality §3.9) are correct and correctly numbered. There are three small corrections and one format note, none blocking.

## C01 — Three of the downstream consumers named in the README do not exist anywhere

A reader who looks for ArithmeticTensorProductFormulaPartVIII, PartIX or PartX to see how 2.1, 5.3, 8.1, 10.1 or Layers 15–16 are used will find nothing. None of the three is on main, in an open roadmap pull request, among the board's packages (only Parts II to VII are there) or in the merge order. Part I's own README, at the head of its open pull request, mentions Part IX only as a planned part. In `## Downstream consumers` (lines 1025–1034), the smallest change would be to say that Parts VIII to X are planned parts of the family, or to drop the three bullets until those parts are filed. The bullets for Parts IV and V match their filed targets: Part V's target cites 1.1(a), 1.2(b)–(c), 1.3(d), 1.4, 2.1, 3.3(ii), 7.2(b) and 14.1.

## C02 — LargeDeviations §6.1 does not state the count of types as a result

The supplier contract (line 1101) and the route of 3.2 cite LargeDeviations §6.1 for "at most (n + 1)^|I| types of words of length n". §6.1 states the method-of-types bounds and Sanov's theorem. The count appears only inside its proof route, as at most (n + 2)^|α| types for samples of size n + 1. An implementer reading the statements of §6.1 will not find it. The count is elementary, so it would be enough to say "§6.1, proof route" in the contract, or to state the count in a clause of 3.2 itself.

## C03 — The tilt-lemma addition lists ConvexAnalysisAndDuality §3.1 among its needs, but uses it only in a remark

In `additions/tilt-lemma.md` the `*Needs:* 3.1.` line creates a scheduling edge from §3.9 to directional derivatives. The statement is about functions on an abelian group, and its proof route (the tilts φ_y) uses nothing from §3.1. Only the second bullet, which identifies the tilt with a directional derivative for sublinear f on a real vector space, mentions §3.1. The smallest change is to write `*Needs:* nothing beyond Mathlib` and keep the reference to §3.1 in that bullet's prose.

## N01 — The routes keep work-log phrasing

Lines such as "Route detail: … were read; the proofs of the tag lemmas were not" (3.2, 5.3, 6.3, 9.2, 10.1, 13.2) record how far a reviewer read rather than mathematics. The filed text defines the T2 status this way, so this is a matter of form only. Wording such as "the library's proof, at the files named, is not restated here" would read as timeless.

## Verified sound

**Elaboration.** `lake env lean` on `Suggested.lean` at the pins gives three warnings, all "declaration uses `sorry`" (lines 259, 281, 489), and no errors. The TauCeti imports (`Global.Places.Basic`, `PlacesOver.Ramification`, `PlacesOver.Relative`) have built object files. No `set_option`, no sorry'd data, `theorem` only.

**Padding probe.** I replaced every `sorry` with `rfl`, `simp`, `infer_instance` and `aesop` on a scratch copy, elaborated as above. None of the three theorems closes. `simp` and `aesop` leave unsolved goals on `split_and_fold_of_crude` and `exists_isDominated_monoidHom`, and make no progress on `exists_isThermalFamily`. No padding.

**Headline theorems.** The Summary lists four:
1. 14.1, an anchor gives thermal families. Stated as `exists_isThermalFamily`.
2. 15.1/15.2, the statements given flats. Named in the module docstring as not statable, because the dual-test price carrier is in no pinned library and not in ArithmeticTensorPricesPartII's Lean file; §8.4 there says "Not stated in the Lean file". The reason is correct.
3. 3.2(i), recognition of the direct-sum law. Stated as `split_and_fold_of_crude`.
4. 8.1, the common eigenvector lemma. Stated as `exists_isDominated_monoidHom`.

Every statable headline is stated.

**Lean against README.** I read the elaborated signatures. The binders are explicit and none is lost. `IsAnchor` extends `IsExactPrice`, which carries `IsPrice (coldTariff K) width`. `HasAdelicHeightInequality` has integral, nonzero T, `∃ᶠ n`, a Z per place and per n, and the conclusion `0 ≤ Σ weight v * a v`, as in 4.1. `IsThermalFamily` has six fields, matching clauses (1)–(6) of 1.3(d) and the library's `Thermal` (HeckeWeil/T/Defs.lean, `Thermal`). `CoeffField` matches `Coeff`. `placeAbv` at a finite place is `relativeAbsValue ℚ`, which TauCeti defines as the finite place raised to 1/(e·f) (PlacesOver/Relative.lean, `relativeAbsValue_apply`). That is |·|_v extending |·|_p, as the Conventions say. The names `Tariff.vecNorm`, `CoeffField.tariff` and `CoeffFamily.DenseAtInfinity`, flagged as found nowhere, are declared in `Suggested.lean`.

**Pinned declarations.** I opened every Mathlib and Tau Ceti name the README cites with `#check` at the pins, in two scratch files: all 22 Mathlib names of 1.1, 1.4, 2.1, 8.1, 11.1 and 14.1, and the seven Tau Ceti names `TauCeti.GlobalNumberFields.Place`, `normAbs`, `finprod_normAbs_eq_one`, `NumberField.FinitePlace.relativeAbsValue`, `localDegree`, `TauCeti.softMaximum` and `softMaximum_eq_zero_of_isEmpty`. All resolve. `TauCeti.softMaximum β x = log(Σ exp(β x_i))/β` (Analysis/SpecialFunctions/Log/SoftMaximum.lean), which is soft_w at β = 1/w, as the Conventions say.

**Dependency check:**

```
depcheck: 72 roadmaps, 265 edges, 0 problem(s)
```

**Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against d29c2ff0faec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Sources: the seeded sample.** OAI26lib locators were read in the library's files at commit 25d68c0, through the sources service under the existing key.

| target | locator | checked |
|---|---|---|
| 1.1 | Defs.lean `Coeff`, `Coeff.tariff`, `completion`, `big`; Prices.lean `actual`, `actual_dense`, `completion_dense`, `big_dense` | present. The library's `completion` is ℂ at infinite places, the README's "ℂ-family", and `actual` is the completions. Hypotheses as stated. |
| 1.2 | Defs.lean `Cost`, `Compatible` | the three clauses, with `charge(op(A.map emb))`, as stated |
| 1.3 | Defs.lean `Thermal`, `ArithmeticPrices`, `BigArithmeticPrices` | six fields as stated; (AP) with d ≥ 2 and the ℂ-family, (BAP) with finrank ≥ 2 and `big` |
| 1.4 | Core/Compact.lean | `CompactSpace (Price E C)` and `T2Space`, through the homeomorphism onto books obeying the rules and the direct-sum law |
| 3.3 | Core/Fold.lean `Direct.split`, `Split.rate`, `Split.crude` | present; `Fold`, `Crude` and `Split` as in 3.1 |
| 4.1 | Exact/Anchor.lean `Anchor`; Coffer/Discount.lean `Fence` | `height` asks ∃ᶠ n, ∀ v ∈ s, ∃ Z, with s containing the infinite places and T integral and nonzero, as 4.1 and 4.3(ii) say |
| 4.3 | OAI26RHE Definition 3.44, p. 157 | finite places only, a_v > 0, conclusion Σ n_v a_v ≤ h_∞(T): as described. ArithmeticTensorPrices §11.1 on main says what 4.3(i) uses. |
| 5.3 | Coffer/Close.lean `fence_flat`, `exists_fence` | present |
| 6.1 | WireGeometry/Comparison.lean `Family.cat`; ArithmeticTensorPricesPartII §6.2 step 2 (head of its PR) | step 2 derives the CN inequality for every member of the class, unconditionally ("which then holds for d"). Steps 1 and 3 condition only the consequences on the plane not lying in 𝒞. |
| 9.1 | Extract/Fair.lean `Fair`; Cloud/Contract.lean `Candidate` | upper, inherit_bound, burst (Nonempty I, sitewise, jointly injective) and scalar, as stated |
| 9.2 | Contract.lean `Fair.rate`, `candidate`, `Fair.shift`, `Candidate.shift`, `Candidate.of_limit`, `Candidate.compact` | all present |
| 11.1 | Cloud/Mean.lean `Action`, `Good`, `stationary` | `Good` includes `pos` (every f ≥ 0 lies in S), as the README says the library adds. The statement without it holds: see the table. |
| 12.1 | Cloud/Arithmetic.lean `Climate.arithmetic` | ∃ s ≥ 0, HasSum: as stated |
| 15.3 | ACT Theorem A.1, p. 6 (ACT line 283) | totally imaginary K (ACT lines 42, 234), placements in the plane: as stated |
| 16.1 | ACT Theorem A.1 p. 6; Lemma A.6 p. 12 (line 588); §A7 p. 20 (line 1008); Lemma A.10 p. 21 (line 1061); §A8 p. 22 (line 1114); Lemma A.11 p. 23 (line 1135); "Simultaneous selection" p. 24 (line 1213); §A9 p. 25 (line 1249) | every page and number matches (the running heads equal the positions; contents page lines 112–118). Clauses (1)–(4) of A.1 and the set of places of A.6 (infinite, over 2, where T₀ is not integral) are as described. |

Also checked outside the sample:
- FritzVS2 Theorem 2.4 is on p. 10 (FritzVS2 line 385).
- OAI26RHE Definition 3.25 is on p. 124, Theorem 3.27 on p. 125, §3.2.1.2 begins on p. 126, and "Recognizing the direct sum rule" is on p. 127 (OAI26RHE lines 6307, 6342, 6400, 6478).

No locator is flagged unverified by the author.

**Supplier citations of the changed sections.** Every section is new. I opened each cited supplier on main or at the head of its open pull request.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1–1.4, 3.x, 7.1, 9.x | ArithmeticTensorProductFormula 1.3, 2.1–2.5, 3.1, 3.2 | yes, at its open head | yes | laws (1)–(6) of 2.3 numbered as used; 2.4 has law (6) from the others and the dictionary |
| 3.3 | ArithmeticTensorProductFormula 4.3 | yes | compared only | |
| 2.1 | ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | §1.2 API "Pull-backs and multiples" gives wire pseudometric c·d_q(g(a), g(b)) |
| 5.1, 5.3, 6.3 | ArithmeticTensorPricesPartII §§8.4(a)–(c), 9.0 | yes, at its open head | yes | 9.0 defines outlines, devices and good devices |
| 6.1 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | §8.4 route step 5 makes the wire pseudometrics a class as in §6.2 (written over ℚ; (a) and (c) are for every field) |
| 6.2 | PlanarPricesInPositiveCharacteristic §5.3; ArithmeticTensorPricesPartII §8.4(c) | yes, at its open head | yes | §5.3(a) compactness and minimal elements, (c) homogeneity, for real normed E |
| 7.1 | PlanarPricesInPositiveCharacteristic §§1.4, 5.1, 5.2; ArithmeticTensorPricesPartII §1.2; ArithmeticTensorPrices §9.2 | yes | yes | §5.2: w_p = V₁ on convex C for d_p Euclidean |
| 4.3, 5.3, 11.3, 12.1 | ArithmeticTensorPrices §§2.1, 8.3, 11.1 (main) | yes | yes | §2.1 has the product formula and the integral-sign inequality; §11.1 has both predicates |
| 4.3 | ArithmeticTensorPrices §11.4 (addition) | addition | yes | see below |
| 10.1 | PadicFunctionalAnalysis §1.5 (addition) | addition | yes | |
| 13.2 | ConvexAnalysisAndDuality §3.9 (addition) | addition | yes | |
| 11.1 | ArithmeticTensorPricesPartII §4.1; ClassicalErgodicTheory §0.6; AmenableGroups §9.2 | yes | yes | §4.1 needs 0 ∈ 𝒮, closure up to domination and sup ≥ 0, all met by an additive submonoid; Markov–Kakutani is for commuting maps of any monoid |
| 3.2 | LargeDeviations §6.1 | yes | in its route only | C02 |
| 8.1 | AmenableGroups §9.2; ProbabilisticAndMetricNumberTheoryPartII §3.1; AsymptoticSpectra §§1.2–1.3; ConesOfRankKAndMonotoneFlows | yes | compared only | headings checked |

**Supplier additions.**
- ArithmeticTensorPrices §11.4 is the next id after 11.3, and "11.4" is mentioned nowhere in the supplier. The two implications are correct against §11.1 as it stands on main. The obstruction fails only if every power decomposes; then s = the infinite places, a_w = −α and δ = γ give −α·Σ_w n_w = −α ≥ 0, a contradiction. The Lean rate is β_v = n_v·a_v: at finite v, normAbs = |·|_v^(n_v) ≤ 2^(kβ_v) ⟺ |·|_v ≤ 2^(k a_v).
- PadicFunctionalAnalysis §1.5 is the next id after 1.4; the only "1.5" in the supplier is inside "Lemma 1.1.5". I checked the elimination route step by step: ‖c·ι(u₁) + y‖ = max(|c|, ‖y‖) when y vanishes at the pivot and |ι(u₁)| ≤ 1. Both Checks recomputed.
- ConvexAnalysisAndDuality §3.9 is the next id after 3.8. I checked the route: the tilt is finite (bounded below by −φ(−z)), ℕ-homogeneous along the subsequence n = k·m, additive along y, and keeps additivity along earlier w with φ_y(w) = φ(w). All four Checks recomputed.

Each addition carries no record line and no gap.

**Adversarial table** (sampled targets, headline theorems).

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.1 Checks | ℚ(i), (1, i); 1 + i at the place above 2; ℚ's ℂ-family | n_∞ = 2/2 = 1 and n_(1+i) = [ℚ₂(i):ℚ₂]/2 = 1; ‖(1, i)‖_∞ = √2 ≈ 1.414214; Mathlib norm of 1 + i = (absNorm 2)^(−1) = 1/2, root 2^(−1/2) ≈ 0.707107; |2|_v = (1/4)^(1/2) = 1/2 = |2|₂ since 2 = −i(1 + i)²; the closure of ℚ in ℂ is ℝ, not dense | holds |
| 1.1 normalisation | d_v = e·f; Mathlib norm (p^f)^(−ord) = (p^(−ord/e))^(ef) | equals |·|_v^(d_v) | holds |
| 1.2 Check (local matrices) | A ≠ 0 local over K at the cold tariff; Z = ∅ | ‖A ⊗ 1‖_op = 1 for Z ≠ ∅; 0 for Z = ∅, where the charge is −∞ and every tensor on X × ∅ is 0 | holds |
| 1.3 Check | K = ℚ(i), x = 1 + i, one-element layout | gains t·ln√2 ≈ 0.346574t and −0.346574t; sum 0 | holds |
| 1.3 clause 5 from 1.4 | the coordinate P ↦ P°(L, T) | continuous by the topology, hence Borel; bounded by 1.4 | holds |
| 1.4 bounds | flag off, ℚ, |·|₂, λ = 1: T = (3, 4) and (3, 1/4) | max(1, 1/4) → 0; max(1, 4) → ln 4 ≈ 1.386294 | holds |
| 1.4 flag on | T = (3, 4), λ = 1 | bounds ln 4 and ln 5; soft_(1/2)(ln 3, ln 4) = ½ ln 25 = ln 5 ≈ 1.609438 | holds |
| 1.4 zero width | W = 0, flag on, wire on q letters | between λ ln 1 = 0 and λ ln √q = (λ/2) ln q | holds |
| 3.1 rate of ℓ² | one site, flag on | λ ln √2 = (λ/2) ln 2, so ρ = λ/2 | holds |
| 3.2(i) (headline) | ℓ² at one site, λ = 1, T₁ = T₂ = (1) | Fold(1): ln 2 ≤ ln(1 + 1) = 0.693147, holds; Fold(½): ln 2 = 0.693147 > ½ ln 2 = 0.346574, fails as the Check says. Crude with w < 0 is impossible: T₂ = 0 gives p(T) ≤ p(T) + w ln 2. ρ ≥ 0 by the lower bound of 1.4 (entries 0/1). | holds; not vacuous |
| 3.3(ii) | crude bound: m tags erased by ⊗_(a∈s)(1, …, 1) | ℓ² operator norm √m per site, so m^(|s|/2) and charge |s|·c·ln m; Crude(s, W + (|s| + 1)c); two points at the cold tariff give ρ = ‖a − b‖ | holds |
| 3.3 width comparison | x = (0, 0), d = 1 | soft_1 = ln 2 = soft_0 + ln 2 = 0.693147 | equality, as stated |
| 4.1 Check | Z = 0, a_v = ln‖T‖_v | ‖T^⊗n‖_v = ‖T‖_v^n (Euclidean and max norms are multiplicative); Σ_(v∈s) n_v ln|T_x|_v ≥ 0 by ArithmeticTensorPrices §2.1 | holds |
| 4.1 Lean vs README | n·δ moved across in WithBot; Q(L, T) = ⊥ | n•⊥ = ⊥ for n ≥ 1 on both sides | same predicate |
| 4.3 (i), (ii) | over ℚ, T = (1, 1); b_v = t·a_v | arch = log₂√2 = 0.5; ‖ι(·)‖_(C_t) = ‖·‖_v | holds |
| 5.3 Check | all legs at one point | H(T) = 0, so H(Z) ≤ −nδ forces Z = 0 and a_v ≥ ln‖T‖_v | holds |
| 6.1 Checks | Euclidean equality; ℓ¹ with x = (0,0), y = (1,1), o = (1,0), z = (0,1); t = 0 | ℓ¹: 4 ≤ ½ + ½ − ¼·4 = 0 fails, as stated; t = 0 gives the triangle inequality | holds |
| 6.2 Check | V₁ of triangle (0,0), (1,0), (0,1), and dilated by 3 | (2 + √2)/2 = 1.707107; 5.121320 = 3 × 1.707107 | holds |
| 7.2 Check (dim 0) | E = {0}, zero price | law (5) with soft_0 = max holds; adelic inequality holds since Z = 0 is forced | holds |
| 8.1 (headline) | doubling p(g^n) = (2^n + 1)/2; p(g^n) = 0 for n ≥ 1; p(g^n) = 2^(n²); p ≡ 0 | 2^(n+m) + 2^n + 2^m + 1 ≤ 2^(n+m+1) + 2 ⟺ (2^n − 1)(2^m − 1) ≥ 0, so q(g) = 2; second: q = p is dominated, q(g) = 0; third: ratio 2^(2m+1) unbounded; fourth: no q with q(1) = 1 | holds; each hypothesis needed |
| 9.1 burst Check | T = (U, U), ℓ² | ‖T‖ = √2‖U‖, so the bonus is (t/2) ln 2 = c ln 2 (equality) | holds |
| 9.2(i) | label at s; infinite and finite v | (w(s) + t/2) ln 2 at infinite v, w(s) ln 2 at finite v | holds |
| 10.1 Check | x ∈ K^× on one element, A < 0 | Z = 0, n·t ln|x|_v ≤ nB since t ln|x|_v < A + B < B | holds |
| 11.1 | S an additive monoid only (not a cone) | rational convex combinations equal (1/N)·(element of S), so sup ≥ 0, and real ones by uniform limits; the PSL₂(ℤ) fixed points (1 ± √5)/2 and (3 ± √5)/2 are disjoint | holds without the library's `pos` |
| 11.3 (i) | A = H° − ε/2, B = b_v | q° < A + B = q° + ε/2; δ = ε/2, a_v = b_v/t | route consistent |
| 12.1 Checks | ℚ(i), x = (1 + i)/3; ℚ, T = (1/2) | −0.752039t − 0.346574t + 1.098612t = 0 (3 inert, n = 1, |x|₃ = 3); ∓t ln 2 | holds |
| 13.1/13.2 counts | |I| = 1, n = 1; general n | touched origins n·n^(|I|−1) = n^|I|; 2^(n^|I|)·2^((n+1)^|I| − n^|I|) = 2^((n+1)^|I|); (ii) at n = 1: t ln√2 = 2t ln√2 − (t/2) ln 2 | holds |
| 14.1 (headline) | Lean hypotheses; E = {0} with the zero price | `IsAnchor` is satisfiable (dim-0 row), so not vacuous; continuity bound at T = (3, 4), T′ = (3, 0): 2 ≤ 4 | holds |
| 15.1–15.3 | ℚ(√2); ℚ(√−3), E = ℝ² | completions are dense at the two real places; the ℂ-family is not; §8.4(d) over ℚ gives (F_2), and 2.1(i) gives dim ≤ 2 | holds |
| 11.4 addition | obstruction failure at (α, γ) | −α·Σ_w n_w = −α < 0 | contradiction, as stated |
| 1.5 addition | ℚ → ℚ₃, T = (1, 0), U = (3, 1); ℤ → ℚ_p | min over a of max(|1 − 3a|, |a|) = 1 at a = 0 ≤ 3; |1 − bp|_p = 1 | holds |
| 3.9 addition | ℤ with |·|; ℝ² Euclidean with e₁, e₂ | sup of 2|z| − |z − 1| − |z + 1| is 0; f(e₁ + e₂) = √2 = b; f(u) − f(u − e₁) = 0.414214 < g(e₁) = 0.707107 | holds |

**Downstream use.** 14.1, "an anchor gives thermal families", has 7 clauses:
- K a number field → Mathlib `NumberField`
- E finite-dimensional real inner product space → Mathlib
- H an anchor → 4.2 `IsAnchor` over 2.3 (restated `IsExactPrice`)
- k a coefficient family → 1.1 `CoeffFamily`
- dense at infinity → 1.1 `DenseAtInfinity`
- t > 0
- a thermal family on the price space → 1.3 `IsThermalFamily` with `PriceSpace`

It is written in `Suggested.lean`. Part V's target cites exactly these clause labels.

**Duplication and ownership.** Nothing in Mathlib or Tau Ceti states any target: Loogle finds no hits for the objects, and grepping the pinned Tau Ceti finds no thermal, anchor, tilt or Markov–Kakutani declaration. The restated Part I definitions live under this roadmap's namespace, so no fully qualified name clashes. The overlap report lists no dropped ids, no second copy and no shared added ids. Each object the closest roadmaps own is cited by section and not restated. 5.2, 6.1 and 11.1 are stated here because their natural owner, ArithmeticTensorPricesPartII, is still a pull request, and each says where it belongs.

Overlap check: read ArithmeticTensorProductFormula (open head), ArithmeticTensorPricesPartII (open head), PlanarPricesInPositiveCharacteristic (open head) and ArithmeticTensorPrices (main, and the open heads that add its §§8.6–8.7 and §9.4); shared objects and their owners: tariffs, layouts, prices, exact prices and the dictionaries, owner ArithmeticTensorProductFormula §§2.1–2.5 (cited here); dual-test prices, the wire laws, the tensor-free metric theorem and square devices, owner ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4, 9.0 (cited; flats in 2.1 are defined on top of them); pull-backs, joint convexity, the shared bit and minimal homogeneous dual-test prices, owner PlanarPricesInPositiveCharacteristic §§1.2, 1.4, 5.1–5.3 (cited); flexible prices and the predicates of the archimedean obstruction and height inequality, owner ArithmeticTensorPrices §§8.3, 11.1 (cited; this package's §11.4 is added there, and no open head adds to its Layer 11); flats over ℚ, anchors and thermal families, which ArithmeticTensorProductFormula's scope plans for "Parts III–X", owner this roadmap; nothing else shared.

**Filed text.** All 16 sections compared (board issue 40701); departures: none. Additions filed against "ArithmeticTensorPrices §11.1", "PadicFunctionalAnalysis §1.3" and "ConvexAnalysisAndDuality §3.1" are placed at the ends of those layers as §§11.4, 1.5 and 3.9, as the supplier rules require. Filed citations of ArithmeticTensorPricesPartII §§4.1, 6.2, 8.4 additions and of ArithmeticTensorProductFormulaPartII §§3, 4 (later in the merge order) are stated here as 11.1, 6.1, 5.2 and 3.2, following the accepted design. PlanarPricesInPositiveCharacteristic "§4(a), (b)" follows that text to its present numbering, §§1.4 and 5.1–5.3. The end goal of "Why it matters" is carried in the Summary.

Source independence: 21 passages compared (the 15 sampled locators and six prose passages: 1.3(d), 9.1, 16.1 clauses (1)–(3), 8.1, 11.1, Lemma A.6) with 4 sources. The longest run shared with a source is about 5 words, in 16.1's list of the clauses of ACT Theorem A.1, which a statement's hypotheses force. The largest share is OAI26lib, 34 of 57 keyed locators. Contents compared with the library's folder layout (Core, Exact, Coffer, Cube, Extract, Cloud, Parity): independent. The layer order 4→5→6→7 and 8→…→14 is forced by the Needs lines, and no layer maps one-to-one onto a folder run.

Research link: Layers 4–14 restate the comparison route of ACT Theorem A.1 (OpenAI, 2026) and of the Euclidean product formula, OAI26RHE Theorem 3.27 (OpenAI, 2026). These enter the collection's proofs toward the Riemann hypothesis and rank statements for elliptic curves over ℚ. Basis: README Summary and the two manuscripts read at the locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published- and personal-mathematics and importance tests. The headline targets are formalised in openai/math (HeckeWeil/T: `Anchor.thermal`, `ArithmeticPrices`); ACT and OAI26RHE are unrefereed. Field: number theory. No author name matches the pull request's author. 8.1 compared with Fritz, arXiv 2112.05949.

## Not verifiable

- The library files that the sampled locators do not name were not opened: Cube/*, Coffer/Short, Vault, Finance, Parity/Tilt and Test. The README's T2 routes through them were read as outlines only.
- Whether Mathlib derives `Regular` from inner regularity and finiteness on a Hausdorff space (14.1, step 2) was not checked by elaboration. The compact Hausdorff target makes it true mathematically.
- Automatic checks set aside as false positives: the two "found nowhere" citations (PadicFunctionalAnalysis §1.5, ConvexAnalysisAndDuality §3.9) are this package's additions, and the three "found nowhere" Lean names are declared in `Suggested.lean`.

## Beyond the filed text

- 15.3, the planar corollary from ArithmeticTensorPricesPartII §8.4(d).
- 15.2(c), the dimension-by-dimension form.
- 3.2 and 3.3 at any set of sites and width function, not only on a real normed space.
- 1.4 stated at every tariff.
- The Lean statements.

All are true and sourced.

## Source issues

- none

## For the human reviewers

- Licence: the openai/math repository is Apache-2.0 with its copyright placeholder unfilled (filed text, "Licence class"); the library and manuscripts are machine-written and unrefereed.
- The library files read through the sources service under key OAI26lib were fetched from raw.githubusercontent.com/openai/math as the authors' own page. That fetch went to a scratch copy of the manifest, which itself is unchanged.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "85831cdb0ec392049acb80590bcc142615e324b9", "job": "REV-PKG-ArithmeticTensorProductFormulaPartIII", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
