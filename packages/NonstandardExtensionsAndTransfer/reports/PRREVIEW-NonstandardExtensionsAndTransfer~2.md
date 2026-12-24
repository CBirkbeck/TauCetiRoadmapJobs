# Review of NonstandardExtensionsAndTransfer (pull request #8484 at b0aba09)
**Verdict:** accepted

**Summary.** Possibly out of scope: the null-set clause of the fourth headline (§5.11(f), two `Suggested.lean` theorems) has no refereed source and is absent from the cited formal library. Accepted: there are no findings. Every statement, Check and route was recomputed and held, the source locators agree with the texts, the supplier sections state what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and two format notes, none blocking, and one question on the attribution of §4.8(a). The head is the one the previous review read; that review had no findings, and its two small corrections and its format note are repeated here because the text is unchanged. A maintainer decides the scope question.

## C01 — 5.11 calls all its statements the roadmap's own, although DGL, Lemma 6.17, gives the counting-weight case of (a)–(c)

A reader who looks for a published form of the fourth headline is told there is none. The attribution paragraph of 5.11 (line 408) opens "The statements are this roadmap's." DGL, Lemma 6.17 (p. 34), proves that for an internal F with finite values on a hyperfinite X the function st F is Loeb-integrable with integral st of the average of F (DGL line 1667). For w = 1/|X| this gives (a) and (b) by linearity and monotonicity of the integral, and (c) by applying the lemma to F², G² and FG.

One wording that would do: "For the counting weight w = 1/|X|, (a)–(c) follow from DGL, Lemma 6.17, p. 34, which identifies st E_X F with the Loeb integral of st F; the weighted forms and (e)–(g) are this roadmap's", with Lemma 6.17 (p. 34) added to the DGL entry of the References.

## C02 — the description says everything the README names besides roadmaps on main is a consumer, but ValuationsOfOrderedFields is neither a consumer nor a prerequisite

The description has "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README names the planned ValuationsOfOrderedFields (lines 36 and 482) as the place where the facts of §0.13 belong, and states them itself because that roadmap is not yet in the repository. A reader of the description should learn that this roadmap carries a section that belongs to another. A sentence that would be right: "ValuationsOfOrderedFields, not yet a roadmap, is named as the home of the facts on convex subrings that this roadmap states itself in §0.13; everything else named in the README is a consumer, not a prerequisite."

## N01 — the last Check of 5.11 (line 417) uses §1.1(c), which the *Needs:* line of 5.11 (line 410) does not list

It reaches 5.11 only through §1.2. Listing §1.1 as used by the Check, or citing the Check of 1.2 that gives *A = d(A) for a principal U, would close it.

## N02 — the DGL entry of the References gives only the arXiv version

The book appeared in Springer's Lecture Notes in Mathematics in 2019 (Crossref record of DOI 10.1007/978-3-030-17956-4). Naming it beside arXiv:1709.04076v2, whose numbering the README uses, would show a reader that the source of three headlines is a published monograph.

## Questions for the author

- §4.8(a) reads as the internal-set case of Keisler's theorem that a countably incomplete κ⁺-good ultrafilter gives κ⁺-saturated ultraproducts, and the definition of goodness as the usual one (a monotone f refined by a multiplicative g, here g(s) = ⋂ G_α). Line 320 calls "the form of goodness above" and "the route of (a)" this roadmap's. SaturationAndQuantifierElimination §0.4 cites Chang–Keisler, *Model Theory*, §6.1, for the ℵ₁ case, and DGL, Theorem 2.80, refers to the same section. Was that section compared, and if it states (a) and this definition, would you cite it there? I did not open it: it is not among the sources the roadmap records.

## Verified sound

| statement | instances tried | values computed (one side / other side) | result | change |
|---|---|---|---|---|
| 0.13 convex subrings | ℚ with ℤ_(p); ℝ(t), t infinitesimal, x = −t; ℝ(t), t infinite; K = A | p ∈ m, p ≥ 1: not convex; π(−t) = π(0), −t < 0; P_t = ℝ(t); m = {0}, π = id | holds; Checks true | none |
| 0.13(a)–(e) routes | [0,1] ⊆ A; a ∈ m, \|a\| ≥ 1; any monotone order; A ⊆ A′; j : ℝ → K | t = (x−a)/(b−a) ∈ [0,1]; \|a\|⁻¹ ∈ A, a unit; π(x) ≠ π(y), x < y force π(x) < π(y); `nonunits_le_nonunits`; `ofArchimedean_stdPart`: onto | holds | none |
| 1.1 Łoś (headline) | reduced power of (ℕ, Even) along cofinite filter; one-point I; empty factor | ¬Even([id]) true, {odd i} not in filter; M^U = M; product empty while ∃v(v = v) holds U-most | holds; Checks true | none |
| 1.1(d) directed unions | π_k : ℕ^ℕ → ℕ^k, k ≤ l | π_k = r∘π_l, so N_(π_k) ⊆ N_(π_l); constants in every N_p | holds | none |
| 1.1(e), `exists_ultrafilter_wellOrderedProduct` | C = {0}; C = {0 < 1}, W nonprincipal; C = ω; C empty | V = image of W; x(0) > x(1) V-most, as {a₁ > a₂} ∈ W; tail {c ≤ c″ < c′} ≠ ∅; a point | holds; direction as Check says | none |
| 1.2(d), `const_surjective_nat_iff` (headline) | U principal; nonprincipal on ℕ; countably complete nonprincipal; finite A | onto, complete; [id] > every *n; complements of {x = n} would meet in ∅; one of k sets in U | holds both ways | none |
| 1.14 general extensions | identity of 𝔉; d(𝔉) ⊆ *𝔉; proper e, infinite S | not proper, internal = all subsets; elementary, sort ℕ = d(ℕ); *ι(N) ∉ e(S) by two transfers | holds | none |
| 2.3 internal sets | U principal; {0..N}; infinitesimals; [i ↦ {0,2,…,2i}]; T(i) = ∅ ≠ S(i) | all subsets internal; *S = {0..N} forces S = ℕ, N+1 ∈ *S; s/2 smaller bound; evens ≤ 2N; no map, no F_i | holds | none |
| 3.4 overspill, `overspill` (headline) | B = ℕ; U principal; N(i) = max{k ≤ n(i) : {0..k} ⊆ S(i)}; F = n on ℕ, 0 elsewhere | closed under +1, ≠ *ℕ; (a) fails; N(i) ≥ m U-most for each m; finite values, no bound | holds; Checks true | none |
| 3.5 hyperfinite sets | ∅; [i ↦ {1..i}]; {N..N}; U principal; finite X with k elements | \|∅\| = 0; \|X\| = [id] infinite; M−N+1 = 1; hyperfinite = finite; #S(i) = k U-most | holds | none |
| 3.6 sums | g(n) = n², N = 3; Σ1 on [i ↦ {1..i}]; E n/N; scratch `hsum U S 1 = S.map card` | 1+3+5 = 9; [id] = [id]; (N+1)/(2N), st = 1/2; proved in Lean by `simp` under the germ | holds | none |
| 4.7, `countable_saturation` (headline) | U principal; nonprincipal on ℕ; A empty; empty family | {m ≥ n}: f.i.p., ∩ = ∅; infinite N and positive infinitesimal; hypothesis fails at n = 0; ∩ = *A | holds; (b) true | none |
| 4.8, `IsGood`, `nonempty_iInter_of_isGood` | f(s) = J_(#s) ∩ {⋂S_α(i) ≠ ∅}; K finite; K = ℕ, U principal; κ ≤ κ′; s = ∅ | antitone, f(∅) = I; G = f(univ); good, yet {m ≥ n} have ∩ = ∅: `hU` needed; f(s∩κ); `s.Nonempty` excludes ⋂ = I | holds | question |
| 4.9 comprehension | X ≠ ∅ = Y, X₀ = ∅; X₀ = ℕ ⊆ *ℕ; (N_m) infinite | no map at all; H = {0..N}; {m ≤ N ≤ N_m} f.i.p. since min of finitely many N_m is infinite | holds | none |
| 5.10 standard part | (−1)^i/(i+1); 2+1/(i+1); [id]; U principal, −1/(n+1) on ℕ; n/N on {1..N} | 0; 2; 0 by `stdPart_eq_zero` (mk ≠ 0); sup 0 not attained; sup 1 attained at N | holds | none |
| 5.11(a)–(c), `stdPart_hsum_linear`, `_mono`, `_sq_le` (headline) | w = 1, F = 1/N; w = 1/N, F(1) = N; C < 0; ε-argument | st F = 0, I(F) = 1; same; X empty, against `hX`; I(F) ≤ I(G) + ε·m(w) for real ε | holds; both hypotheses needed | C01 |
| 5.11(e)–(f), `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits` | A = *ℝ; finite elements vs P_N; c = 0; c > 0, b = √c; values in A unbounded? | m = {0}; {1} null at finite, not at P_N; w = 0 on {F > 0}; I(1_N) ≤ b ∈ m_A; max\|F\| ∈ A | holds; order encoding matches §0.13(c) | none |
| 5.11(f)(4) | A ≤ A′ as `ValuationSubring` | scratch proof `nonunits_le_nonunits.2 h hnull` elaborates | holds | none |
| 5.11(g) | K = ℚ, U principal; K = ℚ, any U | m = {0}, π = id, residue field ℚ ≠ ℝ; no √2 in *ℚ, no ℝ → *ℚ | holds | none |
| 5.12 densities | finite X; evens in {1..N}; r ∈ [0,1]; finite A, \|X\| infinite | #(A∩X)/#X; ⌊N/2⌋/N within 1/N of 1/2; ⌊r\|X\|⌋/\|X\| ∈ (r − 1/\|X\|, r]; k/\|X\| infinitesimal | holds | none |
| 5.15 general extensions | trivial extension; 𝔐 from π_k along V on ℕ^ℕ | §3.4(a) fails for B = ℕ; a_k infinite, every infinite [y∘π_k] > a_k, so §4.9(d) fails | holds; proper, not ℵ₁-saturated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at its open head | yes: the three forms of countable incompleteness; principal and countable-index cases | |
| 1.2 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes: some n : I → ℕ tends to infinity along U | filed as MetricUltraproductsOfNormedRings "§6", which now cites this section |
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes, at its open head | yes: filter l, n → ∞, nonempty X_i, decreasing P_m nonempty l-mostly | |
| 4.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | |
| 4.8 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes: a sequence of members with empty intersection, made decreasing | |
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes | yes: one limit lim_U of a real family bounded U-mostly | |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes | yes: every family bounded U-mostly; class 0 iff norm 0 U-mostly | |
| 4.7, 5.10, Scope (comparison only) | SaturationAndQuantifierElimination §§0.3–0.4; MetricUltraproductsOfNormedRings §§3.6, 5.3; MeasurableCardinalsAndUltrapowers §2.1, Layer 4 | yes, main and open head | yes | compared, not used |

Downstream use: residue monotonicity up to null sets for HyperfiniteLengthCategories (README Downstream consumers, §5.11(f)(1)), 9 clauses: ultrafilter → Mathlib `Ultrafilter`; hyperfinite X → `hyperfiniteSet` (§3.5); weight and maps → `internalApply` (§2.3(a)); mass in A → `hsum` (§3.6); convex A → `ValuationSubring` with `Set.OrdConnected` (§0.13(a)); m_A → `ValuationSubring.nonunits` (§0.13(b)); order of k_A → §0.13(c); null N → `internalSet`, `Set.indicator`; conclusion → `residue_hsum_le_of_null`.
Downstream use: the universe of HyperfiniteLengthCategories (filed text, Why it matters; README Downstream consumers), 6 clauses: image ultrafilters → `Ultrafilter.map` (§1.1(d)); embeddings → `Filter.Germ.compTendsto` (§1.1(d)); directed union → §1.1(d), Tau Ceti `FirstOrder.Language.aElementary_iSup`; Łoś → §1.1(a); nonstandard extension → §1.14(d); results → 5.15. Not statable in Lean (many-sorted formulas), as the module docstring says; the pinned Mathlib and Tau Ceti have no many-sorted logic.
Downstream use: countable saturation for SimultaneousNearMinimizers (§4.7(a)), 4 clauses: countably incomplete → `¬ CountableInterFilter`; internal → `IsInternal`; initial intersections → `hfip`; conclusion → `countable_saturation`. A scratch statement of §5.10(d) (attained supremum of standard parts) against the file's carriers elaborated with no further hypothesis.

- Source locators read at the text: GN 22 (printed page = running head, pp. 4, 16, 47–54); DGL 33 (printed pages from running heads, pp. iv, 4–22, 34, 110); ADH 3 (Lemmas 3.5.10–3.5.11, p. 148; p. 149); OAI26lib 34 declarations in 10 files at commit 25d68c0, all present under the names the README gives.
- Venues: ADH, Annals of Mathematics Studies 195, Princeton University Press 2017 (journal reference on its arXiv record); DGL, Springer Lecture Notes in Mathematics, 2019 (Crossref record); GN lecture notes on the author's page, not refereed, carrying no headline alone.
- Library declarations checked at the pins: 62 Mathlib names of the README by `#check` (all exist; signatures of the `ArchimedeanClass.stdPart` lemmas, `FiniteResidueField.ofArchimedean`, `ValuationSubring.nonunits_le_nonunits`, `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` and `Filter.Germ.compTendsto` read); 18 Mathlib and 3 Tau Ceti files named in the contracts exist; Tau Ceti `aElementary_iSup` (needs a nonempty directed family), `aElementary_firstOrder_iff`, `Fragment.firstOrder` opened.
- Cross-roadmap citations resolved: 7 supplier citations and 6 comparison citations, at main and at the open heads of the two suppliers; the three end-goal roadmaps exist (one on main, two open) and the four planned roadmaps the README names are packages on the board.
- Automatic checks, run again: `depcheck: 112 roadmaps, 504 edges, 0 problem(s)`; `sections: 0 finding(s)`; no change outside the folder; elaboration gives 10 `sorry` warnings and nothing else.
- Signatures and padding: the 16 elaborated types compared with the README, no lost binder, same generality; one-tactic probe (`rfl`, `trivial`, `infer_instance`, `simp`, `simp_all`, `exact?`) on the 10 theorems closes none; the library near-matches contain no statement of any of them.
- Filed text: 12 sections and the scope, neighbours and conventions paragraphs compared; departures: none. Citations of MetricUltraproductsOfNormedRings follow its present section numbers (§6 → LengthSpacesAndPointedLimitsDictionary §1.7 and its §5.1; §3 → §§3.1, 3.5, 3.6; §7 → §5.3); the citations of ValuationsOfOrderedFields, which is not a roadmap of the repository, are carried by §0.13 and by Mathlib's declarations.
- `metadata.toml`: `topic = "math.LO"`, `core = true`, right for logic. Previous review: no findings to check; its C01, C02 and N01 stand at this unchanged head.

Overlap check: read MetricUltraproductsOfNormedRings, MeasurableCardinalsAndUltrapowers, TransitiveModelsAndAbsoluteness, FineStructureOfL, ZeroSharpAndTheCoveringLemma, SaturationAndQuantifierElimination; nothing shared. Their ultrapowers of the set-theoretic universe, fine ultrapowers, saturation for norm conditions, the algebraic ultraproduct and Keisler's theorem are other objects, cited here as compared. No roadmap on main or open owns internal sets, overspill, hyperfinite sums, good ultrafilters or convex subrings of ordered fields.

Source independence: 11 passages compared with 3 sources (GN proofs of 8.21, 8.24–8.28; DGL proofs of 2.41, 2.66, 2.67, 2.78 and Definition 2.64; ADH proof of 3.5.10; three docstrings), none shared beyond forced notation; largest share DGL, about 33 of about 95 locators; contents compared with DGL Chapter 2 §§1–9 and GN §8: independent. The order ultrapower, internal sets, overspill and hyperfinite sets, saturation is forced by the *Needs:* lines of 2.3, 3.4, 3.5 and 4.7; standard parts come last, not first, and Layer 0, 1.14, 4.8, 5.11, 5.12 and 5.15 have no counterpart.

Research link: Layers 1–5 are the ultrapower model, transfer, overspill, saturation and hyperfinite sums that Di Nasso, Goldbring and Lupini (2019) use for Ramsey theory and combinatorial number theory, §5.11 extending their Lemma 6.17; the Summary names planned roadmaps toward conditional results on elliptic L-functions and Ш. Rests on DGL (read) and the README.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the null-set clause of the fourth headline (§5.11(f), `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits`) is in no refereed source; the README calls 5.11 its own. Maintainers' decision 1 (OpenAI collection) was weighed: REval.lean carries the residue laws at a scale, but none of the ten cited files states null sets, so it does not cover the clause. Field: logic. Other headlines: DGL, Springer Lecture Notes in Mathematics 2019 (Crossref); ADH, Princeton 2017. No cited author is CBirkbeck. Lowest rung: Mathlib's germs and `stdPart`.

## Not verifiable

- Chang–Keisler, *Model Theory*, §6.1, which the question on §4.8(a) concerns: not among the roadmap's recorded sources, not opened.
- The Springer edition of DGL was not compared with arXiv v2, whose numbering and printed pages the README cites; the publisher's page did not load, so the volume number of the series was not confirmed.

## Source issues

- **Error** in GN at Theorem 8.21, p. 52: the source says every map from a small subset A₀ of an internal A into an internal B extends to an internal map A → B; it should require B nonempty or A empty, since for A₀ = ∅, A ≠ ∅ = B no map exists; affects a stated result.
- **Misprint** in GN at Theorem 8.11, p. 50: the source says the variables y₁,…,y_m range over the sort for P(X); it should be y₁,…,y_n, as in the formula; affects nothing.
- **Misprint** in DGL at Theorem 2.78, proof, p. 21: the source defines the internal set of T_n by the condition σ(i) ∈ T_n; it should be σ(i) ∈ T_n(i); affects nothing.
- **Misprint** in DGL at Theorem 2.79, proof, p. 21: the source names the family {B_x} and then chooses σ(a) in the intersection of sets A_x; it should use one letter; affects nothing.

## For the human reviewers

- Scope: README 5.11 (line 408) calls its statements its own; (f), on null sets at a convex subring, is stated by two `Suggested.lean` theorems, and the cited openai/math files (REval.lean and nine others) carry the residue laws at a scale only.
- Research link: the end goals of the Summary are reached through HyperfiniteLengthCategories and SimultaneousNearMinimizers, which are packages on the board at the target stage, not roadmaps of the repository.
