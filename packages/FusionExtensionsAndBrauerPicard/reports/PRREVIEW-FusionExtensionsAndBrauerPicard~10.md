# Review of FusionExtensionsAndBrauerPicard (pull request #6860 at b6fbffa)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 303 changed lines since `0d4dfa0`. The six new sections (0.4, 0.5, 1.3–1.6), the new conventions, the supplier contracts and the five Lean declarations were checked against Davydov–Nikshych (arXiv v1), against the suppliers at the heads the description names, and against the pinned libraries. Changes are needed for one finding: 1.6 derives the normality of the image of ∂ from the Peiffer identity, which does not imply it; the equivariance law of 0.5 does. There are six small corrections and four format notes, none blocking, and one fact is left for the human reviewers.

## R01 (P2) — In 1.6 the normality of the image of ∂ is taken from the Peiffer identity, which does not give it

The route to the map `coker ∂→Aut_br(C')` in 1.6 (lines 328–330) reads "prove image ∂ is killed, and use its normality from the Peiffer identity to obtain coker ∂→Aut_br(C')". An implementer who follows it has the wrong law in hand. Throughout this README the Peiffer identity is the law `_{∂_M}N≃M⊠_C N⊠_C M⁻¹` of 1.5, and that law alone does not make the image normal: take `G=S₃`, `T=⟨(12)⟩` with the trivial `G`-action and `∂` the inclusion. Then `∂(c)·c' = c' = c c' c⁻¹` because `T` is abelian, so the Peiffer identity holds, while the image `⟨(12)⟩` is not normal in `S₃`. Normality is the other axiom: `g ∂_M g⁻¹ = ∂(_g M)` lies in the image. The source has it so ([DN] Definition 3.8, equation (33), and Remark 3.9), and so has the pinned Tau Ceti, where `TauCeti.CrossedModule.boundary_act` is the equivariance and `TauCeti.CrossedModule.act_boundary` is named the Peiffer identity.

The smallest change: in 1.6 write "use its normality, which follows from the equivariance `∂(_g M)=g∂_M g⁻¹` of §0.5". The needs line of 1.6 already lists §0.5.

## C01 — The [DN] locators of the new sections are TeX labels, and their section numbers do not match arXiv v1

A reader holding the arXiv v1 PDF, which is the version the References cite, cannot find "Proposition `AB`" or "Theorem `crmodthm`": the labels exist only in the TeX source, which this review did not read. The section numbers are also off. In the PDF the opening of Section 3 on algebras and modules is unnumbered, so the tensor product of algebras is §3.1, Azumaya algebras §3.2 and the crossed module §3.3 (there is no §3.4); Σ and the comparison of crossed modules are §4.3, and the kernel and cokernel are §4.4. The README has "§§3.3–3.4" in 0.5 (line 188), "§4.2" in 1.5 (line 313), "§4.3" in 1.6 (line 341) and "3.1–3.4 and 4.1–4.3" in the References; the pull request description repeats the last.

By content, the numbered items in the PDF are:

| section | README locator | arXiv v1 PDF |
|---|---|---|
| 0.4 | right and middle associativity; `az`; Proposition `AB`; Azumaya criterion | (16), (17) in §2.8; (27) and Definition 3.5; Proposition 3.4; the paragraph after Definition 3.5 in §3.2 |
| 0.5 | `phi is bim`, the two tensoriality equations; `AB=BA`; `crmodthm` | (28), (29), Lemma 3.6 (30); Proposition 3.7; Theorem 3.10, with the action before it and (36) |
| 1.3 | `BrPic=Autbr theorem`; `big thing`, `Psi` | Theorem 4.1 with (37)–(44); (46)–(48) |
| 1.4 | `trivializable def`; the `aM`, `bM`, `M*X`, `X*M` equations; `Drinfeld's Theorem` | Definition 2.1; (50)–(53), (54), (56); Theorem 4.3 |
| 1.5 | `two inductions`, `eqphi`, `Aut crossed module`, `P iso A`, `imp` | Lemma 4.4, Lemma 4.7, Corollary 4.8, Corollary 4.9, Remark 4.5; Corollary 4.6, all in §4.3 |
| 1.6 | `ker`, `coc`, Proposition `ke` | (61), (62), Proposition 4.10, in §4.4 |

Citing these numbers, as 0.3 already does, lets a reader check each statement. The docstring of `TrivializableOn` in `Suggested.lean` has the same label; it is Definition 2.1.

## C02 — Several needs lines now cover more than the statements use

Section 1.3 is a theorem about an arbitrary finite tensor category, yet its needs line (line 258) lists §0.4, which is about braided categories and one-sided modules. What 1.3 uses is the invertible bimodules and BrPic of 0.1–0.2, read at the finite generality the Conventions set. As written, the comparison `BrPic(C)≅Aut_br(Z(C))` waits behind the α-induction criterion and the Azumaya model. Listing 0.1–0.2 in place of §0.4 would remove that.

The same happens to untouched lines that cite whole layers. "Layer 0" in 1.1 (line 205) and 2.1 (line 361) now includes 0.4–0.5, and "Layers 1–3" in 3.3 (line 432) now includes 1.3–1.6. The fusion targets thereby stand behind the finite Picard sections and their three suppliers. Naming the sections used (0.1–0.2 in 1.1 and 2.1; 1.1–1.2 in 3.3) keeps the old build order.

## C03 — The four theorems of `Suggested.lean` follow from Mathlib's instances, so they ask an implementer for nothing

`trivializableOn_id` closes with `exact ⟨i.rightUnitor, inferInstance⟩`. `TrivializableOn.comp`, `TrivializableOn.inverse` and `trivializableOn_iso_iff` close in two or three lines by composing the given isomorphisms with `Functor.associator`, `Functor.isoWhiskerRight`, `Functor.isoWhiskerLeft` and `e.unitIso`, the monoidality being found by `infer_instance`. This was elaborated on a copy at the pin. The instances are in `Mathlib.CategoryTheory.Monoidal.NaturalTransformation`.

These are the API bullets of 1.4 ("proving identity, product, inverse and independence of representatives"), which the README already carries. If they are kept as sanity checks of the definition, mark them as such. Otherwise the README statement suffices, and `TrivializableOn` stays as the definition a later headline will use.

## C04 — The module docstring of `Suggested.lean` does not name the new headline theorems or what each lacks

The docstring lists 1.1, 2.2, 3.1, 3.2 and 4.1 with their missing carriers. Of the finite theorems it says only that they are "Picard or centre comparison theorems whose carriers must first be built". A reader cannot tell from this which of 1.3–1.5 were considered. None is statable at the pins: `BrPic(C)≅Aut_br(Z(C))` (1.3) and `Pic(C)≅Aut_br(Z(C);C₊)` (1.4) need invertible module and bimodule categories and their balanced products; the comparison of crossed modules and the factorizable `Pic(C)≅Aut_br(C)` (1.5) need those and the group `Aut_br`. One sentence naming the three and these carriers would complete the docstring.

## C05 — The title of [OZ] is the one misprinted in [DN]'s bibliography

The References give "*The Brauer group of a braided tensor category*". The article in Journal of Algebra 202 (1998), 96–128, is "The Brauer group of a braided monoidal category" (Crossref record for DOI 10.1006/jabr.1997.7295). A reader who searches for the README's title finds nothing. Replace "tensor" by "monoidal".

## C06 — The description omits one added supplier and the order against the pull request stacked on this one, and names a supplier head that has moved

- The change adds FiniteTensorAndExactModuleCategories as a supplier (a new subsection of the contracts; needs lines of 0.4 and 1.3). The description names only the other two suppliers. Add, for example: "Finite module, exactness and reconstruction inputs are consumed from FiniteTensorAndExactModuleCategories §§0.5, 1.1–1.2, 2.1–2.2, 3.1–3.2, on main."
- Pull request #6862 adds 1.7–1.10 to this README with needs on §§0.4, 1.4 and 1.5 of this change, and its head conflicts with this one in both files. The description states no order. Add: "#6862 is stacked on this pull request and is rebased on it after it merges."
- "in #6631, head `2727390f…`": that pull request's head is now `82b64ea`. TensorMoritaAndCentres §§1.3, 2.1–2.2 and 3.1–3.3 are word for word the same at both, so only the hash is out of date.

## N01 — TeX subscript in 1.5

Line 299 writes `_{∂_M}N`. 0.5 writes the twist as `_g M`; a code span such as `(∂_M)·N`, or words ("N twisted by ∂_M"), says the same without TeX.

## N02 — Pull request numbers and commit hashes in the supplier contracts

Lines 532–534 and 581–583 name two pull requests and two commits. The text will be wrong once they merge, and the first hash is already not that pull request's head. "TensorMoritaAndCentres §1.3" and "BraidedFusionAndModularData §§5.1, 5.4–5.5" alone are the citations; the dependency belongs in the description, where it already is.

## N03 — The README does not name the Lean definition

`TrivializableOn` is declared in `Suggested.lean`, but 1.4 defines the notion in prose only, so a reader cannot match the two. One clause in 1.4 ("`TrivializableOn` in `Suggested.lean`") would do.

## N04 — The last Check of 1.6 could name a witness

"For symmetric C … ∂ is trivial … Thus factorizability is essential" is true, but `Vec_k` is symmetric and factorizable, and there the isomorphism holds. A witness that separates: `C(ℤ/3, q=1)`, where `Aut_br(C)=Aut(ℤ/3)` has order 2 and `Pic(C)` is trivial (computed below), so ∂ is not surjective.

## Previous findings

- The previous review of this folder read another pull request's head (#6631 at `789e66d`) and had no finding. Its one small correction concerned the sentence "Their equivalence for invertible modules …" in the contracts; this head has `main`'s contract paragraph, which does not contain that sentence, so it does not apply here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.4 right action and middle constraint | [DN] (16), (17); TensorMoritaAndCentres §1.3 at the open head | associator `a_(Y,X,m)` then `c_(Y,X)`; middle `a_(X,Y,m)`, `c_(X,Y)`, `a_(Y,X,m)⁻¹`; α⁺ uses `c_(X,Y)`, α⁻ uses `c_(Y,X)⁻¹` on all three sides | agree | none |
| 0.4 invertible iff both α± equivalences; Azumaya map | `C=Vec`; decomposable M; [DN] Remark 2.11, (27), Definition 3.5 | Vec: only `Vec`, both functors identity; decomposable M: dual has non-simple unit, neither functor an equivalence; opposite product `μ∘c_(A,A)`, product on `A⊗B` crosses by `c_(B,A)` | agree with source | none |
| 0.5 ∂, twisted action, `∂(_g M)=g∂_M g⁻¹`, `φ_B` | [DN] (23), (36), Proposition 3.7 | `∂=(α⁻)⁻¹α⁺`; action `g⁻¹(X)⋅m`; `α±_(gM)≅α±_M∘g⁻¹` gives `g∂g⁻¹` | agree | none |
| 1.3 Φ and Ψ, group isomorphism | [DN] (37)–(48), Theorem 4.1; `C=Vec`; restriction of exactness on `Vec⊠D`, D nonsemisimple | `Φ=b⁻¹a`, `Φ(M⊠N)≅Φ(M)Φ(N)`; Vec: both groups trivial; D regular over `Vec⊠D` exact, over `Vec` not exact | README's warning on restriction is right; source's step is a gap (below) | none |
| 1.4 centralizer of C₊ is C₋ | `(Z,γ)` against `(X,c_(−,X))` in Z(C) | double braiding `γ_X∘c_(Z,X)`; identity for all X iff `γ_X=c_(Z,X)⁻¹`, the half-braiding of C₋ | holds, both inclusions | none |
| 1.4 `Pic(C)≅Aut_br(Z(C);C₊)` | `C(ℤ/3,q=ω^{x²})`; `C(ℤ/3,1)`; [DN] Proposition 5.11 | `f(φ_t)=ct`: `c=c²` and `1−2c` a unit give `c∈{0,1}`, order 2; trivial q: `c=0` only, order 1 | consistent with Theorem 4.3 | none |
| 1.5 `ΣΦ=∂`, Peiffer, factorizable isomorphism | symmetric C; `C(ℤ/3,ω^{x²})`; [DN] (86) | symmetric: C₊=C₋, Σ trivial, ∂ trivial; ℤ/3: `∂f=1−2c∈{1,−1}`, onto `O(ℤ/3,q)={±1}`, injective | agree | none |
| 1.6 normality of image ∂ | `S₃`, `T=⟨(12)⟩`, trivial action | Peiffer: `c'=c'` holds; image not normal; equivariance fails: `∂(ᵍc)=c≠gcg⁻¹` | Peiffer does not give normality | R01 |
| 1.6 `∂_M` trivializable on C'; `j` lands in `ker ∂` | X transparent; symmetric C; `C=Vec` | `c_(X,Y)=c_(Y,X)⁻¹` so the two module structures and tensorators coincide; symmetric: `coker ∂=Aut_br(C)`; Vec: all trivial | agree with [DN] §4.4 | none |
| 1.6 Check, factorizability | `C(ℤ/3,1)` | `Pic=1`, `Aut_br` of order 2, ∂ not onto | hypothesis cannot be dropped | N04 |
| `TrivializableOn` | `i=𝟭`; plain natural iso | reduces to `F≅𝟭` monoidally; dropping `IsMonoidal` admits objectwise isomorphisms, excluded by the Check of 1.4 | intended notion | none |
| `trivializableOn_id`, `.comp`, `.inverse`, `_iso_iff` | one-tactic and short probes at the pin | all four close from Mathlib instances | true; no content | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | TensorMoritaAndCentres §§0.1–0.2, 1.1–1.2, 2.1–2.2 | yes, on main | yes | relative algebra products, dual category, double dual, balanced products, module 2-equivalence |
| 0.4 | TensorMoritaAndCentres §1.3 | only at the open revision the description names | yes | both functors for nonzero exact M, right action, left/right constraints; criterion left to the consumer |
| 0.4 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 2.1–2.2, 3.2 | yes, on main | yes | module functors, algebra modules, exactness, reconstruction; arbitrary characteristic covers characteristic zero |
| 1.3 | TensorMoritaAndCentres §§2.2, 3.1–3.3 | yes, on main | yes | central algebra `R(𝟙)`, centre transport, simple quotient Δ with its exactness |
| 1.3 | FiniteTensorAndExactModuleCategories §§0.5, 3.1–3.2 | yes, on main | yes | FP dimensions, internal Hom, reconstruction |
| 1.4 | BraidedFusionAndModularData §§5.1, 5.4–5.5 | only at the open revision the description names | yes | centralizers, the two images in Z(C) with the reverse-braiding adapter, double centralizer |
| 1.5 | BraidedFusionAndModularData §5.4 | as above | yes | `C⊠C̄→Z(C)` an equivalence iff `C'≃Vect` |
| 1.6 | BraidedFusionAndModularData §5.1 | as above | yes | transparent centre as a finite tensor subcategory |
| 1.6 | TensorMoritaAndCentres §2.1 | yes, on main | yes | balanced product over C' |

- Source locators checked against the text: every numbered item of [DN] arXiv v1 in the table of C01, each read at its place; DN line 88 gives characteristic zero, so the new sections do not narrow the source.
- Seeded sample: 0.4, 0.5, 1.3, 1.4, 1.6 fall in the change and were checked; 1.5 was checked as well. The other sampled targets are untouched; of them only the needs lines of 1.1, 2.1 and 3.3 are affected (C02). The README flags no locator as unverified.
- Library declarations opened at the pin: `CategoryTheory.NatTrans.IsMonoidal` and its instances (Mathlib/CategoryTheory/Monoidal/NaturalTransformation.lean), `CategoryTheory.Equivalence.IsMonoidal` (Mathlib/CategoryTheory/Monoidal/Functor.lean), `CategoryTheory.Center.ofBraided`, `TauCeti.CrossedModule` and `TauCeti.CrossedModuleCat` (TauCeti/Algebra/Group/CrossedModule/Basic.lean, TauCeti/Algebra/Category/CrossedModuleCat/Basic.lean).
- Cross-roadmap citations resolved: 9 (table above); the suppliers' open revisions read at `2727390` and `6603bb8`, and TensorMoritaAndCentres also at its present head `82b64ea`.
- Record: the README at the merge base and at the head have the same 5 layers; no heading removed; six sections and one contract subsection added.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/Suggested.lean` gives four `sorry` warnings and nothing else. The five elaborated types were compared with 1.4: each carries its `Category` and `MonoidalCategory` binders and the `Monoidal` instances; nothing lost.
- Downstream use: `Pic(C)≅Aut_br(Z(C);C₊)` as crossed modules over `Aut_br(C)`, 6 clauses: braided finite C → Conventions; Pic(C) → 0.4–0.5; ∂ and action → 0.5 with TensorMoritaAndCentres §1.3; Z(C), C₊, C₋ → BraidedFusionAndModularData §5.4; trivializable subgroup → 1.4 and `TrivializableOn`; Φ, Σ, equivariance → 1.3–1.5. Not statable in Lean at the pins (C04).

Overlap check: read BrauerPicardHomotopyAndExtensionClassification (#6817), ConcreteFusionCategories (main and #6862), TensorMoritaAndCentres (main and #6631), TensorGroupActionsAndEquivariantization, BraidedFusionWittAndCores (#6418); the α-induction functors are owned by TensorMoritaAndCentres §1.3 and the finite centralizers by BraidedFusionAndModularData Layer 5, both consumed here; the finite Picard crossed module and its centre comparison are owned here and by no other; #6862 builds its pointed computation on these sections (C06); #6631 and #5417 merge cleanly with this head.

Source independence: changed passages only; 7 passages (the right action in 0.4, the Azumaya map, the twisted action of 0.5, Ψ in 1.3, the one-sided comparison of 1.4, Σ in 1.5, induction in 1.6) compared with 1 source (DN), none shared beyond formulas; largest share DN, 6 of the 7 source lines of the changed sections; contents not compared (no layer added, removed or reordered).

Research link: The new sections are Theorems 3.10, 4.1, 4.3 and Corollaries 4.6, 4.9 of Davydov–Nikshych (2013), which extend the Etingof–Nikshych–Ostrik (2010) comparison `BrPic(C)≅Aut_br(Z(C))` to finite tensor categories; rests on the README's sources and the DN text read.

Scope: mainstream mathematics — the added targets are stated in Davydov–Nikshych, Algebra & Number Theory 7 (2013), 1365–1403, and the Azumaya criterion in Van Oystaeyen–Zhang, Journal of Algebra 202 (1998), 96–128; both venues verified from their Crossref records. No cited author matches the pull request's author.

## Not verifiable

- [OZ] Theorem 3.1: the article was not read; the criterion is stated here as [DN] §3.2 reports it, and the README makes its proof a target of 0.4.
- The TeX labels of [DN]: the TeX source was not read; the items were identified by content in the arXiv v1 PDF.
- The numbering of the published version of [DN]: only arXiv v1 was read.
- The [CSZ] and [OU] locators behind TensorMoritaAndCentres §3.3, and the sources of BraidedFusionAndModularData Layer 5: they belong to the reviews of those folders.
- LeanSearch did not answer for the five declarations; duplication in the libraries was checked by searching the pinned sources for the objects instead.

Automatic checks set aside as false positives: the report that all five declarations lost their category and monoidal-category binders (the binders are present in each elaborated type; only their universe names differ from the `variable` line).

## Source issues

- **Gap** in DN at the proof of Theorem 4.1, printed pp. 16–17: the source says the module category of the forgotten algebra is exact over the larger dual category and hence over C; it should be given a separate argument, since exactness does not pass to a tensor subcategory in general; affects the proof.
- **Misprint** in DN at the bibliography, entry [OZ], printed p. 31: the source says the title ends in "braided tensor category"; it should be "The Brauer group of a braided monoidal category"; affects nothing.
- **Misprint** in DN at equations (11) and (71), printed pp. 5 and 25: the source says σ is the product of q(x+y), q(a) and q(b); it should be q(x+y) divided by q(x)q(y); affects nothing.
- **Misprint** in DN at the proof of Theorem 4.3, printed p. 18: the source says Ψ goes from BrPic(C) to the braided autoequivalences of the centre; it should be the reverse direction, as in (46); affects nothing.
- **Misprint** in DN at the opening of Section 3, printed p. 10: the source says a heading with the word "subsection" run into its title and no number; it should be a numbered subsection, which would shift §§3.1–3.3 by one; affects nothing.

## For the human reviewers

- Authorship: the README's authorship paragraph (lines 38–41) names one AI system for the original draft; the pull request description names two others for this change. The README is not updated.
