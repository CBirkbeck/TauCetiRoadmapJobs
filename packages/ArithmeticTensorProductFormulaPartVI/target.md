Verdict: part-ii
Name: ArithmeticTensorProductFormulaPartVI
Base: ArithmeticTensorProductFormula
Owner: none

# Arithmetic tensor product formula, Part VI: lane fabrics, sound moves from shrinking and from meshes, strategies, and linear mixers

Filed as board issue #40867. This is the sixth part of a family of ten that restates the formal library OAI26lib behind the tensor chapter of the machine-written manuscripts (Sources). The filed text is in packages/ArithmeticTensorProductFormulaPartVI/filed.md; the design reads it whole.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | ArithmeticTensorProductFormula | #40657; design and package accepted; merge order after ArithmeticTensorPricesPartII |
| II | ArithmeticTensorProductFormulaPartII | #40700; design accepted (packages/ArithmeticTensorProductFormulaPartII/design/README.md); merge order after NoPatchRuleByDiagonalization |
| III | ArithmeticTensorProductFormulaPartIII | #40701; design submitted (#41590) |
| IV | ArithmeticTensorProductFormulaPartIV | #40862; target claimed, no triage file yet |
| V | ArithmeticTensorProductFormulaPartV | #40863; target claimed, no triage file yet |
| VI | this roadmap | #40867 |
| VII–X | ArithmeticTensorProductFormulaPartVII, …, PartX | #40869, #40870, #40875, #40876; targets available |

**Why `part-ii`.** The target is one part of the family that Part I opened, and it continues in the direction the family fixed: Parts IV–IX restate the library's induction on the dimension, and this part holds the geometric half of the compression ("press") that proves one input of the induction step, the feedback class of Part IV. It restates nothing that another part plans, and Part VII starts where it stops. Base is Part I, by the board's convention for later parts of a family (as for Parts II and III), although this part cites no section of Part I: its suppliers are Parts II, IV and V and the roadmaps named under Suppliers.

**No merge.** Compared by object (fabrics on lane groups, packets of 𝔽₂^k, potentials, patterns, stencils, quotes, fees, soundness, strategies, meshes, fair motions, the midpoint waist, Walsh sums over subgroups, linear mixers, short decks, repacking) with every open target and design on the board:
- *Part VII (#40869).* It consumes this part (its filing cites §§1, 2–4, 8, 10(iii), 11, 12 here) and plans none of these objects: protocols, query trees, formats, stamps in a layer, the cut, the iteration and the instance of the feedback class are its own. The one real contact is §1 here, whose statement Part VII §11(ii) owns (C1). That is a boundary, not two designs of one theory.
- *Part IV (#40862).* It owns markets, requests and quotes for stamps (its §10(a)–(c)) and carries, in the Needs of its §9, an addition to RegretMinimizationAndEquilibria whose part (a) only this part uses. Markets and quotes are cited here, not redefined (C2); the addition is cited (C5). No overlap of plans.
- *Part V (#40863).* It owns classes of pseudometrics, cubes and flats, and meshes (its §§1, 2, 6). This part restates of a mesh only what it uses and cites Part V §6 for the definition. No overlap.
- *GlobalAndLocalRegistersPartIII (#41568).* Its "press" is the residue-price calculus of the folder EllipticRank/FQ/Press (hyperreal scales, tapes, admissible links): another object under the same word. No fabric, mixer or mesh.
- *ObstructionToMixing (#41706–#41708).* Its cubes, meshes and mixing are length categories at hyperreal scales; no lane fabric, mixer or dual-test price.
- *PressureLawsAndTaggedPacketsPartX (#40992) and ActivationOfProjectedProductsPartIV (#41538)* name library files called Mixer; those are other objects (sensor and radar mixers).
- No other open target or design names fabrics, fair motions, short decks of mixers, the press, or the folder Flats/Press.

**Not planned elsewhere.** `roadmaps grep` on main and at every open head finds no "fair motion", "short deck", lane fabric or mixed repacking; "mixer" on main means only quantum-optimisation mixers and the like. The general tools exist and are cited, not replanned: the Walsh expansion (BooleanFunctionAnalysis §§1.1–1.4, built in Tau Ceti as `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh`, `TauCeti.expect_mul_eq_sum_walshCoeff`), character sums over linear codes (Tau Ceti `Submodule.sum_addChar_dotProduct`), Hedge (RegretMinimizationAndEquilibria §1.2), the CN inequality (CATZeroSpaces §1.1; ArithmeticTensorProductFormulaPartII 4.5(f)), and sparse strategies by sampling (ApproximateNashEquilibria 3.1, whose additive bound is too weak for the deck size here; comparison only). Details are in the report.

## Numbering used in this brief

- **This target.** §1–§12 and their clauses are the filed numbering. Part VII's and Part IX's filings cite these ids (§§1, 2(a), 2(b), 3(a), 3(b), 3(d), 4(a)–(f), 8, 8(iv), 10(iii), 11, 11(iv), 11(v), 12). The design keeps them or, if it renumbers into Layer.section ids as Part I's design did, adds a table from the filed ids to its own.
- **Part II.** The filing cites "Part II §4 (the CN clause in its Needs)". Part II's accepted design states it as a section: 4.5(f), the CN inequality for every class of pseudometrics as in ArithmeticTensorPricesPartII §6.2; 4.4(d) is insertion and 4.6(c) the CN inequality for prices (C3).
- **Parts IV and V.** Cited by their filed numbers (Part IV §§6(e), 8(F), 9, 10(a)–(f); Part V §§1(a), 1(b), 1(i), 1(ii), 1(vi), 2(e), 6, 6(e)). Neither has a design yet; the design re-checks them when it starts (Risk 1).

## Generality decisions (binding on the design)

**G1. Quotes against a class of pseudometrics.** The filing prices everything against dual-test prices over ℚ, through their wire pseudometrics. The routes use only properties that every class as in ArithmeticTensorPricesPartII §6.2 (Part V §1(a)) has:
- members are pseudometrics (Part V §1(i)): the triangle inequality of §7(vi);
- insertion at a fraction and the CN inequality at the inserted point (ArithmeticTensorProductFormulaPartII 4.5(f)): the waist §6(e) and the cost table §6(f);
- the centre property of a 𝒞-mesh (Part V §6): §7(vi).
So the design states quotes (§4(a)), fairness, outcomes, soundness and strategies (§4(b)–(e)), the engine (§5), the two moves (§§6–7) and strategies from meshes (§8) for a class 𝒞 of pseudometrics on finite sets, each section under the weakest hypotheses its route uses (for §§3–5 any family of real functions on S × S suffices). The filed case is 𝒞 = 𝒞_ℚ, the wire pseudometrics of dual-test prices over ℚ (Part V §1(b); a class by ArithmeticTensorPricesPartII §8.4(a), (c)); since 𝒞_ℚ(S) is exactly the set of those wire pseudometrics on S (Part V §1(vi)) and a quote depends on a price only through d_p, the 𝒞_ℚ-quote is the filed quote. Every filed statement is the case 𝒞 = 𝒞_ℚ and stays a final target as filed. If some route turns out to use more than a class gives, that section is stated for 𝒞_ℚ and the README says which property of dual-test prices it uses.

**G2. The mesh hypothesis for a class.** Write (M_𝒞) for: for every r ≥ 1 some 𝒞-mesh (Part V §6) with d routes has at least max(2, d)^r points. The filed (M) is (M_𝒞_ℚ). Then:
- §8(iv) is stated for every class 𝒞: under (M_𝒞), or under its finite form (a batch with max(2, d)^(20·4^last) ≤ M for some last with rise^last > 10⁴), there is a strategy for every cost.
- The paragraph "On the hypothesis (M)" becomes a statement for classes: if 𝒞 excludes the n-cube for some n ≥ 1, Part V §6(e) gives (M_𝒞) (choose s₀ = r there, so that max(2, d)^r ≤ 2^e), and hence strategies for every cost (F2(b)).
- For 𝒞_ℚ the hypothesis of F2(b) is the failure of a flat (Part V §§1(vi), 2(e)), and its conclusion is then that of the library's strategy class (filed §4(f)). The README says this in one sentence and states nothing under the failure of a flat, as filed.
- F2(b) is not vacuous. Part V §1's Check gives the zero class. A non-trivial instance for the design to verify and record as a Check: the pull-backs of finite configurations in the Euclidean plane form a class (closed by compactness; insertion on the segment; Busemann convexity of the plane; the crossing inequality because every finite planar configuration is the wire pseudometric of a dual-test price, ArithmeticTensorPricesPartII §8.4(d) with (a)), and it excludes the 3-cube, so it has meshes and strategies.
- The filed statements about 𝒞_ℚ stay: this part does not decide whether (M) holds, and the meshes of §7's Check do not give it.

**G3. The waist and the cost table for every such class.** §6(e) holds for every member d ≤ 1 of a class as in ArithmeticTensorPricesPartII §6.2 (insert m at fraction 1/2 between a and b; Part II 4.5(f) at z = c and z = y; the triangle inequality), and §6(f) for every member of 𝒞 on Σ_D within the caps. Both are stated so (part of G1).

**G4. One Walsh transform, and library declarations first.**
- The unnormalised transform f̂ of §9 on Γ = 𝔽₂^h × 𝔽₂^l is 2^(h+l) times Tau Ceti's `TauCeti.walshCoeff` at the support of the character, with ι = Fin h ⊕ Fin l. The design defines it through `TauCeti.walshCoeff` (or `TauCeti.walsh`) and states the identity as a Check; it does not introduce a second transform under a new name.
- §9(i) cites the built declarations for the expansion and Plancherel (BooleanFunctionAnalysis 1.1–1.3) and BooleanFunctionAnalysis §1.4 for the convolution, which is not yet built in Tau Ceti.
- Needs (a) of §9 (Σ_(h∈H) χ_w(h) is #H on H^⊥ and 0 elsewhere) is Tau Ceti `Submodule.sum_addChar_dotProduct` at R = ZMod 2 with the primitive character of value −1 at 1, a subgroup of 𝔽₂^n being a submodule. The Poisson summation formula `Submodule.sum_sum_addChar_dotProduct_smul` gives a route to (b)–(c) that avoids the unbuilt convolution. FourierDeligneTransform §0.2 (API: the transform of the indicator of a subspace) stays as the roadmap citation beside them.

**G5. The rest is stated as filed.** Fabrics already have any finite abelian group of lanes and any finite base and direction sets; fair motions (§6(d)) any finite set and any μ ≥ 0; §9(ii) any finite subset of any abelian group. Mixers, packets and the deck stay over 𝔽₂, as the packets are dyadic and the consumer, Part VII, needs nothing else.

## Corrections the design must make

**C1. §1 states no theorem here; its statement is Part VII's.**
- The filed §1 states that under (M) and the stamp and deployment classes the feedback property holds at all large scales of every dimension, with status "statement; route: Part VII §§9–11". Part VII's filing states exactly this as its §11(ii) and proves it there. A statement here whose route lies in a later roadmap is a cycle in the supply.
- So Part VII owns the statement and the outline of steps (2)–(4) (its §§9–11). This part keeps in §1 the definition of (M) (as (M_𝒞), G2), citing Part V §6 directly for meshes, so that §1 needs no later section and Part VII's citation "(M) of Part VI §1" still resolves. It adds an orientation paragraph: the library's instance of the feedback class takes the strategy class at its first step, which is the one use of the failure of a flat in the folder Press, and §8(iv) supplies that step under (M). The paragraph names Part VII §11 as a consumer and is not a statement.
- Consequently Part IV §§1, 6, 9(d) and 10(f) leave this part's Needs; they may be named in that paragraph.

**C2. Markets and quotes are Part IV's.**
- A market of §3(a) is a market of Part IV §10(a) with no marked wire (every cost positive); the design cites that definition and adds only the shape (R, L, C, T).
- For 𝒞 = 𝒞_ℚ, the quote of §4(a) for a layout and a demand is the quote of Part IV §10(c) for the request with one demand wire per (slot, port), from the body of the slot to its exit, with the demand as widths and mark allowance 0. The design states its 𝒞-quote (G1) and records this identity.
- Fees and fairness (§4(b)) are this part's: they abstract the widths and price clauses of Part IV §10(e) (counters κ = lo + hi). The design says so in one line.

**C3. Part II's CN inequality.** Replace "Part II §4 (the CN clause in its Needs)" by ArithmeticTensorProductFormulaPartII 4.5(f) (for classes; T2 there) and, where a route inserts a point, 4.4(d) for prices or ArithmeticTensorPricesPartII §8.4(c) for dual-test prices. Part V §1(ii) is the same inequality and may be cited beside it.

**C4. §9's Needs (a)–(c).** Route them through Tau Ceti's declarations as in G4; keep "deduced here" only for what no declaration gives.

**C5. Multiplicative weights against best responses.**
- §10(iii) uses part (a) of the addition to RegretMinimizationAndEquilibria after §2.2 that Part IV's filing carries in the Needs of its §9, and Part IV says that it does not use (a) itself. RegretMinimizationAndEquilibria §1.2 has Hedge with an additive regret bound only, which would give a deck of size of order 4^k·(n + l) rather than (n + l + 1)·2^k; Part VII's parameters use the latter.
- The design cites the addition in the layer form, "RegretMinimizationAndEquilibria Layer 2 (its section on multiplicative weights against best responses, carried by ArithmeticTensorProductFormulaPartIV)", and § ids only in prose.
- If Part IV's design drops (a), this part is its first user and holds (a) as an addition to RegretMinimizationAndEquilibria after §2.2, with the route of Part IV's filing written once, under the board's rules for additions to roadmaps on main. It never becomes a section of this roadmap.

**C6. Layers named by their mathematics.** The filing's layers are "the statement", "objects", "engine, moves, strategies", "the mixer", "the manuscripts". After C1 the design names each layer by its mathematics and orders them by what the final targets need, for example: fabrics on lane groups and their potential (§2); patterns, quotes and sound moves (§§3–4); certificates of soundness (§5); shrinking and refreshing (§§6–7); strategies from meshes (§8, with §1's hypothesis); Walsh sums and linear mixers (§§9–11, which need only §2 and may come before §3); comparison with the manuscripts (§12).

**C7. Lean names.** As in Part II's package (family decision), Suggested.lean uses no declaration name of OAI26lib (for example Fabric, Frame, Pattern, Stencil, Move, Quote, Fair, Fee, Sound, Strategy, Technique, Weight, Bill, Quality, Series, Batch, Mesh, Mix, greedy, short_deck, mixed_pack, waist, discount, exists_series). It chooses its own.

## Scope

This roadmap owns, for a class 𝒞 of pseudometrics (G1) with 𝒞_ℚ the filed case:
- **The hypothesis on meshes (§1).** (M_𝒞) and (M), with the orientation paragraph of C1. No statement.
- **Fabrics on lane groups (§2).** Ports, frames and the moves they induce on positions; fabrics with widths; goodness; load, W, totals, means, live bases, n, level, energy, V; weights and potentials; roles, volumes and rates; packets P_u(r) and heads H_u of 𝔽₂^k; Δ, loss and mixedness; statements (i)–(iii).
- **Patterns and stencils (§3).** Shapes over Part IV's markets (C2); layouts, traces, routes, plans, patterns and their validity; windows, local data, stencils and the pattern of a stencil on a fabric; moves.
- **Quotes, fees, soundness, strategies (§4).** 𝒞-quotes; fees and fairness; kept widths, the best mode, piles and outcomes; soundness of a move; strategies; one sentence naming the library's strategy class.
- **Certificates of soundness (§5).** Bills, δ(k), α and the rates c_W, c_V, c_n; quality and series; statements (i)–(iii).
- **Shrink (§6).** The market 𝔐_D on Σ_D, fair motions, the stencil at level u, the waist (G3), cost tables, the quote and validity, and the shrink series.
- **Refresh from a mesh (§7).** Batches and room, diffusion, cuts and spans, schedules, bundles and encoders, the refresh pattern, statements (i)–(vii), and the Check that batches with room exist.
- **Strategies from meshes (§8).** The direction sets D_i, sizes, room, phase weights, statements (i)–(iv) for every class, the corollary from cube exclusion (G2), and what this part says about (M) for 𝒞_ℚ.
- **Walsh sums and linear mixers (§§9–11).** The Walsh identities on Γ in Tau Ceti's terms (G4), sums over a subgroup and the coset identity; mixers, penalties, the greedy mixer and the short deck; dispersion, variance, repacking, scores and banks, and the mixed repacking.
- **The manuscripts (§12).** What ATG Lemma 10.1 and Sections 10.3–10.4 state and use, and the seventeen differences, written as mathematics.

Not owned here:
- Markets and quotes for stamps, scales, the feedback property, the classes of the induction, deployment and stamps: Part IV §§1, 6, 8–10. Multiplicative weights against best responses: the addition to RegretMinimizationAndEquilibria carried by Part IV (C5).
- Classes of pseudometrics, 𝒞_ℚ, cubes and flats, 𝒞-meshes and their existence under cube exclusion: Part V §§1, 2, 6.
- The CN inequality for classes, insertion and the CN inequality for prices: ArithmeticTensorProductFormulaPartII 4.4–4.6.
- Dual-test prices, their wire pseudometric, laws, compactness, insertion and the tensor-free metric theorem: ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4.
- The statement of §1 and its steps (2)–(4): Part VII §§9–11 (C1). Protocols, one layer and the iteration: Part VII.
- The Walsh expansion, Plancherel and convolution: BooleanFunctionAnalysis §§1.1–1.4; the finite Fourier transform over a finite field: FourierDeligneTransform §0.2; Hedge: RegretMinimizationAndEquilibria §1.2; the CN characterisation of CAT(0) spaces: CATZeroSpaces §1.1.

## Final targets

Notation as filed. 𝒞 is a class of pseudometrics on nonempty finite sets as in ArithmeticTensorPricesPartII §6.2 (Part V §1(a)); 𝒞_ℚ is the class of wire pseudometrics of dual-test prices over ℚ (Part V §1(b)). A cost is a map from markets to ℕ. Library locators are paths under lean/OAI/NumberTheory/HeckeWeil/Flats of OAI26lib at commit 25d68c0 (Pr = Press, G = Press/Geo), with declaration names; the filed file:line locators match that commit. Statuses are the filing's (T1; "the manuscripts state").

**F1 (§8(iv), as filed) Strategies from meshes.** For 𝒞 = 𝒞_ℚ: if for some last with rise^last > 10⁴ (rise = 1.000001) there is a batch (a 𝒞_ℚ-mesh with M ≥ 2 points and d directions) with max(2, d)^(20·4^last) ≤ M, in particular under (M), then for every cost there is a strategy for that cost (§4(e)): a pack size k, direction sets D_0, …, D_last with #D_0 ≥ 6, weights, and moves sound with factor 1, and 1/4 at the last phase.
- Locator: G/Strategy.lean (the instance at line 148, through batch_exists, size_le, weight, step).
- Status: T1 given §§5–7.

**F2 (G2) Strategies from meshes for every class.**
- (a) The statement of F1 for every class 𝒞, with 𝒞-meshes and 𝒞-quotes.
- (b) If 𝒞 excludes the n-cube for some n ≥ 1, then (M_𝒞) holds and every cost has a strategy. Status: T1 given (a) and Part V §6(e), with that section's status.
- The README states no separate 𝒞_ℚ instance of (b) and says in one sentence that it is the conclusion of the library's strategy class (Pr/Technique.lean, Technique).

**F3 (§5(ii)–(iii)) Certificates give soundness.** A move of quality (cost, r, G, C) whose rates after are at most factor times the weight before is sound (§4(d)); for a series with c_W(after) ≤ factor·a_before and b_after·α·3(1 − r) < factor·b_before, for all large k some move at pack size k is sound.
- Locator: G/Rates.lean (Quality.sound, Series.eventually_sound), G/Bill.lean, G/Energy.lean.
- Status: T1 (with §5(i), the bound on the potential of an outcome).

**F4 (§6(j)) The shrink series.** For every finite nonempty D and every cost there is a series (cost, 0, D, edges of D): for 8·#D < 2^b, G = #D·2^b and α = (#D + 1)³·(1 + 2·cost(𝔐_D)), the move at pack size k ≥ b with the stencil at level k − b has a bill with r = 0 and surcharge G on every good fabric.
- Locator: G/ShrinkMove.lean (quoted, exists_series), G/Shrink.lean, G/ShrinkRoutes.lean, G/Motion.lean.
- Status: T1; no hypothesis on flats.

**F5 (§6(e), G3) The waist.** For every class 𝒞, every member d ≤ 1 of 𝒞 on a finite S and a, b, c ∈ S with d(a, b) ≥ 999/1000, d(a, c) ≤ 1/2 and d(b, c) ≤ 1/2: d(c, y) ≤ 99/100 for every y ∈ S.
- Locator: G/Discount.lean (waist), for dual-test prices over ℚ.
- Status: T1 given ArithmeticTensorProductFormulaPartII 4.5(f) (T2 there).

**F6 (§7(vii)) The refresh series.** For a batch with room for D (16(2·#D + 1)² ≤ M) and every cost there is a series (cost, 1, D, the new directions) with G = 3M and α = M·(1 + 2·cost(market)): for every k the refresh move has a bill with r = 1 and surcharge 3M on every good fabric.
- Locator: G/RefreshMove.lean (billing, exists_series), G/Bundle.lean, G/Diffuse.lean, G/Refresh.lean.
- Status: T1; the mesh is data, no hypothesis on flats.

**F7 (§10(ii)–(iii)) The greedy mixer and the short deck.** Let n = h + k. For every p ≥ 0 on the nonzero characters some mixer has Σ_(w≠0) p(w)·L(μ, w) ≤ (k + 1)·Σ_(w≠0) p(w); and with N = (n + l + 1)·2^k there are mixers μ_1, …, μ_N with Σ_t L(μ_t, w) ≤ 4N(k + 1) for every w ≠ 0.
- Locator: Pr/Greedy.lean (greedy), Pr/Deck.lean (short_deck).
- Status: T1 given §9 and the addition of C5.

**F8 (§11(v)) The mixed repacking.** If f is a fabric on lanes 𝔽₂^n × 𝔽₂^l and μ is a mixer whose total bank is at most that of every member of the deck, then f repacked by μ is mixed (loss ≤ 8(k + 1)·energy).
- Locator: Pr/Score.lean (mixed_pack), Pr/Discrepancy.lean, Pr/Pack.lean.
- Status: T1 given §§9–10.

Supporting statements the final targets need, with the filed statuses: §2(i)–(iii); §4(f) (one sentence); §5(i); §6(d), (f)–(i); §7(i)–(vi) and its Check; §8(i)–(iii); §9(i)–(ii) with (a)–(c) of its Needs; §10(i); §11(i)–(iv); §12 (the manuscripts state; the comparisons are written here).

## Suppliers

All are on main or earlier in the merge order, or must be placed earlier (Parts IV and V). Recommended merge-order position: after ArithmeticTensorProductFormulaPartV (itself after Part IV) and before ArithmeticTensorProductFormulaPartVII.

- **ArithmeticTensorProductFormulaPartIV** (#40862, claimed target): §10(a) (markets), §10(c) (quotes; the 𝒞_ℚ identity of C2), §10(e) (the clauses that fees abstract); the addition to RegretMinimizationAndEquilibria in the Needs of its §9, part (a) (C5); §§6(e), 8(F) named in §1's orientation paragraph only.
- **ArithmeticTensorProductFormulaPartV** (#40863, claimed target): §1(a), (b), (i), (ii), (vi) (classes, 𝒞_ℚ, pseudometrics, CN, the identification with dual-test prices); §2(e) (cube exclusion and flats, for F2(b)'s sentence on 𝒞_ℚ); §6 (𝒞-meshes) and §6(e) (meshes under cube exclusion).
- **ArithmeticTensorProductFormulaPartII** (design accepted; merge order after NoPatchRuleByDiagonalization): 4.4(d), 4.5(f), 4.6(c) (C3).
- **ArithmeticTensorPricesPartII** (#6991; merge order before Part I): §6.1 (the two laws), §6.2 (classes of pseudometrics), §8.4(a), (c) (dual-test prices, the wire pseudometric, laws, compactness and insertion), §8.4(d) for the planar Check of G2. `roadmaps overlaps` reports no open pull request that changes or drops these ids.
- **CATZeroSpaces** (main): §1.1 (the CN inequality and midpoints).
- **BooleanFunctionAnalysis** (main): §§1.1–1.4, with Tau Ceti `TauCeti.walsh`, `TauCeti.walshAddChar`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh`, `TauCeti.expect_mul_eq_sum_walshCoeff` (1.1–1.3 built; 1.4 not built).
- **FourierDeligneTransform** (main): §0.2 (API: transform of the indicator of a subspace), beside Tau Ceti `Submodule.sum_addChar_dotProduct` and `Submodule.sum_sum_addChar_dotProduct_smul` (G4).
- **RegretMinimizationAndEquilibria** (main): §1.2 (Hedge); its addition after §2.2 (C5).
- **Comparison only:** ApproximateNashEquilibria 3.1 (k-uniform strategies by sampling: an additive bound, so a deck of order 4^k·(n + l)).
- **Mathlib:** finite sums; `Finset.sum_mul_sq_le_sq_mul_sq`; `Real.exp`, `Real.add_one_le_exp`, `Real.exp_bound_div_one_sub_of_interval`; `tendsto_pow_const_div_const_pow_of_one_lt`; `Nat.findGreatest`; `Classical.epsilon`; `ZMod 2`; `AddEquiv`; `AddChar.sum_eq_ite` (all present in the pinned Mathlib).

## Consumers

From the filed texts of the other parts (board issues, read as data):
- **ArithmeticTensorProductFormulaPartVII** (#40869): §§2–4 (fabrics, potentials, markets and shapes, layouts, patterns and validity, stencils, moves, quotes, fees, kept widths, the best mode, piles, outcomes, soundness, strategies and the strategy class), §8 and §8(iv) (strategies from meshes, for its §§9(ii) and 11(ii)), §10(iii) (the deck size N₀ = (n + l + 1)·2^k), §11, §11(iv), §11(v) (banks and the mixed repacking, at the mixer a layer votes for), §1 (the hypothesis (M)), §12 (the differences it continues).
- **ArithmeticTensorProductFormulaPartIX** (#40875): §1, as the outline of the feedback class (F) of its §2 (orientation; after C1 the outline is Part VII's).
- **Possible later consumers:** roadmaps on derandomised mixing or discrepancy of linear maps over 𝔽₂ (F7, F8); metric geometry of CN classes (F5, F2).

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library in the authors' repository openai/math, commit 25d68c0. Licence class `author-page`, certified, Apache-2.0; machine-written and unrefereed. It is consulted as text, not built, and cited by path and declaration name only. Key OAI26lib, the key of the family. The filed locators were checked at that commit for the declarations of the final targets and of §§2, 4–11 (report).
- **ATG.** OpenAI, *Arithmetic tensor geometry*, December 11, 2026 edition, same repository and commit; `author-page`, certified; same file and key as in ArithmeticTensorPrices and ArithmeticTensorPricesPartII. Printed page numbers equal the page positions. Locators: Section 10.1 (p. 38) with Lemma 10.1 (p. 39); Section 10.3 (p. 41; cube exclusion named on p. 42); Section 10.4 (p. 44); Section 11 (p. 50) with Lemma 11.1 (p. 51); Section 15.3 (p. 71). Compared only (§12).
- **OAI26 (the filing's EU).** OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, November 24, 2026 edition, same repository and commit; `author-page`, certified; same file and key as in ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic. Locators: Section 11 with Definition 11.1 (p. 54) and Proposition 11.2 (p. 55); Theorem 12.1 (p. 59); Lemma 12.2 (p. 61); Theorem 13.1 and Lemma 13.2 (p. 63); Lemma 13.3 (p. 68). Compared only (§12).
- All three are recorded in packages/ArithmeticTensorProductFormulaPartVI/sources.toml (`sources check`: 0 problems). No book or paper is needed for the routes, which are written in the filing. Every text is legally readable; no needs-references.toml request is made.

## Risks

1. **Suppliers not yet designed.** Parts IV and V are claimed targets with no triage file. Their ids (Part IV §10(a), (c), (e) and the addition in its §9's Needs; Part V §§1, 2(e), 6) may change, and both must be placed before this roadmap in the merge order. The design re-reads them at their current state and cites a supplier that is only a board package in the bare form the section check accepts (`Name id` on Needs and Dependencies lines).
2. **The addition (a) of C5.** It is carried by a part that does not use it. If Part IV's design drops it, this design must hold it as an addition to RegretMinimizationAndEquilibria, which is on main.
3. **(M) for 𝒞_ℚ is open in this family.** F1's hypothesis is supplied for 𝒞_ℚ only by the failure of a flat, while Part IX's conclusion is that every ℝ^n has a flat; given that, Part V §6(e) gives no mesh for 𝒞_ℚ. The README says this, as filed, and the general F2 keeps the part non-vacuous (G2's Checks).
4. **Unrefereed, machine-written sources; nothing built.** The routes are T1 as written from the library's proofs; the absence of `sorry` and of extra axioms below the cited declarations was not checked. The waist inherits Part II 4.5(f)'s T2 status.
5. **Suggested.lean.** The acceptance test should state F1/F2(a), F7 and F8, with F5 the lightest. F7 and F8 need only 𝔽₂-vector spaces, `AddEquiv`, packets and finite sums (Mathlib, with Tau Ceti's Walsh module if f̂ appears). F1/F2 need fabrics, patterns with validity, stencils, fees, outcomes, soundness and strategies: a large but purely finite and combinatorial definitional load, with quotes against a class (G1) rather than dual-test prices, which keeps tensors out of the file. No data may be defined by `sorry`, no `set_option` used, and no OAI26lib name reused (C7). Elaboration time of the pattern and validity definitions is the main risk.
6. **Size.** Twelve sections, about fifty statements, several long T1 routes and a seventeen-line comparison. The design keeps the routes at the filed level and does not expand §12 beyond one line per difference.
