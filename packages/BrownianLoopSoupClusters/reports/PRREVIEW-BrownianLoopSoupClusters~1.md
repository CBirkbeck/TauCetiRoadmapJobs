# Review of BrownianLoopSoupClusters (pull request #10936 at 7d61611)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the seven sections was recomputed (the constants of the scale step, the double-exponential bound, the slot inequality, the tail bounds, the Hausdorff matching) and each holds as written, in the README and in `Suggested.lean`; the Sheffield–Werner and van de Brug–Camia–Lis locators hold. There are one small correction and five format notes, none blocking. Two points are left for a human: the headline hypothesis `4ABθ ≤ 1` is narrower than the subcritical range of the cited sources, and van den Berg's equation (4) could not be read.

## C01 — Two proved theorems of `Suggested.lean` are identities on free real numbers and name no object of the roadmap

`induction_check` and `slot_check` (README §§2.2 and 3.1, `Suggested.lean` lines 111 and 177) are closed by `nlinarith` and `ring` on arbitrary reals `a, b, p, q, c, d`. They record the arithmetic of two proof steps (`a + b(2a)² ≤ 2a` when `4ab ≤ 1`; the difference of the two products is `p²(c − a)(d − b)`), so as acceptance tests they ask an implementer for nothing, and a reader counting the file's targets may take them for results about loops. The first is already called a check in its docstring; the second is not. Either say in the docstring of `slot_check` that it is a sanity check of the last-slot computation, or keep both computations in the README alone, as the Checks of §§2.2 and 3.1.

## N01 — Mathematics is written with TeX delimiters throughout the README

Every formula is in `$…$` or `$$…$$` (for example the Summary, line 8, and the displays of §§2.1, 2.2 and 3.1). The house style is Unicode, with code spans or indented code blocks for displays.

## N02 — `Suggested.lean` imports another roadmap's module

Line 7 imports `TauCetiRoadmap.PlanarBrownianLoopSoup.Suggested` for `Loop`, `trace`, `duration`, `intensity`, `X` and `noiseLaw`, so the file is stated against a roadmap file, not against the pinned libraries alone, and it elaborates only where that module has been built. The header is meant to hold Mathlib and `TauCeti.*` modules only.

## N03 — The `*Needs:*` line of §2.2 omits §1.2

The statements of §2.2 are about the crossing event `band` of §1.2 (line 182), and the line lists §§1.1 and 2.1 only. Nothing is scheduled wrongly, since §2.1 needs §1.2, but the line should list what the statement uses.

## N04 — "The prototype" is not defined

§1.2 (line 119) says "The prototype proves this principle", meaning `listing_event` in `Suggested.lean`. Name the file or the declaration.

## N05 — `Lists` shadows a Mathlib name

Inside the roadmap's namespace `Lists` is the listing predicate of §1.1; Mathlib has a root declaration `Lists` (`Mathlib/SetTheory/Lists.lean`, a type of hereditary lists). A reader who searches the library for the name finds the other object. A more specific name would avoid it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 listings, `linked`, `together`, `cluster` | circles of radii 1+1/n and the unit circle; absent index; i ∉ I | concentric circles disjoint: isolated vertices; closure of the first family contains the unit circle; absent index gives ∅, cluster ∅ | holds | none |
| §1.1 diameter of a cluster | unit circles centred at 0,…,n | first n+1 circles span [−1, n+1]: diameter n+2; full union ediam ∞ = sup of finite subchains | holds | none |
| §1.2 `crosses`, `pack`, `many`, `measurable_events` | k = 0; two copies of one crossing circle; θ = 0 | k = 0: empty packing, true; two copies: 2 disjoint witnesses, 1 component; θ = 0: all events empty | holds | none |
| §1.2 `listing_event` | proved in the file | elaborates with no `sorry`; representative `f⁻¹(A)` for the enumeration `f` of the identity | holds | none |
| §2.1 `scale_step`, cost term | area of B(x,4r), threshold s = r/16 | 16πr²·E X²/(2π s²) = 8·256·E X² = 2048 E X² ≤ A | holds | none |
| §2.1 `scale_step`, two windows | 200 and 400 net points, s = r/16 | spacing 2πr/200 ≈ 0.0314 r < 0.0625 r = s; centres ≥ r = 16s apart > 8s; loops within 3s of a centre | holds | none |
| §2.2 induction to `2Aθ` | q = 2Aθ, 4ABθ ≤ 1; r < η | Aθ + B(2Aθ)² = Aθ(1 + 4ABθ) ≤ 2Aθ; r < η: event empty, p = 0 | holds | none |
| §2.2 `small_crossing` | k = 0, 1, 2 | k = 0: 2Aθ; step: B·(B⁻¹x^(2^k))² = B⁻¹x^(2^(k+1)); k = 2 at x ≤ 1/2: ≤ 1/(16B) | holds | none |
| §2.2 `small_anywhere` | diameter pair u, v with \|u−v\| ≥ 3r; S = ∅ | u ∈ B(x,r), \|v−x\| ≥ 2r: an r-to-2r crossing about x; S = ∅ forces D = ∅, both sides 0 | holds | none |
| §2.2 `cutoff_control`, `small_loop_limits` | 3r < ε; x = 2ABθ ≤ 1/2 | \|S\|·B⁻¹(1/2)^(2^k) → 0; finitely many loops above δ, t = half their least duration; components below ε/2 | holds | none |
| §3.1 slot inequality, `slot_check` | expand both sides | (1−p)²−(1−2p) = p²; p(1−p)−p = −p²; difference p²(c−a)(d−b) ≥ 0 since c ≥ a, d ≥ b | holds | none |
| §3.1 `poisson_packing` | k = 0; 0 ∈ A; A = "charges a set of mass λ" | k = 0: 1 ≤ 1; 0 ∈ A: both sides 1; 1−e^(−λ)(1+λ) ≤ (1−e^(−λ))² ⇔ 1−λ ≤ e^(−λ) | holds | none |
| §3.1 Poissonization | m layers of mass λ/m | P(changed) ≤ m·(λ/m)²/2 = λ²/(2m); occupancy (λ/m)e^(−λ/m) ≤ 1/e < 1/2 | holds | none |
| §3.2 `crossing_tail` | s = (R−r)/4; D = ℂ as control | far end ≥ R−r−s = 3s from a centre; P(no crossing) ≥ ½·exp(−θΛ(diam > δ)) > 0; in ℂ the large-loop mass is infinite, so boundedness is needed | holds | none |
| §3.2 `cluster_tail` | s = ε/4, m balls | chain of diameter > 3s crosses s-to-2s about a centre; k components give ⌈k/m⌉ crossings of one annulus: ≤ m·(q^(1/m))^k | holds | none |
| §4.1 `Matches`, `finite_approximation` | S = loops above δ of §2.2 at ε; point on a trace outside S | subchain before first S-index has diameter < ε and meets an S-trace; distance < ε, closure gives ≤ ε | holds | none |
| §4.1 `exhaustion` | proved in the file | elaborates from `finite_approximation` with `Filter.eventually_all_finite` | holds | none |
| §4.1 duration cutoffs | T ≥ 1/n | \|D\|·∫ from 1/n of dt/(2πt²) = n\|D\|/(2π) | holds | none |
| Worked example, disk | D = B(0,1), r = 1/4, δ = 1/1024 | small loops: ≤ 1/(16B); large: π·E X²/(2πδ²) = E X²/(2δ²) | holds | none |
| C01 `induction_check`, `slot_check` | read the proofs | closed by `nlinarith` and `ring` on free reals | padding | C01 |

- Source locators checked against the text: 3 of 4 (SW Lemmas 9.6 and 9.7, printed pp. 75–76, SW lines 2662–2691; VCL Lemma 4.5, printed p. 11, VCL lines 487–513); vdB (4) not read.
- Library declarations opened at the pin: 15 (`Poisson/Construction.lean` 143 and 158, `Superposition/Basic.lean` 39, `Poisson/Basic.lean` 83, 105, 210, 263, `Poisson/IntegerValued.lean` 89, `Poisson/Independence.lean` 135, `Enumeration/LocallyFinite.lean` 89, `Probability/Kernel/Finite.lean` 67, Mathlib `Metric.ediam_closure`, `Filter.eventually_all_finite`, `Metric.hausdorffDist_le_of_infDist`, `Relation.ReflTransGen`); all exist under the names the README gives.
- Cross-roadmap citations resolved: 6 `*Needs:*` citations of PlanarBrownianLoopSoup on main (table below), plus SubcriticalBooleanPercolation §3.1 and BernoulliPercolation in prose; all found.
- The dependency check: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. The section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: exit 0, ten `sorry` warnings and no other message. `#check @name` for the 12 theorems and 3 definitions with binders: each carries `IsOpen D`, the Poisson hypothesis, the listing, `4 * cost * pairs * θ ≤ 1` and, from §2.2's cutoff on, boundedness, as the README states. One-tactic probe (`simp`) on the ten sorried theorems: none closes.
- Downstream use: small clusters of small loops (`small_loop_limits`), 5 clauses: soup → PlanarBrownianLoopSoup §4.1; listing → §1.1; cluster and `largest` → §§1.1, 2.2; bounded D and 4ABθ ≤ 1 → Conventions; limit → §2.2.
- Downstream use: exponential tails (`crossing_tail`, `cluster_tail`), 5 clauses: crossing, packing, `many` → §1.2; disjoint occurrence → §3.1; q < 1 → §2.2 and PlanarBrownianLoopSoup §2.2; void probability and independence → pinned Tau Ceti.
- Downstream use: finite approximation (`finite_approximation`, `exhaustion`), 4 clauses: `Matches` → §4.1; threshold set S → §2.2; finiteness of S → PlanarBrownianLoopSoup §4.1; Hausdorff distance → Mathlib. Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PlanarBrownianLoopSoup §§1.1, 4.1 | yes | yes | `Loop`, `trace`, compact path-connected traces; the enumeration form of `soup_enumeration` |
| 1.2 | PlanarBrownianLoopSoup §§1.1, 4.1 | yes | yes | `loop_observables` (measurable compact trace and diameter), `loop_standardBorel`; σ-finite intensity |
| 2.1 | PlanarBrownianLoopSoup §§2.1–2.2, 4.2 | yes | yes | `noiseLaw`, `X`, `mass_large`, `loop_restrict`; restriction to a fixed open set |
| 2.2 | PlanarBrownianLoopSoup §4.1 | yes | yes | finitely many loops above a diameter threshold in a bounded region; positive diameters |
| 3.2 | PlanarBrownianLoopSoup §2.2 | yes | yes | finite mass of loops above a threshold when D has finite area |
| 4.1 | PlanarBrownianLoopSoup §§2.2, 4.1 | yes | yes | rooted weight `dt/(2πt²)` for the duration bound; `cutoff` sets |

Overlap check: read PlanarBrownianLoopSoup, PlanarLoopSoupIsomorphism, SubcriticalBooleanPercolation, BernoulliPercolation (main), ChordalConformalRestriction and LiouvilleQuantumGravityArea (open); nothing shared. PlanarBrownianLoopSoup and PlanarLoopSoupIsomorphism place clusters outside their scope; SubcriticalBooleanPercolation and BernoulliPercolation place the disjoint-occurrence inequality outside theirs; the pinned libraries have neither.

Source independence: 7 passages compared with 2 sources (SW, VCL), none shared; largest share SW and VCL, 2 of 6 locators each; contents compared with SW §9 and VCL §4: independent (Layers 1, 2 and the proof of §3.1 have no counterpart there). vdB could not be read.

Research link: the crossing tail and local finiteness are Sheffield–Werner (2012), Lemmas 9.6–9.7, the input to the loop-soup construction of CLE; the duration cutoff and finite approximation are van de Brug–Camia–Lis (2016), Lemma 4.5 and Theorem 4.1, used for random-walk loop-soup convergence. Rests on the sources read.

Scope: mainstream mathematics — probability; headlines stated in Sheffield–Werner, Annals of Mathematics 176 (2012), and van de Brug–Camia–Lis, Probability Theory and Related Fields 166 (2016); disjoint occurrence in van den Berg, Journal of Applied Probability 33 (1996). Venues verified from Crossref records; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- vdB equation (4), p. 422: the publisher's page is closed and the copy the README links to is on a host whose licence status could not be classified; only the journal, volume, year and page range (420–426) were confirmed.

## Source issues

- none

## For the human reviewers

- Generality: every headline carries `4ABθ ≤ 1` with `A = 2048(1 + E X²)`, `B = 80000`, constants of this proof (README Conventions). SW Lemmas 9.6–9.7 and VCL Lemma 4.5 state the same conclusions for all subcritical intensities.
- Licence: the README links van den Berg's article at `ir.cwi.nl/pub/2208/2208D.pdf`, an institutional repository whose status was not settled; the text was not read.
