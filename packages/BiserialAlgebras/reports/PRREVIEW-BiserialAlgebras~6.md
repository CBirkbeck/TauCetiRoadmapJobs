# Review of BiserialAlgebras (pull request #3435 at 605a7d6)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 46 lines changed since `af08b38`, and the one finding of the previous review is repaired. Layer 10 no longer derives tameness of a dihedral-defect block from an unowned summand criterion; it now constructs the explicit algebras Λ(r,s,b), Γ(r,s,t), Ω(m₁,m₂,m₃) and gets their families from the socle quotient of 6.2, and I recomputed the loop elimination, the dimensions of Λ(1,1,b), the common socle quotient and the Layer 5 replacement. There is one small correction and one format note, neither blocking; the humans who approve have several links to classify.

## C01 — "These conclusions apply to every displayed algebra" follows two dimension counts that hold only for Λ(1,1,b)

In item 3 of Layer 10 (line 310) the sentence comes directly after "The algebra has dimension ten, and the full socle quotient has dimension eight for every b", so a reader takes "these conclusions" to be the two dimensions. They are particular to Λ(1,1,b): the dimension of Λ(r,s,b) is r + 9s (one loop orbit of length 1 and weight r, one orbit of length 3 and weight s; Proposition 5.2(i) and 6.2(i) of [ES20]), and Ω(1,1,1) has dimension 12.

What is meant is presumably the construction of the preceding paragraph. A sentence that says so would do: "The symmetry, socle-quotient and family constructions above apply to every displayed algebra."

## N01 — The module docstring lists the dihedral group-algebra presentation among constructions "not present at the pins"

In `Suggested.lean` (lines 21, 28–29) the sentence is true of the bound-quiver algebras and of the Brauer tree, which the library does not have. For `𝕜D ≅ 𝕜⟨x,y⟩/(x², y², (xy)ᑫ−(yx)ᑫ)` a reader may take it to mean that a carrier is missing, whereas `DihedralGroup`, `MonoidAlgebra`, `FreeAlgebra` and `RingQuot` are all in the pinned Mathlib. Since the README presents it as an example and not a headline, the docstring would be clearer saying that it is left to the README as an example.

## Previous findings

- R01 — repaired: the transfer is withdrawn. "The construction in item 3 takes the explicit algebra or given Morita equivalence as input" (line 312); block tameness is cited as background only, and the scope paragraph says so (line 366).
- C01 — repaired: the description now reads "Use full socle quotients to construct families for the explicit two- and three-vertex algebras … The defect-group representation-type theorem and dihedral-block recognition provide background", and lists Butler–Ringel §3 among the texts checked.
- N01 — repaired: the entry for [ES20] names "Propositions 5.2(i)–(ii) and 6.2(ii), (iii), (v), Theorem 8.1 with condition (4), Examples 8.2–8.4 and Theorem 8.5" (line 423).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 10.3 relations of Λ, Γ, Ω | ES20 lines 1120–1198 against item 3 | Λ: αβ, βγ, γα zero; αʳ=(βηγ)ˢ; (γβη)ˢ=(ηγβ)ˢ; η²=b(ηγβ)ˢ, in traversal order as the README says | agrees | none |
| 10.3 loop elimination in Λ, r=1 | α=(βηγ)ˢ substituted in αβ and γα | (βηγ)ˢβ = β(ηγβ)ˢ = β(γβη)ˢ = (βγ)… = 0; γ(βηγ)ˢ = (γβη)ˢγ = (ηγβ)ˢγ = …(βγ) = 0 | both follow from βγ=0 and the other cycle relation | none |
| 10.3 Λ(1,1,b): arrows, dimension | b=0 and b≠0 | arrows β, γ, η on two vertices; paths from 1: e₁, β, βη, βηγ; from 2: e₂, γ, η, γβ, ηγ, ηγβ=γβη; βη²=bβγβη=0; total 4+6=10; formula 1·1²+1·3²=10 | agrees | none |
| 10.3 socle quotient of Λ(1,1,b) | b=0 and b≠0 | socle spanned by βηγ and ηγβ; η²=b·ηγβ becomes 0; quotient relations βγ, η², βηγ, γβη, ηγβ for every b; dimension 8 | same monomial presentation for all b | none |
| 10.3 "apply to every displayed algebra" | Λ(2,1,0), Ω(1,1,1) | dimensions 2+9=11 and 3·1·2²=12, not 10 | the sentence's referent is unclear | C01 |
| 10.3 special-biserial conditions, Λ(r,s,0) | all length-two paths at both vertices | vertex 1: αβ, γα zero, αα, γβ survive; vertex 2: βγ, ηη zero, βη, ηγ survive; one continuation each way; Γ with r=1: (βδηγ)ˢβ=β(γβδη)ˢ=0 | agrees with ES20 Prop. 5.2(i) | none |
| 10.3 Layer 5 replacement in Λ, b≠0 | bad pair ηη; s=1 and s≥2 | bisection: σ(α)=τ(α), σ(β)=τ(γ), σ(η)=τ(β), σ(γ)=τ(η); replacement b·γβ(ηγβ)ˢ⁻¹, parallel to η, ends in β≠η; η·replacement=b(ηγβ)ˢ, a good path; length ≥2, so no φψ condition | agrees with 5.2 | none |
| 10.3 symmetrizing form | ES20 lines 566–571, 716–722 | form is 1 on the socle cycle, b on η², 0 on other paths; coefficient of the socle cycle in η² is b | agrees | none |
| 10.3 tameness without a transfer | Λ(r,s,b) symmetric, hence self-injective | A/soc A is a string algebra (6.1 gives families); 6.2 inflates them and adds finitely many projectives; no input outside Layers 0.2, 4, 6 | owned | none |
| Block-theoretic context | ES20 lines 1092–1112, 1217–1222 | strict dihedral type requires tame (condition 1) and two or three simples (condition 4); Theorem 8.5 assumes rank K₀ ≥ 2; kA₄: dim Ω(1,1,1)=12=\|A₄\| | agrees with the README's restriction to at least two simples | none |

The rows for the statements the change does not touch stand as in the previous review, of `af08b38`.

- Source locators checked against the text this round: 9 in ES20 (Propositions 5.2(i)–(ii), 6.2(i)–(iii), (v), §8 conditions (1), (4), Theorem 8.1, Examples 8.2–8.4, Theorem 8.5) and its references [19] and [21], which are the two Erdmann items of the new [E90] entry; arXiv:1107.5099v1 is the Assem–Bustamante–Le Meur article, Colloq. Math. 125 (2011), 83–98.
- Seeded sample: the diff changes no sampled section; it changes the reference entries used by 1.2, 1.3 ([F06]), 2.2 ([ABL11]), 3.1 ([BR87]) and 9.2 ([H21]), links and bibliographic data only.
- Library declarations opened: `DihedralGroup` (Mathlib `GroupTheory/SpecificGroups/Dihedral.lean` line 31), `RingQuot` (Mathlib `Algebra/RingQuot.lean` line 128). The diff changes only the module docstring of `Suggested.lean`; its 29 declarations are unchanged.
- Cross-roadmap citations: ModularCharactersAndBlocks Layers 4, 6 and 7, now consumed only by the cyclic-defect target; resolved on main as in the previous review. No citation found nowhere.
- Dependency check output: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: nine `sorry` warnings, no error, no `set_option`, no sorry'd definition.
- Pull request text read against the head: title and description agree with it.

Overlap check: read QuiverRepresentations, ZigzagPreprojective, ArtinAlgebras (main and their open revisions), SpeciesAndHereditaryArtinianRings, StratifiedAlgebras; nothing shared.

Source independence: changed passages only; 4 passages compared with 1 source (ES20: item 3 against Examples 8.2–8.4, Propositions 5.2 and 6.2, and the context paragraph against §8), none shared beyond the displayed relations and standard names; largest share as in the previous review (CB18 and BR87 tied); the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The targets are Nakayama's theorem in Eisenbud–Griffith's form (1971), the string and band classification (Butler–Ringel 1987, Crawley-Boevey 2018), the structure of biserial algebras (Vila-Freyer–Crawley-Boevey 1998), tameness of special biserial algebras (Wald–Waschbüsch 1985), Brauer graph and gentle algebras (Schroll 2015) and derived classification (Bekkert–Merklen 2003, Burban–Drozd 2017); rests on the README's references and the texts read.

## Not verifiable

- [AKO] Part IV, §5.2, Theorem 5.12 (Layer 10, block-theoretic context): the text was not read; that its opening assertion and part (b) give tame infinite type for dihedral and Klein four defect is unchecked. The paragraph is background and no target depends on it.
- [E90] and Erdmann's 1987 article, Theorem 1.4 (same paragraph): behind a paywall; checked only through their restatement in ES20 §8.
- [M22] Theorem 2.1(1A): not read again this round; the sentence agrees with what the previous review read there.
- [ABL11] §1, pp.2–3: the arXiv identifier was confirmed to be this article; the pages were not read again this round.
- [VFCB98], [Kr91], [F06], [H21] and the other texts listed in the previous reviews remain unread; the change alters only their links.

## Source issues

- **Error** in ES20 at Theorem 8.1, p. 23 of the arXiv text: the source says every block with dihedral defect groups in characteristic two is of strict dihedral type; it should be restricted to blocks with at least two simple modules, as its condition (4) requires; affects nothing.

## For the human reviewers

- Scope: the roadmap states neither tameness of general biserial algebras ([CB95]) nor tameness or recognition of dihedral-defect blocks; README line 366 names them as outside or background. No other roadmap states them.
- Licence: [AKO] links a manuscript on one co-author's university page beside the book DOI (README line 420); the text was not read.
- Licence: [BR87] links a Bielefeld University Library deposit and a German National Library scan (README line 401); the scan was read by OCR at pp.156–161 in the previous review.
- Licence: both links for [F06] (README line 398) are pages of the Bielefeld department, not of the author; the text was not read.
- Licence: [H21] links the Bielefeld repository PDF and its institutional DOI (line 414); [Kr91] has a Paderborn University Library record. Neither host could be classified.
- Scope: [CB25] is unpublished lecture notes; each locator into it stands beside a published source ([EG71]).
- Scope: the arbitrary-field form of the homomorphism description in 4.2 is the roadmap's own deduction, as the README says there; the cited article is stated over an algebraically closed field.
