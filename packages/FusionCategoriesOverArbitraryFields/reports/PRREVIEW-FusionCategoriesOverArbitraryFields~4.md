# Review of FusionCategoriesOverArbitraryFields (pull request #7101 at c45de25)
**Verdict:** needs changes

**Summary.** Changes are needed: the one finding of the previous review stands, because the roadmap folder is identical at this head (the only commit since restores `RepresentationTheory/SemisimpleAlgebras/README.md` to its base version). Section 2.1 still plans the monoidal and rigid structure of the additive Karoubi envelope and the extension of functors along it, which the pinned Tau Ceti has and TemperleyLieb §§7.1 and 8.1 own. The four small corrections and three format notes of the previous review are also open, none blocking; one licence question is left for a human.

## R01 (P2) — 2.1 constructs the monoidal and rigid structure of the additive Karoubi envelope and its universal property, which Tau Ceti has and TemperleyLieb §§7.1 and 8.1 own

Section 2.1 (lines 146–149) still says: "extend Hom spaces and take the additive Karoubi envelope. State its universal property … Construct monoidal and rigid structures", and its `*Needs:*` line still names only "Mathlib scalar extension and idempotent completion". An implementer would build the envelope's structure a second time.

At the pin, `TauCeti/CategoryTheory/Monoidal/Envelope/Mat/Basic.lean` has `CategoryTheory.Mat_.instMonoidalCategory`, `instMonoidalPreadditive` and `embeddingMonoidal`; `TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Basic.lean` has `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`, `instMonoidalPreadditive` and `CategoryTheory.Idempotents.toKaroubiMonoidal`; `Envelope/Karoubi/Rigid.lean` has `instRigidCategory : RigidCategory (Karoubi C)` for rigid `C`. TemperleyLieb §7.1 ("The envelope (reusable infrastructure)", on main) records these with the linear instances, and its §8.1 proves that an additive strong monoidal functor to an idempotent-complete category with finite biproducts extends along `Mat_` and `Karoubi` as a strong monoidal functor, linear when the given functor is.

The smallest change: keep in 2.1 what is new here, namely the category with Hom spaces `K ⊗ₖ Hom(X, Y)`, its `K`-linear monoidal structure and duals, the restriction of scalars in the universal property, and the comparisons for towers of fields; for the envelope of that category cite `TemperleyLieb §§7.1 and 8.1` and the Tau Ceti instances above on the `*Needs:*` line and in the supplier contracts, instead of "Construct monoidal and rigid structures". The same applies to the Karoubi envelope used for the Deligne product in the third paragraph of 2.1 (line 158).

## C01 — The negative-control Check of Layer 0 uses a ring that the README never defines

The third Check of Layer 0 (lines 85–87) speaks of "the infinite monomial-correspondence ring on `ℂˣ`" and of `b_(1,1,−1)`; neither the ring nor the indexing is defined, and the name is not in the literature. Add the definition: the ℤ-span, under convolution of finite correspondences on `ℂˣ`, of the indicator functions `b_(a,b,c)` of the curves `uᵃ = c·vᵇ` (`a, b ≥ 1` coprime, `c ∈ ℂˣ`), with transposition as duality and weight `b`. The values in the Check are right.

## C02 — 3.2 says "construct `D_Q^+` and `D_Q^-`" without saying what they are or which sign is which

Section 3.2 (lines 215–218) lists properties but no construction and no rule attaching a sign to an associator class; by 3.3 the properties determine the pair only up to swapping the signs. Say that `D_Q^+` becomes `Vec_{C₂}` and `D_Q^-` the category with the nontrivial associator after algebraic closure ([EG], proof of Theorem 4.3, p. 15), and name the construction in a sentence (for instance degree zero `Vec_k`, degree one the `Q`-modules, with `X ⊗ X` defined through a chosen splitting `Q ⊗ₖ Q ≅ Mₙ(k)`).

## C03 — Two definitions of `Suggested.lean` are used by no statement

`PositiveBasis.coeff` (line 41) and `WeakBasedRingData.HasUnitWeights` (line 68) occur in no theorem or structure of the file, so they make no headline statable. Use `coeff` in `mul_nonneg`, or drop it; `HasUnitWeights` can stay as README prose until the comparison with the ordinary based-ring carrier is stated.

## C04 — `metadata.toml` lacks `core = true`

The folder's `metadata.toml` has only `topic = "math.QA"`. The roadmap is algebra, and the neighbouring roadmaps on main with the same topic (PivotalSpherical, ConcreteFusionCategories, FiniteTensorAndExactModuleCategories) carry `core = true` after the topic. Add the line.

## N01 — Several `*Needs:*` paragraphs hold remarks, and one mixes a layer and sections under one roadmap name

Remarks inside needs paragraphs: "Generalize their split-simple assumptions explicitly; …" (1.3), "stated as the algebraic input here" (4.2), "which consume ClassFieldTheory's Albert–Brauer–Hasse–Noether theorem" (4.3), "The general period–index theorem belongs to RealSurfacePeriodIndex, not this section" (4.1); move them to the prose above. In 2.2, "RepresentationTheory/SemisimpleAlgebras Layer 2, §§4.1–4.3, 6.2" should name the roadmap again before the sections.

## N02 — Library items named in words where a declaration exists

"rigid linear Hom equivalences" (1.2) are `tensorLeftHomLinearEquiv` and `tensorRightHomLinearEquiv` of `TauCeti/CategoryTheory/Monoidal/Rigid/Preadditive.lean`; "Mathlib categorical duality" (1.1) is `CategoryTheory.RigidCategory` with `rightAdjointMate`. Name them.

## N03 — The module docstring of `Suggested.lean` describes the state of the work

"still need carriers" (line 16) and "an open supplier absent from this head" (lines 17–18) will be out of date after the merge. Say instead which carrier each unstated headline lacks, and that the ordinary based-ring carrier is BasedRingsAndFusionGradings §0.1.

## Previous findings

- R01 — not repaired: 2.1 reads as before, "take the additive Karoubi envelope. State its universal property … Construct monoidal and rigid structures"; `*Needs:*` "Mathlib scalar extension and idempotent completion". Written again above.
- C01–C04, N01–N03 of the previous review — not repaired (the folder has no changed line); written again above.
- The previous report's remark that `RepresentationTheory/SemisimpleAlgebras/README.md` differed from the base by 18 lines at the head it read: settled. At this head the pull request's diff against its base touches only this folder (three files, 471 insertions), as the description says.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 scalar extension and the envelope's monoidal and rigid structure | `Vec_ℂ` over ℝ extended to ℂ; `Karoubi (Mat_ C)` for rigid monoidal preadditive `C` at the pin | `ℂ ⊗_ℝ ℂ ≅ ℂ × ℂ`: unit splits into two idempotents, so the envelope is needed; `Karoubi.instMonoidalCategory`, `instRigidCategory`, `Mat_.instMonoidalCategory` exist | statement true; envelope structure owned by TemperleyLieb §§7.1, 8.1 and Tau Ceti | R01 |

The rows for the untouched statements stand as in the previous review, of `5e4f43e`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (not cited) | TemperleyLieb §§7.1, 8.1 | yes, on main; TemperleyLieb is earlier in the merge order | states the envelope structure and the monoidal extension that 2.1 constructs | R01 |

- Change since `5e4f43e`: 0 lines in the folder; one file outside it (`RepresentationTheory/SemisimpleAlgebras/README.md`), now equal to its base version. Diff of the pull request against its base outside the folder: empty.
- Library declarations opened at the pin again: 9 (the `Mat_` and `Karoubi` monoidal, preadditive, rigid and embedding instances under `TauCeti/CategoryTheory/Monoidal/Envelope/`).
- Cross-roadmap citations resolved again: TemperleyLieb §§7.1 and 8.1 headings on main; the 15 rows of the previous review are unchanged text against unchanged suppliers and were not reopened.
- Dependency check: `depcheck: 51 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: two `UNRESOLVED` lines, for BasedRingsAndFusionGradings §§0.1 and 0.3 at README line 78 ("no roadmap has that name"); set aside below.
- Elaboration of `Suggested.lean`: `sorry` the only warning (six theorems, lines 73, 92, 99, 120, 129, 140).
- Pull request's text against this head: the title and description agree with the head (adds the roadmap; six `sorry` targets; only this folder changed; dependency on BasedRingsAndFusionGradings named; two unresolved references stated).
- Seeded sample: no sampled target lies in a changed passage; the locators stand as checked in the previous review.

Overlap check: read BasedRingsAndFusionGradings, FusionArithmeticAndLifting, PivotalSpherical, BraidedFusionAndModularData, PresentationsOfMonoidalCategories, ConcreteFusionCategories, and TemperleyLieb; finite positive bases and ordinary based rings: owner BasedRingsAndFusionGradings §0.1 (cited); classification of `Vec^ω_G`: owner ConcreteFusionCategories §0.1 (cited); monoidal additive Karoubi envelope: owner TemperleyLieb §§7.1, 8.1 (not cited, R01); nothing else shared.

Source independence: changed passages only: no passage changed, 0 passages compared; largest share EG, 11 of 18 locators; the arrangement was not compared again (no layer added, removed or reordered).

Research link: the headline targets are Theorem 4.3 of Etingof–Gelaki (2012) on categorifications of the weak fusion rings `R_m`, summarised in Etingof–Gelaki–Nikshych–Ostrik (2015) §4.16; they belong to the theory of forms and descent of tensor categories. Rests on both texts as read.

Scope: mainstream mathematics — Etingof–Gelaki, Int. Math. Res. Not. 2012, no. 13, 3040–3063 (publisher's DOI record) carries every headline; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205, 2015 (DOI record; authors' final version read) defines weak based rings. No cited author matches the pull request's author.

## Not verifiable

- [CatLib] `FusionRing/PositiveBasis.lean`: the README gives no address for the repository; not opened.
- Brauer's theorem, Merkurjev's theorem and the class field theory input were read only as quoted in [EG], not in their primary sources.
- The journal pagination of [EG] was not read; pages 14–15 in the README are those of arXiv v2, which the reference entry names.

Automatic checks set aside as false positives: the two unresolved-citation lines for BasedRingsAndFusionGradings §§0.1 and 0.3 (that roadmap is added by an open pull request, which the description names as the supplier that merges first, and both sections exist at its head); the lead that six declarations of the Lean file lost section binders (their elaborated types carry every binder, as compared in the previous review; the file is unchanged).

## Source issues

- none

## For the human reviewers

- Licence: the References keep [CatLib] (C. Shen, `FusionRing/PositiveBasis.lean`) as a "historical interface reference", and `Suggested.lean` declares a structure named `PositiveBasis`. The repository and its licence were not located.
