# Review of FiniteGroupCentralAlgebras (pull request #6691 at 95c386f)

**Verdict:** accepted

**Summary.** Accepted: this head repairs all four findings of the previous review, and I found no new one. Every identity, Check and worked value I recomputed holds, the two Lean headline statements say what the README says, and each source locator is where the README puts it in Davydov's v1 text, including the README's four stated departures from the printed formulas. There are three small corrections and one format note, none blocking. One point is left for the human reviewers: a source erratum recorded by the previous review was wrong and should be withdrawn.

## C01 — `metadata.toml` lacks `core = true`

`TauCetiRoadmap/FiniteGroupCentralAlgebras/metadata.toml` has the single line `topic = "math.QA"`. The roadmap is algebra (commutative algebra objects in a braided tensor category and their characters), and the six roadmaps it consumes (ConcreteFusionCategories, QuasiHopfAlgebrasAndTwists, TensorGroupActionsAndEquivariantization, TensorMoritaAndCentres, PivotalSpherical, CohomologyOfGroups) all carry the key on main. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## C02 — The module docstring of `Suggested.lean` says the pin has no finite graded subcategory, but Tau Ceti's `VecTwisted` is that subcategory

The docstring says that `TauCeti.TwistedGradedObject` "does not by itself specify the finite-support, finite-dimensional graded subcategory". That is true of the declaration named, but a reader concludes that the carrier of `Vec_G` is missing at the pin. It is not: `TauCeti.VecTwisted R G c` (in `TauCeti/CategoryTheory/GradedObject/VecTwisted.lean`) is the full subcategory of twisted graded modules with finite support and finite projective components, monoidal and rigid for a group.

What is still missing for the classification headlines is the rest of the docstring's list: the graded-action realization of the centre of that category (QuasiHopfAlgebrasAndTwists §4.2), the algebra coordinates built on it, and a category of local modules. The smallest change is to name `TauCeti.VecTwisted` as the existing carrier and keep those three as the missing ones. Whether the headlines are statable does not change.

## C03 — The description does not say that the pull request adds a new roadmap

The description speaks of "The revision" and of a "PR diff against the merged main … confined to" three files, which reads as a change to a roadmap already on main. The roadmap is not on main: the pull request adds the folder `TauCetiRoadmap/FiniteGroupCentralAlgebras/` whole (six sections in three layers, ten Lean declarations). One sentence saying so, for instance "This pull request adds the new roadmap FiniteGroupCentralAlgebras", would make the text match the change.

## N01 — The reference gives only the arXiv version of [D]

The article is published: A. Davydov, *Modular invariants for group-theoretical modular data. I*, Journal of Algebra 323 (2010), no. 5, 1321–1348. Adding that line to the reference, while keeping the v1 locators as they are, shows the reader the refereed version.

## Earlier findings

- R01 (no `Suggested.lean`): repaired. The file is present, elaborates with `sorry` as its only warning, and states the inner-product identity and the induced-character formula on real carriers; its docstring names the classification, local-module, product and S₃ headlines as not statable.
- R02 (CohomologyOfGroups §6.1 cited for unit-valued cocycles and conjugation): repaired. The Needs lines now read "Mathlib multiplicative cocycles and coboundaries with trivial coefficient action" and "CohomologyOfGroups §1.1", and §1.2 says "This pair-level algebra transport is a target here; a map on H² alone does not supply it."
- R03 (local modules over a general k against a ℂ-linear supplier): repaired by the first option. Conventions: "all statements about local modules (including §§0.2 and 1.2) use k = ℂ."
- R04 (§0.1 planning again what QuasiHopfAlgebrasAndTwists §§4.2–4.3 state): repaired. §0.1 opens "Consume QuasiHopfAlgebrasAndTwists §§4.2–4.3 at ω = 1" and "Consume the supplier's orthogonality and completeness for its simple labels".
- C01 (locators): repaired; each section has a Source paragraph, and §3.5 is cited for the quadruple classification. C02 (ModularDataClassificationCertificates): repaired. N01 (displays): repaired.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 pairing, and Lean `character_inner_product` | G = 1; G = C₃, V = W = character ω in degree e; general G by classes | G = 1: dim V · dim W. C₃: (1+1+1)/3 = 1; unconjugated 0. General: Σ over classes of dim Hom over C_G(x) = (1/|G|) Σ_x Σ_y | holds | none |
| `character_inner_product`, need for both `IsInternal` | d x = ⊥ for all x, V ≠ 0 | left side counts all intertwiners V → W, right side 0 | hypotheses needed, present | none |
| 0.1 Source: v1 pairing conjugates the second factor | page 14 drawing operators | a rule 29.6 pt wide starts at the second factor's first glyph, 9 pt above its baseline | README's sentence true | none |
| 0.2 induced object and Check | G = H = C₂, B = k; H = 1; H = G | [s,1] = [e,s·1] = [e,1], product [e,1] ≠ 0; H = 1: k^G of dim |G|; H = G: a ↦ a(e) | true | none |
| 0.2 grading under the action | (t·a)(g) = a(t⁻¹g) | value lies in B at g⁻¹(txt⁻¹)g, so t·a has degree txt⁻¹ | consistent | none |
| 1.1 three conditions | action, multiplicativity, braided commutativity with x_f ⊗ y ↦ f·y ⊗ x_f | ε_gh(f) = ε_g(hfh⁻¹)ε_h(f); second as stated; e_f e_g = ε_f(g)γ(fgf⁻¹,f)e_fg | equal [D] (8)–(10) | none |
| 1.1 gauge conditions; F = H formula | φ(e_f) = c(f)e′_f; third condition at (h,f) | γc(fg) = c(f)c(g)γ′; ε_h(f)c(hfh⁻¹) = c(f)ε′_h(f); ε_h(f) = γ(h,f)/γ(hfh⁻¹,h) | as stated | none |
| 1.1 Check, C₃ × C₃ | γ = ω^(x₁y₂), x = (1,0), y = (0,1) | ε_y(x) = ω^(0−1) = ω²; reversed ratio ω | true, separates the two | none |
| 1.1 against Mathlib `IsMulCocycle₂`, `IsMulCoboundary₂` | trivial action | f(gh,j)f(g,h) = f(h,j)f(g,hj); x(h)x(g)/x(gh) | same as README's γ and c(f)c(g)/c(fg) | none |
| 1.2 transport along t | generators t·e_f in degree tft⁻¹ | product γ(f,g) t·e_fg; (tht⁻¹)·(t·e_f) = ε_h(f) t·e_hfh⁻¹ | γᵗ, εᵗ as stated | none |
| 1.2 trivializing iff F = H; Checks | H = 1; H = G, F = 1; G = 1 | k^G, local modules Vec; 𝟙, local modules C_G; k | true | none |
| 1.2 dimension and twist | A(H,H,γ) | [G:H]·|H| = |G|; ε_f(f) = γ(f,f)/γ(f,f) = 1 | true | none |
| 2.1 formula, and Lean `induced_character` | fibre over gH in degree x | y fixes it iff g⁻¹yg ∈ H, then acts by g⁻¹yg on B at g⁻¹xg; t = g⁻¹, each coset counted |H| times | as stated; same direction for both arguments | none |
| 2.1 Check | (e,e); H = G = C₃ × C₃ | [G:H]|F|; one coset, sum is 9·χ_B/9 | true | none |
| 2.1 equal characters | H = G, γ a coboundary on ⟨x,y⟩ | γ(y,x)/γ(x,y) = 1 for commuting x, y | same character as the trivial class | none |
| 2.2 four S₃ characters | H = S₃, C₃, C₂, 1 | degree e: k; triv ⊕ sign; triv ⊕ 2-dim; regular. 3-cycles: 2, 4, 0, 0. Transpositions: 3, 0, 3, 0 | χ₀+χ₃+χ₆; χ₀+χ₁+2χ₃; χ₀+χ₂+χ₆; χ₀+χ₁+2χ₂, each of dimension 6 | none |
| 2.2 class A₃ ⊃ {e} | induction of the 9 simples of C_C₃ | (e,1) ↦ χ₀+χ₁; (e,ω^±1) ↦ χ₂; (a,π), (a⁻¹,π⁻¹) ↦ the same χ₃, χ₄ or χ₅ | each χ_i, i = 2..5, twice | none |
| one-tactic probe of the two theorems | `simp`, `rfl`, `simp` with the definitions unfolded, `exact?` | none closes either | not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ConcreteFusionCategories §0.1 | yes | yes | graded carriers and their morphisms |
| 0.1 | QuasiHopfAlgebrasAndTwists §§4.2–4.3 | yes | yes | graded modules with conjugation action, centre equivalence over k; orthonormal simple characters over ℂ |
| 0.1 | PivotalSpherical §§2.1, 3.1–3.4 | yes | yes | traces, dual bases, split simple families |
| 0.2 | TensorGroupActionsAndEquivariantization §0.3 | yes | yes | ℂ-linear; right modules, locality, relative tensor product, descended braiding |
| 0.2 | TensorMoritaAndCentres §0.1 | yes | yes | balanced tensor products |
| 1.2 | TensorGroupActionsAndEquivariantization §0.3 | yes | yes | over ℂ, as §1.2 now is |
| 1.2 | CohomologyOfGroups §1.1 | yes | yes | `c_g` for `H ≤ G`, `M : Rep k G`, any commutative ring k, so ℤ and a trivial module are covered |
| 2.2 | PivotalSpherical §6.4 | yes | yes | Deligne product of finite semisimple categories with split simples |
| 2.2 | QuasiHopfAlgebrasAndTwists §§4.2–4.3 | yes | yes | S and T over ℂ |

- Downstream use: classification by (H,F,γ,ε) up to conjugation and gauge, 6 clauses: `C_G` → QuasiHopfAlgebrasAndTwists §4.2; algebra object, commutative → Mathlib `MonObj`, `IsCommMonObj`; separable, connected → Conventions; induction → §0.2; γ, gauge → Mathlib `IsMulCocycle₂`, `IsMulCoboundary₂`; transport of (γ,ε) → §1.2.
- Downstream use: A(H,F,γ,ε) trivializing iff F = H over ℂ, 3 clauses: algebra → §§0.2, 1.1; local modules with tensor product → TensorGroupActionsAndEquivariantization §0.3; transport through induction → §0.2.
- Downstream use: induced-character formula, 3 clauses: character → §0.1 and `character`; induced object → §0.2 and `inducedPiece`; sum over t → Mathlib finite sums. In Lean as `induced_character`.
- Source locators checked against the text of [D] v1: 22 (Prop. 2.3.2; the separability convention p. 5; Props 3.1.1, 3.1.3; the pairing p. 14; Prop. 3.2.2; Lemma 3.3.1; Thm 3.3.2; Remark 3.3.4; Cor. 3.3.5; Lemma 3.4.1; Prop. 3.4.2 with (8)–(10); Lemma 3.4.3; Thm 3.4.4; the coordinates p. 19; Thms 3.5.1, 3.5.3; Remarks 3.5.2, 3.5.4; Prop. 4.1.1; Cor. 4.1.2; Lemma 4.1.3; §4.2 p. 27). Printed pages agree with the README throughout.
- Library declarations opened at the pins: `groupCohomology.IsMulCocycle₂`, `groupCohomology.IsMulCoboundary₂`, `Rep.ofMulDistribMulAction`, `TauCeti.TwistedGradedObject`, `TauCeti.VecTwisted`, `TauCeti.BalancedCategory`; no category of local modules at either pin.
- Elaboration: `Suggested.lean` elaborates, two `sorry` warnings and nothing else. The elaborated types of all ten declarations were compared with the README; the two theorems keep `[Fintype G]` and both `FiniteDimensional` instances, and the definitions need neither.
- Dependency check: `depcheck: 99 roadmaps, 420 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. All the automatic checks passed at this head.
- Headlines: the inner-product identity and the induced-character formula are stated; the parameter classification, the trivializing criterion, the product-group statement and the S₃ count are named in the docstring as not statable, for want of the graded-action centre, its algebra coordinates, local modules and the Deligne product. I agree: stating them would need the algebra A(H,F,γ,ε) as an object of the centre, which is itself a construction of §§0.2–1.1.
- Filed text: none found.

Overlap check: read FullCentresAndModularInvariants, FiniteGroupDoubleSubcategories, BraidedFusionWittAndCores, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, FusionExtensionsAndBrauerPicard; nothing shared (FullCentresAndModularInvariants leaves group-theoretical character tables and the classes of Lagrangian algebras outside its scope; the graded-action model and simple-character orthogonality are now consumed from QuasiHopfAlgebrasAndTwists §§4.2–4.3).

Source independence: 16 passages compared with 1 source ([D]), none shared beyond formulas the mathematics forces; largest share [D], all 22 locators; contents compared with [D]: independent (0.2 draws on §§2.3, 3.3 and 3.5, 1.1 on §§3.2 and 3.4, 1.2 on §§3.3–3.5, 2.2 on §§3.1, 3.5 and 4.2; the order is forced by the Needs lines 0.2 → 0.1, 1.1 → 0.2, 1.2 → 1.1, 2.1 → 1.2, 2.2 → 2.1).

Research link: the roadmap states the classification of commutative separable algebras in `Z(Vec_G)` of Davydov (2010); its trivializing algebras over G × G are the algebra-level modular invariants that the full-centre theory of Kong–Runkel, planned in FullCentresAndModularInvariants, compares with Morita classes. Rests on [D] and the README's scope section.

Scope: mainstream mathematics — the headline targets are Theorems 3.5.1 and 3.5.3, Proposition 4.1.1 and §4.2 of A. Davydov, Journal of Algebra 323 (2010), no. 5, 1321–1348; venue verified in the Crossref record of DOI 10.1016/j.jalgebra.2009.11.041. The author of the source is not the pull request's author. The lowest rung consumes roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- No page renderer was available, so the displays of [D] were read from the text extraction, and the overline on p. 14 from the page's drawing operators. Whether the proof of Corollary 4.1.2 prints an inverse on its second cocycle factor could not be seen; the README's statement about it does not depend on that.

## Source issues

- **Error** in D at §3.5, the definition of A(H,F,γ,ε), printed p. 19: the source says the product of two spanning elements carries a delta on the chosen group elements; it should compare the cosets and transport the second factor by the element of H relating them; affects a stated result.
- **Error** in D at Corollary 4.1.2 and its proof, printed p. 25: the source says y acts on e_x by ε_x(y), giving the ratio of γ(x,y) to γ(y,x); by Proposition 3.4.2 and (10) it should be ε_y(x), the inverse ratio; affects a stated result.
- **Misprint** in D at Lemma 3.4.3, printed p. 18: the source says the second condition ends with ε′ evaluated at g; it should be evaluated at f; affects nothing.
- **Misprint** in D at Theorem 3.3.2, printed p. 15: the source says local left modules; it should say right modules, which its proof and §2.3 use; affects nothing.
- **Misprint** in D at §4.2, the list of simple labels, printed p. 27: the source says the label ((123),π₀) twice; it should list π₀, π₁, π₂; affects nothing.

## For the human reviewers

- **Errata register.** The previous review of this folder recorded an Error in D at the pairing of p. 14 (no conjugation). That was a misreading of a text extraction that drops the overline: v1 prints the second factor conjugated. Please withdraw that entry.
