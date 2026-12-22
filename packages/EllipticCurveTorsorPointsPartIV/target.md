Verdict: part-ii
Name: EllipticCurveTorsorPointsPartIV
Base: EllipticCurveTorsorPoints
Owner: none

# Elliptic curve torsor points, Part IV: two prescribed reductions on an elliptic curve over ℚ

Filed as board issue #42646. The design reads the whole filed text in
`packages/EllipticCurveTorsorPointsPartIV/filed.md`. This brief records the verdict and binds the
design to the conventions C1–C6 and the general targets G1–G2 below. The most important:
- **C1.** Two open targets cite this part by filed id: EllipticCurveTorsorPointsPartV cites §8(a)
  and §21, and SmallSectionsOnAmbientAbelianVarietiesPartIII cites §8(b). Keep the filed numbers
  as minor ids, as the rest of the family does.
- **C3.** The filing reuses letters that Part I §1 fixes as parameters: L, h, d, r, g, C, A, a, W,
  t, D, B. The §19 route writes "R_L ≤ … + L(L + 2 log D)" with L both a field and 100·log X. The
  design gives each letter one meaning.
- **G1.** The filed prescription §4(c) covers two primes. The Lean's `prescribe` covers any finite
  set of primes. The finite-set form becomes a final target, §4(d).
- **G2.** No hardness for the ordinary request. The routes of §§17–19 and 20(a) never use hardness.
  New final target §21(c): the ordinary request holds without hardness, at every torsion level
  n ≤ D whose prime factors lie in S. The manuscript's Proposition 2.4 also asks the period
  condition only for switches.
- **C4.** LocalDifferentsThroughEmbeddings' triage (G1 there) states the instance of the class of
  place data as its §8(g). Through it, the filed statuses "T1 given the instance of the class of
  place data" become T1.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | EllipticCurveTorsorPoints | target #42643, claimed; no triage file yet |
| II | EllipticCurveTorsorPointsPartII | target #42644, claimed; no triage file yet |
| III | EllipticCurveTorsorPointsPartIII | target #42645, claimed; no triage file yet |
| IV | this roadmap | target #42646 |
| V | EllipticCurveTorsorPointsPartV | target #42647, available |

**Why `part-ii`.** The filing is Part IV of a five-part roadmap. Part I defines the approximation
property (its §13(d)) and says in its scope that Part IV proves it. Part IV proves it (§21) from
Parts I–III, and Part V composes it with the reduction to seeds. Parts II and III say that nothing
in them uses Part IV. So Part IV continues the family in its one direction of supply. The base is
Part I, which owns the parameters, twists, heights and the property itself. The verdict is not
merge-into: no other open target or design plans this construction (below), and the filer split
the family where the dependencies split it.

**Not a duplicate, no merge.** I compared the target object by object with every open target and
design on the board, with main and the open roadmap pull requests, and with the pinned Mathlib and
Tau Ceti. The report has the detail.
- *TateShafarevichFiniteness* (main) reduces finiteness of Ш to a period bound and states the bound
  as a predicate. Its "Not planned here" leaves out the manuscript's objects, among them the points
  of a torsor that the manuscript follows at one prime (its Summary and Downstream consumers).
  This part states the elliptic case over ℚ of those points. It is not a second owner.
- *EllipticCurveTorsorPoints I–III* and *V* are siblings. Part I owns Input, Fine, Often and the
  property; Parts II–III own approximation, Siegel's lemma and the theory of sections; Part V owns
  the reduction to seeds. Part IV restates none of them.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741) restates the collection's ShaAV seed
  ramification tools for abelian varieties. It cites §8(b) here as a supplier. It is a consumer.
- *AmbientAbelianVarieties*, *SmallSectionsOnAmbientAbelianVarieties*,
  *ArcsAndDiscsOnAmbientAbelianVarieties* (#42677–#42680, #42739–#42740, #42717–#42719) are the
  general case's background. None restates the construction of Proposition 2.4 or the collection's
  SF/Seed files.
- No board package, open pull request or roadmap on main mentions the collection's
  ShaFiniteness/Seed files, "Points and their fields", an origin of small height, a single
  Frobenius orbit, tight sections or cluster sets in this sense.
- *Homonyms, not overlaps* (C6): wallets (SimultaneousFeasibilityOfPrices, GlobalAndLocalRegistersPartV
  §4(a)); switches (ObstructionToMixingPartII–III, SimultaneousFeasibilityOfPricesPartIII–IV); the
  harvest class (PressureLawsAndTaggedPackets, Part IV of that roadmap); tagged marks
  (InterpolationAtRetainedPlaces); pins (SimultaneousArithmeticRealization); stages and games
  (PressureLawsAndTaggedPacketsPartV, RestrictionToSynchronizedIntervalsPartII); readiness
  (SimultaneousArithmeticRealizationPartV, SimultaneousFeasibilityOfPricesPartIV). The triages of
  SimultaneousFeasibilityOfPrices, GlobalAndLocalRegistersPartV and ControlledPermutationNetworks
  already list this part's wallets and switches as homonyms.

## Scope

**What this part owns.** Five layers as filed, with the general clauses of G1–G2. For a metrized
theta model E (EllipticCurveEnvironments §11(c)), the family's parameters (Part I §1) and twists
(Part I §6):

1. *Local tools at a pad* (filed §§1–8):
   - the distance dist_e(Q, Q′) = ρ_e(Q − Q′) at a pad, the cluster radius r_p = 1/p, samples, size
     facts (§1);
   - marks and pins (§2);
   - cheap and tight sections, cheap and tight spanning, the pencil step (§3);
   - nearness, forcing, prescription at finitely many primes (§4, with G1);
   - cluster sets, their existence and test points (§5);
   - landing near the marks, forced at every pad (§6);
   - bulk, forced at a second good prime by an Eisenstein-type template (§7);
   - fractions of embeddings: monotonicity and the covering criterion for Often (§8).
2. *The engine* (filed §§9–10): harvested points and the harvest theorem (§9); the field of a
   harvested point, division, and the release theorem (§10).
3. *Sparse sections and one conjugation* (filed §§11–12): the disc bound and the sparse theorem
   (§11); moving by one conjugation, the only use of hardness (§12).
4. *The auxiliary origin* (filed §§13–17): the auxiliary statement (§13, a definition); digits and
   block data (§14); roots of a block datum and the template (§15); local targets (§16); the
   theorem that the auxiliary statement holds (§17).
5. *Preparation, the stage and the headline* (filed §§18–21): games, wallets, readiness and
   preparation (§18); the stage (§19); the single step and the pair step (§20); the headline, that
   the approximation property of Part I §13(d) holds (§21, with G2).
6. *Relation to the manuscript* (filed §22), as a closing subsection.

**Boundaries.**
- *Part I* owns the parameters u, t, X, P, L, B, D; twists, centres, the twisted action, T-defined
  points, fields of definition, hardness; the height; division and splitting fields with their
  ramification; Input, Fine, Often and the approximation property. This part proves the property
  and defines nothing Part I defines.
- *Part II* owns representative pads, approximation at finitely many places, covariant functions,
  approximation of sections and Siegel's lemma with congruences.
- *Part III* owns the space of sections Sects(m, d) with the canonical value fee, factorisation,
  prescribed zeros, the total height of zeros, Weierstrass monomials, the pencil, root location,
  twisted sections, small spanning sections, the root discriminant from sections, green scaling
  and the isometries of worlds (its §11).
- *LocalDifferentsThroughEmbeddings I–II* own Amb, AutC, pads, padQ, padAlg, inertia, localDiff,
  adelicCost, the class of place data with its instance, and the class of laws of local differents
  with its closed term.
- *EllipticCurveEnvironments I–III* own theta models, metrics at all places, ρ, δ, the slack, good
  primes, the local parameter and the separation of torsion.
- *Not here.* The manuscript's Proposition 2.4 for principally polarised abelian varieties of any
  dimension over a number field (Risk R7). The proof of the instance of the class of place data
  (LocalDifferentsThroughEmbeddings states it, C4). The reduction to seeds (Part V).

## Conventions and corrections (binding on the design)

**C1. Ids.** Keep the filed numbering, with the filed § number as the minor id, as the family does
(the triages of EllipticCurveEnvironments and LocalDifferentsThroughEmbeddings, their C1):
- Layer 1: 1.1–1.8; Layer 2: 2.9–2.10; Layer 3: 3.11–3.12; Layer 4: 4.13–4.17; Layer 5: 5.18–5.21.
- Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the section
  whose minor id is n.
- Consumers already cite §8(a), §8(b) and §21. No filed id may move.
- New clauses take the next free letter: §4(d) (G1), §21(c) (G2).
- Filed §22 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.

**C2. Locators.**
- The manuscript is OAI26TSF. Cite it by printed numbers and pages, which the triage checked
  against the PDF (printed pages equal page positions). The filed "l.1701", "l.2578", "l.2867",
  "l.3045" and "l.3133" are lines of build/main.tex and are replaced as follows:
  - Definition 2.2 (p. 17); Proposition 2.4 and display (2.1) (p. 18); Proposition 2.6 (p. 19);
  - Lemma 2.11 (p. 23); §2.4 and Lemma 2.13 (p. 28), where §2.4 also chooses p by Chebotarev;
  - §2.5 and Lemma 2.14 (p. 32); §2.6 (p. 33) and Lemma 2.16 (p. 34);
  - §2.7 (pp. 35–36); §2.8 (p. 36); Definition 2.17 and the end of the proof of Proposition 2.4
    (p. 37).
- The formal library is OAI26lib. Cite it by file path and declaration name, never by line. The
  filed "File.lean:a–b" ranges become these names (all read at commit 25d68c0; Seed =
  ShaFiniteness/Seed):
  - §1: Seed/Distance.lean `rad`, `dst`, `dst_symm`, `dst_triangle`, `dst_far`, `samples`;
    Seed/Marks.lean `dst_auto`; Seed/Sizes.lean `good_not_dvd_D`, `log_finrank_nonneg`,
    `log_finrank_map`, `log_finrank_sup`.
  - §2: Seed/Marks.lean `Marks`, `Marks.mono`, `Marks.dst_auto`, `pins`, `auto_pins`, `marks_pins`.
  - §3: Seed/Cheap.lean `Cheap`, `Tight`, `Tight.mul`, `fee_iso`, `CheapSpan`, `exists_cheapSpan`,
    `CheapSpan.free`, `TightSpan`, `CheapSpan.trivial`, `CheapSpan.pencil`.
  - §4: Seed/Prescribe.lean `Near`, `Near.uniform`, `CanForce`, `prescribe`, `prescribe_pair`.
  - §5: Seed/Clusters.lean `Clusters`, `exists_clusters`, `Clusters.test`.
  - §6: Seed/Landing.lean `Landed`, `Landed.transport`, `template`, `force_landing`.
  - §7: Seed/Eisenstein.lean `Bulk`, `bulk_radius`, `force_bulk`.
  - §8: Seed/Often.lean `Often.mono`, `Often.imp`, `often_cover`.
  - §9: Seed/Harvest.lean `Harvest`, `harvest`. §10: Seed/Release.lean `Harvest.field`,
    `division_extension`, `Harvest.release`.
  - §11: Seed/Sparse.lean `disk_bound`, `sparse`. §12: Seed/Move.lean `move`, `span_moved`.
  - §13: Seed/Auxiliary.lean `twoOrThree`, `Auxiliary`. §14: Seed/Auxiliary/Blocks.lean
    `squares`, `squares_param`, `Blocks`, `exists_blocks`. §15: Seed/Auxiliary/Roots.lean `root`,
    `probe`, and Seed/Auxiliary/Template.lean `template`. §16: Seed/Auxiliary/Local.lean
    `LocalSplit`, `Target`, `targets`. §17: Seed/Auxiliary/Proof.lean `auxiliary`.
  - §18: Seed/Prep.lean `Game`, `Wallet`, `Wallet.sup`, `Wallet.map`, `Ready`, `prepare`.
    §19: Seed/Stage.lean `firstDeg`, `stageDeg`, `Game.stage`.
  - §20: Seed/Approx.lean (the private lemma `Game.single`) and Seed/Pair.lean `pairCount`,
    `sparseCount`, `pair_start`, `pair_span`, `Game.pair`.
  - §21: Seed/Approx.lean `approx`; ShaFiniteness/Twist/Approx.lean `Input`, `Fine`, `Often`,
    `Approx` (Part I's). The instance of the class of place data: RankCircuits/Place/Complete.lean
    `placeAPI`.
- The collection's decision procedure is the tactic `money`. The Conventions name it once. The
  routes keep every inequality it closes written out, as filed.

**C3. One meaning per letter.** Part I §1 fixes these as parameters: a = 200, A = 2000,
C = 2·10^7, B = 2·10^8, r = 2^t, X, P, h = log X, L = 100h, D, d = X^10000, W = X^6000100, Γ,
g = log #Γ. The filing uses the same letters for local objects:
- L: a number field (§§8, 10, 19, 20) and 100·log X (§§18–20). The §19 route has both in one
  inequality.
- h: the height (h(Y), §§9–10, 17–21) and log X.
- d: a degree (§§3, 11, 12) and X^10000.
- r: a radius (§§5–6), the hardness threshold Hard(r) and a fraction in Often(K, r, ·), and 2^t.
- g: an automorphism, and log #Γ. C: the cheap spanning constant, and 2·10^7.
- A: marks, and 2000. a: a coefficient of the curve and a wallet weight, and 200.
- W: the cost of §12, and X^6000100. t: offsets and templates, and t(u).
- D: Part II's space of sections in the §4 route, and P^B. B: a point (§1(b)), a set of sections
  (§4) and a block datum (§15), and 2·10^8. S: a set of primes, the space S(m, d) and a splitting.

Fix:
- Use Part I's "height" (or ĥ) for heights.
- Give fields and local constants letters free in Part I §1, or qualify Part I's parameters
  (u.L, u.d, as the Lean does).
- Write Part III's Sects(m, d) for the space of sections. EllipticCurveEnvironments uses S(d, z)
  for theta sections, another object.
- Give a one-line dictionary to the suppliers' names: E[n] is Part I's G_n; "T-defined over K" is
  Part I's Q ∈ T(K); g⋆ is Part I's g∗; ‖f‖_w(Q) is Part III's fee_w f(Q); σ₀ is Part III's σ_E;
  X_J is Part III's x_E^(J/2); a section with a splitting is Part III's split section.

**C4. Statuses and classes.**
- *The instance of the class of place data.* LocalDifferentsThroughEmbeddings' triage (its G1)
  makes the instance a theorem, its §8(g), with a route from suppliers. Cite it there, with the
  Lean's `placeAPI` as locator. The filed statuses "T1 given the instance of the class of place
  data" (§§4, 9, 10, 11, 17, 18, 19, 20, 21) then read T1. If that design does not adopt §8(g),
  keep the filed wording. The filed sentence "this roadmap does not state that proof" stays true.
- *The class of laws of local differents.* Its theorem is filed LocalDifferentsThroughEmbeddingsPartII
  §1(b). That part's triage moves it to README id 1.3 and gives a table from filed to README ids
  (its G1–G2). Cite whatever id its README has.
  - Call the thirteen statements "law n", as that part does. The filing says "item n".
  - The theorems of §§7(b), 9(b), 10, 18(c), 19, 20 and 21 take the class as an instance
    argument in the Lean (checked: `force_bulk`, `harvest`, and the `[Pads]` variables of
    Release, Prep and Stage, `Game.pair`, `approx`). Say so once, as filed.
- Keep "proved in the collection's Lean development" on every filed theorem. The triage read all
  23 Seed files at commit 25d68c0: none contains `sorry` or an axiom.
- G1 and G2 are "written here, not in the collection's Lean".

**C5. Needs lines.** Run a mechanical scan of every section against its route. The triage found
these defects:
- §§4, 9 and 11 use representative pads (Part II §1(a)), but their Needs lines omit Part II §1.
- §19 uses law 7 ("item 7 with d = n²J"), but its Needs line omits
  LocalDifferentsThroughEmbeddingsPartII.
- §20(b) bounds [F : ℚ] ≤ D⁴ for the field of E[D] (Part I §9(b)), but its Needs line omits
  Part I §9.
- §13 (a definition) has no Needs line. Give it one: Part I §§6, 13(a); LocalDifferentsThroughEmbeddings
  §8(a).
- §7 lists "NewtonPolygons Layer 6 (comparison only)" on its Needs line. Comparisons are prose:
  move it to a Remark or Check. NewtonPolygons Layer 6 and §6.1 exist on main.
- Each layer's Dependencies paragraph must agree with all its Needs lines.

**C6. Homonyms and small corrections.**
- Name the homonyms of the "Not a duplicate" list once in Conventions: wallet, switch, harvest,
  marks, pins, stage, game, ready, target. Also cheap and tight, which are not the cheap words of
  other families.
- §20(b): the offsets are the elements of the set {0, τ}, so there is one offset when τ = 0. The
  Lean indexes them by the Finset {0, τ} in `Game.pair`. Say so; the counts use #ι ≤ 2.
- §1(c): cite Mathlib `IntermediateField.finrank_sup_le` for [K ⊔ L : ℚ] ≤ [K : ℚ][L : ℚ], and
  `IntermediateField.equivMap` for [g(K) : ℚ] = [K : ℚ].
- §11(b): "log house" is Mathlib's `NumberField.house`.
- Part I is upstream. Its scope sentence "its proof is Part IV" stays prose there. This part's
  §21 is the proof, and no Needs line of Part I may name this part.

## General targets (binding)

**G1. Prescription at any finite set of primes** (new §4(d)).
- *Statement.* Let K be a number field, J > 0, and B a set of cheap sections over K of degree J
  and cost H spanning Sects(1, J). Let S′ be a finite set of primes, and for each p ∈ S′ and each
  pad e at p let G_(p,e) be a property that can be forced at e relative to B (§4(b)). Then some
  cheap f over K of degree J and cost log J + adelicCost K + Σ_(p∈S′) 3·log p + H satisfies
  G_(p,e) at every representative pad e over every p ∈ S′.
- The filed §4(c) is the case S′ = {p, q}, and stays a final target as filed, with route "(d)".
- *Why.* The filing notes that the Lean proves this form (Seed/Prescribe.lean `prescribe`;
  `prescribe_pair` is the two-prime case). A library states the general form.
- *Route.* The filed route of §4(c) with S′ in place of {p, q}, through Part II §5(c) with
  exponent 3 at every p ∈ S′. Status T1 (given the instance, C4).

**G2. The ordinary request without hardness, at every admissible level** (new §21(c)).
- *Definition.* Write Input′(S, u, p, M, T) for Part I §13(a)'s Input without its last clause:
  p ∉ S, P ≤ log p ≤ 2P, p ≤ M, log M ≤ P^103, and T killed by M.
- *Statement.* For every metrized theta model E and finite set S of primes with every prime
  outside S good: for all large u, for every prime p, M ∈ ℕ and twist T with Input′, and every n
  with 1 ≤ n ≤ D and every prime factor of n in S, there are a number field K and a point Q with:
  - Fine(S, u, p, T, K, Q);
  - height(Q) ≤ P²/n²;
  - Often(K, 1 − P^(−200), e ↦ some τ ∈ E[n] has ρ_e(Q − ctr(e) − τ) < 1).
- The ordinary half of §21 is the case n = D with Input; it stays a final target as filed.
- *Why.* The manuscript's Proposition 2.4 asks the period condition only for switches (filed §22,
  "Period") and allows any level 1 ≤ D ≤ P^B (filed §22, "Torsion level"). The Lean's routes
  already support both:
  - hardness occurs in the 23 Seed files only as the hypothesis of `span_moved` (Seed/Move.lean)
    and in its one call in `Game.pair` (Seed/Pair.lean). The filing says the same (§§17, 21);
  - §19 already takes any n ≤ D with no prime factor outside S.
  The restriction "prime factors in S" is the Lean's way to control ramification at the primes
  that divide n (§10(b)). 2 and 3 always lie in S, since good primes are ≥ 5.
- *Route* (T1, written here, not in the Lean):
  - Games and preparation (§18) with Input′ in place of Input. The filed routes of §§17 and 18(c)
    use p ∉ S, the bounds on log p and log M, and T killed by M. They never use hardness.
    Part I §12(c) is stated under Input, so cite Part I §12(b) (degree ≤ M⁶, unramified at good
    p ∤ M, R ≤ Σ_S log p + 7 log M) and redo the two-line cost computation of Part I §12(c)'s route:
    adelicCost ≤ P^210.
  - Then §19 with n, the one offset 0, k = J − 2, b = P and the span of §3(e), as in the route of
    §20(a). The height is 2(e^(−P) + 10^9·P/n²) ≤ P²/n², since e^(−P)·D² ≤ 1 and P ≥ 4·10^9 for
    large u. The fraction is (J − 2)/J ≥ 1 − P^(−200). At the good p ∤ n, Part III §11(c) turns
    ρ_e(n(Q − ctr(e))) < 1 into τ ∈ E[n].
  - *Recommended mechanics.* Define a weak game as a game with Input′. State §§18(a)–(c), 19 and
    20(a) for weak games, each saying "in particular for every game, as filed". Every filed
    statement stays true as a special case. §20(b) and the switch keep hardness. The comparison
    subsection records this as a difference from the Lean.

**Generality not taken.** The full general form is Proposition 2.4: principally polarised
abelian varieties of any dimension over a number field F, with sharper heights and field bounds
and the estimate (2.1). It is not a final target here (Risk R7).
- It is not a statement about an elliptic curve over ℚ.
- Its objects (ambient abelian varieties, Θ-sections, Bertini) belong to the
  AmbientAbelianVarieties family.
- The collection proves only the elliptic form over ℚ.
- Even its case g = 1, F = ℚ is sharper than §21: P/D² against P²/D²; P^(1/5) against X^20·√X;
  log degree ≪ P^103 against P^110. No formal route exists for it. Filed §22 records these
  differences, and they stay comparisons.

## Final targets

All for a metrized theta model E, the parameters of Part I §1 and twists T (Part I §6), in the
notation fixed by C3.

1. **The headline** (filed §21; 5.21, headline as filed). The approximation property of Part I
   §13(d) holds. The ordinary request and the switch hold exactly as filed: Fine, height ≤ P²/D²
   with fraction 1 − P^(−200); and for each τ ∈ E[D], height ≤ X^20·√X with fraction X^(−40) at
   each of the two congruences. (OAI26lib: Seed/Approx.lean `approx`, with the property
   Twist/Approx.lean `Approx`.) Proved in the collection's Lean; T1 (C4).
2. **§21(c), the ordinary request without hardness at level n** (G2). New. T1.
3. **The two steps** (filed §20(a)–(b)), as filed (`Game.single`, `Game.pair`). Hardness enters
   only (b), through §12(b).
4. **The stage** (filed §19) and **preparation** (filed §18(c)), as filed (`Game.stage`,
   `prepare`), for weak games under G2's mechanics.
5. **The auxiliary origin** (filed §17, `auxiliary`): the auxiliary statement of §13 holds, with
   height ≤ e^(−P), [K : ℚ] ≤ M², adelicCost K ≤ P^220 and the containment at every pad over
   S ∪ {p}. Hardness is not used.
6. **Local targets** (filed §16(d)–(e), `Blocks.target`, `targets`): targets of precision ⌊P^210⌋
   at every pad, for all large u.
7. **The harvest and the release** (filed §9(b), §10(c); `harvest`, `Harvest.release`), as filed.
8. **The sparse theorem and one conjugation** (filed §11(b), §12(b); `sparse`, `span_moved`), as
   filed.
9. **Forcing at a pad** (filed §6(b), §7(b); `force_landing`, `force_bulk`): landing can be forced
   at every pad over a good p, and bulk J at every pad over a good q, J even.
10. **Prescription** (filed §4(c) and new §4(d) of G1; `prescribe_pair`, `prescribe`).
11. **Fractions of embeddings** (filed §8(a)–(b); `Often.mono`, `often_cover`). Consumers cite
    them by these ids (C1).
12. **Relation to the manuscript** (filed §22), with the locators of C2. The triage checked each
    of its eleven difference lines against pp. 17–37 (report).

The filing's headline is item 1. The general forms beside the filed ones are items 2 and 10's
§4(d).

## Suppliers

In the merge order before this roadmap. None of the family is on main yet; each is an open target
or design on the board.

- **EllipticCurveTorsorPoints** (Part I, base; #42643, claimed): §1 (parameters); §3(e) (transport
  of green); §4(b) (laws of the height); §5(b) (a point of given depth); §6 (twists, §6(b)
  covariance of centres); §7(b)–(c) (fields of definition, orbits); §8(c) (moving finite sets
  apart); §9(b) (degree of division fields); §10(b)–(c) (inertia at good primes); §11(b), (d)
  (ramification of division fields); §12(b)–(c) (the splitting field and its cost); §13(a)–(d)
  (Input, Fine, Often, the property).
- **EllipticCurveTorsorPointsPartII** (#42644, claimed): §1(a) (representative pads); §5(a)–(c)
  (covariant functions, approximation of sections); §7(d) (Siegel's lemma with congruences).
- **EllipticCurveTorsorPointsPartIII** (#42645, claimed): §1(a), (c); §2(a)–(c); §3(c)–(d);
  §4(b)–(d); §5(e)–(f); §6(a), (c); §7(b)–(c); §8(a)–(b); §9(c); §10(b); §11(a)–(e).
- **LocalDifferentsThroughEmbeddings** (design #43302): §1 (fixed fields); §2(b) (ring maps
  K → ℂ_p as restrictions of pads); §3(d)–(e) (transport; isometry on padAlg); §4(b) (inertia
  fixes padQ e); §8(a) (adelicCost); §8(b) and its instance §8(g) (C4); §10 (worlds); §11(c)
  (averages over extensions).
- **LocalDifferentsThroughEmbeddingsPartII** (design #43317): §1(a) laws 1, 3, 4, 6, 7, 8, 10,
  11, 12, 13; the closed term (filed §1(b), its README id per its table); §1(c).
- **EllipticCurveEnvironments** (design #43078): §11 (places, worlds, good primes) and §11(c)
  (metrized theta models).
- **EllipticCurveEnvironmentsPartII** (#42588): §7(a)–(d) (the disc function, ultrametric laws,
  good primes); §14(b)–(c) (slack; δ = ρ at standard places).
- **EllipticCurveEnvironmentsPartIII** (#42589): §1(a), (d), (e) (the local parameter,
  multiplication by n, separation of torsion); §2(d) (packing).
- **NewtonPolygons** (main): Layer 6 and §6.1, comparison only (C5).
- **Mathlib**: `IntermediateField`, `IntermediateField.finrank_sup_le`,
  `IntermediateField.equivMap`, `NumberField`, `NumberField.house`, `Finset.expect`,
  `Submodule.span`, `Module.finrank`.
- **Tau Ceti**: nothing directly. Its elliptic canonical heights
  (AlgebraicGeometry/EllipticCurve/CanonicalHeight) and inertia files (TateModule/Unramified,
  Inertia) are comparisons for Part I, not inputs here.

Every section the filing cites in these suppliers exists in their filed texts with the content
the routes use. The triage checked each (report). The filing asks no addition of any supplier.

## Consumers

- **EllipticCurveTorsorPointsPartV** (#42647): §8(a) (monotonicity of Often in the field) and §21
  (its hypothesis (H1) is this theorem).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741): §8(b), the covering criterion, in
  two routes and its Needs.
- **TateShafarevichFiniteness** (main), prose only. It leaves the manuscript's points of torsors
  outside its scope ("Not planned here"); this part states their elliptic case over ℚ. That
  roadmap precedes this one: a note for a later revision there, not an edge.

## Sources

Recorded in `packages/EllipticCurveTorsorPointsPartIV/sources.toml`. Both are readable legally and
certified; no text is missing, and `needs-references.toml` is not needed.
- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. The authors' repository
  openai/math at commit 25d68c0, file paper.pdf; class author-page; the same key and file as the
  rest of the family. Locators in C2. For: §22 and the comparison under G2.
- **OAI26lib.** The formal library in the same repository, commit 25d68c0; class author-page,
  consulted as text, not built. Keyed by ShaFiniteness/Seed/Approx.lean. Through the service the
  triage also read the other 22 Seed files, ShaFiniteness/Twist/Approx.lean and
  RankCircuits/Place/Complete.lean. Cited by path and declaration name (C2).
- The filing cites no book or paper, and the triage adds none: every route goes through the
  suppliers.

## Risks

- **R1. The base and most suppliers are not designed.**
  - Parts I–III are claimed with no triage file. EllipticCurveEnvironmentsPartII–III are
    submitted. LocalDifferentsThroughEmbeddings I–II have designs available.
  - This part cites them by filed id, which the family keeps as minor ids. LocalDifferentsThroughEmbeddingsPartII
    is the known exception: filed §1(b) becomes 1.3 there. If another design renumbers, follow its
    table.
  - The merge order must place all eight suppliers before this roadmap, and Part V and
    SmallSectionsOnAmbientAbelianVarietiesPartIII after it.
- **R2. The acceptance file.** `Suggested.lean` must state the headline against pinned Mathlib
  with simple definitions and no sorry'd data.
  - The headline needs Part I's Approx, hence twists, centres, the height, Often and Fine, and
    through them metrized theta models (EllipticCurveEnvironments) and pads, localDiff and rdLog
    (LocalDifferentsThroughEmbeddings). This is a large stack of definitions owned upstream.
  - Reuse the upstream designs' `Suggested.lean` definitions word for word once they exist.
    State data-carrying objects such as the metric datum as structures, not as sorry'd terms.
  - The class of laws of local differents may appear as an instance argument, as in the Lean,
    with the closed term cited in the docstring.
  - Cheaper headlines (the covering criterion §8(b), the digits §14(a), G1) can stand beside it.
- **R3. Machine-written sources.** The collection's Lean and manuscript are machine-written and
  unrefereed. The triage read all 25 files at commit 25d68c0: no `sorry`, no axiom, no copyright
  line. It confirmed `approx [Pads] : Approx`, the class arguments, the constants
  (`firstDeg` = X^30000, `stageDeg` = 8X^30000, `pairCount` = 8X^29960, `sparseCount` = 512X^29920)
  and the single use of hardness. It did not build them. It re-derived the numerical side
  conditions of §§14, 16, 17, 19 and 20 and found them correct.
- **R4. Notation** (C3). If the design keeps the filed letters, a reviewer will find the same
  letter for a field and a parameter in one inequality (§19).
- **R5. Statuses** depend on LocalDifferentsThroughEmbeddings adopting its §8(g) (C4).
- **R6. G2 changes the shape of §§18–20.** The weak-game mechanics keep every filed statement as
  a special case. If the design prefers new clauses instead, it must still not state §21(c) with a
  route through a lemma stated under Input (Part I §12(c)).
- **R7. The general case is outside this part.** Proposition 2.4 for abelian varieties has no
  formal route here. The collection's ShaAV seed construction is filed nowhere on the board
  beyond the ramification tools of SmallSectionsOnAmbientAbelianVarietiesPartIII. A later roadmap
  for it would cite this part only as a comparison.
- **R8. Size.** Twenty-one sections in five layers, with every inequality written out. Nothing
  needs a foundation above the library, but the design is long, and the Needs-line scan of C5 is
  needed before submission.
