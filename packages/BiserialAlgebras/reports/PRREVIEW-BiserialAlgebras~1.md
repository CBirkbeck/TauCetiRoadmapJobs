# Review of BiserialAlgebras (pull request #3435 at 0810995)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: Layer 4.1 asks for enumeration algorithms as a target, which a roadmap may not plan. No stated theorem, Check or worked example was found false: every value recomputed agrees, the Lean file elaborates with `sorry` as its only warning, and the supply direction is sound. There are five small corrections (two locators, two Lean declarations that ask an implementer for nothing, one ambiguous condition) and four format notes, none blocking. Two questions to the author and five points for the human reviewers are listed; fourteen cited texts could not be read legally and are listed as not verifiable.

## R01 (P2) — Layer 4.1 sets the construction of enumeration algorithms as a target

In 4.1 (README line 142) the text reads: "Provide algorithms on a finite bound-quiver presentation to construct the string quotient, enumerate strings of bounded dimension, and enumerate primitive band words up to bounded dimension. Polynomial parameters remain part of the output over arbitrary fields." This is a request for executable procedures with a specified output. A roadmap states mathematics, so an implementer cannot tell what theorem would discharge this sentence.

The mathematics behind it is already present or one sentence away. The string quotient is the algebra `A/L` of 2.2. What the classification and Layer 6.1 need is a finiteness statement, which 6.1 already uses ("At fixed total dimension there are finitely many relevant string words, primitive band words and band sizes").

The smallest repair is to replace the two sentences by that theorem: for a finite bound quiver with admissible special-biserial ideal and each `d`, the set of strings of length less than `d` and the set of primitive band words of length at most `d`, up to the equivalences of 3.1, are finite; over an arbitrary field the band modules of dimension `d` on a given band are indexed by the pairs `(f, r)` with `length(b)·r·degree(f) = d`. The finite enumeration of admissible triples in 4.2 is acceptable as it stands, since it is the finiteness of the index set of a direct sum.

## C01 — The locator `[S18, §§1.2, 3.1]` in 2.1 points at sections that do not hold the definitions

In the sources line of 2.1 (README line 85), Schroll's survey is cited by "§§1.2, 3.1". The arXiv v3 text named in the references has a §1.1 and no §1.2, and its §3.1 is the construction of the graph of a gentle algebra. The definitions that 2.1 uses are Definition 1.2 (special biserial), Definition 1.4 (biserial) and Theorem 1.5 (special biserial implies biserial), all in §1.1, and Definition 3.1 (gentle), in the opening of §3 before §3.1. Citing those four items by number would make the locator exact.

## C02 — In Layer 10 item 2, biseriality of dihedral blocks is Corollary 3 of [ES20], not Theorem 8.1

The sources of the dihedral item (README line 282) are "[E90, the dihedral-type classification]; [ES20, §8 and Theorem 8.1]". In the arXiv text of [ES20], Theorem 8.1 says that a block with dihedral defect groups in characteristic two is an algebra of strict dihedral type. The statement the item needs is Corollary 3 of the introduction (an algebra of generalized dihedral type over an algebraically closed field is biserial), joined to Theorem 8.1 by Theorem 2 (strict dihedral type implies generalized dihedral type). Adding "Theorem 2 and Corollary 3" to the locator gives the reader the chain.

## C03 — `isUniserial_submodule` is a proved API lemma in a file of headline targets

`Suggested.lean` line 56 proves that a submodule of a uniserial module is uniserial; its docstring calls it an "elementary API check". It is one of the uniserial-module facts 0.1 lists and is not a headline, so as a target it asks an implementer for nothing. If it is kept as a sanity check that `IsUniserial` behaves under `Submodule`, stating it as a proved `example` would mark it as such; otherwise it belongs to the README's list in 0.1.

## C04 — `isTame_of_special` follows in one line from two other targets of the same file

`isTame_of_special` (line 280) is obtained from `isTame_of_isBiserial` and `isBiserial_of_special` together with the library's `TauCeti.IsAdmissibleIdeal.finiteDimensional_quotient`; this was elaborated on a copy of the file (`have := hI.1.finiteDimensional_quotient; exact isTame_of_isBiserial k _ (isBiserial_of_special k Q I hI)`). As an acceptance test it therefore adds nothing to the other two, although in the README the logical order is the reverse (6.1 feeds 6.2). Its docstring would do well to say that it is the Layer 6.1 milestone on which the proof of `isTame_of_isBiserial` rests, so that nobody discharges it by the one-line corollary.

## C05 — "Consecutive inverse letters satisfy the opposite condition" in 11.1 can be read as a nonzero-composite condition

In 11.1 (README line 295) consecutive direct letters must have zero composite, and consecutive inverse letters "satisfy the opposite condition". Read as the negation, this is wrong: for `A = 𝕜[x]/(x²)` the complex `A → A → A` with both differentials `x` is the word `x x`, and read backwards it is `x⁻¹ x⁻¹`, whose underlying paths still compose to `x² = 0`. What is meant is the same zero-composite condition for the underlying paths taken in the reversed order; saying so removes the ambiguity.

## N01 — Import header of `Suggested.lean`

The file opens with `module` and five `Mathlib.<submodule>` imports (lines 1–7) instead of the single line `import Mathlib` followed by the three `TauCeti.*` modules.

## N02 — README and Lean names

Of the 31 declarations of `Suggested.lean` only `IsTame` is named in the README, so a reader of a layer cannot tell which of its statements has a formal counterpart. Naming each stated theorem at its place (for instance `isNakayama_quotient_iff` in 1.2, `isBiserial_iff_bisected` in 5.1) would tie the two files together.

## N03 — Two sentences of wording

In 1.1 (line 51), "This stronger decomposition theorem is not needed to make the finite classification conditional on a general pure-semisimplicity theorem" is hard to parse; presumably: the finite classification does not depend on the decomposition of arbitrary modules. In the supplier contracts (line 366), "Neither unpublished sibling roadmaps nor private drafts are dependencies" describes the writing process and could go.

## N04 — ZigzagPreprojective is cited without a layer

In 7.2 and its Needs line the Brauer lines are "supplied by the ZigzagPreprojective roadmap" with no section; Layers 1–2 of that roadmap (strict zigzag algebras, bases and traces) are where the type-A algebras are.

## Questions for the author

- Layer 6.2 states the transfer theorem ([CB95, Theorem B]) and Geiß's theorem, and its Needs line says that "the general tame–wild dichotomy is not a prerequisite assigned to another roadmap". Do the published proofs of these two theorems avoid Drozd's tame–wild theorem? If they pass through "a degeneration of a wild algebra is wild", the dichotomy is an input that no layer here and no roadmap states. Neither [CB95] nor [G95] could be read (both behind a paywall), and the restatements in [Schr, Theorems 15.47 and 15.49] give no proof.
- Layer 5.2 states both directions: every admissible ideal containing the relations `(a − d_ax)x` gives a biserial algebra, and every basic biserial algebra arises so. The second direction and the three conditions on `d_ax` agree with [Schr, Theorem 7.3 and the text before it]; the first is not stated there. Is it part of [VFCB98, Corollary 3] as cited? The article could not be read.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 presentations, uniserial API | CB25 §§1.4, 1.5, 1.11; arrow `a : i → j` | Notes' contents list has these sections; `a = e_j a e_i`, so `Ae_i` spanned by paths from `i`, as README says | agrees | none |
| 0.2 tame families; `IsTame` | rep-finite A; zero ring; d = 0; finite field | r = 0 and E lists all classes; no `ρ` for d ≥ 1 over zero ring; d = 0 has no indecomposable; trivial over finite 𝕜, theorems assume `IsAlgClosed` | agrees | none |
| 1.1 serial classification | (3,2,1) line; (3,2) cycle; ℤ/p³; EG71 Thm 1.2 | Σcᵢ = 6; Σcᵢ = 5, Kupisch inequalities 2 ≥ 2, 3 ≥ 1 hold; 3 classes; EG71 line 131 states arbitrary modules | agrees | none |
| 1.2 Kupisch data | line n = 3; cycle n = 1 | cₙ = 1 and cᵢ₊₁ ≥ cᵢ − 1 from rad Pᵢ a quotient of Pᵢ₊₁; n = 1 gives 𝕜[x]/(x^c), c ≥ 2 | agrees | none |
| 1.3 symmetric iff L ≡ 1 mod n | n = 1, L = m+1; CB25 line 2088 | Brauer star relation `x^m·x = 0` gives 𝕜[x]/(x^(m+1)); notes: `KQ/KQ₊^(k+1)` symmetric iff n divides k | agrees | none |
| 1.3 scalar extension | EG71 Theorem 4.1 | EG71 line 336: A/Rad A separable, K algebraically closed, serial iff K⊗A serial | agrees | none |
| 2.1 definitions | 𝕜[x]/(x²), 𝕜[x]/(x³), 1→2←3 | x² gentle; x³ not quadratic so not gentle; left projectives of 1→2←3 uniserial, `e₂A` has two branches | agrees | C01 |
| 2.2 binomial-socle reduction | 𝕜⟨x,y⟩/(x²,y²,xy−yx); ABL11 §1 | killing xy gives 𝕜⟨x,y⟩/(x²,y²,xy,yx), radical square zero; ABL11 lines 120–129 state A/S string | agrees | none |
| 3.1 strings, bands | Kronecker band, f = t²+1, r = 1; CB18 Thm 1.1 | dimension 2·1·2 = 4; f* = t²(t⁻²+1) = f; CB18 line 178: inverse word twists V by t ↦ t⁻¹ | agrees | none |
| 3.2 relations | CB18 Defs 4.1, 4.3, Lemmas 4.2–4.6, §§6–7 | C′, C″, C♯, C♭, C±, F± as in CB18 lines 382–428, 561–587; finite-dimensional equality is Lemma 4.2 | agrees | none |
| 3.3 reconstruction | CB18 Thms 9.1, 9.2, Lemma 10.2 | 9.1 computes F on sums; 9.2 gives θ with F(θ) iso; 10.2 is the realization lemma (lines 729–760, 824) | agrees | none |
| 4.1 classification | field arbitrary; algorithm sentence | CB18 line 20: any field; README line 142 asks for algorithms | algorithm target | R01 |
| 4.2 Hom description | 𝕜[x]/(x^N) lengths r, s; Kronecker S₁, S₂ into regular R; ℝ, (t²+1)², (t²+1)³ | min(r,s) admissible intervals; S₁: arrows leaving do not lift, 0; S₂: dim R₂ = Hom(P₂,R); 2·min(2,3) = 4 | agrees; Kr91 unread | none |
| 5.1 bisected presentations; `isBiserial_iff_bisected` | derive (p,q) from relations of 5.2 | q(a) = π(a − d_ax): q(a)p(x) = 0; q onto rad/rad² iff det[[1,−φ],[−ψ,1]] ≠ 0 iff φψ ≠ 1 | consistent with 5.2 | none |
| 5.2 presentation by relations | Schr Thm 7.3 | good iff σ(a) = τ(x); d_ax·x good, last arrow ≠ a, φψ ≠ 1: Schr lines 6845–6872 | existence direction agrees | question |
| 6.1 special biserial tame; `isTame_of_special` | band with Jordan block of size r | family `b ⊗ 𝕜[t]^r` with matrix J_r(t) polynomial; λ = 0 excluded; follows from two other targets | agrees | C04 |
| 6.2 transfer and `isTame_of_isBiserial` | Schr Thms 15.47, 15.49, 15.51 | 15.49: irreducible X, tame A_x₀, dense open U with A_x ≅ A; 15.51 biserial deform to special biserial | agrees; CB95 unread | question |
| 7.1 Brauer graph algebra | one edge (1,1); (2,1); loop at one vertex | 𝕜[x]/(x²) by convention; x²·x = 0 gives 𝕜[x]/(x³); loop gives 𝕜⟨α,β⟩/(α²,β²,αβ−βα), dim 4 | agrees with S18 §2.4 | none |
| 7.2 reconstruction, finite type | S15 Thm 1.1; S18 Thm 1.8, Cor 2.9 | all three state algebraically closed field; Cor 2.9: finite type iff Brauer tree | agrees | none |
| 8 trivial extension, cuts | A = 𝕜; 𝕜(1→2→3); 𝕜[x]/(x²) | T(𝕜) = 𝕜[x]/(x²); 4 graph vertices, 3 edges, dim 2·6 = 12 = 3·4; T dim 4 = loop algebra above | agrees with S18 Thms 3.3, 3.7, 3.13 | none |
| 9.1 clannish presentation | loop ε, arrow 1→2; shift μ ∉ {0,1} | basis e₁, e₂, ε, a, aε: dim 5; (x+μ)² = x+μ has constant μ(μ−1) ≠ 0, roots −μ, 1−μ | agrees with BTCB24 lines 32–42, 105 | none |
| 10 item 2 dihedral blocks | ES20 Thm 2, Cor 3, Thm 8.1 | Thm 8.1: strict dihedral type; Thm 2: strict ⊂ generalized; Cor 3: generalized ⇒ biserial | agrees; locator incomplete | C02 |
| 10 item 3 dihedral group algebra | r = 2, 3; q = 2^(r−2) | basis count 1 + 2(2q−1) + 1 = 4q = 2^r; r = 3 gives 8; q = 1 gives xy = yx | agrees | none |
| 11.1 homotopy words | 𝕜[x]/(x²), word x x and its inverse | right multiplication by `p = e_j p e_i` maps `Ae_j → Ae_i`; x·x = 0 both ways | agrees with BD17 Thm 6.11 | C05 |
| 11.2 whole Dᵇ | simple of 𝕜[x]/(x²); BD17 Thms 6.12, 6.20 | resolution ⋯ → A → A with differential x, unbounded; 6.20: infinite strings exist iff a special cycle iff gl.dim = ∞ | agrees | none |
| 11.3 derived tameness | BDF09 Def 1.1, Thm 2.7 | rational algebra 𝕜[t, f⁻¹], Im d ⊆ J·P, specialization at (t−λ)^m with f(λ) ≠ 0; Thm 2.7; line 406 credits [PS91] | agrees | none |
| `exists_projective_radical_quotient`, `isRepresentationFinite_of_isNakayama` | ℤ/p³; zero ring | P = R, n = 1, 2, 3 ≤ length 3; zero ring has no indecomposable, skeleton empty | agrees with 1.1 | none |
| `exists_uniserial_internalSum` | M = 0 | empty index family is internal | agrees with EG71 Thm 1.2 | none |
| `exists_elementary_presentation` | A = 0; non-closed field | n = 0, empty quiver, zero path algebra; library theorem needs `IsAlgClosed`, this one does not | new generality | none |
| `isNakayama_quotient_iff` | empty quiver; 1→2←3 | both sides vacuous; in-degree 2 at vertex 2 and right serial fails | agrees with CB25 Prop (1) | none |
| `HasUniqueContinuation`, gentle predicates | product order at the pin | `ofArrow b * ofArrow a` is the path a then b (library: later factor first), nonzero in 𝕜Q | not vacuous | none |
| `isBiserial_of_special` | local 𝕜⟨x,y⟩/(x²,y²,xy−yx) | rad = Ax + Ay, each uniserial of length 2, intersection the socle (simple) | agrees | none |
| `isUniserial_submodule` | proved in file | closes by the map-comparison proof given | padding | C03 |

- Source locators checked against the text: 51, in EG71, CB25, CB18, S18, S15, BD17, BDF09, BTCB24, Schr, ABL11, ES20.
- Library declarations opened at the pins: 17 (`TauCeti.IsAdmissibleIdeal` and `finiteDimensional_quotient`, `TauCeti.IsRepresentationFinite`, `TauCeti.pathAlgebra` product convention, `ofPath`, `vertexIdempotent`, `pathAlgebraBasis`, `TauCeti.IsBasic` and `isBasic_def`, `IsBasic.exists_surjective_pathAlgebra_isAdmissibleIdeal_ker`, `Submodule.relComp`, `mem_relComp`, `LinearMap.graph_relComp_graph`, `TauCeti.exists_isProjectiveCover`, `TauCeti.QuiverRep`, `Module.equiv_directSum_of_isTorsion`, `Module.jacobson`).
- Neither pinned library has uniserial, serial, biserial, tame, string, gentle or Brauer graph predicates (searched by object); nothing in `Suggested.lean` restates a library declaration.
- Cross-roadmap citations resolved on main: 5 (QuiverRepresentations Layer 3; ArtinAlgebras Layer 0, §1.5, §7.1; ModularCharactersAndBlocks Layers 4, 6, 7 and its scope sentence excluding cyclic defect; StablePeriodicCurved §8.2; ZigzagPreprojective).
- Dependency check output: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Elaboration of `Suggested.lean`: ten `sorry` warnings, no error, no `set_option`, no sorry'd definition. `#check` types compared with the README: every declaration carries the binders its statement needs.
- One-tactic probes on a copy: `isTame_of_special` closes from two other targets (C04); `simp`/`aesop` with unfolding do not close `isStringPresentation_of_isGentle`, `isRepresentationFinite_of_isNakayama`, `isTame_of_isBiserial`, `isBiserial_of_special`.
- Pull request text read against the head: title and description agree with it (new roadmap, 2 files, ten `sorry`, suppliers as stated); no correction.

Overlap check: read QuiverRepresentations, ZigzagPreprojective, ArtinAlgebras (main and their open revisions), SpeciesAndHereditaryArtinianRings, StratifiedAlgebras; nothing shared. `TauCeti.IsRepresentationFinite` is consumed from Tau Ceti as ArtinAlgebras §6.1 does; truncated-polynomial modules stay with StablePeriodicCurved §8.2 and zigzag algebras with ZigzagPreprojective, both cited as comparisons.

Source independence: 17 passages compared with 11 sources, none shared beyond formulas and hypothesis lists; largest share CB18 and BR87, 5 of 66 locators each; contents compared with CB18: independent (its twelve sections meet only the three subsections of Layer 3, in the order the definitions force); BR87 could not be read.

Research link: The targets are Nakayama's theorem in Eisenbud–Griffith's form (1971), the string and band classification (Butler–Ringel 1987, Crawley-Boevey 2018), biserial structure and tameness (Vila-Freyer–Crawley-Boevey 1998, Crawley-Boevey 1995), Brauer graph and gentle algebras (Schroll 2015) and derived classification (Bekkert–Merklen 2003, Burban–Drozd 2017); rests on the README's references and the texts read.

## Not verifiable

- [Kr91] (4.2): the publisher page is behind a paywall and the repository link is on a host whose status could not be settled; the admissible-triple definitions and the theorem on pp. 189–193 were not read.
- [WW85], [BR87], [SW83] (2.1, 4.1, 6.1, 7.2): paywalled; only their restatements in S18 (Theorems 1.3, 1.5) and CB18 were read.
- [VFCB98] Main Theorem and Corollary 3 (5.1, 5.2): paywalled; compared with the restatement in Schr §7.
- [CB95] Theorem B and [G95] (0.2, 6.2): paywalled; compared with Schr Theorems 15.47, 15.49, 15.51.
- [BM03], [PS91] (8, 11): paywalled; the attribution of derived tameness to [PS91] is confirmed by BDF09.
- [H21] Theorems 5.50 and 6.10 (9.2): the only link is on a page that is not the author's; BTCB24 Remark 2.5 confirms that the thesis treats the polynomial x² − x.
- [F06] (1.2, 1.3): the link is on a page that is not the author's; not read. The symmetric criterion was checked against CB25 instead.
- [Zim], [E90], [D66], [J69], [Ku68], [R75], [CB88], [CB89], [CB89M], [GR92] (Layers 3, 9, 10): no legal copy reached.

Automatic checks set aside as false positives: the report that six declarations of the bound-quiver section lost the binder for finite arrow types; the elaborated type of each one carries that binder.

## Source issues

- **Misprint** in BD17 at Theorem 6.20, item 2, p. 50 of arXiv v1: the source says the complexes in question do not belong to the right-bounded homotopy category in which they were just placed; it should be the bounded homotopy category of projectives; affects nothing.

## For the human reviewers

- Licence: the link for [F06] (Farnsteiner's notes, cited in 1.2 and 1.3) is in another mathematician's directory on the Bielefeld server, not on the author's page; the text was not read for this review.
- Licence: the link for [H21] (Hansper's thesis, 9.2) is on the supervisor's page, and the second link for [Kr91] is a university repository whose status could not be settled.
- Scope: [CB25] and [Schr] are unpublished lecture notes and an online atlas; each locator into them stands beside a published source ([EG71], [CB95], [VFCB98]).
- Scope: the arbitrary-field form of the homomorphism description in 4.2 is the roadmap's own deduction, as README line 160 says; the cited article is stated over an algebraically closed field and no refereed source for the general form is named.
- Not tested: [BR87], which ties for the largest share of locators (5 of 66), could not be read; wording and arrangement were compared with [CB18], which has the same share.
