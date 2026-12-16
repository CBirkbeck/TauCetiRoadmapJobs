# Review of DiagrammaticCoherence (pull request #6630 at 4e74d73)

**Verdict:** accepted

**Summary.** An incremental re-review of the 44 lines changed since `1f7347d`: accepted. The one finding of the previous review is repaired: §0.4 now names StableHomotopyKTheory §4.23 as the owner of the symmetric word model and states the comparison of the two bracketing conventions as a target, and the new statements (the induced strict functor S(F), the transported braiding and duals, the comparison isomorphism) are correct on the instances computed. There are two small corrections, neither blocking: the *Needs:* line and the supplier lists do not yet name the new supplier, and the description does not mention it. The question of placement stays with the human reviewers.

## C01 — §0.4 now uses StableHomotopyKTheory §4.23, but its *Needs:* line, the Layer 0 Dependencies and the supplier lists do not name it

The new last paragraph of §0.4 (lines 345–353) states a target whose statement involves the permutative strictification of StableHomotopyKTheory §4.23 and its left-parenthesised evaluation. The *Needs:* line of §0.4 (lines 355–358) lists only Mathlib declarations; the Dependencies paragraph of Layer 0 (lines 374–376), the boundary table of "Scope and ownership" and "Exact supplier contracts" do not mention StableHomotopyKTheory either, so a reader who plans the build from those lists does not see that the comparison waits on that section, while the base theorem and the transports do not. Add "StableHomotopyKTheory §4.23 (for the symmetric comparison only)" to the *Needs:* line and the Layer 0 Dependencies, and one line under the supplier contracts saying what is used of it: the word category of a symmetric monoidal category with left-parenthesised evaluation, and its strong symmetric monoidal evaluation equivalence.

## C02 — The description does not say that §0.4 now cites StableHomotopyKTheory §4.23 and states a comparison with it

The description's bullet reads "**DiagrammaticCoherence §0.4** supplies strictification for arbitrary monoidal categories, independently of its free-presentation and geometric layers." Since it was written, §0.4 gained a supplier (StableHomotopyKTheory §4.23, for the symmetric case), three transport statements and the comparison of the two word models, and the scope paragraph now describes §2.1's word model as a full subcategory of S(P). A sentence that would be right: "§0.4 also states functoriality in strong monoidal functors, the transported braiding and duals, and, for symmetric monoidal categories, the strict monoidal isomorphism with the permutative strictification of StableHomotopyKTheory §4.23, which keeps ownership of the symmetric word model."

## Previous findings

- R01 — repaired: "For symmetric monoidal C, the transported symmetry gives the permutative strictification owned by StableHomotopyKTheory §4.23 … Construct the strict monoidal isomorphism between the two word models"; scope repeats the ownership (lines 345–353, 1380–1381). The *Needs:* omission is C01.
- C01 — repaired: "The free word model of §2.1 is the full subcategory of S(P), for the presented category P, on lists of generating objects; it has the same tensor and structural maps" (lines 1381–1383).
- C02 — repaired: S(F) strict monoidal with `E_D ∘ S(F) ≅ F ∘ E_C`, compatibility with composition, induced braiding with E braided, right (left) rigidity with reversed words of duals (lines 337–343); *Needs:* lists `BraidedCategory`, `Functor.Braided`, `ExactPairing`.
- C03 — repaired: the module docstring now says "Section 0.4 is a supporting strictification result kept in the README … Its signature is statable against the pinned monoidal APIs".
- N01 — repaired: the entry carries "[EGNO]", a link to the publisher's page and printed pages 36 and 39.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4: S(F) is strict monoidal, with `E_D ∘ S(F) ≅ F ∘ E_C` | Words s, t; f : E(s)→E(t); F with tensorator μ | φ_s : E_D(Fs) ≅ F(E_C s) built from μ, ε; S(F)f = φ_s ≫ F f ≫ φ_t⁻¹; S(F)(s++t) = S(F)s ++ S(F)t as lists; φ compatible with χ, so tensorator is identity | True | None |
| §0.4: S(G∘F) and S(G)∘S(F) agree | Word s; f as above | Objects: `map (G∘F) = map G ∘ map F`; φ^{GF}_s = φ^G_{Fs} ≫ G(φ^F_s), so both give `φ^{GF}_s ≫ GF(f) ≫ (φ^{GF}_t)⁻¹` | Equal | None |
| §0.4: braiding on S(C) with E braided | s = [] and t arbitrary; s = [X], t = [Y] | β_(s,t) = `χ.hom ≫ β ≫ χ.inv`; at s = []: `λ⁻¹ ≫ β_(𝟙,E t) ≫ ρ` = id, as strict units require; at [X],[Y]: braiding of X⊗𝟙, Y⊗𝟙 conjugated | True | None |
| §0.4: S(C) rigid, dual of a word the reversed word of duals | [X,Y]; [] | E([Y*,X*]) = Y*⊗(X*⊗𝟙) ≅ (X⊗(Y⊗𝟙))* = E([X,Y])*; unreversed [X*,Y*] gives X*⊗(Y*⊗𝟙), not a dual without a braiding; [] self-dual | True; reversal needed | None |
| §0.4: comparison with StableHomotopyKTheory §4.23 | [], [X], [X,Y]; f : E(s)→E(t) | η_[] = id_𝟙; η_[X] = ρ_X : X⊗𝟙→X; η_[X,Y] : X⊗(Y⊗𝟙)→X⊗Y; `η_s.inv ≫ f ≫ η_t.hom` : L(s)→L(t), types match; identity on words, so tensorator identity | True; isomorphism of categories, not only equivalence | None |
| Scope: §2.1 word model as full subcategory of S(P) | Signature with one object generator a | Lists of generators [a,…,a] closed under ++ and contain []; Hom = Hom_P(E s, E t); [a⊗a] excluded, as it should be | True | None |

The rows of the previous review for the untouched statements of §0.4 stand as in the previous review, of `1f7347d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 | StableHomotopyKTheory §4.23 | yes, on `main` (`TauCetiRoadmap/StableHomotopyKTheory/README.md`, line 1690) | yes: words of objects, concatenation, morphisms between left-parenthesised evaluations, block-permutation symmetry, evaluation a strong symmetric monoidal equivalence | hypothesis symmetric monoidal on both sides; not on the *Needs:* line (C01) |

- Source locators checked against the text: 3 of 3 in the changed reference entry (EGNO Definition 2.8.1, EGNO line 2200; Theorem 2.8.5, line 2231, both before the running head of p. 37 at line 2236; Remark 2.8.7, line 2361, under the running head of p. 39).
- Seeded sample: of the fifteen sampled targets only §0.4 lies in the changed passages; it was checked as above.
- Cross-roadmap citations resolved: 1 (StableHomotopyKTheory §4.23, on `main`, earlier in the merge order; it does not cite this roadmap, and no open pull request drops the id). GrCategoriesAndCrossedModules §1.3 of this pull request still cites §0.4 for what it states.
- Record check: 9 layers at the merge base and at the head; 0 headings removed, 1 added; `Suggested.lean` gained five docstring lines and no declaration.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DiagrammaticCoherence/Suggested.lean`: exit 0, no warning; it declares nothing, so there is nothing to probe for padding and no signature to compare.
- Dependency check output: `depcheck: 37 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No file changed outside the two folders of the pull request.

Overlap check: read KnottedSurfaceMovies, TuraevViroCentreComparison, AnnularKhovanovHomology, GlNLinkHomologyFunctoriality, TanglesLongKnotsAndSatellites (open), KhovanovHomology, Foams, GeometricTopology (main), and by object StableHomotopyKTheory and TemperleyLieb; shared: the word strictification of a symmetric monoidal category, owner StableHomotopyKTheory §4.23, now cited; the strict presented category of a signature, owner TemperleyLieb Layer 2, not restated.

Source independence: changed passages only; 4 passages compared with 1 source (EGNO), none shared: the added statements on S(F), braiding, duals and the bracketing comparison are not in EGNO §2.8, which proves Theorem 2.8.5 through module endofunctors; largest share of the changed locators EGNO, 3 of 3; contents not compared, the diff adds, removes and reorders no layer.

Research link: The six rows are the coherence theorems of Joyal–Street (1991), Freyd–Yetter (1992) and Shum (1994), ending in the Reshetikhin–Turaev functor (1990); §0.4 is Mac Lane's strictness theorem as in Etingof–Gelaki–Nikshych–Ostrik (2015), Theorem 2.8.5, used for the classification of categorical groups. Rests on the README's summary and references and on EGNO §2.8 as read.

## Not verifiable

- May's lecture notes, cited by StableHomotopyKTheory §4.23 for its word model, were not opened: the comparison was checked against that section's own statement.

## Source issues

- none

## For the human reviewers

- **Scope.** §0.4 is a theorem about arbitrary monoidal categories, with no diagram or signature in it, placed in Layer 0 of a roadmap on diagrammatic coherence (`TauCetiRoadmap/DiagrammaticCoherence/README.md`, line 310) because a new roadmap of the same pull request needs it. Whether it lives here is yours to decide.
- **Licence.** EGNO was read in the authors' final version on Etingof's own page, which carries the publisher's notice on redistribution; only locators are cited.
