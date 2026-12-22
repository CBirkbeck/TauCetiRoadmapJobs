# TARGET-DivisorClassesOnSurfacesOverFiniteFieldsPartII: triage report

Verdict: **part-ii**. Name: `DivisorClassesOnSurfacesOverFiniteFieldsPartII`. Base:
`DivisorClassesOnSurfacesOverFiniteFields`. Starting point: content main `e0d1139c7`, and the
open-pull-request index of 2026-12-22T11:17:50Z.

## What I read

- **The whole filed text** (`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/filed.md`, board
  issue #41544): §§1–9, why it matters, known sources, licence.
- **Part I's design** at its latest repair (commit 6f6dd7cbd, FIX-DESIGN~9, `design/README.md` and
  `plan.json`), with the review REV-DESIGN~8 on board main. Part I is a board design under review, not
  in the merge order and not a pull request.
- **The Part III target** (board issue #41545, read in full with `gh issue view`). It takes "Part II
  §8 (a)" only: the retract of Jacobian maps on points.
- **The four AmbientAbelianVarieties targets** (#42677–#42680, read in full). Their objects are complex
  ambient projective sets and their lines, in another library folder. They share no statement with
  this part.

## Consolidation (step 0)

No merge. The open targets and designs compared by object:

- **Part I** (DESIGN-DivisorClassesOnSurfacesOverFiniteFields) is the base and a supplier.
  - Its §10.4 holds the special case of the representing predicate (`0`-families and `Dual(D, L)` for
    abelian varieties over a global function field). Filed §2 contains a comparison with it, not a
    second definition.
  - Its plan's gap `abelian-variety-in-jacobian` adds JacobianChallenge §E.8: over an infinite field, a
    closed immersion `A → Jac(Γ)` with `Γ ⊂ A^∨` through `0`. That is the one real overlap, with filed
    Addition 3 (c), the retraction on points. It is settled by citation, not by merging. Part I owns
    §E.8 and comes first. Part II drops Addition 3 (c) and cites §E.8. Owning it here instead would make
    Part I cite Part II, while Part II already cites Part I §§10.1–10.4: a cycle.
- **Part III** (TARGET #41545) is the consumer. Its relative Picard sheaf `R¹f_*𝔾_m` of a fibred surface
  is a different object from the absolute Picard functor of a pointed variety over a field.
- **The other open targets and designs on the board** (ActivationOfProjectedProducts,
  PressureLawsAndTaggedPackets, EllipticCurveTorsorPoints, RestrictionSpacesOfStations, the dictionaries,
  and the rest) share no object with this part.

## Ownership search (step 1)

**Every cited supplier section exists on content main**: AMAG §§1.4, 7.3, 7.6.1a; AMAG-II §§2.1, 2.2,
2.5; CC-II §§C3.2e, C3.2f.1, C3.2f.2; GSB §§4.5, 4.6, 4.8; GSF §4.9; JC §§A.1, A.3, D.4–D.8, E.1–E.4,
E.7; JCP-II §4.1; ASAM §§A3.1, A6.3, A6.5, A6.30; SSF §§0.11, 0.23, 0.29, 1.1, 2.3, 2.6, 2.11, 2.20,
3.4, 4.6, 4.12, 4.13; NM §3.10; FoP §6.2; MC §§0.2, 0.10; PFC §7.4. JC §E.8 is absent from main:
it is Part I's planned addition. The open pull requests touching these suppliers do not move the cited
ids:
- AMAG-II at #3027: §§2.1–2.5 unchanged.
- GSB at #7673: §§4.5–4.8 unchanged.
- NM at #6719: §3.10 identical to main.
- No open pull request touches JacobianChallenge.

**Mathlib and Tau Ceti names**, grepped at the pins, all exist:
- Mathlib: `smooth_of_grpObj` (AlgebraicGeometry/Group/Smooth.lean), `UniversallyClosed.of_comp_surjective`,
  `IsFinite.of_isProper_of_locallyQuasiFinite` (ZariskisMainTheorem.lean) and
  `isCommMonObj_of_isProper_of_geometricallyIntegral`.
- Tau Ceti: `IsRegular.of_smooth`, `LineBundleClass`, `rigidifiedPicardFunctor`, `picardScheme`,
  `relativePicardDegreeZeroSubfunctor`, `AbelianVariety` and `TangentSpace`.

**Searches with `roadmaps grep` over main and the open heads** (README-only, `--limit 100000`): "Picard
variet", Kleiman's Theorem 5.4 / `Pic⁰` with normality, quotient or isogeny factor of a Jacobian,
proper group schemes and projectivity, and Bertini (512 lines, filtered for "through/containing a
point", Poonen, Taylor conditions). Findings:

- **Abelian varieties in Jacobians are owned.** NM §3.10 on main owns `JacobianIsogenyFactor`: over an
  infinite field `Jac(C)` is isogenous to `A × B` (Milne JV Theorem 10.1; Conrad Proposition 4.3). Part I
  plans JC §E.8 (closed immersion). So filed Addition 3 (c) has owners, and the target makes it a
  citation.
- **Properness of `Pic⁰` for normal (or smooth) proper `X` has no owner.** This is Kleiman's Theorem 5.4.
  NM-II §6.4 and EllipticSurfacesAndUniruledness §1.5 cite it as a fact. CC-II §C3.2f.2 and AMAG §7.9
  give properness of `P⁰` only when the geometric identity components are already proper. So filed
  Addition 1 (i) is a genuine addition.
- **The image of a high Frobenius is owned only over an algebraically closed field** (GSF §4.9).
  - No section of the tree says that a proper connected group scheme is projective or has an
    abelian-variety quotient by a Frobenius kernel.
  - JC §E.2 proves only that abelian varieties are projective.
  - GSB §4.9 (Perrin's approximation) and §4.1 (quotients) do not state it.
  - So filed Addition 2 is genuine.
- **A pointed Bertini through a rational point has no owner.**
  - SSF §4.13's `bertini_smoothness` covers a general member of a very ample system.
  - LefschetzPencilsAndVanishingCycles §3.10 cites Poonen's Theorem 1.2 for a form *not* vanishing at a
    point, over a finite field, and does not derive it.
  - So filed Addition 3 (p), (a) and (b) are genuine.
- **The tangent space** (Kleiman's Theorem 5.11) is cited as a fact in NM-II §6.4. AMAG §7.3
  (`picard_infinitesimal_lifting`) gives the torsor form that §4's route specialises.
- **The filing's "TwistedBundlesAndHermitianPencilsPartII §10, its addition to SSF §4.13"** is SSF §4.27
  in that roadmap's draft PR #7915 (`roadmaps show SchemeAndStackFoundations --pr 7915`, heading
  `### 4.27 Connectedness of zero schemes of regular sections of ample line bundles`).
- **The filing's "ResolutionInPositiveCharacteristic §4 (g)"** (records only) is §9.4 (c) at PR #7690;
  its "§3" is the passage (R) ⇒ (R₀) that Part I §10.6 states.

Not a duplicate: the representing predicate, representability with projectivity, the tangent space of
any representing group, the curve-section finiteness and the three point-level classes have no owner.
Each rests on owned general theorems, which the target cites.

## Part II rather than a new roadmap (step 2)

The filing is the second of three parts of one development. Its §§2–8 build on Part I's §§10.1, 10.2
and 10.4, and Part III consumes its §8 (a). The direction of supply is Part I → Part II → Part III.
Part I §10.7 (b) is a named joint, not a citation of Part III, so the chain has no cycle.

## Generality (step 3)

Two final targets are added beside the filed ones.

- **G1 (every field).** The filed §§7, 8 (a), 8 (c) and Addition 3 assume `k` infinite, as the library's
  classes do (`[Infinite k]` in `JacobianRetract`, `PicProjector` and `Bertini.pointed`). Over finite
  fields the statements hold by Poonen, Bertini theorems over finite fields:
  - Theorem 1.2 (Taylor conditions): POO04 line 90, page 2;
  - Corollary 3.4 (a curve through a given finite set of closed points): POO04 lines 535–539, page 10;
  - Theorem 3.7 (`Alb Y → Alb X` surjective): POO04 lines 561–569, page 11;
  - Gabber's embedding into a Jacobian over every field: POO04 lines 573–575, Remark 2, page 11.

  Adding `0` to the finite set in the proof of Theorem 3.7 gives a pointed curve, and Poincaré
  reducibility gives the retraction.
- **G2 (geometrically normal `X`).** Filed Addition 1 (i) is stated for smooth `X`. Kleiman's
  Theorem 5.4 (KLE05 lines 1788–1790, page 37) and Remark 5.6 (KLE05 lines 1853–1872, page 39) give
  properness of `Pic⁰` for proper geometrically normal `X`. §3 and §8 (b) extend with it, projectivity
  coming from §6 (a). The route for the normal case uses GSB §4.2 (Chevalley's theorem, on main).

The other statements are already at full generality: §§2, 4, 6 hold over every field; §5 holds for every
smooth proper pointed curve; §5 (c) is the algebraically closed case by nature. The universe-`0`
restriction is a feature of the library, not of the mathematics; the target says to drop it.

## Sources

Fetched through the sources service into `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/sources.toml`:

- **OAI26TCD** (paper.pdf at openai/math 25d68c0, author page).
  - §13.1 at OAI26TCD line 3083 (page 62).
  - Lemma 13.1 at line 3084 (page 62).
  - Proposition 13.2 at line 3098 (page 62), its proof running to page 63 (lines 3100–3131).
  - The proof cites Gabber as [23] (line 3102; bibliography line 3813).
  - The printed page numbers equal the markers (running heads at lines 3073 and 3118).
  - The filed `build/main.tex` lines are replaced by these numbers.
- **OAI26lib** (author page). Six library files were fetched into scratch manifests to check the filed
  locators; extraction line = file line + 4.
  - `ProjectSpec.lean`: `PicVar` at file lines 31–40, `JacobianRetract` at 43–53 and `PicProjector` at
    57–70, as filed.
  - `RepSpec.lean`: class `Picard` at line 16.
  - `TanSpec.lean`: class `Tangent` at line 17.
  - `DegreeSpec.lean`: class `DegreeDivisible` at line 17.
  - `BertiniSpec.lean`: class `Bertini` at line 28, field `pointed` at line 44.
  - `IsDual.lean`: structure `IsDual` at line 17.
  - `Assembly/BirchSwinnertonDyer.lean`:
    - `PicCore.Picard.functionBSD` at lines 75–80 takes `FPQC`, `WeilTheory` and
      `Resolution.Available`;
    - `PicVar.functionBSD` at line 403;
    - `JacobianRetract.functionBSD` at lines 490–495 takes `Picard`, `DualTheory` and `IsogenyTheory`.
  - The package manifest records the library once, by folder (the fetched file is `ProjectSpec.lean`).
- **KLE05** (arXiv:math/0504020v1).
  - Theorem 5.4: KLE05 line 1788, page 37.
  - Remark 5.6: line 1853, page 39.
  - Exercise 5.7, the valuative-criterion route for smooth projective `X`: line 1873, page 39.
  - Definition 5.9 (chains of families): line 1977, page 41.
  - Proposition 5.10: lines 1983–2001, pages 41–42.
  - Theorem 5.11: line 2002, page 42.
- **BRI16** (arXiv:1509.03059v3).
  - Lemma 2.9.1: BRI16 line 1227, page 26.
  - Proposition 2.9.2, `G/Ker(Fⁿ)` smooth for `n ≫ 0` over any field: lines 1240–1244, page 26.
  - Theorem 5.2.2 and its proof (the case `H` trivial: a proper group scheme is projective, through the
    abelian quotient by a Frobenius kernel): lines 2069–2086, page 44.
- **POO04** (arXiv:math/0204002v1). Lines as above.
- **GAB01.** Recorded `uncertified`: the DOI resolves only to a paywalled page. It is cited by the
  locators POO04 gives for it (Corollary 1.6, Proposition 2.4).

**A wrong fetch, removed.** A first attempt at Brion's notes under a mistyped arXiv id (1509.07059)
fetched an unrelated paper on caps in finite projective spaces. Its manifest entry was deleted. The
correct id was found by a title search into a scratch manifest, then recorded as BRI16.

No text is missing, so no `needs-references.toml` was written.

## Why the verdict

The filing restates, on top of the tree's Picard scheme, identity components, Jacobians and duals,
the Picard-functor statements under the formal library's Jacobian-retract class. That class is what
Part III needs for the minimal finiteness joint of Part I.

- Each statement's general form is owned in the tree and is cited, not planned again.
- The tree lacks three general statements, which become additions on main: properness of `Pic⁰` and
  algebraic equivalence by one family; the abelian quotient and projectivity of proper connected group
  schemes; pointed Bertini and curve sections.
- The one overlap, abelian varieties in Jacobians, is resolved in favour of the existing owners
  (NM §3.10 and Part I's JC §E.8).
- The part continues Part I in the same direction, so it is Part II with Part I as base, and the
  filed name fits.

The design should keep the filed section ids, or give a table, since Part III cites "Part II §8 (a)". It
should state every headline on the tree's carriers, not on the library's own line classes and
cohomology. The filing itself says their identification is not proved.

## Checks run

- `lanes.target.triage_problems(target.md)`: `[]`. The parse gives verdict `part-ii`, name and base as
  above.
- `board.file_problems` on `target.md` and `sources.toml`: `[]`.
- `gates.manifest_text_problems(sources.toml)`: `[]`.
- `sources check packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/sources.toml`: 0 problems.

## Untrusted text

The filed text, the issues read and the fetched files contained no instruction addressed to the worker.
Nothing was run from them.
