# Triage report: TARGET-NeronModelsAndHeights (#45398)

Verdict: **design**, name NeronModelsAndHeights (as suggested), no base. Brief:
packages/NeronModelsAndHeights/target.md. Manifest: packages/NeronModelsAndHeights/sources.toml
(4 entries, `sources check`: 0 problems). No text is missing, so no needs-references request was
written.

## Consolidation (step 0)

The target was compared with every open target and design on the board by object: the line over
`𝔽_p` and its torus, base tools, Néron models over base curves, identity models, Lie bundle and
volumes. The full filed text of the sixteen sibling family targets (#45397, #45399–#45413) was read
from their board issues (read-only `gh issue view`).

- **NeronModelsAndHeightsPartII (#45399)** is this roadmap's own Part II: Frobenius polynomials,
  local factors, heights, Mordell–Weil. It cites Part I §1 (A2), §1(d), §2(a), §2(b), §3(b) and
  §4(c). It consumes this part and plans nothing in it, so it is no merge.
- **CrystalsAndSyntomicWindows I (#45401)**, whose scope is "rings of the punctured line", does not
  define them. It cites "NeronModelsAndHeights §1(a): Laurent polynomials and series over 𝔽_p …
  the two embeddings ι_0 and ι_∞". Parts VI and VII cite §1(a), §1(b), §§1–2 and (A3). CSW VII owns
  only the completions at the ends, which the filing excludes. These are consumers, not overlaps.
- **TransferToTheTorus (#45400)** cites §§1–4 (the over-covers of §1(c) in its §§2–3).
  **AbelianDualityOnTori I/II** cite §1(a), (b). **FunctionFieldLeadingTerms I–IV** cite §1, §1(a),
  (b), §2(a), §2(b), §3(c), §4(c), (A3) and, as "NH I §§2, 3, 1", the three closed terms. All are
  consumers.
- **DESIGN-AbelianDualityAndLifting (#45481)** shares the family and the base-`S` group language. It
  plans duality, isogenies, Frobenius and biextensions, and it says "Nothing on Néron models"
  (Boundaries of its target.md). It is a supplier of this target, not an overlap.
- The other open targets and designs (AbelianTorsorPoints, Restriction*, Hyperfinite*, Resolution
  Parts II–VII, etc.) share no object.

So there is no merge.

## Ownership (step 1)

Searched on main (direct grep of content/TauCetiRoadmap), at all open PR heads (`roadmaps grep`,
`roadmaps show --pr`), on the board, and in the pinned Mathlib and Tau Ceti.

- **Néron models in general.** NeronModelsAndSemistableAbelianVarieties (NM) owns them over
  connected Dedekind schemes. The relevant sections are §§1.1–1.11 (read in full: mapping property,
  marked models, extension, uniqueness, group law, weak models, smoothening and local existence,
  abelian schemes, spreading out and Dedekind existence, étale base change, `ω_M`), §2.1 (the open
  identity model over a connected Dedekind base, read), §2.2 (the component group, read) and
  §§6.4–6.4c (read).

  NM headings at the four open PRs that touch it were compared with main. #8589 adds §3.15, #8864
  adds §6.16 (the localization description, read: not an addition of this target), #6719 drops
  §6.15, and #6810 changes nothing.

  Tau Ceti has the formal part: TauCeti/AlgebraicGeometry/Neron/{MappingProperty, Model, GroupLaw,
  BaseChange, Gluing, OpenCover, Boundedness, BlowupObstruction}.lean, with `NeronModel`,
  `extendHom`, `existsUnique_iso`, `grpObj`, `homMulEquiv`, `restrict` and
  `NeronMappingProperty.pullback`.

  NM does not own the library's shape over the base curves, the class with quasi-projectivity and
  ramification-index-one points, the identity model with its universal clauses, the volumes or the
  line and base tools. So the target is not a duplicate.
- **The statement file's Néron models, `c_v` and volume data** are DIV §10.4 at PR #8015 (read).
  `Lie 𝒜` and `χ(B, Lie 𝒜)` are DIV §4.5 (read). These are comparisons for 2.2(d) and 3.4. They do
  not own the library's objects.
- **The line, torus, ends, window and over-covers.** No roadmap defines them: there are no hits for
  "over-cover" or the window of the line on main, and DIV-III 1.1 and 2.3 (read) have windows and
  covers of bases but not the line. Tau Ceti has the carriers: `projectiveLine`,
  `projectiveLine.polynomialChartι`, `projectiveLine.torusInclusion` (open, schematically dominant
  `Spec R[t, t⁻¹] → ℙ¹_R`) and `projectiveLine.scalingBase`. Mathlib has `LaurentPolynomial` and
  `LaurentSeries`. The design cites these and owns the base-level notions.
- **Base tools (1.1(d)).** Main was searched for "étale over the torus / 𝔾_m / 𝔸¹" and for places
  of large degree. The only hits are rigid-analytic (AdicSpacesPartII/III,
  RationalAnalyticPrismatization), so there is no owner. AlgebraicCurves §5.6 (read) has finiteness
  of places of bounded degree and §12G (i) (read) has extension from a dense open, both cited.
- **Identity component over a base.** GroupSchemesOverABase §0.2 (read) works for every smooth `G`
  over any `S`. The filed hypothesis "connected fibres outside a finite set" is not needed for it.

## Part II or new (step 2)

This is a new roadmap, with its own Part II on the board. It is not a Part II of NM: NM's direction
is the general Dedekind theory and NM already has a Part II. The filed §1 (the line over `𝔽_p`, base
tools) is not in NM's direction, and the family pattern (DIV-II, ADL) is a design restating the
library's classes with routes through the tree. Verdict `design`.

## Generality (step 3)

- **G1.** The filed (A1) needs a regular proper flat model and perfect residue fields. The general
  statement is ramification-index-one base change of Néron models with separable residue extension,
  BLR §7.2, Theorem 1. NM §1.7 already uses part (ii) of that theorem for the completion (read in
  NM §1.7's Checks). At the base curves the residue fields are finite, so G1 gives 2.2(b)(4) without
  (R₀) and without the model.
- **G2.** Quasi-projectivity over every Dedekind scheme, BLR §6.4, Theorem 1. No roadmap or library
  states quasi-projectivity of Néron models. `roadmaps grep -i` found no match on main or at any
  head for "Néron model … quasi-projective" or "quasi-projective … Néron" (README only). Neither
  Mathlib nor Tau Ceti defines quasi-projective morphisms (grep for `QuasiProjective` in both pins).
- **G3.** The classes over every connected Dedekind scheme, by a tree route given G1 and G2.
- **G4.** Optional: places of large degree on any positive-dimensional scheme of finite type over a
  finite field.

The filed targets stay as filed. BLR90 is paywalled and was not read, so its locators are recorded
`uncertified` and flagged in Risks for confirmation.

## Additions (step 5): what was searched and found

- **(A1).** Searched `roadmaps grep` for "ramification index (one|1)" near "Néron", in both orders:
  no match on main or at any head. NM §1.10 (étale) and §1.7 (completion, in a Check) are the only
  related statements. Recorded whole.
- **(A2).** Searched "finite index" near identity component / `M⁰` / `N⁰`: the hits are
  Galois-image and algebraic-group statements (MordellLawrenceVenkatesh, SatoTateGroups,
  SurfaceGroupCharacterVarieties, ArithmeticGaloisRepresentations), none for Néron models. NM §6.4b
  has `0 → G(S) → A(F) → ⊕_v Φ_{A,v}(κ(v))` over opens of `Spec 𝒪_F`. NM §6.4a states the component
  map in prose with finite image over number-field integer bases. Cite those and add every connected
  Dedekind scheme, as filed. The filed route was checked: finiteness of `T` by NM §§1.9, 1.8, 1.10
  and 1.4 (Tau Ceti `NeronModel.restrict` for the open restriction), the homomorphism to the finite
  `∏ Φ_t(κ(t))`, and the kernel equal to `N⁰(S)` because a section with values in the open `N⁰`
  factors through it.
- **(A3).** Searched `Lie(G) = Hom`, "Lie bundle", "Lie algebra bundle", "dual of the invariant
  differentials" and "locally free of rank … relative dimension". Found only special classes:
  - AbelianSchemesAndArithmeticModuli §A1.3 (abelian schemes, arbitrary base change);
  - ShimuraCompactifications §6.1 `hodgeBundle` (semi-abelian);
  - NM §1.11 (Néron models);
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44 (`p`-divisible groups);
  - Tau Ceti `Derivation.cotangentDualBaseChangeEquiv`, affine Hopf algebras (confirmed at
    TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/BaseChange.lean, the def at the filed line 347).

  JetSchemesAndArcSpaces §5.2 (main, read) identifies the kernel of the first truncation of every
  group scheme over `S` with the vector group of `ω_G`, which is the dual-number side of the filed
  comparison. Tau Ceti `FiniteLocallyFreeSheaf.FixedRank.relativeDifferentials`
  (AlgebraicGeometry/Modules/Differentials/Rank.lean) gives the local freeness step, and
  `Scheme.Modules.eulerCharBelow` (AlgebraicGeometry/Cohomology/EulerCharacteristic.lean) the
  truncated Euler characteristic. The general statement is recorded whole as the addition.

The supplier sections the filed routes cite were all read at their homes:

- SSF §0.8 (`etale_coordinates` = Tau Ceti `Smooth.exists_etale_affineSpace`);
- SSF §2.5 (`noetherianSpace_vanishing`) and §2.6 (finite cohomology for proper over Noetherian);
- SSF §3.8 and §4.13 (`regularLocus_eq_smoothLocus` over a perfect field);
- AlgebraicCurves §§5.6 and 12G (i); FunctionFieldArithmetic §5.1; FunctorOfPoints §5.1.

Mathlib `Algebra.IsSmoothAt.of_formallySmooth_fiber` (RingTheory/Smooth/Fiber.lean) asks the whole
fibre to be formally smooth (Stacks 00TF "whole fibre" note). The (A1) route already passes to an
affine neighbourhood with smooth fibre, so it fits.

## Suppliers at their heads: id mapping

- **DIV (#8015).** Filed "top §3(e)" = §10.4 (its bullets on Néron models, `c_v(M)` and volume
  data). "§5" = §10.6 ((R), (R₀)). "§12(a)" = §10.7. The base is defined in §10.4 and used by DIV-III.
- **DIV-III (#8864).** "§1" = 1.1, with (a) Jacobson and finite closed sets missing `η` and (c)
  windows, covers and the last sentence on finite local rings. "§2(b)" has no counterpart: Layer 2
  at the head is Ш (2.1–2.3), and groups over `S` are in its Conventions ("Group schemes").
- **DIV-II (#8589).** "§1(a)" = 1.1.
- **RPC (#7690).** "§3" = §8.1 ((R₀)_k). "§4(d)" = §9.2(c) (models over a curve, given (R₀)_k), read.
- **ADL (board design #45481, no content PR, not in ORDER.txt).** "§1(a)" = 1.1(a), "§1(g)" =
  1.1(g), "§4" = 2.4, "Addition 8" kept (its triage file on the board). Per the section check's
  current behaviour, a supplier in no content PR is refused on Needs lines in every form. So the
  brief tells the design to cite it in prose and Dependencies and to put the tree owners on Needs
  lines.
- **Merge order.** Checked on origin/main of the board as well as the job branch: DIV 536, DIV-III
  537, DIV-II 538, RPC 468, NM 86.

## Sources (step 6)

- **OAI26lib** at commit 25d68c0 (the family's key and commit). Keyed by NeronModels/Spec.lean.
  Thirteen more files were read without the manifest: GlobalFunctionFields/{Spec, Line, Window,
  Tools, Finite}, NeronModels/{Definition, Identity, Volume, Existence, ConnectedComponents/
  Identity}, LieAlgebras/Bundle, LaurentSeries/Defs, Assembly/BirchSwinnertonDyer. Every filed line
  locator in these files matches; a file line N is extraction line N + 4. Witnesses:
  - NMF/Spec.lean 16–34 = OAI26lib line 20 (class Neron) to line 38 (dvr, the bijectivity field).
  - ASM 116–120 = lines 120–124 (Neron.functionBSD from DualTheory.functionBSD and
    Resolution.Available.functionBSD); 153–156 = lines 157–160 (NeronIdentity.functionBSD from
    Neron.functionBSD); 185–187 = lines 189–191 (BaseTools.functionBSD, no class argument).
  - GF/Spec.lean 15–21 = lines 19–25 (class BaseTools, belyi, high).
  - GF/Line.lean 32, 40, 77, 98, 106, 113 = lines 36 (B), 44 (j), 81 (endpt), 102 (ends), 110
    (mem_ends), 117 (win). GF/Window.lean 36 = line 40 (OverCover).
  - GF/Tools.lean 27, 47, 65, 76, 130 = lines 31 (AS), 51 (absolute), 69 (chart), 80 (misses), 134
    (the BaseTools instance). GF/Finite.lean 44, 56 = lines 48 (finite_V_le), 60 (high_V).
  - NMF/Definition.lean 31, 37, 45–70 = lines 35 (NeronMapping, with `T : Scheme.{0}`), 41
    (NeronModel), 49–74 (Components, componentNumber).
  - NMF/Identity.lean 28, 33–48, 50 = lines 32 (secEval), 37–52 (IdentityModel), 54
    (NeronIdentity).
  - NMF/Volume.lean 21, 25, 29 = lines 25 (lieEuler, with a Smooth instance), 29 (localVolume), 33
    (volume).
  - NMF/Existence.lean 182, 245, 259 = lines 186 (Encoding.special), 249 (hasTarget), 263
    (instance existence). NMF/ConnectedComponents/Identity.lean 23, 38, 74 = lines 27 (near), 42
    (finite_factor), 78 (the NeronIdentity instance).
  - LieAlgebras/Bundle.lean 34–37, 40, 59, 64, 68 = lines 38–41, 44 (vb), 63 (invBundle), 68
    (vb_invBundle), 72 (lieBundle).
  - LaurentSeries/Defs.lean 31, 32, 34, 38, 41, 53, 62, 74 = lines 35 (G), 36 (L), 38 (sgn), 42
    (Gmap), 45 (Lmap), 57 (ι), 66 (ι_single), 78 (coeff_ι).

  Not read here: the other filed files (Construction/*, Group, ConnectedComponents/Core,
  Heights/SecEval, CoherentSheaves/Euler, TR/MixedTate/AV/{Cart, Lie}, TR/Geo/Log/*). They are under
  the same key, for the design.
- **OAI26TCD** (paper.pdf at 25d68c0, same key as the family). Printed page numbers were read from
  the running heads:
  - §1.2 at OAI26TCD line 52, p. 2 (head at line 49);
  - §13.2.1 at line 3170, p. 64 (head at line 3166);
  - Definition 13.6 at line 3215 and Lemma 13.7 at line 3226, p. 65 (head at line 3211);
  - the quasi-projective product in the proof of Lemma 13.7 at line 3247, p. 65.
- **Stacks**: Tag 02G1 (Morphisms, Lemma 29.35.12 in the online numbering; Stacks line 3148 of the
  Morphisms extraction, printed "35.12" in the chapter PDF) and Tag 047I (Groupoids, Lemma 39.6.3;
  Stacks line 326 of the Groupoids extraction). Both certified, open repository.
- **BLR90**: DOI 10.1007/978-3-642-51438-8. The service found it paywalled and recorded it
  `uncertified`. It was not read: the locators §6.4 Theorem 1 and §7.2 Theorem 1 are the standard
  ones (the latter is the theorem NM §1.7 cites by page), and the brief asks the design to confirm
  them.

## Notes

- `roadmaps resolve` on target.md lists only CrystalsAndSyntomicWindowsPartVII §1, a board target
  that is a consumer and is named under Boundaries and Consumers only. The backticked Mathlib and
  Tau Ceti names in target.md were each checked by grep at the pins, including namespaces:
  `projectiveLine.polynomialChartι` and `NeronModel.restrict` sit inside nested namespaces, and
  `Algebra.IsSmoothAt.of_formallySmooth_fiber` is in `Algebra`.
- Untrusted text: nothing in the issues, READMEs or fetched files asked for an action outside the
  job. No suspicious passage.
- Everything is finished. No text was requested, so the job need not be parked.
