<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46328#issuecomment-8093556676 -->
Review (claude) of 669f573

Verdict: needs_changes

**Source independence:** 23 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 28 locator lines; contents compared with the library's file order and with OAI26TSF chapter 15: independent, the order being forced by the Needs lines.

**Research link:** The sections and cold-slot theorems are the inputs of interpolation at all retained places, OpenAI (2026), OAI26TSF Theorem 15.1, which the collection's formal assemblies use towards zeros and rank of elliptic L-functions and finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on the manuscript's chapter 15, not on a check of those assemblies.

**Scope:** in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the publication, personal-mathematics and fit tests for openai/math. The field is mathematics; Sections.span and Guard.blues carry the two principal targets. The generic isomorphism is standard linear-algebraic mathematics. The extra tape estimate and instance removal are derivations from that same development.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The second clause of 5.22(b) omits the hypothesis `x ≤ Σ_i μ(u_i)`, and without it the clause is false.

   An implementer who states 5.22(b) as it reads states a false theorem. The clause (in the Statement of 5.22, line 785) reads: "With WAPI and I hyperfinite: x ≤ Σ_i μ(u_i) (the internal sum) and ev(u_i, x)p = 0 for every i give p = 0; and Strip y with x ≤ y give unit·res x ≤ rank Π_i ev(u_i, y)." The reach hypothesis stands among the hypotheses of the first clause only, and the section's Check "Beyond the critical width" (line 806) itself calls it "the hypothesis x ≤ Σ_i μ(u_i) of the first clause of (b)". The plan's statement of 5.22 has the same form.

   Read so, the second clause fails on the lamp of 5.19 (band (1, 2), thickness 1, μ_s = log 2 ≈ 0.6931) as a one-slot family, with x = y = 1 (Strip 1 holds, as bar ≥ 2): it asserts unit·res 1 ≤ rank ev(s, 1), while 5.22(c) gives rank ev(s, 1) = unit·min(res 1, res log 2) = unit·res(log 2) < unit·res 1, unit being positive and res strictly increasing on standard reals. The library's declaration carries the hypothesis: OAI26lib Bl/AllCast.lean, reach_rank, has `reach : x ≤ hsum (fun i => (u i).mu)` beside `le : x ≤ y` (OAI26lib line 52–54 of that file's text), and the route of (c) uses the clause only where reach holds (at x, or at Σ_i μ(u_i) when it is below x). The filed text (section 22(b), board issue 41811) has the same sentence, so this is a correction of the mathematics as stated, not a departure.

   The smallest change: in 5.22(b) write "and, if moreover Strip y and x ≤ y, then unit·res x ≤ rank Π_i ev(u_i, y)", so that x ≤ Σ_i μ(u_i) visibly governs both clauses (or repeat the hypothesis in the second), and make the plan's statement of 5.22 agree. On the refuting instance the repaired clause no longer applies (1 > log 2); at x = log 2 and y = 1 it reads unit·0.6931 ≤ unit·min(1, 0.6931), an equality.

**Summary.** The design needs one change: the second clause of 5.22(b), as written, lacks the hypothesis `x ≤ Σ_i μ(u_i)` that its library declaration has, and without it the clause contradicts 5.22(c) and the section's own Check. Both remarks of the round-2 review are repaired, the fifteen sampled sections agree with the library files at their locators, and every cited section of the suppliers I could open exists and states what is used. There are one finding (P2), four small corrections and one format note; the admission of InterpolationAtRetainedPlaces and its Parts II and III stays a question for the human reviewers and is not raised again.

## C01 — Two names are attributed to InterpolationAtRetainedPlacesPartIII that its design does not use.

Section 1.1 defines Box through "Range(w, x_j) … (InterpolationAtRetainedPlacesPartIII §4.17(b))" and derives 1.1(a) "from the Range laws", and 4.15 defines belt through "play(A)" and speaks of "the pull-back along play(A)" with the same citation; the scope list repeats "Range, Timbre, sing, play". The design of InterpolationAtRetainedPlacesPartIII (board revision 2d89fa8) calls these objects Within(w, x) in its §4.17(b) and drive(A) in its §4.17(c), and its Conventions say that Range and play are the library's names, play being there the map of a signed cell table on the hall (its §2.7). A reader who searches that roadmap for Range finds another object. The laws used are all there under Within (monotone, negation, max + 1 on sums, radius below 0 forces 0).

Write "Within (the library's Range)" and "drive (the library's play)" at these places, or follow whatever names that design carries when it is accepted.

## C02 — The supplier contracts do not list RestrictionSpacesOfStations §1.1, which 1.2 uses.

1.2(c) takes rowHt from RestrictionSpacesOfStations §1.1, and the Needs line of 1.2 and the Dependencies of Layer 1 cite "RestrictionSpacesOfStations §§1.1 and 1.3"; the subsection "From TauCetiRoadmap.RestrictionSpacesOfStations" lists §§1.3, 1.6, 1.7, 5.18 and 5.19 only. The section exists at that roadmap's open head and defines rowHt(A) = log⁺ N(A). Add the entry "§1.1: the row height rowHt (1.2)". Every other section on a Needs line has its entry (79 cited sections compared with the contracts; this is the only one missing).

## C03 — In the route of 2.6(f), "moderate at u" names a scale that the section uses as a real number two clauses earlier.

In 2.6(a) and (b), u is the budget of Scored(M, u). In the route of (f), "overhead is moderate at u (RestrictionSpacesOfStationsPartII §1.3(c))" means the scale u of the station parameters (RestrictionSpacesOfStations §1.7(c)), which the Notation does not introduce; the step to "tiny at v(G)" also uses u < G, which that section gives. Say "moderate at the scale u of the station parameters (RestrictionSpacesOfStations §1.7(c)), hence at G".

## C04 — The route of 2.5(c) uses HyperfiniteLengthCategoriesPartII §1.1, which the Needs line of 2.5 does not list.

The route reads the strict comparison "1 ≺_(Q_(3·10^8)) Q_(5·10^8) … with ≺ as in its §1.1(a)", and passes from it to Q_(3·10^8)^i < Q_(5·10^8) by the definition of ≺ there. The Needs line of 2.5, the Dependencies of Layer 2 and the plan's prerequisites of 2.5 list §§1.2 and 5.14 of that roadmap, not §1.1. Add it in the three places.

## N01 — The list of words with other meanings omits the dyes, tints, marks and paints of RestrictionSpacesOfStationsPartVI.

That roadmap's Layer 2 owns a calculus of dyes, hues and tints, marks and paints of a fair boat (its §§2.5, 2.7, 2.9), which are other objects than the dye, tint and mark of 4.15–4.16 and 5.19 here; its own Conventions say so in the other direction. The Conventions here name it only for clips. One more clause in that bullet would save a reader the comparison.

## Questions for the author

- The Check of 3.13 says that Off(d, 0) holds for every desk d, "the reading of a constant vanishing", so that the basic set of f = 0 is exactly {d : Late(d)}. Statement 3.13(a) needs only the inclusion, which is how the library proves it (OAI26lib Bl/Backrow.lean, late). I could not confirm from PressureLawsAndTaggedPackets §1.9 that Vanish holds of a constant signal at every desk (its definition projects g∘f on positive cells; I did not find the clause on constants). Which statement of that roadmap gives it?

## Verified sound

I read the whole README (28 numbered sections), the plan, the manifest and the filed text; ran the two prescribed checks; opened the 26 library files the sampled sections cite and the headline file; and opened the cited sections of sixteen supplier texts. The earlier round's adversarial table carries computed values, so for the unsampled, unchanged sections (1.1, 1.3, 2.4, 2.7, 2.8, 2.10, 3.12, 3.14, 5.19, 5.20, 5.25) I rely on it and recomputed only the Checks listed below.

The design keeps to the principles: it states the constructions for every run and every small legal family, cites its suppliers and plans none of them again, contains no algorithm, no copied passage, no machine path, no pull-request number and no process narrative; a design has no Lean file, so there is no sorried data and no `set_option` to find.

### The round-2 remarks

| Remark | State | Repaired passage |
| --- | --- | --- |
| F01, bare citations of six supplier families hide prerequisites | repaired | Conventions, line 33: "These roadmaps, like every other, are cited with the section sign and with the roadmap's full name before every id." The Needs line of 0.27 now reads "HyperfiniteLengthCategoriesPartIII §2.7; HyperfiniteLengthCategoriesPartIII §3.9; …". A search of the README for any of sixteen roadmap names followed by a bare id finds none; lists carry `§§` (for example "§§3.9(c), 3.11(b)" at line 735); no list follows a singular sign. |
| C01, the provenance sentence should except 2.5(c) | repaired | Line 38: "Every statement of 1.1–5.26 other than 2.5(c) has a declaration … Section 0.27, clause 2.5(c), section 5.28 and the Checks are written here." Line 259: "Clause (c) is written here: as a declaration, the library has only the weaker 2·master ≤ widthTape (masterFits)." Confirmed: Sec/ThroughSlot.lean has `masterFits : 2 * z.master ≤ z.widthTape` under OffBook alone and no bound with 6·master. |

The repair changed 147 README lines; with the signs stripped, exactly three differ in wording (lines 33, 38 and 259), and no statement, hypothesis, constant or status changed. The repaired patterns were looked for elsewhere: no bare supplier citation remains, and the other "written here" claims (0.27, 5.28) agree with their locator lines. The admission finding of round 1 was answered "not actionable in this package"; the reason (no edit of this folder can admit three other roadmaps, and restating their notions here would plan them twice) holds, and I do not raise it again.

### Source sample

All fifteen sampled sections were compared with OAI26lib at commit 25d68c0, each file read whole. No locator is flagged unverified by the author. Sec and Bl abbreviate the two directories as in the README.

| Section | Declarations read | Result |
| --- | --- | --- |
| 0.27 | Sec/Crochet.lean: enter, approach, access | access proves (c) from Y ⊓ T = ⊥ by injectivity and `dim_inf_add_sup`; (a), (b) are not in the library, as the locator line says. |
| 1.2 | Sec/Polyphony.lean: mix, mix_track, mix_nat, mix_record, Budgeted, Blend.mix, budgeted_guard, budgeted_track, strut_nat, strut_nil | (a)–(d) with the stated hypotheses; integrality only in budgeted_track. |
| 2.5 | Sec/ThroughSlot.lean: masterFits, clips, head_clear, pair_through; Sec/NightSky.lean: axis_dim | (a), (b) as stated; (c) only in the weak form. |
| 2.6 | Sec/NightSky.lean: into_axis, axis_strut, axis_widen, star_on, strip_fits, scope_sheet, axis_track, axis_pair | (a)–(g); axis_pair forms w = min(x, logSize m) as the route says. |
| 2.9 | Sec/Crochet.lean: via, baste, legal_baste, baste_eq | Definition and the last clause, with both hypotheses of baste. |
| 2.11 | Sec/Sections.lean: widthClamp, hem_bound, span | Six fields in the README's order; span is ⟨star_on, ⟨scope_sheet, seat_covers⟩, stub, page⟩. |
| 3.13 | Bl/Backrow.lean (Bench … carries, the NeBot instance); Bl/Chair.lean (preorder, tandem, lot, Nonempty); Bl/Chorale.lean (tickets, pairs, off_all) | (a) needs no OffBook; properness under OffBook; existence under PrismAPI and OffBook; legality of k, a and g in (d), (e). |
| 4.15 | Bl/StageRight.lean, Bl/Wash.lean, Bl/Groove.lean, Bl/Headset.lean, Bl/ExitMusic.lean | wash, (a), (b), (d) under PrismAPI; (d) also under WAPI and Laws with I finite; room hypotheses of dye_sub and dye_track as in (c). |
| 4.16 | Bl/Dyestuff.lean, Bl/Amplifier.lean, Bl/Echo.lean (bench part) | belt and tint laws; loud_fits at w ≤ 6·loud; tight_diff at w ≤ 5·loud; echo_spec, echo_diff, echo_track. |
| 4.17 | Bl/Echo.lean (run part), Bl/Playback.lean, Bl/Chorister.lean (wash_off, wash_sub, wash_test) | (a)–(e), CardSound with its four fields. |
| 4.18 | Bl/Mortal.lean: washed, kill_cube, detect, detect_eq; Bl/Chorister.lean: detect_all | I small and hyperfinite, legal, Spot, pairwise apart; reach in (a), (b), (d). |
| 5.21 | Bl/ChorusLaws.lean, Bl/Louder.lean | All four clauses; br_mul is br(AB) = br A∘br B; ev_epi needs μ_s ≤ y. |
| 5.22 | Bl/AllCast.lean: x_dim_sum, reach_only, reach_rank, concert, split_bijective | (a), (c), (d) and the first clause of (b) agree; reach_rank has the hypothesis R01 asks for. |
| 5.23 | Bl/Jazz.lean: wise, jazz, club, kept_sections, club_ev_vx, club_cold, club_plus | 13 cold fields and 3 plus fields, matched one by one with RestrictionSpacesOfStationsPartII §§3.9 and 5.19(a). |
| 5.24 | Bl/FullHouse.lean: sold_out, mask_fee; Bl/CoverCharge.lean: duetMask … mm_guard | (a)–(c); sample(0) and the generation hypothesis are both present. |

The headline was read as well: Bl/Guard.lean, blues, is Span → NilSale → a printing jazz(p) with Colored, the eight fields of colored_jazz being the six conclusions of 5.26.

The manuscript locators of the comparisons were checked in OAI26TSF by its running heads: Theorem 15.1 and Definitions 15.2, 15.3 on p. 399, Definitions 15.5, 15.6 on p. 400, Definition 15.8 on p. 401, §15.2 beginning p. 406.

### Adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.27(a)–(c) | A = K²; Y, T distinct lines; Y = T; Y = 0; T = K² | Distinct: dim (Y ⊔ T)/T = 2 − 1 = 1 and dim Y − dim(Y ⊓ T) = 1 − 0 = 1. Y = T: 1 − 1 = 0 on both sides, and the map of (c) goes from dimension 1 to 0. Y = 0: 0 = 0. T = K²: 2 − 2 = 0 and 1 − 1 = 0. | holds; (c) needs disjointness | none |
| 1.2 | coordinate 1 with M = 2·1; x = 3, k = 2, M = 2·1; M = 2^k·1 | weight of 2 is 2 = e^0.693: Box(0) goes to Box(0.693), and 2 > e^0 = 1 refutes budget 0. record(mix(M)x) = 6 mod 4 = 2 and strut(M)(record x) = 2·3 mod 4 = 2. 4·x ≡ 0 mod 4. | holds | none |
| 2.5(c) | bar = 2 (master = 4); general bar ≥ 2 | 12·4 + 4 = 52 ≤ 2^6 = 64; in general 12·bar² + 4 ≤ 16·bar² ≤ bar^6 since bar^4 ≥ 16. Then bar^6 ≤ Q_(3·10^8)^i < Q_(5·10^8) = rolls ≤ 2·widthTape, so 6·master + 2 = 26 < widthTape. masterFits alone gives 8 ≤ widthTape. | holds; stronger than the library's declaration | none |
| 2.5(a), (b) | m = 1 | logSize 1 = 0 forces x = 0; (a) reads unit·res y ≤ dim(⊥ ⊔ axis y), and 2.4(d) gives the reverse: both sides unit·res y. | holds | none |
| 2.6(f) | overhead ≤ v(G)^j, n > v(G)^(j+m) | 2·overhead/n < 2·v(G)^(−m) for every standard m, so the normalised budget is ht A plus a tiny term. | holds | C03 (wording) |
| 2.6(g) | x = y = master, logSize m = x + ε, 0 ≤ ε ≤ 1; the Check with Size(x + y) | y + logSize m ≤ 2·master + 1 ≤ 6·master + 2 ≤ widthTape. Check: both sides unit·(res x + res y). | holds, sharp | none |
| 2.9 | X = B = K², Y = K·e₁, f = id; T = K·e₂ and T = K·(e₁ + e₂); f(X) ≤ Y | (a, b) ↦ (a, 0), respectively (a − b, 0), from (a, b) = (a − b)·e₁ + b·(e₁ + e₂). For X = Y both T give the identity. | holds; depends on T as the Check says | none |
| 2.11 | clamped widths −1 and bar + 1; field (6) at x = 0, m = 1 | axis(0) = ⊥ of dimension 0 ≤ unit·B; axis(bar) of dimension unit·B. (6): 0 + dim v(y) ≤ dim(⊥ ⊔ v(y)), an equality. | holds | none |
| 3.13 | f = 0; the pair (f, g) with both ZeroCue; an empty directed preorder | 0(a_b) = 0. (f, g)(a_b) = (0, 0), and Off(d, (f, g)) gives Off for both projections, so the basic set of the pair lies in both. On an empty preorder atTop is ⊥, so (c) needs the bench of lot(cubeKey 0) with pin 0. | holds | question on the Check |
| 4.15(c) | k = 3, w = 0, coordinates 1 and −1; k = 2 with coordinates −1 and 1 | 2e = 5.44 < 8: difference 2 records to 2 and replays to 2. At k = 2, 5.44 > 4: the difference −2 records to 2 and replays to +2 ≠ −2, so the room hypothesis is needed. | holds | none |
| 4.16(b), (d) | master = 4 with n = 1 and n = 3; Mild differences | w = 24: w + 2 = 26 ≤ widthTape. w = 72: 74 ≤ 3·26 = 78. 5·loud + 1 ≤ 6·loud exactly when loud ≥ 1; loud ≥ 4. | holds | none |
| 4.17(e) | the algebra of the wash | dye f = dye(pull∘g) − dye(pull∘g − f); dye(pull∘g) = dye(push∘g) − (dye(push∘g) − dye(pull∘g)): three members of wash(d, s). | holds | none |
| 4.18(d) | I empty; one slot with μ = log 2 at x = log 2 and at x = 1 | Empty: x ≤ 0 forces x = 0 and axis(0) = ⊥. x = log 2: (a, 0) in the graph of ev(s, μ_s) = id gives a = 0. x = 1: the hypothesis 1 ≤ 0.6931 fails, and ker ev(s, 1) has dimension unit·(1 − 0.6931) = 0.3069·unit. | holds; reach is essential | none |
| 5.21 | A = B = 0; the order of a product | br(s, 0) = 2·br(s, 0), so br(s, 0) = 0 on X(s) of dimension unit·res(log 2) > 0: not bijective, and 0 is not Full. belt(AB) = belt A∘belt B in the library, matching br(s, AB) = br(s, A)∘br(s, B). | holds | none |
| 5.22(b), second clause | one lamp, μ = log 2, x = y = 1; x = log 2, y = 1 | As written: unit·1 against rank = unit·0.6931, false. With x ≤ Σ μ: unit·0.6931 ≤ unit·min(1, 0.6931), true. | false as written | R01 |
| 5.22(c), (d) | I empty; one lamp at x = μ_s; two apart lamps | 0 = unit·min(res x, 0). rank id = unit·res μ_s. dim V(x) = unit·(res μ_s + res μ_t) = dim(X(s) × X(t)). | holds | none |
| 5.23(a) | the band (1, 2) split at 3/2, thickness 1 | log(3/2) + log(4/3) = 0.405465 + 0.287682 = 0.693147 = log 2. | holds | none |
| 5.24(a), (b) | X = Y = K, R = T = graph of x ↦ 2x; T = K × K; X = 0, Y = K, R = 0 × K, T = ⊥, no sample | 0 + 1 ≤ 1 and R = T. 1 + 1 > 1: the fee fails and R ≠ T. 0 + 0 ≤ 1 with R ≠ T: only sample(0) excludes it. | holds; both hypotheses needed | none |
| 5.26, 5.28 | the fields of Colored; the instance arguments | Three pages, the sale and four zone statements: the six conclusions here, five items in InterpolationAtRetainedPlacesPartIII §5.25(b), which joins the sale to the pages. PrismAPI and WAPI are propositions with proofs (PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9(d)); NilSale is a theorem under OffBook and PrismAPI. | holds | none |
| Conventions, provenance sentence (changed) | 2.5(c) against masterFits at bar = 2 | 26 ≤ widthTape against 8 ≤ widthTape. | the sentence is now true | none |
| Conventions witnesses | k = 2; n = 3 | 2·(−1) = −2 ∈ (−4, 4], 2·2 = 4 ∈ (−4, 4]. 3/log 2 = 4.328, floor 4, 4·log 2 = 2.773 ∈ [2, 3]; 3 ≤ 2.773 + 1. | hold | none |

### Library declarations opened at the pins

Mathlib 9a422c5 and Tau Ceti f98bd9c, as the manifest of the content repository pins them. `ZMod.valMinAbs_spec` (Mathlib/Data/ZMod/ValMinAbs.lean; needs a nonzero modulus; the interval is (−n, n]); `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean); `Filter.atTop_neBot` and `Filter.eventually_atTop` (Mathlib/Order/Filter/AtTopBot/Basic.lean; both under a nonempty directed preorder); `Matrix.mulVec_injective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean; over a field); `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean; submodules only); `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean). All six exist with the content the contracts give. The pinned Tau Ceti uses the submodule isomorphism in five files and has no length category, run, axis or cold slot map; the README's "uses no declaration of the pinned Tau Ceti" is right.

### Supplier citations resolved

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27, 2.9, 5.24 | HyperfiniteLengthCategoriesPartIII §§2.7, 3.9–3.14, 2.22(c) | yes, board design (accepted) | yes | modularity 2.7(d); dim of an object 3.9(c); hull 3.9(d); descent 3.10(a); dim vert + dim dom 3.11(b); rank–nullity 3.12(c); the two bijectivity criteria and inverses 3.13(a), (b); zones as objects 3.14(a). No clause there states the second isomorphism. |
| 5.22, 5.25 | HyperfiniteLengthCategoriesPartIII §§4.15–4.17 | yes | yes | tuple map 4.15(c); sums of single lanes 4.16(b); dim of a product 4.17(d). |
| 2.5, 2.6, 2.8, 5.22 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12, 5.14 | yes, board design | yes | 1.2(d) moderate = bounded by a standard power; 5.14(b) 1 ≺_(Q_i) Q_j for i < j; 5.14(c) v(QS_i) equivalent to Q_i; 5.14(e) Ej_j ≥ 2; 2.6(b) res; 2.7(d) small types. |
| Layers 1–5 | HyperfiniteLengthCategories §§2.5, 4.11 | yes, board design | yes | transfer; closure rules of legality. |
| 1.1–1.3, 2.4–2.6, 2.11, 4.15–4.18, 5.19–5.26 | InterpolationAtRetainedPlacesPartIII §§1.1, 3.11, 4.15–4.19, 5.20–5.22, 5.24, 5.25 | yes, board revision 2d89fa8 | yes | Starry, Span, cable floor, pairzone bounds in 5.24(b)–(e); Colored and Guard in 5.25(b), (c); the curtain without WAPI by its 4.19′. Names: C01. |
| 2.5–2.7, 4.16–4.18, 5.19–5.28 | InterpolationAtRetainedPlacesPartII §§1.1, 1.9, 5.28, 5.32, 5.33 | yes, board revision 3a28fc4 | yes | R = QS_(3·10^8), rolls at index 5·10^8; Canopy's five clauses; rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold; the NilSale theorem; Size, Spot, Handy. |
| 1.1, 4.15, 5.23 | InterpolationAtRetainedPlaces §§1.4, 2.6, 4.15 | yes, board revision 593afc4 | yes | spectrum wires; subadditivity 2.6(a); wise restriction systems and the dial. |
| 1.2, 2.6, 2.8, 2.10, 5.19, 5.21, 5.23, 5.24 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.3, 3.8, 3.9, 3.13, 5.19 | yes, open head 8a7fff1 | yes | nine section clauses, thirteen cold clauses, three plus clauses, in the order 2.10(d) and 5.23(c) use. |
| 1.2, 2.6, 4.18 | RestrictionSpacesOfStations §§1.1, 1.3, 1.6, 1.7 | yes, open head 6d21986 | yes | u-guarded by weights; 1 ≺ T and T⁴ ≺ n at v(sharp). §1.1 is missing from the contracts: C02. |
| 2.6, 2.8 | RestrictionSpacesOfStationsPartV §2.9 | yes, open head 6bc38e1 | yes | Strip(x) is 0 ≤ x ≤ bar. |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 | yes, open head 2c122f3 | yes | 4.9(c) WAPI under PrismAPI, 4.9(d) WAPI. |
| 1.2, 3.13 | ActivationOfProjectedProductsPartII §1.2(b); GlobalAndLocalRegisters §§3.9(a), 5.13(v) | yes, open heads | yes | functions of typed maps; projection; zones of ores. |

The remaining citations of the open-head suppliers (PressureLawsAndTaggedPackets and its Parts IV and V, RestrictionSpacesOfStationsPartIII) resolve in the section check below, and their content was compared in the round-2 review.

The one planned addition, the second isomorphism theorem, has this roadmap as its supplier: its owner HyperfiniteLengthCategoriesPartIII is a board design, not on main, and 0.27 is a section of its own that says where it belongs and is listed so in the contracts. It is general (any two zones of any length category at a scale), its route rests only on the cited clauses, and no roadmap on main or at an open head, nor Mathlib or Tau Ceti, states it for zones (the roadmaps' search for the theorem finds only unrelated uses of the phrase). It is no gap.

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStations, GlobalAndLocalRegisters; nothing shared. The pages and printings are RestrictionSpacesOfStationsPartII's, their consequences for arbitrary plates PartIII's, Fair and the dyes of a boat PartVI's (other objects: N01), slots and gauges RestrictionSpacesOfStations', registers and the mill GlobalAndLocalRegisters'; this roadmap owns the run's cold maps and printing and 0.27. No list of closest roadmaps on main or by results has an entry; main has no folder of this name; no open pull request changes this roadmap or drops an id it cites.

### Dependency checks

The dependency check on the README as it stands:

```text
candidate: InterpolationAtRetainedPlacesPartIV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 807 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The section check (pull-request numbers written without the number sign):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (PR 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (PR 8422 at 9924448); ActivationOfProjectedProductsPartII (PR 8982 at 63c359e); RestrictionSpacesOfStations (PR 9131 at 6d21986); RestrictionSpacesOfStationsPartII (PR 9230 at 8a7fff1); GlobalAndLocalRegisters (PR 9167 at e7d3cee); PressureLawsAndTaggedPacketsPartIII (PR 8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (PR 9112 at cd41dea); RestrictionSpacesOfStationsPartV (PR 9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (PR 8425 at aa68aba)
sections: 132 finding(s) against 05d8aeaa6179 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 132 lines are UNRESOLVED with the reason "no roadmap has that name"; there is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. By roadmap: HyperfiniteLengthCategoriesPartII 9, HyperfiniteLengthCategoriesPartIII 36, InterpolationAtRetainedPlaces 4, InterpolationAtRetainedPlacesPartII 37, InterpolationAtRetainedPlacesPartIII 46. They are what the round-2 finding asked to make visible, and none is a wrong citation: each cited id was opened in the board designs named in the table above. See "Not verifiable" for how each group is weighed.

Inside the roadmap the order is sound: 2.5(c) rests on supplier clauses only and feeds 2.6(g) and 4.16(b); 0.27 feeds 2.9, which feeds 2.10; Layer 3 uses nothing of Layer 2; 5.23 proves the pages from maps built in 5.20–5.22, never the reverse.

### Headlines and downstream use

The headline statements are the sections theorem (2.11), the cold-slot theorem (5.26), the coloured printing for every run with OffBook (5.28(c)) and the second isomorphism theorem (0.27); each Summary bullet is a statement the layers make with the same hypotheses. A design has no `Suggested.lean`, so there is nothing to probe for padding. I took the statements below from the Summary and from the consumers the plan names (InterpolationAtRetainedPlacesPartV's hall; the fairness fields of RestrictionSpacesOfStationsPartVI).

Downstream use: sections theorem, 5 clauses: a run with OffBook → InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartIII §5.21; Starry → 2.6(c); scope law with Canopy at rolls → 2.6(e), 2.7(d); a printing with SectionPage → 2.10(c), (d) against RestrictionSpacesOfStationsPartII §3.8; the six fields of Bound → 2.11(a) from 2.5(b), 2.6(d), (f), (g).

Downstream use: cold-slot theorem, 8 clauses: Span → 2.11; NilSale → InterpolationAtRetainedPlacesPartII §5.32; jazz(p) → 5.23(b); three pages → 5.23(c); Sale → 5.25(c) with the cart price of InterpolationAtRetainedPlacesPartIII §5.25(d); graph of ev → 5.20(d); graph of br → 5.20(d); cart zone → 5.25(c); MM inclusion → 5.24(c).

Downstream use: coloured printing for every run with OffBook, 4 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.8; WAPI → its §4.9(d); Span and Guard → 5.28(a), (b); NilSale → InterpolationAtRetainedPlacesPartII §5.32 (theorem, T2).

Completeness: every section has its hypotheses, a Needs line, a locator line and a status; every layer ends with Examples and Dependencies; every Check I evaluated is true and can fail for a wrong variant (the one I could not settle is the question above). No section is named after a source's chapter and the README does not say it follows a source.

### Filed text

The specification is the filed text of board issue 41811, sections 1 to 26 with its unnumbered scope, statuses and manuscript paragraphs. I compared each of the 26 sections with its section here (1.1–1.3, 2.4–2.11, 3.12–3.14, 4.15–4.18, 5.19–5.26): hypotheses, constants, clause letters, numbered fields and statuses are carried; the renamings (pad to stepPow, the bench predicate Pass to Steps, res of slots to resX) are declared in the Conventions; the citations follow the suppliers' present ids, and the slip the design report lists (step, cited by the filed section 8(c) to another roadmap's section) is corrected to the section that defines it. The end goal of the filed motivation opens the Summary. R01 concerns a sentence that is carried as filed; it is a finding on the mathematics, and its repair is recorded as a correction, not a departure.

Filed text: 26 sections compared; departures: none.

### Beyond the filed text

The design adds the general theorem 0.27, the tape estimate 2.5(c), the assembly 5.28 without instance arguments, the Checks and convention witnesses, and the supplier contracts. All were checked above; none is unsourced.

### Source independence, research link and scope

Wording was compared at the fifteen sampled sections and at eight further passages: the definitions of Late and of rows (3.13) against the docstrings of Bl/Backrow.lean; Dye and soaked (4.16) against Bl/Dyestuff.lean; 5.24(a) against Bl/FullHouse.lean; 1.3(f) against Sec/ThroughSlot.lean; 4.18(d) against Bl/Chorister.lean; and the comparisons (1) and (4) of the scope against OAI26TSF Definitions 15.2 and 15.5 (OAI26TSF lines 19918–19924 and 19970–19976). The library's docstrings are one-line glosses and the README's sentences are its own; what is shared is formulas and names (the side ⌈exp(nw)⌉, B_w/K_w). No table, figure or list is taken over.

All 28 locator lines cite OAI26lib (two of them say the statement is written here); OAI26TSF is cited for comparisons only. A formal library has no table of contents; its files stand in import order, and the sections here follow the same order because the Needs lines force it: 1.1 → 1.2 → 1.3 → 2.4 → 2.5 → 2.6 → 2.7; 2.8 and 0.27 → 2.9 → 2.10 → 2.11; 3.12 → 3.13 → 3.14; 4.15 → 4.16 → 4.17 → 4.18; 5.19 → 5.20 → 5.21 → 5.22 → 5.23, 5.24 → 5.25 → 5.26. The six layers are named by their mathematics and group 45 files of two directories; Layer 0 is the roadmap's own. Against the manuscript's chapter 15 (statement, sections, slots, masks, proof) the layers do not map one to one.

Source independence: 23 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 28 locator lines; contents compared with the library's file order and with OAI26TSF chapter 15: independent, the order being forced by the Needs lines.

Research link: The sections and cold-slot theorems are the inputs of interpolation at all retained places, OpenAI (2026), OAI26TSF Theorem 15.1, which the collection's formal assemblies use towards zeros and rank of elliptic L-functions and finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on the manuscript's chapter 15, not on a check of those assemblies.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the publication, personal-mathematics and fit tests for openai/math. The field is mathematics; Sections.span and Guard.blues carry the two principal targets. The generic isomorphism is standard linear-algebraic mathematics. The extra tape estimate and instance removal are derivations from that same development.

## Not verifiable

- **Admission of InterpolationAtRetainedPlaces and its Parts II and III.** None of the three is in the merge order, on main or in an open roadmap pull request, so the 87 unresolved lines that name them cannot clear from inside this folder. Their designs are readable on the board (revisions 593afc4, 3a28fc4 and 2d89fa8), and every id cited here that I looked up exists there with the content used; but those designs are not accepted, and their ids and names can still move (C01 is one such case). The round-1 finding on this was settled as not actionable in this package; the reason holds and the finding is not raised again.
- **Lean elaboration:** not available (this lane does not elaborate). There is no `Suggested.lean` at the design stage; the library files were read as text and nothing was built.
- **The T2 comparisons of scales** that the library closes by its scale tactic (for example s.t ≤ bar for live and plus slots in 5.19(a), and the bound in Bl/Amplifier.lean, dye_track) were not re-derived; the statuses say so.
- **The unsampled library files** (Headroom, ZipNotes, Audition, Concertino, LinePress, LastSeat, Hem, VerticalStitch, SectionSeal, Rebound, TwoTracks, Feedback, MapLight, MarkerInk, Stalls, Intermission, SoloLane, InkCart, ReturnTickets) were not reopened this round; the round-2 review read them.

Automatic checks set aside as false positives: the 45 unresolved lines of the section check that name HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII. Both roadmaps are in the merge order above this one and have accepted designs on the board, which I opened; the check reads only main and open roadmap pull requests, and these lines clear when those two open theirs.

## Source issues

- none

## For the human reviewers

- InterpolationAtRetainedPlaces and its Parts II and III, which this roadmap cites 87 times on Needs lines, are board designs not yet accepted and absent from the merge order; this design can be placed only after they are admitted.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "669f573c20fe4e43791fb09d890cfc9a64cbb521", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartIV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
