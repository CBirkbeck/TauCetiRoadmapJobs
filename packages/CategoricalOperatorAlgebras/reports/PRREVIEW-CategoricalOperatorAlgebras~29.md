# Review of CategoricalOperatorAlgebras (pull request #6785 at 48ba5df)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 375 changed lines since `a69dec2`. The added reconstruction and unitarization targets, the changed centre comparison, source formulas, supplier contracts and earlier findings were checked. Changes are needed because CA2d's braiding-unitarity theorem is statable at the pins but absent from `Suggested.lean`, and the layer dependency paragraph retains the ambiguous CompactGroups citation. There are three small corrections and no format notes; the original Doplicher–Roberts text remains unverified.

## R01 (P2) — CA2d's braiding-unitarity theorem can be stated at the pins but is missing from the acceptance test

The finished roadmap could satisfy its empty Lean acceptance test without proving the new theorem that “every braiding on a unitary fusion category is unitary” (`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, CA2d, line 851). The explanation in `Suggested.lean`, lines 17–18, that neither library has dagger or C*-categories is no longer true: the pin defines `TauCeti.DaggerCategory` in `TauCeti/CategoryTheory/Dagger/Basic.lean`, line 39, `TauCeti.CStarCategory` in `TauCeti/Analysis/CStarAlgebra/Category/Basic.lean`, line 82, and `TauCeti.DaggerMonoidalCategory` in `TauCeti/CategoryTheory/Dagger/Monoidal.lean`, line 51. This signature elaborated at the pins, with only the expected `sorry` warning:

```lean
import TauCeti.Analysis.CStarAlgebra.Category.Basic
import TauCeti.CategoryTheory.Dagger.Monoidal
import TauCeti.CategoryTheory.Monoidal.Pivotal.PseudoUnitary.Basic
open CategoryTheory CategoryTheory.Limits MonoidalCategory TauCeti
universe u v
theorem braiding_unitary (C : Type u) [Category.{v} C] [Abelian C]
    [MonoidalCategory C] [MonoidalPreadditive C] [RigidCategory C]
    [Linear ℂ C] [MonoidalLinear ℂ C] [IsFiniteSemisimpleCategory C]
    [∀ X Y : C, FiniteDimensional ℂ (X ⟶ Y)] [Simple (𝟙_ C)]
    [Finite (SimpleClasses C)] [DaggerCategory C] [DaggerPreadditive C]
    [DaggerLinear ℂ C] [∀ X Y : C, Norm (X ⟶ Y)] [CStarCategory C]
    [DaggerMonoidalCategory C] [BraidedCategory C] (X Y : C) :
    TauCeti.IsUnitary (β_ X Y).hom := by sorry
```

Add this target, with the roadmap's namespace and a mathematical docstring, and update the missing-carrier explanation. `IsFiniteSemisimpleCategory` means every object is a finite sum of simples; the separate `Finite (SimpleClasses C)` binder supplies the fusion finiteness condition. The elaborated type retains all displayed hypotheses. This finding concerns the newly added CA2d theorem, not a demand to restate the unchanged roadmap wholesale.

## R02 (P2) — The layer dependency paragraph still loses CompactGroups edges under ambiguous numbering

The dependency declaration can silently cease to import complete reducibility and Schur orthogonality. In `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, CA2 Dependencies, line 923, “CompactGroups Layer 0 and §§1.2, 2.2, 4.2” mixes a layer and sections without repeating the supplier. The repository's `read_citations` reads `2.2` and `4.2` as `list/implicit/Layer`; applying `drop_ambiguous` with those two local ids leaves only `0` and `1.2`. No such local ids exist today, which explains why the dependency check passes.

Use `CompactGroups Layer 0 and CompactGroups §§1.2, 2.2, 4.2`, as the section's own needs line already does. This is the remaining occurrence of the earlier citation finding.

## C01 — CA2c cites GRR and EGNO without identifying them in this roadmap's references

A reader cannot resolve `[GRR]` locally at line 759, or identify the edition behind EGNO's page numbers at lines 769–777. `TauCetiRoadmap/AccessibleTensorTowersAndCompactReconstruction/README.md`, lines 720–732, identifies them as Galindo–Rowell–Ruan, *A proof of the localization conjecture for braided fusion categories*, arXiv:2611.27972v2, and Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, AMS (2015). Add those entries to this roadmap's References, retaining the actual locators used here. Their cited passages were readable and support the formulas; this is a bibliography correction.

## C02 — The concurrent CA2 addition needs a stated integration order

Pull request #8038 adds CA2e at the same boundary where this pull request adds CA2c–CA2d. Its `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, line 618 (line 619 in the rendering with its provenance header), begins “CA2e. Unitary structure on generated subcategories”; its `TauCetiRoadmap/PivotalSpherical/README.md`, line 654, consumes that section. The descriptions do not specify an order for these concurrent changes. State which merges first and rebase the second, preserving CA2c, CA2d and CA2e with their subjects; for example, #6785 first and #8038 rebased on it. No mathematical ownership conflict between these additions was found.

## C03 — Untouched text: the README introduction still says that Tau Ceti lacks dagger and C*-categories

In `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, line 62, the library-availability sentence predates `TauCeti.DaggerCategory` and `TauCeti.CStarCategory` at the pin (the declarations and files are listed in R01). Update this introductory record in a separate pull request. This sentence is unchanged here; it does not block this revision, and completed CA1 statements must remain under their existing ids.

## Verified sound

Earlier findings, checked individually: R01 is repaired: CA2c now says “require its mixed compatibility” (lines 675–679), gives the elementary-arrow map, cap identity, norm estimate and projection-completion argument (lines 681–749), and explicitly calls the extension a derived target. This supplies the statement and route the earlier report requested; Müger's open question is not claimed as a theorem. R02 is partly repaired: “CompactGroups Layer 0; CompactGroups §§1.2, 2.2, 4.2” repairs the needs line (line 798), but the newly added Dependencies occurrence remains (R02 above). Earlier C01–C05 are repaired in the refinement wording, restricted braiding claim, finite de-equivariantization comparison, supplier lists and description. Earlier N01 is repaired by moving the forward-reference explanation outside Needs; the two explicit OperatorKTheory citations of earlier N02 now say §2.3.

The changed statements and affected comparisons were tested as follows. The seeded sample specified no identifiable target; no randomly selected locator is claimed as checked.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA2c symmetric kernel and evenness | Hilb; sHilb; parity line f | c(f,f)=−1; c(f,f)²=1; parity(f)=−1 | symmetry does not imply evenness | none |
| CA2c compact graded reconstruction | Hilb; sHilb; Rep(U(1)) | (G,z)=(1,1), (C₂,nonidentity), (U(1),1); circle simples indexed by ℤ | finite group hypothesis correctly absent | none |
| CA2c dimensions and parity | trivial line; odd line; standard S₃ representation | dimensions 1,1,2; parities +1,−1,+1 | positive dimension differs from signed dimension | none |
| CA2c forgetting grading | odd line tensor itself | Koszul flip −1; ordinary flip +1 | tensor, not symmetric, forgetting | none |
| CA2c crossed-product Hom formula | S trivial; C=S=Rep(S₃) | unchanged Hom; Hom(1,standard) becomes ℂ², End(standard) becomes M₂(ℂ) | morphisms, not only dimensions, recovered | none |
| CA2c finite support | Rep(U(1)), weights a,b | only k=b−a contributes; resulting Hom dimension 1 | infinite simple set, finite Hom | none |
| CA2c composition contractions | two orthogonal isometries into ℂ² | V₁V₁†+V₂V₂†=diag(1,1); inserted resolution equals identity | composition formula agrees | none |
| CA2c tensor contraction | H=C₂², γ=e₁, ρ=e₂ | c(γ,ρ)=−1; canonical interchange=+1 | mixed compatibility necessary | none |
| CA2c cap and adjoint identity | H=ℂ², v=(1,i), w=(2,3) | j(v)=(1,−i); cap=2−3i=⟨v,w⟩ | conjugate-linear first convention agrees | none |
| CA2c contractivity | scalar x=2i; zero arrow | ‖x‖²=4=‖x†x‖; zero gives 0≤0 | finite-dimensional completion route coherent | none |
| CA2c projection extension | p=q=diag(1,0), s=e₁ | s†ps=1; zero corner gives 0 | corner identity and tensor range agree | none |
| CA2c splitting comparison | s=e₁, s′=−e₁ | s′†s=−1; comparison†comparison=1 | canonical comparison unitary | none |
| CA2c extension uniqueness with fixed t | C=S=Rep(C₂), target Hilb | unfixed identifications ±1 on sign; fixed identification forces one comparison | specified identifications matter | none |
| CA2c extension of braiding | toric code, S={1,e}; even transparent S | monodromy(e,m)=−1; transparent monodromy=1 | original braiding extends only in latter | none |
| CA2c underlying linear extension | Rep(C₂)→Vec | Hom(1,sign) enlarges from 0 to ℂ; u⊗v maps to Φ(u)v | no target dagger used | none |
| CA2c finite de-equivariantization | C=Rep(C₂), A=Fun(C₂) | FPdim(A)=2; FPdim(C_A)=2/2=1; free unit maps to A | matches supplier's finite central case | none |
| CA2c mixed negative Check | H=C₂² with stated bicharacter | c(e₁,e₂)=c(e₂,e₁)=−1; monodromy=+1; c(e₁,e₁)=1 | even transparent kernel, incompatible forgetful tensor functor | none |
| CA2d positive algebra change | A=ℂ, S=2 | m′=2m, η′=η/2; m′(η′⊗1)=1 | algebra isomorphism orientation correct | none |
| CA2d specialness normalization | mm†=4·1 | m′=m/2, η′=2η; m′m′†=1, m′(η′⊗1)=1 | action rescales consistently | none |
| CA2d module and dual model | C=Vec_C₂, M=Hilb | connected algebra ℂ[C₂]; Hom(1,A)=ℂ; dual Rep(C₂) | CGGH precedes GHR's unitary hypothesis | none |
| CA2d Morita, reverse, full subcategories | pointed C₂; trivial subcategory | two simples remain under reversal; trivial subcategory has one | restriction and dual constructions preserve positivity | none |
| CA2d every given braiding unitary | sHilb; trivial braiding | (−1)†(−1)=1; 1†1=1 | source theorem; native statement elaborates | R01 |
| CA2d transport of action constraints | trivial action; conjugated coherent action | identity compositors stay 1; conjugations cancel on both pentagon paths | Reutter 1,2,5 used with fusion hypotheses | none |
| CA2d averaging | C₂, u=[[1,1],[0,−1]] | b=[[3/2,−1/2],[−1/2,1]], det=5/4; ubu†=b | positivity and invariance correct | none |
| CA2d unitary replacement | same u and b | vv†=b⁻¹ᐟ²ubu†b⁻¹ᐟ²=1; v²=1 | coherence preserved | none |
| CA2d arrows and adjoints | f intertwines unitary v,w | fv=wf implies f†w=vf†; conjugated identity remains 1 | full faithful equivalence, dagger closure | none |
| CA7 citation repairs | identity corner B=ℂ; edgeless one-vertex graph | K₀=ℤ, K₁=0 on both sides | citation spelling only | none |
| CA10 unitary centre model | C₂ representation T=[[1,1],[0,−1]] | T²=1; T†T=[[1,1],[1,2]]≠1 | equivalence does not imply equality of centre objects | strengthened record appropriate |
| CA2 Dependencies | prospective local ids 2.2 and 4.2 | parser reads four ids; ambiguity filter retains 0 and 1.2 | supplier edges lost | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA2c | RelativisticQuantumFieldTheory §4.6 | yes, main | DR embedding route | Stated in the selected-endomorphism setting with the categorical closure/conjugate/statistics hypotheses explicit. |
| CA2c | TannakianCategories §1.2 | yes, main | yes | Points and tensor automorphisms; algebraic input, not compactness. |
| CA2c | TannakianCategories §2.2 | yes, main | yes | Reconstruction with a given fibre functor. |
| CA2c | TannakianCategories §4.4 | yes, main | yes | Super fibre functors and Schur functors. |
| CA2c | CompactGroups Layer 0 | yes, main | yes | Haar averaging. |
| CA2c | CompactGroups §1.2 | yes, main | yes | Unitarizability. |
| CA2c | CompactGroups §2.2 | yes, main | yes | Finite-dimensional complete reducibility. |
| CA2c | CompactGroups §4.2 | yes, main | yes | Inequivalent irreducible coefficients are orthogonal. |
| CA2c | TensorGroupActionsAndEquivariantization §2.1 | yes, main | yes | Finite central regular algebra and right modules. |
| CA2c | TensorGroupActionsAndEquivariantization §3.2 | yes, main | yes | Ordinary braiding when transparent; crossed braiding otherwise. |
| CA2d | TensorMoritaAndCentres §0.1 | yes, main | yes | Relative algebra tensor product. |
| CA2d | TensorMoritaAndCentres §0.2 | yes, main | yes | Module functors versus bimodules. |
| CA2d | TensorMoritaAndCentres §1.1 | yes, main | yes | Dual tensor category. |
| CA2d | TensorMoritaAndCentres §2.2 | yes, main | yes | Morita witnesses and equivalences. |
| CA2d | FiniteTensorAndExactModuleCategories §1.1 | yes, main | yes | Actions and module equivalences. |
| CA2d | FiniteTensorAndExactModuleCategories §1.2 | yes, main | yes | Algebra-object modules. |
| CA2d | FiniteTensorAndExactModuleCategories §3.1 | yes, main | yes | Internal end algebra. |
| CA2d | TensorGroupActionsAndEquivariantization §0.1 | yes, main | yes | Coherent tensor actions and transport. |
| CA2d | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes | Equivariant objects and tensor structure. |

Downstream use: AccessibleTensorTowersAndCompactReconstruction §6.3, five clauses: symmetric kernel → CA2c; fixed trivialization → consumer's evaluation map; mixed compatibility → naturality of its braided functor; linear extension before dagger → CA2c; fullness and essential surjectivity → consumer §6.3 and GRR Lemma 8.6. The linear extension does not claim that an arbitrary functor is an equivalence.

Downstream use: unitarization by modules and equivariantization, four clauses: module presentation → CA2d/CGGH Corollary 3.8; dual → CA2d/GHR Theorem 5.3; coherent unitary action → CA2d/Reutter Theorems 1,2,5; unitary objects and arrows → CA2d's displayed average and conjugation formulas.

- Source checks: Müger §2 before Definition 2.8, §3.1, Proposition 2.1, Definition 3.1 and equations (3.4)–(3.7), remark 5, Lemmas 3.8 and 3.10, Definitions 3.11–3.12, Theorem 3.13, Proposition 3.14, §6; CGGH Theorem 3.2 and Corollary 3.8; GHR Theorem 5.3; Galindo Remark 3.1 and Theorem 3.2; Reutter Theorems 1,2,5; GRR Lemma 8.6/equation (18); EGNO Exercises 8.4.3–8.4.4, Theorem 8.23.3, Definition 8.23.4 and Proposition 8.23.8.
- Library declarations opened: dagger Basic:39, dagger Monoidal:51, CStarAlgebra Category Basic:82, Semisimple Basic:75, Pivotal PseudoUnitary Basic:62–64; all under `TauCeti/CategoryTheory/` except `TauCeti/Analysis/CStarAlgebra/Category/Basic.lean`. The first three imports in R01 build, its signature elaborates, and `#check @braiding_unitary` retains every hypothesis.
- Automatic checks: all worker checks passed, including targeted build and supplier-gap check; independent elaboration of `Suggested.lean` exits 0 without warnings. There are zero existing declarations to subject to padding or binder probes.
- Dependency output: `depcheck: 134 roadmaps, 675 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against a69dec289df2 (CYCLE, UNRESOLVED and HELD block)`.
- Record and fingerprints: all old CA ids and mathematical subjects remain; 14 editorial transitions retain their existing obligations, and CA10's corrected centre comparison is classified strengthened. No file outside the named folders and fingerprint record is changed; metadata retains `core = true`.
- Headlines: unchanged duality/planar correspondence, Q-system completion, internal-algebra realization, planar C*-towers, factor representations and finite-depth classifier remain recorded. The changed acceptance-test obligation established here is CA2d's braiding theorem (R01); no replacement for an unavailable construction was introduced.
- Description: names CA2c–CA2d, six new suppliers, the derived extension and strengthened CA10 comparison; concurrent integration order remains C02.
- Filed text: none found.

Overlap check: read Subfactors (main, #6810 and #8629), PivotalSpherical (main, #8038, #6418 and #7706), QuantumGroups, TensorGroupActionsAndEquivariantization, TensorMoritaAndCentres, FiniteTensorAndExactModuleCategories, TannakianCategories, CompactGroups and RelativisticQuantumFieldTheory. Subfactors owns subfactor planar algebras; PivotalSpherical owns algebraic pivotal/fusion theory; QuantumGroups owns reconstruction from a given unitary fibre functor; finite central de-equivariantization stays with TensorGroupActionsAndEquivariantization; CA2c supplies the compact crossed-product and symmetric refinements, CA2d the analytic transport. The #8038 generated-subcategory addition is distinct. The open-roadmap object search and all closest-list scope comparisons found no second owner of the added analytic targets.

Source independence: changed passages only; 18 passages compared with seven texts (Müger, CGGH, GHR, Galindo, Reutter, GRR, EGNO), including definitions, contraction and adjoint routes, averaging and the centre correction. No copied prose identified beyond forced formulas and short standard theorem statements. Müger has the largest share in CA2c–CA2d: 15 of 34 distinct numbered locators, counting individual equations and the four Reutter proof sections separately. No layer is added, removed or reordered, so arrangement comparison is not required for this change.

Research link: the additions serve compact reconstruction, unitary fusion categories and module/Morita transport: Müger's modular closure, CGGH's unitary module realization, and Galindo's braiding-unitarity theorem. GRR Lemma 8.6 uses the same crossed-product contractions in reconstruction. This connection is explicit in the README and the sources read.

Scope: mainstream mathematics — additions use Müger (Adv. Math. 150, 2000), Doplicher–Roberts (Invent. Math. 98, 1989), CGGH (CMP 402, 2023), Reutter (CMP, 2022), GHR (IMRN 2013), Galindo (CMB 57, 2014), and EGNO (AMS, 2015); venues checked through publisher/archive records. The explicit extension is a requested repair.

Scope evidence: these are mathematical reconstruction and positivity theorems; no physical-model assumption is introduced as a headline. None of their source authors is Jin-Cheng Guu. The GRR preprint supplies a consumer formula built on the refereed Müger construction, not a new central notion peculiar to the contributor. Native dagger, C*-category and semisimple interfaces place the lowest rung at the pinned library. Venue evidence: [Müger publisher record](https://www.sciencedirect.com/science/article/pii/S0001870899918601), [CGGH institutional publication record](https://research.lancaster-university.uk/en/publications/haploid-algebras-in-c-tensor-categories-and-the-schellekens-list/), [Reutter arXiv journal reference](https://arxiv.org/abs/1906.09710), [GHR publisher record](https://academic.oup.com/imrn/article-abstract/2013/3/693/816605), [Galindo journal record](https://geodesic.mathdoc.fr/articles/10.4153/CMB-2013-017-5/), [Doplicher–Roberts bibliographic record](https://cir.nii.ac.jp/crid/1360574094892067328); EGNO's title and publisher were read in the author-hosted final text.

## Not verifiable

- Original Doplicher–Roberts §7: no readable original text; publisher access failed. The revised README explicitly avoids presenting it as verified; Müger's §2 summary was read instead.

## Source issues

- **Misprint** in EGNO at Theorem 8.23.3, proof, printed p. 250: the source uses γ_N to map A⊗N to N⊗A; it should be γ_N⁻¹ with its stated central-structure convention; affects the proof. The authors’ corrections, entry for p. 250, confirm this correction; the cited supplier already uses the inverse.

## For the human reviewers

- The original Doplicher–Roberts text was unavailable, so its original-proof and wording comparison remains unperformed. The added reconstruction statements were compared with Müger's explicit summary in §2, pp. 8–9.
