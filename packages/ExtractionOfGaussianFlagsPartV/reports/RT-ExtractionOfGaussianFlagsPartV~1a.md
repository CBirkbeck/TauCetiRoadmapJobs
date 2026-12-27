<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47465#issuecomment-8112410211 -->
Red team round 1 pass a (claude) of 140b771

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources (OAI26lib lines 59, 89, 101–103, 185 of Dither/Rank.lean and the docstrings of taylor and heat in Taylor.lean; OAI26TSF lines 17673–17703, 18321–18325, 18537–18571, 18993–19009; OAI26BSD lines 8563–8582; Cha06 lines 56–67), none shared beyond formulas; largest share OAI26lib, 24 of 32 locators; contents compared with OAI26lib (a Lean library, which has files and imports and no table of contents: the four layers are its three folders and one file, each section merges one to three files, and the order is the one the needs lines force) and with OAI26TSF §13.2 (its subsections 13.2.2, 13.2.6, 13.2.7, 13.2.9 meet Layers 1, 3, 2, 4, not in order): independent.

**Research link:** the layers are the tools of the proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), which that preprint and OAI26BSD (OpenAI 2026) use for Tate–Shafarevich finiteness and for elliptic L-functions; 4.24 is one step of a Lindeberg replacement in the sense of Chatterjee 2006. README Summary and the three texts read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection, whose files Lookup/Local, Dither/Rank, Lab/Wall and Taylor (read) carry 1.3, 2.7(b), 3.12 and 4.24. Field: combinatorics, lattice theory, probability. No cited author matches the pull request's author. Fit: serves ExtractionOfGaussianFlagsPartVI; 1.3, 2.7(d), 4.24 stated on Mathlib carriers.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and four format notes, none blocking. Every line of `packages/ExtractionOfGaussianFlagsPartV/README.md` (702 lines), of `Suggested.lean` (14 declarations) and of the added RandomMatrices unit was read. The statements written by the package itself (2.5(b), 2.7(d), every Check, the RandomMatrices unit) were recomputed; the cited supplier sections were opened at their heads; 118 declaration names of the formal library were looked up in 15 of its files. No statement was found false, no supplier section missing, and no departure from the filed text.

There are no findings (R-numbered remarks).

## C01 — The rank distance is located by "the declaration of rd", but the file has no declaration of that name

A reader who opens the library file to find the rank distance of 3.12 and 3.22 searches for `rd` and finds nothing, and the README's own rule (Conventions, "Statuses and the collection's proofs", line 60) is that locators give the library's names. In `Lab/Projector.lean` at the cited commit the function a.leak b + b.leak a is declared under the name gap, with gap_nonneg, gap_inf, gap_sup and gap_wall beside it (OAI26lib file Lab/Projector.lean, declarations at its lines 109–122); `rd` does not occur in that file. The locators of 3.12 (line 347) and 3.22 (line 532) both say "the declaration of rd". The smallest change: name the library's declaration in both locators, in plain type as the others are, and add the row "the rank distance of dim (3.12) | rd | gap" to the table "One word, one object". The 117 other names looked up were found as written.

## C02 — The unit added to RandomMatrices assumes a constant conditional variance, although its own route gives the bound for any conditional variance with one more term

The added §2.7 is to read as a section of RandomMatrices Layer 2, and a reader of that layer would expect the martingale form of §2.5 at the generality the route gives; as written it is the case the squared-hinge test of 4.24 needs. In the route of the unit (`additions/martingale-difference-replacement.md`), the hypothesis E[ξⱼ² | Fⱼ₋₁] = σⱼ² is used once, to cancel the second-order terms. Without it, with vⱼ = E[ξⱼ² | Fⱼ₋₁] and arbitrary constants σⱼ ≥ 0, the same telescoping leaves ½·E[hⱼ″(Sⱼ₋₁)(vⱼ − σⱼ²)], which is at most (α/2)·E|vⱼ − σⱼ²| because |hⱼ″| ≤ α; every other step is unchanged. So the route proves

|E φ(S) − E φ(sZ)| ≤ (α/2)·∑ⱼ E|E[ξⱼ² | Fⱼ₋₁] − σⱼ²| + ∑ⱼ E min(α ξⱼ², κ|ξⱼ|³/6) + ∑ⱼ E min(α σⱼ² Z², κ σⱼ³ |Z|³/6),

and the first sum is the term ½·BᵢL₂(f) of the theorem the README itself compares with at 4.24 (Cha06, Theorem 1.1; Cha06 line 59 defines Bᵢ, line 67 has the bound). The filed text (§24 of board issue 42167) asks for the constant-variance statement, so it stays; the general inequality would stand before it in the same unit, with the filed statement as its case vⱼ = σⱼ². Tested on the unit's own Checks: for φ(x) = x² (α = 2, κ = 0) the general right side is ∑ⱼ E|vⱼ − σⱼ²|, and indeed |E S² − s²| = |∑ⱼ E(vⱼ − σⱼ²)| ≤ ∑ⱼ E|vⱼ − σⱼ²|; with vⱼ = σⱼ² it is the unit's Check. This is offered, not required: nothing stated is false, and no route of this roadmap uses the unit.

## N01 — The namespace given for the library's names is the parent of the ones the files use

Conventions (line 60) say the declaration names are relative to OAI.NumberTheory.RankCircuits.XTR. The files read declare them one level down: XTR.Dither (Cone, Corner, Rank, Send, Fix, Codec), XTR.Local (Lookup/Local.lean), XTR.Lab (the Lab files). One clause ("in the sub-namespace of its folder or file") would make the fully qualified names findable.

## N02 — Three needs items are used by no sentence of their routes

1.1 lists ControlledPermutationNetworks §5.1, used only in its Comparison; 1.3 lists ControlledPermutationNetworks §7.4, while its route applies 1.2(b) directly and never the fixed sequence of §7.4; 3.12 lists ContinuousRankLatticesAndFiltrationsPartIII §§3.1 and 3.2, which reach it only through ExtractionOfGaussianFlagsPartIV §0.21. All four sections exist and are earlier suppliers, so no edge is wrong; a clause in each route saying where the section enters (or, at 1.3, "this is ControlledPermutationNetworks §7.4 padded to hlength and placed in U") would make the needs lines readable.

## N03 — One function, two Lean names in the family

The Gaussian hinge ∫max(σx + a, 0) dγ is `gaussOwe` in `TauCetiRoadmap/ExtractionOfGaussianFlags/Suggested.lean` (open head) and `owe` here, with `hingeSq s x` equal to the square of that file's `gaussTail s x`. The namespaces differ, so nothing clashes, and a roadmap cannot import another's file; a clause in the docstrings of `owe` and `hingeSq` naming `gaussOwe` and `gaussTail` would let the port identify them.

## N04 — "written with this roadmap" describes how the text came about

Scope and ownership (line 628) says that RandomMatrices §2.7 is "a section of RandomMatrices written with this roadmap". The rest of the sentence (it is a section of RandomMatrices Layer 2, owned there, compared at 4.24) says what a reader needs without it.

## Verified sound

Counts: 14 declarations of `Suggested.lean` read and compared with their elaborated types; 24 numbered sections and 1 added supplier unit read (about 150 lettered statements); 54 Checks recomputed (51 of the README, 3 of the unit); 116 supplier citations on needs lines opened (table below); 17 Mathlib and Tau Ceti declaration names and 10 file paths checked at the pins; 118 library declaration names looked up in 15 files of OAI26lib (117 found, C01); 9 locators into OAI26TSF, OAI26BSD and Cha06 verified at the text.

Filed text: 25 sections compared (§§1–25 of board issue 42167, with its scope, statuses, conventions and end goal); departures: none.

How the filed sections are carried: §§1–24 are 1.1–4.24 with every clause letter, hypothesis and constant as filed (compared clause by clause; the renamed objects are those of the table "One word, one object"); §25 is carried as the Comparison paragraphs of 1.1, 1.3, 2.5, 2.9, 3.13 and 4.24; the addition filed "to RandomMatrices §2.5" is the unit §2.7 at the end of that roadmap's Layer 2, with the filed hypotheses, both bounds and the filed route; the need of MartingaleCentralLimitTheorem §1.1 filed at §24 is on the unit's needs line, which is where it is used; "Part IV §12" is cited as ExtractionOfGaussianFlagsPartIV §0.21, where that text now stands; the statuses (T1, definitions, proved in the collection's Lean development) are as filed; the end goal of the Summary is the filed one. The scoping of the criterion "wall a = wall b exactly when dim a =ₐ dim b" under wall a ≤ wall b in 3.12(a) states the filed sentence precisely (Check: two lines of a plane have equal dim and different walls).

### Headline theorems and `Suggested.lean`

Headlines of the README: the short menu (1.3); the rank and cost of a random 0/1 map (2.7(b), (c), with the form 2.7(d)); the wall (3.12(a)); the one-step Gaussian expansions (4.24). Stated: 1.3, 2.7(d), 4.24(a)–(c). Named in the module docstring as not statable, with the missing carriers: 2.7(b) at a scale and 3.12(a). That is right at the pins: neither library has internal types, scales, R_G or length categories. No declaration is padding: the six theorems are the headlines, and each of the eight definitions occurs in a headline statement and has a real body. No `sorry`'d data, no `set_option`, no `lemma`, imports by module.

| declaration | context | compared with | computed | result |
| --- | --- | --- | --- | --- |
| `hlength` | none | 1.2 | hlength 2 3 = 4·3·3·5 = 180; hlength 0 n = 4n; hlength m 0 = 0 | agrees |
| `DescendsTo` | `{W : Type*}` | 1.3, ControlledPermutationNetworks §1.4 | CNOT of bit 1 by bit 2: fails at s = {1} (00, 01 ↦ 00, 11), holds at s = {2} | agrees; the wrong model "g(x)∣s depends on x∣s" is the same notion on finite W |
| `short_menu` | `[Fintype I] [Fintype U]`, all binders explicit | 1.3 | I = ∅: L = 0, Γ of one element, empty product, both sides x u; ℱ = ∅: vacuous; m = 0 forces ℱ = ∅ or I = ∅; `List.ofFn w` multiplies w 0 first, so the last letter acts first; `Function.extend e (g (x ∘ e)) x` is e_*(g)(x) because e is injective | true as typed, same generality as 1.3 |
| `zeroOneMap` | `[Semiring k] [AddCommMonoid V] [Module k V]`, `{c r : ℕ}` | 2.7(d) | row i of the image is ∑ over j with A j i of v_j | agrees |
| `SemistableAt` | `[DivisionRing k] … [Fintype Ω]` | 2.7(d) | two axes of k²: 1 ≥ 1 − 0; means 0, 1/2, 0, 1 for Z = 0, an axis, another line, V; T ≡ ⊤ needs ε ≥ dim V/2 | agrees |
| `cost` | division ring, two modules | 2.7 | identity on V at U: dim V − dim U | agrees |
| `expected_rank_zeroOneMap` | `[FiniteDimensional k V] [Fintype Ω] [Nonempty Ω]` present | 2.7(d) | b = 1, 2, 3: left side −2d − 8ε, −2d − 24ε, −48ε ≤ 0 (ε ≥ 0 from Z = ⊥ and Ω nonempty); two axes at b = 4: 8 ≤ 37.49 | true by the route recomputed below |
| `expected_cost_zeroOneMap` | same | 2.7(d) | 2m(d/2 + ε) + md − 2(m(d − 4ε) − 4bd) = 8bd + 10mε | follows from the rank bound |
| `owe`, `hingeSq`, `gaussWeight` | none | 4.24 | owe(s, 0) = ∣s∣/√(2π), hingeSq s 0 = s²/2, gaussWeight s 0 = 1/2 for s > 0 | agree |
| `hingeSq_expansion` | `(hs : 0 < s)` | 4.24(a) | closed form on 4 × 28 × 8 points (s, x, y): largest ratio of the two sides 0.884 | holds |
| `hingeSq_heat` | no sign condition | 4.24(b) | s = 0, t = 0, negative s and u covered by symmetry of γ; quadrature error below 10⁻¹⁴ at the README's 12 samples | holds |
| `hingeSq_heat_step` | `(hs : 0 < s)` | 4.24(c) | largest ratio 0.018 on 4 × 28 × 4 points; x = 0 gives 0 | holds |

### The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Words (Conventions) | NOT of bit 1 and CNOT of bit 2 by bit 1 on 00 | gh: 00 ↦ 10; hg: 00 ↦ 11 | as stated; same witness as ControlledPermutationNetworks | none |
| Precisions | I = [n], terms 1/n | sum 1 with every term p-tiny when 1/n is | hypothesis needed, as stated | none |
| 1.1 | one layer, 3-cycle; n = 0; k with fibres {1,2}, {3,4} | f(δ)² = f(0) = 1, order 3 excluded; (1 3)(1 2) sends 1 ↦ 2 ↦ 3 ↦ 1; (1 3)(2 4) respects and does not keep | Checks true; route covers n = 0 apart, n ≥ 1 by the supplier's §§5.3, 5.7, 5.8 (which assume n ≥ 1) | none |
| 1.2 | m = 0; n = 0; n = 3, m = 2 | 4n; empty word; 75 and 150 ≤ 180 | true | none |
| 1.3 | I = ∅; σ = (1 2 3) on e_1; CNOT at s = {1}; count of free places | both sides x(u); σ♯e_1 = e_2; value depends on x(e(2)) ∉ r; ∣r ∖ e(s)∣ ≥ m(m + 1) + ∣I ∖ s∣ so σ exists; u ∈ r outside e(I): three cases all fixed | true; route complete | none |
| 1.4 | echo of NOT on two rows; ∣I∣ₕ = 0 | two disjoint flips; empty word | transfers of 1.2, 1.3 | none |
| 2.5(a), (b) | whole route redone; r = iΔ; r ≡ 0; b = 1, 2, 3, 4 | two steps added give Δ − 2η ≤ [r(b+i+1, 2i+j+2) − r(b+i, 2i+j)] + w(j+1) − w(j) with w = (3/2)v(j) + v(j+1); columns ≤ 2b² + b − 1 < 2m; M(Δ − 2η) − 4BΔ = B²(Δ − 2η) − 3BΔ − 2Bη; (b² − 3b)Δ = −2Δ, −2Δ, 0, 4Δ | lemma and Checks true; Δ ≥ 0 from the increments | none |
| 2.6 | dim V = 1, m = 2, second row | prof = 0, 0, 1; slab = ⊥, V; increment identity from dim(X ⊔ fill(i)) − dim(X ⊔ fill(i+1)) = dim V − dim slab | (a)–(c) true; the reversed fill gives prof(X, 0) = 1 | none |
| 2.7(a)–(d) | Z = ⊥, ⊤; two axes; T ≡ ⊤, ⊥; dim V = 0 | ε ≥ 0; 20·C(40,20)/4²⁰ = 2.5074, 272·C(544,272)/4²⁷² = 9.3006, √(272/π) = 9.3049; step of 2.5 with Δ = dim V, η = 2ε from 2.6(c) and (a) | true over a division ring (modular law and rank–nullity only) | none |
| 2.8 | f = id; V of dim 2, s = (⊥, ⊥) | cost(id, U) = dim V − dim U; (d) reads 2 ≤ 0 + 0 + 2 | true | none |
| 2.9 | invert; deal(T, T); the choice of y | counts c and 2m − c; averages of T; d(y) + d(invert y) ≤ 4β and d ≥ 0 | true | none |
| 3.10 | dims 1 and 3 | mass 2, dim a = (1/2)/2 = 1/4 against 1/2 | Check true | none |
| 3.11 | three lines in a plane; const_c; chain lemma | bit ℓ₁ + bit ℓ₂ = const_1, 0 + 0 < 1/2; (tr)² = 1/4 < 1/2; c(n) − c(0) = d/(1 + d), d/(1 + d)² ≤ 1/4, a square root of a p-tiny element is p-tiny (≺_p 1 is "below every s_p⁻ⁿ") | true | none |
| 3.12 | two lines; three lines; ⊤ against a with dim a =ₐ 1; (c) in full | leak 1/2 not p-tiny; (x ⊔ b) ⊓ a = ℓ₁ ≠ ⊥; Ports is self-dual under complements: ((x⊓b) ⊔ a) ⊓ ((x⊓a) ⊔ b) = (x⊓a) ⊔ (x⊓b) | true; the instance of the valuation quotient (Λ = R_G, N the p-tiny elements, a convex subgroup) | none |
| 3.13 | empty system; const_c, const_(−c) | energies (res c)², pairs res(c)·tr Z − res(c)·tr Z = 0 | true | none |
| 3.14 | f = id, 2x, x³ at r = 1 | rest = 0; b = 3, g(0) = 0, g(1/2) = 1, g(±1) = ±1; 3d² + 3d + 1 > d | true | none |
| 3.15 | x ∈ [−r, r] integer; non-integer c | Σ h = (x + r) − r; energy 1/4; flip(h_i)(c) = 1/2 against h_(1−i)(c) = −1/2; "in the box" includes integrality in the supplier, without which (a) fails at const_(1/2) | true | none |
| 3.16 | constants 1, 2, 3; zero wave | ⊤ ⊓ ⊤ ≰ ⊥ at (1, 2) | true | none |
| 3.17 | g = (1 2), h = (2 3) | gh(1) = 2; X(h(g(1))) = X(3) | true | none |
| 3.18 | identity cable; the cable linking ℓ₁ to ℓ₁ and ℓ₂ | only ⊤, ⊥ complemented among linked cuts, so Go is carried; Horn fails at (0, 1) | Checks true and consistent with (a) | none |
| 3.19 | identity glass; show(⊥) | leak(show ⊤, show ⊥) ≤ 1 − dim show ⊥ | true | none |
| 3.20 | (c) both directions; three lines; f = id | a = e ⊔ (a ⊓ a′) = e by the modular law; joins ⊤ and ℓ₂; bad = 0 and 1, the values of the supplier's Checks; max(x,0)² + max(−x,0)² = x² | true (bad ≤ 3·dim V in fact; the stated 5·dim V holds) | none |
| 3.21 | full tray; slice | share 1; share = width | true | none |
| 3.22 | b = 4; a, b complements; ⊤, ⊤ | B/M = 1/5; δ/(M·mass) = (32B/M + 20ε)/share; Half(⊤, ⊤, ε) needs ε ≥ 1 | true | none |
| 3.23 | s = ∅; s ≠ ∅ | echo fixes the columns of r; ∣r∣ ≥ n ≥ m(m + 1) + ∣I∣ₕ | true | none |
| 4.24 | x = 0; (1, 10, 0.1) with the reversed weight; E∣Z∣³; closed form | 0; 0.0100 > 0.002; 1.59577, c₃ = 3.19154; φ₁(0.3) = 0.787940 | true | none |
| RandomMatrices §2.7 (added) | route redone; φ = x²; Rademacher and cos | telescoping and both Taylor remainders; 0 = 0; 0.0662 ≤ 0.4326 | true; see C02 for its generality | none |

### Supplier citations

Found "open head" means the roadmap's open pull request at its head; "board design" means the accepted design of that roadmap on the board, the only text of it there is (see Not verifiable).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ControlledPermutationNetworks §5.1 | open head | yes | N02 |
| 1.1 | ControlledPermutationNetworks §5.3 | open head | yes |  |
| 1.1 | ControlledPermutationNetworks §5.7 | open head | yes |  |
| 1.1 | ControlledPermutationNetworks §5.8 | open head | yes |  |
| 1.2 | ControlledPermutationNetworks §2.3 | open head | yes |  |
| 1.2 | ControlledPermutationNetworks §6.1 | open head | yes |  |
| 1.2 | ControlledPermutationNetworks §6.2 | open head | yes |  |
| 1.2 | ControlledPermutationNetworks §7.2 | open head | yes |  |
| 1.2 | ControlledPermutationNetworks §7.3 | open head | yes |  |
| 1.3 | ControlledPermutationNetworks §1.1 | open head | yes |  |
| 1.3 | ControlledPermutationNetworks §1.3 | open head | yes |  |
| 1.3 | ControlledPermutationNetworks §1.4 | open head | yes |  |
| 1.3 | ControlledPermutationNetworks §6.1 | open head | yes |  |
| 1.3 | ControlledPermutationNetworks §7.4 | open head | yes | N02; needs ∣I∣ ≥ 1, covered apart |
| 1.4 | HyperfiniteLengthCategories §2.5 | board design | yes | clauses read |
| 1.4 | HyperfiniteLengthCategories §3.6 | board design | yes (subject and heading) |  |
| 1.4 | HyperfiniteLengthCategoriesPartII §5.14 | board design | yes | clauses read |
| 1.4 | HyperfiniteLengthCategoriesPartVI §4.13 | board design | yes | clauses read |
| 2.5 | HyperfiniteLengthCategories §4.9 | board design | yes (subject and heading) |  |
| 2.5 | HyperfiniteLengthCategories §4.10 | board design | yes (subject and heading) |  |
| 2.5 | HyperfiniteLengthCategories §4.11 | board design | yes (subject and heading) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII §2.6 | board design | yes (subject and heading) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII §2.7 | board design | yes (subject and heading) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.12 | board design | yes | clauses read |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.13 | board design | yes | clauses read |
| 2.6 | HyperfiniteLengthCategoriesPartIII §2.7 | board design | yes | clauses read |
| 2.6 | HyperfiniteLengthCategoriesPartIII §2.8 | board design | yes | clauses read |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.9 | board design | yes (subject and heading) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.12 | board design | yes | clauses read |
| 2.6 | HyperfiniteLengthCategoriesPartIII §4.15 | board design | yes (subject and heading) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII §4.16 | board design | yes (subject and heading) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII §4.17 | board design | yes | clauses read |
| 2.7 | HyperfiniteLengthCategories §3.6 | board design | yes (subject and heading) |  |
| 2.7 | HyperfiniteLengthCategories §3.8 | board design | yes (subject and heading) |  |
| 2.7 | HyperfiniteLengthCategories §4.9 | board design | yes (subject and heading) |  |
| 2.7 | HyperfiniteLengthCategories §4.10 | board design | yes (subject and heading) |  |
| 2.7 | HyperfiniteLengthCategories §4.11 | board design | yes (subject and heading) |  |
| 2.7 | HyperfiniteLengthCategoriesPartII §4.12 | board design | yes | clauses read |
| 2.7 | HyperfiniteLengthCategoriesPartIII §2.7 | board design | yes | clauses read |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | board design | yes (subject and heading) |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII §4.17 | board design | yes | clauses read |
| 2.8 | HyperfiniteLengthCategoriesPartIII §2.8 | board design | yes | clauses read |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.9 | board design | yes (subject and heading) |  |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | board design | yes | clauses read |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.14 | board design | yes (subject and heading) |  |
| 2.8 | HyperfiniteLengthCategoriesPartVI §4.14 | board design | yes | clauses read |
| 2.9 | HyperfiniteLengthCategories §3.6 | board design | yes (subject and heading) |  |
| 2.9 | HyperfiniteLengthCategories §3.8 | board design | yes (subject and heading) |  |
| 2.9 | HyperfiniteLengthCategories §4.9 | board design | yes (subject and heading) |  |
| 2.9 | HyperfiniteLengthCategories §4.10 | board design | yes (subject and heading) |  |
| 2.9 | HyperfiniteLengthCategories §4.11 | board design | yes (subject and heading) |  |
| 2.9 | HyperfiniteLengthCategoriesPartII §3.8 | board design | yes | clauses read |
| 2.9 | HyperfiniteLengthCategoriesPartII §4.12 | board design | yes | clauses read |
| 2.9 | HyperfiniteLengthCategoriesPartIII §4.17 | board design | yes | clauses read |
| 2.9 | HyperfiniteLengthCategoriesPartVI §4.14 | board design | yes | clauses read |
| 3.10 | HyperfiniteLengthCategories §3.6 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategories §3.8 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategories §4.9 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategories §4.10 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategories §4.11 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategoriesPartII §4.12 | board design | yes | clauses read |
| 3.10 | HyperfiniteLengthCategoriesPartIV §1.2 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV §1.3 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV §1.4 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV §2.7 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV §3.9 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategoriesPartIV §3.10 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategoriesPartVI §2.7 | board design | yes | clauses read |
| 3.10 | HyperfiniteLengthCategoriesPartVI §3.10 | board design | yes (subject and heading) |  |
| 3.10 | HyperfiniteLengthCategoriesPartVI §4.13 | board design | yes | clauses read |
| 3.11 | HyperfiniteLengthCategoriesPartII §1.1 | board design | yes | clauses read |
| 3.11 | HyperfiniteLengthCategoriesPartII §2.6 | board design | yes (subject and heading) |  |
| 3.11 | HyperfiniteLengthCategoriesPartII §4.12 | board design | yes | clauses read |
| 3.11 | HyperfiniteLengthCategoriesPartII §4.13 | board design | yes | clauses read |
| 3.11 | HyperfiniteLengthCategoriesPartIV §3.9 | board design | yes (subject and heading) |  |
| 3.11 | HyperfiniteLengthCategoriesPartIV §3.10 | board design | yes (subject and heading) |  |
| 3.11 | HyperfiniteLengthCategoriesPartIV §3.11 | board design | yes (subject and heading) |  |
| 3.11 | HyperfiniteLengthCategoriesPartVI §2.6 | board design | yes | clauses read |
| 3.11 | HyperfiniteLengthCategoriesPartVI §2.7 | board design | yes | clauses read |
| 3.11 | HyperfiniteLengthCategoriesPartVI §3.10 | board design | yes (subject and heading) |  |
| 3.11 | HyperfiniteLengthCategoriesPartVI §4.13 | board design | yes | clauses read |
| 3.12 | ExtractionOfGaussianFlagsPartIV §0.21 | open head | yes |  |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | open head | yes |  |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | open head | yes |  |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | open head | yes | N02 |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.2 | open head | yes | N02 |
| 3.12 | HyperfiniteLengthCategoriesPartII §1.1 | board design | yes | clauses read |
| 3.12 | HyperfiniteLengthCategoriesPartIII §0.21 | board design | yes | clauses read |
| 3.12 | HyperfiniteLengthCategoriesPartIII §2.7 | board design | yes | clauses read |
| 3.12 | HyperfiniteLengthCategoriesPartIII §2.8 | board design | yes | clauses read |
| 3.14 | HyperfiniteLengthCategoriesPartIV §1.4 | board design | yes (subject and heading) |  |
| 3.14 | HyperfiniteLengthCategoriesPartVI §4.12 | board design | yes | clauses read |
| 3.15 | HyperfiniteLengthCategoriesPartII §4.13 | board design | yes | clauses read |
| 3.15 | HyperfiniteLengthCategoriesPartIV §1.4 | board design | yes (subject and heading) |  |
| 3.15 | HyperfiniteLengthCategoriesPartIV §2.7 | board design | yes (subject and heading) |  |
| 3.15 | HyperfiniteLengthCategoriesPartIV §3.9 | board design | yes (subject and heading) |  |
| 3.16 | HyperfiniteLengthCategoriesPartII §4.12 | board design | yes | clauses read |
| 3.16 | HyperfiniteLengthCategoriesPartII §4.13 | board design | yes | clauses read |
| 3.16 | HyperfiniteLengthCategoriesPartIII §4.17 | board design | yes | clauses read |
| 3.16 | HyperfiniteLengthCategoriesPartIV §1.4 | board design | yes (subject and heading) |  |
| 3.16 | HyperfiniteLengthCategoriesPartVI §4.12 | board design | yes | clauses read |
| 3.17 | HyperfiniteLengthCategoriesPartII §4.12 | board design | yes | clauses read |
| 3.17 | HyperfiniteLengthCategoriesPartII §5.14 | board design | yes | clauses read |
| 3.18 | HyperfiniteLengthCategoriesPartII §1.1 | board design | yes | clauses read |
| 3.19 | HyperfiniteLengthCategoriesPartVI §4.12 | board design | yes | clauses read |
| 3.20 | ExtractionOfGaussianFlags §2.7 | open head | yes |  |
| 3.20 | HyperfiniteLengthCategoriesPartII §4.13 | board design | yes | clauses read |
| 3.21 | HyperfiniteLengthCategoriesPartVI §4.14 | board design | yes | clauses read |
| 3.23 | HyperfiniteLengthCategories §3.6 | board design | yes (subject and heading) |  |
| 3.23 | HyperfiniteLengthCategories §3.8 | board design | yes (subject and heading) |  |
| 3.23 | HyperfiniteLengthCategoriesPartVI §4.13 | board design | yes | clauses read |
| 4.24 | ExtractionOfGaussianFlags §1.2 | open head | yes |  |
| 4.24 | StandardDistributions §1.10 | main | yes |  |
| RandomMatrices §2.7 (added unit) | RandomMatrices §0.1 | main | yes | product extensions |
| RandomMatrices §2.7 (added unit) | RandomMatrices §2.5 | main | yes | the replacement for independent coordinates |
| RandomMatrices §2.7 (added unit) | MartingaleCentralLimitTheorem §1.1 | main | yes | on main; it cites RandomMatrices nowhere, so no cycle |

The addition: RandomMatrices is on main; its Layer 2 ends at `### 2.6`, so `### 2.7` is the next free id, in the form of the last unit, with a needs line and Checks as that layer writes them; the README of RandomMatrices has "§2.7" only after the source keys T and V; its `Suggested.lean` states headline theorems only and has none for §2.5, so no declaration is owed. Neither pinned library states the unit (`TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` is for product measures), nor does a roadmap on main or open.

Dependency check (output): `depcheck: 169 roadmaps, 960 edges, 0 problem(s)`.

Section check (output): `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (#8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3); ExtractionOfGaussianFlags (#9330 at 33b19a5)` and `sections: 0 finding(s) against feeef11a0d72`.

Ownership: ControlledPermutationNetworks §7.4 is the fixed sequence on D ∪ I and names 1.3 as its form inside a larger set; ExtractionOfGaussianFlagsPartIV §4.12 is another instance of its §0.21 (cut arrays of one object, another smallness) and not the wall; ExtractionOfGaussianFlagsPartVI cites 21 sections of this roadmap, all present under the cited ids. No declaration of `Suggested.lean` has the fully qualified name of a declaration of a readable roadmap.

Policy: the pull request changes only the package's folder and the addition; no machine path, pull-request number, `gap:` token or "must provide" line in the README, the Lean file, the unit or the manifest.

Source independence: 12 passages compared with 4 sources (OAI26lib lines 59, 89, 101–103, 185 of Dither/Rank.lean and the docstrings of taylor and heat in Taylor.lean; OAI26TSF lines 17673–17703, 18321–18325, 18537–18571, 18993–19009; OAI26BSD lines 8563–8582; Cha06 lines 56–67), none shared beyond formulas; largest share OAI26lib, 24 of 32 locators; contents compared with OAI26lib (a Lean library, which has files and imports and no table of contents: the four layers are its three folders and one file, each section merges one to three files, and the order is the one the needs lines force) and with OAI26TSF §13.2 (its subsections 13.2.2, 13.2.6, 13.2.7, 13.2.9 meet Layers 1, 3, 2, 4, not in order): independent.

Research link: the layers are the tools of the proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), which that preprint and OAI26BSD (OpenAI 2026) use for Tate–Shafarevich finiteness and for elliptic L-functions; 4.24 is one step of a Lindeberg replacement in the sense of Chatterjee 2006. README Summary and the three texts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection, whose files Lookup/Local, Dither/Rank, Lab/Wall and Taylor (read) carry 1.3, 2.7(b), 3.12 and 4.24. Field: combinatorics, lattice theory, probability. No cited author matches the pull request's author. Fit: serves ExtractionOfGaussianFlagsPartVI; 1.3, 2.7(d), 4.24 stated on Mathlib carriers.

## Not verifiable

- The sections cited of HyperfiniteLengthCategories and its Parts II, III, IV and VI (91 of the 116 citations). These five roadmaps are earlier in the merge order but are neither on main nor in an open pull request nor packaged; each exists as an accepted design on the board. Every cited id exists in those designs with the cited subject, and the clauses the routes name were read there (Part II §§1.1(b), 3.8(e), 4.11–4.13, 5.14(f); Part III §§0.21, 2.8, 3.12, 4.17(e); Part VI §§2.5(c), 2.6(b)–(c), 2.7(c), 4.12–4.14). A design's ids can still move when it is packaged. The section check does not read these citations at all while no roadmap of those names exists; the dependency check does read the five edges.
- The library files not opened: 26 of the 41 cited (Lookup/{Factors, Bisect, Partition, Sequence, Line, Compile, H} and 19 files of Lab/). The declaration names and the sentence "files with no sorry and no axiom" were verified on the 15 files read only (Taylor; Lookup/{Local, Rep, Activate}; all six of Dither/; Lab/{Wall, Cable, Cost, Projector, Bay}).
- The statements of Layers 1.4, 2 at a scale and 3 are true as far as their routes go from the cited supplier clauses; they cannot be elaborated at the pins.
- Whether the two preprints' running page numbers agree with a later edition: the edition of 19 December 2026 at commit 25d68c0 was read.

## Source issues

- none

## For the human reviewers

- **Licence.** `short_menu` has the quantifier structure and binder names (e, r, s, σ, w, x, u) of small_menu in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Lookup/Local.lean; `hingeSq_expansion` and `hingeSq_heat_step` those of taylor and heat in XTR/Taylor.lean. The manifest records the repository as Apache-2.0.
- **Not tested.** Five suppliers on the needs lines (HyperfiniteLengthCategories and Parts II, III, IV, VI) exist only as accepted designs on the board; their section ids were checked against those designs, not against packaged or merged text.
- 2.5(b) and 2.7(d), over an ordered field and a division ring, are the roadmap's own general forms: the library proves the forms at a scale, and no refereed source states either. 2.7(d) is the form `Suggested.lean` states.
- The four layers take the library's folders Lookup, Dither, Lab and its file Taylor.lean, as the filed text (board issue 42167) fixes them; whether a formal library's folder layout counts as a source's arrangement is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "140b77191845cf807686d7bcd216b85cc7ba8db0", "job": "RT-ExtractionOfGaussianFlagsPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
