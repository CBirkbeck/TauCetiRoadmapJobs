# Triage report: TARGET-DeckDescentForLocalCohomology

**Verdict: design**, name DeckDescentForLocalCohomology (the filed name), no base.

The target becomes a new one-part roadmap: abstract deck descent for comparisons of continuous
cohomology (filed §§1–7), and the group-theoretic source conditions for Ẑ and for local Galois groups
away from p (filed §§8–9). I add two final targets for generality: T1′, the continuous-cohomology form
of the theorem, and T3′, the Laurent mode for every nonarchimedean local field.

## 1. Consolidation with the board

I compared the target's objects with every open target and design in the brief's list:

- relative continuous cochains on compact groups;
- descent data for finite groups in abelian categories;
- comparison of totals;
- inertia and the unramified degree of local fields.

No entry shares them.

- The open targets are about radial systems, placed formats, ind/pro objects, controlled matrices,
  relay paths, depth matrices, rank lattices, switches, surface energy, Hermite interpolation, paired
  complexes, operator costs, entropy topologies and bands.
- The open designs are the collection's flag, ramp, gauge, torsor, ambient-variety, Arakelov and
  length-category families.
- TARGET-RadialInterpolationAndSimplexCohomology (#50384) is filed from the same manuscript family, its
  Lean under `BSD/P3/Radial`. I read its issue body (read-only). It treats graded radial systems,
  exchange operators and face cohomology of simplex diagrams, with no profinite group, descent datum
  or Galois input. It shares no object with this target, so a merge would be wrong.
- No board package cites `BSD/P3/Deck` or the manuscript S2 apart from this one.

## 2. Is it planned already?

`roadmaps grep` on main and at every open pull request head found no owner for:

- deck groups, actions or descent in the arithmetic sense (the only hits are topological covering
  spaces in BelyiMaps, GeometricTopology and AlgebraicTopology);
- "relative homogeneous" cochains (only IntegralIwasawaTheory §2.4a, line 399 of its README);
- the relative complex C(G^{b+1}, A)^H (only the same section);
- an "infinite cyclic quotient";
- surjectivity of "Frobenius − 1" on a module;
- "cohomological descent" for finite groups or inertia;
- coinduction in an abelian category (only QuiverRepresentations, in an unrelated sense).

`LeadingTermsOfLFunctionsOfAbelianVarieties` and the manuscript title have no match anywhere. The
suggested name is used by no roadmap on main or under `Completed/`, no open pull request (checked the
job's list), no board package and no merge-order entry.

**Part II?** No. The target continues no existing roadmap. Its nearest relatives (ProfiniteCohomology,
IntegralIwasawaTheory §2.4a) are suppliers in a different direction.

## 3. Suppliers read

I read each cited section where it stands on main:

- **ProfiniteCohomology** §3.2, §7.1, §7.4, §10.4 and §§11.5–11.6.
- **CohomologyOfGroups** §1.4 (Shapiro for `Rep k G` only) and §2.1 (hypercohomology through
  `HomologicalComplex₂.total`).
- **SpectralSequencesAndConvergencePartII** §1.4. It states quasi-isomorphisms in all degrees, under
  three sets of hypotheses; it has no range form.
- **IntegralIwasawaTheory** §2.4a. It is a target there. It constructs C(G^{b+1}, A)^H for closed normal
  H with quotient ℤ_p and p-primary discrete A.
- **PadicPeriodRings** §0.1.
- **LocalGaloisGroups** (completed). Its cohomological-dimension content is cd_p and scd_p of G_K and of
  G_K(p); it has no cd_ℓ of inertia.
- **ProfiniteProPGroups** (completed).

Merge order: PadicPeriodRings, IntegralIwasawaTheory, SpectralSequencesAndConvergencePartII and
CohomologyOfGroups are entries of `merge-order/ORDER.txt`, CohomologyOfGroups latest. ProfiniteCohomology
is on main and not in the order.

## 4. The seven general statements (filed "additions")

Each was searched by mathematical object in the pinned Mathlib and Tau Ceti (grep over declarations and
module docstrings), in the supplier texts and in all roadmaps. None is stated; what is stated is cited
in `target.md` § Suppliers.

- **G1, relative homogeneous cochains.**
  - Special cases found:
    - `TauCeti.ContinuousCohomology.coindShapiroHomotopyEquivOfEquivariantMap`
      (`ContCohomology/Shapiro/LocallyCompact.lean`). It is a homotopy equivalence for coinduction into
      a locally compact group with an equivariant retraction, with topological coefficients, but on
      coinduced-valued cochains.
    - `quasiIso_shapiroCochainMapTopRep`, for the profinite, smooth discrete case.
    - IntegralIwasawaTheory §2.4a.
    - `map_eq_id_of_inner`.
    - `TauCeti.AlexanderSpanier.prism`, which has the prism operator.
  - Nothing covers general right K-spaces with a retraction, the degree-zero clause without continuity,
    or the L-action.
  - The filing names ProfiniteCohomology §3.2 as the nearest home. §10.4 (all-degree Shapiro) is closer,
    and the target says so.
- **G2, split coinduction.** Only module coinduction exists: `Representation.coind`, `Rep.coindFunctor`,
  `TauCeti.Rep.coindSubtypeEquivPi`, `groupCohomology.coindIso`. Tau Ceti's `CategoryTheory` folder
  mentions coinduction in three places, and none treats a finite group acting on an object of an
  abelian category with a cut:
  - the relative monoidal center's `coinduction`;
  - the docstring of `Abelian/RightDerived/TensorIdentity.lean`, which points to `Rep.coind`;
  - the Maschke-type splitting criterion of `Semisimple/Split.lean`.
- **G3, comparison of totals in a range.** No `QuasiIsoAt` statement about `HomologicalComplex₂.total`
  exists in either library.
- **G4, infinite cyclic quotient.** Only the fixed-part isomorphism for modules is stated
  (`Rep.quotientToInvariantsCoindBotIso`).
- **G5, continuous coinduction on a trivialized free space.** Not found. The neighbours are
  ProfiniteCohomology §7.1, `TauCeti.coindTopRep` and `TauCeti.zHat.h1AddEquivCoinvariants`.
- **G6, open subgroups of ∏ ℤ_ℓ.**
  - Found: `PadicInt.ideal_eq_span_pow_p` (one prime) and `TauCeti.zHat.ringEquivPiPadicInt`.
  - No classification of open subgroups in either library.
  - The roadmap grep for open subgroups of Ẑ, ℤ_p or products found only passing remarks:
    SmoothRepresentationsOfLocalGroups, ArithmeticLocallySymmetricSpaces, ClassFieldTheory.
- **G7, prime-to-p cohomological dimension of inertia.**
  - Not stated in Tau Ceti: no declaration about cohomological dimension mentions inertia.
  - DiamondEtaleCohomology C8.39 treats cd_ℓ of tame inertia for extensions of complete algebraically
    closed fields, a different setting.
  - ArithmeticGaloisDuality uses "tame inertia has cohomological dimension one" inside a proof sketch.
  - The pieces exist: `TauCeti.cohomologicalDimensionAt_le_add_quotient`,
    `TauCeti.cohomologicalDimensionAt_le_of_isClosed`, `TauCeti.zHat.cohomologicalDimensionAt_eq_one`,
    `TauCeti.isProP_wildInertiaSubgroup` and `TauCeti.nonempty_continuousMulEquiv_piPadicInt`.

## 5. Library names

I extracted 64 dotted names from the filing.

- **Mathlib names.** Elaborated with `#check` in a scratch file (`import Mathlib`, run from the content
  checkout). All resolve, except that `continuousCohomology` is a root declaration, not
  `ContinuousCohomology.continuousCohomology`. The filing writes it bare, so this is correct.
- **Tau Ceti names.** 20 of the needed Tau Ceti modules have no build on this worker, for example
  `ContCohomology/Shapiro/AllDegrees`, `Tame/Character` and `CategoryTheory/Abelian/Length`. So I checked
  each Tau Ceti name by locating its declaration and enclosing namespaces in the pinned source. All are
  present at the files the filing gives, in the namespaces it uses.
- **Bare names in the filing.** `h1AddEquivCoinvariants` is `TauCeti.zHat.h1AddEquivCoinvariants`, and
  `coindAcyclic` is `TauCeti.ContCohomology.coindAcyclic`.
- **Names I added.** The names I added in `target.md` were checked the same way: `Rep.coindFunctor`,
  `TauCeti.zHat.ringEquivPiPadicInt`, `TauCeti.AlexanderSpanier.prism`, the cohomological-dimension
  lemmas and `TauCeti.ContinuousCohomology.coindShapiroHomotopyEquivOfEquivariantMap`.

## 6. Generality

- **§7 (T1).** Already general: any compact D and G, any Hausdorff continuous representation and any
  exact Φ. I add T1′, the same conclusion read through Mathlib's `continuousCohomology` for a closed
  embedding into a profinite group. The filing records it as a consequence; a library user wants this
  form.
- **§9 (T3).** The filing states the Laurent mode for ℚ_p only. The collection's Lean matches
  (`sourceGood_laur` takes `GalAbs ℚ_[p]`; OAI26lib, `P3/Deck/API.lean`, file line 24; extraction line
  28). The route uses only inertia, wild inertia, the tame quotient and the unramified degree. The
  library states all of these for every `[IsNonarchimedeanLocalField K]`: I read the `variable` lines
  of `Unramified/Inertia/Basic.lean`, `Tame/PadicCharacter.lean` and `WildInertia/Basic.lean`. So T3′
  states the Laurent mode for every nonarchimedean local field beside the filed ℚ_p target. The
  hypothesis p ∤ |M| is kept because it is necessary: for p | |M|, H¹ of an open subgroup of inertia
  with ℤ/p coefficients is infinite, so (S2) cannot hold.
- **§8 (T2).** Hypothesis (1) forces deg surjective, and the integral mode needs K_F trivial. So D ≅ Ẑ up
  to transport, and no wider statement is needed. The filing already notes that the second-countability
  hypothesis comes from the collection's section lemma and not from the library's.

## 7. Sources

Fetched through the sources service, first into a scratch manifest, then into the package manifest.
`sources check` reports 0 problems.

- **OAI26lib.** openai/math at commit 5fb5af0, keyed by `P3/Deck/Compare.lean`. The GitHub commit
  history shows that `BSD/P3/Deck` and the S2 folder were last changed in 5fb5af0 (2026-12-27).
  - I read the theorem `compare` at OAI26lib extraction line 240, which is file line 236 as the filing
    says. Its hypotheses match filed §7.
  - `API.lean` and `Defs.lean` were read through a throwaway scratch manifest. They are the same work,
    so they get no second key.
  - None of the three files has `sorry`, `admit` or `axiom`.
- **OAI26SAC2.** The manuscript S2, 546 pages.
  - Section 22 begins at OAI26SAC2 line 7470, printed p. 151; the running head was read at line 7469.
  - Theorem 22.1: line 7485 (p. 151). Definition 22.3: line 7542 (p. 152). Lemma 22.4: line 7561
    (p. 152). Lemma 22.5: line 7657 (p. 154). Conclusion of the proof: line 7700 (p. 155).
    Corollary 22.6: line 7736 (p. 156).
  - Its setting, lines 7476–7484, is G the absolute Galois group of ℚ and H the decomposition group
    at p. That agrees with the filing's ℚ_p specialization.
- **Fust2022.** arXiv:2106.04473v2. Lemma 2.1 is at Fust2022 line 110; Lemma 2.3 is at line 123. The
  published numbering was not checked, so the arXiv numbering is cited.

No text is missing. `needs-references.toml` was not written.

## 8. Suspicious text

None. The filed text and the issue body I read contain no instructions to the agent.

## 9. Notes for the design

- Name the two modes and the lift package by their mathematics, not by the Lean's `laur : Prop` and
  `LiftAt` structure.
- Keep `Suggested.lean` to T1, T1′, T2, T3 and T3′ with minimal definitions.
- Consider the G7 route for §9(S1), which avoids depending on IntegralIwasawaTheory §2.4a, itself a
  target.
- Say in the title that "local" means local Galois groups, because Mathlib's `localCohomology` is
  cohomology with supports.
