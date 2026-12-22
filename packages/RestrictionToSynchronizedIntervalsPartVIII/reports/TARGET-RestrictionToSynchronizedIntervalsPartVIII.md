# Triage report: TARGET-RestrictionToSynchronizedIntervalsPartVIII (board issue #42334)

**Verdict: `part-ii`**, Base RestrictionToSynchronizedIntervals, name RestrictionToSynchronizedIntervalsPartVIII
(as suggested). Brief: `packages/RestrictionToSynchronizedIntervalsPartVIII/target.md`.

## Summary

- **No merge, not a duplicate.** The target restates 33 files of the collection's formal library
  that no other filing restates. These are the `Shuttle` folder, most of `Desk`, `Ambient/Pool`,
  seven `Arrow` files and `Production`.
- **Part II on the family's Part I**, like Parts II–VII. It is the last link of the family and of
  the collection's chain.
- **One binding correction, C3.** The filed §21 would assert P(1/2), which is equivalent to the
  Riemann hypothesis, with only the rendering contract as hypothesis. Three briefs of the collection
  forbid that composition. §21 keeps PrismAPI and WAPI as hypotheses.
- **One addition, A1**, to PotentialGamesAndPriceOfAnarchy (main). It is not stated anywhere, and
  is written at the generality of exact potential games (G1).
- **Four filed clauses are citations of supplier clauses (C4).** Each was found by reading the
  supplier's filed text.
- **Checks.** Every one of the roughly 90 filed locators matches its declaration, and the
  hand-checked routes hold. The three sources are certified.

## Searches

### Board (consolidation)

I read the briefs of all seven siblings (`packages/RestrictionToSynchronizedIntervals*/target.md`):
Part I is `design`, Parts II–VII are `part-ii`. I also read the briefs and filed texts of every
supplier the filing names: HLC I–III, V, VI; RSS I–III; GLR I, V; IRP I–III, V; VFR I–III; EGF I,
VI; SAR I, V; OTM I–III; SEN II; SNM; PL I, III, XII; ATPF X; VOF. I compared them with the target
by object and by library file.

- **Library files.** `grep` over every `filed.md` and `target.md` on the board found:
  - `Shuttle/` only in this filing and in the homonym notes of Parts II, IV and VI;
  - `Arrow/{Activate, Jam, AtHome, Little, Keeps, Session, SetList}` only here. IRP III's brief
    line 68 assigns them to this part. IRP II owns the other `Arrow` files (`Raw`, `Refrain`,
    `Stencil`);
  - the `Desk` files of the Source lines only here. Part I owns `Desk/{Luxury, Album}` (located
    `Premium`) and Part II owns `Desk/{Result, History, Concert, Score}`;
  - `Production.lean` named in prose by GLR IV, HLC II, IRP I–V, OTM I and III, PL III and X, SAR I
    and V, RSS VI and RankAndOrderOfVanishingForRationalEllipticCurves. Each calls it the collection's assembly and states it nowhere. IRP V's
    brief, its G3 at lines 73 and 199, assigns it to this §21.
- **Objects.**
  - *Cables.* IRP III §21's cables (`Ga/Cable`: paths, sockets, spools) and ObstructionToMixingPartII's
    are other objects. The word is a homonym.
  - *Shuttles.* Part V's brief (its lines 56–58 and 221–222) records shuttle send and knots as
    homonyms of its Sends and knots, and Part I's portals as other objects.
  - *Requests.* VFR II's brief, its C1 and Final targets 1, defines requests, Valid, setups,
    Answer and the flux theorem, and proves the flux theorem only in VFR III §18. It builds no
    request for a plate system. This part is a consumer.
  - *Chutes.* GLR I §15 (filed) defines zooms, fold, spread, chutes and drop with their laws, and
    nothing about arrows carried along a chute.
- **Prior decisions read and followed.**
  - SAR's G8 (its brief lines 281–290): no unconditional P(1/2).
  - PL-XII's G3 and R4: no unconditional corollary; P(1/2) is RH.
  - IRP V's G3: Delivered stays under its hypotheses, and the composition belongs to this §21.
  - Part VII's C1–C8: id scheme, locators and constants.

### Main and open pull requests

`roadmaps grep` was run four times, case-sensitively unless stated:
- `\bArranges\b|RebaseDone|rebase_done|EllipticRank/Production|Desk/Finale|RestrictionToSynchronized|Desk/Result|Desk/Premium`
  matches nothing on main or in any open roadmap pull request.
- `EllipticRank|shuttle|Shuttle|\brelay\b|\bchute\b|\broost\b|playhouse|showpiece` matches only
  three kinds of hit:
  - NetworkCodingAndMulticast and ArithmeticTensorPricesPartII, where "relay" is a homonym;
  - RankAndOrderOfVanishing (#7620), which locates `EllipticRank/Main.lean` (`arithmetic`) for its
    5.3. That section takes the arithmetic joint statement as a hypothesis and restates neither
    Arranges nor `production`;
  - MetricUltraproductsOfNormedRings, which cites another `EllipticRank` folder.
- `improvement path|ε-improvement|approximate finite improvement|bounded potential|ε-equilibri|approximate (pure )?(Nash )?equilibri`
  (case-insensitive) finds ApproximateNashEquilibria (#7627), which is about mixed equilibria of
  bimatrix games, and unrelated "bounded potential" hits in spectral theory. Neither is A1.

`roadmaps show RankAndOrderOfVanishing` confirms that its 4.1 has the clauses (a) P(σ), (b) from
`RiemannHypothesis` and (c) P(1/2) through GeneralizedRiemannHypothesisFromWindowBounds §5.2.

### Libraries

- **Mathlib.** `grep` for potential games, improvement steps and Nash found nothing relevant. The
  hits were the word "improvement" in topology files. `sup_inf_assoc_of_le`
  (`Order/ModularLattice.lean`) and `pow_lt_pow_right₀` (`Algebra/Order/GroupWithZero/Basic.lean`)
  exist, for R2.
- **Tau Ceti.** `TauCeti/GameTheory/PureNash.lean` has `IsPureNashEquilibrium` (exact equilibria,
  utility form, strategy subsets) and nothing on potentials or approximate improvement. Neither
  library has length categories, chutes, plates or requests.
- **PotentialGamesAndPriceOfAnarchy (main).** I read the README's Layer 1 (1.1–1.3), its
  Conventions and its `Suggested.lean` declaration list. §1.2 states the finite improvement
  property and pure equilibria for finite strategy sets only. Nothing is approximate, and Monderer
  and Shapley 1996 is attributed without a locator.

## Why `part-ii`

- The family is filed as eight parts. Part I has the verdict `design`, and every other part was
  triaged `part-ii` on it.
- This part continues the family in its direction. It applies Parts I–IV and VII, with the flux
  theorem, to the plate systems of a premiered showpiece, and assembles the headlines.
- Part I is a real supplier here, through §§12, 13(c)–(d), 15–18. The filed name fits.

## Ownership decisions

- **C3, §21 under PrismAPI and WAPI.** `production` (OAI26lib, `Production.lean`, file lines 27–44)
  proves `PNT.Effective ∧ Desk.Arranges` from `Desk.Luxury` alone, using `prismAPI` and
  `Spectrum.wapi_of_prism` at its first two lines. The filed Deep-terms paragraph says that P and
  Uniform(K0) come from the same step of SAR I §17(c).
  - SAR's G8 forbids any section to state this composition. PL-XII's G3 forbids an unconditional
    corollary because it would assert the Riemann hypothesis. IRP V's G3 refuses Delivered without
    its six hypotheses for the same reason, and names this §21 as the place of the composition.
  - Stating the filed §21 would make this part the one place in the collection that asserts RH as
    "proved", resting on a machine-written library that claims no build verification.
  - So §21 keeps PrismAPI and WAPI as hypotheses. Everything else the route composes stays,
    unconditional or under those two. P(1/2) then appears only as a conclusion under PrismAPI and
    WAPI, as in SAR §17(c).
  - Arranges alone does not imply P(1/2). But its route passes through Uniform(K0), from the same
    step of SAR I §17(c). IRP V draws the line there, and so does this brief.
- **A1 to PotentialGamesAndPriceOfAnarchy.** The library's `market` (OAI26lib, `Desk/Order.lean`,
  file line 135, private) is exactly the filed (ii) in the Lean's form: one type B, a predicate
  `ok` with `ok zero`, n coordinates, and a score s raised rather than a potential lowered. Its proof
  is the filed greedy construction: at stage k, the coordinates from k on are zero and
  s ≥ −L + kδ. That gives the contradiction nδ ≤ 2L.
  - The route uses only that a large drop of a player's cost is a large drop of Φ, so the general
    form is "every game with a bounded exact potential" (G1).
  - §1.2 of PGPoA assumes finite strategy sets and A1 does not, so it is placed in a new 1.4.
  - It is cited by title until it lands (the board's practice for open additions).
- **C4, citations instead of new statements.**
  - §1(b) is RSS I §13(c) (filed: "w(f(U)) = w(U) when an arrow g has g∘f = id").
  - §3(a)'s isomorphisms are EGF I §1(d) (filed: "(X × Y)^I ≅ X^I × Y^I; … (X^I)^J ≅ (X^J)^I"),
    with spellings by VFR I §3 (eval, single, Π, blocks).
  - §7 is the residue place of VOF §4(d). Its filed last sentence makes the image of a smaller
    convex ring a convex ring of the residue field, with residue field k_Δ′ as ordered fields. VOF
    §3(d) gives the monotone residue order. Carry(x, a) is "x in that ring with residue a".
  - §14(c)'s kernel bound is IRP III §4(c) (filed: "dim ker pullback(k) ≤ dim ker α(k)").
- **C5, the link calculus.** IRP III §4(a)–(b) (filed) states composition, products, pairings into
  a power and the consequences of links. §15(d)'s route also uses copairs, negatives, legal
  copowers, eval_i and inverses of bijections, which IRP III does not state. These are stated here
  at full generality.

## Checks

### Locators (library)

I fetched all 33 restated or located files through the sources service at commit 25d68c0, into a
scratch manifest. Only `Desk/Finale.lean` is keyed in the package manifest. A script matched every
"name :line" of the filed Source lines against the file, with the extraction's line equal to the
file line + 4. All of them matched:
- Shuttle: Cable 6, Send 4, Run 4, Fold 2, Relay 8;
- Desk: Roost 8, Connection 9, Pair 3, Charge 4, Order 11, Request 4, Threshold 9, Curtain 2,
  Box 4, Style 6, Hit 7, Ask 4, Redeem 7;
- Ambient/Pool 4; Arrow: AtHome 2, Little 2, Session 3, Activate 3.

I checked by hand:
- `Finale` file lines 18–19 (`RebaseDone`), 27, 35 and 42 (`at_roost`, `at_playhouse`,
  `arranges`); `Exit` line 13 (`rebase_done`);
- `Result` lines 16–19 (`Arranges`: ∃ k ≥ 10^12, ∀ filing z with z.K0 = std k, ∀ concert p, a
  dock with an album and a history); `Premium` line 8 (`luxury`, through `Low.solve`);
- `Main` lines 17–18 (`production Desk.luxury` feeding `Down.finish`); `Production` lines 27–44.

No `sorry`, no `axiom` declaration and no `native_decide` occurs in the 33 files. The filed routes
of §§19–20 are those of `Finale`: Premiere gives souvenirs and a roost; the setup, then the flux
theorem's (A) at the valid request, then a hit, then the roll, then `redeemed`.

### Locators (manuscripts)

- M2 (OAI26TSF), with printed pages equal to page positions (running heads read):
  - Definition 17.16 "Passing the tests on the tape", p. 472 (line 23569);
  - Theorem 17.17 "Synchronization", p. 472 (line 23584), whose (ii) is "Repetition and change of
    lane index" (line 23608);
  - Definition 18.1 "Mesh slots and their probability menu", p. 476 (line 23792);
  - Definition 18.2 "Normalized degree increment", p. 477 (line 23806);
  - Proposition 18.3 "Choice of the intervals", p. 477 (line 23822);
  - Theorem 18.5 "Simultaneous intervals", p. 484 (line 24156).

  The filed phrase for Definition 17.16, "negligible height and leakage at G", is its content: a
  passing cut has G-negligible height and leakages.
- M1 (OAI26BSD):
  - Theorem 3.65 "A common interval with matching", p. 88 (line 4317);
  - Theorem 3.75 "Optimization along increasing paths", p. 96 (line 4740);
  - Theorem 3.80 "Final restriction theorem", p. 102 (line 5046);
  - Theorem 3.82 "Restrictions and optimization in one system", p. 107 (line 5269).

### Routes checked by hand

- **§4(a).** log dg ≤ k/2 ≤ k·log 2 since log 2 > 1/2. The depth is at most 2(log|L|ₕ + log dg),
  which is at most 4k.
- **§4(c).** 32(depth + 1)·k·(n² + 1)³·ports² is EjS_18-moderate, because each factor is moderate at
  EjS_18 (n = Ej_18).
- **§7.** Each law is ideal arithmetic of the tiny elements within the moderate ones. For the order
  clause: x < y in R_H makes val y − val x positive and not H-tiny, so val a − val b ≤ a G-tiny
  amount. Transit holds because L ≤ G makes G-tiny elements L-tiny.
- **§8(c).** (Ej_12 − val res_H Ej_12)·val costCart_H is H-tiny (tiny times moderate), and H-tiny
  implies EjS_17-tiny.
- **§10(c).** With e = Qbits_K and Ej_j = 2^(e^(j+1)):
  - 2·Slack_580000000 + 1 ≤ 2^(e+2), since Slack_580000000 ≤ Q_K = 2^e;
  - x/Ej_15 ≤ 2^(e + 2 − e^16) < 2^(−n·e^14) = Ej_13^(−n);
  - |bid| ≤ 2^(e^13 + e + 2) ≤ 2^(e^14).
- **§10(d).** The gap 2·Ej_13² < Ej_14 is 1 + 2e^14 < e^15 for e ≥ 3. For the saturation step, RSS
  III §9(c) (filed) defines saturation with ≤ₐ at Ej_12, so the route's Ej_12-accuracy suffices.
  1/Ej_13 is Ej_12-tiny.
- **§11(c)–(d).** target ∈ [1/Ej_5, Ej_5] up to EjS_50-tiny errors. price(⊤) ≤ res(Ej_12)·(costCart
  − rate) ≤ res(Ej_12)·target/1000, using toll(⊤) ≥ 0, §8(a), §10(a) and (c).
- **§12(d).** max(x − y, 0) ≤ |(y − x) − g| + max(−g, 0). EjS_17-tiny and Ej_12-tiny both imply
  EjS_10-tiny.
- **§15(b).** width/Ej_20 ≤ Q_(5·10^8)/Ej_20 ≤ 2^(e − e^21) < Ej_8^(−n).
- **§16(a).** The modular law U′ ⊓ ((U ⊓ v) ⊔ L) = (U′ ⊓ v) ⊔ L for L ≤ U′ ≤ U.
- **A1.** (i) by telescoping. (ii) by the greedy visit, as in `market`. The extension to exact
  potentials follows from 1.1's definition.

No error was found.

## Citation census

Every supplier id the filing cites exists in that supplier's filed text. Where the supplier's brief
has a consumer list, it names this part with these ids:
- Part I: §§12(a), 12(c), 13(c)–(d), 15(a), 15(c), 16(a), 16(b), 16(d), 17, 18.
- Part II: §§8, 10–11, 11(a), 11(c), 12(b), 13, 14, 14(b), 15 (items 3–8).
- Part III: §§16, 18(c). Part IV: §§11(a)–(d), 12, 13, 14(a), 14(d), 15(a)–(c), 16(b).
- Part VII: §§21(e), 22(b), 24(d), 25.
- HLC I §§5, 12; HLC II §§1(b), 2(b), 6(a)–(b), 14(b)–(e); HLC III §§4–17; HLC V §§1(c), 2(d);
  HLC VI §14(a).
- RSS I §§6–7, 7(c), 13; RSS II §§1, 8, 13; RSS III §§3, 7, 9(a)–(d), 10, 12(c)–(e), 13(a)–(d).
- GLR I §15(b)–(c); GLR V §16(d).
- IRP I §21; IRP II §§1(a)–(c), 3(c), 8; IRP III §§2(b)–(c), 4(a)–(c), 6, 6(d), 10(a)–(c),
  11(b)–(f), 12; IRP V §27(c).
- VFR I §§3, 13; VFR III §18. EGF I §§8, 9, 9(c), 9(e), 14(e).
- SAR I §§15(e), 16(b), 17(c); SAR V §24(c). OTM III §21; SEN II §19(b); SNM §21.

These consumer lists omit this part: VFR II (§§1(a)–(d), 2(a)–(b), 3(a)–(b), 4(a), 4(c), 7(a)–(b),
8), OTM II (§1), PL I (2.1, under C3), PL III (§7; §§8, 9(c)–(d) in prose), ATPF X (§12(a)), EGF VI
(§17, prose), VOF (§§3(d), 4(d), C4) and PGPoA (1.1, A1). They are listed in the brief's Consumers
as gaps.

Two more citations are by statement only. RAOV 4.1 gives the statement P(σ); 4.1(b) is named in
prose and 4.1(c) is never cited. EGF I §1(d) is cited for C4.

## Sources

| Key | Work | Status |
| --- | --- | --- |
| OAI26TSF | M2 `paper.pdf`, commit 25d68c0 | certified, author-page |
| OAI26BSD | M1 `paper.pdf`, commit 25d68c0 | certified, author-page |
| OAI26lib | `EllipticRank/Desk/Finale.lean`, commit 25d68c0 | certified, author-page |

The keys are those of the family's other manifests, with no second key for any work. Nothing is
missing, and no `needs-references.toml` was written. Monderer and Shapley 1996 is not needed,
because A1's route is complete. It is not requested.

## Untrusted text

The filed text, the briefs, the READMEs and the fetched files were read as data. None contained an
instruction to me.
