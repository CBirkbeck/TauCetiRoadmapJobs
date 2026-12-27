<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47462#issuecomment-8111120695 -->
Review (codex) of 5b7adf5

Verdict: needs_changes

**Source independence:** 26 passages compared with 3 sources (the 15 sampled targets, five further passages in §§1.1, 2.5, 2.8, 3.9 and 4.16, and six manuscript comparisons). No copied prose, translated passage, reused table or figure was found. OAI26lib has the largest share, 22 of 22 target-locator blocks (in addition to the separate manuscript-comparison locators). It is a module collection with imports rather than a conventional contents chapter: the examined module dependencies force transport → roost relay → request/setup → redemption → arrangement. In the roadmap these edges are explicit in §§2.5, 3.11–3.15, 4.16–4.18 and 5.20. The TSF contents (p. 15) and BSD contents (p. 12) were also compared; neither maps chapter-for-layer onto this design. The arrangement is mathematical dependency order, not a borrowed manuscript contents sequence.

**Research link:** The README links this request-to-station assembly to elliptic-curve rank and zeros and finiteness of Tate–Shafarevich groups. OpenAI (2026), OAI26lib Production.production and Main.arithmetic, carry the formal arithmetic assembly; OAI26TSF §§17–18 and OAI26BSD §3 give its stated manuscript comparisons. This records the sources' connection, not an independent verification of their entire arithmetic development.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying all three headlines and the central carriers. These are mathematical statements about internal length categories and arithmetic; Production.production and Desk.arranges provide the fit with the formal arithmetic programme. No independent refereed venue is asserted for OAI26lib, OAI26TSF or OAI26BSD.

1. **F01** (P1) Six supplier contracts cannot be resolved to available roadmap sections.

   An implementer cannot obtain several inputs to the request and the closing theorem from the sections cited in `packages/RestrictionToSynchronizedIntervalsPartVIII/design/README.md`. I checked main, the supplied open heads, the board package index and the actual package directories. The six owners below have filed targets and `target.md` files, but no readable design README or package README at those locations and no roadmap returned at an open head. Their names are also absent from `merge-order/ORDER.txt`. Thus this is not a claim that their mathematics or their filings do not exist: the proposed numbered supplier contracts have not been supplied.

   | consuming section and README line | missing supplier sections | material needed |
   | --- | --- | --- |
   | 2.4, line 254; 2.6, line 305; 3.12, line 490; 4.17, line 624 | RestrictionToSynchronizedIntervalsPartIV §§1.1, 2.4, 4.11–4.14, 5.15–5.16 | ribbons, guards, radix synchronization, tubes and budgets |
   | 3.10, line 427; 3.12, line 490; 4.18, line 657; 5.19, line 687 | RestrictionToSynchronizedIntervalsPartVII §§4.21, 4.22, 4.24, 5.25 | mesh and gain laws, upgrade, sound rolling and sound scan |
   | 4.18, line 657; 5.20, line 706 | RestrictionToSynchronizedIntervalsPartII §§3.8, 3.10, 3.11, 4.12–4.14 | filings, docks, scan, stage and Arranges |
   | 5.21, line 735 | SimultaneousArithmeticRealization §§3.15, 4.16, 4.17 | Audience, Hospitality, uniform fees and the effective prime bound |
   | 5.21, line 735 | GlobalAndLocalRegistersPartV §6.16 | delivery |
   | 5.21, line 735 | VerticalFluxReductionPartIII §4.18 | the flux reduction theorem |

   For quick corroboration, `packages/RestrictionToSynchronizedIntervalsPartVII/target.md`, lines 184–219 and 296–300, specifies the future rolling result and its use here; `packages/VerticalFluxReductionPartIII/target.md`, lines 366–385 and 560–565, specifies the future flux reduction. Neither is the cited README section. Resolve these imports to the actual sections when those supplier designs are available, preserve their filed ownership, and place this roadmap after them. Do not replace their work with six new plans here. If any input is instead genuinely an additional result, give it the explicit owned design-stage plan required for additions. The two existing `gaps` entries do not cover these imports.

2. **F02** (P2) The doubling theorem has been restricted to plain plates although the filed theorem covers arbitrary plates.

   The design loses the non-plain case of the filed statement. In §3.15(a), README line 547, and in `design/plan.json`, lines 873 and 875, the hypothesis is “plain plates”. The filed text §15(a), board issue 42334, asks for plates with the section page, without that restriction. This is not an obstacle in the source: OAI26lib, ER/Arrow/Activate.lean, `double`, lines 23–24, quantifies over `Plates plain` with the flag arbitrary, and its proof uses SectionPage and the width hypothesis.

   Remove “plain” from this clause and its plan hypotheses; retain the width and section-page assumptions. The resulting statement is exactly the source's general theorem, including `plain = false`. As a check on the distinction, doubling on the nonzero quotient ℚ²/ℚe₁ sends [e₂] to [2e₂] and has zero kernel; the denominator need not be zero. This repair restores the filed result rather than changing its status.

3. **F03** (P2) The identity and zero jam Check needs height-zero numerator zones.

   The Check in §3.14, README line 540, silently uses height(v(x)) = 0, although §3.14(a) assumes only plain plates and a grid action. Plainness sets the denominator to bottom; it does not impose the section page. The distinction is explicit in RestrictionSpacesOfStationsPartII, pull request 9230, `TauCetiRoadmap/RestrictionSpacesOfStationsPartII/README.md`, §1.4(b), line 145, versus §3.8(4), line 275. OAI26lib ER/Arrow/Jam.lean, lines 19–29, independently requires the graph-height field of a jam and does not assume SectionPage.

   There is a direct separating model. Starting with a numerator of height 0 and dimension 1, replace the gauge height by ht′ = ht + dim and its Lipschitz constant by lip + 1, leaving its rebate rate unchanged. The gauge inequalities remain valid: rank–nullity adds dim U to the left side of grading, and δ ≥ 0 allows this on the right. Plainness and the grid maps are unchanged. Both the identity graph and the zero-map graph now have height 1, not 0. State this Check for plain plates **with the section page**, or explicitly assume height(v(x)) = 0 for all widths. Then the two displayed graph heights are 0 as intended; leave the general definition of jam unchanged.

4. **F04** (P2) The knot Check treats existential spellings as fixed identity and zero spellings.

   The Check in §1.2, README line 157, incorrectly rejects (id, 0) solely from a nonzero pin of the ambient wire. A knot may use any spellings of those maps: OAI26lib ER/Shuttle/Send.lean, `Knot`, lines 94–97, existentially quantifies them. Take the trivial zoom and plain cable on a nonzero wire, and take X = x with numerator = denominator = 0. On this zero quotient object id = 0; the zero arrow spells both maps, and the knot equation is 0 = 0 even at an ambient pin u = 1. It is not the asserted equation out(1) = 0.

   Keep the negative control, but specify the trivial zoom on the ordinary nonzero line with numerator top and denominator bottom. There a spelling of id must act as id on the entire wire, a spelling of zero must act as zero, and at u = 1 the two sides are 1 and 0. The same example with U = top also makes the asserted image comparison a valid negative control. Nonzero ambient pins alone do not suffice.

5. **F05** (P2) The zero map can be invertible, and failure of bijectivity does not assert that every reverse map is a link.

   The second Check of §1.23, README line 219, says the zero map “has no inverse”. On the zero object it equals the identity and is its own inverse: 0 ∘ 0 = id₀. Moreover, omitting bijectivity does not turn the conclusion into a statement about every reverse map.

   Use the nonzero line over ℚ, a = 0, b = id and f = 0 instead. Then f a = b f = 0, f has no inverse, and the candidate reverse map h = id fails to link b to a: h b(1) = 1 whereas a h(1) = 0. This gives the intended negative control without a false zero-object assertion or an unspecified inverse. Clause (d) itself and its inverse calculation are correct.

6. **F06** (P2) The approximate-equilibrium proof gives a false strict bound for a zero-deviation path.

   The route for the planned PotentialGamesAndPriceOfAnarchy §1.4(c), README line 943, says every improving sequence has fewer than 2L/δ + 1 profiles. With one player, one strategy, C = Φ = 0, L = 0 and δ = 1, the sequence consisting of its starting profile has one profile; the asserted inequality is 1 < 1. The preceding path theorem explicitly needs at least one deviation, as the design's own Check at line 948 correctly observes.

   Replace that bound by “at most 2L/δ + 1 profiles”, treating the zero-deviation case separately when deriving it. For k ≥ 1 the stronger kδ < 2L remains correct; for k = 0 the weak bound holds. A nonempty bounded set of natural path lengths then has a maximum, so the last-profile argument proves (c) for arbitrary nonempty strategy sets, including the singleton example. No change to the planned theorem or its owner is needed.

7. **F07** (P2) Only loadRel has the full tube source as its domain and codomain.

   In §2.6(b), README line 301, columnRel, center, extra and loadRel are all said to go from H.Src(c) to M.Src(c). That makes the next two Runs statements ill-typed. OAI26lib ER/Desk/Pair.lean, lines 84–90 and 98–110, gives component relays first and forms their product only for loadRel.

   State the four domains separately: columnRel is from H.V(c.x)^Quota × H.V(c.y) to its M counterpart; center is from H.V(μ_s) to M.V(μ_s); extra is from H.V(cuff c) to M.V(cuff c); loadRel alone goes from H.Src(c) to M.Src(c). In a dimension-one component model with two quota indices these dimensions are respectively 3, 1, 1 and 4, so the distinction cannot be suppressed. The displayed Runs(columnRel, center, emitCols_H, emitCols_M) and Runs(loadRel, sockets, tube_H, tube_M) then have exactly the source's types.

8. **F08** (P2) The paint recipes omit the slot and matrix hypotheses used by their source constructions.

   A reader of §3.13, README line 502, is offered dresses of ev(s,x), br(s,A) and vx without the conditions that identify their graphs with the painted souvenirs or spelled maps. OAI26lib ER/Desk/Curtain.lean makes these inputs explicit: `velvetEv`, lines 40–43, takes Extra(s) and Width(x); `velvetBr`, lines 45–48, takes Live(s) and CheapB(A); `velvetVx`, lines 50–53, takes Pass(x,y,A). The branch paint proof applies Signed.br with both of its hypotheses, and the vx proof obtains its spelling from the descent supplied by Pass. A canvas by itself supplies neither of those facts.

   Add these conditions to the three recipes (and to their plan entry), using the live/plus implication where already provided by the supplier. Keep the final Dressed theorem for every roost: its actual guard and filled-cart constructions supply these conditions, as `velvetChoice`, `velvetPick` and `velvetJingle` in that same file demonstrate. This repairs the intermediate overclaim without weakening the filed headline or replacing the recipes.

**Summary.** The design needs changes: six imported suppliers lack the cited sections at an available head, and several local statements need corrected hypotheses or counterexamples. The formal sources support the three headline statements with the stated conditional statuses, but §3.15(a) narrows the filed doubling theorem. There are eight findings, one small correction and no format notes.

## C01 — The four proposed scalar and lattice declarations are padding in the acceptance file.

The Formal statements paragraph, README line 104, proposes four elementary route inequalities in `Suggested.lean`, while explicitly saying that the actual headline carriers are unavailable. These are the numerical Checks of §§3.10–3.12 and the modular-lattice calculation of §4.16, not the roadmap's headline theorems. The latter calculation is the pinned `sup_inf_assoc_of_le` after commutativity and U′ ≤ U; the two elementary real inequalities are algebra on their displayed hypotheses. Their truth does not test cables, requests, rolling, or arrangements.

Delete these four declarations from the planned `Suggested.lean`; keep the mathematics in the README and the explanation of the unavailable headline carriers in the module docstring. There is no Lean file in this design to edit or elaborate. This is a small correction under the padding rule, not a request to prove the four declarations in place.

## Verified sound

I read the five layers, all 22 numbered design targets, both planned additions, the conventions, supplier contracts, plan and manifest. There is no previous review to reconcile and no maintainer note. The design does not re-plan a roadmap already on main, restrict to selected primes, introduce executable computational work, or contain sorry'd data or `set_option`. Its target names are source locators written as such, not undeclared backticked Lean names. The only two backticked library declarations are resolved below.

The three headlines are §5.19 (∀ rooted plain plates, ∃ a rolling family with both soundness properties), §5.20 (the five named contracts imply Arranges with one real constant before the filing and concert quantifiers), and §5.21(a) (the rendering contract implies P(1/2) and Arranges). The extra §5.21(b) exposes PrismAPI and WAPI as hypotheses and is derived from the same supplier chain. The formal source files really contain the asserted closing terms; this is a source-reading result, not an independent build of the OpenAI development.

### Sources and the seeded sample

All 34 named formal files were obtained through the source service from the OpenAI repository at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. None contains `sorry`. All three works already have their single manifest entries; I added no replacement or duplicate entry. No source is flagged unverified in the design. These are Lean declaration locators, not printed theorem/page locators; page 1 in their text extraction is not a published page number.

| sampled target | opened OAI26lib locator, under EllipticRank | comparison |
| --- | --- | --- |
| 1.2 | Shuttle/Send.lean, Shuttle/send/Knot; Shuttle/Run.lean, graph_ok/run/send_image/send_preimage/run_comp | endpoint numerator and denominator equalities, small powers and graph transport agree; the added Check fails as R04 |
| 1.3 | Shuttle/Fold.lean, Fold/weight/combine/prodPow/powSwap; Shuttle/Relay.lean, Relay/patch/send_probe/Runs.inverse | lucidity, amplification, small indices and the two one-sided inverse equations agree |
| 1.23 | Desk/Style.lean, link_copair/link_neg/link_copi/link_eval/link_id/link_inv | closure statements agree; addition follows by distributivity; R05 concerns only the new Check |
| 2.4 | Desk/Roost.lean, Roost/notches/rowCount/rig/guards_small/play | four fields, SlackN_630000000, EjN_18, and height-zero plus guard invariance hypotheses agree |
| 2.6 | Desk/Pair.lean, runs_guard/loadRel/runs_tube | Client and Filled are present; component types require R07 |
| 2.7 | Desk/Carry.lean, Carry and all its listed laws, lines 17–66 | no scale ordering needed for add/sub/mul/div; b ≠ 0 required for div; ordering required for res and transit as stated |
| 3.11 | Desk/Request.lean, ask/bareV/bareLoad/dimV/dimTotal/target_ok/top_bound | source fields, signs, 1/1000, positivity and moderation agree |
| 3.13 | Desk/Dress.lean; Desk/Curtain.lean, velvet/velvetAlarm; Desk/Box.lean, velvetTube/dressed/valid_ask | final Dressed/validity theorem supported; intermediate recipes need R08 |
| 3.14 | Arrow/Jam.lean; AtHome.lean; Little.lean; Keeps.lean; Session.lean | jam fields and restricted-action kernel bounds agree; the added Check needs R03 |
| 3.15 | Arrow/Activate.lean, double/opener/start; Arrow/SetList.lean, Premiere.setup; Desk/Style.lean, good/setup | readiness tolerance and clean base agree; double is more general than the design, R02 |
| 4.17 | Desk/Ask.lean, scope/file/good_menu/meshSale | Rooted and rolling Sound occur in scope; receipt and the ask's fields agree |
| 4.18 | Desk/Redeem.lean, ratio/forwards/price/dock/album/history/redeemed | Rooted, Sound, Outcome, anchorages, Gauges and SoundScan are used in the appropriate clauses; normalization is by room dimension |
| 5.19 | Desk/Finale.lean, RebaseDone, lines 22–23; Desk/Exit.lean, rebase_done, lines 17–18 | existential witness contains both Sound and SoundScan, exactly as stated |
| 5.20 | Desk/Result.lean, Arranges, lines 20–23; Desk/Finale.lean, at_roost/at_playhouse/arranges, lines 25–54 | ∃k ≥ 10^12, ∀filing, ∀concert, ∃dock; all five theorem inputs present |
| 5.21 | Production.lean, production, lines 31–48; Desk/Premium.lean, luxury; Main.lean, arithmetic | production has Luxury as its explicit input; it obtains both effective prime counting and Arranges and uses the two named instances |

The manuscript comparison was checked at OAI26TSF Definition 17.16 and Theorem 17.17 (printed pp. 472–473; clause (ii) starts on p. 473), Definitions 18.1–18.2 and Proposition 18.3 (pp. 476–477), Theorem 18.5 and its minimax proof (p. 484); and OAI26BSD Theorems 3.65 (p. 88), 3.75 (p. 96), 3.80 (p. 102), 3.82 and its scale choices (p. 107). The text correctly treats these as comparisons, not as proofs of the formal-library contracts. In particular, the ordinary manuscript repetition theorem is not silently substituted for the particular chorus relay. The page 472 citation locates the beginning of Theorem 17.17; its cited clause continues on 473.

### Computed adversarial checks

The finite vector-space calculations below test algebraic laws and negative controls; they are not fabricated finite roosts satisfying the nonstandard scale hypotheses. The final three rows also test the quantifier and conjunction shapes against their actual definitions. They do not replace the source proof or cure R01.

| statement | instances tried | computed sides or outputs | result and change |
| --- | --- | --- | --- |
| 1.1, retraction and meets | first projection ℚ²→ℚ; U=ℚ(1,0), V=ℚ(1,1) | image(U∩V)=0; image(U)∩image(V)=ℚ; ranks 0 and 1 | a split mono is needed; inclusion ℚ→ℚ² with projection back gives equality |
| 1.2, graph and knot | R={(u,v):v−0∈ℚ}; also zero quotient on a nonzero wire | dom R=ℚ, vert R=ℚ ≠ 0; zero spellings give 0=0 at pin 1, while the Check asserts 1=0 | graph criterion correct; R04 |
| 1.3, patch additivity and inverse | two factors; wrong patch f↦f×id; f=g=id, f′=0, g′=id | wrong patch(2id)(0,1)=(0,1), twice patch(id)(0,1)=(0,2); correct power patch gives (0,2) on both sides; f f′=0≠id | the power and inverse equation exclude the wrong models |
| 1.23, link calculus | a=b=diag(1,2), f=diag(1,0); b′=diag(2,1) | f a(1,0)=b f(1,0)=(1,0); b′f(1,0)=(2,0); on object 0, 0∘0=id₀ | closure calculation sound; R05 for the zero-object Check |
| 2.4, guards and end cuts | finite guard-count analogue with factors 4,24,3,8,121; zero/top invariant cuts | product count 278784; depth estimate 4/log 2≈5.770780≤8; leakage at invariant ends 0 and 0 | arithmetic and convention agree; full rig uses the unavailable Part IV contract, R01 |
| 2.5, chorus relays | two copies of a one-dimensional space; listening at coordinate 0 | dimension 2·1=2; listen₀(a,b)=a; after swap it is b, e.g. (0,1) gives 0 versus 1 | block run of id cannot be a coordinate swap |
| 2.6, tube factors | quota size 2; component dimensions 1; zero cart | column dimension 2·1+1=3; center=1; extra=1; load=3+1=4; ev on (3,5) returns 5 | source factorization correct; R07 corrects domains; R01 for supplier availability |
| 2.7, carry and total division | high ε=res(1/Ej_20)≠0; low residue 0 | Carry(ε,0); Carry(1,1); high 1/ε=res(Ej_20) is not tiny below, low 1/0=0 | b≠0 essential; carry not injective; all signs and scale directions agree |
| 2.8, toll normalization | chorus size 2 and single-copy cost 3 | bottom toll 2·3=6; a top preimage with zero charge has toll 0 | chorus factor retained rather than silently omitted |
| 3.9, pool read | zero lock on nonzero U; identity lock as wrong variant | ker(0 restricted to U)=U, so read=out(U); ker(id restricted to U)=0, so read=0; 3 roll bits give 2³=8 | lock=0 matters; named high scale is EjS_50 |
| 3.10 and planned potential addition | e=2,3; one-player Φ(0)=1, Φ(1)=−1; singleton Φ=0 | exponent comparison: 32769>32768 at e=2, 9565939<14348907 at e=3; δ=3 gives −1≥−2; L=0 gives 1<1 in claimed profile bound | e≥3 is necessary for that power Check; fixed-coordinate conclusion checked; R06 repairs zero-length route |
| 3.11, request price | R=4,s=1,c=3,r=2,t=1000; bottom cut | Rc−s−rR=3 ≤ (t/1000)R=4; price(bottom)=toll(bottom)−toll(bottom)−0=0 | sign and normalization agree; R≥0 cannot be dropped (R=−1,c=r=2,s=0,t=1000 gives 0≤−1) |
| 3.12, scalar monotonicity | x=3,y=2,g=−1/2; zero and whole cut | max(x−y,0)=1; abs((y−x)−g)+max(−g,0)=1; deleting last term gives 1/2; endpoint amount=res(Ej_12) | both scalar terms and the chorus unit retained |
| 3.13, dress recipes | id on ℚ; attempted vx without Pass | graph input 2 is (2,2), not (2,0); supplied recipe requires the three proof inputs Extra∧Width, Live∧CheapB, Pass; those inputs are absent from the prose recipe | graph coating cannot be replaced by a top coating; R08 supplies source hypotheses |
| 3.14, restricted kernels and clean graphs | α=diag(0,1), U=ℚe₁ or ℚe₂; ht′=ht+dim | restricted kernel dimensions 1≤1 and 0≤1; at numerator dim 1, both id and zero graphs have ht′=1≠0 | stability/kernel law sound; R03 repairs jam Check |
| 3.15, doubling | quotient ℚ²/ℚe₁; contrasting characteristic 2 | [e₂]↦[2e₂], kernel dimension 0; over 𝔽₂, (id+id)(1)=0 and kernel dimension 1 | arbitrary quotient allowed with section page; arbitrary additive objects are not; R02 restores flag generality |
| 4.16, modular restriction | U=ℚ², v=ℚe₁, L=ℚe₂, U′=ℚ(e₁+e₂); then L=0 | without L≤U′, LHS=U′, RHS=L; with L=0 both sides 0; seat end dimensions 0 and amount | the required order hypotheses distinguish the correct law |
| 4.17, ask scope and menu | scale order; L=0, menu=1, U=2 | h=QS_400000000 < receipt=SlackS_600000000 < EjS_17; EjS_50≤EjS_17 is false; 0≤1≤2 | receipt is the lower scope; bounds agree; R01 leaves filing/scan providers unresolved |
| 4.18, redemption ratio | room dimension 4, T dimension 2, seat dimension 2, amount 4 | dim T/dim room=2/4=1/2; dim seat/amount=2/4=1/2; unnormalized 2≠1/2; endpoint ratios 0,1 | positive room and amount protect denominators; SoundScan used for history |
| 5.19, RebaseDone | actual witness roll(z); conjunction projections | source witness has two components (Sound=true, SoundScan=true); candidate (true,false) gives conjunction false | source definition and witness agree; supplier implementation cannot be resolved, R01 |
| 5.20, Arranges | k=10^12 and k=10^12−1; two filings and two concerts | threshold tests true and false; one k precedes 2×2=4 dock obligations, rather than four independently chosen k's | source preserves uniform quantifier order and both Album/History outputs; R01 |
| 5.21, effective prime bound | y=1,2 and C=1 | LHS 1, 1.30685281944; RHS 1, 4.05419301768 | forces C≥1; both displayed examples pass; production provides both conjuncts, subject to R01's missing imported steps |

### Ownership and suppliers

The pinned libraries are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. I searched by the objects (internal scale/length category, chute, shuttle, plates, roost, rolling contracts and bounded exact-potential paths), not just by the proposed names. No pinned implementation of these internal carriers or the three headline contracts was located. Generic modularity and powers are already supplied: `Mathlib/Order/ModularLattice.lean`, lines 152–165, declares `sup_inf_assoc_of_le` for a lattice with IsModularLattice and x≤z; `Mathlib/Algebra/Order/GroupWithZero/Basic.lean`, lines 609–617, declares `pow_lt_pow_right₀` with 1<a and m<n. The README's citations to these are accurate.

The main-roadmap examples read were PotentialGamesAndPriceOfAnarchy and RegretMinimizationAndEquilibria. PotentialGamesAndPriceOfAnarchy §1.1 and `TauCetiRoadmap/PotentialGamesAndPriceOfAnarchy/Suggested.lean`, line 43 (`IsExactPotential`), already provide exact potentials for arbitrary strategy sets. Its §1.2 is the finite-strategy improvement theorem, not the proposed bounded-potential approximate theorem; Layer 1 ends at §1.3. Thus the planned §1.4 is a genuine general addition in the right layer, with the single-function filed case retained as (b). Its mathematical proof is telescoping and a finite contradiction argument, not an executable algorithm. R06 concerns one sentence of its proof only.

InterpolationAtRetainedPlacesPartIII §2.4, pull request 9349 at b7018da, provides composition, products, tuples and action restriction. It does not supply the complete additive/copair/inverse package of §1.23. Keeping that addition here with its stated natural home is consistent with the rule for an owner still in an open pull request. Both `gaps` entries are declared and attached to their users; neither is an unwritten-addition defect at the design stage.

I read the current cited units of the 19 available open suppliers, PotentialGamesAndPriceOfAnarchy on main, and the nine local board designs named below. Their imported objects fit the uses, apart from the six absent suppliers in R01. Representative resolved interfaces are: GlobalAndLocalRegisters §5.15 (drop through a chute), ExtractionOfGaussianFlags §1.1 (powered objects and exchanges), RestrictionSpacesOfStationsPartIII §§2.9–2.13 (clients, costs, cuts, spans and rolling contracts), InterpolationAtRetainedPlacesPartIII §3.11 (Signed/Premiere/Delivered), VerticalFluxReductionPartII §§1.1–1.3 (request, setup, answer), and InterpolationAtRetainedPlacesPartV §5.27(c) (Delivered under its six inputs). Generality of stock actions, legality, scales and widths is retained, rather than replacing any of these by a finite model.

No second copy on main, conflicting open head, dropped cited id, or id available only in an open revision was found. The closest-open scopes were read at pull requests 9349, 9112, 9376, 9382 and 9347; the closest-main and closest-result lists contain no entries. Their scopes are respectively at `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md` line 878, `TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/README.md` line 558, `TauCetiRoadmap/InterpolationAtRetainedPlacesPartV/README.md` line 899, `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIV/README.md` line 955 and `TauCetiRoadmap/InterpolationAtRetainedPlacesPartII/README.md` line 825. These line numbers exclude the retrieval wrapper.

Overlap check: read InterpolationAtRetainedPlacesPartIII, RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartV, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlacesPartII; action links and Signed/Premiere/Delivered statements belong to Part III; quote/cart/span/rolling contracts belong to RestrictionSpacesOfStationsPartIII; the performance proof belongs to Part V; production and cold-slot construction belong to Part IV; playhouses and their parameters belong to Part II. This roadmap imports those and owns chute transport and the request-to-station assembly; §1.23 explicitly supplies only the missing link closure laws. The rolling implementation remains Part VII's named work, not a second construction here.

The dependency check returned:

```
candidate: RestrictionToSynchronizedIntervalsPartVIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 164 roadmaps, 955 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. This does not establish the existence of unresolved suppliers: the section check returned 114 UNRESOLVED rows, 83 for readable local board designs and 31 for R01's six suppliers. Its complete output is recorded below. No CYCLE, HELD, NO-NEEDS or UNSECTIONED row occurred. The Needs lists use explicit supplier section signs and have a forward construction order; the planned potential section and local §1.23 do not create a cycle.

### Downstream use and acceptance-file plan

Downstream use: RebaseDone, 4 clauses: rooted plain plates → RestrictionSpacesOfStationsPartIII §2.12(b); rolling-family type → its §2.13(a); soundness → its §2.13(b) and the planned witness cited from RestrictionToSynchronizedIntervalsPartVII §5.25; sound scan → RestrictionToSynchronizedIntervalsPartII §4.12 and the same §5.25 witness. The last two supplier implementations are unresolved in R01; OAI26lib Desk/Exit.lean supplies the source term, not a replacement roadmap owner.

Downstream use: conditional Arranges, 8 clauses: uniform real k≥10^12 → Delivered in InterpolationAtRetainedPlacesPartIII §3.11(f); filing with K0=★k → RestrictionToSynchronizedIntervalsPartII §3.10 (R01); concert → ExtractionOfGaussianFlags §2.9(b); valid request → §§3.11–3.13; setup → §3.15; hit for that concert → §4.16(c) using flux and the stackable test; station with Album → §4.18(d),(f) using the rendering contract; History → §4.18(e),(f) using Gauges and SoundScan. The dock/history carriers also depend on the absent Part II units, R01.

Downstream use: rendering implies P(1/2) and Arranges, 5 clauses: rendering → RestrictionToSynchronizedIntervals §6.17; PrismAPI and WAPI → PressureLawsAndTaggedPacketsPartIII §§3.8,4.9; P(1/2) and Uniform(K0) → SimultaneousArithmeticRealization §4.17(c) (R01); Delivered → InterpolationAtRetainedPlacesPartV §5.27(c), whose delivery input is GlobalAndLocalRegistersPartV §6.16 (R01); Arranges → §5.20 with RebaseDone and the flux reduction from VerticalFluxReductionPartIII §4.18 (R01). These are the clauses named by the README's headlines, not substituted downstream results.

The missing internal carriers require substantial supplier constructions, not a few simple definitions on native pinned carriers. This supports documenting the three headlines as unavailable in the future module docstring; none should be encoded through a free predicate. No `Suggested.lean` exists in this design, so there are zero sorried declarations to probe and no imported-module or binder-scope build result. The four proposed route-only statements were assessed by reading the pinned declarations and their definitions, yielding C01. Elaboration: not available (this lane does not elaborate). No Lean command was run.

Filed text: 22 sections compared; departures: R02.

## Filed text

All rows below refer to the filed text in board issue 42334. The original conditional statuses and the three assertions of a formal proof remain present; they were not downgraded because suppliers are unavailable. Renaming the source's band/ask/pass to rec/req/raise is explained in the conventions and does not change an object. The expected new potential section number is §1.4 at the end of its existing layer, instead of inserting into §1.2; this follows the addition rule while retaining the filed owner and both filed clauses.

| filed section | design location | disposition |
| --- | --- | --- |
| 1 | 1.1 | reworded; legal-family power clause retained |
| 2 | 1.2 | reworded; new Check corrected by R04 |
| 3 | 1.3 | reworded; both one-sided inverse hypotheses retained |
| 4 | 2.4 | reworded; readiness and Signed retained |
| 5 | 2.5 | reworded; chorus amplification retained |
| 6 | 2.6 | reworded; component-domain addition needs R07 |
| 7 | 2.7 | reworded; division and transitivity hypotheses retained |
| 8 | 2.8 | reworded; chorus factor retained |
| 9 | 3.9 | reworded; named scale equalities already occur in the filed route and imply its bounds |
| 10 | 3.10 and planned PotentialGamesAndPriceOfAnarchy §1.4(b) | reworded; arbitrary-strategy single-function theorem retained beside generalization |
| 11 | 3.11 | reworded; rate and target remain separate |
| 12 | 3.12 | reworded; synchronization, exact middle invariance and validity retained |
| 13 | 3.13 | reworded; source hypotheses need spelling out, R08 |
| 14 | 3.14 | reworded; action and clean-graph conditions retained; new Check needs R03 |
| 15 | 3.15 | NOT CARRIED in full: (a) excludes non-plain plates, R02 |
| 16 | 4.16 | reworded; room bound, meet and dimension hypotheses retained |
| 17 | 4.17 | reworded; rolling soundness retained |
| 18 | 4.18 | reworded; normalization and history assumptions retained |
| 19 | 5.19 | reworded; same formal-proof status and Part VII owner |
| 20 | 5.20 | reworded; all five hypotheses and uniform quantifier order retained |
| 21 | 5.21(a) | reworded; rendering remains the explicit assumption |
| 22 | What the manuscripts state | moved and reworded; all six comparisons retained |

## Beyond the filed text

The design adds §1.23 as a separate closure target, §5.21(b) with two explicit assumptions, the general cost-game version and approximate-equilibrium consequence beside the filed single-function addition, the residue-place comparison, negative controls and numerical Checks, explicit supplier-number mappings, and the four proposed Lean route inequalities. These were reviewed as additions; they are not evidence that the filed targets may be removed. The substantive new errors are R03–R08; C01 addresses the proposed acceptance-file padding.

Source independence: 26 passages compared with 3 sources (the 15 sampled targets, five further passages in §§1.1, 2.5, 2.8, 3.9 and 4.16, and six manuscript comparisons). No copied prose, translated passage, reused table or figure was found. OAI26lib has the largest share, 22 of 22 target-locator blocks (in addition to the separate manuscript-comparison locators). It is a module collection with imports rather than a conventional contents chapter: the examined module dependencies force transport → roost relay → request/setup → redemption → arrangement. In the roadmap these edges are explicit in §§2.5, 3.11–3.15, 4.16–4.18 and 5.20. The TSF contents (p. 15) and BSD contents (p. 12) were also compared; neither maps chapter-for-layer onto this design. The arrangement is mathematical dependency order, not a borrowed manuscript contents sequence.

Research link: The README links this request-to-station assembly to elliptic-curve rank and zeros and finiteness of Tate–Shafarevich groups. OpenAI (2026), OAI26lib Production.production and Main.arithmetic, carry the formal arithmetic assembly; OAI26TSF §§17–18 and OAI26BSD §3 give its stated manuscript comparisons. This records the sources' connection, not an independent verification of their entire arithmetic development.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying all three headlines and the central carriers. These are mathematical statements about internal length categories and arithmetic; Production.production and Desk.arranges provide the fit with the formal arithmetic programme. No independent refereed venue is asserted for OAI26lib, OAI26TSF or OAI26BSD.

## Not verifiable

- The six supplier README sections in R01 are unavailable. Their target filings are readable, but are not evidence of approved section ids and interfaces. This is a completed check of their absence, not an allegation that the filed mathematics is false.
- The external formal development was read, not built. Absence of `sorry` in the 34 opened files does not certify all imported modules, axioms or the toolchain.
- Lean elaboration and scratch one-tactic executions are not available in this lane. This is a design review with no `Suggested.lean` file; no passing elaboration is claimed.

Automatic checks set aside as false positives: the 83 exact UNRESOLVED rows below whose supplier is HyperfiniteLengthCategories (4), HyperfiniteLengthCategoriesPartII (16), HyperfiniteLengthCategoriesPartIII (21), HyperfiniteLengthCategoriesPartV (2), HyperfiniteLengthCategoriesPartVI (1), VerticalFluxReduction (4), VerticalFluxReductionPartII (14), RestrictionToSynchronizedIntervals (12), or RestrictionToSynchronizedIntervalsPartIII (9). Their cited units were opened in `packages/<supplier>/design/README.md`; the section checker searched main/open heads and did not see these local designs. The other 31 UNRESOLVED rows remain R01. No other automatic refusal was set aside.

The complete section-check output follows; its diagnostic path denotes the candidate's eventual repository location.

| section-check output |
| --- |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategories §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategories §4.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: VerticalFluxReduction §2.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: VerticalFluxReduction §2.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervals §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §5.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:285: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:285: RestrictionToSynchronizedIntervalsPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:285: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIII §5.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIV §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIV §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:330: HyperfiniteLengthCategoriesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:330: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:330: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: RestrictionToSynchronizedIntervalsPartIV §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: VerticalFluxReductionPartII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: HyperfiniteLengthCategoriesPartII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: HyperfiniteLengthCategories §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: RestrictionToSynchronizedIntervalsPartVII §4.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: VerticalFluxReductionPartII §2.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: VerticalFluxReductionPartII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIV §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIV §4.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIV §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartVII §4.22: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: VerticalFluxReductionPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:508: VerticalFluxReduction §2.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:508: VerticalFluxReductionPartII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:536: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:561: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:561: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:561: VerticalFluxReductionPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:561: VerticalFluxReductionPartII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: HyperfiniteLengthCategoriesPartIII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: HyperfiniteLengthCategoriesPartVI §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: VerticalFluxReductionPartII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: HyperfiniteLengthCategoriesPartV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: RestrictionToSynchronizedIntervals §5.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: RestrictionToSynchronizedIntervals §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: RestrictionToSynchronizedIntervalsPartIV §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §5.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §5.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §6.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §6.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervalsPartII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervalsPartII §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervalsPartII §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervalsPartVII §4.24: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:687: RestrictionToSynchronizedIntervalsPartII §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:687: RestrictionToSynchronizedIntervalsPartVII §5.25: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervals §6.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervals §6.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §3.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §4.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: VerticalFluxReductionPartII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: GlobalAndLocalRegistersPartV §6.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: HyperfiniteLengthCategoriesPartV §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: RestrictionToSynchronizedIntervals §6.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: SimultaneousArithmeticRealization §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: SimultaneousArithmeticRealization §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: VerticalFluxReduction §3.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: VerticalFluxReductionPartIII §4.18: no roadmap has that name |
| sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ExtractionOfGaussianFlags (#9330 at 33b19a5); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlaces (#9373 at 88480e4); ObstructionToMixingPartII (#9331 at d9348c3); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); ExtractionOfGaussianFlagsPartVI (#9390 at 7a6c6d1); InterpolationAtRetainedPlacesPartV (#9376 at 71a381e); ObstructionToMixingPartIII (#9311 at d047899); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RankAndOrderOfVanishing (#7620 at 12317da); SamplingFromExpandingNetsPartII (#9109 at e04776a); SimultaneousArithmeticRealizationPartV (#9168 at 09c1f2f); SimultaneousNearMinimizers (#9204 at bb345ef) |
| sections: 114 finding(s) against 0385967eca9b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block) |

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "5b7adf5fd8762608d3dd2854294c5783bd09e830", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartVIII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
