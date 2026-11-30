# Review of TiltingTheory (pull request #3310 at 4a6f6c3)
Folder: `TauCetiRoadmap/RepresentationTheory/TiltingTheory/`
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: T3.1 item 2 constructs the derived tensor–Hom adjunction of a bimodule, with its unit and counit, which DGAInfinity §5.1 on main already plans for DG algebras over a commutative ring, and T3.3 then has to compare the two constructions. The four findings of the previous review are repaired, and every statement that could be checked is correct: the six targets of `Suggested.lean` elaborate, none closes in one tactic, and the readable locators (Krause, Tsukamoto, Iyama–Zhang) support the text. There are two small corrections and two format notes. Auslander–Reiten, Auslander–Smalø, Miyashita and Rickard could not be read; that is recorded for the human reviewers.

## R01 (P2) — T3.1 item 2 builds the derived tensor and Hom of a bimodule, with their adjunction, unit and counit, a second time: DGAInfinity §5.1 owns them

An implementer of T3.1 would construct `U ⊗ᴸ_B − ⊣ RHom_A(U, −)` from replacements, while T3.3 obtains its equivalence from DGAInfinity §6.4, whose functors are DGAInfinity's own derived tensor and Hom; the sentence of T3.3 "identify the equivalence and its inverse with the adjoints of T3.2" then needs a comparison of two constructions of one object, which neither roadmap states. DGAInfinity on main, §5.1 (README lines 1062–1064), reads "Construct restriction along DG functors and `A∞` functors, derived extension, the derived tensor product of bimodules (through semi-free resolutions) and derived Hom, with their units, counits and projection formulas", over a commutative ground ring (its Conventions, item 1), and its Check (line 1076) gives the comparison of `D(R)` for a ring in degree zero with Mathlib's `DerivedCategory (ModuleCat R)`. T3.1 item 2 ("Identify complexes with DG modules over the rings in degree zero … Derive the adjunction using replacements … Identify the derived unit and counit", line 94) is that content for rings in degree zero; its *Needs* line names NoncommutativeFlatness §0.7, the pinned DG adjunction and DerivedModuleAlgebra §0.I.1, not DGAInfinity §5.1, and the contract "From DGAInfinity" names §6.4 only.

The smallest change: in item 2 take the derived tensor product, derived Hom, their adjunction, unit and counit and the degree-zero comparison from DGAInfinity §5.1, and keep here what it does not state: the translation from right DG modules to left modules of item 1 carried to the derived level, the computation by bounded-above projective and bounded-below injective complexes, and the finiteness and amplitude bounds of item 3. Add §5.1 to the *Needs* line of T3.1 and to the contract "From DGAInfinity".

## C01 — `boundedTiltingEquivalence` and `boundedTiltingCorrespondence` fix their instances with `letI` inside the statement

The first chooses `HasDerivedCategory.standard` for both module categories and both choose `IsNoetherianRing.of_finite R A` in the type, so a user who works with a `[HasDerivedCategory (FGModuleCat A)]` instance of their own, as Mathlib's statements do, cannot apply the theorem without unfolding the choice. Instance binders give the same statement: with `[IsNoetherianRing A]`, `[IsNoetherianRing (Module.End A T)ᵐᵒᵖ]`, `[HasDerivedCategory.{u} (FGModuleCat.{u} A)]` and `[HasDerivedCategory.{u} (FGModuleCat.{u} (Module.End A T)ᵐᵒᵖ)]` as binders and the same conclusion, the theorem elaborates in a copy of the file with `sorry` the only warning. The Noetherian property of `B` then becomes a hypothesis; if it is wanted as a conclusion, a separate instance for `(Module.End A T)ᵐᵒᵖ` over an Artin algebra states it.

## C02 — T0.1, T0.3 and T3.1 carry no source locator, and [CPS86] and [Ha88] are cited in T3.3 without a theorem number

A reader cannot tell which published statement the little finitistic dimension and its duality (T0.3) or the amplitude bounds (T3.1 item 3) are held against. A locator each would do; for T3.3 the theorem of Cline–Parshall–Scott and the chapter and section of Happel that are meant.

## N01 — `TauCeti.BalancedTensorProduct.nonempty_bimodLeftHomAdjunction` (contract "From NoncommutativeFlatness", line 158) is a name NoncommutativeFlatness proposes, not a declaration of the pinned Tau Ceti

It occurs nowhere in the pinned library; NoncommutativeFlatness declares it as a target in its `Suggested.lean` (line 1002). The sentence says "specifies", which is right; "the target NoncommutativeFlatness names …" would keep a reader from searching the library for it.

## N02 — The module docstring of `Suggested.lean` does not say that the roadmap is `README.md` and that the file states its headline theorems against the pinned libraries

One sentence in the house form would do; the paragraph on what T3.3 leaves unspecified (the functors as derived tensor and Hom) is already what the form asks for.

## Verified sound

Previous findings at this head: R01 (module-level tensor–Hom adjunction) repaired, "Use the outer actions, ordinary adjunction `U ⊗_B − ⊣ Hom_A(U,−)` and associator of NoncommutativeFlatness §0.7" (the derived level is the new R01); R02 repaired, six targets stated (`wakamatsu`, `exists_relativeAlmostSplit`, `finiteAddCoresolution_iff_leftPerp_rightPerp`, `boundedTiltingCorrespondence`, `boundedTiltingEquivalence`, `rightRejective_iff_monicRightApproximations`); R03 repaired, no `set_option` in the file; R04 repaired, "every indecomposable `C ∈ 𝒳` which is not Ext-projective ends an almost split conflation, and every indecomposable which is not Ext-injective begins one", and T0.2, T1.2, T4.2 now state their lemmas. C01–C03, C05, C06 and N01–N03 applied; C04 partly (C02 above).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| T0.1 `finiteAdd` | `n = 0`; `T = 0` | `n = 0`: retracts of the empty biproduct = zero objects; `add 0` = zero objects | as intended | none |
| T0.2 perpendiculars, shortening | `0→K→M→N→0`, `M,N ∈ ⊥𝒳`; tail with `Ext¹(K,P_d)=0`; Krause Lemma 7.1.6 | `Extⁱ(K,X)` sits between `Extⁱ(M,X)=0` and `Extⁱ⁺¹(N,X)=0`; tail splits, `K` summand of `P_(d−1)`; source: `⊥C ∩ Res(C) = C` | holds; locator supports | none |
| T0.2 `hasFiniteAddCoresolution` | Mathlib `hasFiniteResolutionOfLength.succ` in `Cᵒᵖ` | `0→K→E→X→0` in `Cᵒᵖ` is `0→X→E→K→0` in `C`, `E ∈ add T` | coresolution direction correct | none |
| T0.3 `𝒫_{<∞}`, findim | `k[ε]/(ε²)` | `𝒫_{<∞} = proj`, findim 0, gldim ∞; pointwise finite, bound 0 | holds | C02 |
| T1.1 approximations, minimality | identity; empty `P`; Krause §6.1 and lines 8624–8629 | `𝟙 X` approximation iff `P X`; empty `P`: no approximation; minimality `αφ = α ⇒ φ` invertible both sides | agrees | none |
| T1.2 AR-resolving | syzygy; `proj` over `k[ε]/(ε²)`; Krause Lemma 7.1.12 | `ΩX` kernel of epi in `𝒳`; `Ext^(q+1)(X,Y) ≅ Ext^q(ΩX,Y)`; `proj` resolving, simple has no finite resolution | holds | none |
| T1.3 / `wakamatsu` | proof by pushout; Krause Lemma 7.1.13(1) | `Hom(X′,X)→Hom(X′,A)` onto ⇒ `Ext¹(X′,Y)↪Ext¹(X′,X)`; pushout splits by minimality ⇒ class 0; source has no epi hypothesis beyond exactness | true in any abelian `C` with extension-closed `P` | none |
| T1.4 / `exists_relativeAlmostSplit` | zero ring; `C` projective; `𝒳 = A-mod` | zero ring: no indecomposable, vacuous; projective `C`: Ext-projective, no claim; `𝒳 = A-mod`: ordinary almost split sequences | consistent; [AS] not readable | none |
| T1.4 comparison paragraph | `g` almost split epi, `a : X → E` approximation | `ga` not a retraction; non-retraction `X′→C` lifts through `g` then `a`; minimal version unique over `C` | holds | none |
| T2.1 / `IsClassicalTilting` | `T = A`; `T = 0`, `A ≠ 0`; `A = 0`; Iyama–Zhang lines 25–28 | `A`: true (length 0); `T = 0`: `A` no retract of `0`, false; `A = 0`: `T = 0` tilting; source: pd finite, Ext vanishing, `add T`-coresolution of `Λ` | definition determines object | none |
| T2.2 / Lean iff | `T = A`; `M = 0`; `A = k[ε]/(ε²)`, `M = k`; wrong variant `⊥T` | `T = A`: both sides = f.g. projectives; `M = 0`: both true; `M = k`: both false, `⊥A` would say true; LHS forces `M` f.g. | holds | none |
| T2.2 `pd T ≤ 1`: `T^⊥ = Gen T` | `T = A`; `A₂`, `T = P₁ ⊕ S₁` | `A^⊥ = mod A = Gen A`; `T^⊥ = add(P₁ ⊕ S₁) = Gen T` | holds | none |
| T2.3 / `boundedTiltingCorrespondence` | `n = 0`; `A = 0`; injectivity; Iyama–Zhang Thm 2.1 (lines 138–143) | `n = 0`: `{proj}` ↔ `{proj}`; `A = 0`: singleton ↔ singleton; `add T = 𝒳 ∩ 𝒳^⊥` recovers `Q`; coresolved modules have `pd ≤ max pd Tᵢ ≤ n` | agrees with source | C01 |
| T2.3 order | `T^⊥ ⊆ T′^⊥`; Iyama–Zhang lines 32–34 | left perpendicular reverses inclusion; source orders by `T^⊥ ⊇ U^⊥` | holds | none |
| T3.1 item 1 sides | `U` as `(Bᵒᵖ,Aᵒᵖ)`-bimodule; pinned `tensorInternalHomAdjunction` (line 350) | right `Bᵒᵖ`-modules → right `Aᵒᵖ`-modules, `n ⊗ u ↦ u ⊗ n`; pin: `tensorBimoduleFunctor.flip.obj M ⊣ M.internalHom` on right DG modules | consistent | none |
| T3.1 item 2 | DGAInfinity §5.1 | same derived tensor, Hom, units, counits | duplicate | R01 |
| T3.1 item 3 amplitudes | module in degree 0 | `Tor_i`, `0 ≤ i ≤ d`, in degrees `[−d,0]`; `Extⁱ`, `0 ≤ i ≤ e`, in `[0,e]` | holds | C02 |
| T3.2 conventions, right pd | `op(f)·op(g)`; unit on `B`; coresolution | `op(f)·(op(g)·h) = h∘g∘f = op(g∘f)·h`; unit `op(f) ↦ f`, left `B`-linear; `Ext^q(Cᵢ,T) ≅ Ext^(q+1)(Cᵢ₊₁,T)` ⇒ `Hom(−,T)` exact, `pd T_B ≤ m` | consistent | none |
| T3.3 / `boundedTiltingEquivalence` | `T = A`; dual numbers; Krause Prop 9.2.10 (line 12216), Prop 7.2.13 (line 8876) | `T = A`: `B ≅ A`, identity; `Perf ≠ Dᵇ(mod)` for `k[ε]/(ε²)`; 9.2.10 restricts any `D(Λ) ≃ D(Γ)`, coherent rings; 7.2.13 assumes finite gldim | true; `B ↦ T` under `T ⊗ᴸ_B −` | C01 |
| T4.1 / Lean iff | `P` empty, `C` nonempty; `P = ⊤`; no additivity; Tsukamoto Def 3.11, Prop 3.12 (lines 415–429) | empty: both sides false; `⊤`: identity both sides; mono ⇒ unique factorization ⇒ adjoint, counit = approximation | true in any category; agrees with source | none |
| T4.2 criterion | `X ∈ 𝒞′`; `X` indecomposable outside; Tsukamoto Def 3.17 and remark (lines 496–503), Def 3.19 (lines 512–521) | `I(Y,X) ⊆ rad(Y,X)` since a non-radical map onto `X` splits and `𝒞′` is summand-closed; `rad(𝒞/I) = (rad + I)/I` | holds; agrees | none |
| T4.2 pinned lemma | `mem_factorIdeal_iff` (line 131) | hypotheses `HasBinaryBiproducts`, `P.Nonempty`, `P.IsClosedUnderBinaryProducts`; conclusion single factorization | as README says | none |
| Check of T2.2, worked examples | `k[ε]/(ε²)`; `A₂` | `Ext¹(k,A) = 0`, `Ext¹(k,k) ≠ 0`, `A^⊥ = mod A`; `P₁ ⊕ S₁` tilting, nonprojective | true | none |

- Source locators checked against the text: 11 (Krause §6.1, Lemmas 7.1.6, 7.1.12, 7.1.13, Props 7.2.13, 9.2.10; Tsukamoto Defs 3.11, 3.17 with its remark, 3.19, Prop 3.12; Iyama–Zhang Introduction and Thm 2.1).
- Library declarations opened at the pin: 9 (`extLeftOrthogonal`, `hasFiniteResolutionOfLength`, `hasFiniteResolution`, `TauCeti.IsRightAlmostSplit`, `TauCeti.IsLeftAlmostSplit`, `ShortComplex.IsAlmostSplit`, `tensorInternalHomAdjunction`, `mem_factorIdeal_iff`, `DerivedCategory.Bounded.singleFunctor`); the files named in the contracts exist; no approximation, minimality or tilting-module declaration at the pin.
- Cross-roadmap citations resolved on main: ArtinAlgebras §§0.2–0.6, 2.2–2.3, 3.1, 3.3, 4.3, 7.1, 7.2; NoncommutativeFlatness §0.7; DGAInfinity §6.4 (and §5.1 read); DerivedModuleAlgebra §0.I.1; StablePeriodicCurved §§0.1, 2.7; GrothendieckEulerForms §§3.1–3.2.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: six `sorry` warnings and nothing else. Elaborated types of all 24 declarations compared with the README: the Artin binders of the five module-theoretic theorems are present; the definitions need none; nothing changed.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) on the six sorried theorems: none closes. The two proved `_id` theorems are marked as sanity checks and mirrored by the Check of T1.1.
- Changes outside the folder: none (two files, 399 insertions).
- Overlap check: read ArtinAlgebras (it excludes tilting, README line 1496; its §3.5 owns the equivalence of almost split conflations with Auslander–Reiten duality, not the Auslander–Smalø theorem), NoncommutativeFlatness §0.7 (owner of the module-level adjunction, cited), GrothendieckEulerForms §§3.1–3.2 (owner of the finite-resolution resolving package, cited), DGAInfinity §§5.1, 6.3–6.4 (owner of derived tensor and Hom of bimodules: R01; of the compact-generator theorem: cited); the open roadmaps, QuiverRepresentations and the revision of ArtinAlgebras among them, were searched for approximations, contravariant finiteness, Wakamatsu's lemma, rejective subcategories and tilting modules over Artin algebras with no hit.

Source independence: 11 passages compared with 3 sources (Krause, Tsukamoto, Iyama–Zhang), none shared; largest share AR, 5 of 22 locators, its text not readable; contents compared with Krause (5 locators): Layer 1 draws on its §§6.1 and 7.1, Layer 3 on §9.2, Layers 0, 2 and 4 on other sources: independent.

Research link: Layer 2 is the correspondence of Auslander–Reiten (1991, Theorem 5.5) that Iyama–Zhang (2019, Theorem 2.1) restate and build on; Layer 4 is Iyama's rejective-chain interface used by Tsukamoto (2020); Layer 3 is the Cline–Parshall–Scott, Happel, Rickard tilting equivalence. Rests on the README's references and the three texts read.

## Not verifiable

- [AR] Auslander–Reiten 1991 (§1, 1.3, §5, Theorem 5.5): paywalled DOI; Theorem 5.5 checked only through Iyama–Zhang Theorem 2.1 (finite-dimensional algebras over an algebraically closed field, right modules).
- [AS] Auslander–Smalø 1981, Theorem 2.4: paywalled DOI, no restatement found in the cached texts; the number was not confirmed.
- [Miy86] p. 113 and §1: paywalled DOI.
- [Ri] Theorem 6.4 and Proposition 8.1: the publisher's page refused the request.
- [CPS86], [Ha88]: not fetched; cited without locators.
- [IZ] was read as arXiv:1801.04738v3, not the journal version.
- Whether a public formalisation resembles the Lean file was not checked beyond the pinned libraries.

## Source issues

- none

## For the human reviewers

- **Not tested.** Auslander–Reiten 1991, the source with the largest share of locators (5 of 22), could not be read: wording and arrangement were not compared with it.
- **Not tested.** Auslander–Smalø 1981, Theorem 2.4, the only source of the headline T1.4, could not be read; the statement in the README is the standard one.
