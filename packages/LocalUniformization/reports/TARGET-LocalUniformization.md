# TARGET-LocalUniformization: triage report

**Verdict: design**, name `LocalUniformization`, no base, no owner. The brief is
`packages/LocalUniformization/target.md`.

The brief quoted a truncated statement. I read the full filed statement from the job issue (#26494 in the
board repository) before triaging: Layers 0–6, "Consumed from existing roadmaps", "Not in scope", and
the sources list.

## 1. Consolidation with the open targets

I read the full issue text of each open target and compared them by mathematical object.

- **NormalizedLinksAndModelFunctions** (#26497). It uses monomial and quasi-monomial valuations and names
  "LocalUniformization (2.2)" as their owner (in its Layers 1 and 4, and in "Not in scope"). It notes that
  it needs them in every residue characteristic, after Mustaţă–Nicaise, while the filed (2.2) has them only
  in the Jonsson–Mustaţă setting. Its own objects are different: semivaluation spaces, normalized links,
  model functions. **Consumer, not overlap.**
- **WeightedBlowUps** (#26496). Its Layer 5 (e) is the monomial valuation of a weighted centre "of
  LocalUniformization (2.2)". **Consumer.**
- **WeightedResolutionCharacteristicZero** (#26506). It uses (2.2) through WeightedBlowUps Layer 5 (e).
  **Consumer.**
- **ToroidalEmbeddings** (#26516), **ToroidalSemistableReduction** (#26535),
  **WeakFactorizationOfBirationalMaps** (#26543), **ToricWeakFactorization** (#26495). None states local
  uniformization, monomial valuations or Abhyankar valuations. Their only contact is Gabber's
  uniformization volume, cited for log regularity and modifications. **No overlap.**

So the verdict is not `merge-into`. Three open targets are downstream of this one, which fixes its place
in the merge order: before them.

## 2. Is it planned already?

I searched with `roadmaps grep` (main and the 368/378 open heads), the board's packages, and the pinned
libraries.

- **"local uniformi[sz]ation".**
  - EtaleDualityAndPerverseSheavesPartII Layer 2 (§§2.2–2.3): Gabber's weak and prime-to-`ℓ` local
    uniformization. These are coverings in the alteration topologies, a different statement, which the
    filed text already excludes.
  - ArcTopologyAndDescent §0.7: every valuation algebra over a characteristic-zero field is a filtered
    colimit of smooth algebras. Its proof sketch uses the function-field form of Zariski's theorem. This
    is a consequence of the filed (3.1), owned on main. The brief tells the design to cite it and not to
    restate the colimit statement (Scope, correction 6). The filed text did not mention it.
  - ClassicalAdicEtaleCohomologyPartII cites Zavyalov's altered local uniformization (rigid spaces;
    excluded).
  - LogicAndDefinabilityInNumberTheoryPartII §1.3b: projective resolution of threefolds in positive
    characteristic (named in the filed text).
  - AdmissiblePairsAndPadicHodgeStructures: unrelated use of the word.
- **"Knaf", "Abhyankar place", "Abhyankar valuation", "quasi-monomial", "Perron transform",
  "resolving system", "Teissier", "Novacoski".** No roadmap on main or in an open pull request uses any
  of them for this subject. "Novacoski" occurs once, about henselian elements (QuadraticFormInvariantsPartII).
- **"quadratic transform", "monoidal transform", "6.6.7", "14.5.2".** Matches only in unrelated senses
  (hypergeometric quadratic transformations, monoidal natural transformations).
- **"Zariski–Riemann".** AdicCoefficientsAndComparisonsPartII Layer PA.1 and ClassicalAdicEtaleCohomology
  §2.4: suppliers, as filed.
- **Board packages.**
  - DefectOfValuedFields (design accepted at REV-DESIGN~5; REV-PKG needs_changes) lists "a planned
    roadmap on local uniformization" as its consumer and leaves local uniformization to it.
  - IntegralClosureOfIdealsAndReductionsPartII (REV-PKG accepted) owns Cohen's dimension inequality and
    the dimension formula (§8.1). It lists as *not planned* "Zariski's theory of complete ideals in
    two-dimensional regular local rings" and "quasi-monomial valuations of regular local rings beyond
    §12.9". It does not contain Huneke–Swanson Theorem 6.6.7.
  - No other package is under review (index lists none).
- **Libraries.**
  - Tau Ceti has `Valuation.centerIdeal` (RingTheory/Valuation/Center.lean), `Valuation.addValValueGroup`
    (RingTheory/Valuation/ToAdditive.lean), `Scheme.IdealSheafData.blowup` (an abbrev in
    AlgebraicGeometry/Blowup/IdealSheaf.lean), `Ideal.affineBlowup`, `TauCeti.AlgebraicGeometry.IsModification`,
    `TauCeti.AlgebraicGeometry.IsRegular`, `TauCeti.Ring.IsNagata`,
    `TauCeti.Excellence.IsUniversallyCatenary`, and the local dimension formula in
    AlgebraicGeometry/Scheme/LocalDimension.lean.
  - Mathlib has `LocalSubring` (with `LocalSubring.exists_le_valuationSubring`), `IsRegularLocalRing`,
    `IsStandardEtale`, `AddValuation`, `Scheme.functionField`.
  - Neither library has excellence (SchemeAndStackFoundations §0.21 plans it), local uniformization,
    local blow-ups along a valuation, or monomial valuations.

Hence not `duplicate`. Not `part-ii` either: no roadmap develops local uniformization for this to
continue. Gabber's alteration form is a different statement in the étale-cohomology family, and
ArcTopologyAndDescent §0.7 is a consequence, not a base. So: `design`.

## 3. Suppliers checked against main and the board

Every section the filed text names exists on main with the content claimed. I read the headings and
statements:

- AdicCoefficientsAndComparisonsPartII §§PA.0.8, 0.10–0.12, PA.1.1–1.8 (PA.1.3: centres are part of the
  data unless `X` is separated; PA.1.4: compactness), 5.2a–5.2b (Temkin 2010's one-dimensional
  uniformization, not Temkin 2013), 5.3, 6.3–6.4.
- ResolutionOfSingularitiesCharacteristicZero §7.5 (blow-ups in closed regular centres, projective,
  isomorphism over the whole regular locus) and §7.7.
- EtaleDualityAndPerverseSheavesPartII §§0.4–0.7, 2.2–2.3.
- LogicAndDefinabilityInNumberTheoryPartII §1.3b; ClassicalAdicEtaleCohomology §§2.4, 5.3; EllipticKTheory
  §6.4.
- SchemeAndStackFoundations §§0.16, 0.20, 0.21, 4.11, 4.13 (which states that over a perfect field the
  regular locus is Mathlib's `smoothLocus`), 4.16, 4.17, 4.19. `roadmaps overlaps SchemeAndStackFoundations`
  reports no cited id dropped by any open pull request.
- LocalFieldsRamificationPartII Conventions and §§5.1–5.3. §5.3 is the inequality for field extensions
  (`algebraicIndependent_of_valuation_independent`) and the height bound
  `ringKrullDim_le_ringKrullDim_comap_add`. It does not contain the local-ring form.

Merge order (`board/merge-order/ORDER.txt`):

| Position | Roadmap |
|---|---|
| 21 | ResolutionOfSingularitiesCharacteristicZero |
| 82 | ClassicalAdicEtaleCohomology |
| 117 | ArcTopologyAndDescent |
| 420 | EllipticKTheory |
| 424 | LocalFieldsRamificationPartII |
| 425 | AdicCoefficientsAndComparisonsPartII |
| 426 | DefectOfValuedFields |
| 427 | EtaleDualityAndPerverseSheavesPartII |
| 429 | LogicAndDefinabilityInNumberTheoryPartII |
| 430 | IntegralClosureOfIdealsAndReductionsPartII |

LocalUniformization goes after position 430. It must also precede the three consumer targets, which are
not yet in the order.

### Corrections the brief makes to the filed text, and why

1. **DefectOfValuedFields numbering.** The filed text cites the numbering of that roadmap's target
   file. The design README in the board package is numbered by Layers 0–10, and its "Downstream
   consumers" lists for local uniformization: Conventions, §6.1, §§2.1–2.3, §6.6, §8.1, §8.2, §8.4, and
   the first assertion of §9.3. The brief maps each filed citation to these.
   - The design gives the absolute inertia field as `Kᵘ` in its Conventions, as a convention rather than
     a marked statement.
   - Its §2.2 gives a complete route for the henselization criterion.

   So the filed "marked there" caveats are stale.
2. **Filed (0.5)(i).** It is DefectOfValuedFields §8.1, owned there: "transcendence defect and standard
   valuation transcendence bases", citing K10b Lemma 2.5, Corollary 2.6, Lemma 2.8. It is not an
   amendment to LocalFieldsRamificationPartII.
3. **Filed (0.5)(ii)** (HS Theorem 6.6.7). Nobody owns it, and the filed text proposes amending a
   roadmap on main for "this roadmap only". Owning it here keeps one direction of supply and needs no
   amendment.
4. **Altitude formula (filed (2.4)).** IntegralClosureOfIdealsAndReductionsPartII §8.1 (a) owns it
   (HS Theorem B.3.2), so no amendment to SchemeAndStackFoundations §0.16 is needed.
5. **Additive carrier.** The DefectOfValuedFields design's Conventions say no additive carrier is
   introduced. The amendment the filed text attributes to it does not exist.

## 4. Generality

- **(2.2) monomial valuations.** I read Mustaţă–Nicaise 2015 (published, open access). §2.4.2 sets up a
  regular local ring at a point with a regular system of parameters. Lemma 2.4.3 gives expansions with
  unit-or-zero coefficients in any Noetherian local ring. Proposition 2.4.4 gives existence and
  uniqueness of the monomial valuation with no restriction on the residue characteristic. Witnesses:
  MN15 lines 307–320, 334–351, 352–366. Jonsson–Mustaţă 2012, Proposition 3.1 (JM12 lines 850–873,
  printed p. 2166) is the excellent-`ℚ`-scheme case.

  The general target is therefore every Noetherian regular local ring, weights in `ℝ_{≥0}`. This is what
  NormalizedLinksAndModelFunctions asks for; the two settings become Checks. Higher-rank weights have no
  source and are not made a target.
- **(1.1) "(b) ⇒ (c) for general X, to be established".** It is closed by NS14 Lemma 2.10 (NS14 line 297)
  together with Stacks Tag 080M. 080M says a blow-up of a quasi-compact open extends to a blow-up of a
  quasi-compact quasi-separated scheme (Stacks Divisors chapter, extraction line 4077). The brief gives
  the route, so the four forms are equivalent for every integral Noetherian `X`.
- **(3.1) cofinal form.** Stacks Tag 080B (a composite of blow-ups with finitely presented centres of a
  qcqs scheme is a blow-up; Divisors extraction line 3847) gives the route from §7.5. The pair form from
  §7.7 is left to the design, as filed.

## 5. Sources

All fetched through the sources service into `packages/LocalUniformization/sources.toml`; `sources check`
reports 0 problems.

- **Read** (certified, all held locally by the operator; the Stacks project open). KK05 (published Numdam
  text), KK09, K00, K10, T13, T24, NS14, NS16, NS16z, C22, CP19, JM12 (published), MN15 (published),
  ELS03, Te14, Te03, dMN20, HS06, and the Stacks project (Tags 0C5R, 080B, 080M; one key, `stacks`).
- **Cited by locator only** (uncertified).
  - A65 and K04: paywalled, recorded by the service. My first DOI for A65 resolved to an unrelated paper
    (Krieger 1976). I re-resolved it by citation on a scratch manifest and recorded 10.1007/bf01359903.
  - Z40, Z44c, Z44r, A56v, A56s, A66, E79: no legal copy found (JSTOR landing pages; the AMS page
    answered HTTP 403). I recorded them by hand.

  Each is an attribution only. The statement used is taken from a text that was read:
  - Zariski's theorem from K00 Theorem 15.1; the positive-basis lemma from KK05 Lemma 4.2;
  - Theorem U1 from T24 Remark 2.1.11 (iii); the Fundamental Theorem from CP19 Proposition 4.1;
  - Abhyankar's Theorems 1 and 3 from HS Theorems 6.6.7 and 14.5.2;
  - the density of Abhyankar places from K00 Theorem 20.3.
- **No text request.** The service wrote `[[missing]]` entries for the JSTOR/AMS works. Since no text is
  needed, I renamed that file aside in the scratch directory and filed no `needs-references.toml`.

Locators checked against the extractions (`<source id> line N`):

- **KK05** (published numbering).
  - Theorem 1.1, line 105; Theorem 1.2, line 118; Corollary 1.3, line 156 (`K` perfect).
  - Theorem 2.1, line 162; Theorem 3.4, line 271; Theorem 4.1, line 358; Lemma 4.2, line 376, with the
    Zariski/Elliott attribution at lines 372–375.
  - Lemma 5.1, line 570; Corollary 5.2, line 622; Theorem 5.3, line 634.
  - "`R`-uniformizable" means for every finite `Z`: lines 89–93.
  - Monomials carry a unit factor (so only nonzero elements of `Z` can be monomials): lines 81–86.
- **KK09** (arXiv v1).
  - Theorems 1.1, 1.2, 1.4, 1.5, 1.6 at lines 114, 147, 181, 212, 231; Corollary 1.3, line 166.
  - Proposition 2.3, line 311; Propositions 3.4, 3.5, line 631 and 673; Corollary 3.6, line 703;
    Lemma 3.7, line 709; Theorem 3.8, line 742.
  - "strongly", line 72.
- **K00.** Theorem 6.2, line 946; Theorem 15.1, line 2160; Theorem 20.3, line 2873.
- **T24.** §2.1.1, lines 147–157; Lemma 2.1.3, line 160; §2.1.4, line 170; Definition 2.1.6, lines 179–184;
  Definition 2.1.9, lines 196–201; Conjecture 2.1.10, line 203; Remark 2.1.11, lines 205–225; Theorem
  2.3.1, line 392.
- **T13.** Theorem 1.3.2, line 141; Corollary 1.3.3, line 153; Remark 1.3.4, lines 158–164.
- **NS14.**
  - Class `M`, lines 55–57; Theorems 1.1–1.3, lines 61, 69, 78.
  - Lemma 2.3, line 137; Definition 2.8, line 203; Lemma 2.9, line 229; Lemma 2.10, line 297;
    Definition 2.11, line 353; Lemma 2.12, line 360.
  - Corollaries 2.14, 2.17, lines 454, 503; Definitions 2.20–2.22, lines 646, 661, 677.
- **NS16.** Theorem 3.1, line 166.
- **C22.** Theorems 1.1–1.3, lines 76, 88, 103; Proposition 4.3, line 315.
- **CP19.**
  - Propositions 4.1–4.4, lines 5092, 5113, 5119, 5127.
  - Condition (LU), lines 5149–5152; Lemma 4.5, line 5157; Proposition 4.6, line 5199.
- **JM12.** §3.2, line 1088; Proposition 3.7, line 1110.
- **HS06.** Theorem 6.6.7, lines 5937–5946 (printed pp. 132–133); Theorem 14.5.2, line 12568.
- **Te14.** Corollary 7.25, line 2250.

The DefectOfValuedFields REV-PKG review lists an error in KK09 Proposition 2.16 (residue fields equal only
for a place nontrivial on `K`). I did not check whether the routes of KK09's Theorems 1.2 and 1.4 use
it; the design should, when it compares the printed text.

## 6. Name

`LocalUniformization` is used by no roadmap on main, no open pull request (checked against
`open-pull-requests.md` and `roadmaps grep`) and no other package.

## 7. Untrusted text

The issue texts I read (#26494 and the seven sibling targets), the package READMEs and the fetched
sources contained no instructions addressed to the worker. Nothing suspicious to report.

## 8. What the design must still do

These are summarized from the brief's Risks:

- Wait for DefectOfValuedFields's package revision. Its numbering may move.
- Write the three routes the brief supplies:
  - T1: (b) ⇒ (c);
  - T3: for an arbitrary regular local ring;
  - T5: the cofinal form.
- Decide whether the finite-extension layer (T12) and the bridge to resolution (T14) fit, or form a
  Part II.
- Optionally compare KK09's journal-level text using the operator's author-page copy, which could lift
  the marks on its Theorems 1.2 and 1.4.
