# Review of SU2ModuleCategoriesAndFullCentreRealization (pull request #6919 at 629c310)
**Verdict:** needs changes

**Summary.** Changes are still needed: the one finding of the previous review stands. §§3.1 and 3.2 take the general comparison of α-induction with full-centre coefficients, and the general count of simple modules with its spectral multiplicities, from FullCentresAndModularInvariants §§2.3–2.4, and that roadmap's open head still ends at §2.2. The corrections this head made (the conclusion of §0.2, the [KR] locator, the supplier contracts, the two needs lines) are correct. One small correction is carried over and there is one format note; nothing new is left for a human beyond the merge order of the three open suppliers.

## R01 (P1) — §§3.1 and 3.2 consume FullCentresAndModularInvariants §§2.3 and 2.4, which do not exist

Layer 3 rests on two general theorems: that `dim Hom(α⁺(U_i), α⁻(U_j))` is the full-centre coefficient `M_A(i,j)` (§3.1, lines 311–323), and that the number of simple modules is `Tr(M_A)` with the multiplicity of the fusion character labelled a equal to `M_A(a,a)` (§3.2, lines 341–346). Both are cited as supplied: on the needs lines (330 and 360), in the supplier contracts ("Section 2.3 supplies the general alpha-induction/full-centre comparison … §2.4 the general simple-module count", lines 467–469) and in the scope section, which itself says "FullCentresAndModularInvariants §§2.3–2.4 must supply the general coefficient and spectral comparisons" (line 416). I read that roadmap again at the head of its open pull request: its sections are 0.1, 0.2, 1.1, 1.2, 2.1, 2.2, and none states either theorem. This head changes nothing in those passages. An implementer of §3.1 or §3.2 therefore has no statement to use: no hypotheses, no index convention, no owner.

The smallest change is the one given before. Since the supplier is itself still a pull request, state the two theorems in this roadmap, each in a section of its own in Layer 3 (new ids, for instance 3.5 and 3.6, so that no published number moves), for a modular tensor category over ℂ and a simple trace-nondegenerate algebra A, with a sentence saying that each belongs to Layer 2 of FullCentresAndModularInvariants; have §§3.1–3.2 cite those sections; and delete the paragraph at line 416. The sources already cited carry both: [FRS1] Proposition 5.7 with (5.64)–(5.65) and [FFRS] (A.3) for the first; [FRS1] Theorem 5.18 and Theorem 5.20(iv) with Remark 5.21(ii) for the second. The statements must fix left or right modules, which of α⁺ and α⁻ comes first, and the dual on the second index. If instead the two sections are added to FullCentresAndModularInvariants in its own pull request, the citations here become true as they stand once that head has them.

## C01 — `VertexCategory` serves no statement of `Suggested.lean`

`Suggested.lean` is unchanged at this head. Its one theorem uses `fused`, `chainAdjacency` and `tadpoleAdjacency`; `VertexCategory` (line 21) appears in no statement, so it tests nothing. It would stay if a theorem of §0.3 were stated on it (for instance the equivalence of its ℂ-linear endofunctors with matrices of vector spaces); otherwise the README's sentence naming `Discrete I ⥤ FGModuleCat ℂ` already carries it.

## N01 — The new needs line of §0.1 cites a section that holds no label or height convention

Line 75 cites SU2ModularInvariantClassification §§0.1–0.2 "for the label and height conventions". The labels, the height and S, T are in that roadmap's Conventions and its §0.1; its §0.2 defines physical invariants and the commutant, which §0.1 here does not use. Citing §0.1 alone would say what is used (the source paragraph at line 85 likewise).

## Previous findings

- R01 — not repaired: "Consume … the general modular-category comparison from FullCentresAndModularInvariants §2.3" (line 311); the supplier's head still ends at §2.2. Raised again as R01.
- C01 — repaired: "The conclusion is that A is, up to relabelling of its index type, the adjacency matrix of the chain A_(h−1); of D_r with h = 2r−2 and r ≥ 4; of E6, E7 or E8 …; or of the tadpole T_r with h = 2r+1."
- C02 — repaired: "[KR] §4.2, in the paragraph after (4.6), identifies the diagonal dimensions with Hom(Z(A),U_i ⊠ U_i∨); it quotes that count from [FRS1] Lemma 5.6"; the reference entry agrees.
- C03 — repaired: "§1.3 supplies braided induction; §2.2 supplies Morita witnesses"; a `### From QuantumGroupModularData` entry names §4.3 for §3.2.
- C04 — not repaired: `abbrev VertexCategory (I : Type) := Discrete I ⥤ FGModuleCat.{0} ℂ` is still used by no statement. Carried as C01.
- N01 — repaired: "SU2ModularInvariantClassification §§3.1–3.4" on the needs line of §3.3.
- N02 — repaired, with one remark: the needs line of §0.1 now carries "SU2ModularInvariantClassification §§0.1–0.2 for the label and height conventions" (N01 above).

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SU2ModularInvariantClassification §§0.1–0.2 | yes, open | §0.1 yes; §0.2 no | labels, height n = level + 2, S, T in Conventions and §0.1; §0.2 is the physical-invariant predicate (N01) |
| 0.2 | GraphSpectra §3.2 | yes, main | yes | unchanged citation; as in the review of 15fb727 |
| 0.2 | LineSystemsAndSwitching §§2.2, 2.4 | yes, main | yes | unchanged citation |
| 0.2 | SU2ModularInvariantClassification §3.4 | yes, open | yes | "Exhaustive classification, cardinality and diagonal multiplicities" |
| 3.2 | FullCentresAndModularInvariants §2.4 | no | — | R01 |
| 3.2 | SU2ModularInvariantClassification §§0.1–0.2, 3.4 | yes, open | yes | S, labels, exponent multisets |
| 3.2 | QuantumGroupModularData §4.3 | yes, main | yes | `sMat_ab = sqrt(2/ℓ) sin((a+1)(b+1)π/ℓ)`; now in the contracts |
| 3.3 | FullCentresAndModularInvariants §§0.2, 1.1 | yes, open | yes | left centres, Morita transport |
| 3.3 | SU2ModularInvariantClassification §§3.1–3.4 | yes, open | yes | sections 3.1–3.4 exist under those ids |

Adversarial pass (changed statements):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 conclusion against `fusionGraph_classification` | each disjunct; h = 3; D_4 at h = 6 | prose: A_(h−1); D_r, h = 2r−2, r ≥ 4; E6/7/8 at 12/18/30; T_r, h = 2r+1. Lean: `Fin (h-1)`; `4 ≤ r ∧ h = 2*r-2`; 12, 18, 30; `1 ≤ r ∧ h = 2*r+1` | agree | none |
| 0.2 conclusion, small cases | A_2 and T_1 at h = 3; D_4 at h = 6 | A_2: N_2 = A² − 1 = 0; T_1: N_2 = 1 − 1 = 0; D_4 spectrum ±√3, 0, 0 = 2cos(πm/6), m = 1, 5, 3, 3 | true | none |
| 3.2 [KR] locator | KR §4.2 after (4.6); FRS1 Lemma 5.6 | KR: number of local couplings on U_i = dim Hom(Z(A), U_i × U_i∨), referred to FRS1 Lemma 5.6; FRS1 (5.59): dim Hom_loc(A⊗U_j, U_i∨) = Z_ij | agree | none |
| 3.1–3.2 supplier theorems | FullCentresAndModularInvariants at its open head | headings 0.1, 0.2, 1.1, 1.2, 2.1, 2.2 only | not supplied | R01 |

The rows for the untouched statements stand as in the previous review, of `15fb727`.

- Source locators checked against the text: 2 (KR §4.2 with (4.6), KR line 735; FRS1 Lemma 5.6 with (5.59), FRS1 line 4221).
- Cross-roadmap citations resolved: 9 rows above, 1 not found.
- Dependency check: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`; no upward or cyclic supplier.
- Section check, as run: one cycle line (0.1 → 0.2 → 0.1) and ten unresolved-citation lines; see the line on checks set aside below. The two lines for FullCentresAndModularInvariants §§2.3 and 2.4 are real and are R01.
- `Suggested.lean` is byte-identical to the file at `15fb727`; it elaborates with `sorry` (line 41) as its only warning. The five elaborated types were compared with the README again; nothing lost.
- The pull request's title and description were read against this head: the description itself says the repair is partial and that FullCentres §§2.3–2.4 "remain to integrate"; no sentence is contradicted by the head. No file outside the folder changes.
- Changed supplier contracts: no needs line cites TensorMoritaAndCentres §1.2 any more (the remaining "§§1.2" strings are this roadmap's own sections).

Overlap check: read SU2ModularInvariantClassification, FullCentresAndModularInvariants, TensorMoritaAndCentres (open revision); the A–D–E spectra are owned by SU2ModularInvariantClassification §3.4 and cited; the general α-induction comparison has no owner (R01); nothing else shared.

Source independence: changed passages only; 3 passages compared with 2 sources (KR, FRS1), none shared; the diff adds, removes and reorders no layer, so the arrangement was not compared again (largest share O and EO, 8 of 22 locators each, as in the previous review).

Research link: Layers 0–2 are the classification of module categories over the SU(2) fusion categories of Ostrik (2003) and Etingof–Ostrik (2004); Layer 3 compares it, through Fuchs–Runkel–Schweigert (2002) and Kong–Runkel (2008), with the Cappelli–Itzykson–Zuber classification. Rests on the README's references and the five texts read.

Scope: mainstream mathematics — Ostrik, Transformation Groups 8 (2003); Etingof–Ostrik, Mathematical Research Letters 11 (2004); Fuchs–Runkel–Schweigert, Nuclear Physics B 646 (2002); Kong–Runkel, Advances in Mathematics 219 (2008); venues from the publishers' Crossref records. Authors differ from the pull request's author. Lowest rung: Tau Ceti's Temperley–Lieb category and Perron–Frobenius.

## Not verifiable

- Whether the section check's cycle line disappears once SU2ModularInvariantClassification is on main: that roadmap is only an open pull request, so the check could not be run against a tree that has it.
- The published numbering of [EO] and [O] against the arXiv v1 numbering the README cites (paywalled journal texts), as before.

Automatic checks set aside as false positives: the cycle among the needs of §§0.1 and 0.2 (the new needs line of §0.1 cites sections 0.1–0.2 of SU2ModularInvariantClassification, a roadmap not yet on main, and the check read those numbers as this roadmap's own; it does the same with that roadmap's §4.1 on the needs line of §3.1, which it reports as an undefined section of this roadmap); the unresolved citations of FullCentresAndModularInvariants §§0.2, 1.1, 2.1 and of TensorMoritaAndCentres §§0.3, 1.3, which exist at the heads of those roadmaps' open pull requests, named in the description.

## Source issues

- none

## For the human reviewers

- Three suppliers are open pull requests of the same author (FullCentresAndModularInvariants, SU2ModularInvariantClassification, and a revision of TensorMoritaAndCentres that alone defines the cited §§0.3 and 1.3); the description names all three. The merge order is yours to set.
