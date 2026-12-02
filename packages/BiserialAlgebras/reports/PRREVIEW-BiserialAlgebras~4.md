# Review of BiserialAlgebras (pull request #3435 at af08b38)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** needs changes

**Summary.** Changes are needed: this was an incremental re-review of the 40 lines changed since `ec17938`, and the new proof that a block with dihedral defect group is tame (Layer 10, item 3) rests on a step that no layer states and the cited article does not prove. The separable-extension construction itself was recomputed and is correct, and the earlier small correction on the socle quotient in 6.2 is repaired. There is one finding, one small correction (the pull request's description predates the new argument) and one format note; the humans who approve have three links to classify.

## R01 (P2) — The passage from "summand of an induced family" to "tame" in Layer 10 is stated nowhere as a target and is not proved in the cited source

An implementer of item 3 reaches the sentence "The family step here is the one-parameter summand criterion used in that proposition" (README line 304) and has nothing to prove it from. What the separable extension `R = 𝕜D ⊆ S = B × R` gives is that every indecomposable `S`-module of dimension `d` is a direct summand of a specialization of some induced family `S ⊗_R N`, with `N` one of finitely many families for `𝕜D`. Layer 0.2 defines tameness by families whose specializations *are* the indecomposables, and its list of results (isomorphism, Morita equivalence, quotients, finite type, rational families) contains no statement that turns summands of specializations into such families. That statement is not formal: the generic decomposition of an induced family may only exist over a finite cover of the parameter line.

The source does not supply it either. [BD77, Proposition 2] proves part (1) by noting that every indecomposable is a summand of a restricted family and then referring to its reference [4] for the conclusion (BD77 lines 161–166; the proof of part (2) is "completely analogous", line 176); reference [4] is Drozd's 1977 article on tame and wild matrix problems (BD77 lines 707–708), which is not among the README's references and which I could not read. BD77 also uses another definition of tame (lines 93–103: parameter algebras finitely generated inside the rational function field, and arbitrary finite-dimensional modules over them in place of points). Meanwhile 6.2 says "No deformation-transfer or tame–wild theorem is an input" (line 222) and the scope paragraph places the tame–wild dichotomy outside the roadmap (line 362).

The smallest repair: state the summand criterion as a target with its hypotheses (in Layer 0.2, where the family interface is owned, or in Layer 10), for the definition of Layer 0.2, with a locator into a text that proves it, and add it to the `*Needs:*` line of Layer 10; if its proof goes through the tame–wild theorem, say so in the scope paragraph and in the `*Needs:*` line instead of excluding that theorem. The rest of the paragraph can stand: I checked that `S` is free over `R`, that the second projection splits the inclusion, and that `Σ gc ⊗ bg⁻¹ + (0,1) ⊗ (0,1)` is central with product `(b, 1)`.

## C01 — The pull request's description predates the new dihedral argument and the sources read for it

The description says "The dihedral-block tameness proof uses socle quotients of self-injective algebras and explicit tame families." At this head the block's tameness is first obtained by a defect-group transfer through a separable extension ([BD77], [AKO]), Layer 10 "owns the positive defect-group transfer in the dihedral case" (line 310), the one-simple case is taken from [M22], and items 2 and 3 of Layer 10 have exchanged places; the socle quotients now serve only to build the families. The description also lists Butler–Ringel among the texts that "were unavailable", while the head cites it by page (§3, pp.156–161) with a link to a scan.

Text that would be right: "Tameness of a dihedral-defect block is obtained from that of `𝕜D` by a separable-extension transfer (Bondarenko–Drozd), which Layer 10 owns; the explicit families come from socle quotients", with Butler–Ringel moved to the list of sources checked.

## N01 — The reference entry for [ES20] does not list the items Layer 10 now cites

Layer 10 cites Proposition 5.2(i)–(ii), Examples 8.2–8.4 and Theorem 8.5; the entry (line 420) names only Theorem 2, Corollary 3, Proposition 6.2 and Theorem 8.1.

## Previous findings

- C01 — repaired: "Layer 2.2 kills precisely the summands belonging to nonuniserial projectives in forming A/L … Kill these paths in the string presentation of A/L to obtain A/soc A" (6.2, line 216); recomputed below.
- Question on whether Erdmann's presentations use tameness of the block — answered in the text: item 3 now establishes tameness before the classification (lines 302–306); the new argument is the subject of R01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 6.2 `A/soc A` from the string presentation of `A/L` | `𝕜[x]/(x³)`, `𝕜[x]/(x²)`, `𝕜`, `𝕜⟨x,y⟩/(x²,y²,xy−yx)` | L = 0, kills x²; path x of length one, loop deleted, quotient 𝕜; path e, vertex deleted, quotient 0; L = soc = (xy), nothing further | agrees with line 218 | none |
| 6.2 deleting a socle arrow keeps the ideal monomial and admissible | uniserial `Aeᵢ` of length 2 with arrow a | a ∈ soc A, a two-sided ideal, so ba = 0 and ac = 0 for all arrows; every path through a already lies in I | agrees | none |
| 6.2 the binomial socle paths have length ≥ 2 | nonuniserial `Aeᵢ`, relation p = cq | p an arrow would put an element outside R² in I; excluded by admissibility | agrees | none |
| 10.2 Klein four presentation | q = 1 in the display | 𝕜⟨x,y⟩/(x²,y²,xy−yx), dimension 4q = 4, basis 1, x, y, xy; ideal admissible, so 6.1 applies | agrees | none |
| 10.3 `S = B × R` is a separable extension of `R = 𝕜D` | freeness; splitting; g ↦ gd; left and right action of h, (0,r) | B summand of free 𝕜G over local R; gdc ⊗ bd⁻¹g⁻¹ = g(dcd⁻¹) ⊗ bg⁻¹; hw = wh by reindexing; (0,r) ⊗ (0,1) = (0,1) ⊗ (0,r); product Σ gcg⁻¹ + (0,1) = (b,1) | agrees with BD77 lines 121–126 | none |
| 10.3 tame ascent along the extension | BD77 Prop. 1, Cor. 1, Prop. 2 | Source gives M a summand of Ind Res M; the step to "tame" is referred to its reference [4]; definition of tame differs from 0.2 | step unowned | R01 |
| 10.3 one simple module | M22 Theorem 2.1 and lines 143–145 | Six classes; only (1A), 𝕜D, has a one-column decomposition matrix; Klein four: (1A), (3A), (3K) only | agrees | none |
| 10.3 nonlocal presentations and socle paths | ES20 Examples 8.2–8.4, Theorem 8.5, Prop. 5.2 | η² = b(ηγβ)ˢ with (ηγβ)ˢ = (γβη)ˢ the socle element at vertex 2; Γ, Ω, Λ(r,s,0) special biserial, symmetric (5.2(i), (ii)); 8.5 needs rank K₀ ≥ 2 | agrees | none |
| 2.1, 3.1, 4.1, 6.1 locators into BR87 | scan pages 12–17 | §3 begins p.156; definition p.157; string modules p.160; band modules pp.160–161; classification theorem p.161 | agrees | none |

The rows for the statements the change does not touch stand as in the previous review, of `ec17938`.

- Source locators checked against the text this round: 14, in BD77 (§1 definitions, Propositions 1–3, Corollary 1), ES20 (Proposition 5.2, §8 conditions, Theorem 8.1, Examples 8.2–8.4, Theorem 8.5), M22 (Theorem 2.1, Klein four paragraph), BR87 (§3, pp.156–161) and Erdmann's Numdam article (§1.1(a), pp.173–175).
- Seeded sample in the changed passages: 2.2 (source line), 4.1, 6.1 and 6.2; the BR87 locators agree; the sentence on ABL11 in 2.2 matches what the first review read there (its text was not read again this round).
- Library declarations: the change cites none; `Suggested.lean` is unchanged since `ec17938` (29 declarations, all named in the README).
- Cross-roadmap citations resolved on main: ModularCharactersAndBlocks Layers 4, 6 and 7 exist; Layer 6 is "relative traces, Brauer maps and defect", and its 6.2 states the trace characterization of defect groups that item 3 uses. No other roadmap, on main or open, states a tameness transfer to blocks or a dihedral-defect classification (searched by object).
- Dependency check output: `depcheck: 39 roadmaps, 321 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: nine `sorry` warnings, no error, no `set_option`, no sorry'd definition.
- Pull request text read against the head: one correction (C01).

Overlap check: read QuiverRepresentations, ZigzagPreprojective, ArtinAlgebras (main and their open revisions), SpeciesAndHereditaryArtinianRings, StratifiedAlgebras; nothing shared.

Source independence: changed passages only; 5 passages compared with 5 sources (BD77, ES20, M22, BR87, Erdmann's Numdam article), none shared beyond standard names and the displayed relations; the separable-extension paragraph is the roadmap's own construction, not BD77's wording; largest share as in the previous review (CB18 and BR87 tied); BR87 has three sections, of which the roadmap cites only the third, so no layer maps onto its contents: independent; the change adds, removes and reorders no layer.

Research link: The targets are Nakayama's theorem in Eisenbud–Griffith's form (1971), the string and band classification (Butler–Ringel 1987, Crawley-Boevey 2018), the structure of biserial algebras (Vila-Freyer–Crawley-Boevey 1998), tameness of special biserial algebras (Wald–Waschbüsch 1985), Brauer graph and gentle algebras (Schroll 2015) and derived classification (Bekkert–Merklen 2003, Burban–Drozd 2017); rests on the README's references and the texts read.

## Not verifiable

- [AKO] Part IV, Theorem 5.12(b) and Proposition 5.10 (Layer 10, item 3): the linked manuscript could not be confirmed as an author's own page and was not read; that the theorem gives the transfer in the stated direction, and infinite representation type, is unchecked.
- [E90] introduction, pp.IV, VI, IX–X (Layer 10, item 3): the linked front matter is on a paywalled host; the sentence on the order of tameness and classification was checked only against Erdmann's Numdam article, which is consistent with it.
- Reference [4] of [BD77] (Drozd, 1977), on which the family step of R01 rests: not in the README's references and not read.
- [ABL11] (2.2): the host of the author preprint could not be classified this round; the sentence stands on the first review's reading.
- [VFCB98], [Kr91], [F06], [H21] and the other texts listed in the previous reviews remain unread; the change does not bear on their locators.

## Source issues

- **Gap** in BD77 at Proposition 2, p.28: the source says tameness follows from every indecomposable being a summand of a restricted or induced family, by its reference [4]; it should state that criterion with its hypotheses; affects the proof.
- **Error** in ES20 at Theorem 8.1, p. 23 of the arXiv text: the source says every block with dihedral defect groups in characteristic two is of strict dihedral type; it should be restricted to blocks with at least two simple modules, as its condition (4) and its introduction require; affects nothing.

## For the human reviewers

- Scope: this head withdraws the theorem that every biserial algebra is tame ([CB95]) and its Lean target; README line 362 places it, deformation-transfer theorems and the tame–wild dichotomy outside the roadmap. No other roadmap states them.
- Licence: [AKO] (Layer 10) is cited by page of a manuscript on one co-author's university page (README line 417); the host could not be confirmed and the text was not read.
- Licence: [BR87] now links a scan held by the German National Library (README line 397); it was classified as institutional and read by OCR at pp.156–161.
- Licence: [E90] links the Springer front matter (README line 419), which is on a paywalled host and was not read.
- Licence: the link for [F06] (1.2, 1.3) is the Bielefeld representation theory group's seminar page, not a page of the author; the text was not read.
- Licence: [H21] (9.2) has an institutional DOI at Bielefeld beside the copy on the supervisor's page; [Kr91] has a Paderborn University Library record. Neither host could be classified.
- Scope: [CB25] is unpublished lecture notes; each locator into it stands beside a published source ([EG71]).
- Scope: the arbitrary-field form of the homomorphism description in 4.2 is the roadmap's own deduction, as README line 168 says; the cited article is stated over an algebraically closed field.
