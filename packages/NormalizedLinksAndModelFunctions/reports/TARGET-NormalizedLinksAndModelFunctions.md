# TARGET-NormalizedLinksAndModelFunctions: triage report

**Verdict: `design`, name `NormalizedLinksAndModelFunctions`** (the suggested name; base none, owner
none). Files: `packages/NormalizedLinksAndModelFunctions/target.md`,
`packages/NormalizedLinksAndModelFunctions/sources.toml` (13 sources, `sources check`: 0 problems). No
`needs-references.toml`: every text cited for a target was read.

## 1. What was read

- **The filing.** The brief quotes it truncated (it stops in Layer 4 (d)). The full filing is board
  issue #26497 (read-only `gh issue view`): Layers 1–5 and the paragraphs "General pairs",
  "Consumed from existing roadmaps", "Not in scope", "Why it matters" and "Known sources".
- **Open sibling targets, in full:** #26516 ToroidalEmbeddings, #26535 ToroidalSemistableReduction,
  #26543 WeakFactorizationOfBirationalMaps, #26506 WeightedResolutionCharacteristicZero, #26496
  WeightedBlowUps.
- **Issue #26489** (the filed ReesValuationsAndNormalizedBlowUps), to map the labels this filing cites
  (D1).
- **Board packages:**
  - `packages/ReesValuationsAndNormalizedBlowUps/target.md` (verdict: Part II, renamed
    IntegralClosureOfIdealsAndReductionsPartII);
  - `packages/IntegralClosureOfIdealsAndReductionsPartII/README.md` (open pull request #4686);
  - `packages/LocalUniformization/design/README.md`;
  - `packages/ConeComplexesAndSubdivisions/README.md` with its design report's label table (open pull
    request #4702).
- **Roadmaps on main:**
  - TropicalAndBerkovichArithmetic (Layer 0, §§6.1, 6.4, Scope and ownership);
  - ArakelovGeometryAndAbelianHeightsPartII §§2.1–2.4, 2.7, 7.6;
  - AdicCoefficientsAndComparisonsPartII §PA.1.7;
  - SchemeAndStackFoundations §4.17 (also at the head of #2531, where it is unchanged);
  - ResolutionOfSingularitiesCharacteristicZero §§5.1, 7.5, 7.7;
  - AdicSpacesPartIII §R2.8;
  - ArithmeticDynamics §4.1a;
  - StableReduction §1.4;
  - JetSchemesAndArcSpaces §7.4;
  - MultiplierIdealsOfPairsAndPointSeparation §9.10a.
- **Open pull request** #4246 LogCalabiYauPairs (`roadmaps show`): Conventions, §§1.1, 2.2, 3.1–3.3.

## 2. Ownership searches

All searches are `roadmaps grep -i` over main and the 384 open pull requests, without `-E`. The two
helper scripts used to summarize their output live in the scratch directory only.

| Pattern | Result |
|---|---|
| `Thuillier` | only Chambert-Loir–Thuillier 2009 (HeightsRationalPointsAndObstructions, ChowFormsAndHeightsOfSubvarieties); Thuillier 2007 is cited nowhere |
| `ℶ` | only Hanf numbers (cardinals ℶ) and DiamondsAndVStacks/PerfectoidSpaces notation; no space `X^ℶ` |
| `punctured tube` | FourDimensionalTorusSurgery (topology) and rigid-analytic tubes (Anabelian…, PadicDifferentialEquations…) only |
| `normali[sz]ed link`, `Fantini`, `de Felipe`, `Nicaise`, `valuative tree`, `essential skeleton` | no match |
| `semivaluation` | two unrelated uses (RelativeFarguesFontaine, DiamondEtaleCohomology) |
| `flag ideal`, `test configuration`, `sublattice_closure_eq_top` | no relevant match |
| `quasi-monomial` | only ICP2's exclusion line |
| `dual complex` | TropicalAndBerkovichArithmetic §0.23 (hybrid SNC models); LogCalabiYauPairs §3.1 (#4246); otherwise dual chain complexes |
| `Boucksom`, `Jonsson`, `Mustaţă` | TropicalAndBerkovichArithmetic §0.23 (Boucksom–Jonsson 2017, a different paper); JetSchemesAndArcSpaces; no BFJ, JM, BJ, MN |
| `divisorial valuation` | ArakelovGeometryAndAbelianHeightsPartII §2.4; ICP2 §12.7; LogCalabiYauPairs §2.2; MultiplierIdealsOfPairsAndPointSeparation §9.10a; JetSchemesAndArcSpaces §7.4 |
| `normali[sz]ed blow` | only specific uses (Shimura, curve models, monoidal ideals in AdicCoefficientsAndComparisonsPartII §4.2); ICP2 lists the general theory as its unfiled continuation |
| `trivially valued`, `reduction map`, `vertical (ideal|divisor|blow)`, `formal completion along`, `homotopy type of`, `piecewise linear function`, `Kontsevich`, `log discrepanc`, `multiplier ideal` | no owner of the target's objects; leads checked: AdicSpacesPartIII §R2.8, ArithmeticDynamics §4.1a, TropicalAndBerkovichArithmetic §§6.1–6.4 |

`roadmaps overlaps TropicalAndBerkovichArithmetic` shows no open pull request that drops an id this
target cites. At the heads of #4396 and #4629, §§0.1, 0.3, 0.7–0.9, 0.15, 0.19, 0.21–0.23, 0.28,
0.31, 6.1 and 6.4 keep their headings, and ArakelovGeometryAndAbelianHeightsPartII §§2.1, 2.4, 7.6
keep theirs at #3027.

## 3. What exists, and the verdict

**No owner.** Nothing owns the target's core objects: Thuillier's `X^ℶ` and its centre map, the
scaling action on it in general, the punctured tube and normalized link, functions of ideals on them,
flag-ideal PL functions, algebraic model functions `𝒟(X)`, the dual complex of an snc divisor on an
excellent scheme, JM's `Val_X` with its retractions and limit theorem, MN's skeleton and retraction,
and BFJ16's `ev`/`emb`/`p` and limit theorem.

**Partial owners, imported or compared.**
- TropicalAndBerkovichArithmetic:
  - §§0.1–0.22: spectra and analytification over any complete non-archimedean field, the trivial one
    included. §0.21 says its analytic category includes trivially valued objects.
  - §0.23: the SNC-model limit for hybrid models over `ℂ((t))`, after Boucksom–Jonsson 2017. This is
    a different family of models from BFJ16's algebraic models over a general discrete valuation
    ring.
  - §6.1 and §6.4: formal-model functions, and their density over every complete nontrivially valued
    rank-one field (D5).
- ArakelovGeometryAndAbelianHeightsPartII:
  - §2.4: density of divisorial points over a trivially valued field, for integral quasi-projective
    varieties (D4);
  - §7.6 (1): the power homeomorphism for curves and their squares.
- AdicSpacesPartIII §R2.8 *good-reduction-locus*: the adic form of MN (2.2.2), over nontrivially
  valued rank-one fields.
- LogCalabiYauPairs §3.1 (#4246): dual and cone complexes of normal crossing pairs on smooth varieties
  over a field, strict or not (D6).
- SchemeAndStackFoundations §4.17: `SNCData` on Noetherian schemes.
- StableReduction §1.4: the dual graph of a nodal curve.

**Not `duplicate`.** No roadmap or library owns the core objects.

**Not `part-ii`.** The target uses TropicalAndBerkovichArithmetic Layer 0 as a supplier but does not
continue that roadmap's direction (curves, tropicalization, heights over nontrivially valued fields).

**Not `merge-into`.** No open target or design plans these objects.
- ToroidalEmbeddings' filing says: "The embedding of the cone complex in a Berkovich space and
  Thuillier's retraction: no owner; NormalizedLinksAndModelFunctions leaves them to a later
  extension".
- ToroidalSemistableReduction's filing names this target's Layer 5 as the owner of dual complexes
  and skeleta.
- WeightedBlowUps, WeightedResolutionCharacteristicZero and WeakFactorizationOfBirationalMaps mention
  Berkovich spaces only in passing.

## 4. Decisions (target.md D1–D9), with their evidence

- **D1, supplier labels.** The ReesValuations target file records the verdict Part II, named
  IntegralClosureOfIdealsAndReductionsPartII.
  - Its filed items in issue #26489 map to ICP2 sections:
    - Layer 0 (c), ring form: §5.1 (persistence bullet).
    - 1 (b): §7.3. Its (c) is the Noetherian form, with `κ(P)` included when `R/P` is a field.
    - 1 (f): §7.4.
    - 1 (h): §7.6.
    - Layer 4 definitions, (a), (c), (d): §§12.1–12.4.
    - Divisorial valuations: §12.7.
  - ICP2's Scope and ownership puts the following "Outside this roadmap": integral closures of ideal
    sheaves, Nagata finiteness on schemes, normalized blow-ups with universal property, Rees algebra
    description, towers.
  - LocalUniformization design: §1.2 is monomial valuations of every Noetherian regular local ring
    with `α ∈ ℝ_{≥0}^d` (MN15 2.4.4), §2.5 quasi-monomial, §5.4 Abhyankar = quasi-monomial.
  - ConeComplexesAndSubdivisions design report label table: 0 (a) → 0.1–0.2, 0 (b) → 1.1–1.2. Its
    §1.1 Check allows two cells to share two faces (CCUW Definition 2.1).
- **D2, homotopy type moved.** Th Théorème 3.26 (Th line 2129) is the contraction `H` of `X^ℶ` for a
  simple toroidal embedding, built from the étale toric charts of §3.2. Th Proposition 4.7 (Th line
  2533) identifies `S_0(X)*` with `|Δ(D)| × ]0, +∞[` through those charts. Théorèmes 4.8 and 4.10
  (Th lines 2617, 2654) are proved from them.
  - The filing's Layer 5 (e) therefore needs Th §§2–3. The filing's "Not in scope" defers §§2–3 to a
    later extension, and so does ToroidalEmbeddings' filing.
  - The Th §4 statements are also printed for normal crossings divisors that are not strict, which
    need Th Définition et Proposition 4.6; the filing excludes those as well.
  - Moving 5 (e) to the proposed Part II keeps both filings consistent. No other layer here needs Th
    §§2–3.
- **D3, normalized blow-ups.** BFJ16 Proposition 2.2 uses the normalized blow-up of a vertical ideal
  only through two facts: `𝔞·𝒪` is invertible on it, and it is a normal model. BFJ16 §1.1 (BFJ16
  line 227) defines a vertical blow-up as the normalized blow-up, "the same as the blowup along the
  integral closure".
  - Mathlib `AlgebraicGeometry.Scheme.Hom.normalization` and Tau Ceti
    `AlgebraicGeometry.Scheme.IdealSheafData.blowup` / `blowupToBase` exist at the pins (checked).
  - Filed 3 (c) is stated on affine opens (ICP2 §5.2 for localization), so no sheaf of integral
    closures is needed.
- **D4.** ArakelovGeometryAndAbelianHeightsPartII §2.4's last sentences give density of divisorial
  points for positive-dimensional quasi-projective varieties over any trivially valued field, and the
  trivial point in dimension zero. BJ's reduction from reducible to irreducible `X` is the first lines
  of the proof of Lemma 2.15 (BJ line 1067).
- **D5.** TropicalAndBerkovichArithmetic §6.1 builds model functions from admissible formal models;
  its §6.4 *uniform density of model functions* is over any complete nontrivially valued rank-one
  field. BFJ16's `𝒟(X)` comes from algebraic models. The two classes are not identified by any text
  read in this triage, so both density statements stay, in their own classes, and the comparison is
  a design item.
- **D6.** LogCalabiYauPairs (#4246) is not in `merge-order/ORDER.txt`, so it can only be compared
  with, not imported. ToroidalEmbeddings' filing: "dual complexes of normal crossings divisors that
  are not strict … not treated here; their owner is not settled". The filing under triage assigns
  them to ToroidalEmbeddings, which is wrong.
- **D7, settled marks.** Proof sketches are in target.md under 1 (b), 1 (e), 3 (c) and 5 (a). The
  order-dependence counterexample for Th 4.4 (2) follows.
  - Take components `D_1, D_2, D_3` with `D_1 ∩ D_3 = ∅`, and `D_1 ∩ D_2` and `D_2 ∩ D_3` each one
    stratum point.
  - With `1 < 2 < 3` the two edges are `1 → 2` and `2 → 3`: vertex 2 is a face `d_0` of one edge and
    `d_1` of the other.
  - With `2 < 1 < 3` the edges are `2 → 1` and `2 → 3`: no vertex is both a `d_0` and a `d_1`.
  - A simplicial isomorphism preserves face maps, so the two simplicial sets are not isomorphic. Both
    realizations are a segment.
  - Thuillier's proof of 4.4 (2) (Th lines 2409–2413) glues permutations of the sets `Ψ(D; x)` into
    one permutation `u` of the components. That permutation need not respect the sets `Ψ(D; x)`.
  - The printed claim is at Th line 2394.
- **D8, generality.**
  - Th §1 is for "k-schémas localement algébriques" (Th line 159; Proposition 1.10 at Th line 771).
  - BJ: "We work over an algebraically closed field k" (BJ line 430). §1.1.3 asserts the continuity
    and topology generation for `v ↦ v(𝔟)` (BJ line 538). The proof of Lemma 2.3 (BJ line 948) uses
    only those and Hausdorffness, and Theorem 2.2 follows from it by the lattice Stone–Weierstrass
    theorem.
  - BFJ16: "We shall assume that k has characteristic zero" (BFJ16 line 229).
  - Filed 3 (c): the argument in target.md uses no normality, integrality or separatedness.
- **D9, carrier.** The filing proposed it "to be established". The set bijection is the localization
  argument in target.md 1 (b). Fantini's (3.14) uses the same max-over-generators value as 1 (f).

## 5. Sources and locator checks

All sources were fetched through the sources service:
- Fa, BBT, dF, BFJ08, JM, BdFFU, BJ, BFJ16 and MN resolved to the operator's local copies of the arXiv
  versions (`operator-local`).
- ACP and EGA1 were fetched from Numdam (`open-repository`).
- Th: the DOI fetch first gave `uncertified` (paywalled prefix). The operator holds the published
  article locally, and `sources fetch toroidal.pdf` (its file name) replaced the entry with the
  certified operator-local text.
- ZS2 stays `uncertified`. The service's guessed DOI was removed: it was not checked to name this
  volume.
- A fetch of the Boucksom–Jonsson 2024 addendum (Ann. Fac. Sci. Toulouse 33, open access) showed it
  concerns envelopes in pluripotential theory (its abstract). It is not cited, and its entry was
  removed.
- Manifest metadata (authors, venues, published years, version notes) was completed by hand. Service
  fields were left as recorded.

Locators checked against the texts (witness = `<id> line N` of the worker's extraction):

| Claim of the filing | Witness | Result |
|---|---|---|
| Th 1.10 (1)–(3): `U^ℶ` onto an affinoid domain; isomorphism onto an analytic domain iff separated, onto `X^an` iff proper | Th lines 771–777 | as filed; printed for locally algebraic `X` |
| Th 1.9 (1)–(3) | Th lines 653–664 | as filed |
| Th 1.11 (proper, isomorphism outside `Y` ⇒ isomorphism of generic fibres) | Th lines 811–817 | as filed |
| Th 4.4 (2) independence of the order | Th line 2394, proof 2409–2413 | printed; false for the simplicial set (D7); the filing's correction is right |
| Th 4.7, 4.8, 4.10 hypotheses (perfect `k`; normal crossings, not only strict) | Th lines 2533, 2617, 2654 | as filed ("printed for normal crossings divisors") |
| Th proof of 4.10: `T(X_i, D_i) = X^an ∖ X^ℶ` | Th lines 2657–2668 | as filed (2 (c)) |
| Fa (3.11) open quotient map, Hausdorff | Fa line 634 | as filed |
| Fa (3.14) slice `x(I) = 1/e` homeomorphic onto `T_𝔛` | Fa line 675 | as filed (an Example in Fantini) |
| Fa (5.7) finite atlas | Fa line 1251 | as filed; compactness is the filing's deduction |
| Fa (4.21) surjectivity of specialization for admissible `𝔛` | Fa line 1149 | as filed |
| dF Proposition 2.9; 2.12; 5.1 | dF lines 392, 515, 991 | as filed |
| MN (1.9.1), (2.2.1), (2.2.2) | MN lines 150, 187, 195 | as filed |
| MN Proposition 2.4.12 | MN line 476 | as filed |
| BFJ16 §1.1 setting; Proposition 2.2; Corollaries 2.3, 2.4, 2.5 | BFJ16 lines 227–229, 409, 447, 451, 461 | as filed |
| BdFFU Proposition 2.4 (b) | BdFFU line 254; proof line 267 | printed `≥`; the proof gives `ν(f) ≥ ν_w(f)`, i.e. `r(ν)(𝔞) ≤ ν(𝔞)`; the filing's correction is right |
| JM Remark 4.11 | JM line 1116 | printed without a dimension hypothesis; the filing's exclusion of `dim X = 0` is right |
| BJ Theorem 2.2, Lemma 2.3, Theorem 2.14 | BJ lines 943, 946, 1054 | as filed |

The arXiv numberings were not compared with the published texts the operator also holds (BFJ08, BJ,
JM, MN). The manifest's version notes leave this to the design.

## 6. Mechanical checks

- `sources check sources.toml`: 0 problems.
- `roadmaps resolve target.md` reports two cross-roadmap citations found nowhere: "ToroidalEmbeddings
  Layer 0" (a target, no file yet) and "LocalUniformization §1.2" (a board design, no pull request
  yet). Both are expected and are named as such in target.md.
- The resolver does not check library names, so they were checked by hand at the pins:
  - Mathlib: `ContinuousMap.sublattice_closure_eq_top` (`Topology/ContinuousMap/StoneWeierstrass.lean`);
    `AlgebraicGeometry.Scheme.IdealSheafData`; `AlgebraicGeometry.Scheme.Hom.normalization`;
    `IsSeparated.eq_valuativeCriterion`; `UniversallyClosed.eq_valuativeCriterion`;
    `IsProper.eq_valuativeCriterion`; `MulRingSeminorm`.
  - Tau Ceti: `Valuation.centerIdeal`, `mem_centerIdeal`, `isPrime_centerIdeal`
    (`TauCeti/RingTheory/Valuation/Center.lean`). `centerIdeal` takes a valuation on a ring `K` with
    an algebra map from `R`. It applies to a non-archimedean seminorm `p ≤ 1` on `A`, read as a
    valuation of `A` with values in `ℝ_{≥0}`, with `R = K = A`.
  - Tau Ceti: `Scheme.IdealSheafData.blowup` (abbrev) and `blowupToBase`
    (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`).
- No machine path in target.md, sources.toml or this report.

## 7. Untrusted text

The filing and sibling issues were read as data. No passage asked for commands, credentials or a
change of procedure.

## 8. For the design

- Keep the filed labels and add a label → section table. ToroidalSemistableReduction cites Layer 5.
- Re-check the four settled marks (D7) and turn them into targets.
- Decide the BFJ16 residue-characteristic question (D8). Decide whether the comparison of algebraic
  and formal model functions has a source (D5).
- Prove the generation-of-topology statement for proper `X` over any field (1 (f)) before relying on
  BJ Lemma 2.3 at that generality.
- Size cut if needed: target.md Risk 1.
