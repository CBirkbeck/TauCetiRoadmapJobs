Verdict: part-ii
Name: AbelianTorsorPointsPartVI
Base: AbelianTorsorPoints
Owner: none

# Points on torsors under ambient abelian varieties, Part VI: arenas of an ambient abelian variety, the catalog of points for the cube of multiples of a twist, and one Galois field and one arena for all switches

Filed as board issue #45390. The filed text (`packages/AbelianTorsorPointsPartVI/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design
to the conventions C1–C9 and the general statements G1–G3 below. The report
(`packages/AbelianTorsorPointsPartVI/reports/TARGET-AbelianTorsorPointsPartVI.md`) records the
searches, the check of every filed locator against the formal library, and the census of citations.

The most important items:
- **Part II roadmap on AbelianTorsorPoints**, the last of its six parts. It restates nineteen files
  of the collection's Lean (ShaAV/SF/{Grid, Jets/Arena, Switches}, ShaAV/MX/{Eval/Pole, Setup,
  Arena}, ShaAV/Bridge/{Timing, …, Stage}) that no roadmap, open pull request or board target
  restates. No merge, not a duplicate.
- **The elliptic counterpart is a supplier, not a merge.** EllipticCurveTorsorPointsPartV (design
  #43348) plans the same steps for an elliptic curve over ℚ from other files (ShaFiniteness/Jets,
  Spec). Its scope excludes abelian varieties, and its Risks foresee "a later abelian roadmap" that
  cites it as its elliptic case. This is that roadmap. Its object-free statements are cited from
  there (C4): vertical places, calm fields and the unit θ, the batch, lifts in inertia, events, and
  the scale bound of the cube.
- **Two filed citations do not exist (C3).** TateShafarevichFiniteness on main has sections
  1.1–3.5 and declines the ambient model. "§4(a)" becomes AmbientAbelianVarieties 2.6–2.7,
  AmbientAbelianVarietiesPartV 1.2(a) and AmbientAbelianVarietiesPartII 5.4(b). "§6(iv)" (edges,
  tags) becomes AbelianTorsorPointsPartV 1.1(b), which states them on the abelian Γ.
- **G1, closed forms.** Facts(X) holds for every standard algebraic X (new 3.9(e)). The stage then
  holds with no class argument and no Facts hypothesis (new 6.19(c)). The filing says so in words;
  G1 makes it a final target. No deep term lies on any route: the class of place data is proved by
  LocalDifferentsThroughEmbeddings 3.8(g) (C5).
- **G2 and G3.** The active branches are exactly Gal(K/F), of index [F : ℚ] (new 5.14(f)). This is the
  manuscript's proportion 1/[F : ℚ], where the Lean has only an inequality. Avoidance by roots of
  unity holds over every field with an ultrametric absolute value, and the manuscript's Lemma 2.18
  follows (new 4.12(d)–(e)).

## Scope

AbelianTorsorPoints has six parts, each filed as its own board target:

| Part | Roadmap | Board | State on the board |
| --- | --- | --- | --- |
| I | AbelianTorsorPoints | DESIGN #45433 | triaged (design), available |
| II | AbelianTorsorPointsPartII | DESIGN #45440 | triaged (part-ii), available |
| III | AbelianTorsorPointsPartIII | TARGET #45387 | triage submitted (part-ii) |
| IV | AbelianTorsorPointsPartIV | TARGET #45388 | triage submitted (part-ii), board PR #45452 |
| V | AbelianTorsorPointsPartV | TARGET #45389 | triage submitted (part-ii), board PR #45451 |
| VI | this roadmap | TARGET #45390 | this triage |

Part V's submitted triage fixes the ids this part cites: 1.1 (parameters, with (a), (b), (d), (e)),
2.3 (Input, Fine, Output) and 6.15 (the approximation theorem), with a new 6.15(d) (every finite set
of primes). It names Part VI as its consumer and keeps it off every Needs line (its C7).

The family's opening paragraph, which this filing repeats, still gives Part I "the quantitative
Bertini statement, with the instance of its class". Part I's triage (its C3) moved that layer to
SmallSectionsOnAmbientAbelianVarieties 4.12. The README's scope paragraph says "Part I, packets of
truncated power series at a good prime, with the instance of the packet class".

**What this part owns** (filed sections; ids under C1). It restates, as the collection's Lean has
them, the abelian form of the manuscript's "one field for all switches" (OAI26TSF Section 2.9):

1. *Layer 1, grids, arenas, switches* (filed §§1–3):
   - 1.1, torus grids: Grid_n(m), the m-torsion of (ℝ/ℤ)^(2n), and its explicit coordinates;
   - 1.2, arenas: the scales cap, Index, dF, lvl and allowance of a parameter u; an arena over (u, K),
     with abstract Zone, valid and hit; h(σ), hot primes and light families;
   - 1.3, switches: realisation and its passage to coarser tags; offsets, targets and prepared
     offsets.
2. *Layer 2, dynamical data and their arena* (filed §§4–5):
   - 2.4: Pole(X, K, b); dynamical data with the roster, avoidance and large residues; the filter
     large(X);
   - 2.5: Follows, Valid and Hit; the torus maps, iso, lens and point_l; the arena of dynamical data.
3. *Layer 3, timing, the cube of multiples, encodings, the catalog* (filed §§6–10):
   - 3.6 timing; 3.7 jobs, requests and scale; 3.8 encodings and keys;
   - 3.9 Facts(X), marks, Good(X, F, q), near and red;
   - 3.10 stamps, rates, the catalog and its existence from Part V's outputs.
4. *Layer 4, one Galois field* (filed §§11–13): 4.11 Source, Ready, Room and the launch; 4.12
   avoidance by a root of unity and the pole field; 4.13 the hyperplane.
5. *Layer 5, branches, terms, stamps, estimates* (filed §§14–17): 5.14 active branches and terms of
   any additive action; 5.15 the terms of a catalog, the roster, heights; 5.16 stamps under scaling
   and transport, success; 5.17 payment, lightness, events.
6. *Layer 6, prepared offsets and the stage* (filed §§18–19): 6.18 compatible data are prepared;
   6.19 the action on Γ and the stage (**headline**, 6.19(b), with G1 as 6.19(c)).
7. *Relation to the manuscript* (filed §20), a closing subsection.

**Boundaries (not here).**
- *Part V of this roadmap* owns the parameters u of the abelian case with large(g), the
  realisation 1.1(e), Γ, Box, horiz, edges and tags (1.1), Input, Fine and Output (2.3), and the
  approximation theorem (6.15). This part cites them at those ids.
- *EllipticCurveTorsorPointsPartV* owns VPlace and mk (1.3(a)), the Notation (above, covers,
  loc(K, e)), calm and opening fields with the unit θ (3.9), the batch (3.10), lifts in inertia
  (3.14(a)), events (4.19(a)–(b)) and the scale bound of an edge (2.5). The elliptic arenas,
  switches, catalog and Wide are its own and are only compared (C4).
- *EllipticCurveTorsorPoints* owns Often (3.13(c)); *EllipticCurveTorsorPointsPartIV* owns its
  monotonicity (1.8(a)).
- *AmbientAbelianVarieties I–V* own every geometric object: coordinates, act_g, stable and rational
  points (I); standard (II 5.4(b)); size, chord, slacks, weights, MetricKit, gap, transport, inertia
  and the height (III); the torus, X[n] and ArchTorusKit (IV); actions of fixer F, auto(d), twists,
  centres and k·T (V 1.1–1.2).
- *LocalDifferentsThroughEmbeddings I–II* own Amb, AutC, alg, pads, padQ, padAlg, localDiff,
  inertia, the class of place data, reduction, worlds and the laws of local differents.
  *PressureLawsAndTaggedPackets* I and III own Arch K, R_K, Unram and diffLog.
  *SmallSectionsOnAmbientAbelianVarietiesPartIII* owns the conventions on actions (i)–(iv), roots of
  unity modulo a prime (1.1) and residue-wide fields (3.7(a)).
- *The use of the stage.* The collection joins the stage with Part V 6.15 in Bridge/Contradiction.lean
  (`bounded`) and Bridge.lean (`noSimpleBad`). There it takes two further classes, MX.Theory and
  ArenaTheory, which no roadmap, pull request or board target states (searched). They are located
  in prose only, as AmbientAbelianVarietiesPartV's triage locates the instance of NoSimpleBad (its
  C6). This part does not restate them.

**Why `part-ii`.** The filing makes Part VI the last part of AbelianTorsorPoints. It is built on
Part V throughout: the parameter u, Γ, Box, horiz, edges and tags, Fine and Output, and the class
of approximation that the catalog's existence feeds on. It goes in the family's direction: from
one request (Part V) to one field and one arena for all requests and switches. It cites no section
of Parts I–IV (checked against their filings and the triages of I–III).

**No merge, not a duplicate.** I compared the target by object with every open target and design
on the board, with main and with the open roadmap pull requests (index of 2026-12-25), and with the
pinned Mathlib and Tau Ceti (report).
- *EllipticCurveTorsorPointsPartV* (#43348). Each filed section names its elliptic counterpart and
  says what differs. The objects differ throughout:
  - an ambient abelian variety of any dimension against the torus of a metrized theta model over ℚ;
  - Γ = (ℤ/D)^(2n) against (ℤ/D)²;
  - abstract zones, lens and active branches in the arena;
  - a pole hyperplane from a root of unity against a torsion pole;
  - near(X, e) by gap_e against the disc function;
  - other constants (2P^101, f, X^20).

  Its design excludes abelian varieties (its Scope, "Not here: abelian varieties") and names this
  gap in its Risks. Merging would plan the abelian theory inside an elliptic roadmap. The edge
  runs one way: this part cites ET V, which cites nothing of it.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#43397). Its 3.7 enlarges a field by roots of unity
  of one prime-power order to make it residue-wide. LargeResidue here is its 3.7(a) read pad by
  pad (C4). The pole field 4.12(c) is a different statement: two fresh primes, avoidance of a finite
  set of vectors, Galois and calm. It cites 1.1 there.
- *AmbientAbelianVarietiesPartIV* (#43368) 2.5(c) gives A[n] ≅ (ℤ/n)^d for a group A ≅ (ℝ/ℤ)^d. Filed
  §1(b) is its explicit form at A = the torus itself. Cite 2.5(c) and keep the explicit map (C4).
  *EllipticCurveEnvironments* 1.1 (grids of T²) is the case n = 1, a Compare line.
- *AmbientAbelianVarietiesPartV* (#45417) owns the twist calculus this part uses. It has no arena,
  catalog or stage. It locates `noSimpleBad` only, as this part does.
- *AbelianTorsorPoints I–V* are disjoint filed sections of one roadmap. Only Part V is a supplier.
  *TorsorPointsAndPairingIncrementsForTateShafarevichClasses* (board package) and
  *TateShafarevichFiniteness* (main) own the native reduction. Both decline the ambient model.
- Homonyms only: arenas of PressureLawsAndTaggedPacketsPartIII 1.2 and of
  ActivationOfProjectedProducts IV–V; switches of ObstructionToMixingPartII; the catalog of
  SimultaneousFeasibilityOfPrices (C7).
- No section of main or of an open pull request, and no board filing, names arenas of an ambient
  abelian variety, prepared offsets, dynamical data, a pole hyperplane avoiding a roster, or a stage.
  The searched phrases are in the report.

### Conventions (binding on the design)

- **C1, section ids.**
  - Minor id = filed § number, as the family does. Layer 1 is 1.1–1.3, Layer 2 is 2.4–2.5, Layer 3
    is 3.6–3.10, Layer 4 is 4.11–4.13, Layer 5 is 5.14–5.17 and Layer 6 is 6.18–6.19.
  - If a check refuses ids that are not contiguous, use 1.1–1.3, 2.1–2.2, 3.1–3.5, 4.1–4.3, 5.1–5.4
    and 6.1–6.2, with a table.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the
    section whose minor id is n, with a table from every filed §k(x) to its place.
  - New clauses take the next free letter: 3.9(e) and 6.19(c) (G1), 5.14(f) (G2), 4.12(d)–(e) (G3).
  - Filed §20 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
  - No other target cites this part by id (Consumers). Part V names it only in prose.
- **C2, locators.**
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and by declaration name, never
    by line. Every filed line range was checked at commit 25d68c0 and lands on the declarations
    below (report).
  - In the README the collection's names are written unbackticked, since `roadmaps resolve` looks
    up backticked names in Mathlib and Tau Ceti only. Mathlib names stay backticked.
  - The declarations, by file:
    - SF/Grid.lean: Xtor, gridV, GridV, gridV_mono, GridV.ofCoord, GridV.card.
    - SF/Jets/Arena.lean: ParamV.cap, Index, dF, lvl, allowance, lvl_dvd, ArenaV, ArenaV.h, Hot,
      Light, SwitchV, SwitchV.Hit, CanShift.
    - SF/Switches.lean: SwitchV.Realizes, Realizes.mono, ArenaV.Offsets, target, Prepared.
    - MX/Eval/Pole.lean: SAV.MX.Pole.
    - MX/Setup.lean: needed, DynData, need_finite, p_mem, zero_mem, tor_killed, tor_mem,
      avoid_ne, large, eventually_large, eventually_need, tendsto_u, tendsto_Y, tendsto_L.
    - MX/Arena.lean: Follows, Valid, Hit, arch, torus, torsionGrid, iso, point, lens, arena, and
      the lemmas point_injective to lens_tor, valid.
    - Bridge/Timing.lean: Timing, timing, Job, bitWeight, Job.weight, Requests, scale, scale_bounds.
    - Bridge/Encoding.lean: Row, Encodes, Encoding, encoding, Job.shift, hor, ver, keys.
    - Bridge/Catalog.lean: Facts, Mark, mark, Good, near, red, red_eq, Stamp, Rates,
      targetHeight, Catalog, catalog, source, Holds and its lemmas.
    - Bridge/Protect.lean: Source, Ready, Room, room, launch.
    - Bridge/Avoid.lean: avoid. Bridge/Pole.lean: LargeResidue, largeResidue, pole.
      Bridge/Plane.lean: plane.
    - Bridge/Branch.lean: active, active_iff, branch, active_via, active_many, active_both,
      branch_inertia, Term, arg, z, conjugate, arg_defined, movement, difference.
    - Bridge/Terms.lean: twist, ordinary, fekete, terms, over_terms, killed_terms, hor, ver, Z,
      full, mem, rat, finite, height.
    - Bridge/Stamps.lean: Stamp.scale, Stamp.offset, Stamp.move, hit, Success, Flash,
      Success.ver, Success.hor, Holds.flash, Holds.success.
    - Bridge/Estimates.lean: Term.pay, light, event.
    - Bridge/Realize.lean: Compatible, holds, good_p, prepared.
    - Bridge/Stage.lean: stage. 6.19(a) is the private action and action_inertia there.
    - Bridge.lean: the private facts, for 3.9(b).
    - Located only: Bridge/Contradiction.lean, bounded; Bridge.lean, noSimpleBad.
  - The manuscript M2 is OAI26TSF. Cite it by printed number and page; printed pages equal page
    positions (report):
    - Section 2.9 and Lemma 2.18, p. 37;
    - Definition 2.19, p. 38; Definitions 2.20–2.22, p. 39;
    - Definition 2.23 and Proposition 2.24, p. 40 (proof to p. 42);
    - Section 26, p. 562; Section 26.1 and Assumption 26.1, p. 563; Definition 26.2, pp. 563–564.

    The filed "l.1758–1984", "l.27021–27081" and the like are lines of the build text; never cite
    them. In the README write "OAI26TSF Section 2.9", never with a section sign (`roadmaps resolve`
    reads "Name §x" as a roadmap citation).
- **C3, citations of the suppliers.** Write each supplier with the ids its triage fixes.

  | Filed | Write instead |
  | --- | --- |
  | TateShafarevichFiniteness §4(a): ambient abelian varieties, defined over F | AmbientAbelianVarieties 2.6–2.7 |
  | TateShafarevichFiniteness §4(a): twists, ∗, centres, cocycle; T.ctr(e′) = g∗T.ctr(e) in the route of filed §16(b) | AmbientAbelianVarietiesPartV 1.2(a) (centres transported along g, part of the data of a twist) |
  | TateShafarevichFiniteness §4(a): standard | AmbientAbelianVarietiesPartII 5.4(b) |
  | TateShafarevichFiniteness §6(iv): edges, tags | AbelianTorsorPointsPartV 1.1(b) (the formulas of EllipticCurveTorsorPoints 1.1(c) on the abelian Γ, d, W; Part V's C2 says the same) |
  | LDE Notation; §2(b); §3(a), (d); §4, §4(b); §8(b), (c); §9(a); §10 | LocalDifferentsThroughEmbeddings Notation; 1.2(b); 2.3(a), (d); 2.4, 2.4(b); 3.8(b) (statement 2: inertial at v), 3.8(c); 3.9(a); 4.10 |
  | LDE II §1(a)–(c); §2(b), (f), (k) | LocalDifferentsThroughEmbeddingsPartII 1.1 (laws, consequences), 1.3 (the term); 1.2(b), (f), (k) |
  | PressureLawsAndTaggedPackets "Notation and conventions" | its Conventions (#7656) |
  | PressureLawsAndTaggedPacketsPartIII "Notation" (Unram, diffLog) | its Conventions, Fields and places (#8415) |
  | AAV I Notation, §6(a) | AmbientAbelianVarieties Notation, 2.6(a) |
  | AAV III §3, §§6–10, §6(d), §7(c), §8(b), §9 "with the term of Pads" | AmbientAbelianVarietiesPartIII 1.3, 2.6–2.10, 2.6(d), 2.7(c), 2.8(b), and 2.9a (inertia with no class argument) |
  | AAV IV §5, §6, §6(c), §§3(e), 4(f), 7(c) | AmbientAbelianVarietiesPartIV 2.5 (with 2.5(c)), 2.6, 2.6(c), 1.3(e), 1.4(f), 2.7(c) |
  | AAV V §1(a)–(c), (e); §2(a)–(c) | AmbientAbelianVarietiesPartV 1.1(a)–(c), (e); 1.2(a)–(c) |
  | ET I §1(a), (c); §13(c) | EllipticCurveTorsorPoints 1.1(a), (c); 3.13(c) |
  | ET IV §8 | EllipticCurveTorsorPointsPartIV 1.8 |
  | ET V Notation; §3(a); §9; §10; §14(a); §16(d); §19 | EllipticCurveTorsorPointsPartV Notation; 1.3(a); 3.9; 3.10; 3.14(a); 4.16(d) (in a route, "as in", not a Need); 4.19 |
  | SSA III conventions (i)–(iv); §1 | SmallSectionsOnAmbientAbelianVarietiesPartIII conventions (i)–(iv); 1.1 |
  | Part V §1, §1(a)–(e), §3, §3(b), (c), §15 | AbelianTorsorPointsPartV 1.1, 1.1(a)–(e), 2.3, 2.3(b), (c), 6.15 (its submitted triage, C1 there) |

  - The parenthesis of filed §9's Needs line ("§10 states no identification of this height with a
    canonical height") is out of date. AmbientAbelianVarietiesPartIII 2.10a (its G2) identifies the
    height with the library's height for Standard X. This part uses only 2.10(c)–(d), and §20
    difference (6) says so.
  - "ColemanIntegration L2.2" and "HeightsRationalPointsAndObstructions §1.18" (both on main) reach
    this part through SmallSectionsOnAmbientAbelianVarietiesPartIII 1.1 and
    AmbientAbelianVarietiesPartIII 2.9. They are not on this part's Needs lines.
- **C4, citations instead of restatements.**
  - *1.1(b).* The bijection and the count are AmbientAbelianVarietiesPartIV 2.5(c), in its G3 form for
    `UnitAddTorus d`, at d = Fin (2n) and A the torus itself. Cite it, and state here only that the
    isomorphism is c ↦ (c_j/m mod 1)_j. Carriers: Mathlib `UnitAddTorus (Fin (2 * n))` (AAV IV's
    Torus(g)), the kernel of multiplication by m, and Mathlib `ZMod.toAddCircle` with
    `ZMod.toAddCircle_injective` and `AddCircle.nsmul_eq_zero_iff`.
  - *3.7.* "scale(ρ) ≠ 0 and |scale(ρ)| < 2^d" is EllipticCurveTorsorPointsPartV 2.5, which states
    the bound for every d and every edge (its C9). Cite it. Jobs, requests and scale over this Γ
    and d stay here as definitions.
  - *4.12(b).* LargeResidue(K, e, n) at every pad e at q is SmallSectionsOnAmbientAbelianVarietiesPartIII
    3.7(a)'s "K is residue-wide at q for n + 1". Define LargeResidue pad by pad, as the Lean does,
    and say so. Its sufficient condition (a root of unity whose reduction has order > n) is the step
    of that roadmap's 3.7(b) route through its 1.1(c).
  - *Cited, never restated:* VPlace and mk (EllipticCurveTorsorPointsPartV 1.3(a)); Often and its
    monotonicity (EllipticCurveTorsorPoints 3.13(c); EllipticCurveTorsorPointsPartIV 1.8(a)); horiz,
    edges, tags, Γ, Box (AbelianTorsorPointsPartV 1.1(b)); calm, opens, θ (EllipticCurveTorsorPointsPartV
    3.9); the batch (3.10 there); lifts in inertia (3.14(a) there); events (4.19(a)–(b) there);
    auto(d), twists, killed, k·T (AmbientAbelianVarietiesPartV 1.1(e), 1.2).
  - *Facts(X)* (3.9(a)) is a named conjunction of AmbientAbelianVarietiesPartIII results, kept
    because the Lean takes it as an explicit hypothesis. G1 says it always holds.
  - *Compare lines, not Needs:*
    - EllipticCurveTorsorPointsPartV 1.1–1.3, 2.4–2.7, 3.11–3.15, 4.16–4.18 and 5.20, the elliptic
      counterparts that each filed "Differences" line names;
    - EllipticCurveEnvironments 1.1 (grids of T², the case n = 1 of 1.1);
    - SmallSectionsOnAmbientAbelianVarietiesPartIII 3.7(b) against 4.12(c).
- **C5, statuses.**
  - Keep the filed status words: definitions, T1, T2.
  - 4.11(b) is T1 outright. The filed "T1 given the cited statements" rests on
    EllipticCurveTorsorPointsPartV 3.9(b), which that triage's C8 makes T1 without the class of place
    data, and LocalDifferentsThroughEmbeddings 3.8(g) proves the class in any case. The filed
    paragraph on deep terms becomes a remark: no deep term lies on any route of this part.
  - 3.9(b) is T1 through AmbientAbelianVarietiesPartIII 2.8(b), 1.3, 2.9a and 2.10(c)–(d). The term
    of Pads is no longer needed (2.9a).
  - 6.18(b) stays T2, the Lean's steps, as filed. The design may make it T1 by writing the Follows
    construction in full, after the route of EllipticCurveTorsorPointsPartV 4.16(d), with
    LocalDifferentsThroughEmbeddingsPartII 1.2(k).
  - 6.19(a)–(b) are T1 given 1.1–6.18; G1–G3 are T1.
- **C6, choices.**
  - Three objects of the Lean are chosen by `.choose`:
    - above(σ), the lift in EllipticCurveTorsorPointsPartV's Notation;
    - arch(v), the extension of an archimedean embedding (MX/Arena.lean);
    - the constant C and maps t_e of ArchTorusKit (AmbientAbelianVarietiesPartIV 2.6(c)).
  - State 2.5(b)–(d), 5.14, 5.16–5.17, 6.18 and 6.19 for every family of lifts g_σ with g_σ|_K = σ
    and every family arch(v) with arch(v)|_K = v, as EllipticCurveTorsorPointsPartV's C6 does. The
    Lean's choice is one instance.
  - active(F, K) does not depend on the lift when F ⊆ K (G2). branch, z, the action on Γ and lens do.
  - The stage concludes an existence, so the choice stays inside its route. Statement hygiene
    rejects `.choose` and `.some` in definitions.
- **C7, names and letters.** The filing reuses letters. The design gives each one meaning, as the
  triages of EllipticCurveTorsorPointsPartIV (C3) and AbelianTorsorPointsPartII (C5) did.
  - e is a pad (keep, as LocalDifferentsThroughEmbeddings writes it), an edge (3.7, 3.8(b), 3.10,
    5.15, 6.18) and Euler's number (|v(θ)| ≤ e). Suggested: edges η, and exp(1).
  - T is a twist (keep), the finite set of primes of 4.11(b), 4.12(c) and 4.13, and the tag type of
    1.3(a). Suggested: Q for the set of primes and T′ for the type.
  - q is a prime (keep) and the offsets of 1.3(c), 3.8(b), 5.16(d) and 6.18. Suggested: o for offsets.
  - i is √−1 (1.2(b), 6.19(b)), an index, the integer i of Part V's parameter, and an automorphism in
    5.14(b) and 6.19(a). Suggested: √−1, and γ for the automorphism.
  - m is a mark, an integer (1.1, 2.4) and the period M. Suggested: marks μ.
  - d is the number P^100 and the datum "X defined over F". Part V's triage (its C8) renames the
    box length (for instance d_u); follow it.
  - X is the variety and the scale r. L is a number field and the scale 100h. Keep them distinct as
    EllipticCurveTorsorPoints' design does, and follow Part V's choice.
  - f is the frequency X^60/P, a map in 1.3(b) and a polynomial in 2.5(a).
  - *Homonyms in the family.* "Good" is Good(X, ε) of AbelianTorsorPoints 2.4(c) (good pads), Good
    and Robust of AbelianTorsorPointsPartII §8, and Good(X, F, q) here (good primes). Name this one
    apart, for instance GoodPrime. "mark" (3.9(c)) differs from Marks of AbelianTorsorPointsPartV
    4.6(b) and from "marking a prime" in Part II. "Source", "Ready", "pole", "near", "Hit", "Follows",
    "light", "catalog" and "stamp" also name the elliptic objects of EllipticCurveTorsorPointsPartV.
    Record each once.
  - *Homonyms elsewhere:* arenas of PressureLawsAndTaggedPacketsPartIII 1.2 and of
    ActivationOfProjectedProductsPartIV–V; switches of ObstructionToMixingPartII §17; the catalog of
    SimultaneousFeasibilityOfPrices; "stage" in many roadmaps.
- **C8, direction of supply.**
  - Suppliers, all earlier in the merge order:
    - AbelianTorsorPointsPartV;
    - EllipticCurveTorsorPoints, its Parts IV and V;
    - AmbientAbelianVarieties I–V;
    - ArcsAndDiscsOnAmbientAbelianVarietiesPartII and PartIII (G1 only);
    - LocalDifferentsThroughEmbeddings I–II;
    - SmallSectionsOnAmbientAbelianVarietiesPartIII;
    - PressureLawsAndTaggedPackets (#7656) and PressureLawsAndTaggedPacketsPartIII (#8415).
  - None of them cites this part. Part V's filing mentions "Part VI" only in its §16, in prose, and
    Part V's triage (its C7) keeps Part VI off every Needs line and names it only downstream.
  - This part names AbelianTorsorPoints I–IV only in the family's scope paragraph.
  - The use of the stage (6.19's "Use", the classes MX.Theory and ArenaTheory) is prose only.
- **C9, the acceptance test.**
  - `Suggested.lean` states, with `sorry`:
    - 1.1(b) on Mathlib alone: the explicit additive equivalence `(Fin (2 * n) → ZMod m) ≃+` the
      m-torsion of `UnitAddTorus (Fin (2 * n))`, with its cardinality m^(2n);
    - G2 (5.14(f)) on `IntermediateField ℚ ℂ` with a family of lifts to `ℂ ≃ₐ[ℚ] ℂ`;
    - G3 (4.12(d)) on a `NormedField` with `IsUltrametricDist`, the residue field through
      `NormedField.toValued` and `Valued.ResidueField`;
    - the headline 6.19(b) and its closed form 6.19(c).
  - The headline needs ambient abelian varieties, twists, the parameter u, catalogs, dynamical data,
    arenas and prepared offsets. None is in Mathlib or Tau Ceti. Restate the ones the statements
    need as simple structures with their laws as fields, following the suppliers' `Suggested.lean`
    (AmbientAbelianVarieties I–V, LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPointsPartV,
    AbelianTorsorPointsPartV) where they exist, so that the definitions agree.
  - MetricKit, ArchTorusKit and Facts are `Prop`-valued. There is no sorry'd data and no
    `set_option`.
  - Checks the filing lacks:
    - n = 0 in 1.1 (one point, m^0 = 1);
    - F = ℚ in G2 (every branch active, index 1);
    - Z = ∅ and n = 0 in 4.12(c) (ζ = 1);
    - in G3, ℚ_2 with c = (1, 1) and a = (0, 1): Σ z^(a_k) c_k = 1 + z vanishes at z = −1, whose
      residue 1 has order 1, which is why N bounds the orders of the roots of the residue polynomial.

### General statements (binding)

- **G1. Closed forms: Facts and the stage with no class argument (new 3.9(e), 6.19(c)).**
  - *3.9(e).* For every ambient abelian variety X that is standard and algebraic, Facts(X) holds.
    Route: 3.9(b), with MetricKit closed by AmbientAbelianVarietiesPartIII 2.6(e). T1 given 2.6(e),
    whose own status fixes the rest.
  - *6.19(c).* Let X be standard and algebraic. Let F ∈ Amb be a number field containing √−1, and
    d : X defined over F. Let S be a finite set of primes with Good(X, F, q) for every prime q ∉ S.
    Let u be a parameter of the abelian case with dim(u) = g(X), [F : ℚ] ≤ Y and Room(S, u). Let μ
    be a mark, p a prime, and C a catalog for (d, S, p, μ). Then there are dynamical data A of X with
    A.u = u, F ⊆ A.K and need(A) ∩ S = ∅, and offsets that are prepared for the arena of A. No class
    argument and no Facts hypothesis remain.
  - *Route of 6.19(c).*
    - MetricKit is AmbientAbelianVarietiesPartIII 2.6(e).
    - ArchTorusKit is AmbientAbelianVarietiesPartIV 2.7(c) given DiscKit. DiscKit is
      ArcsAndDiscsOnAmbientAbelianVarietiesPartIII §14(c) given SmoothKit and MetricKit (located at
      AmbientAbelianVarietiesPartIV 1.4(f)). SmoothKit is ArcsAndDiscsOnAmbientAbelianVarietiesPartII
      §19 (located at 1.3(e)), with no class argument.
    - Or take AmbientAbelianVarietiesPartIV 2.7(e) (its G1), which needs no class argument.
    - Facts(X) is 3.9(e). Then apply 6.19(b).
  - T1 given those terms. This is the filing's own sentence "every statement of this part holds with
    no class argument", as a final target. It is the form a consumer applies.
- **G2. The active branches are Gal(K/F), of index [F : ℚ] (new 5.14(f)).**
  - *Statement.* Let F ⊆ K be number fields in Amb with K Galois over ℚ, and let (g_σ) be any family
    of lifts.
    - active(F, K) = {σ : g_σ fixes F} is the subgroup Gal(K/F) of the σ fixing F pointwise, for
      every choice of lifts.
    - #Gal(K/ℚ) = [F : ℚ]·#active(F, K).
    - The filed inequality of 5.14(b) is the case "≤", which the Lean proves for every number field
      K, and that stays as filed.
  - *Route.* 5.14(a)'s last clause: g_σ covers σ, so for F ⊆ K, g_σ fixes F iff σ does. K/F is
    Galois. Mathlib `IsGalois.card_fixingSubgroup_eq_finrank` gives #Gal(K/F) = [K : F];
    `IsGalois.card_aut_eq_finrank` gives #Gal(K/ℚ) = [K : ℚ]; `Module.finrank_mul_finrank` gives
    [K : ℚ] = [K : F]·[F : ℚ]. T1.
  - *Why.* The manuscript's Proposition 2.24(1) has the proportion 1/[F : ℚ] of active branches
    exactly, and §20 difference (5) notes that the Lean keeps only an inequality. G2 restores the
    equality.
- **G3. Avoidance over every ultrametric field, and the manuscript's lemma (new 4.12(d)–(e)).**
  - *4.12(d).* Let k be a field with an ultrametric absolute value, O = {x : |x| ≤ 1} and k₀ its
    residue field. Let I be finite, a : I → ℕ injective and c : I → k. There is N such that for every
    z ∈ O whose image in k₀ has finite multiplicative order > N: |c_i| ≤ |Σ_k z^(a_k)·c_k| for every i.
    - The filed 4.12(a) is k = ℂ_q.
    - The filed route uses only the ultrametric inequality and that a nonzero polynomial over k₀ has
      finitely many roots (Mathlib `Polynomial.finite_setOfPred_isRoot`): take N the largest finite
      order of a root. T1.
  - *4.12(e), the manuscript's Lemma 2.18.* Let L ∈ Amb be a number field Galois over ℚ, Q a nonempty
    finite set of primes, r ∈ ℕ, and A a finite set of points of projective r-space over L. There are
    a number field K ⊇ L in Amb, Galois over ℚ and calm over L at every q ∈ Q, and a root of unity
    ζ ∈ K, such that every [c] ∈ A has:
    - Σ_i ζ^i·c_i ≠ 0;
    - |e(Σ_i ζ^i·c_i)| = max_i |e(c_i)| for every prime q in Q or ramified in K and every pad e at q.
      So the hyperplane Σ ζ^i x_i misses the reduction of [c] at e, and, e running over all pads, it
      does so for every conjugate of ζ.
    - Route: 4.12(c) with I = {0, …, r}, a(i) = i, Z a set of representatives of A and n = 0. The
      ultrametric inequality gives "≤". Nonvanishing comes from a pad at a prime of Q. T1.
    - It is the statement that §20 difference (1) compares with, now as a final target. The large
      residue clause stays in 4.12(c), where the Lean has it.

## Final targets

All as filed (whole statements in `filed.md`), with the ids of C1, the citations of C3–C4, the
statuses of C5 and the declarations of C2. Throughout: X an ambient abelian variety with
g = g(X); F ∈ Amb a number field with d : X defined over F; T a twist of auto(d); u a parameter of
the abelian case (Part V 1.1) with n = dim(u).

**Layer 1: grids, arenas, switches** (SF/Grid, SF/Jets/Arena, SF/Switches).
- **1.1** Torus grids. Grid_n(m) ⊆ Xtor(n) = (ℝ/ℤ)^(2n) is the m-torsion.
  - (a) Grid_n(m) ⊆ Grid_n(m′) when m | m′.
  - (b) For m ≥ 1, c ↦ (c_j/m mod 1)_j is an additive bijection (ℤ/m)^(2n) → Grid_n(m), and
    #Grid_n(m) = m^(2n) (cite AAV IV 2.5(c), C4).
  - T1.
- **1.2** Arenas.
  - (a) The scales cap = P^A, Index = {∗} ⊔ {0, …, cap − 1}, dF = r^5, lvl and allowance; lvl(i) | D.
    T1.
  - (b) An arena over (u, K), for K Galois over ℚ: a prime p with P ≤ log p ≤ 2P and Unram(K, p);
    √−1 ∈ K; a unit θ; exc with Σ diffLog ≤ L²; iso : Γ → Grid_n(D); lens; active; action, constant
    along inertia outside exc; Zone, valid, hit. Definitions.
  - (c) h(σ), hot primes, light families. Definitions.
- **1.3** Switches.
  - (a) Switches, Hit, CanShift. Definitions.
  - (b) Realisation, and its passage to a′ along f. T1.
  - (c) Offsets, targets, prepared offsets. Definitions.

**Layer 2: dynamical data and their arena** (MX/Eval/Pole, MX/Setup, MX/Arena).
- **2.4** Dynamical data.
  - (a) Pole(X, K, b). Definitions.
  - (b) Dynamical data with roster Z, mark tor, pole b, avoidance and large residues at every
    q ∈ need. Definitions.
  - (c) need is finite and contains p; 0 ∈ Z; tor lands in Z; b·coord(m·z) ≠ 0. T1.
  - (d) The filter large(X) and its laws; A ↦ A.u tends to large(g); Y, L → ∞. T1.
- **2.5** The arena of dynamical data.
  - (a) Follows, Valid, Hit. Definitions.
  - (b) Under ArchTorusKit, X algebraic: arch, torus_e, iso, point_l, lens (C6).
  - (c) The arena of A. Definitions.
  - (d) The identities of point_l, iso and lens, and the validity of switch families. T1.

**Layer 3: timing, the cube of multiples, encodings, the catalog** (Bridge/{Timing, Encoding,
Catalog}).
- **3.6** Timing(S, u, p, m), with 2P^101 ≤ log m ≤ P^103. For g > 0 and 𝒫 holding for all large u
  of dimension g: for all large m there are u with 𝒫(u) and p with Timing. T1 (Mathlib
  `Nat.exists_prime_lt_and_le_two_mul_eventually`).
- **3.7** Jobs, requests, scale. scale(ρ) ≠ 0 and |scale(ρ)| < 2^d (EllipticCurveTorsorPointsPartV
  2.5). T1.
- **3.8** Encodings and keys.
  - (a) An encoding with cap rows exists. T1, with the count d·N₁ + 2n·N₂ ≤ P^101 ≤ cap.
  - (b) Keys. T1.
- **3.9** Facts, marks, goodness, reduction.
  - (a) Facts(X). Definitions.
  - (b) Under MetricKit, X standard and algebraic: Facts(X). T1 (C5).
  - (c) Marks; Good(X, F, q); near(X, e), a subgroup; red_e. Definitions and T1.
  - (d) At slack 1: red_e(x) = red_e(y) iff chord_e(x, y) < 1. T1.
  - **(e)** G1.
- **3.10** Stamps, rates, the catalog.
  - (a) Stamp, Rates, targetHeight. Definitions.
  - (b) Catalogs. Definitions.
  - (c) Under MetricKit, X algebraic and standard: from Timing(S, u, p, M), T killed by M, slack 1
    at p and Output(S, u, p, scale(ρ)·T) for every request (Part V 2.3(c)), a catalog exists. T1.
  - (d) A catalog that holds in K gives F ⊆ K and the marks rational and auto(d)-defined over K. T1.

**Layer 4: one Galois field** (Bridge/{Protect, Avoid, Pole, Plane}).
- **4.11** Source, Ready, Room.
  - (a) Definitions; Room holds for all large u.
  - (b) The launch: K₁ Galois, a set Q of primes with p ∈ Q, and θ, such that every K calm over K₁
    on Q has Unram(K, p), Σ_(q∈S) diffLog(K, q) ≤ L², and Ready for every L_i. T1 (C5).
- **4.12** Avoidance and the pole field.
  - (a) Avoidance at a pad by a root of unity. T1.
  - (b) LargeResidue (C4). T1.
  - (c) The pole field: K ⊇ L Galois and a root of unity ζ ∈ K, with K calm over L on Q, large
    residues and avoidance at every prime of Q or ramified in K. T1.
  - **(d)–(e)** G3.
- **4.13** The hyperplane: K ⊇ L Galois and b with Pole(X, K, b), K calm over L on Q, large residues,
  and size_e(x) ≤ |b·coord(x)|_e on Z where size_e(0) ≤ 1. T1.

**Layer 5: branches, terms, stamps, estimates** (Bridge/{Branch, Terms, Stamps, Estimates}).
- **5.14** Branches and terms.
  - (a) active(F, K) and branch. Definitions, with the covering clause T1.
  - (b) #Gal ≤ [F : ℚ]·#active, and constancy along inertia at q with Unram(F, q). T1.
  - (c) Terms of any additive action α of fixer F (AAV V 1.1(a)); arg and z. Definitions; T1.
  - (d) Movement. T1.
  - (e) Difference. T1.
  - **(f)** G2.
- **5.15** The terms of a catalog, the roster, heights.
  - (a) terms(j) over the d + 1 fields. T1.
  - (b) The roster Z(C) is finite and contains X[D]. T1.
  - (c) Heights ≤ allowance under Facts(X). T1.
- **5.16** Stamps.
  - (a) Scaling and shifting. T1.
  - (b) Transport, under Facts and MetricKit. T1.
  - (c) Hit. T1.
  - (d) Success and Flash, with Often(K, f, Flash) and Often(K, 1 − P^(−100), Success). T1.
- **5.17** Estimates.
  - (a) Payment: diffLog(K, q) ≤ P^111·localDiff(L, e). T1.
  - (b) Lightness with exponent A = 2000. T1.
  - (c) Events: realisation from two frequent properties. T1.

**Layer 6: prepared offsets and the stage** (Bridge/{Realize, Stage}).
- **6.18** Compatibility.
  - (a) Compatible data. Definitions.
  - (b) Under MetricKit and ArchTorusKit, with Facts(X): compatible data have prepared offsets for
    the arena of A. T2 (C5).
- **6.19** The stage (**headline**).
  - (a) The action on Γ through a mark; it is constant along inertia at good primes. T1.
  - (b) The stage under MetricKit, ArchTorusKit and Facts(X), as filed. T1 given 1.1–6.18.
  - **(c)** G1, the closed stage.

**Relation to the manuscript** (filed §20). OAI26TSF Section 2.9 with Lemma 2.18 and Proposition
2.24, and Section 26.1 with Assumption 26.1 and Definition 26.2, at the pages of C2. The filed
differences (1)–(8) stay, with (1) and (5) now pointing to G3 and G2, and (6) to C3.

## Suppliers

All are open targets, designs or pull requests; none is on main except where said. The merge order
must place each before this roadmap (C8).
- **AbelianTorsorPointsPartV** (#45389, triage submitted on board PR #45451): parameters, large(g),
  Γ, Box, horiz, edges, tags (1.1(a)–(e)); Input, Fine, Output (2.3(b)–(c)); the approximation
  theorem (6.15) in the Use paragraph only.
- **EllipticCurveTorsorPointsPartV** (#43348): Notation (above, covers, loc); 1.3(a) (VPlace, mk);
  2.5 (scale bound); 3.9 (calm, opens, θ); 3.10 (batch); 3.14(a) (lifts); 4.19(a)–(b) (events).
- **EllipticCurveTorsorPoints** (#43338): 1.1(a), (c); 3.13(c) (Often).
  **EllipticCurveTorsorPointsPartIV** (#43350): 1.8(a).
- **AmbientAbelianVarieties** (#43359): Notation (coord, ι); 2.6(a), 2.7.
  **AmbientAbelianVarietiesPartII** (#43358): 5.4(b) (standard).
- **AmbientAbelianVarietiesPartIII** (#43370): 1.3 (size, chord); 2.6 (slack_X, weight, MetricKit (c),
  term (e), (d)); 2.7 (gap, (c)); 2.8(b); 2.9 and 2.9a (inertia); 2.10(c)–(d) (height).
- **AmbientAbelianVarietiesPartIV** (#43368): 2.5 with 2.5(c) (torus); 2.6 (X[n], ArchTorusKit (c));
  2.7(c), (e) and the located instances 1.3(e), 1.4(f) (G1).
- **AmbientAbelianVarietiesPartV** (#45417): 1.1(a)–(c), (e) (actions, auto(d)); 1.2(a)–(c) (twists,
  centres, k·T).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** (#43381) §19 and **PartIII** (#43382) §14(c): the
  instances of SmoothKit and DiscKit, for G1 only.
- **LocalDifferentsThroughEmbeddings** (#43302): Notation, 1.2(b), 2.3(a), (d), 2.4, 3.8(b)–(c),
  3.8(g), 3.9(a), 4.10. **LocalDifferentsThroughEmbeddingsPartII** (#43317): 1.1, 1.2(b), (f), (k).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#43397): conventions (i)–(iv); 1.1(b)–(d);
  3.7(a).
- **PressureLawsAndTaggedPackets** (#7656, Conventions: Arch K, R_K) and
  **PressureLawsAndTaggedPacketsPartIII** (#8415, Conventions: Unram, diffLog).
- **Mathlib** (checked at the pin): `Nat.exists_prime_lt_and_le_two_mul_eventually`, `AlgHom.card`,
  `Complex.isPrimitiveRoot_exp`, `UnitAddTorus`, `ZMod.toAddCircle`, `ZMod.toAddCircle_injective`,
  `AddCircle.nsmul_eq_zero_iff`, `IsGalois.card_fixingSubgroup_eq_finrank`,
  `IsGalois.card_aut_eq_finrank`, `Module.finrank_mul_finrank`, `Polynomial.finite_setOfPred_isRoot`,
  `IsUltrametricDist`, `NormedField.toValued`, `Valued.ResidueField`, `PadicComplex`.
- **Additions.** The filing asks no supplier for an addition, and this brief requests none.

## Consumers

- No roadmap on main, no open pull request and no board target or triage cites this part by
  section. Searched: every filing and triage on the board, the issues of Parts III–V, and the
  roadmaps on main and at the open heads.
- Part V's filing names it in prose only (its §16, difference (6)): "one field for all switches is
  Part VI's". Part V's submitted triage lists this part as its consumer, at 1.1, 2.3 and 6.15 there,
  and keeps it off its Needs lines. That is the right direction: this part consumes Part V.
- *Eventually.* The collection applies the stage with Part V 6.15 in Bridge/Contradiction.lean
  (`bounded`) and reaches the class NoSimpleBad (AmbientAbelianVarietiesPartV 3.11(a)) in Bridge.lean
  (`noSimpleBad`). That last step takes the classes MX.Theory and ArenaTheory, which no roadmap or
  target states. A future roadmap restating them would consume 3.6, 3.10(c) and 6.19(c).
  TateShafarevichFiniteness (main) is the end goal and declines the ambient model.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - In the authors' repository openai/math, commit 25d68c0, folder
    preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026,
    file paper.pdf, Apache-2.0. Machine-written, not refereed.
  - Licence class author-page, certified. Same key and file as the family's other manifests.
  - Cited by printed number and page (C2). A comparison only.
- **OAI26lib.** The formal library in the same repository and commit, lean/ (Apache-2.0).
  - Licence class author-page, certified. Keyed by ShaAV/Bridge/Stage.lean.
  - The nineteen restated files, Bridge.lean (3.9(b)), Bridge/Contradiction.lean (located) and
    SF/Base.lean (Part V's parameters, for reference) were read as text at commit 25d68c0. They
    contain no `sorry`, `admit` or axiom.
- **No book or paper is needed.** Every route is written in the filing from Mathlib and the cited
  roadmaps. No text is missing, so there is no `needs-references.toml`.

## Risks

- **Suppliers are unwritten.**
  - Every supplier is a board design or target, or a pull request (PressureLaws I, III).
  - Part V, the nearest, has a submitted triage that is not yet accepted. Its ids 1.1, 2.3 and 6.15
    are fixed there (its C1); if review moves them, follow its table.
  - The heaviest dependencies:
    - Part V's parameters and Output;
    - EllipticCurveTorsorPointsPartV's calm fields, batch, lifts and events;
    - AmbientAbelianVarietiesPartV's twists;
    - AmbientAbelianVarietiesPartIII's metric laws and height;
    - AmbientAbelianVarietiesPartIV's ArchTorusKit.
  - The design can be written against their triage ids. It cannot be checked against their READMEs
    until those exist.
- **`Suggested.lean` needs the family's carriers.** 1.1(b), G2 and G3 can be stated on Mathlib
  alone. The headline needs ambient abelian varieties, twists, parameters, catalogs and arenas,
  none of which is in Mathlib or Tau Ceti. This is a sequencing risk, not a mathematical one (C9).
- **6.18(b) is T2.** The Follows construction at a hot prime (integral interpolation at the
  uniformiser that θ gives) is outlined, not written. Making it T1 means writing the route of
  EllipticCurveTorsorPointsPartV 4.16(d) for X.
- **The stage has no consumer in the tree.** Its use passes through MX.Theory and ArenaTheory, which
  nothing plans. TateShafarevichFiniteness notes that the manuscript's route passes through
  statements on zeros of zeta functions. No statement here takes such a hypothesis, and none is
  affected.
- **Parallel elliptic and abelian developments.** EllipticCurveTorsorPointsPartV and this part
  restate parallel files of the collection. An abstract arena theory with the elliptic case as an
  instance is not planned. If the board wants one, it belongs in a later revision, not in this
  design.
- **Letters and homonyms** are heavy (C7). The three "Good"s of the family must be told apart.
- **Sources** are the authors' own repository (Apache-2.0), read legally through the sources
  service.
