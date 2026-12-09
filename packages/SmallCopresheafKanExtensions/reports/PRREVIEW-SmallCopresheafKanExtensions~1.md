# Review of SmallCopresheafKanExtensions (pull request #4989 at 15aa773)

**Verdict:** needs changes

**Summary.** Needs changes: two findings, both about generality. Layer 1 lifts the Kan extension to small copresheaves only when the left Kan extension exists for every copresheaf on the source, which fails on the large sources the category of small copresheaves is built for, although the extension of a small copresheaf always exists; and the adjunction with restriction is stated only for a small source, although it holds exactly for the admissible functors the supplier roadmap already defines. Every statement that is made is true and `Suggested.lean` elaborates with its proofs. There are four small corrections and three format notes, and two points for the human reviewers.

## R01 (P2) — Layer 1 assumes the left Kan extension of every copresheaf on C exists, which fails for large C, while the extension of a small copresheaf exists for every functor L

A reader who wants the functor `P(C) → P(D)` for a large source gets nothing from §§1.1–1.2: the hypothesis "the ambient left Kan extension functor along L exists" (README line 15; in `Suggested.lean` the instance argument `∀ F : C ⥤ Type w, Functor.HasLeftKanExtension L F`, line 27 and line 100) is a condition on all of `[C, Set_w]`, and it is false in the basic large example. Take C the discrete category on a set X that is not w-small and L the functor to the terminal category. A left Kan extension of the constant singleton functor would be a w-small set S with `Hom(S, T) ≅ T^X` naturally in T; the element corresponding to the identity of S is a map `X → S` through which every map `X → 2` factors, so it is injective and X is w-small, a contradiction. Yet every small copresheaf F on this C (one supported on a small subset, Day–Lack Example 2.2) has the left Kan extension `∐ F(x)`, which is small. This C and L are the worked example of the SmallPresheaves roadmap in the same pull request.

The theorem in the literature has no such hypothesis: for an arbitrary functor, `P(F): P(K) → P(L)` is given by left Kan extension along F (Day and Lack, *Limits of small functors*, §2 on the pseudofunctoriality of P and the paragraph before Proposition 3.3, p. 5 of arXiv:math/0610439v1; the proof of 3.3 uses the value on representables, which is §1.1). The repair is to state §1.2 for every L between locally small categories: each small copresheaf F on C has a left Kan extension along L (for a corepresentable it is `D(L(c), −)` by §1.1 with no ambient hypothesis, and a small colimit of left Kan extensions is one, by SmallPresheaves §2.1), it is small, and this defines `P(C) → P(D)` with `Nat(Lan F, G) ≅ Nat(F, G ∘ L)` for small F and every G. The present statement, under the ambient hypothesis, then becomes the remark that the functor agrees with `Functor.lan` where that exists.

## R02 (P2) — The adjunction of §2.1 is stated only for a small source, but it holds for every P-admissible L, and the supplier already defines the right adjoint in that generality

The roadmap leaves the general adjunction unowned: SmallPresheaves §3.2 builds restriction `P(D) → P(C)` for every admissible L and §3.1 shows that a functor with small source is admissible, but no section of either roadmap says that the lifted Kan extension is left adjoint to that restriction. §2.1 (README line 29, `smallDomainLanAdjunction` in `Suggested.lean`) treats only C small, with `[C, Set_w]` as the source. The source states the general result: `P(F)` has a right adjoint if and only if each `L(F−, L)` is small, and the right adjoint is then restriction along F (Day–Lack, Proposition 3.3, p. 5 of arXiv v1). In the supplier's terms the condition is exactly admissibility (SmallPresheaves §3.1).

The smallest repair is to state §2.1 for an admissible L, as an adjunction between the functor of §1.2 and the restriction functor of SmallPresheaves §3.2, with the converse of Proposition 3.3 (a right adjoint forces admissibility), and to keep the small-source case as its corollary through SmallPresheaves §2.2 and the small-source admissibility of §3.1. The `*Needs:*` line then lists SmallPresheaves §§3.1–3.2.

## C01 — No statement carries a locator, and the one sectioned reference does not contain these results

The four sections cite nothing at the claim; the reference list gives Di Liberti §2.2 and Mac Lane Chapter X. Di Liberti §2.2 (arXiv:2009.14145v3, Definition 2.2.4 to Proposition 2.2.14, pp. 6–8) defines small copresheaves and treats their limits and restriction along accessible functors; it has no statement on left Kan extension of small copresheaves, on corepresentables, on the adjunction or on left exactness. Locators that do support the text: Day–Lack §2 and Proposition 3.3 (p. 5) for §§1.1, 1.2 and 2.1, in presheaf form; Day–Lack Example 6.1 (p. 10) shows that `P(F)` need not preserve finite limits, which is the negative control for §2.2. For §2.2 itself and the pointwise formula, give the section and theorem of Mac Lane's Chapter X rather than the chapter.

## C02 — In Layer 2 the existence of the Kan extensions is both asserted and assumed

§2.1 says that for small C the comma categories are w-small, so the pointwise extensions exist; §2.2 then begins "Assume that a pointwise left Kan extension is available", and the summary repeats the condition. In `Suggested.lean` the three small-source sections carry `[∀ F, Functor.HasLeftKanExtension L F]` or `[∀ F, Functor.HasPointwiseLeftKanExtension L F]` as hypotheses (lines 134, 185, 230). Both are found by instance search at the pin for `C : Type w` with `SmallCategory C` and `D` with `Category.{w}` (checked by elaborating `inferInstance` for each), so the hypotheses ask a user for nothing and hide that the theorems are unconditional. Drop the assumption from §2.2 and the summary, and the instance binders from the small-source declarations.

## C03 — Mathlib already has the presheaf forms of §1.1 and §2.2, and the contracts do not say so

"The pointwise comparison in §2.2 packages the objectwise Mathlib isomorphisms into a natural isomorphism" reads as if Mathlib had no such natural isomorphism. At the pin, `CategoryTheory.lanEvaluationIsoColim` and `CategoryTheory.lan_preservesFiniteLimits_of_flat` (`Mathlib/CategoryTheory/Functor/Flat.lean`) give the natural isomorphism and the left exactness for `F.op.lan` with C and D both small, and `CategoryTheory.Presheaf.compULiftYonedaIsoULiftYonedaCompLan` (`Mathlib/CategoryTheory/Limits/Presheaf.lean`) gives §1.1 for `F.op.lan` on representables. None is literally the covariant statement here, and the first two need D small, so the targets stand; name the three under "From Mathlib" and say in a clause how §1.1 and §2.2 differ (covariant, values in `Type w`, D with a large object type).

## C04 — Three statements of `Suggested.lean` hold by unfolding and ask an implementer for nothing

`smallCopresheafLan_inclusion` and `smallDomainLan_inclusion` are proved by `rfl`, and `corepresentableHom_unit` is one application of `Functor.descOfIsLeftKanExtension_fac`. If they are sanity checks that the lifts keep the underlying functor, mark them as such in their docstrings; the headline statements are the isomorphism of §1.1, the smallness and the lift of §1.2, the adjunction of §2.1 and the left exactness of §2.2.

## N01 — The mathematics is written with TeX delimiters and macros (`$L\colon C\to D$`, `\mathbf{Set}_w`, `\mathcal P(C)`, `(L\downarrow d)`) throughout the README; the house style is Unicode, with code spans for anything that needs ASCII.

## N02 — `Suggested.lean` imports the module of the SmallPresheaves roadmap, puts its declarations in that roadmap's namespace (`TauCetiRoadmap.SmallPresheaves` and `…​.CovariantKan`) rather than `TauCetiRoadmap.SmallCopresheafKanExtensions`, and its module docstring does not say which declarations are the headline theorems. A roadmap's Lean file is expected to import only Mathlib and `TauCeti.*` modules, so the file cannot be checked apart from the other folder; no declared name collides with another roadmap's.

## N03 — A Check would pin §2.2: for the first injection of the terminal category into the discrete category on two objects, the extension sends a set X to (X, ∅) and does not preserve the terminal object, and the comma category at the second object is empty, hence not filtered (Day–Lack Example 6.1). With C terminal and L picking an object d₀, the extension is `d ↦ ∐_{D(d₀,d)} F(∗)`, left exact exactly when d₀ is initial.

## Questions for the author

- For a large source with every `(L ↓ d)` filtered, is left exactness of `P(C) → P(D)` intended (for the finite limits that exist in `P(C)`)? I did not check it: the pointwise colimit is then over a large filtered category and the argument of §2.2 does not apply as written.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 `Lan_L C(c,−) ≅ D(L(c),−)` | general; C terminal, L = d₀ | `Nat(D(Lc,−),G) = G(Lc) = Nat(C(c,−), G∘L)`; terminal case: Lan of the point is `D(d₀,−)` | true | locator (C01); Mathlib presheaf form (C03) |
| 1.2 Lan preserves smallness, given ambient Lan | C large discrete X, D terminal | constant singleton has no extension (would force X small); small F has `∐F(x)` | true but hypothesis fails on large C | R01 |
| 2.1 `Lan ⊣` restriction, C small | C empty; C terminal | C empty: Lan = initial functor, `Hom(∅,G) = 1 = Nat(∅, G∘L)`; terminal: `Hom(∐_{D(d₀,−)}S, G) = Hom(S, G(d₀))` | true | R02 (general admissible L), C02 |
| 2.1 comma categories w-small | `C : Type w`, D hom-universe w | objects `Σ c, (L c ⟶ d)` in `Type w`; instance search finds both Kan-extension instances | true | C02 |
| 2.1 full faithfulness passes to the lift | L = identity | lift composed with a fully faithful inclusion is `L.lan` | true | none |
| 2.2 left exactness when every `(L↓d)` is filtered | C empty; 1 → 2; C terminal with d₀ initial | empty: comma empty, not filtered, Lan = ∅ kills the terminal; 1 → 2: X ↦ (X, ∅), comma at 2 empty; d₀ initial: Lan F = constant F(∗), exact | true; hypothesis necessary in these cases | N03 |
| 2.2 reflection through `P(D)` | cone in `[C,Set]` | image is a limit in `[D,Set]` with vertex in `P(D)`; full inclusion reflects it | true | none |
| Lean signatures against README | `#check @` of 11 declarations | hom universe shared, object universes independent in Layer 1; `C : Type w` small in Layer 2; pointwise instance in the last two sections | agree with README | C02 |

- Source locators checked against the text: Di Liberti §2.2 (D line 285–385: Definition 2.2.4, Propositions 2.2.5–2.2.14; no Kan-extension statement); Day–Lack §2 Example 2.2, §3 Proposition 3.3, Example 6.1 (DL line 144, 189–200, 398–401).
- Library declarations opened at the pin: `Functor.lan`, `Functor.lanUnit`, `Functor.lanAdjunction`, `Functor.leftKanExtensionObjIsoColimit` (`Mathlib/CategoryTheory/Functor/KanExtension/Adjunction.lean`), `coyonedaEquiv` (`Mathlib/CategoryTheory/Yoneda.lean`), `lanEvaluationIsoColim`, `lan_preservesFiniteLimits_of_flat` (`Mathlib/CategoryTheory/Functor/Flat.lean`), `compULiftYonedaIsoULiftYonedaCompLan` (`Mathlib/CategoryTheory/Limits/Presheaf.lean`); Tau Ceti has no small-copresheaf or Kan-lift declaration.
- Cross-roadmap citations resolved: SmallPresheaves §§1.1, 2.1, 2.2 at this pull request's head (4 citations), all present with the cited subject.
- Elaboration: `Suggested.lean` elaborates with no error and no warning (it contains no `sorry`, no `set_option`); 11 signatures compared with the README; two `inferInstance` probes for the small-source Kan hypotheses succeed.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only roadmap supplier is SmallPresheaves, a new folder of the same pull request.
- Automatic checks: three failed, all on form (TeX delimiters, TeX macros, the import of another roadmap's module); each is real and is in N01 and N02.
- Downstream use: `Lan_L : P(C) → P(D)` left adjoint to restriction, 5 clauses: P(C), P(D) → SmallPresheaves §1.1; `Lan_L` on small copresheaves → §1.2 only under the ambient hypothesis (R01); restriction `P(D) → P(C)` → SmallPresheaves §3.2; adjunction for admissible L → no provider (R02); small-source case → §2.1.
- Downstream use: left exactness of the lifted functor, 4 clauses: small C → Conventions; pointwise formula → §2.2 and `Functor.leftKanExtensionObjIsoColimit`; filtered comma categories → Mathlib `IsFiltered (CostructuredArrow L d)`; reflection through the inclusion → SmallPresheaves §1.1.
- Overlap check: read EtaleBaseChange, EllAdicRealization, FrobeniusGeometry (the open list; the two other lists are empty); nothing shared. The ∞-categorical free cocompletion of PresheavesAndCompletions §1.4.3 is a different carrier.
- Source independence: 7 passages compared with 2 sources (Di Liberti, Day–Lack), none shared; largest share: Di Liberti and Mac Lane, 1 of 2 locators each; contents compared with Di Liberti §2: independent (its §2.2 is on ionads); Mac Lane's contents could not be read.
- Research link: Layers 1–2 are the functoriality `P(F)` of the free cocompletion and its right adjoint from Day and Lack (2007, §§2–3, Proposition 3.3), which Di Liberti (2020, §2.2) uses for generalized ionads; rests on the two sources read, the README names only the second.

## Not verifiable

- Mac Lane, *Categories for the Working Mathematician*, Chapter X: the sources service resolves it only to a paywalled page; the pointwise formula and the adjunction were checked mathematically and against Mathlib, not against the book.

## Source issues

- none

## For the human reviewers

- **Scope.** `TauCetiRoadmap/SmallCopresheafKanExtensions/Suggested.lean` proves all 19 of its declarations (241 lines, no `sorry`); the roadmap as written leaves an implementer only the port. Whether that is a roadmap or a library contribution is yours to decide.
- **Not tested.** Mac Lane's Chapter X, one of the README's two references, could not be read; wording and arrangement were not compared with it.
