Verdict: part-ii
Name: SimultaneousTranslatedFlagsPartIV
Base: SimultaneousTranslatedFlags
Owner: none

# Simultaneous translated flags, Part IV: branch matrices of families of board functions with their prices, units over a prime, global and local automorphisms with their multiplication laws, constant families of thin functions, and torsion shifts of gate products

Filed as board issue #46449. The filed text (`packages/SimultaneousTranslatedFlagsPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C10 and to the general targets G1–G2 below. The report
(`reports/TARGET-SimultaneousTranslatedFlagsPartIV.md`) records the searches, the locator checks and
the clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is
false as written. Some supplier citations are stale or need a cited section in place of a re-proof
(C2, C4).

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | SimultaneousTranslatedFlags | target #46270, triaged `design` (brief on board main); DESIGN #47923 blocked |
| II | SimultaneousTranslatedFlagsPartII | target #46360, triaged `part-ii` (brief on board main); DESIGN #47953 blocked |
| III | SimultaneousTranslatedFlagsPartIII | target #46405, claimed; no triage file yet |
| IV | this roadmap | target #46449 |
| V | SimultaneousTranslatedFlagsPartV | target #46648, available; no triage file |
| VI | SimultaneousTranslatedFlagsPartVI | target #46808, available; no triage file |

**Why `part-ii`.** The filing calls itself Part IV of SimultaneousTranslatedFlags. It continues Part
III in Part III's direction:
- Part III ends with the board of the master job, its functions, the matrices mat_A and bd_A, the
  tickets of gate products, the common denominator and thin functions (its §§6–9). Its filed text
  names what it leaves out: "the branch matrices of families of board functions, their prices and
  their actions". This part starts exactly there.
- It uses Part I's pointwise operations, internal height and scalar price (Part I 2.12–2.13), and it
  compares with the manuscript where Part II's comparison section (filed §11) stops.
- Part I's brief asks that each later part be triaged `part-ii`. The family's Base line names the
  first part (Part II's brief does the same).

This part states no flag and no clause of M1 Theorem 4.16. Parts V–VI plan the conditions on
translated flags, pairs of points, the score and the one family meeting all conditions.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the 182 open roadmap pull requests and with the pinned Mathlib
and Tau Ceti. The report has the detail.
- *No other filing restates the six files* (RankCircuits/Freeze/{Torch, Safe, Cooled, Wind, Plain,
  Swell}). They occur in no board filed text, brief or README other than this one, nowhere on main
  and at no open head. In the 48 open target issues the only other mention is
  FrobeniusShearsOnGridsPartVI (#47367), which names Torch and Wind as "cited as support, not
  restated".
- *Five open targets cite this part by filed id* (Consumers). None restates a clause of it.
- *Neighbours, not overlaps.*
  - RestrictionSpacesOfStationsPartIII 1.2 (PR #9112) proves that OkLocal(atPrime(p, A)) holds iff
    every A_σ is IntegralAt p (1.2(a)), and that every local family is coherent at a prime with not
    Ram(p) (1.2(c′)). §5(g) here adds coherence under trivial inertia, which is immediate from the
    definition, and the flight at equal modes, which RSS III does not state. §5(g) cites 1.2(a) in its
    route (C4).
  - Part III §8(d)–(e) exchange one block-diagonal family with an inflation and clear it by β_E. §2(f)
    and §3(b) here apply them branch by branch, at each σ ∈ Gal.
  - SimultaneousVerticalRestriction 2.10 owns pilots; RestrictionSpacesOfStationsPartII 1.2 and 3.9–3.11
    own branch and local families, prices and the pages. §§6–7 here apply them to the branch matrices
    of Galois families.
  - EllipticCurveEnvironmentsPartIII 2.7 owns h(P + Q) = h(P) for Q of finite order. §9(c) here carries
    it through the resolution res_c′.
- *Libraries.* The objects of §§2–9 are internal (archives, stations, the board), so neither Mathlib
  nor Tau Ceti has them. For G1, Tau Ceti has the prime of a p-adic embedding and its valuation
  (`RingHom.padicPrime`, `RingHom.norm_apply_le_norm_apply_iff`), and that every prime above p is one
  (`TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`). Neither library states the characterisation
  of G1 itself, and no roadmap does.

## Corrections and conventions (binding)

- **C1 — ids.** Five consumers cite this part by filed §k(x) (Consumers). Number the sections `L.k`,
  with the filed number k as minor id, and keep every clause letter.
  - Layer 1 = 1.1–1.4; Layer 2 = 2.5–2.7; Layer 3 = 3.8–3.9. Filed §1, the setting and notation, is
    section 1.1, since STF VI and GCE III cite "§1".
  - Name the layers by their mathematics. For example: Layer 1, "Branch matrices of Galois families,
    their prices and safety under bounded steps"; Layer 2, "Units over a prime and the global and
    local automorphisms"; Layer 3, "Constant families, thin functions and torsion shifts of gate
    products".
  - Filed §10 becomes the section "Relation to the manuscript" after Layer 3. It keeps the number 10
    readable and its items (1)–(6), since CalibrationOfShiftedHeightPartII cites "§10 (2)" and
    "§10 (4)".
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once. They also say that "§n(x)", in the
    family's numbering, is clause (x) of the section with minor id n.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G1 is 2.5(i), G2 is 3.8(k).
  - The dependencies force the filed order (report): 1.2 needs 1.1; 1.3 needs 1.2; 1.4 needs 1.2–1.3;
    2.5 needs 1.2–1.3; 2.6 needs 1.2–1.3; 2.7 needs 1.2, 1.3 and 2.5; 3.8 needs 1.2, 1.3 and 2.6; 3.9
    needs 1.2–1.4.
  - The paragraph "Finite level" of filed §8 stays inside 3.8, marked private as filed (C4).
- **C2 — supplier ids.** Translate each filed citation once, to the ids of the Suppliers table. The
  report checks that every cited id exists with the content the filing uses. Seven citations need a
  correction:
  - *End goals.* "RankAndOrderOfVanishing §§5, 10(b)" does not resolve at PR #7620: that README has
    items 1.1–6.3. The prime count P is its 4.1 (the filing carries it through RestrictionToSynchronizedIntervalsPartII
    3.10(a)), and the rank equality is 6.3(b), given the joint statements 5.3 and 5.4.
    "ZerosOfEllipticLFunctions §6(a), (b)" does not resolve at PR #7622 either: its 6.1–6.2 are
    symmetric powers. The statement on zeros is its 2.2, obtained from bounded tent sums in 4.2. Name
    both end goals in prose, with these ids.
  - "ECE I §13(a), Remark" (§5, Definitions) is the clause *For Galois fields (argued here)* of
    EllipticCurveEnvironments 4.13(a).
  - ECE I "Notation" (§9, the lift in [−1/2, 1/2)²) is the Conventions bullet *Points and the torus*
    of EllipticCurveEnvironments (the lift P̃).
  - "its instance is proved … by the Remark of LDE I §8": at PR #9539 the class holds by
    LocalDifferentsThroughEmbeddings 3.8(g) (`placeAPI`). The Remark of 3.8 says which roadmaps supply
    which of its nine statements. Cite 3.8(g) for the instance.
  - "Part II §11" (filed §10 (6)) is Part II's section "Relation to the manuscript", its filed §11
    (Part II's brief C1 asks Part II to say so).
  - *Part III has no triage file yet* (target #46405, claimed). Cite it by its filed numbering. Under
    the family's convention its ids will be 1.1–1.3 (§§1–3), 2.4–2.5 (§§4–5), 3.6–3.9 (§§6–9) and a
    final "Relation to the manuscript" (§10), but take them from Part III's brief once it is on the
    board. Every Part III clause this filing cites exists in Part III's filed text with the content
    used (report).
  - SimultaneousVerticalRestriction's brief lists this part as a consumer that "names this roadmap
    only". In fact it cites 1.1(a), (d), (f), 1.2 Definition (3), 1.4(a), (b) with Test(E, p), and 2.10
    Definitions (1)–(5) with (a)–(c), (e). Its design should list them.
- **C3 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. The Conventions rename each clash once, mention the filed letter, and keep the letters
  that consumers cite in the sense used here.
  - *Clashes inside this part:*
    - B: the branch family B_T(u) (§2) and the bound B = Q_27000000 (Part III §9), which meet in
      §8(g)–(j). RestrictionSpacesOfStationsPartII also reserves B for res(bar). Keep B = Q_27000000,
      as Part III does, and give the branch family another symbol. The Lean calls it `branch`.
    - u: Galois families u and the scale u of the station (§1, "u < d_z"). Write the scale u₀
      throughout, as the filing does elsewhere.
    - v: the second Galois family (§§2(c), 6, 7) and the value map v(·) of scales (g = v(G), v(d_z),
      v(u₀)). Rename the family, for instance to u′.
    - A: the board action A ∈ Act(E, L) and branch families A_σ, which meet in §5(d)–(g). Rename one.
    - k: the steps k, the job's level in the routes of §5(c) and §9(c) (d = ℓ^k), and internal station
      fields k (§§1, 3(g), 5). Keep k for steps, which consumers cite ("step −k"). Rename the other two
      where they occur.
    - n: the parameter n = W₀ of the station and the quotient n = d/c′ in the route of §9(c). Rename the
      quotient.
    - g: g = v(G) and the inertial element g in the route of §5(g). Rename the latter.
  - *Galois elements.* Part I's brief writes elements of Gal(K/ℚ) as h, but h is the height of an
    environment here (§9). Keep σ for Galois elements, as RestrictionSpacesOfStationsPartII, SimultaneousVerticalRestriction
    and Part III do. Add one sentence: σ is never the theta function or an element of Arch K in this
    part, and Part I writes h for these elements. EllipticCurveEnvironmentsPartVII's brief forbids σ
    only in a section that uses the theta function, and none here does.
  - *Letters of the family and its suppliers.* Add one Conventions sentence each:
    - q is a board point here (Part III's use), not the distinguished prime q of station parameters
      (RestrictionSpacesOfStationsPartII, Conventions).
    - T is a level with an action. The T of the settings is T₀, as filed, and T(h) is Part III's
      target.
    - μ_T(k) is a gate product, not the fine length μ_s of a slot (RestrictionSpacesOfStationsPartII).
    - V_T(w) is a matrix, not the section object V(x) of RestrictionSpacesOfStationsPartII.
    - ψ(t) is a chip, not the bicharacter ψ of EllipticCurveEnvironmentsPartVII 4.4(d).
    - P is an internal integer matrix, not the prime count P or a point.
    - E is an environment and E_Rest(P) the inflation of SimultaneousVerticalRestriction 1.2.
    - C is an internal type in §5(d), not the constant C of an environment.
    - m is a mode (RestrictionSpacesOfStationsPartII's letter), not the size m = Q_500^1000.
  - *Words that clash with suppliers.* Keep the filed words and add one sentence each:
    - a *stamp* and *stamped at r* are Part III's (from EllipticCurveEnvironmentsPartVI 1.1(c)), not
      the stamps of RestrictionSpacesOfStations 1.6, which are slot data;
    - a *ticket* is Part III's ticket_l(c, j), not the tickets of EllipticCurveEnvironmentsPartVII 2.2(e);
    - a *level* l is an element of the internal type Level, not the level n of a stamp, the levels Γ_n
      of a base, or "the master level";
    - *mark* is the gate product, not mark(β) ∈ G₂ of EllipticCurveEnvironmentsPartVII 1.1(a);
    - *Test(E, p)* is a test prime of job(E) (SimultaneousVerticalRestriction 1.4), not a test on a job
      (Part I 1.5);
    - *safe*, *tunable*, *light*, *thin*, *units over p* and *trivial inertia* are this family's
      words, each defined once.
- **C4 — cite the supplier, not a re-proof; mark what is private.**
  - The opening sentence of §7's route (atPrime(p, ·) preserves 1 and products) is RestrictionSpacesOfStationsPartIII
    1.2(a). Cite it there. The Lean's `local_mul` and `local_one` are private in Freeze/Wind, which the
    filing does not say.
  - In §5(g) the step "atPrime(p, A) is OkLocal when every A_σ is IntegralAt p" is
    RestrictionSpacesOfStationsPartIII 1.2(a). Cite it.
  - Define "k has trivial inertia at p" as the transfer of EllipticCurveEnvironments 4.13(a)
    ("unramified at p in the collection's sense"), as filed, not as a new notion. Add a Remark to 2.5:
    for an internally Galois k, trivial inertia at p is equivalent to not Ram(p), by the transfer of
    RestrictionSpacesOfStationsPartIII 0.14(a)(iii). So §5(g)'s first clause and
    RestrictionSpacesOfStationsPartIII 1.2(c′) are the same statement under equivalent hypotheses.
  - Private in the Lean, and to be said where cited: Freeze/Safe `htB_le` (§3(g), as filed), Freeze/Plain
    `keys_add` and `pass` (§8 "Finite level", as filed), Freeze/Wind `local_mul` and `local_one`.
- **C5 — the class of place data.** Follow Part I's brief C5.
  - The class is LocalDifferentsThroughEmbeddings 3.8(b). §8(g)–(j) take it as filed, and no other item
    does. The route of §8(g) uses Part I 2.13(d) "given the class", in the form Part I's brief keeps for
    this part.
  - The class holds by LocalDifferentsThroughEmbeddings 3.8(g) (`placeAPI`; OAI26lib Place/Complete,
    placeAPI). No statement may discharge the hypothesis silently. G2 states the unconditional forms
    as a new clause, and the filed (g)–(j) stay final targets as filed: STF V cites §8(i) and (j).
- **C6 — locators.**
  - The manuscript (key OAI26BSD) is cited by printed number and page: Section 3.3.1 (p. 31), formula
    (3.5) (p. 36), Definition 4.1, Section 4.1.1 and formula (4.1) (p. 118), Definitions 4.2–4.3
    (p. 119), Theorem 4.16 (p. 125), Section 4.4.1 (p. 128), Theorem 4.63 (p. 198), Section 5.2.1
    (p. 316) and Definitions 7.27–7.28 (p. 451). Printed pages equal page positions in this file.
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap.
    Cite OAI26lib by folder, file and declaration name in plain type, as Parts I–II do: Torch, branch,
    branch_mul, branch_comm, branch_hawser, pivot, flagAt, flag, rock, Signal, Safe, Signal.price,
    Safe.cheap, Tunable, stub, rock_safe, UnitOver, Cooled, Keys.floor_mat, Console.integral, Still,
    test_still, Still.coherent, flies_integral, Cooled.flies, cold, cold_mul, hot, Landing, Cooled.ready,
    hot_mul, steady, plain, emit, thin_price, cold_plain_mul, padLift, padKey, pixelChip,
    padLift_height, flashPad, flagWith, and so on.
  - Every filed name locator lands on its declaration (report: 138 of 138).
- **C7 — comparisons of sizes.** Where the Lean closes a comparison by its tactic (§3(d), (e), the
  last step of (f); §4(b); §8(g)–(i)), the README writes the inequalities out, as the filed routes do.
  I checked each of them (report).
- **C8 — boundaries in the Summary.** Say what this part does not state:
  - flags, the conditions of distance, calibration and cost, and every clause of M1 Theorem 4.16
    (Parts V–VI);
  - stamps, resolutions, labels, the board, mat_A, bd_A, tickets, den_E, β_E, φ_E and thin functions
    (Part III);
  - pointwise operations, the internal height and the scalar price (Part I 2.12–2.13);
  - block-diagonal matrices, inflation, the main station, Test(E, p) and pilots (SimultaneousVerticalRestriction
    1.1–1.2, 1.4, 2.10);
  - branch and local families, their sizes, printings and pages (RestrictionSpacesOfStationsPartII
    1.1–1.2, 1.6, 2.7, 3.9–3.11), the vertical laws (RestrictionSpacesOfStationsPartIII 1.4(a)) and
    integrality at a prime (its 1.2(a));
  - rowHt, clearing and station fields (RestrictionSpacesOfStations 1.1–1.2, 1.5, 1.7; IndexBoundsOnSubquotientsPartII
    4.13);
  - camps, filings and archives (RestrictionToSynchronizedIntervalsPartII 3.9–3.11);
  - test primes, grids, unramified fields, the height on torsion translates, spectra and shift actions
    (EllipticCurveEnvironments 1.1, 4.12–4.13; EllipticCurveEnvironmentsPartIII 2.7;
    EllipticCurveEnvironmentsPartVII 4.4);
  - the internal universe, scales and automorphisms (HyperfiniteLengthCategories I–III);
  - the class of place data (LocalDifferentsThroughEmbeddings 3.8).
- **C9 — the comparison with the manuscript.** Filed §10 checks out against M1 at the pages of C6
  (report). It stays a comparison in the author's words, with no status. Item (1) names the
  manuscript's reference [46] for positive definiteness. That reference is Silverman's *The
  Arithmetic of Elliptic Curves*, Chapter VIII, Section 9, recorded as `uncertified` under key S09.
  Comparison only.
- **C10 — status words and Suggested.lean.**
  - Every filed section is "definitions; T1", as filed. §8(g)–(j) are "T1 given the class of place
    data". The headlines are T1. G1 and G2 are argued here.
  - `Suggested.lean` states G1. It is statable at the pins with Mathlib and Tau Ceti and needs no
    definition of its own.
  - The filed headlines (1.2(f), 1.3(c), 1.4(e), 2.6(g), 2.7(f), 3.8(j), 3.9(c)) and G2 need the
    internal universe, archives, stations and the board. These are roadmap definitions far from
    simple, so those headlines stay in the README. Say so in "How to read the build", as Part II does.

## Scope

**What this part owns.** Three layers, in the filed order (C1). Throughout, z is an archive
(RestrictionToSynchronizedIntervalsPartII 3.11(c)) with environment E, Spect is its spectator type,
Rest = Active(E) ×ᵢ Pack(E), main(z) has lanes Spect ×ᵢ Rest, and T = (l, A) is a level with an
action A ∈ Act(E, Rest).

1. *Layer 1, branch matrices of Galois families, their prices and safety under bounded steps*
   (1.1–1.4).
   - 1.1: the setting. The notation taken from each supplier (C2); spectator families, Galois
     families, unif(w), steps.
   - 1.2: λ_T, c_T, η_T; V_T(w) = bd_A(w); the branch family of a Galois family; π_T(k), μ_T(c′, k),
     μ_T(k), ρ_T(k). Then (a)–(e) and the headline (f), exchange with an integer inflation.
   - 1.3: uniformly stamped and safe Galois families. Then (a), (b), the price headline (c), (d)–(f),
     and the private (g).
   - 1.4: tunable steps and the vertical ticket. Then (a)–(d) and the safety headline (e).
2. *Layer 2, units over a prime and the global and local automorphisms* (2.5–2.7).
   - 2.5: units over p, families of units, trivial inertia. Then (a)–(h), the Remark of C4, and G1 as
     (i).
   - 2.6: gl_T(s, u) = pilot(s, ·). Then (a)–(f) and the multiplication headline (g).
   - 2.7: loc_T(s, p, m, u) = pilot_Y(s, p, m, atPrime(p, ·)) and the landing conditions. Then
     (a)–(e), the headline (f), and (g).
3. *Layer 3, constant families, thin functions and torsion shifts of gate products* (3.8–3.9).
   - 3.8: st(a), pl(a), em_T(a). Then (a)–(f), the private finite-level paragraph, (g)–(i) and the
     headline (j) given the class, and G2 as (k).
   - 3.9: Pad(E), lift, key, ψ, Ψ, μ_T(k, t). Then (a), (b), the height headline (c), and (d)–(f).
4. *Relation to the manuscript* (filed §10, items (1)–(6); C9).

**What it does not own** (C8). Everything that the filed "Owned elsewhere" paragraph lists, at the
ids of the Suppliers table.

**Additions to suppliers.** None. The filing asks none ("It adds no statement to another roadmap").
I checked every object the routes take from a supplier, and each is stated where the filed text
cites it, or at the corrected id of C2 (report). This includes the entry formula of mat_A on lanes
that need not be finite, which §8's finite level uses: EllipticCurveEnvironmentsPartVII's brief (its
C4) states 4.4(c)–(e) on arbitrary lanes for this part.

## Final targets

Notation is the filed text's after C3. Write Br_T(u) for the branch family of a Galois family u (the
filed B_T(u); the design may choose another symbol). A Galois family u is uniformly stamped at
r ∈ ℝˢ if every u_σi is stamped at r (Part III §7); it is safe if it is uniformly stamped at
Q_100000000.

1. **Exchange with an integer inflation** (filed §2(f), item 1.2(f); headline). Let P be an internal
   integer matrix on Spect, and u, u′ Galois families with u_σj = u′_σi for every σ whenever
   P(i, j) ≠ 0. Then vert(F)·Br_T(u) = Br_T(u′)·vert(F), where F = E_Rest(P) is P read over K_E, tensored
   with the identity on Rest (SimultaneousVerticalRestriction 1.2, Definition (3)), a matrix of
   main(z). No bound on u, u′ is assumed. Status: T1. Locator: OAI26lib Freeze/Torch (branch_hawser).
2. **The price of a uniformly stamped family** (filed §3(c), item 1.3(c); headline). If u is
   uniformly stamped at r, then priceB(Br_T(u)) ≤ r + φ_E/W₀, with φ_E the overhead of Part III §8 and
   W₀ = pencilWidth. Status: T1. Locator: Freeze/Safe (Signal.price).
3. **Safety under bounded steps** (filed §4(e), item 1.4(e); headline). If the steps k are tunable,
   that is |k_i| ≤ shearBase·Q_80000000 for every i ∈ Spect, then ρ_T(k) = π_T(k)·unif(μ_T(k)) and
   unif(μ_T(k)) are safe. Status: T1. Locator: Freeze/Safe (rock_safe, flag_safe).
4. **Multiplication of global automorphisms** (filed §6(g), item 2.6(g); headline). Let
   gl_T(s, u) = pilot(s, Br_T(u)), the automorphism of the cold slot X(s) of main(z)
   (SimultaneousVerticalRestriction 2.10, Definition (3), with its identity fallback). If s is live and
   u, u′ and u·u′ are safe, then gl_T(s, u·u′) = gl_T(s, u)·gl_T(s, u′). Status: T1. Locator:
   Freeze/Wind (Torch.cold_mul).
5. **Multiplication of local automorphisms** (filed §7(f), item 2.7(f); headline). Let
   loc_T(s, p, m, u) = pilot_Y(s, p, m, atPrime(p, Br_T(u))) (SimultaneousVerticalRestriction 2.10,
   Definition (5)). Assume the landing conditions at (s, p, m): s live, p in the menu of main(z),
   Test(E, p), and M_ok(m), that is |load(shift m)| ≤ v(d_z). If u and u′ consist of units over p (every
   u_σi(q) is nonzero with ‖e(u_σi(q))‖ = 1 for every embedding e : K_E → ℂ_p, internally), then
   loc_T(s, p, m, u·u′) = loc_T(s, p, m, u)·loc_T(s, p, m, u′). Status: T1. Locator: Freeze/Wind
   (Torch.hot_mul).
6. **Multiplication on constant families** (filed §8(j), item 3.8(j); headline). Given the class of
   place data (LocalDifferentsThroughEmbeddings 3.8(b)): for a live slot s and nowhere-zero thin board
   functions a, b (Part III §9), gl_T(s, pl(a·b)) = gl_T(s, pl(a))·gl_T(s, pl(b)), where pl(a) is the
   Galois family constant equal to a. Status: T1 given the class. Locator: Freeze/Plain
   (cold_plain_mul).
7. **Heights are unchanged by torsion shifts** (filed §9(c), item 3.9(c); headline). For every
   environment E, every tuple of lifts y, every t ∈ Pad(E), every i ∈ I_E and every c′ ∈ ℕˢ:
   h(res_c′((y + lift(t))(i))) = h(res_c′(y(i))). Here lift(t) takes each t_i to its representative in
   [−1/2, 1/2)². Neither the master level of y nor c′ | d is assumed. Status: T1. Locator: Freeze/Swell
   (padLift_height).
8. **G1 — units at the primes above p** (new clause 2.5(i); the general form behind the definition of
   2.5).
   - Statement. Let K be a number field, p a prime and x ∈ K. Then x ≠ 0 and ‖e(x)‖ = 1 for every
     ring homomorphism e : K → ℂ_p if and only if x is a unit at every prime of O_K above p: the
     v-adic valuation of x is trivial for every height-one prime v of O_K that contains p. No Galois
     hypothesis is needed.
   - Relation to the filing. Filed 2.5 defines "x is a unit over p" as the internal form of the left
     side. Its Definitions paragraph asserts the equivalence for Galois K and argues it from
     EllipticCurveEnvironments 4.13(a) and IdelicReciprocityCountsAndCyclotomicClassGroups 1.2(e). G1
     states the equivalence for every number field.
   - Route.
     - For e : K → ℂ_p, its prime 𝔭_e = {x ∈ O_K : ‖e(x)‖ < 1} contains p (Tau Ceti
       `RingHom.natCast_p_mem_padicPrime`).
     - ‖e(x)‖ ≤ ‖e(y)‖ exactly when the 𝔭_e-adic valuation of x is at most that of y (Tau Ceti
       `RingHom.norm_apply_le_norm_apply_iff`). Taking y = 1 in both directions, ‖e(x)‖ = 1 exactly
       when that valuation of x is 1.
     - Every prime v above p is 𝔭_σ for some σ : K → PadicAlgCl p (Tau Ceti
       `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`). Its composite e with the inclusion into ℂ_p
       has the same norms (Mathlib `PadicComplex.norm_extends`), hence 𝔭_e = v (Tau Ceti
       `RingHom.mem_padicPrime_iff`).
     - For x = 0 both sides fail, as some prime contains p (p is not a unit of O_K).
     - This is IdelicReciprocityCountsAndCyclotomicClassGroups 1.2(e) (the valuation of σ is that of
       v_σ), with the surjectivity of e ↦ 𝔭_e.
   - Lean form (for `Suggested.lean`; names checked at the pins, not elaborated in this job):

     ```lean
     theorem ne_zero_and_forall_norm_eq_one_iff {K : Type*} [Field K] [NumberField K]
         (p : ℕ) [Fact p.Prime] (x : K) :
         (x ≠ 0 ∧ ∀ e : K →+* ℂ_[p], ‖e x‖ = 1) ↔
           ∀ v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers K),
             (p : NumberField.RingOfIntegers K) ∈ v.asIdeal → v.valuation K x = 1 := by
       sorry
     ```

   Status: T1, argued here.
9. **G2 — the class discharged** (new clause 3.8(k)). §8(g)–(j) hold without the class of place data.
   - (g) If a is thin, then price(em_T(a)) ≼ Q_27000000.
   - (h) If a is thin, em_T(a) is Cheap.
   - (i) If a is nowhere-zero thin, Br_T(pl(a)) is ready, and for a live slot s the map of
     gl_T(s, pl(a)) is ver(s, em_T(a)).
   - (j) The multiplication law of target 6.

   Route: LocalDifferentsThroughEmbeddings 3.8(g) proves the class. Equivalently, run the filed routes
   with Part I 2.13(e), the unconditional scalar price of Part I's brief G3, in place of 2.13(d). The
   filed (g)–(j) stay final targets as filed (C5). Status: T1, argued here.

## Suppliers

**Merge order.**
- Placed in ORDER.txt (board checkout, 664 lines): EllipticCurveEnvironments (93),
  HyperfiniteLengthCategoriesPartII (528), HyperfiniteLengthCategories (530),
  HyperfiniteLengthCategoriesPartIII (531), RestrictionSpacesOfStations (625),
  RestrictionSpacesOfStationsPartII (636), RestrictionSpacesOfStationsPartIII (637),
  LocalDifferentsThroughEmbeddings (638), EllipticCurveEnvironmentsPartIII (639) and
  RestrictionToSynchronizedIntervalsPartII (656). IdelicReciprocityCountsAndCyclotomicClassGroups is on
  main.
- Not placed yet: SimultaneousTranslatedFlags (Part I), SimultaneousTranslatedFlagsPartII,
  SimultaneousTranslatedFlagsPartIII, SimultaneousVerticalRestriction, IndexBoundsOnSubquotientsPartII
  and EllipticCurveEnvironmentsPartVII.
- Place this roadmap after all of them, and before every consumer below.
- No supplier cites this roadmap as a supplier. The briefs of Parts I and II, SimultaneousVerticalRestriction
  and EllipticCurveEnvironmentsPartVII list it as a consumer. Part III's filed text names it only as
  what it leaves out. The other suppliers do not mention it. So there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| SimultaneousTranslatedFlagsPartIII | target #46405, claimed; filed text only | §§1–9, §10 (1), (2), (4), (6) as filed; expected ids in C2 |
| SimultaneousTranslatedFlags (Part I) | target #46270, brief on board main; DESIGN #47923 blocked | §12(a), (b) → 2.12(a), (b); §13(b), (d) → 2.13(b), (d) (2.13(d) given the class); 2.13(e) for G2 |
| SimultaneousTranslatedFlagsPartII | target #46360, brief on board main; DESIGN #47953 blocked | §11 → its "Relation to the manuscript" (comparison only) |
| SimultaneousVerticalRestriction | target #46177, brief on board main; DESIGN #47932 blocked | §1(a), (d), (f) → 1.1(a), (d), (f); §2 Definition (3) → 1.2 Definition (3); §4(a), (b), Test(E, p) → 1.4; §10 Definitions (1)–(5), (a), (b), (c), (e) → 2.10 |
| RestrictionSpacesOfStations | open PR #9131; ORDER 625 | §1 → 1.1; §2(a) → 1.2(a); §5(a) → 1.5(a); §7(c) → 1.7(c) |
| RestrictionSpacesOfStationsPartII | open PR #9230; ORDER 636 | §1(a), (b) → 1.1; §2(a)–(c) → 1.2(a)–(c); §6(a) → 1.6(a); §7 → 2.7; §9 (3), (5) → 3.9 (3), (5); §10 (Coherent, inertial, (8)) → 3.10; §11 (12), (14) → 3.11 (12), (14) |
| RestrictionSpacesOfStationsPartIII | open PR #9112; ORDER 637 | §4(a) → 1.4(a); added by C4: 0.14(a)(iii), 1.2(a), 1.2(c′) |
| IndexBoundsOnSubquotientsPartII | target, brief on board main; DESIGN #45371 blocked | §13(a) → 4.13(a) (Clears; total ≤ r for a nonempty family) |
| RestrictionToSynchronizedIntervalsPartII | board package (README on board main); ORDER 656; no content PR | §1(a) → 1.1(a); §2 → 1.2; §3(c) → 1.3(c); §9(a), (c), (d) → 3.9(a), (c), (d); §10(a)–(c) → 3.10(a)–(c); §11(a), (c) → 3.11(a), (c) |
| EllipticCurveEnvironments | open PR #9292; ORDER 93 | Notation → Conventions *Points and the torus*; §1(a), (b) → 1.1(a), (b); §12 → 4.12; §13(a)–(d) → 4.13(a)–(d), "Remark" → the Galois clause of 4.13(a) |
| EllipticCurveEnvironmentsPartIII | board design; ORDER 639 | §7 → 2.7 (h(P + Q) = h(P) for Q of finite order) |
| EllipticCurveEnvironmentsPartVII | target, brief on board main; DESIGN #47832 blocked | §4(b), (c), (e) → 4.4(b), (c), (e), on lanes that need not be finite (its C4) |
| LocalDifferentsThroughEmbeddings | open PR #9539; ORDER 638 | §5(c) → 3.5(c); §8(b) → 3.8(b); the instance → 3.8(g) (C2) |
| HyperfiniteLengthCategories | board design; ORDER 530 | §5 → 2.5; §8(b) → 3.8(b); §9(d) → 4.9(d); §10(a) → 4.10(a); §11(a), (c) → 4.11(a), (c) |
| HyperfiniteLengthCategoriesPartII | board design; ORDER 528 | §1(a), (b) → 1.1(a), (b); §2(c), (d) → 1.2(c), (d); §14(b), (c) → 5.14(b), (c) |
| HyperfiniteLengthCategoriesPartIII | board design; ORDER 531 | §13(c) → 3.13(c) (automorphisms as units, composition, action by images) |
| IdelicReciprocityCountsAndCyclotomicClassGroups | main | 1.2(e) (filed §1.2(e); also for G1) |
| RankAndOrderOfVanishing | open PR #7620; ORDER 61 | end goal, named only: 4.1 (P), 6.3(b) (C2) |
| ZerosOfEllipticLFunctions | open PR #7622; ORDER 619 | end goal, named only: 2.2, 4.2 (C2) |

**Citation form.** Follow Part I's and Part II's briefs.
- Sign the names that have an open PR or are on main: `RestrictionSpacesOfStationsPartII §3.11 (14)`,
  `LocalDifferentsThroughEmbeddings §3.8(g)`, `IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e)`.
- Board-only suppliers take the board's bare form on the Needs lines and in the Dependencies together,
  while they have no PR. These are Parts I–III, SimultaneousVerticalRestriction, IndexBoundsOnSubquotientsPartII,
  RestrictionToSynchronizedIntervalsPartII, EllipticCurveEnvironmentsPartIII and VII, and
  HyperfiniteLengthCategories I–III.
- Re-check `open-pull-requests.md` each round, and sign a name once its PR opens.

**Library, cited and not restated** (each name found in the pinned sources).
- Mathlib: `Matrix.blockDiagonal_apply`, `Matrix.blockDiagonal_one`, `Matrix.blockDiagonal_add`,
  `Matrix.blockDiagonal_mul`, `Matrix.kronecker_one`, `Matrix.diagonal_apply`, `Matrix.one_apply`,
  `add_smul`, `ciSup_le`, `map_inv₀`, `norm_inv`, `map_mul`, `norm_mul`, `mul_inv_cancel₀`,
  `mul_ne_zero`, `Nat.coprime_pow_right_iff`, `Ideal.inertia`, `Subsemiring.closure`,
  `Subsemiring.closure_induction`, `NumberField.absLogHeight₁`, `AddCircle`, `AddChar`, `smul_add`,
  `map_add`, `map_nsmul`, `IsOfFinAddOrder.nsmul`; for G1 `PadicComplex`, `PadicComplex.norm_extends`,
  `IsDedekindDomain.HeightOneSpectrum.valuation`.
- Tau Ceti: `NumberField.absLogHeight₁_eq_div`; for G1 `RingHom.padicPrime`,
  `RingHom.mem_padicPrime_iff`, `RingHom.natCast_p_mem_padicPrime`, `RingHom.norm_apply_le_norm_apply_iff`,
  `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`.
- The filed list also names `LinearEquiv.automorphismGroup` and `Submodule.torsionBy` for comparison.
  Keep them only if a route uses them. Cite every library declaration by name; the filing warns that
  its paths are those of a current copy, not of the pin.

## Consumers

These open board targets cite this part by filed id. All come later than this roadmap, and none
restates a clause of it. Their designs should translate the ids by C1.
- **SimultaneousTranslatedFlagsPartV** (#46648): §§1–2, 6, 6(b), 8, 8(a), (d), (i), (j).
- **SimultaneousTranslatedFlagsPartVI** (#46808): §§1, 2, 2(a), 4, 6, 8, 9, 9(d).
- **GaugeChangeByExchangePartIII** (#47618): §§1–7, 2(b), (c), (f), 3(e), 4(c), (d), 5(a), (b), (e),
  (f), 6(b), (c), 7(c).
- **FrobeniusShearsOnGridsPartVI** (#47367): §§1–6, 8, 2(b), (c), 3(a), (b), (c), (e), (f), 4(a),
  (d), 5(a), (e), 6(c). It names Freeze/Torch and Freeze/Wind as support, not restated.
- **CalibrationOfShiftedHeightPartII** (#47029): §§1–4, 6, 10, 2(e), (f), 3(e), 4(c), (e), 6(b),
  (c), (d), 10 (2), (4).

Further up, the programme ends in ZerosOfEllipticLFunctions 2.2 and RankAndOrderOfVanishing 6.3(b),
which are reached through the later parts and are named only (C2).

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1). Repository openai/math, commit
  25d68c0, file paper.pdf, Apache-2.0. Recorded in `sources.toml` as author-page, certified. Read
  through the sources service; the locators of C6 checked against the running heads. Comparison only.
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, commit
  25d68c0, Apache-2.0. Recorded in `sources.toml` as author-page, certified, keyed by Freeze/Wind.lean.
  - The six restated files: Freeze/Torch, Freeze/Safe, Freeze/Cooled, Freeze/Wind, Freeze/Plain and
    Freeze/Swell. Each was read through the sources service, as were the located files Pas/Cockpit/Pilot,
    Place/Complete, Freeze/Console and EC/Height.
  - None of the six contains `sorry`, `admit`, an axiom or `native_decide`, and every filed name
    locator points at the declaration it names (report).
  - Cited by path and declaration name, never by line.
- **S09.** J. H. Silverman, *The Arithmetic of Elliptic Curves*, 2nd ed., Graduate Texts in
  Mathematics 106, Springer, 2009, Chapter VIII, Section 9. Paywalled. Recorded as `uncertified`, cited
  by its locator only, for the comparison item (1) (C9).
- Mathlib and Tau Ceti, by declaration, at the pins (Suppliers).
- No other book or paper is needed: every route is written out, and G1–G2 come from the libraries and
  the suppliers. No text is missing, so no `needs-references.toml` was written.

## Risks

- **R1 — supplier readiness (a merge-order hold, not a design defect).** Six suppliers have no design
  accepted and no ORDER line yet: Parts I–III, SimultaneousVerticalRestriction, IndexBoundsOnSubquotientsPartII
  and EllipticCurveEnvironmentsPartVII. This part can be designed against their briefs and filed ids,
  but it cannot merge before them.
- **R2 — Part III is untriaged.** This part rests on Part III §§2–9 at every step. Its ids are not
  frozen by a brief yet (C2). If Part III's brief or design renumbers, the Needs lines here follow.
  Its filed text supports every clause this filing cites.
- **R3 — the internal universe.** Everything except G1 transfers through HyperfiniteLengthCategories
  I–III and needs archives and stations. That machinery is far above the libraries, so
  `Suggested.lean` carries only G1 (C10).
- **R4 — G1 was not elaborated.** This job may run no Lean command. Every name in G1's statement and
  route exists at the pins. The route uses `RingHom.padicPrime` for ℂ_p, which needs Mathlib's normed
  ℚ_p-algebra structure on ℂ_p; `PadicComplex.isUltrametricDist` is built from that structure. The
  design's elaboration must confirm the statement.
- **R5 — notation.** The filing has a dozen letter and word clashes, inside this part and against
  RestrictionSpacesOfStationsPartII and Part III (C3). A design that leaves one unresolved will be sent
  back.
- **R6 — sources.** OAI26BSD and OAI26lib are author-page and certified. They are machine-written and
  unrefereed, which does not matter here: every route is written out (T1), and the library is a
  locator only. S09 is uncertified and is used in the comparison only.
