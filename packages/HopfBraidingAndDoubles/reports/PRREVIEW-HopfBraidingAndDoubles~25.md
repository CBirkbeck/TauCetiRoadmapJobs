# Review of HopfBraidingAndDoubles (pull request #5469 at 463ed3a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1945 changed lines since `d39b787`. Every added passage was read and every table, formula and inequality in it recomputed (the class, centralizer, socle and rank data of all 51 displayed nonabelian groups by direct enumeration); all of them hold. Two findings remain: the complete table L₉ and the "precisely 33 groups" theorem are still targets whose entries are not all stated (nine further groups of the open slices are exhibited below), and the class-equation order bound, the block decomposition, the simple modules and the S/T model added here are the trivial-cocycle case of statements that QuasiHopfAlgebrasAndTwists §§4.3–4.4 already owns on `main`, with no sentence saying which roadmap owns what. There are two small corrections and two format notes; two questions for the author and three points for the human reviewers.

## R01 (P2) — The complete table L₉ and the "precisely 33" theorem are still targets whose entries are not stated for the slices with five, six or seven classes outside the socle

An implementer cannot state, let alone prove, "every finite G with k(G)≤9 is isomorphic to exactly one entry" (the subsection on the low-class-number input, lines 517–525) or that "precisely the 33 explicitly presented groups" have r ≤ 50 (lines 2047–2050), because the entries of the α = 5, 6, 7 slices are not listed: the text says that "Complete restricted classification statements and exact theorem/table locators from [VL85, VL86] are required inputs" (lines 650–651), and [VL85], [VL86] still carry no theorem, table or page. This head adds four members of those slices and a complete α = 3 statement, which repairs part of the earlier finding, but says itself that the four "are not asserted to be an exhaustive classification of any remaining slice".

They are not exhaustive. By enumeration, each of the following has k ≤ 9, lies in one of the open slices, and appears nowhere in the README (order, k, α, r): the binary octahedral group (48, 8, 6, 56); `C₂³⋊(C₇⋊C₃)` (168, 8, 6, 54); `C₅²⋊(C₃⋊C₄)` (300, 8, 5, 84); `C₅²⋊SL₂(F₃)` (600, 8, 6, 68); `S₃≀C₂` (72, 9, 6, 60); `C₃²⋊C₈` (72, 9, 7, 74); `C₃²⋊SD₁₆` (144, 9, 7, 65); `SL₂(F₅)` (120, 9, 7, 74); `C₇²⋊SL₂(F₃)` (1176, 9, 6, 142). All have r > 50, so the 33-group list itself is not in doubt: the README's entries with r ≤ 50 are exactly the 33 groups of [CGR] Theorem 2, which I matched against the printed list. What is missing is the statement that there are no others. For k ≤ 7 the README's entries number 1, 1, 2, 4, 8, 8, 12; for k = 8 and k = 9 it has 16 and 12.

The smallest change is one of two. Either state the remaining entries of L₉ (the k = 8 and k = 9 groups of the α = 5, 6, 7 slices, each with its presentation, classes and centralizers as the other subtables have them) with the theorem or table numbers of the papers that prove completeness, read at the source. Or state as this roadmap's theorems only what the text supports (the displayed groups have the stated class numbers, centralizers and ranks; the 33 with r ≤ 50 have pairwise inequivalent S; r ≤ 50 implies k ≤ 9), keep "there are no others" and the complete L₉ as a remark citing [CGR] Theorem 2 and its reference 35, and remove the sentences that make them owned targets (lines 517–525, 644–652, 2042–2052 and the closing sentences of the subsections that repeat them).

## R02 (P2) — The class-equation order bound and the finite-group double's blocks, simples and S/T model are stated here and, for every cocycle, in QuasiHopfAlgebrasAndTwists §§4.3–4.4 on `main`, with no statement of ownership

Two roadmaps would each prove the same theorems. In the subsection on the effective rank bound (lines 452–473) this README proves `d_j≤k^(2^(j−1))` from the class equation and deduces finiteness of the groups with r(G) ≤ R. QuasiHopfAlgebrasAndTwists §4.4 on `main` states the same induction and the same bound (`d_j≤k^(2^(j−1))`, "including k=1"), says "At α=1 this is the bound for the ordinary double D(kG) of HopfBraidingAndDoubles §§3.1–3.2. The bound is proved here, for every α", and deduces finiteness of the pairs (G, [α]). The bound is a statement about finite groups with no cocycle in it, so it has two owners word for word. Likewise the block isomorphism `D_std(G) ≃ ∏_a Mat_(K_a)(k[C_G(a)])` with `e(x,g)↦E_(x,y)⊗c` (lines 303–311), the simple modules `V_(a,ρ)`, the identity `F_i(x,y)=Tr(y|V_i[x])`, the operators σ and τ with `S⁴=1`, `(ST)³=S²` (lines 356–388) and the comparison with the inverse monodromy trace divided by |G| (lines 410–419) are, over ℂ, the case of trivial cocycle of QuasiHopfAlgebrasAndTwists §4.3 (`e(x,g)↦u(x,g)E_(x,y)⊗v_c`, the same σ, τ and trace comparison, with `u=b=1`). This README's scope section says only that "General quasi-Hopf twisting and quasi-R-matrices belong to QuasiHopfAlgebrasAndTwists".

QuasiHopfAlgebrasAndTwists consumes this roadmap (its §§4.2–4.4 need §§1.1, 1.2, 2.2, 3.1–3.2 here), so this roadmap cannot cite it without a cycle; the single direction of supply puts the cocycle-free statements here. The smallest change: a paragraph in "Scope and ownership" saying that this roadmap owns the class-equation order bound and the untwisted block decomposition, simple modules, pair-function model and S/T comparison (over any field for the blocks; with the exact order of T and the factorization through `SL₂(ℤ/mℤ)`, which §4.3 there does not state), and that QuasiHopfAlgebrasAndTwists §§4.3–4.4 are their extensions to a nontrivial 3-cocycle, which specialize to these at the trivial one. A later revision of QuasiHopfAlgebrasAndTwists can then cite the bound instead of proving it again.

## C01 — Sentences written before the complete α = 3 statement now contradict it

The subsection "Complete bounded α=3 statement and classification inputs" (lines 1301–1347) states a classification by ten groups, using the solvable-socle cases of [VLsocle86] Theorem 3 and the Corollary of [VLproperties86] with the comparison of its printed M₉ to the concrete M(9). Elsewhere the text still says the opposite: "precise interpretation of the remaining printed group label stays an obligation before this source can supply a complete L₉ interface" (lines 1577–1578), the heading "Corollary scope and unresolved group-name comparison" (line 1597), "the listed constructions cannot be consumed as an exhaustive α=3 theorem" (lines 1685–1686), and "Full classification-name comparisons remain obligations" in the References (line 2216). A reader cannot tell whether completeness for α = 3 is claimed. Say in each place what the α = 3 subsection says: the unrestricted list of Theorem 3 is not used; its cases (a), (c), (d) under solvable socle and the Corollary are.

## C02 — The description does not say how this change is ordered against the other open revision of the same README

Another open pull request by the same author ("Specify native Lie representation tensor and restriction comparisons") changes `TauCetiRoadmap/HopfBraidingAndDoubles/README.md` and its head conflicts with this one. One is rebased on the other before either merges; the description would say which.

## N01 — Some sentences still describe the state of the work, and two end in mid-air

"the still unclassified α≥5 slices" (line 632), "remain open" (line 1695), "not completed Lean proofs" and its variants (lines 980, 1145, 1357, 1520, 1666, 1835), "retain their full scope" (several closings); and the paragraphs at lines 1981 and 2039 end with a semicolon where a clause was cut ("remain roadmap targets;", "These are derived proof targets;").

## N02 — Run-together numerals remain in the subsections on PSL₂ and A₇

"At q9", "order7", "order60, k5", "sum to60", "are±1 … and1 in characteristic2", "partitions of7", "a5-cycle", "a4-cycle", "length3" (lines 696–836).

## Questions for the author

- The text asserts that the proof of [VLsocle86] Theorem 3 on printed p. 91 has a centralizer bound that fails for an element of order 8 of M(9), and that the theorem's printed list omits that group (lines 1681–1691). On the README's side the mathematics is right: in the stated model x = [off(ξ,1),1] has order 8 and centralizer C₈, the group has k = 8, α = 3, order 720, and 720 is none of 6h, 120h, 4h (h odd), 120, 24, 8. I could not read the article, so I could not confirm what its statement and proof print. Is the list quoted from the printed statement, and is the solvable-socle part of the proof (the part the α = 3 statement now relies on) independent of the step that fails? Is a correction published?
- The complete α = 3 statement (ten groups) agrees with everything I could compute: all ten have the stated invariants, and no group I enumerated in the other slices has α = 3. I did not verify exhaustiveness for k = 8, 9 independently of [VLsocle86] and [VLproperties86], which I could not read. Were the locators into both (printed pp. 87–95 and 27–30) and into [Landauer] (printed pp. 3, 50) read from the pages' own numbers?

## Previous findings

- R01 — partly repaired: four members of the open slices (lines 527–618) and the complete α = 3 statement (lines 1299–1347) are added; the α = 5, 6, 7 slices still have no list of members and no locator (lines 644–652). R01 above.
- C01 — repaired: the description now reads "partial explicit L₉ inputs" and says that against `main` the change adds the finite-group-double part.
- C02 — repaired: lines 842–849 and 1708–1710 name `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple` and `alternatingGroup.isSimpleGroup` with their hypotheses and keep only the two isomorphisms as targets.
- N01 — mostly repaired ("UNRUN", "F01", "packet", "PDF page" are gone); what remains is N01 above.
- N02 — partly repaired (`×`, `⋊`, `≥` restored); the run-together numerals remain, N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Double `D_std`: R, u, twist, monodromy (lines 244–290) | braiding on v_x⊗w; `S(b_i)a_i`; `R₂₁R` | x·w⊗v_x; u = `Σ d_x t_(x⁻¹)`, v⁻¹ acts by x; Q = `Σ e(sts⁻¹,s)⊗e(s,t)`, inverse map (g, g⁻¹xg) | holds | none |
| `(J⊗J)(R_E)=R₂₁⁻¹` | R_E = `Σ g⊗δ_g` ([EGNO] Example 8.3.9) | `Σ t_g⊗d_(g⁻¹)` on both sides | holds | none |
| σ, τ, `p_B∘p_A=p_(AB)` (lines 380–386) | exponents; τ on F_i | first column `(rr′+st′, tr′+ut′)`; τF_i = (χ(a)/χ(1))F_i; σ ↔ [[0,−1],[1,0]] | holds | none |
| `S_CGR = conj(Tr M)/|G|`, C₃ control (lines 415–421) | G = C₃, i = (1,0), j = (0,1) | Tr M/3 = ζ₃/3; (2.12) gives ζ₃⁻¹/3 | holds | none |
| Order bound `|G|≤R^(2^(R−1))` (lines 452–465) | induction; k = 1 | `d_j ≤ (k−j+1)k^(2^(j−1)−1) ≤ k^(2^(j−1))`; trivial group 1 ≤ 1 | holds; also in QuasiHopfAlgebrasAndTwists §4.4 | R02 |
| Four new members (lines 535–618) | GL₂(F₃), C₂³⋊C₇, S₃×S₃, D₂₄ enumerated | (order, k, r, β, α) = (48,8,56,1,6), (56,8,58,1,6), (36,9,64,2,5), (24,9,86,2,5) | holds | none |
| Slice table (lines 629–642) | each row | β ≤ k−α−1: (5,7):1, (5,8):2, (5,9):3, (6,8):1, (6,9):2, (7,9):1 | holds | none |
| Six PSL₂ tables, A₇ (lines 714–835) | enumerated over F_q, q = 5, 7, 9, 11, 13, 8; A₇ on 7 points | k = 5, 6, 7, 8, 9, 9, 9; r = 22, 32, 44, 58, 74, 74, 74; class sizes and centralizer orders row by row; k(K) = 9 | holds | none |
| α = 1 and nilpotent tables (lines 884–941) | D₂ₕ, C₃²⋊C₂, D₈, Q₈, D₁₆, Q₁₆, SD₁₆ enumerated | r = 8, 16, 28, 44, 64, 88, 116; 22, 22, 46, 46, 46; L = 4 forced by 8 ≥ 20−3L, 16 ≥ 28−3L | holds | none |
| α = 2 table (lines 986–1103) | nine groups enumerated | r = 14, 25, 65, 94, 129, 32, 64, 32, 64; α = 2 each | holds | none |
| α = 3: ten groups (lines 1307–1318) | each enumerated; M(9) in the semilinear model | (order, k, r): (18,9,72), (20,5,22), (36,6,36), (52,7,58), (68,8,88), (24,5,21), (120,7,39), (8,5,22)², (720,8,57); α = 3 each; six with r ≤ 50 | invariants hold; exhaustiveness rests on unread sources | question |
| M(9) relations (lines 1649–1658) | x = [off(ξ,1),1], y = [off(1,1),0] | ord x = 8, y² = 1, yxy = x³, `|⟨x,y⟩|` = 16 = `|C(x⁴)|` with 5 involutions (SD₁₆); x⁻² = a(ξ) | holds | none |
| α = 4 tables, PGL(2,7) (lines 1383–1809) | six groups and PGL₂(F₇) enumerated | r = 56, 44, 49, 76, 32, 100; PGL: order 336, k = 9, α = 4, r = 65; ord N = 8, det N = 5 | holds | none |
| α = 5 constructions (lines 1868–1962) | C_p⋊C₆ (p = 7, 13, 19), SL₂(F₃) | r = 44, 64, 96, 42; tAt⁻¹ = B, tBt⁻¹ = AB; traces 2, 1 | holds | none |
| ℓ(2..5) = 2, 3, 4, 8 and r ≤ 50 ⇒ k ≤ 9 (lines 1994–2032) | inequalities | k ≤ 5: z ≤ 2, g ≤ 8; k ≤ 4: none; bounds 2,3,4,5,5,5,5,6,6 sum 41; 3k+21 ≥ 51 | holds | none |
| The 33 groups of [CGR] Theorem 2 against the head | each printed group located | 8 + 5 + 4 + 4 + 4 + 3 + 2 + 3 = 33; ranks agree except four misprints | all present | R01 |
| Complete L₉ (lines 517–525, 644–652) | nine groups enumerated | (k, α) = (8,6), (8,6), (8,5), (8,6), (9,6), (9,7), (9,7), (9,7), (9,6); none in the README | statement absent | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Finite-group double: exact basis and convention comparisons | HopfologicalAlgebra Layers 1–3 | yes, on main | yes | antipode bijectivity, module monoidality, finite duals |
| Finite-group double: exact basis and convention comparisons | QuantumGroups §8.5 | yes, on main | yes | `TauCeti.FiniteHopfModuleCat`, tensor and duals |
| Actual centralizer-induced modules | NoncommutativeFlatness §0.10 | yes, on main | yes | ring-level Morita with `IsMoritaEquivalent.matrix` |
| Actual centralizer-induced modules | FiniteTensorAndExactModuleCategories §0.1 | yes, on main | yes | k-linear, finite-dimensional refinement of progenerator equivalences |
| Same-carrier trace, twist and fusion comparison | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes, on main | yes | S, `S²`, Verlinde for modular categories |
| Same-carrier trace, twist and fusion comparison | TensorGroupActionsAndEquivariantization §1.2 | yes, on main | yes | stabilizer cocycles; comparison only |

- Source locators checked against the text: [CGR] (2.12)–(2.14), Proposition 1(b) printed p. 10, (2.25) printed p. 12, Theorem 2 printed p. 13, its proof and ℓ values printed p. 14, (3.17) printed p. 19, conclusion printed p. 35 (CGR lines 346–350, 456, 568, 593–602, 615–626, 837, 1531); [PS20] model printed p. 2, notation history printed p. 1, Tables 1–2 printed pp. 4–6, class count printed p. 6 (PS20 lines 28–31, 58–72, 165, 215–218, 1131); [VLnil85] Example 1(b) printed p. 212, Theorem 2 and Examples 1–2 printed p. 213 (VLnil85 lines 93–99, 130–145); [EGNO] Proposition 8.3.8 and Example 8.3.9 (EGNO lines 9883–9897). The seeded sample of Layers 0–3 lies in untouched text the change does not affect.
- Library declarations opened at the pin: `ModuleCat.toMatrixModCat`, `MatrixModCat.toModuleCat`, `ModuleCat.matrixEquivalence`, `moritaEquivalenceMatrix`, `IsMoritaEquivalent.matrix` (`Mathlib/RingTheory/Morita/Matrix.lean`); `sum_conjClasses_card_eq_card`; `FDRep.char_orthonormal`; `Representation.ind`; the `IsSemisimpleModule` instance of `Maschke.lean`; `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`; `alternatingGroup.isSimpleGroup`; `TauCeti.card_irreducibleCharacters`, `TauCeti.basisIrreducibleCharacter`, `TauCeti.ClassFunction.basisOfIrreducibleCharacters`, `TauCeti.ClassFunction.le_span_irreducibleCharacters`.
- Cross-roadmap citations resolved: six in the changed sections, all to roadmaps on `main` (table above).
- Record against the merge base: no layer or item removed, retitled or renumbered; 1945 insertions, no deletion; `Suggested.lean` and `metadata.toml` unchanged; nothing changed outside the folder.
- Dependency check: `depcheck: 39 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else; its four signatures are unchanged and agree with Layers 1–2.
- Enumeration: the 51 nonabelian groups of the README and nine outside it were built as matrix, affine or permutation groups and their classes, centralizers, minimal normal subgroups, socle and r computed; every README value agrees.
- Downstream use: the statement the change exists for, "precisely the 33 groups have r ≤ 50 and S separates them", 4 clauses: r as a sum of centralizer class numbers → the rank subsection with `TauCeti.card_irreducibleCharacters`; r ≤ 50 ⇒ k ≤ 9 → the rank-reduction subsection; every group with k ≤ 9 is in the table → no provider for α = 5, 6, 7 (R01); S separates the 33 → target citing [CGR], not recomputed.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, NonsymmetricTannakaReconstruction, IsocategoricalFiniteGroups, ExteriorBosonizationTensorCategories, SemisimpleCentralDoubleQuotients, BraidedFusionAndModularData; the class-equation order bound and the block, simple-module and S/T model of the finite-group double are stated here and, for every cocycle, in QuasiHopfAlgebrasAndTwists §§4.3–4.4 (R02: owner of the cocycle-free statements is this roadmap, its supplier); BraidedFusionAndModularData owns the general Verlinde formula (cited here); NonsymmetricTannakaReconstruction owns general Yetter–Drinfeld modules (cited here); the three open roadmaps consume Layers 0–3 and state none of the added objects; no roadmap states a classification of finite groups by class number.

Source independence: changed passages only; 7 passages compared with 4 sources ([CGR], [PS20], [VLnil85], [EGNO]), none shared beyond formulas; the largest share of the added locators is into [VLsocle86], which could not be read, as [VLproperties86] and [Landauer] could not, so the passages resting on them were not compared; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The added sections compute the modular data of the Drinfeld double of a finite group and the low-rank list of Coste–Gannon–Ruelle (2000), within the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 and Theorem 2 as read.

Scope: mainstream mathematics — Coste–Gannon–Ruelle, Nucl. Phys. B 581 (2000) 679–717 (journal reference on its arXiv record) states the S/T formulas and the 33-group theorem; Etingof–Gelaki–Nikshych–Ostrik, AMS 2015 (imprint read) the double; Vera López, Rend. Sem. Mat. Univ. Padova 73 (1985) and Rev. R. Acad. Cienc. 80 (1986) (journal records read) the class-number classifications.

## Not verifiable

- [VLsocle86], [VLproperties86]: only the bibliographic records could be read; the article files are on a host I may not read from. Theorems 1–4 and the Corollary were not checked at their locators; every table derived from them was recomputed.
- [Landauer] (PhD thesis, California Institute of Technology, 1973): the link is to a host I may not read from; its page and table locators were not checked; the table was recomputed.
- [VL85], [VL86] (Israel J. Math. 51 and 56): paywalled; the README gives no locator into them (R01).
- The misprint the References attribute to the printed p. 213 summary of [VLnil85] could not be confirmed: the formula is illegible in the text I had.
- That S separates the 33 groups ([CGR], remark after Theorem 2) was read at the source and not recomputed.

## Source issues

- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the dihedral group of order 18 has 43 primaries; it should be 44, by its own formula (m²+7)/2 at m = 9; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says Z₂×S₃ has 44 primaries; it should be 32, the product 4·8; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the Frobenius group of order 21 has 32 primaries; it should be 25, the sum 5+7+7+3+3 of its formula (2.25); affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says PSL(2,7) has 35 primaries; it should be 32, the sum 6+5+3+4+7+7 of its formula (2.25); affects nothing.

## For the human reviewers

- Placement: about 1500 of the README's 2264 lines now classify finite groups with at most nine conjugacy classes, inside a roadmap on Hopf doubles. No roadmap owns that classification; whether it stays here or becomes a roadmap of its own is yours to decide.
- Licence: [VLsocle86] and [VLproperties86] are linked on a digital-library host whose status I could not classify, and [Landauer] is an unpublished 1973 thesis on its institution's repository; none of the three was read.
- Not tested: the README (lines 1681–1691) asserts an error in the published proof of [VLsocle86] Theorem 3 and an omission from its list, and builds its α = 3 statement around it; the source could not be read to confirm either.
