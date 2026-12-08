# Triage report: TARGET-ToroidalEmbeddings (board issue #26516)

Verdict: **design**, name **ToroidalEmbeddings**, no base. The brief for the design job is
`packages/ToroidalEmbeddings/target.md` (decisions D1–D9, final targets T1–T10, filed-letter table).

## 1. What was read

- The full filed statement: the job brief quotes the issue form truncated, so the issue body of #26516
  in the board repository was read in full (Layers 0–6, "Consumed", "Not in scope", the 19 known
  sources).
- The two open sibling targets in full: WeakFactorizationOfBirationalMaps (#26543) and
  ToroidalSemistableReduction (#26535). The two open designs' `target.md`:
  WeightedResolutionCharacteristicZero and NormalizedLinksAndModelFunctions.
- The board packages of the toroidal family: ConeComplexesAndSubdivisions (README and its design
  report, whose "Renumbering for the sibling targets" table gives the filed-letter map),
  ToricWeakFactorization, WeightedBlowUps (target, design report and design README),
  ReesValuationsAndNormalizedBlowUps (its triage became IntegralClosureOfIdealsAndReductionsPartII),
  IntegralClosureOfIdealsAndReductionsPartII (its design report's filed-label table),
  NormalizedLinksAndModelFunctions, LocalUniformization.
- Main: AdicCoefficientsAndComparisonsPartII Layer PA.4 (§§4.1–4.8, Scope and ownership),
  CrystallineCohomology CR.5:log-algebra.2–4, LefschetzPencilsAndVanishingCycles §0.10,
  SchemeAndStackFoundations §4.17, WeilConjectures §6.2, ShimuraCompactifications §§0.16–0.17,
  GroebnerGeometry §§2.4–2.5.
- Open pull requests: LogCalabiYauPairs (#4246) §§3.1–3.3, IntegralClosureOfIdealsAndReductionsPartII
  (scope and §6.4), read with `roadmaps show`.
- The pinned libraries (namespaces of every declaration the target names).

## 2. Consolidation with the open board items

| item | objects | relation |
|---|---|---|
| TARGET-WeakFactorizationOfBirationalMaps (#26543) | weak factorization, torification, cobordisms | consumer: cites "ToroidalEmbeddings: 0 (a), (b); 1 (c); 2 (a)–(e), (g); 4 (a), (e), (e3), (e5); 5 (a), (b); named: 3 (a), (g), 5 (c)" and declares toroidal embeddings, the dictionary and toroidal resolution out of its scope |
| TARGET-ToroidalSemistableReduction (#26535) | Kummer base change, toroidalization, semistable reduction | consumer: cites "0 (a), (c); 1 (a), (c), (d); 2 (b), (c), (d), (f); 3 (a), (e), (f), (g); 4 (b), (c), (e3)" |
| DESIGN-WeightedResolutionCharacteristicZero | weighted blow-ups, the invariant, resolution | different objects; its target names this one for unweighted toroidal principalization |
| DESIGN-NormalizedLinksAndModelFunctions | semivaluation spaces, links, model functions | different objects; leaves Thuillier's toroidal skeleta to a proposed Part II, as the filing does |

No overlap that would make two designs plan one theory: no merge (D2).

## 3. Ownership searches

`roadmaps grep -i` over main and the 398 open roadmap pull requests:

- `toroidal embedding`: only AutomorphicBundles, HigherHidaAndColemanTheory, PerfectoidShimuraVarieties
  (toroidal compactifications of Shimura varieties, a different sense), UnimodularTriangulations…
  (bibliography), ConeComplexesAndSubdivisions and ToricWeakFactorization (both name this target as a
  planned consumer).
- `toroidal (scheme|morphism|modification|blow|ideal|centre|center|resolution|singularit)`:
  AutomorphicBundles, HodgeTateAndCanonicalSubgroups, PerfectoidShimuraVarieties (Shimura-specific),
  ConeComplexesAndSubdivisions, ToricWeakFactorization.
- `Kato fan|Kato.s fan|fan of a log|fans? in the sense of Kato|monoidal space`: no match anywhere.
- `log[- ]regular`: AdicCoefficientsAndComparisonsPartII (55 lines), CrystallineCohomology (22),
  LefschetzPencilsAndVanishingCycles (12), AInfCohomology (6), EtaleDualityAndPerverseSheavesPartII (5).
  Read: the owners are AdicCoefficientsAndComparisonsPartII §§4.1–4.3 (log regular pairs, rank
  stratification, monoidal ideals, saturated log blow-up = normalized blow-up, functorial monoidal
  desingularization; its Scope says PA.4.3 owns "the fan and logarithmic comparisons derived from" the
  supplied resolution tower, which is a proof route through Illusie–Temkin's monoschemes, not a theory
  of Kato fans or cone complexes), §4.7 (log smoothness for intermediate boundaries),
  LefschetzPencilsAndVanishingCycles §0.10 (log blow-ups, regular log blow-up resolution),
  CrystallineCohomology CR.5:log-algebra.1–4 (log structures, integral morphisms with "integral log
  smooth ⇒ flat", Kato's chart criterion, log regularity, log smoothness over log regular schemes).
- Board: no package under review (the index lists none). The toroidal-family packages name this target
  only as a consumer or as the owner of what they exclude.
- LogCalabiYauPairs (#4246, not in the merge order) §3.1 defines the cone complex Σ(D) of a normal
  crossing pair as a coend, §3.3 proves that blow-ups of smooth stratum closures subdivide it. These are
  the case of regular toroidal schemes over a field with normal crossings boundary; recorded as a
  comparison for whichever roadmap is later (as ConeComplexesAndSubdivisions and
  NormalizedLinksAndModelFunctions also decided), not as an owner.
- Library: no log structure, Kato fan or toroidal notion in Mathlib or Tau Ceti at the pins (text search
  for `toroidal`, `LogStructure`, `log structure`, `monoidal space` hits only unrelated knot-theory
  files). The named carriers exist with the cited namespaces: `TauCeti.AlgebraicGeometry.IsNormalScheme`,
  `TauCeti.AlgebraicGeometry.IsRegular`, `TauCeti.AlgebraicGeometry.IsModification`,
  `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `TauCeti.Toric.IsIntegralLattice`,
  `TauCeti.Toric.IsToricCone`, `TauCeti.Toric.dualSemigroup`, `TauCeti.Toric.affineToricScheme`,
  `TauCeti.Toric.Fan.algebraicRealization`, `AlgebraicGeometry.Scheme.Hom.normalization`.
- `roadmaps resolve` on `target.md`: one lead, "WeightedBlowUps Layer 9" (WeightedBlowUps is an accepted
  board package, not yet an open pull request; the citation records the filing's history in D7).

## 4. Why the verdict

Nothing owns the subject (section 3), so it is not a duplicate. It does not continue one roadmap in the
same direction: AdicCoefficientsAndComparisonsPartII uses log regular pairs as a tool for alterations,
ConeComplexesAndSubdivisions is pure combinatorics; this roadmap is the geometry connecting them.
Hence `design`. The suggested name is free (no roadmap, pull request or other package uses it).

## 5. Decisions beyond the filing, with evidence

- **Carrier (D3).** Abramovich–Karu, Remark 1.1 (abramovich-karu2000 line 155–160), identifies toroidal
  embeddings with log regular schemes and toroidal morphisms with log smooth ones; Abramovich–Temkin
  2017 works with Zariski fine log schemes by convention (abramovich-temkin2017 line 206–214), defines
  toroidal schemes (line 304–309), asserts the comparison with KKMS without proof (Remark 2.3.5 (ii),
  line 315–318) and defines toroidal morphisms as log smooth morphisms "generalizing [AK00,
  Definition 1.2]" (§2.3.16, line 478–483). Nizioł proves the fan, order-function and blow-up
  dictionary for log regular schemes (section 6). The filing's own "Layer 6: settings" exists because
  the classical sources cover only special settings; the general carrier makes those settings Checks.
- **Toric schemes have an owner (D5).** WeilConjectures §6.2 constructs X(Σ, R) for every commutative
  ring with base change, smoothness and properness; ShimuraCompactifications §0.16 is a second
  construction that refers to the same complex realization. The filing's "owner not fixed" is outdated.
- **Filed supplier labels (D4).** From the ConeComplexesAndSubdivisions design report's renumbering
  table and the IntegralClosureOfIdealsAndReductionsPartII design report's filed-label table (its rows
  "Layer 0 (i) monomial ideals | §6.4", "Layer 0 (j) ideal sheaves … | proposed Part III", "Layer 7
  (a)–(j) normalized blow-ups | proposed Part III"). The proposed Part III is not filed: normalized
  blow-ups have no owner (D6), and this roadmap needs only the carrier and
  AdicCoefficientsAndComparisonsPartII §4.2.
- **Misread dependencies (D7).** WeightedBlowUps' target says "ToroidalEmbeddings consumes Layer 9" and
  its design report places WeightedBlowUpsPartII "before ToroidalEmbeddings, which consumes it"; the
  filing only names that layer as the owner of an excluded subject. ToricWeakFactorization's Downstream
  consumers say this roadmap "uses 7.2 and 7.4 (b)"; the filing names its Layer 6 (b), (d) "named only"
  and gives geometric factorization to WeakFactorizationOfBirationalMaps. Neither is a supplier.
- **Abramovich–Karu, Proposition 3.1, is owned on main in general form.** AdicCoefficientsAndComparisonsPartII
  §4.7 proves that a log smooth (X, Z) → (S, W) of regular schemes with snc supports stays log smooth
  for every intermediate snc boundary containing f⁻¹(W); with Z′ = f⁻¹(W) this is the proposition.
  T9 (d) cites it.
- **Resolution (T8).** LefschetzPencilsAndVanishingCycles §0.10 already owns "a projective birational
  log blow-up with regular underlying scheme" for Noetherian quasi-excellent log regular fs schemes, and
  AdicCoefficientsAndComparisonsPartII §4.3 the functorial tower. T8 only reads resolution through the
  dictionary (regular projective subdivision of ConeComplexesAndSubdivisions §8.2, which keeps every
  regular cell, hence an isomorphism over the regular locus) and compares.
- **Strata (D8).** Illusie, Exposé VI, §1.5 (illusie2014-vi line 68–83) defines the rank stratification
  with regular strata of codimension i; AdicCoefficientsAndComparisonsPartII §4.1 owns it. No orbit
  theory over non-closed fields is needed.
- **Kato's structure theorem (D9).** Illusie, Exposé VI, §1.6 (illusie2014-vi line 87–97) states it with
  a reference to Kato (3.2) and no proof; CrystallineCohomology CR.5:log-algebra.4 uses "Kato's local
  completed-ring argument" in its route for log smoothness over log regular schemes but does not state
  it. Gap on that section.

## 6. Locators checked against the texts

Witness lines are in the worker's extractions (key as in `sources.toml`).

| statement | witness | result |
|---|---|---|
| Nizioł Prop 2.6 (M = O ∩ j_*O^× for log regular), Lemma 2.7, Prop 2.9 (Zariski criterion) | niziol2006 lines 143–145, 161–172, 197–199 | as filed |
| Nizioł F(X), Lemmas 2.10, 2.12 (cones, rays, faces under cospecialization) | niziol2006 lines 218–232, 256–266 | as filed |
| Nizioł Def 3.8, Props 3.7, 3.14 (order functions; "convex" there is concave) | niziol2006 lines 396–399, 413–415, 466–470, 322–324 | as filed |
| Nizioł Thm 4.7, under "F(X) comes from a classical fan" | niziol2006 lines 574–578, 598–601 | as filed; the assumption is real |
| Nizioł Lemma 5.2, Thms 5.4, 5.6, 5.8 | niziol2006 lines 777–778, 815–816, 860–862, 949–950 | as filed |
| AT17 Lemmas 2.3.7, 2.3.13, Cor 2.3.14, §2.3.16 | abramovich-temkin2017 lines 321, 421–431, 447–448, 478–483 | as filed |
| AT17 §4.1.1 (Kato fans, base change modification), §4.1.2, Rem 4.1.3 | abramovich-temkin2017 lines 1328–1338, 1344–1354 | as filed |
| AT17 §§4.4.1–4.4.2, Lemma 4.4.3 (proof via Nizioł 4.7, Kato 10.3) | abramovich-temkin2017 lines 1571–1596 | as filed |
| ACMUW §§2.7–2.10, Thm 2.2 (statement only) | acmuw2016 lines 252–305 | as filed |
| ACMUW Defs 4.4, 4.8, Thms 4.12, 4.15, Lemmas 4.16–4.18 | acmuw2016 lines 536–559, 607–610, 641–643, 670–691 | as filed |
| Ulirsch Def 3.6, Prop 3.7, Cor 4.10; Ξ(X) for Zariski log smooth schemes | ulirsch2017 lines 505–525, 865–866, 884–896 | as filed; line 871–873 credits the formal/étale equivalence to Denef's preprint |
| Abramovich–Karu Def 1.2, §1.3, Lemmas 1.3, 1.5, 1.7, Prop 3.1, Lemmas 4.1, 5.2 | abramovich-karu2000 lines 185–240, 312–331, 429–431, 449–459, 527–538 | as filed (arXiv v1 numbering) |
| AMR Def 8.1, Lemma 8.4 | amr1999 lines 1561–1592, 1610–1626 | **Lemma 8.4 has no proof**: "For a proof, we refer the reader to" KKMS and Abramovich–Karu (line 1623) |
| AKMW Defs 1.5.1, 1.5.2, 1.5.4 with Remarks | akmw2002 lines 531, 551, 561, 581, 592 | present in the published text |
| Włodarczyk 2022 Def 3.4.1, Lemma 3.8.5, Thm 3.8.11, Def 3.11.1, Thm 3.11.2 | wlodarczyk2022 lines 986, 1188, 1239, 1327, 1346–1352 | present; Thm 3.11.2 comes with a sketch extending KKMS to arbitrary fields |
| Illusie Exposé VI §§1.3–1.8 | illusie2014-vi lines 49–107 | as filed; §1.6 has no proof (D9) |
| Illusie–Temkin Exposé VIII §3.3.13, Rem 3.3.14 (ii), §3.4.11, Rem 3.4.12 | illusie-temkin2014-viii lines 1154–1185, 1345–1358 | as filed; the published title is "Gabber's modification theorem (absolute case)" (line 8) |
| Brown–Mazzon (1.10.5), Thm 2.2.1, Ex 2.2.2, Lemma 2.2.3 | brown-mazzon2019 lines 198–201, 252, 259, 264 | (1.10.5) is the definition of log regularity with a one-sentence remark on perfect fields, no proof |
| ACP §5.1, Rem 5.1.1, Defs 6.2.2, 6.2.4, Prop 6.2.6 | acp2015 lines 849–859, 1259, 1271, 1292 | as filed |
| Thuillier Lemme 3.2, Défs 3.3, 3.9, Props 3.4, 3.15, Lemmes 3.12, 3.16, §3.3 | thuillier2007 lines 1500, 1517, 1525, 1743, 1776, 1875, 1905, 2159 | as filed |
| ADK §2.2, Rem 2.2.1, §2.5.2 (Assertion 2) | adk2013 lines 108, 144, 213 | as filed |
| Włodarczyk 2003 §1.1 | wlodarczyk2003 line 85 | as filed |
| BPS Def 3.5.1, (3.5.1), (3.5.2), Thm 3.5.3 | bps2014 lines 3707, 3727–3732, 3786–3789 | as filed |
| ATW §2.1, Prop 2.1.1, §8.1.2 | atw2020 lines 401, 408, 2281 | as filed |

Not checked against a text: KKMS and Kato (paywalled, uncertified, cited by the locators the opened
sources give); Abramovich–Temkin 2017 §5 (the filing's report that the arXiv proofs use a false
saturation claim for Rees monoids; target.md asks the design to re-prove both statements, and the claim
itself fails exactly for ideals that are integrally closed but not normal); Denef's preprint (not a
target source).

## 7. Mathematical catches recorded in target.md

1. **"Cones onto cones" is not integrality.** The quotient A² → A²/μ₂ in characteristic ≠ 2 is log étale
   (Kummer chart of index 2), maps the quadrant onto the quadrant, is finite and so equidimensional, and
   is not flat: the fibre over the vertex is k[x, y]/(x², xy, y²) of length 3, the generic degree is 2.
   So the general form of Abramovich–Karu, Lemma 4.1, cannot be routed through CrystallineCohomology's
   integral morphisms ("integral log smooth ⇒ flat"). Its lattice map has index 2, so by Lemma 5.2 the
   fibre is not reduced, consistently.
2. **AK-toroidal is not log smooth in characteristic p.** The toric map s ↦ s^p of the affine line is a
   toric morphism of local models (Abramovich–Karu, Definition 1.2) whose chart ℕ → ℕ, 1 ↦ p has cokernel
   ℤ/p; Kato's chart criterion (CR.5:log-algebra.3) needs the torsion invertible. Hence the comparison
   T9 (b) is stated in characteristic 0 (separability in Abramovich–Caporaso–Payne §5.3). To be confirmed
   at design.
3. **Zariski ⇔ normal boundary components** for log regular pairs (T1 (a)): normal components are
   unibranch, so distinct height-one primes of the strict henselization lie over distinct primes and
   Nizioł's Proposition 2.9 applies; conversely closures of strata of a toroidal scheme are normal (T2).
4. **The nodal cubic**: the node is a geometric point at which the log structure is not Zariski; the
   generalized complex is a quadrant with both rays glued to one ray, a cone over a circle (T10 Check),
   in agreement with LogCalabiYauPairs §3.1's dual complex.

## 8. Sources and requests

Twenty works were fetched through the sources service into `sources.toml`: nineteen certified (open
repository, author page, publisher open, or operator-local copies of open texts) and KKMS recorded
`uncertified` by the service. The arXiv numbering of Illusie–Temkin's Remark 3.3.14 (3.3.13 there) was
checked against the operator's copy of the arXiv volume. Nizioł was first refused (host in no licence class) and then fetched
from the author's own page with `--licence-class author-page` (the URL names the author). Kato 1994
resolves only to JSTOR; it was recorded by hand as `uncertified` (cited by locator, the statements used
being printed or reproved in Nizioł, Abramovich–Temkin 2017, ACMUW, Illusie and Ulirsch). The two
automatic `[[missing]]` entries were removed: **no text is requested**. `sources check`: 0 problems.

## 9. Untrusted text

The issue, the sibling issues, the READMEs and the fetched papers contained no instruction addressed to
the worker; nothing suspicious to report.

## 10. Left to the design

The proof routes of T5 (b) (no complete printed proof), T1 (b) and T9 (b) (comparisons printed without
proof; Kato's structure theorem as gap D9), T6 (b) beyond one lattice, T6 (d), and T9 (e) in general
form; the possible cut after T8 into a ToroidalEmbeddingsPartII (T9–T10) before
ToroidalSemistableReduction; the section numbering, with a table from the filed letters (target.md) to
sections for the two sibling targets.
