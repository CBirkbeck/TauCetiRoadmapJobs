# Review of HopfBraidingAndDoubles (pull request #5469 at 36fcc05)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1832 changed lines since `d39b787`. Every added passage was read and every table, formula and inequality in it recomputed; all of them hold, and the two small points of the previous review are repaired. The one finding of the previous review remains in part: the complete classification L₉ and the "precisely 33 groups" theorem are still targets whose statement is absent for the slices with five, six or seven classes outside the socle, and the text now hands those slices to a supplier that does not exist. There are two small corrections and two format notes; two questions for the author and three points for the human reviewers.

## R01 (P2) — The complete table L₉ and the "precisely 33" theorem are still targets without a statement: the slices α = 5, 6, 7 have no list of members, no count and no locator, and are left to an unnamed supplier

An implementer cannot begin the theorem "every finite G with k(G) ≤ 9 is isomorphic to exactly one entry" (lines 517–525), nor the one that "precisely the 33 explicitly presented groups" have r ≤ 50 (lines 1935–1937), because the entries are not all there. The section on the remaining slices says that "The remaining classification supplier must explicitly present all members of these restricted defect-6, defect-7 and defect-8 slices" and that "exact theorem/table locators from [VL85, VL86] are required inputs" (lines 551–558); no roadmap, section or library declaration is that supplier, and [VL85], [VL86] still carry no theorem, table or page. Groups of those slices that the README states nowhere: `GL₂(F₃)` (order 48, k = 8, socle its centre C₂, α = 6), the Frobenius group `C₂³⋊C₇` (order 56, k = 8, α = 6), `S₃×S₃` (k = 9, two minimal normal subgroups, α = 5) and the dihedral group of order 24 (k = 9, socle C₆, α = 5). The text also withdraws completeness for α = 3: the listed constructions "cannot be consumed as an exhaustive α=3 theorem" (lines 1571–1572). So the dependency chain of lines 1944–1946 starts from a table that is neither stated nor located.

What the head does supply is more than the text claims. The eight abelian groups of order at most 7, the five nilpotent groups, and the entries with r ≤ 50 of the α = 1, 2, 3, 4, 5 and simple subtables (4, 4, 4, 3, 2 and 3 of them) are exactly the 33 groups of [CGR] Theorem 2, each now with a presentation, its classes, its centralizers and its rank; I matched them one by one against the printed list. The smallest change is therefore one of two. Either state as this roadmap's theorems what the text supports: that these 33 explicitly presented groups have the stated ranks, all at most 50, and that their S matrices are pairwise inequivalent under relabelling; keep "there are no others" and the complete L₉ as a remark citing [CGR] Theorem 2, and remove the sentences that make them targets or assign them to a supplier (lines 517–525, 551–560, 1929–1938 and the closing sentences of the subsections that repeat them). Or state the α = 5, 6, 7 slices and the α = 3 completeness as theorems a reader can check: the groups, with the theorem or table numbers and printed pages of the papers that prove each case, read at the source.

## C01 — The description's first sentence says the change specifies "complete L₉ inputs", and the head says the opposite

The description opens "Specify finite-group double S/T and trace comparisons, rank-bounded finiteness, and complete L₉ inputs to the restricted CGR classification". The head states that the subtables "do not together assert the complete L₉ classification" and leaves the α ≥ 5 slices unlisted (R01); the later paragraphs of the description say so too. "partial L₉ inputs (abelian, nilpotent, simple, α ≤ 4 and some α = 5 entries)" would be right. The description would also say once that, against `main`, the change adds the whole finite-group-double part of the README (about 1830 lines, 43 headings, nothing removed): "Earlier α=1–5 … constructions … remain intact" reads as if those were already on `main`.

## C02 — Simplicity of PSL₂(F₇) is called an input that is "not a native theorem", but the pinned Mathlib proves it

In the PGL(2,7) subsection (lines 1593–1597) and for the simple subtable (lines 750–752) the text asks to "prove or consume" simplicity "in the existing simple-group interface", which names nothing a reader can open. Mathlib at the pin has `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple` (`Mathlib/LinearAlgebra/Projectivization/PSL/PSL2.lean`): `PSL(2, F)` is simple for a field with at least four elements, which covers q = 5, 7, 8, 9, 11, 13; and `alternatingGroup.isSimpleGroup_five` with the general theorem in `Mathlib/GroupTheory/SpecificGroups/Alternating/Simple.lean` covers A₅, A₆, A₇. Naming these in the two sentences and in the supplier refinements would leave only the isomorphisms A₅ ≅ PSL₂(F₅) and A₆ ≅ PSL₂(F₉) as inputs to prove.

## N01 — The new sections narrate the state of the work

"Native validation … is UNRUN" (ten places, for example lines 560, 595, 1041, 1927), "Full F01 remains OPEN" (line 754), "claimed by this packet" (line 1094), the heading "Case (g), duplicates and independent-review gate" (line 1431), "received independent mathematical source review" (line 1906), "remain open obligations" (lines 1040, 1232, 1707) and "PDF page 14/15" beside the printed page (lines 1715, 1871) describe a review process and a file, not the mathematics; a statement of what is a target says the same timelessly.

## N02 — Run-together numerals and ASCII in the subsections on the simple groups, α = 3 and α = 4

"of orderq+1", "at q5,7,11", "order720", "orders120,24,8,8", "every determinant-one2x2 matrix" (lines 599–617, 1566–1570) lack spaces; and from line 1043 on the text writes `semidirect`, `x` and `>=` where the earlier sections write ⋊, × and ≥.

## Questions for the author

- The text says the proof of [VLsocle86] Theorem 3 on printed p. 91 has a centralizer bound that fails for the element of order 8 of M(9), and that the theorem's list omits that group (lines 1564–1577). The mathematics on the README's side is right: M(9) has k = 8, exactly three classes outside its socle PSL₂(F₉), and order 720, which is none of 6h, 120h, 4h (h odd), 120, 24, 8. I could not read the paper (its host is one I may not read from), so I could not confirm what the theorem and its proof print. Is the list quoted from the printed statement, and is a correction published?
- The locators into [Landauer] (printed p. 3, Table I on printed p. 50, §§2–4) and into [VLproperties86] (Theorem 2 and Corollary, printed pp. 28–30) were not checked for the same reason. Are they read from the pages' own numbers?

## Previous findings

- R01 — partly repaired: the abelian, nilpotent, α = 1 to 4, nonsolvable-socle and some α = 5 entries are now stated with centralizers; the slices α = 5, 6, 7 and the completeness for α = 3 are not (lines 551–560, 1571–1572); R01 above.
- C01 — repaired: lines 490–507 name all four corrected counts with their centralizer types, and line 1937 says "the four corrected counts".
- N01 — repaired: lines 582–583 now read "The proof here does not rely on the thesis's machine computation"; new sentences of the same kind are N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Double `D_std`: product, R, u, twist (lines 244–290) | h = t_g, d_x in `Δᵒᵖ(h)R = RΔ(h)`; `(Δ⊗id)R` | both sides `Σ d_y t_g ⊗ t_{yg}`; `Σ d_a⊗d_{xa⁻¹}t_a`; u = `Σ d_x t_{x⁻¹}`, v⁻¹ acts by x | holds | none |
| Monodromy tensors and inverse index maps (table, lines 269–272) | both rows expanded | Q = `Σ e(sts⁻¹,s)⊗e(s,t)`; Q_rev = `Σ e(t,s⁻¹)⊗e(t⁻¹st,t⁻¹)`; inverses `(g,g⁻¹xg)`, `(x⁻¹g⁻¹x,x⁻¹)` | holds | none |
| `(J⊗J)(R_E) = R₂₁⁻¹` | R_E = `Σ g⊗δ_g` of [EGNO] Example 8.3.9 | `Σ t_g⊗d_{g⁻¹}` = `Σ t_{x⁻¹}⊗d_x` = R₂₁⁻¹ | holds | none |
| Block isomorphism with `Mat(k[C_G(a)])` (lines 303–311) | product of two basis elements | nonzero iff y = x′; coordinate `t_x⁻¹gg′t_{y′}` = cc′; c fixes a | holds | none |
| σ, τ, `p_A` and the SL₂(ℤ) action (lines 377–386) | `p_B∘p_A` on exponents; τ on F_i | first column of AB: `(rr′+st′, tr′+ut′)`; τF_i = (χ(a)/χ(1))F_i | holds | none |
| `S_CGR = conj(Tr M)/|G|`, C₃ control (lines 414–425) | G = C₃, i = (1,0), j = (0,1) | Tr M/3 = ζ₃/3; (2.13) gives ζ₃⁻¹/3 | holds | none |
| Rank bound `|G| ≤ R^(2^(R−1))` (lines 452–465) | induction; k = 1 | `d_j ≤ (k−j+1)k^(2^(j−1)−1) ≤ k^(2^(j−1))`; trivial group 1 ≤ 1 | holds | none |
| Socle bound and slice table (lines 529–548) | each row | α+1 ≤ d ≤ k−1; rows β ≤ k−α−1: (5,7):1, (5,8):2, (5,9):3, (6,8):1, (6,9):2, (7,9):1 | holds | none |
| Six PSL₂ tables (lines 619–707) | class sizes, ranks | sums 60, 168, 360, 660, 1092, 504; r = 22, 32, 44, 58, 74, 74; dihedral k = n/2+3 at n = 2, 4, 6 | holds | none |
| A₇ table and the centralizer K (lines 709–741) | types, splitting, K | 8 even types, only 7-cycles split; sizes sum 2520; k(K) = 7+2 = 9; r = 74 | holds | none |
| α = 1 and nilpotent tables (lines 775–845) | all rows | r = (h²+7)/2: 8, 16, 28, 44, 64, 88, 116; D₈, Q₈: 22; order 16: 46; L = 4 forced | holds | none |
| α = 2 table (lines 889–899, 955, 999) | all rows | (h²+26)/3: 14, 25, 65, 94, 129; 2h²+14: 32, 64; roots {2,4}, {3,9}, {7,11} | holds | none |
| α = 3 table (lines 1205–1215) | all rows | C₃×S₃ 72; (h²+63)/4: 22, 36, 58, 88; S₄ 21; S₅ 39 | holds | none |
| α = 4 table (lines 1245–1445) | all rows | 8h₀²+56; C₂×A₄ 56; D₁₈ 44; (h₀²+124)/5: 49, 76; (h₀²+175)/8: 32, 100; Q₈ matrices satisfy A² = B² = −I, AB = −BA | holds | none |
| M(9) table and r = 57 (lines 1515–1548) | x = [off(ξ,1),1], y = [off(1,1),0] | x² = diag(1,ξ²), yxy = off(1,ξ) = x³; centralizer orders 720, 9, 16, 8, 5, 4, 8, 8 sum to 720 by classes; r = 57 | holds | none |
| PGL(2,7) table and r = 65 (lines 1610–1695) | N, classes | norm(1+2θ) = 5, order 48; sizes sum 336; outside PSL: diag(3,1), diag(6,1), N, N³; r = 65 | holds | none |
| α = 5 constructions (lines 1726–1850) | matrices, rows | tAt⁻¹ = B, tBt⁻¹ = AB, t³ = I; (h²+215)/6: 44, 64, 96; SL₂(F₃) r = 42 | holds | none |
| Bounds ℓ(2..5) = 2, 3, 4, 8 and r ≤ 50 ⇒ k ≤ 9 (lines 1878–1921) | inequalities | k ≤ 5: z ≤ 2, g ≤ 8; k ≤ 4: z ≤ 1.6, none; sorted bounds 2,3,4,5,5,5,5,6,6 sum 41; 3k+21 ≥ 51 | holds | none |
| The 33 groups of [CGR] Theorem 2 against the head | each printed group located in a subtable | 8 + 5 + 4 + 4 + 4 + 3 + 2 + 3 = 33; ranks agree except the four misprints | all present | R01 |
| Complete L₉ (lines 517–525, 551–560) | `GL₂(F₃)`, `C₂³⋊C₇`, `S₃×S₃`, D₂₄ | (k, α) = (8,6), (8,6), (9,5), (9,5); none stated in the README | statement absent | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Finite-group double: exact basis and convention comparisons | HopfologicalAlgebra Layers 1–3 | yes, on main | yes | finite-dimensional antipode, finite duals |
| Finite-group double: exact basis and convention comparisons | QuantumGroups §8.5 | yes, on main | yes | tensor and dual of finite Hopf modules |
| Actual centralizer-induced modules | NoncommutativeFlatness §0.10 | yes, on main | yes | ring-level Morita with `IsMoritaEquivalent.matrix` |
| Actual centralizer-induced modules | FiniteTensorAndExactModuleCategories §0.1 | yes, on main | yes | k-linear, finite-dimensional refinement of progenerator equivalences |
| Same-carrier trace, twist and fusion comparison | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes, on main | yes | S, `S²`, Verlinde for modular categories |
| Same-carrier trace, twist and fusion comparison | TensorGroupActionsAndEquivariantization §1.2 | yes, on main | yes | stabilizer cocycles; used for comparison only |

- Source locators checked against the text: [CGR] (2.12)–(2.14) printed p. 9, Proposition 1(b) printed p. 10, (2.25) printed p. 12, Theorem 2 printed p. 13, its proof printed p. 14, (3.17) printed p. 19, conclusion printed p. 35 (CGR lines 346–350, 456, 568, 593–602, 615–626, 837, 1531); [PS20] definition printed pp. 1–2, Tables 1–2 printed pp. 4–6, class count §3 printed p. 6, Passman reference (PS20 lines 28, 58–72, 151–165, 212–218, 1131); [VLnil85] Theorem 2 and Examples 1–2 printed p. 213 (VLnil85 lines 130–145); [EGNO] Proposition 8.3.8 and Example 8.3.9 printed p. 199 (EGNO lines 9883–9897). The seeded sample of Layers 0–3 lies in untouched text the change does not affect.
- Library declarations opened at the pin: `ModuleCat.toMatrixModCat`, `MatrixModCat.toModuleCat`, `ModuleCat.matrixEquivalence`, `moritaEquivalenceMatrix`, `IsMoritaEquivalent.matrix` (`Mathlib/RingTheory/Morita/Matrix.lean`); `sum_conjClasses_card_eq_card`; `FDRep.char_orthonormal`; `Representation.ind`; `TauCeti.card_irreducibleCharacters`, `TauCeti.basisIrreducibleCharacter`, `TauCeti.ClassFunction.basisOfIrreducibleCharacters`, `TauCeti.ClassFunction.le_span_irreducibleCharacters`; `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`.
- Cross-roadmap citations resolved: six in the changed sections, all to roadmaps on `main` (table above).
- Record against the merge base: no layer or item removed, retitled or renumbered; 1832 insertions, no deletion; `Suggested.lean` unchanged; nothing changed outside the folder.
- Dependency check: `depcheck: 39 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else; its four signatures are unchanged and agree with Layers 1–2 as before.
- The other open pull request touching the folder merges cleanly with this one. Ownership: no roadmap on `main` and no open pull request whose files I had states a classification of finite groups by class number.
- Downstream use: not repeated for the unchanged headline statements of Layers 1–3; the statement the change exists for (the 33-group theorem) has the clause "every group with k ≤ 9" with no provider (R01).

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, NonsymmetricTannakaReconstruction, BraidedFusionAndModularData; QuasiHopfAlgebrasAndTwists owns the twisted double, BraidedFusionAndModularData the general Verlinde formula and modular action (cited here), NonsymmetricTannakaReconstruction the general Yetter–Drinfeld modules (cited here); the ordinary double of a finite group is owned here; nothing else shared.

Source independence: changed passages only; 9 passages compared with 4 sources ([CGR], [PS20], [VLnil85], [EGNO]), none shared; [VLsocle86], [VLproperties86] and [Landauer] could not be read, so the passages resting on them were not compared; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The added sections compute the modular data of the Drinfeld double of a finite group and the low-rank list of Coste–Gannon–Ruelle (2000), on the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 and Theorem 2 as read.

## Not verifiable

- [VLsocle86], [VLproperties86] (A. Vera López, Rev. R. Acad. Cienc. Exactas Fís. Nat. 80 (1986), 87–95 and 27–30): only the bibliographic records could be read; the article files are on a host I may not read from. Theorems 1–4 and the Corollary were not checked at their locators; the tables derived from them were recomputed.
- [Landauer] (PhD thesis, California Institute of Technology, 1973): the link is to the institution's thesis repository, a host I may not read from; page and table locators not checked; the table was recomputed.
- [VL85], [VL86] (Israel J. Math. 51 and 56): paywalled; the README gives no locator into them (R01).
- The misprint the References attribute to the printed p. 213 summary of [VLnil85] could not be confirmed: the formula is illegible in the text I had.

## Source issues

- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the dihedral group of order 18 has 43 primaries; it should be 44, by its own formula (m²+7)/2 at m = 9; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says Z₂×S₃ has 44 primaries; it should be 32, by the product rule 4·8; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the Frobenius group of order 21 has 32 primaries; it should be 25, the sum 5+7+7+3+3 of its formula (2.25); affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says PSL(2,7) has 35 primaries; it should be 32, the sum 6+5+3+4+7+7 of its formula (2.25); affects nothing.

## For the human reviewers

- Scope: about 1400 of the README's 2151 lines now classify finite groups with at most nine conjugacy classes, with centralizers, inside a roadmap on Hopf doubles. No roadmap owns that classification; whether it belongs here or in a roadmap of its own is yours to decide.
- Licence: [VLsocle86] and [VLproperties86] are linked on a digital-library host whose status I could not classify, and [Landauer] is an unpublished 1973 thesis on its institution's repository; none of the three was read.
- Not tested: the README (lines 1564–1577) asserts an error in the proof of [VLsocle86] Theorem 3 and an omission from its list; the source could not be read to confirm it.
