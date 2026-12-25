<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45038#issuecomment-8072608989 -->
Review (claude) of 5367a1d

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 sources (the nine manuscript comparisons and five docstrings or headers of the library), longest shared run 7 words (N02); largest share OAI26lib, 13 of 22 locators; contents compared with OAI26lib's file list: the thirteen sections correspond to groups of its files, in the order the *Needs:* lines force (1.1 → 1.2 → 1.4; 2.5 → 2.6 → 2.7; 3.8 → 3.9; 4.10 → 4.11 → 4.12 → 4.13), with 5.14, which needs only 1.1 and 1.2, placed by the roadmap's own choice: independent.

**Research link:** the layers restate, for the universe of the OpenAI Math Release formal library (OpenAI, 2026), the residue field at a scale of §7.3.3 of its Tate–Shafarevich preprint, as cases of the valuation theory of real closed fields in ValuationsOfOrderedFields; rests on the README's Summary and OAI26TSF Definitions 5.21, 7.8.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is a closed declaration of openai/math at commit 25d68c0 (files read), unrefereed. Field: mathematics (ordered fields, nonstandard analysis). No cited author matches a contributor of this design.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Twelve of the thirteen sections need sections of HyperfiniteLengthCategories, which is neither on main, nor in an open pull request, nor in the merge order, nor planned by this design

   An implementer who takes any section from 1.2 on cannot open what its *Needs:* line cites: ℝˢ, std,
   internal types, transfer, idx, horizonN, testable types, plots, legality and countable saturation
   are named only as "HyperfiniteLengthCategories §3–§13", and no text under that name states them.
   The downstream-use check below shows the consequence: in each of the three statements the roadmap
   exists for, the clauses "ℝˢ", "internal", "testable" and "legal" have no provider.

   How I know. The roadmap repository's main has no folder of that name; the list of open roadmap pull
   requests has no entry for it; the merge order has no line for it; on the board it is a filed target
   with no design. The section check on this README reports 73 lines of the one form

       UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartII/README.md:202: HyperfiniteLengthCategories §5: no roadmap has that name
       …
       UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartII/README.md:996: HyperfiniteLengthCategories §8: no roadmap has that name
       sections: 73 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

   at the *Needs:* lines of 1.2, 1.4, 2.5, 2.6, 2.7, 3.8, 3.9, 4.10, 4.11, 4.12, 4.13 and 5.14 (lines
   202–203, 252–253, 319, 391, 449, 529, 580, 678, 749–750, 829, 894, 996), and the dependency check
   does not see the edge at all. The plan records nothing for it: `design/plan.json` has
   `"gaps": []`, and all twelve targets carry prerequisites `roadmap:HyperfiniteLengthCategories §N`
   as if supplied. The filed text does cite Part I throughout, and those citations are rightly carried;
   but a filed citation that the section check refuses is to be recorded as a planned statement, and
   here it is recorded only in the design report, which itself says that the package "must either wait
   for it or move down exactly the Part I facts listed in the README's supplier contract". That
   decision belongs in the design, since the package stage may not re-plan.

   A second, smaller point of the same citation: the README cites Part I "by the numbers §1–§13 under
   which its family cites it" (Conventions, line 59). No heading of any text carries those ids. This
   roadmap's own sections became L.N (the family's §12 is 4.12 here), so Part I's will most likely not
   be `§5` or `§13` either, and the citations would stay unresolved even after Part I exists.

   The smallest change a design can make. Plan what is used: for each of the facts listed under
   "From TauCetiRoadmap.HyperfiniteLengthCategories" (§3(c) horizonCount; §§4–5 internal types and
   transfer; §6; §7; §8; §§9–12; §13), a `gaps` entry in the plan whose supplier is this roadmap, a
   section of its own in this README (for instance a Layer 0, each section saying that it belongs to
   HyperfiniteLengthCategories and at which of the family's numbers), `gap:<slug>` prerequisites on the
   targets that use it, and *Needs:* lines that cite those sections. I checked that this is feasible
   as an interface: each fact the routes use is a statement of the filed text of Part I (board issue 41552,
   its §§3(c), 6(a)–(c), (e), 7(a)–(c), 8(a)–(c), 9(c)–(d), 10(a)–(c),
   11, 12(a), (d), 13(a)–(e)), with the hypotheses this README assumes; for example its §3(c) gives
   horizonCount(n) = ⌈exp(exp((57/100000)·log 2^(2^(n^510000001))))⌉, which is the formula 5.14(c)
   uses with K = 510000000. The alternative, holding this design until Part I's design is accepted and
   then citing its sections by the ids its headings carry, is not a repair this design can make by
   itself; it is listed for the human reviewers below.

2. **F02** (P2) The Check "C_G is a choice" of 2.5 calls 1/g a nonzero tiny element at G, which is false, and the two fields it compares are nested

   A reader who trusts this Check learns a wrong fact about the scale's own value (that 1/g is tiny at
   G), which would make res(1/g) = 0 and contradict 2.6(b), and is given no valid witness that C_G is
   not unique.

   How I know. In the Check of 2.5 (lines 326–330) the fields are std(ℝ)(g) and std(ℝ)(g + 1/g), and
   the argument is that no moderate subfield contains both, "since it would contain the nonzero tiny
   element 1/g". But tiny at G means |x| < g^(−n) for every standard n (1.2(d)), and |1/g| < g^(−1)
   fails. The README says so itself three times: the Check of 1.2 (line 212: "1/g is tiny at ⊥ but
   not at G, since |1/g| < g^(−2) fails"), the Check of 3.8 (line 535: 1/g "is not tiny at G") and the
   Layer 2 Example (line 480: 1/idx is not tiny at of(idx)). Moreover g + 1/g ∈ std(ℝ)(g), so
   std(ℝ)(g + 1/g) ⊆ std(ℝ)(g): the moderate field std(ℝ)(g) contains both, against the sentence "no
   moderate subfield contains both". The conclusion (maximal moderate subfields containing std(ℝ) are
   not unique for G > ⊥) is true; the witness is wrong.

   The smallest change. Replace g + 1/g by g + ε with ε = g^(−idx). Tested on the instance: ε > 0 is
   tiny, since gⁿ < g^idx for every standard n; g + ε is infinite, hence transcendental over std(ℝ),
   and g/2 ≤ g + ε ≤ 2g, so std(ℝ)(g + ε) is moderate by the bound the Check already gives; a subfield
   containing g and g + ε contains ε and 1/ε = g^idx, which is not moderate. So no moderate subfield
   contains both, and the two maximal moderate subfields that 2.5(a) gives above them differ.

**Summary.** The design carries all fourteen filed sections faithfully, its mathematics survived the
adversarial pass almost everywhere, and every citation of ValuationsOfOrderedFields,
RealRootCountingAndIsolation, Mathlib and the two sources resolves. Two findings block: every section
from 1.2 on rests on sections of HyperfiniteLengthCategories, a roadmap that has no text anywhere a
citation can resolve and that the plan does not record as planned (R01), and the Check of 2.5 on the
non-uniqueness of the coefficient field argues from a false statement that the roadmap's own Checks
contradict (R02). There are two small corrections and two format notes, none blocking.

## C01 — The description of NonstandardExtensionsAndTransfer is that of an earlier state of that roadmap

The Summary (line 41: it "states counterparts of Layers 3 and 4 in ultrapowers") and the paragraph
"Compared and not used" of Scope and ownership (lines 1078–1085: "in ultrapowers of a full
structure", "its sums run over internal subsets of one sort of an ultrapower") describe that
roadmap as treating ultrapowers only. At the head of its open pull request it also has §1.14 and
§5.15, "Nonstandard extensions in general", which state §§2.3(b)–(d), 3.5(a)–(e), 3.6(a)–(d) and
5.11(a)–(g) for every elementary extension of a standard universe, and its Downstream consumers say
that the universe of HyperfiniteLengthCategories is such an extension "to which 5.15 applies". The
six ids the README cites (§§2.3(c), 3.4(e), 3.5(d)–(e), 3.6, 5.10(d), 5.11(e)) all exist there and
state what the README says. Would the author say in that paragraph that the general form §5.15
exists, and why it is still compared and not applied (the filed text decides that no section of it
is applied, and the identification of the universe as an extension in that sense is Part I's to
state)? As written, a reader concludes that no general form exists.

## C02 — The Check "Normalisation needs light sets" of 4.12 uses a sum that 4.12(b) does not define

The Check (lines 840–841) forms Σ_s f/res(card s) for s = [horizonN], but 4.12(b) defines Σ_s only
for light s, and the Layer 4 Example (line 917) says that the residue sum over [horizonN] "is not
defined". What the Check establishes is true and is the point: res(card s) = res(H) = 0, so the
quotient is 0 under 1/0 = 0 whatever the numerator, while the uniform residue expectation of the
constant 1 is 1. Say it in that form.

## N01 — Layer 1 leans forward on 5.14

The fourth Check of 1.2 says its two scales are below the horizon "by 5.14(c)", and the first Layer 1
Example uses QS_0, QS_1 and Q_0, Q_1 "of 5.14". 5.14 needs 1.2, so these are forward references used
by a Check and an Example only; the Check says so, the Example could say "(5.14, used here only as an
example)".

## N02 — One comparison sentence shares seven consecutive words with the manuscript

In the Locator paragraph of 3.8 the phrase "pointwise negligible internal errors are uniformly
negligible" is the manuscript's (OAI26TSF line 6512, the paragraph after Definition 7.8). It is a
short statement and no finding; "internal errors that are negligible at each point admit one
negligible bound" would avoid the run.

## Questions for the author

- Once Part I states that its universe is a nonstandard extension in the sense of
  NonstandardExtensionsAndTransfer §1.14(d), do 3.8(b) (near-maxima of internal maps) and the
  internal-integrand laws of 4.10(d) follow from §5.15(a) of that roadmap (its §§3.5(e) and
  3.6(b)–(c))? I could not check it: Part I has no text beyond its filed target, and the internal
  types here (dependent types at every level) are not obviously sorts of a standard universe.
- Will Part I keep the family's numbers §1–§13 as heading ids? If its sections become L.N as here,
  every citation `HyperfiniteLengthCategories §N` of this README needs its layer.

## Adversarial table

Values are mine, computed independently of the design report's table.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention s_g = max(2, \|g\|) | g = 1/2, g = 0 | s = 2 in both; 2 ≼_(1/2) 1 by 2 ≤ 2¹; with \|g\|, 2 ≤ (1/2)ⁿ never | cap needed, as stated | none |
| 1.1(b) sums, ≼ 0 | common bound, a = 1, b = 3, s = 2 | 2 + 8 = 10 ≤ 2⁴ = 16; \|x\| ≤ sⁿ·0 gives x = 0 | hold | none |
| 1.1(b) ≤ₐ product | c = −1, x = 1, y = 2; c = t in ℝ(t), g = 2 | max(−1 + 2, 0) = 1 not ≺ 1; c = t not ≼_2 1 and t·(1/t) = 1 not ≺ 1 | both hypotheses c ≥ 0 and c ≼_g 1 needed | none |
| 1.1 Check in ℝ | x = 0, y = 0; x = 5, y = 0 | 0 ≼ 0 holds (so "all y ≠ 0" is not sharp but true); 5 ≼ 0 fails; 0 ≺ y iff y ≠ 0 | true | none |
| 1.2(a) | H ≥ idx > std 2ⁿ | not H ≼_2 1 | holds given Part I §§6(e), 13(b) | R01 |
| 1.2(b) v | class of 0 = class of 2; r_⊥ = 7 possible | max(2, 7) = 7 ≠ 2 but equivalent; v(⊥) := 2 fixes the value | consistent with library (`Scale.v`: if G = ⊥ then 2) | none |
| 1.2(c) strict order | G < G′ ⇔ ¬(v(G′) ≼_v(G) 1) | = ¬(G′ ≤ G); totality from the chain of convex rings (ValuationsOfOrderedFields §2.1(c)) | linear order | none |
| 1.2(d) tiny | x = 1/g, x = g^(−idx) | \|1/g\| < g^(−1) false; g^(−idx) < g^(−n) all n | 1/g moderate and not tiny; g^(−idx) tiny | R02 |
| 1.2(f) | K = ℝ(t), H′ = t² | t² ≼_t 1, so t not below H′; only [2] below | degenerate, true | none |
| 1.4(a), (c) | ⊥ < of(idx), t = 2^⌊√log₂ idx⌋; ℝ(t) | tⁿ ≤ 2^(n√log₂ idx) < idx; ℝ(t): [2] < [t], nothing between | density holds in ℝˢ, fails without (S) | none |
| 1.4(c) route | p_n = X − n | each "p_n(x) > 0" one internal predicate; Part I §13(e) takes a sequence of them | (S) follows | R01 for the citation |
| 2.5(c)→(d)→(b) | order of use | (c) by transfer; (d) from (c) and RealRootCountingAndIsolation §1.1 (form f(a)f(b) < 0, a < b, root in (a, b)); (b) from ValuationsOfOrderedFields §3.3(b), which assumes K real closed | no circularity | none |
| 2.5 Check, non-uniqueness | std(ℝ)(g) vs std(ℝ)(g + 1/g); vs std(ℝ)(g + g^(−idx)) | g + 1/g ∈ std(ℝ)(g), 1/g not tiny; g^(−idx) tiny, 1/ε = g^idx not moderate | Check false as written, true with ε | R02 |
| 2.6(a) | x ≠ y in C_G | (x − y)⁻¹ ∈ C_G moderate, so x − y not tiny | order and equality read on values | none |
| 2.6(b) laws | x = idx at ⊥; x tiny ≠ 0; x = 0 | res(idx) = 0 < res(1) = 1 (no monotonicity off moderate); res(x/x) = 1 ≠ 0/0 = 0; res(1/x) = 0 = 1/res x in all three cases | hypotheses as stated suffice; quotient law needs them | none |
| 2.6(c) √ | x = −1; x = 4 | res(√(−1)) = res 0 = 0, 0² = max(−1, 0); √4 = 2 ≥ 0 | holds | none |
| 2.6(d) | K = ℝ, A = ℝ, C = ℝ, m = 0 | res = id; all clauses trivial and true | holds in the degenerate case | none |
| 2.7 Check, equality not legal | u_i = 2^(i − m), m = horizonN | u_0 = 2^(−m) < g^(−n); least i₀ outside Z has u_(i₀) = 2u_(i₀−1) tiny | Z not internal; matches OAI26TSF Example 7.9 | none |
| 2.7(d) | [std 5], [idx], [horizonN] | 5 ≤ 2³; idx ≤ idx¹ at of(idx), not ≤ 2ⁿ; H > gⁿ at every G | small ⇒ testable, not conversely | none |
| 3.8(a) | ε_G at ⊥ | 2^(−(idx+1)) < 2^(−n) | positive and tiny | none |
| 3.8(e) | I empty; f = res(i/H) on [horizonN] | no maximiser on ∅; max res((H − 1)/H) = 1 at i = horizonN − 1 | nonempty needed; value 1 | none |
| 3.9(b) | x = 1, x = 1/3 | i = horizonN − 1, \|w − 1\| = 1/H; i = ⌊H/3⌋, error < 1/H | onto after res | none |
| 3.9(d) cut lemma | route; δ = 1/res g, f = max(0, δ − δ²x), r = δ/2 | φ(x* + 1) − φ(x*) ≥ d > 0 contradiction; f(x) > δ/2 iff δx < 1/2, true for finite x | lemma holds; fails without 1 ≼ r | none |
| 4.10(a), (e) | E = 2δ_a + 3δ_b; E = δ_a − δ_b | weights (2, 3), mass 5, w = 2·single a 1 + 3·single b 1; weight −1 excluded by monotonicity | matches `Finsupp.linearCombination` ℝ f w = Σ w(i) f(i) | none |
| 4.11(b) | count([horizonN]), f = 1/H, g = 0 | ∫f = 1, ∫g = 0, mass H not ≼_g 1 | mass condition needed | none |
| 4.11 expectation | uniform on [horizonN], i ↦ res(i/H) | Σ i/H² = (H − 1)/(2H); res = 1/2 | holds | none |
| 4.12(d) | μ = ε_G·δ_i; [horizonN] with spike | res(mass) = 0 and ∫ᴿf dμ = res(ε_G f(i)) = 0: first identity 0 = 0; avg spike = res(1/H) = 0 | identity holds with tiny mass; strictness needs small I | C02 for the neighbouring Check |
| 4.13(a) | I = [2], p(0) = ∅, p(1) = {0} | [f({0}) − f(∅)] + [f({0,1}) − f({0})] | telescopes | none |
| 4.13(b) | F = ⊥ < G, constant δ = 1/res g on [std 5] | val Σ = 5 val δ infinitesimal, Σ δ > 0 | ≤ₐ_h only | none |
| 4.13(e), Layer 4 Example | n = 0; n = idx at of(idx) | 0 = f(0) − f(0); res(idx)·res(1/idx) = 1 = f(idx) − f(0) | holds | none |
| 5.14(a) | x with 2 ≤ exp x | x ≥ log 2 > 0, so y > nx gives exp y > (exp x)ⁿ | sign of x settled by the hypothesis | none |
| 5.14(c) | i = K; i ≥ K | L = Q_K^c ≤ Q_K, so 1 ≺_(Q_K) L fails; log₂(n·Qbits_i) = idx^(i+1) + log₂ n < c·2^(idx^(K+1)) = log₂ L | i < K needed for L; every Q_i below H | none |
| 5.14(c) formula | Part I filed §3(c) at n = idx | d = 2^(2^(idx^510000001)) = 2^(Qbits_K) = Q_K, exponent 57/100000 = c | agrees | none |
| 5.14(d) | i = 0, i = 1 | Cloud_0 = exp(Q_K) > exp(Q_K^c) + 1 ≥ H; n·Qbits_K/idx < c·Qbits_K | i > 0 needed | none |
| 5.14(e) | j, n standard | n·2^((j+1)·idx^(K+1)) < 2^(idx^(K+2)) | 1 ≺_(Ej_j) Q_(K+1) | none |
| Headlines (Summary) | each against its section | density = 1.4(a), (c); residue field = 2.5(b), (d), 2.6(a)–(b); extrema = 3.8(e), 3.9(c); integrals = 4.10(d), 4.11(e), 4.13(a) | same hypotheses | none |

## Duplication and overlap

By object, at the pins: Mathlib has `Hyperreal`, `ArchimedeanClass.stdPart`
(Mathlib/Algebra/Order/Ring/StandardPart.lean) and `ArchimedeanClass.FiniteResidueField`, which are
the case G = ⊥ of 2.6 (its Check says so); nothing in Mathlib or the pinned Tau Ceti states scales
below a horizon, a field of representatives at a scale, legal families, or residue integrals. The
relations, P_g, fields of representatives, growth classes and (S) are cited from
ValuationsOfOrderedFields and not restated; real closedness from the intermediate value property
is cited from RealRootCountingAndIsolation §1.1; 4.10(e) ties the finite-support measures to
`Finsupp`. No open pull request changes this roadmap, drops an id it cites, or defines an id it
cites by a revision; ValuationsOfOrderedFields is a new roadmap in an open pull request and is in
the merge order before this roadmap's place.

Overlap check: read NonstandardExtensionsAndTransfer, ValuationsOfOrderedFields,
ActivationOfProjectedProducts, PressureLawsAndTaggedPacketsPartIII and
PressureLawsAndTaggedPacketsPartIV (no roadmap on main is close); the ring at a scale, the
comparison relations, fields of representatives, growth classes and property (S): owner
ValuationsOfOrderedFields, cited here; hyperfinite sums, near-maxima and residues at a convex
subring of an ultrapower or of a nonstandard extension: owner NonstandardExtensionsAndTransfer,
compared here (C01); the last three share only the words "horizon" and "legal" with other meanings.

Dependency check output:

    candidate: HyperfiniteLengthCategoriesPartII is not in the merge order yet; checked as if placed after ValuationsOfOrderedFields (the intake inserts it when its design is accepted)
    depcheck: 135 roadmaps, 646 edges, 0 problem(s)

No UPWARD or CYCLE line. Section check output: the 73 UNRESOLVED lines of R01 and no other line
(no CYCLE, HELD, NO-NEEDS or UNSECTIONED; the citations of ValuationsOfOrderedFields were read at
the head of its open pull request and all resolve).

## Verified sound

- Supplier sections opened and read at their current state, each stating what is used: 
  ValuationsOfOrderedFields §2.1(b) (m convex), §2.3(a) (P_g smallest convex ring, P_g ⊆ P_h iff
  g ∈ P_h, then m_h ⊆ m_g), §2.3(d) (the four relations as divisibility and membership), §3.3(a)–(c)
  (maximal subfields, A = C ⊕ m, ρ monotone with kernel m, c ≠ c′ gives c − c′ ∉ m, f(ℝ) unique at
  O_fin), §4.1(a), (c) (growth classes; the library's scales are the classes below the horizon),
  §4.2 and §4.2(c) (property (S); density): 5 sections, 9 clauses.
  RealRootCountingAndIsolation §1.1 on main, with its declaration
  `isRealClosed_iff_forall_exists_isRoot_Ioo`. NonstandardExtensionsAndTransfer §§2.3(c), 3.4(e),
  3.5(d)–(e), 3.6, 5.10(d), 5.11(e) (comparisons only): 6 ids, all present.
- Mathlib declarations opened at the pin (9a422c5), all present under the files the README names:
  `IsRealClosed`, `intermediate_value_uIcc`, `zorn_le_nonempty₀`, `Subfield.mem_iSup_of_directed`,
  `exists_lt_of_lt_csSup`, `Finsupp.linearCombination`, `Finsupp.single`, `Finsupp.mapDomain`,
  `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul`, the multiplicative originals of `Finset.sum_insert`,
  `sum_bij`, `sum_union`, `sum_sdiff`, `sum_product`, `sum_sigma'`, `sum_comm`, `sum_range_sub`,
  `WellOrderingRel`, `Real.pow_div_factorial_le_exp`, `Real.exp_log`,
  `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `Equiv`, `Equiv.Perm`,
  `Equiv.finite_left` (Mathlib/Basic/Finite/Prod.lean exists at the pin), `ArchimedeanClass.stdPart`:
  26 names.
- Sources, all thirteen sampled targets. OAI26TSF: Definitions 5.21 and 5.22 on printed p. 80
  (OAI26TSF lines 3950–3969, running head line 3946); §7.3.3 on p. 131 with the square-root sentence
  (lines 6498–6504); Definition 7.8 and the two paragraphs after it, Example 7.9 and Definition 7.10
  on p. 132 (lines 6507–6534). Each of the nine comparison sentences of the README says what the
  manuscript says there. OAI26lib: all 26 files of the Locator lines found at commit 25d68c0; every
  declaration name of every Locator line is present in the file it is attributed to (about 450
  names and instance descriptions, the names checked mechanically, none missing); none of the 26 files contains `sorry`, an `axiom`
  command or `native_decide`. Read in full against the README: the four relations and s_g
  (Trop/Defs.lean, Trop/Basic.lean, with `mono_scale`), `scaleSetoid`, `BelowHorizon`, `Scale`,
  `Scale.v`, the order (NSA/Scale.lean), `dense_aux` and `mid` (NSA/Between.lean), `IsModField`,
  `coefficientChoice`, `iv`, `coefficient_surj` (NSA/Coefficient.lean; `iv` is over polynomials on
  C_G, as the README says), `res_neg`, `res_inv`, `res_div` (NSA/Residue.lean, hypotheses as in
  2.6(b)), `Scale.exists_tiny` (ε = (v^(idx+1))⁻¹), `Legal.exists_mod_bound`,
  `Legal.exists_tiny_bound` (testable), `Legal.exists_max` (testable, nonempty), `Legal.max_interval`,
  `Legal.cut` (hypotheses exactly those of 3.9(d)), `heval_bounds`, `heval_aeq`, `reval` (junk
  value 0), `ravg_lt` (small I).
- Completeness: every section has its hypotheses, a locator and a *Needs:* line; every layer its
  Dependencies; 42 Checks evaluated, 41 true and testing something, 1 false (R02). No LaTeX
  delimiters, no machine path, no pull-request number, no `set_option`, no algorithm, no copied
  passage in the README. The organisation is the roadmap's own: layers named by their mathematics.
  This lane does not elaborate, and a design has no `Suggested.lean`; nothing was elaborated.
- Downstream use: the residue map (2.6(b): for a scale G, res on the moderate elements is a monotone
  ring homomorphism onto R_G with kernel the tiny elements), 7 clauses: ℝˢ → no resolvable provider
  (R01); scale → 1.2(b); moderate, tiny → 1.2(d); R_G → 2.5(a), 2.6(a); existence of the residue →
  2.5(b) with 2.5(d) and ValuationsOfOrderedFields §3.3(b); uniqueness → 2.6(a); homomorphism,
  monotone, kernel → ValuationsOfOrderedFields §3.3(b).
- Downstream use: telescoping of residue sums (4.13(a), which HyperfiniteLengthCategoriesPartIII is
  said to use), 6 clauses: small I → 2.7(d); internal predicates on I → no resolvable provider
  (R01); legal p and f → no resolvable provider (R01) with 2.7(a) for the law of R_G; Σ → 4.12(b);
  the order conditions on p → stated in 4.13(a); the identity → 4.11(d), 4.12(a)–(b).
- Downstream use: exact extrema (3.8(e)), 4 clauses: testable nonempty I → no resolvable provider
  (R01); legal f : I → R_G → 2.7(a); lift → 2.7(b); maximum → 3.8(a)–(b), 2.6(b).
- Filed text: 14 sections compared (with the four opening paragraphs of the statement, the end
  goal and the sources); departures: none. §1(a) is carried as a citation of
  ValuationsOfOrderedFields §2.3 (stated there for ordered fields, where the filed text allows a
  field with a linear order for the definitions); §3 as a citation of Part I §13; the filed ids of
  the general roadmaps follow those texts to the ids they have now; every status is T1 as filed; the
  filed route of §5(b) is named as the library's and the route through ValuationsOfOrderedFields
  §3.3(b) is the one planned, which changes no statement. Beyond the filed text: 1.2(f), 1.4(c),
  2.5(d), 2.6(d), 4.10(e), 39 Checks and the layer Examples; all true except the Check of R02.

Source independence: 14 passages compared with 2 sources (the nine manuscript comparisons and five
docstrings or headers of the library), longest shared run 7 words (N02); largest share OAI26lib, 13
of 22 locators; contents compared with OAI26lib's file list: the thirteen sections correspond to
groups of its files, in the order the *Needs:* lines force (1.1 → 1.2 → 1.4; 2.5 → 2.6 → 2.7;
3.8 → 3.9; 4.10 → 4.11 → 4.12 → 4.13), with 5.14, which needs only 1.1 and 1.2, placed by the
roadmap's own choice: independent.

Research link: the layers restate, for the universe of the OpenAI Math Release formal library
(OpenAI, 2026), the residue field at a scale of §7.3.3 of its Tate–Shafarevich preprint, as cases of
the valuation theory of real closed fields in ValuationsOfOrderedFields; rests on the README's
Summary and OAI26TSF Definitions 5.21, 7.8.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is a closed declaration of openai/math at commit 25d68c0 (files read), unrefereed. Field: mathematics (ordered fields, nonstandard analysis). No cited author matches a contributor of this design.

## Not verifiable

- That the cited sections of HyperfiniteLengthCategories state what is used could be checked only
  against the filed target of that roadmap, not against a roadmap text: none exists (R01).
- The imports of the 26 library files, and whether the library builds, were not checked: the
  library was read as text.
- Nothing was elaborated: this lane does not elaborate, and a design has no Lean file.
- Ownership against open pull requests was checked by object for the two closest open roadmaps and
  by vocabulary for three more; the remaining open pull requests were not read in full.

## Source issues

- none

## For the human reviewers

- Scheduling: this design cannot resolve its citations of HyperfiniteLengthCategories until that
  roadmap has a design; R01 asks to plan the used facts here. Holding this design until Part I is
  accepted is the alternative, and is yours to choose.
- Licence: both sources are machine-written and unrefereed, in openai/math under Apache-2.0 with an
  unfilled copyright placeholder (recorded in `sources.toml`); the README quotes neither.
- Arrangement: the thirteen sections correspond to groups of the library's files; the filed text
  prescribes this layering and the *Needs:* lines force the order, so no finding was raised.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5367a1d71bbf37ce8945a8a9256c8c642fde24da", "job": "REV-DESIGN-HyperfiniteLengthCategoriesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
