<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47465#issuecomment-8113825793 -->
Red team round 2 pass a (claude) of c62f904

Verdict: accepted

**Source independence:** 9 passages compared with 4 sources (OAI26TSF lines 17673–17677, 18321–18324, 18490–18493, 18910–18913; OAI26BSD lines 8563–8571; Cha06 lines 56–67; the docstrings of small_menu, taylor and heat in OAI26lib), none shared beyond formulas and one list of hypotheses of six words (OAI26TSF line 18321); largest share OAI26lib, 24 of 32 locators; contents compared with OAI26lib (a Lean library: folders and files, no table of contents and no order among its folders; the sections merge its files and are ordered by the lines of needs) and with OAI26TSF §13.2 (its §§13.2.2, 13.2.6, 13.2.7, 13.2.9 meet Layers 1, 3, 2, 4, out of order): independent.

**Research link:** the layers are the tools of the proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), which the README's Summary names as an input of the three arithmetic results of OAI26TSF and OAI26BSD (OpenAI 2026); 4.24 is one step of a Lindeberg replacement in the sense of Chatterjee 2006, Theorem 1.1. Rests on the README Summary and the texts read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection, whose files Lookup/Local, Dither/Rank, Lab/Wall and Taylor (read) carry 1.3, 2.7(b), 3.12 and 4.24. Field: combinatorics, lattice theory, probability. No cited author matches the pull request's author. Fit: serves ExtractionOfGaussianFlagsPartVI; 1.3, 2.7(d), 4.24 stated on Mathlib carriers.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. Round 1 raised no finding; its four small corrections and six format notes are repaired at this head (nine applied, one disputed with a reason that I tested and that holds). The repair introduced no error: the generalised unit for RandomMatrices was rederived line by line, and the sentences added to the routes of 1.1, 1.3 and 3.12 were checked against the sections they cite. The full pass was then run again: every line of `packages/ExtractionOfGaussianFlagsPartV/README.md` (703 lines), of `Suggested.lean` (14 declarations) and of `additions/martingale-difference-replacement.md` was read, the routes of the statements this roadmap writes itself (2.5, 2.6, 2.7, 2.8, 2.9, 3.12(c), 3.20(c), 4.24, the unit) were recomputed, and the filed text was compared section by section.

Source independence: 9 passages compared with 4 sources (OAI26TSF lines 17673–17677, 18321–18324, 18490–18493, 18910–18913; OAI26BSD lines 8563–8571; Cha06 lines 56–67; the docstrings of small_menu, taylor and heat in OAI26lib), none shared beyond formulas and one list of hypotheses of six words (OAI26TSF line 18321); largest share OAI26lib, 24 of 32 locators; contents compared with OAI26lib (a Lean library: folders and files, no table of contents and no order among its folders; the sections merge its files and are ordered by the lines of needs) and with OAI26TSF §13.2 (its §§13.2.2, 13.2.6, 13.2.7, 13.2.9 meet Layers 1, 3, 2, 4, out of order): independent.

Research link: the layers are the tools of the proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), which the README's Summary names as an input of the three arithmetic results of OAI26TSF and OAI26BSD (OpenAI 2026); 4.24 is one step of a Lindeberg replacement in the sense of Chatterjee 2006, Theorem 1.1. Rests on the README Summary and the texts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection, whose files Lookup/Local, Dither/Rank, Lab/Wall and Taylor (read) carry 1.3, 2.7(b), 3.12 and 4.24. Field: combinatorics, lattice theory, probability. No cited author matches the pull request's author. Fit: serves ExtractionOfGaussianFlagsPartVI; 1.3, 2.7(d), 4.24 stated on Mathlib carriers.

## Round 1, finding by finding

Neither pass of round 1 raised a finding. Their small corrections and format notes, at this head:

| round-1 remark | state | witness at this head |
| --- | --- | --- |
| pass a, C01 (the rank distance located by a name the library lacks) | repaired | the locator of 3.12 reads "LB/Projector.lean (Cut.gap, Cut.gap_nonneg, Cut.gap_inf, Cut.gap_sup, Cut.gap_wall)", that of 3.22 ends "wall_pull, Cut.gap", and the table "One word, one object" has the row "rd, gap"; the five declarations stand in namespace Cut of Lab/Projector.lean (OAI26lib, that file, lines 107–121) |
| pass a, C02 (the unit for RandomMatrices at the generality of its route) | repaired | the unit states the inequality with the term (α/2)·Σⱼ E∣vⱼ − σⱼ²∣ for arbitrary constants σⱼ ≥ 0 and keeps the filed constant-variance statement and its third-moment form as the case vⱼ = σⱼ²; rederived below |
| pass a, N01 and pass b, C01 (namespaces) | repaired | Conventions, "Statuses and the collection's proofs": "relative to the namespace in which their file declares them", with the list; checked on Taylor.lean (…RankCircuits.Normal), Lab/Wall.lean and Lab/Projector.lean (…XTR.Lab), Dither/Rank.lean, Lookup/Local.lean |
| pass a, N02 (needs items with no sentence in the route) | repaired | 1.1: "built by the halving of ControlledPermutationNetworks §5.1" (its §5.3 needs §§5.1 and 5.2); 1.3: "for ∣I∣ ≥ 1, ControlledPermutationNetworks §7.4 states this fixed sequence, of length (2∣I∣ − 1)(m + 1)(2m + 1) ≤ L before padding" (the L of its §7.4); 3.12: modularity "there by ContinuousRankLatticesAndFiltrationsPartIII §3.2 and … §3.1(a)", as the route of ExtractionOfGaussianFlagsPartIV §0.21 says |
| pass a, N03 (two Lean names for one function) | repaired | the docstrings of `owe` and `hingeSq` name `gaussOwe` and "the square of `gaussTail`"; ExtractionOfGaussianFlags §1.2 at its open head defines them by the same integrals |
| pass a, N04 ("written with this roadmap") | repaired | Scope and ownership: "is a section of RandomMatrices, at the end of that roadmap's Layer 2" |
| pass b, C02 (prof(X, 0) = 0 is no declaration of the library) | repaired | Conventions list "the clause prof(X, 0) = 0 of 2.6(a)" among the statements written here, and the Status of 2.6 says so |
| pass b, N01 (section signs on the citations of the five HyperfiniteLengthCategories roadmaps) | not applied, rightly | the repair's reason was tested: with the signs written, the check of sections answers 91 lines "no roadmap has that name"; without them it answers 0. A second test shows the unsigned form is read as the supplier's section even where this roadmap has a section of the same number (a line of needs changed to "ControlledPermutationNetworks 2.7" is reported as "ControlledPermutationNetworks §2.7: not in the README"), so no edge is lost or misread when those roadmaps arrive |
| pass b, N02 (direct uses missing from four lines of needs) | repaired | 3.18 lists §§3.12–3.16, 3.20 adds 3.13, 3.21 adds 3.14 and 3.15, 3.22 adds 3.14; the Dependencies of Layer 3 agree; the check of sections reports no cycle |

No repair introduced an error. The three places where a repair wrote new mathematics (the unit, the Chatterjee clause of the Comparison of 4.24, the length in the route of 1.3) are rows of the adversarial table below.

## C01 — The module docstring says that every statement of Layer 3 is not statable at the pins, and two of them are plain lattice theory

A reader of the Lean file who checks the docstring against the README finds that 3.12(c) (the laws of Ports in a lattice and in a bounded modular lattice with a complementary pair) and the first sentence of 3.20(c) (Ports(a, b, b′) and a ⊓ b ≤ c together exactly when a′ ⊔ (a ⊓ b′) ⊔ (a ⊓ b ⊓ c) = ⊤) mention no scale, ensemble or flag: they are statements about Mathlib's `Lattice`, `IsModularLattice` and `IsCompl`, and the README's own contracts cite those declarations for them. The docstring of `Suggested.lean` (lines 38–39) reads "with every statement of README 1.4, Layer 2 at a scale and Layer 3", where "at a scale" qualifies Layer 2 only; the README's Conventions ("Formal statements") say it correctly, "every statement of 1.4 and of Layers 2 and 3 at a scale".

Neither statement is a headline, so nothing is owed to the Lean file. The smallest change is the README's own wording in the docstring: "with every statement of README 1.4 and of Layers 2 and 3 at a scale".

## N01 — The list of clauses with no counterpart in the family's numbering leaves out the labels of 1.4

Conventions, "Numbering", list four clauses that the short references §1–§24 do not have, among them "the label 2.5(a)". By the same count the labels 1.4(a) and 1.4(b) (the filed §4 states its theorem without letters) and the clause prof(X, 0) = 0 of 2.6(a) belong in the list.

## N02 — The route of 1.3 calls two sequences "this fixed sequence"

The word that 1.2(b) gives has L = hlength(m, ∣I∣) steps; the sequence of ControlledPermutationNetworks §7.4 has (2∣I∣ − 1)(m + 1)(2m + 1). They agree after trivial steps are removed, which "before padding" says; "a fixed sequence of this kind" would say it without identifying the two.

## Verified sound

Counts: 14 declarations of `Suggested.lean` read and compared with their elaborated types; 24 numbered sections and 1 added supplier unit read; 55 Checks recomputed (51 of the README, 4 of the unit); 113 supplier citations on lines of needs and 3 of the unit checked (table below); 17 Mathlib and Tau Ceti declarations checked at the pins; 9 locators into OAI26TSF, OAI26BSD and Cha06 verified at the text; the library declarations behind the four headlines (small_menu with Pres, localize and move; Stable, Stable.rank, cost, Stable.cost_bound; wall_le to wall_eq_top; curve, taylor, combo, taylorC, heat) and behind 3.16(c)–(d) (Horn, horn, Horn.high, Wave and its laws) compared hypothesis by hypothesis with the README.

Filed text: 25 sections compared (§§1–25 of board issue 42167, with its scope, statuses, conventions and end goal); departures: none.

How the filed sections are carried: §§1–24 are 1.1–4.24 with every clause, hypothesis and constant (the renamed objects are those of the table "One word, one object"); §25 is the Comparison paragraphs; the filed addition to RandomMatrices is the unit §2.7, where the filed constant-variance statement stands as a stated case of a more general inequality, as the rule for added generality asks; citations follow the filed ones to the ids those texts have now (the quotient "written in Part IV §12" is ExtractionOfGaussianFlagsPartIV §0.21, read there). Beyond the filed text, all reviewed here: 2.5(b), 2.7(d), the clause prof(X, 0) = 0, the Checks, c₃ = 4√(2/π), the comparison with Cha06 and the general inequality of the unit.

### Headline theorems and `Suggested.lean`

Headlines of the README: the short menu (1.3); the rank and cost of a random 0/1 map (2.7(b), (c), with 2.7(d)); the wall (3.12(a)); the one-step Gaussian expansions (4.24). Stated: 1.3, 2.7(d), 4.24(a)–(c). Named in the module docstring as not statable, with the carriers: 2.7(b) at a scale and 3.12(a); neither pinned library has internal types, scales, residue fields or length categories. No statable headline is absent and none goes through a stand-in. One-tactic probe, by reading: the six theorems are the headlines (the cost bound needs the rank bound, the dimension of a product and the upper mass bound; the heat identity needs the convolution of Gaussians and Fubini), and each of the eight definitions has a real body and occurs in a stated headline. No padding, no `sorry`'d data, no `set_option`, no `lemma`; imports by module.

| declaration | context | compared with | computed | result |
| --- | --- | --- | --- | --- |
| `hlength` | none | 1.2 | hlength 2 3 = 4·3·3·5 = 180; hlength 1 1 = 24 ≥ 6 = (2·1 − 1)·2·3 | agrees |
| `DescendsTo` | `{W : Type*}` | 1.3; the library's Pres | the same two-sided condition as Pres, with a set for a finite set; CNOT of bit 1 by bit 2 fails at {1} (00, 01 ↦ 00, 11) | agrees |
| `short_menu` | `[Fintype I] [Fintype U]` and every hypothesis in the signature | 1.3; the library's small_menu | I empty: L = 0, empty product, both sides x u; m = 0 forces ℱ empty or I empty; count for σ: ∣r∣ − ∣s∣ ≥ m(m + 1) + ∣I∣ − ∣s∣ free places of r outside e(s), none of them in e(I); a letter acting within ι(D ⊔ I) ⊆ σ(r) descends to σ(r) both ways | true as typed, at the README's generality |
| `zeroOneMap` | `[Semiring k] [AddCommMonoid V] [Module k V]`, `{c r : ℕ}` | 2.7(d) | row i of the image is the sum of the v_j with A j i | agrees |
| `SemistableAt` | division ring, `[Fintype Ω]` | 2.7(d) | Z = ⊥ gives ε ≥ 0; two axes of k² at ε = 0: means 0, 1/2, 0, 1 against 0, 1/2, 1/2, 1 | agrees |
| `cost` | division ring, two modules | 2.7 | identity at U: dim V − dim U | agrees |
| `expected_rank_zeroOneMap` | `[FiniteDimensional k V] [Fintype Ω] [Nonempty Ω]`, `1 ≤ b`, `m = b + b²` present | 2.7(d) | ε < 0 vacuous; dim V = 0: 0 ≥ −4mε; dim V = 1, T half ⊥ half ⊤: mean rank about m − (m/2)·C(2m, m)/4^m against the bound m − 4b; two axes at b = 4: 8 ≤ 37.49 | true by the route recomputed below |
| `expected_cost_zeroOneMap` | same | 2.7(d) | 2m(d/2 + ε) + md − 2(m(d − 4ε) − 4bd) = 8bd + 10mε | follows |
| `owe`, `hingeSq`, `gaussWeight` | none | 4.24; the library's owe, tail², curve | at x = 0: ∣s∣/√(2π), s²/2, 1/2 (s > 0); the set {z : −x/s ≤ z} is {sz + x ≥ 0} for s > 0 | agree |
| `hingeSq_expansion` | `(hs : 0 < s)` | 4.24(a); the library's taylor | pointwise remainder: 0 if a and a + y have the same sign, −(a + y)² ∈ [−y², 0] if a ≥ 0 > a + y, (a + y)² ∈ [0, y²] if a < 0 ≤ a + y; strip probability ≤ 2∣y∣/(s√(2π)) | true |
| `hingeSq_heat` | no sign condition | 4.24(b); the library's combo | sZ′ + tZ has variance s² + t² = u²; u < 0 by symmetry; s = 0 and t = 0 direct | true |
| `hingeSq_heat_step` | `(hs : 0 < s)` | 4.24(c); the library's heat | (a) at y = tZ, E Z = 0, E Z² = 1, E min(1, 2∣t∣∣Z∣/s)·t²Z² ≤ 2(∣t∣/s)t²·E∣Z∣³; at x = 0 the left side is (u² − s² − t²)/2 = 0 | true |

### The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Words (Conventions) | NOT of bit 1, CNOT of bit 2 by bit 1, on 00 | gh: 00 ↦ 10; hg: 00 ↦ 11 | as stated | none |
| 1.1 | 3-cycle on {1, 2, 3}; n = 0 | (1 3)(1 2): 1 ↦ 2, 2 ↦ 3, 3 ↦ 1; one additive layer has f(δ)² = 1 | true | none |
| 1.2 | m = 0; n = 3, m = 2 | 4n layers of length 1; 5·3·5 = 75, 150 ≤ 180 | true | none |
| 1.3 | I empty; σ = (1 2 3) on δ₁; CNOT at s = {1}; the three places of σ(u) for u ∈ r outside e(I) | x(u) = x(u); σ♯δ₁ = δ₂, x∘σ would give δ₃; value depends on x(e(2)) with e(2) ∉ r; all three fixed by the word | true | none |
| 1.3, the clause added to the route | ∣I∣ = 1, m = 1 | 6 ≤ 24 | true | N02 |
| 2.5(a), (b) | route redone; r = iΔ at b = 4; r ≡ 0; b = 1, 2, 3 | two steps added: Δ − 2η ≤ [r(b+i+1, 2i+j+2) − r(b+i, 2i+j)] + v(j+1)/2 + v(j+2) − (3/2)v(j), and the last three terms are w(j+1) − w(j); largest column 2b² + b − 1 < 2m; M(Δ − 2η) − 4BΔ = B²(Δ − 2η) − 3BΔ − 2Bη; 4Δ ≤ 20Δ; (b² − 3b)Δ = −2Δ, −2Δ, 0 | true | none |
| 2.6 | dim V = 1, m = 2, second row; (b) redone | prof = 0, 0, 1; dim slab(X ⊔ Y, i) ≤ prof(X ⊔ Y, i+1) − prof(X, i), and the modular law at T = fill(i+1) | true | none |
| 2.7(a)–(c) | Z = ⊥, ⊤; the step from 2.6(c) | avg dim(T ⊔ Z) ≥ d/2 − ε + dim Z − dim Z/2 − ε; Δ = d, η = 2ε; mean cost ≤ 8Bd + 10Mε | true; agrees with the library's Stable.rank and Stable.cost_bound | none |
| 2.7(d), Checks | two axes at b = 4 and b = 16 | 20·C(40, 20)/4²⁰ = 2.507, so 37.49; deficit 9.30 against √(272/π) = 9.305 | true | none |
| 2.8 | f = id; s = (⊥, ⊥) on dimension 2; (a), (c) redone | cost(id, U) = dim V − dim U; (d): 2 ≤ 0 + 0 + 2 | true | none |
| 2.9 | the size clause of a codec; the choice of the key | dim obj(out) − D(…) = dim plug(lo∘S, hi∘P) − dim plug(hi∘S, lo∘P), both sides Σ over non-sources of (hi P − lo P) minus Σ over sources of (hi S − lo S); d(y) + d(invert y) ≤ 4β with d ≥ 0 | true | none |
| 3.10 | dims 1 and 3 | mass 2; dim a = (1/2)/2 = 1/4 | true | none |
| 3.11 | (b) for negative t; (c) third clause; (f); (g); three lines | the four-point estimate bounds the absolute value (swap X, Y); d2(X + Y, Z) ≤ d2(X, Z) + energy Y + 2(pair(X, Y) − pair(Z, Y)) by superadditivity; c(n) − c(0) = d/(1 + d); (E(u² − v²))² ≤ Eδ²·2E(u² + v²); 0 + 0 < 1/2; (tr)² = 1/4 < 1/2 | true | none |
| 3.12 | two lines; three lines; (b), (c) redone | leak 1/2 with equal dimensions; (x ⊔ b) ⊓ a = ℓ₁ ≠ ⊥ = x ⊓ a; (x ⊓ y) ⊔ a = (x ⊔ a) ⊓ (y ⊔ a) through the isomorphism of [a, ⊤] with [⊥, b] | true; agrees with wall_eq_iff, wall_eq_bot, wall_eq_top | none |
| 3.13 | empty system; const_c, const_(−c) | energies (res c)²; res(c)·tr Z − res(c)·tr Z = 0 | true | none |
| 3.14 | f = 2x; f = x³ at r = 1 | rest = 0; b = 3, g(−1), g(0), g(1/2), g(1) = −1, 0, 1, 1; 3d² + 3d + 1 > d | true | none |
| 3.15 | integer x in [−r, r]; integer scores in (b); non-integer c | (x + r)/2 − (r − x)/2 = x; x ≥ i, x′ ≥ 1 − i give x + x′ ≥ 1, and x < i, x′ < 1 − i give x + x′ ≤ −1; const_(1/2) against const_(−1/2) | true | none |
| 3.16 | constants 1, 2, 3 | ⊤ ⊓ ⊤ ≰ ⊥ at (1, 2); agrees with the library's horn, Horn.high, Wave.add_iff | true | none |
| 3.17 | g = (1 2), h = (2 3) | pull(pull(X, g), h)(1) = X(g(h(1))) = X(2) | true | none |
| 3.18 | identity cable; the cable linking ℓ₁ to ℓ₁ and to ℓ₂ | among linked cuts only ⊤ and ⊥ have complementary walls, and each case of Go is carried; Horn(0, bit ℓ₁, bit ℓ₂) fails at (0, 1) | true | none |
| 3.19 | show(⊥), show(⊤) | leak(show ⊤, show ⊥) =ₐ 1 with show ⊥ ≤ show ⊤ gives dimensions 0 and 1 | true | none |
| 3.20 | (c) both ways; three lines; f = id | a = a ⊓ (a′ ⊔ e) = e, then a ⊓ b = a ⊓ b ⊓ c; bad = 0 and 1, the values of ExtractionOfGaussianFlags §2.7, Checks; apart ≤ dim V, so bad ≤ 3·dim V ≤ 5·dim V; max(x, 0)² + max(−x, 0)² = x² | true | none |
| 3.21 | full tray; slice | share 1; share = width | true | none |
| 3.22 | Half from complementary walls; δ; b = 4 | ε = dim(a ⊓ b) + 1 − dim(a ⊔ b) gives both clauses; 4(8B·d + 10M·ε·d/2) = (32B + 20Mε)·d; B/M = 1/5 | true | none |
| 3.23 | s = ∅; s ≠ ∅ | echo fixes the columns of r; ∣r∣ ≥ n ≥ m(m + 1) + ∣I∣ₕ | true | none |
| 4.24 | x = 0; s = 1, x = 10, y = 0.1 with the reversed weight; closed form | 0; 0.0100 > 0.002; φ₁(0.3) = 1.09·0.61791 + 0.3·0.38139 = 0.78794; φ″ = 2w, φ‴ = 2ϕ(x/s)/s | true | none |
| 4.24, Comparison, Cha06 clause | Cha06 Theorem 1.1 at f = φ(Σxⱼ), Yⱼ = σⱼZⱼ | Aⱼ = 0 by the tower property; Bⱼ = E∣E[vⱼ − σⱼ² ∣ ξ₁, …, ξⱼ₋₁]∣ ≤ E∣vⱼ − σⱼ²∣; third term (n/6)·sup∣φ‴∣·maxⱼ(E∣ξⱼ∣³ + σⱼ³E∣Z∣³) | the sentence is right (Cha06 lines 56–67) | none |
| RandomMatrices §2.7 (the unit) | route redone; φ = x² with σ₁ = 0 and a Rademacher sign; φ = cos | telescoping Σⱼ E[hⱼ(Sⱼ) − hⱼ₋₁(Sⱼ₋₁)] with E hⱼ(Sⱼ₋₁ + σⱼZⱼ) = E hⱼ₋₁(Sⱼ₋₁); remainder ≤ αy² and ≤ κ∣y∣³/6; first-order terms integrable (hⱼ′ of linear growth, Sⱼ₋₁ and ξⱼ square-integrable) and 0; second-order difference ½E[hⱼ″(Sⱼ₋₁)(vⱼ − σⱼ²)]; 1 ≤ 1 + 0 + 0; 0.0662 ≤ 0.4326 | true, the filed case included | none |

### Supplier citations

"Open head" is the head of the roadmap's open pull request; "accepted board design" is the accepted design of that roadmap on the board, the only text of it there is (see Not verifiable). Where the last column is empty, the cited heading and its subject were read this round and the clauses are those round 1 compared.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ControlledPermutationNetworks §5.1 | open head 43db53a | yes (heading and subject) |  |
| 1.1 | ControlledPermutationNetworks §5.3 | open head 43db53a | yes | statement and route read: n ≥ 1, depth 2n − 1 |
| 1.1 | ControlledPermutationNetworks §5.7 | open head 43db53a | yes | read: homomorphisms from 𝔽₂^A, trivial factors inserted at will |
| 1.1 | ControlledPermutationNetworks §5.8 | open head 43db53a | yes | read: depth 2n − 1 keeping κ; 2(2n − 1) groups respecting the fibres |
| 1.2 | ControlledPermutationNetworks §2.3 | open head 43db53a | yes (heading and subject) |  |
| 1.2 | ControlledPermutationNetworks §6.1 | open head 43db53a | yes (heading and subject) |  |
| 1.2 | ControlledPermutationNetworks §6.2 | open head 43db53a | yes | definition of (m, r)-decoders read |
| 1.2 | ControlledPermutationNetworks §7.2 | open head 43db53a | yes (heading and subject) |  |
| 1.2 | ControlledPermutationNetworks §7.3 | open head 43db53a | yes | read: lengths (2n − 1)(m + 1)(2m + 1) and twice that, n ≥ 1 |
| 1.3 | ControlledPermutationNetworks §1.1 | open head 43db53a | yes (heading and subject) |  |
| 1.3 | ControlledPermutationNetworks §1.3 | open head 43db53a | yes (heading and subject) |  |
| 1.3 | ControlledPermutationNetworks §1.4 | open head 43db53a | yes (heading and subject) |  |
| 1.3 | ControlledPermutationNetworks §6.1 | open head 43db53a | yes (heading and subject) |  |
| 1.3 | ControlledPermutationNetworks §7.4 | open head 43db53a | yes | read: fixed sequence on D ∪ I for ∣I∣ ≥ 1 |
| 1.4 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading and subject) |  |
| 1.4 | HyperfiniteLengthCategories 3.6 | accepted board design | yes (heading and subject) |  |
| 1.4 | HyperfiniteLengthCategoriesPartII 5.14 | accepted board design | yes (heading and subject) |  |
| 1.4 | HyperfiniteLengthCategoriesPartVI 4.13 | accepted board design | yes | clauses (a), (e) read |
| 2.5 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading and subject) |  |
| 2.5 | HyperfiniteLengthCategories 4.10 | accepted board design | yes (heading and subject) |  |
| 2.5 | HyperfiniteLengthCategories 4.11 | accepted board design | yes (heading and subject) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading and subject) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.7 | accepted board design | yes (heading and subject) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.12 | accepted board design | yes (heading and subject) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | accepted board design | yes (heading and subject) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (heading and subject) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.8 | accepted board design | yes (heading and subject) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted board design | yes (heading and subject) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted board design | yes (heading and subject) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.15 | accepted board design | yes (heading and subject) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.16 | accepted board design | yes (heading and subject) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted board design | yes (heading and subject) |  |
| 2.7 | HyperfiniteLengthCategories 3.6 | accepted board design | yes (heading and subject) |  |
| 2.7 | HyperfiniteLengthCategories 3.8 | accepted board design | yes (heading and subject) |  |
| 2.7 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading and subject) |  |
| 2.7 | HyperfiniteLengthCategories 4.10 | accepted board design | yes (heading and subject) |  |
| 2.7 | HyperfiniteLengthCategories 4.11 | accepted board design | yes (heading and subject) |  |
| 2.7 | HyperfiniteLengthCategoriesPartII 4.12 | accepted board design | yes (heading and subject) |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (heading and subject) |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted board design | yes (heading and subject) |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted board design | yes (heading and subject) |  |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8 | accepted board design | yes (heading and subject) |  |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted board design | yes (heading and subject) |  |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted board design | yes (heading and subject) |  |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.14 | accepted board design | yes (heading and subject) |  |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.14 | accepted board design | yes | clause (a) read |
| 2.9 | HyperfiniteLengthCategories 3.6 | accepted board design | yes (heading and subject) |  |
| 2.9 | HyperfiniteLengthCategories 3.8 | accepted board design | yes (heading and subject) |  |
| 2.9 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading and subject) |  |
| 2.9 | HyperfiniteLengthCategories 4.10 | accepted board design | yes (heading and subject) |  |
| 2.9 | HyperfiniteLengthCategories 4.11 | accepted board design | yes (heading and subject) |  |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.8 | accepted board design | yes (heading and subject) |  |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | accepted board design | yes (heading and subject) |  |
| 2.9 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted board design | yes (heading and subject) |  |
| 2.9 | HyperfiniteLengthCategoriesPartVI 4.14 | accepted board design | yes | clause (a) read |
| 3.10 | HyperfiniteLengthCategories 3.6 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategories 3.8 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategories 4.10 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategories 4.11 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategoriesPartII 4.12 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.2 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.3 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.4 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV 2.7 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV 3.9 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV 3.10 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategoriesPartVI 2.7 | accepted board design | yes | clause (c) read |
| 3.10 | HyperfiniteLengthCategoriesPartVI 3.10 | accepted board design | yes (heading and subject) |  |
| 3.10 | HyperfiniteLengthCategoriesPartVI 4.13 | accepted board design | yes | clauses (a), (e) read |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | accepted board design | yes (heading and subject) |  |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading and subject) |  |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.12 | accepted board design | yes (heading and subject) |  |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.13 | accepted board design | yes (heading and subject) |  |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.9 | accepted board design | yes (heading and subject) |  |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.10 | accepted board design | yes (heading and subject) |  |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.11 | accepted board design | yes (heading and subject) |  |
| 3.11 | HyperfiniteLengthCategoriesPartVI 2.6 | accepted board design | yes | clause (c) read |
| 3.11 | HyperfiniteLengthCategoriesPartVI 2.7 | accepted board design | yes | clause (c) read |
| 3.11 | HyperfiniteLengthCategoriesPartVI 3.10 | accepted board design | yes (heading and subject) |  |
| 3.11 | HyperfiniteLengthCategoriesPartVI 4.13 | accepted board design | yes | clauses (a), (e) read |
| 3.12 | ExtractionOfGaussianFlagsPartIV §0.21 | open head 82f4fb3 | yes | clauses (i)–(iii) and route read |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | open head 941929c | yes (heading and subject) |  |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | open head 941929c | yes | read: (a) rd = rel + rel, (e) sorting inequality |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | open head 941929c | yes (heading and subject) |  |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.2 | open head 941929c | yes (heading and subject) |  |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1 | accepted board design | yes (heading and subject) |  |
| 3.12 | HyperfiniteLengthCategoriesPartIII 0.21 | accepted board design | yes | statement read |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (heading and subject) |  |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.8 | accepted board design | yes (heading and subject) |  |
| 3.14 | HyperfiniteLengthCategoriesPartIV 1.4 | accepted board design | yes (heading and subject) |  |
| 3.14 | HyperfiniteLengthCategoriesPartVI 4.12 | accepted board design | yes (heading and subject) |  |
| 3.15 | HyperfiniteLengthCategoriesPartII 4.13 | accepted board design | yes (heading and subject) |  |
| 3.15 | HyperfiniteLengthCategoriesPartIV 1.4 | accepted board design | yes (heading and subject) |  |
| 3.15 | HyperfiniteLengthCategoriesPartIV 2.7 | accepted board design | yes (heading and subject) |  |
| 3.15 | HyperfiniteLengthCategoriesPartIV 3.9 | accepted board design | yes (heading and subject) |  |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.12 | accepted board design | yes (heading and subject) |  |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.13 | accepted board design | yes (heading and subject) |  |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted board design | yes (heading and subject) |  |
| 3.16 | HyperfiniteLengthCategoriesPartIV 1.4 | accepted board design | yes (heading and subject) |  |
| 3.16 | HyperfiniteLengthCategoriesPartVI 4.12 | accepted board design | yes (heading and subject) |  |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12 | accepted board design | yes (heading and subject) |  |
| 3.17 | HyperfiniteLengthCategoriesPartII 5.14 | accepted board design | yes (heading and subject) |  |
| 3.18 | HyperfiniteLengthCategoriesPartII 1.1 | accepted board design | yes (heading and subject) |  |
| 3.19 | HyperfiniteLengthCategoriesPartVI 4.12 | accepted board design | yes (heading and subject) |  |
| 3.20 | ExtractionOfGaussianFlags §2.7 | open head 33b19a5 | yes | read: (d) apart, bad, flag transfers; (g); Check values 0 and 1 |
| 3.20 | HyperfiniteLengthCategoriesPartII 4.13 | accepted board design | yes (heading and subject) |  |
| 3.21 | HyperfiniteLengthCategoriesPartVI 4.14 | accepted board design | yes | clause (a) read |
| 3.23 | HyperfiniteLengthCategories 3.6 | accepted board design | yes (heading and subject) |  |
| 3.23 | HyperfiniteLengthCategories 3.8 | accepted board design | yes (heading and subject) |  |
| 3.23 | HyperfiniteLengthCategoriesPartVI 4.13 | accepted board design | yes | clauses (a), (e) read |
| 4.24 | ExtractionOfGaussianFlags §1.2 | open head 33b19a5 | yes | read: owe, tail, clause (d) values |
| 4.24 | StandardDistributions §1.10 | main | yes | heading read; formula as in round 1 |
| RandomMatrices §2.7 (the unit) | RandomMatrices §0.1 | main | yes | product extensions |
| RandomMatrices §2.7 (the unit) | RandomMatrices §2.5 | main | yes | read: the replacement for independent coordinates |
| RandomMatrices §2.7 (the unit) | MartingaleCentralLimitTheorem §1.1 | main | yes | read: the entry j is measurable for the σ-algebra j + 1 and has conditional mean 0 given the σ-algebra j, the unit's indexing shifted by one; its own line of needs names Mathlib only, so no cycle of sections arises |

The addition: RandomMatrices is on main; its Layer 2 ends at `### 2.6`, a heading, a paragraph ending in its needs and a list of Checks, which is the form the unit takes; 2.7 is free there and occurs only after the source keys T and V; the unit has no record line, no source line and no gap, and its statement follows from its route. No roadmap on main or open states a replacement for martingale differences (searched by object), and the pinned `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` is for product measures.

Dependency check (output): `depcheck: 169 roadmaps, 960 edges, 0 problem(s)`.

Section check (output): `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (pull request 8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (pull request 7443 at 941929c); ExtractionOfGaussianFlagsPartIV (pull request 9337 at 82f4fb3); ExtractionOfGaussianFlags (pull request 9330 at 33b19a5)` and `sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Pins: `TauCeti.Probability.integral_abs_pow_three_gaussianReal` (E∣X∣³ = 2v√(2v/π)), `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` (product measures, a bounded derivative of order r + 1), `TauCeti.RankDegree.Semistable` (slope of [a, c] at most that of [a, b]; rank in ℕ, strictly monotone and modular; degree supermodular) are as the README describes them; fourteen Mathlib names of the contracts were found in the files named (`Submodule.pi`, `IsModularLattice`, `IsCompl` and `ProbabilityTheory.gaussianReal` were not searched again; the first and the last are used by the Lean file, which elaborates).

Ownership: no declaration of `Suggested.lean` has the fully qualified name of a declaration of a readable roadmap; ExtractionOfGaussianFlagsPartVI at its open head cites 1.4, 2.5, 2.9, 3.10–3.23 and 4.24 of this roadmap, all present, and names the replacement for martingale differences as a section added to RandomMatrices; the sections the Conventions set apart ("Other meanings") exist under the cited ids.

Policy: the pull request changes only the package's folder, the unit and its record; no machine path, pull-request number, gap or process narrative in the README, the Lean file, the unit or the manifest.

## Not verifiable

- The five HyperfiniteLengthCategories roadmaps (91 of the 113 citations) exist only as accepted designs on the board. Every cited id is a heading of those designs with the cited subject, and the clauses named in the table were read there; a design's ids can still move when it is packaged.
- The library files were read as text; nothing was built. This round opened Lookup/Local, Dither/Rank, Lab/Wall, Lab/Horn, Lab/Projector and Taylor; for the other files the comparison of round 1 was not repeated.
- Whether RandomMatrices, once it cites MartingaleCentralLimitTheorem §1.1, lies on a cycle of roadmaps through that roadmap's own suppliers (MarkovChainsAndRenewal, then StochasticCalculus and StandardDistributions) was checked two levels deep only: none of those four lists RandomMatrices as a supplier. No cycle of sections arises, as the cited section rests on Mathlib alone.
- The numerical claim of the last Check of 4.24 (the heat identity to 10⁻⁷ at five samples) was not recomputed by quadrature; the identity itself was rederived.

## Source issues

- none

## For the human reviewers

- **Licence.** `short_menu` has the statement and binder names (e, r, s, σ, w, x, u, m) of small_menu in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Lookup/Local.lean; `hingeSq_expansion` and `hingeSq_heat_step` those of taylor and heat in XTR/Taylor.lean. The manifest records Apache-2.0.
- **Not tested.** Five suppliers on the lines of needs (HyperfiniteLengthCategories and its Parts II, III, IV, VI) exist only as accepted designs on the board; their ids were checked against those designs.
- The four layers hold the subjects of the library's folders Lookup, Dither, Lab and its file Taylor.lean, as the filed text (board issue 42167) fixes them; whether a formal library's folder layout counts as a source's arrangement is yours to decide.
- 2.5(b) and 2.7(d), over an ordered field and a division ring, are this roadmap's own general forms of statements the library proves at a scale; no refereed source states either, and 2.7(d) is the form `Suggested.lean` states.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c62f9042e3c8deb849697077fb6ac857ac6b7767", "job": "RT-ExtractionOfGaussianFlagsPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
