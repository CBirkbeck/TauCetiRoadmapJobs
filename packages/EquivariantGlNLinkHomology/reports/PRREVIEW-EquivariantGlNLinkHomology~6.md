# Review of EquivariantGlNLinkHomology (pull request #3924 at 4276ddd)

**Verdict:** needs changes

**Summary.** Needs changes. The split deformation theorem, a headline, is stated over every ring in which the root differences are units. Its homology-level form needs the Künneth theorem, and it fails over ℤ. The reduced theory has no quantum shift, so the stated normalization of the reduced invariant (unknot 0, comparison with Lewark–Lobb) and its Check are off by one. A Check misreads Rose–Wedrich's second example, and the admissibility condition for idempotent colorings excludes colorings that are needed when a root is repeated. There are also nine small corrections and four format notes, none of them blocking. Nothing is left for a human to decide.

## R01 (P1) — The split deformation theorem is false over rings that are not fields: the homology of a tensor product of complexes is not the tensor product of the homologies

As stated, the theorem is false, so an implementer is asked to prove something untrue. The Summary headline (lines 26–30) and §5.3 (lines 523–530) give the deformed homology as a sum of "tensor products over the roots λ of the undeformed gl(N_λ) homologies". §5.3 adds: "the statement here is over every coefficient system that splits with unit gaps". Rose–Wedrich reach the tensor product of homologies only in the last step of their proof of Theorem 1 (§5.4, p. 62), where they apply the Künneth theorem because they work over ℂ. Over ℤ that step fails. Take N = 4, R = ℤ and P = x²(x − 1)² (roots 0 and 1, whose difference 1 is a unit), and let L = T ⊔ T with T the right-handed trefoil, both components labelled 1. By §4.1 and the knot case of §5.2, the complex is (A ⊕ A) ⊗ (A ⊕ A), where A is the undeformed gl(2) complex of T over ℤ. The homology is therefore four copies of H(A ⊗ A). The README's right-hand side has two copies of H(A ⊗ A), from the colorings that put both components on one root, and two copies of H(A) ⊗ H(A), from the colorings that put them on different roots. H(A) is Khovanov homology of T, which has ℤ/2 in bidegree (3, 7) (KhovanovHomology §6.3). So H(A ⊗ A) contains the summand Tor(ℤ/2, ℤ/2) = ℤ/2 in addition to H(A) ⊗ H(A), and the two sides have different numbers of ℤ/2 summands.

The smallest repair is to state the conclusion with the homology of the tensor product over λ of the undeformed complexes ⟦L(b_{1,λ}, …, b_{k,λ})⟧ over R, which is what §5.2 provides over every ring with unit gaps. The tensor product of the homologies can then be stated when R is a field, or more generally when the relevant Tor groups vanish. The generalized Lee theorem is unaffected, since all its tensorands are gl(1) homologies, which are free of rank one. The phrase "over every ring in which the root differences are units" in the pull request's description changes with it.

## R02 (P2) — The reduced theory of §4.2 has no quantum shift, so the unknot does not sit in degree 0 and the normalization claims of §7.2 are off by one

With the definition as written, s̃_{P,α} takes the value 1 on the unknot. It is then not the concordance homomorphism that §7.2's comparison with Lewark–Lobb, and the slice-torus statements downstream, assume. §4.2 (lines 463–466) defines reduced homology as "the homology of `⟦D⟧_φ ⊗_{A_(1,P)} R`", with no shift. The marked unknot has complex A_(1,P){−(N − 1)}: Conventions 3, and the Check of §2.3 puts 1 in quantum degree N − 1. Its tensor product with R is therefore R{−(N − 1)}, with generator in quantum (filtration) degree N − 1, not in degree 0 as the Check of §4.2 (line 471) says.

It follows that s̃_{P,α}(unknot) = (N − 1)/(N − 1) = 1. The right-handed trefoil at N = 2 gives 3, not 2, since its normalized reduced Khovanov homology is in (0, 2) (KhovanovHomology §6.3). Lewark–Lobb's invariant is then −(s̃ − 1)/2, not −s̃/2. Lewark–Lobb include exactly this shift, [1 − n] in their Definition 2.3 (p. 9), so that the reduced unknot has Poincaré polynomial 1. The repair is to define reduced homology as the homology of (⟦D⟧_φ ⊗_{A_(1,P)} R){N − 1}, the same shift as in the connected-sum formula of §4.2. The Check of §4.2 and the values in §7.2 then hold as written.

## R03 (P2) — The Check on Rose–Wedrich's second example says the first and last summands have rank one, but the last is 2-coloured sl(3) homology, of rank at least 3

This Check (§5.3, lines 550–552) ends "the first and last of rank one (Rose–Wedrich, the second example after Theorem 1)". Rose–Wedrich (pp. 2–3) identify the first summand with ℂ and the last with KhR_sl3(K²) itself. That is not of rank one: for the unknot it is A_(2,3), of rank binom(3, 2) = 3 (Check of §2.3). The fix is to write "the first of rank one, the last `KhR_3(K²)`".

## R04 (P2) — The admissibility condition of §5.1 asks the two thin colorings to be disjoint sub-multisets, which excludes colorings needed when a root is repeated

§5.1 (lines 487–490) requires that "the colorings of the two thin edges are disjoint as sub-multisets and add up to that of the thick edge". Under the usual intersection of multisets, {λ} and {λ} are not disjoint. Yet {λ} ⊎ {λ} = {λ, λ} is admissible in Rose–Wedrich's Proposition 20, which asks only for A ⊎ B = C. A witness: N = 2 and P = x², which has the one root 0 with multiplicity 2 and so is split with unit gaps vacuously. In the merge web 1, 1 → 2, the 2-labelled edge can only be colored {0, 0} and the thin edges only {0} and {0}. With "disjoint" the web has no coloring at all, and the claim that its identity is the sum of the idempotents of its colorings would make that identity zero. The repair is: "so that at every vertex the multiset sum of the colorings of the two thin edges is the coloring of the thick edge". For split separable P this reduces to disjointness of subsets.

## C01 — Two library attributions in Layer 1 claim more than the pinned Mathlib has

`Lagrange.basis` (the §1.3 *Needs:* line, line 203, and the contracts, line 776) is declared only over a field (`[Field F]`, in Mathlib/LinearAlgebra/Lagrange.lean). It therefore cannot supply idempotents over a ring with unit gaps; `Lagrange.nodal` is the construction over a commutative ring. Separately, §1.1 (line 141) attributes the freeness of ℤ[X₁, …, X_N] of rank N! over Λ_N to "Mathlib's symmetric polynomials and the fundamental theorem". But `MvPolynomial.esymmAlgEquiv` only identifies Λ_N with the symmetric subalgebra, and neither Mathlib nor Tau Ceti has the freeness at the pin. That fact should be cited to a source or made a target.

## C02 — Two Tau Ceti names in §2.4 have the wrong namespace

§2.4 (lines 371 and 381–382) and the contracts (line 788) cite `TauCeti.KnotTheory.MarkovBraid.homfly` and `TauCeti.KnotTheory.MarkovBraid.homfly_skein`. The declarations are `TauCeti.MarkovBraid.homfly` and `TauCeti.MarkovBraid.homfly_skein`, because TauCeti/KnotTheory/Homfly/Existence.lean closes `KnotTheory` before it opens `MarkovBraid`. `TauCeti.KnotTheory.homflySpecialization` is correct as cited.

## C03 — The Check of §6.2 explains the vanishing of d_r by quantum-degree changes "by 0 or ±2N", which contradicts §6.1

The differential is filtered (§6.1), so it never lowers quantum degree, and nothing limits a change to a single 2N. What the conclusion 2N ∣ r needs is that every change is a multiple of 2N; this is §6.1, and Lewark's Proposition 2.5 argues it the same way, from the quantum degree mod 2N. The Check (line 608) should say "changes the quantum degree by a nonnegative multiple of `2N`".

## C04 — Lewark–Lobb's Theorem 3.11 is cited "for 1-labelled links", but as printed it holds only for knots

As printed (p. 23), Lewark–Lobb's Theorem 3.11 gives the deformed homology of a link as a sum over the roots of the undeformed homology of the whole link. For links with two or more components that is false: for the two-component unlink at N = 2 with Lee's polynomial, the left side has rank 4 and the right side rank 1 + 1. It is right for knots, which is the case Lewark–Lobb use. In §5.3 (lines 528–529), cite it "for knots", or rely on Rose–Wedrich's Theorem 1 alone.

## C05 — The affine-map remark in §1.2 needs a ≠ 0

The remark (lines 164–167) says that polynomials "whose root multisets differ by an affine map `λ ↦ aλ + b`" give isomorphic homology. At a = 0 it is false: x² − 1 goes to (x − b)², which compares Lee's theory with Khovanov's. Wu's Proposition 1.4 assumes a ≠ 0 and generic polynomials, and the README's own derivation, through rescaling by a unit, needs a ≠ 0 too. Add "with `a ≠ 0`".

## C06 — Rasmussen is cited at the wrong section for Lee's spectral sequence

§6.2 (line 602) cites Rasmussen, §3. Lee's spectral sequence is Rasmussen's Theorem 2.1, in §2.3; §3 defines s.

## C07 — "At least N − 1 classes" in §6.3 counts classes over all links, but the sentence opens with "for fixed L"

Lewark–Lobb's count in Theorem 3.10 is of classes over all links (their Definition 3.1), obtained from the trefoil. For a fixed L such as the unknot, every separable polynomial gives the same class. In lines 616–619, say "over all links (already over the trefoil)".

## C08 — Two definitions in Suggested.lean are used by no statement in the file

`strandComponent` and `coloringDegree` (lines 90–106) serve the generalized Lee theorem, which is not statable at the pins, so no statement in the file uses them. The three theorems are Layer 1 facts, not headline theorems. One option is to keep them as declared vocabulary and sanity checks, and say so in the module docstring. The other is to drop the two definitions and write their names in prose in §§5.3 and 6.2.

## C09 — The pull request's description leaves out a supplier

The description says "It builds on Foams, KhovanovHomology and SpectralSequencesAndConvergence". This leaves out DiagrammaticCoherence, which the README takes as a supplier (its §1.4, for Conventions 6 and §2.1, under "From DiagrammaticCoherence"). Add it.

## N01 — §4.1 does not name the Tau Ceti mirror and reversal of codes

§4.1 uses the mirror and orientation reversal of diagrams without naming `TauCeti.OrientedPDCode.mirror` and `TauCeti.OrientedPDCode.reverse` in its *Needs:* line or in the contracts.

## N02 — `IsSplitSeparable.aeval_eq_zero` has no docstring

`IsSplitSeparable.aeval_eq_zero` (Suggested.lean, line 66) has no docstring.

## N03 — The Check of §2.2 calls an upright segment "a rung labelled 4"

The Check (line 340) calls the vanishing edge at k = 2 "a rung labelled 4". The rungs there are labelled 2 and 2; the 4-labelled edge is a segment of an upright (Ehrig–Tubbenhauer–Wedrich, (3-2), p. 19).

## N04 — Downstream consumers could name three more roadmaps

Downstream consumers could also list AnnularKhovanovHomology and KhovanovArcAlgebras, which both cite §§2.3 and 3.1–3.2. The Webster bullet could name TensorProductAlgebrasAndKnotHomology, whose §9.3 compares Webster's theory with §2.3.

## Questions for the author

- §5.2 for general split P: Rose–Wedrich prove Theorem 65 and Proposition 68 over ℂ, and their Lemma 15 uses an antisymmetrizer with 1/a!. Is the chain-level identification of each summand with a tensor product of undeformed complexes meant over every ring with unit gaps, and if so by what route? I could not check their §§4–5 at that generality.
- §4.1 says reversing every orientation leaves KhR_N(D; φ) unchanged, for every coefficient system. Wu's Corollary 1.5 is over ℂ, in the matrix factorization model. Which foam-level symmetry gives the statement over Λ_N or ℤ?
- §2.4 says the homology "agrees, up to shifts" with Wu's colored Khovanov–Rozansky homology. Queffelec–Rose's Theorem 4.12 compares that homology with the homology of the dual complex ⟦L⟧^∨, and Rose–Wedrich's Theorem 2 compares it with the mirror. Should the sentence read "with that of the mirror (Conventions 8)"? I could not fix how Queffelec–Rose's crossing conventions compare with this roadmap's.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions 6, Koszul identification | `a ⊗ b ↦ (−1)^{|a||b|} a ⊗ b` | f∘d_ETW and d_README∘f both equal (−1)^{|a||b|}(da⊗b + (−1)^{|a|} a⊗db) | holds | none |
| §1.1, `map_circlePolynomial_specialization` | N = 0, 1, 2 | N=2: x²−e₁x+e₂ ↦ x²−hx−t; coefficients (−1)^{2(i+1)}p = p; `circlePolynomial 0 = 1` elaborated | holds | none |
| §1.1 table, Gornik row | gaps ζ^i − ζ^j | 1 − ζ_m is a unit once N is inverted, for every m ∣ N with m > 1 | holds | none |
| §1.2 change of variable | N = 2; affine map with a = 0 | e₁' = e₁−2a, e₂' = e₂−ae₁+a²; trace of xᴺ⁻¹ preserved; a = 0 sends x²−1 to (x−b)² | holds; a ≠ 0 missing | C05 |
| §1.3, `circleAlgebraEval_bijective` | P = x³ − x over ℤ[1/2] and over ℤ | e₀ = 1−x², e_{±1} = (x²±x)/2, sum 1; over ℤ the image is {v ≡ w mod 2}: idempotents 0, 1, x², 1−x² | holds | none |
| §1.4 rank two | Frobenius maps | (ε⊗id)Δ(1) = 1, (ε⊗id)Δ(x) = x; Gram [[0,1],[1,h]], determinant −1; matches Foams §2.11 at σ = 1 | holds | none |
| §1.5 Gaussian elimination | ℤ →1 ℤ, ℤ →2 ℤ | first contractible, second has homology ℤ/2; Bar-Natan Lemma 4.2 matches; Tau Ceti has only the 3- and 4-term cases | holds | none |
| §2.1 colored tangle diagrams | suppliers | KhovanovHomology §1.6 defines open models; DiagrammaticCoherence §1.4 fixes the crossing; `crossingSign_closure` gives the letter's sign | holds | none |
| §2.2 crossing complexes | (1,1) at N = 1; (2,2) at N = 2, 3 | upright labels 2−k, 2+k; k = 2 needs 4 > 3; ETW (3-2) underlines the k = 0 term | holds | N03 |
| §2.3 unknot | a = 1, P = xᴺ | quantum degrees N−1, …, 1−N, graded rank [N]; ETW Def. 3.7: finite-rank Sym(S)-module | holds | none |
| §2.4 Euler characteristic | Hopf σ₁², N = 2 | q⁻²P = q²[2]² + (q⁻¹−q)[2] gives 1+q²+q⁴+q⁶; Tau Ceti aP₊−a⁻¹P₋ = zP₀ at a = qᴺ, then q ↦ q⁻¹, agrees | holds; namespace | C02 |
| §3.1 Reidemeister equivalences | positive 1-labelled curl | N strands against N−1, one survives; ETW Thm 3.5 and Rem. 3.6 integral; QR Prop. 4.11 reduces to R2 and the web move | holds | none |
| §3.2 invariance | supplier sections | KhovanovHomology §§4.2, 4.3, 4.6, 7.3 present; `TauCeti.OrientedPDCode.ReidemeisterEquiv` at the pin | holds | none |
| §4.1 mirror | field coefficients | dual complex: (i,j) ↦ (−i,−j); KhovanovHomology §5.4 agrees over a field | holds | Q2 (reversal) |
| §4.2 reduced homology | unknot, every N | A{−(N−1)} ⊗_A R = R{−(N−1)}: degree N−1, Check says 0 | false normalization | R02 |
| §5.1 idempotent colorings | N = 2, P = x², merge web | {0} ⊎ {0} = {0,0}, admissible (RW Prop. 20) but not disjoint | wrong for repeated roots | R04 |
| §5.2 splitting | positive (1,1) crossing | degree min − |A∩B|: equal colors 0, distinct colors 1; ETW Lemma 3.13 gives |B∖A| | holds | Q1 |
| §5.3 split deformation (headline) | R = ℤ, P = x²(x−1)², L = T ⊔ T | LHS 4·H(A⊗A); RHS 2·H(A⊗A) ⊕ 2·H(A)⊗H(A); Tor(ℤ/2, ℤ/2) = ℤ/2 | false over ℤ | R01 |
| §5.3 generalized Lee (headline) | Hopf at N = 3; K² at N = 4 | 3 colorings in degree 0, 6 in degree 2; binom(4,2) = 6 in degree 0; Gornik Thm 2 ordered pairs give 2·lk | holds | none |
| §5.3 Check, RW second example | unknot | KhR_3(U²) = A_(2,3), rank 3 ≠ 1; RW: ℂ ⊕ (…) ⊕ KhR_sl3(K²) | false | R03 |
| §5.4 Frobenius identities | N = 2 | ε(e_α) = (α−β)⁻¹ and (ε⊗id)Δ = id give Δ(e_α) = (α−β) e_α⊗e_α | holds | none |
| §6.1–6.2 spectral sequences (headline) | Lee at N = 2; xᴺ − 1 | jumps are multiples of 2N (Lewark Prop. 2.5); Wu Thm 1.2: E₁ = Hₙ for every potential | holds; Check wording | C03 |
| §6.3 generic deformations | L = unknot | one class for the unknot; LL Def. 3.1 counts classes over all links | holds over all links | C07 |
| §7.1 j_r (headline) | unknot; mirror | j_r = 2r−N−1 (LL Thm 1.1 bound); dual filtration reverses order: j_r(mK) = −j_{N+1−r}(K) | holds | none |
| §7.2 s̃_{P,α} | unknot; right trefoil, N = 2 | as written 1 and 3; with {N−1} 0 and 2; LL value −1 = −½·2 | false as written | R02 |
| `coloringDegree` | positive Hopf link | two crossings with differing colors: 1 + 1 = 2 = 2·lk | holds | none |
| `IsSplitSeparable`, `circleAlgebraEval` | N = 0 | P = 1; AdjoinRoot 1 and Fin 0 → R both trivial; map bijective | holds | none |

- Source locators checked against the text (arXiv versions the README names): Ehrig–Tubbenhauer–Wedrich Conv. 3.1, Defs. 3.3 and 3.7, Lemmas 2.28, 3.10, 3.13–3.15, Thm 3.5, Rems. 3.6 and 3.8, Fig. 6, (3-2); Rose–Wedrich Thms 1, 2, 13, 65, Prop. 20, Lemmas 60–61, Prop. 68, both examples, §5.4; Robert–Wagner Thm 3.30, Cor. 4.3, Def. 4.5; Krasner Thm 2; Wu (2011) Thm 1.2, Prop. 1.4, Cor. 1.5, Def. 1.13; Wu (2009) Thms 1.1–1.2; Lewark–Lobb (2016) Thms 1.1, 1.2, 2.4, 3.7, 3.10, 3.11, Defs. 2.3, 2.6, 3.1, 3.5, Prop. 2.13; Lewark–Lobb (2019) Thm 1.3, Props. 1.11–1.12, Defs. 2.1–2.3; Lobb Prop. 2.7; Gornik Thms 1–2; Lewark Props. 2.3–2.5, Thms 1–3; Queffelec–Rose Thms 4.8, 4.12, Prop. 4.11; Mackaay–Stošić–Vaz §7; Bar-Natan Lemma 4.2; Rasmussen Thm 2.1 and §3.
- Library declarations opened at the pin: Mathlib `Lagrange.basis` (Field only), `Lagrange.nodal`, `Ideal.quotientInfRingEquivPiQuotient`, `IsCoprime.pow`, `MvPolynomial.esymmAlgEquiv`; Tau Ceti `KnotTheory.homflySpecialization`, `MarkovBraid.homfly`, `MarkovBraid.homfly_skein`, `BraidWord.closure`, `BraidWord.crossingSign_closure`, `Contraction`, `Contraction.homotopyEquiv`, the three- and four-term cancellation data, the `Mat_` and `Karoubi` monoidal instances, `CochainComplex.filtrationFunctor`, `CochainComplex.spectralSequence`, `SmoothCircleEmbedding`, `finrank_euclideanSpace_fin_succ_fact`, `OrientedPDCode.mirror`, `OrientedPDCode.reverse`. No general Gaussian elimination exists at the pin.
- Cross-roadmap citations resolved on main: Foams §§0.7–0.8, 2.1–2.3, 2.6–2.8, 2.10–2.11, Layer 3, 4.1, 5.1, 6.1–6.2, 7.1–7.3; KhovanovHomology §§1.6, 1.8, 3.6, 4.2–4.3, 4.6, 7.3; SpectralSequencesAndConvergence §§3.4, 5.1, 5.3; DiagrammaticCoherence §1.4. The consumers GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology were read at their heads: each cites this roadmap downward and is not cited by it.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on Suggested.lean gives three `sorry` warnings only. `#check @name` for all ten declarations matches the README's statements, and no section binder is lost. One-tactic probes (`simp`, `aesop`, `rw` then `simp`) close none of the three theorems.
- Downstream use: generalized Lee theorem for 1-labelled links, 6 clauses: diagram → `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar`; split separable (R, P) → `IsSplitSeparable`, `specialization` (§1.1); KhR_N(D; φ) → §2.3 (Foams §§4.1, 7.2); colorings → `TauCeti.OrientedPDCode.Component`; degree → `coloringDegree`; free basis → §5.3 via §§5.1–5.2. Not statable at the pins (no foam 2-category), as the docstring says.
- Downstream use: j_r(K) with mirror symmetry, 7 clauses: knot in S³ → `TauCeti.SmoothCircleEmbedding`, KhovanovHomology §§4.6, 7.3; P with simple roots → Conventions 5; homology → §2.3; dimension N in degree 0 → §5.3; filtration → §6.1; invariance → §§3.2, 6.1; mirror → §4.1 with `TauCeti.OrientedPDCode.mirror` (N01).
- Downstream use: split deformation theorem, 5 clauses: split with unit gaps → Conventions 5; colorings by multisets → §5.1 (R04); summands → §5.2 (Q1); tensor product of homologies → none over a non-field (R01); cochain shifts → §5.2.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology, AnnularKhovanovHomology, KhovanovArcAlgebras, TwoKacMoodyAlgebras and TensorProductAlgebrasAndKnotHomology (open), and Foams, KhovanovHomology and CombinatorialHeegaardFloer (main). Shared objects and their owners:
- Complexes over the foam disk categories, Gaussian elimination, colored tangle diagrams and complexes, Reidemeister equivalences and idempotent colorings: this roadmap (GlNLinkHomologyFunctoriality §§1.1–4.2 cite §§1.5, 2.1–2.3, 3.1–3.2, 5.1–5.2).
- Concordance properties of the Layer 7 invariants: GlNLinkHomologyFunctoriality.
- The rank-two split separable idempotents and their Frobenius identities: this roadmap (§§1.3–1.4, 5.4). EquivariantKhovanovHomology §1.6 restates them without citing them, which is that roadmap's citation to add.
- Lee's theorem on Khovanov's cube and Rasmussen's invariant: EquivariantKhovanovHomology.
- Webster's theory and its comparison with §2.3: TensorProductAlgebrasAndKnotHomology §9.3.
- Foams, the circle algebras A_(a,N) and the disk categories: Foams.
- CombinatorialHeegaardFloer: nothing shared.

Source independence: 14 passages compared with 10 sources (ETW Def. 3.3 and Lemma 2.28, RW Thm 1 and Thm 13, LL Defs. 2.3 and 2.6, Thm 3.7, Wu Def. 1.13 and Prop. 1.4, Krasner Thm 2, Bar-Natan Lemma 4.2, QR Prop. 4.11, Gornik Thm 2, two Suggested.lean docstrings). None is shared beyond forced formulas. Largest share: Ehrig–Tubbenhauer–Wedrich, about 17 of 73 numbered locators. Contents compared with ETW §§2–4 and RW §§1–5: independent. No layer maps onto a run of their sections, and the layer order is the one the *Needs:* lines force (complexes, invariance, splitting, filtrations, invariants).

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009, 2011), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019), the inputs to the sl(N) slice-genus bounds and slice-torus invariants. Ehrig–Tubbenhauer–Wedrich (2018) build functoriality on the complexes of Layers 1–3. This rests on the README's sources, read at their locators.

## Not verifiable

- Lee 2005 (§5.3 Check): cited without a locator; not opened.
- Khovanov–Rozansky (2008, I and II; SO(2N), Theorems 1.1–1.2 and Conjecture 1.3), Webster (Theorems A.1–A.2), Mackaay–Webster (Theorem A), Cautis, Cautis–Kamnitzer, Mazorchuk–Stroppel, Sussan, Bodish–Elias–Rose, Mackaay–Vaz, and Wu's colored and equivariant colored homologies: cited only in the scope section and outside the seeded sample; not opened.

## Source issues

- **Misprint** in Lewark–Lobb, *New quantum obstructions to sliceness* (arXiv:1501.07138v2) at Proposition 2.13, p. 15: the source says the mirror's i-th degree is minus the original's degree with index n − i; it should be index n + 1 − i; affects nothing.
- **Error** in Lewark–Lobb, *New quantum obstructions to sliceness* (arXiv:1501.07138v2) at Theorem 3.11, p. 23: the source says that for every link the deformed homology is a sum over roots of the undeformed homology of the whole link; it should be a sum over assignments of roots to components (Rose–Wedrich, Theorem 1), or be stated for knots; affects nothing.
- **Misprint** in Ehrig–Tubbenhauer–Wedrich, *Functoriality of colored link homologies* (arXiv:1703.06691v2) at Lemma 2.29, p. 16: the source gives the second subset size as a; it should be b; affects nothing.

## For the human reviewers

- none
