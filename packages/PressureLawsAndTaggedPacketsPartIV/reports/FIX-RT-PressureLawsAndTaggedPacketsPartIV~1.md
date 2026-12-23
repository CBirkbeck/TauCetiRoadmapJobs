# FIX-RT-PressureLawsAndTaggedPacketsPartIV~1

Repair of red-team round 1. Pass a (RT-PressureLawsAndTaggedPacketsPartIV~1a) found no finding: three
small corrections C01–C03 and two format notes N01–N02. Pass b (~1b) found one finding F01 (P2), three
small corrections C01–C03 and two format notes N01–N02. ~1a/N01 and ~1b/N01 are the same note.
Files changed: `packages/PressureLawsAndTaggedPacketsPartIV/README.md`,
`packages/PressureLawsAndTaggedPacketsPartIV/additions/width-increment-cone.md` (N01 only) and
`packages/PressureLawsAndTaggedPacketsPartIV/sources.toml` (the files of OAI26lib now cited, under the
existing key). `Suggested.lean`, `metadata.toml`, `design/plan.json`, `additions.json` and the `.lean`
units are unchanged.

## RT-PressureLawsAndTaggedPacketsPartIV~1b/F01 (P2) — applied

Verified. The structure `Lab` (OAI26lib DT/Lab.lean, file lines 79–120;
extraction lines 83–124) has the ten fields the review lists, and the README stated only base and anchor. The
review's eight sentences match the fields, with one point the review left implicit: the laws
quantify only over legitimate pairs, and the pairs produced by exact, shallow and diff are legitimate
automatically.

Old → new (2.2, bullet *Labs and kits*): "the laws base (…), prod, pull, mono, free, convex, anchor (…),
exact, shallow and diff" → each law stated with its hypotheses. Mix_s on tapes is defined. The flavour
is renamed φ in this bullet, since w names the tape. The simple lab's laws are derived.

Pattern repaired, the same defect in 2.2 (a definition that names a library object without stating it):
- *Mobility*: "match (the library's relation Match)" → matching stated. Two configurations match when
  finitely many amendments reach a common configuration from each. An amendment adds record(m, g) at a
  mix site m of two sites at which g is already held (DT/Recover.lean, Amend, Match). Matching valid
  configurations have equal costs (Match.cost).
- *Hot lab*: "translated … by the library's translator" → each query (d, l, f), l = (F, U, k), becomes
  the k arena tests (F, p^j·U, h, ω_(n,j)∘f, 0, d − h), where p^j·(d − h)·q₁ ≤ log p on U. The words
  ω_(n,j) are defined recursively, and the cost is independent of j (DT/Translator.lean, RC/WCompiler.lean).
- *Mounted price*: "its mounted price … (Lab.mount)" was undefined. It is now stated as the horizon limit
  of the metered bill (DT/Meter.lean, DT/Mount.lean). The Junk-values convention is extended to match.
- *Rails*: "M_(ta) the scaling of M_a" made exact (Roll.lean, Scaled), and "the cold price of sending f
  one unit forward" → "the cold price of x under send(1, f)" (Chase.lean, H: `x.price .cold (send 1 f)`).

A Check now separates a lab from the plausible wrong model. It is the price C_φ(x) + #(queries of w),
which satisfies seven laws and fails exact, shallow and diff. 2.2's Needs line and Layer 2
Dependencies gain PressureLawsAndTaggedPackets §§1.3, 1.4, 1.6, 1.7 and PressureLawsAndTaggedPacketsPartII 1.1.
The supplier contracts and the Locators were updated to match. The Boundaries bullet needed no change: no
definition of 2.2 now rests on an unstated library object. The intermediate objects of routes stay the
library's, as that bullet says.

Library files read for this repair (openai/math at 25d68c0, through the sources service, all under the
existing manifest key OAI26lib): DT/Lab.lean, DT/Ready.lean, DT/Recover.lean, DT/Translator.lean,
DT/ScanFee.lean, DT/CompilerEq.lean, RC/WCompiler.lean, DT/Run.lean, DT/Mount.lean, DT/Meter.lean,
DT/Roll.lean, DT/Chase.lean, DT/Capital.lean.

## Small corrections and format notes applied

- ~1a/C01: added one "Compared, not used" paragraph to 4.8 (SieveMethodsAndPrimePatterns §0.11a,
  GeometryOfNumbersAndQuadraticArithmetic §4.1) and one to 5.10 (ArithmeticTensorProductFormula §1.2(c),
  SpectralPointsOfPlacedTensors §8.1). The contract lines that send the reader there are now true.
- ~1a/C02: in Scope and in the LowRankRandomizedAndTensorApproximation §3.6 contract, "Its case N = {e}" →
  "Its case N = {e}, U = {0} … for sets containing 0" (recomputed below).
- ~1a/C03 together with ~1b/C02: 2.2's Needs line now lists PressureLawsAndTaggedPackets §§1.6 and 1.7, as
  well as PressureLawsAndTaggedPacketsPartII 1.1. The Conventions say that sites, 0, core(r) and Mix_t on sites
  come from PressureLawsAndTaggedPacketsPartII 1.1, and the Part II contract gains a 1.1 entry.
- ~1a/N01, ~1b/N01: `stdGaussian` → `ProbabilityTheory.stdGaussian` in the needs line of
  `additions/width-increment-cone.md`. It is declared at the pin in Mathlib
  Probability/Distributions/Gaussian/Multivariate.lean, line 64, inside `namespace ProbabilityTheory`.
- ~1a/N02: the 3.6 manuscript comparison again says "by O(M^(−1/2))". OAI26RHE extraction lines
  10762–10765 claim e_final = O(M^(−1/2)) with the mask min(r − T, √(MT)).
- ~1b/C01: the Summary no longer says that Parts V–XII are "planned to build packet estimates on these
  instances". Parts XI and XII are earlier in the merge order and supply 1.1(c), (f) and 4.8(c), so the
  suppliers paragraph now names them. Only Parts V and X are named as planned consumers, because their
  filed texts cite Part IV §1 and §8(c). The classes are described as hypotheses of the base roadmap's
  statements, among them its destruction theorem (PressureLawsAndTaggedPackets §5.8: Laws, Harvest and
  Rebates under WAPI).
- ~1b/C03: the 4.8 Check "The integers" now says that 1 is the floor of the definition. Without it,
  [−1/2, 1/2) gives 1/2, the least possible.
- ~1b/N02: "builds", "builds on" and "are written on" in Downstream consumers → "is planned to build
  (on)" and "are planned on". None of these consumers has a README on the board, only a filed target. I
  used "planned", not the review's "is filed to", because "filed" refers to the board process.

## Adversarial pass (new and changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Lab laws against the library's `Lab` | each of the ten fields | hypotheses: base needs x valid; prod needs both pairs legitimate at the same h; pull is along a bijection β ≃ α; mono needs both pairs legitimate; free needs x to hold g at p; convex needs three legitimate pairs plus Mix_s on configurations and on tapes; anchor needs legitimacy at h and h′; exact needs x to hold f at core(h) and core(d); shallow needs (e, l, f) ∈ w with d ≤ e; diff needs (d, l, f), (d, l, g) ∈ w | the README matches the library | stated |
| Legitimacy of the extended pairs | exact, shallow, diff | f held at core(h) is given or follows from (e, l, f) ∈ w; f − g is held wherever f and g are | "every pair named is legitimate" adds nothing false | none |
| Simple lab | cost = C_φ(x) | base and anchor hold by definition; prod, pull, mono (y good, since x + y is valid), free and convex are the cost laws; exact, shallow, diff hold with equality | a lab for any ports | stated |
| Check: counting model | α = {∗}, one label l with Val(l) = ℤ, w = {(0, l, 0)} | the cost is C(x) + 1; adding the same query gives C(x) + 2 > C(x) + 1 (shallow with d = e = 0, exact with d = h, diff with f − f = 0); #(w∘pr₁ + u∘pr₂) = #w + #u; #(w∘e) = #w; Mix_s keeps sizes | 7 laws hold, 3 fail | Check added |
| Matching | x = record(core 0, id) + record(core 2, id), t = 1/2 | Mix_(1/2)(core 0, core 2, core 1) (PressureLawsAndTaggedPacketsPartII 1.1(ii)); mono gives C(x) ≤ C(x + record(core 1, id)); convex with free gives C(x + record(core 1, id)) ≤ ½C(x) + ½C(x) = C(x) | equal costs, as Match.cost says | stated |
| Matching, non-example | x = record(p, id) on #α ≥ 2, q ≠ p | x holds only constant maps at q (PressureLawsAndTaggedPacketsPartII 1.2, Check), so no amendment from (p, q) adds record(m, id) | an amendment needs the map held at both sites | none |
| Translator: choice of j | p = 2, U ⊂ {1 < q₁ < 2}, h = 0, d = 1 | j = −1: sup of 2^(−1)·q₁ is 1 > log 2 ≈ 0.693147, refused; j = −2: sup 0.5 ≤ 0.693147, allowed; every j ≤ −2 allowed | j exists because U is bounded | stated |
| Translator: words | n = 0, 1 | ω_(0,j) has value e_(F,p^j U)(val(ghost_j∘f)) = ghost_j(proj_(F,U)(f)) by the lifted projection of PressureLawsAndTaggedPackets §1.4; ω_(1,j) has value (x(j) − x(j−1)^p)/p = (Dx)(j) | agrees with WLabel.eval_word | stated |
| Translator: window | U positive, so U ⊂ {a < q₁ < b} with a > 0 | p^j·U ⊂ {p^j a < q₁ < p^j b}, a positive cell inside a slab, so a window of PressureLawsAndTaggedPacketsPartIII 1.2 | valid tests | none |
| Mounted price at t = 0 | a ready reel | metered bill = C_φ(c_s + send(h, π)) − q_s by base; its horizon limit is the price under send(h, id), equal to the price under 0 at an anchor h (Run.lean, Anchor.free); lab's price = price(0) − price(0) = 0 | agrees with Lab.pay_zero | stated |
| Mounted price, exact test | t = exact(d, f) | m(t) = send(d, f), w(t) = 0 | agrees with Meter.lean, stage_exact | stated |
| Scope / contract: far-point case | ℝ², S = {0, (0, 1)}, e = (1, 0), U = {0}, U′ = S | gaussianWidth({te, 0}) = t/√(2π); limit ∫_C h_S dγ = ½·gaussianWidth(S) = ½·(1/√(2π)); times √(2π): w(S ∪ {te}) − t → 1/2; W of the triangle (0,0), (0,1), (t,0) is (1 + t + √(1 + t²))/2 = t + 1/2 + o(1) | true for 0 ∈ S | C02 applied |
| Far-point case without 0 | S = {(0, 1)}, U = {0} ⊄ S | the case N = {e}, U = {0} needs U ⊆ U′ = S, which fails | "for sets containing 0" is needed | C02 applied |
| 4.8 Check: integers | T = [−1/2, 1/2), ρ = 1/2; ρ < 1/2 | T is in the closed ball of radius 1/2 and its translates partition ℝ; for ρ < 1/2, [−ρ, ρ] has length 2ρ < 1 = vol T | least 1/2 without the floor, 1 with it | C03 applied |
| 4.8 compared paragraph | SieveMethodsAndPrimePatterns §0.11a; GeometryOfNumbersAndQuadraticArithmetic §4.1 on main | §0.11a: "lattice-point counts by successive minima and by volume", Henk's bounds; §4.1: "SieveMethodsAndPrimePatterns §0.11a owns Henk's lattice-point bounds and Davenport's estimate" | true | added |
| 3.6 rate | OAI26RHE 3.4.24 | e_final = O(M^(−1/2)) by the mask min(r − T, √(MT)); upper tail ∫_(MT)^∞ √(MT) dr/r² = M^(−1/2) | true | N02 applied |
| Summary | base §5.8; filed texts of Parts V, X, XI, XII | §5.8 takes WAPI, Laws, Harvest, Rebates; Parts V and X cite Part IV §1 and §8(c); XI and XII are earlier in the merge order and are cited here | true | C01 applied |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | PressureLawsAndTaggedPackets §§1.3 and 1.4 | yes, head of its pull request (4300cfd) | yes | words, cuts and values; W(A), ghost_j, D, the lifted projection, A_inf |
| 2.2 | PressureLawsAndTaggedPackets §§1.6 and 1.7 | yes, same head | yes | probes (d, l, g) with Val(l) an abelian group; Can; contexts |
| 2.2 | PressureLawsAndTaggedPackets §1.5 (now also for labels) | yes, same head | yes | labels l = (F, U, k), U a positive cell; proj |
| 2.2 | PressureLawsAndTaggedPacketsPartII 1.1 | yes, the board design of that package | yes | sites, 0, core(r), Mix_t on sites with 1.1(ii) |
| 2.2 | PressureLawsAndTaggedPacketsPartIII 1.2 (now also for tests) | yes, the board design | yes | tests (F, U, x, w, h, d), windows, cost(c, ts) |
| 4.8 (compared) | SieveMethodsAndPrimePatterns §0.11a; GeometryOfNumbersAndQuadraticArithmetic §4.1 | yes, main | yes | comparison only, not on the Needs line |
| 5.10 (compared) | ArithmeticTensorProductFormula §1.2(c); SpectralPointsOfPlacedTensors §8.1 | yes, heads of their pull requests (f8019b2; the head checked out for #6836) | yes | the far-point limit; W as the first intrinsic volume |

## Checks

Elaboration, run from the content checkout (`lake env lean` on
`packages/PressureLawsAndTaggedPacketsPartIV/Suggested.lean`): exit 0, five warnings, all
`declaration uses 'sorry'` (lines 77, 87, 129, 138, 148), and no error. The file is unchanged. No Lean name
was added to or removed from the README: the new names in 2.2 (Match.cost, Translator.cost_eq, WLabel.test
and so on) are OAI26lib locators in plain type, not backticked claims. So the elaborated signatures supplied
with this job still apply, and no new `#check @name` comparison was needed.

Dependency check:

    depcheck: 103 roadmaps, 452 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
    sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` lists only the two addition units, SieveMethodsAndPrimePatterns §0.12 and
LowRankRandomizedAndTensorApproximation §3.6, both written by this package. No Lean name is unresolved.

Ownership: matching of configurations, labs with their ten laws, the translator and the mounted price
were searched by object (`roadmaps grep` over main and the open heads, and the board designs of Parts
II and III). No other owner was found; this roadmap already owns labs, the lab's price and hot labs
(Scope and ownership).

## For the maintainer

- No section id changed, and no name that another roadmap cites changed. The 2.2 definitions are now
  determined, and the statements of 2.3, 2.12, 4.12 and 5.11 about every kit are unchanged in wording.
- 2.2 now also cites PressureLawsAndTaggedPacketsPartII 1.1, in the same bare form as the other Part II
  and Part III ids. Those parts are board designs, and the form was settled in the earlier repair.
- The questions for the human reviewers in both passes (licences, machine-written sources) list no
  finding, and nothing was changed for them.

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| §2 (kits, estates and the setup) | 2.2 | reworded: the filed "a lab at a flavour prices reels under tests" is stated precisely (ten laws, mounted price, lab's price), mobility "with slope e" through matching, and the hot lab through its tests; no filed statement changes |
| §6 (the harvest) | 3.6 | same; the manuscript comparison again carries the filed rate O(M^(−1/2)) |
| §8 (tilings and lattice points) | 4.8 | same statements; the Check on ℤ is reworded, and a comparison with SieveMethodsAndPrimePatterns §0.11a is added (the filed Needs names it) |
| §10 (slope sectors) | 5.10 | same statements; a comparison with ArithmeticTensorProductFormula §1.2(c) is added |

No filed statement is corrected.

## Beyond the filed text

- 2.2: the ten laws of a lab, Mix_s on tapes, matching and amendments, the metered bill and the mounted
  price, the translated tests of the hot lab, and the Check that separates a lab from the counting model.
- 4.8 and 5.10: the two "Compared, not used" paragraphs.

## Doubts about the filed text

None.
