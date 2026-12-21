# TARGET-ResolutionInPositiveCharacteristic: triage report

**Verdict: design.** The name ResolutionInPositiveCharacteristic is kept, and there is no base. No references request is filed.

The filing (board issue #40622, read in full) has 13 sections, plus "Why", "Known sources" and "Licence". Its statement restates one theorem of the openai/math Lean library: log resolution by one blow-up over perfect fields of positive characteristic. It reduces that theorem to one graded affine statement, whose route it leaves to a Part II.

## What I searched

**Consolidation.** I compared the target, by mathematical object, with every open target and design on the board.
- Only DESIGN-DivisorClassesOnSurfacesOverFiniteFields mentions the statement.
  - Its triage, `packages/DivisorClassesOnSurfacesOverFiniteFields/target.md` (G3, item R, filed→here table), makes (R) and (R) ⇒ (R₀) records that no headline takes as hypotheses.
  - Its design README, read from the job branch `chris-x24/DESIGN-DivisorClassesOnSurfacesOverFiniteFields`, mentions resolution only in its paragraph "Provenance of the formal statements". That paragraph names `SupportedLogResolution` and says resolution is not known beyond dimension three.
  - It has no section defining strong projectivity and no section stating (R₀). So the filed citations "the top's §1(a)" and "§5(b), owned there" have no target.
- The other open items share no object with this target: NoPatchRule, MetricUltraproducts, EdgeSeparators, ArithmeticTensorProductFormula, TwistedBundles, RankGaps, PressureLaws, RankTests, EntireCurves, PrimePowerFiltrationSystems, and the number-theoretic families.
- One more board package concerns blow-ups. `packages/ReesValuationsAndNormalizedBlowUps` was triaged as part-ii and became IntegralClosureOfIdealsAndReductionsPartII, which is now on main.

**Ownership.** I ran `roadmaps grep` over main and the open heads for these patterns:
- `supported log resolution|SupportedLogResolution`: no hit.
- `total-coordinate|Cox ring|Cox envelope`: only MinimalModelProgramDictionary, on Cox rings of varieties, which is unrelated.
- `multi-Rees`: only ICIR-II.
- `principali[sz]ation`: RoSC0, WRC0, AMAG, WeakFactorization and others, all in characteristic zero or unrelated.
- `resolution … positive characteristic`: ACC2, LDNT2 §1.3b, AMAG Part II, HypergeometricMotives, StableReductionPartII.
- `Hironaka|Cossart|Abhyankar`: AbhyankarLemma, LU, ACC2, LDNT2 and others.
- resolution of singularities as a hypothesis: AnabelianGeometry, CrystallineCohomologyPartII, PerfectoidShimuraVarieties, all prose.
- normalized blow-ups: ACC2 §4.2, ShimuraCompactifications §7.31, SR §4.4.

The neighbouring owners are ACC2 §§0.11–0.12 (surfaces, and threefolds in the proper sense), LDNT2 §1.3b (Cossart–Piltant threefolds) and its Conventions (RS(𝔽₂) as a hypothesis), SSF §4.19 (alterations), LU (local uniformization), and RoSC0/WRC0 (characteristic zero). None states (R)_k or a globalisation of resolving centres.

**Suppliers.** I checked every cited section on main by reading its heading and text:
- SR §2.5 (relative Proj, projective morphisms) and §4.1 (blow-ups as relative Proj of the Rees algebra);
- AMAG §1.4 (relative very ampleness);
- SSF §0.28 (ideal sheaves), §4.13 (with `regularLocus_eq_smoothLocus` over a perfect field), §4.17 (`Formal.SNCData`, `IsStrictNormalCrossings`), and §4.19. §4.19 is de Jong's alteration theorem; its last paragraph defines projectivity over an affine base through Tau Ceti `Scheme.IsProjectiveOver`, and its Check treats the curve y² = x^p − t;
- LU §0.1 (domination and centres of valuations), §2.1 (local blow-ups along a valuation), §3.2 (integrality, modification and composites of blow-ups);
- ICIR-II §§5.2, 5.4, 6.3, 6.6, 10.2; ICIR §1.1 (integral closure of an ideal);
- PFC §7.4; WRC0 §1.1; RoSC0 §§5.1, 5.5, 6.2, 7.15; ACC2 §§0.11–0.12; LDNT2 Conventions and §§1.3b, 1.4.

All of these are on main. None is in an open pull request.

**Libraries, at the pins.**
- `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` is an instance in `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean`.
- `TauCeti.IsRegularLocalRing.quotient_span_singleton` is in `TauCeti/RingTheory/RegularLocalRing/Basic.lean`.
- Blow-ups are in `TauCeti/AlgebraicGeometry/Blowup/`:
  - `isIntegral_blowup` and `isModification_blowupToBase` in `Modification.lean`;
  - `isRelativelyAmple_comap_blowupToBase` and `isProjectiveOver_blowup` in `Ample.lean`;
  - the universal property `existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` in `UniversalProperty.lean`;
  - the affine Rees charts in `AffineCharts.lean`;
  - composites in `Composition.lean`.
- `TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean` and `Support.lean` have `SNCData`, `IsTransverse`, `IdealSheafData.IsStrictNormalCrossings` and `Scheme.IsSNCSupport`.
- `Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk` (regular points over a perfect field are smooth) is in `TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`.
- Mathlib has `Algebra.smoothLocus` and `Algebra.FormallySmooth.of_split`.

## The source

The openai/math head is commit 25d68c0 (2026-12-20, "Merge pull request #10 … update-12-19"), the commit DC's manifest already uses. `lean/OAI/AlgebraicGeometry/Resolution` has 1294 files. I fetched all 45 files that the filing's Source lines cite, through the sources service, each with `--licence-class author-page --authors "OpenAI"` and its own scratch manifest. There were no refusals. None of the 45 contains `sorry` or an `axiom` declaration; this covers these files only, not the import closure.

The package manifest records the work once, as OAI26lib, with a folder-level locator. Witnesses (worker extractions; extraction line = repository line + 4):
- **§1.** `SupportedLogResolution`, OAI26lib (RES/Statement.lean) lines 98–109; its structures are at lines 29–91. The statement matches the filed §1 clause by clause, with k : Type u and X : Scheme.{u}, one universe. `IsBlowup` is at Blowup.lean extraction line 38: Rees charts cartesian over every nonempty affine open.
- **§6.** `affine_resolution` (RES/Graded/AffineResolution.lean) lines 28–34, with `[Fintype J]`; the definitions are in RES/Graded/Basic.lean lines 32–57, and `IsPoint` in BL/LocalRings.lean lines 31–35. J may be empty, and then the only grading is P_0 = A. So GAR_k contains the ungraded affine statement (target.md G8).
- **§7.** `exists_resolving_center` (RES/Atlas/ResolvingCenter.lean) lines 25–30, with `[Fact (ringChar k).Prime]`.
- **§10.** `exists_principalizing_blowup` (RES/Principalization.lean) line 131.
- **§11.** `supported_log_resolution` (RES/Supported.lean) line 54.
- **§3.** `Available` (FFR/Spec.lean) lines 26–31 is the Lean's (R₀), in universe 0 with k : Type. Its instance (FFR/Instance.lean) lines 19–48 applies `supported_log_resolution` with a = I(X ∖ U) and B = ∅.
- **§2.** `IsProjective` (GEO/Proj/Defs.lean) lines 79–81: a closed immersion into S × PSpace ι, with PSpace ι a Scheme.{0}.
- **Jan16.** Definition 4.18 of arXiv:0910.2803v2 is at extraction lines 1889–1897, pp. 39–40: (RS1)_L and (RS2)_L over a perfect field L.

## Findings that shape the brief

1. **No common theory with DC (G1).** DC keeps (R) as provenance only. So the targets share no theory.
2. **Strong projectivity and (R₀) have no owner but this roadmap (G6).** Citing DC would make an unmerged top-level design a supplier. So target.md owns both (RP6), and filed §13 becomes a sentence of Scope.
3. **The filed addition to SR §2.5 is unnecessary (G7).** Tau Ceti's `Scheme.IdealSheafData.isProjectiveOver_blowup` already gives projectivity over R of the blow-up of a projective R-scheme, whenever the blow-up morphism is proper. With closed immersions cancelling, it gives the strong projectivity of the resolution. Several facts in filed §9(c) are also Tau Ceti's.
4. **Generality (G4, G5, G11).**
   - Filed §12(b) observes, correctly, that the reduction uses the characteristic only through GAR_k, since Tau Ceti's factoriality holds in every characteristic. So the reduction and the two implications are stated for every perfect field.
   - The universes are freed.
   - Filed §4(g) gains the simple-normal-crossings boundary that (R)_k gives.
   - Jannsen's (RS)_k, which is LDNT2's RS(𝔽₂) for k = 𝔽₂, is added as a consequence.
   - Perfectness is necessary. On the regular, non-smooth curve y² = x^p − t over 𝔽_p(t), the curve of SSF §4.19's Check, (R)_k with a = O fails. This is now a Check of RP1.
5. **The input is the whole difficulty (G8).** With J = ∅, GAR_k is the affine case of (R)_k. So the reduction is a globalisation theorem, and the design should say so plainly.
6. **Seven general statements are written into Needs as additions (G9).** None is stated in its named section today. ICIR-II sends ideal-sheaf integral closure to a roadmap that does not exist. The design chooses between sections of its own and gaps for the suppliers. Own sections are the default where the objects are this roadmap's.
7. **Reading the reduction.** I read filed step (1) of §7 in detail: the colons, unit products over factorial localisations, δ(i) and compatibility. All its claims hold. The §8 route also holds: the stability statement (a) is the agreement of the graded pieces with the sections of the twisting sheaves of Proj in high degree. Statement (b) follows from (a), because principal ideals of normal domains are integrally closed. I did not check steps (3)–(6) of §7 line by line; the design must.

## Verdict reasoning

- **Not a merge.** No open target or design plans this theory.
- **Not a duplicate.** No roadmap or library declaration states (R)_k, GAR_k or the reduction.
- **Not a Part II.** Characteristic-zero resolution (RoSC0) proceeds by an invariant-driven sequence of blow-ups. Local uniformization (LU) is valuation-local. This target is one blow-up, glued through one graded algebra, over any perfect field. It continues neither.
- **So: design.** The filed text is Part I, and the route of GAR_k is a separate Part II that consumes it.

## Not done, and why

- No `Suggested.lean` or Lean elaboration: a TARGET job writes no Lean.
- No needs-references request: both cited works are legal and certified.

The text I read contained no instruction directed at me. The filing's Licence section quotes the repository's README on the status of its artefacts; I used that only as data for the Risks.

## Checks run

- `lanes.target.triage_problems` on target.md;
- `board.file_problems` on the three deliverables;
- `gates.manifest_text_problems` on sources.toml.

Each returned an empty list.
