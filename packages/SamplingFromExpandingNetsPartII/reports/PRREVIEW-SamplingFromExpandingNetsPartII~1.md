# Review of SamplingFromExpandingNetsPartII (pull request #9109 at f33b41b)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. The residue-expectation laws of the decrement chain (3.13(a)) are stated for any number of stops. The library declarations they restate, and the supplier law their route uses, prove them only when the type of stops is testable. Every other sampled statement, Check and locator was verified against the collection's Lean files at commit 25d68c0 and against the manuscript. There is also one small correction (a sentence of the description on dependencies) and one format note. One fact is left for the human reviewers: the six supplier roadmaps are not yet on main or in an open pull request.

## R01 (P2) — The semigroup law and the one-step formula of 3.13(a) are stated for every k, but the library and the supplier law the route uses prove them only when the stops form a testable type

An implementer who writes 3.13(a) as stated cannot prove it from the route's input, and it is not what the cited declarations say. Section 3.13(a) (line 441) gives the composition law of the decrement chain "for legal f", and the formula for E_(cool(p,1,i)) f for 0 ≤ p ≤ 1. Neither carries a hypothesis on k. In SAM/Cool.lean at commit 25d68c0, `cool_zero`, `cool_add` and `cool_one` all come after the section variable `[Testable (Stop k)]`; only `cool_support` comes before it. The route cites HyperfiniteLengthCategoriesPartII §4.11(e), which gives the Dirac and bind laws of residue expectations only for testable I and J. Testable means internally finite with |A|ₕ ≤ H^n for a standard n (HyperfiniteLengthCategories §3.8(b)), so [k + 1] is not testable when k exceeds every standard power of the horizon. For such k, neither the source nor the cited supplier law supports the clauses about expectations.

The smallest change: put "if the stops [k + 1] are testable (for instance if [k] is G-small)" before the clauses of 3.13(a) about residue expectations. The point-mass and support clauses need nothing. Every use, in 3.15–4.19, already has [k] G-small, so nothing downstream changes. The filed text (§13(a) of board issue 41559) has the same omission, so this repair corrects it.

## C01 — The description says that every roadmap the README names is on main or a consumer, but the six suppliers are neither

A maintainer reading the description concludes that nothing has to merge first. The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." That is not so. Every *Needs:* line cites SamplingFromExpandingNets and HyperfiniteLengthCategories with its Parts II, III, IV and VI. All six come earlier in the merge order, and none is on main or in an open pull request. A sentence that would be right: "Its six suppliers, SamplingFromExpandingNets and HyperfiniteLengthCategories with its Parts II, III, IV and VI, come earlier in the merge order. They are not yet on main or in an open pull request, and they must merge before this one."

## N01 — Supplier ids on the *Needs:* lines and in the Dependencies paragraphs carry no section sign

They read "SamplingFromExpandingNets 1.3" and "HyperfiniteLengthCategoriesPartIV 3.10", where the house style asks for "SamplingFromExpandingNets §1.3". I checked on a test copy of the repository with the six supplier designs added: the repository's section check reads every such item as the named supplier's section, even where this roadmap has a section with the same number (a planted "HyperfiniteLengthCategoriesPartIV 1.5" was reported as that roadmap's §1.5). So nothing is lost, and this is form only. The Conventions (line 20) explain the choice.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 screens, painted flags, walls | indicator weight of a mask p; (d) with u = 1, n = 1 | canvas cuts ⊤ (t ≤ 0), s(p) on (0, 1], ⊥ after = 1_(s(p)); (d): pair(F, 1_(s(p))) = moment(F, s(p)); negative: moment(F, s(¬p)) − tr F | holds; Lean `Screen.cover`, `Paint.rise`, `Paint.fall` hypotheses match | none |
| 1.2 opposite pairs, returns | plane, dim 2, lines u, v, w; p = m = const_1 | ret(1_w) = 1_v; width 1, energy 2 = 2·width; (c) 0 ≤ 0; ‖P‖² = ‖M‖² = 1; non-opposite: ret 0 = const_2 | holds; only `contraction` omits the axis hypothesis, as README (a) says | none |
| 1.4 masses, overlaps, tolls | F = 1_w, then 1_u, y = identity on {a, b}; e_i = p; b = 0, 1 | masses 0, 0, total 1: toll 1, crossing 1; for 1_u toll 0; overlap Σ = res(b)·mass(p); blackouts b = 1: 0 = 0 | holds; `overlap`, `packing`, `blackouts`, `price_toll` match | none |
| 1.5 twist inequality (headline) | zero pairs, k = η = 0, F = 1_U; one tap at delay 0 | return = identity; dim(Σf)(U) ≤ₐ avg dim tuned(z)(U); one tap: v(0) = id, both sides dim f(U) | holds; `Convolution.Good.twist` has the same hypotheses | none |
| 2.7 first payout | F = 0; F = const_1 | F = 0: 0 ≤ h; const_1: fees −tr(warm + cold) = 0, works 0; res(p)dim X − avg rank ≤ h − (1 − res p)κ | holds; K₀ equals Lean `headFactor` | none |
| 2.8 merged rays, temper | q = 2, b = (b₀, t) | coefficients (b₀ + 1, t + 1) = test(·, 1, t + 1); fee ≤ 2√(res P·res(B)²res P) = 2res(B)res(P); average ≤ res P/res S + 2res(B)res P/res n | holds | none |
| 2.9 twisted plays, push | ray (2n, n); zero ray; w₁ in place of w₂ | law difference 0; spin = F; eval(reverb) = v(zn)∘eval a, equal fills; v(N/4) = v(N/2) = −id forces id = −id, against ker(id + id) = ⊥ | holds; `Rig.Laser.pay`, `push` match | none |
| 2.10 gates | ticket weights; mild constant; L = 2, b = (1, 0); L = 1 | weights ×4 = 2, 1, 1; 1202(2a + 2b) + 800D ≤ 2404(2a + b + D) = 9616·edge; target 2, pivot(0) = 1 < 2, pivot(1) = 2 | holds; Lean `Std.move`, `cost`, `residual`, `hit` match | none |
| 2.11 transfer theorem (headline) | growth of factor | ρ ≥ 1/2 gives factor ≥ 32/d; d ≤ (64/factor)^(2·10⁶) ≤ factor^(−4·10⁶) once factor ≤ 1/64 | holds; `transfer` hypotheses (diag, weak, bound, held) match | none |
| 2.12(c) one-row theorem (headline) | U = ⊥; p = 0 | 0 ≤ h + ε (h ≥ 0, D has 2^n ≥ 1 elements); −avg ≤ 0 ≤ h + ε | holds; Lean `phase` has the same hypotheses | none |
| 3.13 decrement chain | i ≥ n unclipped; k = pm; m not moderate, p = 1/m | E j² = (i − np)² + np(1 − p) ≤ (i − np)² + n; second moment ≤ m; E res j = e^(−1) > 0 = b | (b), (c) hold; (a) lacks testable stops | R01 |
| 3.14 keyboard, strum, tremolo | k = 2; note M − j in place of M − (j + 1) | dim left(1) = dim X; band(1, 2) = range key_1, dim 2dim X − dim X; band(1, 1) = ⊥; wall at M − j is {c < j}, would become {c ≤ j} | holds; `tremolo_fill` needs no k < M, as README (d) | none |
| 3.15 cues, heat inequality | m = 1; j > i in the route | E = (1 − p)·0 + p·dim(band(i − 1, i) ⊓ U); left side ≤ 0, right side 0 as band(j, i) = ⊥ | holds; `Rig.tip_covers` needs k < M and vol, as README | none |
| 3.16 stacks, tally | q = 0; q = 2, m = 3 | cue 0 − 0 ≤ₐ 0 = res(0)·b; index 4 = t + 3j at (1, 1); Mathlib `finProdFinEquiv` sends x to x.2 + n·x.1 | holds | none |
| 3.17 marches | row count | m rows → q·m rows; res(q)·res(m)(h + ε) = res(qm)(h + ε) | holds; `Site.March.cue` hypotheses match | none |
| 4.18 rows by induction | m = 1, i = 0 and i = j + 1 | left side ≤ 0 ≤ h + ε; E = res(p)·dim(band(j, j + 1) ⊓ U) ≤ res(p)·dim W | holds; README's extra dim V ≼_d 1 is harmless | none |
| 4.19 sampling theorem (headline) | a = 0; k = 0; k = m, p = 1, b = √res m | k ≤ 1, b ≥ 1, dim ker ≤ dim X ≤ h + b·dim X + ε; dim X⁰ = 0 < ε; kernel fraction ≈ 1/√res m | holds; Spec `Sampling`, `Menu.Solves`, `Port` match clause for clause | none |

- Source locators checked: 19 Locator lines, against 39 SAM files fetched at commit 25d68c0 and read; 12 OAI26TSF locators (§11.1, p. 294, to Definition 11.21, p. 313), with printed pages read from the running heads.
- Library declarations opened at the pin: `finProdFinEquiv` (Mathlib/Logic/Equiv/Fin/Basic.lean); `Equiv.addLeft` and `Equiv.addRight`, the additive forms of `Equiv.mulLeft` and `Equiv.mulRight` (Mathlib/Algebra/Group/Units/Equiv.lean); `Fintype.equivFin` (Mathlib/Data/Fintype/EquivFin.lean). The pinned Tau Ceti has no internal types, scales or flags, so no headline is statable.
- Cross-roadmap citations: all 149 *Needs:* citations resolve to headings of the six suppliers' accepted designs (0 missing), and 11 were read in full. The comparison citations are all present: MetricPoincareInequalities §§2.5–2.7 and 3.8 and ContinuousRankLatticesAndFiltrationsPartII §4.5 at their open heads; CATZeroSpaces §1.1, MatroidOptimization §§4.2 and 4.4, SamplingAndDiscreteFourierAnalysis §6.3 and Layer 2, and ApproximateNashEquilibria §3.1 on main.
- The dependency check: "depcheck: 138 roadmaps, 683 edges, 0 problem(s)". The section check: "sections: 0 finding(s)". On a test copy of the repository with the supplier designs added, the section check gives 0 UNRESOLVED.
- Elaboration: `lake env lean` on Suggested.lean prints nothing. It has no declaration, so there is nothing to `#check`.
- Filed text: 19 sections compared, with the opening paragraphs (board issue 41559); departures: none. The filed needs on MetricPoincareInequalities and the two additions are carried, by name and section, as comparisons. Their own Classification lines call those arguments "not an instance".
- No outside-folder change; no LaTeX, process words or machine paths in the folder.
- Ownership against open work: main and the open roadmap heads were searched by object (painted flags, the twist inequality, tremolos, the decrement chain, the one-row theorem). Only this folder states them.

Downstream use: 4.19(b) sampling theorem, 12 clauses: scale, signature, length category → HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; fast clock → SamplingFromExpandingNets §1.1; Port → SamplingFromExpandingNets §1.6(c); dim V ≼_d 1 → HyperfiniteLengthCategoriesPartIII §3.9, HyperfiniteLengthCategoriesPartII §1.1; I, D of size 2^e, ≼_q 1 → HyperfiniteLengthCategories §3.6; P, ε in R_G → HyperfiniteLengthCategoriesPartII §2.6; menu → SamplingFromExpandingNets §1.5(b); rig, laser → SamplingFromExpandingNets §1.4; X^k, run_k → SamplingFromExpandingNets §1.5(a); f with ker f = ⊥ → HyperfiniteLengthCategoriesPartIII §§3.12, 4.15; seed bound → 4.18(c), 4.19(a); the consumer's NeedsSampling is this clause for every G, kx, C, c, V.
Downstream use: 1.5 twist inequality, 9 clauses: G-small I → HyperfiniteLengthCategoriesPartII §2.7; good datum, tuned(z) → SamplingFromExpandingNets §4.20; opposite pairs, return → 1.2; seeing → 1.5; k G-moderate, η ≺_q 1 → HyperfiniteLengthCategoriesPartII §§1.1, 1.2(d); oak, beat → 1.5, SamplingFromExpandingNets §1.3(a); fill → 1.3; avg over Time → SamplingFromExpandingNets §4.19, HyperfiniteLengthCategoriesPartII §4.12.
Downstream use: 2.12(c) one-row theorem, 8 clauses: fast clock → SamplingFromExpandingNets §1.1; OK(c, P) → 2.6(d); short I, D → 2.12; Supply → SamplingFromExpandingNets §3.18(e); draw of plays → 2.9(c), SamplingFromExpandingNets §1.5(a); laser → SamplingFromExpandingNets §1.4; X embeds in V → SamplingFromExpandingNets §2.11(a); u-stable U, eval → SamplingFromExpandingNets §§1.3(a), 1.5(a).

Overlap check: read PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartXII, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII and MetricPoincareInequalities (the open list; the lists for main and for results are empty); nothing shared. MetricPoincareInequalities states the finite arguments that 2.10, 2.11 and 3.17 only compare with.

Source independence: 28 passages compared with 2 sources (22 docstrings of the SAM files; the manuscript at Theorem 11.6, §11.1, §11.1.1, (11.1), Definitions 11.14 and 11.19), none shared; largest share OAI26lib, 44 of 70 locators. The order of the layers is forced by the *Needs:* chain 1.1 → … → 4.19, not taken from the manuscript's §11.1.1–11.1.5. Contents compared with OAI26TSF §11.1: independent.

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
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, read | Supermodular lifts, moments and the pairing |
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.11 | yes (accepted board design) | yes, by its heading | Cone identities, bounds and filtered maps |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 1.2 | HyperfiniteLengthCategoriesPartIV §1.4 | yes (accepted board design) | yes, by its heading | Combining scores, the cone operations and moves |
| 1.2 | HyperfiniteLengthCategoriesPartIV §3.9 | yes (accepted board design) | yes, by its heading | The joint frame of two flags |
| 1.2 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, read | Supermodular lifts, moments and the pairing |
| 1.2 | HyperfiniteLengthCategoriesPartIV §3.11 | yes (accepted board design) | yes, by its heading | Cone identities, bounds and filtered maps |
| 1.2 | HyperfiniteLengthCategoriesPartVI §2.5 | yes (accepted board design) | yes, by its heading | Identities and order |
| 1.2 | HyperfiniteLengthCategoriesPartVI §2.6 | yes (accepted board design) | yes, by its heading | The metric, the four-point estimate and the CAT(0) inequality |
| 1.2 | HyperfiniteLengthCategoriesPartVI §3.10 | yes (accepted board design) | yes, by its heading | Volume views; fine and unit points of a flag |
| 1.2 | HyperfiniteLengthCategoriesPartVI §4.13 | yes (accepted board design) | yes, by its heading | Midpoints, quadrilateral gaps, rectangles, tapes |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted board design) | yes, by its heading | Maps, images and kernels |
| 1.3 | HyperfiniteLengthCategoriesPartIV §1.3 | yes (accepted board design) | yes, by its heading | Cutwise operations, the lattice of flags and indicators |
| 1.3 | HyperfiniteLengthCategoriesPartIV §2.6 | yes (accepted board design) | yes, by its heading | Layer lifts |
| 1.3 | HyperfiniteLengthCategoriesPartIV §2.7 | yes (accepted board design) | yes, by its heading | Trace, distances and leakage |
| 1.3 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, read | Supermodular lifts, moments and the pairing |
| 1.3 | HyperfiniteLengthCategoriesPartVI §2.6 | yes (accepted board design) | yes, by its heading | The metric, the four-point estimate and the CAT(0) inequality |
| 1.3 | HyperfiniteLengthCategoriesPartVI §3.10 | yes (accepted board design) | yes, by its heading | Volume views; fine and unit points of a flag |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.13 | yes (accepted board design) | yes, by its heading | Midpoints, quadrilateral gaps, rectangles, tapes |
| 1.4 | HyperfiniteLengthCategories §4.10 | yes (accepted board design) | yes, by its heading | Legality on internal types |
| 1.4 | HyperfiniteLengthCategoriesPartII §2.7 | yes (accepted board design) | yes, by its heading | Legal residue families; small types |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.13 | yes (accepted board design) | yes, by its heading | Telescoping over internal subsets |
| 1.4 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, read | Supermodular lifts, moments and the pairing |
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
| 2.7 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, read | Supermodular lifts, moments and the pairing |
| 2.8 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 2.8 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, read | Balanced maps, decks and bit budgets |
| 2.8 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 2.8 | HyperfiniteLengthCategoriesPartII §1.1 | yes (accepted board design) | yes, by its heading | Laws of orders of magnitude |
| 2.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 2.8 | HyperfiniteLengthCategoriesPartVI §2.6 | yes (accepted board design) | yes, by its heading | The metric, the four-point estimate and the CAT(0) inequality |
| 2.9 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 2.9 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, read | Balanced maps, decks and bit budgets |
| 2.9 | SamplingFromExpandingNets §1.3 | yes (accepted board design) | yes, by its heading | Beats, screens and readers |
| 2.9 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 2.9 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, by its heading | Plays, choirs and solving menus |
| 2.9 | SamplingFromExpandingNets §2.8 | yes (accepted board design) | yes, by its heading | Distances, gaps and one round of gossip |
| 2.9 | SamplingFromExpandingNets §4.19 | yes (accepted board design) | yes, by its heading | The transform of a beat |
| 2.9 | SamplingFromExpandingNets §4.20 | yes (accepted board design) | yes, read | Short convolutions |
| 2.9 | HyperfiniteLengthCategoriesPartII §3.8 | yes (accepted board design) | yes, read | Extrema of legal families |
| 2.9 | HyperfiniteLengthCategoriesPartII §4.11 | yes (accepted board design) | yes, read | Residue integrals at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartIII §5.18 | yes (accepted board design) | yes, by its heading | Telescoping maps over internal subsets; sums of copies |
| 2.9 | HyperfiniteLengthCategoriesPartIV §3.11 | yes (accepted board design) | yes, by its heading | Cone identities, bounds and filtered maps |
| 2.9 | HyperfiniteLengthCategoriesPartVI §4.13 | yes (accepted board design) | yes, by its heading | Midpoints, quadrilateral gaps, rectangles, tapes |
| 2.10 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, read | Balanced maps, decks and bit budgets |
| 2.10 | SamplingFromExpandingNets §1.6 | yes (accepted board design) | yes, read | Nets, expansion and ports |
| 2.10 | SamplingFromExpandingNets §2.8 | yes (accepted board design) | yes, by its heading | Distances, gaps and one round of gossip |
| 2.10 | SamplingFromExpandingNets §2.9 | yes (accepted board design) | yes, by its heading | Lazy walks and gossip in law |
| 2.10 | SamplingFromExpandingNets §2.15 | yes (accepted board design) | yes, read | Gossip runs and consensus |
| 2.10 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | yes, by its heading | Transfer and the quotation |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 2.11 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, read | Balanced maps, decks and bit budgets |
| 2.11 | SamplingFromExpandingNets §1.6 | yes (accepted board design) | yes, read | Nets, expansion and ports |
| 2.11 | SamplingFromExpandingNets §2.8 | yes (accepted board design) | yes, by its heading | Distances, gaps and one round of gossip |
| 2.11 | SamplingFromExpandingNets §2.10 | yes (accepted board design) | yes, by its heading | Telescoping at a clock; geometric decay |
| 2.11 | SamplingFromExpandingNets §2.14 | yes (accepted board design) | yes, read | Midpoint programs: traces, casts and runs on ranked graphs |
| 2.11 | SamplingFromExpandingNets §2.15 | yes (accepted board design) | yes, read | Gossip runs and consensus |
| 2.11 | HyperfiniteLengthCategoriesPartII §1.1 | yes (accepted board design) | yes, by its heading | Laws of orders of magnitude |
| 2.11 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 2.12 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 2.12 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, read | Balanced maps, decks and bit budgets |
| 2.12 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 2.12 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, by its heading | Plays, choirs and solving menus |
| 2.12 | SamplingFromExpandingNets §2.9 | yes (accepted board design) | yes, by its heading | Lazy walks and gossip in law |
| 2.12 | SamplingFromExpandingNets §2.11 | yes (accepted board design) | yes, by its heading | Embeddings and expansion defects |
| 2.12 | SamplingFromExpandingNets §3.18 | yes (accepted board design) | yes, by its heading | Towers and the supply theorem |
| 3.13 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | yes, by its heading | Transfer and the quotation |
| 3.13 | HyperfiniteLengthCategoriesPartII §2.6 | yes (accepted board design) | yes, read | The residue field and the residue map |
| 3.13 | HyperfiniteLengthCategoriesPartII §4.10 | yes (accepted board design) | yes, by its heading | Internal finitely supported measures |
| 3.13 | HyperfiniteLengthCategoriesPartII §4.11 | yes (accepted board design) | yes, read | Residue integrals at a scale |
| 3.14 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 3.14 | SamplingFromExpandingNets §1.3 | yes (accepted board design) | yes, by its heading | Beats, screens and readers |
| 3.14 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 3.14 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, by its heading | Plays, choirs and solving menus |
| 3.14 | SamplingFromExpandingNets §4.19 | yes (accepted board design) | yes, by its heading | The transform of a beat |
| 3.14 | SamplingFromExpandingNets §4.20 | yes (accepted board design) | yes, read | Short convolutions |
| 3.14 | HyperfiniteLengthCategoriesPartIII §4.15 | yes (accepted board design) | yes, by its heading | Hyperfinite products and meets |
| 3.14 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (accepted board design) | yes, by its heading | Codiagonal, hyperfinite sums and joins |
| 3.14 | HyperfiniteLengthCategoriesPartIII §4.17 | yes (accepted board design) | yes, by its heading | Weights and the dimension of a hyperfinite product |
| 3.14 | HyperfiniteLengthCategoriesPartIV §3.10 | yes (accepted board design) | yes, read | Supermodular lifts, moments and the pairing |
| 3.15 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, read | Balanced maps, decks and bit budgets |
| 3.15 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 3.15 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, by its heading | Plays, choirs and solving menus |
| 3.15 | SamplingFromExpandingNets §2.11 | yes (accepted board design) | yes, by its heading | Embeddings and expansion defects |
| 3.15 | HyperfiniteLengthCategoriesPartII §3.8 | yes (accepted board design) | yes, read | Extrema of legal families |
| 3.15 | HyperfiniteLengthCategoriesPartII §4.11 | yes (accepted board design) | yes, read | Residue integrals at a scale |
| 3.15 | HyperfiniteLengthCategoriesPartIV §2.5 | yes (accepted board design) | yes, by its heading | The mesh measure and pieces |
| 3.16 | HyperfiniteLengthCategoriesPartII §3.8 | yes (accepted board design) | yes, read | Extrema of legal families |
| 3.16 | HyperfiniteLengthCategoriesPartII §4.11 | yes (accepted board design) | yes, read | Residue integrals at a scale |
| 3.16 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | yes, by its heading | Residue sums and averages at a scale |
| 3.16 | HyperfiniteLengthCategoriesPartII §4.13 | yes (accepted board design) | yes, by its heading | Telescoping over internal subsets |
| 3.16 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted board design) | yes, by its heading | Maps, images and kernels |
| 3.16 | HyperfiniteLengthCategoriesPartIII §4.15 | yes (accepted board design) | yes, by its heading | Hyperfinite products and meets |
| 3.16 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (accepted board design) | yes, by its heading | Codiagonal, hyperfinite sums and joins |
| 3.17 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, read | Balanced maps, decks and bit budgets |
| 3.17 | SamplingFromExpandingNets §2.9 | yes (accepted board design) | yes, by its heading | Lazy walks and gossip in law |
| 3.17 | SamplingFromExpandingNets §2.11 | yes (accepted board design) | yes, by its heading | Embeddings and expansion defects |
| 3.17 | SamplingFromExpandingNets §2.14 | yes (accepted board design) | yes, read | Midpoint programs: traces, casts and runs on ranked graphs |
| 3.17 | SamplingFromExpandingNets §2.15 | yes (accepted board design) | yes, read | Gossip runs and consensus |
| 3.17 | SamplingFromExpandingNets §3.18 | yes (accepted board design) | yes, by its heading | Towers and the supply theorem |
| 4.18 | SamplingFromExpandingNets §1.2 | yes (accepted board design) | yes, read | Balanced maps, decks and bit budgets |
| 4.18 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 4.18 | SamplingFromExpandingNets §2.11 | yes (accepted board design) | yes, by its heading | Embeddings and expansion defects |
| 4.18 | SamplingFromExpandingNets §3.18 | yes (accepted board design) | yes, by its heading | Towers and the supply theorem |
| 4.19 | SamplingFromExpandingNets §1.1 | yes (accepted board design) | yes, read | Clocks and their orders of magnitude |
| 4.19 | SamplingFromExpandingNets §1.4 | yes (accepted board design) | yes, by its heading | Rigs and lasers |
| 4.19 | SamplingFromExpandingNets §1.5 | yes (accepted board design) | yes, by its heading | Plays, choirs and solving menus |
| 4.19 | SamplingFromExpandingNets §1.6 | yes (accepted board design) | yes, read | Nets, expansion and ports |
| 4.19 | SamplingFromExpandingNets §1.7 | yes (accepted board design) | yes, read | The sampling and synchrony properties |
| 4.19 | SamplingFromExpandingNets §3.18 | yes (accepted board design) | yes, by its heading | Towers and the supply theorem |
| 4.19 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | yes, by its heading | The horizon and the scales |
| 4.19 | HyperfiniteLengthCategoriesPartII §2.6 | yes (accepted board design) | yes, read | The residue field and the residue map |
| 4.19 | HyperfiniteLengthCategoriesPartIII §1.2 | yes (accepted board design) | yes, by its heading | Signatures |
| 4.19 | HyperfiniteLengthCategoriesPartIII §2.4 | yes (accepted board design) | yes, by its heading | Length categories at a scale |
| 4.19 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted board design) | yes, by its heading | Maps, images and kernels |

## Not verifiable

- The six suppliers exist only as accepted designs on the board, not as package texts, pull requests or roadmaps on main, so every supplier citation was checked against those designs.

## Source issues

- none

## For the human reviewers

- The six suppliers (SamplingFromExpandingNets, HyperfiniteLengthCategories and its Parts II, III, IV and VI) are not on main or in any open pull request; they exist only as accepted board designs. Merging this first would leave all 149 *Needs:* citations unresolved.
