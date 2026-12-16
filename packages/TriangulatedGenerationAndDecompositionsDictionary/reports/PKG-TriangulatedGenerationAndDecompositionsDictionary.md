# Package report: PKG-TriangulatedGenerationAndDecompositionsDictionary

Files written: `packages/TriangulatedGenerationAndDecompositionsDictionary/README.md`,
`packages/TriangulatedGenerationAndDecompositionsDictionary/Suggested.lean`,
`packages/TriangulatedGenerationAndDecompositionsDictionary/metadata.toml` (`topic = "math.CT"`, as
DGAInfinity on main), `packages/TriangulatedGenerationAndDecompositionsDictionary/additions.json`
(`{"additions": []}`: the accepted plan has no `gaps` entry and the package found no missing
supplier statement). `design/plan.json` and `sources.toml` are unchanged: the README cites exactly
the 23 works of the manifest, all certified, with the same locators. No `needs-references.toml` was
written.

The README is the accepted design written in package form: the opening overview was rewritten
(headline theorems restated with the hypotheses of the Lean statements, four nearest neighbours in
the overview, the full list left to the supplier contracts), the Conventions bullet "Statable at
the pins" was dropped and "Lean names" rewritten, and each `Suggested.lean` declaration is named at
its item. Every layer, target, "Prove" item, Check, Remark and Example of the design stays (273
list items in the design, 274 in the package: one Conventions bullet dropped, two Mathlib
supplier-contract bullets added, for `ofObj`/`singleton`/`Limits.biprod` and for
`DirectSum.toAddMonoid`/`Module.Basis`/`FiniteDimensional`; `ENNReal.log` joined an existing one).

## Headline theorems

| headline (README) | status | Lean name |
| --- | --- | --- |
| Towers exist exactly when the components generate, under semiorthogonality (2.1(i)) | stated | `iteratedExtensionProduct_eq_top_iff` |
| ⊕ᵢ K₀(Aᵢ) ≅ K₀(T) for a decomposition of an essentially small T (2.1(v)) | stated | `bijective_toAddMonoid_map_K0` |
| T = ⟨A^⊥, A⟩ exactly when the inclusion of A has a right adjoint (2.2(ii)) | stated | `isSemiorthogonalDecomposition_rightOrthogonal_iff` |
| Hom-finite T: T = ⟨Ku, ⟨E₁⟩, …, ⟨Eₙ⟩⟩ (3.1(iii)) | stated | `isSemiorthogonalDecomposition_residualComponent` |
| Hom-finite T: the hull of a nonempty exceptional collection is admissible (3.1(iii)) | stated | `isLeftAdjoint_and_isRightAdjoint_ι_triangEnvelope` |
| Hom-finite T: full exactly when Ku = 0 (3.1(iii)) | stated | `isFull_iff_forall_isZero` |
| Full exceptional collection: [E₁], …, [Eₙ] a basis of K₀(T) (3.1(iv)) | stated | `exists_basis_K0_of_isFull` |
| ΣA ⊆ A generates a t-structure exactly when truncation triangles exist (7.1(iii)) | stated | `exists_tStructure_le_zero_eq_iff` |
| Categorical entropy converges in [−∞, ∞), independently of the split generator (8.1(iii)) | stated | `exists_tendsto_log_complexity` |

No headline theorem is unstatable at the pins. Definitions added only to state them:
`IsSemiorthogonal`, `iteratedExtensionProduct`, `IsSemiorthogonalDecomposition` (Layer 2);
`IsHomFinite`, `IsExceptional`, `IsExceptionalCollection`, `IsFull`, `residualComponent`
(Layer 3); `coprodClosure` (Layer 7); `ComplexityTower`, `complexity` (Layer 8). All have real
bodies on native carriers; there is no sorry'd data.

Considered and kept in the README only: the two computations of the overview (Rouquier dimension 1
of D^b(mod k[ε]); D(R) approximable with generator R, the standard t-structure and A = 1) are
Checks, not headline theorems, and their notions (generation time, Rouquier dimension,
approximability) are not declared in `Suggested.lean`, which states the headlines only.
Functoriality of the towers (2.1(ii)) was a clause of the design's Summary bullet; the overview now
states the headline as the Lean statements do, and 2.1(ii) stays a layer item.

## What the README could not support, and corrections

- The design overview's SOD headline ended "The filtrations are then functorial, and K₀(T) ≅ …";
  rewritten so that every overview statement is one the Lean file makes with its hypotheses (the
  functoriality stays as 2.1(ii)). The exceptional-collection headline now says that the K₀ basis
  needs only fullness and essential smallness, not Hom-finiteness, as 3.1(iv) proves.
- 2.1 now allows n = 0 (the empty decomposition is that of T = 0), which the Lean definition
  admits; a Check says so.
- 3.1(iv): the design said fullness makes T essentially small. `TauCeti.TriangulatedK0` needs
  `EssentiallySmall.{w}` to be formed at all, so the Lean statement assumes it and the README says
  the K₀ is formed in a universe in which T is essentially small (fullness gives the morphism
  universe; the Size convention says so).
- The Lean statements of 3.2(i), (iii) are the Hom-finite forms of 3.1(iii); the README's 3.2(i),
  (iii) for a collection with a right admissible hull stay README targets and carry no Lean name.

## Review notes applied

- REV~4 C01 (gloss of 3.1(iii) false for the empty collection): applied; the gloss reads "for
  n ≥ 1, Mathlib's `ObjectProperty.IsClassicalTriangulatedGenerator`", and the Lean admissibility
  theorem carries `[NeZero n]` for the same reason (Mathlib's envelope of ∅ is empty).
- REV~4 C02 (consumer line said "split generation"): applied; the line reads "uses generation of
  wrapped Fukaya categories (by cocores, by linking disks and by Lefschetz thimbles), a notion of
  9.1", checked at the WrappedFukayaCategoriesDictionary head (its citations of generation by
  cocores and linking disks, GPS24a Theorem 1.13, and of generation by thimbles, GPS24a
  Corollaries 1.17 and 1.27).
- REV~4 "For the human reviewers" (ownership of tilting objects): unchanged, still a maintainer's
  decision; 6.1 keeps the design's restatement of the tilting-object definition, used only for
  6.1(ii).

## Notions moved down from later roadmaps

None. Every supplier is on main (DGAInfinity, EnhancedDerivedSheaves, SchemeAndStackFoundations,
StratifiedAlgebras, TiltingTheory, VStackSheavesAndLisseCategories) or earlier in the merge order
(MotivicHomotopyAndCobordismDictionary line 100, TensorTriangularGeometryDictionary line 371,
MinimalModelProgramDictionary line 382; this roadmap is line 383).

## Duplication sweep and ownership

Removals: none. Searched by object:

- Pinned Mathlib and Tau Ceti (category theory and homology trees) for semiorthogonal decompositions,
  admissible subcategories, exceptional objects or collections, silting, Rouquier dimension,
  approximability, categorical entropy, phantom subcategories, generated t-structures and aisles:
  no hits. Tau Ceti `TauCeti.HNFiltration` and `TauCeti.Slicing` (Bridgeland slicings,
  `TauCeti/CategoryTheory/Triangulated/Slicing/Basic.lean`) are filtrations of the same shape with
  real phases and nonzero factors, not semiorthogonal decompositions; nothing here duplicates them.
  Tau Ceti `CategoryTheory.ObjectProperty.localizingClosure` is the model for `coprodClosure`
  (which closes under extensions and coproducts only, not under negative shifts), and is cited in
  7.1(iv).
- Roadmaps on main and the 350 open roadmap pull requests at their heads (`roadmaps grep`, README
  text) for the same notions and for "Kuznetsov component", "categorical resolution", "split
  generation", "generation time", "strong generator": RealizationAndSimpleMindedCollections lists
  silting among what it does not build; TiltingTheory on main excludes silting (its open revision
  adds tilting objects in §T0.0a, a revision and so no dependency); VStackSheavesAndLisseCategories,
  RefinedTraceMethods, MinimalModelProgramDictionary and LogCalabiYauPairs use decompositions or
  exceptional collections without defining them; WeakStabilityConditions (open) only mentions a
  future roadmap on Kuznetsov components. No second owner.
- Supplier Lean names: no declaration of `Suggested.lean` has the fully qualified name of a
  declaration of a readable roadmap (TensorTriangularGeometryDictionary's file declares
  `IsThickTensorIdeal`, `Spc`, `CentralRing` and its own theorems only).

## Supplier citations of the README

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2, 7.1, 7.2 | TensorTriangularGeometryDictionary §§5.1, 5.2, 5.3 | yes (open head) | yes | §5.2(ii): thick S Bousfield ⇔ triangle s → x → l; 2.2(i) derives thickness first |
| 2.1, 2.3, 7.1 | MotivicHomotopyAndCobordismDictionary §6.5 | yes (open head) | yes | "Triangulated homotopy categories and generated t-structures" |
| 3.2, 5.1 | MinimalModelProgramDictionary §§1.1, 7.2, 7.4 | yes (open head) | yes | exceptional loci and small morphisms; del Pezzo and prime Fano threefolds; Mukai bundles |
| 4.1, 5.1, 9.1 | DGAInfinity §§3.5, 5.2, 5.4, 5.5, 8.1, 9.1 | yes (main) | yes | §8.1 states the Hochschild chain complex and `HH_*` of DG and A∞ categories |
| 2.3, 4.1 | EnhancedDerivedSheaves §§E0.4, E0.5, E0.7, E1.3, E5:presentability.2 | yes (main) | yes | headings opened |
| 3.1, 3.2, 4.1, 5.1 | SchemeAndStackFoundations §§2.6, 2.18, 2.19, 2.20 | yes (main) | yes | headings opened |
| 3.1 | StratifiedAlgebras §S7.4 | yes (main) | yes | division endomorphism rings, fullness as generation |
| 6.1 | TiltingTheory §T2.1 | yes (main) | yes | classical tilting modules |
| 2.3 Remark | VStackSheavesAndLisseCategories §VS4.3 | yes (main) | yes | heading opened |

`roadmaps resolve` on the package README: no cross-roadmap citation and no Lean name found
nowhere. It skips library names, so every backticked name was also checked by script against the
pinned Mathlib and Tau Ceti and against `Suggested.lean`: all 20 declarations of `Suggested.lean`
are named in the README, and every other backticked identifier is a declaration at the pins (the
only non-declarations are the file name and the namespace).

## `#check` comparison

All 20 declarations were `#check @`-ed in one scratch copy of the file and their elaborated types
compared with the README statements. Every theorem carries its binders in its own signature
(`[IsTriangulated C]`, `[HasCoproducts.{v} C]`, `[EssentiallySmall.{w} C]`, the field and
`Linear k C`), so no hypothesis is lost to section variables. One change came from it: the entropy
normalisation `((N : ℝ)⁻¹ : EReal)` elaborated as the inverse taken in `EReal`; it is now written
`(((N : ℝ)⁻¹ : ℝ) : EReal)`. The same scratch file proved (without `sorry`) that the one-component
iterated extension product is the extension product of the zero objects by the component, that
every object has a one-step tower for `![⊤]`, that the zero object is not exceptional, that the
empty collection has everything as residual component, and that `complexity t E 0 = 0`. These
proofs stay out of `Suggested.lean`, since they mirror README Checks.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `IsSemiorthogonal` / 2.1(a) | quiver 1 → 2, (P₂, P₁) and (P₁, P₂); n = 0, 1 | Hom(P₁, Σᵐ P₂) = (P₂)₁ = 0 for all m; Hom(P₂, P₁) = (P₁)₂ = k; n ≤ 1 vacuous | first order semiorthogonal, second not | none |
| `iteratedExtensionProduct` | n = 0; n = 1; quiver, M = S₁ | zero objects; zero ⋆ A₀ = isomorphism closure of A₀ (proved); 0 → P₂ → P₁ → S₁ → 0 gives P₁ → S₁ → ΣP₂ with P₁ ∈ ⟨P₁⟩, ΣP₂ ∈ ⟨P₂⟩ | tower form of KuznetsovLunts2015 Def 2.1 | n = 0 allowed in README 2.1 |
| `iteratedExtensionProduct_eq_top_iff` | n = 0; n = 1; quiver | n = 0: both sides say T = 0 (the zero objects form an isomorphism-closed triangulated P); n = 1: both say isoClosure(A₀) = ⊤; connecting map a_j → Σa_i vanishes for i < j, so A_i ⋆ A_j ⊆ A_j ⋆ A_i | holds; octahedral axiom needed for associativity | none |
| `bijective_toAddMonoid_map_K0` | n = 0; n = 1, A₀ = ⊤; quiver | ⊕ over ∅ = 0 = K₀(0); ι an equivalence; ℤ² → K₀ with [P₂] = (0, 1), [P₁] = (1, 1) | bijective in each | none |
| `isSemiorthogonalDecomposition_rightOrthogonal_iff` | A = ⊤; A = zero objects; A = Perf(ℤ) in D(ℤ) | A^⊥ = 0, ι = id has a right adjoint; A^⊥ = T, right adjoint X ↦ 0; ⊕_ℕ ℤ has no triangle (TTG §5.2 control) | both sides true, true, false | none |
| `IsHomFinite` (Conventions) | D^b(k); D(k); D^b(mod k[ε]) | finite sums of finite-dimensional groups; Hom(k, ⊕_ℕ k) = ⊕_ℕ k; {m : Hom(k, Σᵐ k) ≠ 0} = ℕ | yes, no, no; the two-clause form equals "⊕ₘ finite-dimensional" | Conventions bullet names `IsHomFinite` and states both forms |
| `IsExceptional` | k in D^b(k); 0; k and k[ε] in D^b(mod k[ε]); ℍ over ℝ | End = k, no shifts; 0 not exceptional (proved); Ext¹(k, k) = k; ε nilpotent in End(k[ε]); End = ℍᵒᵖ | yes, no, no, no, yes | characterisation by invertible endomorphisms added |
| `IsExceptionalCollection` | (P₂, P₁); (P₁, P₂) | i = 1 > j = 0: Hom(P₁, Σᵐ P₂) = 0; reversed: Hom(P₂, P₁) = k | yes, no | none |
| `IsFull` | n = 0; (P₂, P₁); (P₂) | full iff T = 0; every object an extension of P-sums; P₁ ∉ tri⟨P₂⟩ (dimension vector (1, 1) not a multiple of (0, 1)) | no, yes, no as expected | none |
| `residualComponent` | n = 0; (P₂); (P₁) | everything (proved); {M : M₂ acyclic} = tri⟨S₁⟩; {M : M₁ acyclic} = tri⟨P₂⟩ | depends on the collection | none |
| `isSemiorthogonalDecomposition_residualComponent` | n = 0; quiver, (P₂) | ![⊤]; ⟨tri⟨S₁⟩, ⟨P₂⟩⟩ with Hom(P₂, S₁) = (S₁)₂ = 0 and triangle P₂ → P₁ → S₁ | holds | none |
| `isLeftAdjoint_and_isRightAdjoint_ι_triangEnvelope` | n = 1, E = k in D^b(k); n = 0 | thick⟨k⟩ = T, ι = id; envelope of ∅ is ∅ and a functor C → ∅ does not exist | holds; n = 0 excluded by `[NeZero n]` | C01 |
| `isFull_iff_forall_isZero` | n = 0; (P₂); (P₂, P₁) | both sides "T = 0"; not full and S₁ ∈ Ku nonzero; full and Ku = {M : H(M)₁ = H(M)₂ = 0} = 0 | both sides agree in each | none |
| `exists_basis_K0_of_isFull` | n = 0, T = 0; quiver; Krah's surface | empty basis of 0; ℤ² with basis [P₂], [P₁]; maximal collection of length 13 with K₀ ≅ ℤ¹³ is not full, so no claim | holds; negative control: maximal does not suffice | Hom-finiteness not assumed, as 3.1(iv) proves |
| `coprodClosure` | A = ∅; A = ⊤; A = {Σⁿ R : n ≥ 0} in D(R) | zero objects (empty coproduct); ⊤; D^(≤0); one-term coproducts give isomorphism closure | as README 7.1 and its Check | README sentence added |
| `exists_tStructure_le_zero_eq_iff` | A = {0}; A = ⊤; D(R) | t = (0, T), triangle 0 → X → X; t = (T, 0), triangle X → X → 0; standard truncation | both sides true; (⇐) needs no summand closure, since the triangle forces U = ^⊥(U^⊥) | none |
| `ComplexityTower`, `complexity` | E₂ = 0; D^b(k), E₂ = Σᴺ k; E₁ = 0, E₂ = k | δ = 0 (empty tower, proved); one-step tower gives e^(Nt), each cone adds one dimension in degree −nᵢ; cones Σⁿ 0 build only zero objects, δ = ∞ | match 8.1 Checks | "A_k ≅ E₂ ⊕ E₂′" in README |
| `exists_tendsto_log_complexity` | Σ on D^b(k); F = 0; T = 0 with G = 0; F = id, t = 0; N = 0 | (1/N)·Nt = t; δ = 0, log = −∞; δ(0, 0) = 0, so h = −∞ ≠ ⊤; δ₀(G, G) = 1, h = 0; at N = 0 the term is 0 (junk, irrelevant to the limit) | holds | real inverse made explicit |
| Overview headline bullets | each against its Lean statement | hypotheses: octahedral, essentially small, Hom-finite (not for the K₀ basis), coproducts, triangulated F | agree | rewritten |
| Conventions, Size | full collection | objects reached by finitely many cones from shifts, iso classes of cones indexed by Hom sets of the morphism universe | essentially small in that universe | sentence rewritten |
| Downstream consumers (C02) | WrappedFukayaCategoriesDictionary head | generation by cocores and linking disks (GPS24a Theorem 1.13), thimbles generate (GPS24a Corollaries 1.17, 1.27) | generation only | C02 |

## Elaboration

`lake env lean` on `packages/TriangulatedGenerationAndDecompositionsDictionary/Suggested.lean`,
run from the content checkout: 9 warnings "declaration uses `sorry`" (lines 89, 100, 111, 152, 163,
173, 181, 200, 240), no other message. The header imports 10 Mathlib modules and
`TauCeti.CategoryTheory.GrothendieckGroup.Triangulated.Basic`, from `#min_imports` (its odd
suggestion `Mathlib.Combinatorics.Quiver.ReflQuiver` was not needed) plus the modules of the
declarations used; no `set_option`, no import of another package or roadmap.

Exit status 0. The full gate, run on a scratch copy of `README.md`, `Suggested.lean` and
`metadata.toml` laid out as in the content repository, reports

```
gate TriangulatedGenerationAndDecompositionsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0
sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1
source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

(one line, wrapped here). The only failure is `git`, because the scratch copy is not a git
checkout; every other check is 0.

## Dependency check

```
depcheck: 37 roadmaps, 146 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line; the roadmap is in the merge order at line 383, after its last
supplier MinimalModelProgramDictionary (382).

## Notes for the maintainer

- Ownership of tilting objects of a triangulated category stays the human question REV~4 raised.
- The overlaps listing supplied with the job: no open pull request changes this roadmap or drops an
  id it cites, and no id it cites is defined only by an open revision.
- Nothing suspicious was found in the texts read.
