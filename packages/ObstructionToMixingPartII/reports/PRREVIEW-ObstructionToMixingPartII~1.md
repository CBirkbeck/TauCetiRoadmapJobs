# Review of ObstructionToMixingPartII (pull request #9331 at b948f22)
**Verdict:** needs changes

**Summary.** Changes are needed. I found no error in the mathematics I could check. The fifteen sampled sections agree with the formal library and the manuscript at their locators, and every numerical side condition I recomputed holds. The plan's supply does not hold, however. SimultaneousArithmeticRealization owns the stocks, Fits, scalars, tables and Ready on which panel activation, the fit and every ready gate rest, and it is neither on main nor in the merge order, so this roadmap consumes a supplier it may not consume (R01, P1). The citations of that roadmap and of the three HyperfiniteLengthCategories parts are written without a section sign, which hides them from the section check (R02, P2). There is one small correction (the description) and no format note. A maintainer decides whether SimultaneousArithmeticRealization enters the merge order ahead of this roadmap.

## R01 (P1) — SimultaneousArithmeticRealization, which owns the stocks, Fits, scalars, tables and Ready on which every headline rests, is neither on main nor in the merge order, so this roadmap consumes a supplier it may not consume

Merged as it stands, the README would point 34 needs-line citations in eighteen sections at a roadmap the repository does not contain. Among them are the conclusion of panel activation (Ready, on the needs line of 1.7), the predicate of the fit (Fits, 2.10) and the Up/Close calculus of most routes. Nothing in the merge order would hold this pull request back until that roadmap arrives.

How I know:
- SimultaneousArithmeticRealization is not under `TauCetiRoadmap/` on main, and no open roadmap pull request adds it: the four open SimultaneousArithmeticRealization pull requests are its Parts II–V.
- The merge order lists only those Parts II–V, all after this roadmap. On the job board, no design of the base roadmap has been accepted.
- The dependency check passes only because the supplier is missing from the order. On a copy of the merge order with SimultaneousArithmeticRealization appended at the end, it reports `UPWARD: ObstructionToMixingPartII (#599) -> SimultaneousArithmeticRealization (#648) at README lines [83, 109, 147, 167, 201, 224]`.
- This pull request's merge-order paragraph does not name the roadmap.

Re-raised: F01. The repair answered that the supplier states every cited section in its design submissions, and that admitting it to the merge order is the intake's decision. At the package stage that was a reason to wait. This pull request is the one that merges, and the admission has not happened: the roadmap was ported while its main supplier was outside the merge order and had no readable roadmap text. The other half of the reason, that stating those sections here would plan them twice, is answered by the rule for a supplier that is not on main. That rule has the statement written in this roadmap, in a section of its own that says in which roadmap and layer it belongs.

The smallest change is one of two:
- Have SimultaneousArithmeticRealization opened as a roadmap pull request placed before this one in the merge order, and name it in this pull request's merge-order paragraph.
- Alternatively, state here, in sections of their own marked as belonging to SimultaneousArithmeticRealization Layer 1, the statements the routes use:
  - environments and Valid; cells, bricks, stocks and Fits;
  - tables, signed cell tables and scalars, with mul, post and pre; Missing and Square; activation(G, h), mass(h) and Ready;
  - Up and Close;
  - the sector, mass and range facts used from §§1.4–1.6.

Either way, the citations of environments and of Up/Close could go to ObstructionToMixing §0.28. That section states the same notions, as the Conventions say on line 36, and that roadmap is earlier in the merge order.

## R02 (P2) — The citations of SimultaneousArithmeticRealization and of the three HyperfiniteLengthCategories parts are written without a section sign, by a rule of the Conventions, so the section check and the citation resolver read none of them

The project schedules work from the needs lines. 43 needs-line citations of these four roadmaps, in eighteen sections, are invisible to the section check, which therefore cannot report that none of the four has a readable roadmap text. Several of the bare ids coincide with this roadmap's own sections: SimultaneousArithmeticRealization 1.3 on the needs line of 1.3, and HyperfiniteLengthCategoriesPartIII 3.12 on that of 1.1 (this roadmap's 3.12 is Bridges).

How I know:
- The Conventions item on line 40 prescribes the form `SimultaneousArithmeticRealization 1.3`, with no sign, on the needs lines and in the Dependencies paragraphs.
- At this head the section check reads three roadmaps (PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartII and ObstructionToMixing) and reports 0 findings.
- On a copy of the README with the sign put before each of these ids, it reports 39 UNRESOLVED lines ("no roadmap has that name"), covering all four roadmaps.
- The citation resolver likewise lists only the three signed mentions in the Conventions as found nowhere, and none of the 43 needs-line citations.

The smallest change: write `§` before every such id on the needs lines and in the Dependencies paragraphs, and rewrite the Conventions item of line 40 to say that every roadmap's sections carry the sign. The section check will then report these citations as unresolved until the four roadmaps are opened as roadmap pull requests. That is the true state of the dependency: the three HyperfiniteLengthCategories parts are in the merge order before this roadmap, but only as accepted designs on the job board. Once they are opened, the merge-order paragraph should name them.

## C01 — The description says that everything the README names, apart from roadmaps on main, is a consumer, but four of its prerequisites are neither on main nor in the merge-order paragraph

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." SimultaneousArithmeticRealization and HyperfiniteLengthCategories with its Parts II and III are prerequisites, cited on the needs lines of 1.1–4.21. Separately, "the targeted Lake build succeeds with `sorry` as the only warning" does not describe this head: `Suggested.lean` declares nothing, and it elaborates with no output.

Text that would be right: "The README also cites SimultaneousArithmeticRealization and HyperfiniteLengthCategories with its Parts II and III, prerequisites that are not yet roadmaps of the repository", and "the targeted Lake build succeeds with no warning; `Suggested.lean` declares nothing, because no headline is statable at the pins".

## Verified sound

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, order of a product | two slots of one colour, a = E₁₀, b = diag{0} | mul(a, b) = a, mul(b, a) = 0; transposed model: E₀₀E₀₁ = E₀₁, E₀₁E₀₀ = 0 | witness separates the two laws | none |
| 1.2 (sample) | u = identity, v = E₁₀ across colours; identity + identity | mul(identity, v) = v joins two colours; entry 2 > 1 | Checks true; (a)–(d) = Closure.lean edge_mul … Gate.pre | none |
| 1.3 (sample) | I = ∅; two good pieces sharing an input | I = ∅: (cols) gives #pairs ≤ 0, so J = ∅, P_x = ∅; shared x breaks splitness | 25 clauses = fields of Panel.Valid | none |
| 1.5 (sample) | d = 1000, s = 10⁻⁶; z = 0 | (d+8)s⁵⁰⁰ = 1008·10⁻³⁰⁰⁰ ≤ 10⁻²⁹⁸⁸ = s⁴⁹⁸; dens(0) = 0, radius(0) = 0 | true; z > 0 needed only for radius_pos | none |
| 1.5(c) route | ε ≤ M⁻¹⁰, M ≥ s⁻¹⁰⁰⁰ | 8εM² ≤ 8M⁻⁸ ≤ s¹⁵; (1 − s⁴/4)(1 − s¹⁰⁰) ≥ 1 − s⁴/2 | true | none |
| 1.6 (sample) | t = 10; t = s | rz level 11z ≤ 11M ≤ M/s¹⁰; t·w ∈ [s/M, 10] ⊆ [s¹⁰/M, 1/s]; \|σ_k\| ≤ 2s^(−1/2) ≤ s⁻³ | true; gz at z + t·z | none |
| 1.7(b) chain | tol = s; tol = 2 | s⁴⁹⁸ + s² ≤ s/4; RHS − (1 − tol) = tol/4 − 10⁴s² + (3/4)10⁴s²·tol ≥ 0 | true for every tol ≥ s | none |
| 1.7(b) block count | θ = s⁻¹⁰⁰, #D·N ≤ s⁻¹⁰ | θ²⁰⁰·#lanes·N ≤ s⁻²⁰⁰⁰⁰·s²¹⁰⁰⁰·#I·s⁻¹⁰ = s⁹⁹⁰·#I | true | none |
| 1.7(c) panel activation (headline) | D = ∅; table 0 | claim 0 = mass 0; zero table: Up(tol/2, weight(all) > 0, 0) fails | = Piece.Packed.ready, Ready.activates; Ready itself unread | R01 |
| 2.8 (sample) | L = 1/32; top layer | H = 1 > 17/32; echo_j = lift_j⁸ ≤ zmin³²⁰; slots ≤ zmin⁴²⁰ + zmin⁴⁶⁰ ≤ zmin⁵⁰⁰ | true (library bound zmin³⁵⁰) | none |
| 2.9 (sample) | base shape; layer 3 | paint(base) = (0,1,w,0,0,0), paint₃ = (0,0,1,0,0,0); blue step adds stripe(blue) | true; red 2, blue 3, mark 4, fog 5 as Paint.lean | none |
| 2.10(a) goodness | t ≥ 1/(100d), side·K ≥ 1/4.04 | span ≥ 1/(404dK); grain ≥ zmin⁻¹⁰⁰(3/2)s¹⁰⁰/(808dK) ≥ 1/M; target ≤ 40400K | true | none |
| 2.10(c) the fit (headline) | cable (x, x, a); dummy | plug widths 0 < 1/M and σ_a = 0, so dummy; dummy widths s¹⁰⁰⁰ = Env.dust; labels ≤ 7zmin¹⁰⁰⁰ ≤ M | = Stage.fits; Fits unread | R01 |
| 3.11 (sample) | jump ∈ [1/4, 10], width within factor 2 | jump·w ∈ [κz/8, 20κz]; κ·zmin = zmin⁻¹⁰⁰s⁵⁰⁰ ≥ 8/M; 20κ·zmin⁵⁰ ≤ zmin⁻⁵⁰ | true; drum = Drum.lean fields | none |
| 3.12 bridges (headline, sample) | H = 16L | H/(H − 1) ≤ 1 + 1/(2L) iff H ≥ 2L + 1; s = e^(−n⁴⁰) ≤ 1/L | = bridge_ready | R01 (Ready) |
| 3.13 | the three cable steps | 1 + jump = P ∈ [3/2, 5/2], 4/P ∈ [8/5, 8/3], 4; all in [5/4, 11] | true | none |
| 3.14 padded parades (headline, sample) | X = Z = ∅; star containing a cable | the march; a cable in star and in down(j, u) breaks splitness | = Parade.ready, seat_table, fields of Parade | none |
| 3.15 the walk (headline) | the march | over(j) joins attic(j, ∅) to attic(j + 1, ∅), both empty; entries hub ↔ stage of one node | true | R01 (Ready) |
| 4.16(c) stakes (headline) | normalisation sh/#shares | gives stake(all) = 1, not 1/2; coin ≥ 1/(4A²) ≥ A⁻³ as A ≥ 4; (d+1)s⁴⁸⁰ ≤ s⁴⁵⁰ | true | none |
| 4.17 (sample) | swap of slots 1, 2; f_π | op π = (f_π.toMatrix)ᵀ = f_π.symm.toMatrix; op π·op π = diag{1, 2} | true; nine PEquiv laws elaborated at the pin | none |
| 4.18 (sample) | four shares, b = {1,2,3}, c = {2,3} | #cᶜ = 2 < 3; v = {1,2}, a = {3}: Adds(a, v, b), #a = 1 = 3 + 2 − 4 | true; density = #b/(2#shares) | none |
| 4.19 | N = 2⁴⁰ | 2·10⁷ ≤ 1.1·10¹²; (log 2)³ ≈ 0.333 ≥ 2/N; full-fog identity expands to stake − coin + coin·signal·count | true | none |
| 4.20 (sample) | k = m; k = 0 | flag = clip = scene; empty clip; stake(input) ≤ (1/2)(2/rows) = 1/rows ≤ A/rows | = flag_stake, clip_stake | none |
| 4.21(b), (d) lost stake (headline, sample) | stake ≤ 1/2, C ≤ I | (1/2)·A⁻¹²⁰ ≤ A⁻¹⁰⁰; ν ∈ [(3/5)s⁻⁵⁰⁰, 2s⁻⁵⁰⁰] ⊆ [s⁻⁴⁵⁰, s⁻¹⁰⁰⁰⁰] | = lost_stake, suite_ok; Atlas = Fine ∧ cap | none |
| 4.21(c) | the error budget | 2s⁴⁵⁰ + s⁵⁰⁰ + 2s³⁰⁰ ≤ 5s³⁰⁰ ≤ s¹⁰; price(t) = price(s)·2α/(1+t)⁸ equalises main terms | true | none |
| 4.22 (sample) | OAI26TSF pp. 169, 170, 338–339, 341, 345 | printed page = page of file; items 1–7 agree with the text | true | none |
| Needs lines, Conventions line 40 | signed copy; order with SimultaneousArithmeticRealization appended | section check 0 → 39 UNRESOLVED; depcheck UPWARD at lines 83, 109, 147, 167, 201, 224 | supplier hidden and unordered | R01, R02 |

**Supplier citations.** One row per cited section, with every citing section in the first column.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.3, 1.4, 1.5, 1.6, 2.9, 2.10, 3.11, 4.17 | SimultaneousArithmeticRealization 1.1 | no: not on main, no open pull request, not in the merge order | not verifiable | R01 |
| 1.1, 1.2, 1.3, 1.5, 1.7, 4.17 | SimultaneousArithmeticRealization 1.2 | no | not verifiable | R01 |
| 1.3, 1.4, 1.5, 1.7, 2.8, 3.11, 3.12, 3.13, 4.16, 4.19, 4.20, 4.21 | SimultaneousArithmeticRealization 1.3 | no | not verifiable; ObstructionToMixing §0.28(c)–(e) states the calculus used | R01 |
| 1.4, 1.5, 1.6, 1.7 | SimultaneousArithmeticRealization 1.4 | no | not verifiable | R01 |
| 1.5, 1.7 | SimultaneousArithmeticRealization 1.5 | no | not verifiable | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.6 | no | not verifiable | R01 |
| 1.1 | HyperfiniteLengthCategories 2.4 | accepted board design only | yes: internal types | R02 |
| 1.1 | HyperfiniteLengthCategories 2.5 | accepted board design only | yes: transfer and the quotation | R02 |
| 1.1 | HyperfiniteLengthCategories 4.9 | accepted board design only | yes: legal elements | R02 |
| 1.1 | HyperfiniteLengthCategories 4.10 | accepted board design only | yes: legality on internal types | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | accepted board design only | yes: scales | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | accepted board design only | yes: signatures | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | accepted board design only | yes: length categories at a scale | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted board design only | yes: (c) dim U = 0 iff U = ⊥ | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted board design only | yes: maps form an abelian group; ker f = f⁻¹(⊥) | R02 |
| 1.5, 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head 9924448 | yes: density c·‖dir x‖^(−(#ι+2)), positive masses | |
| 1.7, 2.9, 2.10, 4.20 | ActivationOfProjectedProductsPartII §4.14 | open head 493e61a | yes: blocks, wy = 6w/P, row clause, claim; (e) knots | |
| 2.8, 2.9, 2.10, 3.11, 3.12, 3.13, 4.16, 4.19, 4.20, 4.21 | ObstructionToMixing §1.1 | open head b5de37a | yes: stage bounds; (a) s⁻¹⁰⁰⁰⁰⁰ ≤ zmin, zmin¹⁰⁰⁰⁰⁰ ≤ M; (c) | |
| 2.8, 2.9 | ObstructionToMixing §1.2 | open head | yes: shapes, w ≤ full ≤ spec | |
| 2.8, 2.9, 3.13, 4.21 | ObstructionToMixing §1.3 | open head | yes: (c) P, B ∈ [3/2, 5/2] | |
| 4.16 | ObstructionToMixing §1.5 | open head | yes: lanes, price = lanes·B^d/P^(d+8) | |
| 4.16, 4.19 | ObstructionToMixing §1.6 | open head | yes: (a) Close(N⁻⁵⁸), Close(10⁶N⁻⁴⁰); (c) N⁻⁴³ | |
| 2.8, 4.16, 4.20 | ObstructionToMixing §1.7 | open head | yes: (a) product formula; (b) floors, ceilings, factor 2 | |
| 2.8, 2.9 | ObstructionToMixing §2.8 | open head | yes: boards, push, pending | |
| 2.8, 2.10, 4.20, 4.21 | ObstructionToMixing §3.13 | open head | yes: (a) t ≥ 1/(100d), ratio 2α/(1+t)⁸; (c) I, lanes ≤ zmin | |
| 2.10 | ObstructionToMixing §3.14 | open head | yes: (b) side·K = band·h/(1+t), T ≤ target | |
| 2.10, 4.20, 4.21 | ObstructionToMixing §3.15 | open head | yes: R, C, good, Close(A⁻³⁸), Close(s⁵⁰⁰) | |
| 2.10 | ObstructionToMixing §3.17 | open head | yes: Pass, YID | |
| 2.10, 4.20 | ObstructionToMixing §3.18 | open head | yes: (a) \|ymid\| + span/2 ≤ (1 − cut)u/2 | |
| 4.20, 4.21 | ObstructionToMixing §4.19 | open head | yes: (a) Close(s³⁰⁰) retentions at fine n | |
| 4.20, 4.21 | ObstructionToMixing §4.20 | open head | yes: Regular; (a) existence for fine n ≤ s⁻¹⁰⁰⁰⁰ | |
| 4.20, 4.21 | ObstructionToMixing §4.21 | open head | yes: (a) not Good ≤ A⁻¹²⁰ for regular S | |
| 2.8, 2.9, 2.10, 4.16, 4.20 | ObstructionToMixing §5.24 | open head | yes: #boards ≤ A², #steps ≤ A³ | |
| 2.8, 2.10, 4.16, 4.20, 4.21 | ObstructionToMixing §5.26 | open head | yes: (c) cylinders, (d) #Lanes = lanes, (e) every medium | |
| 4.20 | ObstructionToMixing §5.27 | open head | yes: (c) the chart, (d) every medium | |

**Checks as run.**

```text
depcheck: 161 roadmaps, 850 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a)
sections: 0 finding(s) against f2487899adc0
probe, signed copy: sections: 39 finding(s) (UNRESOLVED, "no roadmap has that name")
probe, order with SimultaneousArithmeticRealization appended: UPWARD: ObstructionToMixingPartII (#599) -> SimultaneousArithmeticRealization (#648) at README lines [83, 109, 147, 167, 201, 224]
```

- Source locators checked: 21 Locators lines of OAI26lib (the files of the fifteen sampled sections and of every headline read at 25d68c0) and the seven items of 4.22 in OAI26TSF.
- Library declarations opened at the pin: 21 Mathlib names of the supplier contracts and of 4.17 (`#check` file, all elaborate with the types 4.17 reads); Tau Ceti has no stock, sector, activation problem or length category (searched).
- Cross-roadmap citations resolved: 101 needs-line citations, 35 distinct (table above); OTMIII, SamplingFromExpandingNetsPartII §4.19 and HyperfiniteLengthCategoriesPartII §5.14 of the consumers paragraph found.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `lake env lean` of `Suggested.lean` gives no output; it declares nothing, so there is no `#check @name` to compare.
- Filed text: 22 sections compared; departures: none. Beyond it: 4.17(a) for every stock, 4.21(a) for every board, the frame-free remark of 1.5, the Checks.

Downstream use: panel activation 1.7(c), 5 clauses: valid environment → SimultaneousArithmeticRealization §1.1(a) (unavailable; ObstructionToMixing §0.28(a) states it); stock fitting e → SimultaneousArithmeticRealization §1.1(e) (unavailable, R01); packed piece → 1.3(c); weight and Up → Conventions, 1.4, ObstructionToMixing §0.28(b); Ready → SimultaneousArithmeticRealization §1.2(e) (unavailable, R01).

Downstream use: the fit 2.10(c), 4 clauses: stage and e(p) → ObstructionToMixing §1.1; medium → ObstructionToMixing §5.26; stock(p) → 2.8–2.10; Fits → SimultaneousArithmeticRealization §1.1(e) (unavailable, R01).

Downstream use: the walk 3.15, as ObstructionToMixingPartIII uses it, 4 clauses: march and walk → 3.14, 3.15; tolerance 1/L → ObstructionToMixing §1.1; hub and stage slots → 2.8; Ready → SimultaneousArithmeticRealization §1.2(e) (unavailable, R01).

Overlap check: read ObstructionToMixingPartIII, ObstructionToMixing, ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII; nothing shared (ObstructionToMixingPartIII cites 1.1–4.21 here by these ids; the pack of ActivationOfProjectedProductsPartV §3.13 is another object, as the Conventions say; environments and Up/Close are stated by ObstructionToMixing §0.28 and cited here from SimultaneousArithmeticRealization, R01).

Source independence: 21 passages compared with 2 sources (the fourteen sampled sections of Layers 1–4 against their OAI26lib files, five items of 4.22 against OAI26TSF, the Summary and the module docstring against the library's docstrings), none shared beyond object names and forced formulas; largest share OAI26lib, 21 of 28 locators; contents compared with OAI26lib (folders, no table of contents) and with OAI26TSF Ch. 8 and §12.4: independent, the order forced by the needs lines (1.7 needs 1.3–1.6; 3.11 needs 2.8–2.10; 3.12 needs 1.7; 3.14 needs 3.11–3.13; 4.20 needs 4.16).

Research link: Layers 1–4 supply the inputs of the veto of ObstructionToMixingPartIII, the formal library's form of Theorem 12.9 of OpenAI (2026), Finiteness of Tate–Shafarevich groups, which that collection's assemblies use for finiteness of Ш, zeros of elliptic L-functions and rank; rests on the README Summary and OAI26TSF pp. 338–339, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: every headline is carried by OAI26lib at 25d68c0 (Activate, Inventory, Limits, Pad, Walk, Stake, Balance read) and OAI26TSF, neither refereed. Field: mathematics. No source author matches CBirkbeck. Lowest rung: Mathlib finsum and PEquiv.

## Not verifiable

- SimultaneousArithmeticRealization §§1.1–1.6 (34 needs-line citations): no roadmap text on main, at an open head, or in its board package (which holds the target only).
- The HyperfiniteLengthCategories sections were read in accepted board designs, not in a roadmap text.

## Source issues

- none

## For the human reviewers

- Whether SimultaneousArithmeticRealization is to be admitted to the merge order and opened as a roadmap pull request ahead of this roadmap (R01): it is absent from the merge order, and no design of it has been accepted on the board.
- Licence: OAI26lib and OAI26TSF are under the Apache License 2.0 with the copyright placeholder unfilled; 1.3(b) lists a valid panel's clauses in the field order of `Panel.Valid` (Housing/Panel.lean), and the roadmap restates the library section by section.
