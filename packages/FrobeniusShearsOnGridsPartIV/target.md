Verdict: part-ii
Name: FrobeniusShearsOnGridsPartIV
Base: FrobeniusShearsOnGrids
Owner: none

# Frobenius shears on grids, Part IV: seals at the places over a prime, the Frobenius of a focused place on the internal grid with its shear identity, and reels, actions of a semidirect product of translations by shears and horizontal maps, with their matrices, two intertwining identities and the reel of a pair of rows

Filed as board issue #47125. The filed text (`packages/FrobeniusShearsOnGridsPartIV/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the conventions B1–B9 and to the general targets G1–G4 below. (B is used for this brief's conventions
because the filing cites the clone conditions (C1)–(C6) of SimultaneousVerticalRestriction 1.3.) The
report (`reports/TARGET-FrobeniusShearsOnGridsPartIV.md`) records the searches, the locator checks and the
item-by-item checks of the filed routes. The filed routes check out: no filed statement is false as
written, and every supplier clause a route uses is stated where the filing cites it.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | FrobeniusShearsOnGrids | target #46661; triage brief on board main (`design`); DESIGN #48003 blocked |
| II | FrobeniusShearsOnGridsPartII | target #46788; triage brief on board main (`part-ii`); DESIGN #48014 blocked |
| III | FrobeniusShearsOnGridsPartIII | target #46995, submitted; its triage (`part-ii`, Base FrobeniusShearsOnGrids) is written and not yet on board main |
| IV | this roadmap | target #47125 |
| V | FrobeniusShearsOnGridsPartV | target #47241, available; no triage file; cites nothing of this part |
| VI | FrobeniusShearsOnGridsPartVI | target #47367, available; no triage file; cites this part by item (Consumers) |

**Why `part-ii`.** This entry is the fourth part of the six-part roadmap FrobeniusShearsOnGrids and
continues it in its own direction. It takes the internal grid maps zscale and end from Part I (2.6(c)),
the finite action of the automorphisms of the master pair on cells from Part II (1.1–1.3), and the
internal order data and the internal form of that action from Part III (2.4(a), 3.5). It adds the
Frobenius of a focused place on the internal master grid, the exact exchange of the Frobenius
horizontal map with shears on actors (the Frobenius shear of M1 Theorem 4.121 in permutation form),
and reels with their matrices, which Part VI consumes. The briefs of Parts I–III ask that Parts II–VI
be triaged `part-ii` with Base FrobeniusShearsOnGrids (family convention: every later part's Base is
Part I).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti (report).
- *No other filing restates the ten files* (RankCircuits/Crystal/{Litmus, Seal, Breeze, Whirl},
  Archive/ClonePM, Freeze/{Reel, Render, Weave, Seam, Loom}). Among the open board issues only #47125
  names Freeze/Reel, Freeze/Render, Crystal/Seal, Crystal/Breeze and Crystal/Litmus. Part VI (#47367)
  names Freeze/Weave, Freeze/Seam, Freeze/Loom and Crystal/Whirl only among the files "cited as support
  through the entries that restate them, not restated here", and cites this part by item.
  PresentationsOfRampStatesPartIII (#47658) names Archive/ClonePM in the same way, for the clearing law
  of a clone, which it cites at SimultaneousVerticalRestriction 1.3(d). No roadmap on main or at an open
  head names the ten files, this roadmap, seals, lacquer, varnish, harbour primes, reels, castShuttle,
  splices or the insertion matrix.
- *Neighbours, not overlaps.*
  - EllipticCurveEnvironmentsPartVII (DESIGN #47832, brief) owns shift actions, their matrices, the
    change of group and the keys on the board of a job (its 4.4(c)–(e)). §5 here specializes them to
    one colour, adds permutation matrices and the two transport rules (5.8), (5.9), and restates no
    clause of 4.4. That brief's C4 already asks that 4.4(c)–(e) hold on lanes that need not be finite,
    for this part and Part VI.
  - LiftedTorsionGridInterpolationPartIII (brief on board main) owns τ_p, the order O_p, strain_i,
    grow_i and bud_i on the finite grid G_d (its 3.6(a), (b)), and says itself that their transfers to
    the internal master grid (Crystal/Breeze) are this part's. §2 transfers them and restates nothing.
  - SimultaneousVerticalRestriction (DESIGN #47932, brief) owns clones, focused places, capped and
    neutral matrices and Unit(p, A) (its 1.3, 2.7, 2.8). §1 builds seals on them and adds only the
    stability of capping, neutrality and lacquer under clones and of poise under products.
  - IndexBoundsOnSubquotientsPartII (DESIGN #45371, brief) owns internal clearing and the permutation
    matrix pm(f) of an internal permutation (its 4.13). (1.10) is new: pm commutes with the Kronecker
    product with an identity.
  - Parts II and III own the action of Aut(D) on cells (finite and internal). §3 lifts it to actors and
    §8 builds the reel of a pair of rows from it; neither restates a clause of Parts II–III.
- *Libraries.*
  - Mathlib has permutation groups (`Equiv.Perm`, `Equiv.Perm.permGroup`), `AddAut` with its additive
    group structure (addition is composition), `Equiv.prodCongr`, `AddEquiv.prodCongr`,
    `Equiv.prodShear`, semidirect products with `SemidirectProduct.lift` and
    `SemidirectProduct.lift_unique`, actions as homomorphisms (`MulAction.toPermHom`,
    `MulAction.compHom`, `Equiv.Perm.applyMulAction`), permutation matrices (`Equiv.Perm.permMatrix`,
    `Matrix.permMatrix_one`, `Matrix.permMatrix_mul`, `Matrix.permMatrixHom`), ceilings
    (`Nat.le_ceil`, `Nat.ceil_lt_add_one`) and Dedekind's lemma (`linearIndependent_monoidHom`).
  - Tau Ceti has the entry rules for products with permutation matrices
    (`Matrix.permMatrixHom_mul_apply`, `Matrix.mul_permMatrixHom_apply`) and the Hasse bound
    (`WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card`).
  - Neither library has the group Θ, the presentation of Λ by four families and ten laws, the
    stabilizer description of G2, the adjoint of G3, or anything internal.

## Corrections and conventions (binding)

- **B1 — ids and layers.** Part VI cites this part by item number (filed "(k.m)"): (1.2), (1.10),
  (3.1), (3.2), (4.1), Remark (4.2), (4.3)–(4.5), "§5", (5.1), (5.2), (6.1)–(6.3), (6.6), (6.7), (7.3),
  (7.4), (7.7), (7.8), (8.1), (8.2), (8.5) and (8.9). So filed item (k.m) is section `### k.m`, and no
  filed item is renumbered.
  - One layer per filed section, k = 1, …, 8, each named by its mathematics, for example: Layer 1
    "Products of permutations and seals at the places over a prime"; Layer 2 "The Frobenius of a focused
    place on the internal master grid"; Layer 3 "Permutations of actors from the master pair and the
    shear identity"; Layer 4 "Reels"; Layer 5 "Matrices of shift actions and permutation matrices";
    Layer 6 "The matrices of a reel"; Layer 7 "Gate ratios and the two intertwining identities"; Layer 8
    "The reel of a pair of rows". The major id is the layer and equals the filed section, so "§5" of the
    consumers is Layer 5.
  - Definition items are sections too (1.1–1.8, 2.1–2.4, 3.1–3.6, 4.1, 4.3–4.6, 5.1–5.2, 6.1–6.3,
    7.1–7.4, 8.1–8.4): consumers cite them one by one. The laws (R1)–(R10) keep their labels inside 4.1,
    and (H1), (H2) inside Layer 7, stated once before 7.9. Remark (4.2) is section 4.2, "Remark: reels
    are actions of Λ", with its route; it keeps the word Remark.
  - Filed §9 becomes the section "Relation to the manuscript" after Layer 8, with its items (1)–(8);
    say there that it is filed §9. Nobody cites it by id.
  - New items take the next free number of their section: G1 is 3.12, G2 is 4.14, G3 is 7.11, G4 is
    8.10.
  - The Conventions carry, once, the sentence "filed item (k.m) is section k.m; filed §k is Layer k".
  - Dependencies, all respected by the filed order: Layers 1, 2, 4 and 5 need only suppliers (Layer 1's
    (1.2) is used by 3.1); Layer 3 needs 1.2 and 2.1; Layer 6 needs Layers 4–5; Layer 7 needs Layers 4–6;
    Layer 8 needs Layer 4. Keep the order.
- **B2 — supplier ids.** The filing cites its suppliers in the family's §k numbering. Translate each
  citation once, to the ids of the Suppliers table. Every cited id exists there with the content the
  filed routes use (report). Two notes:
  - "LGI III §6(a), (b)" is LiftedTorsionGridInterpolationPartIII 3.6(a), (b), whose brief freezes
    those letters for this part. The strict Hasse inequality of the filed remark in §2 is that
    roadmap's 3.6(a), with its general form 3.6(g) (finite fields of non-square cardinality); cite them
    and drop the derivation from Tau Ceti `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` to a
    Compare line.
  - Part III's ids come from its triage (not yet on board main): §4(a) → 2.4(a), §5(x) → 3.5(x), §6(6),
    (7) → its Relation items (6), (7). If Part III's design renumbers, translate again.
- **B3 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. The Conventions rename each clash once, mention the filed letter, and keep the letters and
  names that Part VI cites in the sense used here (hor, ver, pitch, spin, raw, adjust, place, slope,
  render, pm, threadTone, Web, webTone, weave, ago, woven, horizontal, vertical, thread_(y,h),
  insertion, castShuttle, roll, wheel_a, steer, spiral_a). To be renamed:
  - *d*: the level d = ℓ^k of the job (G_d, ECE), the natural d ∈ ℕˢ of the lacquer (1.5), and the map
    d: G_d → G_d of Layer 7 and (6.10), (6.11). Keep d for the level; rename the map (for example δ,
    the adjoint of G3) and the lacquer's natural.
  - *Γ*: Γ_d, the division points of the job (ECE, used by the drift in 4.7 and in 7.5), and the column
    weights Γ: {0, …, r_E − 1} → Cols of Layer 8 (the Lean's Γ). Rename the column weights.
  - *horizontal, vertical*: the matrices horizontal(u), vertical(u) of 6.3 (cited by Part VI with these
    names) and the permutations horizontal(x) = roll(a₀, Γ, x), vertical(x) = roll(a₁, Γ, x) of 8.4.
    Keep the names for 6.3 and write the permutations of 8.4 as the families of the reel (hor_a, ver_a
    or the like); Part VI already writes "hor(x) = roll(a₀, Γ, x)".
  - *k*: k = field(E) in Layer 1 and an integer k ∈ ℤˢ in Layer 3 (and the depth of a job). Write
    field(E) in Layer 1.

  Words and letters that clash, kept as filed with one Conventions sentence each: *reel* and *button*
  (here and EllipticCurveEnvironmentsPartVII 4.4(e), not the radio of RestrictionToSynchronizedIntervalsPartII
  1.4(b)), as filed; *harbour primes* (1.6), not the collection's type of positive forms, as filed;
  *pm*, IndexBoundsOnSubquotientsPartII 4.13's internal pm(f) in Layer 1 and Mathlib's permMatrix of
  g⁻¹ in 5.2, with the same entry rule [i = g(j)]; *spin*, the fourth family of a reel (4.1) and spin_a(F)
  of Part III 3.5 on cells; *shear*, shear(p) of a board point (EllipticCurveEnvironmentsPartVII 4.4(e)),
  the product shear S_L (Part III), rivet (a shear by k), `Equiv.prodShear`
  (RestrictionToSynchronizedIntervalsPartII 2.7(d)) and M1's local row shear; *slope* (4.6), not
  Part III's slope; *thread* (7.3), not Part II's thread nor Part VI's variable; *a*, a pair of rows
  (Layers 3, 8), an automorphism (4.1) and M1's integer a; *i*, a focused place, an index of Pad and a
  lane; *p*, an internal prime, a board point (4.4) and the map p of (5.8); *f*, an endomorphism, the
  map f of (5.8) and an internal permutation (1.2); *G*, the internal master grid (Layers 2–3), G = G_d
  (Layer 8) and a finite abelian group (Layer 5); *u*, a roving family (1.3), a job (Layer 8) and a
  function into K (Layers 5–6); *r*, a rack, r_E and a clearing bound; *π*, a Galois element (Layers 4,
  7), ice(i) in the remark after 3.11 and M1's Frobenius.
- **B4 — the form of the definitions.**
  - A reel is the structure of four families with (R1)–(R10), as filed and as the Lean has it; 4.2
    says it is an action of Λ. Θ may be defined as filed (Aut × End with its product) or, by G2(a), as
    the subgroup of Aut(A × A) fixing {0} × A pointwise, which gives the group laws for free; the filed
    product formula is then a computed law. Either way Λ is Mathlib's `SemidirectProduct`, applied to
    Pad × Pad written multiplicatively.
  - Aut(G_d) is Mathlib's `AddAut`, which at the pin is an additive group whose addition is
    composition (a + b = a∘b, 0 the identity): the filed convention is Mathlib's own.
  - In Layer 5, for lanes that need not be finite, the matrix of a shift action is EllipticCurveEnvironmentsPartVII
    4.4(c)'s on any lanes with decidable equality (that brief's C4). (5.3), (5.7), (5.8) need no
    finiteness; (5.4)–(5.6) and (5.9) take L finite, as filed.
- **B5 — routes.**
  - (5.8) for L not finite: the filed restriction to the finite set S of lanes go(z)(i), go(z)(j) is
    correct. If EllipticCurveEnvironmentsPartVII states 4.4(c), (d) on any lanes (its C4), cite the
    Comparison directly and drop the restriction; either route may be written.
  - (H2) is discharged by G3: for every π there is exactly one d with (H2), and it is additive. So
    7.9 and 7.10 hold for every π ∈ Gal with d the bow-adjoint of strain(π), under (H1) alone. State
    7.9 and 7.10 as filed and add the unconditional form as a sentence of 7.11.
  - The note under (6.11) ("no additivity of d is asked") is correct; additivity follows anyway from
    the hypothesis, the bow being perfect (G3's last clause).
  - 3.9: the filed route through Part III 3.5(a2) at −π is correct and uses only that ice(i) is an
    automorphism; G1 records the identity for every automorphism.
  - (1.9) needs only HyperfiniteLengthCategoriesPartII 5.14(b) (Q_(10⁹) exceeds every standard power of
    Q_(10⁷)) and 1.1(a); the filed route is complete.
- **B6 — locators.**
  - The manuscript (key OAI26BSD) is cited by printed number and page: Definition 3.15 (p. 37);
    Definitions 4.1 (p. 118) and 4.2 (p. 119); Definition 4.120 and Theorem 4.121 (p. 286); clauses (1),
    (2) and the statement for a single row of Theorem 4.121 (p. 287); Section 4.12.1, "Matching the
    shifts on neighboring torsion grids" (pp. 287–290): the imaginary quadratic order and Hasse's bound
    (p. 288) and the permutation that intertwines two shifts exactly (p. 290). Printed pages equal page
    positions in this file.
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap. Cite
    OAI26lib by folder, file and declaration name in plain type, for example: Crystal/Litmus (sealDepth,
    sealDepth_window, sealCost); Archive/ClonePM (pprod, pprod_pair, ditto_pm, strand_pm, Clones.clears);
    Crystal/Seal (Irises, Iris, Roving, Poised, Lacquer, harborSize, Harbor, Varnish, Seal,
    Lacquer.clone, roving_one, roving_mul, counter, counter_apply, Poised.one, Poised.mul,
    Poised.counter', Clones.capped, Clones.neutral); Crystal/Breeze (frob, bud, gust, grow, gust_q,
    grow_gen, grow_star_gen, frob_bijective); Crystal/Whirl (steer … rivet_zero); Freeze/Reel (Ax, End,
    Aut, braid, Reel, adjust … raw_gauge_relative); Freeze/Render (render … render_pm); Freeze/Weave
    (threadTone … horizontal_place); Freeze/Seam (crossRatio … intertwine, intertwine_high);
    Freeze/Loom (castShuttle … reel). The two hypotheses of Seam are variables of the file (hy, adj),
    not declarations.
- **B7 — the comparison with the manuscript.** Filed §9 checks out against M1 (report): item (1) reads
  Definition 4.120; (2) the Frobenius of degree q acting by good reduction (p. 286); (3) the local row
  shear (x, y) ↦ (x, y − aπx) with a the nearest integer to θ·√(d_h/(Q·d_v)), ties up (p. 286); (4) the
  recoding of a single horizontal row by π⁻¹ (p. 287); (5) the imaginary quadratic order generated by
  π, negative discriminant by Hasse's bound as q is not a square, duality as conjugation (p. 288); (6)
  the exact intertwining that closes Section 4.12.1 (p. 290) and Definitions 4.1, 4.2 (pp. 118–119);
  (7) the distance statements (1), (2), the single-row statement and the isometry of cones (pp. 286–287),
  with Part III's Relation items (6), (7) for H and T; (8) Definition 3.15 (p. 37). It stays a
  comparison in the author's words, introduced by "the manuscript states", with no status.
- **B8 — status words and Suggested.lean.**
  - Every filed section is "definitions; T1", as filed; the four headlines are T1; Remark 4.2 is T1
    with its route, as filed ("Remarks are consequences, with their routes"). G1–G4 are argued here, T1.
  - Nothing of the filed items is statable at the pins: Layers 1–3 are internal (HyperfiniteLengthCategories),
    and Layers 4–8 need jobs, the bow, gates, racks and cells (EllipticCurveEnvironments and its Parts
    VI–VII, RestrictionToSynchronizedIntervalsPartII), all roadmap objects far above the library.
    `Suggested.lean` states:
    - G2(a), with Mathlib only: for an additive commutative group A and F : AddAut (A × A),
      (∀ w, F (0, w) = (0, w)) ↔ ∃! (a, f) : AddAut A × (A →+ A), ∀ v w, F (v, w) = (a v, w − f v), and
      the composition rule for the maps (v, w) ↦ (a v, w − f v);
    - G3, with Mathlib only: a finite additive commutative group G, a field K and a function B : G → G → K
      that is multiplicative in each variable, has no zero value, satisfies B(x, x) = 1, and is
      nondegenerate on the left; then for every e : G →+ G there is exactly one map d with
      B (d x) z = B x (e z), and it is additive.

    The design may add G2(b) (with `SemidirectProduct` over `Multiplicative`) and G4 (with
    `AddEquiv.prodCongr` for P_g and a small `AddEquiv` for S_f) if they cost little. No sorry'd data.
    Say in "How to read the build" that the four headlines stay in the README.
- **B9 — boundaries in the Summary.** Say what this part does not state:
  - the internal universe, transfer, internal types, ℝˢ, ℤˢ, ℕˢ, ⌈·⌉ and √ (HyperfiniteLengthCategories);
    orders of magnitude, Q_i and internal permutations (HyperfiniteLengthCategoriesPartII);
  - grids, bicharacters, environments and jobs (EllipticCurveEnvironments); strain, bow, drift and gates
    (EllipticCurveEnvironmentsPartVI); shift actions, their matrices, the change of group and the keys
    (EllipticCurveEnvironmentsPartVII);
  - Kronecker products with an identity, clones, test primes, actor matrices, focused places, capped and
    neutral matrices and units at a prime (SimultaneousVerticalRestriction); internal clearing and pm
    (IndexBoundsOnSubquotientsPartII); clearing and station fields (RestrictionSpacesOfStations); the
    named sizes, the rack, tiles, cells, moves, actors and field(E) (RestrictionToSynchronizedIntervalsPartII);
    strokes and the insertion of column weights (SimultaneousTranslatedFlagsPartII);
  - order data (LiftedTorsionGridInterpolation 1.8); τ_p, O_p, strain_i, grow_i, bud_i, the Hasse
    inequality, the action of the order and the adjunction (LiftedTorsionGridInterpolationPartIII 3.6);
  - the grid maps of Part I, the finite action of Aut(D) on cells (Part II), the internal order data
    and the internal action (Part III);
  - the raw flag, the distance conclusions and the stationarity of M1 Theorem 4.121; row readouts,
    windings, dials, freights and pole bounds (Part VI).

## Scope

**What this part owns.** Eight layers, in the filed order (B1).
1. *Layer 1, products of permutations and seals at the places over a prime* (1.1–1.12): the sizes
   sealDepth, sealCost, harborSize; products f × g of internal permutations; roving families, poise,
   lacquer, harbour primes, varnish and the seal; the window of sealDepth, pm and Kronecker products with
   an identity (1.10), stability of clearing, capping, neutrality and lacquer under clones (1.11),
   closure of poise (1.12).
2. *Layer 2, the Frobenius of a focused place on the internal master grid* (2.1–2.8): frob_i, bud_i,
   gust(E, p), grow_i(α) as transfers of LiftedTorsionGridInterpolationPartIII 3.6(b); q_b = num(p),
   grow_i(γ_b) = frob_i, grow_i(γ̄_b) = bud_i, frob_i bijective.
3. *Layer 3, permutations of actors from the master pair and the shear identity* (3.1–3.11): steer,
   spiral_a, ice, rivet, latch, chase; their laws and Headline (3.9); G1 as 3.12.
4. *Layer 4, reels* (4.1–4.13): Θ, Λ, reels with (R1)–(R10), Remark 4.2, adjust, raw, place, slope and
   their laws 4.7–4.13; G2 as 4.14.
5. *Layer 5, matrices of shift actions and permutation matrices* (5.1–5.9).
6. *Layer 6, the matrices of a reel* (6.1–6.11).
7. *Layer 7, gate ratios and the two intertwining identities* (7.1–7.10, with (H1), (H2)); Headlines
   7.9, 7.10; G3 as 7.11.
8. *Layer 8, the reel of a pair of rows* (8.1–8.9); Headline (8.9); G4 as 8.10.
9. *Relation to the manuscript* (filed §9), items (1)–(8) (B7).

**What it does not own** (B9). Everything that the filed "Owned elsewhere" paragraph lists, at the
ids of the Suppliers table.

**Additions to suppliers.** None. The filed sentence "This entry adds to SimultaneousVerticalRestriction,
EllipticCurveEnvironmentsPartVII, LiftedTorsionGridInterpolationPartIII and the first three parts of this
roadmap: …" lists what this part contributes, not statements for those roadmaps to write. I checked
every object the routes take from a supplier; each is stated where the filing cites it, with the
clause letters used (report).

## Final targets

Notation is the filed text's, before the renamings of B3. E is an environment, J a job of E (with the
field K, Gal = Gal(K/ℚ), the grid G_d, Pad = G_d^(r_E)); the other numbered items of filed §§1–8 are
targets of their sections as filed.

1. **Headline (3.9), the Frobenius shear on actors** (filed (3.9)). For a focused place i of field(E), an
   internal pair of rows a ∈ Duet and k ∈ ℤˢ: latch(a, k, i)·chase(a, i) = chase(a, i)·rivet(a, k) as
   internal permutations of Actor(E) = Tile ×ᵢ Cell(E). Here spiral_a(F) = steer(spin_a(F)) with
   steer(σ)(b, c) = (b, σ(c)), ice(i) ∈ Aut(G)ˢ is the transfer of strain(frob(i)) at job(E),
   rivet(a, k) = spiral_a(S_(zscale k)), latch(a, k, i) = spiral_a(S_(zscale(k)∘end(ice i))) and
   chase(a, i) = spiral_a(P_(−ice i)); G is the internal master grid. Status: T1. Locator: OAI26lib
   Crystal/Whirl (latch_chase).
2. **Headline (7.9), the shear passes the insertion matrix** (filed (7.9)). Let R be a reel of J on a finite
   type L with action A (4.4), y: {0, …, r_E − 1} → ℝ², h, c ∈ ℕ, π ∈ Gal, d: G_d → G_d a map and j ∈ ℤ,
   with (H1) [y_i] ∈ main for every i and (H2) bow(d(x), z) = bow(x, strain(π)(z)) for all x, z ∈ G_d.
   Then for every σ ∈ Gal: insertion(y, h, σπ)·pm(slope(π, j)) = mat_A(tilt(c, y, σ, j))·insertion(y, h, σπ)·woven(splice).
   Status: T1. Locator: Freeze/Seam (intertwine).
3. **Headline (7.10), the horizontal Frobenius changes the insertion** (filed (7.10)). Under the hypotheses
   of 2: insertion(y, h, σπ)·pm(spin(strain(π⁻¹))) = insertion(y, c, σ)·horizontal(spliceLow) for every
   σ ∈ Gal. Status: T1. Locator: Freeze/Seam (intertwine_high).
4. **Headline (8.9), the reel of a pair of rows** (filed (8.9)). For a rack r, a job u of E with G = G_d, a
   pair of rows a (a₀ ≠ a₁) and column weights Γ: {0, …, r_E − 1} → Cols, the families
   hor(x) = roll(a₀, Γ, x), ver(x) = roll(a₁, Γ, x) (x ∈ Pad), pitch(f) = wheel_a(S_f) (f ∈ End(G)) and
   spin(g) = wheel_a(P_g) (g ∈ Aut(G)) satisfy (R1)–(R10): they are a reel of u on the actors
   Tile × Cell. Status: T1. Locator: Freeze/Loom (reel).
5. **G1 — the shear identity for every automorphism** (new item 3.12; general form of 3.9). For every
   A ∈ Aut(G)ˢ, L ∈ End(G)ˢ and a ∈ Duet:
   spiral_a(S_(L∘end A))·spiral_a(P_(−A)) = spiral_a(P_(−A))·spiral_a(S_L), and spiral_a(P_A) depends on
   a₀ only. Headline (3.9) is A = ice(i), L = zscale(k), and 3.11 is the second clause at A = −ice(i).
   Route: 3.8 and Part III 3.5(a2) at −A; L∘end(A)∘end(−A) = L by Part I 2.6(c); Part III 3.5(c4).
   Why: the Frobenius plays no part in the identity, and the conjugation by the other Galois elements
   (strain(σ), every σ, as in 4.5) has the same form. Status: T1. README only (internal objects).
6. **G2 — Θ as a stabilizer, and reels in any group** (new item 4.14; general form of 4.1, 4.2 and
   4.8). Let A be an abelian group, ι a type, Pad = ι → A, End(A) the additive endomorphisms and Aut(A)
   = `AddAut` A, written additively.
   - (a) The map θ(a, f) = [(v, w) ↦ (a(v), w − f(v))] is a bijection from Aut(A) × End(A) onto
     Stab(A) = {F ∈ Aut(A × A) : F(0, w) = (0, w) for all w ∈ A}, and θ((a, f)·(a′, f′)) = θ(a, f) + θ(a′, f′)
     for the product of 4.1. So Θ(A) is a group isomorphic to the pointwise stabilizer of the vertical
     axis, acting on Pad × Pad index by index.
   - (b) For every group H, ρ ↦ (ρ∘hor, ρ∘ver, ρ∘pitch, ρ∘spin), with the four generator families of
     4.2, and (hor, ver, pitch, spin) ↦ [((x, y), (a, f)) ↦ ver(y)·hor(x)·spin(a)·pitch(f)] are mutually
     inverse bijections between the group homomorphisms Λ(A, ι) = (Pad × Pad) ⋊ Θ(A) → H and the
     quadruples of maps into H satisfying (R1)–(R10); such a quadruple has hor(0) = ver(0) = pitch(0) =
     spin(0) = 1.

   Relation to the filed items: 4.1, 4.2 and 4.8 are A = G_d, ι = {0, …, r_E − 1}, H = Perm(L).
   Route: (a) F(v, w) = F(v, 0) + (0, w); write F(v, 0) = (a(v), −f(v)) with a, f additive; a is onto as F
   is, and a(v) = 0 gives F(v, f(v)) = (0, 0), so v = 0; the composition rule is the computation of the
   filed route of 4.2. (b) The filed route of 4.2 uses only the group laws of H and Mathlib's
   `SemidirectProduct.lift`, `SemidirectProduct.lift_unique`, which hold for every target group.
   Checks: A = ℤ/2, ι a point: Stab(A) = {id, (v, w) ↦ (v, w + v)} ≅ ℤ/2 and Λ is the dihedral group of
   order 8 (a transvection acting on (ℤ/2)²); A = ℤ: Θ ≅ ℤ ⋊ {±1}. Status: T1. (a) in Suggested.lean;
   (b) at the design's choice (B8).
7. **G3 — the adjoint of an endomorphism for a perfect bicharacter** (new item 7.11; discharges (H2)).
   Let G be a finite abelian group, K a field and B a perfect bicharacter of G into K
   (EllipticCurveEnvironments §1.2). For every endomorphism e of G there is exactly one map d: G → G
   with B(d(x), z) = B(x, e(z)) for all x, z ∈ G, and d is additive. Hence, for every π ∈ Gal, exactly one
   map d satisfies (H2) (G = G_d, B = bow, e = strain(π)), and 7.9, 7.10 hold for every π with that d,
   under (H1) alone. Route: z ↦ B(x, e(z)) is a homomorphism G → K^×; x ↦ B(x, ·) is injective, B being
   perfect; distinct homomorphisms G → K^× are linearly independent in the functions G → K (Dedekind's
   lemma, Mathlib `linearIndependent_monoidHom` on `Multiplicative` G), so there are at most #G of them,
   and the injective map is onto them; additivity from B(d(x + x′), z) = B(x, e z)·B(x′, e z). Checks:
   on G = (ℤ/n)² with B(x, z) = ζ^(x₁z₂ − x₂z₁), ζ a primitive n-th root of unity, the adjoint of a
   matrix M is its adjugate adj(M), and M·adj(M) = det(M)·1; so for a Frobenius of determinant p the
   adjoint is p·M⁻¹, the shape of bud_i (LiftedTorsionGridInterpolationPartIII 3.6(b), (f)). Finiteness
   is used: on the direct sum of infinitely many hyperbolic planes ℤe_m ⊕ ℤf_m with
   B(e_m, f_m) = 2 = B(f_m, e_m)⁻¹ (other pairs of basis vectors 1), over K = ℚ, the endomorphism sending
   every f_m to f_0 and every e_m to 0 has no adjoint. Status: T1.
   Suggested.lean.
8. **G4 — reels from equivariant pairs** (new item 8.10; general form of 8.9). Let A be an abelian group,
   ι a type, H a group, W: Aut(A × A) → H a homomorphism (W(F + F′) = W(F)·W(F′)) and τ: Pad × Pad → H a
   homomorphism with W(F)·τ(x, y) = τ(F_*(x, y))·W(F) for all F, x, y, where F_* applies F at each index.
   Then hor(x) = τ(x, 0), ver(y) = τ(0, y), pitch(f) = W(S_f) and spin(g) = W(P_g) satisfy (R1)–(R10);
   through G2 this is the restriction to Λ(A, ι) of the homomorphism (n, F) ↦ τ(n)·W(F) of
   (Pad × Pad) ⋊ Aut(A × A). Headline (8.9) is A = G_d, H = Perm(Tile × Cell), W = wheel_a (8.6) and
   τ(x, y) = roll(a₀, Γ, x)·roll(a₁, Γ, y) (a homomorphism by 8.5, 8.7; equivariant by 8.8). Route:
   (R1), (R2), (R5) from τ; (R3), (R4), (R10) from W and Part II 1.3(d1); (R6), (R7) as S_f and P_g fix
   {0} × A pointwise; (R8) from equivariance at F = S_f and (x, f∘x); (R9) at F = P_g and (x, 0) — the
   filed route of 8.9 with (8.8) as the hypothesis. Status: T1. README; Suggested.lean at the design's
   choice (B8).

## Suppliers

**Merge order.** The suppliers that ORDER.txt places are EllipticCurveEnvironments (entry 93),
HyperfiniteLengthCategoriesPartII (528), HyperfiniteLengthCategories (530), RestrictionSpacesOfStations
(625) and RestrictionToSynchronizedIntervalsPartII (656). The other suppliers (EllipticCurveEnvironmentsPartVI
and PartVII, SimultaneousVerticalRestriction, IndexBoundsOnSubquotientsPartII,
SimultaneousTranslatedFlagsPartII, LiftedTorsionGridInterpolation and its Part III, and Parts I–III of
this roadmap) have triage briefs and no ORDER line. Place this roadmap after all of them and before
Part VI. No supplier cites this part except as a consumer (their briefs list it), so there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| FrobeniusShearsOnGrids (Part I) | brief on board main; DESIGN #48003 blocked | §6(c) → 2.6(c) (zscale, end, composites) |
| FrobeniusShearsOnGridsPartII | brief on board main; DESIGN #48014 blocked | Notation; §1, §1(a) → 1.1, 1.1(a); §2(b) → 1.2(b) (Cord, ι_a); §3(b), (c5), (c6), (d), (d1) → 1.3(b), (c5), (c6), (d), (d1) |
| FrobeniusShearsOnGridsPartIII | triage written (`part-ii`), not yet on board main | §4(a) → 2.4(a); §5(a1), (a2), (c1), (c3), (c4) → 3.5(a1), (a2), (c1), (c3), (c4); §6(6), (7) → its Relation items (6), (7) |
| HyperfiniteLengthCategories | accepted board design, no PR | §4(c) → 2.4(c) (level of internal types); §5 → 2.5; §6 → 3.6; §7 → 3.7 |
| HyperfiniteLengthCategoriesPartII | accepted board design, no PR | §1(a) → 1.1(a); §14(b), (f) → 5.14(b), (f) |
| EllipticCurveEnvironments | PR #9292 (draft) | §1(b) → §1.1(b); §2 → §1.2; §13(c) → §4.13(c) |
| EllipticCurveEnvironmentsPartVI | brief; DESIGN #47825 blocked | §3(a), (b) → 3.3(a), (b) |
| EllipticCurveEnvironmentsPartVII | brief; DESIGN #47832 blocked | §4(c)–(e) → 4.4(c)–(e) (lanes as in its C4) |
| SimultaneousVerticalRestriction | brief; DESIGN #47932 blocked | §§1, 2 → 1.1, 1.2; §3 with (C1)–(C6) and (d) → 1.3; §4 → 1.4; §5 → 1.5; §7 → 2.7; §8(b)(i), (c)(i)–(iv) → 2.8(b)(i), (c)(i)–(iv) |
| IndexBoundsOnSubquotientsPartII | brief; DESIGN #45371 blocked | §13 → 4.13 |
| RestrictionSpacesOfStations | PR #9131 (draft) | §2(a) → §1.2(a); §5 → §1.5 |
| RestrictionToSynchronizedIntervalsPartII | board package, no PR | §2 → 1.2; §3(c), (e) → 1.3(c), (e); §4(c), (d) → 1.4(c), (d); §7(c), (d) → 2.7(c), (d); §8(a) → 3.8(a); §9(b) → 3.9(b) |
| SimultaneousTranslatedFlagsPartII | brief; DESIGN #47953 blocked | §7 → 2.7 (ins_ρ, strike) |
| LiftedTorsionGridInterpolation | brief; DESIGN #47867 blocked | §8(a) → 1.8(a) (order data) |
| LiftedTorsionGridInterpolationPartIII | brief on board main (target #46830) | §6(a), (b) → 3.6(a), (b); 3.6(g) for the Hasse remark (B2) |

**Citation form.**
- Sign the names that have an open PR (`EllipticCurveEnvironments §4.13(c)`,
  `RestrictionSpacesOfStations §1.5`).
- Board-only suppliers take the board's bare form (`SimultaneousVerticalRestriction 2.8`,
  `FrobeniusShearsOnGridsPartIII 3.5`) on the Needs lines and in the Dependencies while they have no PR.
- Re-check `open-pull-requests.md` each round and sign a name once its PR opens.

**Additions to suppliers.** None (Scope).

**Library, cited and not restated** (each name found in the pinned sources; the filed ones at the
filed lines).
- Mathlib: `Equiv.prodCongr`, `AddEquiv.prodCongr`, `Equiv.prodShear`, `Nat.le_ceil`,
  `Nat.ceil_lt_add_one`, `Equiv.Perm.permGroup`, `AddAut` (with its additive group structure),
  `SemidirectProduct`, `SemidirectProduct.lift`, `SemidirectProduct.lift_unique`,
  `MulAction.toPermHom`, `MulAction.compHom`, `Equiv.Perm.applyMulAction`, `Equiv.Perm.permMatrix`,
  `Matrix.permMatrix_one`, `Matrix.permMatrix_mul`, `Matrix.permMatrixHom`, `Multiplicative`,
  `linearIndependent_monoidHom` (G3).
- Tau Ceti: `Matrix.permMatrixHom_mul_apply`, `Matrix.mul_permMatrixHom_apply`; for comparison only,
  `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (B2).

## Consumers

- **FrobeniusShearsOnGridsPartVI** (#47367) cites (1.2), (1.10), (3.1), (3.2), (4.1), Remark (4.2),
  (4.3)–(4.5), §5, (5.1), (5.2), (6.1)–(6.3), (6.6), (6.7), (7.3), (7.4), (7.7), (7.8), (8.1), (8.2),
  (8.5) and (8.9), with §5 for lanes that need not be finite. Its design reads them as the sections k.m
  (B1) and should rename as in B3.
- No other open target cites this part. FrobeniusShearsOnGridsPartV (#47241) cites nothing of it.
  The briefs of EllipticCurveEnvironmentsPartVI and PartVII, SimultaneousVerticalRestriction,
  SimultaneousTranslatedFlagsPartII, LiftedTorsionGridInterpolation and its Part III, and Parts I–II
  list this part as a consumer of theirs. Further up, the programme ends in
  ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which are named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition. It comes from the authors' repository
  openai/math at commit 25d68c0 (Apache-2.0; licence class author-page, certified; recorded in
  `sources.toml`, same key and file as the family's other manifests). Cited for the Relation to the
  manuscript only (B6, B7).
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, at the
  same commit (author-page, certified). The ten restated files are Crystal/{Litmus, Seal, Breeze,
  Whirl}, Archive/ClonePM and Freeze/{Reel, Render, Weave, Seam, Loom}; the seventeen support files
  named in the filing were read too. None of them contains sorry, admit, an axiom or native_decide;
  every filed line locator points at the named declaration (report). Cited by path and declaration
  name.
- G1–G4 cite no outside work: G3's route is Dedekind's lemma, in Mathlib.
- No text is missing: no `needs-references.toml` request.

## Risks

- *Sequencing.* Thirteen of the fifteen suppliers are board-only (no content PR), and ten of them have
  no ORDER line.
  Part III's ids come from a triage not yet on board main. The design's Needs lines take the bare form
  and stay unresolved for the section check until those reach pull requests. If a supplier design
  renumbers 4.4 (ECE VII), 3.3 (ECE VI), 2.7–2.8 (SVR I), 4.13 (IBS II), 2.7 (STF II), 3.6 (LGI III) or
  3.5 (Part III), translate again. This is a matter of scheduling, not of mathematics.
- *Distance from the pinned library.* The internal universe and the jobs, racks and cells are far above
  the pins, so the four headlines stay in the README and `Suggested.lean` holds only G2(a) and G3, with
  G2(b) and G4 optional (B8).
- *Size.* About eighty filed items in eight layers, most of them one-line definitions or laws.
  Consumers cite them one by one, so they stay separate sections (B1); the design should keep each
  short.
- *Notation.* The filing's letters collide often (B3), and Part VI cites many of its names. A design
  that keeps the d, Γ or horizontal/vertical clashes will be ambiguous.
- *Choices upstream.* Part II's triage asks that two bijections chosen in its §6 become parameters; this
  part uses none of them (it uses Part II 1.1–1.3 only). If Part II or III changes spin_a, wheel or the
  exchange rule, re-read Layers 3 and 8.
- *Sources.* None: both works are read legally and recorded.
