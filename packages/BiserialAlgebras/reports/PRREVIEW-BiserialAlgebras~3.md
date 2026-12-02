# Review of BiserialAlgebras (pull request #3435 at ec17938)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 85 lines changed since `0810995`, and no finding remains. The one earlier finding (algorithms as a target in Layer 4.1) is repaired by a finiteness statement, and the new Layer 6.2 (socle quotients of self-injective algebras) and the explicit deduction in Layer 5.2 were recomputed and agree with the texts read. There is one small correction and no format note, neither blocking; one question to the author about the dihedral-block tameness route. The humans who approve should note that the head withdraws the general biserial tameness theorem from the roadmap's scope.

## C01 — In 6.2, Layer 2.2 alone does not give that `A/soc A` is a string algebra

In 6.2 (README line 214): "For a symmetric special biserial algebra, Layer 2.2 shows that A/soc A is a string algebra." Layer 2.2 divides by the ideal `L` spanned by the socle paths of the nonuniserial projective-injectives only, and `soc A` is larger whenever a projective is uniserial: for `A = 𝕜[x]/(x³)` there is no binomial relation, so `L = 0` and `A/L = A`, while `soc A = (x²)` and `A/soc A = 𝕜[x]/(x²)`. The statement itself is true ([ES20, §2] records it for self-injective special biserial algebras), so a reader following the pointer finds a different quotient, not a false result.

One more clause repairs it: `A/soc A` is the quotient of the string algebra `A/L` of Layer 2.2 by the maximal nonzero paths of the uniserial projectives, which is again monomial (after deleting an arrow that becomes zero, as for `𝕜[x]/(x²) → 𝕜`).

## Questions for the author

- Layer 10 item 2 proves tameness of dihedral blocks from "the same presentations", by the socle-quotient criterion of 6.2. In [ES20] the condition "tame" is part of the definition of strict dihedral type (condition (1) of §8, p. 22), and Theorem 8.1 is deduced from Erdmann's earlier theorem on blocks. Does the derivation of the presentations in [E90] use tameness of the block (for instance through the tameness of the group algebra of the defect group) as an input? If it does, that input needs a named source or layer, since the socle-quotient argument would then come after it. [E90] could not be read (behind a paywall).

## Previous findings

- R01 — repaired: "For its string quotient and each d ∈ ℕ, prove finiteness of the set of strings of length less than d and of the set of primitive band words of length at most d" (4.1, line 150).
- C01 — repaired: "[S18, Definitions 1.2, 1.4 and 3.1, Theorem 1.5]" (2.1, line 91); all four items read at these numbers in the arXiv text.
- C02 — repaired: "for blocks with at least two simple modules, [ES20, Theorem 8.1, Theorem 2 and Corollary 3] give the chain strict dihedral type ⇒ generalized dihedral type ⇒ biserial" (Layer 10, line 292).
- C03 — repaired: the submodule statement is now a proved `example` marked "Sanity check" (`Suggested.lean` line 51).
- C04 — repaired: `isTame_of_isBiserial` is no longer in the file, and the docstring of `isTame_of_special` reads "Layer 6.1: construct tame families directly from the string/band classification".
- C05 — repaired: "for consecutive inverse letters, the underlying paths composed in reversed traversal order also have zero composite" (11.1, line 305).
- N01 — repaired: the single line `import Mathlib` followed by three `TauCeti.*` modules.
- N02 — repaired: each layer that has formal counterparts now names them (lines 27, 35, 55, 61, 89, 186, 206); every name is declared.
- N03 — repaired: "The finite classification does not depend on the decomposition theorem for arbitrary modules" (line 53); the sentence on drafts is gone.
- N04 — repaired: "ZigzagPreprojective Layers 1–2" with a link to the Layer 1 heading, which exists on main (7.2, lines 240 and 244; scope, line 353).
- Question on the deformation-transfer theorem and the tame–wild dichotomy — no longer applies: Layer 6.2 was replaced by the socle-quotient criterion, and general biserial tameness is placed outside the roadmap (line 351).
- Question on the first direction of 5.2 — answered in the text: line 194 deduces it from Layer 5.1; recomputed below.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.1 finiteness of words and the pairs `(f, r)` | Kronecker, d = 2 and 4; `𝕜[x]/(x²)` | Strings of length < 2: e₁, e₂, a, b; one band `ab⁻¹` of length 2; d = 4 over ℝ: (t²+1, 1) and (t−λ, 2); `𝕜[x]/(x²)`: strings e, x, no band | agrees with 3.1 (2·r·deg f = d) | none |
| 5.2 first direction (line 194) | single arrow; parallel pair a, b with φ, ψ; φ = ψ = 1 | Each arrow has at most one bad predecessor; block [[1, −ψ], [−φ, 1]], determinant 1 − φψ; φ = ψ = 1 gives q(a) = −q(b), excluded | q invertible on J/J²; q(a)p(x) = p((a − dₐₓ)x) = 0 | none |
| 5.1 `isBiserial_iff_bisected` against line 194 | `bad_zero` field | Lean: `q (ofArrow b) * p (ofArrow a) = 0` when `sourceSign b ≠ targetSign a`; README: q(a)p(x) = 0 for bad ax | same convention | none |
| 6.2 nonprojective indecomposables are killed by `soc A` | `𝕜[x]/(x³)`; `𝕜⟨x,y⟩/(x²,y²,xy−yx)`; semisimple A | x² kills 𝕜 and 𝕜[x]/(x²), not A; soc = (xy), quotient radical-square-zero; s·m ≠ 0 gives s·eᵢ·m ≠ 0 with s·eᵢ ∈ soc(Aeᵢ) | agrees; ES20 lines 67–70 | none |
| 6.2 A tame iff `A/soc A` tame | `𝕜[x]/(x²)`; A semisimple; `IsTame` for the zero ring | Quotient 𝕜, both finite type; quotient 0: no algebra map to `Mat_d` for d ≥ 1, vacuous; projectives: finitely many classes | agrees; ES20 line 741 | none |
| 6.2 `A/soc A` is a string algebra | `𝕜[x]/(x³)`; `𝕜D₈` | L = 0 but soc = (x²); quotient 𝕜[x]/(x²). D₈: soc spanned by (xy)², quotient of dimension 7, monomial | true (ES20 line 240); pointer incomplete | C01 |
| 6.1 `isTame_of_special` | statement unchanged; file without `isTame_of_isBiserial` | No other target of the file implies it now; hypothesis carries admissibility, so the quotient is finite-dimensional | agrees with line 206 | none |
| 10 item 2, biseriality chain | ES20 Thm 8.1, Thm 2, Cor 3; lines 108, 138 | Strict dihedral type needs 2 or 3 simples (condition (4)); Thm 2: strict ⇒ generalized; Cor 3: generalized ⇒ biserial | agrees; local blocks treated apart, as README says | none |
| 10 item 2, tameness by socle quotient | ES20 Prop 5.2(i), 6.2(ii), (iii), (v); Example 8.2 | B special biserial; deformed algebra symmetric with the same socle quotient; η² = b(ηγβ)ˢ lies in the socle, so the quotient is independent of b | agrees | question |
| 11.1 inverse letters | `𝕜[x]/(x²)`, word x x read backwards | x⁻¹ x⁻¹: underlying paths in reversed order compose to x² = 0 | agrees | none |
| `example` (uniserial submodule) | elaborated | closes with the proof given, no warning | sanity check | none |

The rows for the statements the change does not touch stand as in the previous review, of `0810995`.

- Source locators checked against the text this round: 13, in ES20 (introduction, §2, Proposition 5.2, Proposition 6.2(ii), (iii), (v), Theorem 2, Corollary 3, Theorem 8.1, Example 8.2) and S18 (Definitions 1.2, 1.4, 3.1, Theorem 1.5).
- Library declarations: none new is cited by the change; `Suggested.lean` lost one theorem (`isTame_of_isBiserial`) and turned one into an `example`; 29 declarations remain, all named in the README.
- Cross-roadmap citations resolved on main: 1 changed (ZigzagPreprojective Layers 1–2, both headings present); no other roadmap, on main or open, states a socle-quotient criterion, a biserial predicate or a tame-family interface (searched by object).
- Dependency check output: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: nine `sorry` warnings, no error, no `set_option`, no sorry'd definition. The six bound-quiver declarations reported as possibly having lost the finite-arrows binder carry it in their elaborated types, as before.
- Pull request text read against the head: the title and description agree with it (new roadmap, two files, nine `sorry`, general biserial tameness and deformation-transfer stated as outside scope, the explicit deduction in 5.2 mentioned); no correction.

Overlap check: read QuiverRepresentations, ZigzagPreprojective, ArtinAlgebras (main and their open revisions), SpeciesAndHereditaryArtinianRings, StratifiedAlgebras; nothing shared.

Source independence: changed passages only; 5 passages compared with 2 sources (ES20, S18), none shared beyond standard names and hypothesis lists; largest share and comparison of contents as in the previous review (CB18 and BR87 tied, contents compared with CB18: independent; BR87 could not be read); the change adds, removes and reorders no layer.

Research link: The targets are Nakayama's theorem in Eisenbud–Griffith's form (1971), the string and band classification (Butler–Ringel 1987, Crawley-Boevey 2018), the structure of biserial algebras (Vila-Freyer–Crawley-Boevey 1998), tameness of special biserial algebras (Wald–Waschbüsch 1985), Brauer graph and gentle algebras (Schroll 2015) and derived classification (Bekkert–Merklen 2003, Burban–Drozd 2017); rests on the README's references and the texts read.

## Not verifiable

- [E90] (Layer 10): behind a paywall; the dihedral presentations and the role of tameness in deriving them were not read (see the question above).
- [VFCB98] Corollary 3 (5.2): behind a paywall; the first direction was checked by computation from Layer 5.1, not against the article.
- [Kr91], [F06], [H21]: the new links are a university library repository, a research group's seminar page and an institutional deposit; none is on a host that could be confirmed as a legal place, so the texts were not read.
- The other texts listed in the previous review ([WW85], [BR87], [SW83], [CB95], [BM03], [PS91], [Zim], [D66], [J69], [Ku68], [R75], [CB88], [CB89], [CB89M], [GR92]) remain unread; the change does not bear on their locators.

## Source issues

- **Error** in ES20 at Theorem 8.1, p. 23 of the arXiv text: the source says every block with dihedral defect groups in characteristic two is of strict dihedral type; it should be restricted to blocks with at least two simple modules, as its condition (4) and its introduction require; affects nothing.

## For the human reviewers

- Scope: this head withdraws the theorem that every biserial algebra is tame ([CB95]) and its Lean target; README line 351 places it, deformation-transfer theorems and the tame–wild dichotomy outside the roadmap. No other roadmap states them.
- Licence: the link for [F06] (1.2, 1.3) is now the Bielefeld representation theory group's seminar page, not a page of the author; the text was not read.
- Licence: [H21] (9.2) now has an institutional DOI at Bielefeld beside the copy on the supervisor's page; [Kr91] has a Paderborn University Library record. Neither host could be classified.
- Scope: [CB25] is unpublished lecture notes; each locator into it stands beside a published source ([EG71]).
- Scope: the arbitrary-field form of the homomorphism description in 4.2 is the roadmap's own deduction, as README line 168 says; the cited article is stated over an algebraically closed field.
- Not tested: [BR87], which ties for the largest share of locators, could not be read; wording and arrangement were compared with [CB18] in the previous review.
