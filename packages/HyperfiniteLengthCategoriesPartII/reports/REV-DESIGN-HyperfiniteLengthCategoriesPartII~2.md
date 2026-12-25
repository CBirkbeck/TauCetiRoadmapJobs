<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45038#issuecomment-8075263534 -->
Review (claude) of c84f4eb

Verdict: accepted

**Source independence:** 17 passages compared with 2 sources (ten sentences on the manuscript, seven docstrings or headers of the library), longest shared run 9 words (N01); largest share OAI26lib, 24 of 38 locators; contents compared with OAI26lib's file list: the sections correspond to groups of its files in the order the *Needs:* lines force, with 5.14 placed by the roadmap's own choice: independent.

**Research link:** the layers restate, for the universe of the OpenAI Math Release formal library (OpenAI, 2026), the residue field at a scale of §7.3.3 of its Tate–Shafarevich preprint, as cases of the valuation theory of real closed fields in ValuationsOfOrderedFields; rests on the README's Summary and OAI26TSF Definitions 5.21, 7.8.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is a closed declaration of openai/math at commit 25d68c0 (files read), unrefereed. Field: mathematics (ordered fields, nonstandard analysis). No cited author matches a contributor of this design.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the earlier round are repaired, the new Layer 0
(sections 0.3–0.13) agrees clause by clause with the library files its Locator lines name, and the
adversarial pass over the repaired and the sampled statements found nothing false. There is no
finding. Two small corrections (the index set under Layer 0 should be stated as a hypothesis, and one
sentence on what the library proves is slightly too strong) and one format note (three comparison
sentences share short runs of words with the manuscript) go to the package stage; none blocks.

## The findings of the earlier round

- **F01 (P1), repaired.** No *Needs:* line, route, Check or Dependencies paragraph cites a section of
  HyperfiniteLengthCategories any more. The facts used are stated in "Layer 0: the collection's
  universe", sections 0.3–0.13, each opening with its owner, for instance in 0.13: "This section
  belongs in HyperfiniteLengthCategories, in the section the family numbers 13; this roadmap's family
  cites it as §3 (Conventions)." The plan has eleven `gaps` entries with this roadmap as supplier and
  the section `Layer 0: the collection's universe (0.N)`, and every target that used a fact carries
  `target:0.N` with its `gap:` prerequisite. The section check that reported 73 unresolved citations
  now reports none. The entries were reviewed as statements: each is a section of its own that says
  where it belongs; HyperfiniteLengthCategories has no text on main, in an open pull request or in
  the merge order, so no addition to it is possible; and no roadmap, Mathlib or Tau Ceti states these
  facts (searched by object: the horizon, germs of bounded support, presented laws: no README on main
  or at an open head has them).
- **F02 (P2), repaired.** The Check "C_G is a choice" of 2.5 now reads "let ε = g^(−idx), which is
  positive and tiny, since gⁿ < g^idx for every standard n … No moderate subfield contains both,
  since it would contain ε and 1/ε = g^idx, which is not moderate … The element 1/g is no witness: it
  is moderate and not tiny at G, and lies in std(ℝ)(g)." Recomputed in the table below. The pattern
  (1/g called tiny at G) occurs nowhere else: the Checks of 1.2 and 3.8, the Layer 2 Example and the
  plan's tests all say that 1/g is not tiny at G.
- **C01, applied.** Scope and ownership now says "By its §5.15(a)–(b) all of them hold also in every
  nonstandard extension of a standard universe in the sense of its §1.14, §3.4(e) and §5.10(d) for
  proper extensions", and why they stay compared. Checked at the head of
  NonstandardExtensionsAndTransfer: its §5.15(a) lists §§2.3(b)–(d), 3.5(a)–(e), 3.6(a)–(d) and
  5.11(a)–(g), and its §5.15(b) lists §§3.4(e) and 5.10(d).
- **C02, applied.** The Check "Normalisation needs light sets" of 4.12 now argues from
  res(card s) = 0 and 1/0 = 0 against the expectation 1 of the constant 1, and says Σ_s is not
  defined there.
- **N01, N02, applied.** The Layer 1 Example says "(5.14, used here only as an example)"; the
  Locator paragraph of 3.8 says "internal errors that are negligible at each point admit one
  negligible bound".

## C01 — Layer 0 rests on "the collection's index set", which no text constructs; 0.4 should take its data as a hypothesis

At the head of 0.4 the worlds, the world ultrafilter, the samples with idx(s), the stages, the first
stage and the maps trim_j are introduced as what "the collection's index set provides", and the text
adds that HyperfiniteLengthCategories "constructs them with three properties, which are all this
layer uses of them". An implementer of 0.4 has nothing to open for that index set: the roadmap named
has no text yet, and Scope and ownership says the index set is not treated here. The plan already
lists it under the hypotheses of 0.4, so the two readings (this particular index set; any such data)
prove the same statements, and the README only has to choose.

I checked that the second reading is enough. In the files of the Locator lines of Layer 0, the only
facts about the index set that are used are: the world filter is an ultrafilter; j ≤ k means that
some r has r ∘ trim_k = trim_j for most worlds (`Stage.le_iff`, which makes ≤ a preorder by
definition); `Stage.sequence_bound` with `joint`; and `idx_ge` at the first stage. Such data exist
trivially: worlds = samples = ℕ with a nonprincipal ultrafilter, idx(s) = s, one stage with trim the
identity; then idx(trim(w)) = w > n for most w, every sequence of stages is bounded by the one
stage, and the universe of 0.4 is the ordinary ultrapower along that ultrafilter.

The smallest change: open 0.4 with "Let worlds with an ultrafilter, samples with idx, and stages
with a first stage and maps trim_j be given, with the three properties below; the collection's index
set, constructed in HyperfiniteLengthCategories, is such data", and add the one-stage example as a
Check (it shows the hypotheses are satisfiable, and that with one stage the universe is an ordinary
ultrapower).

## C02 — "Every clause of Layer 0 is proved there too, at the files its Locator line names" has two more exceptions

The sentence in Conventions ("Reading the library") names one exception, the value map of [n] in
0.6(c). Two further clauses are not declarations of the files named for their sections. The first
claim of 0.4(a), that base_j is the image of base_k under r when j ≤ k by r, is not stated in
NSA/Hull.lean or NSA/Boot.lean; its content is the private lemma `reidx_ev` of NSA/Runtime.lean
(a property holds at r(s) for base_k-most s exactly when it holds for base_j-most s), and
`g_reidx` in Boot.lean is its form for germs. The representation of horizonN at the first stage in
0.8(a) is not a theorem of NSA/Horizon.lean either: it holds by the definition of horizonN through
the quotation at idx. Both statements are true and their routes in the README are complete; only
the sentence about the library is too strong. Add the two clauses to the exceptions, or name
Runtime.lean for 0.4(a).

## N01 — Three comparison sentences share runs of 9, 8 and 5 words with the manuscript

The Locator paragraphs of 4.11 ("against a positive measure of moderate mass preserves
inequalities"), 4.12 ("sums with internal weights of moderate total variation") and 4.13 ("sums on
moderate lists telescope") use the manuscript's own phrases from the second paragraph after its
Definition 7.8 (OAI26TSF lines 6515–6520). Each is one short clause, attributed and located, so this
is wording only; "integrating internal representatives against a positive measure whose mass is
moderate keeps inequalities", "sums weighted by an internal function whose total variation is
moderate" and "sums over lists of moderate length telescope" would avoid the runs.

## Questions for the author

- Once HyperfiniteLengthCategories states that its universe is a nonstandard extension in the sense
  of NonstandardExtensionsAndTransfer §1.14(d) (that roadmap's Downstream consumers already say so),
  do 0.13(a), (c), (e) for internal predicates and 3.8(b) become cases of its §5.15? I could not
  check it: the internal types here live at every universe level and are not obviously sorts of one
  standard universe, and the identification has no text yet.

## Adversarial table

Values are mine. Rows: the repaired passages, the fifteen sampled targets, the headline theorems.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.3(c) horizonCount | n = 0, 1; one exponential dropped | d = 2^(2^0) = 2 and 2^(2^1) = 4; c·log d = 0.000395, 0.000790; exp = 1.000395, 1.000790; exp again = 2.71936, 2.72043; ceilings 3, 3; single exponential ⌈1.000395⌉ = 2 | Check true; matches `horizonCount`, `horizonCount_pos` (0 < value) | none |
| 0.4 data | one-stage model: worlds = samples = ℕ, idx = id | ≤ reflexive by r = id; sequence bound = the stage; idx(w) > n for cofinitely many w | hypotheses satisfiable; universe = ultrapower | C01 |
| 0.4(c) | α = ∅; α one point | no family, G(∅) = ∅ = ∅ˢ; one class, std bijective | consistent with αˢ ≅ G(α) | none |
| 0.5(c) ∃ and ∀ | I with no element | nonemptiness transfers: α(s) = ∅ for base_j-most s; ∃: false ⇔ false; ∀: true ⇔ true | rule holds; hypotheses are those of `tr_ex`, `tr_all` (reindexed representatives) | none |
| 0.5(c) proofs | p false; p true | false: both sides vacuous; true: reindex so q holds at every r(s) | matches `tr_imp` | none |
| 0.5(e) | model = element of (Option Γ)ˢ represented by s ↦ some γ(s) | push: (γ(s), y(s)) with y(s) ∈ α(γ(s)); read: f(γ(s)) | matches `Models`, `models_push`, `rep_readType`, `tr_readProp`, `rep_read` | none |
| 0.6(c) | [0]; [std 3]; A infinite standard | no element, card 0; values 0, 1, 2, card std 3; Nat.card = 0 although nonempty (so \|A\|ₕ = 0 does not give "empty", and the README does not claim it) | holds | none |
| 0.6(e), (f) | P = {k : n < k}; k ≤ std 0, k ≤ std 1 | idx_ge with constant n + 1 gives std n < idx; k = std 0; k ∈ {std 0, std 1} | matches `atIndex_idx`, `std_lt_idx`, `hnat_std` | none |
| 0.7(a) junk values | x/0; √(−1); 0⁻¹ | 0; 0; 0, all by transfer | field laws need only x·x⁻¹ = 1 for x ≠ 0 | none |
| 0.7(b) | cast ℕˢ → ℝˢ at idx and idx + 1 | strictly monotone needs the strict ordered ring structure; injective needs characteristic 0 | hypotheses as in `hnatCast_strictMono`, `hnatCast_inj` | none |
| 0.8(b), (c) | one point; [std 3]; Σ over an empty index; I = [2] with fibres [3], [5] | 1 = horizonN⁰; 3 ≤ horizonN¹, 3 > 1; card 0 ≤ horizonN⁰; 8 ≤ 2·5 | exponents as in `testable_prod` (m + n), `testable_sub` (m), `testable_sigma` (m + n, or 0) | none |
| 0.8(d) | A = [std 3] of level 0 | probe = lift of Fin 3 to level 3, r ∘ s = id | matches `Testable.exists_retract` | none |
| 0.9(a) locality | p everything; p nothing; p proper | r = id in the first two; else the two retractions i ↦ (i or j) and patching | matches `Space.locality` | none |
| 0.9(c)–(d) presented law | R = graph of res on moderate x | b plot ⇔ some plot a with R(a(i), b(i)); legal a and R(a, b) give legal b | matches `plot_present`, `legal_present` | none |
| 0.10(b), (c) | constant family std 5; "k is standard" on [horizonN] | internal, hence a plot; if legal it would be internal with a largest element std n₀ < std(n₀ + 1) < horizonN | plots = internal families; legal ⇒ internal needs testable (retract) | none |
| 0.13(c) | p = "k standard" | holds at every std n, at no k above all std n | not legal; legality needed | none |
| 0.13(b), (d) | n = 0, 1 | std 0 < std 1 ≤ idx ≤ horizonN; k ≤ std 0 ⇒ k = std 0 | matches `idx_large`, `horizonN_gt`, `initial_std` | none |
| 0.13(e) | P_n = {k ∈ ℕˢ : k > std n} | P_0, …, P_n hold at std(n + 1); common point: any k above all std n, for instance idx | holds; route uses (a), (d), (c) in that order, no circularity | none |
| 1.1(b) | K = ℝ: x = 5, y = 0; x = 0, y = 3; c = −1 | 5 ≼ 0 fails; 0 ≺ 3 holds, 3 ≺ 3 fails; max(−1 + 2, 0) = 1 not ≺ 1 | laws and hypotheses as in `Grow.eq_zero`, `Much.nonzero`, `AlmostLE.mul_left_nonneg` (0 ≤ z, z ≼ 1) | none |
| 1.1(b) change of scale | ℝ(t): g = 2, h = t; g = t, h = 2 | s_2 = 2 ≤ t¹; s_t = t ≤ 2ⁿ never | passes one way only; `Grow.mono_scale` | none |
| 2.5 Check, non-uniqueness | g = v(G) > every 2ⁿ; ε = g^(−idx) | gⁿ < g^idx so ε < g^(−n); g/2 ≤ g + ε ≤ 2g; \|p(u)/q(u)\| ≤ C(2g)^d·2/\|b\| for u in that range; 1/ε = g^idx > gⁿ | true as repaired | none |
| 2.5(a)–(d) | order of use; G = ⊥ | (c) → (d) → (b), (a) by Zorn; C_⊥ = std(ℝ) by ValuationsOfOrderedFields §3.3(c) | no circularity; `coefficientChoice` is maximal among moderate subfields and contains the standard reals | none |
| 2.7 Check, equality | u_i = 2^(i − m), m = horizonN | [m + 1] has card ≤ horizonN²; u_0 = 2^(−m) < g^(−n); u_m = 1; least i₀ outside Z has res u_(i₀) = 2·0 = 0 | Z not internal; equality and comparison not legal | none |
| 2.7(d) | [std 5], [idx], [horizonN] | 5 ≤ 2³; idx ≤ idx¹ at of(idx), > 2ⁿ at ⊥; H > gⁿ at every G | small ⇒ testable, not conversely; `testable_of_bound` needs only card ≤ H | none |
| 4.10(a), (e) | E = 2δ_a + 3δ_b; E = δ_a − δ_b; count({a, b}), f = 1_a, g = 1_b | weights 2, 3, mass 5; weight −1, not monotone; E(fg)² = 0 ≤ 1·1 | matches `eval_eq`, `weight_nonneg`, `cs` | none |
| 4.10(c) | count([horizonN²]); count([2^horizonN]) | card H² ≤ H²; 2^H > Hⁿ for all n | slim; not slim | none |
| 4.11(b) | count([horizonN]), f = 1/H, g = 0, s = g | f − g = 1/H tiny; ∫f − ∫g = 1; mass H not ≼_g 1 | mass hypothesis needed, as in `heval_aeq` | none |
| 4.11(e) | uniform on [horizonN], i ↦ res(i/H); constant 1 | Σ i/H² = 1/2 − 1/(2H), res = 1/2; expectation 1 | holds | none |
| 4.12(b) | [std 5], f(i) = res(i); s = ∅; spike c at i ∈ s | 0 + 1 + 2 + 3 + 4 = 10; 0; c | matches `sumOn_empty`, `sumOn_spike`, `sum_res` | none |
| 4.12 Check, normalisation | s = all of [horizonN] | card = H, not moderate, res = 0; x/0 = 0; expectation of 1 is 1 | true as repaired | none |
| 4.12(d) | [horizonN], h = spike 1 at 0, f = 0 | avg h = res(1/H) = 0 = avg f | strictness needs small I, as in `ravg_lt` | none |
| 5.14(a) | 2 ≤ exp x forces x ≥ log 2 > 0; x ≺ y | y > n·x, exp y > (exp x)ⁿ | sign settled by the hypothesis; `hexp_gap` has the same three hypotheses | none |
| 5.14(b) | i = 0, j = 1 | Q_1/Q_0ⁿ = 2^(2^(idx²) − n·2^idx) > 2ⁿ; (log Q_i)ⁿ ≤ 2^(n·idx^(i+1)) < 2^(2^idx) | holds | none |
| 5.14(c) | i = K; formula at idx | L = Q_K^c ≤ Q_K so 1 ≺_(Q_K) L fails; inner power 2^(2^(idx^(K+1))) = Q_K, K + 1 = 510000001 as in 0.3 | i < K needed for L, every Q_i below H; `toLogHorizonCore` has i < 510000000 | none |
| 5.14(d) | i = 0, 1; floor bounds | Cloud_0 = exp(Q_K) > exp L + 1 ≥ H; log Slack_i = Slackbits_i·log 2 ≤ (Qbits_K/idx^i)·log 2 < (Slackbits_i + 1)·log 2 ≤ log Slack_i + 1 | i > 0 needed, as in `Cloud_below` | none |
| 5.14(e) | j, n standard | n·2^((j+1)·idx^(K+1)) < 2^(idx^(K+2)) | 1 ≺_(Ej_j) Q_(K+1) | none |
| Headline: density | 1.4(c) then (a); ℝ(t) with H′ = t² | conditions p_n(x) > 0 internal, 0.13(e) gives a point; ℝ(t): only ⊥ below t², a largest scale | (S) is what is used | none |
| Headline: residue field | x = idx at ⊥; x tiny ≠ 0 | res(idx) = 0 < 1 = res(1); res(x/x) = 1 ≠ 0/0 = 0 | "restricted to the moderate elements" needed and stated | none |
| Headline: extrema | I empty; f = res(i/H) on [horizonN] | no maximiser; max 1 at i = horizonN − 1, min 0 at 0 | nonempty needed and stated | none |
| Headline: integrals, telescoping | I = [2], p(0) = ∅, p(1) = {0}; [idx] at of(idx) | [f({0}) − f(∅)] + [f({0, 1}) − f({0})]; res(idx)·res(1/idx) = 1 = f(idx) − f(0) | holds | none |

## Duplication, overlap and order

By object, at the pins and at the open heads: no README on main or at an open head states the
horizon, germs of bounded support, testable types or presented laws; the pinned Tau Ceti has none of
them. Mathlib's `Filter.Germ` is cited for the germs of 0.4, not restated. The relations, P_g,
fields of representatives, growth classes and (S) are cited from ValuationsOfOrderedFields; real
closedness from RealRootCountingAndIsolation §1.1. No open pull request changes this roadmap, drops
an id it cites, or defines one by a revision.

Overlap check: read NonstandardExtensionsAndTransfer, ValuationsOfOrderedFields,
PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and
ActivationOfProjectedProductsPartII (no roadmap on main is close); the ring at a scale, the
comparison relations, fields of representatives, growth classes and property (S): owner
ValuationsOfOrderedFields, cited here; Łoś's theorem, overspill, countable saturation, hyperfinite
sums, near-maxima and residues in ultrapowers and in nonstandard extensions of a standard universe:
owner NonstandardExtensionsAndTransfer, compared here and not applied; the last three share only the
words "horizon" and "legal" in other senses.

Dependency check:

    candidate: HyperfiniteLengthCategoriesPartII is not in the merge order yet; checked as if placed after ValuationsOfOrderedFields (the intake inserts it when its design is accepted)
    depcheck: 138 roadmaps, 678 edges, 0 problem(s)

No UPWARD or CYCLE line. The section check read the citations of ValuationsOfOrderedFields at the
head of its open pull request and ended with

    sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Earlier findings: 2 of 2 repaired; 2 small corrections and 2 format notes applied.
- Layer 0 against the library, read in full: NSA/RootCount, Hull, Boot, Runtime, Sequences, Internal,
  Horizon, Solo, Law, InternalLaw, Saturation, Opack, Sections, Present, Select; by signatures:
  Algebra, Cast, Real, Analytic, Legal, LegalRules. Every clause of 0.3–0.13 has the hypotheses of the
  declaration it restates (the two clauses of C02 and the value map of 0.6(c) aside). Sampled targets
  of Layers 1–5 against Trop/Defs, Trop/Basic, Trop, NSA/Coefficient, ResidueLaw, FMeasure, HMeasure,
  REval, RSum, RAvg, ScaleSeq, EllipticRank/Scale and ScaleEj: all 15 sampled targets agree with their
  locators.
- Every declaration name of every Locator line (24 sections, 47 files) is declared in the file it is
  attributed to; none of the 47 files contains `sorry`, an `axiom` command or `native_decide`.
- OAI26TSF: Definition 7.4 on printed p. 130 (line 6425, running head line 6412); §7.3.3 on p. 131
  (line 6498); Definition 7.8, the two paragraphs after it, Example 7.9 and Definition 7.10 on p. 132
  (lines 6507–6534); Definitions 5.21 and 5.22 on p. 80 (lines 3950, 3964).
- Supplier sections opened at their current state, each stating what is used:
  ValuationsOfOrderedFields §2.1(b), §2.3(a) and (d), §3.3(a)–(c), §4.1(a) and (c), §4.2 with (c);
  RealRootCountingAndIsolation §1.1 on main with `isRealClosed_iff_forall_exists_isRoot_Ioo`;
  NonstandardExtensionsAndTransfer §§1.1(a), 1.14, 2.3(c), 3.4(a), 3.4(e), 3.5, 3.6, 4.7(a), 4.9(b),
  5.10, 5.11 and 5.15 (comparisons only).
- Mathlib at the pin (9a422c5), 37 names opened in the files the README gives, all present (the
  `Finset.sum_*` lemmas of 4.12 and 4.13 rest on the earlier round's check); among
  the new ones `Filter.Germ.coe_eq`, `Small`, `Shrink`, `Nat.card_prod`,
  `Nat.card_le_card_of_injective`, `Nat.card_sigma`, `Finite.exists_max`, `Finset.sum_le_sum` (the
  additive form of `Finset.prod_le_prod'`), `Real.sqrt_eq_zero_of_nonpos`, and
  `Real.pow_div_factorial_le_exp` with its hypothesis 0 ≤ x, which 5.14(a) meets.
- Completeness: 24 sections, each with hypotheses, a Locator and a *Needs:* line; six layers, each
  with Dependencies; 49 Checks, all true: those of Layer 0, the two repaired ones and those of the
  sampled sections were recomputed (table above), the others rest on the computed rows of the
  earlier round, whose text is unchanged. No LaTeX
  delimiters, machine path, pull-request number, `set_option` or algorithm in the README. The order of
  Layer 0 is the chain its *Needs:* lines force (0.4 → 0.5 → 0.6 → 0.7 → 0.8 → 0.9 → 0.10 → 0.11 →
  0.12 → 0.13). This lane does not elaborate, and a design has no `Suggested.lean`.
- Downstream use: the residue map (2.6(b)), 7 clauses: ℝˢ → 0.7(a) over the data of 0.4 (C01);
  scale → 1.2(b); moderate, tiny → 1.2(d); R_G → 2.5(a), 2.6(a); existence → 2.5(b) with 2.5(d) and
  ValuationsOfOrderedFields §3.3(b); uniqueness → 2.6(a); homomorphism, monotone, kernel →
  ValuationsOfOrderedFields §3.3(b).
- Downstream use: telescoping of residue sums (4.13(a), used by HyperfiniteLengthCategoriesPartIII),
  6 clauses: small I → 2.7(d); internal predicates → 0.6(b); legal p and f → 0.9(b), 0.10(c) and
  2.7(a); Σ → 4.12(b); the order conditions → stated in 4.13(a); the identity → 4.11(d), 4.12(a)–(b).
- Downstream use: exact extrema (3.8(e)), 4 clauses: testable nonempty I → 0.8(b); legal f → 0.9(b)
  and 2.7(a); lift → 2.7(b) with 0.12(d); maximum → 3.8(a)–(b), 2.6(b).
- Filed text: 14 sections compared (with the opening paragraphs, the end goal and the sources);
  departures: none. The citations of Part I, which the section check refuses, are recorded as the
  planned sections 0.3–0.13; the filed §3 ("cited from Part I §13 … not restated here") is carried as
  0.13 by the row `corrected: F01` of the repair, which I checked against that finding: the four
  labelled statements are 0.13(a), (b) with (d), (c) and (e), unchanged. Statuses are as filed (T1;
  0.12(b) T2, as Part I's filed text has it for its §12(b)).

Source independence: 17 passages compared with 2 sources (ten sentences on the manuscript, seven
docstrings or headers of the library), longest shared run 9 words (N01); largest share OAI26lib, 24
of 38 locators; contents compared with OAI26lib's file list: the sections correspond to groups of
its files in the order the *Needs:* lines force, with 5.14 placed by the roadmap's own choice:
independent.

Research link: the layers restate, for the universe of the OpenAI Math Release formal library
(OpenAI, 2026), the residue field at a scale of §7.3.3 of its Tate–Shafarevich preprint, as cases of
the valuation theory of real closed fields in ValuationsOfOrderedFields; rests on the README's
Summary and OAI26TSF Definitions 5.21, 7.8.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is a closed declaration of openai/math at commit 25d68c0 (files read), unrefereed. Field: mathematics (ordered fields, nonstandard analysis). No cited author matches a contributor of this design.

## Not verifiable

- That HyperfiniteLengthCategories will state the facts of Layer 0 in the sections named: it has a
  filed target and no roadmap text.
- NSA/HMeasure, MeasureOps, RSumMore, IPredTelescope, IPredSum, Step, Extrema, MaxRange, CapMesh,
  Scale, Between, Residue, RTrop and HPerm were checked for their declaration names and, in part, by
  signatures; they were not reread line by line this round (the earlier round read them).
- The library was read as text: its imports and whether it builds were not checked. Nothing was
  elaborated.
- Ownership against open pull requests was checked by object with the search over all open heads
  for four objects, and by reading the two closest open roadmaps; the others were not read in full.

## Source issues

- none

## For the human reviewers

- Ownership: Layer 0 (0.3–0.13) states facts that HyperfiniteLengthCategories, a board target with
  no design, is to own. When that roadmap gets a text, one of the two must cite the other.
- Licence: both sources are machine-written and unrefereed, in openai/math under Apache-2.0 with an
  unfilled copyright placeholder (`sources.toml`); the README quotes neither.
- Arrangement: the sections correspond to groups of the library's files; the filed text prescribes
  the layering and the *Needs:* lines force the order, so no finding was raised.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c84f4ebbe9366c093c5a68c8a33c2c8359f27893", "job": "REV-DESIGN-HyperfiniteLengthCategoriesPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
