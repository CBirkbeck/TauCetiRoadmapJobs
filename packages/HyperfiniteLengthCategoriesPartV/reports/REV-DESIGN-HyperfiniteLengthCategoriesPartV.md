<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45047#issuecomment-8072690690 -->
Review (claude) of f58a3da

Verdict: needs_changes

**Source independence:** 22 passages compared with 2 sources (17 statements with the Lean files, 5 comparisons with the manuscript), none shared; largest share OAI26lib, all 17 sections; contents compared with its file list: independent (17 sections against 46 files, no one-to-one run).

**Research link:** the sections are the selection and optimisation device of the formal proofs accompanying OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups; Part VI's arena of views takes 4.17 as an axiom. Rests on the README's Summary and on OAI26TSF §7.3.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance, every headline and notion being carried by the collection's Lean files and its unrefereed preprint, read in the sources cache. Field: mathematics (nonstandard analysis). The cited authors and the pull request's author do not match.

1. **F01** (P2) The Check "A rack, and when it is a mint" of 3.13 is false when the internal type A is empty

   A reader who takes the Check as a test of the definition gets a rack that the definition forbids, and the two Checks of 3.13 then contradict each other on one instance.

   The Check (line 408) says: for one internal type A of the probes' level, T = A with get(i) the identity is a token rack. Take A empty (the internal subtype of a predicate that holds nowhere). Then T = A is empty, while §3.13(a) (line 388) asks a token rack to be a *nonempty* internal type T; in the collection's file `RankCircuits/Rich/Tokens.lean` the structure TokenRack has the field `ne : Nonempty T`. The Check directly above (line 407) says that a family with an empty α(i) is not stocked, and here α(i) = A = ∅ for every i. So on A = ∅ the sentence is false, and the second half ("the rack is a mint exactly when …") speaks of a rack that does not exist.

   Smallest change: "For one nonempty internal type A of the probes' level, …". With A nonempty the Check holds as written: get is surjective, j ↦ t(j) is internal for internal t, hence legal, hence rich in the trivial rich space; and the lifting clause of a mint reads "every legal family J → A, J internal of the probes' level, is internal". On A = ∅ the repaired sentence says nothing, as it should.

**Summary.** The design carries all seventeen filed sections, and every statement I compared with the collection's Lean files agrees with them, including the two generalisations (any observer satisfying the specification, any parameter triple). One finding blocks: a Check of 3.13 asserts a token rack on an internal type that may be empty, which the definition of 3.13(a) and the Check just before it exclude. There are five small corrections and no format note; none of them blocks.

## C01 — The needs lines cite Parts I–IV without the section sign, so the section check reads none of the 82 supplier citations

On every `*Needs:*` line and in the four Dependencies paragraphs a section of another part is written "HyperfiniteLengthCategoriesPartII 6", name and bare number. I ran the section check on the README as it stands (0 lines) and on a copy in which only those 21 lines carry `§` before each such number: 82 lines, each "no roadmap has that name". So in the present form the tools see no edge from this roadmap to Parts I–IV at section level, and a schedule built from these lines would start Layer 1 before the universe exists. While the four parts are board texts that no tool can read by name, this cannot be repaired to a passing form, and I leave it as a small correction, as the family's earlier rounds did. It becomes a finding the day the parts can be read by name: restore the signs then (`HyperfiniteLengthCategories §§1.1, 2.4, 2.5, 3.6–3.8`; `HyperfiniteLengthCategoriesPartII §§1 and 2`), and re-map the citations of Parts II–IV, which are by the filed numbers §n(x), to the ids their designs give. Note that this roadmap has sections 1.1, 2.5–2.8, 3.11, 3.12 and 4.15 of its own, the same numbers as cited sections of Part I, so the bare form is exactly the one the tools can misread later.

## C02 — Two passages of Layer 1 use "the fallback of §1.3(c)" as if it always existed; it is an observer only when ready fails

The Check "The full clause is needed in (d)" of 1.4 (line 153) and the first Example of Layer 1 (line 157) speak of the fallback as an observer of fullness "ready" whose fullness fails. §1.3(c) gives that only under "ready fails", and at the collection's triple ready is proved (the README says so in 1.3), so there the witness of the Check does not exist. The Check's point survives unconditionally with the observer the Check of 1.2 already has: evaluation at blank, taken with fullness False, is an observer for every parameter triple, f = −1 at blank and 0 elsewhere is bounded and nonnegative on every world containing a nonempty t, and its value is −1. Replace "the fallback of §1.3(c), whose fullness fails" by "evaluation at blank as an observer with fullness False (Check of 1.2)", and open the Example with "If ready fails, …".

## C03 — The route of 4.16(c) integrates "against the mesh measure on (−b, b]"; the object is Part IV's line(−b, b)

The filed route says "the line measure", and the design's report records that as a slip corrected to "mesh measure". It is not a slip: the filed text of HyperfiniteLengthCategoriesPartIV §5(b) defines line(a, b) as the transfer of the mesh measure with step 1/H, with support in (a, b] and mass =ₐ max(b − a, 0), and the collection's `RankCircuits/Rich/Lift.lean` integrates against `G.line (-b) b`. "The mesh measure on (−b, b]" does not say which step is meant. Write "against line(−b, b) (HyperfiniteLengthCategoriesPartIV §5(b)), the mesh measure of step 1/H", and adjust the sentence of the Conventions on homonyms (line 26) the same way.

## C04 — The first Example of Layer 4 names "the dimension" of a family of flags and does not say why read applies

Line 520 says that the dimension, trace and d₁ of a rich family of flags fitting g, read on petit charts, are two-way by 4.16(d) and 4.17(c). §4.16(d) lists trace, over, d₁, the leak, the moment and the pairing; no dimension of a flag is defined here or in the filed text of Part IV. And §4.17(c) applies read only to chart-small values, which the Example does not mention; for flags on the carrier fitting g the smallness of tr, over, d₁ and pair is HyperfiniteLengthCategoriesPartIV §12(c). Write "the trace, over, d₁ and pairing … are chart-small (HyperfiniteLengthCategoriesPartIV §12(c)), and their readings are two-way families in R_g, by 4.16(d) and 4.17(c)".

## C05 — The fourth headline of the Summary drops the hypothesis that the objects form a petit family

The Summary (line 10) says that in a length category with wealth the dimensions and leakages of rich families of subobjects are two-way. §4.15(b) proves this "for petit X", and the collection's `twoway_dim` and `twoway_leak` for subobjects (`RankCircuits/Rich/Zone.lean`) take `Petit X` as a hypothesis beside the richness of U; a rich family of subobjects has petit wires, which is less than a petit family of objects. For zones and flags the Summary is exact (rich flags carry petit objects by definition). Add "of a petit family of objects" after "subobjects".

## Questions for the author

- The Check of 3.11 cites "HyperfiniteLengthCategories §3.8, Check" for the naturals below H^H not being testable, and the Check of 2.8 cites Checks of HyperfiniteLengthCategoriesPartII §§2 and 6. The filed text of Part II has the Check at §6 (R_⊥ = std(ℝ)); I found none at its §2 and none at Part I's §8, and I could not open Part I's design. Do those Checks exist there? The facts themselves are right (|I|ₕ = H^H exceeds every H^n; at ⊥, moderate is ≼ 1 by Part II §§1(a) and 2(b), (d)).

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) support | evaluation at w₀ with P(w₀) false; σ = 2f(w₀) − f(w₁) | f = −1 at w₀: value −1 < 0; indicator of w₁: 2·0 − 1 = −1 | both Checks true | none |
| 1.1(c) window, Wins | ρ = 10, γ = 100 | window (−90, 9); Wins(9, 5): 1 ≤ 5.05; Wins(5, 9): 5 ≤ 1.01 false | as stated | none |
| 1.1(d) triple | precision = 2 | e² ≈ 7.389 ≥ 4; min of exp x − 2x at log 2 is 2 − 1.386 = 0.614 | as stated; matches `precision_ge`, `ceiling_ge` | none |
| 1.2(a) observers | evaluation at w₀, fullness True, t = {a}, a ∉ w₀ | σ(f) = −1 against support ≥ 0, for every ν | never full | none |
| 1.2(d) ready | triple (1, 2, 4), t of two tickets | no world has card ≤ 1 and contains t, so support forces σ(−1) ≥ 0 against σ(−1) = −1 | no observer of fullness True: ready fails, the fallback is a real instance | none |
| 1.3(c) fallback | ρ = 10, ε = 0.01, blank values 0 and 5 | Wins(5, 0): 5 ≤ 10.1; Wins(0, 5): 10 ≤ 5.05 false; route: ρ − p ≤ ρ − f + ε ≤ (1 + ε)(ρ − f) since ρ − f > 1 | holds for every ρ > 0 | none |
| 1.4(d) Check | fallback when ready holds | not an observer of fullness "ready" (1.2 Check) | witness exists only if ready fails | C02 |
| 2.6(a) general triple | s = max(2, max(x, 0)), s′ = max(2, |x|) | ρ > s² ≥ s + 2 > x + 1; γ > s′² ≥ 2|x| gives ρ − x < ρ + γ/2 ≤ γ | only ρ ≥ 2, γ ≥ 2ρ used | none |
| 2.6(a) Wins Check | y = −ρ⁴, x = y − ρ² | ρ + ρ⁴ + ρ² ≤ ρ + ρ⁴ + ρ⁻¹ + ρ²; y − x = ρ² not tiny | y moderate is needed | none |
| 2.7 Check, no low scale | (1, 2, 4), v(G) ≥ 2 | low needs 2 > max(2, v)¹, false | no scale is low | none |
| 2.5 Check, no reward | 1 on standard i < idx, 0 elsewhere | [idx] testable (idx ≤ horizonN); r > 1/2 internal, true at every std n, so at some k above all of them | contradiction: not global, not a reward | none |
| 2.9 Checks | δ_a; zero measure | mix(δ_a, m) = m(a); mix(0, m) = {0}, offers 0 | true | none |
| 2.10(f) | `pow_add_mul_le_add_pow` at a = x, b = y − x, exponent n + 1 | hypothesis 2a + b = x + y ≥ 0; conclusion x^(n+1) + (n+1)xⁿ(y − x) ≤ y^(n+1) | matches the pinned statement | none |
| 2.10(g) Check | x = −4, y = −1 | −2 + ¼·3 = −1.25 ≤ −1 | true | none |
| 3.11(a) Check | identity on naturals below H^H | kernel gives H^H ≤ H^n | not knotted | none |
| 3.13 Checks | α(i) = ∅; A = ∅ in the rack Check | no surjection from nonempty T; T = A = ∅ is no rack | second Check false on A = ∅ | R01 |
| 3.14(a) | default predicate (true of all) | (probe) then asks every zone family over a probe to be legal | a real hypothesis | none |
| 4.15 Checks | zero arrows; V = U | image ⊥, kernel U by (Z) and (E); leakage dim U − dim U = 0 | true | none |
| 4.16(c) | hypotheses against `reward_cross`, `twoway_cross`, `reward_lift` | two-way f(⊤,⊤), f(⊥,⊥) required for reward and penalty, derived for two-way | as stated | C03 (wording of the route) |
| 4.17(b) | wealth and no wealth | `twoway_pairing`, `rich_add`, `rich_smul` split on wealth; hold in both cases | as stated | none |
| Summary, headline 4 | subobjects | `twoway_dim` needs Petit X | hypothesis missing in Summary | C05 |

## Duplication and ownership

No object of this roadmap is in the pinned libraries or in another roadmap: the oracle, observers, rewards, petit and rich families, token racks, wealth. The classical inputs are cited, each opened at the pin: `exists_lt_of_lt_csSup`, `le_csSup` (Mathlib/Order/ConditionallyCompleteLattice/Basic.lean), `Real.add_one_le_exp`, `Real.exp` (Mathlib/Analysis/Complex/Exponential.lean), `Real.log` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), `pow_add_mul_le_add_pow` (Mathlib/Algebra/Order/Ring/Pow.lean), `Finset.card_union_le`, `Finset.card_image_le` (Mathlib/Data/Finset/Card.lean), `LinearMap.proj` (Mathlib/Algebra/Module/Pi.lean), `Filter`, `Filter.NeBot` (Mathlib/Order/Filter/Defs.lean), and `PositiveLinearMap.abs_apply_le_mul_norm` (TauCeti/Analysis/Normed/Order/PositiveLinearMap.lean). The two comparisons resolve: AmenableGroups §1.3 on main names that declaration; NonstandardExtensionsAndTransfer §3.5(e), an open roadmap, states near-maxima of one internal map. Neither is used in a route. No open pull request changes this roadmap, drops an id it cites, or defines one it cites.

Overlap check: read SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, NonstandardExtensionsAndTransfer, PressureLawsAndTaggedPacketsPartII (the closest open roadmaps by vocabulary; none on main, none by results); nothing shared. Near-maxima of one internal map are owned by NonstandardExtensionsAndTransfer §3.5(e) and by HyperfiniteLengthCategoriesPartII §8(b); §1.3(b) here is the form for all menus at once and says so.

## Supplier order

Dependency check:

```
candidate: HyperfiniteLengthCategoriesPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 135 roadmaps, 645 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against 282c24a3e86a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The zero of the section check is the effect described in C01. The four suppliers, HyperfiniteLengthCategories and its Parts II–IV, are texts on the board, not on main, not open pull requests and not in the merge order; the intake has to place them before this roadmap. I checked the cited sections against their filed texts: Part I §§1(a), 4(c), 6(a), (b), (d), (e), 7(c), 8(b)–(d), 9(a), (d), 13(c) (cited here as 1.1, 2.4, 3.6, 3.7, 3.8, 4.9, 4.13, the layer numbers agreeing with Part I's four filed layers); Part II §§1(a)–(b), 2(a)–(e), 4, 6(a)–(c), 7(a)–(d), 8(b)–(c), 9(b); Part III §4 with (Z), (E) and the predicate (O) true by default; Part IV §§2(a)–(b), 5(b), 6(a), 7(a), 12(a)–(c), 13(a)–(b). Each states what is used. The plan declares no supplier addition, and none is needed.

## Verified sound

- Sources: all 17 sampled sections compared with the collection's files in the sources cache, 37 files read at the declarations named (Spec, Defs, Select, Fallback, Realize, Eval, Blend, Base, Global, Ops, Sum, Maximize, Context, Tokens, Optimization, Petit, Space, Supply, Tuple, Glue, Mask, Wealth, Zone, Image, Meet, Join, Flag, Lift, Pair, Chart and the tactic files Refine, Convex, Sqrt, Sums, Knotted, Small, Split). Hypotheses agree clause by clause; in particular the wealth axioms, the level of the index types, and which clauses of 4.15(b) hold without wealth.
- The two generalisations. After Eval.lean no cited file uses the full clause or width (width occurs in Spec, Realize and Eval only), and the only facts on precision and ceiling registered for the collection's automation are `precision_ge` and `ceiling_ge`, that is ρ ≥ 2 and γ ≥ 2ρ. Every use of the master oracle in Select, Blend, Base, Ops, Maximize and Refine is through its specification and the evaluation calculus.
- Manuscript locators: §7.3.2, Definition 7.5 and Theorem 7.6 on printed p. 130 (OAI26TSF lines 6433, 6434, 6446; running head at line 6412), Definition 7.8, the second paragraph after it and Definition 7.10 on p. 132 (lines 6507, 6515–6518, 6527; running head at line 6506). The five comparisons agree with the text.
- No `sorry`, `axiom` or `native_decide` in the 53 cached files of the collection's folders cited here.
- Downstream use: the axiom (R) of HyperfiniteLengthCategoriesPartVI (from the consumers list), 9 clauses: length category at G → Part III §4; scale g ≤ G and charts → Part IV §12(b); points and shown flags → Part IV §13; index types of the probes' level → Part I 3.8; petit → 3.11(a); wealth → 3.14(a); rich flags fitting g → 4.16(a), Part IV §12(a); liveliness with pullback and splitting → 4.17(a), 3.12(a); closure under +, ⊔, ⊓, scalars and the two-way pairing → 4.17(b)–(c).
- Downstream use: ready, which SimultaneousNearMinimizers proves (from the consumers list), 6 clauses: supported forms → 1.1(a); fitting sets → 1.1(b), (d); ν, window, Wins → 1.1(c); observer of fullness True → 1.2(a); nearness → 1.2(b); specification → 1.2(c).
- Downstream use: a legal maximiser of a reward-like payoff on subobjects (the filed "Why it matters"), 6 clauses: testable I → Part I 3.8; legal X → Part I 4.9; subobjects → Part III §9; full stock → 3.14(c); reward-like → 3.13(b), 2.5(c), 3.12(a); maximiser → 3.13(c) through 2.10(e).
- The organisation is the roadmap's own: four layers whose order the needs force (2.5 needs 1.1–1.3; 3.11 needs 2.5, 2.7–2.9; 4.15 needs 3.11–3.14), and sections that each draw on several files (Defs.lean feeds 1.1, 1.3 and 2.5).
- Filed text: 17 sections and the 5 preamble paragraphs compared; departures: none. Every filed statement is the stated instance (master oracle, the collection's triple) of the design's statement, and the Conventions say so; statuses (T1, T2 outlines, definitions) and the citations of Parts I–IV, AmenableGroups and NonstandardExtensionsAndTransfer are carried, the last under its present id §3.5(e).

## Not verifiable

- The design of HyperfiniteLengthCategories (Part I): not in the checkout I have, so the ids 1.1–4.13 were checked against its filed sections and layers only, and its Checks not at all.
- Parts II–IV have no design; their sections were read in their filed texts.
- What the listed consumers cite from this roadmap: their texts were not compared.
- Elaboration: not available in this lane, and a design has no Lean file.

Automatic checks set aside as false positives: the four citations reported as found nowhere (HyperfiniteLengthCategories and Parts II–IV) are board texts, read there.

Source independence: 22 passages compared with 2 sources (17 statements with the Lean files, 5 comparisons with the manuscript), none shared; largest share OAI26lib, all 17 sections; contents compared with its file list: independent (17 sections against 46 files, no one-to-one run).

Research link: the sections are the selection and optimisation device of the formal proofs accompanying OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups; Part VI's arena of views takes 4.17 as an axiom. Rests on the README's Summary and on OAI26TSF §7.3.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance, every headline and notion being carried by the collection's Lean files and its unrefereed preprint, read in the sources cache. Field: mathematics (nonstandard analysis). The cited authors and the pull request's author do not match.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f58a3da98e3e65300cbe1b2c739ce4edc37bdcf3", "job": "REV-DESIGN-HyperfiniteLengthCategoriesPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
