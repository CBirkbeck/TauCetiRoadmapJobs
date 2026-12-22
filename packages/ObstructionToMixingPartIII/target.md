Verdict: part-ii
Name: ObstructionToMixingPartIII
Base: ObstructionToMixing
Owner: none

# Obstruction to mixing, Part III: recipes of signed phase shifts and their tables, the activation test of a step, bands and the amplifier, consoles and the lengths of seats, rigs and lasers of steps with synchronisation, the cube of a running recipe, and the veto

## Scope

This is the third and last part of the roadmap ObstructionToMixing. Parts I and II are the open
board targets ObstructionToMixing (#41706) and ObstructionToMixingPartII (#41707). Both are claimed
and neither has a triage file on the board yet. The three parts restate the source collection's
Lean form of Theorem 12.9 "Obstruction to mixing" of its manuscript M2 (named under Sources). This
part continues Parts I–II in the same direction and holds the roadmap's headline. So it is a
`part-ii` of ObstructionToMixing, under the filed name.

**The headline (§21).** For every hyperreal L with Large(L) (§20), the internal environment env(L)
carries an internal stock S that fits it and has the veto. The veto says: for every scale G at or
above EjS_2 (HyperfiniteLengthCategoriesPartII §14(e)), every signature, every length category C at
G and every object V of C with dim V = 1 and ker(id + id) = ⊥, every action of S on V that is
active fails Port(clock(h), V). Here Port is SamplingFromExpandingNets §6(c), and active means that
every gate at a table ready at tolerance 1/L is injective (§21(a)).
- The theorem of §21 derives this Goal from one hypothesis, NeedsSampling (§21(e)).
- SamplingFromExpandingNetsPartII §19(b) proves NeedsSampling, so the Goal is a closed term of the
  collection's Lean (`Geo/Relative.lean`, `relative`; applied in `EllipticRank/Production.lean`,
  `production`).
- Activity is a hypothesis inside the veto. This roadmap never proves it: the roadmaps that apply
  the veto supply it.

**What this part owns, worked back from §21.**
- The veto needs a cube, which Part I §12(c) refutes. The cube is built from one recipe that runs
  every step with small loss (§19).
- Such a recipe is synthesised from the sampling property by solving one menu per step with the
  step's rig and laser (§§14–18). One recipe is then chosen for all steps by synchronisation over
  quadratic phases (SamplingFromExpandingNets §§7(b)–(c), 21).
- The rig needs the reading of the stage's finite objects inside a length category through a
  console (§§11–13). Masks become subobjects, and every seat has the length of its stake (§13(c)).
- It also needs the finite calculus of one stage, which comes first:
  - recipes of signed phase shifts, their tables, the rotor, the square law around a diamond and
    the momentum law (Layer 1, §§1–5);
  - the activation test of a step: the beam, its lamp and the test gate (Layer 2, §§6–7);
  - bands, ferries, the amplifier, the mural and the tails of the palette (Layer 3, §§8–10).
- §20 fixes the constants, the clock clock(h), Large(L), env(L) and the realisation of a live
  internal stage. §22 compares the whole with M2 and states nothing.

Layers 1–3 are ordinary finite mathematics for one stage p of Part I §1. Layers 4–6 take an internal
stage p ∈ ★(Stage) and read Layers 1–3 through the quotation ★ (HyperfiniteLengthCategories §5),
whose statements then hold internally by transfer. The order of the layers is forced by these
dependencies.

**Boundaries.**
- No length category is constructed: the veto quantifies over all of them.
- Actions of a stock on an object are Part II §1's definition, cited and never restated.
- The stage, the stock of a stage, parades, the walk, stakes, switches, baskets and the masks
  input, output, head, ret_x, ret_z and lost are Parts I and II's.
- Tables, scalars, Missing, Vote, Square, Ready and Fits are SimultaneousArithmeticRealization's.
- Rigs, lasers, menus, nets, Port, Sampling, echo and Synchrony are SamplingFromExpandingNets'.
- Activation problems and knots are ActivationOfProjectedProductsPartII §14's.
- M2's own form of Theorem 12.9 is not a target here (see "Not adopted" below). It has
  approximate matrix identities and concludes the vertical realisation of M2 Theorem 12.3.

### Corrections and conventions (binding on the design)

- **C1, section ids.** Four open targets already cite this part by its filed numbers (read in
  their issue texts):

  | Citer | Filed sections cited |
  | --- | --- |
  | InterpolationAtRetainedPlacesPartV (#41812) | §21 (the theorem), §21(b), (d), (e) |
  | VerticalFluxReductionPartII (#42192) | §21, §21(b) |
  | VerticalFluxReductionPartIII (#42193) | §20 (clock(h)), §20(a), §21(a), (b) |
  | RestrictionToSynchronizedIntervalsPartVIII (#42334) | §21 (in its production chain) |

  SamplingFromExpandingNetsPartII's triage (its C8) records §21(e) as the name NeedsSampling of its
  §19(b). The family scheme (the triages of SimultaneousArithmeticRealization G1 and
  ActivationOfProjectedProductsPartII G1) keeps the filed number as the minor id:
  - §§1–5 become 1.1–1.5;
  - §§6–7 become 2.6–2.7;
  - §§8–10 become 3.8–3.10;
  - §§11–13 become 4.11–4.13;
  - §§14–18 become 5.14–5.18;
  - §§19–21 become 6.19–6.21;
  - the comparison §22 becomes 6.22, with no target.

  If a check refuses ids that are not contiguous, number contiguously. Either way, Conventions
  carries a table from every filed § to its README id. The filed clause letters are kept, and a new
  clause takes the next free letter: G1 is §12(f), G2 is §13(d) and G3 is §13(e). The design reports
  the table so that the citers' triages can map their citations.
- **C2, citations of the sources.**
  - M2 is cited by printed number and printed page, never by the lines of `build/main.tex` that
    the filing gives (l.26602 and so on). Triage read the running heads:

    | Place in M2 | Printed page |
    | --- | --- |
    | Theorem 11.23 "Design for reverse convolution" | 315 |
    | Theorem 11.24 "Rank alternative" | 316 |
    | Theorem 12.3 "Vertical flux" | 329 |
    | §12.3 "Choosing boxes that force the graph inequality to fail" | 338 |
    | Theorem 12.9 "Obstruction to mixing" | 338–339 |
    | Lemma 12.12 "The obstruction for binary idempotents" | 340 |
    | §12.4.2 "Realizing the kernel diagram by boxes" | 341 (its proof of Theorem 12.9 ends on p. 348) |
    | its paragraph "Lengths of repeated copies" | 345 |
    | its paragraph "One matrix for all occurrences of a bit" | 346 |

  - The collection's Lean (OAI26lib) is cited by file under
    `lean/OAI/NumberTheory/EllipticRank/Geo` and by declaration name at commit 25d68c0, never by
    line. The filed line ranges were checked on eighteen files (report) and serve only as working
    references. Declarations are written unbackticked, so the gate does not take them for pinned
    names.
  - M2 is a comparison (Classification lines and §22), never a route input.
- **C3, direction of supply.**
  - Needs lines cite only:
    - earlier sections of this part, Part I and Part II;
    - SamplingFromExpandingNets, and SamplingFromExpandingNetsPartII §19(b) (in §21 only);
    - HyperfiniteLengthCategories Parts I–III;
    - SimultaneousArithmeticRealization (Part I) and ActivationOfProjectedProductsPartII §14;
    - Mathlib.
  - No Needs line names a consumer. The consumers are InterpolationAtRetainedPlaces,
    VerticalFluxReduction and RestrictionToSynchronizedIntervals.
  - ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness are named only
    in the "why" prose.
  - The pointers of Parts I and II to this part (Part II §1 "Part III §21(a)–(b) quantify over
    actions", Part II's Scope "Part III §13(c)", Part I's Scope "Part III §21") are prose in those
    parts. They are not edges, so no cycle arises.
  - The flags of V enter only through Port (SamplingFromExpandingNets §6). §21(b) cites §6(c) and
    does not unfold it, so HyperfiniteLengthCategoriesPartIV is not a supplier.
- **C4, supplier ids.** The filing cites every supplier by its filed numbers. Every cited section
  and clause exists in the filed texts with the content used (report). The recommended ids are
  these:
  - SimultaneousArithmeticRealization: §1(e) → 1.1(e); §2(b)–(e) → 1.2(b)–(e); §6(a), (f) →
    1.6(a), (f) (its G1).
  - ActivationOfProjectedProductsPartII: §14(a), (c), (e) → 4.14(a), (c), (e) (its G1).
  - SamplingFromExpandingNetsPartII: §19(b) → 4.19(b) (its C1).
  - SamplingFromExpandingNets: §§1, 1(a), 3–7, 21 keep their numbers and letters (its C1). Under the
    family scheme they would be 1.1, 1.3–1.7 and 4.21. Use the ids its design adopts.
  - HyperfiniteLengthCategories Parts I–III keep their filed numbers with a Conventions map (their
    C1; Part II's G1 numbers `k.n` with k the filed number). Use the ids their designs adopt.
  - Parts I and II have no triage yet. Under the family scheme:
    - Part I: §§1–7 → 1.k, §§8–12 → 2.k, §§13–18 → 3.k, §§19–22 → 4.k, §§23–27 → 5.k (so §12(c) →
      2.12(c), §27(c) → 5.27(c));
    - Part II: §§1–7 → 1.k, §§8–10 → 2.k, §§11–15 → 3.k, §§16–21 → 4.k.

  The design rechecks every id once the supplier designs exist. Until a supplier is a pull request,
  it cites the supplier as the board's practice requires (see Risks).
- **C5, notation.** The README keeps a notation table and renames wherever the filing reuses a
  letter or a word with two meanings:
  - **band/bands:** band(i, w, k) of §8, against "bands = ★d_(e_p)", the number of ballast axes,
    in §14. Rename the second (for example axes).
  - **phase:** the phase positions Ph (§1) and the phase of a slot; phase = 2^(bit·idx³) (§20); and
    SamplingFromExpandingNets §7(b)'s phase(a, b, n).
  - **N, L, d, M, s, e:** the stage's N = n_p and the clock's N, with N0 and Nbar; the hyperreal L,
    the stage's L_p and the clock's L = bit; the environment's d, d = res q, and designs d < tests;
    the environment's M, the clock's M, a menu M and a mask M; the environment's s, boards s, tones
    s, baskets s and scenes; the environment e against SamplingFromExpandingNets' designs e (its
    C7 keeps e for designs).
  - **h, c, r, t, a:** h for the proof EjS_2 ≤ G, the rise h_f, the cone exponent |h| ≤ 1 and the
    net size h′; c for the clock, the constant 57/100000 and the clause names; r for a recipe, the
    rise f.r and a brick cone; t for a recipe, the rise's t and a stanza; a for an action, the
    block f.a and an integer shift.
  - **Words that name other objects elsewhere:**
    - chip(u) (§11), not Part I §3's chips;
    - rig, not the rig of a context in ActivationOfProjectedProductsPartII (as SamplingFromExpandingNets C6 says);
    - laser (§16), not Part I §14's boxes of a step (the Lean's `Laser.lean`);
    - stock, mask and payload, not those of RestrictionSpacesOfStations or
      PressureLawsAndTaggedPacketsPartXII (their triages say so);
    - switches, not ControlledPermutationNetworks' gates.
- **C6, statuses.**
  - T1 and T2 are as filed.
  - The T2 sections are §4, §5(a)–(b) and §6. Each states the exact statement and names the Lean's
    steps in order. Each writes out every inequality the filing writes, for example
    10/M² ≤ cut·bite in §4, the strip estimate in §5, and payload = side^d·total^d/level^(d+8) in
    §6, and names the rest as the Lean's side conditions.
  - Every theorem has a closed term in the collection's Lean; nothing is built here. Definitions
    are definitions.
- **C7, statability of `Suggested.lean`.** No definition there may rest on a sorried proof.
  - clock(h) is a clock of SamplingFromExpandingNets §1, a structure with proof fields (g infinite,
    2^(L·g³) moderate, 2^((2^L)^10) ≤ N_H). It needs §20(b). The Veto must not be stated through a
    sorried clock(h). Either:
    - quantify over every clock c of G with L_c = bit and g_c = idx (such a clock is unique, and
      Port depends only on its data); or
    - prove §20(b) in `Suggested.lean`.
  - The same applies to a console (§11) and a track (§14) if they enter a statement. They are
    structures whose fields are hypotheses, so they are fine as structures.
  - The acceptance test states at least:
    - the theorem of §21: NeedsSampling implies Goal;
    - §19(f), §13(c), §18(e) and the general statements G1–G3;
    - §1(a)–(c), which need only Mathlib (`Fin`, `Int.negOnePow`, `Option`).
  - It imports the `Suggested` modules of its suppliers as they exist. It imports the Mathlib
    modules it needs, not all of Mathlib, and uses no `set_option`. The Lean's
    `synthInstance.maxSize` is not copied.
- **C8, §22.** Keep the filing's nine differences, one line each, with the printed pages of C2.
  - M2's vertical realisation (Theorem 12.3) is not stated in this family; §22 says so, without
    naming a consumer on a Needs line.
  - The idempotent calculation of Lemma 12.12 is compared with Part I §12(c). It is not an input.

### General statements beside the filed ones (principle 3)

- **G1, idempotents in a length category (new §12(f)).** For every object V of every length
  category at every scale (HyperfiniteLengthCategoriesPartIII §§9, 12), and maps e, f : V → V:
  - if e∘e = e: x ∈ range e iff e(x) = x; ker e = range(id − e); range e ⊓ ker e = ⊥;
    range e ⊔ ker e = ⊤; dim range e + dim ker e = dim V;
  - if e, f are commuting idempotents: range(e∘f) = range e ⊓ range f;
  - if e∘f = f∘e = 0: e + f is idempotent, range(e + f) = range e ⊔ range f,
    range e ⊓ range f = ⊥, and dim range(e + f) = dim range e + dim range f.

  §12(a)–(b) are its instances at e = proj(P), with the diag laws of Part II §17 and the chip laws of
  §11. The Lean proves only the instances (`Geo/Window.lean`: proj_add, view_sup, view_disj and
  their neighbours). No supplier states idempotents: "idempot" has no hit in the filed texts or
  triages of HyperfiniteLengthCategories Parts I–VI, nor on main or the open heads (report). If a
  HyperfiniteLengthCategoriesPartIII design states this before this part's design, cite it there
  instead.
- **G2, the classification behind seat lengths (new §13(d)).** Let A be a nonempty internally
  finite type and μ a legal map from the internal subsets of A to R_G that:
  - is bounded, |μ| ≤ b for one b ∈ R_G;
  - is additive on disjoint internal unions;
  - is invariant under internal bijections of A.

  Then μ(s) = res(|s|ₕ/|A|ₕ)·μ(A) for every internal subset s. The filed route of §13(c) is exactly
  this argument for one μ:
  - the deficit is additive and depends on |s| only;
  - Advance (Part II §18, here by transfer of `Finset.exists_subset_card_eq`) gives an internal
    sequence with constant increments;
  - a bounded legal arithmetic progression with a nonzero step contradicts telescoping
    (HyperfiniteLengthCategoriesPartII §13(e)) at a moderate n.

  The filing calls this "the collection's form ... of the elementary fact ... proved inline". The
  Lean proves it inline for the deficit of baskets only (`Geo/Attic.lean`, private deficit_zero).
  Boundedness may follow from legality (HyperfiniteLengthCategoriesPartII §8(c)); the design
  checks this and drops the hypothesis if so. State G2 once and derive §13(c) from it.
- **G3, seat lengths at every length (new §13(e)).** For an action of host(p) on any object V that
  is active, with ker(id + id) = ⊥ and no condition on dim V: dim seats(M) = dim V·res(★stake(M))
  for every internal node mask M. The route is §13(c)'s with G2: the stage and hub views have
  equal dim, adding to dim V, and density(all) = 1/2. Filed §13(c) is the case dim V = 1, which
  §§16, 18 and 19 use. So the console of §11 may keep dim V = 1 as filed, and G3 is stated for the
  bare active action.
- **Comparison only, §1.** spin_a and twist_a are the coordinates of multiplication by X^a on the
  monomials of ℤ[X]/(X^half + 1), the negacyclic shift. turn and rotor_a are its matrix entries, and
  §1(a), §3(a) are the relations X^half = −1 and X^(a+b) = X^a·X^b. No statement of this exists in
  Mathlib or Tau Ceti. Searches for negacyclic, anticyclic and skew-circulant found nothing in
  Mathlib. In Tau Ceti they found only other objects: anticyclic functions on tuples
  (`TauCeti.apply_comp_finCycle_of_anticyclic`) and anticyclic word weights on quivers. Put it in
  §1's Classification line. It is not a target.
- **Not adopted: M2's approximate form of Theorem 12.9.** M2 allows errors of negligible rank in the
  square identity, asks rank equalities through Fine and concludes the vertical realisation of its
  Theorem 12.3. The collection's Lean has no proof of that form. It splits the argument: this
  part's exact veto, and the vertical realisation, which VerticalFluxReduction (#42191–#42193)
  restates and which applies this veto. A final target here would plan a statement that no source
  route supports. §22 records the difference.

## Final targets

Every filed section is a final target at its filed generality, with its filed status. The locators
are the collection's Lean files at commit 25d68c0. The headline is the theorem of §21, together with
the Goal §21(d) that it gives with SamplingFromExpandingNetsPartII §19(b).

**Layer 1: recipes on a stage (§§1–5).**
- **§1. Phase shifts** (T1; `Geo/Reel`: spin, carry, twist, turn, glue). For half ≥ 1 and the
  phase positions Ph = [half], the following hold:
  - (a) the cocycle laws of spin_a and twist_a: spin_0 = spin_half = id with twist_half = −1,
    period 2·half, spin_(a+b) = spin_a∘spin_b with twist_(a+b)(x) = twist_a(spin_b x)·twist_b(x),
    and bijectivity;
  - (b) |turn| ≤ 1, the support, single-valuedness and the two shift laws of turn;
  - (c) glue is symmetric; turn is multiplicative along glue, with a midpoint for nonzero glued
    turns.
- **§2. Recipes and their tables** (T1; `Geo/Recipe`, `Geo/Glide`). For a stage p and a step f:
  - table(r, f) is a signed cell table of the stage's stock (SimultaneousArithmeticRealization §2);
  - its nonzero entries are flashes y with Path(f, x, y, z) and ph z = spin_a(ph x);
  - Path forces equal passes (Part I §27(c)).
- **§3. The rotor; offsets, filters, slices, tints** (T1; `Geo/Rotor`, `Geo/Loop`).
  - (a) rotor_a is a scalar with rotor_0 = identity = rotor_(2·half·a), rotor_half = −identity and
    rotor_(a+b) = mul(rotor_a, rotor_b);
  - (b) pre(table(r, f), rotor_a) = table(offset(r, a), f) = post(rotor_a, table(r, f));
  - (c) the filter, slice and tint laws;
  - (d) rotating scopes, including Seat(input f), Seat(output f) and Seat(head f).
- **§4. The square law around a diamond** (T2; `Geo/Glide`, `Geo/Overpass`, `Geo/Cross`: square).
  For recipes r, t and a diamond (f, g, f′, g′) of Part I §27:
  Square(e, stock, table(t, g′), table(r, f), table(r, f′), table(t, g)).
- **§5. Momentum; solo recipes** (T2 for (a)–(b), T1 for (c)–(d); `Geo/Speed`, `Geo/Solo`).
  - (a) The coordinate bounds 5, 5, 1.
  - (b) The speed estimate |posX − (posZ + posY)| ≤ s² on ballast axes along a Path in the cones.
  - (c) The offset law and the support of solo tables.
  - (d) Missing for the corner restriction of a solo table when the momentum bounds force W.

**Layer 2: the activation test of a step (§§6–7).**
- **§6. Beams and lamps** (T2; `Geo/Beam`, `Farm`, `Cast`, `Shine`, `Scenes`, `Parade`).
  - (a) The beam is good, and the beams of distinct batches split.
  - (b) The count and weight of a farm under a cylinder.
  - (c) The lamp is a valid panel for the beam (Part II §3(b)), with the five listed bounds and
    identities.
- **§7. The parade and the test gate** (T1; `Geo/Parade`, `Geo/Strobe`).
  - (a) Some table g ready at 1/L and scope Q have restrict(Q, bare(f), Seat(ret_x σ)) =
    pre(g, diag(Seat(ret_x σ))).
  - (b) The reading of keepX, Good and the decoding automaton on seats.

**Layer 3: amplifier and tails (§§8–10).**
- **§8. Bands and ferries** (T1; `Geo/Band`): (a) ferries are switches keeping cells, phases and
  residence; (b) the Euclidean band facts.
- **§9. The amplifier and the mural** (T1; `Geo/Mural`).
  - (a) The block form of amp.
  - (b), (c) The plugs and the head's stake, stake(head f) = cols·stake(input f).
  - (d) post(op(rev plugZ(i)), pre(table(amp(f, t), f), op(plugX(j)))) = table(solo(f, t(i, j)), f).
  - (e) slice(mural T, f) = amp(f, T f).
- **§10. Band shifts intertwine; tails** (T1; `Geo/Parallel`, `Geo/Trail`).
  - (a) The intertwining criterion.
  - (b) Ferries commute with tables of compatible blocks.
  - (c) Scene seats outside the tail lie in the head.
  - (d), (e) Tosses and their naturality along a pushed hue.

**Layer 4: consoles (§§11–13).** p ∈ ★(Stage), G a scale, kx a signature, C a length category at
G with signature kx, and V an object of C.
- **§11. Consoles** (T1; `Geo/Console`).
  - A console: an action of host(p) on V (Part II §1) whose gates at internal tables ready at
    1/L_p are injective, with dim V = 1 and ker(id + id) = ⊥.
  - Its laws: play injective on ready tables, and the laws of chip and play under identity, mul,
    sums, zero, post, pre, Missing and Square.
- **§12. Masks as subobjects; wiring** (T1; `Geo/Window`, `Geo/Wiring`).
  - (a)–(b) The proj/view calculus.
  - (c) Wiring identities.
  - (d) Images of views under Missing.
  - (e) view P ⊓ ker play f = ⊥ for a restriction equal to a ready table on P.
  - (f) G1.
- **§13. Switches and the sizes of seats** (T1; `Geo/Cars`, `Geo/Attic`: size).
  - (a) liftS and backS.
  - (b) Switches preserve dim.
  - (c) The size dim seats(M) = res(★stake(M)).
  - (d) G2.
  - (e) G3.

**Layer 5: tracks, rigs, lasers, selection (§§14–18).**
- **§14. Tracks; recipe operators and waves** (T1; `Geo/Dial`, `Geo/Lens`).
  - (a) The constants under a track, with their sizes and G-smallness.
  - (b) run is legal and additive and squares around internal diamonds.
  - (c) The wave laws, wave(N·n) = id and wave(N/2) = −id.
- **§15. The rig of a step** (T1; `Geo/Aperture`, `Geo/Loupe`). (a) zoom is a screen; (b) waves are
  beats; (c) momentum; (d) rig(f) is a rig from X(f) to Z(f) (SamplingFromExpandingNets §4).
- **§16. The laser of a step** (T1; `Geo/Kine`: reads, cols_rate, input_dim, laser). (a) poseX_f
  reads keep(f) on good(f) within reso; (b) cols f ≤ rate(f)·Rows; (c) seat lengths and dim X(f) ≤
  gap(62); (d) rig(f) has a laser with parameters (reso, rate(f), gap(99)).
- **§17. The harness and readout** (T1; `Geo/Harness`, `Geo/Codec`).
  - (a) harness(f) is injective with range head(f).
  - (b) The readout identity.
  - (c) dim(head(f) ⊓ ker sing(f, verse c)) ≤ dim ker run_(cols f)(rig f, c).
- **§18. Selection and synchronisation** (T1; `Geo/Select`: select; `Geo/Rainbow`; `Geo/Sync`:
  loss, synthesize).
  - (a) Selection of a stanza family from a solving menu.
  - (b) The slice, tapestry and rainbow identities.
  - (c) avg loss of rainbows ≤ gap(24).
  - (d) The averaging selection over G-small I and testable J, stated for every legal F ≥ 0 as filed.
  - (e) Synthesis: a fast meter with Sampling and Port gives an internal recipe with loss ≤ gap(19)
    at every step.

**Layer 6: the cube and the veto (§§19–21).**
- **§19. The cube of a running recipe** (T1; `Geo/Avatar`, `Haze`, `Halt`, `Pocket`, `Assemble`:
  buildCube, block).
  - (a) Prize, mist and store lengths.
  - (b) Marches and their squares.
  - (c) The toll bounds.
  - (d) Packs.
  - (e) avatar(r) is a cube on (p, V) (Part I §9).
  - (f) Block: if the meter is fast and Sampling(meter, V) holds, Port(meter, V) fails.
- **§20. Constants, the clock, large hyperreals, the environment** (T1; `Geo/Base`, `Clock`: phase,
  clock; `Env`; `Realize`: Live, realize; `Relative`: Live.track).
  - (a) The arithmetic of bit, n and N0.
  - (b) clock(h) is a fast clock of every G ≥ EjS_2.
  - (c) Large(Ej_j) for every standard j > 4.
  - (d) Realisation: Large(L) gives a live internal stage p with ★L_p = L and ★e_p = env(L).
  - (e) A live p has a track at every such G, with meter clock(h).
- **§21. The veto** (T1; `Geo/Goal`: Active, Veto, Can, Goal; `Geo/Relative`: NeedsSampling,
  relative; applied in `EllipticRank/Production.lean`, production).
  - (a) Active(L, a).
  - (b) Veto(L, e, S).
  - (c) Can(L, e).
  - (d) Goal: Can(L, env(L)) for every L with Large(L).
  - (e) NeedsSampling: Sampling(c, V) for every scale, signature, length category, clock and object.
  - **Theorem:** NeedsSampling implies Goal. With SamplingFromExpandingNetsPartII §19(b) the Goal
    holds.
  - The filing's four remarks (i)–(iv) on what the statement is not stay in the README.
- **§22. What the manuscript states.** A comparison with M2 Theorem 12.9 and its proof (pages in
  C2). It is not a target.

## Suppliers

None of these is on main, at an open roadmap pull request, or in `merge-order/ORDER.txt` yet.
Each is an open board target or design. The design cites them by the ids their designs adopt (C4).
The filing asks no supplier for an addition, and triage found none needed: G1–G3 are stated here
(see Risks for G1's owner).

| Supplier (board) | What is used |
| --- | --- |
| ObstructionToMixing, Part I (#41706, claimed, no triage yet) | §1 (stages, e(p), margin); §6 (signal); §8, §8(a) (boards, push, pending hues, Compat); §9 (scenes, skeletons, packs, cubes); §12(c) (the cube obstruction); §13 (rises); §14 (tests); §15 (the palette bounds: rows, pack, β, cols, R, C, good, I); §17, §17(c) (RID, YID, assign, tails); §18 (designs, cx, cz, keepX); §19, §19(a) (knots, retention); §20 (suites, Covered); §21, §21(a)–(c) (Good, boosted, precision, the scan); §22, §22(c) (scores); §24 (blocks, steps, |steps| ≤ A³); §26, §26(c) (media, wipe, On, cylinders); §27, §27(b)–(c) (mix, Link, diamonds, pass) |
| ObstructionToMixingPartII (#41707, claimed, no triage yet) | §1 (actions of a stock); §3, §3(b) (pieces, valid panels); §8, §8(b) (layers, batches, nodes, slots, ν(s)); §9, §9(a)–(b) (paint, stripes, cells); §10, §10(a), (c) (flashes, cables, bricks, η, o, the stage's stock and its fit); §13 (masks); §14 (seats, parades, ready tables); §15 (the walk); §16, §16(c) (stakes, coin, streak); §17 (switches, diag, restrict); §18 (baskets, Adds, Advance); §19 (stakes of scenes); §20, §20(a)–(c) (knots_w, clip, input, output, head, ret_x, ret_z, lost); §21(c)–(d) (balance, suite(f)) |
| SamplingFromExpandingNets (design #42916) | §1, §1(a) (clocks, fast clocks); §3 (beats, locking, stability, screens, reading); §4 (rigs, bare maps, lasers); §5 (plays, choirs, run_k, menus, solving); §6, §6(c) (nets, expansion, Port); §7(a)–(c) (Sampling, phase, echo, Synchrony); §21 (the synchrony theorem) |
| SamplingFromExpandingNetsPartII (design #42911) | §19(b), the sampling theorem, which proves NeedsSampling (§21 only) |
| HyperfiniteLengthCategories (design #42849) | §5 (★, ★[x := e], transfer); §6, §6(e) (internal maps, predicates, [n], \|A\|ₕ, idx infinite); §8 (testable types); §§9–12, §10(c) (legal families, internal maps from legal families) |
| HyperfiniteLengthCategoriesPartII (design #42868) | §1 (≼_g, ≺_g, ≤ₐ_g); §2 (scales, moderate, tiny); §6 (R_G, res); §7(d) (G-small types); §8(c), (e), (f) (bounds, legal minimisers); §12 (residue sums, averages); §13(e) (telescoping); §14(b), (c), (e) (K, Qbits_K, Q_K, the horizon, Ejbits_j, Ej_j, EjS_j) |
| HyperfiniteLengthCategoriesPartIII (design #42875) | §§2, 4 (signatures, length categories); §9, §9(c) (objects, subobjects, dim, modularity); §12 (maps, images, kernels, rank–nullity); §14(a) (subobjects as objects, inc_U, corestrictions); §§15–16 (products, single, eval, copi, sums of maps); §17(d) (dim Π = Σ dim); §18(c) (telescoping of maps) |
| SimultaneousArithmeticRealization (design #42823) | §1, §1(e) (environments, cells, bricks, CellCone, BrickCone, stocks, place, Fits); §2, §2(a)–(e) (tables, signed cell tables, scalars, mul, post, pre, Missing, Vote, Square, sectors, activation, Ready); §6(a), (f) (pins) |
| ActivationOfProjectedProductsPartII (design #42698) | §14(a), (c), (e) (activation problems, activation at (M, c), knots) |
| Mathlib | `Int.negOnePow`, `Int.negOnePow_add`; Euclidean division in ℤ (`Int.ediv_emod_unique''`); `Fin`; `Option.bind`, `Option.map`; `Finset.exists_subset_card_eq` (through Part II §18 and G2) |

## Consumers

Board targets that cite this part, read from their issue texts (data):
- **InterpolationAtRetainedPlacesPartV** (#41812). Hypothesis (1) of its headline is the Goal
  §21(d), which it takes from the theorem of §21 with NeedsSampling §21(e). Its Delivered contains
  the veto §21(b).
- **VerticalFluxReductionPartII** (#42192). Its §2 (valid requests and setups) asks a setup for
  Veto §21(b) and cites §21 on its Needs line.
- **VerticalFluxReductionPartIII** (#42193). It cites clock(h) §20, §20(a), Active §21(a) and the
  veto §21(b): its compiled housing action is active, and the veto denies a port.
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334). Its production chain cites the goal
  of §21.
- Through those, the collection's assemblies for ZerosOfEllipticLFunctions, RankAndOrderOfVanishing
  and TateShafarevichFiniteness (named only).

## Sources

Both sources are legal: the authors' repository, Apache-2.0, `licence_class = "author-page"`. They
are recorded in `packages/ObstructionToMixingPartIII/sources.toml` under the family's keys.
- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, preprint (M2), openai/math at commit 25d68c0, `paper.pdf`. Not refereed.
  - Cited for the Scope, the Classification lines of §§13, 18 and 19, and §22.
  - Pages as in C2. Printed pages equal PDF positions.
- **OAI26lib.** The collection's Lean library, `lean/OAI/NumberTheory/EllipticRank/Geo` and
  `EllipticRank/Production.lean`, at commit 25d68c0. Machine-written, not refereed. Cited by file
  and declaration name for every section.

No other literature is used. Euclidean division and the finite counting facts are standard and
come from Mathlib. No text is missing, and there is no `needs-references.toml`.

## Risks

- **Every supplier is unwritten.**
  - Parts I and II are claimed targets without a triage file. SamplingFromExpandingNets I–II,
    HyperfiniteLengthCategories I–III, SimultaneousArithmeticRealization and
    ActivationOfProjectedProductsPartII are designs not yet started.
  - None is in `merge-order/ORDER.txt`.
  - The design writes against filed ids, and they can move (C4). The section check cannot resolve a
    supplier that is not yet a pull request, so the package gate waits on the suppliers or cites
    them as the board's practice requires.
  - This part must come after all nine suppliers and before InterpolationAtRetainedPlacesPartV,
    VerticalFluxReductionPartII–III and RestrictionToSynchronizedIntervalsPartVIII.
- **`Suggested.lean` depends on nine other acceptance tests.**
  - The headline needs Stage (Part I), Action (Part II), Port and Sampling (SamplingFromExpandingNets),
    Ready and Fits (SimultaneousArithmeticRealization), ★ and EjS (HyperfiniteLengthCategories I–II)
    and length categories (Part III of that roadmap).
  - The test cannot elaborate until those modules exist.
  - ★(Stage) needs Part I's Stage to be a type that the quotation accepts (its level). If Part I's
    design gets this wrong, Layers 4–6 cannot be stated.
  - The proof fields of clock(h) are C7's trap.
- **T2 sections.**
  - §§4–6 rest on numerical side conditions that the filing calls "the Lean's", for example the
    first two groups of panel fields, tile load and room in §6.
  - A reviewer may ask them to be written out. The design must at least name each one and its
    file.
- **A conditional headline.** The veto is conditional on Active, exact injectivity of every ready
  gate, which nothing in this family proves. The README must say so where the Goal is stated, as
  the filing's remark (ii) does, so that no consumer reads the Goal as unconditional expansion
  failure.
- **Size.**
  - About 75 clauses in 22 sections, with long routes.
  - G1–G3 add three clauses.
  - The design may split long sections (§6, §18, §19) into several ids under one filed number, and
    must keep the filed numbers.
- **G1's owner.** If HyperfiniteLengthCategoriesPartIII's design states idempotents first, G1 moves
  there and becomes a citation. Otherwise it is owned here, which is unusual for a general fact
  about length categories. The design says so in the Classification line.
- **The sources** are machine-written and unrefereed. Every route is the collection's Lean, checked
  only by its build at commit 25d68c0. M2 is a comparison only.
