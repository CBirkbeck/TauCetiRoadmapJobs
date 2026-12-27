Verdict: part-ii
Name: SimultaneousTranslatedFlagsPartIII
Base: SimultaneousTranslatedFlags
Owner: none

# Simultaneous translated flags, Part III: the clearing integer and stamps of every level at a job, the clearing of the matrices of a spectrum, resolutions and the cost of a label, labels of translation with the heights of their integer combinations, and functions on the board of the master job with tickets, one common denominator and thin functions

Filed as board issue #46405. The filed text (`packages/SimultaneousTranslatedFlagsPartIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C10 and to the general targets G1–G2 below. The report
(`reports/TARGET-SimultaneousTranslatedFlagsPartIII.md`) records the searches, the locator checks and
the clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is
false as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | SimultaneousTranslatedFlags | target #46270, triaged `design`; DESIGN #47923 blocked |
| II | SimultaneousTranslatedFlagsPartII | target #46360, triaged `part-ii`; DESIGN #47953 blocked |
| III | this roadmap | target #46405 |
| IV | SimultaneousTranslatedFlagsPartIV | target #46449, available; no triage file |
| V | SimultaneousTranslatedFlagsPartV | target #46648, available; no triage file |
| VI | SimultaneousTranslatedFlagsPartVI | target #46808, available; no triage file |

**Why `part-ii`.** The filing calls itself Part III of SimultaneousTranslatedFlags, and it continues
the family in the family's direction:
- it uses Part I's pointwise operations on internal arrays (2.12(a), (b)), the internal Weil height
  and its laws (2.13(b), (c)) and the clearing of block-diagonal matrices (2.14(a), (c));
- it uses Part II's boost, depth rates and unit rates (1.3(c), (e), (f));
- it starts where Parts I–II stop: they end with norms, heights, clearing on internal arrays and
  invertible Fourier multipliers, and this part opens with the stamps and the clearing integer that
  the clearing of the multipliers of later parts needs;
- Part I's brief asks that each later part be triaged `part-ii`, and the family's briefs take the
  roadmap's name as base (Part II's brief: Base SimultaneousTranslatedFlags).

The later parts plan the rest (branch matrices, the conditions on translated flags, pairs of points,
the score, and one family meeting all conditions). This part states no flag and no clause of M1
Theorem 4.16.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board (260 open `[Target]`/`[Design]` issues read in full), with main, with the 182
open roadmap pull requests and with the pinned Mathlib and Tau Ceti. The report has the detail.
- *No other filing restates any of the ten files* (RankCircuits/Freeze/{Purge, Ward, HWard,
  SpectrumWard, Price, Label, Console, Watch, Bill, Thin}). They occur elsewhere only in "cited as
  support, not restated" lists: STF IV names Bill, Console, Watch, Thin; PRS III names SpectrumWard
  and HWard; PIF VI names SpectrumWard; FSOG V and CSH II name Label; FSOG VI names Price.
  EllipticCurveEnvironmentsPartVII restates Freeze/Keys (its 4.4(e)), which this part transfers and
  does not restate; STF IV restates six other Freeze files.
- *Eight open targets cite this part by filed id* (Consumers). None restates a clause of it.
- *One shared definition, already settled by the supplier.* EllipticCurveEnvironmentsPartVI's brief
  plans, as its new clause 1.1(g) (its G3), exactly this filing's postage post_n(t) and stamps of
  level n and price t with their degree bound, values, monotonicity, products, Galois invariance and
  height bound, and asks this triage to cite that clause rather than define them again. This part
  does so (C3). That is one definition owned by the earlier roadmap, not two theories.
- *Neighbours, not overlaps.*
  - PointInsertionForFlagsPartVI (#46660) bounds rowPrice(mat(u)) through a clearing element built
    from the adelic cost; it cites 1.3(a), (c) here. G1 below is the common general lemma of its route
    and of 1.3(d).
  - PressureLawsAndTaggedPacketsPartXI (#8338) has "postage" and "stamp" for other objects (ECE VI's
    brief already lists the homonym).
- *Libraries.* Mathlib has `Nat.findGreatest` with its laws, `Nat.dvd_prime_pow`, the block diagonal
  and Kronecker laws and `Subsemiring.closure`; Tau Ceti has the p-adic norms of naturals. Neither has
  anything internal, a spectrum or its clearing, and no roadmap states the clearing of a spectrum.

## Corrections and conventions (binding)

- **C1 — ids.** Eight consumers cite this part by filed §k(x), across every filed section §§1–10
  (Consumers). Number the sections `L.k`, with the filed number k as minor id, and keep every clause
  letter and every numbered definition (§2, Definitions (1)–(3); §5, Definitions (1)–(3)).
  - Layer 1 = 1.1–1.3. Filed §1, the setting and notation, is section 1.1: STF IV, STF V, STF VI,
    FSOG V and FSOG VI cite "§1" (FSOG V for I_E).
  - Layer 2 = 2.4–2.5. Layer 3 = 3.6–3.9.
  - Filed §10 becomes the section "Relation to the manuscript" after Layer 3, as in Parts I–II. STF IV
    cites "Part III §10 (1), (2)", "(4)" and "(6)" in prose: keep the numbered items (1)–(6) and say
    once that the section is filed §10.
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once and say that "§n(x)", in the family's
    numbering, is clause (x) of the section with minor id n.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G1 is 1.3(e) and G2 is 2.5(g).
  - Name the layers by their mathematics, never "Layer 1 (§§2–3)". For example: Layer 1, "The
    clearing integer, stamps of every level and the clearing of spectra"; Layer 2, "Resolutions and
    labels of translation"; Layer 3, "Functions on the board: stamps, one common denominator and thin
    functions".
  - The dependencies force the filed order inside each layer (report): 1.3 needs 1.2; 2.5 needs 2.4;
    3.7 needs 1.2, 2.4–2.5 and 3.6; 3.8 needs 1.2–1.3, 3.6–3.7; 3.9 needs 1.2, 3.6–3.7. 1.2, 2.4 and
    3.6 need only suppliers and earlier layers. Layers 1 and 2 are independent of each other; keep the
    filed order.
- **C2 — supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate
  each citation once, to the ids in the Suppliers table. Every cited id exists there with the content
  the filing uses (report), with three exceptions:
  - "LocalDifferentsThroughEmbeddings §7 Remark" (the conversion to Arakelov degree) is clause
    3.7(f) at #9539, "Arakelov divisors (argued here)"; 3.7 has no Remark.
  - "EllipticCurveEnvironments §12 Remark" (filed §10(2), the normalisation of |ν|²) is the
    "Compare:" line of 4.12 at #9292; 4.12 has no Remark.
  - Filed §1 takes ℝˢ, ℤˢ and ℕˢ from HyperfiniteLengthCategories §§5–7, but the standard internal
    type αˢ is that roadmap's 2.4. Add HyperfiniteLengthCategories 2.4 to the needs of 1.1, as Part
    II's brief (its C2) does.
- **C3 — postage and stamps of level n are EllipticCurveEnvironmentsPartVI 1.1(g).** That brief's G3
  plans post_n(t) = arch t + n·reserve and stamps of level n and price t, with deg post_n(t) ≤
  t + n(1 + 2C²), the values t + n and 2n·log p, monotonicity in n and t, post_n(t) ≥ 0 for t ≥ 0,
  products adding levels and prices, Galois invariance and ht x ≤ t + n(1 + 2C²) for t ≥ 0.
  - Cite filed §2, Definitions (2)–(3), at ECE VI 1.1(g) and do not define them again. Filed §2,
    Definition (1) (the clearing integer D_n and a_n) stays here: no supplier has it.
  - Keep every clause letter of 1.2. In 1.2(b) and (e), cite 1.1(g) for the values, the monotonicity
    and the product law, and state here only what 1.1(g) does not: post_0(0) = 0, the additivity
    post_(n+m)(t + s) = post_n(t) + post_m(s), powers, finite products (the empty product is 1 at level
    0 and price 0), the archimedean bound |σ(x)| ≤ exp(t + n), and the integrality of D_n·x. 1.2(a),
    (c), (d) and (f) stay as filed.
  - 3.9(c) is the transfer of the height bound of 1.1(g); its route cites that clause in place of
    LocalDifferentsThroughEmbeddings §3.7(b), (e) with ECE VI 1.1(b).
  - Fallback: if ECE VI's design does not keep 1.1(g), state Definitions (2)–(3) and those laws here
    in 1.2, with the filed routes (Risks).
- **C4 — choices as data.** Filed §5, Definition (2) chooses once, for each job, a lift R_u(v) as in
  2.5(a); the collection's choice is the private `roundLift` (by `choose`). Follow EllipticCurveEnvironments'
  Conventions bullet *Choices as data*:
  - make the lift a datum, a family R of maps ℝ^r → ℝ² indexed by the jobs of E with [R(v)] ∈ Γ_d and
    |ν(d·[R(v)]) − v| ≤ C; 2.5(a) says such families exist;
  - the seed labels λ(·, s, i), the internal labels λ_l and everything stated about them (2.5(b)–(f),
    3.6(a), 3.7(f) and the headline 2.5(e)) hold for every such family, the internal statements
    for its transfer;
  - nothing depends on how the lift was chosen.
- **C5 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. The Conventions rename each clash once, mention the filed letter, and keep the letters that
  consumers cite (D_n, a_n, c_l(h), η_l(h), κ_l(c), K_col(t), ticket_l(c, j), H_E, den_E, β_E, φ_E,
  N₀, B) in the sense used here.
  - *A job.* Filed §§2–3 write J for a job and §5 writes u; J = Q_200 (RestrictionToSynchronizedIntervalsPartII
    1.2) and u is a function in §§3, 6–9, while j ∈ ℤˢ is the integer of 2.5(f) and of the tickets.
    Write a job with one letter free in this part (Part II writes j, which is taken here).
  - *σ.* σ : K → ℂ is an archimedean embedding in 1.2(e), 1.3(a) (LocalDifferentsThroughEmbeddings
    writes σ ∈ Arch K) and an element of Gal(K_E/ℚ) in 3.6–3.7. Keep σ for the embeddings and write
    Galois elements with the letter ECE VII's design adopts in 4.4(e) (not h, which is the height).
  - *C.* The constant C ≥ 100 of the base (2.5, 3.9(c)) and the internal index type C of 3.6 and 3.8
    (STF IV instantiates it as Spect). Rename the index type.
  - *h.* The height h(P) = |ν(P)|² and the Boolean argument h ∈ ★Bool of b_l(h), T(h), c_l(h), η_l(h)
    (2.4(c)). Rename the Boolean (ECE VII's brief renames truth values "side").
  - *s.* A price s ∈ ℝ (1.2), a spectrum s (1.3), the span s_l (2.4(d)) and s ∈ ℝ in 2.5. Rename the
    spectrum. S = expJ(3), and the field is K (or K_E), never S_k, as in Part II.
  - *a.* a_n (1.2, 1.3(d)), a ∈ K in 1.3(c) (same section), and a, a′ ∈ ℕˢ in 2.4(b). Rename the
    element of K.
  - *c.* c_p = 2 log p or 0 (1.2(a)), the resolution argument c ∈ ℕ of res_c, and c_l(h). Write the
    value at e of the reserve (ECE VI 1.1(b)) instead of a new c_p, or another letter.
  - *n.* The level n ∈ ℕ of a stamp and n ∈ ℤˢ in tilt(c, y, σ, n) (3.6). Write the integer argument
    of tilt as ECE VII 4.4(e) does.
  - *ϱ.* ϱ = std(r·C) in the route of 2.5(e) and ϱ = frameRadius (RestrictionToSynchronizedIntervalsPartII
    1.3(e); Part II). Rename the route constant.
  - *r.* r = r_E in §§1–6 and r ∈ ℝˢ in §§7–9 (the filing switches to r_E there). Write r_E for the
    rank throughout, or keep the filed switch with one sentence.
  - *D.* D_n here and Part I's depth D = d^(256+ℓ); K_col(t) is a number, not a field; b_l(h) is not
    the b of "b clears A at r" (RestrictionSpacesOfStations 1.2(a)) nor b_J; T(h) is not T = U^922 of
    RestrictionToSynchronizedIntervalsPartII 1.2. One sentence each.
  - *Words used elsewhere for other objects.* Keep the filed words, which consumers cite, with one
    Conventions sentence each:
    - *level*: the level n of a stamp, the internal type Level of rows (RestrictionToSynchronizedIntervalsPartII
      1.3) and the levels Γ_n of a base (EllipticCurveEnvironments 4.12; "master level" in 2.5 is this
      sense);
    - *resolution*: the integer c_l(h) (2.4(c)) and the point res_c(y) (2.5);
    - *ticket*: ticket_l(c, j) (3.7) is not the ticket of ECE VII 2.2(e);
    - *light*: an element with weil(a) ≼ W₀·B (3.9) is not a light family of divisors (ECE VII
      2.2(c));
    - *price*: the price of a stamp is not rowPrice or price (RestrictionSpacesOfStations 1.2, 1.5),
      nor Part II's rowPrice of Igneous/Rate (its unitRate);
    - *reserve*: the divisor of ECE VI 1.1(b), not Part II's Gram factor;
    - in Locators lines only: the Lean's `bill` (here β_E) is not LocalDifferentsThroughEmbeddings'
      bill x = prin x ⊔ 0, and the Lean's `Buoy` (nowhere-zero thin functions, 3.9(e)) is not a buoy
      of ECE VI 1.1(d)(iii).
- **C6 — locators.**
  - The manuscript (key OAI26BSD) is cited by printed number and page: Section 3.3.1 (from p. 31) with
    formula (3.5) (p. 36); Section 4.1.1, formula (4.1) and Definition 4.1 (p. 118); Definitions 4.2,
    4.3 and the paragraph after Definition 4.3 (p. 119); Theorem 4.16 (p. 125); Section 4.4.1
    (p. 128); Section 5.2.1 (p. 316); Definitions 7.27, 7.28 (p. 451). Printed pages equal page
    positions in this file. M1's reference [46] (Silverman) is named only as M1's citation.
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap. Cite
    OAI26lib by folder, file and declaration name in plain type, as Parts I–II do: purge, apron,
    purge_log, apron_eq, norm_purge, purge_coprime, floatCost, floatCost_purge, Ward, ward_of_clear,
    ward_of_twoWay, Ward.pow, ward_prod, Ward.arch, Ward.whole, rowHt_spec, den_finEmb, den_int,
    den_smul_int, finEmb_of_relPrime, float_clear, ward_clear, tick, tick_spec, encode, levelC,
    levelPrice, ySpan, labelCost, colK, rowPrice_centered, resolve, seedLabel, labels, IsLabel,
    labels_height, labels_height_single, console, gauge, chip, mark, tilt, listen, mat_full, cast,
    cast_full, rank, ticket, Watch, mark_watch, watch_mark_ticket, watch_tilt_ticket, groupOrder,
    denom, bill, fee, mat_clear, cast_hawser, cast_clear, foam, Light, Thin, ward_height, Thin.light,
    Buoy, and so on.
  - Private declarations: Freeze/Label exists_lift, roundLift and round_spec; Freeze/Console
    full_of_leftInv. seedLabel is `@[no_expose]`. Say so where they are cited.
  - The unnamed examples (Freeze/Price, four; Freeze/Watch, one) are not restated, as filed.
- **C7 — the clearing relations.** "b clears A at r" is the five-clause relation of RestrictionSpacesOfStations
  1.2(a) (b ≠ 0, b integral, bA integral, logHouse(b) ≤ r, rowHt(bA) ≤ r); its internal form is
  IndexBoundsOnSubquotientsPartII 4.13. "x is clear at level n" is EllipticCurveEnvironmentsPartIII
  2.5. Part I's C3 already separates the two words; repeat that sentence here.
- **C8 — boundaries in the Summary.** Say what this part does not state:
  - flags, branch matrices of families of board functions with their prices and actions, and every
    clause of M1 Theorem 4.16 (the later parts plan them);
  - post_n(t) and stamps of level n (ECE VI 1.1(g)), the reserve, clear numbers, quotes and gates
    with their prices (ECE III 2.5; ECE VI 1.1, 3.3);
  - spectra, Fourier kernels, the board, its keys and the matrices mat_A (ECE VII 4.4(a), (b), (e));
  - places, divisors, covering, deg, arch and ht (LocalDifferentsThroughEmbeddings 3.5, 3.7);
  - logHouse, rowHt, clearing and the internal station fields (RestrictionSpacesOfStations 1.1, 1.2,
    1.5; IndexBoundsOnSubquotientsPartII 4.13);
  - bd, Kronecker products and E_I (SimultaneousVerticalRestriction 1.1, 1.2);
  - the named sizes, job(E), the deck, the master grid and field(E) (RestrictionToSynchronizedIntervalsPartII
    1.1–1.4, 3.8);
  - the internal universe (HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII);
  - Part I's arrays, Weil height and block clearing; Part II's boost and rates.
- **C9 — the comparison with the manuscript.** Filed §10 checks out against M1 (report): item (1)
  reads Section 3.3.1.5 (the dyadic c, c_h and the factors four of 1/Q(1.10), 1/Q(1.134)); item (2)
  formula (3.5) and Section 4.1.1; item (3) Definitions 4.1–4.3; item (4) Section 4.4.1; item (5) the
  paragraph after Definition 4.3 and Section 5.2.1; item (6) Definitions 7.27–7.28. It stays a
  comparison in the author's words, with the locators of C6 and no status.
- **C10 — status words and Suggested.lean.**
  - Every filed section is "definitions; T1" or "T1", as filed; the headlines are T1. G1 and G2 are
    argued here (T1).
  - `Suggested.lean` states G1 and G2.
    - G2 needs Mathlib alone (`EuclideanSpace`).
    - G1 needs logHouse, rowHt and the clearing relation: import them from RestrictionSpacesOfStations'
      `Suggested` module (#9131 has `logHouse`, `rowHt`, `Clears`), as other roadmaps import their
      suppliers' `Suggested` modules. The spectrum is EllipticCurveEnvironmentsPartVII 4.4(a), which
      has no design yet. If its `Suggested` module exists at design time, import its spectrum.
      Otherwise write the spectrum's data and clauses (a K-algebra homomorphism mat, den > 0, (fin) and
      (arch)) as explicit hypotheses of the theorem, and do not define a spectrum again.
  - The filed headlines 1.3(d), 2.5(e), 3.8(e) and 3.9(d) need jobs, environments and the internal
    universe. Neither pinned library has these, and EllipticCurveEnvironments' `Suggested` module stops
    at bases. The headlines stay in the README; say so in "How to read the build".

## Scope

**What this part owns.** Three layers, in the filed order (C1).

1. *Layer 1, the clearing integer, stamps of every level and the clearing of spectra* (1.1–1.3).
   - 1.1: the setting. The notation taken from each supplier (C2), the finite level (an environment,
     a job, its field, test primes, grid) and the internal level (the named sizes, job(E), masterN,
     master, primeLog, field(E), boost, depthRate, unitRate, N₀, rank, I_E, the transferred height).
   - 1.2: the clearing integer D_n and a_n of a base; stamps of level n cited from ECE VI 1.1(g)
     (C3); (a)–(f), with the internal transfers in (f).
   - 1.3: rows and entries of the matrices of a spectrum at archimedean and finite embeddings
     ((a)–(c)); the headline (d); G1 as (e).
2. *Layer 2, resolutions and labels of translation* (2.4–2.5).
   - 2.4: the greatest power P(b, T, p, k) and its transfer enc; hor, ver, densities, targets,
     resolutions c_l(h) and η_l(h) with c_l(hor) | c_l(ver); the span s_l and the cost of a label κ_l;
     the column constant K_col and the centred unit rate.
   - 2.5: res_c, seed labels for a lift family (C4), integer combinations and their heights at the
     finite level ((a)–(d)); the internal labels, the master level and the headline (e), with (f); G2
     as (g).
3. *Layer 3, functions on the board* (3.6–3.9).
   - 3.6: the board Bd(E), the pad group, board functions, Act(E, L), gauge, chip, mark, tilt, listen,
     mat_A and bd_A, with (a)–(d).
   - 3.7: functions stamped at r and tickets, with (a)–(f).
   - 3.8: H_E, den_E, β_E and φ_E; clearing of mat_A(u) and of block-diagonal families, the family
     F_A(u), the integer inflation law (d) and the headline (e).
   - 3.9: light elements, thin functions, the stamp height bound (c), the headline (d) and the
     nowhere-zero thin functions (e).

**What it does not own** (C8). Everything that the filed "Owned elsewhere" paragraph lists, at the
ids of the Suppliers table, and post_n and stamps of level n (C3).

**Additions to suppliers.** None. The filing asks none ("It adds no statement to another roadmap"),
and the one shared definition is already planned at ECE VI 1.1(g) (C3). I checked every object the
routes take from a supplier, and each is stated where the filed text cites it (report).

## Final targets

Notation is the filed text's after C5. E is an environment (EllipticCurveEnvironments 4.13(c)); at
the finite level a job of E has index k, d = ℓ^k and field K; internally job(E), d = masterN(E),
M = master(E), K_E, W₀ = pencilWidth, S = expJ(3), N₀ = QN_210, B = Q_27000000 and the board Bd(E) are
those of 1.1 and 3.6.

1. **Clearing a spectrum** (filed §3(d), item 1.3(d); headline).
   - Data: a job of E with field K; a spectrum of K on a finite set L over Ω (EllipticCurveEnvironmentsPartVII
     4.4(a)) with matrices mat and denominator den; n ∈ ℕ, t ≥ 0, and u : Ω → K such that post_n(t)
     (ECE VI 1.1(g)) covers u(q) for every q ∈ Ω (LocalDifferentsThroughEmbeddings 3.7(c)).
   - Conclusion: den·D_n, read in K, clears mat(u) at 2·log den + a_n + t (RestrictionSpacesOfStations
     1.2(a)). In particular this holds when every u(q) is a stamp of level n and price t.

   Status: T1. Locator: OAI26lib Freeze/SpectrumWard (float_clear, ward_clear).
2. **Heights of integer combinations of the labels** (filed §5(e), item 2.5(e); headline). For a lift
   family (C4), every level l, every c ∈ ℕˢ with c | d and every v : I_E →ᵢ ℤˢ:
   |h(res_c(v·λ_l))/W₀ − |v|²·κ_l(c)| ≤ |v|²·κ_l(c)/S. Status: T1. Locator: Freeze/Label
   (labels_height).
3. **Clearing by the common denominator** (filed §8(e), item 3.8(e); headline).
   - Data: H_E = |Bd(E)|ₕ, den_E = H_E·D_(N₀) with cast β_E ∈ K_E, φ_E = 2·log H_E + a_(N₀); internally
     finite internal types L and Σ (the filed C, renamed under C5) of the lowest universe, Σ nonempty;
     A ∈ Act(E, L); r ∈ ℝˢ; u : Σ →ᵢ (Bd(E) →ᵢ K_E) with every u_c stamped at r (3.7).
   - Conclusion: β_E clears bd_A(u) at φ_E + W₀·r, in the internal sense of IndexBoundsOnSubquotientsPartII
     4.13.

   Status: T1. Locator: Freeze/Bill (cast_clear, with mat_clear and cast_bundle).
4. **Heights of thin functions** (filed §9(d), item 3.9(d); headline). If u is thin, then
   weil(u(p)) ≼ W₀·Q_27000000 for every p ∈ Bd(E), with weil the internal Weil height of Part I 2.13(b).
   Status: T1. Locator: Freeze/Thin (Thin.light, ward_height).
5. **G1 — clearing a spectrum by a common clearing element** (new clause 1.3(e); general form of 1).
   - Data: a number field K; a spectrum of K on a finite set L over Ω with matrices mat and denominator
     den; u : Ω → K; a ∈ K, nonzero and an algebraic integer; t ≥ 0 such that, for every q ∈ Ω and
     every σ : K → ℂ, a·u(q) is an algebraic integer and |σ(a·u(q))| ≤ e^t.
   - Conclusion: den·a clears mat(u) at 2·log den + max(logHouse(a), t).
   - Route: a·mat(u) = mat(a·u), mat being K-linear (ECE VII 4.4(a)); integrality by 1.3(c), second
     clause; logHouse(den·a) ≤ log den + logHouse(a) (RestrictionSpacesOfStations 1.1(a)); rowHt(mat(a·u))
     ≤ log den + t by 1.3(a); then rowHt((den·a)·mat(u)) ≤ 2·log den + t (RestrictionSpacesOfStations
     1.1(b)), and log den ≥ 0.
   - Instances. Filed 1.3(d) is the case a = D_n: by 1.2(c), D_n·u(q) is integral, and by 1.2(a)–(b),
     |σ(D_n·u(q))| ≤ D_n·e^(t+n) = e^(a_n+t) and logHouse(D_n) = log D_n ≤ a_n + t, so the bound is the
     filed one exactly. PointInsertionForFlagsPartVI's price bound is the case a = c it constructs from
     the adelic cost, with its bound r + 2·log q.
   - Why: the filed clause fixes the clearing element to the integer D_n of a job; the lemma holds for
     every number field, every spectrum and every common clearing element.

   Statable at the pins (C10) and a Suggested.lean headline.
6. **G2 — integer combinations of an approximate frame** (new clause 2.5(g); general form of
   2.5(b)–(d)).
   - Data: an abelian group A, r ≥ 1, an additive map ν : A → ℝ^r (Euclidean space) with
     h(P) = |ν(P)|², reals C ≥ 0 and s, and P_0, …, P_(r−1) ∈ A with |ν(P_i) − s·e_i| ≤ C.
   - Conclusion, for v ∈ ℤ^r and y = Σ_i v_i·P_i: (i) |ν(y) − s·v| ≤ r·C·|v|; (ii) if s ≥ r·C, then
     |h(y) − |v|²·s²| ≤ 3·r·C·s·|v|²; (iii) h(m·P) = m²·h(P) for m ∈ ℤ and P ∈ A.
   - Route: the filed routes of 2.5(b)–(d), which use only that ν is additive and the Euclidean
     estimates of Mathlib (`dist_sum_sum_le`, `dist_smul₀`, `PiLp.norm_apply_le`, `abs_norm_sub_norm_le`,
     `EuclideanSpace.norm_sq_eq`).
   - Instances: 2.5(b), (c) at A = T² with the base's ν and P_i = d·[λ(·, s, i)]; 2.5(d) is (iii) with
     d·[y] = c·[res_c(y)].

   Statable at the pins (Mathlib alone) and a Suggested.lean headline.

## Suppliers

**Merge order.**
- Placed in ORDER.txt (board checkout, 664 lines): EllipticCurveEnvironments (93), HyperfiniteLengthCategoriesPartII
  (528), HyperfiniteLengthCategories (530), RestrictionSpacesOfStations (625),
  LocalDifferentsThroughEmbeddings (638), EllipticCurveEnvironmentsPartIII (639) and
  RestrictionToSynchronizedIntervalsPartII (656).
- Not placed yet: SimultaneousTranslatedFlags (Part I), SimultaneousTranslatedFlagsPartII,
  EllipticCurveEnvironmentsPartVI, EllipticCurveEnvironmentsPartVII, SimultaneousVerticalRestriction
  and IndexBoundsOnSubquotientsPartII.
- Place this roadmap after all of them, and before every consumer below.
- No supplier cites this roadmap as a supplier. The briefs of Part I, Part II, ECE VI, ECE VII and
  SVR I list it as a consumer; the others do not mention it. So there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| SimultaneousTranslatedFlags (Part I) | triage brief on board main; DESIGN #47923 blocked | §12(a), (b) → 2.12(a), (b); §13(b), (c) → 2.13(b), (c); §14(a), (c) → 2.14(a), (c) |
| SimultaneousTranslatedFlagsPartII | triage brief on board main; DESIGN #47953 blocked | §3(c), (e), (f) → 1.3(c), (e), (f) |
| EllipticCurveEnvironments | open PR #9292; ORDER 93 | §1(a), (b), (d) → 1.1(a), (b), (d); §12 → 4.12 ("§12 Remark" → its Compare line, C2); §13(c), (d) → 4.13(c), (d) |
| EllipticCurveEnvironmentsPartIII | accepted board design (#47484); ORDER 639 | §5 → 2.5 (clear, two-way clear); §7 → 2.7 (h(nP) = n²h(P)) |
| EllipticCurveEnvironmentsPartVI | triage brief; DESIGN #47825 blocked | §1(a)–(c) → 1.1(a)–(c); §3(b), (c) → 3.3(b), (c); new 1.1(g) (its G3) for post_n and stamps of level n (C3) |
| EllipticCurveEnvironmentsPartVII | triage brief; DESIGN #47832 blocked | §4(a), (b), (e) → 4.4(a), (b), (e) (spectra, abs_chi, the board and its keys with den = (d²)^(r+2)) |
| LocalDifferentsThroughEmbeddings | open PR #9539; ORDER 638 | §5(c), (d) → 3.5(c), (d); §7(b), (c), (e) → 3.7(b), (c), (e); "§7 Remark" → 3.7(f) (C2) |
| RestrictionSpacesOfStations | open PR #9131; ORDER 625 | §1, §1(a), (b) → 1.1, 1.1(a), (b); §2(a) → 1.2(a); §5(a) → 1.5(a) |
| IndexBoundsOnSubquotientsPartII | triage brief; DESIGN #45371 blocked | §13 → 4.13 (the internal clearing relation) |
| RestrictionToSynchronizedIntervalsPartII | board package (README on board main); ORDER 656; no content PR | §1(a) → 1.1(a); §2, §2(b) → 1.2, 1.2(b); §3, §3(c), (d) → 1.3(c), (d); §4(d) → 1.4(d) (GridM); §8(a) → 3.8(a) |
| HyperfiniteLengthCategories | accepted board design (#45021); ORDER 530; no PR | 2.4 (C2); §5 → 2.5; §§6–7 → 3.6, 3.7; §6(a) → 3.6(a); §7(d) → 3.7(d) |
| HyperfiniteLengthCategoriesPartII | accepted board design (#45038); ORDER 528; no PR | §1(a), (b) → 1.1(a), (b); §14(b) → 5.14(b) |
| SimultaneousVerticalRestriction | triage brief on board main; DESIGN #47932 blocked | §1, Definition (1), (e), (g) → 1.1, Definition (1), (e), (g); §2, Definitions (1), (3), (f) → 1.2, Definitions (1), (3), (f) |

**Citation form.** Follow Parts I–II's briefs.
- Sign the names that have an open PR: `EllipticCurveEnvironments §4.13(c)`,
  `LocalDifferentsThroughEmbeddings §3.7(c)`, `RestrictionSpacesOfStations §1.2(a)`.
- Board-only suppliers take the board's bare form on the Needs lines and in the Dependencies
  together, while they have no PR: Part I, Part II, ECE III, ECE VI, ECE VII, HLC I and II, RTSI II,
  SVR I and IBOS II.
- If the section check refuses a bare name of a supplier that is neither in ORDER.txt nor in a PR,
  take its ids off the Needs lines, name it there without ids, and list it signed in that layer's
  per-section Dependencies paragraph, with a Conventions sentence that says so. Use one form per
  README.
- Re-check `open-pull-requests.md` each round, and sign a name once its PR opens.

**Library, cited and not restated** (each name found in the pinned sources; report).
- Mathlib:
  - `Finset.induction_on`, `Real.log_pow`, `Real.log_mul`, `Real.exp_add`, `Real.sqrt_pos`,
    `Real.sq_sqrt`;
  - `Padic.norm_p`, `Padic.norm_natCast_eq_one_iff`, `IsUltrametricDist.norm_add_le_max`,
    `NumberField.house`, `NumberField.house_eq_sup'`;
  - `Nat.findGreatest_spec`, `Nat.findGreatest_le`, `Nat.le_findGreatest`, `Nat.dvd_prime_pow`,
    `pow_le_pow_iff_right₀`;
  - `dist_sum_sum_le`, `dist_smul₀`, `PiLp.norm_apply_le`, `abs_norm_sub_norm_le`,
    `EuclideanSpace.norm_sq_eq`;
  - `Matrix.mulVec_mulVec`, `Matrix.blockDiagonal_apply`, `Matrix.blockDiagonal_one`,
    `Matrix.blockDiagonal_mul`, `Matrix.kronecker_one`;
  - `Subsemiring.closure`, `Subsemiring.closure_induction`.
- Tau Ceti: `TauCeti.norm_natCast_eq_norm_padic`, `TauCeti.norm_natCast_p` (NumberTheory/Padics/Basic).

## Consumers

These board targets cite this part by filed id. All are open and come later than this roadmap, and
none of them restates a clause of it. Their designs should translate the ids by C1.
- **SimultaneousTranslatedFlagsPartIV** (#46449): §§1, 2, 3(b) (its second clause), 4(c), (d), 5,
  5(f), 6, 6(a), (b), (d), 7, 7(a), (c)–(f), 8(a), (d), (e), 9, 9(e); §10 (1), (2), (4), (6) in prose.
- **SimultaneousTranslatedFlagsPartV** (#46648): §§1, 2, 2(d)–(f), 5, 6, 7(a), 8(a), 9(a), (b), (d),
  (e).
- **SimultaneousTranslatedFlagsPartVI** (#46808): §§1, 2(f), 4, 4(b)–(d), 5(f), 7, 7(a), (e), (f),
  9(e).
- **PointInsertionForFlagsPartVI** (#46660): §3(a), (c) (second clause). G1 is the general lemma of
  its route.
- **CalibrationOfShiftedHeightPartII** (#47029): §6 (the pad group).
- **FrobeniusShearsOnGridsPartV** (#47241): §§1 (I_E), 4(e) (K_col).
- **FrobeniusShearsOnGridsPartVI** (#47367): §§1, 4, 4(b)–(d), 5–8, 6(a), 7(a), (f), 8(a).
- **PresentationsOfRampStatesPartIII** (#47658): §§2, 2(b), (d)–(f), 3(b), (d).

The briefs of Part I, Part II, ECE VI, ECE VII and SVR I already list this part as their consumer.
SVR I's brief lists "§2 (Definitions (1), (2))" for it; this part uses §2, Definitions (1) and (3)
(E_L(P) in 3.8(d)), and its design should list Definition (3).

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1). Repository openai/math, commit
  25d68c0, file paper.pdf, Apache-2.0. Recorded in `sources.toml` as author-page, certified, with the
  locators of C6. Comparison only.
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, commit
  25d68c0, Apache-2.0. Recorded in `sources.toml` as author-page, certified, keyed by Freeze/Bill.lean.
  - The ten restated files: Freeze/Purge, Ward, HWard, SpectrumWard, Price, Label, Console, Watch,
    Bill, Thin; and Freeze/Keys, restated by ECE VII, read for the transfers of 3.6. Each was read
    through the sources service.
  - None of them contains `sorry` or an axiom, and every filed locator points at the declaration or
    block it names (report).
  - Cited by path and declaration name, never by line.
- Mathlib and Tau Ceti, by declaration, at the pins (Suppliers).
- No book or paper is cited, and none is needed: every route is written out, and G1 and G2 are proved
  from the libraries and the suppliers. Nothing was missing, so no `needs-references.toml` was
  written.

## Risks

- **R1 — supplier readiness (a merge-order hold, not a design defect).** Six suppliers have no
  design and no ORDER line yet: Part I, Part II, ECE VI, ECE VII, SVR I and IBOS II. RTSI II, ECE III
  and HLC I–II are board designs without a roadmap PR. This part can be designed against their
  briefs' and designs' frozen ids, but it cannot merge before them.
- **R2 — ECE VI 1.1(g)** (C3). The general postage and stamps are planned in that brief, not yet
  designed. If ECE VI's design drops them, 1.2 must state Definitions (2)–(3) and their laws, with the
  filed routes.
- **R3 — the internal universe.** Everything except 1.3(a)–(c), G1, G2 and the finite-level clauses
  of 1.2, 2.4(a), 2.5(a)–(d) and 3.7(b) transfers through HyperfiniteLengthCategories I–II at the
  collection's sizes. That machinery is far above the libraries, so Suggested.lean carries only G1
  and G2 (C10).
- **R4 — notation.** The filing has a dozen letter and word clashes (C5), several of them against the
  family's suppliers (σ, h, C, J, ticket, light, level, reserve). A design that leaves one unresolved
  will be sent back.
- **R5 — choices** (C4). Stating the labels for one chosen lift would make 2.5(e), 3.7(f) and their
  consumers depend on a choice function; the lift family must be a datum.
- **R6 — sources.** Both sources are author-page and certified. The formal library is
  machine-written and unrefereed. That does not matter here, since every route is written out (T1)
  and the library is cited only as a locator.
