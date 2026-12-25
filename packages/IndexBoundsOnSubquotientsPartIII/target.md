Verdict: part-ii
Name: IndexBoundsOnSubquotientsPartIII
Base: IndexBoundsOnSubquotients
Owner: none

# Index bounds on subquotients, Part III: interpolation data at a slot and a prime, ranks of product maps along common kernels, cuts of prescribed suffixes, and index nonincrease under a pivoted twist

Filed as board issue #45356. The filed text (`packages/IndexBoundsOnSubquotientsPartIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C9 and the general statement G1 below. The report
(`reports/TARGET-IndexBoundsOnSubquotientsPartIII.md`) records the searches, the checks of every
cited supplier id, of the formal library and of the manuscript.

The most important items:
- **The last part of a three-part family.** Part II's brief is merged on the board (`part-ii`, Base
  Part I). Part I's brief is in board pull request #45370 (`design`). This part uses ten ids of
  Part II and nothing of Part I. The supply runs I → II → III.
- **No duplicate, no merge.** No roadmap on main, no open roadmap pull request, no pinned library
  and no other board filing states interpolation data with a bandwidth law, suffix sandwiches, cuts
  of prescribed suffixes, the fee–cost balance or index nonincrease under a pivoted twist. None
  restates any of the fifteen library files (`EllipticRank/Shield/*`).
- **C3, cite instead of reproving.**
  - §4(a) is HLC III §§12(c), 15(e), 16(d).
  - past(k) and its laws are RSI III §1's meet over an internal subset.
  - §4(c) is HLC III §17(e).
  - §4(d) is HLC III §19(c), as the filing itself notes.
  - The lane laws of §5(c) are RSI VI §10(b).
  - RSI III §4(a) states the case of two maps of §4(b). It is a comparison only.
- **G1, a general statement beside the filed ones.** Every plain plates with Pages, Gauges and Thin
  satisfy Wear, through the balance. The filed routes already prove this for root(t) inside §17(e).
  It becomes the new clause §16(d), with status T1.
- **C7, corrections.**
  - "vert" names two objects in §2: the constant branch family and verY.
  - "cut" names both notch(s, i) and the cut K(a).
  - "out" names both out(i) and out(κ).
  - B is both res(bar) and a matrix of the datum.
  - The §5(c) route cites the wrong clauses.
  - §19's status mixes a proof with the provenance of its hypotheses.
- **C4, direction.** §19 names where its three hypotheses are proved (RSS VI, IRP V, RSI VII–VIII,
  OIP III). These are provenance in prose and never go on a Needs line.
- **Checked.** All 22 library files named by the filing were read at commit 25d68c0:
  - every filed `file:line` range encloses the declarations it names;
  - no file contains `sorry` or an axiom;
  - the statements of Deck, Pivot, Sleeve, Wear, Balance, History and the headline match the filed
    wording.

  Every line of §20 agrees with M2 §19 (pp. 494–499). Every supplier id cited exists in the
  supplier's filed text with the content used.

## Scope

| Part | Roadmap | Subject (filed) | Board |
| --- | --- | --- | --- |
| I | IndexBoundsOnSubquotients | binomial interpolation matrices over a ring, the compression of twist defects, Cartesian factors, the compression of defects along a factor; headlines §§9, 13 | target #45354; brief in board pull request #45370 (`design`) |
| II | IndexBoundsOnSubquotientsPartII | heights of integer matrices, representation data, 0/1 diagonal idempotents, the averaging of a dimension over coordinates, the rank of a 0/1 diagonal idempotent (§12), bijective composites (§14) | target #45355; brief merged (board pull request #45369, `part-ii`) |
| III | this roadmap | the index comparison after a twisted interpolation; headline §19 | #45356 |

**Why `part-ii`.**
- The filing is the third part of one roadmap, under the family's name.
- The board's convention for the later parts of a family is `part-ii` with Part I as the Base.
  Part II's brief follows it, and so do the HyperfiniteLengthCategories,
  RestrictionSpacesOfStations, RestrictionToSynchronizedIntervals and
  OptimizationAlongIncreasingPaths parts.
- The part continues the family in its own direction. Part II represents integer matrices on
  length objects and computes the rank of a 0/1 diagonal idempotent. This part applies that rank to
  coordinate projections on the hot spaces of a station (§5(d)–(e)) and compares indices through
  them.
- Its Needs lines cite Part II §§6, 8(a)–(b), 11(c), 12(a)–(b), 14(a), (c2) and nothing of Part I.
  Part I's brief records the same ("takes nothing from this part directly"). As filed, "no part
  needs a later part".

**No merge, not a duplicate.** I compared the target, by mathematical object and by library file,
with every open target and design on the board, with main, with the open roadmap pull requests and
with the pinned Mathlib and Tau Ceti (report, "Searches"). The nearest objects:
- **RestrictionToSynchronizedIntervalsPartIII** (design #43243). It overlaps in two places, and
  neither is a merge:
  - Its §1 defines meet_s(Y) = ⋀_i (Y_i if i ∈ s, else ⊤) over an internal predicate s, with
    meet_(s+i) = Y_i ⊓ meet_s (§1(a)). The filed past(k) is meet_s at s = {i : hval i < k} and
    Y_i = ker f_i (C3).
  - Its §4(a) states rank⟨f, g⟩ = rank f + dim g(ker f), which is §4(b) for two maps. §4(b) is the
    count over a hyperfinite family along the flag of common kernels, which RSI III does not state.
    So the comparison goes into §4, with no supply edge for §4(b).
  - Its cuts (§§12, 18: forks, reach, exact length) are other objects.
- **HyperfiniteLengthCategoriesPartIII** (design #42875) owns rank–nullity, products and meets, the
  subadditivity of leakage over meets and the triangular rank bound. §4(a), (c), (d) here are
  instances of these (C3). §4(b), the exact count, is stated there in no form (checked §§7–19).
- **Part II** (#45355) owns the representation, the idempotents ε_c and the rank formula. §5 here
  instantiates them for the lanes of a station, as filed.
- **InternalWeakCurves** (design #43396) §19 has a "wear" and a "fee" (wear(U, p) =
  D(red(p, U), range i_p), fee = Σ wear). These are other objects with the same words (C6).
- **ExistenceOfInitialSquares** (design #45324) lists a class `WearTheory` among the six inputs of
  the initial-model step that it neither states nor supplies. That class lives in the collection's
  `ShaFiniteness`, the consumer side of this headline (`ShaFiniteness/Wear/Guard.lean`). It is a
  future consumer, not an overlap.
- Homonyms only:
  - Shield(d, c) in ActivationOfProjectedProductsPartIV–V;
  - the `D/Sleeve.lean` objects of RestrictionToSynchronizedIntervalsPartIV §14;
  - the stencils of RestrictionSpacesOfStationsPartVI §§3, 23, RestrictionToSynchronizedIntervalsPartVIII
    §13 and ExistenceOfInitialSquares;
  - "Frobenius-twisted interpolation" in ColemanPowerSeries (main);
  - the length categories (finite length abelian categories) of Tau Ceti's
    `CategoryTheory/Abelian/HaradaSai.lean`.
- **Libraries.** Mathlib has `LinearMap.ker_pi` (ker of a product map is the meet of the kernels)
  and McShane's extension `LipschitzOnWith.extend_real`. It has no count of the rank of a product
  map along common kernels and no discrete Lipschitz sandwich (searched). Tau Ceti has no length
  categories at a scale, stations, plates or tunes.

**What this part owns.** Six layers and a comparison, in the filed order. The dependencies force
the order with one exception. §4 needs nothing of §§1–3 and could stand first, but it keeps its
filed place (C1). The rest of the order is forced:
- §§5–8 use §4 (for §7(d)) and §1;
- §§9–11 use §§5–7;
- §12 uses §§4–6 and 9–11;
- §13 uses §§8, 12;
- §§14–15 use §§6–7, 9–11;
- §16 uses §§3, 8, 13, 15;
- §17 uses §§11–13, 15–16;
- §18 uses §§11, 16;
- §19 uses §§3, 16–18.

The filed layer titles use some library words ("lanes", "slot maps", "the spin"). Name each layer by
its mathematics (C1). Recommended:

| Layer | Filed § | Recommended title |
| --- | --- | --- |
| 1 | §§1–3 | Interpolation data at a slot and a prime; suffix sandwiches; the statement of index nonincrease under a pivoted twist |
| 2 | §4 | Ranks of product maps along the flag of common kernels |
| 3 | §§5–8 | Coordinate projections and their ranks; step threshold schemes; triangular matrices on the coordinate flag; 1-Lipschitz threshold profiles |
| 4 | §§9–11 | Clearing and change of lattice at a slot; the twist by tensor units; cuts of prescribed suffixes and their three indices |
| 5 | §§12–15 | The lower bound of the index after interpolation; fine schemes; the sandwich and gauge bounds |
| 6 | §§16–19 | The fee–cost balance; its splitting over spans and transport along a render; index nonincrease for a trial with a history |
| — | §20 | The manuscript against this part (comparison, no status) |

**Headlines.**
- §19: Wear(y) for every plain trial y with a history (RSI II §14(a)).
- §16(b): Pages, Thin and the balance for every datum give Wear.
- §15(a)–(b): the sandwich bound and the gauge bound.
- §12(d): the index after clearing is at most the index after the twisted interpolation.
- §4(b): the exact rank of a product map along common kernels.
- G1 (§16(d)): Wear for plain plates with Pages, Gauges and Thin.

**Boundaries.**
- *Imported by name and section, never restated* (Suppliers):
  - the framework of HLC I–III;
  - stations, plates, pages, tails, tensor units, HasOrder, spin and the gauge law (RSS I–III);
  - flights and suffix saturation (RSI VI §§10, 12);
  - fluency and the sound scan (RSI II §12), histories (RSI II §14(a));
  - tunes, portals, scopes, kit parts and renders (RSI I §§13, 15);
  - amounts at two scales and ranks through portals (OIP §7(a), OIP II §10(b));
  - the bar inclusion of mode change (SlotBundlesOfStations §1(c));
  - meets over internal subsets (RSI III §1);
  - Part II §§6, 8, 11(c), 12, 14.
- *Not in this part.*
  - Everything of Part I.
  - The construction of interpolation data and of suffix sandwiches. The collection does that
    outside the filed files (`ShaFiniteness/Wear`), and the bandwidth law is a field of the datum
    (M2's (19.8)).
  - The proofs of the gauge law, the sound scan, the rendering contract and the existence of
    histories (C4).
  - M2 Theorem 19.4 itself, the rounding for a real band, and §19.5 with Lemma 19.6. The filing
    records that they have no counterpart.

### Conventions (binding on the design)

- **C1. Section ids.**
  - No filing on the board cites this part by section yet. Part II's brief names this part as its
    consumer, without ids.
  - Keep §§1–20, every filed clause letter and the clause numbers of §11's pages. The minor id is
    the filed number:
    - Layer 1 = 1.1–1.3, Layer 2 = 2.4, Layer 3 = 3.5–3.8;
    - Layer 4 = 4.9–4.11, Layer 5 = 5.12–5.15, Layer 6 = 6.16–6.19;
    - the comparison is 7.20, or a "Comparison" section that keeps the number 20 readable.
  - G1 is 6.16(d).
  - If a check refuses ids that do not run contiguously, renumber, and map every filed `§k(x)` to
    its README id in one Conventions table.
  - In the route of §11(b)–(c), "(HLC-III §12(d), §4(a))" means HLC III §12(d) together with *this
    part's* §4(a). Write it so.
- **C2. Supplier ids and locators.**
  - Every supplier's brief keeps its filed numbers as minor ids. Cite `Supplier L.k(x)` once its
    README exists, and otherwise the filed `§k(x)` with the full roadmap name. Recheck each id at
    the README when the design writes (R1).
  - Spell supplier names out. The filed abbreviations (HLC, RSS, RSI, OIP, SBS, IRP) go into the
    Conventions table only.
  - Part II's README ids are fixed by its brief (its C1):

    | Filed citation | Part II README id |
    | --- | --- |
    | Part II §6 | 2.6 |
    | Part II §8(a)–(b) | 2.8(a)–(b) |
    | Part II §11(c) | 3.11(c) |
    | Part II §12(a)–(b) | 3.12(a)–(b) |
    | Part II §14(a), (c2) | 4.14(a), (c2) |

  - Hot-page clauses are cited as RSS II §11 with the clause number (for example RSS II §11,
    clause (20)). Flight-page clauses are cited as RSS II §10 with the clause number.
  - **M2 (OAI26TSF)** is cited by printed number and printed page. Printed pages equal page
    positions (running heads read on pp. 493–500). Never cite the filed "l." line numbers. The
    places:
    - §19.2, Definitions 19.2–19.3, (19.1)–(19.4) and Theorem 19.4, p. 494;
    - Definition 19.5, (19.5), §19.3, (19.6)–(19.7), p. 495;
    - (19.8) and the start of §19.4, p. 496;
    - the paragraphs on nonnegativity of the change in index and on superadditivity across a
      filtration step, p. 497;
    - the paragraph on the error after normalization (c_j, q = ⌈kf/W⌉) and the proof of
      Theorem 19.4, p. 498;
    - "Rounding the orders for a real band", §19.5 and Lemma 19.6, p. 499.
  - **The formal library (OAI26lib, commit 25d68c0)** is cited by file and declaration name, never
    by line. Write library names in plain type, so that the gate does not take them for
    pinned-library names. The filed ranges are correct (report) but are not README locators. The
    abbreviations S = `lean/OAI/NumberTheory/EllipticRank/Shield`, ER and RC may stay, with their
    paths written once.
  - Both the manuscript and the library are machine-written and unrefereed. They are comparisons
    and locators, never route inputs.
- **C3. Instances of supplier statements: cite, do not reprove.** Each item becomes a recall line
  or a one-line bridge that cites its source. The ids stay, because later sections cite them.
  - *§4(a).* Its first clause is HLC III §12(c), the identity dim ker f + rank f = dim X. Its second
    clause is HLC III §16(d) (ker Πf = ⋀ ker f_i) with the membership of §15(e). Its third clause is
    RSI III §1(a) for past(k).
  - *past(k).* Define it as RSI III §1's meet_s(Y) with Y_i = ker f_i and s the internal predicate
    hval i < k. The step past(hval i + 1) = past(hval i) ⊓ ker f_i is RSI III §1(a)
    (meet_(s+i) = Y_i ⊓ meet_s), since {j : hval j < hval i + 1} = s + i. This makes RSI III a
    supplier, through §1 only (Suppliers).
  - *§4(c).* It is HLC III §17(e), third inequality (D(W, ⋀U) ≤ Σ D(W, U_i)), at W = ⊤ and
    U_i = ker f_i, with §16(d) and D(⊤, ker f) = rank f (HLC III §12(c)–(d)). The filed route
    through (b) may stay as a remark.
  - *§4(d).* It is HLC III §19(c), second sentence, read with the scores w_i = hval i,
    Z = range Πf, a_i = Πf∘m_i and b_i = eval_i. Then b_i∘a_j = f_i∘m_j vanishes for i ≠ j with
    hval i ≤ hval j, which means hval i < hval j. The filing's own Known paragraph says so. State
    (d) as that recall. The library's route through (b) may be named as the Lean's.
  - *§4(b), the case of two maps.* This is RSI III §4(a), first clause. It is a comparison line
    only, because §4(b) is the general hyperfinite count.
  - *§5(c), the lane laws.* lane(0) = 0, additivity, lane(1) = id and lane(AB) = lane(A)∘lane(B)
    are RSI VI §10(b) (under FliesV, verY is additive and multiplicative, verY(1) = id, and with
    FlightPage it vanishes at 0). Read it at front A, with §5(b) (FliesV of front A, and front a
    ring map). The library proves them by the corresponding verY lemmas (Lane.lean: lane_zero,
    lane_add, lane_one, lane_mul). The filed citation "clauses (12)–(14) of RSS II §11 for fly of
    0, of sums, of 1 and of products" is replaced (C7). FliesV of front A is RSS III §6(a) for the
    OK matrix fromInt(A) (RSS II §18(b)), as filed.
  - *§7(b), §10(a).* Bijectivity of composites is Part II §14(a), and multiplication by w is
    Part II §14(c2), as filed.
  - *§18(a).* OIP II §10(b), cited with no route of its own, as filed. §18(c) uses OIP §7(a)
    (Span preserves ≤).
  - *§14(a).* Leakage is monotone when U ≤ V ⊔ W. It follows from HLC III §8(a)–(b) in two lines.
    Keep it, citing those clauses.
- **C4. Direction.**
  - *Needs lines cite only:*
    - earlier sections of this part;
    - Part II (the ids of C2);
    - HLC I, II and III; RSS I, II and III;
    - RSI I §§13, 15; RSI II §§12, 14(a); RSI III §1; RSI VI §§10, 12;
    - OIP §7(a); OIP II §10(b); SlotBundlesOfStations §1(c);
    - Mathlib.
  - *Provenance, in prose only, never on a Needs line.* §19's paragraph on where the history and
    its three inputs come from:
    - RSS VI §§30(c), 31 (the gauge law proved);
    - IRP V §§24(b), 25(c), 27 (the gauge law carried);
    - RSI VII §25 and RSI VIII §19 (the sound scan);
    - OIP III §§17(c), 20, 22 (the render and the rendering contract);
    - RSI VIII §§18(e)–(f), 20, 21 (the history produced, and the deep terms PrismAPI, WAPI and
      the statements on zeros of zeta functions behind §21).

    None of these is used by any route here. §19 takes the history as a hypothesis, and the history
    is defined at RSI II §14(a). Write the paragraph as "where the hypotheses come from", separate
    from the route.
  - *Comparisons only.*
    - FunctionSpacesOnDomainsAndBoundaries §3.3 (McShane's extension through
      `LipschitzOnWith.extend_real`), in §8, as filed.
    - RSI III §4(a) (C3).
    - The manuscript.
  - *Never cited:* Part I, and any consumer.
  - *No cycle.* No supplier's filed text or brief names this part. Part II's brief names it as a
    consumer.
- **C5. Statuses as filed, with one rewording.**
  - Keep the filed statuses:
    - definitions; T1 for §§4, 5(b)–(e), 6(c)–(d), 7(a), (c)–(d), 8(b)–(c), 10, 11(c)–(f), 12,
      13(a), (c), (d), 14–17, 18(b)–(c);
    - T1 given cited for §7(b);
    - T2 for §§9(b)–(e) and 13(b), where the comparisons of scales are the Lean's;
    - cited for §18(a).
  - §19's filed status "T1 given the three inputs" mixes a proof with a provenance. §19 is a
    theorem with the history among its hypotheses, proved from §§16(b), 17(f) and 18(c): status T1.
    The three inputs are fields of the history, and the provenance paragraph of C4 records where
    they are proved.
  - T2 means the statement is exact and the route names the Lean's steps in order. The design
    writes out every inequality it can and names the rest as the Lean's.
  - I checked the routes of §§4, 8(b)–(c), 13(b)–(c), 14(b), 15(a)–(b), 16(b) and 17(e)–(f)
    inequality by inequality, against the Lean, and found no error (report).
- **C6. One name per object.** One Notation table fixes the following names.
  - *Clashes inside the filing.* Each must be resolved in the README.
    - B: res(bar) (RSS II §4), in Free(T, B, ·), Im_(B/2) and late, and the matrix B of the datum
      (§1(b), lane(B), twist = lane(s, sep, B)). Give the matrix another letter.
    - vert: see C7(a).
    - cut: cut(i) = notch(s, i), a slot (§9(a)), and the cut K(a) of prescribed suffixes (§11).
      Call notch(s, i) the notched slot and keep "cut" for K(a) and Q(a).
    - out: out(i) = cut(atTime i) (§11(a)), and out(κ), the output plates of kit parts (§§18–19).
      Rename the first.
    - W: the matrix w·1 (§7) and the subobject W of a sandwich (§3). U: the upper triangular
      matrix and subobjects U (§§4, 9(d), 14).
    - F: the decoder matrix and the render F (§§18–19). L: the lanes and the scale L of a tune
      (§18(a)). C: changeY(s, p, canon, sep) (§1(d)) and the length category C (§4).
    - p: the prime and the profile p (§§8, 13, 16–17). t: the datum, the tune t (§18(a)) and the
      thickness s.t. s: the slot and the scope s (§19).
    - m: modes, the height m of a profile (§8), the order m(s) and the family m of §4(d).
      n: the station parameter n and the number of blocks n of a scheme (§§6, 8, 13).
    - k: the spin exponents k : L → ℤˢ and k ∈ ℕˢ in past(k). f: the spin's f : J → (Gal → K),
      the maps f_i of §4 and the endomorphisms f of §§11–14.
    - d: the bandwidth order (§1(c)), the scale d of z (§9(a)), the labelling d (§5(e)) and the
      span d (§17). c: labellings and the span c.
    - a, b: schemes, the exponent a ∈ ℕˢ and the button b of the sandwich clauses (§3(a)), and the
      span b. R: the clearing map R(s′), the residue field R_G and the ring R of the bandwidth law.
    - K: the station field and the canonical cut K(a).
  - *Words that other roadmaps of the family use for other objects.* Record these once.
    - wear, fee: InternalWeakCurves §19 (wear(U, p), fee(U)). Write "index nonincrease under a
      pivoted twist" and "the index after the twisted interpolation". The Lean's Wear and fee may
      each appear once as aliases.
    - probe: HyperfiniteLengthCategories §8(b) (testable types of level 3). Part I's brief (its C7)
      already renames probe. Do not use it for the cut.
    - scan: the sound scan (RSI II §12(b)) is a different object from the three "scans" of §11.
      Call the latter indices or leakages of ranges.
    - twist: RSS II §6's twist(m, e) of a mode. Rename §11(a)'s twist = lane(s, sep, B).
    - push, pull: the push and pull of wire maps (HLC III §12(e)). Rename §11(a)'s push and pull.
    - switch: Part II §11's switch sw_c. Rename §6's button switch(i).
    - rows: RSI III §4(b)'s rows(p, v). The rows f_i here are other maps.
    - root: InternalWeakCurvesPartII §4's root bundle, and the class Rooted (RSS III §12(b)). Rename
      §17's root(t) (for example "the datum read on z").
    - mask: Part II's mask ε_c is the object used here. RSS II §7's mask(f) is a local family, a
      homonym. Write proj or ε_c.
    - stencil, sleeve, deck, profile, board, covers, band, tile: the Lean's words. Each may appear
      once beside the mathematical name, as filed. Decks of SlotBundlesOfStations §8 and sleeves
      of RestrictionToSynchronizedIntervalsPartIV §14 are other objects.
  - The README must not cite a library name as if it were a Mathlib or Tau Ceti declaration.
    Declarations of `Suggested.lean` take names that collide with no supplier name.
- **C7. Corrections to the filed text.**
  - (a) *vert, two objects in §2.* The pivot's cross clause reads g·vert(M) = vert(M)·spin(t)
    "as branch families (vert(M) the constant branch family of M)". That vert is RSS II §2(a)'s
    constant branch family (the Lean's z.vert). The bijectivity clause "vert(M) : Sep → Sep is
    bijective" uses §1(d)'s vert(M) = verY(s, p, sep, sep, M) (the Lean's Deck.vert). The Lean
    has both (API.lean, Pivot: cross and bij). Give them two names. §14(d)'s route then reads:
    br(g)∘verY(M) = brY(g·const(M)) = brY(const(M)·spin) = verY(M)∘gw.
  - (b) *§5(c)'s route.* Replace "clauses (12)–(14) of RSS II §11 for fly of 0, of sums, of 1 and of
    products" by RSI VI §10(b) (C3). §11's clauses (12)–(14) state fly of 1, of sums and of
    products, with no clause for fly of 0.
  - (c) *§19's status.* Reword it as in C5.
  - (d) *Locators.* The filed `file:line` ranges become declaration names (C2). The filed "l."
    lines of M2 become printed pages (C2).
- **C8. The comparison (§20), checked against M2.**
  - Every line of §20 agrees with M2 at the pages of C2 (report):
    - the binomial matrices G_σ(i, j) = (σ⁻¹θ)^i·C(i, j) of Definition 19.2;
    - M(l) and (19.1), with vol the complementary count;
    - L′ of (19.2);
    - Theorem 19.4, a bound on the degree lost by Π = G_0·M(l);
    - the slope (19.3) and (19.4);
    - Φ ≤ d_p·μ·α of (19.5) and the bound d_p·μ·q/k of (19.6);
    - binomial inversion (19.8);
    - nonnegativity, superadditivity, and the normalization c_j = min_(i≤j)(l_i + j − i) with
      its maximum against j + k − J and the rounding to multiples of q = ⌈kf/W⌉.
  - The filed normalization line may say the difference exactly:
    - M2 rounds one threshold sequence l down to the greatest sequence with increments 0 or 1,
      c_j = min_(i≤j)(l_i + j − i). This costs up to αk, by (19.3).
    - §8(b) takes the least profile above the lower line lo, max_i(lo(i) ∸ (index(i) ∸ k)). The
      sandwich's slope clause keeps it under hi with no slack.
  - Part II's §15 compares M2 §§19.1–19.5 with its own sections, and Part I's §15 compares
    Definition 19.2. §20 here cites those lines and does not restate them.
- **C9. The acceptance test.**
  - *No headline can be stated at the pins.* §§1–3, 5–7 and 9–19 need length categories at a
    scale, R_G, stations, plates, pages, tunes and renders. All of these are board designs (R1).
  - *Statable now from Mathlib alone.* `Suggested.lean` states these standard forms, each a check
    of a filed statement. Use no `set_option`, no sorry'd data, and imports of the Mathlib modules
    needed only (no Tau Ceti module is needed):
    1. §4(b) over a field K, with V finite-dimensional, n : ℕ and f : (i : Fin n) → V →ₗ[K] W i:
       finrank (range (LinearMap.pi f)) = Σ_i finrank ((⨅ j < i, ker (f j)).map (f i)).
    2. §4(c): finrank (range (LinearMap.pi f)) ≤ Σ_i finrank (range (f i)).
    3. §4(d): for m : Fin n → V →ₗ[K] V with (f i).comp (m j) = 0 whenever i < j:
       Σ_i finrank (range ((f i).comp (m i))) ≤ finrank (range (LinearMap.pi f)).
    4. §8(b) over ℕ: for a finite type L, m : ℕ and index, lo, hi : L → ℕ with
       lo l ≤ hi l′ + (index l − index l′) and lo l ≤ m (truncated subtraction), there is
       p : ℕ → ℕ with p ≤ m, p i ≤ p j + (i − j), and lo l ≤ p (index l) ≤ hi l.
    5. §8(c) over ℕ, with the floors written as simple defs, for 0 < n:
       - lowTime(⌊k·n/(m+1)⌋) ≤ k ≤ highTime(⌊k·n/(m+1)⌋) for every k;
       - ⌊k·n/(m+1)⌋ < n for k ≤ m;
       - highTime(i)·n ≤ lowTime(i)·n + m, which is the filed width bound
         highTime(i) ≤ lowTime(i) + (m + 1)/n in a sharper integral form.
  - Each is true as stated (the report checks 4–5 against the library's squeeze_std, below, above
    and width, and 1–3 by the classical telescoping). None is a separate target. The design
    elaborates each against the pins with the commands its brief gives.
  - *Once the suppliers are on main,* `Suggested.lean` gains the headline §19, with §16(b) and G1,
    importing those roadmaps' `Suggested` modules.

## Final targets

Each filed section is a final target at the filed generality, with its filed status (C5). The
clauses that C3 turns into recalls are the exception. The filed text states the targets, and they
are not repeated here. Locators:
- `filed §k(x)` is a section and clause of the filed text;
- library locators are files of OAI26lib at commit 25d68c0, with the declarations read at that
  commit. S = `lean/OAI/NumberTheory/EllipticRank/Shield`.

| Id | Filed | Content | Status | Library (file: declarations) |
| --- | --- | --- | --- | --- |
| 1.1 | §1(a)–(d) | lines, buttons, select, front; interpolation data (encoder and decoder with F·E = w·1 and the charge condition, the triangular factorisation, the spin by tensor units, the bandwidth law); the associated maps | definitions | S/API: Line, Button, select, squareInt, front, Deck, spin, Sep, Can, br, vert, encode, decode, mask, C |
| 1.2 | §2 | pivots (C7(a)) | definition | S/API: Pivot |
| 1.3 | §3(a)–(b) | suffix sandwiches; Wear(z) | definitions | S/API: Sleeve, Wear |
| 2.4 | §4(a)–(d) | rank along the flag of common kernels; subadditivity; the triangular lower bound (C3) | T1 | S/Rank: ker_rank, mem_pi_ker, past, mem_past, rank_pi, rank_pi_le, le_rank_pi |
| 3.5 | §5(a)–(e) | Thin; lane and proj; front laws; the representation of Part II; rank of proj; rank of proj∘f for f commuting with lanes | definitions; T1 | S/Lane: Thin, Y, vv, lane, proj, front_zero, front_add, front_one, front_mul, flies, lane_zero, lane_add, lane_one, lane_mul, board, covers, proj_idem, proj_rank, proj_rank_comp |
| 3.6 | §6(a)–(d) | step threshold schemes, tiles, block projectors; orthogonality; recovery of membership from blocks | definitions; T1 | S/Stencil: Stencil, atTime, at_mono, depth, switch, tile, band, selected, depth, P, P_idem, P_zero, mem_of_P, map_mem_of_P |
| 3.7 | §7(a)–(d) | invariant subobjects of bijections; the matrices W, E, F, U, N, B on lanes; triangular vanishing; past(k) under N, W, B | T1; (b) T1 given cited | S/Triangle: invariant_set, mem_invariant, W, front_W, W_lane, W_bij, FE, F_bij, E_bij, NB, N_bij, B_bij, EU, U_bij, BN, U_zero, N_zero, N_past, W_past, B_past, B_diag |
| 3.8 | §8(a)–(c) | 1-Lipschitz threshold profiles; the squeeze; the low and high schemes of a profile | definitions; T1 | S/Mesh: Profile, squeeze_std (private), squeeze, mono, lowTime, highTime, bucket, low, high, below, above, cross, width |
| 4.9 | §9(a)–(e) | change and clearing maps, walk, late, wall; notched slots, trims, tails; their laws | definitions; T2 | S/Return: can, sep, change, steps, clear, R, walk, wall, late, load_steps, flies_change, flies_R, R_change, change_v, change_lane, R_v, R_lane, walk_lane, late_range, late_R, free_can, free_sep, R_ker, late_wall, v_wall, cut, trim, tail, endSep, tailMass, cut_le, cut_live, trim_surj, free_tail, R_endSep, return_suffix, trim_lane, v_tail, lane_tail, tail_anti; RC/Rectangle/Rates: change_bar |
| 4.10 | §10(a)–(b) | the twist by tensor units and its inverse; the twisted walk; rank comparison | definitions; T1 | S/Spin: negative, back, gw, hw, flies_spin, hw_gw, hw_bij, gw_bij, hw_proj, tilt, trim_tilt, tilt_proj, tilt_proj_rank |
| 4.11 | §11(a)–(f) | rows, the cuts K(a), Q(a), the three indices vol, cost, fee; monotonicity; invariance; the loss identities | definitions; T1 | S/Probe: out, spot, twist, pull, push, row, K, Q, scan, vol, cost, gated, fee, mem_K, scan_rank, dim_K, mem_Q, K_mono, Q_mono, scan_mono, dim_gap, vert_Q, W_Q, U_Q, pull_push, cost_eq, fee_eq, plain_loss, gated_loss |
| 5.12 | §12(a)–(d) | indices block by block; the formulas for vol and cost; cost ≤ fee | T1 | S/Lower: row_rank, scan_diag, weight, density_bounds, vol_formula, cost_sum, cost_formula, row_gated, gated_zero, fee_lower |
| 5.13 | §13(a)–(d) | weights sum to 1; the width of μ; fine schemes with volume gap ≤ ε | (a), (c), (d) T1; (b) T2 | S/Fine: span, weight_nonneg, weight_sum, spanNorm, norm_mod, mu_width, width, fine |
| 5.14 | §14(a)–(d) | monotonicity of leakage; gluing suffixes; encode keeps the index; the effect of a pivot | T1 | S/Suffix: leak_mono, Q_glue, encode_leak, pivot_Q, pivot_push, pivot_leak |
| 5.15 | §15(a)–(b) | the sandwich bound; freeness of separated tails and the gauge bound | T1 | S/Suffix: sleeve_bound, free_endSep, gauge_bound |
| 6.16 | §16(a)–(c); G1 as (d) | the balance; balance ⇒ Wear; fee as a fluency; G1 | definitions; T1 | S/Balance: Balance, wear_of_balance, path, path_flies, fee_fluency; G1 from S/Suffix gauge_bound, S/Fine fine, S/Probe scan_mono (no single declaration) |
| 6.17 | §17(a)–(f) | a datum on every span and on z; Thin passes to trials; cost splits exactly; fee splits under the sound scan; the bridge; the balance | T1 | S/Split: side, root, thin, cost_split, fee_split, bridge, balance |
| 6.18 | §18(a)–(c) | ranks through portals (cited); Span of cost and fee along a render; the balance descends | (a) cited; (b), (c) T1 | S/Main: up, cost, fee, balance; ER/Low/Cross: pi_rank; ER/Low/Amounts: Span.le |
| 6.19 | §19 | **headline:** Wear(y) for every plain trial y with a history | T1 (C5) | S/Main: wear; ER/Desk/History: History |
| 7.20 | §20 | M2 §19 against this part (C8) | comparison | none |

**The headline (6.19, filed §19).**
- *Hypotheses.* Let y be a plain trial with a history (RSI II §14(a)). That is:
  - plain rooted plates z, a rolling family r and a span b of z;
  - a scope s on the parameters of trial(r, b), kit parts κ on drop(s), and a render of
    trial(r, b) by κ at s;
  - pages of out(κ), with y = out(κ);
  - Gauges(z) and the sound scan of r;
  - log|L|ₕ moderate at the scale of s, and L testable.
- *Conclusion.* For every index data on the lanes, every interpolation datum t on y, every pivot
  (g, M) of t and every suffix sandwich (lo, hi, V, W) of t: leak(br(g)(encode W), wall) ≤
  leak(encode V, wall).
- *Class arguments.* The theorem has none beyond the history. The index data are quantified inside
  Wear.

### General statement beside the filed ones (principle 3)

- **G1. Index nonincrease on gauged plain plates** (new clause 6.16(d)).
  - *Statement.* Let z be plain plates with Pages(z), Gauges(z) (RSS II §18(c)) and Thin(z) (§5(a)).
    Then for every index data on L, every datum t on z satisfies the fee–cost balance (§16(a)).
    Hence Wear(z) holds (§16(b)).
  - *Route (T1).*
    - Let p be a profile of height span, and a, b schemes with small blocks and
      depth_a ≤ target ≤ depth_b. Let ε > 0 in R_G.
    - §13(d) gives schemes l, u with small blocks, depth_l ≤ target ≤ depth_u and
      vol(u) − vol(l) ≤ ε.
    - The slope of p (§8(a)) gives depth_l(i) ≤ target(i) ≤ target(j) + (i ∸ j) ≤ depth_u(j) +
      (i ∸ j). So §15(b) gives fee(u) − cost(l) ≤ vol(u) − vol(l) ≤ ε.
    - §11(d) gives fee(a) ≤ fee(u) and cost(l) ≤ cost(b), because depth_a ≤ depth_u and
      depth_l ≤ depth_b.
    - So fee(a) ≤ cost(b) + ε for every ε > 0, and fee(a) ≤ cost(b) in the ordered field R_G.
    - §16(b) gives Wear(z).
  - *Why it is general and is not the headline.* §17(e)'s route makes this argument for root(t) on
    z (the library's bridge, through gauge_bound, fine and scan_mono). The library has no
    declaration for the statement by itself.
    - The headline's plates y = out(κ) are not assumed gauged. Gauges is known only on z, which is
      why §§17–18 split over spans and transport along a render.
    - G1 needs neither Rooted, nor a rolling family, nor a render.
    - Both stay final targets.
  - *Instances.* The plates press(z) of RSS VI §31, which have Pages and Gauges there, satisfy
    Wear as soon as their lanes are thin. That is a remark, not a Needs edge (C4).
  - *Check left to the design.* §15(b) is stated for plain plates with Pages and Gauges, and §13(d)
    and §16(b) for plates with Pages and Thin. The design confirms that no cited step needs Rooted
    (none does in the filed routes: gauge_bound has the context plain plates with Pages, and fine
    and wear_of_balance need Pages and Thin).

No other filed statement is a special case of a more general one that the sources support:
- §4 holds in every length category at every scale, for every G-small family. Its classical form
  over a field is the check of C9, not a generalisation: a length category is not a category of
  vector spaces.
- §8(b) is the discrete, one-sided form of the McShane–Whitney sandwich for the asymmetric distance
  i ∸ j. A real-valued form on a quasi-metric space has no consumer and no source here, and Mathlib
  has the symmetric real form. Not added.
- The consumers in the collection apply Wear only with the trivial pivot (g = spin, M = 1;
  `ShaFiniteness/Wear/Guard.lean`). The filed general pivot is kept as filed.

## Suppliers

**The family.**
- **IndexBoundsOnSubquotientsPartII** (target #45355; brief merged). It supplies §6 (representation
  data), §8(a)–(b) (labellings, diag(c), ε_c and their laws), §11(c) (the averaging of a dimension
  over coordinates), §12(a)–(b) (the rank of a 0/1 diagonal idempotent, the mean of an indicator)
  and §14(a), (c2) (bijective composites, multiplication by an integer). Every id exists in its
  filed text with the content used. Its brief's C1 fixes the README ids (C2 here).
- **IndexBoundsOnSubquotients** (Base; target #45354, brief in board pull request #45370). Nothing
  of it is used.

**On the board, earlier in the merge order than this roadmap** (designs; none is in
`merge-order/ORDER.txt`, on main or in an open roadmap pull request). I read each cited section in
its filed text (report).

| Supplier | Board | State | Used here (filed ids) |
| --- | --- | --- | --- |
| HyperfiniteLengthCategories | #42849 | design, submitted | §5 (transfer), §6(c) ([n] and its value map hval), §7(d) (index data), §8 (testable types) |
| HyperfiniteLengthCategoriesPartII | #42868 | design, submitted | §1, §1(b) (≼, ≺), §2(d) (moderate, tiny), §6 (R_G, res, val), §7(d) and §12(a) (small types), §12(b) (residue sums), §13(e) (telescoping over [n]) |
| HyperfiniteLengthCategoriesPartIII | #42875 | design, submitted | §4 (length categories), §7(b), §8(a)–(b) (leakage), §12(c)–(d) (rank–nullity, leakage of images), §13(a), (c) (injective, surjective, bijective), §14(b) (leakage of subobjects, images and preimages), §15(c), (e) (products, meets), §16(d) (ker Πf = ⋀ ker f_i), §17(e) and §19(c) (C3) |
| RestrictionSpacesOfStations | #42910 | design, submitted | §§5–7 (station fields, primes, slots, μ, ν, m(s), settings; §7(c) lanes nonempty), §8(d)–(e) (rolls), §9 (free bars), §10(c) (exactness of free bars) |
| RestrictionSpacesOfStationsPartII | #42933 | design, submitted | §1 (live slots), §2(a)–(b) (mat, natMat, powMat, fare, load, vertical, atPrime, vert, IntegralAt), §4 (B = res(bar)), §6, §6(c) (modes, notch), §7 (plates and their maps), §10 clause (4) (flight page), §11 clauses (1), (4), (12)–(15), (20) (hot page), §16(a) (Pages, trials), §17(b)–(c) (tails), §18(a)–(c) (tensor units, intSquare, fromInt, HasOrder, spin, Gauges) |
| RestrictionSpacesOfStationsPartIII | #42932 | design, submitted | §2(a) (integrality), §6(a), (e) (flights, gap bills), §12(b), (d), (e) (Rooted, spans, amounts, rebased sheets with sharp and unit), §13(a) (rolling families, trial(r, b)) |
| RestrictionToSynchronizedIntervals | #43245 | design, available | §13(a), (c), (d) (tunes, Span, portals, mapping), §15(a), (c) (scopes, drop, kit parts, out, renders) |
| RestrictionToSynchronizedIntervalsPartII | #43244 | design, available | §12(a)–(b) (ray, fluency, the sound scan), §14(a) (histories) |
| RestrictionToSynchronizedIntervalsPartIII | #43243 | design, available | §1, §1(a) (meet over an internal subset; C3); §4(a) as a comparison only |
| RestrictionToSynchronizedIntervalsPartVI | #43278 | design, available | §10(b)–(d) (verY laws, powY commuting with restriction, the rank of powY), §12(a)–(b) (suffix saturation) |
| OptimizationAlongIncreasingPaths | #45327 | design, available | §7(a) (Span preserves ≤) |
| OptimizationAlongIncreasingPathsPartII | #45321 | design, available | §10(b) (ranks through portals) |
| SlotBundlesOfStations | #45331 | design, available | §1(c) (Im_(B/10) ≤ range changeY) |

**Provenance only** (C4, prose in §19): RestrictionSpacesOfStationsPartVI (#42956) §§30(c), 31;
InterpolationAtRetainedPlacesPartV (#43137) §§24(b), 25(c), 27;
RestrictionToSynchronizedIntervalsPartVII (#43277) §25; RestrictionToSynchronizedIntervalsPartVIII
(#43305) §§18(e)–(f), 19, 20, 21; OptimizationAlongIncreasingPathsPartIII (#45325) §§17(c), 20, 22;
RestrictionToSynchronizedIntervals §17 (the rendering contract, defined). Each id exists with the
content the filing gives it (report).

**Pinned libraries (cited by declaration).**
- Mathlib: `Finset.sup` and `Finset.le_sup` (§8(b), as filed).
- Mathlib for C9: `LinearMap.pi`, `LinearMap.ker_pi`, `Submodule.map`, `Module.finrank`,
  `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_map_le`, `Nat.div_mul_le_self`.
- Mathlib for comparison: `LipschitzOnWith.extend_real` (§8, McShane).
- Tau Ceti: nothing.

**Additions.** The filing asks no supplier for an addition, and the triage finds none needed. One
note for HyperfiniteLengthCategoriesPartIII's design, not a commitment: §4(b), the rank of a
product map as the sum of the dimensions of the images of the successive common kernels, holds in
every length category. If HLC III's README states it when this design writes, §4(b) cites it there.
RSI III §4(a)'s two-map clause would then be its instance.

**Merge order.** This roadmap goes after Part II and every supplier in the table. SlotBundlesOfStations
(and through it InternalWeakCurves I–II) is the deepest of them (R3).

## Consumers

- **No filing on the board and no open roadmap pull request cites this roadmap.** I searched the
  board's filed texts and briefs and `roadmaps grep` on main and at every open head (report).
  Part II's brief names this part as its consumer, which is the supply direction.
- **In the collection's Lean** the headline is applied in two places:
  - `ShaFiniteness/Wear/Guard.lean` (the theorem guarded, which applies wear to a play's history
    with the trivial pivot);
  - `EllipticRank/Down/Test.lean` (the theorem arithmetic, which builds Keeps from wear).

  No board target restates either file. A future target restating `ShaFiniteness/Wear` (the class
  `WearTheory` that ExistenceOfInitialSquares's brief lists among the inputs of the initial-model
  step), or the rank proof's `Down/Test`, is this roadmap's consumer, through 6.19 and 6.16.
- **Through those steps,** the filer's end goals: TateShafarevichFiniteness (on main), and
  RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open roadmap pull requests,
  `merge-order/ORDER.txt` lines 61 and 603). Their READMEs state them given named inputs, and none
  of them cites this family. There is no edge to them.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (M2) | §19.2, Definitions 19.2–19.3, (19.1)–(19.4), Theorem 19.4 (p. 494); Definition 19.5, (19.5), §19.3, (19.6)–(19.7) (p. 495); (19.8), §19.4 (p. 496); nonnegativity and superadditivity paragraphs (p. 497); normalization paragraph and proof of Theorem 19.4 (p. 498); "Rounding the orders for a real band", §19.5, Lemma 19.6 (p. 499) | `paper.pdf` in the authors' repository openai/math at commit 25d68c0; Apache-2.0; author-page, certified |
| OAI26lib | OpenAI, the formal library of the same repository, `lean/OAI/NumberTheory` | `EllipticRank/Shield/{API, Rank, Lane, Stencil, Triangle, Mesh, Return, Spin, Probe, Lower, Fine, Suffix, Balance, Split, Main}`; located: `EllipticRank/Low/{Cross, Amounts}`, `EllipticRank/Desk/History`, `RankCircuits/Rectangle/Rates`, `RankCircuits/Torque/Probe/Denominator`, `ShaFiniteness/Wear/Guard`, `EllipticRank/Down/Test` | same repository and commit; Apache-2.0; author-page, certified; read as text, nothing built |

- The keys are those of the family's other manifests. Both are recorded in
  `packages/IndexBoundsOnSubquotientsPartIII/sources.toml`.
- No book or paper is cited, as filed. The routes are written in the filing. The classical count of
  §4(b) needs no citation (C9 checks it).
- No text is missing, so there is no `needs-references.toml`.

## Risks

- **R1, suppliers not yet on main.** Every section except the standard forms of C9 needs
  HyperfiniteLengthCategories I–III, RestrictionSpacesOfStations I–III, RSI I–III, VI, OIP I–II,
  SlotBundlesOfStations and Part II. These are board designs, and none is merged or in the merge
  order. Until they are:
  - `Suggested.lean` states the standard forms of C9 only;
  - the design cites the suppliers' filed ids and rechecks each at the README when it writes.
- **R2, Part II's numbering.** This part cites ten ids of Part II. Part II's brief binds its design
  to them (its C1). If Part II's design renumbers anyway, the ids here must follow.
- **R3, merge-order depth.** §9(c) needs SlotBundlesOfStations §1(c) for one inclusion. That puts
  SlotBundlesOfStations, and through it InternalWeakCurves I–II, before this part. If
  SlotBundlesOfStations stalls, this part waits. The only alternative is for the design to write
  the inclusion from the inputs that SlotBundlesOfStations §1(b)–(c) use: RSS II §§10–11 (flight
  page (9), hot page (20)), RSS III §6(a), (e)–(f) and RSI VI §§10(a), 12(a). That would re-plan a
  supplier's statement. It is a fallback only, to be agreed in review.
- **R4, a machine-written, unrefereed source.** Triage read all 22 files at the commit. They have no
  `sorry` and no axiom, and every filed range encloses the declarations it names (report). Nothing
  was built. The library's `set_option synthInstance.maxSize`, `backward.isDefEq.respectTransparency`
  and `backward.inferInstanceAs.wrap.reuseSubInstances` must not be copied.
- **R5, names.** The clashes of C6 and C7(a) could make the README or `Suggested.lean` cite the wrong
  object. The worst cases are the two verts of the pivot, B, cut, out, wear/fee against
  InternalWeakCurves, and twist/push/pull/switch against suppliers.
- No foundation lies far above the library beyond the family's own framework, and every source is
  legally readable.
