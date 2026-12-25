# Review of SimultaneousArithmeticRealizationPartIII (pull request #8995 at 0f121ac)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired and no finding remains. The 35 citations of ActivationOfProjectedProducts now stand on the *Needs:* lines of the eight sections that use them, each resolves at that roadmap's open head and states what is used, and no statement changed. There is one small correction, to a sentence of the description, and no format note. The deferred finding stands for SimultaneousArithmeticRealization, which still has no text in the repository; whether the pull request waits for it is for a human to decide.

## Deferred findings

- D01 — stands

## C01 — The description says the pull requests that must merge first are in the merge order below; #9034 is in neither list below

The description reads "The open pull requests that must merge first are in the merge order below" and then says of ActivationOfProjectedProducts that it "is an open pull request, #9034, and stands before this roadmap in the merge order, so it merges first". The two lists that close the description (the task list of suppliers still open and the merge-order chain) were written before the *Needs:* lines cited that roadmap: neither names #9034. A reader who works from the lists would merge this roadmap without it.

Text that would be right, until the lists are written again from this head: "The open pull requests that must merge first are in the merge order below, together with #9034 (ActivationOfProjectedProducts), which the lists below do not yet name."

## Previous findings

- R01 — repaired: the *Needs:* lines of 1.2, 1.3, 1.4, 2.7, 2.9, 2.10, 2.12 and 3.15 now end with the ActivationOfProjectedProducts sections asked for (line 200: "ActivationOfProjectedProducts §§1.2 and 2.4"); the Conventions bullet names SimultaneousArithmeticRealization alone.
- C01 — repaired: the description now reads "It is an open pull request, #9034, and stands before this roadmap in the merge order, so it merges first."
- C02 — repaired: the description now reads "The dependency check reads those paragraphs and the section check does not."
- C03 — repaired: line 49 now reads "that of ActivationOfProjectedProducts §4.10(a) (written M_c(u, X) there)", and likewise "ActivationOfProjectedProductsPartII §1.1, written man(t) there". Both names are the suppliers' at their open heads.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| *Needs:* lines of the eight sections against their own text | per section, the ActivationOfProjectedProducts sections cited in statement and route, against the line | 1.2: {1.2, 2.4} = line; 3.15: {4.9, 4.11, 5.12, 5.13} = line; 1.3, 1.4, 2.7, 2.9, 2.10, 2.12: text ⊆ line; total on lines 2+9+7+1+2+6+4+4 = 35 | no cited section is missing from a line; count agrees with the description | none |
| *Needs:* lines against the Dependencies paragraphs | the entries of 1.2–1.4 (Layer 1), 2.7, 2.9, 2.10, 2.12 (Layer 2), 3.15 (Layer 3) | each entry lists the same section set as the line (for 1.3: 1.1, 1.2, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.13 on both) | the two agree for all eight | none |
| 1.3, manifest_c(u, X) (Conventions) | ActivationOfProjectedProducts §4.10(a) at its open head | there: M_c(u, X) = Σ record(core(D(d − u)), f∘emb_c) over the reads exact(d, f) of X; here: configuration of (D∗X)∘emb_c shifted by −D·u; "manifest_c" occurs 0 times there | same object, name M_c as the new parenthesis says | none |
| manifest(t) (Conventions) | ActivationOfProjectedProductsPartII §1.1 at its open head | there: man(t) = Σ record(core(d), h) over the exact reads (d, h); here: Σ rec(d, h), rec(d, h) = record(core(d), h) | same object, name man(t) as the new parenthesis says | none |
| 1.2(e), the new citations §§1.2 and 2.4 | the clauses the route uses | §1.2(b): a legal declaration has ht(pad_k) = 0; §2.4(h): renaming j of ctx(c), ctx(d) to ctx(c ∪ d) for disjoint charts | both state what the route uses | none |
| C01 witness | the two lists closing the description | suppliers still open: 6 entries, #9034 absent; merge-order chain: 35 entries before this pull request, #9034 absent; prose: "#9034 … merges first" | lists older than the prose | C01 |

The rows of the previous review for the untouched statements (the 15 sampled sections, the three headlines, 3.17) stand as in that review, of 30682b6: this change alters no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair, of an injective map |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | reels, horizon, ready reels, estates, Inlet, residual, flight, traffic |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic |
| 1.2 | ActivationOfProjectedProducts §1.2 | yes, at its open head | yes | (a) charts, ctx, emb, rate, slopes; (b) legal pads of height 0; (i) sound and disjoint charts; (ii) the filters (added by this change) |
| 1.2 | ActivationOfProjectedProducts §2.4 | yes, at its open head | yes | q_c; (h) renaming of disjoint charts (added by this change) |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | reels, horizon, ready reels, estates, Inlet, residual, flight, traffic |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, at its open head | yes | sites, core |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, at its open head | yes | records, goodness, pull, shift |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | exact and probe reads, tests |
| 1.3 | ActivationOfProjectedProducts §1.1 | yes, at its open head | yes | (a) environments, units D, Z, spots, roots, declarations (added by this change) |
| 1.3 | ActivationOfProjectedProducts §1.2 | yes, at its open head | yes | (a) charts, ctx, emb, rate, slopes; (b) legal pads of height 0; (i) sound and disjoint charts; (ii) the filters (added by this change) |
| 1.3 | ActivationOfProjectedProducts §3.6 | yes, at its open head | yes | traces, bills, far(τ); (i) prolog and offset linear in m + 2 coordinates; (v) w → ∞ (added by this change) |
| 1.3 | ActivationOfProjectedProducts §3.7 | yes, at its open head | yes | (a) supported traces hold on charts eventually; (b) convergence of bills to q_τ (added by this change) |
| 1.3 | ActivationOfProjectedProducts §3.8 | yes, at its open head | yes | (d) known-from, liveness and its closure (added by this change) |
| 1.3 | ActivationOfProjectedProducts §4.9 | yes, at its open head | yes | start(s), τ + s; (d) values add, spectators add nothing (added by this change) |
| 1.3 | ActivationOfProjectedProducts §4.10 | yes, at its open head | yes | (a) the configuration M_c(u, X), additive and good (added by this change) |
| 1.3 | ActivationOfProjectedProducts §4.11 | yes, at its open head | yes | (c) calculus of H at a foot; (d) liveness and H on τ + s (added by this change) |
| 1.3 | ActivationOfProjectedProducts §5.13 | yes, at its open head | yes | (c) seat as a one-desk roster, foot with value t·rate(d) (added by this change) |
| 1.4 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | exact and probe reads, tests |
| 1.4 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | desks, Carries and Vanish for desks |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | tag rule, WAPI |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair, of an injective map |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | reels, horizon, ready reels, estates, Inlet, residual, flight, traffic |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; transport along isomorphisms and rigs |
| 1.4 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, galleries, Typed; pad slope ≥ mass(K)·log m |
| 1.4 | ActivationOfProjectedProducts §1.2 | yes, at its open head | yes | (a) charts, ctx, emb, rate, slopes; (b) legal pads of height 0; (i) sound and disjoint charts; (ii) the filters (added by this change) |
| 1.4 | ActivationOfProjectedProducts §2.4 | yes, at its open head | yes | q_c; (h) renaming of disjoint charts (added by this change) |
| 1.4 | ActivationOfProjectedProducts §3.7 | yes, at its open head | yes | (a) supported traces hold on charts eventually; (b) convergence of bills to q_τ (added by this change) |
| 1.4 | ActivationOfProjectedProducts §3.8 | yes, at its open head | yes | (d) known-from, liveness and its closure (added by this change) |
| 1.4 | ActivationOfProjectedProducts §4.11 | yes, at its open head | yes | (c) calculus of H at a foot; (d) liveness and H on τ + s (added by this change) |
| 1.4 | ActivationOfProjectedProducts §5.12 | yes, at its open head | yes | (c) codes and seats, slope and height of a seat (added by this change) |
| 1.4 | ActivationOfProjectedProducts §5.13 | yes, at its open head | yes | (c) seat as a one-desk roster, foot with value t·rate(d) (added by this change) |
| 2.7 | PressureLawsAndTaggedPackets §1.1 | yes, at its open head | yes | slabs, cells, cuts |
| 2.7 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, Tag, Carries |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | desks, Carries and Vanish for desks |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | tag rule, WAPI |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, mass, rectangles |
| 2.7 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, PrismAPI with clause fine |
| 2.7 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.7 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection |
| 2.7 | ActivationOfProjectedProducts §1.2 | yes, at its open head | yes | (a) charts, ctx, emb, rate, slopes; (b) legal pads of height 0; (i) sound and disjoint charts; (ii) the filters (added by this change) |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | exact and probe reads, tests |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, PrismAPI with clause fine |
| 2.9 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.9 | ActivationOfProjectedProductsPartII §2.8 | yes, at its open head | yes | realms, ≡ |
| 2.9 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection |
| 2.9 | ActivationOfProjectedProducts §3.8 | yes, at its open head | yes | (d) known-from, liveness and its closure (added by this change) |
| 2.9 | ActivationOfProjectedProducts §4.11 | yes, at its open head | yes | (c) calculus of H at a foot; (d) liveness and H on τ + s (added by this change) |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | reels, horizon, ready reels, estates, Inlet, residual, flight, traffic |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, mass, rectangles |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | exact and probe reads, tests |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | tag rule, WAPI |
| 2.10 | ActivationOfProjectedProductsPartII §1.1 | yes, at its open head | yes | man(t), taps, solo prices |
| 2.10 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; transport along isomorphisms and rigs |
| 2.10 | ActivationOfProjectedProductsPartII §1.3 | yes, at its open head | yes | rises |
| 2.10 | ActivationOfProjectedProductsPartII §1.4 | yes, at its open head | yes | bounds on the rise |
| 2.10 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.10 | ActivationOfProjectedProductsPartII §3.10 | yes, at its open head | yes | hull of sectors |
| 2.10 | ActivationOfProjectedProductsPartII §3.11 | yes, at its open head | yes | trichotomy, split pads, first name |
| 2.10 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection |
| 2.10 | ActivationOfProjectedProducts §1.2 | yes, at its open head | yes | (a) charts, ctx, emb, rate, slopes; (b) legal pads of height 0; (i) sound and disjoint charts; (ii) the filters (added by this change) |
| 2.10 | ActivationOfProjectedProducts §2.5 | yes, at its open head | yes | inc_c = q_c(v, −2w, lead + T) − tax (added by this change) |
| 2.10 | ActivationOfProjectedProducts §3.6 | yes, at its open head | yes | traces, bills, far(τ); (i) prolog and offset linear in m + 2 coordinates; (v) w → ∞ (added by this change) |
| 2.10 | ActivationOfProjectedProducts §3.7 | yes, at its open head | yes | (a) supported traces hold on charts eventually; (b) convergence of bills to q_τ (added by this change) |
| 2.10 | ActivationOfProjectedProducts §3.8 | yes, at its open head | yes | (d) known-from, liveness and its closure (added by this change) |
| 2.10 | ActivationOfProjectedProducts §4.11 | yes, at its open head | yes | (c) calculus of H at a foot; (d) liveness and H on τ + s (added by this change) |
| 2.12 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | desks, Carries and Vanish for desks |
| 2.12 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | tag rule, WAPI |
| 2.12 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading with its block |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | reels, horizon, ready reels, estates, Inlet, residual, flight, traffic |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic |
| 2.12 | ActivationOfProjectedProductsPartII §1.1 | yes, at its open head | yes | man(t), taps, solo prices |
| 2.12 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; transport along isomorphisms and rigs |
| 2.12 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.12 | ActivationOfProjectedProductsPartII §2.9 | yes, at its open head | yes | free deductions |
| 2.12 | ActivationOfProjectedProductsPartII §4.16 | yes, at its open head | yes | open stations, multiplier pads, live outputs |
| 2.12 | ActivationOfProjectedProducts §1.2 | yes, at its open head | yes | (a) charts, ctx, emb, rate, slopes; (b) legal pads of height 0; (i) sound and disjoint charts; (ii) the filters (added by this change) |
| 2.12 | ActivationOfProjectedProducts §3.8 | yes, at its open head | yes | (d) known-from, liveness and its closure (added by this change) |
| 2.12 | ActivationOfProjectedProducts §4.11 | yes, at its open head | yes | (c) calculus of H at a foot; (d) liveness and H on τ + s (added by this change) |
| 2.12 | ActivationOfProjectedProducts §5.12 | yes, at its open head | yes | (c) codes and seats, slope and height of a seat (added by this change) |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair, of an injective map |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | reels, horizon, ready reels, estates, Inlet, residual, flight, traffic |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic |
| 3.15 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | exact and probe reads, tests |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | tag rule, WAPI |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, PrismAPI with clause fine |
| 3.15 | SimultaneousArithmeticRealizationPartII §3.7 | yes, at its open head | yes | (c) return trip with (xCap − val) + 6b·xCap |
| 3.15 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; transport along isomorphisms and rigs |
| 3.15 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, galleries, Typed; pad slope ≥ mass(K)·log m |
| 3.15 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | activation problems |
| 3.15 | ActivationOfProjectedProductsPartII §4.15 | yes, at its open head | yes | Ready, xCap, outputs, the inequality |
| 3.15 | ActivationOfProjectedProductsPartII §4.16 | yes, at its open head | yes | open stations, multiplier pads, live outputs |
| 3.15 | ActivationOfProjectedProducts §4.9 | yes, at its open head | yes | start(s), τ + s; (d) values add, spectators add nothing (added by this change) |
| 3.15 | ActivationOfProjectedProducts §4.11 | yes, at its open head | yes | (c) calculus of H at a foot; (d) liveness and H on τ + s (added by this change) |
| 3.15 | ActivationOfProjectedProducts §5.12 | yes, at its open head | yes | (c) codes and seats, slope and height of a seat (added by this change) |
| 3.15 | ActivationOfProjectedProducts §5.13 | yes, at its open head | yes | (c) seat as a one-desk roster, foot with value t·rate(d) (added by this change) |

The 35 rows marked as added were read clause by clause at the open head of ActivationOfProjectedProducts (e040032). For the other rows the cited section was opened at its current open head and checked to name each object in the note; their clauses were read in the previous review.

- Source locators checked against the text: none this round; the changed lines carry no source locator. The sampled sections 1.2, 1.3, 1.4, 2.7, 2.9 and 2.12 changed only in their *Needs:* lines.
- Library declarations opened at the pins: none this round; the change names no declaration.
- Cross-roadmap citations resolved: 98 *Needs:* items of the eight changed sections (table), 35 of them new; the two notation names of the Conventions at ActivationOfProjectedProducts §4.10(a) and ActivationOfProjectedProductsPartII §1.1.
- Automatic checks, rerun on this head. Dependency check: "depcheck: 136 roadmaps, 667 edges, 0 problem(s)", with no UPWARD, CYCLE or moved line. Section check: "sections: 0 finding(s)", reading seven suppliers at their open heads, ActivationOfProjectedProducts among them. No change outside the folder. No unit of the folder changes fingerprint against the base.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no message. The file declares nothing, so there is no `#check @name` and no one-tactic probe to run.
- Filed text: one paragraph of the Conventions and eight *Needs:* lines compared; departures: none. The filed text names ActivationOfProjectedProducts as a supplier (its sections under the family's numbers, which the Conventions table maps) and writes manifest_c and manifest as the README does; the change adds the suppliers' own names beside them.
- Overlap check: read SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProducts and PressureLawsAndTaggedPacketsPartIV; the other two lists are empty; nothing shared. The change adds no object. Metadata: math.NT, `core = true`.

Source independence: changed passages only: 10 changed lines compared with 2 sources, none shared; they hold supplier citations and two notation names and no sentence of a source. Largest share OAI26lib, 112 of 142 locators, as before; the arrangement was not compared again, the change adding, removing and reordering no layer.

Research link: 1.3(b)(iv) and 1.4 are the height clause of Theorem 8.40(2) and the paragraph "Realization" (pp. 196–197) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*. 2.11 and 3.16 are steps of its Theorem 9.27 (p. 260). Both enter that collection's formal proofs for Ш, ranks and zeros of elliptic L-functions. This rests on the README Summary and on OAI26TSF, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit. The three headlines are `Good.mint` (LEX/Cash.lean), `dye` (ANG/DyeTheorem.lean) and `initial` (ANG/Mask/Initial.lean) of openai/math at 25d68c0, all read. Field: number theory. No source author (OpenAI) matches the pull request's author.

## Not verifiable

- The sections of SimultaneousArithmeticRealization have no text in the repository, so its 28 citations in the Dependencies paragraphs cannot be read against anything (D01).

## Source issues

- none

## For the human reviewers

- Sequencing: Layers 2–3 rest on SimultaneousArithmeticRealization (28 citations), which is not on main, not an open pull request and not in the merge order. No check holds this pull request for it. Whether it waits is yours to decide.
- Sequencing: the description's two closing lists (suppliers still open; merge order) do not name #9034, ActivationOfProjectedProducts, which eight *Needs:* lines now cite.
- Licence: the filed text records openai/math as Apache-2.0. The README restates the library's statements in prose and Suggested.lean declares nothing, so no code is reused.
