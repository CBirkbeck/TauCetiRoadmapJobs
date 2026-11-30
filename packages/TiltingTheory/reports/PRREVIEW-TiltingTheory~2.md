# Review of TiltingTheory (pull request #3310 at 5778079)
Folder: `TauCetiRoadmap/RepresentationTheory/TiltingTheory/`
**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The mathematics that is stated is correct where it could be checked (the Auslander–Reiten correspondence against Iyama–Zhang Theorem 2.1, the rejective definitions against Tsukamoto, the derived restriction against Krause), but T3.1 plans again the module-level tensor–Hom adjunction that NoncommutativeFlatness §0.7 owns on main, the Auslander–Smalø target T1.4 does not state its theorem, and `Suggested.lean` states one identification from T2.2 while the correspondence, Wakamatsu's lemma and the rejective criterion are statable and absent; it also carries a `set_option`. There are six small corrections and three format notes. Six of the nine cited sources could not be read, among them Auslander–Reiten, the source cited most; that is recorded for the human reviewers.

## R01 (P2) — T3.1 plans the tensor–Hom adjunction for a bimodule a second time: NoncommutativeFlatness §0.7 owns it on module categories, and the pinned Tau Ceti has it on complexes

An implementer of T3.1 item 1 would build `U ⊗_B − ⊣ Hom_A(U, −)` between `ModuleCat B` and `ModuleCat A` beside the one another roadmap is already charged with, and the two would then have to be compared. NoncommutativeFlatness on main, §0.7 "Rings: the balanced tensor product" (README lines 362–369, the bullet "Outer bimodule actions"), states exactly this: the `(A, C)`-bimodule structure on `M ⊗_B N`, and `M ⊗_B − : ModuleCat B ⥤ ModuleCat A` left adjoint to `Hom_A(M, −) : ModuleCat A ⥤ ModuleCat B`, "and symmetrically on the right", with the associator. For item 2, the complex-level adjunction is in the pinned Tau Ceti: `TauCeti.DGBimoduleCat.tensorInternalHomAdjunction` (`TauCeti/Algebra/Homology/DG/Bimodule/TensorProduct/Adjunction.lean`, line 350) is `tensorBimoduleFunctor.flip.obj M ⊣ M.internalHom` for a DG `(A, B)`-bimodule over DG algebras, and rings in degree zero with zero differential are a special case. Neither is named in T3.1 or in the supplier contracts, which cite only `Balanced/Basic.lean` and say "T3.1 owns the generic Artin-bimodule actions, adjunctions".

The smallest change: in T3.1 item 1 cite NoncommutativeFlatness §0.7 for the actions and the adjunction and keep here only what it does not state (the left-module form with `B = End_A(T)ᵒᵖ`, if the side convention differs, as a comparison; naturality in bimodule isomorphisms); in item 2 name the Tau Ceti adjunction as the complex-level input and keep the derived functors, the boundedness statements of item 3 and the unit/counit identifications. Add a `### From NoncommutativeFlatness` contract and correct the ownership sentence.

## R02 (P2) — `Suggested.lean` states none of the headline theorems except one identification from T2.2, although the correspondence, Wakamatsu's lemma and the rejective criterion are statable at the pins, and its docstring names no headline as not statable

The file is the acceptance test, and as it stands a library that proves `finiteAddCoresolution_iff_leftPerp_rightPerp` passes it without the Auslander–Reiten bijection the Summary calls "its main correspondence", without T1.3, T1.4, T3.3 or Layer 4. Three of these elaborate with the file's own definitions, `sorry` the only warning, in a copy of the file:

- Wakamatsu's lemma (T1.3): for an abelian `C` with `HasExt`, `P` closed under extensions, a short exact `S` with `IsRightApproximation P S.g` and `IsRightMinimal S.g`, the conclusion `extRightOrthogonal P 1 S.X₁`;
- the existence half of T2.3: for `P : ObjectProperty (ModuleCat A)` consisting of finitely generated modules of projective dimension at most `n`, containing the finitely generated projectives, closed under retracts, extensions and kernels of epimorphisms, with a right approximation of every finitely generated module, there is `T` with `IsClassicalTilting T`, `HasProjectiveDimensionLE T n` and `P = leftPerpFG (rightPerpFG (finiteAdd T))`;
- T4.1: the inclusion `P.ι` has a right adjoint with monic counit if and only if every object has a monic right `P`-approximation.

State these (and the `pd T ≤ 1` identity `T^⊥ = Gen T` of T2.2 if wanted). For T1.4 and T3.3 either state them or say in the module docstring which carrier each lacks (for T3.3 presumably the bounded derived category of finitely generated modules as a named carrier). The docstring's "approximation interface prototypes" should then become the list of headline theorems stated and not stated.

## R03 (P2) — `Suggested.lean` contains `set_option autoImplicit false` (line 30)

No `set_option` is allowed in the acceptance file, so that every statement is known to elaborate under the project's defaults. The line is not needed: a copy of the file without it elaborates with the same single `sorry` warning. Delete line 30.

## R04 (P2) — T1.4 names the Auslander–Smalø theorem without stating it, and four other targets leave their statement to the reader

T1.4 is one of the results the Summary promises, but its conclusion reads "existence and minimality of almost split conflations for the appropriate indecomposables" (line 46): an implementer cannot tell which indecomposables, nor what is to be proved about them, and no theorem number in [AS] is given to recover it. The statement intended is presumably: for `𝒳 ⊆ mod A` functorially finite, extension-closed and closed under summands, every indecomposable `C ∈ 𝒳` that is not Ext-projective in `𝒳` is the end term of an almost split sequence of `𝒳` (all three terms in `𝒳`, almost split with respect to maps in `𝒳`), and every indecomposable that is not Ext-injective in `𝒳` is the first term of one. Write it out, with the definition of Ext-projective used, and give the theorem number in [AS].

The same repair applies, in one sentence each, to "the relevant extension/kernel/cokernel closure statements" and "shortening where the Ext hypotheses allow it" (T0.2, line 32), "the closure and dimension-shifting lemmas used by the correspondence" (T1.2, line 40) and "the basic radical criterion" (T4.2, line 90; if it is the criterion that `𝒞′` is cosemisimple in `𝒞` exactly when the maps into each indecomposable `X ∉ 𝒞′` that factor through `𝒞′` are the radical maps, say so; that is Tsukamoto, the remark after Definition 3.17).

## C01 — The hypothesis `hM : Module.Finite A M` of `finiteAddCoresolution_iff_leftPerp_rightPerp` is implied by either side

`leftPerpFG _ M` has `Module.Finite A M` as its first conjunct, and a finite `add T`-coresolution embeds `M` in a retract of `Tⁿ`, which is finitely generated over the Noetherian ring `A`. The hypothesis can be dropped, or the docstring can say it is kept for convenience.

## C02 — `isRightApproximation_id` and `isLeftApproximation_id` are proved in three lines and ask an implementer for nothing

Each says that the identity of an object of `P` is an approximation of it, which is the definition evaluated at a boundary case. If they are kept as sanity checks of the two definitions, mark them so in a docstring (they have none); otherwise move the remark to T1.1 as a Check.

## C03 — T4.2 says "Construct the ideal of maps factoring through an additive subcategory and its additive quotient category", but the pinned Tau Ceti has both

`factorIdeal (P : ObjectProperty C) : TauCeti.MorphismIdeal C` is at `TauCeti/CategoryTheory/Preadditive/MorphismIdeal/FactorThrough.lean`, line 65, and the quotient by a morphism ideal is what StablePeriodicCurved §0.1 records (`I.Quotient`, `TauCeti.MorphismIdeal.lift`). The contracts already say the roadmap uses this infrastructure; T4.2 should say "use" and name the declaration, so that only cosemisimplicity and the chains are new.

## C04 — Nine of the fifteen targets carry no source locator, and four citations give no theorem or page

T0.1–T0.3, T1.2, T2.2, T3.1 and T3.2 cite nothing; T1.4 cites "[AS.]", T2.1 "[Miy86]", T3.3 "[Ha88 …; CPS86 …]" with no theorem number. The facts are standard, and a locator each would do: for instance Krause, Lemma 7.1.13 for Wakamatsu's lemma (it needs no epimorphism hypothesis there), Iyama–Zhang Theorem 2.1 for the three statements of T2.2 (the cotorsion pair, `𝒳 ∩ 𝒴 = add T`, `𝒳 ⊆ 𝒫_{≤n}`), Krause Proposition 9.2.10 at T3.3 where the restriction is used.

## C05 — T3.3 does not say how it relates to the compact-generator theorem of DGAInfinity §6.4

DGAInfinity on main, §6.4 (README lines 1241–1250), proves that a single compact generator `G` gives `D(C) ≃ D(RHom(G, G))` with compact objects matching perfect modules. A classical tilting module is such a generator of `D(A)` with `RHom_A(T, T)` concentrated in degree zero, so the unbounded equivalence behind T3.3 is an instance. Either cite §6.4 as the route's input and keep here the identification with `B`, the adjoint-pair form and the restriction to `D^b(mod)`, or say in Scope and ownership that the direct proof is intended and why.

## C06 — The description's second paragraph describes a package history that the pull request does not contain

"The v15 package records a successful targeted Lean build … The prototype is unchanged and has one admitted theorem proof" refers to versions a reader of this pull request cannot see. What the head shows: `Suggested.lean` declares 15 definitions and three theorems, two proved and one with `sorry`. The first paragraph's "exact-category and derived-module roadmaps" would be clearer with the names (GrothendieckEulerForms, StablePeriodicCurved, DerivedModuleAlgebra), and it should name NoncommutativeFlatness once R01 is applied.

## N01 — The README writes its mathematics in TeX (`\( … \)`, `\[ … \]`, `\operatorname`, `\mathcal`) throughout

GitHub shows these delimiters as raw text, so every formula from the Conventions on reads as source code. Write them in Unicode or code spans (`add T`, `⊥(T^⊥)`, `D^b(A-mod)`), the three displays as indented code blocks.

## N02 — The header of `Suggested.lean` is not in the house form

It imports eleven `Mathlib.<submodule>` files instead of the single `import Mathlib` (the file elaborates unchanged with `public import Mathlib` and the one `TauCeti` import); the docstring title is "approximation interface prototypes" rather than "<title>: target signatures"; `leftPerpFG` and the two `_id` theorems have no docstring; and the theorem takes `R` and `A` in one universe, which is worth a word.

## N03 — The Lean names and the README do not refer to each other, and the targets have no `*Needs:*` lines

Apart from `extRightOrthogonal`, none of the 18 declarations is named in the README, so a prose target cannot be matched to its formal statement; and each target's inputs are only in the contracts at the end. A Check or two would also earn their place: the README's own example `k[ε]/(ε²)` (the simple module lies in `⊥A` and not in `⊥(A^⊥)`) is the natural Check on the T2.2 formula.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| T2.2 / Lean theorem: finite `add T`-coresolution ⇔ `⊥(T^⊥)` | `T = A`; `M = 0`; `A = k[ε]/(ε²)`, `M = k`; wrong variant `⊥T` | `T = A`: both sides = f.g. projectives. `M = 0`: both true (`n = 0` biproduct). `M = k`: both false; `⊥A` would give true | holds | C01 (`hM` redundant) |
| T2.3 correspondence | `n = 0`; Iyama–Zhang Thm 2.1 (lines 138–143) | `n = 0`: tilting = progenerators, one basic class; resolving `𝒳 ⊆ proj` is `proj`; `add T = 𝒳 ∩ 𝒳^⊥ = proj` | agrees with source | R02 (not stated in Lean) |
| T2.3 order | `T^⊥ ⊆ T′^⊥` | left perpendicular reverses: `⊥(T^⊥) ⊇ ⊥(T′^⊥)` | holds | none |
| T2.1 tilting definition vs Lean `IsClassicalTilting` | `T = A`; `T = 0` over `A ≠ 0` | `A`: pd 0, Ext vanishes, length-0 coresolution: true. `T = 0`: `A` not a retract of `0`, no coresolution: false | definition determines object; Lean adds f.g. explicitly | none |
| T2.2, `pd T ≤ 1`: `T^⊥ = Gen T` | `T = A` | `A^⊥ = mod A = Gen A` | holds | none |
| T1.3 Wakamatsu | Krause Lemma 7.1.13 (lines 8631–8640); resolving ⇒ all degrees | source needs exactness and minimality only; README adds "epimorphism" (true, stronger hypothesis); syzygies stay in `𝒳`, so Ext¹ ⇒ Extⁱ | holds | C04; R02 |
| T1.1 definitions vs Lean | identity map; `P = ⊥` (empty property) | `𝟙 X` approximation iff `P X`; empty `P`: no approximation exists, `IsContravariantlyFinite` false | consistent | C02 |
| T1.2 AR-resolving vs `TauCeti.ExactStructure.IsResolving` | `proj` over `k[ε]/(ε²)` | `proj` satisfies the AR condition; simple has no finite projective resolution, so the Tau Ceti class fails (its field `finiteResolution`, `Resolving.lean` line 90) | README's distinction correct | none |
| T1.4 Auslander–Smalø | — | conclusion not stated ("appropriate indecomposables") | not checkable as written | R04 |
| T0.1 `finiteAdd` | `n = 0`; `T = 0` | zero object in `add T`; `add 0` = zero objects | as intended | none |
| T0.2 coresolution as resolution in `Cᵒᵖ` | Mathlib `hasFiniteResolutionOfLength` (inductive, `Basic.lean` line 54) on `P.op` | short exact `0→K→E→X→0` in `Cᵒᵖ` = `0→X→E→K→0` in `C` | correct direction | R04 (unstated lemmas) |
| T0.3 `𝒫_{<∞}` resolving; findim | `k[ε]/(ε²)` | `𝒫_{<∞} = proj`, findim 0, gldim ∞ | holds | none |
| T3.1 tensor–Hom adjunction | NoncommutativeFlatness §0.7; Tau Ceti `tensorInternalHomAdjunction` | same adjunction `M ⊗_B − ⊣ Hom_A(M, −)` on `ModuleCat`; DG version at the pin | duplicate | R01 |
| T3.2 side conventions | `f·t = f(t)`, `B = End_A(T)ᵒᵖ` | `T` left `A`, right `B`; `Hom_A(T, M)` left `B` by `(bφ)(t) = φ(tb)` | consistent | none |
| T3.3 derived equivalence, no finite gldim | Krause Prop 7.2.13 (line 8876), Prop 9.2.10 (line 12216), line 12203 | 7.2.13 assumes finite gldim; 9.2.10 restricts any `D(Λ) ≃ D(Γ)` to `D^b(mod)` for coherent rings; `D^perf = D^b(mod)` iff all f.p. modules have finite pd | README's caveats correct | C05 |
| T4.1 rejective ⇔ monic approximations | Tsukamoto Def 3.11, Prop 3.12 (lines 417–429); `𝒞′ = 𝒞`; `𝒞′ = 0` | `𝒞′ = 𝒞`: identity adjoint, counit iso. `𝒞′ = 0`: `0 → X` monic approximation | agrees with source | R02 |
| T4.2 cosemisimple, total chains | Tsukamoto Defs 3.17, 3.19 (lines 496–523) | (a) right rejective in the ambient `𝒞`, (b) cosemisimple in `𝒞_{i−1}`: as README | agrees | C03, R04 |
| Example `k[ε]/(ε²)` | self-injective | `A^⊥ = mod A`, `⊥(mod A) = proj`, `⊥A = mod A` | true | N03 |

- Source locators checked against the text: 9 (Tsukamoto Defs 3.11, 3.17, 3.19, Prop 3.12; Iyama–Zhang Thm 2.1; Krause §6.1, Lemma 7.1.13, Prop 7.2.13, Prop 9.2.10).
- Library declarations opened at the pin: 7 (`hasFiniteResolutionOfLength`, `hasFiniteResolution`, `extLeftOrthogonal`, `ExactStructure.IsResolving`, `admitsFiniteResolution`, `tensorInternalHomAdjunction`, `factorIdeal`); the files named in the contracts all exist.
- Cross-roadmap citations resolved on main: ArtinAlgebras Layers 0–4 and 7, GrothendieckEulerForms §§3.1–3.2, StablePeriodicCurved Layer 0 and §2.7, DerivedModuleAlgebra §0.I.1, QuiverRepresentations.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `sorry` the only warning (line 149). Elaborated types of all 18 declarations compared with the README: the binders reported as dropped are all present as instance arguments; nothing changed.
- One-tactic probe on the sorried theorem (`simp`, `rfl`, `infer_instance`, unfolding `simp`): not closed.
- Changes outside the folder: none (two files, 291 insertions).
- Overlap check: read ArtinAlgebras (it excludes tilting, README line 1496), GrothendieckEulerForms §§3.1–3.2 (owner of the finite-resolution resolving package; T1.2 states the different AR condition), and by object search NoncommutativeFlatness (owner of the module-level tensor–Hom adjunction, R01) and DGAInfinity (owner of the compact-generator theorem, C05); QuiverRepresentations and the open roadmaps of the vocabulary list were searched for approximations, tilting modules over Artin algebras, rejective subcategories and Wakamatsu's lemma with no hit, their scope sections not read.

Source independence: 9 passages compared with 3 sources (Tsukamoto, Iyama–Zhang, Krause), none shared; largest share AR, 5 of 17 locators; contents of AR not readable, so the arrangement was compared only through the README's own locators (Layers 1–2 draw on AR §§1 and 5, Layers 0, 3, 4 on other sources): no one-to-one run found.

Research link: Layer 2 is the correspondence of Auslander–Reiten (1991, Theorem 5.5) that Iyama–Zhang (2019, Theorem 2.1) restate and build on; Layer 4 is the rejective-chain interface of Iyama used by Tsukamoto (2020) for strongly quasi-hereditary algebras; Layer 3 is the Cline–Parshall–Scott/Happel/Rickard tilting equivalence. Rests on the README's references and the three texts read.

## Not verifiable

- [AR] Auslander–Reiten 1991 (§1, 1.3, §5, Theorem 5.5): Elsevier DOI, not fetched; Theorem 5.5 checked only through its restatement in Iyama–Zhang Theorem 2.1 (finite-dimensional algebras over an algebraically closed field, right modules), not at Artin-algebra generality.
- [AS] Auslander–Smalø 1981: Elsevier; no locator in the README either.
- [Ri] Rickard 1989, Theorem 6.4 and Proposition 8.1: Wiley, paywalled.
- [Miy86], [CPS86], [Ha88]: not fetched (Springer, Elsevier, book); cited without locators.
- [IZ] was read as arXiv:1801.04738v3, not the Pacific J. Math. version; Theorem 2.1 has the same number in the README's citation.
- Whether a public formalisation resembles the Lean file was not checked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Auslander–Reiten 1991, the source with the largest share of locators (5 of 17), could not be read: wording and arrangement were not compared with it.
- **Licence.** The description says the text was prepared with ChatGPT from an earlier "v15 package" not in the pull request; its provenance cannot be checked from the head.
