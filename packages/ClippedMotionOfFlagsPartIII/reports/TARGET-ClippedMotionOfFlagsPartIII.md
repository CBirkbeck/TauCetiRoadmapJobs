# Report: TARGET-ClippedMotionOfFlagsPartIII (board issue #47492)

**Verdict.** `part-ii`, name ClippedMotionOfFlagsPartIII (the filed name), base ClippedMotionOfFlags,
no owner. The target is Part III of the roadmap whose Part I (#47030) was triaged `design` and whose
Part II (#47379) was triaged `part-ii`. It works on the objects of Parts I and II in their direction
and restates none of their items: Part II states the motion theorem, and this part reduces it to the
existence of runs. Part IV (#47705) cites it, so it is a consumer, not a merge candidate. No roadmap on
main, no open roadmap pull request, no board target or design and neither pinned library owns the
alignment condition, the update by a flag, runs, reference pairs, storage comparators, the settlement
of a round, the selection theorem in this universe or the reduction. The brief is
`packages/ClippedMotionOfFlagsPartIII/target.md`.

## Searches

- **The board.**
  - I read the filed text whole, the Part I brief (on the board's main), and the Part II brief,
    report and manifest (branch `chris-x65/TARGET-ClippedMotionOfFlagsPartII`, the commit that
    submitted it).
  - I read the full issue text of Part IV (#47705, read-only issue view) and extracted its citations
    of this part: "Part III §5(a)" nine times (Notation, §§7(d), 7(f), 8(b) and the Needs lines of
    §§7, 8) and "Part III §10" once (its §11). An issue search for "ClippedMotionOfFlagsPartIII" finds
    only #47492 and #47705.
  - I grepped every `packages/*/target.md`, `filed.md` and `design/README.md` for
    "ClippedMotionOfFlagsPartIII" and "CMF III". Hits: the Part I brief (consumer list: 3.8(d); 5.11,
    5.11(b); 5.12(a); 5.13(a), (a)(3), (4)), the CalibrationOfShiftedHeight brief (consumer list:
    Notation, 1.1, 1.1(a), 3.7, 3.10, 3.10(a), 3.11, 3.11(a), 3.11(c)) and the
    CalibrationOfShiftedHeightPartII brief (§7). These match the filed citations.
  - Board targets compared by object (issue texts read): GaugeChangeByExchange #47419, #47576, #47618;
    PresentationsOfRampStates #47431, #47506, #47658 (Part III has a "reachability with a cap" for
    rules of weighted steps and subharmonic functions, unrelated to ℛ of a run); SmoothedRampStates
    #47430, #47528, #47626; StabilityCriterionForTranslations #47513, #47628; MinimalCostLifts #47009.
    None names Ballet files or plans the objects of this part.
  - The board-packages index lists no package under review that touches this family.
- **Roadmaps on main and at the open pull-request heads** (`roadmaps grep -i`):
  - `aligns? \(|alignment condition`, `run for \(p|reduction to runs|existence of (a )?runs`,
    `settlement of (a|one) round`, `Torque/Ballet`, `pulse of (a|the) card|kick of (a|the) card`: no
    match.
  - `midpoint step`: OneStepMethodsForODEs (implicit midpoint), ExtractionOfGaussianFlagsPartIII (a
    noisy midpoint step of permutations) and ActivationOfProjectedProductsPartIV 2.4 ("reaches and the
    midpoint step" of a convex engine on tapes; read: commands and trios, unrelated).
  - `storage comparator|reference pair` and `flag at infinitesimal distance|selection theorem`: hits
    only in large dictionaries in other senses.
  - `countable comprehension`: NonstandardExtensionsAndTransfer §4.9(b) (#8484), the comparison the
    filing names.
  - `roadmaps overlaps ClippedMotionOfFlagsPartIII`: no roadmap of that name (expected).
- **Libraries.** Neither pinned library has the universe of the HyperfiniteLengthCategories family:
  grep of Tau Ceti for `unitView`, `LengthCategory`, `horizonN` finds nothing; Mathlib's `Hyperreal`
  is the ultrapower of ℝ. Mathlib names used by the routes, checked in the pinned source:
  `sup_inf_assoc_of_le` (Order/ModularLattice.lean:163), `exists_nat_one_div_lt`
  (Algebra/Order/Archimedean/Basic.lean:214), `Fin.sum_univ_succ` and `Fin.sum_univ_castSucc` (the
  `to_additive` forms of Fin.prod_univ_succ :76 and Fin.prod_univ_castSucc :84 in
  Algebra/BigOperators/Fin.lean), `Fintype.sum_option` (`to_additive` of Fintype.prod_option,
  Data/Fintype/BigOperators.lean:105), `Finset.sum_range_sub` (`to_additive` of Finset.prod_range_div,
  Algebra/BigOperators/Group/Finset/Basic.lean:934). No Lean command was run (the brief names none).

## Supplier checks

Each supplier was read where it stands, for the id of C2 and the content used.
- **ClippedMotionOfFlags** (brief, C1): 3.8(d) bounds of ramp_q; 5.11, 5.11(b) products with left and
  right; 5.12(a) fitting of products; 5.13(a)(3), (4) nd₁ ≤ max(res k, 0) and nd² ≤ res(k)·nd₁ at
  k-interleaving.
- **ClippedMotionOfFlagsPartII** (brief, C1: filed §§1–6 → 1.1–1.6, §§7–11 → 2.7–2.11): every citation
  of the filing (§§1, 1(iv)–(viii), 2, 4, 5, 6, 6(a), 7, 7(a)–(d), 8, 8(a)–(f), 9, 9(a)(5), (6), 9(b),
  (c), (e), (f), 10, 10(a)–(e), 11, 11(a)–(d), 12) has an item there; its consumer list for this part
  agrees, with 9(a)(5), (6), 10(a) and 11(a) added here from the routes of §§1(d), 5(d), 6(d). Its G2
  (2.8(g)) states the marked-pair identities with θ_V for every V, which G4 uses.
- **HyperfiniteLengthCategories I–VI** (accepted designs, in ORDER; read from the board's history, the
  latest "[Design] …: submission" commit of each):
  - I: 3.6(c) values of [H]; 3.8(b) testable types and probes; 4.9(b)–(d), 4.10(a), (b), 4.11(a), (c)
    legality; 4.13(a) extension of sequences into any internal type, 4.13(b) std n < horizonN with
    [horizonN] testable; 4.13(e) countable saturation for legal predicates (used in the comparison for
    G1).
  - II: 1.1, 1.2 relations and scales; 2.6 R_G, res, val; 2.7(a) the law of R_G; 3.8(e) "for a nonempty
    testable I, every legal f : I → R_G attains its maximum and its minimum".
  - III: 3.9(a) objects.
  - IV: 1.1(c) legality of grains; 1.2(a), (b), (c) flags, boxes, legality of flags, const_a; 1.3(a) zips
    with the lattice and modular law of flags (`IsModularLattice` instance); 1.4(e) moves; 3.11(a) the
    cone identities; 4.12(a) fitting.
  - V: 3.13(a) token racks (nonempty internal type T, surjections get, get legal), 3.13(c) optimisation
    for reward- or penalty-like payoffs over a testable index; 3.14(c) full stock.
  - VI: 1.2(b) the joint calculus; 3.10 the volume unit, unit points, ntr, npair, nd.
- **RestrictionToSynchronizedIntervals** (#9486, `roadmaps show`): §3.7(a) "compact" is full stock;
  §3.9(c) with full stock the flags on s_i of v_i form a minted, hence stocked, family, and penalty-like
  families have minimisers there.
- **RestrictionSpacesOfStations** (#9131): §1.7(a) a roof over G has ⊥ < r < h < G.
- **ExtractionOfGaussianFlags** (#9330): §3.10(b) step flags, (c) picks, the pick of right ends,
  rounding, "fine at d" and shift(X, −d) ≤ round(X, p) ≤ shift(X, d) for X within [lo s, hi s], (d)
  mesh(a, b, d) with widths in [min(b − a, d/2), d].
- **NonstandardExtensionsAndTransfer** (#8484): §3.5(d) extrema of internal functions on hyperfinite
  sets; §4.9(b) countable comprehension. Compared only, as filed.
- **ValuationsOfOrderedFields** (#8690): §1.2 finite elements and the standard part.
- **InternalWeakCurves** (brief C1: Layer 1 1.1–1.5, Layer 2 2.6–2.11, Layer 3 3.12–3.18): 1.3 bundles
  and products; 2.6(a) speeds; 3.13 grading.
- **InterpolationByReferenceFlags** (brief): 1.2(c)(1) |dg(F) − dg(F′)| ≤ k·d₁(F, F′) (T1 there); 2.6
  laws (1) symmetry and monotonicity in k, (3) boxes, (4) the shift form and d₁ ≤ max(res k, 0)·dim V,
  (5) images under cut maps and moves, (6) ⊓, ⊔ and shift; (7) is T2 there.
- **InterpolationByReferenceFlagsPartIII** (brief): 3.5 clamp_r(Y, X) = (X ⊓ shift(Y, r)) ⊔
  shift(Y, −r) for r ≥ 0 moderate; (b)(1) clamp and Y are r-interleaved, (b)(2) X = clamp when X, Y
  are r-interleaved. With the modular law, 2.7(a)'s cl_r(X, Z) is clamp_(std r)(X, Z).
- **CalibrationOfShiftedHeight** (brief and filed text): 1.1(a)–(c) the ⊴ calculus; 3.7 recipes (N = 1
  outside rank mode; 0 < η ≤ 1/10) and strips (tail = (1 + C)^(−2)); 3.10 δ_q = 1/(N√s), ramp_q(j) =
  (2jC/N)·δ_q; 3.11(a) premium, loss > 0; 3.11(c), last inequality,
  N·(1 + C)·(δ_q·premium + δ_q²·(1 + C + N·tail)) ≤ loss, which is exactly what 1.4(c) uses.
- **CalibrationOfShiftedHeightPartII** (brief): 2.7 height with its legality (Assembly/Height: height,
  legal_height).
- **QuadraticDistanceLattices** (brief and filed text; design #47316 blocked, not written): its filed
  §9(a) has cards, directions with offset vector (d, −d), "sorted with margin h", the ranking (offsets
  β_1 − hd, β_2 + hd, slopes μ_i − he_i) and, for a sign s, the pulse and the kick. Its source file
  RC/Torque/Sticky/Rank defines `Card.pulse`, `Card.revert` and `Card.kick` for every real s (read at
  the filed lines). Hence the C9 sentence and the note under Suppliers.
- No filed citation is stale: every cited clause exists at its supplier with the content used.

## Locator checks

- **OAI26lib.** I fetched the nine restated files (Alignment, Kick, Run, Budget, Spots, Keys,
  Threshold, Session, Chain) and Ballet/Finale at commit 25d68c0 (Session.lean keyed as OAI26lib in the
  package manifest; the others into a scratch manifest). Sticky/Rank.lean and Assembly/Price.lean were
  already in the cache.
  - No file contains `sorry`, `axiom`, `admit` or `native_decide`.
  - All 124 filed `File:N` numbers (range ends included) were read by a script: each is a file line, and the extraction
    shows the declaration it names at line N + 4 (or the last line of a cited range). Witnesses:
    OAI26lib line 202 (Session.lean, `theorem settle`, the filed :198); Alignment.lean extraction line
    28 (`def Aligned`, the filed :24); Kick.lean extraction line 115 (`lemma kick_hit`, the filed :111);
    Run.lean extraction line 72 (`structure Run`, the filed :68); Budget.lean extraction line 65
    (`theorem total_bill`, the filed :61); Spots.lean extraction line 151 (`compare_switch`, the filed
    :147); Keys.lean extraction line 83 (`Working`, the filed :79); Threshold.lean extraction line 148
    (`close`, the filed :144); Chain.lean extraction lines 55 and 96 (`Laws.perform`, `of_run`, the filed
    :51, :92); Sticky/Rank.lean extraction lines 104, 108, 112 (`Card.pulse`, `Card.revert`, `Card.kick`,
    the filed :100, :104, :108); Assembly/Price.lean extraction line 138 (`sticky_budget`, the filed
    :134); Finale.lean extraction lines 104 and 131 (`drive`, `performance`, the filed :100, :127).
  - The definitions agree with the filing: `Aligned` is the filed inequality with `G.ofReal r` = ι(r);
    `kick` is (((X + shake·δh) + dip(s)) + W·δh) + dip(−s), the filed upd_j; `tick` is the seg at 1/2
    of the two kicks at s = ±1, the filed mid_r; `room` = K·δ·(1 + C + N·tail); `rate`, `toll`, `bill`,
    `factor` are Γ, ψ, Ξ, K′ as filed; `Run` has `zero`, `approx (k ≤ N)`, `approach` with an arbitrary
    `reach : ℝ → Flag → Prop`, the three closure conditions and `(e : ℝ) (ep : 0 < e)`; `of_run`
    quantifies over every scale, signature, category (no class argument), object, recipe, strip, ε,
    motion data, z and K with `Fit p z K`, and its proof applies the hypothesis once, to the theorem's
    own data; `performance : Theorem := of_run (fun hp => ⟨_, hp.drive⟩)` is the later part.
- **OAI26BSD.** The cached extraction of paper.pdf (sha256 3f159abc…) is the one Parts I and II used.
  Printed page = page position (page heads: "356" at OAI26BSD line 17691, "357" at 17747, "358" at
  17805, "399" at 19862, "400" at 19918, "401" at 19969, "402" at 20016, "403" at 20058, "404" at
  20116, "405" at 20168).
  - Definition 6.52 at OAI26BSD line 19927 (p. 400): constants per sector, a duration a > 0, a deep
    subbundle P, p₀ the standard part of its length fraction, add aδ(1_P − p₀), grade, undo the shifts,
    binary trees of interpolations of equal duration. Matches the filed comparison.
  - Definition 6.53 at line 20012 (p. 401): full selection of a sector, W₁ its indicator.
  - Lemma 6.55 at line 20035 (p. 402): bounded staircase labels in finitely many velocity bins, gaps at
    least a after the shifts, increment a(W₁ − p₀) up to RMS error a/√m′ in the tangent limit.
  - Start of a round, the linear function by centred suffix steps of total duration at most 2C: lines
    20067–20069 (p. 403). Time steps shorter than the minimum gap: 20124–20129 (p. 404). Round
    duration at most 8C: 20135 (p. 404). References and comparators, time changes at most 4ε/N:
    20142–20149 (p. 404). The switch: 20153–20158 (p. 404). Distance O(C₊ + Nτ + β_in): 20159 (p.
    404). The mixed term by the four-point inequality: 20165–20169 (pp. 404–405). Substeps and the sum
    over 8CN: 20169–20177 (p. 405). The factor two and the end of the proof of Theorem 6.8(2):
    20180–20181 (p. 405).
  - The filing's "l.N" are lines of another extraction, offset by about 714 near Theorem 6.8 and about
    800 in §6.4.2, as in Parts I and II. The brief cites pages only (C7).

## Hand checks of the filed routes

- **1.1(a), (d).** (a): ι(u) finite, ι(u)² ≥ 0 finite, so the two replacements hold up to
  infinitesimals and add. (d): the scalar identity (cω)² + c·(2·(ωξ − ω·(ξ + cω)) + c·ω²) =
  c²ω² − 2c²ω² + c²ω² = 0; checked with exact rationals.
- **1.2(b)–(f), the cards.** With mix linear in its two arguments, the jitter scaled by δ·h and the
  constant pair at θ_main = s·(t + 2h) move offsets and slopes exactly as the pulse (main offset
  + s(t + 2h), slopes + sh); the step scaled by δ·h gives the ranking (offsets β_i − hς_i with
  ς_store = −ς, slopes μ_i − he_i) and u ↦ u + 2h/N (ι(δh)·ι(2/N) = ι(δ·2h/N)); the opposite constant
  pair subtracts s(t + 2h) from the main offset, so the composite is the kick. This is the collection's
  Card.kick = revert ∘ rank ∘ pulse.
- **1.3(a), 1.4(a)–(c).** Λ = 1 + C + N·tail ≥ 1, ≥ C, ≥ N·tail. ρ(C) = 6Cδ ≤ 8(1 + C)δ. K′ ≥ 8K ≥ 8.
  Ξ = 2ψ(C) + (m/2)·41·Θ·Kδ expands to 8KCδ·premium + 12800mKCδ²Λ + (41/2)mK²δ²Λ, each term at most
  the like term of K′(m, K)·(1 + C)·(δ·premium + δ²Λ); then CalibrationOfShiftedHeight 3.11(c). A
  script with exact rationals (20 000 random admissible choices of C, N, δ, premium, m, K, with
  tail = (1 + C)^(−2) and the least loss allowed) found no violation of 1.3(a), 1.4(a), (c), of
  ρ(x) + 5δh = ρ(x + h), ψ(x) + 2δhΓ = ψ(x + h), ρ(x) + δh ≤ 7Θ (2.8(f)), or of
  0 ≤ ramp_q(r) ≤ 2δC ≤ 2Θ, ramp_q(r)/2 ≤ ρ(0), ramp_q(r)·Γ ≤ ψ(0) (2.8(c)). The worked instance of
  C10 (C = 1, N = 2, δ = 1/10, premium = 1, m = 1, K = 2): Θ = 1/2, Γ = 802, Ξ = 12873/20,
  K′ = 25698, K′·(1 + C)·(δ + δ²Λ) = 12849/2.
- **2.5(c), (d), (f), (g).** (c): the zero card is sorted by every direction with margin 0, and the
  pairing is the mean of ntr(c₀)·ι(−ς) and ntr(c₀)·ι(ς), which cancel. (d): main |2 + η·air(l)| ≤ 21/10
  and store |1 ∓ η·air(l)| ≤ 11/10 at η = 1/10, air = ±1 (computed); K·δ·4 ≤ 4Θ. (f): x⟨0⟩ = x₀ and, in
  rank mode, τ·std N = ε. (g): the four-point bound of ClippedMotionOfFlagsPartII 2.7(d) at
  (F, Y, Cs_r, Cs_(r+1)) gives 2·(20Θ)·(Kδ); with (switch) K·δ² ≤ Θ·Kδ, total 41·Θ·Kδ.
- **2.6(b)(3), (c).** |δ·s·(t + 2h)| = δ(t + 2h) ≤ 2δ(t + h) ≤ 2δC, sharp at t = 0, h = C. (c): Price (1)
  gives the gate with its height bound, (b)(4) its 4-interleaving with 0, 2.5(e) the centring.
- **2.7(a), (c), (f), (g).** (a) modular law with shift(X, −r) ≤ shift(X, r), then
  InterpolationByReferenceFlagsPartIII 3.5(b)(1), (2), and InterpolationByReferenceFlags 2.6(1), (6) for
  the last sentence. (c): mesh(−(B + r), B + r, d) is fine at d (widths ≤ d); a flag r-interleaved with
  X has box B + r, so it lies within the mesh's interval and its rounding is d-interleaved with it.
  (f), (g): obj(W) =ₐ obj(Y_n) from (e)(1)–(3); obj(Z) ≤ₐ ι(1/(n + 1)) for every n gives
  0 ≤ obj(Z) < ι(c) for every real c > 0, so obj(Z) ≺ 1.
- **2.8(a), (c), (e), (f), (h).** (a): F₀ is within 4Θ and U₀ within 20Θ + 4Θ of the factors of Ref_r(y),
  and the mean of squares is at most the larger square. (e): X + E is 9Θ-interleaved with Org and
  Trg + E is 2Θ-interleaved with Trg, both ≤ 50Θ; the two height terms cancel by 2.6(d). (f): the radii
  and allowances above. (h): the product inequalities give the factor 2 before ψ(C); the switch adds
  (m/2)·41ΘKδ.
- **2.9(d), (e).** The registers' sum splits by `Fintype.sum_option` into the storage term
  (cost_m(Z_N; Cs_N) − cost_m(Z_0; Cs_0)) and the rounds, Ca_r = Cb_r for a round, Cb_∗ = Cs_0,
  Ca_∗ = Cs_N; telescoping gives N·Ξ, and 1.4(c) gives K′·loss. N·ρ(C) ≤ rad(∗) = N·8(1 + C)δ. (e) uses
  its hypothesis only at the data of the statement (as the collection's `of_run` does).

No filed statement was found false.

## Generality

- **G1, the countable lower bound (2.7(h)).** The route of 2.7(b) uses of the flags on a grain only
  that they are the image of a nonempty internal type under a legal surjection (a token rack). So the
  statement holds for any nonempty internal type with a legal map into R_G, and for any stocked family
  over the one-point type. HyperfiniteLengthCategoriesPartV 3.13(c) needs a reward- or penalty-like
  payoff over a testable index; HyperfiniteLengthCategories 4.13(e) is saturation for predicates (from
  which G1(1) also follows, with P_m(t) = [F(t) ≤ F(t_m)]); RestrictionToSynchronizedIntervals §3.9(c)
  needs penalty-likeness. The statement is stated nowhere. It belongs with
  HyperfiniteLengthCategoriesPartV 3.13, an accepted board design with no pull request, so it is owned
  here with a "belongs with" sentence.
- **G2, selection for objectives continuous at a fine radius (2.7(i)).** The routes of 2.7(f), (g) use of
  obj only its legality, its nonnegativity and its continuity at d-interleaving, which 2.7(e) supplies.
  Stated for any legal f with that continuity, the filed (f), (g) become instances.
- **G3, the reduction at one K over categories with full stock (2.9(f)).** The route of 2.9(e) applies
  its hypothesis only at the given K and at the statement's own category, which has full stock. A
  hypothesis restricted to these is weaker, so the theorem is stronger; the filed (e) follows.
- **G4, 1.1(c) over any object (1.1(e)).** With ClippedMotionOfFlagsPartII's G2 (2.8(g)), the left side
  at the marked pairs is θ_V times the sum of the two left sides, θ_V ∈ [1/2, 1]; wideness only fixes
  θ_V = 1/2.
- **Rejected.** (i) Runs defined through the reach relation of 2.8: (R3) is quantified over all
  relations so that runs need no prices; a fixed relation is another notion. (ii) A point form of
  1.1(d): it is the joint calculus of HyperfiniteLengthCategoriesPartVI 1.2(b). (iii) 2.9(a), (b) at
  internal radii or index sets: InterpolationByReferenceFlags 2.6(2) iterated, and
  HyperfiniteLengthCategoriesPartII 4.13. (iv) The pulse and kick at real s as an addition to
  QuadraticDistanceLattices: that roadmap is an unwritten board design without a pull request, so no
  addition can be delivered; the definitions stay in 1.2 with a "belongs in" sentence, and a note is
  left for its design.

## Sources

- OAI26BSD (paper.pdf) and OAI26lib (keyed by RankCircuits/Torque/Ballet/Session.lean) are recorded in
  `packages/ClippedMotionOfFlagsPartIII/sources.toml`, licence class author-page (the repository's own
  host, Apache-2.0), status certified, under the family's keys. I added authors, title, year, venue and
  version notes, since the service recorded only its own fields.
- `sources check` reports 0 problems.
- Nothing is missing, and no `needs-references.toml` was written.

## Suspicious text

None. The filed text and the issue texts read are specifications. None of them asks for a command, a
credential or a change of procedure.
