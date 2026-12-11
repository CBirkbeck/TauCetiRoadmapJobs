<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31357#issuecomment-7632915806 -->
Red team round 1 pass a (claude) of 013d36f

Verdict: needs_changes

**Source independence:** 6 passages compared with 2 sources (the routes of §§1.1, 2.4, 6.2, 8.2 and 9.4 and the mapping-anima remark of §0.2, against Gest and Aok25), none shared beyond formulas; largest share Gest, 67 of 191 locators; contents compared with Gest: independent (Layers 1–2 interleave its Lectures II and III, Layers 6–8 draw on Lectures IV and VI, Layer 9 on Aok25; the order of Layers 0–5 is forced by the *Needs:* lines of §§1.2, 2.1, 3.4, 4.1 and 5.1).

**Research link:** The layers are the foundations of Scholze–Stefanich's Gestalten (Scholze, lecture notes 2026) and prove Aoki's comparison with, and counterexample to the limit conjecture of, Stefanich's presentable (∞, n)-categories (Aoki 2025; Stefanich 2020); RationalAnalyticPrismatization and AnalyticStacks state special cases. Rests on the README's sources, which I read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The headline of §2.4 (for a successor cardinal κ, `Pr^L_κ` is κ-compact in itself) is cited to a text that gives only a sketch, and the decisive step of the route is the statement to be proved

   An implementer has nothing to build the first headline's last clause from. The source cited for it,
   Gest Proposition 2.11, is followed by a paragraph headed "Sketch" that ends with "from this
   description, one can see" (the proposition is at Gest line 615, the sketch at Gest lines 624–635); it is not a proof. The README's route
   (§2.4, lines 484–492) reduces `Rex_κ` to three colimit shapes and then says that a κ-good functor out
   of `Rex_κ` into a κ-filtered colimit "is a κ-small amount of data in the κ-compact objects of the
   colimit". By §1.2 such a functor is a functor `Rex_κ^κ → E^κ` preserving κ-small colimits, and
   `Rex_κ^κ` has at least κ isomorphism classes of objects (it contains `Ani^κ`, hence all κ-small sets
   and all κ-small anima). It is "a κ-small amount of data" exactly when `Rex_κ^κ` is presented, as an
   object of `Rex_κ`, by fewer than κ generators and relations, and that is the assertion that
   `Rex_κ^κ` is κ-compact in `Rex_κ`: the step assumes the conclusion. Nothing in §§1.1–2.3, in
   EnhancedDerivedSheaves §E0.9 or in HTT Proposition 4.4.2.6 turns "three colimit shapes, each
   κ-compact in `Cat∞`" into such a presentation.

   The smallest repair is to state the missing step as a target of §2.4, the way the section already
   does for HTT Proposition 4.4.2.6, and to say that Gest gives a sketch. One form that suffices: *for a
   set 𝒦 of fewer than κ simplicial sets, each κ-small, the ∞-category of small ∞-categories with
   𝒦-indexed colimits and functors preserving them is the localization of a presheaf ∞-category
   `Fun(T^op, Ani)`, T a κ-small ∞-category, at fewer than κ maps between κ-compact presheaves* (the
   shape of presentation of Gest Remark 2.5, p. 18). κ-compactness in `Pr^L_κ` then follows from §§1.4,
   2.1 and E0.9, since such a localization is a κ-small colimit in `Pr^L_κ` of objects `Fun(S^op, Ani)`
   with S κ-small. For `κ = λ⁺` and `𝒦 = {∅, Λ²₀, λ}` this is the claim; for a limit cardinal the shapes
   needed number κ, which is where the argument stops, as it should.

2. **F02** (P2) The route for the limit-cardinal half of §2.4 rests on the sentence "the `Pr^L_λ` exhaust `Pr^L_κ` by §0.4 and §2.5", which neither section says, and "a retract of none of them" has no argument

   A reader who follows the two references finds nothing to use. §0.4 (lines 224–229) proves that every
   κ-compactly generated ∞-category is λ-compactly generated for λ ≥ κ and that *PrL* is the union of
   the `Pr^L_κ` over all κ: it goes upward from κ and says nothing about the `Pr^L_λ` with λ < κ. §2.5
   (lines 508–510) is about compact objects under the inclusions. Read literally, the sentence (line
   493–494) says that every object of `Pr^L_κ` lies in some `Pr^L_λ`, λ < κ; that is not what the
   colimit in `Pr^L_κ` needs and it is not available (already for `κ = ℵ₁` the objects of `Pr^L_{ℵ₁}`
   are not all compactly generated: sheaves of spectra on ℝ, Gest Remark 2.6, p. 18). The source's own
   text for this half is the first sentences of the same sketch (Gest lines 624–628).

   What the colimit statement needs, by §1.1 (κ-filtered colimits of `Rex_κ` are computed in `Cat∞`), is
   that `(Pr^L_κ)^κ` is the union of the images of the `(Pr^L_λ)^κ`: every κ-compact object of `Pr^L_κ`
   is λ-compactly generated for some λ < κ, every morphism and homotopy between two such is λ′-good for
   some λ′ < κ, and the inclusions are faithful (§0.2). I checked that this is provable from the
   roadmap's own sections: a κ-compact object is a retract of a κ-small colimit of copies of
   `Fun(Δ[1], Ani)`, which lies in `Pr^L_{ℵ₀}`; the diagram has fewer than κ arrows, each a κ-good
   functor out of an ∞-category generated by fewer than κ compact objects, so each sends those
   generators to λ′-compact objects for one λ′ < κ (a κ-compact object is a retract of a μ-small colimit
   of compact ones for some μ < κ, hence μ⁺-compact, and μ⁺ < κ for a limit cardinal), and the supremum
   of fewer than κ such cardinals is below κ by regularity. The repair is to replace the sentence by
   this statement, as a target with this route.

   "Is a retract of none of them" is asserted with the phrase "κ-small coproducts are not generated by
   coproducts of a single size below κ", which is a reason to believe it, not a route. Two inputs are
   needed and should be named: that `Pr^L_λ` is a κ-compact object of `Pr^L_κ` for λ < κ (from the
   successor half and §2.5 for successor λ, and by induction through the colimit statement for limit λ),
   so that a retract of it would be κ-compact; and, for the non-compactness itself, that the identity
   does not factor through the inclusion `Pr^L_λ ⊆ Pr^L_κ`, which needs for every regular λ < κ a
   κ-compactly generated ∞-category that is not λ-compactly generated (see the question below). Until
   both are stated, the second sentence of §2.4 is supported only by the source's sketch.

3. **F03** (P2) The route of §1.1 at `κ = ℵ₀` uses the characterization of idempotent completeness by colimits of diagrams indexed by the walking idempotent, which no supplier states and this roadmap does not take as a target

   At `κ = ℵ₀` the monadicity of `G : Rex_{ℵ₀} → Cat∞`, and through it §§2.1–2.2 for compactly generated
   ∞-categories, depends on a fact with no owner. The proof route (lines 277–279) applies the argument
   "to the walking idempotent `Idem` and `Idem^▷`" and cites HTT Corollary 4.4.5.15 for "idempotent
   complete exactly when every diagram indexed by `Idem` has a colimit". EnhancedDerivedSheaves
   §E5:abstract.4 (*idemCompletion*), the section the definition of `Rex_κ` cites for idempotent
   completeness, constructs `Idem(C)` as the retracts of representables and uses the words
   "idempotent-complete D"; it defines neither the simplicial set `Idem` nor this equivalence, and
   neither does GeneralizedCohomology §2.11 or the pinned Tau Ceti (no declaration on idempotents of a
   quasicategory under `TauCeti/AlgebraicTopology/Quasicategory`). Elsewhere the README owns such inputs
   explicitly (§1.3 "which this section states and proves", §2.4 "as stated in this section"); here it
   is a bare citation. The same route uses, without any reference, that a split geometric realization is
   preserved by every functor.

   The repair is one bullet in §1.1: define the walking idempotent and state, as a target of the
   section, that a small ∞-category is idempotent complete (the functor to `Idem(C)` of §E5:abstract.4
   is an equivalence) if and only if every `Idem`-indexed diagram in it has a colimit (HTT Corollary
   4.4.5.15, printed p. 308), and that split augmented simplicial objects are colimit diagrams preserved
   by every functor (HA Remarks 4.7.2.3 and 4.7.2.4, HA lines 25827 and 25833); then list both in the
   section's *Needs:* as its own.

Three findings (R01–R03, all P2), four small corrections, one format note. All three findings sit in
Layers 1–2 and are repaired by adding or rewriting a few sentences; no stated theorem was found false.
The corrections the README makes to Aoki's proof of the missing pullback (§§9.3–9.4) were recomputed
and hold.

## C01 — The second Check of §4.1 refutes a phrase the README never uses

The Check (lines 721–724) begins "'A morphism of `CAlg(Pr^L_κ)`' cannot be meant literally", but
§4.1 says "a morphism of `Pr^L_κ`", and so does Gest Theorem 3.11. The phrase is Aoki's (Aok25 Lemma
2.11 and Remark 2.10, Aok25 lines 190 and 202). A reader cannot tell what is being corrected. Say
whose statement it is, as §9.3 does for Example 4.13; the computation in the Check is right (three
variables against four, and `ℚ[t] ⊗ ℚ = ℚ[t]` is not initial).

## C02 — §2.3 cites Gest Proposition 3.8 for a comparison that the source states without the hypothesis the README (rightly) adds

Gest Proposition 3.8 (Gest lines 885–887) states the comparison of the two internal Homs for every
κ-compact C with no condition on κ; its proof uses that κ-small limits agree in `Pr^L_κ` and *PrL*,
which needs κ uncountable. The README's statement is restricted to uncountable κ and its second Check
shows the restriction is needed, but the citation "(Gest Proposition 3.8 and its proof)" reads as if
the source said the same. One clause ("stated there without the restriction to uncountable κ") would
keep a reader from restoring the source's form.

## C03 — "`Cat∞` is presented by the compact `Δ[1]` and countably many relations" (§2.4, line 489) names the wrong generators

`Δ[1]` generates `Cat∞` under colimits (E0.9), but the presentation with countably many relations is
on the simplices `Δ[n]`, n ≥ 0 (complete Segal anima: presheaves on the simplex category localized at
the Segal and completeness maps; Aok25 proof of Lemma 2.4). The simplex category is countable, not
finite, which is why the source says κ-compact for uncountable κ and not compact. Write "presented by
the `Δ[n]` and countably many relations".

## C04 — §7.4 says `h₂^κ(1Pr)` "is" a sub-bicategory of `SSet.QCat.bicategory`; by §7.1 it can only be biequivalent to one

§7.1 proves that `h₂M` and `h₂^κM` depend on the chosen internal Homs only up to biequivalence, and the
Conventions make the objects of `1Pr` the small ∞-categories of `Rex_κ`, not the large ones. So the
last target of §7.4 (lines 1078–1080) should read "is biequivalent (Tau Ceti `TauCeti.Biequivalence`)
to the locally full sub-bicategory …". The consequence drawn from it is unaffected.

## N01 — The unit added as EnhancedDerivedSheaves §E5:presentability.8 restates two things §E5:presentability.2 already has

"`Sp` … the unit of the symmetric monoidal structure of *presentableTensor* on stable presentable
∞-categories" and the Check `Sp ⊗ Sp ≃ Sp` are in §E5:presentability.2 (*spectra*, *presentableTensor*
and its Checks). The new content is the stabilization formula, idempotence and the description of
modules; the two repeated clauses could cite §E5:presentability.2.

## Questions for the author

- §2.4, second statement. For the non-compactness at a weakly inaccessible κ one needs, for each
  regular λ < κ, an object of `Pr^L_κ` that is not λ-compactly generated (then the product over λ of
  such objects, the coproduct of §1.5, lies in no `Pr^L_λ`: each factor is a retract of it by the
  κ-good inclusion and the colimit-preserving projection, whose right adjoint, extension by terminal
  objects, preserves λ-filtered colimits). I expect the algebras with one λ-ary operation to do it,
  but I did not find a proof I could check in the time of this pass. Which example is intended?

## Dependency check

Run on the package README against the merge order: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`.
No UPWARD or CYCLE line. RationalAnalyticPrismatization and AnalyticStacks, which precede this
roadmap in the order, are named only as readers of these sections and in no *Needs:* line.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, §0.1 | EnhancedDerivedSheaves §E0.8 (*IsKappaCompact*, *IsKappaAccessible*, *IsPresentable*, Checks) | yes | yes | the point is ω-compact and ℕ is not, as the Checks of §0.1 say |
| §0.1, §0.3, §3.5 | EnhancedDerivedSheaves §E3.2 (*representable_iff_preservesLimits*, *adjointFunctorTheorem*) | yes | yes | "presentable categories admit all small limits" is in the first unit |
| §0.1, §1.2 | EnhancedDerivedSheaves §E5:presentability.1 (*compactObjects*, *indCompactComparison*) | yes | yes | the comparison there is for κ = ω, as §1.2 says |
| §§0.1–0.2, 1.1–1.2, 2.2 | GeneralizedCohomology §2.11 (`Ind_κ`, universal property, compact-representable comparison, `Cat∞` generated by `Δ[0]`, `Δ[1]`, Day convolution) | yes | yes, with a limit | compact-representable comparison and monoidal Ind are stated there for κ = ω; the general κ is the README's own target in §§1.2 and 2.2, which is how it is written |
| §§0.2–0.3 | EnhancedDerivedSheaves §E5:presentability.2 (*PrL*, *PrR*, *presentableLeftFunctors*, adjoint equivalence) | yes | yes | |
| Conventions, §§0.2, 2.1 | EnhancedDerivedSheaves §E5:presentability.3 (*rightAdjoint_preservesKappaFiltered_iff*) | yes | yes | hypothesis there: C κ-accessible, both presentable; covered |
| §0.4 | EnhancedDerivedSheaves §E0.8 (*IsAccessibleFunctor*) | yes | yes | |
| §1.1 | EnhancedDerivedSheaves §E0.5 (`Cat∞`), §E5:abstract.4 (*idemCompletion*), §E5:abstract.5 (*barrBeckLurie*) | yes | partly | §E5:abstract.4 does not state the `Idem` criterion the route uses (R03) |
| §§1.1, 2.1, 2.2, 2.4 | EnhancedDerivedSheaves §E0.9 | added by this package | yes | id free in Layer E0 on main; no other package adds it |
| §1.3 | EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit*), §E0.4 (*IsFinal*, *isFinal_iff_colimit*) | yes | yes | |
| §1.4 | EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit_right*) | yes | yes | |
| §2.2 | EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*, *presentableTensorUniversal*, Check `Sp ⊗ C ≃ C`), §E5:abstract.1–.2 | yes | yes | |
| §2.3 | EnhancedDerivedSheaves §E5:presentability.7 | added by this package | yes | |
| Layer 3, §§4.1–4.2 | EnhancedDerivedSheaves §E5:abstract.2 (*operadicAlgebras*, *commutativeAlgebras*, *algebraForget*, *leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit*, Checks), §E5:presentability.2 (*categoricalModuleBaseChange*) | yes | yes | both Checks cited from §E5:abstract.2 are there |
| §3.2 | EnhancedDerivedSheaves §E5:abstract.2 (*leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit*) | yes | yes | all four names are in the unit on modules and extension of scalars; the symmetric monoidal `Mod_A(C)` there is for commutative A in a presentably symmetric monoidal C, which covers the use |
| §3.3 | EnhancedDerivedSheaves §E5:abstract.2 (*operadicAlgebras*, *commutativeAlgebras*, *algebraForget*) | yes | yes | all three names are in the unit on operadic algebras; its Check on the terminal monoidal ∞-category is the one §3.3 cites |
| §3.4 | EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*, *categoricalModuleBaseChange*), §E5:abstract.2 | yes | yes | the base change `M ⊗_C RMod_A(C) ≃ RMod_A(M)` is stated there for a presentably monoidal C, a presentable right C-module M and an algebra A in C |
| §6.3 | EnhancedDerivedSheaves §E5:presentability.2 (*categoricalModuleBaseChange*) | yes | yes | same statement and hypotheses as in the row for §3.4 |
| §3.1 | EnhancedDerivedSheaves §E5:presentability.6 | yes | yes | κ-small limits against κ-filtered colimits in `Sp` |
| §§3.2, 7.4 | GeneralizedCohomology §2.11 (relative adjunctions) | yes | yes | stated for a monoidal left adjoint over the base of finite pointed sets and "over a simplicial base" in general; the linear case is the same construction over the module operad |
| §6.1 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes | |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.2 (*spectra*), §E5:presentability.4 (*IsDualizablePresentable*), §E5:presentability.8 | yes; .8 added by this package | yes | |
| §9.3 | EnhancedDerivedSheaves §E3.1, §E0.4 | yes | yes | |
| §9.1 | GeneralizedCohomology §2.11 (colimits in `Cat∞`, nested universes) | yes | yes | |
| §5.3, Consumers, Scope | RationalAnalyticPrismatization §§0.1–0.4 | yes | yes | named as a coincidence; see the human reviewers' section |
| Consumers, Scope | AnalyticStacks §0.7, §§7.2–7.3; RefinedTraceMethods §4.1; QuasicoherentSheavesOnPrestacks §§1.2, 1.5; PresentableInfinityCategories §§5.3–5.5, 5.8; AccessibleInfinityCategories §§3.1.3–3.1.4 | yes, each at main or at its open head | yes | none is a supplier |
| additions | `BordismFormalGroups` F6.5 (in the Needs line of E0.9) | yes | yes | that roadmap redirects these identifiers to GeneralizedCohomology §2.11, where the statement is |

## The pass: targets and computed instances

`Suggested.lean` declares nothing (an empty namespace under a module docstring), so the table of
declarations is empty and there was no signature to elaborate; I ran no Lean.

| statement | instances tried | values | result | change |
| --- | --- | --- | --- | --- |
| §0.1 three characterizations | `Ani`, κ = ℵ₀, ℵ₁; ℕ | point ω-compact; ℕ = union of finite subsets, identity factors through none; ℕ is a countable coproduct | consistent | none |
| §0.2 `Pr^L_κ`, mapping anima | `X ↦ X × A`, A infinite | image of the point is A, κ-compact iff \|A\| < κ | good exactly for κ > \|A\| | none |
| §0.3 `Pr^R_κ` | `∏_ℕ` on `D(ℤ)` | right adjoint of `− ⊗ ⊕_ℕ ℤ`; `⊕_ℕ ℤ` not compact | excluded at ℵ₀ on both sides | none |
| §0.4 change of cardinal | `X ↦ X × ℕ` | ℵ₁-good, not ℵ₀-good | not full | none |
| §1.1 `Rex_κ`, G | `Δ[0]`; finite nonempty sets | `Ind(Δ[0]) = Δ[0]`, `0 ⊔ 0 = 0` against two points in `Cat∞`; no initial object | G does not preserve coproducts | R03 |
| §1.2 Gabriel–Ulmer | finite spectra of even Euler characteristic | `χ(X ⊕ ΣX) = 0`, `χ(𝕊) = 1` | idempotent completeness needed at ℵ₀ | none |
| §1.3 limits | empty limit; `∏_I Ani`, \|I\| < κ | `Δ[0]`; generators the point at one coordinate | consistent; bound against Aok25 Propositions 3.1–3.2 and Gest Proposition 3.3 | none |
| §1.4 colimits | `C_n = ∏_{i<n} Ani` | limit along restrictions `∏_ℕ Ani`; union misses the constant sequence | colimit is not the union | none |
| §1.5 products, coproducts | `∏_I Ani`, \|I\| ≥ κ | `Map(∗_I, e_J) = ∅` for J ≠ I, so `∗_I` not κ-compact | comparison not fully faithful | none |
| §2.1 `Rex_κ` κ-compactly generated | `F(Δ[0])` | `Ani^κ`; `Map(F(Δ[0]), D) = D^≃` | consistent with §0.2 | none |
| §2.2 tensor product | S, T of three points | `Ani^9` against `Ani^6` | tensor is not the product | none |
| §2.3 internal Hom | `Fun(Bℕ, Ani)` at ℵ₀; coproduct of ≥ κ copies of `Ani` | free ℕ-anima compact with underlying anima ℕ not compact; `Ind_κ(∏ Ani^κ) ≠ ∏ Ani` | uncountability and compactness both needed; statement true as restricted | C02 |
| §2.4 self-compactness | κ = ℵ₁; κ weakly inaccessible | shapes ∅, span, countable set; index poset of size κ | statement agrees with Gest Proposition 2.11; routes unsupported | R01, R02, C03 |
| §2.5 compactness under change of cardinal | `Ani` in `Pr^L_λ`, κ < λ; zero | diagonal `C → ⊕_I C` factors through `⊕_{I₀}` only for C = 0; `Map(0, −) = ∗` | consistent | none |
| §3.1 choice of cardinal | `Fun(BC_p, Sp)` | `π₀` of fixed points of `⊕ Σⁿ Hℤ/p` is `∏_ℕ ℤ/p`, of the sum of fixed points `⊕_ℕ ℤ/p` | unit not compact; in `CAlg(Pr^L_{ℵ₁})` | none |
| §3.2 modules | `k[ε]/ε²`; `k[x]` | k has no finite free resolution; `k[x] ↦ ⊕_ℕ k` | uncountability needed; restriction not ℵ₀-good | none |
| §3.3 commutative algebras | free algebra on 𝕊; `ℚ[t] ⊔ ℚ[t]` | `⊕_n Σ^∞_+ BΣ_n`, infinitely many summands; `ℚ[t₁, t₂]` | "only if" fails at ℵ₀, holds for uncountable κ (countable colimits) | none |
| §3.4 linear categories | C = `Ani` | `Mod_Ani(Pr^L_κ) = Pr^L_κ`, not full in *PrL* | consistent | none |
| §3.5 enrichment | C = `Ani`; D = `Mod_A(C)`, X = A | mapping anima; `Hom(A, Y)` = underlying object | consistent | none |
| §4.1 module embedding | `D(k)`; `ℤ[x_1, …]`; coproduct tensor on `CAlg(D(ℚ))` | `End(1) = D(k)` against `Ani`; ℤ with `x_i = 0` extended from no stage; 3 against 4 variables | consistent for every regular κ (right adjoint preserves κ-filtered colimits: Aok25 Lemma 2.11) | C01 |
| §4.2 relative tensor | `k[x] ⊗_k k[x]`; B′ = A | `k[x, y]` against `k[x] × k[x]`; both sides `Mod_B(C)` | consistent | none |
| §5.1 tower | n = 0, 1 | `Mod_Ani(1Pr) = 1Pr`; `Ani → 1Pr`, `S ↦ Fun(S, Ani)`; right adjoint `C ↦ (C^κ)^≃` | consistent | none |
| §5.2 embeddings | M = ℤ; `Sp` | `Fun(Bℤ, Ani)`, unit ℤ, `End = ℤ`; `∅ ≠ ∗` in every `Mod_M(Ani)` | not essentially surjective | none |
| §5.3 colimit of the tower | initial and terminal sequence | `(∗, Ani, 1Pr, …)`; `(∗, 0, 0, …)` with `End_0(1) = 0`, then `∗` | agrees with RationalAnalyticPrismatization §0.1 | none |
| §5.4 change of cardinal on the tower | unit of `2Pr_κ` | goes to `1Pr_λ ≠ 1Pr_κ` | base change, not inclusion | none |
| §5.5 compact objects on the tower | n = 0; `k[x_i : i ∈ I]`, \|I\| ≥ ℵ₁ | `(1Pr)^κ = Mod_Ani((1Pr)^κ)`; unit compact, underlying space not ℵ₁-compact | hypothesis needed; n = 1, 2 only | none |
| §6.1 dualizable objects | `Ani`; `Ani^S` | first triangle composite constant at `c₁`; coevaluation = indicator of the diagonal, κ-compact iff \|S\| < κ | orientation agrees with Mathlib `ExactPairing` (coevaluation `𝟙 ⟶ X ⊗ Y`, evaluation `Y ⊗ X ⟶ 𝟙`) | none |
| §6.2 full faithfulness | `Sp → Mod_{𝕊[1/p]}` | `π₀ End` goes ℤ to `ℤ[1/p]` | unit hypothesis needed | none |
| §6.3 self-duality | R = 1; R = 1 × 1; `k[x]` at ℵ₀ | identities; `(a_ij) ↦ a_11 ⊕ a_22`, and `Mod_R(Ani) = Ani` for V = `Ani`; restriction not ℵ₀-good | consistent | none |
| §6.4 stable case | `∏_I Sp`, \|I\| ≥ κ; `D(ℚ)` | identity does not factor through `∏_J Sp`; `Hℚ = colim(𝕊 → 𝕊 → ⋯)` countable | agrees with Gest Theorem 4.19 (ii) ⇔ (iii) | none |
| §7.1 `h₂M`, `h₂^κM` | M = `2Pr`, X = Y = `1Pr` | 2-cells of `h₂M`: all anima; of `h₂^κM`: κ-compact anima | not locally full for n ≥ 3; `Map_E(f, g)` = core of κ-compact part of `Hom_E(f, g)` recomputed from the unit | none |
| §7.2 functoriality | forgetful `nPr → kPr`, k ≥ 2 | `Hom` in `kPr` is the restriction of scalars of `Hom` in `nPr`, same underlying ∞-category | identity on objects and 1-cells of `h₂^κ` only | none |
| §7.3 adjunctions in both | n ≥ 3 | `α ↦ (εF)(Fα)` and `β ↦ (Gβ)η` inverse by the triangle identities; `η ↦ id_F`, κ-compact | consistent | none |
| §7.4 adjoints of linear functors | `D(ℤ) → D(ℤ[T])`; `Fun(Δ[1], Ani)` | restriction sends `ℤ[T]` to `⊕_ℕ ℤ`; `ev_1 ⊣ const ⊣ ev_0`, right adjoint of `ev_0` is `a ↦ (a → ∗)` | orientation agrees with the Conventions' witness (`p ⊣ t₁` gives `t₁^* ⊣ p^*`) | C04 |
| Conventions, adjunction witness | `p : Δ[1] → Δ[0]`, `t₀`, `t₁` | unit of `p ⊣ t₁` is `i ≤ 1`; `p ⊣ t₀` would need `1 ≤ 0` | agrees with Mathlib `Bicategory.Adjunction` (unit `𝟙 a ⟶ f ≫ g`) | none |
| §8.1 adjoints of 2-cells | composite, identity | Mathlib `Adjunction.comp : f₁ ≫ f₂ ⊣ g₂ ≫ g₁` | consistent | none |
| §8.2 criterion | diagonal `X → X × X`, V stable and V = `Ani`; `k → k[x]` | η = diagonal `V → V × V`, right adjoint `⊕` (stable) or `×` (not colimit-preserving); ε entries `id`, `V → 0`; passage from an invertible 2-cell of `h₂(Hom_M(X, Y))` to equal 2-cells of `h₂M` checked for n ≥ 3 | (i) for stable V, dual form for `Ani`; statement holds | none |
| §9.1 `nPr` | n = 0, 1 | constant at `Ani`; *PrL* | consistent | none |
| §9.2 comparison | n = 1; free group of rank K | both sides *PrL*; representable has endomorphisms G, finite quotient separates g | local smallness cannot be asked | none |
| §9.3 nilpotence and complexity | α = 0, 1; `Y(1)`; `X(λ)` in `Fun((λ+λ)^op, Sp)` | `2⁰ = 1`; `Y(β)` is γ-nilpotent iff γ > β; `Map(X(λ), colim_j Y(j)) = Σ⁻¹𝕊` against `colim_j Map(X(λ), Y(j)) = 0` | `2^α` bound and the witness `Y(2^α)` hold; `F_{λ+λ}` not λ-good | none |
| §9.4 no pullback | ρ = `2^{κ+ω+2}·ω` | \|ρ\| = κ, closed under adding `2^{κ+ω+2}`; `j_!`, `i_*` both extension by zero, so the square commutes on generators; `Y(ρ)` has nonzero map from the value at ρ to the value at 0 | repaired argument holds for μ ≥ λ > κ > ℵ₀ | none |
| additions E0.9 | `Δ[0]`, discrete ℕ, nerve of the monoid ℕ | core; not ω-compact; equivalent to `Δ[1]/∂Δ[1]` | converse only for uncountable κ, as HTT Proposition 5.4.1.2 (5) | none |
| additions E5:presentability.7 | C = `Δ[0]` | `FunL(Δ[0], D)` contractible, `Fun(Δ[0], D) = D` | excludes the internal Hom by all functors | none |
| additions E5:presentability.8 | `Spaces`, `Δ[0]` | not stable; `Δ[0] ⊗ Sp = Δ[0]` | consistent | N01 |

## Verified sound

- Declarations read: 0 (the file declares none). The module docstring names every headline group of
  the README (§§1.2, 2.1, 2.2, 2.4, 4.1, 5.1–5.2, 8.2, 9.2, 9.4) and what each lacks. At the pins I
  confirmed the carriers it says exist (`SSet.Quasicategory`, `SSet.HasColimitsOfSize`,
  `SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits`, `SSet.IsLocallySmall`,
  `SSet.IsCardinalFiltered`, `SSet.spaces`, `SSet.catInfty`, `SSet.SymmetricMonoidal`,
  `SSet.InfinityOperad`, `TauCeti.Biequivalence`, `SSet.QCat.bicategory`,
  `CategoryTheory.Bicategory.Adjunction` and `.comp`, `CategoryTheory.Pseudofunctor.mapAdjunction`,
  `CategoryTheory.ExactPairing`, `Cardinal.IsRegular`, `Cardinal.univ`) and found no κ-compact
  objects, presentable quasicategories, `Ind`, or algebra and module ∞-categories under
  `TauCeti/AlgebraicTopology`. No headline is statable; nothing is padding.
- Targets read: 40 sections of the README and the 3 added units, every line.
- Locators verified: Gest, all 31 distinct statements cited (definitions, theorems, remarks,
  examples, with their pages, pp. 11–60); Aok25, all 33 (the paper was read whole); HTT 22 and HA 26
  by statement number and printed page (HTT pages are 18 behind the file's, as the README says), with
  the statements of HTT 4.4.2.6, 5.3.5.15, 5.4.1.2, 5.4.6.5, 5.5.7.1, 5.5.7.5 and HA 4.6.1.7, 4.8.4.8,
  4.8.5.21, 5.3.2.9, 5.3.2.11, 5.3.2.12 read; Ste20 9; Ara26 3. No wrong locator found.
- Checks tested: the 89 Check bullets of the README and the 9 of the additions were each read and
  recomputed where they compute something (the table above gives the values); none false, none
  vacuous.
- Sibling and supplier citations checked: 23 rows above; all resolve.
- The three planned supplier statements are each an added unit with the next free id of its layer;
  no `gap:` token and no "must provide" line anywhere in the package. Each unit cites sources only at
  locators the README gives.
- Policy: no `set_option`, no `lemma`, no pull-request number, no machine path in the README, the
  Lean file or the additions.
- Ownership: searched the roadmaps on main and the open heads for Gabriel–Ulmer duality, `Pr^L_κ`,
  the module-category embedding (HA Corollary 4.8.5.21), dualizable objects of a symmetric monoidal
  ∞-category and the homotopy bicategory of an enriched ∞-category. Owners found are the ones the
  README names (RationalAnalyticPrismatization, AnalyticStacks, PresentableInfinityCategories,
  AccessibleInfinityCategories, QuasicoherentSheavesOnPrestacks); the hits in the open
  ∞-category foundations roadmap are Kerodon tags with the same numbers and unrelated statements.

Source independence: 6 passages compared with 2 sources (the routes of §§1.1, 2.4, 6.2, 8.2 and 9.4
and the mapping-anima remark of §0.2, against Gest and Aok25), none shared beyond formulas; largest
share Gest, 67 of 191 locators; contents compared with Gest: independent (Layers 1–2 interleave its
Lectures II and III, Layers 6–8 draw on Lectures IV and VI, Layer 9 on Aok25; the order of Layers 0–5
is forced by the *Needs:* lines of §§1.2, 2.1, 3.4, 4.1 and 5.1).

Research link: The layers are the foundations of Scholze–Stefanich's Gestalten (Scholze, lecture
notes 2026) and prove Aoki's comparison with, and counterexample to the limit conjecture of,
Stefanich's presentable (∞, n)-categories (Aoki 2025; Stefanich 2020); RationalAnalyticPrismatization
and AnalyticStacks state special cases. Rests on the README's sources, which I read.

## Not verifiable

- HA Proposition 4.2.1.33, Theorem 4.8.5.11 and Corollary 7.3.2.7 and Ste20 Theorems 1.1.2, 1.3.3:
  found at the cited numbers and pages, statements not read against the use.
- Gest footnotes 9, 10 and 17: footnote 9 read; 10 and 17 located by the definitions that carry them
  only.
- Whether the text of the added units meets the supplier's placement rules line by line: I compared
  form and ids with the layers on main by reading, and ran no placement check.
- Ownership against open pull requests other than those whose heads were given or searchable through
  the roadmap search was not checked.

## Source issues

- **Error** in Aok25 at Example 4.13, p. 12: the source says the constant diagram Y(0) is α-nilpotent for no α below κ; it should be that Y(0) is the value at 0 only and 1-nilpotent, and the witness against α is Y(2^α); affects the proof.
- **Error** in Aok25 at the proof of Proposition 4.16, p. 12: the source says λ + λ = λ as ordinals and treats the functor for the ordinal λ + λ as a morphism of Dom_λ; it should be an ordinal of cardinality κ closed under adding 2^{κ+ω+2}, since the generators at indices from λ on are not λ-compact; affects the proof.
- **Error** in Aok25 at Lemma 2.11 and Remark 2.10, p. 5: the source says the module-category functor is a morphism of CAlg(Pr_κ) and forms the colimit there; it should be a morphism of Pr_κ, the coproduct tensor on commutative algebras not preserving initial objects in each variable; affects a stated result.
- **Misprint** in Aok25 at the proof of Proposition 3.2, p. 7: the source says the cofinality follows from Lemma 5.4.5.6 of Higher Topos Theory; it should be Lemma 5.4.6.5; affects nothing.
- **Misprint** in Aok25 at the proof of Lemma 2.11, p. 5: the source says Corollary 4.8.5.21 of its reference [7]; it should be reference [8], Higher Algebra; affects nothing.
- **Misprint** in Aok25 at the proof of Proposition 4.10, p. 11: the source says the partial realizations lie in the classes formed with κ-small coproducts; it should be λ-small coproducts; affects nothing.
- **Error** in Gest at Proposition 3.8, p. 26: the source says the two internal Homs agree for every κ-compact object, for any regular κ; it should assume κ uncountable, the free presentable category on one endomorphism being a counterexample at ℵ₀; affects a stated result.
- **Gap** in Gest at Proposition 2.11, pp. 19–20: the source says the κ-compactness of Rex_κ for successor κ, and the colimit over smaller cardinals for limit κ, can be seen from a description of the operations; it should give the presentation and the comparison of κ-compact objects; affects the proof.
- **Misprint** in Gest at Remark 3.16, p. 28: the source says the κ-compact objects of the n-th level equal the κ-Ind-completion of the finitary model; it should be that the n-th level itself equals that completion; affects nothing.
- **Gap** in Gest at Remark 3.16, p. 28: the source says the finitary description holds at every level; it should first show that each level is a κ-compact object of the first, known only for the first two; affects a stated result.
- **Misprint** in Gest at Definition 4.2, p. 30: the source says the unit of the dual adjunction starts at the identity of X; it should start at the identity of Y, as in Proposition 4.4 (ii); affects nothing.
- **Misprint** in Gest at the proof of Corollary 4.7, p. 32: the source says the evaluation ends in the level over B; it should end in the level over A; affects nothing.

## For the human reviewers

- Scope: the source with the largest share, Gest (67 of 191 locators), is unpublished lecture notes (author copy, 2026); Aok25, Ste20 and Ara26 are arXiv preprints, HA an author's manuscript. §§2.4 and 8.2 rest on Gest alone.
- Scope: §§9.3–9.4 replace two steps of Aoki's proof (README lines 1270–1271, 1315–1316). I recomputed the replacement and it holds, but no published text contains it.
- Ownership: RationalAnalyticPrismatization §§0.1 and 0.4, on main and earlier in the merge order, already state Layers 0–5 and §8.2 for its κ; the README lists it under "Downstream consumers" though it cites nothing here.
- Ownership: PresentableInfinityCategories §§5.3–5.5, 5.8 and AccessibleInfinityCategories §§3.1.3–3.1.4 (open pull requests) plan `Pr^L_κ` and the statement added as EnhancedDerivedSheaves §E0.9 on other carriers (README lines 1370–1376).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "013d36f22ec85f16dc29312d5eefdf44198723d3", "job": "RT-PresentableNCategories~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
