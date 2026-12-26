# Review of SamplingFromExpandingNetsPartII (pull request #9109 at 67e99a6)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired: 3.13(a) now states the semigroup law and the one-step formula of the decrement chain only for a testable type of stops, as the collection's Lean and the supplier law do. The fifteen sampled sections, the headline theorems and their Checks were compared again with the collection's Lean files at commit 25d68c0 and with the manuscript, and they agree. There is one small correction (eleven declaration names on Locator lines carry a namespace the library does not give them) and one format note, neither blocking. One fact is left for the human reviewers: the six supplier roadmaps are still neither on main nor in an open pull request.

## C01 — Eleven declaration names on the Locator lines carry a namespace prefix that the library's declarations do not have

The Conventions say that a Locator line gives "the library's names", so a reader who searches the collection for these names finds nothing. In SAM/Return.lean at commit 25d68c0 the seven declarations cited in 1.2 as Flag.norm_triangle, Flag.d_plus, Flag.absorb_norm, Flag.pair_lip, Flag.pair_add, Flag.norm_box and Flag.norm_unit (line 108) are declared directly in the namespace of the SAM files, with `open Flag` above them and no `namespace Flag`; the only inner namespace of that file is Axis. In SAM/Dawn.lean the two theorems cited in 2.7 as Rig.laser_fee and Rig.dawn (line 275) are `laser_fee` and `dawn`, and in SAM/Temper.lean the two cited in 2.8 as Rig.fee_cap and Rig.temper (line 301) are `fee_cap` and `temper`: neither file opens a namespace Rig. Every other Locator name (368 of 379) is the declaration's last name component in the file named, which a search finds.

The smallest change: write these eleven names without the prefix (norm_triangle, d_plus, absorb_norm, pair_lip, pair_add, norm_box, norm_unit; laser_fee, dawn; fee_cap, temper).

## N01 — Supplier ids on the *Needs:* lines and in the Dependencies paragraphs carry no section sign

They read "SamplingFromExpandingNets 1.3" where the house style writes "SamplingFromExpandingNets §1.3"; the Conventions (line 20) state the choice. Nothing is lost by it: on a test copy of the repository with the six supplier texts added, the repository's own reader of the *Needs:* lines gives 151 edges to supplier sections, one for each item, and 55 edges inside this roadmap, each a section the line names with its sign; no supplier id is read as a section of this roadmap, also where the numbers coincide (1.1–1.5, 2.6–2.11, 4.19). Form only.

## Verified sound

Previous review (at f33b41b), finding by finding:

- R01 (3.13(a) stated the expectation laws for every k): repaired. The head reads "If the type of stops [k + 1] is testable, as it is when [k] is G-small, then for every legal f : [k + 1] → R_G: …", with the point-mass and support clauses outside that hypothesis. This is the split of SAM/Cool.lean: `cool_support` stands before `variable [Testable (Stop k)]` (OAI26lib file Cool.lean, lines 124–130), `cool_zero`, `cool_add`, `cool_one` after it. The route's added step holds in the supplier: moderate elements contain 1 and are closed under sums (HyperfiniteLengthCategoriesPartII §1.2(d)), and a small type is testable (§2.7(d)); both sections are now on the *Needs:* line and in the Dependencies paragraph.
- C01 (description on dependencies): repaired. The description now says "None of them is on main or in an open pull request yet, so they must be opened and merged before this one."
- N01 (no section sign): kept by the author, as its Conventions state; N01 above.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 opposite pairs, returns | plane of dim 2, lines u, v, w; P = 1_u, M = shift(1_v, −1); p = m = const_1 | (1_w + 1_u)_t = w ⊔ u = ⊤ on (0,1], ⊥ after: const_1; ret 1_w = 1_v; width 0 + 1 = 1; energy 1 + 1 − 0 = 2; ‖M‖² = 0 + 1 = 1; ret 0 = const_2 | holds; Return.lean, Bend.lean hypotheses equal (a)–(h) | C01 (names only) |
| 1.4 masses, overlaps, tolls | F = 1_w, 1_u on the plane; e_i = p; b = 0, 1; k = 0 in (d) | masses 0, 0, total 1: toll 1, crossing 1; F = 1_u: toll 0; overlap equal res(b)·mass(p); (d) at k = 0: 0 ≤ width | holds; `overlap`, `packing`, `blackouts`, `terminal`, `price_toll` hypotheses equal | none |
| 1.5 twist inequality (headline) | zero pairs, k = η = 0, F = 1_U; one tap, delay 0 | return = identity; both sides dim f(U); step 6: x = Δ − φ ≼_d 1 as lost-lanes bound needs | holds; `Convolution.Good.twist` has the same nine hypotheses | none |
| 2.6 rays, seed rays | P = 2; offset P in both meters | readings ≤ 6P²M = 24M ≤ 40M; law error ≤ 2P + 2 = 6 ≤ 40; wrong offsets give −2P²M = −8M against 40 | holds; `Pose`, `Room`, `seedRay`, `OK.resolution` equal | none |
| 2.7 first payout | F = 0; F = const_1; the absorption step | 0 ≤ h; fees −tr(warm + cold) = 0; a ≤ ε + a²/ε since a² − εa + ε² = (a − ε/2)² + 3ε²/4 | holds; K₀ equals `headFactor` term for term | C01 (names only) |
| 2.8 merged rays, temper | q = 2, b = (b₀, t); the growth of n | coefficients (b₀ + 1, t + 1) = test(·, 1, t + 1); t(j + 1) ≤ (j + 1)L², g ≤ L in the clock | holds; `temper` needs testable nonempty decks, as (d) | C01 (names only) |
| 2.9 twisted plays, push | ray (2n, n); zero ray; w₁ for w₂ | law difference 0; warm = const, spin F = F; phase z·n against z·2n: v(N/4) = v(N/2) forces id = −id | holds; `Rig.Laser.pay`, `push`, `Elastic` equal | none |
| 2.11 transfer (headline) | bounds of factor | ρ^L ≥ 2^(−L): factor ≥ 32/d; q < 2^(2·10⁶(r+1)) ≤ (64/factor)^(2·10⁶) ≤ factor^(−4·10⁶) when 64 ≤ 1/factor | holds; `transfer` hypotheses (diag, weak, bound over held flags) equal | none |
| 2.12(c) one-row theorem (headline) | U = ⊥; p = 0; U = ⊤, h = 0, p = 1 | 0 ≤ h + ε; −avg ≤ 0; mean rank ≥ dim X − ε | holds; `phase` equals (c), no dim V hypothesis in either | none |
| 3.13 decrement chain | i ≥ n unclipped; stop 0; k = pm; k beyond every power of the horizon | E j² = (i − np)² + np(1 − p) ≤ (i − np)² + n; prev 0 = 0; [k + 1] not testable: (a) now claims support and point mass only | holds; R01 repaired | none |
| 3.14 keyboard, strum, tremolo | k = 2; note M − j for M − (j + 1) | dim left(1) = dim X; dim band(1, 2) = 2dim X − dim X; wall at M − j = {c < j}, would be {c ≤ j} | holds; `cost_low`, `finds` need k < M, `tremolo_fill` does not; Chords.lean equals (c) | none |
| 3.15 cues, heat inequality | m = 1; j > i | E = (1 − res p)·0 + res(p)·dim(band(i − 1, i) ⊓ U); band(j, i) = ⊥ for j ≥ i | holds; `Cue`, `Ticketed`, `Rig.tip_covers` equal | none |
| 3.16 stacks, tally | q = 0; q = 2, m = 3 | 0 − 0 ≤ₐ 0 = res(0)·b; index 4 = 1 + 3·1; Mathlib `finProdFinEquiv` sends x to x.2 + n·x.1 | holds; `tally` hypotheses equal | none |
| 4.18 rows by induction | m = 1, i = 0 and i = j + 1; a = 0 | 0 ≤ h + ε; E = res(p)·dim(band(j, j + 1) ⊓ U); q⁰ = 1 | holds; `first_row`, `Can.step`, `Can.run` equal (README's dim V ≼_d 1 in (b) is extra and harmless) | none |
| 4.19 sampling theorem (headline) | a = 0; k = 0; k = m, p = 1; m not moderate, p = 1/m, k = 1, b = 0 | k ≤ 1, b ≥ 1, dim ker ≤ dim X ≤ b·dim X; dim X⁰ = 0; h + √(res m)·dim X against res(m)·dim X; E res j = e^(−1) > 0 | holds; `Sampling`, `Menu.Solves`, `Port`, `Cue.cash` clause for clause | none |

- Source locators checked: the Locator lines of the fifteen sampled sections against 27 SAM files at commit 25d68c0, statement by statement; all 379 Locator names searched in their files (368 found under the name given, 11 under C01); 12 OAI26TSF locators (§11.1, p. 294, to Definition 11.21, p. 313), printed pages read from the running heads (pp. 296, 309).
- Library declarations opened at the pin: `finProdFinEquiv` (Mathlib/Logic/Equiv/Fin/Basic.lean), `Equiv.mulLeft` with its additive form `Equiv.addLeft` (Mathlib/Algebra/Group/Units/Equiv.lean), `Fintype.equivFin` (Mathlib/Data/Fintype/EquivFin.lean), `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean). The pinned Tau Ceti has no internal types, scales or flags, so no headline is statable and the docstring's reasons stand.
- Cross-roadmap citations: all 151 *Needs:* citations resolve to section headings of the six suppliers' accepted designs; 10 sections read in full this round (table below). Comparison citations present: MetricPoincareInequalities §§2.5–2.7 and 3.8 and ContinuousRankLatticesAndFiltrationsPartII §4.5 at their open heads; CATZeroSpaces §1.1, MatroidOptimization §§4.2 and 4.4, SamplingAndDiscreteFourierAnalysis §6.3 and ApproximateNashEquilibria §3.1 on main.
- Automatic checks, run again at this head: "depcheck: 139 roadmaps, 690 edges, 0 problem(s)"; "sections: 0 finding(s)"; with the supplier texts added on a test copy, 0 CYCLE, 0 UNRESOLVED, 0 HELD. No change outside the folder.
- Elaboration: `lake env lean` on Suggested.lean prints nothing; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Filed text: 19 sections compared, with the opening paragraphs and the end goal (board issue 41559); departures: none. 3.13(a) differs from the filed §13(a) by the testability hypothesis, which is the correction the previous review's R01 asked for (the filed clause is not supported by the named development for untestable stops); 3.15, 4.18(c) and 4.19(a) state the smallness of [m] that the filed text leaves implicit.
- Ownership against open work: main and the open heads searched by object (twist inequality, decrement chain, painted flags, tremolo, one-row theorem); only this folder states them.
- Wording, policy: no LaTeX delimiters, process words, machine paths or pull-request numbers in the folder; `metadata.toml` has `core = true`.

Downstream use: 4.19(b) sampling theorem, 12 clauses: scale, signature, length category → HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; fast clock → SamplingFromExpandingNets §1.1; Port → SamplingFromExpandingNets §1.6(c); dim V ≼_d 1 → HyperfiniteLengthCategoriesPartIII §3.9, HyperfiniteLengthCategoriesPartII §1.1; I, D internally finite of size 2^e ≼_q 1 → HyperfiniteLengthCategories §3.6; P, ε → HyperfiniteLengthCategoriesPartII §2.6; menu and solving → SamplingFromExpandingNets §1.5(b)–(c); rig, laser → SamplingFromExpandingNets §1.4; X^k, run_k → SamplingFromExpandingNets §1.5(a); f with ker f = ⊥ → HyperfiniteLengthCategoriesPartIII §3.12; seed bound → 4.18(c), 4.19(a); the whole is Sampling(c, V) of SamplingFromExpandingNets §1.7(a), read and equal clause for clause.
Downstream use: 1.5 twist inequality, 9 clauses: G-small I → HyperfiniteLengthCategoriesPartII §2.7; good datum, tuned(z) → SamplingFromExpandingNets §4.20; opposite pairs, return → 1.2; seeing → 1.5; k G-moderate, η ≺_q 1 → HyperfiniteLengthCategoriesPartII §§1.1, 1.2(d); oak, beat → 1.5, SamplingFromExpandingNets §1.3(a); fill → 1.3; avg over Time → SamplingFromExpandingNets §4.19, HyperfiniteLengthCategoriesPartII §4.12; lost lanes → SamplingFromExpandingNets §4.20(c).
Downstream use: 2.12(c) one-row theorem, 8 clauses: fast clock → SamplingFromExpandingNets §1.1; OK(c, P) → 2.6(d); short I, D → 2.12; Supply → SamplingFromExpandingNets §3.18(e); draw of plays → 2.9(c), SamplingFromExpandingNets §1.5(a); laser → SamplingFromExpandingNets §1.4; X embeds in V → SamplingFromExpandingNets §2.11(a); u-stable U, eval → SamplingFromExpandingNets §§1.3(a), 1.5(a).

Overlap check: read RestrictionSpacesOfStationsPartIII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartXII, SimultaneousFeasibilityOfPricesPartII and MetricPoincareInequalities (the open list; the lists for main and for results are empty); nothing shared. The first four serve the same three end goals through other objects (stations, packets, prices); MetricPoincareInequalities states the finite arguments that 2.10, 2.11 and 3.17 compare with and do not use.

Source independence: 24 passages compared with 2 sources (the docstrings of 18 SAM files beside the README's statements and routes; the manuscript at §11.1.1, Definition 11.3, (11.1), Theorem 11.6, Definitions 11.12 and 11.19), none shared; largest share OAI26lib, 44 of 70 locators. The order of the layers is forced by the *Needs:* chain 1.1 → … → 4.19 and is not the manuscript's §§11.1.1–11.1.5 (its measurement tree and code stages have no layer here). Contents compared with OAI26TSF §11.1: independent.

Research link: the sampling theorem 4.19(b) is the collection's form of Theorem 11.6 of OAI26TSF (OpenAI, 2026), the hypothesis of the veto through which the collection's formal proofs reach finiteness of Tate–Shafarevich groups and rank equal to order of vanishing; README Summary and Comparison of 4.19, and OAI26TSF §11.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the headlines are OpenAI-collection declarations (SAM `sampling`, `Convolution.Good.twist`, `phase`, read at 25d68c0). The field is mathematics; the sources are by OpenAI, not the author.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SamplingFromExpandingNets §1.3 | yes (accepted board design) | yes, by its heading | Beats, screens and readers |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.13 | yes (accepted board design) | yes, by its heading | Telescoping over internal subsets |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (accepted board design) | yes, by its heading | Objects, elements and subobjects |
| 1.1 | HyperfiniteLengthCategoriesPartIV §1.1 | yes (accepted board design) | yes, by its heading | Grains |
| 1.1 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (accepted board design) | yes, by its heading | Flags |
| 1.1 | HyperfiniteLengthCategoriesPartIV §1.3 | yes (accepted board design) | yes, by its heading | Cutwise operations, the lattice of flags and indicators |
| 1.1 | HyperfiniteLengthCategoriesPartIV §1.4 | yes (accepted board design) | yes, by its heading | Combining scores, the cone operations and moves |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.5 | yes (accepted board design) | yes, by its heading | The mesh measure and pieces |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.6 | yes (accepted board design) | yes, by its heading | Layer lifts |
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, by its heading | Supermodular lifts, moments and the pairing |
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.11 | yes (accepted board design) | yes, by its heading | Cone identities, bounds and filtered maps |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 1.2 | HyperfiniteLengthCategoriesPartIV §1.4 | yes (accepted board design) | yes, by its heading | Combining scores, the cone operations and moves |
| 1.2 | HyperfiniteLengthCategoriesPartIV §3.9 | yes (accepted board design) | yes, by its heading | The joint frame of two flags |
| 1.2 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, by its heading | Supermodular lifts, moments and the pairing |
| 1.2 | HyperfiniteLengthCategoriesPartIV §3.11 | yes (accepted board design) | yes, by its heading | Cone identities, bounds and filtered maps |
| 1.2 | HyperfiniteLengthCategoriesPartVI §2.5 | yes (accepted board design) | yes, by its heading | Identities and order |
| 1.2 | HyperfiniteLengthCategoriesPartVI §2.6 | yes (accepted board design) | yes, by its heading | The metric, the four-point estimate and the CAT(0) inequality |
| 1.2 | HyperfiniteLengthCategoriesPartVI §3.10 | yes (accepted board design) | yes, by its heading | Volume views; fine and unit points of a flag |
| 1.2 | HyperfiniteLengthCategoriesPartVI §4.13 | yes (accepted board design) | yes, by its heading | Midpoints, quadrilateral gaps, rectangles, tapes |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted board design) | yes, by its heading | Maps, images and kernels |
| 1.3 | HyperfiniteLengthCategoriesPartIV §1.3 | yes (accepted board design) | yes, by its heading | Cutwise operations, the lattice of flags and indicators |
| 1.3 | HyperfiniteLengthCategoriesPartIV §2.6 | yes (accepted board design) | yes, by its heading | Layer lifts |
| 1.3 | HyperfiniteLengthCategoriesPartIV §2.7 | yes (accepted board design) | yes, by its heading | Trace, distances and leakage |
| 1.3 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, by its heading | Supermodular lifts, moments and the pairing |
| 1.3 | HyperfiniteLengthCategoriesPartVI §2.6 | yes (accepted board design) | yes, by its heading | The metric, the four-point estimate and the CAT(0) inequality |
| 1.3 | HyperfiniteLengthCategoriesPartVI §3.10 | yes (accepted board design) | yes, by its heading | Volume views; fine and unit points of a flag |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.13 | yes (accepted board design) | yes, by its heading | Midpoints, quadrilateral gaps, rectangles, tapes |
| 1.4 | HyperfiniteLengthCategories §4.10 | yes (accepted board design) | yes, by its heading | Legality on internal types |
| 1.4 | HyperfiniteLengthCategoriesPartII §2.7 | yes (accepted board design) | yes, read | Legal residue families; small types |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.13 | yes (accepted board design) | yes, by its heading | Telescoping over internal subsets |
| 1.4 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, by its heading | Supermodular lifts, moments and the pairing |
| 1.5 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 1.5 | SamplingFromExpandingNets §1.3 | yes (accepted board design) | yes, by its heading | Beats, screens and readers |
| 1.5 | SamplingFromExpandingNets §4.19 | yes (accepted board design) | yes, by its heading | The transform of a beat |
| 1.5 | SamplingFromExpandingNets §4.20 | yes (accepted board design) | yes, read | Short convolutions |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.13 | yes (accepted board design) | yes, by its heading | Telescoping over internal subsets |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted board design) | yes, by its heading | Maps, images and kernels |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes (accepted board design) | yes, by its heading | Hyperfinite products and meets |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (accepted board design) | yes, by its heading | Codiagonal, hyperfinite sums and joins |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.17 | yes (accepted board design) | yes, by its heading | Weights and the dimension of a hyperfinite product |
| 1.5 | HyperfiniteLengthCategoriesPartIV §2.7 | yes (accepted board design) | yes, by its heading | Trace, distances and leakage |
| 1.5 | HyperfiniteLengthCategoriesPartIV §3.11 | yes (accepted board design) | yes, by its heading | Cone identities, bounds and filtered maps |
| 1.5 | HyperfiniteLengthCategoriesPartVI §4.11 | yes (accepted board design) | yes, by its heading | Hyperproducts of flags |
| 2.6 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 2.6 | SamplingFromExpandingNets §1.3 | yes (accepted board design) | yes, by its heading | Beats, screens and readers |
| 2.6 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes (accepted board design) | yes, by its heading | Laws of orders of magnitude |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes (accepted board design) | yes, read | The residue field and the residue map |
| 2.6 | HyperfiniteLengthCategoriesPartIV §3.11 | yes (accepted board design) | yes, by its heading | Cone identities, bounds and filtered maps |
| 2.7 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 2.7 | SamplingFromExpandingNets §1.3 | yes (accepted board design) | yes, by its heading | Beats, screens and readers |
| 2.7 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 2.7 | HyperfiniteLengthCategoriesPartII §1.1 | yes (accepted board design) | yes, by its heading | Laws of orders of magnitude |
| 2.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 2.7 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, by its heading | Supermodular lifts, moments and the pairing |
| 2.8 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 2.8 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, by its heading | Balanced maps, decks and bit budgets |
| 2.8 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 2.8 | HyperfiniteLengthCategoriesPartII §1.1 | yes (accepted board design) | yes, by its heading | Laws of orders of magnitude |
| 2.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 2.8 | HyperfiniteLengthCategoriesPartVI §2.6 | yes (accepted board design) | yes, by its heading | The metric, the four-point estimate and the CAT(0) inequality |
| 2.9 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 2.9 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, by its heading | Balanced maps, decks and bit budgets |
| 2.9 | SamplingFromExpandingNets §1.3 | yes (accepted board design) | yes, by its heading | Beats, screens and readers |
| 2.9 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 2.9 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, read | Plays, choirs and solving menus |
| 2.9 | SamplingFromExpandingNets §2.8 | yes (accepted board design) | yes, by its heading | Distances, gaps and one round of gossip |
| 2.9 | SamplingFromExpandingNets §4.19 | yes (accepted board design) | yes, by its heading | The transform of a beat |
| 2.9 | SamplingFromExpandingNets §4.20 | yes (accepted board design) | yes, read | Short convolutions |
| 2.9 | HyperfiniteLengthCategoriesPartII §3.8 | yes (accepted board design) | yes, by its heading | Extrema of legal families |
| 2.9 | HyperfiniteLengthCategoriesPartII §4.11 | yes (accepted board design) | yes, read | Residue integrals at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartIII §5.18 | yes (accepted board design) | yes, by its heading | Telescoping maps over internal subsets; sums of copies |
| 2.9 | HyperfiniteLengthCategoriesPartIV §3.11 | yes (accepted board design) | yes, by its heading | Cone identities, bounds and filtered maps |
| 2.9 | HyperfiniteLengthCategoriesPartVI §4.13 | yes (accepted board design) | yes, by its heading | Midpoints, quadrilateral gaps, rectangles, tapes |
| 2.10 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, by its heading | Balanced maps, decks and bit budgets |
| 2.10 | SamplingFromExpandingNets §1.6 | yes (accepted board design) | yes, read | Nets, expansion and ports |
| 2.10 | SamplingFromExpandingNets §2.8 | yes (accepted board design) | yes, by its heading | Distances, gaps and one round of gossip |
| 2.10 | SamplingFromExpandingNets §2.9 | yes (accepted board design) | yes, by its heading | Lazy walks and gossip in law |
| 2.10 | SamplingFromExpandingNets §2.15 | yes (accepted board design) | yes, by its heading | Gossip runs and consensus |
| 2.10 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | yes, by its heading | Transfer and the quotation |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 2.11 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, by its heading | Balanced maps, decks and bit budgets |
| 2.11 | SamplingFromExpandingNets §1.6 | yes (accepted board design) | yes, read | Nets, expansion and ports |
| 2.11 | SamplingFromExpandingNets §2.8 | yes (accepted board design) | yes, by its heading | Distances, gaps and one round of gossip |
| 2.11 | SamplingFromExpandingNets §2.10 | yes (accepted board design) | yes, by its heading | Telescoping at a clock; geometric decay |
| 2.11 | SamplingFromExpandingNets §2.14 | yes (accepted board design) | yes, by its heading | Midpoint programs: traces, casts and runs on ranked graphs |
| 2.11 | SamplingFromExpandingNets §2.15 | yes (accepted board design) | yes, by its heading | Gossip runs and consensus |
| 2.11 | HyperfiniteLengthCategoriesPartII §1.1 | yes (accepted board design) | yes, by its heading | Laws of orders of magnitude |
| 2.11 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 2.12 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 2.12 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, by its heading | Balanced maps, decks and bit budgets |
| 2.12 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 2.12 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, read | Plays, choirs and solving menus |
| 2.12 | SamplingFromExpandingNets §2.9 | yes (accepted board design) | yes, by its heading | Lazy walks and gossip in law |
| 2.12 | SamplingFromExpandingNets §2.11 | yes (accepted board design) | yes, by its heading | Embeddings and expansion defects |
| 2.12 | SamplingFromExpandingNets §3.18 | yes (accepted board design) | yes, by its heading | Towers and the supply theorem |
| 3.13 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | yes, by its heading | Transfer and the quotation |
| 3.13 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | yes, read | The horizon and the scales |
| 3.13 | HyperfiniteLengthCategoriesPartII §2.6 | yes (accepted board design) | yes, read | The residue field and the residue map |
| 3.13 | HyperfiniteLengthCategoriesPartII §2.7 | yes (accepted board design) | yes, read | Legal residue families; small types |
| 3.13 | HyperfiniteLengthCategoriesPartII §4.10 | yes (accepted board design) | yes, read | Internal finitely supported measures |
| 3.13 | HyperfiniteLengthCategoriesPartII §4.11 | yes (accepted board design) | yes, read | Residue integrals at a scale |
| 3.14 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 3.14 | SamplingFromExpandingNets §1.3 | yes (accepted board design) | yes, by its heading | Beats, screens and readers |
| 3.14 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 3.14 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, read | Plays, choirs and solving menus |
| 3.14 | SamplingFromExpandingNets §4.19 | yes (accepted board design) | yes, by its heading | The transform of a beat |
| 3.14 | SamplingFromExpandingNets §4.20 | yes (accepted board design) | yes, read | Short convolutions |
| 3.14 | HyperfiniteLengthCategoriesPartIII §4.15 | yes (accepted board design) | yes, by its heading | Hyperfinite products and meets |
| 3.14 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (accepted board design) | yes, by its heading | Codiagonal, hyperfinite sums and joins |
| 3.14 | HyperfiniteLengthCategoriesPartIII §4.17 | yes (accepted board design) | yes, by its heading | Weights and the dimension of a hyperfinite product |
| 3.14 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, by its heading | Supermodular lifts, moments and the pairing |
| 3.15 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, by its heading | Balanced maps, decks and bit budgets |
| 3.15 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 3.15 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, read | Plays, choirs and solving menus |
| 3.15 | SamplingFromExpandingNets §2.11 | yes (accepted board design) | yes, by its heading | Embeddings and expansion defects |
| 3.15 | HyperfiniteLengthCategoriesPartII §3.8 | yes (accepted board design) | yes, by its heading | Extrema of legal families |
| 3.15 | HyperfiniteLengthCategoriesPartII §4.11 | yes (accepted board design) | yes, read | Residue integrals at a scale |
| 3.15 | HyperfiniteLengthCategoriesPartIV §2.5 | yes (accepted board design) | yes, by its heading | The mesh measure and pieces |
| 3.16 | HyperfiniteLengthCategoriesPartII §3.8 | yes (accepted board design) | yes, by its heading | Extrema of legal families |
| 3.16 | HyperfiniteLengthCategoriesPartII §4.11 | yes (accepted board design) | yes, read | Residue integrals at a scale |
| 3.16 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 3.16 | HyperfiniteLengthCategoriesPartII §4.13 | yes (accepted board design) | yes, by its heading | Telescoping over internal subsets |
| 3.16 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted board design) | yes, by its heading | Maps, images and kernels |
| 3.16 | HyperfiniteLengthCategoriesPartIII §4.15 | yes (accepted board design) | yes, by its heading | Hyperfinite products and meets |
| 3.16 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (accepted board design) | yes, by its heading | Codiagonal, hyperfinite sums and joins |
| 3.17 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, by its heading | Balanced maps, decks and bit budgets |
| 3.17 | SamplingFromExpandingNets §2.9 | yes (accepted board design) | yes, by its heading | Lazy walks and gossip in law |
| 3.17 | SamplingFromExpandingNets §2.11 | yes (accepted board design) | yes, by its heading | Embeddings and expansion defects |
| 3.17 | SamplingFromExpandingNets §2.14 | yes (accepted board design) | yes, by its heading | Midpoint programs: traces, casts and runs on ranked graphs |
| 3.17 | SamplingFromExpandingNets §2.15 | yes (accepted board design) | yes, by its heading | Gossip runs and consensus |
| 3.17 | SamplingFromExpandingNets §3.18 | yes (accepted board design) | yes, by its heading | Towers and the supply theorem |
| 4.18 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, by its heading | Balanced maps, decks and bit budgets |
| 4.18 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 4.18 | SamplingFromExpandingNets §2.11 | yes (accepted board design) | yes, by its heading | Embeddings and expansion defects |
| 4.18 | SamplingFromExpandingNets §3.18 | yes (accepted board design) | yes, by its heading | Towers and the supply theorem |
| 4.19 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 4.19 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 4.19 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, read | Plays, choirs and solving menus |
| 4.19 | SamplingFromExpandingNets §1.6 | yes (accepted board design) | yes, read | Nets, expansion and ports |
| 4.19 | SamplingFromExpandingNets §1.7 | yes (accepted board design) | yes, read | The sampling and synchrony properties |
| 4.19 | SamplingFromExpandingNets §3.18 | yes (accepted board design) | yes, by its heading | Towers and the supply theorem |
| 4.19 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | yes, read | The horizon and the scales |
| 4.19 | HyperfiniteLengthCategoriesPartII §2.6 | yes (accepted board design) | yes, read | The residue field and the residue map |
| 4.19 | HyperfiniteLengthCategoriesPartIII §1.2 | yes (accepted board design) | yes, by its heading | Signatures |
| 4.19 | HyperfiniteLengthCategoriesPartIII §2.4 | yes (accepted board design) | yes, by its heading | Length categories at a scale |
| 4.19 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted board design) | yes, by its heading | Maps, images and kernels |

## Not verifiable

- The six suppliers exist only as accepted designs on the board, not as roadmaps on main or in open pull requests, so every supplier citation was checked against those designs.
- The consumers named under Downstream consumers (ObstructionToMixing and its Parts II and III, InterpolationAtRetainedPlacesPartV, RestrictionToSynchronizedIntervalsPartVIII, ExistenceOfInitialSquares) exist only as targets filed on the board; their filed texts cite this roadmap's §19(b) as the README says, and no roadmap text of theirs could be read.

## Source issues

- none

## For the human reviewers

- The six suppliers (SamplingFromExpandingNets, HyperfiniteLengthCategories and its Parts II, III, IV and VI) are not on main or in any open pull request; the description says so, while its generated merge-order block says this pull request can merge once approved.
