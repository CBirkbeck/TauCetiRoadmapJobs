Verdict: part-ii
Name: StabilityCriterionForTranslationsPartII
Base: StabilityCriterionForTranslations
Owner: none

# Stability criterion for translations, Part II: prefix quotients and prefix reductions; digit chambers and the maps onto them; images in a digit chamber and their dimensions

Filed as board issue #47628. The filed text (`packages/StabilityCriterionForTranslationsPartII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C12 and the general targets G1–G2 below. The report
(`reports/TARGET-StabilityCriterionForTranslationsPartII.md`) records the searches and the checks.

Summary of the checks:
- Every filed Source position (twelve library files) lands on the declaration it names.
- I re-derived every filed route. All hold, and no filed statement is false as written.
- Every filed supplier citation has the content the route uses.
- Three pieces are already owned by suppliers and must be cited, not restated:
  - the crop laws at a = 0 (C4);
  - shell intervals and their fractions (C5);
  - the rank bound for a sum of maps (C5).

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | StabilityCriterionForTranslations | triage merged on the board; design #48085, blocked (operator hold, R1) |
| II | this roadmap | target #47628 |
| later | not yet filed | the family's plan: tests on cells matched by dilation by a prime power, and the stability criterion (M1 Proposition 7.51) |

**Why `part-ii`.** The family has a Part I, and this entry continues its plan in the family's stated
order. Part I's brief says so: its Scope and its Consumers name this entry as the sibling that
holds prefix quotients, digit chambers and the images in them. This entry stays inside the same
setting (the flag calculus of the HyperfiniteLengthCategories family on the slots and hot sections
of a station) and supplies the bars, apertures and panels that the later parts plan to test. It
uses Part I only for two comparisons in its §9 (Part I 1.1 and 2.6(a)), so the base edge is by name
and comparison only. That is the same situation as other part-ii verdicts on this board. Its own
objects are disjoint from Part I's, so it is a Part II and not a merge into DESIGN #48085. The
objects are:
- prefix quotients X^c = X/Im_c(X) with their transition maps;
- the reduction of subobjects and flags to them along a bundle, with the refund bound;
- digit chambers Ch(r) of a station, with the shutter, the iris from the lens, and the transitions
  between chambers;
- images of subobjects and flags in a chamber, with their bounds;
- splitting along a shell, and the slots at which image dimensions are the depth times the
  original up to a tiny error.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board (all 260 open issue bodies), with main, with the open roadmap pull requests,
with the board's packages and with the pinned Mathlib and Tau Ceti (report §§2–4).
- *No other board job* names the family or restates RankCircuits/Assembly/{Bar, BarDye, BarSlot}
  or RankCircuits/Echo/{Aperture, Panel, Shutter, Diamond, Trim, Exposure, Orbit, Screen,
  Backlight}. The other "Echo/" files cited on the board (Echo/Saturate, Echo/Angle,
  Window/Echo/*) are other code.
- *No roadmap or pull request* has a digit chamber (a quotient of the hot section Vy(w, p) by the
  preimage of a roll image under a digit arc), a shutter, a prefix reduction q_c∘red, an iris from
  the lens onto such a quotient, or backlit slots.
  - The phrase searches returned nothing in this sense.
  - "Prefix quotient" elsewhere means M/(r₁, …, rₛ)M: Tau Ceti `TauCeti.prefixQuotient`, and
    DeformationAndDerivedPatchingAlgebraPartII. That is another object (C7).
- *Partial overlaps, settled by citation:*
  - RestrictionSpacesOfStationsPartII §1.5(a) at a = 0 is the functor X ↦ X^c with its laws (C4).
  - RestrictionToSynchronizedIntervalsPartV §2.6(a) owns shell intervals (SliceOK, "arcs of p")
    and their fraction (share), with exactly the laws of filed §9(a) (C5). Its §2.6(b) is a
    sibling of (16), with exact subadditivity and a slope; G2 is the common general form.
  - RestrictionToSynchronizedIntervalsPartV §2.8(a) owns dim (f + g)(U) ≤ dim f(U) + dim g(U),
    which (14) instantiates (C5).
  - These are earlier in the merge order (636 and 660) and cite nothing of this family, so there is
    no cycle.

## Corrections and conventions (binding)

- **C1. Section ids.** Use the family convention (HyperfiniteLengthCategories I–VI, the station
  roadmaps, Part I): item L.k = filed §k, and clause letters and headline numbers (1)–(19) are kept.
  - Layer 1, prefix quotients and prefix reductions: 1.1, 1.2, 1.3 (filed §§1–3).
  - Layer 2, digit chambers and the maps onto them: 2.4, 2.5, 2.6, 2.7 (filed §§4–7).
  - Layer 3, images in a digit chamber and their dimensions: 3.8, 3.9, 3.10 (filed §§8–10).
  - So the headlines sit at: (1)–(3) at 1.2(d), (4) at 2.4(c), (5)–(6) at 2.5(b), (7)–(9) at
    2.6(b), (10) at 2.7(c), (11)–(13) at 3.8(c), (14)–(15) at 3.9(c), (16) at 3.9(d), (17) at
    3.10(b) and (18)–(19) at 3.10(c).
  - Filed §11 (comparison, no statement) becomes the closing section "Relation to the manuscript",
    with no status and no line of needs; 4.11 if a check asks for an id.
  - New ids collide with no filed one. G1 is 0.12 (a Layer 0); if a check refuses a Layer 0, G1
    becomes the final clause 3.9(f). G2 is the new clause 3.9(e).
  - No filing on the board cites this part by section yet. Keep the filed ids anyway: the later
    parts were filed from the same plan.
  - The order is forced:
    - 1.2 uses 1.1, and 1.3 uses 1.1–1.2.
    - 2.5 uses 1.1(E) and 2.4; 2.6 uses 2.5; 2.7 uses 2.4–2.5.
    - 3.8 uses 1.1–1.3, 2.4, 2.5 and 2.7.
    - 3.9 uses 1.1, 2.4 and 3.8; 3.10 uses 2.4, 2.7, 3.8 and 3.9(d).
  - The Conventions carry the table filed §k ↦ L.k once.
- **C2. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`. I read
  every id at its owner: the open heads, the accepted designs, or the filings and briefs of the
  board-only suppliers (report §4).

  | Filed | Cite as |
  | --- | --- |
  | HLC I §§5, 5(c), 7, 9(b)–(d), 10(a)–(c), 11(a)–(c) | HyperfiniteLengthCategories 2.5, 2.5(c), 3.7, 4.9(b)–(d), 4.10(a)–(c), 4.11(a)–(c) |
  | HLC II §§1(a), 2(b)–(d), 6(a), (b), 7(a)–(c) | HyperfiniteLengthCategoriesPartII 1.1(a), 1.2(b)–(d), 2.6(a), (b), 2.7(a)–(c) |
  | HLC III §8 "and its Needs", §§9(b), (c), 12(a)–(d), 13(a)–(c), 14(a), (b) | HyperfiniteLengthCategoriesPartIII 2.8 and 0.21, 3.9(b), (c), 3.12(a)–(d), 3.13(a)–(c), 3.14(a), (b) |
  | HLC IV §§2, 3(a), 4(e), 5(c), 7, 11(d), 12 | HyperfiniteLengthCategoriesPartIV 1.2, 1.3(a), 1.4(e), 2.5(c), 2.7, 3.11(d), 4.12 |
  | RSS I §§5(b), 6(a), 7(c), 8(b)–(e), 9, 9(a), 10(f), 11(a)–(c) | RestrictionSpacesOfStations §§1.5(b), 1.6(a), 1.7(c), 2.8(b)–(e), 2.9, 2.9(a), 2.10(f), 3.11(a)–(c) |
  | RSS II §§1(a)–(c), 2(a), (c), (d), 4(b), (c), 5(a), (c), 6(a), (b), 7, 11(6), (10)–(12), 14(1)–(7), (12), 15(1), (5), 16 | RestrictionSpacesOfStationsPartII §§1.1(a)–(c), 1.2(a), (c), (d), 1.4(b), (c), 1.5(a), (c), 1.6(a), (b), 2.7(a), (b), 3.11(6), (10)–(12), 3.14(1)–(7), (12), 3.15(1), (5), 3.16(a), (b) |
  | RSI I §12(c) | RestrictionToSynchronizedIntervals §4.12(c) |
  | RSI III §7(b) | RestrictionToSynchronizedIntervalsPartIII §1.7(b) (its last, chunk form) |
  | IWC I §§1(b), 3, 4, 5, 10(c), 12(a), (b), 13 | InternalWeakCurves 1.1(b), 1.3, 1.4, 1.5, 2.10(c), 3.12(a), (b), 3.13 |
  | IWC II §12 | InternalWeakCurvesPartII 2.12 |
  | SBS I §§2, 6, 13, 14(c) | SlotBundlesOfStations 1.2, 2.6, 3.13, 3.14(c) |
  | RFL I §4(a)–(c) | InterpolationByReferenceFlags 1.4(a)–(c) |
  | GCE I §§1(a), (b), 13(a), (b) | GaugeChangeByExchange 1.1(a), (b), 4.13(a), (b) |
  | Part I §§1, 6(a) (comparison) | StabilityCriterionForTranslations 1.1, 2.6(a) |
  | (new, C4, C5) | RestrictionSpacesOfStationsPartII §1.5(a), (b); RestrictionToSynchronizedIntervalsPartV §§2.6(a), 2.8(a), and §2.6(b) for comparison |

  The ids of the board-only suppliers are those their briefs fix (InternalWeakCurves C1,
  InternalWeakCurvesPartII C1, SlotBundlesOfStations C1, InterpolationByReferenceFlags C1,
  GaugeChangeByExchange C1). Recheck them when those designs land.
- **C3. Citation form at the time of triage.** On 2026-12-27 the suppliers fall into three groups.
  Use one form per supplier and recheck every round, since supplier pull requests open.
  - *Open roadmap pull requests: cite signed.* RestrictionSpacesOfStations (#9131),
    RestrictionSpacesOfStationsPartII (#9230), RestrictionToSynchronizedIntervals (#9486),
    RestrictionToSynchronizedIntervalsPartIII (#9483) and RestrictionToSynchronizedIntervalsPartV
    (#9491).
  - *Accepted board designs in ORDER.txt, no pull request.* HyperfiniteLengthCategories and its
    PartII, III and IV. Keep them off the needs lines (a named pointer there) and sign them per
    section in each layer's Dependencies, as the family's packages do.
  - *Blocked designs, not in ORDER.txt, no pull request.* InternalWeakCurves, its PartII,
    SlotBundlesOfStations, InterpolationByReferenceFlags and GaugeChangeByExchange. Cite them in
    prose, contracts and Dependencies only.
  - *The base.* StabilityCriterionForTranslations is a blocked design. It is cited in prose only,
    for the two comparisons.
- **C4. 1.1 restates the crops at a = 0: cite them.**
  - RestrictionSpacesOfStationsPartII §1.5(a) defines crop(X, a, b) = Im_a(X)/Im_b(Im_a(X)) and
    crop(f), and states the laws:
    - crop(f)∘proj = proj∘f on Im_a(X);
    - crop preserves composition, sums, 0, negatives and identities;
    - crop and crop(f) are legal.
  - At a = 0, Im_0(X) = ⊤ (RestrictionSpacesOfStations §2.8(d)). The subobject ⊤ as an object is X
    itself, coded (X.w, num, den) (HyperfiniteLengthCategoriesPartIII §§3.9(a), 3.14(a)). So
    X^c = crop(X, 0, c), q_c is its projection, and f^c = crop(f) at a = 0.
  - The filed Relation's distinction ("⊤ seen as an object" against "X itself") is one of the
    library's encoding, not of the mathematics. The design states the identification once; if a
    review prefers, "coincides with" is enough.
  - 1.1 therefore *cites* §1.5(a) for:
    - the existence of f^c with f^c∘q_c = q_c∘f;
    - (g∘f)^c = g^c∘f^c, id^c = id, 0^c = 0 and (f + g)^c = f^c + g^c.
  - It *cites* RestrictionSpacesOfStations §2.10(f) (last two clauses) for the freeness of X^c and
    of q_c(U). That clause is §1.5(b) at a = 0.
  - It states as its own, with the filed routes:
    - (E);
    - agreement after q_c;
    - the factorisation f̄ with its uniqueness;
    - the image law f^c(q_c U) = q_c(f U);
    - dim X^c = depth_X(c);
    - surjectivity of f^c for every surjective f;
    - the isomorphisms u^c;
    - the transition maps q_(a,b) with ker q_(a,b) = Im_a(X^b) (filed §1(c)).
  - §1.5(c) of that roadmap proves surjectivity of crop(f) only under its own hypotheses
    (injective f between free bars of one length). So the general clause stays here, and §1.5(c)
    is named in the Relation.
- **C5. Shell intervals, their fraction and the rank of a sum are RestrictionToSynchronizedIntervalsPartV's.**
  - Its §2.6 defines SliceOK(p, a, b) ⟺ 0 < a ≤ b ≤ a·num p (an "arc of p") and
    share(p, a, b) = log(b/a)/log p.
  - Its §2.6(a) states every law of filed §9(a):
    - sub-arcs, SliceOK(p, a, a·num p) and SliceOK(p, b, a·num p);
    - 0 ≤ share ≤ 1 and share(p, a, a·num p) = 1;
    - share(p, a, x) + share(p, x, b) = share(p, a, b) for SliceOK(p, a, b) and every x > 0.
    3.9(a) recalls this with a citation and states nothing new.
  - Write share(p, a, b) for the filed fr_p(a, b) and λ(r), everywhere (2.4(a), 3.9, 3.10).
    "Shell interval" may stay as a gloss of SliceOK; the word "arc" alone is avoided, since
    arc(p, x, a) is the radial view of RestrictionSpacesOfStationsPartII §2.7(a).
  - 3.10(b)'s route needs two things that §2.6(a) owns: the j ∈ ℤˢ with
    a·P^j ≤ 1/v(g′) ≤ a·P^(j+1) (g′ the renamed scale f, C8), and the slot with a given band and thickness. Cite §2.6(a) for both
    instead of transferring Mathlib `exists_mem_Ico_zpow` again. Name that Mathlib lemma only as
    the classical source.
  - (14) is RestrictionToSynchronizedIntervalsPartV §2.8(a) (dim (f + g)(U) ≤ dim f(U) + dim g(U)
    in every length category) at f = Ā(a, x), g = Ā(x, b), after Ā(a, b) = Ā(a, x) + Ā(x, b).
    Cite it; do not re-derive the join bound.
  - (16) stays as filed. Its Relation names §2.6(b) (exact subadditivity, with a slope); G2 covers
    both. §2.8(c) (heat on Vy(x, p)) is the untruncated neighbour of (14) and is a comparison.
- **C6. Cold and hot sections are RestrictionSpacesOfStationsPartII §1.4(b).**
  - The filed "V(x), X(s), Vy(x, p) (II §4)" is right. §1.4(b) defines the cold section V(x), the
    cold slot X(s) = V(μ_s), V₂(x, p), the film and the window Vy(x, p). §1.4(c) states that
    Vy(x, p) is free of length B.
  - The printing's operations are §2.7(a): ev, resX, rad, Y(s, p, m), ey, resY, the lenses, cut
    and arc. powY and Pairing are §2.7(b).
  - Part I's brief (its C4) says that X(s) is §2.7(a). At the head of #9230 (unchanged since
    2026-12-26) X(s) is defined in §1.4(b), and only its operations are in §2.7(a). The two designs
    should cite §1.4(b) for X(s).
- **C7. Names that clash with other objects.**
  - *Lens map.* RestrictionToSynchronizedIntervalsPartVI (#9546) calls lo(s, t, p) "the lens map".
    Name ι_(r,s,t) of 2.6 the *iris* (the collection's name) and never "lens map".
  - *Prefix quotient.* Keep the filed sentence once, saying that X^c is not Tau Ceti's
    `TauCeti.prefixQuotient` (M ⧸ (r₁, …, rₛ)M, also used by DeformationAndDerivedPatchingAlgebraPartII).
    Give no Lean declaration of this roadmap that name.
  - *Cut.* A digit cut cut(p, x, w) (RestrictionSpacesOfStationsPartII §2.7(a)) is not a cut F_x
    of a flag nor a cut map (HyperfiniteLengthCategoriesPartIV §1.3(a)). Always write digit cuts
    with their arguments.
  - *Crop.* crop(X, a, b) is the supplier's (C4). The library's `crop` of Echo/Trim.lean and
    Echo/Backlight.lean is r[w′, h′], so never call r[w′, h′] a crop.
  - *Fits.* "r fits the slot s" is not the box condition "fits g" (HyperfiniteLengthCategoriesPartIV
    §4.12). The filing says so; keep it.
- **C8. One symbol, one meaning.** The filing reuses letters. Fix each once in Conventions. The
  clashes, with suggested replacements:
  - *q.* RestrictionSpacesOfStationsPartII reserves q for the distinguished prime (its Names).
    Rename the quotient maps q_c, q_(a,b) (for example ϖ_c, ϖ_(a,b)) and the auxiliary
    q = 1/v(f) of 3.10(b)'s route.
  - *E.* E is four things:
    - the label (E) of the cancellation principle;
    - the quantity E of 1.2(d);
    - the object E(p, w, h);
    - the path abbreviation E = RC/Echo.
    Keep E(p, w, h). Rename the label (for example (SC)) and the quantity (for example Λ), and cite
    files by folder (Echo/…, Assembly/…), which also frees A = RC/Assembly from the digit arc A_r.
  - *h.* h is always the fifth coordinate of an aperture. The station's scale h (u < r < h < G) is
    not used here; say so. The station's scale r is written r₀, as filed.
  - *f, u, v.* f is a map and also a scale in 3.10(b), so rename the scale. u is the station's
    scale and the isomorphism u of 1.1(b), 1.2(c); v is the value v(g), the isomorphism v of 1.2(c)
    and the map v_r of 3.9(b). Rename the isomorphisms and v_r.
  - *c.* c is the depth in R_G, the element c of Vy(x, p) in 2.6(a) and the triple (c, e, y) of
    2.4(a). Rename the last two.
  - *s, t.* s, t are slots, while t = val(res v) and s = max(2, |t|) appear in 3.9(d)'s route.
    Rename the route's letters.
  - *T, P.* T_(r,s) is the image map; the station parameter T (RestrictionSpacesOfStations §1.7(c))
    is not used. P = num(p) is not a radial view.
  - *D, d.* D is the relative rank (HyperfiniteLengthCategoriesPartIII; the station roadmaps write
    leak). d is the station scale of RestrictionSpacesOfStationsPartII §1.1, and d₁ the L¹
    distance.
- **C9. Statuses.** As filed: T1 throughout, with definitions in 1.1–1.3, 2.4–2.7 and 3.8–3.10.
  - T1 is relative to the cited statements "with their own statuses". Two suppliers carry weaker
    statuses that the design must not hide:
    - InternalWeakCurvesPartII 2.12 (the curve of a station is graded and free) is T1 given reward
      clauses that its filing marks T2. 1.3 and 3.8 rest on it.
    - InterpolationByReferenceFlags 1.4(c) (moves and passing under reduction) is T2 there.
      1.2(c) rests on it.
  - The station is an input in the sense of RestrictionToSynchronizedIntervals §4.12(c). A
    statement only the manuscript makes is introduced by "the manuscript states".
  - G1 and G2 are T1 by the routes below.
- **C10. Locators.**
  - The manuscript is cited by printed number and page. Printed pages equal page positions; I read
    the running heads.
    - Definition 3.81 (pp. 104–105); Definition 4.4 (p. 119); Section 5.1.2.1 (pp. 302–303).
    - Definition 6.7 (p. 356); Section 6.2.2.1 (pp. 361–363).
    - Proposition 6.17 (p. 373) and its proof (from p. 406); Definition 6.56 (pp. 405–406).
    - Definition 7.50 and Proposition 7.51 (p. 491), with the proof of 7.51 on pp. 491–495.
  - The filed "l." numbers (lines of the filer's PDF text) and the filed `file:line` Source lines
    may not appear in the roadmap.
  - Cite OAI26lib by folder, file and declaration in plain type, for example:
    - Assembly/Bar.lean (bar, toBar, barDesc, bar_comp, Surjective.bar, barCut, barCut_ker);
    - Echo/Aperture.lean (Aperture, Aligned, OK, Fits, depth, blind, chamber, panel);
    - Echo/Diamond.lean (lens_match_iff, Sees, iris, Sees.iris_lo, Sees.iris_hi, Sees.iris_surj);
    - Echo/Backlight.lean (Backlit, OK.backlight, Backlit.dim, Backlit.φCut_dim).
- **C11. Relations stay comparisons.**
  - The filed Relation paragraphs compare:
    - 1.1 with Mathlib `Submodule.liftQ`, `Submodule.mapQ`, `Submodule.quotientQuotientEquivQuotient`
      and Tau Ceti `TauCeti.SubquotientPresentation` (`desc`, `hom_ext`, `mapInduced`);
    - 3.9 with Part I 1.1, 2.6(a) and RestrictionToSynchronizedIntervalsPartIII §1.7(b).
    Filed §11 compares with M1. All of them stay comparisons, in the author's words, with the
    locators of C10.
  - Add these comparisons:
    - At c = B, X′_p is free of length B, so Im_B(X′_p) = ⊥ (RestrictionSpacesOfStations §2.9(a))
      and q_B is bijective. Then 1.2(d)(1) is InternalWeakCurves 3.12(b)'s identity read as an
      inequality, and 1.2(b), (d)(2), (3) are InterpolationByReferenceFlags 1.4(a)–(c).
    - RestrictionToSynchronizedIntervalsPartV §2.6(c) (recentring to a plus slot with
      μ_s = w·share) is a neighbour of (17), with other hypotheses.
    - The neighbours named in C4 and C5.
- **C12. Checks the design must keep.** I re-derived each of these (report §5).
  - *1.2(d)(1).* M = red_β(p, f(U) ⊔ V) is free (InternalWeakCurves 1.5), so q_c(M) is free of
    length c and mass dim(f(U) ⊔ V) (RestrictionSpacesOfStations §2.10(f)). Then
    c·D(f(U), V) − Λ = dim q_c(M) − dim q_c(N) = D(q_c M, q_c N) ≤ D(M, N) = refund, with N ≤ M.
  - *2.4(c).* U = range A_r has U ⊓ ker π_r = ρ_δ(U), which is the hypothesis of the first clause of
    RestrictionSpacesOfStations §2.10(f). The mass res(w·share) needs the digit page (6) with
    unit 1, which holds because a station is a factory (RestrictionSpacesOfStationsPartII §3.16).
  - *2.5(a).* The displayed preimage equality is the digit page (12) with b = w. The digit arc there
    is A_r by the digit page (5) and the alignment.
  - *2.6(a).* The lens page (5) needs x = (t_s + t_t)·log p exactly.
  - *3.9(c).* Ā(a, b) = Ā(a, x) + Ā(x, b) is the digit page (4), slice(arc(p, w, a), x, b) = arc(p, w, x)(b),
    followed by 1.1(b).
  - *3.10(b)* (scale f renamed g′, C8). b_s ≤ 2·a_s ≤ 2/v(g′) ≤ 1 and t_s ≤ 2(w + h). Also
    0 ≤ μ_s − w·share = h·b_s·share ≤ 2h/v(g′), which is tiny at g because g < g′.
  - *Classical models in Checks.* A model with ℤ/p^n and ρ_t multiplication by p^t is a model at
    integer times only. Say so in every Check that uses one.
  - *Zero objects.* No filed strictness claim collapses at ⊥, w = 0, h = 0 or c = 0. At c = 0,
    X^0 = 0 and red^0 = 0, and every clause holds trivially. (17) excludes w and share tiny at g.

## Scope

**What this part owns.** Three layers, as filed (C1).

1. *Prefix quotients and prefix reductions* (1.1–1.3).
   - 1.1: (E); X^c = crop(X, 0, c) with q_c (C4); the factorisation f̄; the image law;
     surjectivity; isomorphisms; the transition maps q_(a,b) with their kernels.
   - 1.2: red^c_α(p, U) = q_c(red_α(p, U)) along a bundle of any weak curve, and the reduced flags
     (q_c)_*(red_p F). Then: freeness (a free bar of length c, the cut map multiplying dimensions by
     c); specialization, passing and moves; and the bounds (1)–(3).
   - 1.3: the same on the slots of a station, along home(s, m) and S(s, x, M).
2. *Digit chambers and the maps onto them* (2.4–2.7).
   - 2.4: digit apertures r = (p, a, b, w, h), λ(r) = share(p, a, b), δ(r), and the conditions
     admissible, aligned and fits. Then A_r, N(r), Ch(r) and π_r; dim π_r(U); (4); and the preimage
     of roll images.
   - 2.5: the shutter σ_(r,s), with (5), (6) and thinning.
   - 2.6: lens matching, and the iris ι_(r,s,t) (C7) with (7)–(9).
   - 2.7: transitions τ_(r;w′,h′), with (10).
3. *Images in a digit chamber and their dimensions* (3.8–3.10).
   - 3.8: T°, Φ°, T and Φ; factorisation through prefix quotients; (11)–(13); transitions.
   - 3.9: shell intervals (recalled, C5); E(p, w, h), Ā(a, b) and the factor through the truncated
     section; (14), (15) and dim E; the scale comparison; (16); and G2 as 3.9(e).
   - 3.10: backlit slots, with (17)–(19).
   - Plus G1 (0.12).

**What it does not own.** These are cited by the C2 ids and never restated:
- transfer, internal types, hyper arithmetic and legality (HyperfiniteLengthCategories);
- scales, ≤ₐ, moderate and tiny, R_G, val and res (its PartII);
- length categories, subobjects, dim, D, maps, images, kernels, factorisation, quotients X/U and
  induced maps (PartIII);
- flags, cut maps, moves, integrals, tr, over, d₁, leak_f, passing and "fits g" (PartIV);
- internal primes, slots, Good_f, roofs, station parameters, rolling actions, Im_t, depth, free bars,
  projectors and radial views (RestrictionSpacesOfStations);
- widths, live slots, fare, Pass, step, sections, crops, modes, the printing, the pages and
  factories (its PartII);
- stations (RestrictionToSynchronizedIntervals §4.12(c));
- telescoping on an interval (RestrictionToSynchronizedIntervalsPartIII §1.7(b));
- SliceOK, share, the slot of a band and the rank of a sum (RestrictionToSynchronizedIntervalsPartV
  §§2.6(a), 2.8(a));
- weak curves, bundles, red, soundness, freeness, specialization, pass and refund, grading
  (InternalWeakCurves), and the curve of a station (its PartII 2.12);
- swatches, sec(x), S(s, x, M), home and paint (SlotBundlesOfStations);
- cut maps multiplying dimensions and red_p(F) (InterpolationByReferenceFlags 1.4);
- f_*F and red_(s,p,m)(F) (GaugeChangeByExchange 1.1, 4.13).

It does not state the tests on matched cells, M1 Definition 7.50 or Proposition 7.51 (the later
parts). It does not state Part I's passing with tiny leakage, restriction to radial sub-slots,
additive statistics or weaves.

## Final targets

As filed, at the ids of C1. Statuses per C9; library files per C10.

| Id | Filed | Content | Status | OAI26lib |
| --- | --- | --- | --- | --- |
| 1.1 | §1, (E), (a)–(c) | X^c = crop(X, 0, c), q_c, f̄, f^c (laws cited, C4); image law; surjectivity; u^c; q_(a,b), ker q_(a,b) = Im_a(X^b) | definitions; T1 | Assembly/Bar; Echo/Shutter (cancel_epi, epi_outer) |
| 1.2 | §2(a)–(d), (1)–(3) | prefix reductions along a bundle; freeness; specialization, passing, moves; bounds by the refund and by c | definitions; T1 | Assembly/BarDye |
| 1.3 | §3(a), (b) | prefix reductions on the slots of a station | definitions; T1 | Assembly/BarSlot |
| 2.4 | §4(a)–(c), (4) | apertures, λ = share, δ, admissible, aligned, fits; Ch(r) = Vy(w, p)/A_r⁻¹(Im_δ); dim π_r(U); Ch(r) free of length δ and mass res(w·share) | definitions; T1 | Echo/Aperture, Echo/Panel |
| 2.5 | §5(a)–(c), (5), (6) | the shutter σ_(r,s): kernel, surjectivity, thinning; digit cuts surjective | definitions; T1 | Echo/Shutter |
| 2.6 | §6(a), (b), (7)–(9) | lens matching; the iris ι_(r,s,t) | definitions; T1 | Echo/Diamond |
| 2.7 | §7(a)–(c), (10) | transitions τ_(r;w′,h′); kernel at fixed width | definitions; T1 | Echo/Trim |
| 3.8 | §8(a)–(d), (11)–(13) | images T°, Φ°, T, Φ; factorisation through X^c; bounds by δ(r); transition | definitions; T1 | Echo/Exposure |
| 3.9 | §9(a)–(d), (14)–(16); (e) = G2 | shell intervals (recalled); E(p, w, h), Ā, the map to Ch(r); splitting; scale comparison; telescoping | definitions; T1 | Echo/Orbit, Echo/Screen |
| 3.10 | §10(a)–(c), (17)–(19) | backlit slots; existence; dimensions up to a tiny error | definitions; T1 | Echo/Backlight |
| 0.12 | G1 | exact telescoping on shells over an ordered monoid | T1 | none (written here) |

**Headline (3.10, filed §10).**
- *Setting.* Let z be a station (RestrictionToSynchronizedIntervals §4.12(c)), with menu M, scales
  u < d < r₀ < G ≤ sharp and B = res(bar). Let r = (p, a, b, w, h) be a digit aperture and put
  P = num(p) and L = log p.
- *Admissible.* r is admissible if p ∈ M, SliceOK(p, a, b), 0 ≤ w ≤ v(d)⁴ and 0 ≤ h ≤ bar; then
  δ(r) = res h.
- *Fits.* r fits a live slot s if it is admissible, a_s = a·P^j and b_s = b·P^j for some j ∈ ℤˢ,
  and w + h·b_s ≤ t_s·L.
- *Backlit.* r is backlit at (g, s) if it fits s, g ≤ u, w and h are moderate at g, and
  μ_s =ₐ w·share(p, a, b) at v(g).
- *(17).* If r is admissible, g < g′ ≤ u are scales, P, w and h are moderate at g, w and
  share(p, a, b) are not tiny at g, and b ≤ 2a, then some slot s with Good_g′(s) has r backlit at
  (g, s). No positive lower bound on h is needed.
- *(18), (19).* If r is backlit at (g, s), then at res v(g):
  - dim Ch(r) =ₐ δ(r)·dim X(s);
  - dim T_(r,s)(U) =ₐ δ(r)·dim U for every U ≤ X(s), where T_(r,s)(U) = σ_(r,s)(paint(s, p, canon)(U)).

  Neither uses (17) or Good_g′.
- *Library.* Echo/Backlight.lean (OK.backlight, Backlit.dim, Backlit.φCut_dim).

**The other filed headlines, in brief** (full statements in the filed text, at the ids of C1).
- 1.2(d): for W sound and free, f′ specializing f at p and 0 ≤ c ≤ B, with
  Λ = D((f′)^c(red^c_α(p, U)), red^c_β(p, V)):
  - (1) c·D(f(U), V) − Λ ≤ refund(U, V, p);
  - (2) Λ ≤ c·D(f(U), V);
  - (3) leak_((f′)^c)(red^c F, red^c K) ≤ c·leak_f(F, K).
- 2.4(c)(4): for r admissible, Ch(r) is a free bar of length δ(r) and mass res(w·share), of
  dimension res(h·w·share).
- 2.5(b): for r fitting s,
  - (5) ker σ_(r,s) = range powY(s, p, canon, e) ⊔ Im_δ(r)(Y_s) for every e ∈ ℕˢ with w ≈ fare(p, e);
  - (6) σ_(r,s) is surjective.
- 2.6(b): for r fitting s and t paired at p, the iris ι has:
  - (7) ι∘lo = σ_(r,s);
  - (8) ι∘hi = σ_(r,t);
  - (9) ι is surjective.
- 2.7(c)(10): ker τ_(r;w,h′) = Im_(res h′)(Ch(r)).
- 3.8(c), for r fitting s:
  - (11) D(T U, T V) ≤ δ(r)·D(U, V);
  - (12) over(Φ F, Φ K) ≤ δ(r)·over(F, K);
  - (13) d₁(Φ F, Φ K) ≤ δ(r)·d₁(F, K).
- 3.9(c), on a shell interval (a, b) with a ≤ x ≤ b:
  - (14) dim Ā(a, b)(U) ≤ dim Ā(a, x)(U) + dim Ā(x, b)(U);
  - (15) dim C_(a,b) = dim C_(a,x) + dim C_(x,b).
- 3.9(d)(16): the telescoping principle on shell intervals at res v(g).

**G1 (0.12): telescoping on shells, exact form.**
- *Statement.* Let β be an ordered additive commutative monoid (Mathlib `AddCommMonoid`,
  `PartialOrder`, `IsOrderedAddMonoid`). Let P > 1 and λ > 1 be real numbers and Ψ : ℝ → ℝ → β.
  Suppose:
  - (i) Ψ(i, j) ≤ Ψ(i, x) + Ψ(x, j) whenever 0 < i ≤ x ≤ j ≤ i·P;
  - (ii) Ψ(i, j) ≤ 0 whenever 0 < i ≤ j ≤ i·P and j ≤ λ·i.

  Then Ψ(a, b) ≤ 0 whenever 0 < a ≤ b ≤ a·P.
- *Route (T1).*
  - Take n with λⁿ ≥ P (Mathlib `pow_unbounded_of_one_lt`) and put x_k = min(b, a·λ^k).
  - Ψ(a, x_0) ≤ 0 by (ii) at i = j = a.
  - If x_k < b, then x_k ≤ x_(k+1) ≤ λ·x_k and x_(k+1) ≤ b ≤ a·P ≤ x_k·P. So Ψ(x_k, x_(k+1)) ≤ 0
    by (ii), and (i) at (a, x_k, x_(k+1)) with `add_nonpos` gives Ψ(a, x_(k+1)) ≤ 0.
  - If x_k = b, then x_(k+1) = b.
  - Finally x_n = b.
- *Why.*
  - (16) and G2 are its internal forms with errors tiny at g, and they go through
    RestrictionToSynchronizedIntervalsPartIII §1.7(b), not through G1.
  - G1 is the exact mathematics beneath them, and the only statement of this roadmap that can be
    stated at the pinned Mathlib. It is the content of `Suggested.lean`, with a docstring that
    names the headlines and their carriers (the HyperfiniteLengthCategories family, the station
    roadmaps, the weak-curve roadmaps). None of those carriers is in the pinned libraries.
  - I searched Mathlib and Tau Ceti for a lemma that passes from local nonpositivity and
    subadditivity on intervals to global nonpositivity. Mathlib's `Subadditive` is about sequences.
    Nothing was found (report §3).
- *Checks.*
  - (ii) is needed: with β = ℝ and Ψ ≡ 1, (i) holds (1 ≤ 2) and the conclusion fails.
  - (i) is needed: with Ψ(i, j) = 1 for j > λi and 0 otherwise, and P > λ, (ii) holds and
    Ψ(1, P) = 1.
  - λ > 1 is needed: with λ = 1 and Ψ(i, j) = log(j/i), (i) holds with equality and
    (ii) holds (only j = i is allowed), but Ψ(1, P) = log P > 0.

**G2 (3.9(e)): telescoping on shells with errors, general ratio and slope.**
- *Statement.* Let g ≤ G be scales, P ∈ ℝˢ with P > 1 moderate at g, e ∈ ℝˢ with e > 0 and 1/e
  moderate at g, slope ∈ ℝˢ moderate at G, and Ψ : ℝˢ × ℝˢ → R_G legal. Write Arc_P(i, j) for
  0 < i ≤ j ≤ i·P, and fr_P(i, j) = hlog(j/i)/hlog P. Suppose, with ≤ₐ at v(g) on values:
  - (i) val Ψ(i, j) ≤ₐ val Ψ(i, x) + val Ψ(x, j) whenever Arc_P(i, j) and i ≤ x ≤ j;
  - (ii) val Ψ(i, j) ≤ₐ slope·fr_P(i, j) whenever Arc_P(i, j) and j ≤ (1 + e)·i.

  Then val Ψ(a, b) ≤ₐ slope·fr_P(a, b) whenever Arc_P(a, b).
- *Instances.*
  - At P = num(p), Arc_P is SliceOK(p, ·, ·) and fr_P is share(p, ·, ·)
    (RestrictionToSynchronizedIntervalsPartV §2.6).
  - (16) is the case P = num(p), e = 1, slope = 0, read at res v(g) through the scale comparison
    3.9(d).
  - RestrictionToSynchronizedIntervalsPartV §2.6(b) is the case P = num(p), e = 1, with exact
    subadditivity in R_G, which implies (i).
- *Route (T1).* As filed for (16), and as in §2.6(b) there.
  - Put F(x, y) = Ψ(xa, ya) − res(slope·min(1, max(0, fr_P(xa, ya)))) on [1, b/a].
  - Subadditivity of F at v(g) follows from (i) and the additivity of fr_P (transferred real
    logarithm, HyperfiniteLengthCategories 2.5).
  - For y − x ≤ e and x ≥ 1, ya ≤ (1 + e)·xa, so (ii) gives val F(x, y) ≤ₐ 0.
  - b/a − 1 ≤ P − 1 is moderate at g. The chunk form of RestrictionToSynchronizedIntervalsPartIII
    §1.7(b) with chunk length e then gives val F(1, b/a) ≤ₐ 0.
- *Why.* The filed constant 2 (b ≤ 2a for slots) and the slope 0 are choices of one route. The
  general form costs nothing and contains a supplier's sibling statement.

## Suppliers

All are earlier in the merge order, or must enter it before this roadmap (Risks). None cites this
roadmap, so there is no cycle.
- HyperfiniteLengthCategories (accepted design, order 530): 2.5, 2.5(c), 3.7, 4.9(b)–(d), 4.10(a)–(c),
  4.11(a)–(c).
- HyperfiniteLengthCategoriesPartII (528): 1.1(a), 1.2(b)–(d), 2.6(a), (b), 2.7(a)–(c).
- HyperfiniteLengthCategoriesPartIII (531): 0.21, 2.8, 3.9(a)–(c), 3.12(a)–(d), 3.13(a)–(c), 3.14(a), (b).
- HyperfiniteLengthCategoriesPartIV (532): 1.2, 1.3(a), 1.4(e), 2.5(c), 2.7, 3.11(d), 4.12.
- RestrictionSpacesOfStations (#9131, order 625): §§1.5(b), 1.6(a), 1.7(c), 2.8(b)–(e), 2.9 (depth),
  2.9(a), 2.10(f), 3.11(a)–(c).
- RestrictionSpacesOfStationsPartII (#9230, order 636): §§1.1(a)–(c), 1.2(a), (c), (d), 1.4(b), (c),
  1.5(a), (b) (C4), with (c) for comparison; 1.6(a), (b); 2.7(a), (b); and the pages:
  - hot page 3.11(6), (10)–(12);
  - digit page 3.14(1)–(7), (12);
  - lens page 3.15(1), (5);
  - factories 3.16(a), (b).
- RestrictionToSynchronizedIntervals (#9486, order 644): §4.12(c).
- RestrictionToSynchronizedIntervalsPartIII (#9483, order 658): §1.7(b).
- RestrictionToSynchronizedIntervalsPartV (#9491, order 660): §§2.6(a), 2.8(a) (C5), with 2.6(b),
  2.6(c) and 2.8(c) for comparison.
- InternalWeakCurves (blocked design #43396): 1.1(b), 1.3, 1.4, 1.5, 2.10(c), 3.12(a), (b), 3.13.
- InternalWeakCurvesPartII (blocked design #43399): 2.12.
- SlotBundlesOfStations (blocked design #45331): 1.2, 2.6, 3.13, 3.14(c).
- InterpolationByReferenceFlags (blocked design #47862): 1.4(a)–(c).
- GaugeChangeByExchange (blocked design #48066): 1.1(a), (b), 4.13(a), (b).
- StabilityCriterionForTranslations (base; blocked design #48085): 1.1 and 2.6(a), for comparison
  only.
- Pinned libraries:
  - for G1: Mathlib `pow_unbounded_of_one_lt`, `add_nonpos`;
  - for (E) and the transfers: Mathlib `Function.Surjective.right_cancellable`,
    `Function.Surjective.of_comp`, `Real.log_one`, `Real.log_nonneg`, `Real.log_le_log`,
    `Real.log_div`, `exists_mem_Ico_zpow`, `zpow_pos`, `zpow_add_one₀`;
  - for comparisons only: Mathlib `Submodule.liftQ`, `Submodule.mapQ`,
    `Submodule.quotientQuotientEquivQuotient`, and Tau Ceti `TauCeti.SubquotientPresentation`
    (`desc`, `hom_ext`, `mapInduced`).

  Each name was checked to exist at the pins.

**Additions.** The filing asks no supplier for an addition, and this brief asks none. C4 and C5 move
statements to citations of what the suppliers already state. G1 and G2 are this roadmap's own.

## Consumers

- *The later parts of this roadmap*, not yet filed. The tests on matched cells and the stability
  criterion plan to use:
  - the images Φ_(r,s) with (4), (12), (18), (19);
  - the change of depth (10) and 3.8(d);
  - (14)–(17) for the nonnegativity of a quantity attached to each shell interval;
  - (1) at the identity map and the prefix reductions of flags;
  - the transitions of 1.1(c) and 2.7.

  Write "plans" for them, never present-tense ownership.
- StabilityCriterionForTranslations (Part I) does not consume this part.
- Through the family, ZerosOfEllipticLFunctions (#7622) and RankAndOrderOfVanishing (#7620), the
  filing's end goals, are named only, never on needs lines.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1).
  - It is machine-written and not refereed.
  - Source: the authors' repository openai/math at commit 25d68c0, paper.pdf, Apache-2.0, licence
    class `author-page`. It was fetched and certified through the sources service and is recorded
    in `sources.toml` under the same key as in Part I.
  - Printed pages equal page positions. Locators are in C10. It is used for comparisons only.
- **OAI26lib.** The collection's Lean library in the same repository, at commit 25d68c0,
  `author-page`, certified.
  - It is keyed by Echo/Backlight.lean. The other eleven files (Assembly/{Bar, BarDye, BarSlot},
    Echo/{Aperture, Panel, Shutter, Diamond, Trim, Exposure, Orbit, Screen}) were read at the same
    commit through the service.
  - None contains sorry, an axiom or native_decide.
  - It is cited by folder, file and declaration; nothing was built.
- The pinned Mathlib and Tau Ceti, by declaration (Suppliers).
- No other work is cited, and every text was read legally, so no `needs-references.toml` is written.

## Risks

- **R1. Operator hold on the family.**
  - On 2026-12-27 the operator held the base design (#48085) and the designs of the board-only
    suppliers: InternalWeakCurves (#43396), its PartII (#43399), SlotBundlesOfStations (#45331),
    InterpolationByReferenceFlags (#47862) and GaugeChangeByExchange (#48066). The hold comment
    says the family follows the collection's December 19 proofs and is being re-planned around the
    December 25 proof for abelian varieties.
  - This design will likely be held the same way. The verdict does not depend on it.
  - At openai/math head 0364b3e, Echo/Backlight, Echo/Shutter, Assembly/Bar and Assembly/BarDye
    are byte-identical to 25d68c0.
- **R2. Suppliers not ordered or merged.**
  - InternalWeakCurves and its PartII, SlotBundlesOfStations, InterpolationByReferenceFlags,
    GaugeChangeByExchange and the base are not in ORDER.txt. They must enter it before this
    roadmap.
  - The HyperfiniteLengthCategories parts and the station roadmaps are in the order but not on
    main.
  - Until they merge, the section check may report UNRESOLVED for board-only names. That is
    sequencing, not a defect (C3).
- **R3. Supplier ids may move.** RestrictionToSynchronizedIntervalsPartV (#9491) and
  RestrictionSpacesOfStationsPartII (#9230) are open pull requests, and the board-only suppliers
  have briefs only. Recheck §§1.5, 2.6, 2.8 and every C2 id when those land.
- **R4. Notation load.** C7–C8 list many clashes: q, E, h, f, u, v, c, s, t, T, P, D and d, two of
  them with names a supplier reserves (q, lens map). A design that leaves them unfixed will be
  hard to review.
- **R5. Inherited statuses (C9).** 1.3 and 3.8 rest on InternalWeakCurvesPartII 2.12, and 1.2(c) on
  InterpolationByReferenceFlags 1.4(c). If those suppliers' statuses stay T2, the sections here
  are T1 only relative to them, and the design must say so.
- **R6. Nothing else is statable at the pins.** Every filed statement lives on internal length
  categories at a scale, stations and weak curves, none of which is in Mathlib or Tau Ceti. So
  `Suggested.lean` holds G1 alone, with the docstring of G1's Why.
