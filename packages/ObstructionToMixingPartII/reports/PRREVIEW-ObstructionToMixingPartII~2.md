# Review of ObstructionToMixingPartII (pull request #9331 at b948f22)
**Verdict:** needs changes

**Summary.** Changes are needed. The head is the one the previous review read, so neither of its findings is repaired, and I confirmed both independently. The mathematics I recomputed holds: the fifteen sampled sections and every headline agree with the formal library and the manuscript at their locators, and the numerical side conditions check. The supply does not hold: SimultaneousArithmeticRealization, which owns Ready, Fits, stocks, scalars and tables, is not a roadmap of the repository and is absent from the merge order (R01, P1), and the citations of it and of the three HyperfiniteLengthCategories parts are written so that the section check reads none of them (R02, P2). There is one small correction (the description) and no format note. A maintainer decides whether SimultaneousArithmeticRealization enters the merge order ahead of this roadmap.

## R01 (P1) — SimultaneousArithmeticRealization, cited for Ready, Fits, stocks, scalars, tables and the Up/Close calculus, is not on main, is not an open roadmap pull request and is not in the merge order, so every headline rests on sections that do not exist where they are cited

Not repaired: the folder is unchanged since the previous review, and so is the state of the supplier. An implementer who opens the needs line of panel activation (1.7, line 263) finds five citations of a roadmap that cannot be read anywhere: the conclusion Ready of 1.7(c), 3.12, 3.14 and 3.15, the predicate Fits of 2.10(c), and the definitions of scalar, signed cell table, Missing and Square in the laws of an action (1.1) are all "those of SimultaneousArithmeticRealization §§1.1–1.2" (Conventions, line 35). Merged as it stands, the README would also say, in Scope and ownership (line 672), that these notions are "stated by SimultaneousArithmeticRealization §§1.1–1.6", which no text of the repository does.

How I know. The roadmaps under `TauCetiRoadmap/` on main contain no folder of that name; the open roadmap pull requests carry only its Parts II–V; the merge order lists only those four parts, all after this roadmap; on the job board its package holds the filed target and two design reviews, with no accepted design and no README. The needs lines cite it 34 times, in eighteen sections (1.1–1.7, 2.8–2.10, 3.11–3.13, 4.16, 4.17, 4.19–4.21). The dependency check passes only because the name is missing from the order: on a copy of the merge order with the name appended, it reports `UPWARD: ObstructionToMixingPartII (#599) -> SimultaneousArithmeticRealization (#648) at README lines [83, 109, 147, 167, 201, 224]`. The pull request's list of suppliers that merge first does not name it. I did read the notions themselves in the formal library (the definitions of Scalar, the products, Fits, activation, its mass and Ready), and the README's use of them agrees with those definitions; the defect is the supply, not the mathematics.

Re-raised: F01. The repair answered "not actionable in this package": the supplier states every cited section in its design submission, admitting it to the merge order is the intake's decision, and restating its Layer 1 here would plan another roadmap's sections twice. At the package stage that was a reason to wait. It fails for a pull request: this is the text that merges, the admission has not happened, and the rule for a statement whose owner is not a roadmap on main is that it is stated in this roadmap, in a section of its own that says in which roadmap and layer it belongs. That is no second plan; it is where the statement lives until its owner exists.

The smallest change is one of two.

- SimultaneousArithmeticRealization is opened as a roadmap pull request placed before this one in the merge order, and this pull request names it among the suppliers that merge first.
- Or the statements the routes use are stated here, in sections of their own at the end of Layer 1, each saying that it belongs to Layer 1 of SimultaneousArithmeticRealization: cells, bricks, stocks and Fits; tables, signed cell tables, scalars with identity, mul, post and pre, Missing and Square; the sectors of cells and bricks, activation(G, h), mass(h) and Ready; and the facts used from its sections on sectors, masses and the range at an entry (the cone of a good cell and of a good brick, positive payloads, factor = dens(√d)·ε^6 with the mass comparison at width s^498, and q_∗ ∈ [(1 − s^8)·δ, (1 + s^8)·δ]).

Either way, environments with Valid and Up/Close with their calculus can be cited from ObstructionToMixing §0.28, which states them with the same clauses (the Conventions say so, line 36) and is earlier in the merge order.

## R02 (P2) — The needs lines cite SimultaneousArithmeticRealization and the three HyperfiniteLengthCategories parts without a section sign, by a rule of the Conventions, so the section check reads none of these 43 citations

Not repaired. The project schedules work from the needs lines. Written as `SimultaneousArithmeticRealization 1.3`, these supplier edges are invisible to the tools that read them, so nothing reports that the four roadmaps have no roadmap text, and nothing will hold a section of this roadmap behind the section it needs. Several bare ids are also ids of this roadmap: `SimultaneousArithmeticRealization 1.3` stands on the needs line of 1.3, and `HyperfiniteLengthCategoriesPartIII 3.12` on that of 1.1, while 3.12 here is Bridges.

How I know. The Conventions prescribe the form (line 40): "written as the roadmap's full name followed by the id of the section's heading there … everywhere else it carries the section sign". At this head the section check reads three roadmaps (PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartII, ObstructionToMixing) and reports 0 findings. On a copy of the README in which only the sign is added before these ids on the needs lines and in the Dependencies paragraphs (86 places), it reports 39 lines `UNRESOLVED: … no roadmap has that name`, for all four roadmaps. The needs lines hold 43 such citations: 34 of SimultaneousArithmeticRealization and 9 of the HyperfiniteLengthCategories parts, the latter all on the needs line of 1.1.

The smallest change: write `§` before each of these ids on the needs lines and in the Dependencies paragraphs, and reword the Conventions item to say that every roadmap's sections carry the sign. The check will then report these citations as unresolved until the suppliers are roadmap texts, which is the true state: the three HyperfiniteLengthCategories parts are in the merge order before this roadmap, but only as accepted designs on the job board. The repair of R01 removes the 34 citations of SimultaneousArithmeticRealization from this count if its second option is taken.

## C01 — The description says that everything the README names, apart from roadmaps on main, is a consumer, and describes a build with `sorry` warnings; neither describes this head

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." SimultaneousArithmeticRealization and HyperfiniteLengthCategories with its Parts II and III are prerequisites (needs lines of 1.1–4.21) and are neither on main nor among the suppliers the description lists. It also says "the Lean states only real-bodied definitions and theorems" and "the targeted Lake build succeeds with `sorry` as the only warning": `Suggested.lean` declares nothing and elaborates with no output.

Text that would be right: "The README also cites SimultaneousArithmeticRealization and HyperfiniteLengthCategories with its Parts II and III, prerequisites that are not yet roadmaps of the repository", and "`Suggested.lean` declares nothing, because no headline is statable at the pins; the targeted build succeeds with no warning".

## Verified sound

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, order of a product | a = E₁₀, b = diag{0} on two slots | mul(a, b) = a, mul(b, a) = 0; transposed model E₀₀E₀₁ = E₀₁, E₀₁E₀₀ = 0 | witness separates the two laws | none |
| 1.1 (sample) | V = 0; scalar ≡ id on V ≠ 0 | 12 fields of Action match the laws; additivity at 0 gives id = 2·id, so id = 0 | true | none |
| 1.2 (sample) | identity + identity; u = identity, v across colours | entry 2 > 1; mul(identity, v) = v joins two colours; row law: both entries pass the one nonzero entry of u | true; = Closure.lean | none |
| 1.3 (touched by 1.7) | I = ∅ | (cols) gives #pairs ≤ 0, J = ∅; (full) gives P_x = ∅; 25 clauses = fields of Panel.Valid | true | none |
| 1.4 (sample) | X = Y₁ = Y₂ = {x}; no slot | c < 2c; weight(all) = 0 without Fits.inhabited | = weight_cover, full_pos, Up.fsum | none |
| 1.5 (sample) | d = 1000, s = 10⁻⁶; z = 0; t_a = 2 | 1008·10⁻³⁰⁰⁰ ≤ 10⁻²⁹⁸⁸; dens(0) = 0; 8εM² ≤ 8M⁻⁸ ≤ s¹⁵; \|2·2 − 1\| = 3 | true | none |
| 1.6 (sample) | t = 10; t = s | rz level 11z ≤ 11M ≤ M/s¹⁰; t·w ≥ s/M ≥ s¹⁰/M; 2d ≤ 2s^(−1/2) ≤ s⁻³ | true | none |
| 1.7(b) (sample) | tol = s; tol = 2; block count | s⁴⁹⁸ + s² ≤ s/4; RHS − (1 − tol) = tol/4 − 10⁴s² + ¾·10⁴s²·tol ≥ 0; s⁻²⁰⁰⁰⁰·s²¹⁰⁰⁰·s⁻¹⁰ = s⁹⁹⁰ | true for every tol ≥ s | none |
| 1.7 against the certificate's definition | spec and boxes | q = s² ≤ 10⁻⁶, εs¹⁰ ≤ s², δ ≤ q·h, 7 ≤ 12 axes; by widths 3εs¹¹⁰, 3εs¹⁰⁰; (1+t)⁷(1 + t) = (1+t)⁸ | fits ActivationOfProjectedProductsPartII §4.14(c) | none |
| 1.7(c) panel activation (headline) | D = ∅; table 0 | 0 ≤ 0; zero table: Up(tol/2, weight(all) > 0, 0) fails | = Piece.Packed.ready with Ready's three fields | R01 (supply of Ready) |
| 2.8 (sample) | L = 1/32; counts | H = 1 > 17/32; 4^(17L) ≤ e^(34L) = zmin³⁴; zmin⁴²⁰ + zmin⁴⁶⁰ ≤ zmin⁵⁰⁰; H·echo ≤ zmin³²¹ | true | none |
| 2.10(a), (b) (sample) | t_r ≥ 1/(100d); u_r ≤ 100/d | span ≥ 1/(404dK); target ≤ (100/d)·404dK = 40400K; pitches ≤ 4zmin⁴; flashes ≤ zmin⁴⁶¹ | true | none |
| 2.10(c) the fit (headline) | cable (x, x, a); dummy | plug widths 0, σ_a = 0: dummy; labels ≤ 6zmin¹⁰⁰⁰ + zmin⁵⁰⁰ ≤ M; shift at tag 0 is 0 | = Stage.fits, eight fields of Fits | R01 (supply of Fits) |
| 3.11 (used by 3.13, 3.14) | jump ∈ [1/4, 10]; sl(X) = ∅ | widths in [κz/8, 20κz]; e^(2s⁴⁸⁰)(1 − s¹⁰⁰) ≤ 1 gives core(rz) ⊆ box(Z); Close(a, 0, y) forces y = 0 | true | none |
| 3.12 bridges (headline) | H = 16L | 4^(8j)·4^(jd)/4^(j(d+8)) = 1; H/(H − 1) ≤ 1 + 1/(2L) iff H − 1 ≥ 2L; s ≤ e^(−n) ≤ 1/L | = bridge_ready | R01 (Ready) |
| 3.13 (sample) | the three sends | jumps P − 1 ∈ [1/2, 3/2], 4/P − 1 ∈ [3/5, 5/3], 3; counts echo·copies·(4/P)⁸ against 4⁸·echo·shares | true | none |
| 3.14 padded parades (headline, sample) | each slot kind; X = Z = ∅ | hub input: over(j) or down(j, u); stage input: star or up(j, u); labels separated by input slot and tag | split; = Parade.ready, seat_table | R01 (Ready) |
| 3.15 the walk (headline) | the march | over(j) joins two empty attics; down: hub to stage, up: stage to hub, one node | = walk_ready, walk_edge | R01 (Ready) |
| 4.16 stakes (headline, sample) | sh/#shares | gives 1, not 1/2; scale·price expands to lanes·half·(B/(mesh·P))^d·(copies/P⁸)/(2#shares); (d + 1)s⁴⁸⁰ ≤ s⁴⁵⁰; 4A² ≤ A³ | = valuation, value_near, coin_rule | none |
| 4.17 (sample) | swap; f_π | op π(z, x) = [f_π x = z] = f_π.symm.toMatrix z x; f.trans f.symm = ofSet(src); 21 Mathlib names elaborate | true | none |
| 4.18 (sample) | four shares | b = {1,2,3}, c = {2,3}: #cᶜ = 2 < 3, v = {1,2}, a = {3}, #a = 3 + 2 − 4 | = exists_advance, exchange | none |
| 4.19 (sample) | N = 2⁴⁰ | 2·10⁷ ≤ 1.1·10¹²; (log 2)³ ≈ 0.333 ≥ 2/N; full fog: s⁴⁰⁰ + coin/N⁴³ ≤ streak/N | = stake_rough, stake_clear, stake_mist | none |
| 4.20 (used by 4.21) | k = m; k = 0 | stake(input) ≤ ½·2/rows; 2s⁴⁵⁰ + A⁻³⁸ ≤ A⁻³⁵, then stake(t)/A³⁵ ≤ A⁻³⁰ | = flag_stake, input_stake, head_stake | none |
| 4.21(b), (d) lost stake (headline) | C ≤ I | ½·1·A⁻¹²⁰ ≤ A⁻¹⁰⁰; ν ∈ [(3/5)s⁻⁵⁰⁰, 2s⁻⁵⁰⁰] ⊆ [s⁻⁴⁵⁰, s⁻¹⁰⁰⁰⁰] | = lost_stake, suite_ok, lost_bound | none |
| 4.21(c) | main terms | price(t)·R/(2I) = price(s)·α·(R/(1+t)⁸)/I against price(s)·(C/I)·α; 2s⁴⁵⁰ + s⁵⁰⁰ + 2s³⁰⁰ ≤ s¹⁰ | = balanced | none |
| 4.22 (sample) | seven items | Defs 8.5, 8.6 on printed p. 169; 8.7–8.9 on p. 170; Thm 12.9 p. 338; rank clause and "Repeating the matrices" p. 339; §12.4.2 and link tag p. 341; p. 345 | each item agrees with the text | none |
| needs lines; Conventions, line 40 | signed copy; order with the supplier appended | section check 0 → 39 UNRESOLVED; dependency check UPWARD at lines 83, 109, 147, 167, 201, 224 | supplier hidden and unordered | R01, R02 |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealization 1.1 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.1 | SimultaneousArithmeticRealization 1.2 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.1 | HyperfiniteLengthCategories 2.4 | accepted design on the job board only; in the merge order, no roadmap text | yes, in the design | R02 |
| 1.1 | HyperfiniteLengthCategories 2.5 | accepted design on the job board only; in the merge order, no roadmap text | yes, in the design | R02 |
| 1.1 | HyperfiniteLengthCategories 4.9 | accepted design on the job board only; in the merge order, no roadmap text | yes, in the design | R02 |
| 1.1 | HyperfiniteLengthCategories 4.10 | accepted design on the job board only; in the merge order, no roadmap text | yes, in the design | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | accepted design on the job board only; in the merge order, no roadmap text | yes, in the design: scales | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | accepted design on the job board only; in the merge order, no roadmap text | yes, in the design | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | accepted design on the job board only; in the merge order, no roadmap text | yes, in the design | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted design on the job board only; in the merge order, no roadmap text | yes, in the design | R02 |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the job board only; in the merge order, no roadmap text | yes, in the design | R02 |
| 1.2 | SimultaneousArithmeticRealization 1.2 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.3 | SimultaneousArithmeticRealization 1.1 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.3 | SimultaneousArithmeticRealization 1.2 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.3 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.4 | SimultaneousArithmeticRealization 1.1 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.4 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.4 | SimultaneousArithmeticRealization 1.4 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.1 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.2 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.4 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.5 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head 9924448 | yes: sectors, cones, density c·‖dir x‖^(−(#ι+2)), mass |  |
| 1.6 | SimultaneousArithmeticRealization 1.1 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.6 | SimultaneousArithmeticRealization 1.4 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.2 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.4 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.5 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.6 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 1.7 | ActivationOfProjectedProductsPartII §4.14 | open head 493e61a | yes: (a) problems and range, (c) certificates, validity, claim, (e) knots |  |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head 9924448 | yes: sectors, cones, density c·‖dir x‖^(−(#ι+2)), mass |  |
| 2.8 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 2.8 | ObstructionToMixing §1.2 | open head b5de37a | yes: shapes, capacities w ≤ full ≤ spec |  |
| 2.8 | ObstructionToMixing §1.3 | open head b5de37a | yes: (c) P, B ∈ [3/2, 5/2] |  |
| 2.8 | ObstructionToMixing §1.7 | open head b5de37a | yes: (a) product formula; (b) floors, ceilings, factor 2 |  |
| 2.8 | ObstructionToMixing §2.8 | open head b5de37a | yes: boards, push, pending |  |
| 2.8 | ObstructionToMixing §3.13 | open head b5de37a | yes: (a) t ≥ 1/(100d), price ratio 2α/(1+t)⁸; (c) I, lanes ≤ zmin |  |
| 2.8 | ObstructionToMixing §5.24 | open head b5de37a | yes: blocks, steps, #boards ≤ A², #steps ≤ A³ |  |
| 2.8 | ObstructionToMixing §5.26 | open head b5de37a | yes: media, cylinders (c), #Lanes = lanes (d), every medium (e) |  |
| 2.8 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 2.9 | SimultaneousArithmeticRealization 1.1 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 2.9 | ActivationOfProjectedProductsPartII §4.14 | open head 493e61a | yes: (a) problems and range, (c) certificates, validity, claim, (e) knots |  |
| 2.9 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 2.9 | ObstructionToMixing §1.2 | open head b5de37a | yes: shapes, capacities w ≤ full ≤ spec |  |
| 2.9 | ObstructionToMixing §1.3 | open head b5de37a | yes: (c) P, B ∈ [3/2, 5/2] |  |
| 2.9 | ObstructionToMixing §2.8 | open head b5de37a | yes: boards, push, pending |  |
| 2.9 | ObstructionToMixing §5.24 | open head b5de37a | yes: blocks, steps, #boards ≤ A², #steps ≤ A³ |  |
| 2.10 | SimultaneousArithmeticRealization 1.1 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 2.10 | ActivationOfProjectedProductsPartII §4.14 | open head 493e61a | yes: (a) problems and range, (c) certificates, validity, claim, (e) knots |  |
| 2.10 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 2.10 | ObstructionToMixing §3.13 | open head b5de37a | yes: (a) t ≥ 1/(100d), price ratio 2α/(1+t)⁸; (c) I, lanes ≤ zmin |  |
| 2.10 | ObstructionToMixing §3.14 | open head b5de37a | yes: (b) side·K = band·h/(1+t), T ≤ target |  |
| 2.10 | ObstructionToMixing §3.15 | open head b5de37a | yes: rows, R, C, good; Close(s⁵⁰⁰), Close(A⁻³⁸) |  |
| 2.10 | ObstructionToMixing §3.17 | open head b5de37a | yes: passes and y-tiles |  |
| 2.10 | ObstructionToMixing §3.18 | open head b5de37a | yes: (a) bound on y-centres; keepX, keepZ |  |
| 2.10 | ObstructionToMixing §5.24 | open head b5de37a | yes: blocks, steps, #boards ≤ A², #steps ≤ A³ |  |
| 2.10 | ObstructionToMixing §5.26 | open head b5de37a | yes: media, cylinders (c), #Lanes = lanes (d), every medium (e) |  |
| 3.11 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 3.11 | SimultaneousArithmeticRealization 1.1 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 3.11 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 3.12 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 3.12 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 3.13 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 3.13 | ObstructionToMixing §1.3 | open head b5de37a | yes: (c) P, B ∈ [3/2, 5/2] |  |
| 3.13 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 4.16 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 4.16 | ObstructionToMixing §1.5 | open head b5de37a | yes: lanes, price = lanes·B^d/P^(d+8) |  |
| 4.16 | ObstructionToMixing §1.6 | open head b5de37a | yes: (a) Close(N⁻⁵⁸) and Close(10⁶N⁻⁴⁰); (c) N⁻⁴³ |  |
| 4.16 | ObstructionToMixing §1.7 | open head b5de37a | yes: (a) product formula; (b) floors, ceilings, factor 2 |  |
| 4.16 | ObstructionToMixing §5.24 | open head b5de37a | yes: blocks, steps, #boards ≤ A², #steps ≤ A³ |  |
| 4.16 | ObstructionToMixing §5.26 | open head b5de37a | yes: media, cylinders (c), #Lanes = lanes (d), every medium (e) |  |
| 4.16 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 4.17 | SimultaneousArithmeticRealization 1.1 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 4.17 | SimultaneousArithmeticRealization 1.2 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 4.19 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 4.19 | ObstructionToMixing §1.6 | open head b5de37a | yes: (a) Close(N⁻⁵⁸) and Close(10⁶N⁻⁴⁰); (c) N⁻⁴³ |  |
| 4.19 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 4.20 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 4.20 | ObstructionToMixing §1.7 | open head b5de37a | yes: (a) product formula; (b) floors, ceilings, factor 2 |  |
| 4.20 | ObstructionToMixing §3.13 | open head b5de37a | yes: (a) t ≥ 1/(100d), price ratio 2α/(1+t)⁸; (c) I, lanes ≤ zmin |  |
| 4.20 | ObstructionToMixing §3.15 | open head b5de37a | yes: rows, R, C, good; Close(s⁵⁰⁰), Close(A⁻³⁸) |  |
| 4.20 | ObstructionToMixing §3.18 | open head b5de37a | yes: (a) bound on y-centres; keepX, keepZ |  |
| 4.20 | ObstructionToMixing §4.19 | open head b5de37a | yes: (a) Close(s³⁰⁰) retentions at fine sizes |  |
| 4.20 | ObstructionToMixing §4.20 | open head b5de37a | yes: Regular; (a) existence at fine n ≤ s⁻¹⁰⁰⁰⁰ |  |
| 4.20 | ObstructionToMixing §4.21 | open head b5de37a | yes: Good; (a) not Good ≤ A⁻¹²⁰ |  |
| 4.20 | ObstructionToMixing §5.24 | open head b5de37a | yes: blocks, steps, #boards ≤ A², #steps ≤ A³ |  |
| 4.20 | ObstructionToMixing §5.26 | open head b5de37a | yes: media, cylinders (c), #Lanes = lanes (d), every medium (e) |  |
| 4.20 | ObstructionToMixing §5.27 | open head b5de37a | yes: (c) chart, (d) every medium |  |
| 4.20 | ActivationOfProjectedProductsPartII §4.14 | open head 493e61a | yes: (a) problems and range, (c) certificates, validity, claim, (e) knots |  |
| 4.20 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |
| 4.21 | ObstructionToMixing §1.1 | open head b5de37a | yes: stages, e(p), bounds (a)–(c) |  |
| 4.21 | ObstructionToMixing §1.3 | open head b5de37a | yes: (c) P, B ∈ [3/2, 5/2] |  |
| 4.21 | ObstructionToMixing §3.13 | open head b5de37a | yes: (a) t ≥ 1/(100d), price ratio 2α/(1+t)⁸; (c) I, lanes ≤ zmin |  |
| 4.21 | ObstructionToMixing §3.15 | open head b5de37a | yes: rows, R, C, good; Close(s⁵⁰⁰), Close(A⁻³⁸) |  |
| 4.21 | ObstructionToMixing §4.19 | open head b5de37a | yes: (a) Close(s³⁰⁰) retentions at fine sizes |  |
| 4.21 | ObstructionToMixing §4.20 | open head b5de37a | yes: Regular; (a) existence at fine n ≤ s⁻¹⁰⁰⁰⁰ |  |
| 4.21 | ObstructionToMixing §4.21 | open head b5de37a | yes: Good; (a) not Good ≤ A⁻¹²⁰ |  |
| 4.21 | ObstructionToMixing §5.26 | open head b5de37a | yes: media, cylinders (c), #Lanes = lanes (d), every medium (e) |  |
| 4.21 | SimultaneousArithmeticRealization 1.3 | no: not on main, at no open head, not in the merge order | not verifiable | R01 |

**Checks as run.**

```text
depcheck: 156 roadmaps, 872 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
probe, signed copy: sections: 39 finding(s), all UNRESOLVED, "no roadmap has that name"
probe, order with SimultaneousArithmeticRealization appended: UPWARD: ObstructionToMixingPartII (#599) -> SimultaneousArithmeticRealization (#648) at README lines [83, 109, 147, 167, 201, 224]
```

- Earlier findings: R01 not repaired (re-raised), R02 not repaired, C01 not repaired; the folder is unchanged since the head they were raised at.
- Source locators checked: the OAI26lib files of the fifteen sampled sections and of every headline (Action, Closure, Weight, Sums, Frame, Activate, Panel, Tower, Population, Lights, Inventory, Yards, Routes, Pad, Walk, Limits, Stake, Switch, Basket, Faces, Expose, Balance, Sample at 25d68c0), with the library's Ready, Ops and Basic for Ready, Scalar and Fits; the seven items of 4.22 in OAI26TSF, printed pages read from the running heads.
- Library declarations opened at the pin: the 21 Mathlib names of 4.17, 4.18 and the supplier contracts, elaborated with `#check`; `PEquiv.toMatrix_mul_apply` in `Mathlib/Data/Matrix/PEquiv.lean`. The pinned Tau Ceti has no stock, panel, activation problem or length category (searched by object).
- Cross-roadmap citations resolved: 101 on the needs lines (table above; 58 found and stating what is used, 9 found in board designs only, 34 not found); of the consumers paragraph, the veto of ObstructionToMixingPartIII (its §6.21, which cites §§1.1–3.15 here by these ids), SamplingFromExpandingNetsPartII §4.19(b), HyperfiniteLengthCategoriesPartII §5.14(e) (board design) and InterpolationAtRetainedPlacesPartIII found.
- Automatic checks: all passed at this head; none set aside. Elaboration: `lake env lean` of `Suggested.lean` gives no output; it declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Headlines: panel activation 1.7(c), the fit 2.10(c), the ready gates 3.12, 3.14, 3.15, the stakes 4.16(c), 4.21(b), (d). None is statable at the pins (Ready needs sectors with the angular measure and matrix certificates; the fit and the stakes need stages, boards and media); the module docstring names each with the carrier it lacks. Nothing is padding.
- Filed text: 22 sections compared; departures: none. The filed family citations (SAR §§1–6, Part I §n, HLC §n) follow to the ids those texts have now; §17 is carried as 4.17(b) with the Mathlib laws cited. Beyond the filed text: 4.17(a) for every stock, every medium in Layers 2–4, 4.21(a) for every board, the frame-free remark of 1.5, the Checks.
- `metadata.toml`: `topic = "math.CO"`, `core = true`; no change outside the folder.

Downstream use: panel activation 1.7(c), 5 clauses: valid environment → SimultaneousArithmeticRealization §1.1(a) (not readable; ObstructionToMixing §0.28(a) states it); stock fitting e → SimultaneousArithmeticRealization §1.1(e) (not readable, R01); packed piece → 1.3(c); weight and Up → Conventions, 1.4, ObstructionToMixing §0.28(b); Ready → SimultaneousArithmeticRealization §1.2(e) (not readable, R01).

Downstream use: the fit 2.10(c), 4 clauses: stage and e(p) → ObstructionToMixing §1.1; medium → ObstructionToMixing §5.26; stock(p) → 2.8–2.10; Fits → SimultaneousArithmeticRealization §1.1(e) (not readable, R01).

Downstream use: the walk 3.15, as the veto of ObstructionToMixingPartIII uses it, 4 clauses: march and walk → 3.14, 3.15; tolerance 1/L → ObstructionToMixing §1.1; hub and stage slots → 2.8; Ready → SimultaneousArithmeticRealization §1.2(e) (not readable, R01).

Overlap check: read ObstructionToMixingPartIII, ObstructionToMixing, ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, InterpolationAtRetainedPlacesPartIII; nothing shared (the first and the last cite this roadmap's sections; the pack of ActivationOfProjectedProductsPartV §3.13 is another object; environments and Up/Close are stated by ObstructionToMixing §0.28 and cited here from SimultaneousArithmeticRealization, see R01).

Source independence: 23 passages compared with 2 sources (the sampled sections and headlines against their OAI26lib files and docstrings, the seven items of 4.22 against OAI26TSF), none shared beyond object names, titles and forced formulas (longest run 7 words); largest share OAI26lib, 21 of 28 locators; contents compared with OAI26lib (files, no table of contents) and OAI26TSF Ch. 8 and §12.4: independent, the order forced by the needs lines (1.7 needs 1.3–1.6; 3.11 needs 2.8–2.10; 3.12 needs 1.7; 3.14 needs 3.11–3.13; 4.20 needs 4.16).

Research link: Layers 1–4 supply the inputs of the veto of ObstructionToMixingPartIII, the formal library's form of Theorem 12.9 of OpenAI (2026), Finiteness of Tate–Shafarevich groups of abelian varieties over number fields, which that collection's assemblies use for finiteness of Ш and for zeros and ranks of elliptic L-functions; rests on the README Summary and OAI26TSF pp. 338–339, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: every headline and central notion is carried by the OpenAI collection's Lean files at 25d68c0, read, with OAI26TSF; neither is refereed. Field: mathematics. No source author matches CBirkbeck. Lowest rung: Mathlib `finsum` and `PEquiv.toMatrix`.

## Not verifiable

- SimultaneousArithmeticRealization §§1.1–1.6 (34 needs-line citations, and the Check it is cited for in 4.17): no roadmap text on main, at an open head or in its board package, which holds the filed target and two design reviews only.
- The cited sections of HyperfiniteLengthCategories and its Parts II and III were read in accepted board designs, not in a roadmap text.
- The formal library was read as text at the cited commit; nothing was built.

## Source issues

- none

## For the human reviewers

- Whether SimultaneousArithmeticRealization is admitted to the merge order and opened as a roadmap pull request ahead of this roadmap (R01): it is absent from the merge order, and its board package has no accepted design.
- Licence: OAI26lib and OAI26TSF are machine-written texts under Apache License 2.0 with the copyright placeholder unfilled (filed text); the README's 21 sections restate the library file by file, and 1.3(b) lists a valid panel's clauses in the field order of `Panel.Valid` (Housing/Panel.lean).
