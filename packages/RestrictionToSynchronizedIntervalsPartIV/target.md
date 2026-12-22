Verdict: part-ii
Name: RestrictionToSynchronizedIntervalsPartIV
Base: RestrictionToSynchronizedIntervals
Owner: none

# Restriction to synchronized intervals, Part IV: evaluation of a full cut from a slot at every width, stability under cheap branch families, graph masks and peers, a linear mesh of slots, the guard theorem, radix synchronization of the spread, the probe law, and the budgets and scales the guard theorem needs

Filed as board issue #42330. The filed text (`packages/RestrictionToSynchronizedIntervalsPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict, the
conventions C1–C8 and the general statements G1–G2 that bind the design. The report
(`reports/TARGET-RestrictionToSynchronizedIntervalsPartIV.md`) records the searches and the checks.

The most important items:
- **C1.** Three later parts of the family cite this part by its filed numbers: Part VI (§7(a)),
  Part VII (§§7–8) and Part VIII (§§11–16). Keep every section number, every clause letter, and
  the names Guards, guard, Rig, attuned, tube, cuff and the winding lemma.
- **C3.** Four objects the filing uses have owners that its "Owned elsewhere" list does not name:
  scalar(X, a) and Z_G (VerticalFluxReduction §1(a)–(b)), logUnit(n) and base(n)
  (InterpolationAtRetainedPlacesPartII §9), the powers U^I and X^I (ExtractionOfGaussianFlags
  §1(a)), and table(A) (InterpolationAtRetainedPlacesPartIII §1(b)). Cite them there.
- **C6.** The filing reuses k, n, W, L, step, row, noise, guard and probe for two objects each,
  sometimes inside one section. Give each its own symbol.
- **G1.** The bit-label calculus of §4 is the transfer of a statement about functions ℕ → R for
  every ring R. That statement is a final target beside the filed one. It is the one statement of
  this part that `Suggested.lean` can state at the pins.

## Scope

**The family.** RestrictionToSynchronizedIntervals has eight parts. This target is Part IV.

| Part | Roadmap | Target | State on the board | Subject |
| --- | --- | --- | --- | --- |
| I | RestrictionToSynchronizedIntervals | #42327 | triaged `design` (merged) | losses, proximal points, stations, portals and renders, the rendering contract, albums |
| II | RestrictionToSynchronizedIntervalsPartII | #42328 | triaged `part-ii` (submitted) | sizes, packets, the station field, filings, docks, the sound scan, the statement of the arrangement |
| III | RestrictionToSynchronizedIntervalsPartIII | #42329 | triaged `part-ii` (submitted) | pencils, vanishing of readings, scalars, paddles, marquees, the exact length of full cuts, the dial theorem |
| IV | this roadmap | #42330 | | hearing, branch stability, masks and peers, slot meshes, the guard theorem, radix synchronization, the probe law, budgets |
| V | RestrictionToSynchronizedIntervalsPartV | #42331 | available | subquotients by traces and frames, bindings of a synchronized cut |
| VI | RestrictionToSynchronizedIntervalsPartVI | #42332 | available | slot bindings, suffix saturation, spreads, joints, lens bindings |
| VII | RestrictionToSynchronizedIntervalsPartVII | #42333 | available | the rebased trial, good cuts, the gain law, mesh sales, nets, the upgrade |
| VIII | RestrictionToSynchronizedIntervalsPartVIII | #42334 | available | transfer along a chute, the flux request, the station from an answer, proofs of the headlines |

The family's three headlines are in Parts II and VIII (Part VIII §§19–21; the arrangement, stated
in Part II §14(b)). This part proves none of them. Part VIII applies this part's guard theorem
(§12), radix synchronization (§13) and probe law (§14(d)) to the cuts of its stations. It does so
in its §§4, 6, 8, 12 and 17: the station's rig and guard menu, its maps, the threshold step and
the receipt scale. Its §20 builds on these.

**Why `part-ii`.**
- The target is Part IV of a filed eight-part family and continues it in the same direction. It
  starts where Part III stops: full cuts of a marquee, their exact length and the dial theorem
  (Part III §18).
- Under the board's convention for the later parts of a family, Part I is the Base. Parts II and
  III of this family were triaged the same way, as were RestrictionSpacesOfStations II–VI and
  HyperfiniteLengthCategories II–VI.
- From Part I it takes only pocket scales (§12(a)), and it names the rendering contract (§17) in
  its Scope. From Part III it takes nearly everything in its §§3, 7, 11–13 and 15–18.
- The filed name fits and is used by no roadmap, pull request or package.

**No merge, not a duplicate.** I compared the target, by mathematical object and by library file,
with every open target and design on the board, with main, with the open roadmap pull requests and
with the pinned Mathlib and Tau Ceti (report, "Searches").
- *The library files restated here are named by no other filing.* They are
  `EllipticRank/Dense/{Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim}`,
  `EllipticRank/Rebase/{MM, Peer}` and `EllipticRank/ScaleOracle`.
  - Part III restates other files of the same folder (Torsion to Dial).
  - Parts V, VI and VII restate other files of `EllipticRank/Rebase` (Part VII thirty of them,
    among them `Rebase/Mesh`, the mesh sale). None of them restates MM or Peer.
  - Part VIII restates `Desk`, `Arrow`, `Shuttle`, `Ambient` and `Production`.
  - RestrictionSpacesOfStationsPartIII restates `Dense/{Grid, Bill}`, and
    InterpolationAtRetainedPlacesPartIII restates `Dense/GridOps`.
- *RestrictionSpacesOfStationsPartIII §10* defines restrict, mass, Sync and RadixSync. This part
  proves that the spread of an attuned cut satisfies them (§13(c)). It does not define them again.
- *RestrictionSpacesOfStationsPartII §19(a)* defines plus slots and the plus page. That live
  slots are plus slots (§1(a)) and that a slot below a plus slot is a plus slot (§9(d)) are
  stated nowhere else.
- *HyperfiniteLengthCategoriesPartV §1(c)* defines precision, ceiling, low scales and thin
  elements. §16 here proves that particular named scales are low or thin. HLC V states no such
  instance, and nor does HyperfiniteLengthCategoriesPartII §14.
- *Homonyms, not overlaps* (C6):
  - the Guard contract of InterpolationAtRetainedPlacesPartIII §25(c), the u-guarded matrices of
    RestrictionSpacesOfStations §3, the club guards of Part I §1 and the guarded elements of
    HyperfiniteLengthCategoriesPartV §1(c), against this part's guard menu;
  - `Bench`, `Echo`, `Pass` and samples in InterpolationAtRetainedPlacesPartIV `Bl/*`;
  - the rigs of SamplingFromExpandingNets;
  - the probes of HyperfiniteLengthCategories §8.
- *Libraries.* Neither pinned library has internal types, length categories, plates, slots or
  cuts. Mathlib's `Hyperreal` is an ultrapower of ℝ with none of this structure. The classical
  ingredients that the routes use are cited (C8).

**What this part owns, worked back from its uses in Part VIII.**
- Part VIII (its §§4, 12) needs three things:
  - a finite menu of endomorphisms of V(1) that is small at a scale;
  - that a cut of height 0 kept by the menu is attuned (§12);
  - that the spread of an attuned cut is radix-synchronised (§13(c)).

  It also needs the probe law (§14(d)), the budgets that make the menu small and the rig exist
  (§15), and that the receipt scale is low (§16(b), its §17).
- §12 assembles three ingredients:
  - the dial theorem (Part III §18(d)), which makes the cut full;
  - hearing at every width (§§1–3), from cues at the port width;
  - stability under every cheap branch family (§§4–6), which descends along forks of bit
    matrices. Both are needed at the finitely many mesh slots only, because stability transfers
    from a mesh slot to every plus slot (§§9–10).
- §§7–8 (graph masks under changes of width and slot, peers) are used by Parts VI–VII. §8(a)
  is also used by §9(c).
- §17 compares the part with the manuscripts and states nothing.

**Layers.** The filed layer titles are library words. The design names each layer by its
mathematics and keeps the filed section numbers (C1). Recommended:

| Layer | Filed § | Recommended title |
| --- | --- | --- |
| 1 | 1–3 | Evaluation of a full cut from a slot: from the port width to every width |
| 2 | 4–6 | Branch families read from binary labels, and stability under every cheap branch family |
| 3 | 7–10 | Graph masks under changes of width and slot; peers; a linear mesh of slots and transport of stability |
| 4 | 11–14 | A finite guard menu forces synchronization; the probe law of a quote |
| 5 | 15–16 | Size budgets for the guard theorem; named scales against the horizon |

**Order.** Each layer uses earlier ones, and the filed order is forced:
- §2 uses §1, and §3 uses §2;
- §6 uses §§3–5;
- §9(c) uses §8(a), and §10 uses §§1–2 and 9;
- §12 uses §§1–2, 6 and 10–11; §13 uses §§1–3 and 10–12; §14 uses §§1 and 13.

Layer 5 uses no other layer of this part. It stays last because its budgets are stated for the
menu of §11.

**Imported by name and section, never restated** (filed ids; once a supplier's README exists, use
its README id, C2):
- *Part I* (the Base): §12(a), pocket scales. §17, the rendering contract, appears in the Scope
  only.
- *RestrictionToSynchronizedIntervalsPartIII*: Z_G acting on objects and maps, and flat objects
  (§3, with §3(a)); the discrete mean value and the pocket rule for testable maps (§7(a), first
  clause, and §7(d)); readiness (§11); forks, samples(k) = 4k + 4, fork-readiness and descent
  along forks (§12, §12(b)); turnstiles (§13(a)); depth, paddles and paddle actions (§15);
  marquees, the hub, wheel, enter, spread (§16, §16(c)); cursor, link, the passage
  enter∘vx = act∘enter and flatness (§17); reach, parcel, full cuts with exact length and splice,
  ports, rows, cues, ad, notch, the dial and the dial theorem (§18(a)–(d)).
- *HyperfiniteLengthCategories* I: internal types, transfer, [n], testable types, legality
  (§§4–12, transfer §5, internal exp and log §7(c)). II: ≼_g, ≺_g, ≤ₐ_g, =ₐ_g (§1); scales,
  v(G), of(x), moderate, tiny (§2(b)–(d)); R_G and res (§6); small types (§7); the scale
  sequences, the horizon and the exponential gap (§14(a), (c), (d)). III: leakage, subobjects,
  maps, injective and bijective maps, subobjects as objects, products and joins (§§7–9, 12–17).
  V: precision, ceiling, low scales and thin elements (§1(c)).
- *RestrictionSpacesOfStations* I: the station field, Galois (§5); slots (§6, §6(b)); station
  parameters, n and the orders of v(sharp) (§7, §7(c)); whole objects and byMap (§13(b));
  heights as weights (§19(a), (c)).
- *RestrictionSpacesOfStationsPartII*: widths, live slots, loft, slotCap, floorWide, d (§1(a)–(c));
  mat, branch families, ht, htB, price, priceB, OK, OkB, Cheap, CheapB, natMat, logSize, Pass
  (§2(b)–(c)); coords (§3); track, V(x), X(s), height (§4); plates, vx, ev, br, res, ver (§7);
  the section page (§8, clauses (2), (4), (5)); the cold page (§9, clauses (4), (5), (7), (8),
  (9)); MM (§13); the pages (§16(a)); plus slots and the plus page (§19(a), clauses (1)–(3)).
- *RestrictionSpacesOfStationsPartIII*: clearing (§1(a)–(b)); section maps (§3(a), (c)); branch
  actions (§4(a)–(b)); evaluation and res (§5(a), (b), (d)); the integer grid and grid actions
  with strut (§7); emitCols, maskCols, bill (§8); Quota, quotes, clients, carts, costCart, roomy
  quotes (§9(a)–(c), (e)); restrict, mass, Sync, RadixSync (§10).
- *VerticalFluxReduction* §1(a)–(b): Z_G and scalar(X, a) (C3).
- *InterpolationAtRetainedPlacesPartII* §9: logUnit(n) and base(n) (C3).
- *InterpolationAtRetainedPlacesPartIII* §1(b): table(A), through the marquee's table clause (C3).
- *ExtractionOfGaussianFlags* §1(a): powers X^I, U^I of objects and subobjects (C3).
- *Mathlib*: the names in C8.

**Not in this part** (as filed):
- the passage from G-negligible leakage to exact invariance under the guard menu (Part VIII
  §12(b), named in §17(1) as prose, C5);
- that the pages, the plus page or the smallness of Quota hold for any particular plates. Each is
  a hypothesis where it is used (C4);
- the rendering contract (Part I §17) and the family's headlines;
- the manuscript statements that §17(4)–(5) say have no declaration in these files: the action of
  arbitrary basis matrices on identical slots, critical evaluation on lists of stations, the branch
  rank formula, the descent to intervals between passing cuts, and Theorem 17.17(ii)–(iii).

### Conventions (binding on the design)

- **C1. Section ids.** These open targets cite this part by its filed numbers, as read in their
  issue texts. Every id they cite exists in the filed text.

  | Citer | Filed sections cited |
  | --- | --- |
  | RestrictionToSynchronizedIntervalsPartVI (#42332) | §7, §7(a) (membership in MM; two Needs lines) |
  | RestrictionToSynchronizedIntervalsPartVII (#42333) | §§7–8: Peer (§8(b)), MM under peers (§8(c)), under moves of widths (§7(d)), and height(MM(s, x, y, 0)) (§7(b)) |
  | RestrictionToSynchronizedIntervalsPartVIII (#42334) | §§11(a)–(d), 12, 13, 14(a), 14(d), 15(a)–(c), 16(b), and §§11–14 for the maps (jingles, parcel⁻¹, pick, the guard map, tube) |

  - *Recommended:* the minor id is the filed number, as every triage in this family and its
    suppliers arranges it. Layer 1 gives 1.1–1.3, Layer 2 gives 2.4–2.6, Layer 3 gives 3.7–3.10,
    Layer 4 gives 4.11–4.14 and Layer 5 gives 5.15–5.16.
  - *If a check refuses ids that are not contiguous:* use 1.1–1.3, 2.1–2.3, 3.1–3.4, 4.1–4.4 and
    5.1–5.2.
  - Either way, Conventions carries one table from every filed `§k(x)` to its place. Clause
    letters stay. The new clauses of G1–G2 take primes: §4(a′), (c′) and §8(a′).
  - §17 states nothing. It becomes a closing subsection, "Relation to the manuscripts", with its
    seven numbered items kept as numbered. It is not a `### k.n` target.
  - Keep as names the words consumers use: Guards, guard (the guard map), Rig, attuned, tuned,
    heard, plus slot, peer, tube, cuff, the probe law, the winding lemma, the depth bound, the
    notch span, the guard trim.
- **C2. Citations of sources and suppliers.**
  - The manuscripts are cited by printed number and printed page, read from the running heads,
    never by lines of build/main.tex, which the filing used:
    - OAI26TSF (M2): Theorem 17.15 (p. 467), Definition 17.16 and Theorem 17.17 (p. 472),
      Definition 18.1 (p. 476), Definition 18.9 (p. 489);
    - OAI26BSD (M1): Definition 3.62 (p. 85).
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
    line. Every filed Source range lies inside its file and encloses the declarations below
    (report). Write library names in plain type, so that the gate does not read them as
    pinned-library names. Write the folder `EllipticRank/Dense` in full: the filing's "D" clashes
    with the leakage D. In the table, paths are relative to lean/OAI/NumberTheory/EllipticRank.

    | § | File: declarations |
    | --- | --- |
    | 1 | Dense/Echo: Live.offstage, Extra.ports, matinee, session, jingle, voice, legal_jingle, legal_voice, listen |
    | 2 | Dense/Echo: Hear, listen_br, Hear.low, Hear.shift, noise, Hear.step |
    | 3 | Dense/Echo: Hear.ev, Hear.ver |
    | 4 | Dense/Ribbon: Calm, Ribbon, Reel, read, gate, gate_comm, Fit, CalmReel, Beat, half₀, half₁, wind, Ribbon.wind, beat_wind, split, flat, calm_iff, Ribbon.gate_calm, Ribbon.gate_cheap, Ribbon.unpack, CalmReel.cheap, CalmReel.fst, CalmReel.diff, CalmReel.wind |
    | 5 | Dense/Harp: scansion, phrase, toll, toll_mod, toll_step |
    | 6 | Dense/Harp: stable_ok, stable_br |
    | 7 | Rebase/MM: mem_MM, mem_ev_ker, MM_zero, ht_MM_zero, ev_view, MM_width_le, MM_width, MM_slot |
    | 8 | Rebase/Peer: log_close, inv_close, Peer, Peer.ell, Peer.mu, Peer.nu, Peer.self, Peer.meet, Plates.MM_peer |
    | 9 | Dense/Bench: Bench.Axis, Bench.Row, Bench.step, Bench.round, Bench.shape, Bench.chair, Bench.shaped, Bench.log, Bench.inside, Params.Extra.inner |
    | 10 | Dense/Bench: inner_res, Tuned, tune |
    | 11 | Dense/Rig: Selector, Guards, the three Nonempty instances, Rig, branchChoice, pick, select, alarm (the guard map), Attuned, with the legal_ lemmas |
    | 12 | Dense/Rig: play |
    | 13 | Dense/Rig: spread_mass, Full.strut, Attuned.radix |
    | 14 | Dense/Sleeve: cuff, Load (Src), closeUp, issueCols, tube, cuff_width, close_bij, tube_surj, packed, reach_ht, pocket, probe_eq, spread_bot, probe_zero |
    | 15 | Dense/Trim: Rigging.log_nmod, Rigging.polar, Rigging.runner, Params.depth_bound, Params.windup, Params.notch_span, Params.guardTrim |
    | 16 | ScaleOracle: step and slow (private), log_horizon, log2_horizon, log3_horizon, slack_precision, low_slack, cloud_thin |

    The library's names differ from the filed ones: gate is bit_f(j), toll is al, Extra is the
    plus slot, alarm is the guard map, Load is Src(c), closeUp is link(μ_s, cuff, ports),
    issueCols is emitCols and branchChoice is choice. The README uses the filed names and gives
    the library's in its Source lines.
  - Suppliers are cited by their README ids once their READMEs exist. The briefs of every
    supplier in this family keep the filed number as the minor id. Until then, write the filed
    `§k(x)` with the roadmap's name. The page clauses of RestrictionSpacesOfStationsPartII keep
    their numbers: cold page (7) is §9(7) there, plus page (2) is §19(a)(2), and so on.
- **C3. Owners the filed list omits.** Cite each at its home, not through Part III:
  - *scalar(X, a) and Z_G* are VerticalFluxReduction §1(a)–(b). Part III §3(a) states the module
    laws, among them that maps commute with scalars, which §5(a) uses. §5(a)'s right side
    scalar(X(s), i) is VerticalFluxReduction's scalar.
  - *logUnit(n) and base(n)* are InterpolationAtRetainedPlacesPartII §9: used for base in §1(b),
    and for logUnit in §15(b) and in the dial.
  - *U^Ports, V(1)^Ports and V(c.x)^Quota* are the powers of ExtractionOfGaussianFlags §1(a).
  - *track(A) = strut(table A)* is a field of the marquee (Part III §16). table(A) itself is
    InterpolationAtRetainedPlacesPartIII §1(b). §13(c)(2) cites both.
  - *The exponential gap* that §16(b) uses three times is HyperfiniteLengthCategoriesPartII
    §14(a), second clause.
  - *§15(a)'s route* uses the constants of Part III §11 (100(k + 1), twice that, its square,
    and steps). Part III's brief (C2 there) renames them, because base and width are taken. Use
    Part III's names.
- **C4. Class hypotheses as filed.** The four class arguments are hypotheses of exactly the
  statements that use them. Each Lean statement carries them as instance arguments, and the README
  names them in the hypotheses of the clause. No section proves them:
  - the pages (RestrictionSpacesOfStationsPartII §16(a));
  - the plus page (§19(a) there);
  - Quota small at G (RestrictionSpacesOfStationsPartIII §9(a));
  - g a pocket scale (Part I §12(a)).

  Where a clause asks for no page, it says so, as filed: §13(b) asks none, and §§7(a), 15 and 16
  are page-free.
- **C5. Direction inside the family.**
  - This part cites Parts I and III only. Parts V–VIII are later. §17(1) names Part VIII §12(b)
    as the place where negligible leakage becomes exact invariance. That pointer stays prose and is
    never on a Needs line.
  - Part III names this part only in prose (its §19(4), its C4). Nothing here needs to change for
    that.
- **C6. Homonyms.** The filing writes one symbol for two objects in these places. The design gives
  each its own symbol inside this part and records the choice in Conventions:
  - *k*: the station field k with Gal(k) (RestrictionSpacesOfStations §7), and the bit count
    k ∈ ℕˢ. They meet in one clause in §4 ("Gal(k)" and "f fits k"), and again in §§5–6, 11 and
    15(b).
  - *n*: the station parameter n (1/n tiny, logUnit(n), logSize(i) = log i/n), and the mesh size
    n ∈ ℕˢ of §§9–11 and 15(c) (Row(n), Guards(k, n), 1 ≺_v(G) n).
  - *W*: the marquee's W (Part III §16, RadixSync(g, W, ·)), the W ∈ ℕˢ of §15(b), and
    W = R_(μ_s) inside §2(d)'s route.
  - *L*: the lanes L of RestrictionSpacesOfStations §7 (§15(b)), and the horizon's exponent L of
    HyperfiniteLengthCategoriesPartII §14(c) (§16).
  - *step*: the mesh points step(i) = i/n (§9), the steps of Part III §11, and the private
    lemma of ScaleOracle.
  - *row*: Row(n), the mesh rows (§9), and row(h, i), the rows of a map (Part III §18(c)). Both
    occur in §11(c).
  - *noise*: the evaluation leakage noise(s, x) (§2), and the noise bound of Part III §2(d).
  - *guard*: the four homonyms named under Scope.
  - *probe*: the probe of a quote (§14), and the probes of HyperfiniteLengthCategories §8.
  - *scalar*: the scalar matrix scalar(c) ∈ mat (RestrictionSpacesOfStationsPartII §2,
    RestrictionSpacesOfStationsPartIII §1, §6(b)), and the map scalar(X, a) (C3, §5(a)).
  - *full*: full cuts (Part III §18(b)), Full matrices (RestrictionSpacesOfStationsPartII §2(b))
    and the internal predicate of HyperfiniteLengthCategoriesPartII §13.
  - *ready*: readiness (Part III §11) and fork-readiness (§12(b) there), both in §15(a).
  - *al*: write al, never toll. Toll is a file of Part VI (`Rebase/Toll`) and the tolls of
    RestrictionSpacesOfStationsPartIII.
  - *mesh*: the linear slot mesh (§9), the meshes of ExtractionOfGaussianFlags §10, MeshSale
    (RestrictionSpacesOfStationsPartIII §11) and the logarithmic mesh slots of M2 Definition 18.1
    (§17(7)).
  - *tune*: tuned slots (§10(b)), and the tunes of Part I §13(a) (already in Part I's brief).
  - *Rig*: the rig of §11(b), and the rigs of SamplingFromExpandingNets.
  - *Src*: write Src(c), not Load. Load clashes with Part III §15's loaded subobjects.
  - *bit*: write bit_f(j), not gate. gates is Part I §1(d)'s guarded space.
- **C7. Statuses as filed.**
  - Every statement of §§1–16 is T1, with its route complete from Mathlib, the cited sections
    and earlier sections.
  - §11 is definitions, with (a) T1.
  - The new clauses §4(a′), (c′) and §8(a′) are T1.
  - The Classification lines "elementary, inline" of §§4, 8 and 9 stay.
  - Routes write every inequality they use, as filed. I checked the numerical steps (report,
    "Checks").
- **C8. Library names to cite** (each found at the pin):
  - `NumberField.Embeddings.card` (the embeddings of a number field into an algebraically closed
    field number its degree) and `IsGalois.card_aut_eq_finrank`: §15(b), as filed;
  - `Nat.pow_log_le_self`: the depth bound, §15(b);
  - `Real.log_le_sub_one_of_pos`: §§8(a), 9(c);
  - `Nat.floor_le`, `Nat.lt_floor_add_one`: §§3(a), 9(a);
  - `Function.invFun`, `Function.leftInverse_invFun` and `Nat.mod_mod_of_dvd`: G1 and §4(a), (c).

### General statements (binding)

- **G1. Binary labels over any ring** (new clauses §4(a′) and §4(c′)).
  - *Setting.* R is a ring, Γ a type, f : Γ → ℕ, and R^Γ the product ring. For a : ℕ → R
    define, by the filed formulas:
    - read_f(a) = a∘f;
    - bit_f(j) ∈ R^Γ, which is 0 at σ if f(σ) mod 2^(j+1) < 2^j, and 1 otherwise;
    - half₀(j, a) and half₁(j, a);
    - wind(j, a, r) = half₀(j, a) + r·half₁(j, a), for r ∈ R.

    "a beats at j" means a(i mod 2^j) = a(i) for all i.
  - *(a′).* bit_f(j) is central in R^Γ.
    - read_f(wind(j, a, r)) = read_f(half₀(j, a)) + r̲·read_f(half₁(j, a)), with r̲ the
      constant family.
    - wind(j, a, r) beats at j.
    - If a beats at j + 1, then read_f(a) = read_f(half₀(j, a)) + bit_f(j)·read_f(half₁(j, a)).
    - If a beats at 0, read_f(a) is the constant family a(0).
  - *(c′).* Let f be injective with f(σ) < 2^k for every σ, and let Γ be nonempty. Then for every
    A ∈ R^Γ some a : ℕ → R beats at k, has read_f(a) = A, and takes only values of A.
  - *Route.* The filed one, pointwise: `Nat.mod_mod_of_dvd`, and for (c′) the function
    i ↦ A(invFun f (i mod 2^k)). Status T1. This is statable at the pins with Mathlib alone.
  - *The filed forms.* The filed §4(a) and (c) are the transfer (HyperfiniteLengthCategories §5)
    at R = mat, Γ = Gal(k) and r = natMat(i). The calmness clause of (c) follows from "takes only
    values of A" and §4(b). The filed forms stay final targets as filed, with that route.
- **G2. Closeness of logarithms and reciprocals at every g** (new clause §8(a′)).
  - *Statement.* For every g ∈ ℝˢ, and x, y > 0 with 1/x ≼_g 1 and x =ₐ_g y:
    log x =ₐ_g log y and 1/x =ₐ_g 1/y. The relations are those of
    HyperfiniteLengthCategoriesPartII §1(a), at s_g = max(2, |g|).
  - *Route.* The filed route, with s_g in place of v(g), and HyperfiniteLengthCategoriesPartII
    §1(b) in place of §2(d).
  - *The filed form.* The filed §8(a) is the case v(g) for a scale g ("moderate at g" is
    ≼_v(g) 1, §2(d) there). It stays a final target. Status T1.

No other filed statement is a special case of a more general one that the sources support:
- §§1–6 and 9–14 are stated for every plain plates with a marquee. Marquees exist only for plain
  plates (Part III §16), and §§7–8 are already stated for plates plain or not.
- §9(c) holds at every scale and every mesh size n with 1 ≺_v(G) n.
- The winding lemma of §15(b) is the case Γ = Gal(k) of "a type with at most 2^k elements injects
  into [2^k]". The design may state it so; that is a one-line remark, not a target.
- §16 is about particular named scales.

## Final targets

Hypotheses and notation are the filed ones (z plain plates with a marquee m, U ∈ Sub V(1),
R_x = reach(U, x)). The Lean locators are files of OAI26lib, with the declarations of C2.

1. **§1 (T1)** (Dense/Echo).
   - (a) Every live slot is a plus slot. For a plus slot s: μ_s + 1 ≤ ports, μ_s is a width, and
     Pass(μ_s, ports, 1) holds.
   - (b) jingles and voices are defined and legal.
   - (c) Listening: under the pages, for a plus slot s and f : V(ports) → X(s), if every voice of
     f passes the cue at U, then f(R_ports) ≤ R_(μ_s).
2. **§2 (T1)** (Dense/Echo). Hearing and the evaluation leakage noise(s, x), for z with the pages
   and U full.
   - (a) Cues of the voices of br(s, A)∘ev(s, ports) give br(s, A)(R_(μ_s)) ≤ R_(μ_s), for live s.
   - (b) For heard live s, ver(s, natMat(cursor 1)) keeps R_(μ_s).
   - (c)–(d), under the plus page too: for heard plus s and widths x ≤ ports,
     ev(s, x)(R_x) ≤ R_(μ_s); and for heard live s, noise(s, x + 1) ≤ noise(s, x).
3. **§3 (T1)** (Dense/Echo). Under the pages and the plus page, U full and s live and heard:
   - (a) ev(s, x)(R_x) ≤ R_(μ_s) for every width x;
   - (b) ver(s, A)(R_(μ_s)) ≤ R_(μ_s) for every OK matrix A with ht A moderate at d.
4. **§4 (T1)** (Dense/Ribbon). Ribbons, reels, read_f, bit_f(j), calm reels, beats, half₀,
   half₁ and wind, with (a) the identities, (b) calmness of branch families, (c) unpacking and
   (d) the calm bounds. With G1's (a′) and (c′).
5. **§5 (T1)** (Dense/Harp). Under the pages, for live s:
   - (a) br(s, vert(natMat i)) = scalar(X(s), i) for G-moderate i;
   - (b) the fork of bit matrices on R_(μ_s);
   - (c) the allowances al(x, k, j) and their step inequality.
6. **§6 (T1)** (Dense/Harp). Branch stability. Under the pages and the plus page, take k
   fork-ready at G, f fitting k, s live and heard, U full, and every bit_f(j), j < k, keeping
   R_(μ_s). Then br(s, A) keeps R_(μ_s):
   - (a) for OkB A with htB A moderate at d;
   - (b) for every CheapB A.
7. **§7 (T1)** (Rebase/MM). MM for plates plain or not:
   - (a) membership of pins;
   - (b) MM(s, x, y, 0) and its height;
   - (c) evaluation of a common pin at two widths;
   - (d) monotonicity and invariance under ≲_G and ≈_G moves of widths;
   - (e) invariance under t ≤ s with μ_s ≈_G μ_t, for CheapB A.
8. **§8 (T1)** (Rebase/Peer).
   - (a) Logarithms and reciprocals of close numbers are close; G2 adds (a′).
   - (b) Peers, their ℓ, μ, ν, self, and a common lower peer.
   - (c) MM is equal at peers.
9. **§9 (T1)** (Dense/Bench).
   - (a) Rounding to the mesh.
   - (b) shape, chair and the mesh rows Row(n).
   - (c) Every slot s moderate at G with res μ_s ≠ 0 has a mesh slot chair(r) ≤ s with the same
     residue of μ, when 1 ≺_v(G) n.
   - (d) A slot below a plus slot is a plus slot.
10. **§10 (T1)** (Dense/Bench). Under the pages and the plus page, U full:
    - (a) for heard t ≤ s with equal residues, res(s, t) is injective and carries R_(μ_s) onto
      R_(μ_t);
    - (b) if every mesh plus slot is tuned, so is every plus slot.
11. **§11 (definitions; (a) T1)** (Dense/Rig). Sel(k, n), Guards(k, n), rigs, choice, pick,
    select, the guard map guard(σ, o) = row(select(σ), o), and attuned cuts; (a) the index types
    are nonempty.
12. **§12 (T1)** (Dense/Rig, play). *The guard theorem.* Assume the pages and the plus page, a
    rig for (m, f, k, n), height(zone of U) = 0, and guard(a)(U) ≤ U for every
    a ∈ Guards(k, n). Then U is attuned.
13. **§13 (T1)** (Dense/Rig). *Radix synchronization.*
    - (a) mass(zone of spread U) = dim U, under the pages.
    - (b) strut(M) keeps the zone of spread U for full U, with no page.
    - (c) Under the pages and the plus page, for attuned U, the zone of spread U is
      radix-synchronised for the marquee's grid action and W: all six clauses of Sync, the
      dimension and strut (RestrictionSpacesOfStationsPartIII §10).
14. **§14 (T1)** (Dense/Sleeve). The probe of a quote, under the pages with Quota G-small, for a
    client c:
    - (a) cuff(c) is a width, link is bijective and every tube is surjective;
    - (b) parcel(ports)⁻¹ pulls U^Ports back to R_ports, and every R_x has height 0 when U has;
    - (c) the preimage of U^Ports is maskCols × R_(cuff c);
    - (d) *the probe law*, height(zone of tube(c, f)⁻¹(U^Ports)) = costCart(c, f, zone of
      spread U), and the probe at zero.
15. **§15 (T1)** (Dense/Trim).
    - (a) log of a g-moderate k is g-moderate; at a pocket scale g ≤ G, a g-moderate k is
      fork-ready and ready at G.
    - (b) The depth bound, the winding lemma, and the notch span logUnit(n)·W ≤ 2^k.
    - (c) The guard trim: Guards(k, n) is small at g when k, n, depth and ports are moderate
      there.
16. **§16 (T1)** (ScaleOracle).
    - (a) log H ~ L, log log H ~ Qbits_K, and log log log H lies between idx and a power of idx.
    - (b) 1 ≺_(Slack_1) precision; SlackS_j is low for every standard j > 0; Cloud_1 is thin.
17. **G1** (§4(a′), (c′)) and **G2** (§8(a′)), as stated above (T1).

§17 is the comparison subsection (C1, C2). Items (1)–(7) are differences of statement and of
route, in the design's own words, with the page locators of C2.

## Suppliers

**On the board (designs or targets; none of this family is yet in `merge-order/ORDER.txt`). All
must precede this roadmap.** I read each cited section in its filed text and checked the content
this part uses (report).
- **RestrictionToSynchronizedIntervals** (Part I, the Base, #42327): §12(a). §17 in prose only.
- **RestrictionToSynchronizedIntervalsPartIII** (#42329; triage submitted, #43235): §§3, 3(a),
  7(a), 7(d), 11, 12, 12(b), 13(a), 15, 16, 16(c), 17, 18(a)–(d). Its brief lists this part as a
  consumer of exactly these ids.
- **HyperfiniteLengthCategories** (design #42849): §§4–12, with §5 and §7(c).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §§1(a)–(b), 2(b)–(d), 6, 7, 14(a),
  14(c)–(d).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §§7–9, 12–17, with §8(a), (e), §13(a)
  and §14(b).
- **HyperfiniteLengthCategoriesPartV** (design #42890): §1(c). Its brief lists this part.
- **RestrictionSpacesOfStations** (design #42910): §§5, 6(b), 7(c), 13(b), 19(a), 19(c). Its
  brief lists this part.
- **RestrictionSpacesOfStationsPartII** (design #42933): §§1(a)–(c), 2(b)–(c), 3, 4, 7, 8, 9, 13,
  16(a), 19(a). Its brief lists this part.
- **RestrictionSpacesOfStationsPartIII** (design #42932): §§1(a)–(b), 3(a), 3(c), 4(a)–(b), 5(a),
  5(b), 5(d), 7, 8, 9(a)–(c), 9(e), 10. Its brief lists this part.
- **VerticalFluxReduction** (design #43217): §1(a)–(b) (C3). Its brief does not list this part;
  it is earlier anyway, since Part III needs it.
- **InterpolationAtRetainedPlacesPartII** (design #43079): §9 (C3).
- **InterpolationAtRetainedPlacesPartIII** (design #43091): §1(b) (C3).
- **ExtractionOfGaussianFlags** (design #43145): §1(a) (C3).

No filed text of these suppliers cites this part or a later part of this family, so there is no
cycle. Part III's mention of this part is prose (C5).

**Libraries.** Mathlib: the names of C8. Tau Ceti supplies nothing here.

**Additions.** The filing asks no supplier for an addition. Its three "elementary, inline"
sections (§§4, 8, 9) are owned here. I searched the libraries and the roadmaps for each of them
(report): no roadmap states binary label calculus for branch families, closeness of logarithms
under ≤ₐ, or a slot mesh.

**Merge order:**
- after every supplier above, in the order their briefs set;
- before Parts VI, VII and VIII of this family.

## Consumers

These open targets cite this part (C1 has the ids). I read their issue texts (data).
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334).
  - Its station's rig: the winding lemma, the depth bound and the notch span (§15(b)), readiness
    (§15(a)), the rig (§11(b)), Guards (§11(a)) and the guard trim (§15(c)).
  - The guard theorem (§§11(d), 12), the radix theorem and the spread mass (§13), and surjective
    tubes and the probe law with the probe at zero (§14(a), (d)).
  - That the receipt scale is low and Cloud_1 is thin (§16(b)).
  - The maps of §§11–14, built from vx, ev, br and paddle maps.
- **RestrictionToSynchronizedIntervalsPartVII** (#42333): Peer and MM under peers, under moves of
  widths, and the height of MM(s, x, y, 0) (§§7–8). Its MeshSale route uses them.
- **RestrictionToSynchronizedIntervalsPartVI** (#42332): membership in MM (§7(a)), in the routes
  of its toll and shadow sections.
- **RestrictionToSynchronizedIntervalsPartV** (#42331) does not cite this part.
- *Through Part VIII:* the end goals the filing names, ZerosOfEllipticLFunctions and
  RankAndOrderOfVanishing (open pull requests) and TateShafarevichFiniteness (on main). They are
  named only, not consumers of this part.

## Sources

All three are recorded in `packages/RestrictionToSynchronizedIntervalsPartIV/sources.toml`. The
sources service fetched each from the authors' repository openai/math at commit 25d68c0 (licence
class author-page, Apache-2.0; machine-written, not refereed; status certified). The keys are the
ones the other packages of this family use. The sources check reports 0 problems.

| Key | Work | Locators | Used for |
| --- | --- | --- | --- |
| OAI26lib | OpenAI, the formal library, lean/OAI/NumberTheory | the files and declarations of C2 | the routes, consulted as text; nothing built |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | Theorem 17.15 (p. 467); Definition 17.16, Theorem 17.17 (p. 472); Definition 18.1 (p. 476); Definition 18.9 (p. 489) | §17(1)–(5), (7) |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, December 19, 2026 edition (M1) | Definition 3.62 (p. 85) | §17(6) |

- Printed page numbers equal page positions. I read the running heads on every cited page.
- I read all ten restated library files through the sources service. Every filed Source range
  and every declaration line named in it matches the file, and none of the files contains
  `sorry`, `axiom` or `native_decide`.
- I checked each filed manuscript comparison against the text it cites (report).
- No book or paper is needed: every route is written from the cited sections. No text is
  missing, and there is no `needs-references.toml`.

## Risks

- **R1. Foundations on the board.** Every object rests on board designs not yet written: the
  hyperfinite framework (HyperfiniteLengthCategories I–III, V); plates, slots and pages
  (RestrictionSpacesOfStations I–III); Z_G and scalars (VerticalFluxReduction); the canopy and
  tables (InterpolationAtRetainedPlaces II–III); powers (ExtractionOfGaussianFlags); marquees,
  full cuts and the dial theorem (Part III); pocket scales (Part I).
  - At the pins, `Suggested.lean` can state G1 only, over Mathlib alone. Every other headline
    (§§3, 6, 10, 12, 13(c), 14(d)) is recorded as not statable until the suppliers exist, as the
    sibling parts record theirs. No `set_option`.
  - The design can be written now against the filed numbers (C2), but it merges after them.
- **R2. Part III is not merged.** Its brief (pull request #43235) keeps the filed numbers, so the
  ids of C1–C2 hold. If its design renames the readiness constants or the two kinds of readiness
  (its C2), follow its names in §15(a).
- **R3. The class hypotheses.** The pages, the plus page and the smallness of Quota are proved
  for no plates in this part. The family's headlines need them for the plates of Part VIII's
  stations. That is Part VIII's concern and outside this part (C4).
- **R4. Symbols.** Eleven symbols are overloaded, two of them (k and row) inside single clauses.
  The design must fix C6's choices before it writes §4 and §11, or a reviewer will read §4's
  "fits k" as a statement about the station field.
- **R5. Unrefereed sources.** The manuscripts and the library are machine-written and not
  refereed. They are comparisons (§17) and route text only.
  - I checked by hand the numerical and order-of-magnitude steps of §§1(a), 2(d), 3(a), 5(c),
    6(b), 9(c), 10(a), 15(b)–(c) and 16(a)–(b) (report, "Checks"). I found no error.
  - The library proves every statement of §§1–16 by a closed term at the declarations of C2.
