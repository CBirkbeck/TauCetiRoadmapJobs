# Review of EquivariantizationFiberFunctors (pull request #6843 at 86c18bd)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding: `Suggested.lean` declares again the normalized factor-set predicate and the inverse-cocycle statement that the pinned Tau Ceti already has, although the README's own supplier contract says the existing carriers are used. The mathematics of all nineteen sections agrees with the sources at their locators, and every cited supplier section exists on main. There are five small corrections and two format notes, none blocking; nothing is left for a human to decide beyond the final approval.

## R01 (P2) — `Suggested.lean` restates the pinned Tau Ceti factor-set class and its inverse instance under new names

An implementer who follows the file would build a second, incompatible copy of the scalar-cocycle API that sections 0.3, 2.1 and 2.2 are meant to consume, and every later statement about `k_α[H]` would need a bridge between the two.

`IsNormalizedScalarCocycle α` (lines 14–16) is `TauCeti.IsFactorSet α` of `TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`: the same cocycle identity with the two sides commuted, the same normalization `α 1 g = 1`, and `α g 1 = 1`, which is `TauCeti.IsFactorSet.one_right` there. I proved the equivalence `IsNormalizedScalarCocycle α ↔ TauCeti.IsFactorSet α` in four lines on a copy of the file. With it, `inverseScalarCocycle_normalized` (lines 29–32) is exactly the pinned instance `TauCeti.IsFactorSet.inv`. The README says, under "From Mathlib and Tau Ceti", "Use the existing twisted algebra and scalar group-cohomology carriers"; the file does not.

The smallest change: delete `IsNormalizedScalarCocycle` and `inverseScalarCocycle_normalized`, and state whatever is kept on `[TauCeti.IsFactorSet α]`, importing `TauCeti.Algebra.MonoidAlgebra.Twisted.Basic`. Targets of 0.3 are statable on the pinned carriers and would be real tests; both of these elaborate at the pins:

```lean
theorem natCard_isSquare_of_isSimpleRing {G k : Type*} [Group G] [Finite G] [Field k]
    [IsAlgClosed k] (α : G → G → kˣ) [TauCeti.IsFactorSet α]
    (h : IsSimpleRing (TauCeti.twistedMonoidAlgebra k G α)) : IsSquare (Nat.card G) := by
  sorry

theorem subsingleton_schurMultiplier_of_isCyclic (k G : Type) [Field k] [IsAlgClosed k]
    [Group G] [Finite G] [IsCyclic G] : Subsingleton (TauCeti.schurMultiplier k G) := by
  sorry
```

## C01 — The two remaining Lean theorems are identities in the commutative group `kˣ` on free functions and ask an implementer for nothing

`changeScalarCocycle_change` closes on a copy of the file with `ext g h; simp [changeScalarCocycle]; ring`, and `changeScalarCocycle_normalized` is the same kind of rearrangement; neither names an object the roadmap builds. If they are kept as sanity checks of the coboundary convention of 2.1, say so in their docstrings and state them on `TauCeti.IsFactorSet`; the comparison they stand for is that the twisted algebras of `α` and of its change are isomorphic, which the pin has as `TauCeti.TwistedMonoidAlgebra.homOfCoboundary`.

## C02 — The module docstring does not say which headline theorems are not statable, or what each lacks

It says only that "the higher-category classification is specified there on existing supplier carriers". The headlines are the classification of 3.1, the Hopf realization of 3.3, the gauging theorem of 4.3 and the prime cyclic case of 4.4. None is statable at the pins: the pinned Mathlib and Tau Ceti have no finite tensor category with exact module categories, no equivariantization `C^G` of a tensor category and no equivariant module category (I searched the pinned Tau Ceti for these carriers and found fibre functors only for comodule categories and Tannakian representation categories). Name the four theorems and these missing carriers in the docstring.

## C03 — The locators into GGM, GM and MM are labels of the TeX sources, which a reader of the arXiv PDF cannot find

`prop:fiber_rank_one`, `equiv-pairs` and the rest appear nowhere in the PDFs. Matching by content, the GGM labels are: `prop:fiber_rank_one` Proposition 3.1; `prop:mod_cat_equivariantization` Proposition 2.2; `def:conjugate_equivariant_module_categories` Definition 2.3; `thm:conjugacy_equivariantization` Theorem 2.4; `def:obstruction_cocycle` Definition 3.2 with equations (7)–(8); `prop:obstruction_cocycle_properties` Proposition 3.3 with (9); `prop:structure_MH` Proposition 3.4; `cor:rank_one_MH` Corollary 3.5; `thm:main_classification` Theorem 3.6; `cor:cohomologically_trivial` Corollary 3.7; `thm:gauging_clifford_fiber_functors` Theorem 5.4 (with Definitions 5.1–5.2 and Remark 5.3 for 4.1–4.2); `cor:prime_cyclic_gauging` Corollary 5.5; the equation labels of 1.1 are (2)–(6). In GM the statements used are Definition 3.1 with (3.2)–(3.3), Lemma 3.3 and Proposition 3.4(1)–(5); in MM, Proposition 4.2, Proposition 4.3, Lemma 4.4, Lemma 4.5, Definition 5.10, Lemma 5.11, Proposition 5.12 and Theorem 5.13. Replace each label by the number (I could not confirm which label carries which number, only which statement each section uses).

## C04 — Sections 0.1 and 4.1 do not say that ConcreteFusionCategories §3.3 already states their Tambara–Yamagami instances

ConcreteFusionCategories §3.3 (on main) identifies rank-one module categories with fibre functors, with the change of linear equivalence and the Hopf comparison, and builds the modules of a `C₂`-graded category from both subgroups of `C₂` by induction and extension. Its setting is `C = TY(A, χ, τ)`; 0.1 and 4.1 here are the statements for a general finite tensor category and a general graded fusion category. A reader cannot tell from this README that the two are the same construction. Add one clause to each of 0.1 and 4.1 (or to "Scope and ownership") saying that ConcreteFusionCategories §3.3 is the Tambara–Yamagami case.

## C05 — Section 4.2 lists FusionExtensionsAndBrauerPicard §4.1 as a need, but nothing in it uses that section

FusionExtensionsAndBrauerPicard §4.1 classifies braided `G`-crossed extensions by a lift to the Picard 2-group with its `O₃` and `O₄` obstructions. Section 4.2 takes a `G`-crossed braided `E` with its action `ρ` as given, which is the carrier of TensorGroupActionsAndEquivariantization §3.1, already on the same line; the contract itself says "No O₃/O₄ classification is needed". As written the line puts 4.2 behind the obstruction theory. Drop §4.1 from the needs of 4.2 and from the contract, or say which statement of it is used.

## N01 — No name of `Suggested.lean` appears in the README, and the docstring lacks the usual title

The five Lean names are mentioned in no section, so a reader cannot match 2.1's change-of-choice statement to its formal one; the module docstring has no "…: target signatures" title.

## N02 — Process wording in the timeless text

"until their suppliers exist" (From Mathlib and Tau Ceti) and "The full explicit application proofs are not independently qualified here" (References, GGM) describe the state of the work, not the mathematics.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 rank-one modules ↔ fibre functors | `C = Vect`, `G = 1`; `k[ε]/(ε²)`-mod | one module structure, one fibre functor; one simple class but not `Vect` | agrees with GGM Prop. 3.1, EGNO Prop. 7.3.3, Ex. 7.4.6 | C03, C04 |
| 0.2 `M^H` semisimple iff `M` is | `C₂` trivial on `Vect` | `M^H = Rep(C₂)`, semisimple in char 0; forward step: `m` summand of `⊕ U_h m`, projective | agrees with GGM §3.2 | none |
| 0.3 nondegenerate cocycles | `C₂×C₂`, `α = (−1)^{bc}`; trivial `α`; `C_n` | `α(x,y)/α(y,x) = (−1)^{bc−ad}` nondegenerate, `M₂(k)`, `4 = 2²`; `k⁴`; `H² = kˣ/(kˣ)ⁿ = 1` | true | R01 |
| 0.5 type-1 pairs | `D = Vec_G` regular module | `|G|` copies of `Vect`; occurrence stabilizer `{e}`, `Ind = Vec_G`; class stabilizer `G` would give rank 1 ≠ `|G|` | README's occurrence convention needed; MM Def. 5.10, Prop. 5.12 | source issue |
| 1.1 `(C⋊H)`-module structure | `[X,g]⊗[Y,h]` on `m` | both bracketings reach `X·T_g(Y)·U_{gh}m` through `c^g` then `μ_{g,h}` | agrees with GGM (6), GM after Lemma 3.3 | C03 |
| 1.2 `C^G`-action on `M^H`, exactness | formula for `ṽ_h` | `(u_h ⋅ v_h) c^h_{X,m}` on both sides | GM Lemma 3.3, Prop. 3.4(1)–(3); MM Lemma 4.5(1) | C03 |
| 1.3 subgroup data from an exact module | hypotheses | indecomposable exact in, indecomposable exact underlying out | GGM Prop. 2.2(2), GM Prop. 3.4(4) | none |
| 1.4 conjugate pairs | `h ∈ aRa⁻¹`; `C = Vect`, `G` abelian | `a⁻¹ha ∈ R`; distinct subgroups give distinct classes | GGM Def. 2.3, Thm 2.4 | none |
| 2.1 obstruction cocycle | multiplier on `Hom(X,Y)`, `Hom(Y,X)`; change `b_h f_h` | `ρ_gρ_h = α⁻¹ρ_{gh}`; `σ_gσ_h = α σ_{gh}`; `α' = b_g b_h b_{gh}⁻¹ α` | Conventions and GGM (7)–(9) agree | none |
| 2.2 orbit blocks | right action `φ·e_g = ρ_g⁻¹φ` | `(φ·e_g)·e_h = α(g,h) φ·e_{gh}` | right multiplier `α`, as stated | none |
| 2.3 rank-one criterion | `C₂` swapping `Vect²`; trivial `H` on `Vect²` | one orbit, trivial stabilizer, rank 1; two orbits, rank 2 | GGM Cor. 3.5 | none |
| 3.1 classification | `C = Vect`: `G = C₂`; `G = C₂×C₂` | 1 class (`H = e`); 2 classes (`H = e`, `H = G` with the nondegenerate class) | matches fibre functors of `Rep(G)`; GGM Thm 3.6 | C02 |
| 3.2 cyclic specialization | `C = Vect`, `G = C_p` | `H` free on one point forces `H = e`: 1 class | GGM Cor. 3.7 | none |
| 3.3 Hopf realization | `C = Vect`; Sweedler `H₄` | `dim A = |G|`; `FPdim Rep(H₄) = 4 = dim H₄` | EGNO Thms 5.3.12, 5.4.1 | C02 |
| 4.1 Clifford data | `E = Vec_G`, `B = Vect` | `(S, Vect, ψ)` induces `M(S,ψ)` with `[G:S]` rank-one summands | GGM Def. 5.1; all `Vec_G`-modules | C04 |
| 4.3 gauging theorem | hypotheses and relation | tuples up to conjugacy of the associated equivariant modules | GGM Thm 5.4 | C02 |
| 4.4 prime cyclic | `E = Vec_{C_p}`, trivial action | `E^G = Rep(C_p²)` has `p` classes (`H = e`; `p − 1` nondegenerate classes on `C_p²`); branch 1 gives 1, `S = G` is empty, leaving `p − 1` for `S = e` | GGM Cor. 5.5 | none |
| `IsNormalizedScalarCocycle` | against `TauCeti.IsFactorSet` | equivalence proved in 4 lines | duplicate | R01 |
| `inverseScalarCocycle_normalized` | `TauCeti.IsFactorSet.inv` | follows by `exact` through the equivalence | duplicate | R01 |
| `changeScalarCocycle_change` | probe | closes with `ext; simp; ring` | padding | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3, 1.1, 2.1–2.2 | yes | yes | finite models, module functors, exactness |
| 0.1 | TensorMoritaAndCentres §0.2 | yes | yes | module functors and bimodules |
| 0.2 | TensorGroupActionsAndEquivariantization §§0.1, 1.1 | yes | yes | §1.1 has induction and both adjunctions for tensor `C`; 0.2 says how it differs |
| 0.2 | FiniteTensorAndExactModuleCategories §§0.1, 0.3 | yes | yes | |
| 0.3 | RepresentationTheory.InductionRestriction §§7.1–7.4 | yes | yes | §7.1 is not used; §§7.2–7.4 carry the factor sets and `k_α[G]` |
| 0.3 | RepresentationTheory.CharacterTheory §§2.1–2.3 | yes | yes, for the trivial cocycle | the twisted case uses Mathlib's Artin–Wedderburn, listed |
| 0.3 | CohomologyOfGroups §6.1 | yes | yes | normalized cochains |
| 0.4 | TensorMoritaAndCentres §§2.1–2.2 | yes | yes | balanced products |
| 0.4 | FiniteTensorAndExactModuleCategories §§1.1, 2.1–2.2, 3.2 | yes | yes | |
| 0.5 | FiniteTensorAndExactModuleCategories §2.1 | yes | yes | components |
| 1.1 | TensorGroupActionsAndEquivariantization §§0.1–0.2, 1.3 | yes | yes | action, module transport, `C ⋊ G` |
| 1.1 | FiniteTensorAndExactModuleCategories §§1.1, 2.2 | yes | yes | |
| 1.2 | TensorGroupActionsAndEquivariantization §§1.1, 1.3 | yes | yes | Morita witness with handedness |
| 1.2 | TensorMoritaAndCentres §§0.2, 2.2; FiniteTensorAndExactModuleCategories §2.1 | yes | yes | |
| 1.3 | TensorGroupActionsAndEquivariantization §1.3; TensorMoritaAndCentres §2.2 | yes | yes | |
| 1.4 | TensorGroupActionsAndEquivariantization §1.3 | yes | yes | |
| 2.1 | TensorGroupActionsAndEquivariantization §0.1; CohomologyOfGroups §6.1 | yes | yes | |
| 2.2 | RepresentationTheory.InductionRestriction §§7.1–7.4 | yes | yes | §1.2 of the action roadmap is the fusion case, as said |
| 2.3 | FiniteTensorAndExactModuleCategories §0.1 | yes | yes | |
| 3.2 | CohomologyOfGroups §6.1 | yes | yes | |
| 3.3 | NonsymmetricTannakaReconstruction §§1.1–1.3, 2.1–2.4 | yes | yes | coend, finite case, bialgebra, antipode, both duals |
| 3.3 | TensorGroupActionsAndEquivariantization §1.1; FiniteTensorAndExactModuleCategories §0.5 | yes | yes | `FPdim(C^G) = |G| FPdim(C)` is in §1.1 |
| 4.1 | FusionExtensionsAndBrauerPicard §2.1; FiniteTensorAndExactModuleCategories §§2.1–2.2 | yes | yes | component invertibility |
| 4.2 | TensorGroupActionsAndEquivariantization §§0.1, 3.1 | yes | yes | crossed carrier |
| 4.2 | FusionExtensionsAndBrauerPicard §4.1 | yes | no use found | C05 |
| 4.3 | TensorGroupActionsAndEquivariantization §3.1 | yes | yes | |

- Source locators checked against the text: GGM Props 2.2, 3.1, 3.3, 3.4, Defs 2.3, 3.2, 5.1, 5.2, Thms 2.4, 3.6, 5.4, Cors 3.5, 3.7, 5.5, Remark 5.3, equations (2)–(9); GM Def. 3.1, Lemma 3.3, Prop. 3.4; MM Props 4.2, 4.3, 5.12, Lemmas 4.4, 4.5, 5.11, Def. 5.10, Thm 5.13; EGNO Prop. 7.3.3, Ex. 7.4.6, Ex. 7.12.25, Thms 5.3.12, 5.4.1 (33 in four texts).
- Library declarations opened at the pin: `TauCeti.IsFactorSet` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean:116`), `IsFactorSet.one_right` (132), `IsFactorSet.inv` (150), `twistedMonoidAlgebra` (303), `TwistedMonoidAlgebra.homOfCoboundary` (863), `TauCeti.schurMultiplier` (`TauCeti/RepresentationTheory/ProjectiveRepresentation/SchurMultiplier.lean:117`).
- Cross-roadmap citations resolved: 26 rows above, all on main; ConcreteFusionCategories §3.3 read for C04.
- Dependency check: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings only; the five elaborated types the worker recorded were compared with the file, and no binder is lost; the probe copy (equivalence with `IsFactorSet`, the two 0.3 statements) elaborates.
- The worker's automatic checks all passed.
- Downstream use: classification of 3.1, 11 clauses: finite tensor `C` → FiniteTensorAndExactModuleCategories Layer 0; coherent action → TensorGroupActionsAndEquivariantization §0.1; `C^G` → its §1.1; fibre functor up to monoidal isomorphism → Conventions, NonsymmetricTannakaReconstruction Layer 2; `H`-equivariant module → 1.1; exact, indecomposable → FiniteTensorAndExactModuleCategories §2.1; semisimple → 0.2; transitive on `Irr(M)` → 2.1; nondegenerate `α_X` → 2.1, 0.3, `TauCeti.twistedMonoidAlgebra`; conjugacy → 1.4; bijection → 3.1. Not statable in Lean: no tensor-category or equivariantization carrier at the pins (C02).
- Downstream use: gauging theorem of 4.3, 6 clauses: crossed braided `E` → TensorGroupActionsAndEquivariantization §3.1; Clifford datum → 4.1; coherent lift → 4.2; transitivity and cocycle → 2.1, 0.3; relation → 1.4; bijection → 3.1.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization; ConcreteFusionCategories §3.3 owns the Tambara–Yamagami instances of 0.1 and 4.1, this roadmap the general statements (C04); nothing else shared.

Source independence: 10 passages compared with 4 sources (GGM, GM, MM, EGNO), none shared beyond formulas; largest share GGM, 27 of 48 locators; contents compared with GGM: independent (Layer 0 draws on GGM §3.1–3.2 and MM, Layer 1 on GGM §2, Layers 2–3 on §3, Layer 4 on §5; §4 is not used).

Research link: The headline is Theorem 3.6 of Galindo–Gallego–Morales (2026), built on Galindo–Mombelli (2012) and Mejía Castaño–Mombelli (2020) and applied there to Nikshych's Hopf algebras and the gaugings of Green–Nikshych (2025); rests on GGM §§1, 5, read.

Scope: mainstream mathematics — tensor categories and Hopf algebras. Headlines are in Galindo–Gallego–Morales, arXiv:2607.10525v1, an unpublished preprint, counted with refereed literature stating its notions: Galindo–Mombelli, Selecta Math. 18 (2012); Mejía Castaño–Mombelli, Comm. Algebra 48 (2020); Tambara, J. Math. Soc. Japan 53 (2001); EGNO, AMS 2015. Venues read in GGM's bibliography. No author matches the pull request's.

## Not verifiable

- The TeX labels the README gives as locators into GGM, GM and MM: the arXiv PDFs carry no labels; statements were matched by content (C03).
- Tambara 2001, Theorem 4.1 and Proposition 5.2: the text was not read; the statements were taken as GGM §3.2 and the proof of GGM Theorem 2.4 quote them.

## Source issues

- **Error** in MM at Lemma 4.4, Lemma 5.11 and the proof of Theorem 5.13 (pp. 9–10, 28–30): the source says the group acts on the set of equivalence classes of the summands of the restriction, and takes the stabilizer of a class; it should be the action on the summands themselves, since for the regular module of `Vec_G` all `|G|` summands are equivalent and the class stabilizer is `G`; affects the proof.

## For the human reviewers

- none
