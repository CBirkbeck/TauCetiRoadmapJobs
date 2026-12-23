# Review of HopfBraidingAndDoubles (pull request #5469 at a0ba99f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1963 changed lines since `436aff4`. The previous review's one finding is repaired: the complete table L₉ and "precisely 33 groups" are now literature remarks citing [CGR] Theorem 2 and its reference [35], and the owned targets are the displayed models' invariants, the implication r ≤ 50 ⇒ k ≤ 9 and S-separation on the 33 displayed models. Each of these was recomputed and holds; in particular the S matrices of every same-order pair in the list were computed and are inequivalent. Every added passage was read, the locators into [CGR], [PS20], [VLnil85] and [EGNO] were checked at the text, and the supplier citations and library names were resolved. Accepted, with three small corrections and three format notes, none blocking; three points are left for the human reviewers.

## C01 — [VLnil85] is called unread, but the linked article is readable and its locators hold

The nilpotent subsection says "These unread source inputs are conditional literature descriptions" (lines 948–951), and the reference entry says no discrepancy "is asserted without reading those formulas at the original pages" (lines 2206–2208). The article is open on Numdam at the link the entry gives, and what the README reports is there: on printed p. 212, item (b) of the first of the Examples gives an abelian subgroup of index p for order p³ or p⁴ with the class-number formula; on printed p. 213, Theorem 2, Example 1 with d₄(p) = 2p² − 1 and the two values 2p² − 1, p³ + p² − p, and Example 2 with d₃(2) = 5, d₄(2) = 7, d₅(2) = 11, citing its references [4] (Hall–Senior) and [12] (Rodemich). A reader is told to distrust locators that are correct. The qualifiers "reported", "unread" and "conditional" can be dropped for this one source; they stay accurate for [VLsocle86] and [VLproperties86].

## C02 — Several sentences still state as fact what [VLsocle86] and [VLproperties86] print, while the References say neither was read

The Source limitation says the full text of both is "not independently verified", and the entries call their locators "not directly read original statements". The body nevertheless asserts page-level content without the qualifier: "its one-dimensional eigenvalue and two-dimensional irreducible formulas occur on printed p. 89, with their proof continuing on p. 90" (lines 1010–1012); "Cases (b),(c) and their class-number formula k=h+3 are displayed on printed p. 89" (lines 1070–1071); "Theorem 3(d), printed p. 90, explicitly lists S₅,S₄,D₈,Q₈. The proof on pp. 91-92 identifies the A₅ extension" (lines 1253–1255); "The source explicitly gives C₉ ⋊ C₂" (line 1409); "The primary proof on p. 30 identifies this simple socle" (lines 1688–1689); and the entries' "supply" and "supplies" (lines 2222–2233). A reader cannot tell which of these were checked. I could not read either article (only their bibliographic records are readable to me), so I can confirm none of them. Either mark these sentences as reported, like their neighbours, or read the two articles and drop the hedges throughout.

Two sentences in the same passages are also out of step with the derivations beside them. Line 1796 says the historical description "supplies k and α" for PGL(2,7), but k = 9 and α = 4 are derived on lines 1772–1789 from the eigenratio classification and the determinants. Lines 1661–1668 ask to "Prove this comparison" of the model M(9) with the Corollary's M₉ "when consuming that classification input": that is a target whose hypothesis is a theorem nobody has read, so it cannot yet be stated; as a remark it is fine.

## C03 — The fingerprint record marks all thirteen units `strengthened`, but the statements of §§0.1–3.2 are unchanged

The change touches the Summary (one added sentence), the text after the worked examples, the scope, the supplier contracts and the references; §§0.1, 0.2, 1.1–1.3, 2.1, 2.2, 3.1 and 3.2 and the four layer openings are word for word those of `436aff4`. What must be proved for each of the thirteen units is therefore unchanged, which is the `editorial` kind. The record's stated reason ("the revised finite-model targets … do not inherit completion") concerns the new finite-group sections, and those lie in none of the thirteen units. `strengthened` discards whatever completion is recorded against statements that did not change; the status file shows §1.1 partly done. Would `editorial` be the accurate kind here?

## N01 — The new sections record what was not read and what is no longer asserted

"These unread source inputs" (line 950), "the unread original Properties article; no assertion about a missing definition in that article is made here" (lines 1657–1658), "No omission from, or error in, [VLsocle86, Theorem 3] is asserted here. The exact printed statement and proof of that article must be read before making either claim. No published corrigendum is cited" (lines 1672–1675). The denials answer sentences an earlier text made and this one does not; the Source limitation paragraph under References already says what a reader needs.

## N02 — ASCII and shorthand remain in the α = 3, α = 4 and nonsolvable-socle subsections

`C₂^2`, `a^-1`, `<a,t>`, `h0`, `(t,E)!=(0,1)`, `a=k-β<=8` (lines 1169–1578), `7^2`, `theta^2` (lines 1685, 1713); and "§1's", "§3's", "§1–3's" for Layers 1 and 3 (lines 294, 445), where no section 1 or 3 exists.

## N03 — The finite-group sections carry no ids

The forty-nine added headings are unnumbered, so the roadmaps that build on them (QuasiHopfAlgebrasAndTwists §§4.3–4.4, for instance) can cite them only by title, and the thirteen tracked units do not cover them. Numbering them (as a new layer with a new id, say) would let them be cited and scheduled in parts.

## Previous findings

- R01 (complete L₉ and "precisely 33" as targets without entries): repaired. "This cited classification is not an owned exhaustiveness theorem here: the complete L₉ table and the conclusion that there are no other groups are literature inputs" (lines 487–490); "No complete L₉ table is stated or proved here" (lines 528–529); "does not prove that every finite group with r≤50 occurs in P₃₃" (lines 2044–2045). All thirty-odd mentions of L₉ and of the 33 groups were read; none makes either an owned target.
- C01 (description claimed narration and numerals removed): repaired; the description was rewritten and the phrases the review quoted are gone from the README.
- N01, N02 (state-of-work sentences, run-together numerals): the quoted instances are repaired; what remains is N01 and N02 above.
- The two questions about [VLsocle86] Theorem 3 are answered by retraction: the head no longer asserts an error in or an omission from that theorem.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| S-separation on P₃₃ (lines 2038–2045) | all same-order sets: {C₄, C₂²}, {D₈, Q₈}, {D₁₆, Q₁₆, SD₁₆}, {D₁₈, C₃²⋊C₂}, {C₂×S₃, C₃⋊C₄}; S from (2.12), symmetric and unitary checked | tr S: 2, 4; 6, 2; 6, 2, 4; 2, 2; 4, 2. Diagonal multisets differ in every pair (D₁₈ has −0.2088, C₃²⋊C₂ has not) | holds; orders by [CGR] Prop. 1(c) | none |
| Ranks of P₃₃ (lines 2023–2040) | 13 groups by enumeration; the rest by the tables | S₃ 8, D₁₀ 16, D₈ 22, Q₈ 22, C₂×S₃ 32, C₃⋊C₄ 32, D₁₈ 44, C₃²⋊C₂ 44, D₁₆, Q₁₆, SD₁₆ 46; count 8+6+8+7+4 = 33; maximum 49 | holds | none |
| P₃₃ against the subtables | passing entries counted per subtable | abelian 8, α=1: 4, nilpotent 5, α=2: 4, α=3: 4 new, α=4: 3, α=5: 2, simple 3; total 33 | agrees | none |
| r ≤ 50 ⇒ k ≤ 9 (lines 2001–2018) | counting bound with ℓ = 2, 3, 4, 8 | at most 1, 2, 3, 7 classes with centralizer class number ≤ 2, 3, 4, 5; 2+3+4+4·5+2·6 = 41; k=10: 10+41+0 = 51 | holds | none |
| ℓ(2..5) = 2, 3, 4, 8 (lines 1973–1991) | k ≤ 5 and k ≤ 4; D₈ | 3/4 ≤ (5−z)/(2z) gives z ≤ 2, then g ≤ 2+3g/4, g ≤ 8; k ≤ 4: g ≤ 2+g/2 = 4 < 8; D₈ attains 8 | holds | none |
| Order bound \|G\| ≤ R^(2^(R−1)) (lines 452–465) | trivial G; S₃ | R=1: 1 ≤ 1; S₃: d = (2,3,6), d₂ ≤ 2·2, d₃ ≤ 1·6, 6 ≤ 3⁴ | holds | none |
| Literature remark: four corrected counts (lines 492–505) | [CGR] Theorem 2 at the text | printed (18,43), (12,44), (21,32), (168,35); computed 44, 32, 25 = 5+7+7+3+3, 32 = 6+5+3+4+7+7 | holds; membership unchanged | none |
| M(9) (lines 1603–1654) | class sizes from the centralizer orders | 720/(720, 9, 16, 8, 5, 4, 8, 8) = 1+80+45+90+144+180+90+90 = 720; r = 57; [PS20] 1+(q+1)²/4 = 5 untwisted, q = 3 twisted | holds | none |
| PGL(2,7) (lines 1682–1797) | matrix of 1+2θ; orders | columns (1,2), (5,1); norm 1+4 = 5; d/gcd(d,8) = 6 only for d = 48; sizes 1+48+56+56+28+42+42+42+21 = 336; r = 65 | holds | none |
| Nilpotent exclusion (lines 948–960) | [VLnil85] pp. 212–213 at the text | p odd: p²+p−1 ≥ 11, 2p²−1 ≥ 17; p=2: d₃=5, d₄=7 (16: 7 or 10), d₅=11; 5·2 = 10 > 9 | holds; locators right | C01 |
| Kinds in the fingerprint record | thirteen units at `436aff4` and at the head | units' text identical; hunks at the Summary, after line 241, scope, contracts, references | `strengthened` for unchanged statements | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Finite-group double: exact basis and convention comparisons | HopfologicalAlgebra Layers 1–3 | yes, on main | yes | antipode bijectivity, all-module tensor (§2.1), finite duals |
| Finite-group double: exact basis and convention comparisons | QuantumGroups §8.5 | yes, on main | yes | finite Hopf-module carrier, tensor and duals |
| Actual centralizer-induced modules | NoncommutativeFlatness §0.10 | yes, on main | yes | names `IsMoritaEquivalent.matrix`, progenerators, corners |
| Actual centralizer-induced modules | FiniteTensorAndExactModuleCategories §0.1 | yes, on main | yes | k-linear refinement and finite restriction of progenerator equivalences |
| Same-carrier trace, twist and fusion comparison | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes, on main | yes | S and fusion identities; Verlinde for modular categories |
| Same-carrier trace, twist and fusion comparison | TensorGroupActionsAndEquivariantization §1.2 | yes, on main | yes | stabilizer cocycles; cited for comparison only |
| Scope and ownership | QuasiHopfAlgebrasAndTwists §§4.3–4.4 | yes, on main | yes | consumer, extends to nontrivial 3-cocycles; not a supplier |

- Source locators checked against the text: [CGR] (2.12)–(2.15), (2.25) p. 12, Proposition 1(b),(c) p. 10, Theorem 2 and remark p. 13, ℓ(k) p. 14, (3.17) p. 19, conclusion p. 35, reference [35] p. 38; [PS20] pp. 1–2, Tables 1–2, §3; [VLnil85] pp. 212–213, references [4], [12]; [EGNO] Proposition 8.3.8, Example 8.3.9, printed p. 199. All agree.
- Library declarations opened at the pin: 14 (`ModuleCat.matrixEquivalence`, `MatrixModCat.toModuleCat`, `moritaEquivalenceMatrix`, `IsMoritaEquivalent.matrix`, `sum_conjClasses_card_eq_card`, `FDRep.char_orthonormal`, `Representation.ind`, the Maschke instance, `rank_two_simple` with `4 ≤ Nat.card F`, `alternatingGroup.isSimpleGroup` with `5 ≤ Nat.card α`, `TauCeti.basisIrreducibleCharacter`, `TauCeti.card_irreducibleCharacters`, `TauCeti.ClassFunction.basisOfIrreducibleCharacters`, `TauCeti.ClassFunction.le_span_irreducibleCharacters`); all exist in the files named.
- Cross-roadmap citations resolved: 7 (table above).
- Record against the merge base: no layer or item removed, retitled or renumbered; 49 headings added; `Suggested.lean` and `metadata.toml` (`core = true`) unchanged; nothing changed outside the folder but the pull request's own fingerprint record.
- Dependency check: `depcheck: 103 roadmaps, 447 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 436aff4d66a6`. Citation-sign check: 0 problems.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else; the file is unchanged, so the one-tactic probes of the earlier reviews stand.
- Downstream use: "the 33 displayed models have r ≤ 50 and pairwise inequivalent S; r ≤ 50 forces k ≤ 9", 4 clauses: r as a sum of centralizer class numbers → the rank subsection with `TauCeti.card_irreducibleCharacters`; the models → the subtables with their presentations; S → the subsection on the CGR S/T; r ≤ 50 ⇒ k ≤ 9 → the rank-reduction subsection. No clause without a provider; "there are no others" is a cited remark, not a clause.
- Filed text: none found.
- Pull request text against this head: title and description agree with it (README only; the second repair option; literature remarks; the four counts; ten explicit α = 3 models; the retraction about [VLsocle86] Theorem 3; ownership against QuasiHopfAlgebrasAndTwists; this change ordered before pull request #6892, whose head conflicts with this one).

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, TensorFibreFunctorsAndReconstruction on main and FiniteGroupDoubleSubcategories, SemisimpleCentralDoubleQuotients, HopfCentralQuotients, IsocategoricalFiniteGroups among the open ones; the untwisted finite-group double (blocks, simples, S/T, order of T, order bound) is owned here and extended to every 3-cocycle by QuasiHopfAlgebrasAndTwists §§4.3–4.4; the four open roadmaps cite this one and state none of it again; nothing else shared.

Source independence: changed passages only; 5 passages compared with 4 sources ([CGR] Theorem 2 and its proof, [PS20] pp. 1–2, [VLnil85] p. 213, [EGNO] Example 8.3.9), none shared beyond formulas (the rank reduction is the README's own count, with k ≥ 10 and 51 where [CGR] has k ≥ 13 and 73); the largest share of the added locators is into [VLsocle86], which could not be read, as [VLproperties86] and [Landauer] could not; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The added sections compute the modular data of the Drinfeld double of a finite group and the low-rank list of Coste–Gannon–Ruelle (2000), within the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 and Theorem 2 as read.

Scope: mainstream mathematics — Coste–Gannon–Ruelle, Nucl. Phys. B 581 (2000) 679–717 (journal reference on its arXiv record) states the S/T formulas, the 33-group theorem and S-separation; Etingof–Gelaki–Nikshych–Ostrik, AMS 2015 (imprint read) the double; Vera López, Rend. Sem. Mat. Univ. Padova 73 (1985) (article read) the nilpotent bounds.

## Filed text

Filed text: none found.

## Not verifiable

- [VLsocle86], [VLproperties86]: only the bibliographic records (volume 80 (1–2), pp. 87–95 and 27–30) are readable to me; the linked article files are on a host whose status I could not classify. Theorems 1–4, Lemma 4 and the Corollary were not checked; the README itself now treats them as conditional.
- [Landauer]: the thesis is on its institution's repository, a host I could not classify; printed p. 3 and Table I were not checked. The seven-group table agrees with the class numbers computed in the PSL₂ and A₇ subsections.
- [VL85], [VL86] (Israel J. Math. 51 and 56): paywalled; cited only as the source of the literature remark.
- Tables of the groups not in a same-order set (PSL₂ tables, A₇, α = 2 to 5 families) were not enumerated again at this head; their sums and rank formulas were re-added, and the enumerations of the earlier reviews stand for the unchanged entries.

## Source issues

- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the dihedral group of order 18 has 43 primaries; it should be 44, by its own formula (m²+7)/2 at m = 9; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says Z₂×S₃ has 44 primaries; it should be 32, the product 4·8; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the Frobenius group of order 21 has 32 primaries; it should be 25, the sum 5+7+7+3+3 of its formula (2.25); affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says PSL(2,7) has 35 primaries; it should be 32, the sum 6+5+3+4+7+7 of its formula (2.25); affects nothing.

## For the human reviewers

- Placement: about 1500 of the README's 2280 lines give class, centralizer and rank tables of finite groups with at most nine conjugacy classes, inside a roadmap on Hopf doubles, in sections without ids. Whether they stay here or become a roadmap of their own is yours to decide.
- Licence: [VLsocle86] and [VLproperties86] are linked on a digital-library host whose status I could not classify, and [Landauer] is an unpublished 1973 thesis on its institution's repository; none was read.
- Not tested: the largest share of the added locators is into [VLsocle86]; the README gives page-level descriptions of it and of [VLproperties86] while stating that neither was read (C02). No owned target depends on them.
