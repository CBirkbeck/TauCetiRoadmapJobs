# Review of SemiInfiniteHighestWeightCategories (pull request #5553 at 9ee4a53)
Folder: `TauCetiRoadmap/RepresentationTheory/SemiInfiniteHighestWeightCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed, for two ownership defects in Layer 0 and none in the mathematics: the reconstruction of a locally finite abelian category from a fibre functor (§0.3) is already stated by MotivesAndAlgebraicCycles §5.2 on main, and the ind-completion theorem for comodules (§0.2) is also planned by the open roadmap NonsymmetricTannakaReconstruction §1.4. Every sampled locator into Brundan–Stroppel, Raedschelders–Van den Bergh and Coulembier was read at its place and supports the statement made, and every Check I recomputed is true. There are three small corrections and three format notes, none blocking; one ordering question between two open pull requests is left to the human reviewers.

## R01 (P2) — The reconstruction equivalence of §0.3 is a statement MotivesAndAlgebraicCycles §5.2 already makes on main, and it is planned again here without a citation

In §0.3, item 1 (line 48), after building a faithful exact functor to finite-dimensional vector spaces from the injective hulls, the text says "Construct its coend coalgebra and the reconstruction equivalence. Prove invariance up to equivalence of comodule categories." An implementer would build a second proof of a theorem that already has an owner, and the two would have to be reconciled later. MotivesAndAlgebraicCycles §5.2 on main states exactly this step: an essentially small linear abelian category with an exact faithful finite-dimensional fibre is the category of finite comodules over a coalgebra, with the fibre identified with the underlying-module functor (`TauCetiRoadmap/MotivesAndAlgebraicCycles/README.md`, §5.2, second and third paragraphs; `coalgebra_reconstruction` in its `Suggested.lean`, over any field, for `ω : C ⥤ FGModuleCat K` faithful and preserving finite limits and colimits). Its hypotheses cover the use here, and it stands earlier in the merge order. The *Needs:* line of §0.3 (line 55) and the supplier contracts name neither it nor any other owner.

What is new in §0.3 item 1 is the existence of the fibre functor (the sum of the duals of the Hom spaces into the injective hulls, its exactness, faithfulness and finite-dimensional values). The smallest repair keeps that, and replaces the two quoted sentences by an application of MotivesAndAlgebraicCycles §5.2 to this functor, with that section added to the *Needs:* line of §0.3 and a `### From MotivesAndAlgebraicCycles` entry in the supplier contracts. The sentence that no canonical coalgebra is asserted can stay.

## R02 (P2) — The ind-completion theorem of §0.2 has a second owner in the open roadmap NonsymmetricTannakaReconstruction

§0.2 (line 31) plans: "Prove that all comodules form the ind-completion of the finite-dimensional subcategory, with the exact fully faithful embedding and the needed behavior of Hom and filtered colimits." The open pull request #3786 adds the roadmap NonsymmetricTannakaReconstruction, whose §1.4 (its `README.md`, lines 446–455 at its head) plans the same theorem as `Ind (FGComoduleCat k B) ≌ ComoduleCat k B`, restricting to the inclusion along the Yoneda embedding, from the same Tau Ceti input (directed unions of finite subcomodules), together with the Grothendieck property. Its scope section lists "ind-completion" among what it owns. Neither text cites the other, so the statement has two owners and whichever merges second duplicates the first.

Two repairs are possible and the choice is the author's. Either cite NonsymmetricTannakaReconstruction §1.4 in §0.2 for the equivalence (keeping here only the injective-envelope and Ext-comparison consequences, with [CI, Theorems 2.2.1 and 2.3.1]), add it to the *Needs:* line and the contracts, and say in the description that this roadmap then depends on that one; or keep the theorem here and say so in `## Scope and ownership`, naming NonsymmetricTannakaReconstruction §1.4 as the place that would then cite §0.2. The same roadmap's §1.3 (the dual algebra of a coend as a topological algebra, and the finite case) is close to parts of §§0.3 and 0.5; §0.5's coend is taken over a locally unital algebra rather than an abelian category, so I do not count it as shared, but a sentence in the scope section saying how the two differ would help a reader.

## C01 — The module docstring of `Suggested.lean` does not say which headline theorems are missing and what each lacks

The file states no theorem, which is right if none is statable, but its docstring (lines 7–20) describes prerequisites in general terms ("Realizations, Serre truncations, and coends require the equivalences in Layers 0–4") without naming a theorem or a missing carrier. A reader cannot tell whether a headline was omitted by choice. I checked the four headlines (the coalgebra comparison of §3.4, the three Ringel dualities of §4.3, the three-factor basis theorem of §5.3, the recovery of the essential order in §6.6): each needs a stratified category as an object, that is the stratum quotients with their adjoints and the standard objects built from them, and the pinned Tau Ceti has neither that nor a quasihereditary algebra (the latter exists only as a definition in the StratifiedAlgebras roadmap file). So none is statable at the pins. The docstring would say exactly that: the four theorems by section, and for each the missing carrier.

## C02 — Several declarations of `Suggested.lean` fix no object of the roadmap and serve no stated theorem

`IsTiltingRigid plus minus` (line 166) is the pointwise equivalence of two arbitrary object properties, so it says nothing about tiltings; `positiveStratum` and `negativeStratum` (lines 151, 159) compose arbitrary functors and take the two adjunctions as arguments they do not use; `dualAction` (line 50) renames the library's `TauCeti.Comodule.convolutionAction`; `vanishingSelfExtTwo` (line 170) abbreviates one `Subsingleton`; and the three `example`s (lines 27, 46, 131) close by one library lemma, a constructor and `rfl`. With no theorem in the file, none of these makes a headline statable, and an implementer is asked for nothing by them. If they are kept as records of conventions (which adjoint is used on which side, which sign pairs with which costandard), say so in their docstrings; otherwise the README already carries the same information in §§1.2, 4.4 and 4.5 and they can go. The flag structures and `SignedProjectiveAxiom`, `IsTiltingBounded` and `refinedLE` do match the README's definitions (table below) and are the ones worth keeping.

## C03 — The description calls the new Lean file "unchanged"

The description says "The unchanged `Suggested.lean` built with Lean 4.37.0-rc1", but this pull request adds the file (176 lines, no earlier version on the base). The sentence would read "The new `Suggested.lean` builds …". The rest of the description agrees with the head: 35 sections, all named suppliers on main, tilting-boundedness kept in the essentially finite theorem.

## N01 — `Suggested.lean` imports another roadmap's file
Line 5 imports the StratifiedAlgebras roadmap's `Suggested.lean` for `hasFiniteFlag`, used by `SignedProjectiveAxiom` and the three flag structures. A roadmap file is a specification, not a library module, and may change under this one. Declare the finite-flag predicate locally on Mathlib's `CategoryTheory.Filtration` (under this namespace, a few lines), or state the four dependants in the README only.

## N02 — The Lean names appear nowhere in the README
None of the fifteen declarations is named in the README, so a prose definition cannot be matched to its formal one (for instance §2.2(3) and `LowerAscendingCostandardFlag`, whose multiplicity bound is encoded by Hom dimensions). Name each kept declaration where its definition is given.

## N03 — The opening summary lists topics rather than theorems
The summary says "prove semi-infinite Ringel duality" and "identify lower finite highest weight categories with …" without hypotheses. One sentence each for §3.4 and §4.3 with their hypotheses (algebraically closed field, lower finite poset, the tilting generator) would let a reader see the headline results without reading Layer 4.

## Questions for the author

- In §2.5 the comparison "[E, Lemma 15.3, Corollary 15.7, Lemma 15.9, §§16.2–16.3 and Corollary 20.5(ii)]" was not opened: the section lies outside the sample and I did not fetch the lecture notes. Are the lemma numbers those of the 2023 course files linked in the references, or of the later book version?
- In §6.4 the construction is stated for a basic finite-dimensional algebra, while [MM, §2] allows a basic linear category with countably many objects and finite-dimensional projectives and injectives. Is the restriction intended, given that only finite-dimensional `A` is used in §6.5?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 convolution action convention | `(f*g)·m` against `f·(g·m)` for a right comodule | both `Σ m₀ f(m₁) g(m₂)`; a left `C*`-action | agrees | none |
| 0.4 adjoints and admissibility | BS Lemmas 2.23–2.27, axiom (A) at their places | inclusion has both adjoints always; quotient adjoints need covers and hulls (2.26(i)); (A) only in the lower finite type | agrees | none |
| 0.5 coend coalgebra | coassociativity of `[v^s⊗w] ↦ Σ_u [v^u⊗w]⊗c_{us}`; convolution of two evaluations | both sides `Σ_{t,u} v^t⊗w⊗c_{tu}⊗c_{us}`; `ev_θ * ev_φ = ev_{φθ}` (reversed) | agrees with BS (2.13)–(2.17), Lemmas 2.9–2.11 | none |
| 0.3(1) realization of a locally finite category | MotivesAndAlgebraicCycles §5.2 opened | same reconstruction from an exact faithful fibre, any field | duplicate | R01 |
| 0.2 ind-completion | NonsymmetricTannakaReconstruction §1.4 opened at its head | same equivalence `Ind(fd comodules) ≌ comodules` | two owners | R02 |
| 1.2 signed projective axiom and its Check | `𝕜[x]/(x²)`, one negative stratum | `Δ₋ = L`; kernel of `P ↠ L` is `L`, same stratum; strict inequality would fail | agrees with BS (P̂Δε), Thm 3.5 | none |
| 1.2 all-positive kernel | `(P(b):Δ(c)) = [∇̄(c):L(b)]` for `c ≠ b` in one stratum | `∇̄(c)` has only `L(c)` in its own stratum, so multiplicity 0 | strict inequality correct | none |
| 1.3 homological API | BS (3.5), Thms 3.11, 3.14, Cors 3.12–3.16, Thms 3.17–3.18 | Hom `δ_{bc}`, Ext recognition both ways, truncation items (1)–(6) | agrees | none |
| 2.2 three flags and its Check | infinite sum of one simple; one copy of each of infinitely many simples | first: Ext¹ = 0, Hom infinite-dimensional, fails; second: passes, infinite length | agrees with BS Defs 3.35, 3.52, Thms 3.37, 3.39, 3.56 | none |
| 2.3 truncation calculus | BS Thm 3.59(5), Lemma 3.49; CI Cor. 3.2.2 | extension fullness for lower sets; quotient comparisons for upper sets | agrees | none |
| 2.4 assembly | disjoint union of finite posets; CRT on powers of distinct character ideals | union is lower and upper finite; projections exact, cross-Hom zero | sound | none |
| 2.5 Check | `𝔰𝔩₂`: `λ = −1`; nonintegral `λ` | `s·(−1) = −1`; `λ − s·λ = (λ+1)α`, in the root lattice iff `λ ∈ ℤ` | true | none |
| 2.5 step 3 | weight `λ + β`, height of `β` at least `N` | would lie below some `ν ∈ Λ_χ` with `ν ≥ λ` of height `< N`: impossible | relations hold | none |
| 2.7 refinement | upper finite case of the order `≼` | upper set of `b`: finite fibre plus finitely many higher strata | finite; agrees with BS Cor. 3.67 | none |
| 3.1 Donkin definition | RV Def. 2.11.2 | `π(λ)` finite; `C(π)` finite-dimensional with quasihereditary dual | agrees | none |
| 3.3 countability | uncountable discrete cosemisimple coalgebra | countable union of finite-dimensional subcoalgebras has countably many simples | converse needs countability | none |
| 3.5 Check | dual numbers | Donkin standard `L` (dim 1); Dlab–Ringel standard `A` (dim 2); neither notion quasihereditary | agrees with RVGL2 Ex. A.3, A.8, Thm A.14 | none |
| 3.4 comparison (headline) | finite lower-ideal subcategory of `comod C` | is `comod C(π)` (BS Lemma 2.25); finite abelian forces `C(π)` finite-dimensional | sound | none |
| 4.1 tiltings, boundedness | BS Thm 4.2, Cor. 4.19, Def. 4.20, Lemma 4.21 | bottom `Δ_ε(b)`, top `∇_ε(b)`, stratum image `P_λ` or `I_λ`; rows and columns finite | agrees | none |
| 4.2 three constructions | BS Defs 4.24, 4.26, 4.33 | `A_T` opposite finite-support Hom algebra; coend with continuous dual; positive finite multiplicities | agrees | none |
| 4.3 table (headline) | BS Thms 4.25, 4.27, 4.34; Cors 4.29, 4.30 | `FT=P'`, `F∇=Δ'`, `FI=T'`; `GT=I'`, `GΔ=∇'`, `GP=T'`; `F*⊣F`, `G⊣G*` | agrees | none |
| 4.4 stratum functors | BS Cor. 4.32, Lemma 4.41 | `+`: `j'(i')^! F i j_*`, model `Hom(jT_λ,−)`; `−`: `j'(i')^* G i j_!`, model `Hom(−,jT_λ)^*` | agrees | none |
| 4.5 Nakayama permutation and Check | two-vertex cycle, radical square zero | `P(1) = [1/2]` has socle `L(2)`, so `P(1) ≅ I(2)`; `ν` swaps labels | agrees with BS Thm 4.37, (4.34), Thm 4.42 | none |
| 5.1 based algebras | BS Defs 5.1, 5.12, 5.20; (εS9) | basis `yx`, triangular vanishing, stratum algebra basic | agrees | none |
| 5.2 Hom bases | BS Thm 4.43 | lifts through `T_b` of bases of `Hom(M,∇_ε(b))`, `Hom(Δ_ε(b),N)` | agrees | none |
| 5.3 three-factor bases (headline) | BS Def. 5.20 (S6)–(S7), Thms 4.45, 5.23, 5.24(1), Cor. 5.25(1) | `H` inside a stratum, `Y`, `X` strictly triangular; rigidity and weak symmetry required | agrees | none |
| 5.4 Check | `𝕜 × 𝕜`, one special index | `H` a basis, outer sets `{1}`; corner has two simples | true | none |
| 6.3 zigzag | relations at vertex `i` | `b_i a_i` and `a_{i−1}b_{i−1}` both loops at `i`; standards `[i/i−1]`, `[i/i+1]` | sound | none |
| 6.4 matrix entries | `(i,i+1)`, `j−i ≥ N`, `i−j ≥ N` | `A/I_{N−1}`, `0`, `0`; matches MM §2 | agrees | none |
| 6.5 `m = 2` | `𝕜[t]/(t²)`, `N = 2` | diagonal dim 2, adjacent entries dim 1, rest 0: zigzag | agrees | none |
| 6.6 lemma and Check (headline) | quiver `1 ⇄ 2`, return path at 2 zero | `P(1)=[1/2/1]`, `P(2)=[2/1]`; `Ext²(L₁,L₁)=0`, `dim Ext²(L₂,L₂)=1`; quotient semisimple | agrees with CI Lemma 4.2.3, Prop. 4.2.2 | none |
| `SignedProjectiveAxiom`, flags, `IsTiltingBounded`, `refinedLE` (Lean) | elaborated types against §§1.2, 2.2, 4.1, 2.7 | `ρ b ≤ ρ c`; cokernels of steps for `a < b`; both supports finite; strict-or-inside order | match | none |
| `IsTiltingRigid`, `positiveStratum` (Lean) | arbitrary predicates and functors | `∀ X, plus X ↔ minus X`; adjunction arguments unused | no roadmap object fixed | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3 | ArtinAlgebras §§0.1–0.3, 1.5, 2.2 | on main | yes | Krull–Schmidt decomposition, projective covers, duality; headings read |
| 0.4 | StratifiedAlgebras Layer 0 | on main | yes | S0.4 forms strata at `isoModSerre`; read |
| 1.1 | StratifiedAlgebras Layers 0–1 | on main | yes | S0.2, S1.3 read |
| 1.2 | StratifiedAlgebras Layers 0–1 | on main | yes | S1.2, S1.3 read |
| 1.3 | StratifiedAlgebras Layers 2–3 | on main | yes | S2.3, S3.1 openings read |
| 2.4 | StratifiedAlgebras Layer 8 | on main | yes | S8.1 read: summand recognition from Verma flags |
| 2.5 | LocallyAnalyticRepresentationsOfLocalGroups §§4.1–4.4 | on main | yes | full category O over all weights, Verma heads, restricted duality; read |
| 2.5 | LieHighestWeight §§3.1, 7.1 | on main | yes | PBW; centre and Harish-Chandra; headings read |
| 2.5 | StratifiedAlgebras Layer 1 and Layer 8 | on main | yes | S1.1 summand closure, S8.1; read |
| 2.7 | StratifiedAlgebras Layer 2 | on main | yes | exists |
| 3.1 | StratifiedAlgebras Layer 2 | on main | yes | S2.2 quasiheredity |
| 3.2 | StratifiedAlgebras Layer 3 | on main | yes | S3.1 tiltings |
| 3.3 | StratifiedAlgebras Layer 2 | on main | yes | S2.1 heredity chains |
| 3.5 | StratifiedAlgebras Layer 2 and Layer 4 | on main | yes | S4.1–S4.2 essential and minimal orders; read |
| 4.1 | StratifiedAlgebras Layer 3 | on main | yes | exists |
| 4.3 | StratifiedAlgebras Layer 5 | on main | yes | S5.1–S5.3 read |
| 4.3 | GrothendieckEulerForms §0.5 | on main | yes | induced exact structure on extension-closed subcategories; read |
| 4.4 | GrothendieckEulerForms §0.5 | on main | yes | as above |
| 4.5 | ArtinAlgebras §2.2 | on main | yes | exists |
| 5.4 | StratifiedAlgebras Layer 2 | on main | yes | exists |
| 6.1 | StratifiedAlgebras Layer 4 | on main | yes | S4.1 read |
| 6.2 | StratifiedAlgebras Layer 4 | on main | yes | S4.3 duality rigidity read |
| 6.5 | StratifiedAlgebras Layer 2 | on main | yes | S2.3 finite global dimension |

- Source locators checked against the text: 58 (BS 40, CI 12, RV 4, RVGL2 2), plus 3 in C and 3 in MM read for the unsampled Layer 6.
- Library declarations opened at the pin: `TauCeti.Comodule.convolutionActionEquiv` (`Algebra/Coalgebra/Comodule/Convolution/Finite.lean`), `TauCeti.Comodule.Hom.convolutionLinearEquiv` (`Convolution/Module.lean`), `TauCeti.FGComoduleCat.equivalenceFGModuleCat` (`Convolution/DualCoalgebra.lean`), `TauCeti.irreducibleQuotient`, `TauCeti.vermaCentralCharacter_eq_iff`, the comodule `EnoughInjectives` instance, Mathlib `Set.Finite.lowerClosure`, `isoModSerre`, `CategoryTheory.Filtration`. No quasihereditary algebra and no comodule reconstruction theorem at the Tau Ceti pin.
- Cross-roadmap citations resolved: 23 rows above, all on main.
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `Suggested.lean`: clean, no warning (it contains no `sorry`); every declaration's elaborated type printed and compared with the README. No theorem to probe with one tactic.

Overlap check: read StratifiedAlgebras, TiltingTheory, AffineHighestWeightCategories, NonsymmetricTannakaReconstruction, MotivesAndAlgebraicCycles §5.2; reconstruction from a fibre functor is owned by MotivesAndAlgebraicCycles (R01); the ind-completion of comodules is shared with NonsymmetricTannakaReconstruction (R02); finite theory stays with StratifiedAlgebras, graded affine theory with AffineHighestWeightCategories; projectives of the full category O have no other owner and stay here.

Downstream use: the comparison of §3.4 (from the summary and the Raedschelders–Van den Bergh consumers), 7 clauses: field → Conventions; lower finite poset → Mathlib `LocallyFiniteOrderBot`; locally finite category → §0.3; lower finite highest weight → §2.1 with StratifiedAlgebras Layer 2; finite comodules → Tau Ceti `FGComoduleCat`; realization → §0.3(1), which should rest on MotivesAndAlgebraicCycles §5.2 (R01); `C(π)` and the Donkin condition → §§3.1–3.2.

Downstream use: lower-to-upper Ringel duality of §4.3, 5 clauses: tilting generator → §§4.1–4.2; locally unital `A_T` → §§0.3, 4.2; upper finite `(−ε)`-stratification → §2.1; the two ascending flag categories → §2.2; the equivalence and object identifications → §4.3. Not written in Lean: no carrier for a stratified category at the pins (C01).

Source independence: 24 passages compared with 6 sources, none shared beyond formulas and forced lists of hypotheses; largest share BS, 40 of 66 locators; contents compared with BS: independent (Layers 0, 1–2, 4, 5 follow the order of its §§2–5, which the *Needs:* lines force; Layer 3, Layer 6 and §§2.4–2.6 come from other sources, and its §§4.2, 4.8, 5.5 and 6 are not taken).
Research link: Layers 2–5 are the framework and theorems of Brundan–Stroppel (2024); Layer 3 is the quasihereditary coalgebra language in which Raedschelders–Van den Bergh (2017) state their Manin Hopf algebra theorem; §§6.1 and 6.6 are Coulembier's (2020) uniqueness results. Rests on the README's references and the texts read.

## Not verifiable

- The published Memoirs version of [BS]: not readable; all locators were checked in arXiv v4, which is the version the README says it cites.
- [E] (lecture notes, §2.5) and the two works under [D]: not opened; §2.5 is outside the sample, and [D] is cited only as the source Raedschelders–Van den Bergh name for their Theorems 2.11.3–2.11.4, which their text confirms.
- The published versions of [RV], [CI], [MM]: locators were checked in the preprints the README names.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in BS at Lemma 2.22, p. 19: the source says the envelope is a "Cartan-finite" Schurian category; it should be "Cartan-bounded", the property defined in the preceding paragraph; affects nothing.
- **Misprint** in BS at §4.6, the paragraph after (S), p. 69: the source says quasi-Frobenius implies weakly symmetric implies symmetric; it should be the reverse chain, symmetric implies weakly symmetric implies quasi-Frobenius; affects nothing.
- **Gap** in RV at Proposition 2.11.5, proof, p. 19: the source says any partial order on a countable set refines to a total order of the type of the natural numbers; it should be: any lower finite partial order on a countable set (the integers are a counterexample otherwise); affects the proof.

## For the human reviewers

- Ownership between two open pull requests: this roadmap's §0.2 and NonsymmetricTannakaReconstruction §1.4 (pull request #3786) plan the same ind-completion theorem; which one keeps it, and the merge order that follows, is not settled by either text.
- Not tested: the wording and contents comparison with [BS], the source of 40 of 66 locators, used arXiv v4; the published Memoirs text was not read.
- Licence: [E] is a set of course lecture notes on a courseware site, cited in §2.5 for comparison only; I did not open it or read its licence.
