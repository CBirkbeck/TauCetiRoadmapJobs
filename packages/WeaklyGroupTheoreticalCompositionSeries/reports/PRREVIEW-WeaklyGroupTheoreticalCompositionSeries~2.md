# Review of WeaklyGroupTheoreticalCompositionSeries (pull request #6976 at 4d25401)
**Verdict:** needs changes

**Summary.** Changes are needed: five findings, all about what the plan rests on rather than about Natale's theorem, whose thirteen locators all check. The equivalence "composition series iff simple factors" of 0.1 fails as defined once a trivial-group step is allowed; the theorem that turns a `G`-extension into a central step (Etingof–Nikshych–Ostrik, Theorem 1.3), on which 0.3, 2.1 and 3.1 rest, has no owner; the two suppliers still in open pull requests are missing from the `*Needs:*` lines that use them; and 3.2 and 3.3 rest on Hopf-algebra and twisted-double material that the cited suppliers do not state. There are three small corrections and three format notes, none blocking; one licence question is left for a human.

## R01 (P2) — With the definitions of 0.1, a series whose factors are all simple still has a proper refinement, so "composition series exactly when every `Gᵢ` is simple" is false

An implementer who formalises 0.1 as written proves that no nilpotent category other than `Vect` has a composition series. The series `Vect ⊂ Vec_{ℤ/2}` has the single simple factor `ℤ/2`. The tower `Vect ⊂ Vect ⊂ Vec_{ℤ/2}` is longer, contains the old one in order, and its inserted step carries an extension witness: `Vect` is a faithful extension of `Vect` by the trivial group. By the definition in lines 61–65 it is a proper refinement, so the first series is not a composition series although its factor is simple. Nothing in 0.1 or in the conventions requires a factor group to be nontrivial, and `⊂` is used for non-strict inclusion elsewhere (the conclusion `D ⊂ E′` of 1.1). The source has the same gap (see Source issues).

The smallest change: in the definition of an extension series and of an inserted step, require every `Gᵢ` to be nontrivial (equivalently `Cᵢ₋₁ ≠ Cᵢ`), and add the instance above as a negative-control Check.

## R02 (P2) — The passage from a `G`-extension to a central step, used in 0.3, 2.1 and 3.1, is provided by no cited section

Section 0.3 builds a central series from an extension series "using the braided-centre characterization of categorical Morita equivalence", and cites TensorMoritaAndCentres §§2.2, 3.2–3.3 and FusionExtensionsAndBrauerPicard §1.1. What the construction needs is a different theorem: if `C` is a `G`-extension of `D`, then `Z(C)` contains a Tannakian `E ≃ Rep(G)` with `(E′)_G ≃ Z(D)` as braided categories, and conversely every Tannakian `Rep(G)` in `Z(C)` arises so up to Morita equivalence (Natale quotes it as Theorem 1.3 of Etingof–Nikshych–Ostrik just before Definition 3.5; Natale line 322). TensorMoritaAndCentres §§3.2–3.3 state only that Morita equivalence is the same as braided equivalence of centres; FusionExtensionsAndBrauerPicard §1.1 is `BrPic(C) ≃ Aut_br(Z(C))`. I searched the tensor-category roadmaps on main and FusionArithmeticAndLifting, ExactSequencesOfTensorCategories and BraidedFusionWittAndCores at their open heads for the statement and found it nowhere.

Without it the existence half of the headline has no route (a weakly group-theoretical `C` has a composition series), the third case of 2.1 cannot produce the fusion category whose centre is the common smaller term, and 3.1 cannot turn the tower `D = D₀ ⊂ ⋯ ⊂ Dₙ = C` into central steps. The repair is to state the theorem, both directions with the braided equivalence as data, as a target of Layer 0 here (it is special to this roadmap's notion of central step), or as a new section at the end of Layer 4 of FusionExtensionsAndBrauerPicard, and to cite it from 0.3, 2.1 and 3.1.

## R03 (P2) — The two suppliers that are still open pull requests are named in prose by number but are missing from the `*Needs:*` lines that use them

The merge order is computed from the `*Needs:*` lines, and on those lines only 2.3 names FusionArithmeticAndLifting and none names ExactSequencesOfTensorCategories, so the dependency the description declares is invisible there.

- 1.1 says its proof "must invoke normality and the actual tensor kernel of `F`" (line 123), yet its `*Needs:*` line has no section for either. ExactSequencesOfTensorCategories §0.1 defines normal functors and the tensor kernel, §0.2 gives "trivial kernel implies equivalence" (its Proposition 2.8 item), and §1.1 the exact-sequence reading of `Rep(G) → C^G → C`. Cite `ExactSequencesOfTensorCategories §§0.1–0.2, 1.1` on the line.
- 0.1 defines the extension tower afresh, while FusionArithmeticAndLifting §0.1 already says "Define extension towers and prove dimension multiplication at every faithful stage" and the conventions here say the roadmap "does not redefine" that supplier's notions. Cite `FusionArithmeticAndLifting §0.1` for the tower and keep here only what is new (refinements, the simple-factor criterion).
- 0.2, 0.3 and 2.2 use the weakly group-theoretical predicate, and 3.1 the closure under extensions and equivariantizations; both are FusionArithmeticAndLifting §0.2 and neither line cites it.

## R04 (P2) — Section 3.2 compares with "Hopf composition factors" and computes for bicrossed products, and no supplier defines either

The first sentence of 3.2 needs the composition series of a finite-dimensional Hopf algebra (Natale, Proc. Amer. Math. Soc. 143 (2015); the source's reference [12]) and the correspondence between faithful gradings of `Rep(H)` and central exact sequences; the second paragraph needs matched pairs, the bicrossed product `k^Γ # kF`, the group `F ⋈ Γ` and the Morita equivalence of `Rep(H)` with `Vec_{F⋈Γ}^ω` (the source's [11]). The `*Needs:*` line cites ConcreteFusionCategories §§0.1, 4.1, which state none of these, and TensorFibreFunctorsAndReconstruction §4.2, which is weak Hopf reconstruction. A search of the roadmaps on main for bicrossed products and matched pairs of groups, and of the Hopf roadmaps for composition series, found no owner; ExactSequencesOfTensorCategories §1.3 has exact sequences of Hopf algebras but no composition series. The scope section says Hopf-algebra Jordan–Hölder is "not owned" here, which leaves it owned by nobody.

Either state the two prerequisites as targets (here, or as new sections of the Hopf supplier whose subject they are) and cite them, with the two papers in the References; or cut 3.2 to what the cited sections support: the statement for `Vec_G^ω`, `Rep(G)` and group-theoretical categories.

## R05 (P2) — Section 3.3 cites HopfBraidingAndDoubles for twisted doubles, which that roadmap does not contain

The item "HopfBraidingAndDoubles for twisted-double representation categories" (line 264) has no section, and HopfBraidingAndDoubles Layer 3 is the Drinfeld double of an ordinary finite-dimensional Hopf algebra; the words "twisted double" and `D^ω(G)` do not occur in it. The statement used, `Rep(D^ω(G)) ≃ Z(Vec_G^ω)` as braided categories, is QuasiHopfAlgebrasAndTwists §4.2 on main. Replace the item by `QuasiHopfAlgebrasAndTwists §4.2` and list it in the supplier contracts.

## C01 — `Suggested.lean` states no headline and nothing in it asks an implementer for anything

All four theorems are proved and none has a `sorry`: the length statement closes with one rewrite along `card_factors`, and `ofGroupCompositionSeries_eq` is `TauCeti.GroupCompositionSeries.factors_eq` passed through `ext` (I checked both on a separate copy of the file). `FactorProfile` mentions no fusion category, and its `length` field is determined by `factors`, so `Multiset TauCeti.IsoClass` alone is the same type of output. A file that states nothing is correct here: the pinned Mathlib and Tau Ceti have no fusion-category, Tannakian-subcategory or de-equivariantization carrier. The smallest repair is to have the module docstring name the headlines that are not statable (2.2, the solvability criterion of 2.3, the additivity of 3.1, the doubling of 3.3) with the missing carrier for each, and to mark what is kept as a sanity check of the output type.

## C02 — Section 3.1 is stated for a weakly group-theoretical `D`, while the cited Corollary 5.1 says "group-theoretical"

In the cited arXiv version both §5.1 and Corollary 5.1 take `D` group-theoretical (Natale lines 491 and 499). The README's wider statement is true: the argument given there (a tower from a composition series of `G`, each step a central step, concatenated with a series of `D`) uses nothing more, once R02 is supplied. A reader checking the locator finds a narrower statement, so say in 3.1 that the source states the group-theoretical case and that the same proof gives the general one.

## C03 — Two statements of 2.3 are not at the cited locator, and one is not specified

"Additivity of length under concatenation of central steps" (line 207) names no hypotheses: if it means `compositionLength C = compositionLength G + compositionLength D` whenever `Z(C)` has a Tannakian `Rep(G)` with `(E′)_G ≃ Z(D)`, write that. It is not in the paragraphs before §5.1; neither is invariance under the opposite category, which the source uses inside the proof of Corollary 5.5. Likewise the Deligne-product statement of 3.3 is the opening paragraph of §5.4, not Corollaries 5.5–5.6.

## N01 — Process text in the README

Pull-request and issue numbers stand in for roadmap names in nine places (lines 38, 43, 125, 211, 287–288, 293, 313–314), with "after it lands", "publication is gated" and "publication dependencies"; cite `FusionArithmeticAndLifting §…` and `ExactSequencesOfTensorCategories §…` instead. The "Authorship and sources" paragraph (lines 19–22) narrates how the text was produced. The reference to an Internet Archive text extraction with a document id and a line count (lines 322–325) is a locator only the author's tools resolve; the arXiv link suffices, and the published version (Math. Z. 283 (2016), 367–379) could be added.

## N02 — Names in code font that are proposals or lack their namespace

`compositionFactors C` and `compositionLength C` for a fusion category (2.3, 3.1, 3.3) are declared nowhere and coincide with the Tau Ceti names for groups; write them as proposed names in prose. "Tau Ceti group composition-factor addition" in the `*Needs:*` line of 3.1 is `TauCeti.GroupCompositionSeries.factors_add`; `jordan_holder`, `factors_eq`, `compositionFactors`, `compositionLength` and `IsoClass` in the supplier contracts want their `TauCeti.` prefix.

## N03 — Notation

The neutral component of a de-equivariantization is `(B_G)ₑ` in 1.1 and `B_G⁰` in 1.2–1.3, and only `(E′)_G` is introduced in the conventions; `⊂` is used both for the tower and for non-strict inclusion.

## Questions for the author

- 0.1 says the proof "must use the correspondence between intermediate extension subcategories and normal subgroups" (the source's Proposition 2.1, from the universal grading group). Which section supplies it? FusionExtensionsAndBrauerPicard §2.1 is about components of a grading, and PivotalSpherical Layer 9 on main has only the pointed example. I did not search BasedRingsAndFusionGradings at its open head.
- In the third case of 2.1, two Tannakian subcategories that centralize each other and meet in `Vect` generate `Rep(G × L)` (the source cites Müger for it). I did not find this in BraidedFusionAndModularData §0.1 or §0.2; is it meant as part of 2.1 or taken from a supplier?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 series is composition iff factors simple (Def 3.1, Lemma 3.2) | `Vect ⊂ Vec_{ℤ/2}`; insert trivial step | factor `ℤ/2` simple; refinement `Vect ⊂ Vect ⊂ Vec_{ℤ/2}` has factors `1, ℤ/2`, length 2 > 1 | false as defined | R01 |
| 0.1 with nontrivial factors | `C_{i−1} ⊊ D ⊊ C_i`, `G_i` simple | `G_D/K` normal in `U/K = G_i`, so `D` is an end term | true | none |
| 0.2 central series, equivalence (Def 3.5) | `C = Vect`; `Rep(G) ≃ Rep(L)` | `n = 0`, empty family; symmetric equivalence gives `G ≅ L` | well defined | none |
| 0.3 induced central series (Remark 3.6) | `Vec_{ℤ/2}` over `Vect` | `Z = ` toric code, `E = ⟨e⟩`, `E′ = E`, `(E′)_G = Vect = Z(Vect)` | true; input unowned | R02 |
| 1.1 (Prop 4.2, Lemma 2.3) | toric code, `E = ⟨e⟩`, `D = ⟨m⟩`; `D = ⟨1⟩` | `F(m)` in degree 1 of `Vec_{ℤ/2}`, `FPdim` 2 = 2; `m ∉ E′`, image not neutral | consistent | R03 (citation) |
| 1.2 (Lemma 4.1) | `Z(Vec_{ℤ/p})`, `E = {(0,χ)}`, `K = {(a,0)}`; primes `p ≠ q` | both neutral parts `Vect`; for `p ≠ q` bicharacter trivial, so `K ⊂ E′` and hypothesis fails | true; "prime dimension" forces equal primes | none |
| 1.2 general | `P = E∨K`, `b(e,k) = ζ ≠ 1` | `P` hyperbolic, `B ≃ P ⊠ P′`, `E′_G = P′ = K′_L` | true | none |
| 1.3 (Lemma 4.3) | `L = 1`; `L = G₁` | `G = G₁`: both sides `B_{G₁}⁰`; `G = 1`: both sides `B_{G₁}⁰` | true | none |
| 1.4 (Lemma 2.4, Prop 2.5) | `E = Vect`; `E ∩ D_e = Vect` | first lies in `D_e`; second: `FPdim E_h = 1`, `E` pointed with group `H ◁ G` of prime order | true | none |
| 2.1 three cases (proof of Thm 4.4) | `E = K`; `F(K)` pointed; `K ⊂ E′` | `G ≅ L`; `G ≅ L ≅ ℤ/p` and 1.2; `J ≃ Rep(G×L)`, lengths `r+1 = n−1 = m−1` | matches source | R02 |
| 2.2 Jordan–Hölder (Thm 4.4, §5) | `Rep(S₃)`, `Vec_{S₃}`; `Vec_{ℤ/4}` | both `{ℤ/2, ℤ/3}`; `{ℤ/2, ℤ/2}` | true | none |
| 2.3 solvable iff factors cyclic of prime order | `Vect`; `Rep(S₃)`; `Rep(A₅)` | empty, solvable; `{ℤ/2, ℤ/3}`, solvable; `{A₅}`, not solvable | true | C03 |
| 3.1 additivity (Cor 5.1) | `Vec_{ℤ/4}` over `Vec_{ℤ/2}`; `Rep(S₃) = (Vec_{ℤ/3})^{ℤ/2}`; `G = 1` | `1 + 1 = 2`; `{ℤ/2} + {ℤ/3}`; `0 + ℓ(D)` | true | C02, R02 |
| 3.2 (Cor 5.2–5.3, Ex 5.4) | `S₅ = S₄·C₅`; `S₆ = S₅·C₆` | category `{A₅, ℤ/2}`, length 2; Hopf factors: 4 + 1 = 5; category length 2, Hopf 2 + 2 = 4 | lengths differ, as stated | R04 |
| 3.3 centre doubles (Cor 5.5–5.6) | `Vec_{ℤ/2}`; `G = ℤ/4`, `L = (ℤ/2)²` | `Z` Morita to `Vec_{(ℤ/2)²}`: `{ℤ/2, ℤ/2}`, `2·1 = 2`; both `{ℤ/2, ℤ/2}`, condition met | true | R05 |
| `FactorProfile`, `ofGroupCompositionSeries_eq` | one-tactic probe on a copy | `rw` closes the length statement; `ext _ _ (s.factors_eq t)` closes the last | padding | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FusionExtensionsAndBrauerPicard §2.1 | yes | partly | components of a grading; not the normal-subgroup correspondence (question) |
| 0.1 | ConcreteFusionCategories §§0.1, 4.1 | yes | yes | `Vec_G^ω` for the example |
| 0.2 | TensorMoritaAndCentres §§3.1–3.3 | yes | yes | the centre |
| 0.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | §3.2 gives the braided quotient of `E′` |
| 0.2 | BraidedFusionAndModularData §0.1 | yes | yes | centralizer |
| 0.3 | TensorMoritaAndCentres §§2.2, 3.2–3.3 | yes | partly | Morita transport only; R02 |
| 0.3 | FusionExtensionsAndBrauerPicard §1.1 | yes | no | `BrPic ≃ Aut_br(Z)`; R02 |
| 1.1 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes | yes | normality missing, R03 |
| 1.1 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 1.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes | yes | |
| 1.2 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 1.3 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 1.3 | FusionExtensionsAndBrauerPicard §4.1 | yes | yes | crossed extensions |
| 1.4 | TensorGroupActionsAndEquivariantization §§3.1–3.2 | yes | yes | |
| 1.4 | FusionExtensionsAndBrauerPicard §§2.1, 4.1 | yes | yes | |
| 2.1 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 2.2 | TensorMoritaAndCentres §§2.2, 3.2–3.3 | yes | yes | Morita invariance |
| 2.3 | FusionArithmeticAndLifting §0.2 | yes, open head | yes | solvable predicate |
| 3.1 | TensorGroupActionsAndEquivariantization §§1.1, 1.3 | yes | yes | `C^G` Morita to `C ⋊ G` |
| 3.1 | FusionExtensionsAndBrauerPicard §4.2 | yes | yes | |
| 3.2 | ConcreteFusionCategories §§0.1, 4.1 | yes | partly | nothing on Hopf factors; R04 |
| 3.2 | TensorFibreFunctorsAndReconstruction §4.2 | yes | no | weak Hopf reconstruction; R04 |
| 3.3 | PivotalSpherical §§6.4, 11.1–11.4 | yes | yes | Deligne product, fusion centre |
| 3.3 | TensorMoritaAndCentres §§3.1–3.3 | yes | yes | |
| 3.3 | HopfBraidingAndDoubles (no section) | roadmap yes | no | R05 |

- Source locators checked against the text: 13 of 13 targets, 21 numbered items of Natale (arXiv v2), all at the stated numbers.
- Library declarations opened at the pin: `TauCeti.GroupCompositionSeries`, `.extension`, `.jordan_holder`, `.factors`, `.card_factors`, `.factors_eq`, `.factors_add`, `TauCeti.compositionFactors`, `TauCeti.compositionLength` (all in `TauCeti/GroupTheory/CompositionSeries/`), `TauCeti.IsoClass` (`TauCeti/Algebra/Category/Grp/FiniteGrp.lean`).
- Cross-roadmap citations resolved: 25 (table above), on main and at the open heads of FusionArithmeticAndLifting and ExactSequencesOfTensorCategories.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no error, no warning, no `sorry`. The five elaborated types were compared with the README; no section variables are involved.
- Automatic checks: one failed (pull-request numbers in the README), real, raised as N01. No change outside the folder.
- Downstream use: Theorem 2.2 (README summary), 6 clauses: fusion category over `k` → PivotalSpherical Layers 6 and 11; weakly group-theoretical → FusionArithmeticAndLifting §0.2; central step → 0.2 with TensorGroupActionsAndEquivariantization §3.2 and BraidedFusionAndModularData §0.1; simple factors → Mathlib `IsSimpleGroup`; equivalence of factor families → 0.2, `Multiset TauCeti.IsoClass`; existence of a composition series → 0.3, no provider for its input (R02).
- Downstream use: additivity of 3.1, 3 clauses: profile → 2.2; crossed product and Morita witness → TensorGroupActionsAndEquivariantization §1.3; extension step is a central step → no provider (R02).

Overlap check: read FusionArithmeticAndLifting, ExactSequencesOfTensorCategories, BraidedFusionWittAndCores, WeaklyGroupTheoreticalBraidImages, FiniteGroupDoubleSubcategories, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization; shared: the extension tower, owner FusionArithmeticAndLifting §0.1 (R03); nothing else.

Source independence: 8 passages compared with 1 source, none shared beyond forced terms; largest share Natale, 13 of 13 source lines; contents compared with Natale: the layers run in the order of its §§3, 4, 5, which the `*Needs:*` lines of 2.1 and 3.1–3.3 force, and their scopes differ (Layer 1 joins §2.3 with the lemmas of §4, Layer 2 joins Theorem 4.4 with the opening of §5, 3.2 joins §§5.2–5.3): independent.

Research link: the headline is Natale's Jordan–Hölder theorem (Math. Z. 283, 2016) for the weakly group-theoretical categories of Etingof–Nikshych–Ostrik (Adv. Math. 226, 2011); its invariants give a necessary condition for braided equivalence of twisted doubles. Rests on the source, §§1 and 5.

Scope: mainstream mathematics — headline targets are in S. Natale, Mathematische Zeitschrift 283 (2016), 367–379 (venue verified in Crossref; text read on arXiv); notions from Etingof–Nikshych–Ostrik, Adv. Math. 226 (2011), per the source's bibliography. Author of the paper is not the pull request's author. Suppliers are roadmaps on main; no carrier at the pins.

## Not verifiable

- The section pointers of the reference list into Etingof–Gelaki–Nikshych–Ostrik (§§4.14, 7.12, 8.20, 9.6–9.8), and the entries for Etingof–Nikshych–Ostrik and Gelaki–Nikshych, carry no statement of the README and were not opened.
- The text of Theorem 1.3 of Etingof–Nikshych–Ostrik was read only as Natale quotes it (Natale line 322).
- The description's counts of other tools' results (roadmaps valid, section check) were not rerun.

## Source issues

- **Gap** in Natale at Definition 3.1 and Lemma 3.2, printed p. 7: the source allows non-strict inclusions and arbitrary finite factor groups, so a trivial step refines any series; it should be that factor groups are nontrivial; affects a stated result.
- **Misprint** in Natale at Definition 3.5, printed pp. 8–9: the source says equivalence is a bijection of the index sets starting at 0; it should be a bijection of the steps 1 to n with 1 to m; affects nothing.
- **Misprint** in Natale at the proof of Theorem 4.4, printed p. 11: the source says the neutral part for `L` is the centre of the term of index n−1 of the second series; it should be index m−1; affects nothing.
- **Misprint** in Natale at §5.1 and Corollary 5.1, printed p. 12: the source says `D` is group-theoretical; it should be weakly group-theoretical, which is what the proof uses; affects nothing.
- **Error** in Natale at Example 5.4, printed p. 14: the source says, for n ≥ 5, the Hopf factors include the group algebra of the alternating group on n−1 letters; it should be n ≥ 6, since for n = 5 that group is not simple; affects nothing.

## For the human reviewers

- Licence: the README's reference list (lines 322–325) points to an Internet Archive text extraction of the arXiv paper, with a document id of the author's tooling; I could not classify that host. The arXiv copy itself was the one read.
