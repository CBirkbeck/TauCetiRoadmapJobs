<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47350#issuecomment-8108920065 -->
Review (codex) of 4e19f7c

Verdict: needs_changes

**Source independence:** 19 passages compared with 3 sources; no non-mathematical wording reuse found. Largest share OAI26lib: 49 of the 50 target-locator records in the plan, and all 14 main README Locator paragraphs; the remaining target record is Serre1981. The separate manuscript comparisons use OAI26BSD. Contents/module arrangement compared with OAI26lib: dependency-based grouping, not a reproduction of an expository contents sequence.

**Research link:** OpenAI (2026), OAI26BSD and its formal collection, connect these packet, station and history constructions to the arrangement used by the stated elliptic-curve zero and rank results. The README and ER/Desk/Result.lean and Finale.lean supply that connection. The number-field input is Serre's 1981 Galois discriminant bound.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying these objects and results. They are mathematical finite-group, number-field and nonstandard constructions; their declared research use is the arrangement for the elliptic-curve results. Serre's background bound is in Publications Mathématiques de l'IHÉS 54 (1981), verified from the article. Native matrix/group foundations exist at the pins.

1. **F01** (P1) The station and rendering prerequisites have no supplied sections at the cited identifiers.

   The definitions of docks and histories cannot be scheduled against the supplier the design names. In `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md`, lines 383–393, 454–462 and 553–555, they require `RestrictionToSynchronizedIntervals 4.12`, `5.15` and `6.18`. Part I exists on the board, but only as filed and triaged work: `packages/RestrictionToSynchronizedIntervals/target.md`, lines 92–95, recommends those identifiers and explicitly permits another numbering. It has no design README or published roadmap at those identifiers, and is absent from the supplied merge order. The current-main and open-head lookup for that exact roadmap returns no roadmap. The substantive antecedents can be read in Part I's filed §§12, 15 and 18, board issue 42327; that does not turn the proposed identifiers into supplied sections. This is not a claim that Part I exists nowhere.

   Keep ownership with Part I. Resolve these contracts against its actual design, retain the complete station, scope, render and album interfaces, and make Part I an explicit earlier dependency before accepting this design. Use the identifiers that design actually publishes, rather than asserting the proposed numbering is already its headings. The same resolution is needed for the explanatory rendering-contract citation `6.17`. Restoring the section signs in R04 will expose, rather than settle, this missing supplier. No supplier addition is planned in `design/plan.json` (`gaps` is empty, line 1363).

2. **F02** (P2) The stated cardinality criterion for testability accepts internally infinite types.

   The convention in `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md`, line 33, says a type is testable exactly when its internal cardinality is bounded by a standard power of H. For A = ℕˢ, the totalized cardinality is 0, so its proposed right side holds already with exponent 0: 0 ≤ H⁰ = 1. Its left side is false. `packages/HyperfiniteLengthCategories/design/README.md`, §3.8(b), line 344, requires internal finiteness as well as the bound; `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, §1.2(e), line 719, expressly restricts its equivalence to internally finite types. The design itself acknowledges the zero cardinality of internally infinite types in its junk-value convention, line 46.

   Change this sentence to “An internally finite type is testable if and only if its internal cardinality is ≼_H 1.” Then ℕˢ is excluded, while [0], [1] and [H] still satisfy the intended criterion, with cardinalities 0, 1 and H. This error was also present in the filed conventions; record its repair as a mathematical correction, not a discretionary departure from the filing.

3. **F03** (P2) The design replaces the filed class hypothesis by two weaker hypotheses.

   The conditional results in filed §8(c)–(e), board issue 42328, are required to remain as filed. They assume `PlaceAPI`, with `Calibrates` additionally in (e). Instead, `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md`, lines 292–301, replaces that class by (I) alone in (c) and by (I), (R) in (d)–(e); `design/plan.json`, targets `3.8.c`–`3.8.e`, lines 720–782, makes the same replacement. This is a strengthening of the filed statements, even though their written proofs use only those two fields. At the source locator, OAI26lib RC/Archive/Field.lean, `job_unram`, `field_rd`, `field_ram` and `staffed` (source lines 53, 64, 71 and 77), every declaration retains `[PlaceAPI]`. RC/Place/API.lean, `PlaceAPI` (line 22), is the larger class, and RC/Place/Complete.lean, `placeAPI` (line 88), supplies its closed term.

   Restore the three class-conditional statements and their filed status. The two-field strengthenings can stay as additional statements, with the existing derivations; the primed consequences can stay as additional consequences. In particular, carrying a proof of the full class must still instantiate precisely the original three targets. Update the status paragraph, the ownership paragraph and the three plan records to distinguish the retained filed statements from the additions. The fact that (I) and (R) suffice is useful mathematics, but does not authorize substituting a different specification.

4. **F04** (P2) The exception for unsigned supplier citations prevents the dependency text from expressing its full supply graph.

   The scheduling input must identify every external section as an external section. The convention in `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md`, line 32, deliberately removes the section sign for five suppliers. This affects, for example, the transfer and index-data prerequisites of §1.1 at line 70, the station prerequisite of §3.11 at line 393, and the rank/product prerequisites of §4.12 at line 428. These are real prerequisites: the referenced HyperfiniteLengthCategories designs contain transfer at §2.5, index data at §3.7, and ranks/products at Part III §§3.12 and 4.15. Writing them as bare decimals is the unsupported citation form, not a harmless change of typography. The passing section-check output below resolves the signed open-roadmap suppliers and does not resolve these board-design references, including the absent Part I sections of R01.

   Remove the exception and write, throughout Needs, Dependencies and the supplier contracts, `HyperfiniteLengthCategories §2.5`, `HyperfiniteLengthCategoriesPartIII §§3.12 and 4.15`, and the corresponding full-name-plus-sign references for every other affected entry. The plan already uses signed references for these HyperfiniteLengthCategories prerequisites. Rerun the supplied checks and resolve any newly visible supplier/order problem; preserve the mathematical dependencies rather than suppressing their notation.

5. **F05** (P2) The new general root-discriminant target is already owned by ExplicitNumberFields.

   The design assigns a second owner to an existing general theorem. `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md`, §3.8(f), line 303, and its ownership paragraph, line 503, claim the Galois root-discriminant bound here; `design/plan.json`, lines 784–815, plans it as the new theorem `rootDiscr_le`. However, `TauCetiRoadmap/ExplicitNumberFields/README.md`, §0.7, lines 730–747 on main, already states the relative Galois discriminant bound and its root-discriminant form. At base ℚ, its right side is log n + (1 − 1/n)Σ_(p ramified) log p. Enlarging that finite prime set to s and replacing 1 − 1/n by 1 gives exactly the proposed result. For ℚ(i), these two right sides are 3 log(2)/2 and 2 log(2), respectively; the new target is a weaker specialization, not a missing general theorem. The design's own route at line 316 cites this earlier owner.

   Carry (R) as the cited consequence of `ExplicitNumberFields §0.7`, retaining the short specialization calculation and the numerical Checks. Remove the claim of ownership and the independent theorem delivery from the plan and the proposed Lean acceptance list; point uses of (f), including the declared downstream use by LocalDifferentsThroughEmbeddings, to that owner. This does not remove a filed target: (f) is an addition, while filed §8 already cites ExplicitNumberFields for this input.

**Summary.** The design needs changes: its testability convention omits internal finiteness, its Part I prerequisites are cited at identifiers not yet supplied, and it replaces the filed `PlaceAPI` hypotheses. The dependency notation also hides supplier references, and the added general discriminant bound has an earlier owner. The fourteen sampled sections otherwise agree with their formal sources in the computations and interfaces checked below; there is one small correction and no format note.

## C01 — The one-ray Check only unfolds the definition of fluency.

In `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md`, §4.12, line 436, the one-ray Check says that fluency is the rank of the composite defining the ray. It therefore distinguishes no candidate definition of that composite. Keep it as an explanatory example if useful. A stronger Check of the joint-rank convention would compare two equal nonzero rays from a one-dimensional vector space: their joint map has rank 1, whereas the sum of their individual ranks is 2; two independent coordinate rays from a plane instead give joint rank 2. These are computations in the ordinary vector-space model, not assertions of the existence of particular station plates.

## Verified sound

The review covered all 50 plan targets, all fourteen sampled sections, all fifteen numbered sections of the filed specification, the four layers' Needs and Dependencies, and the three source-manifest records. There was no earlier review or maintainer note to resolve. No design file, supplier file, source entry, merge-order file or library file was changed. The design contains no executable algorithm, sorry'd data or `set_option`; its own target names are prose rather than declarations falsely attributed to an existing Lean file.

The pins recorded by the plan agree with the supplied manifest: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Main was `e9bed2bb3e7d`. No second copy of this roadmap was found on main. No conflicting open change or dropped cited identifier was found in the supplied overlap facts.

### Source verification

RC below means OAI26lib `lean/OAI/NumberTheory/RankCircuits`, ER means its sibling `EllipticRank`, at commit `25d68c0`. The source cache supplied readable texts of all 37 named code files. Code locators are file/declaration locators, not printed-page claims. The following table records the sampled verification; the source line numbers identify the declarations in the readable source, independently of any README numbering.

| Sampled section | Source opened and exact locator | Result of statement/hypothesis comparison |
| --- | --- | --- |
| 1.1 | RC/HZMod.lean, `HZMod`, finiteness/card (19, 30, 43); RC/HGrid.lean (20, 31, 41); RC/Grid/Matrix.lean, `HMatrix`, operations and `hmvec_mul` (24–158); RC/Grid/GL.lean, `HGL`, `hm_injective`, `hm_mul` (25–60) | Correct nonzero modulus restrictions, contracted index data, commutative-ring determinant/inverse, and semiring GL. |
| 1.2 | RC/Igneous/Numbers.lean, sizes (28–87), `expGap` (93), exponential scales and gaps (108–193); RC/Igneous/Giant.lean, `topS`, `spire_cloud` (23–32) | Constants and exponents match; the source exponential comparison retains the infinite-y hypothesis. The below-2 base case in the README supplies the advertised extension of the supplier's restricted version. |
| 1.3 | RC/Igneous/Rack.lean, `Rack`, `rack`, counts and testability (30–223); Job.lean, `job`, depth and master bounds (19–85); Deck.lean, `stride`, `side_cut`, internal formulas (21–152); RC/Frames/Size.lean (14–23); RC/Freeze/Tile.lean (47–119) | Rack counts, clamp, depth J⁸, radius, length, and their bounds match. The auxiliary torsion point is an explicit completion of the current environment interface, not a changed depth or field. |
| 1.4 | RC/Igneous/Packet.lean, `Packet`, `advance`, `packCell`, `cell_ext` and transferred forms; ER/Oscillator/Radio.lean, `hear`, `hearPod_duo` (17–97); ER/XTR/AEP/Act.lean, `copies`, `place`, `act`, `act_place`, `hact_mul` (22–61) | Finite-case embedding, identity extension, infinite-case trivial action, first-packet action, inert bits, and pack/observe inverse laws agree. |
| 1.5 | RC/Ramp/Size.lean, `info`, `info_prod`, `info_array`, bounds, `card_limits_step`, `info_testable` (27–235) | Product needs nonempty factors; array formula does not. All thresholds, including Slack 687000000 for cells, match. The finiteness restriction in the section is correct, unlike the global convention in R02. |
| 2.6 | RC/Marker/Panels.lean, `Payload`, `panels`, `panels_mul`, `panels_inv`, `mat_injective`, group instance (19–93) | Source panels are over a ring; source payloads are integral. The additional arbitrary-ring image statement has its own valid two-sided inverse argument. |
| 2.7 | RC/Marker/Packet.lean, `stir`, `tug`, `paintCell`, conjugation/observation laws (22–185); Move.lean, `PaintedPerm`, component laws (19–143); Col.lean; RC/Archive/Actor.lean, `moveStroke`, `moveActor_shift`, bounds (17–118) | Source-tile coordinates, reversed pullback composition, inverse in the cell action, and stroke transport agree. Generic wreath-product facts have the library and ArithmeticDynamics citations described below. |
| 3.8 | RC/Archive/Field.lean, `Job.nf`, `field`, `deg_est`, `field_deg`, `Staff`, `job_unram`, `field_rd`, `field_ram`, `staffed`; RC/Place/API.lean, `PlaceAPI`; Complete.lean, `placeAPI` | Field and staff data agree. The original statements retain the class hypothesis: R03. The newly discharged consequences follow from the cited inertia and discriminant inputs, subject to resolving ownership. |
| 3.9 | RC/Archive/Bands.lean, `Camp`, `settings`, menu (17–91); Frequency.lean, `stampBlank`, `stampSlot`, `hiSlot`, `good_hi` (17–52); RC/Leaf/Platform.lean, `EPR` (16–20); RC/Archive/Pack.lean, counts and bounds (19–131) | All scale indices and floor/ceiling directions agree; the default stamp branch and the bound l ≤ 1/2 are retained. |
| 3.10 | RC/Archive/Foundation.lean, `Filing`, `paramsAt`, `lanes`, `params`, `lanes_card` (20–83); RC/Analytic/PNT.lean, `Effective` (29) | Even nonempty Spect, standard-bounded K0, staff, effective count as a field, and lane bound agree. Effective is the supplier's P(1/2), not an unconditional theorem asserted here. |
| 3.11 | RC/Archive/Record.lean, `Shell`, `Moor`, `Dock`, `Dock.ofStation`, `Archive`, pocket/box instances (20–71) | Source definitions contain precisely the shell and mooring fields stated here; the unresolved issue is their roadmap supplier, R01, not a mismatch with this code. |
| 4.12 | ER/Down/Fluency.lean, `rayCanon`, `legal_rayCanon`, `fluency` (20–29); SoundScan.lean, `SoundScan` (20) | Composite direction, joint rank, small index, legal families, liveness for b, and the Flies assumption for every span match. The existential c,d precede s,p,I,t,A. |
| 4.13 | ER/Down/Stage.lean, `stage`, `finish_stage` (17–40) | Additional K0 ≥ 10¹², the stage limits and definitionally equal finish match the current soundstage supplier. |
| 4.14 | ER/Desk/History.lean, `History` (19); Result.lean, `Arranges` (20–25); Finale.lean, `arranges` (46), located as the later proof | Every history field and the order ∃k ∀z ∀p ∃d match. This section defines the proposition; it does not claim Part II proves it. |

For the added bound, Serre1981 §1.3 Proposition 5, printed p. 129, and §1.4 Proposition 6, printed p. 130, support the relative and absolute Galois bounds. The OCR text's page markers were not used as printed page numbers. Proposition 6 bounds log|disc K| by (n − 1) times the sum over ramified rational primes plus n log n; n ≥ 1 licenses division. It supports the mathematics of §3.8(f), though not new ownership of it.

The manuscript locators were also compared: OAI26BSD §3.3.1 (p. 31), Theorem 3.26 (p. 46), Proposition 3.43 (p. 63), §3.7 (p. 86), Definitions 3.63–3.64 (p. 87), and Theorems 3.65 (p. 88), 3.75 (p. 96), 3.80 (p. 102), 3.82 (p. 107). The eight comparison items preserve the distinction between one manuscript system and the concert-dependent dock, and between the manuscript hypotheses and the filing's fields. No flagged unverified locator remained unread. Inspecting the 37 code texts found no `sorry`, `axiom` or `native_decide` token; this is textual evidence, not a rebuild of the external formalization.

### Adversarial computations

The rows below cover the fifty target records, with closely related clauses grouped when they share the same computation. Equalities are evaluated in the indicated finite model; scale comparisons are evaluated symbolically using C1–C5, not by pretending a large ordinary integer is an infinite hypernatural. Vector-space probes test rank conventions, not the existence of an arbitrary collection of station data. “Pass” records the specified test, not a substitute for the source/route comparison.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: testability | A = ℕˢ; [0], [1], [H] | ℕˢ: card = 0 ≤ H⁰ = 1, but internal finiteness = false. Others: 0 ≤ 1, 1 = 1, H = H¹. | Fails for ℕˢ | R02 |
| 1.1(a), residues and grids | n = 0, 1, 2, 3 | Residue cards 0 (totalized), 1, 2, 3; grid cards 0 (totalized), 1, 4, 9. At n = 0 the carriers are ℤ and the whole torus, not finite. | Pass with n ≠ 0 | None |
| 1.1(b), matrices/GL | Empty indices; [[1,2],[3,4]] over ℤ; scalar 2 | Empty determinant = 1; determinant = 4 − 6 = −2. GL₀ is a singleton. Scalar 2 is not a unit over ℤ and is a unit over ℚ. | Pass | None |
| 1.2, sizes | First exponential indices | log(expU 0) = U = Q₀; log(shearBase) = U⁵¹²⁰; log(columnBase) = U⁶¹⁴⁴; log S = J⁴. | Pass | None |
| 1.2(a), exponential gap | x = 0,y = 1; x = 1/2,y infinite; x = y infinite | First proposed conclusion would be 1 ≺ e, false, so the infinite-y hypothesis excludes it. At x = 1/2, capped base = 2 and exp y exceeds 2ⁿ for each standard n. At x = y the logarithmic ratio is 1, not infinitesimal. | Pass; negative controls discriminate | None |
| 1.2(b), exponential hierarchies | i = 0,j = 1; i = j | log(expU 1)/log(expU 0) = U²/U = U infinite; equal indices give ratio 1. Q comparisons use log Q_i/U^(j+1) infinitesimal; the cross comparison uses U^(i+1)/J^(j+1) infinitesimal. | Pass | None |
| 1.2(c), horizon and clouds | expJ(10⁶) | Its logarithm is J¹⁰⁰⁰⁰⁰¹; J¹⁰⁰⁰⁰⁰¹/Q₂₀₁, Q₂₀₁/L₀ and J¹⁰⁰⁰⁰⁰¹/Slack_i are infinitesimal. Thus each standard multiple of that logarithm is below log H and log Cloud_i. | Pass | None |
| 1.2(d), fixed gaps | columnBase,S; W,m; inverse spire | Log ratio U⁶¹⁴⁴/J⁴ is infinitesimal; Wⁿ/m = Q₀^(1024n)/Q₅₀₀¹⁰⁰⁰ is infinitesimal. For each standard n, n log v(topS) − J¹⁰⁰¹ is negative infinite, so v(topS)ⁿ/expJ(1000) is infinitesimal. | Pass | None |
| 1.3(a), rack types | All six dimensions 1; zero levels | Row has 1·2·1 = 2 elements; Bit has (2·1+2)·1·1·2 = 8; Col has 1+8 = 9; Axis has 18. Zero levels give Row = Axis = ∅; sum injections still have disjoint images. | Pass; positivity is only claimed for the fixed rack | None |
| 1.3(b), fixed rack counts | Named sizes | Row count = 2Q₂₀₀Q₄₅₀, versus Q₄₅₁; Col count = Q₅₀₀¹⁰⁰⁰ + 2(2Q₀¹⁰²⁴+2)Q₅₀₀⁶, versus Q₅₀₁. Both ratios are infinitesimal by C1, and both counts exceed 0. | Pass | None |
| 1.3(c), master | ℓ = 11; adjacent expJ exponents | log master = J⁸ log 11. Ratios to J⁷ and J⁹ are J log 11 and (log 11)/J. With expJ(7), ratio is log 11, finite: the stricter proposed upper gap fails as stated in the Check. | Pass | None |
| 1.3(d), deck | Arithmetic clamp at k = 24,width = 1,levels = 2 or 3 | First: stride 1, height(1) 12, cut(1) = side(1) = 11¹², product 11²⁴. Second: stride 0, cut 1, side 11²⁴, same product. Internally 12JW⁸/J⁸ = 12Q₀⁸¹⁹²/Q₂₀₀⁷ is infinitesimal. | Pass as an arithmetic clamp test | None |
| 1.3(e), tiles | d = 0,1,2; dyadic d | clog₂ values 0,0,1; radius values 12288,16384,2621440; length(0) = 1. Radius(1) = 2¹⁴; radius(2) < 2²². At m, exponent bound 20m³+8m ≤ m⁴ holds for infinite m. | Pass | None |
| 1.4(a), packet factors | Zero row/marker/bit/echo counts, width 0 | All corresponding function types have cardinality 1; stride = 0 gives step = 1 and Dummy card 1. Packet card = 1·1·1·1·1 = 1. | Pass | None |
| 1.4(b), block action | #S = 2,#P = 9,B = 3; B = 0; empty S,B > 0; infinite S | Copies 1, placed card 8, complement card 1; binary complement gives 4 transpositions plus 1 fixed point. B = 0 gives onBlock = id. Empty S gives divisor 0, copies 0, placed card 0. Infinite branch gives act = 1 by definition. | Pass | None |
| 1.4(c), chopping/observation | Torus point (1/12,0), cut 3, side 4; model action hρ(ω)=ω+ρ mod 5 | 4·3·(1/12,0) = (1,0) = 0 in the torus. pack(2,4) = (2,2), observed value 2+2 = 4; shift by 1 changes observation to 0 = 4+1 mod 5. Registers 2 and 3 with pods 2 and 1 have the same observation 4. | Pass; register is necessary | None |
| 1.4(d), internal forms | Transfer of previous finite identities; inert bit 1 | Both sides of transferred pack/observe give ★4 in the model; relay preserves the inert bit with output 1. Source internal radio uses the same action. | Pass | None |
| 1.5(a), information | #A = 2,#B = 3; A or B empty | Product: log 6 = log 2+log 3. Functions: log 9 = 2 log 3. Empty domain: log 1 = 0·log #B = 0. Empty codomain/nonempty domain: log 0 = #A·log 0 = 0. Product without nonemptiness would give 0 versus log 2. | Pass; nonemptiness is used exactly where needed | None |
| 1.5(b), information bounds | Bank with slips 2,flips 1; general Feedstock; fixed scales | Bank card = 2⁸ = 256 and info = 8 log 2 = 2·1·4 log 2. Feedstock with rooms 2 has info 3 info Feed. Fixed cells have info = 2|Row||Col|J⁸log ℓ + Q₅₀₀₀₀log 2 + info Reel, bounded by Slack₆₈₇₀₀₀₀₀₀ via C1–C2. | Pass | None |
| 1.5(c), cardinality from info | Singleton; empty set excluded | Singleton: exp(info)=exp 0=1=card. Empty: exp(log 0)=1 ≠ 0, demonstrating the need for nonempty before exponentiating. | Pass | None |
| 2.6(a), triangular inverse | [[2,1],[0,3]] over ℚ; empty blocks; zero ring | Product with [[1/2,−1/6],[0,1/3]] is [[1,0],[0,1]]. Empty blocks remove the corresponding terms. In the zero ring, identity and zero are equal and both products are that element. | Pass | None |
| 2.6(b), payload law | s = (−1,3),t = (1,5) over ℤ | st = (−1,−2); matrix product has top row (−1,−2). The opposite action would give delta 8. s² = (1,0), matching its matrix square. | Pass | None |
| 2.6(c), image iff | [[2,0],[0,1]] over ℤ versus ℚ; generic inverse blocks | Over ℤ determinant 2 is not a unit; over ℚ it is mat(2,0). For unit [[A,B],[0,1]], product with inverse forces C′=0,D′=1,AA′=A′A=1; conversely payload product has lower blocks 0,1. | Pass in both directions, including noncommutative R | None |
| 2.7(a), stir | A=[2],B=[3] on ℤ/5; empty contracted index | Both compositions multiply by 6 ≡ 1 mod 5. Empty sum gives the zero map on both sides. | Pass | None |
| 2.7(b), paint and tug | s=(1,1),t=(−1,0),row=(1,2); mod-5 payload (−1,3) | tug(st)(1,2)=(-1,3)=tug(t)(tug(s)(1,2)); opposite order gives (-1,1). Mod 5, hue (2,1) becomes (1,1); dot with registry (1,2) is 3, as is old hue dotted with tug-registry (4,0): 8 ≡ 3. | Pass; inverse/order conventions discriminate | None |
| 2.7(c), wreath coordinates | Two tiles, swapped; x=(01),y=(12) in S₃ | xy maps (0,1,2) to (1,2,0); yx maps them to (2,0,1). The squared move has components (yx,xy), agreeing with the destination-indexed library formula after a=c∘π⁻¹. | Pass; nonabelian test | None |
| 2.7(d), actor transport | Two tiles swapped, identity paints, x(0)=2,x(1)=5, initial register 7 | moveStroke at tile 0 is 5; left side sends (0,7) to (1,12); right side also sends it to (1,7+5)=(1,12). Actor log-card is log tileCount+info Cell ≤ m⁴+info Cell ≺ Slack₆₈₀₀₀₀₀₀. | Pass | None |
| 3.8(a), degree bound | Ordinary depth k=C; internal depth J⁸ | Ordinary upper log bound log C+C²log ℓ; internal bound log C+CJ⁸log ℓ. Dividing the latter by J⁸ gives (log C)/J⁸+C log ℓ, a bounded quantity. | Pass | None |
| 3.8(b), staff | Candidate kit with a ramified prime outside ★𝔅; supplied good kit | Bad candidate: Ram(p)=true, p∈★𝔅=false, hence Staff=false. Good candidate's three required predicates are true,true,true. A kit alone has only one of these obligations. | Definition discriminates | None |
| 3.8(c), (c′), unramifiedness | Galois examples ℚ(i), p=3 and p=2 | Disc = −4: 3∤−4 and inertia order 1; 2 divides −4 and inertia order 2. The bad-prime hypothesis excludes the second case. | Mathematics consistent; filed hypothesis changed | R03 |
| 3.8(d), (d′), root bound and ramification | ℚ(i),s={2}; internal degree estimate | R=log 2; bound log 2+log 2=2 log 2. Internally the bound divided by J⁸ is ≤ (log C+Σbad log p)/J⁸+C log ℓ, bounded. | Mathematics consistent | R03, R05 |
| 3.8(e), (e′), staff existence | Calibrates exponent d₀, moderate base ≤ Q₂₀₀^a | Resulting cost ≤ (Q₂₀₀^a)^d₀=Q₂₀₀^(a d₀), still a standard power. Without Calibrates no kit-existence conclusion is claimed. | Mathematics consistent; original conditional target must stay | R03 |
| 3.8(f), Serre specialization | ℚ; ℚ(i); ℚ(ζ₈); ℚ(√−7) | ℚ,s=∅: 0≤0. Others: 0.693147≤1.386294; 1.386294≤2.079442; 0.972955≤2.639057. For √−7 with s=∅ the false inequality is 0.972955≤0.693147. | Pass with ramification hypothesis; duplicate owner | R05 |
| 3.9(a), camp/menu | Standard prime 2; a prime above roof; ordering comparisons | 2≤roof, while p>roof makes membership false. T⁴/n = Q₇₀₀₀₀₀₀₀₀⁴/Q₁₀₀₀₀₀₀₀₀₀ is tiny at Ej₅₄ by C1,C4; G≤sharp follows Slack₆₀₀₀₀₀₀₀₀≤Q_K≤Ej₅₄. | Pass | None |
| 3.9(b), slot | (a,l,t)=(1,1,1); high slot | e^1≈2.71828>2, selecting default. High slot: 1/t=Q₁₀₀₀₀₀₀₀^(1/2), 1/l=Q₃₀₀₀₀₀₀, a=Q₂₀₀₀₀₀₀; all moderate at QS₁₀₀₀₀₀₀₀, first not moderate at any lower fixed QS_i. | Pass | None |
| 3.9(c), lane layout | Count model | With active card 2,facade card 3,addrPow 8: extra=ceil(8/6)=2 and Addr card=12. EPR contributes factor 1. | Pass | None |
| 3.9(d), rounding/count bounds | x=8,y=6; x=12,y=6; floor x at x=5 | 8≤12≤14 and 12≤12≤18. At floor 5: 4<5≤5. Fixed addrPow logarithm is Slack₆₄₉₉₉₉₉₉₇ log 2 between Slack₆₄₉₉₉₉₉₉₈ and Slack₆₄₉₉₉₉₉₉₇. | Pass; denominators positive | None |
| 3.10(a), filing | Spect=[0],[1],[2]; K0=0,1 | Spect cards 0,1,2: 0 fails nonempty; 1 fails even; 2 meets both and has bounded log 2. K0=0 fails 1≤K0; K0=1 passes this field. | Pass | None |
| 3.10(b), fits | Moderate field/staff at QS₂₀₀; bad-prime containment | Each old cost ≤Q₂₀₀^a≤Q₂₀₀₀₀₀₀₀₀^a; Ram(p)⇒p∈★𝔅⇒p∈menu. No additional prime-count theorem is used. | Pass | None |
| 3.10(c), lanes | log-card sum | log card lanes ≤2Slack₆₈₀₀₀₀₀₀₀+Slack₆₄₉₉₉₉₉₈₈≤Slack₆₄₀₀₀₀₀₀₀; exponentiating gives the promised Cloud bound. Spect=[2] contributes log 2, not 0. | Pass | None |
| 3.11(a), dock | Fieldwise shell+mooring; omit anchorage | Valid tuple contributes all nine station fields. Omitting anchorage leaves one required field absent; unit=1 and the price page alone do not form a dock. | Source definition consistent; supplier unresolved | R01 |
| 3.11(b), station recovery | A station tuple z | Split into shell/mooring and reassemble: all nine projections equal the original projections, hence station(ofStation z)=z. The same reversal recovers a dock. | Pass at source; supplier unresolved | R01 |
| 3.11(c), pocket | Camp G; competing scale of L₀ | For every standard n, v(G)^n/L₀ is infinitesimal and log H≥L₀. At scale L₀, log H≤L₀+1≤L₀² for infinite L₀, so log H does not exceed every standard power of L₀. | Pass; below-horizon is weaker than pocket | R01 for imported consequences |
| 4.12(a), fluency | Empty I; two equal rays k→k; independent coordinates k²→k | Empty product map rank 0; duplicated identity joint rank 1 versus sum 2; independent coordinates joint rank 2 versus 2. | Joint-rank convention correct | C01 |
| 4.12(b), scan | Empty I; abstract ranks (1,1,1) against 2 | Empty inequality 0+0+0≤0. Candidate rank tuple gives 3≤2, false, so the predicate is not universally true. Its quantifier order fixes c,d before all test data. | Pass as a predicate check | None |
| 4.13, stage | K0=1 versus 10¹²; finished settings | 10¹²≤1 is false; 10¹²≤10¹² true. Finish has (G,sharp,roomy)=(SlackS₆₀₀₀₀₀₀₀₀,EjS₅₄,false), exactly params(z). | Pass | None |
| 4.14(a), history | h<L_s≤G; boundary L_s=h; omitted scan | At L_s=h the strict test h<h is false. A purported witness missing SoundScan does not satisfy the conjunction, even with y=out(κ). | Source predicate correct; render supplier unresolved | R01 |
| 4.14(b), arrangement | Fixed k; filing K0=★k and K0=★(k+1); two concerts | Equality guard is true for first filing, false for second. ∀p∃d permits distinct d₀,d₁; ∃d∀p would require d₀=d₁ or another common witness. | Filed/source quantifier order preserved | R01 for station/album interface |

The scale proofs use the stated super-polynomial gaps, not just monotonicity: for example the tile estimate uses log Q₅₀₁ ≺ Q₀, whereas the successive Slack estimates use the decreasing index convention. The empty and zero cases do not justify dropping the nonempty conditions from information-to-cardinality conversion or internal finiteness from testability.

### Library and supplier resolution

These are declaration locations opened at the pins. Paths in this table are relative to the respective library repository.

| Object used | Pinned declaration/file | What was checked |
| --- | --- | --- |
| Residues | `ZMod`, `ZMod.card`, `Mathlib/Data/ZMod/Defs.lean:138,162`; `ZMod.val`, `Mathlib/Data/ZMod/Basic.lean:56` | ZMod 0 is ℤ; finite-card theorem has a Fintype assumption. |
| Matrices | `Matrix.det`, `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:62`; `dotProduct`, `Matrix.mulVec`, `Mathlib/Data/Matrix/Mul.lean:77,733`; `Matrix.GeneralLinearGroup`, `Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean:43` | Determinant's coefficient/index hypotheses; contracted sums; GL as units. |
| Finite counts | `Nat.card_prod`, `Nat.card_fun`, `Mathlib/SetTheory/Cardinal/Finite.lean:230,249`; `Function.Embedding.nonempty_of_card_le`, `Mathlib/Data/Fintype/EquivFin.lean:366` | Count products/functions, with the hypotheses used to construct place. |
| Permutations along an embedding | `Equiv.Perm.viaEmbedding`, `_apply`, `viaEmbeddingHom`, `Mathlib/GroupTheory/Perm/ViaEmbedding.lean:30,35,45` | Extension is the identity outside the embedding; the homomorphism is already supplied. |
| Block arithmetic | `Matrix.fromBlocks_inj`, `fromBlocks_multiply`, `fromBlocks_one`, `Mathlib/Data/Matrix/Block.lean:123,229,314`; `fromBlocksZero₂₁Invertible`, `invOf_fromBlocks_zero₂₁_eq`, `Mathlib/LinearAlgebra/Matrix/SchurComplement.lean:76,94` | Inverse is −A⁻¹BD⁻¹ in the upper-right block; the cited Schur section assumes a commutative ring, acknowledged by this design. |
| Semidirect products and shears | `SemidirectProduct`, `Mathlib/GroupTheory/SemidirectProduct.lean:50`; `mulAutArrow`, `Mathlib/Algebra/Group/Action/End.lean:243`; `Equiv.prodShear`, `Mathlib/Logic/Equiv/Prod.lean:321` | Actions and coordinate direction. |
| Wreath products | `TauCeti.PermutationWreathProduct`, `mul_left`, `inv_left`, `TauCeti.WreathProduct`, `imprimitiveToPerm`, `_apply`, `TauCeti/GroupTheory/Perm/WreathProduct/Basic.lean:90,98,104,122,464,469` | Destination-indexed product and action (i,x)↦(πi,a(πi)•x); conversion gives this roadmap's source-indexed action. |
| Galois/discriminant inputs | `IsGalois`, `Mathlib/FieldTheory/Galois/Basic.lean:54`; `NumberField.discr`, `Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean:40`; `not_dvd_discr_iff_isUnramifiedIn`, `Mathlib/NumberTheory/NumberField/Discriminant/Different.lean:191` | The last theorem uses a prime integer and the integral closure of ℤ; it identifies nondivisibility with unramifiedness in that ring. |
| Embeddings | `IsAlgClosed.lift`, `Mathlib/FieldTheory/IsAlgClosed/Basic.lean:365`; `NumberField.Embeddings.card`, `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61`; `PadicComplex`, `Mathlib/NumberTheory/Padics/Complex.lean:141` | Embeddings exist in the algebraically closed characteristic-zero target; their count is the degree. |
| Exponentials and prime count | `Real.exp_log`, `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:61`; `Real.exp_le_exp`, `Mathlib/Analysis/Complex/Exponential.lean:343`; `Nat.clog`, `Mathlib/Data/Nat/Log.lean:336`; `RiemannHypothesis`, `Mathlib/NumberTheory/LSeries/RiemannZeta.lean:186` | Positive logarithm inputs, ceiling convention, and identification of the hypothesis named by the prime-count supplier. |

The following groups resolve the external interfaces used in the design. References to an open roadmap name its pull request and current README; references to a board design name its actual file. Part I is the exception R01, not a missing object inferred merely from a failed text search.

| Supplier | Sections and readable evidence | Use resolved |
| --- | --- | --- |
| HyperfiniteLengthCategories | `packages/HyperfiniteLengthCategories/design/README.md`, §§2.4–2.5, 3.6–3.8, 4.9, 4.11 (headings at 159,204,248,301,340,382,442) | Internal types, transfer, index data, finite card, testability and legality. |
| HyperfiniteLengthCategoriesPartII | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, §§1.1–1.2, 2.6–2.7, 4.12, 5.14 | Growth relations and caps, scales, residue objects/smallness, light sets and scale sequences; the finite-type qualification is R02. |
| HyperfiniteLengthCategoriesPartIII | `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, §§3.12,4.15 (463,580) | Rank of maps, hyperfinite product maps and the zero result for an empty product. |
| HyperfiniteLengthCategoriesPartVI | `packages/HyperfiniteLengthCategoriesPartVI/design/README.md`, §4.13(e), line 507 | Packets on an index type, lanes with inert bits and relay. |
| RestrictionSpacesOfStations | PR 9131, `TauCetiRoadmap/RestrictionSpacesOfStations/README.md`, §§1.4–1.7 (135,159,181,212) | Kits/Calibrates; Galois internal station fields; stamps/Good; ambient data, settings, fits and params. |
| RestrictionSpacesOfStationsPartII | PR 9230, `TauCetiRoadmap/RestrictionSpacesOfStationsPartII/README.md`, §§1.1,1.2,1.4,1.6,2.7,3.13,3.16,4.18 (52,83,138,194,230,424,501,559) | Live slots, local matrices, sheets, canon, legal resY/fly, PricePage, Pages/trials/factories and Gauges. |
| RestrictionSpacesOfStationsPartIII | PR 9112, `TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/README.md`, §§0.14,2.7,2.12,2.13 (71,332,465,506) | Inertia at an embedding for Galois fields; grid actions; rooted plates/spans; rolling trials. Rebasing preserves G. |
| EllipticCurveEnvironments | PR 9292, `TauCetiRoadmap/EllipticCurveEnvironments/README.md`, §§1.1,4.12,4.13 (44,354,384) | Torsion-grid counts, ℓ≥11, C≥100, bad primes, jobs, adequacy, total complexity and i²=−1. The k=24 deck example is only a test of the clamp arithmetic, not a job satisfying this C bound. |
| InterpolationAtRetainedPlacesPartII | PR 9347, `TauCetiRoadmap/InterpolationAtRetainedPlacesPartII/README.md`, §1.1, line 71 | Every stage limit and all constants used by finish. |
| ExtractionOfGaussianFlags | PR 9330, `TauCetiRoadmap/ExtractionOfGaussianFlags/README.md`, §2.9, line 298 | The concert in the arrangement is its §2.9(b); its stackable test is §2.9(e), with proof §3.14(e). |
| RankAndOrderOfVanishing | PR 7620, `TauCetiRoadmap/RankAndOrderOfVanishing/README.md`, §4.1, line 590 | The effective count P(σ) at σ=1/2, and its RH-conditional theorem, as used by a filing. |
| ExplicitNumberFields | `TauCetiRoadmap/ExplicitNumberFields/README.md`, §0.7, line 730 on main | Stronger relative Galois bound, giving R05. |
| ArithmeticDynamics | `TauCetiRoadmap/ArithmeticDynamics/README.md`, §§5.36,5.36c, lines 7229,7288 on main | Wreath convention and the coordinate isomorphism. The move/actor specialization is distinct; the generic isomorphism remains this supplier's. |
| EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII | `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md`, §10.1, line 438 on main | Comparison only: non-Galois extension bound with log lcm(1,…,n). Since n divides that lcm, its last term is at least log n. |
| InterpolationAtRetainedPlacesPartIII and PartV | PRs 9349 and 9376, their respective `TauCetiRoadmap/<name>/README.md`, §3.11(f), line 392, and §5.27(c)–(d), lines 864–866 | Delivery is only explanatory here. Its existence constant precedes the soundstage, and the later proof keeps its named hypotheses. |
| RestrictionToSynchronizedIntervals | Filed §§12,15,17,18, board issue 42327; proposed numbering in `packages/RestrictionToSynchronizedIntervals/target.md:92` | Subject matter is present as filed work, but the cited designed interfaces and earlier merge position are not supplied: R01. |

Object searches covered residues/internal matrices, log-cardinalities, block triangular groups, semidirect/wreath products, station fields, joint ranks and sound scans, on main, the supplied open heads and the board. The matrix operations, embedded permutation action and wreath action are existing library objects. This design's internal transfers, fixed-scale information estimates, payload specialization and filing/history data are distinct constructions; the general discriminant theorem is the ownership defect R05. The generic wreath coordinate formula is already explicitly credited to ArithmeticDynamics in the route and supplier contract; it should continue to be treated as an imported formula, not a second implementation.

Overlap check: read RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIII, RestrictionSpacesOfStationsPartII, InterpolationAtRetainedPlacesPartII and ExtractionOfGaussianFlags; owners are respectively inertia/grid actions/rooted spans/rolling families, Delivered, sheets/printings/pages/Gauges, soundstages/finish, and concerts/stackable test. This roadmap owns the specialization to filings and the additional sound-scan/history predicates. The identically named racks, concerts, panels and albums of the interpolation family are different defined objects. The other two closest-roadmap lists were empty.

### Dependency checks

The supplied dependency check returned:

```text
candidate: RestrictionToSynchronizedIntervalsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartII (the intake inserts it when its design is accepted)
depcheck: 164 roadmaps, 946 edges, 0 problem(s)
```

The supplied section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 0 finding(s) against e9bed2bb3e7d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no reported UPWARD or CYCLE, and being absent from the merge order is not itself a defect for this design. These outputs do not resolve the unsigned citations in R04. The four-layer dependency chain otherwise has a mathematical direction: counts and cells feed the actions and lane bounds; field and lane bounds feed filings; filings and the imported station structures feed stages, histories and the arrangement predicate. No upward use of the later proof of the arrangement is required to define that predicate. There are no planned supplier additions to assess.

### Headline statements and downstream use

The README's headline results are the station-field degree/ramification/moderateness bounds, testability and the Cloud bound for lanes with the stage/finish interface, and the arbitrary-ring payload embedding/image with the move action. Its end-purpose predicate is the arrangement, expressly proved in Part VIII, not here. The proposed native-carrier payload statement is statable using the matrix/group declarations above. The general discriminant statement is statable but already owned elsewhere (R05). The internal-field, lane, stage, sound-scan and arrangement statements require the internal/station carriers of the named roadmaps, absent from the pinned libraries searched. No substitute theorem over arbitrary predicates is proposed.

There is no `Suggested.lean` in this design. Consequently there are zero sorried declarations to probe, no existing signature binders to `#check`, and no actual imports to accept or reject. At package stage the imported action laws must not become acceptance-test padding merely because they were listed in the design: `viaEmbeddingHom` and `viaEmbedding_apply` already supply those two facts. This is a design review, not a claim of a successful Lean build.

Downstream use: station-field/staff interface, 6 clauses: Galois job field → EllipticCurveEnvironments §4.13; degree bound → 3.8(a); unramified outside bad primes → 3.8(c)/(c′) with RestrictionSpacesOfStationsPartIII §0.14; root-discriminant bound → ExplicitNumberFields §0.7; kit existence hypothesis → RestrictionSpacesOfStations §1.4; moderate staff → 3.8(b),(e)/(e′). Original class-conditional wording must be restored by R03.

Downstream use: stage of a filing, 7 clauses: filing/ambient field/kit/K0 → 3.10(a)–(b); K0≥10¹² → 4.13 hypothesis; bar/n and the six camp scales → 3.9(a); light prime menu and marked q → 3.9(a); nonempty testable lanes/cardinality bound → 3.9(d),3.10(c); field fits → 3.10(b); soundstage and finish → InterpolationAtRetainedPlacesPartII §1.1 and 4.13. The constants match clause by clause.

Downstream use: arrangement predicate, 9 clauses: one real k≥10¹² → 4.14(b); filings with K0=★k → 3.10(a); all concerts → ExtractionOfGaussianFlags §2.9(b); a dock on exactly params(z) → 3.11(a); station and album → intended Part I §§12,18, unresolved at the cited design IDs (R01); rooted rolling trial and span → RestrictionSpacesOfStationsPartIII §§2.12–2.13; scope/kit parts/render/output pages → intended Part I §15 and RestrictionSpacesOfStationsPartII §3.16, with Part I unresolved (R01); Gauges and sound scan → RestrictionSpacesOfStationsPartII §4.18(c),4.12(b); lane moderateness/testability and equality with the output trial → 4.14(a). No proof of the predicate is silently substituted for its definition.

### Fidelity and source independence

Filed text: 15 sections compared; departures: R03.

| Filed section, board issue 42328 | Design location | Outcome |
| --- | --- | --- |
| 1 | 1.1 | Reworded; coefficients and index hypotheses retained. |
| 2 | 1.2 | Reworded; every fixed constant and gap retained. |
| 3 | 1.3 | Reworded; the named torsion point makes the current job interface precise without changing the field or bounds. |
| 4 | 1.4 | Reworded; block action includes the empty and infinite branches. |
| 5 | 1.5 | Reworded; nonempty product and finite array hypotheses retained. |
| 6 | 2.6(a)–(b) | Reworded with existing matrix/semidirect-product citations; additional general image result is separate. |
| 7 | 2.7 | Reworded; wreath coordinates retain ArithmeticDynamics §§5.36,5.36c and the Tau Ceti action. |
| 8 | 3.8 | Original (a),(b) carried; (c)–(e) strengthened by replacing the class hypothesis: R03. Additional (f) and primed consequences are distinguished. |
| 9 | 3.9 | Reworded; all camp constants and rounding conventions retained. |
| 10 | 3.10 | Reworded; P identified as P(1/2), with its given status and field of a filing retained. |
| 11 | 3.11 | Reworded; the Part I subject matter is retained, but its proposed section IDs are not yet a supplier contract (R01). |
| 12 | 4.12 | Reworded; both levels of existential/universal quantification and all Flies premises retained. |
| 13 | 4.13 | Reworded; K0 threshold and definitional finish equality retained. |
| 14 | 4.14 | Reworded; definition status and ∃k ∀z ∀p ∃d retained. |
| 15 | Relation to the manuscript, items 1–8 | Moved; comparison status, manuscript conclusions and distinction from the formal collection retained. |

The opening preserves the filed arithmetic end goals and the chain through Part VIII. The false testability sentence is inherited from the filed conventions, rather than a departure; R02 corrects its mathematics. The change in the currently cited inertia locator follows the same inertia statement to RestrictionSpacesOfStationsPartIII §0.14(a)(iii). That supplier's present Scope explicitly excludes the whole PlaceAPI class; the design's later-owner note does not authorize replacing the original class-conditional statements.

For wording, I compared the fourteen sampled statement blocks with the cited code, and five further passages: the exponential-gap route, the block-image route, the source/destination wreath convention, the Serre specialization, and the comparison with manuscript Theorem 3.82. Shared text was mathematical notation, declaration names and forced hypotheses; no copied prose, table, figure, exercise list or clause-by-clause prose paraphrase requiring a finding was identified. The main source is a collection of code modules rather than a chaptered exposition. Its module/import arrangement does not prescribe these four layers: matrix and information modules are grouped for cell bounds, actions for lane transport, and field/camp data for filings. Their needed order is enforced by §1.5 needing §§1.3–1.4, §2.7 needing §§1.3–1.5 and 2.6, §§3.9–3.10 needing the bounds, and §§4.13–4.14 needing the filing/station interfaces. The manuscript's §3.7 sequence is used for comparison, not copied as the build's contents.

Source independence: 19 passages compared with 3 sources; no non-mathematical wording reuse found. Largest share OAI26lib: 49 of the 50 target-locator records in the plan, and all 14 main README Locator paragraphs; the remaining target record is Serre1981. The separate manuscript comparisons use OAI26BSD. Contents/module arrangement compared with OAI26lib: dependency-based grouping, not a reproduction of an expository contents sequence.

Research link: OpenAI (2026), OAI26BSD and its formal collection, connect these packet, station and history constructions to the arrangement used by the stated elliptic-curve zero and rank results. The README and ER/Desk/Result.lean and Finale.lean supply that connection. The number-field input is Serre's 1981 Galois discriminant bound.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying these objects and results. They are mathematical finite-group, number-field and nonstandard constructions; their declared research use is the arrangement for the elliptic-curve results. Serre's background bound is in Publications Mathématiques de l'IHÉS 54 (1981), verified from the article. Native matrix/group foundations exist at the pins.

## Beyond the filed text

The additions are the arbitrary-ring payload image theorem 2.6(c); the independent root-discriminant target 3.8(f), which should become a citation by R05; the field/staff consequences (c′)–(e′) with hypotheses discharged; explicit finite/degenerate Checks and convention witnesses; the torsion-point choice needed by the current job supplier; and the expanded supplier/status explanations. The two-field versions of §3.8(c)–(e) are additional strengthenings that presently replace, rather than accompany, the filed targets (R03). All were reviewed with the rest of the design.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; say so in the report). No Lean command was run. The design has no acceptance file, and neither the pinned libraries nor the external source collection was rebuilt.
- Part I's eventual README identifiers, designed contracts and merge position cannot be verified from a triage recommendation. The filed antecedents are readable; the design-stage supplier is not present (R01).
- The claims of kernel-checked closed terms in the external formalization were checked as readable declarations with proof bodies and against the stated hypotheses, not by rebuilding its complete dependency graph. Their filed proved status has not been weakened.

Automatic checks set aside as false positives: the four line-32 references reported as absent from main/open work were `HyperfiniteLengthCategories §§4`, `HyperfiniteLengthCategoriesPartII §§1`, `HyperfiniteLengthCategoriesPartIII §12` and `HyperfiniteLengthCategoriesPartVI §13`. They occur in the explanatory old-to-new numbering paragraph, and the actual board designs supply §§2.4, 1.1, 3.12 and 4.13, respectively, as opened above. This does not excuse the unsigned operational prerequisites in R04. Neither gate reported a failure or a cycle to set aside.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "4e19f7c5ca91cf81084de120baa019ae10c9288c", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
