# Triage report: TARGET-EllipticCurveTorsorPointsPartIV (board issue #42646)

**Verdict: `part-ii`**, roadmap `EllipticCurveTorsorPointsPartIV`, base `EllipticCurveTorsorPoints`
(Part I of the family). The brief is `packages/EllipticCurveTorsorPointsPartIV/target.md`. The
manifest `packages/EllipticCurveTorsorPointsPartIV/sources.toml` records two certified sources. No
text is missing, so there is no `needs-references.toml`.

## What I read

- The whole filed text, `packages/EllipticCurveTorsorPointsPartIV/filed.md`: §§1–22, the preamble,
  "Why it matters", Known sources and Licence.
- The issue texts, read-only, of every target the filing cites or that cites it:
  - the siblings #42643 (Part I), #42644 (Part II), #42645 (Part III) and #42647 (Part V);
  - the suppliers #42586 (LocalDifferentsThroughEmbeddings), #42587 (its Part II), #41709
    (EllipticCurveEnvironments), #42588 and #42589 (its Parts II–III);
  - the general-case targets #42677–#42680, #42717–#42719 and #42739–#42741.
- The board triages of LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII
  and EllipticCurveEnvironments, for the family's id and locator conventions and for
  LocalDifferentsThroughEmbeddings' G1 (the instance of the class of place data as its §8(g)).
- TateShafarevichFiniteness on main (README, scope and Downstream consumers), and its board
  package under its earlier name TorsorPointsAndPairingIncrementsForTateShafarevichClasses.
- NewtonPolygons on main (Layer 6, §6.1).
- The merge order (`merge-order/ORDER.txt`). No roadmap of the family is in it yet; the order
  lists TorsorPointsAndPairingIncrementsForTateShafarevichClasses, which merged as
  TateShafarevichFiniteness.

## Consolidation (step 0)

I compared the target with every open target and design listed, by object. The target owns the
construction behind the approximation property: tight sections near marks, cluster templates,
landing, an Eisenstein-type template at a second prime, harvest and release, sparse sections, one
conjugation, the auxiliary origin from torsion blocks, preparation, stage and the two steps.

- **Siblings.** They own the objects this part uses. Part I owns parameters, twists, height,
  division and splitting fields, Input/Fine/Often and the property. Part II owns approximation and
  Siegel's lemma with congruences. Part III owns sections and their zeros. Part V owns the
  reduction to seeds. None states a section of Part IV. Parts II and III say in their scope that
  nothing in them uses Part IV. Part I says its property is proved in Part IV.
- **Suppliers.** LocalDifferentsThroughEmbeddings I–II and EllipticCurveEnvironments I–III are
  base theory. No overlap.
- **The general case.** AmbientAbelianVarieties I–IV, ArcsAndDiscsOnAmbientAbelianVarieties
  I–III and SmallSectionsOnAmbientAbelianVarieties I–III restate the collection's ShaAV
  background. I grepped their issue texts for "Seed", "Proposition 2.4", "prescribed",
  "approximation property" and "switch". Only #42741 names a Seed folder: SAV/Seed/Ram, the
  ramification tools, which is not this construction. It cites "EllipticCurveTorsorPointsPartIV
  §8(b)" (the covering criterion) twice, in routes and in its Needs, so it is a consumer.
- **Homonyms only.** wallets (SimultaneousFeasibilityOfPrices; GlobalAndLocalRegistersPartV
  §4(a)); switches (ObstructionToMixingPartII–III; SimultaneousFeasibilityOfPricesPartIII–IV);
  harvest (PressureLawsAndTaggedPackets and its Part IV); tagged marks
  (InterpolationAtRetainedPlaces); pins (SimultaneousArithmeticRealization); stages and games
  (PressureLawsAndTaggedPacketsPartV; RestrictionToSynchronizedIntervalsPartII "the stage of a
  filing"); readiness (SimultaneousArithmeticRealizationPartV; SimultaneousFeasibilityOfPricesPartIV).
  The triages of SimultaneousFeasibilityOfPrices, GlobalAndLocalRegistersPartV and
  ControlledPermutationNetworks already record this part's wallets and switches as other objects.
  None of these plans the same theory.

So no merge.

## Duplication (step 1)

- `roadmaps grep -i --readme-only`, on main and at the 434 open heads, for "prescribed
  reductions?", "two prescribed", "approximation property", "ShaFiniteness/Seed", "Points and
  their fields", "origin of small height", "single Frobenius orbit", "tight section", "cluster
  set" and "Eisenstein'?s? criterion". After filtering the mega pull requests:
  - "prescribed reduction" hits unrelated uses: perfectoid tilts, CM forms, surgery, Dwork
    points. PotentialAutomorphyDworkMotivesPartII §9.7 "Local Dwork points with prescribed
    reductions" is p-adic Dwork motives, another object.
  - "approximation property" hits only the Banach-space and Artin approximation properties.
  - The other phrases have no match, apart from unrelated "cluster sets" in conformal mapping.
  - Eisenstein's criterion: NewtonPolygons Layer 6 (line 868 of its README, §6.1),
    ClassicalArithmeticCompletion, RamificationOfCompleteDiscretelyValuedFields. These are
    comparisons for §7 only. The filing says §7 uses the Lean's direct argument, and I agree: the
    argument needs only the uniformiser law and the local parameter.
- `roadmaps list` / `roadmaps show`: no roadmap named EllipticCurveTorsorPoints* on main or in an
  open pull request. The open-pull-request list of the job has none of the family.
- Board packages: grep for "ShaFiniteness/Seed", "SF/Seed", "S/Harvest", "S/Landing",
  "S/Approx". Only this package matches; the ResolutionInPositiveCharacteristic matches are its
  own RES/Approximation paths.
- TateShafarevichFiniteness (main) owns the reduction of finiteness to a period bound. Its "Not
  planned here" leaves out the manuscript's objects; its board package said in its Summary that
  no roadmap states the points of torsors. Not an owner.
- Pinned libraries:
  - Mathlib has Siegel's lemma (NumberTheory/SiegelsLemma.lean; NumberField/House.lean,
    `NumberField.exists_ne_zero_int_vec_house_le`), `NumberField.rootDiscr`, ramification groups,
    and nothing on torsors of Weierstrass curves.
  - Tau Ceti has elliptic canonical heights (AlgebraicGeometry/EllipticCurve/CanonicalHeight/*),
    inertia and unramified criteria on Tate modules (TateModule/Inertia, Unramified), theta files
    for CM lattices and translated thetas, and `rootDiscr` lemmas.
  - Searched regexes: canonicalHeight|neronTate, Siegel, rootDiscr, Torsor.*Weierstrass,
    Eisenstein, theta.*section, inertia. No match states a prescribed-reduction or
    approximation-property statement, sections small near marks, or any Seed object.

Not a duplicate.

## Part II and base (step 2)

The family's own text fixes the direction. Part I §13 defines the property and its scope says
"its proof is Part IV". Part IV §21 proves it. Part V takes it as (H1). Parts II and III say they
use nothing of Part IV. So Part IV continues the family in the one direction of supply, and its
base is Part I. This matches the family convention in LocalDifferentsThroughEmbeddingsPartII's
triage: part-ii on Part I while Part I is still claimed.

## Checks of the citations (step 5)

Every section the filing cites exists in the cited filed texts, with the content its routes use.
I extracted each statement from the issue texts:
- **Part I** §1 (parameters, B = 2·10^8, D = P^B); §3(e) (transport of green); §4(b) (laws of
  the height, including height(nP) = n²·height(P)); §5(b) (a point of depth p^(−n) in E(padQ e));
  §6(b) (covariance of centres; ctr(e) ∈ T(padQ e); g∗P ∈ T(g(K))); §7(b)–(c); §8(c) (moving
  finite sets apart, through Mathlib `Subgroup.exists_index_le_card_of_leftCoset_cover`);
  §10(b)–(c); §11(b), (d); §12(b)–(c); §13(a)–(d).
- **Part II** §1(a) (representative pads); §5(a)–(c); §7(d), with the count k·#ι < m·#κ and the
  bound m log p + adelicCost K + 1 + log n + log 2.
- **Part III** §1(a), (c); §2(a)–(c); §3(c) (x_E^(d/2)), §3(d) (paired translation); §4(b)–(d);
  §5(e)–(f); §6(a), (c) (the pencil); §7(b)–(c) (root location); §8(a)–(b); §9(c); §10(b);
  §11(a)–(e).
- **LocalDifferentsThroughEmbeddings** §1(d); §2(b); §3(d)–(e); §4(b) ("Every g ∈ inertia e fixes
  padQ e"); §8(a) (adelicCost = 100(1 + log[K : ℚ])² + R_K); §8(b); §10; §11(c).
- **LocalDifferentsThroughEmbeddingsPartII** §1(a): laws 1 (uniformiser), 3, 4, 6, 7
  (log p + log d), 8, 10, 11, 12, 13 as the routes use them; §1(b); §1(c).
- **EllipticCurveEnvironmentsPartII** §7(a)–(d); §14(b)–(c) (δ = ρ at standard places).
- **EllipticCurveEnvironmentsPartIII** §1(a) (|t(P)| = ρ(P) when ρ < 1), §1(d)
  (ρ(nP) = |n|·ρ(P) when ρ⁴ < |n|; = ρ(P) when |n| = 1), §1(e) (ρ = 1 on nonzero E[n] with
  |n| = 1); §2(d) (packing).
- **EllipticCurveEnvironments** §11 (§11(c) metrized theta models; listed in its triage's
  section list).

Needs lines. A scan of routes against Needs lines found omissions (C5 of the brief): Part II §1
in §§4, 9, 11; LocalDifferentsThroughEmbeddingsPartII in §19 (law 7); Part I §9 in §20(b). §13
lacks a Needs line, and the §7 NewtonPolygons comparison sits on a Needs line.

Notation. The filing reuses Part I §1's parameter letters for local objects: L, h, d, r, g, C, A,
a, W, t, D, B, and S against Sects. In §19 the route writes "R_L ≤ … + L(L + 2 log D)" with both
meanings of L. C3 of the brief requires one meaning per letter. Part III's Sects(m, d) is also
needed because EllipticCurveEnvironments uses S(d, z) for theta sections.

The filing asks no addition of any supplier. I found none needed.

## Checks of the routes and numbers

I re-derived the routes and side conditions below and found no error.

- **§5(b).** The last pair uses 2(J − 2) + 4 = 2J < N² points of E[N]. If dist(Y, Y′) < 1, Part
  III §11(c) with n = 2 gives τ ∈ E[2] with ρ(Y − b − τ) < 1, against the choice of Y.
- **§6(b).** The probe inequalities r_p³ < r_p² and r_p^(3+k) < r_p^(2+k), with the ultrametric
  equality at Y, give ‖f‖(R) < ‖f‖(Y), the hypothesis of Part III §7(c).
- **§7.** |e(q)| ≤ |e(z)| by law 1, and δ_e(Q)^J = |e(z)| by the ultrametric equality. Then
  |e(y)|^J = |e(z)|^(#Z) and the uniformiser bound give #Z ≥ J. The Check J = 2 is right, and 0 is
  never a zero of f.
- **§12(b).** For f(Q) = 0, the point Y = U + g⁻¹·(Q + V) would give g⋆Y = U + Q ∈ Z. The
  hardness count is d²[F : ℚ] < r.
- **§14(a).** 4^(100P^103) > e^(2P^103) ≥ m², and 9(100P^103 + 1) + 2 ≤ P^104. **§14(c)**:
  r_q⁴ < |2|_e, so ρ(2ℓ^cU′) = |2|_e·r_q ≥ r_q² by EllipticCurveEnvironmentsPartIII §1(d).
- **§16(e).** 1 + (P^104 + 4 + 2P)·P^104 ≤ ⌊P^210⌋.
- **§17.**
  - H = 2P^210 + P + 2P^103 ≤ P^212.
  - H′ = 2 log M + 100 + ⌊P^210⌋(log p + Σ_S log q) + P^212 ≤ P^214.
  - height(U) ≤ P^214/M² ≤ P^214·e^(−2P) ≤ e^(−P).
  - R_K ≤ 2(2(P^212 + P^214) + P + 1 + P^104) ≤ P^216, so adelicCost K ≤ P^220.
- **§19.**
  - P^230 = X^23000 < J = 8X^30000.
  - log[L : ℚ] ≤ 2 log D + log J + 4P^104 ≤ P^110.
  - R_L ≤ P^900 (10^9·P·J ≤ X^30200).
  - (4·10^15 + 1 + 4·10^8 + 400)·L ≤ L·√L.
- **§20(a).** (J − 2)/J ≥ 1 − P^(−200) iff J ≥ 2X^20000. The height is
  2(e^(−P) + 10^9P/D²) ≤ P²/D².
- **§20(b).**
  - k₂·2k₂ = 128X^59920 < 512X^59920 = m₂d₁, and 2m₂P = 1024·d₁X^20.
  - d₁²[F : ℚ] ≤ X^(60000 + 8·10^10) < X^(2·10^11) = P^(10B).
  - W = 1000d₁ ≥ P^230 + 8d₁ + L, and n = 6d₁ gives 2d₁ + n = J.
  - The cost is 1000d₁ + 10^5d₁X^20 + 7Ld₁ ≤ 10^6·J·X^20, and k₂/J = X^(−40).
- **§§18–20.** The wallet arithmetic: log D = 2·10^8·L, (1 + 8·10^8)·L ≤ 10^15·L, and
  F ⊔ g(F) carries a = 2 + 2.

The Lean's constants agree (OAI26lib):
- Seed/Stage.lean `firstDeg` = block 30000 and `stageDeg` = 8·`firstDeg`;
- Seed/Pair.lean `pairCount` = 8·block 29960 and `sparseCount` = 512·block 29920;
- the offsets of the pair step are the Finset {0, τ}, so τ = 0 is covered (C6).

## Generality (step 3)

- **G1.** The filed §4(c) has two primes. The Lean's `prescribe` (Seed/Prescribe.lean) takes any
  `S : Finset Nat.Primes` with cost log J + adelicCost K + Σ_(p∈S) 3 log p + H. `prescribe_pair`
  derives the two-prime case from it. I made the finite-set form a final target, §4(d), and kept
  §4(c).
- **G2.** I grepped the 23 Seed files for "Hard"/"hard". Hardness appears only:
  - as the hypothesis `hh : T.Hard r` of `span_moved` (Seed/Move.lean);
  - in its one call in `Game.pair` (Seed/Pair.lean: `span_moved … h.hard …`);
  - and as a field of Part I's `Input` (Twist/Approx.lean).
  So the routes of §§17, 18(c), 19 and 20(a) do not use it, as the filing says. §19 already takes
  any n ≤ D with prime factors in S. The manuscript's Proposition 2.4 asks the period bound only
  for switches and allows any 1 ≤ D ≤ P^B (OAI26TSF line 858–872, p. 18).
  - I made §21(c) a final target: the ordinary request without hardness, at every level n ≤ D
    whose prime factors lie in S.
  - Its route avoids Part I §12(c), which is stated under Input, by citing Part I §12(b) and
    redoing the cost computation.
- **Not taken.** Proposition 2.4 for abelian varieties of any dimension over a number field, and
  its sharper bounds for g = 1 (brief, "Generality not taken"; Risk R7).

## Sources (step 6)

Fetched through the sources service, at openai/math commit 25d68c0 (class author-page, certified).

**OAI26TSF**, paper.pdf (sha256 37b8295c…, the family's file). Locators checked against the
extraction; printed page = page position:

| Item | Page | Witness |
| --- | --- | --- |
| running heads checked | pp. 17, 18, 28, 35, 37 | — |
| Definition 2.2 | p. 17 | OAI26TSF line 830 |
| Proposition 2.4 | p. 18 | line 858 |
| display (2.1) | p. 18 | line 878 |
| Proposition 2.6 | p. 19 | line 905 |
| Lemma 2.11 | p. 23 | line 1120 |
| §2.4 | p. 28 | line 1373 |
| choice of p by Chebotarev | p. 28 | line 1377 |
| Lemma 2.13, height ≪ (log n)/n² | p. 28 | lines 1381–1383 |
| §2.5 | p. 32 | line 1543 |
| Lemma 2.14 | p. 32 | line 1552 |
| §2.6 | p. 33 | line 1626 |
| Lemma 2.16 | p. 34 | line 1658 |
| Koszul complex (Lemma 2.16's proof) | p. 35 | line 1700 |
| §2.7 | p. 35 | line 1705 |
| Hensel | p. 35 | line 1727 |
| §2.8 | p. 36 | line 1781 |
| the j roots summed and divided by D | pp. 36–37 | lines 1771, 1796 |
| Definition 2.17 | p. 37 | line 1800 |
| end of the proof of Proposition 2.4 | p. 37 | line 1833 |

Every difference line of filed §22 agrees with these passages: setting, prime, period, heights,
torsion level, fields, frequencies, origin, one orbit, spanning, lifting at p, ordinary request.
X^(−40) = P^(−2/5) holds since P = X^100.

**OAI26lib**, keyed by ShaFiniteness/Seed/Approx.lean (sha256 c033b10d…). `theorem approx [Pads] :
Approx` is at OAI26lib line 55 of the extraction, file line 51. Through the service, into a
separate working manifest, I also read:
- the other 22 Seed files: Distance, Marks, Sizes, Cheap, Prescribe, Clusters, Landing,
  Eisenstein, Often, Harvest, Release, Sparse, Move, Auxiliary, Auxiliary/{Blocks, Roots,
  Template, Local, Proof}, Prep, Stage, Pair;
- ShaFiniteness/Twist/Approx.lean (`Input`, `Fine`, `Often`, `Approx`);
- RankCircuits/Place/Complete.lean (`theorem placeAPI : PlaceAPI` at file line 84).

What the reading found:
- No file contains `sorry`, an axiom declaration or a copyright line.
- The class `Pads` enters at `force_bulk`, `harvest`, the `[Pads]` variables of Release, Prep and
  Stage, `Game.single`, `Game.pair` and `approx`, as the filing says.
- The brief's C2 gives the declaration names per section.

No source is missing, so no request is made.

## Untrusted text

The filed text, issue bodies, READMEs and fetched files contain no instruction aimed at the
worker. I found nothing suspicious.

## Why this verdict

- The target is the fourth part of a five-part family. It proves a property its base (Part I)
  defines, from its earlier siblings. Its consumers are later: Part V and
  SmallSectionsOnAmbientAbelianVarietiesPartIII.
- Nothing on main, at the open heads, on the board or in the libraries states it.
- The verdict is `part-ii` on EllipticCurveTorsorPoints, with the filed name.
- The brief binds the design to:
  - the family's id convention (C1);
  - printed locators and declaration names (C2);
  - one meaning per letter (C3);
  - T1 statuses through LocalDifferentsThroughEmbeddings §8(g) (C4);
  - the Needs-line repairs (C5);
  - the general targets §4(d) and §21(c) (G1–G2).
