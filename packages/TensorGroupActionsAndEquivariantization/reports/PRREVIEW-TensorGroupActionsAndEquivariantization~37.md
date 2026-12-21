# Review of TensorGroupActionsAndEquivariantization (pull request #6873 at 069bf24)
**Verdict:** accepted

**Summary.** Accepted: the arbitrary-group tensor structure now supplies the comparison that the previous finding left unsupported. The previous small corrections and format note are also repaired; no findings, small corrections or format notes remain. Nothing requires a separate human decision beyond final approval; the source error recorded below does not affect the roadmap's correctly restricted fusion assertions.

## Previous findings

- R01 — repaired: Conventions, lines 41–45, and §1.1, lines 196–209, construct tensor products, units and the strong monoidal forgetful functor for arbitrary discrete groups; §1.1a explicitly consumes them at lines 279–282.
- C01 — repaired: README lines 305–318 and the Lean module docstring identify the three covariance statements as orientation sanity checks and cite the more general pinned smash-product dictionary.
- C02 — repaired: README lines 270–274 cite EGNO Exercise 5.5.10(i) at uniqueness and (ii) at the comparison, both on printed page 101.
- N01 — repaired: README lines 305–308 name all five declarations; Suggested.lean lines 37–55 add mathematical docstrings to all three theorems.

## Verified sound

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| §1.1 tensor equivariance and cocycle | Vec over ℚ; G=ℤ; T_n=Id; c_n=2^(n²), J_n=c_n, η_nm=c_nc_m/c_(n+m); u_n=v_n=c_n | w₁=2, w₂=16; w₁w₁=4=w₂η₁₁. Using J instead of J⁻¹ gives 64≠1024. | Inverse tensorator and nontrivial coherence agree. | R01 repaired |
| §1.1 unit equivariance and unit condition | Same action; J_n⁰=c_n⁻¹ | Unit equivariance at n=1 is 2; at n=0 it is 1. Its cocycle gives 2·2=16·¼=4. | Unit comparison is inverted correctly. | R01 repaired |
| §1.1 tensor morphisms, associator and unitors | Same action, three lines with u₁=v₁=z₁=2; morphisms f=3, h=5 | Triple action: (2·2/2)·2/2=2=2·(2·2/2)/2. Unit action: 2·2/2=2. Morphism: 15·2=2·15. | Underlying maps are equivariant. | R01 repaired |
| §1.1 faithful strong monoidal forgetful functor | Same scalar model; strict trivial-group action | Both comparisons are identity; pentagon and triangle composites multiply by 1. For G={e}, u_e=1 and U recovers C. | No finite sum or averaging enters. | R01 repaired |
| §1.1 multiplication order | Trivial categorical action of S₃ on Vec; its permutation representation; g=(12), h=(23) | (P_gP_h⊗P_gP_h)(e₁⊗e₁)=e₂⊗e₂=w_gh(e₁⊗e₁); reversing g,h gives e₃⊗e₃. | Nonabelian order retained. | none |
| §1.1 retained finite-group constructions | G=C₂, C=Vec; char 3 versus char 2 | dim I(k)=2; both adjunction Hom spaces have dimension 1. In char 3 sign dual has eigenvalue −1; evaluation gives (−1)²=1. | Induction and dual specialization agree. | none |
| §1.1 semisimplicity boundary | k=𝔽₂, G=C₂; regular module k[ε]/ε² | Multiplication by ε has image=kernel=kε, dimension 1; regular→k has no equivariant splitting. Averaging denominator 2=0. | Invertibility hypothesis retained. | none |
| §1.1a uniqueness, EGNO 5.5.10(i) | H=k[x], x primitive; G=ℤ | Both candidate coproducts give x⊗1+1⊗x and t⊗t; counits give 0 and 1; generators force equality. | Locator supports uniqueness on the fixed algebra. | C02 repaired |
| §1.1a all-module tensor comparison, EGNO 5.5.10(ii) | H=k, G=ℤ; regular Laurent module and two characters t↦2,3 over ℚ | Both tensor actions send e_i⊗e_j to e_(i+1)⊗e_(j+1); character tensor gives 6=2·3; unit gives 1. | Arbitrary-module and finite-dimensional cases agree. | R01 repaired |
| New pinned-dictionary and sanity-check descriptions | H=ℚ[x], π(x)=N=E₁₂, φ₁(x)=2x, ρ₁=D=diag(2,1) | Grouplike covariance: DN=2ND=2N. Pure multiplication: DND=2Nρ₂=2N. Unit: I=I. Conjugation: DND⁻¹=2N. | All three descriptions match their unchanged Lean statements. | C01 repaired |

Rows for untouched statements stand as in the previous review of `1e4c222`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SheafTheoreticSmithTheory §7.3 | yes, main, README line 1356 | yes: discrete equivariant objects and intertwining morphisms | Monoidal refinement is now explicitly owned here. |
| 1.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3, 0.5 | yes, main, README lines 58, 88, 98, 141 | yes: finite models, duality, adjoints and projective-weighted FP theory | Used for finite conclusions, not arbitrary-G tensor products. |
| 1.1a | SheafTheoreticSmithTheory §7.3 | yes, main, README line 1356 | yes: arbitrary discrete equivariant-object category | No continuity hypothesis imported. |
| 1.1a | HopfologicalAlgebra §§2.1, 3.1 | yes, main, README lines 218, 285 | yes: all-module tensor structure, smash algebra and compatible modules | Hopf structure on the smash algebra remains here. |
| 1.1a | QuantumGroups §8.5 | yes, main, README line 1564 | yes: finite Hopf-module tensor and dual carriers | Finite-dimensional restriction retained. |
| 1.1a | HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2 | yes, main, README lines 53, 77, 127, 142 | yes: module comparisons, R-matrices, pivot and ribbon dictionary | R/v invariance and dual hypotheses unchanged. |

- Sources: six locator components read in EGNO—Definitions 2.7.1–2.7.2, the monoidality paragraph on p. 36, Definition 4.15.1, Exercise 5.5.10(i)–(ii), pp. 35–36, 86, 101; seeded targets affected are §1.1 and §1.1a.
- Pinned library: six smash APIs opened in `TauCeti/Algebra/Bialgebra/ModuleAlgebra/Compatibility.lean:68,157`, `SmashProduct.lean:222,232`, and `SmashProduct/Module.lean:146,346`; three near-matches inspected in Mathlib `CategoryTheory/Action/Basic.lean:48`, `Action/Monoidal.lean:48`, and Tau Ceti `CategoryTheory/Monoidal/Action/ActionCategory/Basic.lean:102`. The latter describe actions on individual objects or translation categories, not this coherent equivariantization.
- Suppliers: six citation groups resolved above, all on main; no new supplier or supplier gap.
- Record: all five layers and existing numbered sections retained; comparison with main `0cd4930` confirms the fifteen editorial units have unchanged statements and hypotheses; §§0.1, 1.1, 1.1a are classified strengthened. No unrelated outside change.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 62 roadmaps, 223 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 65685a00fc51 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: direct `lake env lean` passed with three `sorry` warnings only; a separate `#check @name` probe of all five actual declarations passed, with all required binders retained and no statement change. The earlier one-tactic results stand; these statements are now expressly sanity checks.
- Description and metadata: the title and prose describe this revision, its arbitrary-group tensor refinement, retained sections and admitted proofs accurately; `core = true` fits algebra.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, BraidedFusionAndModularData, BraidedFusionWittAndCores and FusionArithmeticAndLifting, including available open heads. General coherent actions and equivariantization belong here; the smash algebra/module dictionary belongs to HopfologicalAlgebra; centralizers belong to BraidedFusionAndModularData; extension obstructions, Witt cores and arithmetic lifting remain with their named roadmaps. No competing owner of the changed construction found.

Source independence: 8 changed passages compared with EGNO and 3 pinned-library files, changed passages only; no copied expression or reused source material found. EGNO has the largest share, 15 of 33 explicitly keyed in-text citation groups. Arrangement not compared again: no layer was added, removed or reordered.

Research link: §1.1a is Exercise 5.5.10 of Etingof–Gelaki–Nikshych–Ostrik (2015); the roadmap's equivariantization and de-equivariantization theorems are those of Drinfeld–Gelaki–Nikshych–Ostrik (2010) §4, used throughout braided fusion category theory; README sources and the texts read.

Scope: mainstream mathematics — the change generalises an existing target to the form stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys and Monographs 205, 2015, Exercise 5.5.10 (title page and exercise read in the authors' copy); no notion of the contributor's own is added.

## Not verifiable

- Historical numerical validation counts were not rerun; the description now explicitly disclaims them as current evidence. They are unnecessary for this verdict.

## Source issues

- **Error** in EGNO at §4.15, paragraph after Definition 4.15.1, p. 86: the source says characteristic-zero equivariantization of a fusion category is fusion without restricting G; it should require finite G: Vec over ℂ with trivial ℤ-action has infinitely many simple characters; affects nothing.

## For the human reviewers

- none
