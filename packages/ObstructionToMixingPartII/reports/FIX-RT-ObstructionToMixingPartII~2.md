# FIX-RT-ObstructionToMixingPartII~2

Two red-team passes reviewed head 5d953b2: RT-ObstructionToMixingPartII~2a and RT-ObstructionToMixingPartII~2b. Both are accepted, and neither raises a finding (no R or F ids). Between them they raise three small corrections (a/C01, b/C01, b/C02) and three format notes (a/N01, b/N01, b/N02). a/C01 and b/C01 are the same remark and are settled once below.

I checked every item against the cited texts. Each one is right. Five are applied as asked, and b/N01 is applied differently, for the reason given in its section. Every item has its own section. Neither review's "For the human reviewers" section lists a finding, and nothing was changed because of them.

## RT-ObstructionToMixingPartII~2a/C01, RT-ObstructionToMixingPartII~2b/C01 (small correction) — applied

Old → new, the last bullet of Downstream consumers:
- old: "… InterpolationAtRetainedPlaces Parts III–V, and ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, whose assemblies take the goal as a hypothesis."
- new: "… InterpolationAtRetainedPlaces Parts III–V; and, in the source collection's formal library, the assemblies of the end results of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, which take the goal as a hypothesis."

Verified as follows.
- I searched three READMEs for "mixing", "expanding net", "hyperreal" and "veto": TateShafarevichFiniteness on main, and ZerosOfEllipticLFunctions and RankAndOrderOfVanishing at their open heads. None of the words occurs in any of them, so the old bullet read as a fact about those roadmaps, and that fact is false.
- The filed "Why it matters" says that the formal assemblies of these results use the obstruction. ObstructionToMixingPartIII, at its open head, says in its Summary and in its Downstream consumers that the collection's assemblies take the goal as a hypothesis. The new wording follows both.
- 2a suggested ending with "those roadmaps do not state it". I left that clause out because it is a claim about other roadmaps that can become false. The sentence no longer attributes the hypothesis to the roadmaps.

Pattern. The Summary already said "reached by the source collection's formal assemblies from named inputs". No other sentence of the README says what those three roadmaps assume.

## RT-ObstructionToMixingPartII~2a/N01 (format note) — applied

Old → new, in the Conventions bullet "The stage, the medium and their constants":
- old: "… pool(s, i), passes and freq are ObstructionToMixing's (§§1.2–1.7, 2.8, 3.13–3.18, 4.19–4.21, 5.24, 5.26 and 5.27 there)"
- new: "… pool(s, i), passes, freq and the blank board, the board with every hue full and the default glyph at every hue, are ObstructionToMixing's (§§1.2–1.7, 2.8, 3.13–3.18, 4.19–4.21 and 5.24–5.27 there)"

Verified at head b5de37a of ObstructionToMixing:
- §5.25 introduces blank: its statement says "blank being the board with every hue full", and its Lean line says "the board blank with every hue full and the default glyph at every hue".
- The Check "The blank board" of §5.26 uses it.

The review pointed to §§5.24 and 5.26. The definition sits in §5.25, so the range now runs through §5.25. The word occurs only in the two Examples paragraphs, which carry no needs lines, so no needs line changes. The dependency check gives the same edge count with and without the edit (below).

## RT-ObstructionToMixingPartII~2b/C02 (small correction) — applied

Old → new, the second sub-bullet of "Sources and statuses":
- old: "Every statement of 1.1–4.21 has a declaration with a closed term at its locator and is proved in the collection's Lean development; nothing is built here. The API of 1.1, the general clause 4.17(a), the Checks and the worked values are written here, …"
- new: "… is proved in the collection's Lean development, a statement of Layers 2–4 for the medium the library chooses; nothing is built here. The API of 1.1, the general clause 4.17(a), the passage of Layers 2–4 from that medium to every medium (the stage and the medium, below), the Checks and the worked values are written here, …"

Verified as follows.
- The Locators line of ObstructionToMixing §5.26 (head b5de37a) reads "(e) is written here: the library chooses its medium from hasMedium". The library's declarations are therefore about the chosen medium.
- This README states Layers 2–4 for every medium (Conventions), with the route from ObstructionToMixing §§5.26(e) and 5.27(d).
- The filed text names no medium, and its status ("proved in the collection's Lean development") is kept for the filed statements. Only the passage to every medium, which this roadmap adds, is now listed among what is written here.

## RT-ObstructionToMixingPartII~2b/N01 (format note) — applied differently

Old → new, the title of the Conventions bullet:
- old: "**Citing the roadmaps read from their designs.**"
- new: "**Citing SimultaneousArithmeticRealization and the HyperfiniteLengthCategories parts.**"

The body is unchanged. The note is right that the old title described the present state of four other roadmaps. That kind of text dates, so the title now names the roadmaps whose citation form the item fixes.

The note also says the item can go once those roadmaps reach the roadmap repository and their ids take the section sign. That cannot be done now, so the item stays.
- `roadmaps list` and the worker's citation leads show that SimultaneousArithmeticRealization, HyperfiniteLengthCategories and its Parts II and III are neither on main nor in an open roadmap pull request.
- With the section sign, the section check refuses every such citation as UNRESOLVED ("no roadmap has that name"). The package report records 90 such lines.
- Without the item, a bare id such as `SimultaneousArithmeticRealization 1.3` beside this roadmap's own 1.3 would go unexplained.

Signing those ids, and dropping the item, is the repair for when the four roadmaps are opened as roadmap pull requests.

## RT-ObstructionToMixingPartII~2b/N02 (format note) — applied

Old → new:
- 4.20(a): "For a cylinder (u, block(s, i), n, pool(s, i)) of size n … k ≤ n … (k/n) … k/n" → the same with m, the letter ObstructionToMixing §§5.26–5.27 use for the size of a cylinder. Route (a) "digit below n" → "digit below m". The Check "The full clip" uses m in the same way.
- 4.21: "Call n an *atlas size* if s^(−450) ≤ n ≤ s^(−10000)" → "Call a grid size an *atlas size* if it is at least s^(−450) and at most s^(−10000)".
- Letters gains this sentence: "The letter n is the stage's n wherever it stands, the index of knot_n (Knots) aside: the size of a cylinder is m in 4.20, as in ObstructionToMixing §5.26, and an atlas size (4.21) is a grid size, written with no letter."
- The Conventions sentence "A *medium* m of p is fixed with p" drops the letter m. The letter was used nowhere else, and it would now clash with the cylinder size m.

Verified. Before the edit, the routes of 4.20(c) and 4.21(a) used the stage's n (s^450 = exp(−450·n^40), A = n^500, n ≥ 2^40; s^k = exp(−k·n^40) with n ≥ 1) in the same sections that bound n as a cylinder size and as an atlas size.

Pattern. A scan of every standalone n in the README found one more binding, the index of knot_n in Conventions "Knots". That is the notation of ActivationOfProjectedProductsPartII §4.14(e), applied here only as knot_ν(u), and the new Letters sentence names it. No statement changed: the edits rename bound variables only.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.20(a) with the cylinder size m | source cylinder (s, block(s, i), I_r, pool(s, i)) with k = C_r; k = m; k = 0; k = m + 1 | stake(input) = stake(scene s)·C_r/I_r, as route (b) uses; k = m with T true gives stake(scene u)·1·1; k = 0 gives 0 = 0; at k = m + 1, clip(u, m + 1) = scene(u), because every lane of u has read < m, while the formula would give (m + 1)/m > 1 | true under k ≤ m, and the hypothesis is needed | renamed only |
| 4.20 Check "The full clip" | k = m, T always true | On(u, x) for the cylinder (u, a, m, pool) gives read(a, x) < m (ObstructionToMixing §5.26), so flag(u, m, w, T) = clip(u, m) = scene(u) | consistent with (a) | renamed only |
| 4.20(c) route, the stage's n | n = 2^40 | A = 2^20000; A^(−35) − A^(−38) = A^(−38)·(A³ − 1) ≥ 2^(−760000), against 2·exp(−450·2^1600) | holds, and n now means only the stage's n there | none |
| 4.21 atlas size, without a letter | a grid size ν(u) at the ends P, B ∈ {3/2, 5/2} | ν(u) ∈ [(3/5)·s^(−500), (5/3)·s^(−500) + 1]; (3/5)·s^(−500) ≥ s^(−450) iff s^50 ≤ 3/5, and s^50 ≤ e^(−50) ≈ 1.9·10^(−22); (5/3)·s^(−500) + 1 ≤ 2·s^(−500) ≤ s^(−10000) iff 2 ≤ s^(−9500) | same predicate as before; (a) and the Check "The atlas range" unchanged | reworded |
| 4.21(a) route, the stage's n | n = 1 and n = 2^40 | s^k = exp(−k·n^40) ≤ e^(−k) for n ≥ 1; with k = 50, e^(−50) ≤ 3/5 | holds, and n now means only the stage's n there | none |
| Statuses: Layers 2–4 for the chosen medium; the passage to every medium written here | two media m₁, m₂ of one stage p | #Lanes(s) = lanes(s) = 2^(bits(s) + 4cat) for both (ObstructionToMixing §5.26(d), (e)); bypass·I = lanes(s) and the chart Lanes ≅ Pass × [0, m) for both (§5.27(c), (d)); the routes of Layers 2–4 use only these and the axioms, so the stated values (stakes, counts) agree for m₁ and m₂ | the library proves the statements at the chosen medium; the passage to the other media is this roadmap's | sentence corrected |
| Downstream consumers: three roadmaps against the source collection's assemblies | the three READMEs; ObstructionToMixingPartIII at its open head | 0 occurrences of mixing, expanding net, hyperreal or veto in each of the three; ObstructionToMixingPartIII's Summary: "The source collection's formal assemblies of them take as a hypothesis the goal" | the new wording matches its source; the old one was false of the roadmaps | sentence corrected |
| Conventions: the blank board | blank against the shapes of ObstructionToMixing §1.2 | n_i = full_i for every hue i is a shape, since some non-fog hue is full; it has no pending hue, so On(blank, x) for every tape and #Lanes(blank) = lanes(blank) (§5.26 Check there) | well defined; the Examples of Layers 2 and 4 read with it | word defined |

## Supplier citations of the changed sections

The worker's citation-table check counts 4.20 and 4.21 as changed units, because their letters changed. Their needs lines are unchanged. Each item was opened again at the head named.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.20 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | stage with 2^40 ≤ n; A = n^500, s = exp(−n^40) |
| 4.20 | ObstructionToMixing §1.7 | yes, same | yes | (a) the product formula for freq over separate factors |
| 4.20 | ObstructionToMixing §3.13 | yes, same | yes | rises, I_r |
| 4.20 | ObstructionToMixing §3.15 | yes, same | yes | rows, R, C, good; Close(A^(−38), (good/I)·price(src), price(dst)) |
| 4.20 | ObstructionToMixing §3.18 | yes, same | yes | keepX, keepZ |
| 4.20 | ObstructionToMixing §4.19 | yes, same | yes | grid sizes and knots(w, g) |
| 4.20 | ObstructionToMixing §4.20 | yes, same | yes | suites |
| 4.20 | ObstructionToMixing §4.21 | yes, same | yes | Good(S, a, x) |
| 4.20 | ObstructionToMixing §5.24 | yes, same | yes | block(s, i), steps |
| 4.20 | ObstructionToMixing §5.26 | yes, same | yes | read, On, cylinders (s, a, m, pool), pool(s, i); (c) source (s, I) and target (t, 2I) |
| 4.20 | ObstructionToMixing §5.27 | yes, same | yes | (c) the chart of a cylinder onto Pass × [0, m), with coordinates pass and read |
| 4.20 | ActivationOfProjectedProductsPartII §4.14 | yes, open head 493e61a (the head moved from 63c359e during this round) | yes | (e) knots knot_i = (i + 1/2)·w/n − w/2 |
| 4.20 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board (section 3 of its Layer 1); 2a read its design submissions | yes | Up and Close with sums at a common width |
| 4.21 | ObstructionToMixing §1.1 | yes, open head b5de37a | yes | the stage's n ≥ 1, s^k = exp(−k·n^40) |
| 4.21 | ObstructionToMixing §1.3 | yes, same | yes | (c) P, B ∈ [3/2, 5/2] for every shape |
| 4.21 | ObstructionToMixing §3.13 | yes, same | yes | (a) price(dst)/price(src) = 2α/(1 + t)^8 |
| 4.21 | ObstructionToMixing §3.15 | yes, same | yes | Close(s^500, C, R/(1 + t)^8) |
| 4.21 | ObstructionToMixing §4.19 | yes, same | yes | fine n ≥ s^(−450); (a) Close(s^300) of the two retentions |
| 4.21 | ObstructionToMixing §4.20 | yes, same | yes | Regular(n, S); (a) a regular suite exists for fine n ≤ s^(−10000) |
| 4.21 | ObstructionToMixing §4.21 | yes, same | yes | (a) frequency of points not Good at most A^(−120) |
| 4.21 | ObstructionToMixing §5.26 | yes, same | yes | (c) the target cylinder of size 2I |
| 4.21 | SimultaneousArithmeticRealization 1.3 | in its filed text on the board (section 3 of its Layer 1); 2a read its design submissions | yes | Close calculus: transitivity, means, the passage to absolute bounds |

## Checks

- **Elaboration.** `lake env lean packages/ObstructionToMixingPartII/Suggested.lean`, run from the content checkout: exit 0, no output. The file is unchanged and declares nothing, so there is no `#check @name` comparison to make.
- **Dependency check:**

      depcheck: 159 roadmaps, 831 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line. To show that the edit adds no edge, I ran the check on scratch copies of the old README (from `HEAD`) and the new one at the same path. Both gave `159 roadmaps, 831 edges, 0 problem(s)`. The count differs from the review's 825 because the index of open pull requests moved during this round.
- **Sections check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a)
      sections: 0 finding(s) against 2da4c884b393 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failure was listed for this round.

## For the maintainer

- No Lean name changed, and no section id was added, removed or renumbered. In 4.20(a) and 4.21 only bound letters changed, and the statements other roadmaps cite (4.20(a)–(c), 4.21(c)–(d)) say the same.
- `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` (still empty) are unchanged.
- No new construction was stated, so no ownership search against open work was needed.
- The pull request of ActivationOfProjectedProductsPartII moved from 63c359e to 493e61a during this round. The diff between the two heads touches only ConvexAnalysisAndDuality, so every citation of §4.14 there stands.
- The bare ids of SimultaneousArithmeticRealization and the three HyperfiniteLengthCategories parts stay, as b/N01 says. They take the section sign, and the Conventions item goes, when those roadmaps are opened as roadmap pull requests.

## Beyond the filed text

- Conventions: the blank board added to the list of ObstructionToMixing's notions, with §5.25 there.
- Conventions, Letters: the sentence on the letter n.
- Conventions, statuses: the passage of Layers 2–4 to every medium is listed as written here. The medium was already beyond the filed text.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| §20 (clips, flags and heads) | 4.20 | same. The statement is unchanged; the size of a cylinder in (a) is written m instead of n |
| §21 (balance and the chosen suite) | 4.21 | same. The definition of an atlas size is reworded without a letter, with the same two bounds; (a)–(d) are unchanged |

The filed "Why it matters" says that the formal assemblies of those three results use the obstruction. The corrected bullet of Downstream consumers now follows it. The filed status "proved in the collection's Lean development" is kept for every section. No other filed section was touched.

## Doubts about the filed text

None.
