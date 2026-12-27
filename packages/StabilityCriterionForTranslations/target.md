Verdict: design
Name: StabilityCriterionForTranslations
Base: none
Owner: none

# Stability criterion for translations, Part I: weights on intervals, mesh sums and slopes; passing with tiny leakage and the restriction of flags to radial sub-slots; statistics additive under halving and the weaves of restricted flags

Filed as board issue #47513. The filed text (`packages/StabilityCriterionForTranslations/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C13 and the general targets G1–G2 below. The report
(`reports/TARGET-StabilityCriterionForTranslations.md`) records the searches and the checks.
Every filed Source position I sampled (seventeen library files) lands on the declaration it names.
Every filed route I re-derived holds, and no filed statement is false as written. One supplier
citation is wrong (C4).

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | this roadmap | target #47513 |
| II | StabilityCriterionForTranslationsPartII | target #47628, available, no triage file: prefix quotients, digit chambers and images in them |
| later | not yet filed | the filing's family description: bars and dimension counts, apertures and panels, tests on cells matched by dilation by a prime power, and the stability criterion (M1 Proposition 7.51) |

**Why `design`.** This entry opens a new roadmap and continues none. It is Part I of the family
whose name it carries. Its objects are new: passing of a flag through a map with integrated leakage
tiny at a scale, with the laws of that relation; the two clauses of stability in integrated leakage
for an arbitrary radial view and an arbitrary family of endomorphisms, with their closure laws; the
restriction X|t of a flag on a live slot to a slot t ≤ s, and the section of the restriction for a
radial sub-slot; statistics of slots that are additive under halving up to an error tiny at g, with
their cumulative functions and their sums over apart sub-slots; the change of slot for horizontal
length and the gain on halving; and the additivity of the weighted trace, L¹ distance, hinges,
squared tails and squared distances of the weaves of restricted flags. It builds on the flag
calculus of the HyperfiniteLengthCategories family, the station roadmaps, HorizontalLengthAndPrimeStencils
and its PartII, the weave of InterpolationByReferenceFlags and the integrated-leakage notion of
GaugeChangeByExchange. A Part II verdict would need a base continued in its own direction, and
none is. The roadmap that holds M1 Proposition 7.51 is this family's later part; this entry states
nothing of it.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests, with the board's packages and
with the pinned Mathlib and Tau Ceti (report §§2–4).
- *Its own Part II* (#47628) cites this part only for comparisons in its §9 (filed "Part I §§1,
  6(a)"). It restates nothing here. Its objects (prefix quotients X/Im_c(X), digit chambers and the
  images in them) are disjoint. It is a sibling and consumer, not a merge.
- *The suppliers list this target as a consumer* and restate none of its sections:
  GaugeChangeByExchange (its §§1(a), (b), 12(b)), InterpolationByReferenceFlags (§8),
  InterpolationByReferenceFlagsPartV (4.7(a), the exact case of §1, by that brief's C9),
  HorizontalLengthAndPrimeStencils (§§1(c), (e), 2(a)–(e), (g), 3(a)) and its PartII (§2(k)).
  GaugeChangeByExchange's brief records that this target "only locates Weave/Settled", which
  GaugeChangeByExchange restates.
- *Nearest neighbours plan other objects.* ExtractionOfGaussianFlagsPartV 3.12 (open PR #9510)
  takes cuts of an ensemble modulo p-tiny leakage of subobjects, a lattice quotient and not the
  leakage of flags through maps. MinimalCostLiftsPartII (design #47010) reads leak_f on points of
  views at a coarser precision. HyperfiniteLengthCategoriesPartIV 2.7(c) and 3.11(d) hold the exact
  leakage inequalities, on which 2.4 rests. HyperfiniteLengthCategoriesPartVI 2.7(f) compares
  squared tails under exact comparison of hinges; 1.3 is the version with tiny errors for any
  function with a prescribed slope. These are suppliers or comparisons.
- *The library files are restated nowhere else.* No package, triage, open roadmap pull request or
  board issue other than this one restates RankCircuits/Weave/{Intervals, Mesh, Trailing, Soft,
  Closures, Arcs, Widen, ArcPair, ArcMass, Sisters, TrailMass, Rebase, HLRes, HorizontalMass}. The
  other "Weave" folders cited on the board (EllipticRank/Apex/Weave, the tensor Weave folders) are
  different code.
- *No roadmap, pull request, package or library* has "tiny leakage" of flags, "additive statistic",
  "radial sub-slot", "integrated leakage" or a section of the slot restriction. The phrase searches
  of `roadmaps grep` over main and all open heads returned nothing in this sense (report §3).

## Corrections and conventions (binding)

- **C1. Section ids.** The family convention (HyperfiniteLengthCategories I–VI,
  RestrictionSpacesOfStations I–III, InterpolationByReferenceFlags, GaugeChangeByExchange,
  HorizontalLengthAndPrimeStencils) is "item L.k = filed §k, clause letters and numbers kept":
  - Layer 1 (weights on intervals, mesh sums, slopes): 1.1, 1.2, 1.3 (filed §§1–3).
  - Layer 2 (passing with tiny leakage, the hypotheses on a flag, restriction): 2.4, 2.5, 2.6, 2.7
    (filed §§4–7).
  - Layer 3 (additive statistics, horizontal length under change of slot, weaves): 3.8, 3.9, 3.10,
    3.11 (filed §§8–11).
  - So filed §4(a)(9) is 2.4(a)(9), §7(c)(3) is 2.7(c)(3), §8(d)(2) is 3.8(d)(2), §10(e) is 3.10(e)
    and the headline §11(e) is 3.11(e). Part II cites §§1, 6(a) as 1.1, 2.6(a). Renumbering would
    break it and the later parts.
  - Filed §12 (comparison, no statement) becomes the closing section "Relation to the manuscript",
    with no status and no line of needs; 4.12 if a check asks for an id.
  - New ids collide with no filed one: G1 is 0.13 (a Layer 0); if a check refuses a Layer 0, G1
    becomes the final clause 1.1(b) and the filed statement 1.1(a). G2 is the new clause 2.6(c).
  - The order is forced: 1.1, 1.2 and 1.3 use suppliers only; 2.5 uses 2.4; 2.7 uses 2.4–2.6; 3.8
    uses 1.1 and 1.3; 3.9 uses 1.3, 2.5–2.7 and 3.8; 3.10 uses 1.2, 2.6, 2.7 and 3.9; 3.11 uses
    1.3 and 2.5–3.10. Layers 1 and 2 do not use each other; keep the filed order.
  - The Conventions carry the table filed §k ↦ L.k once.
- **C2. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`. Every id was
  read at its owner (the open heads, the accepted designs, or the briefs of the board-only
  suppliers; report §4).

  | Filed | Cite as |
  | --- | --- |
  | HLC I §§5, 8, 9(d), 10(b), (c), 11(a), (b) | HyperfiniteLengthCategories 2.5, 3.8, 4.9(d), 4.10(b), (c), 4.11(a), (b) |
  | HLC II §§1(a), 2(b)–(d), 6(a), (b), 7(a)–(d), 12(a), (b), (d) | HyperfiniteLengthCategoriesPartII 1.1(a), 1.2(b)–(d), 2.6(a), (b), 2.7(a)–(d), 4.12(a), (b), (d) |
  | HLC III §§8, 9(c), 11(a), 12(a)–(c), 13(a), (b), 14(a), (b), 15(a), (b), (d) | HyperfiniteLengthCategoriesPartIII 2.8, 3.9(c), 3.11(a), 3.12(a)–(c), 3.13(a), (b), 3.14(a), (b), 4.15(a), (b), (d) |
  | HLC IV §§2, 3(a), (c), (d), 4(d), 5(c), (e), (f), 6, 7(a), (c), (f), 11(d), 12(a) | HyperfiniteLengthCategoriesPartIV 1.2, 1.3(a), (c), (d), 1.4(d), 2.5(c), (e), (f), 2.6, 2.7(a), (c), (f), 3.11(d), 4.12(a) |
  | HLC VI §§1, 2(a), 3(a), (c), 5(d), (e), 7(d)–(f), 9(c), 10(a)–(c) | HyperfiniteLengthCategoriesPartVI 1.1, 1.2(a), 1.3(a), (c), 2.5(d), (e), 2.7(d)–(f), 3.9(c), 3.10(a)–(c) |
  | RSS I §§6(a)–(d), 11(a)–(c), 12(a), (b) | RestrictionSpacesOfStations §§1.6(a)–(d), 3.11(a)–(c), 3.12(a), (b) |
  | RSS II §§1(a), (c), 2(b), 4(b) (miscited, C4), 7, 8, 9, 16(a) | RestrictionSpacesOfStationsPartII §§1.1(a), (c), 1.2(b), 2.7(a), 2.7, 3.8, 3.9, 3.16(a) |
  | RSS III §§4(a), 5(b), (d) | RestrictionSpacesOfStationsPartIII §§1.4(a), 1.5(b), (d) |
  | RSI I §12(c) | RestrictionToSynchronizedIntervals §4.12(c) |
  | SBS I §23(b) | SlotBundlesOfStations 5.23(b) |
  | HPS I §§1(c), (e), 2(a)–(e), (g), 3(a) | HorizontalLengthAndPrimeStencils 1.1(c), 1.1(e), 2.2(a)–(e), 2.2(g), 3.3(a) |
  | HPS II §2(k) | HorizontalLengthAndPrimeStencilsPartII 2.11 |
  | RFL I §8(a), (b)(3) | InterpolationByReferenceFlags 2.8(a), (b)(3) |
  | RFL V §7(a) (comparison) | InterpolationByReferenceFlagsPartV 4.7(a) |
  | GCE I §§1(a), (b), 12(b) | GaugeChangeByExchange 1.1(a), (b), 3.12(b) |

  The ids of the board-only suppliers are those their briefs and designs fix. Recheck them when
  those designs land.
- **C3. Citation form at the time of triage.** On 2026-12-27 these suppliers have open roadmap pull
  requests: RestrictionSpacesOfStations (#9131), its PartII (#9230) and PartIII (#9112), and
  RestrictionToSynchronizedIntervals (#9486). Cite them signed. These are board packages only, with
  no roadmap pull request: HyperfiniteLengthCategories and its PartII, III, IV and VI (accepted
  designs, in ORDER.txt), and SlotBundlesOfStations, HorizontalLengthAndPrimeStencils and its
  PartII, InterpolationByReferenceFlags and its PartV, and GaugeChangeByExchange (blocked designs,
  briefs only, not in ORDER.txt). For these, use the form the section check accepts when the design
  is written (the family's briefs record the bare form `Name L.k`, or the name kept off the lines of
  needs and signed per section in the layer's Dependencies). Use one form per supplier and recheck
  every round, since supplier pull requests open.
- **C4. X(s) is RestrictionSpacesOfStationsPartII §2.7(a), not "§4(b)".** RSS II §1.4(b) defines
  liners, sheets and the cold section V(x). The cold slot object X(s), the radial view rad(s) and
  the cold restriction X(s) → X(t) are operations of a printing, §2.7(a); ver(s, A) = br(s, vert A)
  is §2.7(b). Cite §2.7(a), (b) wherever the filing cites "RSS II §4(b)" or "§7". Every other filed
  supplier citation was read at its owner and has the content the route uses (report §4).
- **C5. The restriction is resX(s, t).** The filing writes res(s, t) for the restriction of cold
  slots, beside res for the residue map (res(x), res v(g), res(1/a_s), res μ_l). RSS II writes
  resX(s, t) for exactly this reason (its Conventions). Use resX(s, t) and keep res for the residue
  map of HyperfiniteLengthCategoriesPartII 2.6.
- **C6. The section needs another name.** SlotBundlesOfStations 3.12 (the plateau; a supplier)
  defines widen(s, x) as a clamp of widths, which is another object. Name the section of 2.6(b)
  otherwise (for example sec(s, t)). Keep the library's name widen in plain type on Locator lines.
- **C7. One symbol, one meaning.** The filing reuses letters. Fix each once in Conventions:
  - *v* is a slot (W_v, ρ_v), the value v(g) of a scale and the family v : mat → End V of 2.5.
    Rename the family (for example ϑ) and keep v(g).
  - *W* is an object (2.4), the weave of a restriction W_v(X) (3.11) and the path abbreviation
    W = RC/Weave. Rename W_v(X) and cite files by folder.
  - *X* is a flag and X(s) the cold slot object (flags X, Y on X(s)). Rename the flags (for example
    E, F) and keep the supplier's X(s).
  - *d* is the station scale (RSS II 1.1), the distance d(X, Y), the slope function of 1.3 ("slope
    2d") and in d₁. Rename the slope function. *D* is the relative rank and the family D_v of
    3.8(d); rename the family.
  - *t* is a slot, the thickness t_s and the threshold of owe and tail. *s* is a slot and the level
    s = res v(g) in the route of 2.4(b). *m* is a sub-slot and the mass m(V) of an arena object.
    *r* is a half, the grid point r_i and a scalar r ∈ R_G in 1.3(a). *c* is the cut point of the
    halves, the element c ∈ K, the slope constant of 1.3 and an auxiliary in the route of 1.1.
    *u* is an endomorphism, u = val(res v(g)) of the Notation and RSS II's station scale u. *P* is
    a radial view and the auxiliary P(u) of 1.2's route. *p* is the projector rad(s)(c) and RSS's
    prime and price.
- **C8. Stability in integrated leakage for general (P, v).** GaugeChangeByExchange 3.12(b) defines
  the two clauses at a slot (s, g). Its filing adds that the library defines them for any radial
  view and any family of endomorphisms indexed by the matrices (Weave/Settled.lean: RadialView.Pieced,
  ScalarSettledFor, SettledFor, Station.Settled). Its brief lists this target as the consumer of
  that general form. If GaugeChangeByExchange's design states 3.12(b) in the general form, 2.5 cites
  it. Otherwise 2.5 defines the two clauses for general (P, ϑ) as its own definitions and says once
  that, at P = rad(s) and ϑ = ver(s, ·), their conjunction is GaugeChangeByExchange 3.12(b). It
  never redefines that slot notion. The case of indicators in 2.5's Relation is a deduction here.
  At a slot, for both clauses together, it is the Check of GaugeChangeByExchange 3.12(b).
- **C9. Packing: approximate here, exact elsewhere.** InterpolationByReferenceFlagsPartV (earlier;
  its C9) states the exact internal form (4.7(a)) and the exact finite form over ordered groups
  (its G1, id 0.11). 1.1 states the approximate internal form, as filed, and cites 4.7(a) as its
  exact case in its Relation only. G1 below is the finite form with errors; 0.11 there is its case
  e = 0 with weights equal to increments, a comparison. HorizontalLengthAndPrimeStencils 1.1(e)
  (coverage weights; at a shared endpoint both weights count) is a neighbour, compared only.
- **C10. Statuses.** As filed: T1 throughout, with definitions in 1.3, 2.4, 2.6, 3.8, 3.10 and 3.11.
  The uniqueness in 2.6(b), the stronger lower bound res(1/b_s)·D(p(U), U) ≤ₐ gain(U) in 3.10(e)
  and the case of indicators in 2.5 are this roadmap's deductions. The library does not state them.
  The station is an input in the sense of RestrictionToSynchronizedIntervals §4.12(c). A statement
  only the manuscript makes is introduced by "the manuscript states". G1 and G2 are T1 by the routes
  named below.
- **C11. Locators.** The manuscript is cited by printed number and page: Definition 4.4 (p. 119),
  Definition 4.8 (p. 121), §5.1.2.1 (pp. 302–303), §6.2.2.1 (pp. 361–363), Proposition 7.7 (2)
  (p. 421), Definition 7.50 and Proposition 7.51 (p. 491), the proof of Proposition 7.51 (pp.
  491–495: the contributions added after division by T on p. 492, subadditivity and the completed
  partition on p. 494, the fine discrete mesh on p. 495). The filed "l." numbers are lines of the
  filer's own PDF text, and the filed `file:line` Source lines are lines of Lean files. Neither may
  appear in the roadmap. Cite OAI26lib by folder, file and declaration in plain type, for example
  Weave/Intervals.lean (IntervalBudget.residue), Weave/Soft.lean (SoftVia, of_via, seg, tiny_d₁,
  of_cut), Weave/Sisters.lean (Sisters, RadMass, increment, sum_le), Weave/HorizontalMass.lean
  (weaveArc, fits_weaveArc, radMass_weave_tr, …, radMass_weave_d_sq). The finite and internal
  forms of 1.1's route are private theorems of Intervals.lean (ordinary, hyper).
- **C12. Relations stay comparisons.** The filed Relation paragraphs compare 1.1 with
  HorizontalLengthAndPrimeStencils 1.1(e) and InterpolationByReferenceFlagsPartV 4.7(a), 1.3 with
  HyperfiniteLengthCategoriesPartVI 2.7(f), 2.6 with HorizontalLengthAndPrimeStencilsPartII 2.11,
  and 3.8 with HorizontalLengthAndPrimeStencils 2.2(g). Filed §12 compares with M1. They stay in the
  author's words, with the locators of C11. I checked the M1 descriptions against the manuscript
  (report §6).
- **C13. Checks the design must keep.** Each was re-derived (report §5):
  - 3.9(a)(3) rests on U ⊓ p(U) = U ⊓ range p for a projector (RestrictionSpacesOfStations §3.11(a)).
  - 3.10(e) is HorizontalLengthAndPrimeStencils 2.2(d)(4) for f = p.
  - 1.2(b) uses the uniform rate grid l_i = i/n_G of HorizontalLengthAndPrimeStencils 2.2(a).
  - 1.3(b) uses the second form of the mean value statement of HyperfiniteLengthCategoriesPartVI
    2.7(d) at the scale G, and the maximum of a legal function on an interval (1.3(a), (c) there).

## Scope

**What this part owns.** Three layers, as filed (C1).

1. *Weights on intervals, mesh sums, slopes* (1.1–1.3).
   - 1.1: the residue sum over a light hyperfinite family of weights dominated, up to errors tiny at
     g, by increments of an almost nondecreasing R_G-valued function over non-overlapping intervals.
   - 1.2: monotonicity of the rate-grid fractions, and the comparison of left and right mesh sums of
     an antitone function at two widths, exactly in R_G and up to a g-tiny error.
   - 1.3: functions with slope 2δ at g (renamed, C7), their laws, the comparison principle, values
     at 0, and their instances for squared tails and squared distances of points of an arena and of
     the fine and unit points of flags.
2. *Passing with tiny leakage, the hypotheses on a flag, restriction* (2.4–2.7).
   - 2.4: the relation "X passes through f to Y with tiny leakage at g", its laws (1)–(9) and the
     criterion by cuts.
   - 2.5: the two clauses of stability in integrated leakage for general (P, ϑ) (C8), their closure
     laws, slices, and the criteria by cuts.
   - 2.6: the restriction of flags along resX(s, t) and the section of resX(s, t) for a radial
     sub-slot (G2 for any surjection).
   - 2.7: restricted flags, the transport of the hypotheses, and the two passings.
3. *Additive statistics, horizontal length under change of slot, weaves* (3.8–3.11).
   - 3.8: halves, additive statistics, cumulative functions, increments, sums over apart sub-slots,
     and additivity from slopes.
   - 3.9: additivity of tr, over, d₁, owe, squared tails and squared distances of restricted flags.
   - 3.10: the view in the reciprocal variable, the change of slot for hl, injections, restriction,
     the gain on halving, and traces of weaves.
   - 3.11: the weaves of restricted flags and the five additive statistics, with the headline
     3.11(e).
   - Plus G1 (0.13) and G2 (2.6(c)).

**What it does not own.** These are cited by the C2 ids and never restated:
- the universe, transfer, testable types and legality (HyperfiniteLengthCategories);
- scales, ≤ₐ, R_G, val, res, small and light sets, residue sums and averages (its PartII);
- length categories, subobjects, dim, D, maps, images, kernels and factorisation (PartIII);
- flags, cut maps, the cone operations, layer integrals, tr, over, d₁, leak_f, passing through a
  map and fitting g (PartIV);
- arenas, owe, tail, d, the mean value statement and fine and unit points (PartVI);
- slots, cells, trims, apartness, radial views, slices, ⊆ₐ[g], split and sized views
  (RestrictionSpacesOfStations);
- live slots, matrices, price, Cheap, printings and the pages (PartII);
- the laws of ver and evaluation (PartIII);
- stations (RestrictionToSynchronizedIntervals §4.12(c));
- slices against restriction (SlotBundlesOfStations 5.23);
- radial sub-slots, the rate grid, warm and in-range slots, hl, cell masses and stable subobjects
  (HorizontalLengthAndPrimeStencils), and halves of a slot (its PartII 2.11);
- weft, weaver, weave and ρ_s (InterpolationByReferenceFlags 2.8);
- images of flags under maps and stability in integrated leakage at a slot (GaugeChangeByExchange
  1.1, 3.12(b)).

It does not state M1 Proposition 7.51, bars, apertures, panels or the tests on matched cells (the
later parts), nor prefix quotients and digit chambers (Part II).

## Final targets

As filed, at the ids of C1. Statuses per C10. Library files per C11.

| Id | Filed | Content | Status | OAI26lib (Weave/) |
| --- | --- | --- | --- | --- |
| 1.1 | §1 | weights on non-overlapping intervals, errors tiny at g, no order between g and G | T1 | Intervals |
| 1.2 | §2(a)–(c) | fractions monotone; res(y)·avg f(y·r_i) ≤ res(x)·avg f(x·l_i); left sums agree at g for g < G | T1 | Mesh |
| 1.3 | §3, (a)–(e) | slope 2δ at g; laws; comparison; values at 0; arenas; flags (fine and unit points) | definitions; T1 | Trailing |
| 2.4 | §4(a)(1)–(9), (b) | tiny leakage at g and its laws; criterion by cuts | definition; T1 | Soft |
| 2.5 | §5(a)–(c) | the two clauses for general (P, ϑ); closure laws; slices; criteria by cuts | T1 | Closures, Settled |
| 2.6 | §6(a), (b)(1)–(5) | X ↦ X|t along resX(s, t); the section sec(s, t) of a radial sub-slot | definitions; T1 | Arcs, Widen |
| 2.7 | §7(a)(1)–(7), (b), (c)(1)–(3) | restricted flags; hypotheses pass to X|t; the two passings | T1 | ArcPair, ArcMass |
| 3.8 | §8, (a)–(d) | additive statistics of s at g; cdf; increments; sums over apart sub-slots; from slopes | definitions; T1 | Sisters, TrailMass |
| 3.9 | §9(a)–(c) | halves; additivity of tr, over, d₁, owe, tail², d² of restricted flags; Σ d₁ ≤ₐ d₁ | T1 | ArcMass |
| 3.10 | §10(a)–(f) | P°; change of slot for hl; injections; restriction; gain; traces of weaves | definitions; T1 | Density, Rebase, HLRes |
| 3.11 | §11, (a)–(e) | weaves of restricted flags fit g; five additive statistics | definition; T1 | Weft, HorizontalMass |

**Headline (3.11(e), filed §11(e)).** Let z be a station (RestrictionToSynchronizedIntervals
§4.12(c)), s a live slot warm at (g, G), and E, F flags on X(s) that fit g and satisfy the first
clause at (s, g): leak_(rad(s)(t))(E, E) and leak_(rad(s)(t))(F, F) are g-tiny for every t ∈ ℝˢ.
For a slot v put ω_v(E) = weave(E|v), a flag on weft(v), and ρ_v = rate(v)/N_G. Then the function
v ↦ ρ_v·d(ω_v(E), ω_v(F))² is legal. For every radial sub-slot m of s, every a_m < c < b_m and the
halves l, r of m at c, its values at l and r sum to its value at m up to an error tiny at g. That
is, it is an additive statistic of s at g (3.8). Library: Weave/HorizontalMass.lean
(radMass_weave_d_sq). The second clause (vertical scalars) is not assumed, and it is not needed.

**G1 (0.13): finite packing with errors over an ordered group.** Let α be a linearly ordered set and
β an ordered additive commutative group (Mathlib `AddCommGroup`, `PartialOrder`,
`IsOrderedAddMonoid`). Let S be a finite set, y : S → α, w, τ : S → β and a, b, e ∈ β. Suppose:
(i) a ≤ b + e; (ii) w_i ≤ τ_i − a + e and τ_i ≤ b + e for every i; (iii) w_i ≤ τ_i − τ_j + e
whenever i ≠ j and y_j ≤ y_i. Then Σ_(i∈S) w_i ≤ b − a + (|S| + 1)·e.
- *Route (T1).* Strong induction on |S|, as in the filed step (F) of 1.1. Take j with y_j least.
  Apply the induction to S ∖ {j} with τ_j in place of a: (i) there is τ_j ≤ b + e, and (ii) there
  is (iii) at (i, j). Then add w_j ≤ τ_j − a + e. No sign condition on e is needed.
- *Why.* The filed step (F) is this over ℝ (Intervals.lean, private theorem ordinary). 1.1's route
  transfers it to the internal form. The libraries have only the exact real case with weights
  equal to lengths (Tau Ceti `TauCeti.sum_sub_le_of_pairwiseDisjoint_Ioo`; Mathlib
  `MonotoneOn.eVariationOn_eq` with `eVariationOn.sum_le`, and the gap identity
  `Finset.sum_intervalGapsWithin_add_sum_eq_sub`). They have no form with errors and none over an
  ordered group. InterpolationByReferenceFlagsPartV 0.11(a) is its case e = 0, τ_i = g(y_i),
  w_i = g(y_i) − g(x_i) for a monotone g and pairwise non-overlapping intervals (x_i, y_i). By
  C9 that is a comparison.
- *Checks.* Attained: β = ℝ, y = (1, 2), a = 0, b = 2, e = 0, τ = (1, 2), w = (1, 1) gives
  2 ≤ 2. Without (iii), w = (1, 2) satisfies (i), (ii) and gives 3 > 2. One term with a = b = 0,
  e = 1, τ_1 = 1, w_1 = 2 attains b − a + 2e.
- *At the pins.* G1 is the only statement that can be stated at the pinned Mathlib. It is the
  content of `Suggested.lean`, with a docstring naming the headline 3.11(e) and the carriers it needs
  (the HyperfiniteLengthCategories family, the station roadmaps, InterpolationByReferenceFlags).

**G2 (2.6(c)): the section of a surjection with a matching endomorphism.** In a length category at
G (HyperfiniteLengthCategoriesPartIII), let f : V → W be surjective and S an endomorphism of V with
ker f = ker S and f∘S = f. Then exactly one map σ : W → V has σ∘f = S, and:
(1) f∘σ = id; (2) σ is injective; (3) range σ = range S; (4) if φ ∈ End V commutes with S and
ψ ∈ End W has f∘φ = ψ∘f, then σ∘ψ = φ∘σ.
- *Route (T1).* Existence: HyperfiniteLengthCategoriesPartIII 3.13(b). Uniqueness and (1), (4):
  cancel the surjective f on the right, as in the filed route of 2.6(b). (2) follows from (1).
  (3): range σ = σ(f(⊤)) = S(⊤).
- *Instance.* 2.6(b)(1)–(4) is G2 at f = resX(s, t) and S = slice(rad(s), a_t, b_t). The kernel
  equality and f∘S = f are SlotBundlesOfStations 5.23(b). S commutes with every endomorphism that
  commutes with all rad(s)(x). 2.6(b)(5) is then (4) at φ = rad(s)(x), ψ = rad(t)(x).
- *Relation.* SlotBundlesOfStations 5.23(a) gives ker f = ker S from f∘S = f and rank S = dim W.
  So G2 also holds under that hypothesis.

## Suppliers

All earlier in the merge order, or to enter it before this roadmap (Risks). None cites this
roadmap: their filings and briefs list it as a consumer only, so there is no cycle.
- HyperfiniteLengthCategories (accepted design, order 530): 2.5, 3.8, 4.9(d), 4.10(b), (c),
  4.11(a), (b).
- HyperfiniteLengthCategoriesPartII (528): 1.1(a), 1.2(b)–(d), 2.6(a), (b), 2.7(a)–(d), 4.12(a),
  (b), (d).
- HyperfiniteLengthCategoriesPartIII (531): 2.8, 3.9(c), 3.11(a), 3.12(a)–(c), 3.13(a), (b),
  3.14(a), (b), 4.15(a), (b), (d).
- HyperfiniteLengthCategoriesPartIV (532): 1.2, 1.3(a), (c), (d), 1.4(d), 2.5(c), (e), (f), 2.6,
  2.7(a), (c), (f), 3.11(d), 4.12(a).
- HyperfiniteLengthCategoriesPartVI (534): 1.1, 1.2(a), 1.3(a), (c), 2.5(d), (e), 2.7(d)–(f),
  3.9(c), 3.10(a)–(c).
- RestrictionSpacesOfStations (#9131, order 625): §§1.6(a)–(d), 3.11(a)–(c), 3.12(a), (b).
- RestrictionSpacesOfStationsPartII (#9230, order 636): §§1.1(a), (c), 1.2(b), 2.7(a), (b), 3.8,
  3.9 (cold page (10), (12)), 3.16(a).
- RestrictionSpacesOfStationsPartIII (#9112, order 637): §§1.4(a), 1.5(b), (d).
- RestrictionToSynchronizedIntervals (#9486, order 644): §4.12(c).
- SlotBundlesOfStations (blocked design #45331): 5.23(b), and 5.23(a) for G2's relation.
- HorizontalLengthAndPrimeStencils (blocked design #47802): 1.1(c), 2.2(a)–(e), (g), 3.3(a), with
  1.1(e) for comparison. Its PartII (blocked design #47807): 2.11.
- InterpolationByReferenceFlags (blocked design #47862): 2.8(a), (b)(3). Its PartV (blocked design
  #47972): 4.7(a) and 0.11, for comparison only (C9).
- GaugeChangeByExchange (blocked design #48066): 1.1(a), (b), 3.12(b) (C8).
- Pinned libraries, for comparisons and G1: Mathlib `Finset.sum`, ordered additive commutative
  groups, `Finset.sum_intervalGapsWithin_add_sum_eq_sub`, `MonotoneOn.eVariationOn_eq`,
  `eVariationOn.sum_le`; Tau Ceti `TauCeti.sum_sub_le_of_pairwiseDisjoint_Ioo`.

**Additions.** The filing asks no supplier for an addition. C8 is a note for GaugeChangeByExchange's
design: its 3.12(b) can be stated for general (P, ϑ), as its library does. If it is not, 2.5 holds
the general definitions. G1 and G2 are this roadmap's own.

## Consumers

- *StabilityCriterionForTranslationsPartII* (#47628): 1.1 and 2.6(a), for the comparisons in its
  §9; its Scope names this part.
- The later parts of this roadmap, not yet filed: the stability criterion and the tests on matched
  cells plan to use the additive statistics and their sums (3.8(c), 3.9(c), 3.11). Write "plans" for
  them, never present-tense ownership.
- Through the family, ZerosOfEllipticLFunctions (#7622) and RankAndOrderOfVanishing (#7620), the
  filing's end goals. They are named only, never on lines of needs.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1). It is machine-written and not
  refereed. Source: the authors' repository openai/math at commit 25d68c0, paper.pdf, Apache-2.0,
  licence class `author-page`. It was fetched and certified through the sources service and is
  recorded in `sources.toml`. Printed pages equal page positions. Locators are in C11; it is used
  for comparisons only.
- **OAI26lib.** The collection's Lean library in the same repository
  (lean/OAI/NumberTheory/RankCircuits/Weave), at commit 25d68c0, `author-page`, certified. It is
  keyed by Weave/HorizontalMass.lean. The other sixteen files were read at the same commit through
  the service. None contains sorry, an axiom or native_decide. It is cited by folder, file and
  declaration; nothing was built.
- The pinned Mathlib and Tau Ceti, by declaration (Suppliers).
- No other work is cited, and every text was read legally, so no `needs-references.toml` is written.

## Risks

- **R1. Operator hold on the family.** On 2026-12-27 the operator held the designs of every
  board-only supplier here: GaugeChangeByExchange, HorizontalLengthAndPrimeStencils and its PartII,
  InterpolationByReferenceFlags and its PartV, and SlotBundlesOfStations. The hold comment says the
  family follows the collection's December 19 proofs and is being re-planned around the December 25
  proof for abelian varieties. This design will likely be held the same way. The verdict does not
  depend on it. At openai/math head 0364b3e the December 19 folder is still present, and the
  library files checked here are byte-identical to 25d68c0.
- **R2. Suppliers not ordered or merged.** SlotBundlesOfStations, HorizontalLengthAndPrimeStencils
  and its PartII, InterpolationByReferenceFlags and its PartV, and GaugeChangeByExchange are not in
  ORDER.txt and must enter it before this roadmap. The HyperfiniteLengthCategories parts and the
  station roadmaps are in the order but not on main. Until they merge, the section check may report
  UNRESOLVED for board-only names. That is sequencing, not a defect (C3). An id may move when a
  supplier design lands (C2).
- **R3. The general clauses of C8.** If GaugeChangeByExchange's design keeps 3.12(b) at a slot,
  2.5 must hold the general definitions without restating the slot notion.
- **R4. Notation load.** The clashes of C5–C7 are many: v, W, X and d each carry three meanings,
  and two clashes involve supplier names (resX, widen). A design that leaves them unfixed will be
  refused.
- **R5. A thin acceptance test.** Only G1 can be stated at the pins. Every filed statement lives on
  carriers that the pinned libraries lack.
- **R6. Sources.** Both texts are machine-written and unrefereed. The routes were re-derived
  independently (report §5), and the manuscript enters only in comparisons.
