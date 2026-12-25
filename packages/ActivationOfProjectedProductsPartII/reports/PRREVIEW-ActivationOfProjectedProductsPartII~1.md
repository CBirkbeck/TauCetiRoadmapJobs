# Review of ActivationOfProjectedProductsPartII (pull request #8982 at 29bf8e5)
**Verdict:** accepted

**Summary.** Accepted. I found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text. Every sampled section agrees with the formal library at the files and declarations it names, and every locator into the manuscript holds at its printed page. The three proofs written here (3.12(e), 3.13(e), 4.16(f)) and the polyhedral-cone sandwich of 3.10(e), which is the one Lean statement, follow from the sections they cite. There are three small corrections: a description that does not mention Part I and says no path outside the folder changes; a clash on ConvexAnalysisAndDuality §1.5, which two other open pull requests also add; and one out-of-date consumer sentence. There are no format notes. One sequencing question is left for the human reviewers: Part I of the family is not yet in the repository.

## C01 — The description says every unlisted roadmap is a consumer, but Part I is a prerequisite that is neither on main nor in a pull request

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." A maintainer who reads this will not see that this pull request cannot be used before another roadmap lands. ActivationOfProjectedProducts (Part I) supplies the environment E.lex of 2.6(a), the traces, feet and liveness of 2.9 and 4.15(c), and the entropy H_τ at a foot. The README cites it clause by clause in the four Dependencies paragraphs (lines 231, 333, 480, 610) and in its own supplier-contract subsection. Part I is not on main and has no pull request; it exists only as an accepted design on the board.

The same description also says that the change touches no file outside the roadmap's own folder. A reader relies on that to know which other roadmaps the merge alters. The change in fact adds lines to `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` and `Suggested.lean`, which the paragraph before it names as supplier additions.

Suggested wording: "ActivationOfProjectedProducts (Part I), earlier in the merge order, supplies Layers 2–4 and has no pull request yet; it must reach main first, and its ids then go on the `*Needs:*` lines". For the second sentence: "outside this folder only the ConvexAnalysisAndDuality supplier additions change".

## C02 — ConvexAnalysisAndDuality §1.5 is also added by two other open pull requests, with a different subject

At their heads, #8496 (2c424ca) and #8975 (4c3750b) each add a section `### 1.5 Alternatives for convex sets` at the end of Layer 1 of ConvexAnalysisAndDuality (line 237 of that README). This pull request adds `### 1.5 Fourier–Motzkin elimination` and `### 1.6 Cuts of a convex body by hyperplanes` at the same place. Whichever merges second has to renumber its addition and its citations. For this pull request, those citations are README lines 356, 363, 388, 392, 480, 615, 638, 704 and 705, and the docstring of `polyhedralCone_sandwich` (`Suggested.lean` line 49).

## C03 — The Downstream consumers paragraph still lists SimultaneousArithmeticRealizationPartIII as a planned use

Line 614 says that ActivationOfProjectedProductsPartV and SimultaneousArithmeticRealization Parts II and IV use this roadmap, and that "the other uses listed are planned". Line 616 then lists Part III's use as "Layers 1–4 with 4.15 as a hypothesis (Part III)". SimultaneousArithmeticRealizationPartIII is now an open roadmap (#8995 at dd7e1ca). Its `*Needs:*` lines and Dependencies cite §§1.1, 1.2, 1.3, 1.4, 2.6, 2.9, 3.10, 3.11, 3.12, 4.14, 4.15 and 4.16. Suggested fix: move it into the first sentence of line 614 with those sections.

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 booths, solo prices, offers | Check on nonnegative prices; library ANG/Raw/Price, Solo, Offer, Type | q(u) ≤ q(u+w) ≤ q(u)+c gives c ≥ 0; with ≥ reversed, every c ≤ 0 offers every good w | holds; each clause = library lemma (mono, free, convex, cold_bound, pay_vertical, recede, copy) | none |
| 1.2 sector types | fresh station of [−1,1], two labels; constant f | solo(id, e_∗) = (1/√2)·log 2 ≈ 0.490129 > 0, id still type K; constant: solo 0 at every face | holds; Hue, Hue.make, by_pi match | none |
| 1.3 capacity (headline) | K=[−1,1], p=m₁; p=e_∗; U=V | rise(m₁) = (1−1/√2)/2 ≈ 0.146447 ≤ 2; rise(e_∗) = mass = 0.707107; U=V gives price 0 | holds; offer_sharp, solo_le_rise match | none |
| 1.4 bounds on the rise | f=m₁−m_∗, g=e_∗; f=c·e_∗, g=0; f=0 | √2·0.146447 = 0.207107 ≤ 2; without f≤0: c²·mass(K) > 0 = 2‖ĝ‖²; 0 ≤ 2‖ĝ‖² | holds; hypothesis needed | none |
| 1.5 pivot (headline) | f=g=id in ℤ/2 on [−1,1], r=0; library Offer.pivot | f+g=0 known, f unknown at e_∗ (solo 0.4901 > 0): r ≠ 0 needed; hypotheses equal library's | holds | none |
| 1.18 fresh stations, all costs | ι empty; d=1, [−1,1], #A=2; redundant form f≤0 | e = log#A, ht 0; e = 0.490129 versus 0.693147 without mass; chamber unchanged since f<0 inside | holds; fresh_hue/e/ht for all C, a, k | none |
| 2.6 studios, typed signals, pads | split of [−1,1] by m₁, m=2 | pad e = 2·0.353553·log 2 = 0.490129 = mass(K)·log 2 | equality case holds; Studio, Kind, lex, Typed match | none |
| 2.7 vertical comparison, enabled splits | d=0, d=1 on identity; X=0 | solo(f,0)=0; solo(id,e_∗)=e>0 so d≤0 sharp; Y+0=Y gives equality | holds; vertical, recover, Split.enabled | none |
| 2.8 realms | constants; x and x+c | read with empty family holds constants; x−(x+c) = −c transparent | holds; six rules = Realm fields (ground = vert d d) | none |
| 2.9 free deductions | Y=X; library Sound.Holds | shift = D·(P(−2w) + 2w·e_∗) as README; reflexive appending at fee 0 | holds | none |
| 3.10(c),(d) sector sandwich | ι empty, a,b,c·e_∗; hull of [−2,−1],[1,2] | hypothesis ⇔ c ≤ min(a,b), f = min(a,b)·e_∗; hull [−2,2] | holds; balance, across match | none |
| 3.10(e) `polyhedralCone_sandwich` (headline) | V=0; X=Y={0}; V=ℝ, X=Z=ℝ, Y={0}, ℓ=id; probe simp/aesop/⟨0,_⟩ | f=c works; Check: f≤id and 0≤f on ℝ incompatible, (0,−1) ∈ bad via p=−1; probe fails | true with ℓ>0 on X∪Y; positivity needed; not padding | none |
| 3.11 splits, slices, splices | K=[−1,1], f = m₁−2m_∗, 2m_∗−m₁, m₁, 0; f = c·e_∗ | s−2<0 all; 2−s>0 none; [−1,0],[0,1]; 0 all only; constant c gives no split | exactly one alternative each | none |
| 3.12 angular projection (headline) | K=[−1,−½], J=[½,1]; K=[−1,1], J=[0,1]; (e) by two paths | ½−s ∈ [1,3/2] gives none, proj 0; −m₁ splits, proj = L(x); paths from x ≡ x end ≡ | holds; trim, origin = Classical.epsilon of the type set | none |
| 3.13 refinement, products, partitions | [−1,0],[0,1]; R₁=R₂=K; facing; (e) via (a) | cover gives x ≡ sum; repeated index gives x ≡ 2x; [−1,1] faces neither [0,2] nor [−2,0] | holds; apartness needed | none |
| 4.14 problems, certificates, knots | w=2, n=2, z=0.3; ι empty; library dim | knots ±½; tangent 0.05 > −0.55; dim ι = d+1 gives (R_y/R_x)^(d+2)/t^(d+1), (R_y/R_x)²/t at d=0 | holds; Cert, Hop, Knot match | none |
| 4.15 activation inequality (headline) | no edges, c≤0; a=b=¼, k=2; Apex/Spirit.lean | left ≤ 0 ≤ right; factor 1, loss 8; slot, xCap, yCap, Ready, val, Spirit equal field by field | definition matches library | none |
| 4.16 inputs, pads, outputs | ι empty, singletons, k=3; δ=0 | xCap = log 8·D/Z = rate of fresh ℤ/8 station; fee 0 | holds; Cheap, OpenAir, xPad_open, output_may_fee match | none |
| 4.17 comparison with OAI26TSF | 12 items | Defs 8.24 p.186, 8.25 p.187, 8.26–8.28 p.189, lemma pp.190–191, 8.41–8.43 p.203, 8.61–8.62 p.222, Thm 14.1 p.387 | contents and pages hold | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, #7656 at 4300cfd | yes: scenes, apartments | |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes: reads, tests, exact tests | |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes | yes: ports at none and finite places | |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, #8410 at b8bf580 | yes: sites, core, Mix_t | |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes: configurations, holding, record | |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: flavours; mono, free, convex | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, #8422 at 9924448 | yes: labs with the ten laws; prices of rolls as limits; fin ≤ cold | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: charts (f) | |
| 1.1 | ArithmeticTensorProductFormulaPartX §2.4 | yes, #8408 at 79e6dc6 | yes: sites, core, site maps | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: reels; products of ready reels ready | |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: copy at nonarchimedean flavours, s ⊆ r, s nonempty | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: desk of a ready reel, ent = H | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (e) width limit, U nonempty | |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes, #7719 at ad5954d | yes: Gaussian width | |
| 1.3 | PressureLawsAndTaggedPackets §1.7 | yes | yes: ent_c | |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes | yes: H_x of a desk | |
| 1.4 | ArithmeticTensorProductFormula §1.1 | yes | yes | |
| 1.4 | ArithmeticTensorProductFormula §1.3 | yes | yes: (a) w({x, y}) = ‖x − y‖ | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (d) for H ≥ 0 continuous, homogeneous | |
| 1.18 | PressureLawsAndTaggedPackets §1.1 | yes | yes | |
| 1.18 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: costs | |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: ready reels, heights | |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (f) weight(normals K) = mass(K) | |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes | yes: crown reel promoted; (a) under WAPI, (b) without | |
| 2.6 | PressureLawsAndTaggedPackets §1.1 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: kits; ht_nonneg, ht_prod | |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass; null boundaries (b) | |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes | yes: fresh sector stations | |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §1.7 | yes | yes: Q_c | |
| 2.7 | PressureLawsAndTaggedPackets §1.8 | yes | yes: flow laws | |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: (c) translation invariance | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: a context's cost is the lab's price of the product of reels | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes: (a) flow laws for every kit | |
| 3.10 | ConvexAnalysisAndDuality §1.5 | yes, this pull request | yes: B finite-dimensional, continuity, images and sums | id contested (C02) |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (a) cone(K) = {faces ≤ 0} | |
| 3.11 | ConvexAnalysisAndDuality §1.6 | yes, this pull request | yes: nonconstant affine g, pieces with interior cover P | id moves with C02 |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass, density of Λ (c) | |
| 4.14 | ActivationOfProjectedProductsPartIII §2.18 | yes, #8480 at 872a870 | yes: chunks, Wet, payoff, fleets | |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass | |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: heights of products | |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes | yes: fresh stations | |
| Dependencies of Layers 1–4 | ActivationOfProjectedProducts §§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.11, 5.12 | in its accepted board design only | yes, clause by clause: 1.1(a), (c), (d), (i); 1.2(a)–(c), (i), (iii); 2.4(h); 3.6(b), (i); 3.8(c), (f); 4.11(c); 5.12(a)–(c) | off the `*Needs:*` lines (human reviewers) |

Downstream use: 4.15(c), 12 clauses: studio → 2.6(a); E.lex → 2.6(a) with ActivationOfProjectedProducts §1.1(a); problem and range → 4.14(a); Ready → 4.15(b), 4.14(b), (c); trace → ActivationOfProjectedProducts §3.6(b); exact test → PressureLawsAndTaggedPackets §1.6; foot → ActivationOfProjectedProducts §3.7; live → ActivationOfProjectedProducts §3.8; typed → 2.6(b); output and proj → 4.15(a), 3.12(c); H_τ → ActivationOfProjectedProducts §4.11; xCap, yCap, mass → 4.15(a), PressureLawsAndTaggedPacketsPartIV §5.10(b).

Downstream use: `polyhedralCone_sandwich`, 5 clauses: finite dimension → Mathlib `FiniteDimensional`; polyhedral cones → Mathlib `PointedCone.DualFG` (DualFinite.lean); ℓ, a, b, c, f → `Module.Dual`; elimination of the existential → ConvexAnalysisAndDuality §1.5; separation of (0, −1) → that section's forms.

Downstream use: 3.13(c) resolution over an apart family, 5 clauses: x typed on K → 2.6(b); apart family → 3.13(c); cover at level 1 → PressureLawsAndTaggedPacketsPartIV §5.10(a); proj → 3.12(c); ≡ → 2.8.

Overlap check: read ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartIII, SimultaneousArithmeticRealizationPartII, PressureLawsAndTaggedPacketsPartIV and SimultaneousFeasibilityOfPricesPartIII; nothing shared. Part V and the two SimultaneousArithmeticRealization parts cite booths, studios, realms and the projection from this roadmap. PressureLawsAndTaggedPacketsPartIV owns sectors, cones and fresh sector stations, which this roadmap cites. SimultaneousFeasibilityOfPricesPartIII's beams are signals of ticket bundles, a different object. ConvexAnalysisAndDuality §1.5 is contested (C02).

- Filed text: 17 sections compared (board issue 41536, §§1–17 with its scope paragraph and "Why it matters"); departures: none. The filed §6(c) first sentence is carried as 1.18, and §14(d) as a citation of ActivationOfProjectedProductsPartIII §2.18, which has the same content. The filed additions to ConvexAnalysisAndDuality are carried as its §§1.5–1.6. Beyond the filed text: 1.18 as its own section, 3.10(e) with its Lean statement, 3.12(e), 3.13(e), 4.16(f), and the Checks.
- Source locators checked against the text: 13 of OAI26TSF (printed pages read from running heads: §8.3 p.184, §8.3.1 p.185, Defs 8.24–8.28 pp.186–189, lemma pp.190–191, §§8.3.4–8.3.5 pp.191–192, 8.41–8.43 p.203, 8.61–8.62 p.222, §14.2 and Thm 14.1 p.387). Also 25 OAI26lib files at commit 25d68c0 (ANG/Raw/*, Studio, Typed, Pads, Realm, Vertical, Enable, May, Balance, Projection; Apex/ACT/Cert, Hop, Knot; Apex/Spirit, Wind/Angular; Gate/Drum/Copy, Space, Path; DeskTheory/Meter).
- Library declarations opened at the pins: Mathlib `PointedCone.DualFG` (Mathlib/Geometry/Convex/Cone/DualFinite.lean), plus 14 Mathlib names elaborated by `#check`. Root `limUnder` is absent; the README's `Filter.limUnder` exists. Tau Ceti: `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep` (Analysis/Convex/Polyhedron/Projection.lean); `TauCeti.exists_nonneg_mul_le_iff` (Analysis/Convex/FourierMotzkin.lean); `PointedCone.fg_iff_dualFG` (Geometry/Convex/Cone/MinkowskiWeyl.lean); `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq` (Geometry/Convex/Cone/Farkas.lean); the five `TauCeti.Convex.signCell` names (Analysis/Convex/Polyhedron/SignCell/Basic.lean).
- Cross-roadmap citations resolved: 44 `*Needs:*` citations (table above), 21 Part I clauses in its accepted design, and the "Known"/compared citations (ConvexAnalysisAndDuality §§1.3, 1.4, 2.4, ScatteringDiagrams §1.1, TensorProductCombinatorics §1.3, LowRankRandomizedAndTensorApproximation §3.6 at #8422). Also the chain: ActivationOfProjectedProductsPartV §3.14(c), (d) at d6fc2f4, and ActivationOfProjectedProductsPartIV §§1.1(d), 3.9 in its board design.
- Automatic checks: all passed. Dependency check rerun: "depcheck: 133 roadmaps, 643 edges, 0 problem(s)". Section check rerun: "sections: 0 finding(s)", with the open heads named above.
- Elaboration: `Suggested.lean` elaborates with the one `sorry` warning; the one declaration has no section binders, and its elaborated type equals 3.10(e). A one-tactic probe (`simp`, `aesop`, `exact ⟨0, _⟩`) leaves goals open.
- metadata: `topic = "math.NT"`, `core = true`, correct for a number-theory roadmap.

Source independence: 29 passages compared with 2 sources: OAI26lib at the files of 1.1–1.5, 1.18, 2.6–2.9, 3.10(c), 3.12(c), 4.14(b), (c), (e), 4.15 and 4.16, and OAI26TSF at Definitions 8.24–8.28, 8.41–8.42, 8.61, Proposition 8.43, Assumption 8.62 and Theorem 14.1 against the twelve items of 4.17. None shares more than identifiers, formulas and lists of conditions that can be written one way. Largest share: OAI26lib, about 66 of 107 locators (OAI26TSF 39, Zie95 2). Contents compared with OAI26lib's folders and OAI26TSF §§8.3.1–8.3.3: independent. Layers 2 and 3 split §8.3.2, 4.14 stands apart from the geometry, and the order is forced by the `*Needs:*` lines (1.3 on 1.2, 1.5 on 1.4, 2.6 on 1.18, 2.7 on 1.5, 3.11 on 2.8 and 3.10, 3.12 on 3.11, 4.15 on 3.12).

Research link: 4.15(c) is the activation inequality that the OpenAI collection's assemblies take as data for zeros of elliptic L-functions, rank equal to order of vanishing and finiteness of Ш (OpenAI 2026, OAI26TSF Assumption 8.62 and Proposition 8.43, read). Layers 1–3 are the angular calculus of its §§8.3.1–8.3.3. This rests on the README's Summary and on OAI26TSF.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: OAI26lib (openai/math, commit 25d68c0) carries capacity, the pivot, the sector sandwich, the projection and the inequality; 3.10(e) generalises its `balance` by Fourier–Motzkin elimination (Ziegler, Springer GTM 152, 1995). Field: mathematics; no cited author matches CBirkbeck.

## Not verifiable

- Zie95 Lecture 1, cited for Fourier–Motzkin elimination in the locators of 3.10: settled as uncertified, not read.
- ActivationOfProjectedProducts (Part I): no text on main or in an open pull request. Its cited clauses were checked in its accepted design on the board, not in its package text, which this checkout does not hold.
- ActivationOfProjectedProductsPartIV §§1.1(d) and 3.9, named in the route of 4.15 and in 4.17: read in its board design only.

## Source issues

- none

## For the human reviewers

- ActivationOfProjectedProducts (Part I) supplies Layers 2–4 and 4.15(c), but it is only an accepted board design with no pull request. Its ids stand off the `*Needs:*` lines (README line 32) until it reaches the repository. Whether this pull request waits for Part I is yours to decide.
