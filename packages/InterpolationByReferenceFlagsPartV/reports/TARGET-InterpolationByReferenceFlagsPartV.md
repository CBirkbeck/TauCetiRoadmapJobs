# TARGET-InterpolationByReferenceFlagsPartV (#46375): triage report

**Verdict: `part-ii`**, name InterpolationByReferenceFlagsPartV, base InterpolationByReferenceFlags.

The entry is Part V of the eight-part family on the board. It cites Parts I–IV by their ids and is
cited by Parts VI–VIII and by StabilityCriterionForTranslations (#47513). None of them restates it.
There is no merge and no duplicate.

The brief binds the design to:
- the family's id convention (1.1, 1.2, 2.3, 2.4, 3.5, 3.6, 4.7, 4.8, 5.9, 5.10; C1);
- the correction of the estimate P to RankAndOrderOfVanishing 4.1, P(1/2) (C2);
- the suppliers' id schemes (C3), with Part IV cited by the ids of its drafted brief (C4);
- the ownership of the packing inequality against StabilityCriterionForTranslations §1 (C9);
- two general targets: G1, the finite packing inequality over a linear order into an ordered
  additive commutative group (0.11, statable at the pins), and G2, bare setups.

No source is missing, so `needs-references.toml` is not written.

## 1. What was read

- The whole filed text (`packages/InterpolationByReferenceFlagsPartV/filed.md`): ten sections with
  definitions, routes, Classifications, Relations, Checks, Needs, Source lines and statuses. I saved
  the issue body (`gh issue view 46375` on the board repository, read-only) and compared its
  statement field with the filed text after stripping the quote marks: identical.
- The family's briefs and reports on the board: Part I (`packages/InterpolationByReferenceFlags/`),
  Part II and Part III (`target.md`, report, `sources.toml`), for the id conventions, the supplier
  schemes, the manifest keys and their lists of Part V's citations.
- Part IV's filing, from the issue body of #46374 (read-only), for the sections this part cites.
  Its triage ran on another worker at the same time. Near the end of this job its drafted brief
  (verdict `part-ii`, not yet on the board) was readable there. Its C1 numbers the sections 1.1–1.2,
  2.3–2.6, 3.7–3.10 and 4.11–4.13 (filed §k → L.k). Its consumer list for this part is 1.1, 1.2,
  1.2(a), 2.3(b), (c), (c)(2), 2.5, 2.5(a), 2.6, 2.6(b)(2), (c), (d), 4.11, 4.11(a), 4.13, the same
  sections this brief cites (C4). Its G1 defines sweeps over bare setups, which this brief's G2
  assumes. The brief cites these ids and says to follow the brief that reaches the board.
- The bodies of all 1128 open board issues (`gh issue list --state open`, read-only), scanned for this
  part's name, "RFL V", "Part V §", and the objects: socket, capture inequality, polarization
  price, packing inequality, template, gain rule, prefix leakage, Carriage, Canal, SQ/Route, Rt/. Every
  hit was read in context.
- Supplier designs and briefs on the board, at the sections cited (§4 below).
- RankAndOrderOfVanishing at the head of open pull request #7620 (`roadmaps show`).
- The twelve library files at openai/math commit 25d68c0 and M1 (§§5–6), through the sources service.
- The pinned Mathlib and Tau Ceti files named in the filing and those found by search (§8).
- The merge order, the board package index (empty: no package under review), the list of open
  roadmap pull requests, and `roadmaps grep` over all open heads and main.

## 2. Consolidation (step 0)

Compared by object (structures, statements, library files restated, suppliers):

- **Same family.**
  - Part VI (#46420) cites §§3, 4, 4(b), (c), 5, 5(c), (d), 9(b), (c).
  - Part VII (#46490) cites §§1, 2, 4–8, 10, with "lit primes (§1); dp (§2); payment of replies
    (§4(b)); links (§5); polarization prices, templates (§6), cargo (§7); families of pairings (§8);
    systems of pairings (§10)".
  - Part VIII (#46622) cites §§2, 2(a), 3, 3(a), 6, 7, 8, 10, 10(a), (b).
  - None restates a clause of this part. A hit "Part V §§5, 8, 11–14, 16" in #46490 is
    HyperfiniteLengthCategories Part V, not this part.
  - Part IV (#46374) names this part only in its description of the family. It cites no Part V
    section.
- **StabilityCriterionForTranslations** (#47513, open target, untriaged).
  - Its §1 ("Weights on non-overlapping intervals") has a finite form (F) with an error e, by strong
    induction; an internal form (H) by transfer; and a residue form (R) for a function on ℝˢ with
    values in R_G that is monotone up to ≤ₐ at g, with weights bounded by increments.
  - Its Relation states that this part's §7(a) is the case g = G. I checked the claim. For g = G the
    relations ≤ₐ at G between elements of R_G are exact (HyperfiniteLengthCategoriesPartII 2.6(a)).
    A type small at G gives a light A with G-moderate card (HyperfiniteLengthCategoriesPartII 2.7(d),
    4.12(a)). Taking a = min L and b = max R gives f(b) − f(a) ≤ r − l. The claim holds.
  - One shared lemma is not a shared theory: the rest of #47513 (radial sub-slots, bars, apertures,
    the stability criterion) is disjoint from this part. So there is no merge.
  - Ownership (brief C9): nothing in this family cites #47513, and #47513 cites this part. So this
    part is earlier. It keeps 4.7(a) as filed, and #47513's triage should cite 4.7(a) as its exact
    case.
- **HorizontalLengthAndPrimeStencils** 1.1(e) (filed §1(e), the integration lemma) bounds weighted
  increments of a nondecreasing function by coverage bounds. At a shared endpoint both weights count,
  so for touching intervals it gives a factor 2, not packing. It is a neighbour, compared only.
- **ObstructionToMixing** (#9253) 0.29: a packing inequality for relative ranks of an isotone
  valuation in a lattice, a different object. **MatroidOptimization** on main uses "packing
  inequality" for independent sets. **GlobalAndLocalRegistersPartIV** has "sockets" of registers,
  another object.
- No other board package names an SQ/Route file. `grep` over `packages/` for SQ/Route, Route/,
  HitCost, polarization price, capture inequality and synchronised socket finds only this filing
  and HorizontalLengthAndPrimeStencilsPartII. HorizontalLengthAndPrimeStencilsPartII restates
  Lens/HitCost and owns the depth (its 1.6), which this part cites. SimultaneousFeasibilityOfPricesPartII
  names IV/Route/*, another folder.

## 3. Is it planned already? (step 1)

`roadmaps grep` over the open heads and main, case-insensitive, for the patterns below. All matches
were unrelated:
- "polari[sz]ation price|capture inequality|packing inequality|synchroni[sz]ed socket|prefix
  leakage" matched only ObstructionToMixing and MatroidOptimization (§2);
- "intervalGapsWithin|sum_sub_le_of_pairwiseDisjoint_Ioo|increments of a monotone|pairwise disjoint
  (closed |open )?intervals" matched GeneralTheoryOfProcesses, OperatorAlgebraDynamics,
  UnboundedOperators and CircleHomeomorphismsAndDenjoy (disjoint intervals in other senses), and
  topology READMEs ("disjoint interiors" of cells).

No roadmap or package owns sockets, arcs with synchronised feeds, refunds split by prime, the gain
rule, frames, probes, signals, links with the two credit sums, the polarization price of templates,
families of sockets or pairings, systems of pairings, or the monotone packing inequality into an
ordered group. The libraries have only the comparisons in §8.

## 4. Suppliers: each cited section checked

Each supplier section the filing cites was read at its owner and has the content used. The id
scheme is the owner's brief's (brief C3).
- HyperfiniteLengthCategoriesPartII design:
  - 1.2(d): moderate and tiny, with change of scale;
  - 2.6, 2.7: R_G, val, res; legal maps; small types in 2.7(d);
  - 3.8(f): a legal choice of maximisers over a legal family of testable types (used in 4.7(a));
  - 4.11(d), (e): approximation and laws of residue integrals;
  - 4.12(a)–(c): small types and light sets; residue sums; reindexing;
  - 4.13(a): telescoping along p : I → IPred I with the three conditions the 4.7(a) route checks;
  - 4.13(b): sums of ≤ₐ terms over small types.
- HyperfiniteLengthCategoriesPartIII design:
  - 2.8(a), (b): the laws of D on zones, including D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) and the
    triangle inequality, which the capture route uses;
  - 3.9(c): D(U, V) = dim U − dim(U ⊓ V);
  - 3.12(b), (d): images, preimages, kernels; D(f(U), V) = D(U, f⁻¹V);
  - 3.14(b): D on subobjects satisfies 2.8(a)–(c);
  - 4.15: hyperfinite products.
- HyperfiniteLengthCategoriesPartIV design:
  - 1.2: flags, cuts, boxes; 1.3(a); 1.4(d): shift;
  - 2.7(a): over, its monotonicity, the triangle inequality, d₁;
  - 2.7(c): the sorting inequality over(X ⊓ Z, Y ⊓ T) + over(X ⊔ Z, Y ⊔ T) ≤ over(X, Y) + over(Z, T),
    which at X = A, Z = F ≤ A, Y = U ≤ T = V is the filed form;
  - 3.11(b): shifting both flags keeps over;
  - 3.11(c): X ≤ shift(Y, a) gives over(X, Y) ≤ max(res a, 0)·dim V.
- HyperfiniteLengthCategoriesPartVI design:
  - 2.5(d): owe and tail identities;
  - 3.10(a)–(c): the volume unit, nd² = d²/u and nd₁ = d₁/u;
  - 4.11(a): over of products is the residue sum.
- RestrictionToSynchronizedIntervals 4.12(a) (pocket scale: log H exceeds every standard power of
  v(G)) and 4.12(c) (stations: factories with an anchorage, the scale a pocket scale).
  RestrictionToSynchronizedIntervalsPartIII 1.7(d): function types of G-moderate size are testable at
  a pocket scale.
- RestrictionSpacesOfStations:
  - 1.5 (internal primes), 1.6 (slots), 2.8 (rolls, Im_t), 3.11 (radial views), 3.12 (approximate
    inclusion, split subobjects).
  - Its PartII: 1.1 (live slots); 1.4; 2.7 (hot slots Y(s, p, m), ey, verY, Lens(s, t, p), lo, loOn,
    hiOn, pairings); 3.16(b) (dim X(s)); OkLocal in 1.2 and coherence in 3.10.
  - Its PartIII: 1.2 (integrality at a prime, coherence).
- SlotBundlesOfStations (brief C1):
  - 2.6: sec(x);
  - 3.14(c): paint;
  - 5.23(d): loOn onto and unchanged by the slice; loOn∘ey = lo∘ey = hiOn∘ey on widths; the roll
    inclusion into ker loOn; the beam commutations for OkLocal coherent families. All of these are
    used in the routes of 1.2(b), (c).
- HorizontalLengthAndPrimeStencilsPartII brief C1 (filed §N(x) = N.m): 1.1 lens crossings,
  1.6 depths, 2.1 bar models, 2.2 radial models, 2.12 station models, 3.1 projection profiles,
  3.5 the high lens. HorizontalLengthAndPrimeStencils 1.1(c) (sides, hits, radial sub-slots, L_p,
  H_p) and 3.3(a), (b) (stability, splitting).
- InternalWeakCurves 1.1(b), 1.3, 2.10(c), 3.12(b) (Part I's brief C4 confirms the scheme).
- SpecializationToCommonQuotientsPartII brief:
  - C2 (§N(x) = N.m) and G1 (bare setups);
  - C1 confirms P(1/2);
  - C12 confirms that "enterY specialises enter" is structural.
- SpecializationToCommonQuotientsPartIV brief:
  - 2.1 (bid, share, rb);
  - 2.1(ii) (for p in the menu, enterY(s, p) specialises enter(s) at p, without a class; Socket's
    flame_le and refund use it with no class, as the filing says);
  - 5.2 (gates, run, see, pot), 6.2 (Tight).
  - Its consumer list already records this part ("§2 (rb), §2(a)(ii); §5(b) (gates, run)").
- Parts I–III briefs. Their consumer lists record this part with the ids used here:
  - Part I: 1.1(b), 3.11(b), 4.15(a)–(c), 4.16(a);
  - Part II: 3.6(a), (a)(2), (b), 3.6(c)(1), (2), 3.7(a), …;
  - Part III: 1.2, 1.2(b), 2.3(a), (e), 3.5.
  - Part I's filed §11(b), (c) were read. A paid flag's shift is inside 3.11(b)(2), but meets and
    joins of paid flags are not stated there (brief C8).
- Part IV's filing: §1 has the 32-field sweep with A, stop, η, wall_i, radius_i units at g, stop + 2 ≤
  A, wall_i + radius_i + 2 ≤ A, and the residues; §2(a) is the mean; §3(b), (c)(2); §5, §5(a);
  §6(b)(2), (c), (d); §11, §11(a) (fl_i = shift(T_i, −radius_i), ce_i, rep_i(d) = clamp, ρ_t(i, d),
  tip_i(d), with fl_i ≤ rep_i(d) ≤ ce_i and T_i box wall_i); §13 (credit_i = E(tip_i)).
- RankAndOrderOfVanishing at #7620: 4.1 is "The prime count with one constant on [1, ∞)", defining
  P(σ); Layer 5 holds 5.1–5.4. So the filed "§5" is corrected to 4.1, P(1/2) (brief C2).
- Cycle check: no supplier cites this part. `grep` over the suppliers' filings, briefs and designs
  for this part's name finds it only in consumer lists. Some apparent hits in the
  SimultaneousVerticalRestriction and SpecializationToCommonQuotients briefs are "PartVI–VIII"
  prefixes.

## 5. Lean locators

The twelve files were fetched through the sources service at commit 25d68c0. In each extraction,
line N + 4 is line N of the file (a 3-line header and a page marker). Every filed `file:line`
position was checked and lands on the declaration the filing describes. Witnesses, as OAI26lib file
and extraction line:
- Socket: :24 JointObj (Socket line 28); :27 ignite (31); :37–41 Lit, four fields (41–45);
  :43–48 paint, flame, hearth (47–52); :60 Lit.model (64); :64 Lit.red (68); :67 flame_le (71);
  :75 Lit.refund (79); :86–98 Socket, twelve fields (90–102); :101 piece (105); :111 nested (115);
  :118 piece_mono (122); :122 piece_bounds (126); :140 lip (144); :144 mod_dim (148); :150 send
  (154); :154 left (158); :163 right (167); :176 take (180); :200 feed (204); :206 capture (210).
- Arc: :23 arcDepth (27); :27–33 Arc, six fields (31–37); :35 arcDepth_bounds (39); :50 thick (54);
  :60 low (64); :76 high (80); :94 sync (98). HitCost :14 hitDepth = (t.t + s.t)·log p/t.a (18).
- Reserve: :24 carrier (28); :28 coin (32); :32 reserve (36); :33 fund (37); :35 tab (39); :37 meter
  (41); :41 capture (45); :42 pot (46); :53–68 reserve_nonneg, fund_nonneg, tab_bounds, chip_eq
  (57–72); :73 credit_eq (77); :81 passed (85); :91–115 capture_mono … pot_bounds (95–119);
  :126 gain (130); :133 gain_tab (137); :141 gain_pot (145); :152 gain_rule (156). The file runs
  under `variable [Soundness]`, as the filing says.
- Witness: :27, :31, :36 PaidFlag.inf, sup, shift (31, 35, 40); shift omits Soundness, and inf and
  sup do not, as the filing marks. :45, :48 lag, lag_ok (49, 52); :56, :57 frame, probe (60, 61);
  :63 clip_bound (67); :67, :70 boxes (71, 74); :77–85 target/floor/ceiling/frame_paid (81–89);
  :90, :93, :97 answer/reply/probe_paid under Tight (94, 97, 101); :100 copy (104); :112 cover (116).
- Signal: :24 pulse (28); :31, :34, :41 its laws (35, 38, 45); :62 ping (66); :66 signal (70);
  :74, :77, :82 (78, 81, 86); :95 ping_le (99); :124, :129, :134 signal_gain, signal_tab, signal_pot
  (128, 133, 138).
- Link: :25 Link (29); :29 links (33); :31 light (35); :39 pays_link (43); :43 single_link (47);
  :54, :57, :63 big, lit, arc (58, 61, 67); :74, :75 down, up (78, 79); :77–99 claim, claim_eq,
  claim_sum (81–103); :103 capped (107); :118 up_sum (122); :127 down_sum_plus (131).
- Polar: :25 priceTag (29); :30, :41 price_tag, tail_sum (34, 45); :48 across (52); :52, :63 strip,
  directional (56, 67); :95–103 Template, seven fields (99–107); :111, :115 starError and its
  nonnegativity (115, 119); :119 tag_one (123); :143 tag_le (147).
- Carriage: :26 pack (30); :67 stash (71); :75 Socket.stash (79); :90–104 Carriage, fourteen fields
  (94–108); :123 dim (127); :146 cost (150); :163, :165, :170 take, loss, cargo (167, 169, 174);
  :183, :192 error_sum, signal_sum (187, 196); :204 ship (208).
- Canal: :20–33 Canal, thirteen fields (24–37); :38–49 ratio, pos, depth, bounds, entry, before
  (42–53); :58 node (62); :62, :82 left, right (66, 86); :102 sync (106); :108, :111 value, rent
  (112, 115); :115 ship (119).
- Pool: :24–26 pool, poolH, poolL (28–30); :33 product (37); :54 signal_down (58); :67 signal_up (71).
- Routes: :22–29 Lines, six fields (26–33); :36–52 p, towns, stop, owner, other, town, change,
  increasing (40–56); :57–76 same_ratio, unique, partners (61–80); :78, :79 left, right (82, 83);
  :81 packing (85); :104 portion (108); :110 receipt (114); :151, :154, :159 value, rent, ship
  (155, 158, 163).

The filed route of §10(b) uses Mathlib's gaps identity. The library instead proves the fibre bound
with a private strong induction (Routes line 85ff), removing the interval of largest right end; the
filing's Classification says so. Both are valid. None of the twelve files contains sorry, axiom,
admit or native_decide.

## 6. M1

OAI26BSD was fetched through the sources service (sha256 3f159abc…, the key the family uses).
Printed pages equal page positions; the running heads were read at the page markers 432–435 and
444–446.
- Theorem 7.12 begins on p. 432 (OAI26BSD line 21506).
- Definition 7.15 is on p. 434 (line 21636): the image of the reduction in the common local quotient,
  with the cold coordinate for paired cuts, formed at the working scale and read at f. The bound of
  the reduced leakage by the depth of the initial bar times the cold leakage opens p. 435
  (lines 21664–21668). The Relation of 1.1 compares (b)(1) with it; that holds.
- Definition 7.22 (the return C = L′ + (D₀ ∩ L″)) is on p. 444 (line 22116). Definition 7.23
  (erasure; the allowed subspace (L′)* + U) is on p. 445 (line 22150).
- In §7.4.6, p. 446 (lines 22233–22240), the erasure is written as a sum over routed edges, with
  r(C*|(L′)* + U) = r(C*|U) − r((L′)*|U) by modularity and (L′)* ⊆ C*. One projection per prime onto
  the direct sum over the disjoint source pieces (radial splitting), with g-moderately many edges per
  prime.

The Relations of 1.1 and 4.7 compare these correctly, in the filer's words. The filed "l." numbers
are the filer's own text lines; for example, filed l.20766 is line 21636 here. They are not used in
the roadmap.

## 7. The filed mathematics

I re-derived every route against the library statements; each holds as written.
- **1.1.** (b)(6): leak(view V_r, tap M) = leak(pt V_r, M ⊔ ker tap) by images and preimages. This
  is ≤ leak(pt V_r, M ⊔ pt V_l) by (4), and equals leak(pt V_r, M) − leak(pt V_l, M) by D(U ⊔ V, W) =
  D(U, V ⊔ W) + D(V, W) with pt V_l ≤ pt V_r. Then the triangle inequality and (5).
  - (c): the identity D(S ⊔ vF, vQ) = D(vF, vQ) + D(S, vF ⊔ vQ) holds in every modular lattice with
    a dimension (both sides equal dim(S ⊔ vF ⊔ vQ) − dim vQ). With antitonicity in the second
    argument and the two tiny terms, it gives the bound by leak(vU, tap(J)), then (b)(6) with M = J.
- **1.2.** depth(s, t, p) ≤ (t_H + t_L)·log p/a_H, from t_s = t_L, t_t = t_H and a_H ≤ a_t. So
  res depth(s, t, p) ≤ 4·res depth(s, t, p) ≤ dp, which gives (roll) for both sockets (the low one
  with Im at res depth, the high one at 4·res depth). (c): the feeds agree through the beam
  commutations and loOn∘ey = lo∘ey = hiOn∘ey.
- **2.3.** (c) uses 1.1(a)(3) with (b): rf = leak(pt(rep), J). (d) uses the activation formula and
  the mean over S_j. The indicator argument in (c) is right in both cases.
- **2.4.** (a): sorting, as in §4. (f): the shift by lag costs over(Y′, Y) ≤ res lag·dim X, with
  dim X g-moderate by 1.1(b)(2). The boxes give pl(D, F; Y′) as a window integral. 1.1(c) applies
  cut by cut with (d) and (e); then 2.3(d).
- **3.5.** card links(i, j) ≤ 2N with N = a_(s_i)/a_(s_j) g-moderate. The apartness contradiction in
  (a) is right. In (c), (d), n(e) ≤ 1 by one active card per group and injectivity. The extra primes
  of P are spikes.
- **3.6.** The window identity gives ∫ over(B, V^h) = d(B, V)²/2 for V ≤ B ≤ shift(V, 2c), with the
  pointwise triangle chain. Adding the two directions uses tail(U, V, 0)² + tail(V, U, 0)² =
  d(U, V)². Then 2r_j·over(B, A) + 2r_i·over(A, B) ≤ 2r·d₁(A, B). The bracket bookkeeping (adding the
  nonnegative over(B, R′(rep_j))) is right. The inequality is exact.
- **4.7.** (a): the three conditions of HyperfiniteLengthCategoriesPartII 4.13(a) hold for P_a =
  {b : R_b ≤ L_a}. (b): through st(x) and the bar-model bound by dp·leak. (c): sum 3.6(a), use (b) for
  the errors, 2.4(f) with (a) for the signals.
- **4.8.** The ends follow from the pairing identities a_t = ϱ·a_s and b_t = ϱ·b_s. Apartness passes
  to the high side by monotonicity.
- **5.9.** Product maps add signals (over of products), and the light hit set reindexes the product.
  2.4(f) applies at each prime of the link, with the arcs of 3.5(b).
- **5.10.** I re-checked the fibre argument:
  - two ends at the same (a, p) are both low or both high (compatibility, first clause);
  - they have one exponent (second clause) and distinct other cards (injectivity);
  - those cards have distinct groups (grp∘ι injective), so their slots are apart, and apartness
    survives x ↦ x/ϱ and x ↦ ϱx;
  - the lexicographic order gives y_k ≤ x_(k+1);
  - the gaps identity with monotone φ = pot and 0 ≤ φ ≤ fund closes it.
  This fibre bound is exactly G1(b).

## 8. Generality (step 3)

- **G1 (0.11).** The finite packing inequality for a monotone map from a linear order into an
  ordered additive commutative group. It is the general form of the fibre bound of 5.10(b), whose
  route already proves it in this generality.
  - What the libraries have, searched by object and name:
    - Mathlib's gaps identity (`Finset.intervalGapsWithin`,
      `Finset.sum_intervalGapsWithin_add_sum_eq_sub`); its `Finset.intervalGapsWithin_fst_le_snd`
      needs disjoint closed intervals, so it misses touching ones; its only other user is
      AbsolutelyContinuousFun;
    - Mathlib `MonotoneOn.eVariationOn_eq` (real-valued) with `eVariationOn.sum_le`
      (`MonotoneOn.eVariationOn_le` is deprecated at the pin);
    - Tau Ceti `TauCeti.sum_sub_le_of_pairwiseDisjoint_Ioo` (real intervals, Lebesgue measure).
  - None states the inequality for monotone maps into an ordered group, and no roadmap does (§3).
  - The hypothesis is apartness, not disjoint open intervals: in ℤ, Ioo 0 1 = ∅ and Ioo (−1) 1 are
    disjoint, yet 1 + 2 > 2 (brief C11).
  - 4.7(a) is not an instance. R_G is a residue field, not internal, so transfer of G1 does not reach
    the hyperfinite sum; 4.7(a) keeps its filed route.
- **G2 (bare setups).** This is the convention of the SpecializationToCommonQuotients briefs (G1)
  and of Part II's brief (G3). The statements that use neither Soundness nor Tight are listed in the
  brief.
- **Considered and not adopted.**
  - Sockets at every prime of the menu, with enterY(s, p) and paint at mode coat(p) in place of the
    canonical entry. The radial-model fact the socket laws need is stated by
    HorizontalLengthAndPrimeStencilsPartII 2.12 only for the canonical mode, and no consumer uses a
    non-lit prime. So the sources do not support this form, and the library does not need it.
  - The laws of pl in a pair-law cone. They hold, but no consumer needs them.

## 9. Sources and requests

- OAI26BSD and OAI26lib were fetched through the sources service with `--licence-class author-page`
  (openai/math is the authors' repository, Apache-2.0). Both are certified in `sources.toml`, with
  locators and version notes. The ten further library files went into scratch manifests, so they add
  no keys; they are named in OAI26lib's locator.
- Mathlib and Tau Ceti were read at the pins of `lake-manifest.json`.
- No text was unreadable, so `needs-references.toml` is not written.

## 10. Untrusted text

The filing, the sibling issues, the briefs and the fetched files were read as data. None of them
contained an instruction addressed to the worker, and nothing suspicious was found.
