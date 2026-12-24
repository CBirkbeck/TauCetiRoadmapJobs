# Review of NonstandardExtensionsAndTransfer (pull request #8484 at b0aba09)
**Verdict:** accepted

**Summary.** Possibly out of scope: one headline clause, the residue laws at a convex subring with null sets (§5.11(e)–(g)), has no refereed source, only an unrefereed formal analogue. There are no findings. The sampled statements, Checks and source locators held when computed, and `Suggested.lean` elaborates with only `sorry` warnings. Nothing blocks: there are two small corrections (5.11 lacks the DGL locator for its counting-weight case, and one sentence of the description is inexact), one format note and one question on the attribution of §4.8(a). The maintainers decide whether their scope decision covers the residue clause.

## C01 — 5.11 calls all its statements the roadmap's own, although DGL, Lemma 6.17, already gives the counting-weight case of (a)–(c)

A reader looking for the published form of the fourth headline finds none. The attribution paragraph of 5.11 (line 408) opens "The statements are this roadmap's." DGL, Lemma 6.17 (p. 34), proves the following for an internal F with finite values on a hyperfinite X: st F is Loeb-integrable, and its integral is st of the average of F (DGL line 1667). With w = 1/|X|, linearity and monotonicity of the Loeb integral give (a) and (b). Applying the lemma to F², G² and FG, together with Cauchy–Schwarz for the integral, gives (c). One possible wording: "For the counting weight w = 1/|X|, (a)–(c) follow from DGL, Lemma 6.17, p. 34, which identifies st E_X F with the Loeb integral of st F; the weighted forms and (e)–(g) are this roadmap's." Lemma 6.17 (p. 34) would then also go into the DGL entry of the References.

## C02 — the description says that everything the README names besides roadmaps on main is a consumer, but ValuationsOfOrderedFields is neither a consumer nor a prerequisite

The description has the sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README names the planned ValuationsOfOrderedFields as the home of the convex-subring facts of §0.13 (lines 36 and 482), which this roadmap states itself. That planned supplier, whose material is stated here, is a change a reader should know about. One possible wording: "Roadmaps on main are cited by name. ValuationsOfOrderedFields, which is not yet a roadmap, is named as the home of the facts on convex subrings that this roadmap states itself in §0.13. Everything else named in the README is a consumer, not a prerequisite."

## N01 — The last Check of 5.11 (line 417) uses §1.1(c), which the *Needs:* line of 5.11 (line 410) does not list

§1.1(c) comes in only through §1.2. You could add §1.1 to the line, or cite the Check of 1.2 that states *A = d(A) for a principal U.

## Questions for the author

- §4.8(a) appears to be the internal-set case of Keisler's theorem: a countably incomplete κ⁺-good ultrafilter gives κ⁺-saturated ultraproducts. DGL, Theorem 2.80, points to Chang–Keisler, *Model Theory*, §6.1, for good ultrafilters (its reference [23]). Line 320 calls "the form of goodness above" and "the route of (a)" this roadmap's own. Was Chang–Keisler §6.1 compared, and if it states (a) and this definition of goodness, would you cite it there? I could not check this, because that text is not among the sources the roadmap records and I did not open it.

## Verified sound

| statement | instances tried | values computed (one side / other side) | result | change |
|---|---|---|---|---|
| 0.13 convex subrings | ℚ with ℤ_(p); ℝ(t) with t infinitesimal, x = −t; P_2 in ℚ; P_g for finite g | p ∈ m, p ≥ 1, so ℤ_(p) is not convex; π(−t) = π(0) via t ∈ m, but −t < 0; P_2 = ℚ | holds; Checks true | none |
| 0.13(a)–(d) routes | [0,1] ⊆ A; x ∉ A; a ∈ m with \|a\| ≥ 1; A ⊆ A′ | t = (x−a)/(b−a) ∈ [0,1]; \|x⁻¹\| < 1; a⁻¹ ∈ A, contradiction; `nonunits_le_nonunits`: B.nonunits ≤ A.nonunits ⟺ A ≤ B | holds | none |
| 1.1 Łoś (headline) | reduced power of (ℕ, Even) along the cofinite filter; empty sort; principal at i₀ | [i↦i] is neither Even nor makes ¬Even hold filter-most; ∃v of the empty sort is false on both sides; d is a bijection | holds; Checks true | none |
| 1.1(e), `exists_ultrafilter_wellOrderedProduct` | C = {0<1} with W nonprincipal; C = ω+1, route (i)–(iii) | x(0) > x(1) for V-most x, since {a₀ > a₁} ∈ W; at ω, before(ω) = limit of through(n); tails give (iii) | holds; quantifier order correct | none |
| 1.2(d), `const_surjective_nat_iff` (headline) | U principal; nonprincipal on ℕ; finite A = {a₁..a_k} | onto; [i↦i] > every *n; one of k sets in U, so d_A is onto | holds | none |
| 1.14 general extensions | identity of 𝔉; d(𝔉) ⊆ *𝔉 | identity is not proper, internal = all subsets, hyperfinite = finite; d(𝔉) is elementary with sort ℕ = d(ℕ) | holds | none |
| 2.3 internal sets | U principal; {0..N}; infinitesimals; [i↦{0,2,…,2i}] | every set is internal; *S = {0..N} forces S = ℕ, then N+1 ∈ *S; s/2 is a smaller bound; 2N+2 ∈ *(2ℕ) | holds | none |
| 3.4 overspill, `overspill` (headline) | B = ℕ; U principal; F = n on ℕ, 0 elsewhere; prolongation set | ℕ is closed under n+1 but ℕ ≠ *ℕ; (a) fails; finite values, no bound; {n : m·\|s(m)\| < 1, m ≤ n} ⊇ ℕ | holds; Checks true | none |
| 3.5 hyperfinite sets | ∅; X = [i↦{1..i}]; {N..N}; U principal | \|∅\| = 0; \|X\| = [i↦i], #X = 𝔠; M−N+1 = 1; hyperfinite = finite | holds | none |
| 3.6 sums | g(n) = n², N = 3; Σ 1 on [i↦{1..i}]; E n/N; harmonic | 1+3+5 = 9 = 3²; [i↦i] = [i↦i]; (N+1)/(2N), st = 1/2; infinite | holds | none |
| 4.7, `countable_saturation` (headline) | U principal; nonprincipal on ℕ; A empty | {m ≥ n}: finite intersection property, empty intersection; infinite N and a positive infinitesimal exist; hfip fails at n = 0 | holds; converse (b) true | none |
| 4.8, `IsGood`, `nonempty_iInter_of_isGood` | f(s) = J_{#s} ∩ {…}; κ ≤ κ′; nonprincipal on ℕ | antitone since J_{#t} ⊆ J_{#s}; s_i finite since i ∉ J_k; f(s∩κ) works; 𝔠 sets *ℕ∖{x} with empty intersection | holds; antitone direction correct | question Q1 |
| 4.9 comprehension | X ≠ ∅ = Y, X₀ = ∅; X₀ = ℕ ⊆ *ℕ; lower bound of (N_m) | no map exists (GN 8.21 lacks the condition); H = {0..N}; {m ≤ N ≤ N_m} has the finite intersection property | holds | none |
| 5.10 standard part | (−1)^i/(i+1); 2+1/(i+1); [i↦i]; U principal with −1/(n+1) on ℕ | st = 0; 2; 0 (Mathlib junk value, `stdPart_eq_zero`); sup 0 is not attained | holds | none |
| 5.11(a)–(c), `stdPart_hsum_*` (headline) | w = 1, F = 1/N; w = 1/N, F(1) = N; X empty | st F = 0 but st I(F) = 1; st F = st 0 but st I(F) = 1; every sum is 0 | holds; both hypotheses needed | C01 |
| 5.11(e)–(f), `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits` | A = *ℝ; A = finite elements vs P_N; c = 0 and c > 0 in (2) | m = {0}: w = 0 on N; {1} null at finite (1/N ∈ m), not at P_N; b = √c ∈ m | holds; π_A order encoding correct | none |
| 5.11(g) | K = ℚ with U principal | m = {0}, π = id; no ℝ → *ℚ since there is no √2 | holds | none |
| 5.12 densities | finite X; evens in {1..N}; r ∈ [0,1] | #(A∩X)/#X; ⌊N/2⌋/N within 1/N of 1/2; ⌊r\|X\|⌋/\|X\| ∈ (r−1/\|X\|, r] | holds | none |
| 5.15 general extensions | trivial extension; 𝔐 ⊆ *𝔉 along V on ℕ^ℕ via π_k | §3.4(a) fails for B = ℕ; a_k is infinite, every infinite [y∘π_k] exceeds a_k, so §4.9(d) fails | holds; proper but not ℵ₁-saturated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the open head | yes: ¬CountableInterFilter ⟺ n → ∞ ⟺ members with empty intersection | follows filed MetricUltraproducts "§6", which now cites it |
| Conventions | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes: principal ultrafilters are not countably incomplete; the other ultrafilters on a countable set are | |
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes, at the open head | yes: filter l, n → ∞, nonempty X_i, decreasing P_m | |
| 4.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes: n tends to infinity | |
| 4.8 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes: decreasing form by finite intersections | |
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes | yes: unique lim_U of a bounded real family | |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes | yes: bounded and norm attained along countably complete U | |
| 4.7 (comparison) | SaturationAndQuantifierElimination §0.4; MetricUltraproductsOfNormedRings §5.3 | main; open head | yes: Keisler's theorem; norm conditions | not used |
| 5.10, Scope (comparison) | MetricUltraproductsOfNormedRings §3.6; SaturationAndQuantifierElimination §0.3; MeasurableCardinalsAndUltrapowers §2.1, Layer 4 | yes | yes | not used |

Downstream use: §5.11(f)(1) for the consumers' null sets (README Downstream consumers), 9 clauses: ultrafilter → Mathlib `Ultrafilter`; hyperfinite X → `hyperfiniteSet` (§3.5); weight → `internalApply` (§2.3(a)); m(w) ∈ A → `hsum` (§3.6); convex A → `ValuationSubring` + `Set.OrdConnected` (§0.13(a)); m_A → `ValuationSubring.nonunits` (§0.13(b)); π_A order → §0.13(c); null N → `internalSet`, `Set.indicator` (§5.11(f)); conclusion → `residue_hsum_le_of_null`.
Downstream use: the universe of HyperfiniteLengthCategories (README Downstream consumers), 6 clauses: image ultrafilters → `Ultrafilter.map` (§1.1(d)); embeddings → `Filter.Germ.compTendsto` (§1.1(d)); directed union → §1.1(d), Tau Ceti `FirstOrder.Language.aElementary_iSup`; Łoś → §1.1(a); nonstandard extension → §1.14(d); results → 5.15. It is not statable in Lean (many-sorted), as the docstring says.
Downstream use: countable saturation for SimultaneousNearMinimizers, 4 clauses: countably incomplete → `¬ CountableInterFilter` (LengthSpacesAndPointedLimitsDictionary §1.7); internal → `IsInternal` (§2.3); initial intersections → `hfip`; conclusion → `countable_saturation`. Scratch statements of near-maxima (§3.5(e)) and density additivity (§5.12(a)) against the file's carriers elaborated.

- Source locators checked: GN 24, with printed pages read from the running heads; DGL 34, where printed page = PDF page − 9, including Lemma 6.17 (p. 34); ADH Lemmas 3.5.10–3.5.11 (p. 148) and p. 149; OAI26lib 40 declarations in 10 files at commit 25d68c0, all present.
- Venues checked on publisher pages: DGL is Springer Lecture Notes in Mathematics 2239 (2019); ADH is Princeton University Press (2017).
- Library declarations opened at the pins: Mathlib `Algebra/Order/Ring/StandardPart.lean` (`stdPart` l.274, `stdPart_eq_zero` l.285, `mk_sub_pos_iff` l.411, `lt_of_stdPart_lt` l.429, `stdPart_le_of_le` l.433, `ofArchimedean` l.235, `ofArchimedean_stdPart` l.396; `FiniteElement` derives `ValuationRing`); `ValuationSubring.lean` (`nonunits` l.549, `nonunits_le_nonunits` l.569); `FilterProduct.lean` instances; `Germ/Basic.lean`; `Ultrafilter` `map`/`bind`/`of`; `boundedFormula_realize_cast`; `isElementary_of_exists`; `sum_sq_le_sum_mul_sum_of_sq_le_mul` l.138. Tau Ceti: `aElementary_iSup` (DirectedUnion.lean l.56), `aElementary_firstOrder_iff`, `Fragment.firstOrder`. All 18 Mathlib files named in the contracts exist.
- Cross-roadmap citations resolved: 7 *Needs:* citations and 6 comparison citations, against main and the open heads of #6314 and #7675. All consumer and end-goal roadmaps exist, on main, as open pull requests or as board packages.
- Automatic checks: dependency check `depcheck: 115 roadmaps, 517 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; no change outside the folder; `lake env lean` gives 10 `sorry` warnings and nothing else.
- `#check @` of all 16 declarations: no lost binder, and the generality matches the README. One-tactic probe (`rfl`, `infer_instance`, `simp`, `decide`, `trivial`) on the 10 theorems: none closes.
- Filed text: 12 sections and the scope, neighbours and conventions paragraphs compared; departures: none. Re-pointed citations follow MetricUltraproductsOfNormedRings to its current ids; the ValuationsOfOrderedFields citations become §0.13 under the plan's gap entry, or Mathlib.
- `metadata.toml`: `topic = "math.LO"`, `core = true`, which is correct for logic.

Overlap check: read MetricUltraproductsOfNormedRings, MeasurableCardinalsAndUltrapowers, TransitiveModelsAndAbsoluteness, FineStructureOfL, ZeroSharpAndTheCoveringLemma, SaturationAndQuantifierElimination. Nothing is shared. Their ultrapowers (of ZFSet, fine ultrapowers), countable saturation for norm conditions and Keisler's theorem are other objects, compared here and not used. ValuationsOfOrderedFields is a board package only, and §0.13 says it belongs there.

Source independence: 10 passages compared with 3 sources (GN 8.21, 8.26 and 8.28 proofs; DGL 2.50, 2.66 and 2.67 proofs; ADH 3.5.10 proof; three docstrings), sharing nothing beyond forced notation. The largest share is DGL with about 34 of about 115 locators (OAI26lib about 40 declaration names, GN 24, ADH 3). Contents compared with DGL Chapter 2 §§1–9 and GN §8: independent. The order ultrapower → internal → overspill/hyperfinite → saturation is forced by the *Needs:* of 2.3, 3.4, 3.6 and 4.7. Standard parts come last, not first as in DGL, and Layer 0, 1.14, 4.8, 5.11, 5.12 and 5.15 have no counterpart in either contents.

Research link: Layers 1–5 are the ultrapower model, transfer, overspill, saturation and hyperfinite sums that Di Nasso, Goldbring and Lupini (2019) use for Ramsey theory and combinatorial number theory, with §5.11 extending their Loeb-integral Lemma 6.17. The Summary says the roadmap serves planned roadmaps toward conditional elliptic-curve results. This rests on DGL (read) and the README.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: no refereed source states the residue clause of the fourth headline (§5.11(e)–(g), `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits`). The README calls 5.11 its own, and the only other form is an unrefereed machine-written analogue (OAI26lib, REval.lean), which it is unclear whether maintainers' decision 1 covers. Field: mathematical logic. The other headlines are in DGL, Springer Lecture Notes in Mathematics 2239 (2019): Theorem A.12, Propositions 2.41 and 2.66, Theorem 2.78, Lemma 6.17. Convex valuations are in ADH, Princeton University Press (2017). No cited author matches CBirkbeck.

## Not verifiable

- Chang–Keisler, *Model Theory*, §6.1, which the question on §4.8(a) concerns, is not among the roadmap's sources and was not opened.
- The book version of DGL (Springer Lecture Notes in Mathematics 2239) was not compared with arXiv v2, whose numbering and printed pages the README cites.

## Source issues

- **Error** in GN at Theorem 8.21, p. 52: the source says every map from a small subset A₀ of an internal A into an internal B extends to an internal map A → B; it should require B nonempty or A empty, since with A₀ = ∅, A ≠ ∅ and B = ∅ no map exists; affects a stated result.
- **Misprint** in GN at Theorem 8.11, p. 50: the source says the variables y₁,…,y_m range over the sort for P(X); it should be y₁,…,y_n, as in the formula; affects nothing.
- **Misprint** in DGL at Theorem 2.46, p. 15: the source writes the formula with parameters y₁,…,y_k but substitutes B₁,…,B_n, and writes ϕ(x, …) inside {t ∈ A | …} in the proof; it should use one index and ϕ(t, …); affects nothing.
- **Misprint** in DGL at Proposition 2.47, proof of (1), p. 16: the source writes the union as {t : t ∈ A or x ∈ B}; it should be "t ∈ B"; affects nothing.
- **Misprint** in DGL at Proposition 2.75, proof, p. 21: the source defines X_a by the condition a ∈ X; it should be a ∈ Y; affects nothing.
- **Misprint** in DGL at Theorem 2.78, proof, p. 21: the source writes B_n through σ(i) ∈ T_n; it should be σ(i) ∈ T_n(i); affects nothing.

## For the human reviewers

- Scope: README 5.11 (line 408) calls (e)–(g), stated by two `Suggested.lean` theorems, its own. Their only other form is OAI26lib REval.lean (openai/math, RankCircuits/NSA), machine-written and not refereed. A maintainer already decided this pull request is in scope.
- Research link: the Summary's end goals are ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open pull requests) and TateShafarevichFiniteness (on main), "stated given named inputs". They are reached through HyperfiniteLengthCategories and SimultaneousNearMinimizers, which are board packages at the target stage.
