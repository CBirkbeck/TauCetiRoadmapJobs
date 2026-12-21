# TARGET-TwistedBundlesAndHermitianPencilsPartV: triage report

**Verdict:** `part-ii`, name TwistedBundlesAndHermitianPencilsPartV, Base TwistedBundlesAndHermitianPencils,
Owner none. No merge, no duplicate.

## What was read

- The whole filed text (`packages/TwistedBundlesAndHermitianPencilsPartV/filed.md`, issue #40793): §§1–13,
  "Why it matters", "Known sources", the licence paragraph.
- **Part I.** The board package README (`packages/TwistedBundlesAndHermitianPencils/README.md`) and the
  README at content PR #7673 (head 825b153). Their headings are identical. Read: Conventions, 3.1,
  4.1–4.5, 5.1–5.3, Downstream consumers, Scope and ownership.
- **Part II.** Design README at board PR #41841 (head c9e1711): Conventions (i), 4.3, Downstream
  consumers.
- **Part III.** Design README at board PR #41865 (head 026e1e5): 20.1, 20.2, 24.1, 24.2, 25.1 (route and
  status), Downstream consumers.
- **Part IV.** `packages/TwistedBundlesAndHermitianPencilsPartIV/target.md` (its triage, D1–D10) and its
  `sources.toml`. There is no Part IV design yet (job #41948 available).
- **RankGapsOnThickCrosses.** README at #7685 (head 2ce376f): Conventions (i)–(iii), 1.4, 2.6, 2.8, 3.1,
  Downstream consumers.
- **RankGapsOnThickCrossesPartII.** Package README at board PR #41415 (head d554529, package accepted at
  REV-PKG~5): summary, 8.3, 14.3, 15.1, 15.3, Downstream consumers.
- **DivisorClassesOnSurfacesOverFiniteFields.** Design README at board PR #40568 (head ad84bdb):
  summary, 5.2, 5.4, 7.3, 8.4, 8.5, 9.1, 10.7, 10.8, the provenance paragraph.
- **The tree.** SchemeAndStackFoundations on main (§§0.29, 2.6, 3.2, 3.3, 4.6) and at #7685 (§§0.32,
  0.33, 0.34, 2.26–2.29) and #7673 (§2.26). AlgebraicModuliForArithmeticGeometry at #7685 (§§1.5,
  1.8, 1.9, 1.10). NashBlowups §5.3 and EtaleCohomologyFoundations §F.0.4 on main.
- **Others.** RankTestsAndBlockApproximation (#7661) §§6.2, 8.7 and PlanarPricesInPositiveCharacteristic
  §6.4, to check that RGTC II 15.3(ii) rests on theorems and not on named hypotheses. The full texts of
  board issues #41544 and #41545 (DCS Parts II and III).

## Searches for an owner

- **`roadmaps grep -i`** over the open heads and main for: "push law", "dilation law", "abundan",
  "stabiliser", "sampler", "nonspecial", "kernel bundle", "syzygy bundle", "fixed determinant",
  "Frobenius pushforward", "TwistedBundlesAndHermitianPencilsPartV", "Part V". Results:
  - "push law": only RGTC (#7685), where it is RGTC II's push law, a supplier.
  - "dilation law", "abundan", "stabiliser", "sampler", "fixed determinant": hits in unrelated
    subjects only (free probability, cluster algebras, abundance for klt varieties, group stabilisers,
    channel samplers, GL₂ multipliers).
  - "nonspecial": AlgebraicCurves (main) lists nonspecial-divisor refinements as outside its scope.
    Every other hit is unrelated (dyadic K-theory, p-adic Langlands).
  - "kernel bundle": LefschetzPencilsAndVanishingCycles constructs the kernel bundle of evaluation of
    linear forms at a point, a different object. The other hits are differential-geometric or
    analytic.
  - "syzygy bundle": one remark in PurityForFlatCohomology (extension of bundles in dimension 3).
  - "Frobenius pushforward": NashBlowups §5.3, a supplier, and unrelated p-adic hits.
  - "TwistedBundlesAndHermitianPencilsPartV": only RGTC's Downstream consumers (#7685), which name this
    part as a consumer of its §§1.2, 1.4, 2.3, 2.6, 2.8, 3.1.
  - "Part V": too noisy to be useful (227+ lines). The family's own mentions were read in the READMEs
    above instead.
- **Negative twists.** AlgebraicModuliForArithmeticGeometry §1.9 (#7685) proves negative vanishing for
  powers of one ample bundle on Cohen–Macaulay proper schemes. The filed addition (every line bundle of
  very negative degree on an integral curve) is a different, uniform statement, so it stays an addition
  (B3).
- **Regularity rules.** RGTC's "§3 Needs" rules live at AlgebraicModuliForArithmeticGeometry §1.8
  (#7685), not §1.5. Its pull-back rule (d) needs f^*L ≅ K^q. The filed "regularity under a fixed
  pullback" drops that relation, so it is a new unit (B2).
- **Frobenius and thickenings.** SchemeAndStackFoundations §0.34 (#7685) has F^*L ≅ L^(p^e), the preimage
  of V(x^m) (cartesian square) and the rank of F on smooth schemes over a perfect field. It does not
  have the factorisation of F_a through a closed subscheme whose ideal is killed by p^a-th powers, so
  that clause is B1. §0.29 (main) has no such clause either.
- **Deformations.** SchemeAndStackFoundations §4.6 deforms algebras, smooth schemes, line bundles and
  nodes, but not vector bundles with a fixed determinant (B7).

No roadmap, open pull request or board package states returns from jets, push laws or dilation laws with
routes, availability of jet templates, root transport, rounding of charges, the regularity budget, the
stabiliser bundles, the sampler, or an instance of the exclusion statement.

## Consolidation with open targets and designs

- **DESIGN-TwistedBundlesAndHermitianPencilsPartIV (#41948, available).** This is the supplier, not an
  overlap.
  - Part IV's triage states availability, good pushes and vanishing as named statements (its 2.4, 3.1,
    3.2).
  - Its Boundaries put "the routes of the three endpoint statements …, the unconditional compression
    statement, and the instance of the exclusion statement" in Part V.
  - Merging would join two parts the filer separated and the series orders I → V.
- **TARGET-DivisorClassesOnSurfacesOverFiniteFieldsPartII/PartIII (#41544, #41545).** They cover Picard
  functors, Jacobian retracts and the ℓ-primary part of Ш. Neither has jets, Frobenius pushes or twisted
  bundles. DCS Part III's filed route takes the strong statement of Part I §5(b) as an input, so it is a
  consumer of this part's 12.5, not an overlap.
- **No other open target or design** touches these objects.
  - Searched: the NoPatchRule, ResolutionInPositiveCharacteristic, InterpolationAtRetainedPlaces,
    PressureLaws and dictionary entries, among others.
  - RankTestsAndBlockApproximationPartII owns abstract codes, which Part IV uses; this part does not.

## Why `part-ii`

The series is one roadmap in five parts. Parts II–IV were triaged `part-ii` with Part I as Base, and
Part I's README names "an instance of the exclusion statement" as planned for this part. This part does
not repeat Part I's statements: it starts where Part IV stops (three named statements and a conditional
compression statement) and ends at Part I's exclusion statement.

## The main decision: unconditional forms (D4)

The filing keeps seven inputs of §12 and "(EB)" as hypotheses. It also says that nothing here asserts
the exclusion statement without its inputs. In the tree, each of these is a theorem of a supplier:

- (EB) is a package of theorems (RGTC Conventions (iii), which says so explicitly);
- injectivity at the generic point is Part I 3.1, a theorem;
- compression is Part IV 12.1 given the three named statements, which this part proves;
- the expansion law, the push law and the score gap are RGTC II 8.3, 15.1 and 14.3;
- bounded exponent for every board over every algebraically closed field of prime characteristic is RGTC
  II 15.3(ii), through PlanarPricesInPositiveCharacteristic §6.4(c) and
  RankTestsAndBlockApproximation §§6.2(a), 8.7(b) (read: both are statements proved there);
- the geometric deformation statement is Part III 25.1, T1 given Part II's statements.

The formal library agrees: Assembly/TateSurface.lean has closed terms for compression, for the exclusion
statement, and for the strong and surface statements. So the brief adds four targets beside the filed
conditional forms, which stay:

- 11.2, the endpoint statements and compression with no hypothesis (Part IV's D5 asks for exactly this);
- 12.5, Excl(p) for every prime p;
- 13.1, Part I 5.3(b)'s conclusion for every p;
- 13.2, the function-field corollary through DCS 5.2 and 5.4. This one holds only if DCS precedes this
  part in the merge order. DCS cites no part of the series, so that order is possible.

The departure from the filed sentence is explained in D4. If a link becomes a named hypothesis, the
unconditional targets carry it.

## Other decisions

- **Ids (D2, D3).** The filed letters become k.n. The table in D3 maps every filed locator of another
  roadmap to its current id. The filing has two errors there: "SSF §5.9" for the divisor layers (it is
  §2.28 at #7685) and "AMAG §1.5" for the rules (§1.8 at #7685). The DCS ids changed, and §13(a)'s
  quoted DCS sentence no longer exists.
- **Generality (D5).**
  - Push and dilation laws over perfect fields (the filing itself says the proof gives this).
  - Frobenius through any thickening killed by p^a-th powers.
  - The X-smooth hypothesis of availability is implied by the path's smoothness: X is the fibre of a
    smooth morphism of relative dimension 2 over the k-point b.
  - 8.3 over every infinite field, and 10.1 in every characteristic.
- **Correction (D8).** 12.2 must assume the board's panel smooth, since compression and hits exist only
  there (Part IV D8, RGTC II 15.2). The route of 12.5 uses only the smooth panels of Part III 25.1.
- **Additions (D6).** The seven general statements of the filed Needs lines get homes in
  SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry, as in Part IV's D6. Clauses
  already stated at #7685 are cited, not added.

## Locators checked

The library files were fetched through the sources service (Proof.lean into the package manifest, the
others into scratch manifests only). Each extraction carries four header lines, so a source line N is
extraction line N + 4. Every filed file:line locator checked agrees with commit 25d68c0:

- HermitianEndpoint/Proof.lean: shifted at 32 (OAI26lib line 36), scale at 63, abundant at 91, the
  instance at 141. The variables at 92 ask `SmoothOfRelativeDimension 2` of the path and smoothness of D
  only, which supports G4.
- HermitianEndpoint/Frob.lean: 29 (thickFrob), 40, 72, 81, 90, 100.
- HermitianEndpoint/Retreat.lean: 20–46.
- LatticeRepresentatives/Root.lean: 29, 39 (Return), 50, 79 (extend), 91 (return_exists), 110, 118, 131,
  150, 169, 196, 207.
- LatticeRepresentatives/Compare.lean: 38, 40, 61–104, 111, 115, 141 (budget), 186 (rounded), 243, 269,
  287, 296 (compare_samples).
- LatticeRepresentatives/Jet.lean: 92, 128, 166, 264.
- LatticeRepresentatives/Tame.lean: 40, 76 (Cloud), 91, 111, 121, 160, 169 (tame), 198 (sampler).
- HermitianEndpoint/PushProof.lean: 18 (laws), 52 (instance).
- HermitianEndpoint/DilateProof.lean: 21, 52, 77, 95, 101, 135, 140, 180.
- SteinerBundles/Theorem.lean: 33, 59 (stabilizers).
- JacobianSampling/Theorem.lean: 31, 73, 102 (exists_sampler).
- BoundedGerbeExponent/Arithmetic.lean: 39, 53, 58, 66, 67, 73, 84, 89, 93, 95, 98.
- BoundedGerbeExponent/UniformBound.lean: 56 (the four classes), 58, 68–70 (exclusion).
- SurfaceTate/Exclusion.lean: 26, 30, 40, 47.
- Assembly/TateSurface.lean: PushGood 133–135, DilateVanish 137–139, Available 141–144 (with
  EtIntegralBC in universe 1), compression 152–159, Exclusion 210–219 with the seven inputs at 213–219,
  SurfaceStrong 226–239, FinishSurface 250–257.

**The manuscript (OAI26TCD).** The page markers equal the printed pages; the running heads read "9", "56"
and "61" at OAI26TCD lines 407, 2788 and 3042. Located:

- Theorem 2.7 on p. 9 (line 426) and Theorem 3.11 on p. 21 (line 1105);
- Lemma 10.3 on p. 49 (line 2452) and Proposition 10.7 on p. 51 (line 2543);
- §12, "Interpolation and rounding of divisor coefficients", from p. 56 (line 2812);
- Lemma 12.1 on p. 57 (line 2836), §12.2 on p. 58 (line 2912), Definition 12.2 and §12.3 on p. 59
  (lines 2963, 2972), §12.4 on p. 61 (line 3056), and Remark 12.3 on p. 61 (line 3045).

## Sources and requests

- OAI26TCD and OAI26lib are the family's keys, fetched with licence class author-page and status
  certified (paper.pdf and HermitianEndpoint/Proof.lean at commit 25d68c0).
- No other text is needed. No `needs-references.toml` was written.

## Checks run

- `lanes.target.triage_problems` on target.md: none.
- `parse_triage`: part-ii, the name and the base as above.
- `board.file_problems` on the three deliverables: none.
- `gates.manifest_text_problems` on sources.toml: none.

## Untrusted text

No instruction was found in the filing, the issues, the pull-request texts or the fetched files.
