# Design report: ActivationOfProjectedProducts (DESIGN-ActivationOfProjectedProducts)

Files written: `packages/ActivationOfProjectedProducts/design/README.md`, `packages/ActivationOfProjectedProducts/design/plan.json`, `packages/ActivationOfProjectedProducts/sources.toml` (cited_for and the OAI26lib version note updated), this report.

## What the design covers

Part I of the ActivationOfProjectedProducts family: the *letter supply*, in five layers whose minor ids are the filed section numbers (triage G1).

| Layer | Sections | Subject |
| --- | --- | --- |
| 1 Symbols and charts | 1.1, 1.2 | environments, roots, names and declarations by recursion on the level, split pads, "uses"; charts, legality, soundness, the filters along charts, support, based/scoped tests, Enabled |
| 2 Chart prices | 2.3, 2.4, 2.5 | mixing convexity, cold scaling/limit and the stitch inequality for every kit; raw chart prices (a)–(h); leads, taxes, the extended increment and neutrality |
| 3 Traces and test values | 3.6, 3.7, 3.8 | fast(n), traces, bills; limits, test values, valid tests, feet, convergence; the order calculus |
| 4 Independent parts, steps and entropy | 4.9, 4.10, 4.11, **4.15** | start traces and independent parts; savings and steps; entropy at a foot; **disjoint sums of traces (new, triage G4)** |
| 5 Roots | 5.12, 5.13, 5.14 | permutations, codes, seats, batches; rosters and the identity of rig prices; the comparison with OAI26TSF §8.4 |

plan.json: 14 targets (one per section with a statement; 5.14 is a comparison and is not a target), 22 Checks, no gaps. `validate_plan` (the design lane's validator, run with the worker's Python) returns `[]`.

Suppliers: PressureLawsAndTaggedPackets (content PR, read at its head) §§1.1, 1.6, 1.7, 1.8, 2.2; PressureLawsAndTaggedPacketsPartII (content PR, read at its head) §§1.1, 1.2, 1.3; PressureLawsAndTaggedPacketsPartIV (accepted design, package under review on the board, not yet a content PR) 1.1, 2.2, 2.3(a). All three are earlier in the merge order (lines 62, 535, 537). PressureLawsAndTaggedPacketsPartIV is cited without a sign on *Needs:* lines and in Dependencies ("PressureLawsAndTaggedPacketsPartIV 2.2"), because a signed id of a board-only roadmap fails the section check; sign them when it becomes a content PR. Its README was read at the head of its package pull request on the board (c166497).

## How the triage items were applied

- **G1 (ids).** Minor id = filed number; filed §14 is 5.14 (closing comparison in Layer 5, as PressureLawsAndTaggedPacketsPartII does with its 3.12); G4 is the new 4.15 (it needs 4.10 and 4.11, so it cannot be a clause of 4.9). Conventions carries the mapping table. Every filed clause label is kept.
- **G2 (supplier ids).** PL: filed §1(a) → §1.1, §2(a) → §1.6, §2(b) → §1.7, §2(c) → §1.8, §5(a) → §2.2, §4 (WAPI) → §2.1 (named only in Downstream consumers). PL-II: filed §§2–3 → §§1.2–1.3; filed "§§1–2" of §10(a) (records at core) → §§1.1–1.2. The site core is stated in PressureLawsAndTaggedPacketsPartII §1.1; ArithmeticTensorProductFormulaPartX §2.4 recalls it from there (its README: "Owned elsewhere and recalled here: PressureLawsAndTaggedPacketsPartII defines … core …"), so the triage's pointer to ATPF-X filed §5 for core resolves to PL-II §1.1. PL-IV: filed §§1, 2, 3(a) → 1.1, 2.2, 2.3(a).
- **G3 (kit facts K1–K5).** Read in the PL-IV package README:
  - K1, the identity of slopes (filed §2(a)): PL-IV 2.2 states it for every kit (API bullet "the desk of a ready reel": slope e(x), ent of f = H(f), H(f) the cold price under send(1, f)). **Cited**, not restated (row `cited:` below).
  - K2, mixing convexity (filed §3(a)): PL-IV states only the flow law convex for every kit (convexity in one shift, 2.3(a)); not the s-mixture inequality. **Owned here**, 2.3(a), T2.
  - K3, cold scaling and cold limit for every kit (filed §3(c)): PL-IV states them only inside Probing, for the setup of a kit with an estate under WAPI (its 2.3(b)). **Owned here**, 2.3(c), T2.
  - K4, chart prices as prices of the rig's configuration, and the cold-minus-fin bound (filed §10(a)): not in PL-IV. **Owned here**, 4.10(a), T2.
  - K5, prices of isomorphic reels (filed §12(c)) and the identity of rig prices (filed §13): not in PL-IV. **Owned here**, 5.12(c) and the identity of 5.13, T2.
  Scope and ownership records this, so that a later revision of PressureLawsAndTaggedPacketsPartIV does not state them a second time. No K-item assumes an estate, WAPI or a Galois field. Each T1 route names the T2 clauses it uses ("T1 given …").
- **G4 (disjoint sums).** Stated as 4.15, with a padding clause (a), sums of bills (b), values (c), simultaneous steps (d), entropy (e), and the start-trace corollary (f). The route was checked step by step; one hypothesis had to be added (see the pass, row 4.15(b)). Filed §§9(d), 10(e), 11(d) stay as filed with their own routes.
- **G5 (generality).** Every statement is for every environment; no estate, WAPI, PrismAPI, Galois hypothesis or prime restriction. The optional class packaging was not adopted: the statements are made for the kit's flow, as filed.
- **G6 (chosen values).** Conventions, "Chosen values and junk values": q_τ is the unique limit, the saving `Filter.limUnder`, the split pad through the unique first name, codes a chosen code with statements for every code.
- **G7 (statuses).** As filed; see the Filed text table.
- **G8 (one direction).** Parts II–V, SAR and SFP are named only in the Summary, Downstream consumers and Scope; no *Needs:* line names them. The dependency check finds exactly three supplier edges (PL, PL-II, PL-IV; a scratch call of `depgraph.supplier_edges` lists no other).
- **G9 (presentation).** The README never calls itself a restatement; OAI26TSF is cited by printed number and page (Section 8.4 p. 193; Definitions 8.30, 8.31, Example 8.32 p. 194; Definitions 8.33–8.37, Example 8.38 p. 195; Definition 8.39, Theorem 8.40, Realization p. 196; proof from p. 197; Proposition 8.43 p. 203; Assumption 8.62 p. 222; checked at OAI26TSF lines 9566 (page 193 marker), 9597 (§8.4), 9642, 9646, 9656, 9669, 9684, 9689, 9695, 9706, 9718, 9730, 9738, 9769, 9795, 10117, printed running heads equal to page positions). OAI26lib is cited by path and declaration name, not by line.

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(i) names of one level | constant names at levels 0 and 1; two level-n names with one argument | constant map is the argument at every level; levels(n) : Ω → Levels(n) is onto (embed/left), so equal arguments give equal names | true as filed; fails across levels | Check "constants are arguments at every level" |
| 1.1(ii) a name at the top level | c = ∅; c = {r}; c = {a}, a of level 1 | ∅: f constant, level max ∅ = 0, constant name; {a}: level-1 names read the pads of level-0 names, so sym_a | true | "(level 0 when c is empty)" made explicit; Check "using no spot" |
| 1.1(iii) uses | u ∩ v with x, y agreeing on u ∩ v | z = x on u, y elsewhere: z agrees with y on v ∖ u and on v ∩ u (x = y there) | true | res clause written with its hypothesis "arg_a uses u" (as in LX/Canvas.lean, res) |
| 1.2(i) soundness | {a} alone; ∅; {r}, {r′} | {a}: arg_a uses only level ≤ n spots, none in {a}, so constant: not legal, not sound; ∅ sound | true | Check "a declaration alone is never sound" |
| 1.2(ii)–(iii) support | illegal a, #Pad_k = 1 and ≥ 2 | #Pad = 1: pad_a constant, supported everywhere; ≥ 2: pad_a uses c only if a ∈ c, so never supported | true; distinguishes support from finite use | Check "finite use is not support" |
| 1.2(a) units | D = 2, Z = 4, slope log 2 | rate = 0.346574; variant Z/D gives 1.386294 | convention pinned | Check in 2.4 |
| 2.3(a) mixing | s = 0, s = 1; T = X = Y | s = 0: T = X, inequality Q(a, X) ≤ Q(a, X); s = 1 likewise | true (equalities at the ends) | none |
| 2.3(b) dilation | x = 0, x < 0 | x∗T, y∗T, ((1−s)x+sy)∗T is an s-mixture for all real x, y (read at depth t → R shifted by xt, yt) | true on all of ℝ | none |
| 2.3(c) cold scaling | w = 0; exact(d, f) at starts 0 | w = 0: 0∗Y reads at depth 0 lie below reveals(0), cost 0 = 0·Q; Q(cold, 0, exact(d, f)) = max(d, 0)·ent(f) | true | Check "convexity in one depth at cold" |
| 2.3(d) stitch | exact(d+e, f) from exact(d, f), exact(e, f), d, e ≥ 0, cold, starts 0 | both sides (d + e)·ent(f) | sharp, consistent with (c) | Check "sharp on one read" |
| 2.3(d) degenerate | T = X stitched from X and solid(X)@0, b = 0 | Q(v, a, X) ≤ Q(v, a, X) + Q(cold, 0, solid(X)@0) = Q(v, a, X) + 0 | consistent | none |
| 2.4(g) ready identity | one spot, u = 1, d = 0, e(p) = log 2 | actual q = 0 (read below reveals); formula would give −0.693147 | hypothesis u ≤ d needed (present) | negative-control Check |
| 2.4(g) c = ∅ | empty context | q_∅ independent of u; (g) reads q_∅(v,u,T) = q_∅(v,s,T) | true | filed Check kept |
| 2.4(e) Lipschitz | d = u | q(T + exact(u, f)) ≤ q(T) and ≥ q(T) by mono | equality, consistent | none |
| 2.4(f) rigidity | z = d | conclusion = hypothesis together with (e) | consistent | none |
| 2.4(h) additivity | c ⊆ d with Y = 0 | q_d(T) = q_c(T) + q_(d∖c)(0) = q_c(T) | true | none |
| 2.5(b) neutrality | ∅ ⊆ {r}, T = 0, w = 1, e(r) = log 2 | inc_({r}) = w·e(r) − w·e(r) = 0 = inc_∅; root tax 2w·e(r) would give −0.693147 | true; tax convention pinned | Check "the empty test on a root chart" |
| 2.5(b) w = 0 | u = −2w = 0 = −w | 2.4(f) needs u < d, unavailable | hypothesis w > 0 used by the route | kept (no counterexample sought) |
| 3.6(a) fast(n) | fast(0); fast(2) on {κ(0) ≤ κ(1)} and {κ(1) ≤ κ(0)} | fast(0) = ⊤ proper; first set eventual (κ(1) ≥ κ(0) for each κ(0)), second not | order of scales pinned: last scale first | Check "which scale goes first"; z ≥ w² eventually along far |
| 3.6(a) horizon finer | induction | s ∈ fast(n+1) ⇒ for slow-most d the section lies in fast(n) ⊆ horizon ⇒ s ∈ tick(horizon) = horizon (PL-IV 2.2) | true | none |
| 3.6(ii) credits | v finite vs cold | credit(v) on both sides, credit(cold) = 0 | true | none |
| 3.6(iii) r = 0 | 0∗T exact, κ = 0 | all reads at depth 0, start 0: q = 0, offset 0 | 0 = 0·bill | none |
| 3.7(b) lower bound at every clock | clocks with w(κ) < 0 | route: a function eventually bounded below with "F(y) < a ⇒ eventually F < a" tends to its infimum over all clocks, so F ≥ limit everywhere | true at every clock | none |
| 3.7(c)/(d) | r = 0; roots(s, d) on start(s) | p(0∗X) = p(X@0) = 0; p(roots(s,d)) = d·Σe(r) | consistent | Check "all-roots foot" |
| 3.8(d) knowledge vs appending | start({r}), e(r) > 0, exact(1, sym_r) and exact(0, sym_r) | known (depth-0 parts agree); appending at fee 0 would make the valid test of value e(r) bid 0; fee e(r) works (Lipschitz with e_c(sym_r) = e(r)) | knowledge ≠ free appending | Check in 4.9 |
| 4.9(b) start values | the empty test on start(s), Σe > 0; s = ∅ | bill on c ⊇ R(s) = −w·Σe → −∞: no limit, not a foot; s = ∅: bill 0, empty test a foot | true; non-example | Check "the empty test is no foot" |
| 4.10(b) savings | foot roots(s, 1) of start(s) | gap(t∗roots(s,1)) = tΣe − tΣe = 0, saving 0 | consistent | none |
| 4.10(d) step | step of start(s) on (roots(s,1), 0) | charge Σe; bill_step(0, cons(t, κ)) → tΣe − tΣe = 0 | B = 0 becomes a foot | Check "a step that makes the empty test a foot" |
| 4.11(a)–(c) entropy | constant f; d = 0; root symbols on start(s), rates log 2, log 3 | H = 0; p(A@0) = 0; H(sym_r) = e(r); tuple log 6 ≈ 1.791759 = sum | subadditivity sharp here | Checks "constants", "root symbols" |
| 4.15(a) padding | pad(start(s)) at (d, w, z, …) | frozen d∗0 = 0, fee d·0 + wΣe: bill of start(s) at (w, z, …) | true; limits transfer both ways (rest∘cons(d,·) = id) | Check "padding a start trace" |
| 4.15(b) bills add | τ = start({r}), σ = start({r′}), c = d = {r, r′}, X = Y = exact(0, sym_r), w = 1, e = log 2, e′ = log 3 | left −w·e′ = −1.098612; right w·e − w·e′ = −0.405465 | **false without a hypothesis** | added: roots of c in roots(τ), roots of d in roots(σ) (as the route of filed §9(d) has); negative-control Check |
| 4.15(d) steps add | order(A+C, B+D) | = (A + B@0) + (C + D@0) as multisets; charges and savings add by (c) | true | none |
| 4.15(f) corollary | τ ⊕ pad^m(start(s)) vs τ + s; step_σ(0, C) | rows A_j + 0 = A_j, fees + 0, earnings + 0; charge p_σ(C@0) = 0, saving gap(s∗C@0) = 0, so step_σ(0, C) = pad^(m+1)(start(s)) | data equal | none |
| 5.12(a) action | S₃ on one colour: π = (0 1), ρ = (1 2), ω(c, i) = i | act_(πρ)(ω)(c,1) = 2 = act_ρ(act_π ω)(c,1); act_π(act_ρ ω)(c,1) = 0 | right action confirmed (Lean's Perm product is composition) | Check "the action is on the right" |
| 5.12(d) extension | roots of different colours; I = ∅ | no colour-changing π exists; I = ∅: π = 1 | hypothesis colour(x_i) = colour(y_i) needed (present) | Check "colours must match" |
| 5.13 rosters | one-desk roster, f = id; empty context | H = e(d)·D/Z = rate(d), = value at t = 1 of (c); empty context: both sides prices of empty contexts | consistent with 2.4(g), 4.11 | Check "a one-desk roster" |
| Context (all) | standing hypotheses | PL-IV 1.1 is for every flow with the flow laws; PL-IV 2.3(a) for the setup of every kit; PL-IV 2.2's desk of a ready reel for every kit: no estate enters | generality as filed | none |
| Duplication by object | Mathlib/Tau Ceti for iterated filters, recession, monotone convergence, permutation extension | Mathlib `tendsto_atTop_ciSup`, `ConvexOn.slope_mono_adjacent`, `ConvexOn.continuousOn`, `Equiv.Perm.exists_extending_pair` exist at the pin (cited); Tau Ceti `TauCeti.recessionConstant` (Analysis/Convex/Recession/Constant.lean) is a one-variable upper limit, another object than 2.3(d) | no duplication | Scope "Already in the library" |

## Notions moved down from later roadmaps

None: no section needs a later roadmap.

## Proposed Part IIs

None. Remark for the board: the "calculus of reels" clause that the ActivationOfProjectedProductsPartII triage (its G3) asked of PressureLawsAndTaggedPacketsPartIV is not in that roadmap's package README; this roadmap therefore owns its kit facts K2–K5 (above), and ActivationOfProjectedProductsPartII can cite 2.3, 4.10(a), 5.12(c) and 5.13 for them.

## Gaps

None. plan.json `gaps` is empty; every prerequisite is a pinned Mathlib declaration, a section of PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII or PressureLawsAndTaggedPacketsPartIV, or an earlier target.

## Sources

- OAI26TSF and OAI26lib were already in `sources.toml`; the README cites nothing else. The missing OAI26lib files named in the filed Source lines were read through the sources service into a scratch manifest (the package manifest keeps its single OAI26lib key): LEX Split, Canvas, Support, Stitch, Stamp, Raw, Join, Rename, Price, Fast, Prefix, Tap, Bid, Knowledge, Declare, Start, Gain, Shuffle, RenameChart, Seat, Roster, Deploy, and DeskTheory ReelIso and Decode; the others were already cached.
- **Could not read:** `lean/OAI/NumberTheory/EllipticRank/LEX/Enlarge.lean` (the service answered "unrecognised file, not a document"). It backs 4.9(a), whose route is written here; its declarations are not named in the README. No `needs-references.toml` request was filed: the OAI26lib key is certified through another file, and nothing in the design depends on the file's text.
- Declarations checked in the extractions of the files (each file has its own extraction; the numbers are lines of the .lean file, extraction line − 4): LX/Env.lean (Env 16, Name 87, First 153, split 161), LX/Support.lean (Key.Legal 56, Chart.Sound 68, charts 72), LX/Price.lean (fast 30, Chart.inc 55, tapsAt 68, Trace.bill 100, Limit 106, Valid 123, Good 130, gap 140, gain 144, step 148, Discount 155, Knows 160), LX/Mix.lean (Mix 23, Q_mix 112, Q_stitch 161), LX/Stitch.lean (Stitch 17), LX/Neutral.lean (inc_sub 165), LX/Raw.lean (Spot.rate_eq 23), LX/Gain.lean (bounded 53), DT/Kit.lean (Kit.H_eq 193, Kit.e_eq 197, inside the filed range 165–197), DT/Roll.lean (Roll.lower 247, the filed line). The filed line ranges of the LX files fall inside the files.
- Classical citations: the facts of the letter supply (declarations, charts, traces, bills, test values, feet, entropy at a foot, rosters) originate in the collection; standard facts used (continuity and slopes of convex functions, monotone convergence, extension of injections to permutations, filters) are cited to Mathlib at the pin. Statements taken to be new with the collection: all of Layers 1–5 except the cited Mathlib facts; 4.15 is written here from OAI26TSF Theorem 8.40(3).

## Ownership against open work

- `roadmaps grep -i --readme-only` for "split pad", "sound chart", "extended increment", "entropy at a foot", "letter supply", "stitched from": no match on main or in any open roadmap pull request. "roster" matches only ArithmeticTensorProductFormulaPartIV and ArithmeticTensorProductFormulaPartVII (rosters of regret minimization, a homonym).
- Board packages: the consumers ActivationOfProjectedProductsPartII–PartV, SimultaneousFeasibilityOfPrices I–IV and SimultaneousArithmeticRealization I–V exist as board targets/packages and cite this roadmap by filed number; none restates its objects (the ActivationOfProjectedProductsPartII triage maps "Part I §n" to the ids this design adopts).
- `scratch/overlaps.md` is not provided, and `roadmaps overlaps` has nothing to say of a roadmap not yet in a pull request.

## Dependency check

```
candidate: ActivationOfProjectedProducts is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
depcheck: 105 roadmaps, 480 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at fa88cf9)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (it does not check Mathlib names on this host; those were checked by hand at the pin: `Filter.atTop`, `Filter.map`, `Filter.Eventually`, `Filter.Tendsto`, `Filter.bind`, `Filter.limUnder`, `ConvexOn`, `ConvexOn.continuousOn`, `ConvexOn.slope_mono_adjacent`, `tendsto_atTop_ciSup`, `Equiv.Perm`, `Equiv.Perm.exists_extending_pair`, `Finset`).

## For the package stage (Suggested.lean)

The kit-dependent statements rest on flows, contexts, stations and kits, which are not carriers of the pinned libraries (as PressureLawsAndTaggedPackets records). Statable at the pins: 1.1(i)–(iii) over an abstract symbol structure (roots with finite nonempty alphabets, kinds with Arg/Pad/Out types, names by recursion on the level, Uses, First, split), 3.6(a) (fast(n) on ℕ → ℝ: proper, coordinates tend to infinity, translations and positive dilations, the iterated-limit clause), and 5.12(d) (permutations of colour-indexed roots extending injections and fixing a finite set). Plan.json proposes names under the namespace ActivationOfProjectedProducts.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §1 Environments, roots, declarations, symbol space | 1.1 | reworded ((ii) "level 0 when c is empty" and (iii) the res clause's hypothesis made explicit, as in the library) |
| §2 Charts, legal declarations, soundness, support | 1.2 | reworded; the identity of slopes in (a): cited: PressureLawsAndTaggedPacketsPartIV 2.2 (API, the desk of a ready reel). It states, for every kit and ready reel x, slope e(x) and ent of f = H(f), the cold price under send(1, f) = record(core(1), f): the filed statement exactly; the filed T2 outline (DT/Kit.lean) is the library's route to it |
| §3 Mixing convexity; stitch inequality | 2.3 | same (statuses (a), (c) T2; (b), (d) T1 given (a), (c)); "Known:" ConvexAnalysisAndDuality §2.4 kept as a comparison sentence |
| §4 Raw prices on a chart | 2.4 | same; filed Check kept; status T1 given 1.2(a) and 2.3(a), (c) |
| §5 Leads, taxes, extended increment, neutrality | 2.5 | same |
| §6 Clocks, traces, bills | 3.6 | same |
| §7 Limits, test values, valid tests, feet | 3.7 | same |
| §8 The order calculus | 3.8 | same ((d) "appendable at every common depth" written as "A@d may be appended to B@d at fee 0 for every d") |
| §9 Start traces, enlarging, independent parts | 4.9 | same |
| §10 Savings and steps | 4.10 | same ((a) T2, the rest T1) |
| §11 Entropy at a foot | 4.11 | same; filed Check kept; "Known:" EntropyAndSourceCoding §1.1 kept as a comparison sentence |
| §12 Permutations; codes, seats, batches | 5.12 | same ((c) T2) |
| §13 Rosters | 5.13 | same (identity T2, rest T1 given it) |
| §14 The manuscript and the differences | 5.14 | reworded: item 9 now also names 4.15 (the disjoint sums added by triage G4), since "a trace is enlarged only by a start trace" would be false beside it; "in this part" → "in this roadmap" |

Citations of other roadmaps follow the filed text to the ids those roadmaps have now (G2 above): PL Part I §§1(a), 2(a)–(c), 5(a) → PressureLawsAndTaggedPackets §§1.1, 1.6–1.8, 2.2; PL-II §§1–3 → PressureLawsAndTaggedPacketsPartII §§1.1–1.3; PL-IV §§1, 2, 3(a) → PressureLawsAndTaggedPacketsPartIV 1.1, 2.2, 2.3(a); ArithmeticTensorProductFormulaPartX §5 (Scope, modular prices of a scene) → its §2.5, which recalls PressureLawsAndTaggedPacketsPartII §1.13, named in Downstream consumers. The family chain of the filed Scope (Part II §15(c), Part III §16, Part IV §§1(d), 8(b), 13(b), 17, Part V §§4, 5(e), 9(d), 14(c), (d)) is carried in prose in Downstream consumers and in the Summary, without ids of roadmaps that do not exist yet; the activation inequality is named as "the family cites as Part II §15(c)". The end goal of "Why it matters" opens the Summary.

## Beyond the filed text

- Section 4.15 (disjoint sums of traces, triage G4), with the padding clause and the hypothesis on the roots of the charts in (b) that the pass showed necessary.
- Checks: 1.1 (constants at every level; using no spot), 1.2 (a declaration alone; finite use is not support), 2.3 (convexity in one depth at cold; sharp stitch), 2.4 (ready identity needs u ≤ d; units), 2.5 (empty test on a root chart, tax convention), 3.6 (order of scales), 3.7 (all-roots foot), 4.9 (empty test is no foot; knowledge vs appending), 4.10 (a step that makes the empty test a foot), 4.11 (root symbols), 4.15 (padding; charts sharing a root), 5.12 (right action on S₃; colours), 5.13 (one-desk roster).
- Conventions: the numbering table, homonyms, chosen values, conventions with witnesses; the definition of isomorphic reels moved from the filed Notation into Conventions.
- Scope: the record of the kit facts owned here (G3) and the boundaries with SimultaneousArithmeticRealizationPartIII (realization), SimultaneousFeasibilityOfPricesPartIII (invariance under permutations, thawing) and PressureLawsAndTaggedPacketsPartV (decks).
- Proof-route details: 4.10(b) applies `tendsto_atTop_ciSup` to s ↦ gap(max(s, 0)∗A), monotone on ℝ.

## Doubts about the filed text

- None on the mathematics: every Check above agrees with the filed statements, and the library declarations checked say what the filed text says.
- The filed Mathlib names were "located in a copy of Mathlib that is not the revision the collection pins": all four exist at this roadmap's pin (Analysis/Convex/Continuous.lean line 203, Analysis/Convex/Slope.lean line 31, Topology/Order/MonotoneConvergence.lean line 121, Logic/Equiv/Fintype.lean line 156).
- LX/Enlarge.lean (filed Source of §9) could not be opened; the filed status T1 of §9 stays, and its route is written in the README.
