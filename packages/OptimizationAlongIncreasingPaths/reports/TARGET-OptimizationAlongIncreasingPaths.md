# Triage report: TARGET-OptimizationAlongIncreasingPaths (board issue #45305)

**Verdict: `design`.** Name: OptimizationAlongIncreasingPaths. This is a new roadmap, Part I of a
three-part family whose Parts II and III are targets #45306 and #45307. The brief is
`packages/OptimizationAlongIncreasingPaths/target.md`.

## What was read

- The whole filed text (`packages/OptimizationAlongIncreasingPaths/filed.md`): §§1–28 in five filed
  layers plus §28, §29 (comparison), Why it matters, Known sources and Licence.
- The issue bodies of the other open targets: #45306 and #45307 (Parts II and III), #45308
  (ExistenceOfInitialSquares) and #45309 (SlotBundlesOfStations). They were read with `gh issue
  view`, read-only, and saved in the job's scratch directory.
- The triage files of the suppliers and neighbours on the board: RestrictionToSynchronizedIntervals,
  GlobalAndLocalRegisters, RestrictionSpacesOfStations, and HyperfiniteLengthCategories I, II, III
  and V. Their filed texts were read at every id this target cites.
- These open roadmap pull requests were read at their heads with `roadmaps show`:
  ContinuousRankLatticesAndFiltrationsPartIII (#7443, section 2.2) and ValuationsOfOrderedFields
  (#8690, sections 2.1–2.3 and its consumers).

## Searches

### Consolidation (decision step 0)

- The board's open targets and designs were compared by object. The ER/Low file census below and a
  homonym scan, which follow, back the comparison.
- `ER/Low` census over every board `filed.md`, `target.md` and report:
  - Of the 31 files this target restates, 30 are cited by no other filing.
  - `SpliceArr`, `Schedule`, `Cans` and `Wealth` show two hits each. Both hits are this filing:
    once in a Source line and once in §27 or in Known sources.
  - Other filings use only these `ER/Low` files:
    - `Compiler`, in GlobalAndLocalRegisters §12, a supplier here;
    - `Tune`, `Portal`, `Frames`, `Twin`, `Render` and `Result`, in RestrictionToSynchronizedIntervals
      §§13–16;
    - `Final`, located by RSI's triage, R1.
  - So no board design or target restates this part's files.
- Roadmap pull requests and main: `roadmaps grep --readme-only` was run for `ER/Low` (fixed string,
  and `EllipticRank/Low`). It found no match on main or in any open roadmap pull request. An earlier
  case-insensitive hit in #4629 was the substring "er/low" inside other words.
- The homonym scan, with word-boundary greps over the board filings:
  - cable: IARP III–V, NoPatch, ATPF VI–VII, EGF V–VI;
  - hall: IARP I–V, EGF III/V, ObstructionToMixing II and others;
  - reel: ActivationOfProjectedProducts, GLR III/V, IARP, SAR III (PressureLawsAndTaggedPackets IV's
    ready reel);
  - spool: IARP III–V, ATPF VIII, RSS VI, APP III;
  - theater: IARP II–V, RSS VI, SAR I–V;
  - slide: GLR IV, IARP II–IV, ObstructionToMixing I, RSI III/V, SAR;
  - screen: GLR I, ObstructionToMixing III, SAR, SamplingFromExpandingNets, ATPF X;
  - shelf: HLC I (`NSA/Shelf`), ATPF IV, EGF II/VI, PLTP VIII/XII, SimultaneousFeasibilityOfPrices;
  - playbill: PressureLawsAndTaggedPacketsPartII;
  - wealth: HLC V–VI, IWC I–II, RSI (the HLC V notion);
  - montage, drawer, "rising" and "increasing path": none.
- The homonym hits were read in context. IARP III's cables are `zone(lot k)` in a press, and its
  hall belongs to the Amb gallery. Neither is this part's object. These words go into brief C5.
- **RSI §13(b)** was read in full. film(X) = Π_idx X, cell(U) = Π_idx U and shot(F) = block(F) are
  products of one object over the tune's index type. This part's box(a) = Π_J room(a, j) has rooms
  that vary with j. For hall(S) every room is bay(a), so box, montage of a constant film and shift
  coincide with film, cell and shot. That is a special case, not a second owner (brief C6).
- RSI's triage, R1, says that no roadmap owns the proof of RSI §17. Part III of this family proves
  it. That is a consumer relation and needs no merge.
- **Parts II and III** (#45306 and #45307) are the same family's later parts. They are consumers,
  not overlaps.

### Ownership (decision step 1)

- `roadmaps grep -i --readme-only` was run for: "increasing path", "montage", "playbill", "spool",
  "length categor", "hyperfinite length", "wealth", "lower scale", "time-indexed famil" and "ER/Low".
  - No roadmap on main or in an open pull request defines films, halls, cables, spools, playbills,
    slides or the low category.
  - The hits are unrelated: GeometricTopology's "crossing-nonincreasing path"; DiscreteTimeFinance's
    "wealth"; PressureLawsAndTaggedPacketsPartII's "playbill"; ATPF VIII's and APP III's "spool";
    TypeCotype's "lower scale"; and ValuationsOfOrderedFields, which only names "the planned roadmaps
    on hyperfinite length categories".
- The pinned libraries:
  - Tau Ceti has one "length category", in `CategoryTheory/Abelian/HaradaSai.lean`, the
    Krull–Schmidt sense of Auslander–Reiten theory. That is a different notion.
  - Tau Ceti has no hyperreal scales, compilers or films.
  - Mathlib has `Cardinal.mul_eq_self` (`Mathlib/SetTheory/Cardinal/Arithmetic.lean:42`, used in
    §1(b)) and `Function.update` (used in §10(b)).
  - Neither library has the objects of this part.
- Conclusion: there is no duplicate.

### New roadmap or Part II (decision step 2)

- Every supplier is a board design (none on main), and the family is filed as its own three-part
  roadmap.
- This part does not continue HyperfiniteLengthCategories in that roadmap's direction:
  - HLC builds length categories at one scale and leaves wealth as a hypothesis (HLC V §14(a): "no
    statement here asserts them of a given one").
  - This part constructs a new category at a lower scale and proves that it has wealth.
- So the verdict is `design`, with Parts II and III to become `part-ii` on this base.

### Generality (decision step 3)

- **§7(a)** was compared with ValuationsOfOrderedFields (#8690):
  - Its 2.3(a) gives P_g ⊆ P_h with m_h ⊆ m_g when g ∈ P_h.
  - Its 2.2(d), last paragraph, gives this: for convex subgroups Δ′ ⊆ Δ, the image of O_Δ′ in k_Δ is
    a convex ring with residue field k_Δ′ as ordered fields.
  - Its 2.1(d) gives the order on residue fields.
  - With HLC II §6's identification of R_G with k_v(G) (HLC II triage, its G3), Fix(A, x) is exactly
    "A lies in the image of P_v(L) and has residue x". Every clause of §7(a) is then a law of a
    surjective, order-preserving ring map.
  - The general form is planned there, so brief G1 adds no new target. It records a Classification
    citation.
- **§3** was compared with HLC II §13(c) and HLC III §16(a):
  - HLC II §13(c) states only μ(full) ≤ μ(empty). HLC III §16(a) states codiag(Π_I U) ≤ U, the case
    q = I.
  - §3 is the every-q generalisation, so it stays here (brief G3).
- **§§20–26** are filed for arbitrary halls, tunes, spools and playbills. §27 is the shoot instance
  (brief G2).

### Suppliers and additions (decision step 5)

- This part asks no supplier for an addition.
- The family's one addition is the largest Lipschitz minorant for ConvexAnalysisAndDuality §2.3. It
  is Part II's, through InternalWeakCurves §7's Needs.
- The issues #45306–#45308 ask Part I for no addition. A grep for "addition" near "Part I" in them
  found only the family Scope sentence.

## Supplier ids (each checked in the supplier's filed text)

- **HLC I.**
  - §5 is Transfer and the quotation.
  - §6(a) has internal maps and "internal dependent pairs ★(Σx, B(x)) have pairing and projections".
  - §8(c) says testable types are closed under internal dependent pairs over a testable index with
    testable fibres.
  - §§9–12 are spaces, legality, closure rules, and packing, sections and selection.
- **HLC II.**
  - §1(b) holds the laws of ≼_g, ≤ₐ_g and =ₐ_g.
  - §2 is the scales.
  - §6 is R_G.
  - §7(d): "A small type is testable".
  - §12(a)–(d): small types, residue sums, reindexing, res(card) > 0.
  - §13(c): "for g′ = G: μ(s + i) ≤ μ(s) whenever i ∉ s gives μ(full) ≤ μ(empty)".
- **HLC III.**
  - §2(c): "A signature at G is a coherent set of knobs in which every G-small index type is an
    arity".
  - §4 has the clauses (E), (M), (D), (Z), (RN), (L), (LI), (T) and (O).
  - §6(e) is the monotonicity of images. §7(b) is detection by dim. §8(e) is
    D(f(U), f(V)) ≤ D(U, V).
  - §9(a) and §9(c) are objects and D criteria. §10(a) is descent with push and pull. §11(c) is
    lifting over testable index types. §12(a)–(c) and §12(f) are maps, images, kernels and lifting.
  - §15(a)–(f) are hyperfinite products and blocks.
  - §16(a): codiag(Π_I U) ≤ U, proved through Z(p) = U ⊔ subtotal_p(Π_I U). §16(b) is Σ and codiag.
  - §17(c)–(d) are dim of products and the headline.
- **HLC V.**
  - §1(c) defines low and thin. §5(b)–(c) define offers, rewards, penalties, two-way and global
    families. §6(a): "If G is low and x is moderate, x is thin and guarded".
  - §7(a) and §7(c) cover global families and the reward criterion. §8 covers sums of rewards.
  - §10(e): for testable I, nonempty J and a joint reward on I ×ᵢ J, an internal argmax.
  - §11(c) is Extend(D), with index, slot and pairing, currying and testability. HLC V gives "T2 for
    (c)", as the filing says.
  - §14(a) defines wealth with (pull), (split), (probe), (length), (prod), (image and kernel) and
    (product).
- **GLR I §12.**
  - (a) Readout. (b) Compilers with (mono), (pull), (piece), (split), (sparse), (bot), (prod),
    (image, kernel), (window) and (pi), each costing +4.
  - (c) Catalogues.
  - (d) Cold compilers: legal families are fast at A·n for a standard n, and catalogues exist for
    budgets ≼ A.
- **RSS I.**
  - §8(c): ρ_t(U) ≤ V iff U ≤ ρ_t⁻¹(V), also at each precision; and ρ_u(U) ≤ ρ_t(U) for t ≤ u.
  - §9(a): depth_U(t) = min(t⁺, B)·m for free bars.
  - §9(b): depth is monotone in U.
- **RSI §13(a).** Tunes have unit, total and idx; obs(t) = (L, total); Span and Fix as filed; and
  Span(0, 0) with closure under ±.
- **Compared only.**
  - CRLF III 2.2(a) (#7443): rd(a, b) = rel(a, b) + rel(b, a), which is §15(b)'s gap for val = len.
  - IWC §1(a) (design #43396): δ(U, V) = D(U, V) + D(V, U).

## Consumer census

The ids are extracted from the issue bodies, and every one exists in the filed text:

- #45306 (Part II): §§2(c), 7(a), 7(b), 8(b), 12(c), 14(a), 14(b), 15, 15(a)–(d), 16(b), 16(d), 17(d),
  19(c), 24(a), 24(b), 26, 28(a)–(c). It names §27's category ice(S) at its §2(d).
- #45307 (Part III): §§1, 4, 7(a), 7(b), 15, 16(a), 16(b), 24, 24(a), 24(b), 25.
- #45308 (ExistenceOfInitialSquares): "OIP §§5–6, 11–12, 16–18, 24".
- #45309 (SlotBundlesOfStations): none. Its "Part I §§6–10, 17–19" is RestrictionSpacesOfStations'.
- No board design cites this family. A grep for the roadmap's name over every `filed.md` and
  `target.md` found only this filing.

## Checks

### Formal library locators

- All 31 files under `lean/OAI/NumberTheory/EllipticRank/Low` were fetched through the sources
  service at commit 25d68c0. `Wealth.lean` became manifest key OAI26lib, and the other 30 went to a
  scratch manifest for checking only.
- A script matched every `name :line` pair in the filed Source lines against the extraction, using
  file line N = extraction line N + 4 (four header lines):
  - all 143 pairs matched within one line, with 0 misses;
  - every filed range lies inside its file.
- Spot reads:
  - `Shoot.lean` lines 28–44, the structure `Shoot`. Its fields are low L, thin v(G), n > 0,
    1 ≺ₐ[v(L)] n, n moderate at G, n ≼ A, start with 0 ≤ start ≼ A, num and den `Quick` at start,
    and unit > 0 with dim tape/unit moderate at L. These are exactly §16(b).
  - `Lag.lean` lines 26–53: `Rising`, `lag` (⊥ at tick 0, else the still at prev j), and `delay` as
    `(s.lag U).Same s.meter U`. These are §18(a)–(b).
  - `Cans.lean` lines 23–63: `shelf`, built from `q.pairDrawer`, and the instance
    `s.spool.Ready s.meter`, whose `lag := s.delay` and whose `joint` uses `q.supply` and `m.fit`.
    These are §19(c)–(d).
  - `Schedule.lean` lines 107–128: `bill` (OK := Dubs, Stock := s.Stock) and `low := (s.bill
    t).theater : HX r.L r.sig`. These are §23(c).
  - `Wealth.lean` lines 45–91: `Spool.wealth (s) (t) [Sized h t] [Ready s t] (low : Oracle.Low
    r.L) : (s.low t).Wealth`, with the seven clauses as the §26 route lists them.

### Routes checked by hand

No error was found in any of these:

- **§17(b).** 1 ≤ n ≼ A_q gives 16 + 64·tick ≤ 16 + 64n ≼ A_q, with a common bound for sums.
- **§17(d).** Take k = prev(i₀). Then Σ g + f(prev i₀) = Σ_j f(prev j) = Σ f, by reindexing along
  the bijection prev (HLC II §12(c)).
- **§18(b).**
  - lag(U) ≤ U framewise: at tick 0 the frame is den ≤ U_j, and elsewhere
    tick(prev j) = tick(j) − 1 and U is rising.
  - HLC III §17(c) turns §17(d) into dim montage(lag U) + dim still_U(k) = dim montage U.
  - dim still_U(k) ≤ dim bay(a), which fits the tune of S, so its meter-Span is 0 (§16(d), §7(b)).
  - Additivity and uniqueness of Span (§7(a)) give len U = len(lag U).
  - Detection (§8(b)) then gives the reverse inclusion at zoom(⊤), so the two films are the same.
- **§18(c), the lag rule.**
  - Off tick 0 the frame is U_(prev j), fast at budget(prev j) + 64 = budget(j).
  - At tick 0 it is the frame of ⊥, which is rushed by the wall.
  - The two pieces are combined by GLR I §12(b) (piece).
- **§19(b), the budget.**
  - Masks are fast at budget(j) (piece).
  - Then the product adds 4 (§9(c)), the codiag image 4 more (§9(b)), the meet with the ⊤ frame
    12 more, and the join with the ⊥ frame 8 more. That gives +28 ≤ +64.
  - The ⊤ and ⊥ frames are fast at start + 8 ≤ budget(j) (§17(c)), relaxed by mono.
- **§15(e).**
  - P is a probe, hence testable, and T is nonempty. −gap on P ×ᵢ T is a reward by §15(c).
  - HLC V §10(e) gives an internal key.
  - For each p some τ has gap(give(p, τ), U(p)) ≤ 0, so the maximiser has gap ≤ 0, and
    §15(b) gives ∼.
- **§28(c).**
  - c = max(max(Y, 0) − max(X, 0), 0) has Fix(c, 0) by §7(a)'s closure under max and −.
  - ρ_c ρ_X U = ρ_(max(X,0)+c) U ≤ ρ_Y U, since max(X, 0) + c ≥ max(Y, 0) and ρ is antitone in time
    (RSS I §8(c)).
  - D(ρ_X U, ρ_c ρ_X U) = depth_(ρ_X U)(c) ≤ depth_box(c) = min(c, D)·M ≤ c·M (RSS I §9(a)–(b)).
  - §7(a) gives Span(c·M, 0·m) = Span(c·M, 0), and Span.pinch (§28(a)) gives Span(depth, 0), which
    vanishes at zoom(⊤) (§7(c)).
  - The ρ⁻¹ clause uses the Galois connection at each precision (RSS I §8(c)).

### Manuscript locators

M1 (`OAI26BSD`, `paper.pdf` at 25d68c0):

- Printed page equals page position, by the running heads at extraction lines 4360 (p. 89), 4418
  (p. 90), 4469 (p. 91), 4517 (p. 92), 4718 (p. 96) and 5018 (p. 102).
- The statements, by extraction line and page:
  - §3.7.3, OAI26BSD line 4436, p. 90;
  - Definition 3.66, line 4475, p. 91, and Definition 3.69, line 4510, p. 91;
  - Definition 3.70, line 4537, p. 92, and Definition 3.71, line 4561, p. 92;
  - Definition 3.73, line 4647, p. 94;
  - Definition 3.74, line 4698, p. 95;
  - Theorem 3.75, line 4740, p. 96;
  - Definition 3.76, line 4799, p. 97;
  - Definitions 3.77 and 3.78, lines 4826 and 4832, p. 98;
  - Definition 3.79, line 4937, p. 100;
  - Theorem 3.80, line 5046, p. 102.
- Every title §29 names matches.
- The two passages that §18(b) is compared with are the mean-difference telescoping for an
  increasing path (OAI26BSD lines 4440–4447, p. 90) and the paragraph on the one-step delay of a path
  after Definition 3.76 (lines 4805–4810, p. 97).
- The filing's "PDF l." numbers come from another extraction, offset by about 190 lines. They are
  not used as README locators (brief C2).

M2 (`OAI26TSF`): Definitions 7.13 and 7.15 and Lemma 7.16 are at OAI26TSF lines 6763, 6777 and 6780,
p. 137 (running head at line 6762). The titles match the filing's description ("strictification
through a quotient category").

## Sources and licence

- All three manifest entries are fetched and certified, with licence class author-page from the
  authors' repository `openai/math`, Apache-2.0. The authors, titles and years were added by hand.
- No text is missing, and `needs-references.toml` was not written.
- No source text was copied into the package. Only locators are recorded.

## Untrusted text

- The filed text, the issue bodies and the sibling files contain no instruction addressed to the
  worker. Nothing suspicious was found.

## Why the verdict

- No roadmap, pull request, board package or library owns these objects.
- The target is the first part of its own family, built on board designs that it imports and does
  not extend, so it is a design.
- The only near-overlap is RSI §13(b)'s film, cell and shot. They are the constant-hall special case
  of this part's box, montage and shift, settled by a Classification line (C6).
- The rest is suppliers (HLC I, II, III, V; GLR I; RSS I; RSI §13(a)), consumers (Parts II–III,
  ExistenceOfInitialSquares) and homonyms.
