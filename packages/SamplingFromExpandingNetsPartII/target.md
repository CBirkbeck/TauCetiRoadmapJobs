Verdict: part-ii
Name: SamplingFromExpandingNetsPartII
Base: SamplingFromExpandingNets
Owner: none

## Scope

This is Part II of the two-part SamplingFromExpandingNets family. Part I is the base roadmap,
SamplingFromExpandingNets (board target #41558, claimed and being triaged at the same time as this
one). Part I states the objects and the two contracts: clocks, beats, screens, readers, rigs,
lasers, plays, choirs, menus and "solves", permutation nets, expansion, ports, Supply, and the
sampling property Sampling(c, V) of its §7(a). Part II proves that property for every scale,
signature, length category, clock and object. That makes it a continuation of Part I in the same
direction: it starts where Part I's definitions stop and imports them by section. The filed text
(`packages/SamplingFromExpandingNetsPartII/filed.md`) is the specification. The report
(`reports/TARGET-SamplingFromExpandingNetsPartII.md`) records the searches and the checks.

The roadmap owns the collection's proof of its sampling theorem (filed §19(b)), the Lean form of
M2 Theorem 11.6 "Sampling" with the differences the filing lists. In words: given one expanding
permutation net with a short seed on the flags of V, with dim V polynomially bounded, there is one
testable menu of choirs with q^a rows that serves every rig with a laser. For each such rig whose
k-fold input embeds in V, some seed gives a matrix whose kernel has dimension at most
res(q^a)·h + b·dim X + ε. The filing gives four layers, each named by its mathematics, and the
design keeps them:

- **Layer 1, screens, returns, fills, tolls, twists (filed §§1–5).**
  - Screens, painted flags and walls (§1).
  - Opposite pairs of flags, their returns R(X) = (X + p) + m, energy and width, with the bend
    inequality (§2).
  - The fill fill_f(X) = tr X − moment(X, ker f) (§3).
  - Masses through a screen, overlaps, packings, blackouts, crossings, tolls, and the price of a
    toll (§4).
  - Oaks of a beat, and the twist inequality, which bounds the fill of a sum of delayed taps at a
    returned oak by the average over Time of the fills of the tuned responses (§5).
- **Layer 2, one row (filed §§6–12).**
  - Rays, poses, rooms and seed rays (§6), and the first payout (§7).
  - Merged rays and tempering (§8), and twisted plays and marks, with the push (§9).
  - Gates that keep a walk vertex (§10). These are hinge moves, walk seeds and the bisection
    driver.
  - The transfer theorem (§11), and levels with the one-row theorem (§12).
- **Layer 3, many rows (filed §§13–17).**
  - The decrement chain (§13).
  - Columns: keyboards, strums, packed beats and tremolos (§14).
  - Cues and the heat inequality (§15).
  - Stacks and the tally (§16), and marches (§17).
- **Layer 4, the theorem (filed §§18–19).** Rows by induction (§18). Cash, and the sampling
  theorem (§19).

The dependencies force this order:

- §§2–4 are stated through the painted flags of §1.
- The twist inequality §5 uses returns (§2), fills (§3) and Part I §20.
- Rays and the first payout (§§6–7) use §§1–4.
- Tempering and the push (§§8–9) use the bend of §2(g) and the twist of §5.
- The transfer (§11) needs the mild gates of §10 and the elastic scores of §9.
- The one-row theorem (§12) combines §§7–11.
- The many-row sections (§§13–17) use the fills and the twist of Layer 1 on X^k.
- The induction (§18) starts from §12(c) and steps by §17.
- §19 cashes the cue at U = ⊤.

**Boundaries.** The following are owned elsewhere, imported by name and section, and never
restated:

- **Part I (SamplingFromExpandingNets).** It owns every object of the contract:
  - clocks and fast clocks (§1);
  - balanced maps, decks and refresh, slim and tiny types (§2);
  - beats, screens and readers (§3);
  - rigs and lasers (§4);
  - plays, choirs, X^k, eval, run_k, menus and "solves" (§5);
  - nets, variance, edge, expansion and Port (§6);
  - Sampling(c, V) (§7(a)).

  It also owns the tools that Part II applies:
  - gossip and its inequalities (§8), trails and lazy walks (§9), decay (§10(b));
  - embeddings (§11(a)) and held flags (§14);
  - gossip runs, mild nets, monotone costs and consensus (§15);
  - sites and Supply, and Port gives Supply (§18(e));
  - Time (§19);
  - lanes, conv, tuned(z), good data, the Fourier bound and the lost-lanes bound (§20).
- **HyperfiniteLengthCategories, Parts I–IV and VI** (board targets), at their filed ids:
  - transfer, internal types and legal families (I);
  - growth relations, R_G with res, small types, extrema, residue integrals and sums, and
    telescoping (II);
  - subobjects, maps, rank–nullity, hyperfinite products, joins and sums (III);
  - flags and their calculus (IV);
  - d, norms, mid and the CN inequality for flags, and products of flags (VI).
- **MetricPoincareInequalities §§5–8**, **CATZeroSpaces §1.1**, the **MatroidOptimization**
  addition that HyperfiniteLengthCategoriesPartIV §10 requests (A2 there), and the
  **SamplingAndDiscreteFourierAnalysis** Layer 2 addition that Part I §20 requests. These are
  comparisons only (C4, C7).

Not in this part, as filed:

- **Part I's own theorems:** the supply of expanding nets of every slim size (Part I §18(e)) and
  synchrony (Part I §21).
- **M2's tiled case of Theorem 11.6.** Its law is x = (1 − u)z + uy, with generators. It is a
  statement only the manuscript makes. The Lean's rigs have only the law x = z + y, and no
  consumer target cites the tiled case. It stays a difference in §19's Classification (filed
  (iii)).
- **No length category is constructed.** No deep term of the collection occurs.

### Corrections and conventions (binding on the design)

- **C1, section ids.** Keep the filed section numbers and clause letters, and record one
  convention that maps filed §k(x) to its heading. The recommended heading ids are as follows:
  Layer 1 is 1.1–1.5, Layer 2 is 2.6–2.12, Layer 3 is 3.13–3.17 and Layer 4 is 4.18–4.19, so
  filed §19(b) is 4.19(b).
  - Five board targets cite §19(b), and only §19(b) (Consumers).
  - Part I's §7(a) names Part II §19(b) as its proof, in a Route line. That is a forward pointer
    in prose from the supplier, not a Needs edge. Part II's §19 Needs line cites Part I §§5,
    7(a), so no cycle arises.
  - The other parts of the collection (HyperfiniteLengthCategories) keep filed ids in the same
    way: Part I's triage C1, Part IV's triage C1.
- **C2, the manuscript.** M2 is cited by printed number and printed page, never by lines of
  `build/main.tex`, which the filing uses. Printed pages equal page positions in the authors'
  PDF at commit 25d68c0. Triage checked them against the running heads:

  | Place in M2 | Printed page |
  |---|---|
  | §11.1 "Sampling linear maps by assigning signs to labels" | 294 |
  | §11.1.1, Definitions 11.3 and 11.4, the graph inequality (11.1) | 295 |
  | Theorem 11.6 "Sampling" and the rank hypothesis on subobjects | 296 |
  | Definitions 11.11 and 11.12 | 301 |
  | Definition 11.13 | 302 |
  | Definitions 11.14 and 11.15 | 305 |
  | Lemma 11.16 "Compression" | 307 |
  | Definition 11.19 | 309 |
  | Definition 11.20 | 312 |
  | Definition 11.21 | 313 |

  The manuscript is a comparison in Classification lines, never a route input. Each of the
  filing's seven listed differences (i)–(vii) agrees with the text (report).
- **C3, the formal library.** The collection's Lean is cited by file under
  `lean/OAI/NumberTheory/EllipticRank/SAM` and by declaration name at commit 25d68c0, not by
  line. The filed line ranges were checked against the files (report) and serve only as working
  references. Declarations are written unbackticked, so the gate does not take them for pinned
  names. The tactics (`trop`, `rtrop`, `xrtrop`, `focus_sum`, `legal`) are described in words;
  the routes write out the inequalities they close, as the filing does.
- **C4, direction of supply; Needs lines carry route inputs only.** The Needs lines of this part
  cite only Part I, HyperfiniteLengthCategories Parts I–IV and VI, and Mathlib or Tau Ceti.
  - The filing writes MPI §8 (in §10), MPI §§5–6 (in §11) and MPI §7 (in §17) on Needs lines.
    Its own Classification lines say that none of them is an instance, and that each route is
    complete from Part I §§8, 15 and the earlier sections. Part I's filing says the same of all
    its MPI citations. So MPI moves to the Classification lines.
  - CATZeroSpaces §1.1 is named in the notation paragraph as the form of the CN inequality that
    HyperfiniteLengthCategoriesPartVI §13(b) states for flags. It is a comparison.
  - HyperfiniteLengthCategoriesPartV is not cited.
- **C5, notation against Part I.** Part I owns the objects, so the design uses Part I's letters
  or maps them once in its Conventions.
  - The filing writes δ for a design and d_i for delays, where Part I writes e and δ_i.
  - Letters reused with other meanings:
    - d: the clock's res q, and the distance d(X, Y);
    - M: the clock's M, a flag in §§2 and 4, and a choir or menu from §14 on;
    - p: a mask, a flag, a net, and the laser's fraction;
    - q: the clock's q, and any q in §16.
  - Names that Part I uses in another sense:
    - mark_(T,p) (§9), against Part I §12's marks of denominator m;
    - gate_k (§10), against Part I §18(b)'s gates of the tower;
    - the price of a toll (§4(d)), against Part I §11(b)'s price(p, F);
    - cost(p) (§14(b)), against Part I §15(c)'s monotone costs;
    - tickets (§§10–11), against Part I §18's ticket map;
    - pulse (H.IV §5(e), used in §1(d)), against Part I §19(c)'s pulse_t.
  - Outside the family:
    - ExtractionOfGaussianFlagsPartV (#42167) has its own "rays", "opposed pairs", "spin" and
      "waves" (its §§10–16, Lean `XTR/Lab`). Those are other objects: ensembles of flags, and
      nearness up to p-tiny errors.
    - "The sampling theorem" here is not the Whittaker–Shannon theorem of
      SamplingAndDiscreteFourierAnalysis 6.3.
- **C6, comparisons to add.**
  - **§2 with ContinuousRankLatticesAndFiltrationsPartII §4.5** (open pull request #7002, merge
    order line 530). That section treats opposite pairs x ⊞ x′ = 0 in a CAT(0) metric space with
    a cone structure, with cancellation sets. §2(b) (‖p‖ = ‖m‖), the sign half of §2(d) (W ≥ 0),
    and §2(e) are their flag counterparts. Flags are only pseudometric, with distances in R_G, and
    + on flags is not associative (HyperfiniteLengthCategoriesPartIV triage). So §2 is not an
    instance and keeps its own route. The quantitative return bounds §2(c)–(d), (f) have no
    counterpart there; G1 below is their general form.
  - **§4(a)–(b) with MatroidOptimization §§4.2 and 4.4.** See G2 below.
  - §2 and ExtractionOfGaussianFlagsPartV §13 are not compared in either direction until the
    merge order places both.
- **C7, the two additions are comparisons.**
  - The filed §3 Needs line names the MatroidOptimization addition (the Lovász extension along
    chains of a lattice). HyperfiniteLengthCategoriesPartIV's triage gives it id 4.7 (A2 there).
    §3's route goes through the pairing (H.IV §10(c)), and H.IV §10 itself needs A2. So §3's
    Classification names A2, and its Needs line names H.IV §10 only.
  - The filed §5 Needs line names the SamplingAndDiscreteFourierAnalysis Layer 2 addition
    (convolutions with operator coefficients), clause (i) at λ = 1, which Part I §20 requests.
    Step (1) of §5's route proves the bound for consecutive times in place, for objects of C and
    a hyperfinite T. So that addition is a comparison in §5's Classification.
  - Until the additions are ported, cite each by title: "MatroidOptimization Layer 4 (its section
    on the Lovász extension along chains of a lattice)" and "SamplingAndDiscreteFourierAnalysis
    Layer 2 (its section on convolutions with operator coefficients)". Use the id that Part I's
    design gives the second.
- **C8, the headline through Part I's definitions.** §19(b) is stated as Sampling(c, V) (Part I
  §7(a)), for every scale G, signature kx, length category C at G with signature kx, clock c of G
  and object V of C. "Solves" and menus are Part I §5's. The unfolded statement may follow for the
  reader, but it must not define them again. The consumers cite exactly this universal form:
  ObstructionToMixingPartIII §21(e) names it NeedsSampling.

## Final targets

Every filed section is a final target at the filed generality, with its filed status (T1
throughout; the definitions are definitions). The locator "filed §k(x)" is the section and clause
of the filed text. Lean locators are files and declarations of OAI26lib at commit 25d68c0, under
`lean/OAI/NumberTheory/EllipticRank/SAM`. The headline comes first.

1. **The sampling theorem** (filed §19(b); Sampling.lean: sampling; the statement is Spec.lean:
   Sampling, and Rig.lean: Menu, Menu.Solves).
   - **Setting.** G is a scale, kx a signature at G, C a length category at G with signature kx,
     c a clock of G and V an object of C.
   - **Hypotheses.** c is fast (a class argument), Port(c, V) holds, and dim V ≼_d 1.
   - **Conclusion.** Take hyperfinite internal types I, D with |I|ₕ = 2^e and |D|ₕ = 2^e′
     (e, e′ ∈ ℕˢ) and |I|ₕ, |D|ₕ ≼_q 1. Take P ∈ ℝˢ with 2 ≤ P ≼_q 1, ε ∈ R_G with ε > 0 and
     1 ≼_d ε, and a standard a with [q^a] G-small. Then some menu M with q^a rows solves
     (V, c, P, ε) in the sense of Part I §5. That is: for every k with [k] G-small, all objects X
     and Z, every rig r from X to Z with a laser (P, p, h) and k ≤ p·q^a, every f : X^k → V with
     ker f = ⊥, and every b ≥ 0 in R_G with res(q^a) ≤ b², some seed σ has
     dim ker run_k(M(σ)) ≤ res(q^a)·h + b·dim X + ε.
   - **Uniformity.** M depends only on G, C, c, V, I, D, P, ε and a.
   - Equivalently: Sampling(c, V) of Part I §7(a) holds for all G, kx, C, c, V (C8). Status T1;
     a closed term in the collection's Lean development.
2. **Cash** (filed §19(a); Sampling.lean: Cue.cash). Assume A is testable and nonempty,
   0 ≤ p ≤ 1, k ≤ p·m, b ≥ 0, res(m) ≤ b² and cue(r, k, T, p, h). Then
   avg_a dim ker run_k(T_a) ≤ₐ_d h + b·dim X. T1.
3. **Rows by induction** (filed §18; Start.lean: Rig.Laser.error_nonneg, first_row; Sampling.lean:
   Can.step, Can.run). (a) h ≥ 0 when D is nonempty. (b) There is a ticketed draw of one-row
   choirs. (c) A ticketed draw with m rows gives one with q·m rows, hence one with q^a rows for
   every standard a. T1.
4. **Marches** (filed §17; March.lean: March, march, cue). Marches exist. A cue for T with b gives
   a cue for out with res(q)·b, under the filed hypotheses. T1.
5. **Stacks and the tally** (filed §16; Scorecard.lean: Setlist, stack, pool, tally), in the
   Lean's generality: any q with [q] and [qm] G-small. T1.
6. **Cues and the heat inequality** (filed §15; Cue.lean: Cue, Ticketed, tip, tip_mid, tip_lip,
   Cue.tip, Rig.tip_covers). T1.
7. **Columns** (filed §14; Keyboard.lean, Strum.lean, Chords.lean, Tremolo.lean: board, band,
   stock, key, strum, cost_low, finds, strum_oak, run_lock, tremolo, tremolo_fill). T1.
8. **The decrement chain** (filed §13; Cool.lean: cool_support, cool_add, cool_one, tail,
   cool_end). (b) states E j² ≤ max(i − pn, 0)² + n for finite chains. The filed route gives
   E j² ≤ max(i − pn, 0)² + n·p(1 − p) with no change (report); the design may state either. T1.
9. **The one-row theorem** (filed §12; Rise.lean: Level, next; Phase.lean: Short, Level.first,
   Level.iter, phase). (a) the first level, (b) the next level, (c) the theorem: there is a draw T
   of plays with res(p)·dim U − avg_t dim eval(T_t)(U) ≤ₐ_d h + ε for every rig with a laser
   (P, p, h) whose input embeds in V and every u-stable U. T1.
10. **The transfer theorem** (filed §11; Transfer.lean: Elastic, factor, factor_props, Mix.free,
    transfer): (a) free scores, and (b) the theorem with factor(c) = 32·res(ρ^L). T1.
11. **Gates that keep a walk vertex** (filed §10; Hinge.lean: move, cost, residual, Projects,
    hinge, mild; BarrierStd.lean, Barrier.lean: vertex_walk, fixed_vertex, swap_projects, mild;
    Pivot.lean: start, pivot, target, keep). The constant 1,000,000 is the Lean's; the route gives
    9,616 (filed Classification). T1.
12. **Twisted plays, marks and the push** (filed §9; Reverb.lean: reverb, reverb_eval, pay,
    spin_oak; Score.lean: Draw, mark, effort, mark_elastic, fee_elastic, push). T1.
13. **Merged rays and tempering** (filed §8; Merge.lean; Temper.lean: Enough, fee_cap, temper).
    T1.
14. **The first payout** (filed §7; Dawn.lean: laser_fee, headFactor, dawn), with
    K₀ = (res(P)²·res(|I|ₕ)·(res(10P²)²·res(P) + res(P) + 2))²/ε. T1.
15. **Rays and seed rays** (filed §6; Ray.lean; SeedRay.lean: OK, seedRay, pose, resolution). T1.
16. **The twist inequality** (filed §5; Twist.lean: Beat.Oak, Sees, Good.twist; Axle.lean;
    Augment.lean: augment, for step (1)). Assume (d, f) is a good datum, (p, m) and (q, s) are
    opposite pairs, f sees (p, q, k, e) and (m, s, −k, e) with 0 ≤ e ≺_q 1, dim X ≼_d 1, and F is
    an oak of u. Then fill_(Σ_i f_i)(R F) ≤ₐ_d avg_(z∈Time) fill_(tuned(z))(F). T1.
17. **Masses, overlaps, tolls** (filed §4; Overlap.lean: mass, overlap, packing, blackouts;
    Traverse.lean: slide_sum, crossing, toll, toll_comp, terminal, price_toll). The key clause is
    (d), the price of a toll: res(u)·res(k)·toll_y(p) ≤ W_(P,M)(F). T1.
18. **Fill** (filed §3; Fill.lean: fill, fill_mid, fill_lip, fill_nonneg, fill_le, fill_lift,
    fill_leak). T1.
19. **Opposite pairs and returns** (filed §2; Return.lean: return_zero, return_const,
    contraction, norm_eq, rebate, energy_le, width_nonneg, width_le, improves, weak; Bend.lean:
    slope_bound, bend, width_scale). T1.
20. **Screens, painted flags, walls** (filed §1; Mask.lean: mono, all, none, cover; Paint.lean:
    Paint, canvas, add, shift, scale, box; Ink.lean: palette; Walls.lean: wall, rise, fall). T1.

### General statements beside the filed ones (principle 3)

No filed clause is a special case that a consumer needs in more generality. The headline is
already stated for every scale, signature, length category, clock and object, and its hypothesis
on graphs (one port) is weaker than M2's (a graph for every length). Two groups of filed clauses
are the hyperfinite, R_G-valued forms of statements that hold in a general real setting. Neither
setting contains the other, so the filed clauses keep their own routes. The general forms belong
to the roadmaps that own their objects. They are recorded here so that the design can file them
there; no route of this part depends on them.

- **G1, returns along an opposite pair in a CAT(0) cone.** Home: an addition to
  ContinuousRankLatticesAndFiltrationsPartII Layer 4, after §4.5, citing its §§4.1, 4.2, 4.5 only.
  - **Setting.** X is a CAT(0) metric space with a cone structure, and x, x′ are opposite
    (x ⊞ x′ = 0). Put R(z) = (z ⊞ x) ⊞ x′ and g(z) = ⟨z, x⟩ + ⟨z, x′⟩ ≤ 0.
  - **Statement.**
    - ‖R z‖ ≤ ‖z‖ and d(R z, R w) ≤ d(z, w);
    - −⟨z, x⟩ − (‖z‖² − ‖R z‖²)/2 ≤ ⟨R z, x′⟩;
    - d(z, R z)² ≤ −2g(z), so R z = z exactly when z lies in the cancellation set E(x, x′);
    - −g(z) ≤ d(z, R z)·(‖x‖ + ‖z‖);
    - d(z, R z)² ≤ 8d(z, w)² − 8g(w) for all z, w.
  - **Route.** The filed route of §2(a)–(d), (f) carries over word for word, with 4.2(a), (b),
    (e) in place of the flag identities. Triage checked it (report).
  - CRLF II §4.5(b) has only the exact case z ∈ E(x, x′).
- **G2, overlap, packing and blackouts for supermodular set functions.** Home: an addition to
  MatroidOptimization Layer 4. It can stand beside the lattice section A2 that
  HyperfiniteLengthCategoriesPartIV requests, and cites §§4.2, 4.4 and Tau Ceti
  `TauCeti.IsSubmodular`.
  - **Setting.** f is a monotone supermodular function on the subsets of a finite set α with
    f(∅) = 0, and (e_i), i ∈ I, is a finite family of subsets of p.
  - **Overlap.** If every point of p lies in at most b of the e_i (b ≥ 0 real), then
    Σ_i f(e_i) ≤ b·f(p).
  - **Packing.** For pairwise disjoint e_i, Σ_i f(e_i) ≤ f(p).
  - **Blackouts.** Drop the condition e_i ⊆ p and let I be nonempty. If every point of p lies in
    at least a fraction β ∈ [0, 1] of the e_i, then avg_i f(p \ e_i) ≤ (1 − β)·f(p): overlap for
    the sets p \ e_i with b = (1 − β)·|I|.
  - **Route.** The Lovász extension of f is concave and positively homogeneous by 4.4 applied to
    −f, hence superadditive. It is monotone for monotone f. So
    Σ f(e_i) ≤ L(Σ 1_(e_i)) ≤ L(b·1_p) = b·f(p) by 4.2. This is the filed route of §4(b) with the
    Lovász extension in place of the flag pairing.
  - §4(a)–(b) compare with it in their Classification, as the filing's own wording ("facts about a
    supermodular set function") suggests.

## Suppliers

**Part I (SamplingFromExpandingNets, board target #41558, claimed).** Cited by its filed section
ids. Each id was checked against the filed text of its issue (report):

- §1 (clocks, fast clocks, (a) the growth facts);
- §2 (balanced maps, decks and refresh (b), slim and tiny types (c));
- §3 (beats, screens (b), readers (c));
- §4 (rigs and lasers);
- §5 (plays, choirs, X^k, eval, run_k, menus, solves);
- §6 (nets, variance, edge, expansion, Port);
- §7(a) (Sampling(c, V));
- §8 (the opening's bound d(X, Z)² ≤ 2d(X, Y)² + 2d(Y, Z)², gap, (b) the product inequality,
  (d) flags within [0, 1]);
- §9 (trails, lazy walks);
- §10(b) (decay);
- §11(a) (embeddings);
- §14 (held flags, (b) casts are held);
- §15(a)–(d) (gossip runs, mild nets and the contraction, monotone costs, consensus);
- §18(e) (sites, Supply, Port gives Supply);
- §19 (Time);
- §20 (lanes, conv, tuned, good data; (a) the Fourier bound; (c) the lost-lanes bound).

**The HyperfiniteLengthCategories family (board targets; none has a README yet).** Cited by the
filed ids below, each checked against the filed text (Parts I–IV on the board, Part VI in its
issue #41557):

- **Part I** (triage #42847, `design`): §5 (transfer), §10(c) (legal maps on testable types are
  internal).
- **Part II** (triage #42853, `part-ii`):
  - §1 (≼_g, ≺_g, ≤ₐ_g, =ₐ_g), §6 (R_G, res);
  - §7(d) (small types are testable);
  - §8(e) (maxima of legal families are attained);
  - §11 (residue expectations, (e));
  - §12(b), (d) (residue sums, averages);
  - §13, §13(e) (telescoping; exact ascent and descent over a G-moderate range).
- **Part III** (triage #42874, `part-ii`):
  - §9(c) (dim strictly increasing);
  - §12(c) (rank–nullity on every subobject);
  - §15(c)–(d) (products, meets);
  - §16(c)–(d) (copi, hyperfinite sums and joins; the filing writes §16(d) for both);
  - §17(d) (dim of a hyperfinite product);
  - §18(c) (telescoping maps).
- **Part IV** (triage #42871, `part-ii`):
  - §2(c) (const and "within");
  - §4(d) (+, shift, scale and the characterisation of +);
  - §5(e)–(f) (pulse, stair, the levelwise comparison);
  - §§6–7, 7(c) (lifts, tr, over, leak);
  - §10(a)–(c) (lifts under scale and shift, supermodular lifts, moment and pair);
  - §11(a), (c), (d) (cone identities, bounds, passing through a map, feed).
- **Part VI** (#41557, claimed):
  - §§5–6 (identities; the metric, the four-point estimate, d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W),
    §6(c));
  - §10 (fine points: pair and d through them);
  - §11 (hyperproducts of flags);
  - §13(a)–(b) (d a pseudometric; mid and the CN inequality, the midpoint pairing).

**Comparisons only** (C4, C6, C7; no Needs edge):

- MetricPoincareInequalities (design available, #42700): §§5(c), 6(b) in the form 6(f), 7(d),
  8(b)–(d). Each id was checked against the filed text; §8(d)'s constant 96K + 16 is in it.
- CATZeroSpaces §1.1 (main).
- ContinuousRankLatticesAndFiltrationsPartII §4.5 (#7002).
- MatroidOptimization §§4.2, 4.4 (main), with HyperfiniteLengthCategoriesPartIV's addition A2.
- SamplingAndDiscreteFourierAnalysis Layer 2 (main), with Part I's addition.

**Mathlib, Tau Ceti.** No route of this part names a pinned declaration. The routes work in the
family's framework, which neither library has (Risks).

**Additions.** The filing asks no supplier for a new addition. The two it names already belong to
other packages: A2 (HyperfiniteLengthCategoriesPartIV) and Part I's SDFA Layer 2 addition (C7).
Triage searched for both (report): neither is stated in Mathlib, Tau Ceti or any roadmap, and both
are recorded by their own packages. G1 and G2 above are triage's recommendations, not requirements.

**Merge order.** After Part I, HyperfiniteLengthCategories Parts I–IV and VI, and their suppliers.
After ContinuousRankLatticesAndFiltrationsPartII (order line 530) if the C6 comparison is kept.
Before every consumer below. No part of either family is in `merge-order/ORDER.txt` yet.

## Consumers

Board targets that cite this part, read from their issue texts (data). Every one cites §19(b),
the universal form of C8:

- **ObstructionToMixing** (#41706), **ObstructionToMixingPartII** (#41707) and
  **ObstructionToMixingPartIII** (#41708). Their Scope says the goal follows from NeedsSampling
  (Part III §21(e): Sampling(c, V) for every scale, signature, length category, clock and object),
  "which SamplingFromExpandingNetsPartII §19(b) proves". Part III §21 also uses Part I §§1, 3–7,
  21.
- **InterpolationAtRetainedPlacesPartV** (#41812). Hypothesis (i) of its headline rests on §19(b)
  through ObstructionToMixingPartIII §21.
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334), whose chain cites "SEN-II §19(b)".
- **Part I (SamplingFromExpandingNets)** names §19(b) as the proof of its §7(a). This is prose in
  the supplier, not an edge (C1).
- **Through these:** the collection's end goals TateShafarevichFiniteness (#7619),
  RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions (#7622), open pull requests. None
  of them cites this part directly.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, the preprint (M2) in the authors' repository openai/math at commit 25d68c0,
  `paper.pdf`.
  - Licence: Apache-2.0, licence class author-page, certified in `sources.toml`. It is the same
    key and file as in the HyperfiniteLengthCategories packages.
  - Locators: the printed pages of C2, each checked in the text.
  - Use: a comparison only (§19's Classification and the counterparts named in the filing).
- **OAI26lib.** The formal library of openai/math, `lean/OAI`, at commit 25d68c0. Apache-2.0,
  machine-written and not refereed; licence class author-page, certified. The key is the
  family's, keyed here by `SAM/Sampling.lean`.
  - Read at that commit through the sources service: the 36 files of the Source lines (Sampling
    among them), plus Spec, Rig, Port and the Part I files that the filing cites by line (Marks,
    Cast, Mix, Decouple, Supply, Lead, Fourier, Tone).
  - Every filed line locator that triage tried agrees with the files.
  - No `sorry` and no `axiom` occur in them.
- No book or paper is cited, and none is needed: every route is written in the filing. Nothing
  went to `needs-references.toml`.

## Risks

- **The family is not written yet.** Part I is being triaged now (#41558, claimed). The
  HyperfiniteLengthCategories parts are triaged (I–IV) or claimed (VI), and none has a README.
  MetricPoincareInequalities is an available design.
  - This part's Needs lines cite filed ids, each of which was checked.
  - If a design renumbers, this part follows. The family's C1 conventions (keep filed ids) make
    that unlikely.
  - If Part I's triage changes a Part I id that Part II uses (Suppliers), the design maps it.
- **Statability of `Suggested.lean`.** The headline needs, from Part I:
  - Clock with fast clocks;
  - Rig, Laser, Choir, Menu and Menu.Solves;
  - Net, Expands and Port.

  Through them it needs the whole framework of HyperfiniteLengthCategories: ℝˢ, scales, R_G,
  legality, length categories, Sub V and flags. Mathlib and Tau Ceti have none of it.
  - An acceptance test cannot import another roadmap's `Suggested.lean`. As
    HyperfiniteLengthCategoriesPartIV's triage notes, the design either restates the needed
    definitions with identical bodies, after the suppliers fix them, or takes the framework as a
    structure of parameters.
  - No definition may rest on a sorried proof.
  - The headline theorems to state are §19(b) (C8), §19(a), §18(c), §17, §12(c), §11(b) and §5.
  - Elaboration time must be watched.
- **Size.** Nineteen sections, about forty Lean files, and many clauses, each with legality side
  conditions. The design should state one convention for "legal" and "≤ₐ_d between legal
  families" (the filing's §9(d) remark) rather than repeat it.
- **Machine-written sources.** The library and the manuscript are unrefereed. Triage checked the
  following routes in full and found no error (report):
  - §2(c), (d), (f);
  - §4(d) (the wall formula for W and the sliding sum);
  - step (1) of §5 (cum ∘ (ray_t − ray_(t+1)) = ray_t, and the telescoping);
  - §6(d) (pose and resolution);
  - §7(a), (d);
  - §8(d);
  - §10(a) (the cost identity and 9,616 ≤ 1,000,000);
  - §§12(a), (c), 13(b)–(c), 18(b) and 19(a)–(b).
  The other sections were read for consistency with their files, not re-derived. The design
  should re-derive §§9(b), 11, 14(d), 15(c), 16(b) and 17, the longest routes.
- **Supplier additions.** A2 (MatroidOptimization, through HyperfiniteLengthCategoriesPartIV) and
  Part I's SDFA Layer 2 addition must be accepted in their own packages. Here they are
  comparisons only (C7), so a change there moves only a Classification line.
- No foundation far above the library beyond the family itself. Every route is complete from Part
  I, HyperfiniteLengthCategories I–IV and VI, and earlier sections. No source is missing.
