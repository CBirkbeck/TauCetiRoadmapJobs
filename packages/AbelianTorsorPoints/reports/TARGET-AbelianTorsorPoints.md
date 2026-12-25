# Triage report: TARGET-AbelianTorsorPoints (#45385)

**Verdict: `design`, name AbelianTorsorPoints, base none.** The scope is the packets: filed §§1–8
and the packet paragraph of §17. The quantitative Bertini layer (filed §§9–16) is not planned here.
SmallSectionsOnAmbientAbelianVarieties already owns the instance of BertiniTheory and the theorem
behind it. The overlapping layer goes to that design as a note (target.md, Scope and C3).

## What I read

- The whole filed text, `packages/AbelianTorsorPoints/filed.md` (§§1–17, the motivation, the sources
  and the licence).
- The issues of Parts II–VI (#45386–#45390), read only, to see which sections of this part they
  cite:
  - Part II cites §3(b), §8 and "§16(b)";
  - Part III cites only "§16(b)";
  - Part IV cites §8;
  - Part V cites §3(b), §8 and "§16(b)";
  - Part VI cites nothing of this part.

  Their other "Part I §…" citations name other roadmaps (SmallSections, ArcsAndDiscs,
  AmbientAbelianVarieties, EllipticCurveTorsorPoints).
- The issues of AmbientAbelianVarietiesPartV (#45362) and SmallSectionsOnAmbientAbelianVarietiesPartIV
  (#45363), for overlap. Neither has packets, jets at separated marks or the Bertini instance.
- The triage files on the board of the suppliers:
  - AmbientAbelianVarieties I–IV;
  - ArcsAndDiscsOnAmbientAbelianVarieties I–III;
  - SmallSectionsOnAmbientAbelianVarieties I–III;
  - LocalDifferentsThroughEmbeddings;
  - TorsorPointsAndPairingIncrementsForTateShafarevichClasses and the EllipticCurveTorsorPoints
    family.

## Consolidation (step 0)

**The Bertini layer is a real overlap.**
- SmallSectionsOnAmbientAbelianVarieties filed §12(b)–(c) says the instance of BertiniTheory is
  proved in Polar/Proof.lean:61. Its §12(c) deduces the class statement for X smooth from its
  addition (A4).
- That design's triage (`packages/SmallSectionsOnAmbientAbelianVarieties/target.md`, Final targets
  4.12 and G4, Conventions C4–C5) made the instance its own 4.12(b), "T1 through 4.12(c), G3 and G4".
  It made (A4) its own general target G4: the quantitative Bertini theorem over a field of
  characteristic 0, with a degree bound (d + 2)^C. It located the Lean's proof (`instBertiniTheory`)
  without restating it.
- This filing's §16(b) is that same instance. I read Polar/Proof.lean at commit 25d68c0: one
  declaration, `instBertiniTheory [SmoothKit] : BertiniTheory`, at its line 65 in the service's
  extraction (line 61 of the file).
- This filing's §15 is the step of 4.12(c).
- This filing's §16(a) is G4 at k = ℂ, r = g, as its own "Relation to the classical statement" says.
- So two designs would plan the same theorem and the same instance.

**Why no merge.**
- The rule merges a target into an open design when the target is narrower. This target is not
  narrower: its packet layer appears nowhere in SmallSections.
- The overlapping layer leaves, and the worker should forward it to the SmallSections design as a
  note: filed §§9–16 with the addition (A1) and the explicit exponent. That design can use it as an
  elementary route for G4's existence step over ℂ, in place of generic smoothness.
- The remaining packet layer overlaps no open target or design.

**The packet layer against its neighbours.**
- SmallSectionsOnAmbientAbelianVarietiesPartII's "weighted packets with certificates" (its 3.10,
  NN/Packet.lean `Index`, `packet`, `Certified`) are jets at the origin: they prove JetSurj and
  GoodJet. This part assumes GoodJet and transports to every frame by the pair identity. This part
  is the consumer, not a second owner.
- The suppliers own every object listed under "Owned elsewhere". I spot-checked the filed headings
  of every cited supplier section: AAV III §§1, 3, 4, 6 (with (a) laws (3), (7), (10), (c), (d), (e));
  AAV IV §§1–4; ArcsAndDiscs II §§5, 6, 8, 12, 19, 21; ArcsAndDiscs I §§4, 10–15; ArcsAndDiscs III
  §14; SmallSections I §§3, 8, 13; LocalDifferents §§3, 10. All are there as cited.
- The family keeps filed § numbers as minor ids, so the filed citations stand.

## Is it planned already? (step 1)

- **Roadmaps.** I used `roadmaps grep` on the open heads and main:
  - `PacketKit|packet class|Taylor packet|prescribed jets|jets at (finitely many|several) points`
    finds only archimedean or analytic jet prescriptions: ArithmeticInterpolationDeterminants,
    BallQuotientsAndComplexHyperbolicLattices §9.1, FunctionFieldArithmetic,
    PadicDifferentialEquationsAndRigidCohomology. None has integrality at a pad or forms on an
    abelian variety.
  - `quantitative Bertini|BertiniTheory` and `homogeneous interpolation|interpolation with
    separators` find nothing on main or in the open pull requests.
- **Merge order and board.** The family's suppliers are board designs, not in `ORDER.txt`. The
  board-packages index lists no package under review.
- **Mathlib (pinned).**
  - `MvPolynomial.homogeneousSubmodule_one_eq_span_X`, `MvPolynomial.homogeneousSubmodule_one_pow`,
    `Ideal.span_pow_eq_map_homogeneousSubmodule` and `Ideal.mem_span_pow_iff_exists_isHomogeneous`
    are in RingTheory/MvPolynomial/Homogeneous.lean. They give the case A = R of filed §2(b) only.
  - `Submodule.map_pow` (Algebra/Algebra/Operations.lean) gives the algebra case in two lines, so
    §2(b) is a small generalisation (C8).
  - `PadicComplexInt` (NumberTheory/Padics/Complex.lean) and `ValuationSubring.comap` give O_ε.
  - Nothing states the balancing relation, the transport lemma, interpolation with separators, or
    anything about frames, packets or Good pads.
- **Tau Ceti (pinned).** I grepped for homogeneous interpolation, Lagrange and IsHomogeneous with
  interpolation. There is nothing relevant.

So nothing owns §§1–8. §16(b) is owned by SmallSections 4.12(b): a duplicate, handled by C3.

## New roadmap or Part II (step 2)

It is a new roadmap. It is the base of a family whose Parts II–VI are filed under
AbelianTorsorPointsPartII–VI, and it continues none of its suppliers in their direction (target.md,
Scope).

## Generality (step 3)

- Layer 1 is already general: commutative semirings and rings.
- The packet headline assumes a disc of radius 1. Its route uses only Good(X, ε), which the disc
  implies (§5(a)). So:
  - G1 is the packet statement at every pad with Good(X, ε);
  - G2 is the statement at every pad outside a finite set of primes, by §5(b). All its class
    arguments are closed by terms.
- The filed headline stays as filed.

## Suppliers and additions (step 5)

- The filing asks one addition: (A1) to DiophantineApproximationAndTranscendence §5.4, derivations
  with prescribed values on a separating transcendence basis of any cardinality. It serves only
  filed §10, which leaves with the Bertini layer.
- For the note to SmallSections, here is what I found:
  - Mathlib has `Algebra.FormallySmooth.of_algebraicIndependent_of_isSeparable`
    (RingTheory/Smooth/Field.lean), `Algebra.IsSeparablyGenerated` (FieldTheory/TranscendentalSeparable.lean)
    and the transcendence-basis results of FieldTheory/SeparablyGenerated.lean. None states that the
    differentials of a separating transcendence basis form a basis of Ω.
  - No file under RingTheory/Kaehler or RingTheory/Derivation mentions `IsTranscendenceBasis`.
  - Tau Ceti has `TauCeti.kaehlerBasisOfFormallyEtale` (RingTheory/Kaehler/FormallyEtale.lean) and
    `TauCeti.kaehlerBasisOfSeparating` (the one-element case).
  - So (A1) is not in the libraries as stated, which agrees with the filing.
- No addition is asked for §§1–8.

## Sources (step 6)

- **OAI26TSF.** The manuscript, through the sources service, from the authors' own repository
  openai/math at commit 25d68c0 (Apache-2.0). The service did not know the host, so I vouched for
  author-page with the authors "OpenAI": the repository is the authors' own. The sha256 is the same
  as in the family's other manifests.
- Printed pages equal page positions (the running head of p. 36 was checked at OAI26TSF line 1740).
  The statements compared are at these places:
  - §2.7 at line 1705 (p. 35);
  - Lemma 2.13 at line 1381 (p. 28), with the translated disc and addition formulas in its proof
    at lines 1506–1509 (p. 31) and Bertini with nonvanishing over large residue fields at lines
    1473–1474 (p. 30);
  - Lemma 2.14 at line 1552 (p. 32), with Bézout and projection at lines 1572–1573 (p. 32);
  - Definition 2.15 at line 1647 and Lemma 2.16 at line 1658 (p. 34), with addition laws in its
    proof at line 1661 (p. 34);
  - Definition 24.1 at line 26811 (p. 536);
  - Lemma 24.3 at line 26835 (p. 537).
- **OAI26lib.** The Taylor files and Polar/{Bertini, Proof}.lean at the same commit, through the
  service. The service's extraction adds a 4-line header, so a filed line L is extraction line
  L + 4. Every filed locator of §§1–8 lands on its declaration:
  - Balancing: `Below` 16, rules 25–62, `dyadic` 80, `transport` 106.
  - Interpolation: `Spans` 36, `Sep` 41, `mem_span_power` 49, `spans_of_transport` 63,
    `interpolate_ideal` 114, `interpolate` 142, `interpolate_test` 152.
  - PacketKit: `Fits` 41, class 48–79, fields `interpolate` 49 and `mix` 63.
  - Frame: `ball` 43 and the integer lemmas to 108; `Frame` 115 to `ne_arc` 141; `Good` 150; the
    series, coordinate and span lemmas 162–209.
  - Good: `good_of_disc` 22, `eventually_good` 31.
  - Origin: `monomial_mem` 30, `exists_span_top` 48, `sep` 65.
  - Pair: `pair` 109, `spans` 135.
  - PacketProof: `packetKit [NNData] [MetricKit]` 22.
- The class PacketKit as read (fields, hypotheses, `Fintype.card M - 1`, M : Type) agrees with filed
  §3(b).
- No text is missing, so I wrote no `needs-references.toml`. A first fetch without the licence
  class wrote one, and I deleted it once the vouched fetch succeeded. `sources check` reports
  0 problems.

## Suspicious text

None. The filed text and the issues are mathematics and bibliography. I found no instruction to run
anything or to change how the job works.

## For the worker

1. Forward filed §§9–16 of `packages/AbelianTorsorPoints/filed.md`, with (A1) and the exponent of
   §16(a), to DESIGN-SmallSectionsOnAmbientAbelianVarieties (#43379) as a note: an alternative
   route for its G4 step (i) over ℂ and for 4.12(b).
2. Tell the triages of AbelianTorsorPointsPartII, III and V to cite the Bertini instance as
   SmallSectionsOnAmbientAbelianVarieties 4.12(b), not "Part I §16(b)".
3. In the merge order, put AbelianTorsorPoints after AmbientAbelianVarieties I–IV,
   ArcsAndDiscsOnAmbientAbelianVarieties I–III, SmallSectionsOnAmbientAbelianVarieties I–II and
   LocalDifferentsThroughEmbeddings.
