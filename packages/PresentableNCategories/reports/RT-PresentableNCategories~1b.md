<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31357#issuecomment-7633186955 -->
Red team round 1 pass b (claude) of 013d36f

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (proof routes of §§1.1, 1.3, 2.4, 2.5, 4.1, 6.2, 8.2, 9.4 and the module docstring, against Gest and Aok25, statements against HA), none shared beyond 6 consecutive words; the closest are the three-step proof routes of §2.5 (Aok25, proof of Proposition 2.12) and §8.2 (Gest, proof of Proposition 4.4), whose steps the argument forces; largest share Gest, 51 of about 160 locators; contents compared with Gest (Lectures II–IV and VI): independent, Layer 2 joins Lecture II (Proposition 2.11) to Lecture III, Layer 6 joins Lecture VI (Lemma 6.3) to Lecture IV and its appendix, Layer 7 has no counterpart, Layer 9 is from Aok25, and the order is forced by the needs lines.

**Research link:** Layers 0–8 are the categorical foundation of Scholze–Stefanich's Gestalten (Scholze, lecture notes 2026) in the fixed-κ form of Aoki (2025); Layer 9 is Aoki's comparison with Stefanich (2020) and his disproof of Stefanich's conjecture on limits. RationalAnalyticPrismatization Layer 0 uses them. Rests on the README and on Gest and Aok25 as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The example closing Layer 9 describes `Dom_{ℵ₁}` as a fibre product of the wrong two objects

   A reader who takes the last Examples bullet of Layer 9 (line 1338) as the definition gets a
   different object from the one §9.4 defines, and the sentence is false as it stands. It names
   `Pr^L_{ℵ₁,st}` and `Fun(Δ[1], Pr^L_{ℵ₁,st})` and says that `Dom_{ℵ₁}` "is their fibre product over
   `Pr^L_{ℵ₁,st}`". The fibre product of these two over `Pr^L_{ℵ₁,st}` is, along `cofib` and the
   identity, `Fun(Δ[1], Pr^L_{ℵ₁,st})` itself, and along `cofib` and the zero functor it is
   `Dom_{ℵ₁} × Pr^L_{ℵ₁,st}`; neither is `Dom_{ℵ₁}`. Test on the first Check of §9.4: `0 → C` with
   `C ≠ 0` is an object of `Fun(Δ[1], Pr^L_{ℵ₁,st})` and is not in `Dom_{ℵ₁}`. §9.4 (lines 1297–1300)
   and Aok25 Definition 4.15 have the right statement: `Dom_κ` is the fibre of `cofib` over the zero
   object. The smallest repair is to say so: "`Dom_{ℵ₁}` is the fibre product of
   `Fun(Δ[1], Pr^L_{ℵ₁,st})` and the zero ∞-category 0 over `Pr^L_{ℵ₁,st}`, along `cofib` and
   `0 → Pr^L_{ℵ₁,st}`."

2. **F02** (P2) The needs line of the new unit E0.9 credits EnhancedDerivedSheaves §E0.5 with the colimits of `Cat∞` and its generation by `Δ[0]` and `Δ[1]`, which §E0.5 does not state

   An implementer of the new unit `additions/kappa-small-simplicial-sets-compact-in-catinfty.md`
   who opens §E0.5 for the two facts its proof route rests on (κ-filtered colimits in `Cat∞` computed
   as colimits of quasicategories, and generation of `Cat∞` under small colimits by `Δ[1]`) finds
   neither. §E0.5 of `TauCetiRoadmap/EnhancedDerivedSheaves/README.md` lists as supplied "the locally
   Kan coherent-nerve theorem, `Cat∞` with core functor mapping spaces, the Kan-space instance
   `Spaces`, and space-valued straightening", and its own targets are the universe control of mapping
   spaces; colimits of `Cat∞` do not occur in it. The owner is GeneralizedCohomology §2.11 (G2.11),
   which constructs the colimits of `Cat∞` from the marked categorical model and proves that
   `Δ[0]` and `Δ[1]` generate it "by spines, finite cell attachment and filtered unions" (the words the
   needs line borrows), and which BordismFormalGroups F6.5 consumes in that form. This roadmap's own
   §1.1 cites it correctly (lines 281–284). The smallest repair is in the last line of the unit:
   keep "§E0.5 (the supplied `Cat∞`)" and move the other two clauses to "`GeneralizedCohomology` G2.11
   (u-small colimits of `Cat∞` computed as homotopy colimits; generation by `Δ[0]` and `Δ[1]` through
   spines, finite cell attachments and filtered unions), consumed through `BordismFormalGroups` F6.5",
   in the form in which EnhancedDerivedSheaves' Dependencies of Layer E5:presentability already cite
   G2.11. When the unit is applied to the supplier, Layer E0's Dependencies and the table of other
   roadmaps then take one line naming G2.11 for E0.9 (they name it today for E5:presentability.5 only).

Two findings (both P2), four small corrections and three format notes. The mathematics of the forty
sections, recomputed below, stands; the two findings are one false sentence in an Examples list and
one needs line of a supplier addition that names the wrong owner.

## C01 — The first Check of §4.1 says that "omitting the `D(k)`-linearity would give `Ani`", which is true only of a different object from the one the sentence is about

Read as written (line 720), the sentence is about the unit `D(k)` of `Mod_{D(k)}(1Pr)`, and its
endomorphisms without linearity are `Ind_κ` of the κ-good endofunctors of `D(k)`, not `Ani`. What is
meant is what RationalAnalyticPrismatization §0.1 says in its first Check: taking `1Pr` in place of
`Mod_{D(k)}(1Pr)` gives the endomorphisms of the unit `Ani` of `1Pr`, which are `Ani`. Say "Taking
`1Pr` in place of `Mod_{D(k)}(1Pr)`, that is omitting the `D(k)`-linearity, would give `Ani`".

## C02 — §0.1 cites HTT Corollary 4.2.3.11 for a statement whose hypothesis `τ ≪ κ` the roadmap does not have

The third bullet of §0.1 (lines 152–154) holds for all regular `κ ≤ λ`, and Aok25 Lemma 4.11 proves
it so. HTT Corollary 4.2.3.11 (printed p. 253) is stated for `τ ≪ κ` and for colimits indexed by
τ-filtered posets; Aoki uses its proof, the decomposition of a diagram into its small subdiagrams,
which needs no such relation (Aok25 Remark 4.12 says why the τ-filtered form fails). Write "the
proof of HTT Corollary 4.2.3.11", as Aoki does. In the same list, HTT Corollary 5.3.4.15 gives
closure of `C^κ` under κ-small colimits only; closure under retracts is immediate and needs no
locator, or is HTT Remark 5.3.4.16.

## C03 — The third Check of the new unit E5:presentability.8 argues that `Spaces` is not stable by a loop-space computation that presupposes a base point

In `additions/spectra-idempotent-in-prl.md`, `Spaces` is said not to be stable because the pushout
of `∗ ← S⁰ → ∗` is `S¹`, "whose loop space is `ℤ` and not `S⁰`", with a pointer to
§E5:presentability.2. That Check of the supplier is about pointed spaces. For `Spaces` itself the
reason is shorter and is the one that applies: it has no zero object, the initial object `∅` and
the terminal object `∗` being different. Either say that, or say "its pointed objects `Spaces_∗`
are not stable either, since …".

## C04 — The clause "and every `CAlg(nPr)`" of §3.3 uses §5.1, which in turn needs §3.3

§3.3 (line 603) states that every `CAlg(nPr)` is κ-compactly generated; this needs `nPr` to be a
commutative algebra of `Pr^L_κ`, which is §5.1, and §5.1 lists §§3.2–3.5 among its needs. Nothing
is circular in the mathematics (the clause is the instance `C = nPr` of §3.3), but the two needs
lines read as a cycle. Move the clause to §5.1 or §5.2, or mark it "(an instance, after §5.1)".

## N01 — `nPr` without subscript changes meaning in Layer 9

In Layers 5–8 `nPr` is the fixed-κ tower; §9.1 redefines `nPr` "without subscript" as the colimit
over κ, and §9.4 then writes `2Pr (§9.1)` beside `2Pr_κ`. The Conventions paragraph on the indexing
of the tower would be the place for one sentence saying so.

## N02 — Two Checks use sections their needs lines do not list

The second Check of §3.1 uses EnhancedDerivedSheaves §E5:presentability.6, and the first Check of
§0.1 uses the Checks of §E0.8 (listed); §3.1's needs line could add "§E5:presentability.6 (used by
the Check only)". The Layer 3 Dependencies line already has it.

## N03 — §7.4 says `h₂^κ(1Pr)` "is" a sub-bicategory of `SSet.QCat.bicategory`

With the large model of `1Pr` its objects are small ∞-categories `C^κ`, so the comparison is a
biequivalence (as §7.1 says of the choice of representatives); "is biequivalent to" would match.

## Questions for the author

- §2.4, limit cardinals: the statement that `Pr^L_κ` "is a retract of none" of the `Pr^L_λ`, λ < κ,
  is taken from the sketch of Gest Proposition 2.11, which asserts it without an argument, and the
  proof route's sentence ("κ-small coproducts are not generated by coproducts of a single size
  below κ") is not yet one. What is the intended argument? I could not supply one, so this is
  a question and not a remark.

## Dependency check

    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD or CYCLE line. PresentableInfinityCategories, AccessibleInfinityCategories and
QuasicoherentSheavesOnPrestacks are named in Scope as coincidences and nowhere in a needs line.

## Supplier citations of the sections (all sections are new)

EDS = EnhancedDerivedSheaves on main; GC = GeneralizedCohomology on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | EnhancedDerivedSheaves §E0.8 (*IsKappaCompact*, *IsKappaAccessible*, *IsPresentable*), §E3.2, §E5:presentability.1 (*compactObjects*) | yes | yes | the three names are in the "Provide" line of §E0.8; κ-accessible is "generated under κ-filtered colimits by a small subcategory of κ-compact objects"; §E3.2 gives small limits of presentable categories; `C^κ` is defined in §E5:presentability.1 |
| 0.1 | GeneralizedCohomology §2.11 (`Ind_κ` and its universal property) | yes | yes | |
| 0.2 | EnhancedDerivedSheaves §E5:presentability.2 (*PrL*, *presentableLeftFunctors*), §E5:presentability.3 (*rightAdjoint_preservesKappaFiltered_iff*) | yes | yes | §E5:presentability.3: adjunction of presentable ∞-categories, source κ-accessible; covers the use |
| 0.2 | GeneralizedCohomology §2.11 (universal property of `Ind_κ`) | yes | yes | |
| 0.3 | EnhancedDerivedSheaves §E5:presentability.2 (*PrR*, `PrL ≃ PrRᵒᵖ`), §E5:presentability.3, §E3.2 (*adjointFunctorTheorem*) | yes | yes | |
| 0.4 | EnhancedDerivedSheaves §E0.8 (*IsAccessibleFunctor*), §E3.2 | yes | yes | |
| 1.1 | EnhancedDerivedSheaves §E0.5 (`Cat∞`), §E5:abstract.4 (*idemCompletion*), §E5:abstract.5 (*barrBeckLurie*), §E0.8 | yes | yes | *barrBeckLurie* asks for G-split realizations only, as §1.1 uses |
| 1.1 | EnhancedDerivedSheaves §E0.9 | supplier addition | yes | next free id of Layer E0 (last unit E0.8); see R02 for its needs line |
| 1.1 | GeneralizedCohomology §2.11 (`Cat∞` has small colimits, generated by `Δ[0]`, `Δ[1]`) | yes | yes | |
| 1.2 | GeneralizedCohomology §2.11 (`Ind_κ`, universal property, compact-representable comparison) | yes | yes | also its Check on finite spectra of even Euler characteristic, used in §1.2 |
| 1.2 | EnhancedDerivedSheaves §E5:presentability.1 (*indCompactComparison*), §E5:abstract.4 (*idemCompletion*) | yes | yes | *indCompactComparison* is the case κ = ω, idempotent complete with finite colimits |
| 1.3 | EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit*), §E0.4 (*IsFinal*, *isFinal_iff_colimit*) | yes | yes | |
| 1.4 | EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit_right*) | yes | yes | |
| 2.1 | EnhancedDerivedSheaves §E0.9 | supplier addition | yes | see R02 |
| 2.1 | EnhancedDerivedSheaves §E5:presentability.3 | yes | yes | same hypotheses as in the row of 0.2 |
| 2.2 | EnhancedDerivedSheaves §E0.9 (`Δ[1] × Δ[1]` compact in `Cat∞`) | supplier addition | yes | see R02 |
| 2.2 | EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*, *presentableTensorUniversal*), §E5:abstract.1–.2 | yes | yes | |
| 2.2 | GeneralizedCohomology §2.11 (monoidal Ind by Day convolution) | yes | yes | |
| 2.3 | EnhancedDerivedSheaves §E5:presentability.7 | supplier addition | yes | next free id (last unit .6); cites only locators the README gives |
| 2.4 | EnhancedDerivedSheaves §E0.9 | supplier addition | yes | see R02 |
| 3.1 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | "presentably symmetric monoidal" is used, not defined, in §E5:abstract.2; the roadmap's Layer 3 opening says what it means |
| 3.2 | EnhancedDerivedSheaves §E5:abstract.2 (*leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit*) | yes | yes | |
| 3.2 | GeneralizedCohomology §2.11 (relative adjunctions) | yes | yes | lax structure on the right adjoint |
| 3.3 | EnhancedDerivedSheaves §E5:abstract.2 (*operadicAlgebras*, *commutativeAlgebras*, *algebraForget*) | yes | yes | |
| 3.4 | EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*, *categoricalModuleBaseChange*), §E5:abstract.2 | yes | yes | `M ⊗_C RMod_A(C) ≃ RMod_A(M)` |
| 3.5 | EnhancedDerivedSheaves §E3.2 (*adjointFunctorTheorem*), §E5:abstract.2 (*operadicAlgebras*, *leftModuleObjects*) | yes | yes | |
| 4.1 | EnhancedDerivedSheaves §E5:abstract.2 (*moduleObjects*), §E5:presentability.2 (*categoricalModuleBaseChange*) | yes | yes | |
| 4.2 | EnhancedDerivedSheaves §E5:presentability.2 (*categoricalModuleBaseChange*) | yes | yes | |
| 6.1 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes | symmetric monoidal ∞-categories |
| 6.3 | EnhancedDerivedSheaves §E5:presentability.2 (*categoricalModuleBaseChange*) | yes | yes | |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.2 (*spectra*, *presentableTensor*), §E5:presentability.4 (*IsDualizablePresentable*) | yes | yes | |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.8 | supplier addition | yes | next free id after .7 |
| 7.4 | GeneralizedCohomology §2.11 (relative adjunctions) | yes | yes | as in the row of 3.2 |
| 9.1 | GeneralizedCohomology §2.11 (colimits in `Cat∞`, nested universes) | yes | yes | |
| 9.3 | EnhancedDerivedSheaves §E3.1 (Kan extensions), §E0.4 (stability) | yes | yes | |
| addition E0.9 | EnhancedDerivedSheaves §E0.5, §E0.8 | yes | §E0.5: no, for two of its three clauses | R02 |
| addition E0.9 | BordismFormalGroups F6.5 | yes | yes | |
| addition E5:presentability.7 | EnhancedDerivedSheaves *PrL*, *presentableTensor*, *presentableTensorUniversal*, *isPresentable_iff_accessibleLocalization* | yes | yes | names of §§E5:presentability.2 and E0.8 |
| addition E5:presentability.8 | EnhancedDerivedSheaves *PrL*, *presentableTensor*, *presentableTensorUniversal*, *spectra*, *stabilization*, *sigmaInfinity*, *commutativeAlgebras*, *leftModuleObjects* | yes | yes | |

Named outside needs lines and checked: RationalAnalyticPrismatization §§0.1–0.4 (the table of
Scope, row by row; its `StRing` is the colimit of §5.3, formed in `Pr^L_κ` from `CAlg(Ani)` on);
AnalyticStacks §0.7, §§7.2–7.3 (`Pr_(D,S)`, `1Aff_V`, `Pr_X`); RefinedTraceMethods §4.1;
QuasicoherentSheavesOnPrestacks §§1.2, 1.5 at its open head; PresentableInfinityCategories §§5.3–5.5,
5.8 and AccessibleInfinityCategories §§3.1.3–3.1.4 at their open head. Each heading exists and
states what the Scope paragraph says of it.

Library names, each opened at the pin: `SSet.Quasicategory`, `SSet.spaces`, `SSet.catInfty`,
`SSet.IsLocallySmall`, `SSet.IsCardinalFiltered`, `SSet.HasCardinalFilteredColimits`,
`SSet.PreservesCardinalFilteredColimits`, `SSet.HasColimitsOfSize`, `SSet.SymmetricMonoidal`,
`SSet.InfinityOperad`, `TauCeti.Biequivalence`, `SSet.QCat.bicategory`,
`CategoryTheory.Bicategory.Adjunction` and its `comp` (`f₁ ≫ f₂ ⊣ g₂ ≫ g₁`),
`CategoryTheory.Pseudofunctor.mapAdjunction`, `CategoryTheory.ExactPairing` (coevaluation
`𝟙 ⟶ X ⊗ Y`, evaluation `Y ⊗ X ⟶ 𝟙`, as §6.1 uses it), `Cardinal.IsRegular`, `Cardinal.univ`. The
pins have no κ-compact object of a quasicategory, no `Ind_κ`, no presentability predicate and no
algebra or module objects of a symmetric monoidal quasicategory, as the README says.

## Suggested.lean

The file declares nothing, so there is no table of declarations and no signature to elaborate (no
Lean was run). Headline theorems read from the README and their place in the module docstring:

| headline | README | statable at the pins? | named in the docstring? |
| --- | --- | --- | --- |
| `Pr^L_κ` κ-compactly generated; a commutative algebra of itself; κ-compact in itself for successor κ | §§2.1, 2.2, 2.4 | no: needs κ-compact objects and `Ind_κ` | yes |
| Gabriel–Ulmer duality | §1.2 | no: same | yes |
| `A ↦ Mod_A(C)` fully faithful, κ-good, right adjoint `End(1)`; the tower | §§4.1, 5.1–5.2 | no: needs `CAlg` and `Mod` in an ∞-category | yes |
| ambidexterity criterion | §8.2 | no: needs the enrichment and `h₂M`; a statement in a bare bicategory cannot express adjoints of the unit and counit | yes |
| comparison with Stefanich; no pullback in `2Pr` | §§9.2, 9.4 | no | yes |

No statable headline is absent, nothing is padding, and no stand-in is used.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, `p ⊣ t₁`, `t₀ ⊣ p` in `SSet.QCat.bicategory` | `Hom(p x, ∗)` against `Hom(x, 1)`; `Hom(0, x)` against `Hom(∗, p x)` | both sides a point in each case; `p ⊣ t₀` would need `1 ≤ 0` | true, matches Mathlib's unit `𝟙 a ⟶ f ≫ g` | none |
| 0.2, mapping anima and the Check `X ↦ X × A` | `A` infinite, κ = ℵ₀, κ = \|A\|, κ > \|A\| | point ↦ `A`: compact never; κ-compact iff \|A\| < κ | true | none |
| 0.4 / 2.5, inclusion preserves μ-compact objects for μ ≥ λ only | right adjoint `D ↦ Ind_κ(D^λ)`; `Ani` in `Pr^L_λ` | preserves μ-filtered colimits for μ ≥ λ; `Ani` κ-compact in `Pr^L_λ` would force `Ani = 0` | true | none |
| 1.1, `G` does not preserve coproducts | `Δ[0] ⊔ Δ[0]` | in `Rex_{ℵ₀}`: `Ind` gives `0 × 0 = 0`, so `Δ[0]`; in `Cat∞`: two points, no initial object | true | none |
| 1.2, idempotent completeness at ℵ₀ | finite spectra of even Euler characteristic | closed under shifts (χ ↦ −χ) and cofibres; `𝕊` a retract of `𝕊 ⊕ Σ𝕊`, χ = 0 | true | none |
| 1.4 Check | `C_n = Ani^n` along extension by `∅` | limit of right adjoints `∏_ℕ Ani`; the union has no terminal object (`Map(δ_i, T) = ∅` for `i` outside the support) | true | none |
| 1.5, product against coproduct | `I` with \|I\| ≥ κ, object `(∗)_I` | in `Ind_κ(∏ Ani^κ)`: `colim_J Map((∗), ∗_J) = ∅`; in `∏ Ani`: a point | true, comparison not fully faithful | none |
| 2.3, comparison of internal Homs | `C = Fun(N(A), Ani)`, `A` a finite poset; `C = Fun(Bℕ, Ani)` at ℵ₀; coproduct of κ copies of `Ani` | first: `Ind_κ Fun(N(A)ᵒᵖ, D^κ) ≃ Fun(N(A)ᵒᵖ, D)` by HTT 5.3.5.15; second: the free ℕ-anima is compact with infinitely many components, so not in `Fun(Bℕ, Ani^{ℵ₀})`; third: `Ind_κ(∏ Ani^κ)` against `∏ Ani` | true; "uncountable" is needed | none |
| 2.5, only 0 is κ-compact in `Pr^L_λ`, κ < λ | `C → ∏_I C`, \|I\| = κ | factor through `⊕_{I₀}`; projection to `i ∉ I₀` gives `id_C ≃` constant at `∅` | true | none |
| 3.1 Check, `Fun(BC_p, Sp)` | `⊕_n Σⁿ Hℤ/p` | `π₀` of fixed points: `∏_ℕ ℤ/p` against `⊕_ℕ ℤ/p` | true | none |
| 3.2, κ-compact modules for uncountable κ | `k` over `k[ε]/ε²` at ℵ₀; `k[x]` over `k` | no finite free resolution; `k[x] ↦ ⊕_ℕ k` | true; uncountable needed | none |
| 3.3, κ-compact algebras | free algebra on `𝕊`; `k[x_i : i ∈ I]`, \|I\| ≥ ℵ₁ | `⊕_n Σ^∞_+ BΣ_n` not compact; dimension \|I\| not ℵ₁-compact while the unit of `Mod_A` is | true, both directions | none |
| 4.1, "a morphism of `Pr^L_κ`", not of `CAlg(Pr^L_κ)` | `ℚ[t]` in `CAlg(D(ℚ))` with `⊗ = ⊔` | 3 variables against 4; `ℚ[t] ⊔ ℚ = ℚ[t] ≠ ℚ` | true | none |
| 4.1, colimit larger than the union | `D(ℤ[x_1, …, x_m])` | `M ⊗ ℤ[x_{m+1}, …]` has `x_{m+1}` injective on homology, so `ℤ` is not extended | true | none |
| 5.3, initial and terminal sequences | `(∗, Ani, 1Pr, …)`, `(∗, 0, 0, …)` | `Mod_∗(Ani) = Ani`, `Mod_{Ani}(1Pr) = 1Pr`; `End_0(1)` terminal in `nPr`, `Map_0(1, 1) = ∗` | true | none |
| 5.5, Gest Remark 3.16 for n = 1, 2 | n = 0, 1 with κ successor | `(1Pr)^κ = Mod_{Ani}((1Pr)^κ)`; `(2Pr)^κ = Mod_{1Pr}((1Pr)^κ)` needs `1Pr` κ-compact, §2.4 | true | none |
| 6.1, dualizable objects | `Ani` cartesian; `Ani^S` in `Pr^L_κ` | triangle composite constant at `c₁`; coevaluation is the indicator of the diagonal, κ-compact iff \|S\| < κ | true | none |
| 6.2 | `Sp → Mod_{𝕊[1/p]}`; `F` an equivalence | `π₀ End(𝕊)`: `ℤ → ℤ[1/p]`; unit an equivalence | true; unit hypothesis needed | none |
| 6.3, `R = 1 × 1` | `V` semiadditive; `V = Ani` | `A ⊗_{A×B} B = B[e⁻¹] = 0`, so `Mod_{1×1}(V) = V × V`, evaluation `a_11 ⊕ a_22`; in `Ani`, `∗ × ∗ = ∗` | true | none |
| 6.4, dualizable iff dualizable in `PrL` and κ-compact | `∏_I Sp`, \|I\| ≥ κ and < κ; `D(ℚ)` | not κ-compact (identity does not factor through `∏_J Sp`); `Hℚ = colim(𝕊 →2 𝕊 →3 ⋯)` κ-compact for κ > ℵ₀ | true | none |
| 7.1, `h₂^κM` locally full only for n = 2 | `M = 2Pr`, `X = Y = 1Pr`, `f = g = Ani` | 2-cells: all anima against κ-compact anima | true | none |
| 7.4 Checks | `− ⊗ ℤ[T]`; `Fun(Δ[1], Ani)` | restriction sends `ℤ[T]` to `⊕_ℕ ℤ`; `ev₁ ⊣ const ⊣ ev₀`, each with a filtered-colimit-preserving right adjoint | true | none |
| 8.2 (i) ⇒ (ii) | identity; diagonal `X → X × X` for `V` stable and `V = Ani`; `D(k) → D(k[x])` at n = 2 and one level up | stable: right adjoints `a ⊕ b`, `0 → V`; `Ani`: `a × b` fails coproducts, left adjoints `a ⊔ b`, `∅` exist; `k[x] ⊗ ∏_ℕ k ≠ ∏_ℕ k[x]`; at ℵ₀ restriction `D(k[x]) → D(k)` is not an object of the κ-internal Hom, and the Example says "uncountable κ" | true; directions of units and counits agree with Mathlib | none |
| 9.2 Check, local smallness | free group on `K` generators, finite quotient `Q` | `G → π₀ Aut(x)` not injective if the target is small; `g` acts on the regular `Q`-anima by `φ(g) ≠ 1` | true | none |
| 9.3, nilpotency bound `2^α` | α = 0; `Y(β)`; limit steps | `Y(β)` γ-nilpotent iff γ > β (take δ = 0); `X(0) = Y(0) ≠ 0` is 1-nilpotent, so the bound `2·α` fails and Aoki's witness fails; `Y(2^α)` works, `2^α < κ` | true; corrects the source | none |
| 9.3, `F_ρ` λ-good iff `ρ ≤ λ` | `ρ = λ + λ` | `Map(X(λ), Y(j)) = 0` for `j < λ`; `Map(X(λ), colim_j Y(j)) = Σ⁻¹𝕊` | true; corrects the source | none |
| 9.3, Lemma 4.17 for ordinals | `ρ = γ = 1` without nilpotency; ρ closed under `+ α` | both Kan extensions are extension by zero; `Map((E → 0), (0 → D)) = Map(E, Σ⁻¹D) ≠ 0` in general; zero when `lim D = 0` | true as stated (on α-nilpotent objects) | none |
| 9.4, `ρ = 2^{κ+ω+2}·ω` | closure, cardinality, goodness | `δ < 2^{κ+ω+2}·n ⇒ δ + 2^{κ+ω+2} ≤ 2^{κ+ω+2}·(n+1) < ρ`; \|ρ\| = κ; `F_{ρ+ρ}` is κ⁺-good; the right adjoint of extension by zero involves a limit over `ρᵒᵖ`, κ⁺-small; `Y(ρ)` not in the image | true | none |
| Layer 9 Examples, `Dom_{ℵ₁}` | `0 → C`, `C ≠ 0` | in the fibre product as described, not in `Dom_{ℵ₁}` | false | R01 |
| additions: E0.9 | `Δ[0]`, discrete `ℕ`, `N(ℕ)` | core commutes with filtered colimits; `ℕ` not ω-compact; `N(ℕ) ≃ Δ[1]/∂Δ[1]` | true | R02 (needs line only) |
| additions: E5:presentability.7 | `C = Spaces`, `C = Δ[0]`, `D = Δ[0]` | `FunL(Spaces, D) ≃ D`; `FunL(Δ[0], D)` contractible against `Fun(Δ[0], D) ≃ D` | true | none |
| additions: E5:presentability.8 | `Sp ⊗ Sp`, `Δ[0] ⊗ Sp`, `Spaces` | `Sp`; `Δ[0]`; not stable | true | C03 |

## Verified sound

- Read: all 1487 lines of the README (40 sections, their Checks and the ten Examples lists), the 45
  lines of `Suggested.lean` (0 declarations), the three supplier units and `additions.json`.
- Every Check and Example of the README was recomputed (about 90 bullets); one is false (R01), one
  is unclear (C01). The nine Checks of the additions hold.
- Locators opened in the texts: 21 of HTT, 25 of HA, 39 of Gest, all of Aok25 (the paper was read
  whole), 12 of Ste20, 4 of Ara26; 131 in all. Printed pages of HTT were recomputed from the page
  markers (PDF page minus 18) for 14 of them and agree. No locator points to a text that lacks the
  statement.
- Hypotheses the roadmap adds to its sources are right where tested: "uncountable" in §2.3 against
  Gest Proposition 3.8 (counterexample `Fun(Bℕ, Ani)` at ℵ₀), the strict inequality `λ_0 < λ_1` in
  the proof route of §9.4, and the two corrections to Aok25 in §§9.3–9.4.
- Sibling citations: 30 rows above, and the six roadmaps named in Scope.
- Supplier additions: ids E0.9, E5:presentability.7 and .8 are the next free ids of their layers on
  main and are mentioned nowhere in the supplier; each unit has the form of the layer's last unit,
  carries no record line and no gap, and cites only locators this README gives (HTT 5.4.1.2, 5.5.7.11,
  5.5.3.8; HA 4.8.1.17, 4.8.1.18, 4.8.1.23, 4.8.1.24, 4.8.2.18). The supplier's `Suggested.lean` has
  no signatures for Layers E0 and E5:presentability, so no declaration is owed. No main roadmap
  states the three results; AccessibleInfinityCategories (open, not in the merge order) plans the
  first, as Scope says.
- Policy: no pull-request number, process word, machine path, `set_option`, `lemma` or extraction
  line number in the README, the Lean file or the units.

## Not verifiable

- §2.4 for limit cardinals ("a retract of none of them"): the source asserts it in a sketch; see
  the question above.
- §2.4 for successor cardinals: the source's argument is a sketch ("countably many
  compatibilities"), and the roadmap's proof route is at the same level of detail. The statement is
  Gest Proposition 2.11; I did not reconstruct a full proof.
- HA Definition 4.6.1.7 was not located in the extraction (the neighbouring Lemma 4.6.1.6, Lemma
  4.6.1.10 and Remark 4.6.1.12 were, on pp. 617–620).
- The optimality of `max(ℵ₁, κ)` in §1.3 rests on Aok25 Remark 3.3, which refers to a paper of
  S. Henry that is not among the sources.
- Packages under review on other pull requests of the board were not read; ownership was checked
  against main, the open roadmap heads and the packages in this checkout.
- No Lean was elaborated: the file has no declaration.

Source independence: 9 passages compared with 3 sources (proof routes of §§1.1, 1.3, 2.4, 2.5, 4.1, 6.2, 8.2, 9.4 and the module docstring, against Gest and Aok25, statements against HA), none shared beyond 6 consecutive words; the closest are the three-step proof routes of §2.5 (Aok25, proof of Proposition 2.12) and §8.2 (Gest, proof of Proposition 4.4), whose steps the argument forces; largest share Gest, 51 of about 160 locators; contents compared with Gest (Lectures II–IV and VI): independent, Layer 2 joins Lecture II (Proposition 2.11) to Lecture III, Layer 6 joins Lecture VI (Lemma 6.3) to Lecture IV and its appendix, Layer 7 has no counterpart, Layer 9 is from Aok25, and the order is forced by the needs lines.

Research link: Layers 0–8 are the categorical foundation of Scholze–Stefanich's Gestalten (Scholze, lecture notes 2026) in the fixed-κ form of Aoki (2025); Layer 9 is Aoki's comparison with Stefanich (2020) and his disproof of Stefanich's conjecture on limits. RationalAnalyticPrismatization Layer 0 uses them. Rests on the README and on Gest and Aok25 as read.

## Source issues

- **Error** in Aok25 at Example 4.13, printed pp. 11–12: the source says the representable `Y(0)`, which it calls the constant diagram, is α-nilpotent for no α < κ; it should be that `Y(0) = X(0)` is 1-nilpotent and the witness is a representable `Y(β)` with `β ≥ 2^α`; affects the proof.
- **Error** in Aok25 at the proof of Proposition 4.16, printed p. 12: the source says the functor of Example 4.13 formed for the ordinal `λ + λ` (which it equates with λ) is a morphism of `Dom_λ`; it should be formed for an ordinal of cardinality κ closed under adding `2^{κ+ω+2}`, since `X(λ)` is not λ-compact; affects the proof.
- **Misprint** in Aok25 at the proof of Proposition 3.2, printed p. 7: the source says the cofinality follows from HTT Lemma 5.4.5.6; it should be HTT Lemma 5.4.6.5, the cofinality lemma for fibre products of filtered ∞-categories; affects nothing.
- **Misprint** in Aok25 at the proof of Proposition 4.10, printed p. 11: the source says the partial realizations lie in `T^n_κ(D^κ)` and the colimit in `T^{ω+1}_κ(D^κ)`; it should be `T_λ` in both, the coproducts being λ-small; affects nothing.
- **Gap** in Gest at Proposition 3.8, printed p. 26: the source says the two internal Homs agree for every κ-compact object, for every regular κ; it should assume κ uncountable, as its proof does through κ-small limits, and it fails at ℵ₀ for `Fun(Bℕ, Ani)`; affects a stated result.
- **Misprint** in Gest at Remark 3.16, printed p. 28: the source says the κ-compact objects of `nPr^L_κ` are `Ind_κ(nRex^κ_κ)`; it should be `nPr^L_κ` itself, its κ-compact objects being `nRex^κ_κ`; affects nothing.
- **Misprint** in Gest at the proof of Corollary 4.7, printed p. 32: the source says the evaluation ends with the pushforward into `(n − 1)Pr_B`; it should end in `(n − 1)Pr_A`, the unit; affects nothing.

## For the human reviewers

- Scope: RationalAnalyticPrismatization on main owns "higher presentable categories" in its Layer 0 (§§0.1, 0.4); this roadmap states the same results for every regular κ and cites nothing from it. `packages/PresentableNCategories/target.md` records it as an operator decision.
- Scope: PresentableInfinityCategories §§5.3–5.5, 5.8 and AccessibleInfinityCategories §§3.1.3–3.1.4 (one open pull request of another author, not in the merge order) plan `Pr^L_κ`, Gabriel–Ulmer duality and compact objects of `Cat∞` on other carriers.
- Scope: the source with most locators, Gest, is a set of unpublished lecture notes on an author's page (February 2026); Layers 7–8 state its Proposition 4.4 in a formulation of the roadmap's own.
- Scope: Layer 9 rests on Aok25, an arXiv preprint (v1, October 2025); the roadmap replaces two steps of its proofs (Example 4.13, Proposition 4.16) by its own, which I recomputed and found correct.
- Not tested: nothing; all six texts and their contents pages were read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "013d36f22ec85f16dc29312d5eefdf44198723d3", "job": "RT-PresentableNCategories~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
