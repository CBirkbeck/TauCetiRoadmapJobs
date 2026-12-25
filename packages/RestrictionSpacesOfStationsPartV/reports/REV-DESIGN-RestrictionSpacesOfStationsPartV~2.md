<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45092#issuecomment-8076287736 -->
Review (claude) of 8315fbb

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (the seven items of the Provenance with the manuscripts at their locators, and the statements of 1.3, 2.7, 3.12, 3.16 and 4.18 with the declarations of the library files, which are Lean signatures with no prose in common), longest shared run 3 words; largest share OAI26lib, 22 of 22 Locators lines; contents compared with the folder tree of OAI26lib: Layers 1–4 resemble Engine, Deck, Dock and Lens but do not map one to one (Engine/Rod is 2.7; Deck/Fog, Drizzle and Ink serve 1.2–1.4; Dock/Moored and Slack serve 1.5; Basin serves 1.5 and 2.9; Compass/Trim is 4.20; Layer 0 has no counterpart), the order is forced by the dependencies, and the division into four layers is the filed one: independent.

**Research link:** README Summary and OAI26TSF §16.1: the volumes, berths, depths and node lengths are the formal counterparts of the local length and lattice options (OAI26TSF Definitions 16.5, 16.9, Theorem 16.10; OAI26BSD Theorem 3.34) that the OpenAI 2026 preprints use towards rank equals order of vanishing over ℚ and finiteness of Tate–Shafarevich groups.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance: every notion of Layers 1–4 is in openai/math, folder lean/OAI (643 declarations located), unrefereed. Field: mathematics (lattices over rings, nonstandard analysis). Layer 0 rests on Mathlib alone; the rest on eight roadmaps not yet on main.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 0.23 says z_β ≥ z_α − 1; for α = β a mesh point z_β = z_α − 2, and the route has no case for it

   0.23 is given the status T1, a route complete as written, and it is one of the few statements said to be statable against Mathlib alone, so an implementer will follow the route literally. Its second sentence, in the route of 0.23, reads "pt(z_α − 1) ≤ α and β ≤ pt(z_β + 1), so z_β ≥ z_α − 1", and the two cases that follow are z_β ≥ z_α and z_β = z_α − 1. The statement allows 0 < α ≤ β. Take δ = (log 2)/10 and α = β = pt(3) = 2^(0.3): the least z with pt(z) > α is z_α = 4 and the greatest z with pt(z) < β is z_β = 2, so z_β = z_α − 2 and the asserted inequality is false; neither case of the route applies. From pt(z_α − 1) ≤ α ≤ β ≤ pt(z_β + 1) one gets only z_β ≥ z_α − 2, with equality exactly when α = β is a mesh point.

   The statement is true there (S is empty and the difference is 0, and e ≥ 0 because e bounds the nonnegative increment at z = z_α − 1), and the instance used in 1.3(b) has α < β, so nothing downstream is affected. The smallest change: write "so z_β ≥ z_α − 2", and let the second case read "If z_β < z_α, the sum is empty and pt(z_α − 1) ≤ α ≤ β ≤ pt(z_β + 1) ≤ pt(z_α), so 0 ≤ f(β) − f(α) ≤ f(pt(z_α)) − f(pt(z_α − 1)) ≤ e". On the instance above this gives 0 ≤ 0 ≤ f(2^(0.4)) − f(2^(0.3)) ≤ e; on α = 1.3 = β (not a mesh point; z_α = 4, z_β = 3) it gives the same chain. The route of the filed text for its §3(b) (board issue 41564) treats the empty sum without this inequality, so the slip is in the general form added here, not in what was filed.

**Summary.** Changes are needed on one point (P2): the route of 0.23 asserts an inequality between the two extreme mesh indices that is false when α = β is a mesh point, a case the statement admits; the statement itself is true and the repair is one clause. Of the three findings of the earlier review, two are repaired (the Checks of 2.7 and 1.4), and the third, on the citation form of the `*Needs:*` lines, was disputed with evidence that I reproduced: I withdraw it. There are one small correction and two format notes, none blocking.

## Earlier findings, one by one

- **F01 (supplier citations without the section sign): not repaired, disputed; the dispute holds and the finding is withdrawn.** The form stands ("On the *Needs:* lines and in the Dependencies paragraphs these six roadmaps are written without the section sign, the roadmap's name before each id"). I repeated the repair's experiment. In a copy of the roadmap repository to which the designs of the six family suppliers were added (five as accepted on the board, RestrictionSpacesOfStationsPartII at the head of its open board pull request) and the two PressureLaws roadmaps at their open heads, the reader of stated needs gives this roadmap 187 edges, 77 internal and 110 to suppliers (37 to RestrictionSpacesOfStationsPartIV, 22 to Part II, 19 to HyperfiniteLengthCategoriesPartII, 14 to HyperfiniteLengthCategories, 6 to RestrictionSpacesOfStations, 5 to Part III, 7 to the PressureLaws roadmaps), with no cycle, no unresolved citation and no held unit. With the sign restored on the 22 `*Needs:*` lines and in the four Dependencies paragraphs (206 replacements) the edge list is the same, line for line. In particular `RestrictionSpacesOfStationsPartIV 2.9` on the `*Needs:*` line of 1.2 gives the edge from 1.2 to RestrictionSpacesOfStationsPartIV §2.9 and no edge to this roadmap's own 2.9. Against the board's merge order as it is now, which lists RestrictionSpacesOfStationsPartIV, RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIII, the dependency check places the roadmap after RestrictionSpacesOfStationsPartIII in both forms (684 edges, 0 problems). The earlier finding's premise, that an id shared with this roadmap is dropped, does not hold when the roadmap's name stands before every id; what remains is a matter of form (N01).
- **F02 (first Check of 2.7): repaired.** "take a cabin (j, 1) of P_c, X_c = lat(X_j) and Y_c = U²·lat(X_j). Then r^*(Y)_c = U·lat(X_j) = r_*(X)_c … [lat(X_j) : U·lat(X_j)] = q_c … With O in place of lat(X_j) both terms are 0: [O : U·O] is infinite". Recomputed below.
- **F03 (Check "The mass condition of (a)" of 1.4): repaired.** "with 1/H tiny, for instance H = n (F4) … An infinite H does not do: H = ⌈v(G)⌉ is infinite … and ≼ 1, as H ≤ 2·v(G), and 1/H is not tiny, as (1/H)·v(G)² > 1". Recomputed below.
- **C01, C02, C03, N01, N02 and the question on the third Check of 3.10: applied.** The Summary says "monotone between linked families … unchanged under families of injective linear maps"; item 1 of the Provenance shares runs of at most three words with OAI26TSF Definition 16.5 (OAI26TSF line 21910–21912); *Formal statements* now says the remaining statements "are not statable at the pins" and names the carriers; the sentence on R, J and h and the Check on negative laps are there; the third Check of 3.10 now argues by the steps of U.

The pattern of F02 (an index taken for finite) and of F03 ("infinite" for "not moderate") occurs nowhere else: the Check of 1.6 uses C(1, 1), of index q, and the Check of 3.12 uses U·lat(X_j).

## C01 — The route of 4.19(f) uses the scale buoy of 3.13, which the `*Needs:*` line of 4.19 does not list

The route of 4.19(f) opens "With 'small' as in the route of 3.14(f)", and small means moderate at buoy, with 1 ≺_v(buoy) bar from 3.13(b); the two estimates of (f) ("is small") rest on it. The `*Needs:*` line of 4.19 and the Dependencies paragraph of Layer 4 list 3.12 and 3.14 and not 3.13 (the filed text's needs for its §19 include §13). The edge is implied through 3.14, so no order is wrong, but an implementer who proves 3.14 another way would not see that 4.19 needs 3.13(b). Add 3.13 to both.

## N01 — The six family suppliers are cited without the section sign on the `*Needs:*` lines

The house form is the roadmap's name with `§` or `§§`. As shown under F01 the unsigned form, with the name before every id, is read to the same edges, so this is form only; the sentence of the Conventions that announces it describes a state of the tooling and the suppliers, and would go with it once the suppliers are in the roadmap repository.

## N02 — The Checks of 1.6 and 2.7 compute "with K = ℚ" and divide by area

area = [k:ℚ]·#L·n² belongs to a station, whose field is totally complex, so no station has k = ℚ. The two Checks are computations at one chip of an atlas, where area is any positive constant; a clause saying so would avoid the question.

## Questions for the author

- 0.22 and RestrictionSpacesOfStationsPartIV §1.1 (asked in the earlier review, not answered): the one-component case of 0.22(a)–(c) and (f), with weight μ/log q, is §1.1(c)–(d) there, cited there from the same Mathlib lemmas. The Boundaries paragraph says how the two differ and I raise nothing; would the author have the route of 1.6(a)–(c) say in one clause that either gives it?

## Verified sound

**Dependency check** (output; the roadmap is not in the merge order yet, which is the normal state of a design):

    candidate: RestrictionSpacesOfStationsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
    depcheck: 138 roadmaps, 679 edges, 0 problem(s)

No UPWARD or CYCLE line. With the board's current merge order the placement is after RestrictionSpacesOfStationsPartIII (684 edges, 0 problems). **Section check** (output, pull-request numbers written out):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3)
    sections: 0 finding(s) against 40f484411721 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The six family suppliers are not in the roadmap repository, so this check does not read their citations; in the copy described under F01, where it does, the strict section check gives 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED. This lane does not elaborate, and a design has no Lean file. The plan declares no supplier addition (`gaps` is empty) and the README has no "must provide" line; 1.4(a) is stated here with the sentence saying where it belongs.

**Supplier citations, resolved now.** Five supplier designs read as accepted on the board (RestrictionSpacesOfStations, Parts III and IV, HyperfiniteLengthCategories and its Part II); RestrictionSpacesOfStationsPartII at the head def1996 of its open board pull request; the two PressureLaws roadmaps at their open heads. All 38 ids cited exist under the subjects used. None of the six cites this roadmap on a needs line; the consumer RestrictionSpacesOfStationsPartVI cites nineteen ids of this roadmap, all of which exist.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 2.9 | RestrictionSpacesOfStations 1.5, 1.7 | yes | yes | 1/2 ≤ log p ≤ num(p) (1.5(b)); ⊥ < u, 1 ≺_v(u) bar, bar moderate at r, r < h < G, T⁴ ≺_v(sharp) n (1.7(c)); area = dg·#L·n·n (1.7(d)) |
| 3.10, 3.12 | RestrictionSpacesOfStations 1.6 | yes | yes | stamp = band with t > 0 and b ≤ 2a, order ⌈nt⌉, the order on stamps |
| 1.1, 2.8–4.19 | RestrictionSpacesOfStationsPartII 1.1, 1.2 | yes | yes | live: s.b, 1/s.a, s.t ≤ slotCap; width: x ≥ 0 moderate at d; x ≤ fare(p, step(p, x)) ≤ max(x, 0) + log p/n (1.2(d)); OkLocal as |v(σ(A))| ≤ 1 |
| 3.10–4.20 | RestrictionSpacesOfStationsPartII 1.6, 2.7, 3.10, 4.18 | yes | yes | modes, IsSep as shape ≥ 1, flag, valid; ord(notch(s, i)) = min(ord s, max(i, 1)); permit as an internal predicate on (stamp, prime, mode, mode, local family); sepBill = 2·ord(s)·⌈diff(p)/log p⌉ |
| 3.12–3.16 | RestrictionSpacesOfStationsPartIII 1.2, 1.6 | yes | yes | OK gives OkLocal(vertical) (1.2(a)); diff(p) ≤ rd, both moderate at u (1.2(d)); fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), s.t ≤ ratioBill/n ≤ s.t + 1/n (1.6(d)) |
| 1.2, 1.6, 2.9, 3.15 | RestrictionSpacesOfStationsPartIV 1.1, 2.9 | yes | yes | len(X^Λ, Y^Λ) = #Λ·len(X, Y); ind(C(k, d), O) = q^(k·d·n_K); C(k, d + e) ∩ U^d·O = U^d·C(k, e); ι(x) ∈ C(k, d) ⟺ x ∈ (π^k, U^d) |
| 2.8, 3.10–3.15 | RestrictionSpacesOfStationsPartIV 1.2–1.5, 4.15, 4.16 | yes | yes | X_j ∈ (π, U^(e_j)) (1.3(b)); e_j = p^n·e_(j+n) (1.3(d)); steps and their additivity (1.4(c)); κ(A)· maps X^Λ into Y^Λ iff entries do (4.15(b)); P_Y(a) + g_X = P_X(a), steps m·n_K·μ and m·n_K·p^(−j)·log p for K Galois (4.16(c)–(d)) |
| 3.11, 3.12, 3.14 | RestrictionSpacesOfStationsPartIV 3.13, 3.14 | yes | yes | p^(2m·cl)·sep ⊆ lat (3.13(c)); gap(lat, sep) = m²·n_K·p^(−j)·diffLog/2 (3.13(e)); clearing for e_j·m ≤ e_j·a + b, p^m·ratio ⊆ sep (3.14) |
| 3.16–4.20 | RestrictionSpacesOfStationsPartIV 2.6–2.8, 4.17, 5.18, 5.21 | yes | yes | the five clauses of 5.18(c) used in 4.19, with its inequalities; 2.8(a) cut through the focus; 4.17(a)–(e); 5.21(a)–(c) with the spring min(m, max(n, 1)) |
| 1.1–3.16 | HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7, 4.9–4.11 | yes | headings and subjects | internal types, transfer, internal maps and finiteness, hyper arithmetic, legality with its closure rules |
| 1.3–4.19 | HyperfiniteLengthCategoriesPartII 1.1, 1.2, 1.4, 2.6, 4.10, 4.11 | yes | yes | tiny at G: \|x\| < v(G)^(−n) for every standard n, tiny at G gives tiny below G (1.2(d)); v(G) infinite for G > ⊥ (1.2, Checks); ∫ of any map through a chosen internal function (4.10(b)); 4.11(b) for slim μ and legal f, g, as the Boundaries say |
| 1.1, 3.14–4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | shifts are the integers j ≤ J; e_j·μ = p^(−j)·log p; 3.8 is the proof of the prism statement |
| 1.1, 1.3 | PressureLawsAndTaggedPackets §1.1, Conventions | yes | yes | band (a, b) with 0 < a < b, μ_b = 1/a − 1/b; frames |

**Library names at the pin.** Reopened in the pinned Mathlib: the nine `relIndex` lemmas of 0.22 in `Mathlib/GroupTheory/Index.lean` (each under `to_additive`; `relIndex_comap` reads relIndex (comap f H) K = relIndex H (map f K), the form 0.22(e) uses), `Subgroup.Commensurable` with `equivalence` in `Mathlib/GroupTheory/Commensurable.lean` (under `to_additive`), `prod_range_div` with its additive form in `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`, `Submodule.gc_map_comap`, `map_sup`, `comap_inf`, `map_inf`, `map_comp`, `comap_comp` in `Mathlib/Algebra/Module/Submodule/Map.lean`, `Submodule.pi` in `Mathlib/LinearAlgebra/Pi.lean`, `Submodule.mem_sup`, `sup_inf_assoc_of_le`, `IsLocalization.linearMap_compatibleSMul`, `Real.one_sub_inv_le_log_of_pos`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `PadicComplex`. In the pinned Tau Ceti: `TauCeti.Prism` (`TauCeti/RingTheory/Prismatic/Prism.lean`) and `TauCeti.MapFiber.Atlas` (`TauCeti/Topology/FiberBundle/MapFiber.lean`) exist and are the other objects the Conventions say; its `TauCeti/GroupTheory/Commensurable.lean` is about commensurators and states nothing of 0.22.

**Sources: the sample.** For the fifteen sampled sections I read the declarations themselves in the files of OAI26lib that their Locators lines name, 31 files in all: Engine/{Volume, Rod, Land, Measure, Pulse, Mass}, Deck/{Ink, Planes, Fog, Drizzle, Wind, Gust, Nib, Box, Digits, BowGrid}, Dock/{Debt, Totals, Altitude, Fares, Grid, Post, Tax, Visa}, Lens/{Match, Twin, Polaris}, Compass/Trim, Probe/{Clip, Active} and Basin. Hypotheses and conclusions agree with the README in each; for instance `fog_sep` asks 0 < x, x ≤ y and r ≤ x·p (1.3(c)); `clip` asks the rate only for z with I.a ≤ pt(z + 1) (1.3(b), 0.23); `Plays.low` and `Plays.high` give a ≥ 0 moderate with a·n·freq ≤ d·tick and d·tick ≤ a·n·lo (1.5(d)); `vol_all` is (2·bar)·(multiple·bar²) under a moderate multiple (1.6(h)); `Rod.vol` is vol(pull Y, X) = vol(Y, send X) (2.7(b)); `nib_le` asks integral entries (2.8(c)); `bow_sep` asks 0 < a ≤ b and c ≤ a·p (2.9(c)); `delta_gust`, `delta_ballast`, `delta_sep` are the three formulas of 3.12(a) with these signs; `crate_cover` asks e_j·k + d ≤ e_j·m (3.15(a)) and the three clauses of 3.15(d) stand under the hypothesis Fl ≤ U^(8)·plain(s); Tax is OkLocal(vertical(p, p^(shift a − shift b))·A) and Visa is Tax with a pen that realises A and sends the berth (3.16); `LensMatch` has the four fields s.b ≤ b, t.b ≤ b, 0 < k and the scaled band (4.17); `polaris_mono`, `pull_polaris`, `polaris_onto` (4.18); `boost_ghost` for the notches q and q + h (4.20). The files read under Engine, Deck, Dock, Lens, Compass and Basin each carry at least one `set_option` line; the README's claim is about `sorry`, axioms and `native_decide`, and a search of the 31 files finds none of the three. The manuscript locators of the Provenance: OAI26TSF §16.1 opens on p. 436 (OAI26TSF line 21769), Definitions 16.5 and 16.6 and Example 16.7 stand under the running head of p. 439, Definition 16.9 and Theorem 16.10 on p. 441; OAI26BSD Definition 3.33 on p. 52, Theorem 3.34 on p. 53, Definition 3.81 on p. 104 and the inequality (h − nt)ℓp^(−j) ≥ lnρ on p. 105; all as cited. The author flagged no locator as unverified.

**Adversarial table** (the passages the repair changed, the sampled targets, the headlines, and the target of the finding).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.23, route | δ = (log 2)/10; α = β = 2^(0.3); α = β = 1.3; (2^(0.3), 2^(0.4)) | z_α = 4, z_β = 2 (= z_α − 2); 4, 3; 4, 3; S = ∅ in all three, difference 0, 0, f(β) − f(α) ≤ e | statement true; "z_β ≥ z_α − 1" false at a mesh point | R01 |
| 0.23, statement and Check | (1.05, 1.9); f = −log | S = {1, …, 8}; 0.593064 − 0.554518 = 0.038546 ≤ 0.138629; 0.426065 − 0.397146 = 0.028919 ≤ 0.136711; −0.038546 < 0 | true; monotonicity needed | none |
| 0.22(a)–(f) | ℤ: 0 ≤ 2ℤ ≤ ℤ; (4ℤ, 2ℤ, 3ℤ); (4ℤ, ℤ, 2ℤ); r = 2·, X = ℤ, Y = 4ℤ; V = X + Y + Z | 0 + log 2 ≠ 0; [6ℤ : 12ℤ] = 2 = [2ℤ : 4ℤ]; log 2 against log 4 = 1.386294; r⁻¹Y = 2ℤ = rX, log 2 = log 2; [X + Y + Z : X + Y] ≤ [Z : Y ∩ Z] | true; ⇄ and Y ≤ X + E needed | none |
| Summary, weighted lengths | W = 0, X = 2ℤ, Y = Z = ℤ; u = 0 | log 2 > 0 without linking; vol(0, 0) = 0 ≠ log 2 without injectivity | both hypotheses now stated | none |
| 1.2 | crates_0; K = ℚ, I a point | C(0, d) = O; index q^(8·k_A·beat) | true | none |
| 1.3(a), (d) | p = 2, N = 10; Fog(3, 3.8) | err = 0.071773, M = 0.717735 ∈ [0.693147, 0.742897]; cells 6–8 at lap 1, 0.236389 ≤ 0.215320 + 0.143547, 0.215320 ≤ 0.253355 | true | none |
| 1.3(b), (c) | N = 1, band (0.9, 9.5); chip in Fog(y, r) ∩ Fog(x, y), r ≤ xp; active i with a layer j in (I.a, y) | 1.663505 > 1.386294; p^j′·b_i < y < p^j·a_i forces j′ < j and p^j·a_i > p·x ≥ r; j < lap would give p^lap·a_i > p·I.a ≥ I.b | true; β ≤ pα needed | none |
| 1.4, Check (changed) | H = n; H = ⌈v(G)⌉ with v(G) ≥ 2 | 1/n < v(G)^(−k) for all k, so n ≤ v(G)^k is impossible, ∫f − ∫g = 1; ⌈v(G)⌉ < v(G) + 1 ≤ v(G)², so (1/H)·v(G)² > 1 and H ≤ 2v(G) ≤ v(G)² | true; 1.4(a) not contradicted | none |
| 1.5(b), (d), (e) | h = −1; a′ = (1 + dust)·max height; b = min(h, x − 1/n) | pulse 0, height 0 ≉ −1; d·tick = height·(1 + dust)·lo·n ≤ a′·n·lo; heights ≤ x − 1/n + 1/n² ≤ x | true | none |
| 1.6(d), (f), (h) | Fl ≤ X, Y ≤ X ⊔ O^I | [Y : X ∩ Y] ≤ [X + O : X] = [O : X ∩ O] ≤ [O : Fl]; #I·K_p·8beat·[k:ℚ]·μ/(freq·[k:ℚ]·#L·n²) = multiple·runs(K_p)·height(rhythm 8); log p·multiple·(bar²/log p)·2bar | = 2·bar·multiple(I)·bar² | none |
| 2.7, Check (changed) | K = ℚ, cabin (j, 1); X = O | lat/U·lat = T/(X_j, U) = T/(p, U), of q elements; [U·lat : U²·lat] = q; O/U·O ⊇ O/C(k, 1) of q^k elements for every k: both volumes 0 | true | none |
| 2.7, second Check | r(x₁, x₂) = x₁ + x₂ | r_*(X ⊓ X′) = 0, r_*X ⊓ r_*X′ = O | true | none |
| 2.8(b), (c) | e = −1; ℓ ≠ p; M = (1/p) | p⁻¹·O ⊋ O; κ(ℓ) = ι(unit); O ↦ p⁻¹·O | true | none |
| 2.9(a)–(c) | W(j, 8) ⊔ U^(4)·W(j, 2); bar = 2; bows (1.05, 1.9), (1.9, 3.8); bow(a, b)·bow(a, b′) | p^j·O + U^(6β)·O; 3 ≤ 4; Fog(1.9, 3.8) = cells 0–8 at lap 1, meeting cells 1–8, and 3.8 > 2.1; the layer of smaller index lies in (a, min(b, b′)) | true | none |
| 3.10, Check on negative laps (new) | p = 2, N = 10, band (0.55, 0.9) | active cells 2–7, all at lap −1; 0.574349, 0.870551 inside; 0.535887 < 0.55, 0.933033 > 0.9; 0.9 ≤ 1.1; 2^J ≥ 0.9 gives J ≥ 0 | true | none |
| 3.10, third Check (changed) | m_t = 1 < m_s = 2; chip lit by s only | U-steps μ_c against 2μ_c; 0 against m_s·μ_c: the power lattices differ | true | none |
| 3.11, headline | ℚ(i) at 2; ℚ(√−3) at 3; unramified | diff = log 2, b_full = 3m; diff = 0.549306, ceiling 1; sepBill = 0 | true | none |
| 3.12(a)–(c) | the three Δ; altitude of (3, 3.8) | d·m·μ/(b_i·n²) = height·runs; e·m·log p/(p^j·b_i·n²); m²·diff/(2·p^j·b_i·n²); 0.070175 − 0.061934 = 0.008242 ≤ 0.047849 | true | none |
| 3.13(d), headline | e > 0; p unramified | B_s(a.twist e) = p^e·B_s(a) ≤ B_s(a), drag falls by ≈ fare·ν_s; dep(sep) = 0 | true | none |
| 3.15(a)–(c) | m = 2, k = 1, d = e_j; binomial expansion | terms with i ≥ k in (p^k), the others in (U^(e_j·(m−k))); fare(p, i) + height·pitch ≤ ask ⟺ e_j·i + d ≤ e_j·m | true | none |
| 3.16(b), (c) | twist by e < 0; a′ = a.twist 1, A = 1; product law | p^(−e)·p^e = 1; \|v(1/p)\| = p > 1; p^(a−a″)·A·A′ = (p^(a′−a″)·A)·(p^(a−a′)·A′) | true | none |
| 4.17(a) | bands (1.05, 1.9), (2.1, 3.8), p = 2 | cells 1–8 at laps 0 and 1; laps < J as s.b, t.b ≤ b | true | none |
| 4.18, Check | codes of positive orders | N(X_j, X_k) = q^(n_K·e_k) > 1, so 1 ∉ cut(x, y) | true | none |
| 4.19(d), (e), headline | t.t·n = 5, p^k = 2; bands (1, 2), (3, 6), p = 3 | j = 3, 5 ≤ 6; e·p^k = e_i, m_t ≤ p^k·j in the last clause of §5.18(c); ν_t = t.t/6, 0.183102·s.t·t.t | true | none |
| 4.20 | q = 0; h = 0 | order min(m, max(0, 1)) = 1; each notch ghost kept | true | none |

**Duplication and ownership.** Searched the open roadmaps and main for weighted lengths of families of submodules, geometric meshes with telescoping, and relative indices with logarithms: no other statement. PressureLawsAndTaggedPacketsPartIV names meshes, panes and scanners only in the route of its §3.7 and says in its scope that these "are the library's and are not stated here". HyperfiniteLengthCategoriesPartII §§3.9 and 4.13 (meshes of [0, 1] by the horizon; telescoping over internal subsets) are other statements than 0.23. The grid panes and the meshing of a sector of ActivationOfProjectedProductsPartV are other objects.

Overlap check: read PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartIII, PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartV and PressureLawsAndTaggedPacketsPartIII (scopes); nothing shared. One-module lengths and gaps: owner RestrictionSpacesOfStationsPartIV §1.1, cited; their weighted multi-module form: this roadmap (0.22). Lattice modes, tensor units and universal orders are cited here from RestrictionSpacesOfStationsPartII §§1.6 and 4.18, as filed; RestrictionSpacesOfStationsPartIV now restates them in its 0.23, which is for the reviews of those two designs.

**Organisation.** The order of the layers is forced by the `*Needs:*` lines (1.6 needs 1.1–1.5; 2.7 needs 1.6; 3.10 needs 2.9; 3.14 needs 3.13; 4.17 needs 3.10; 4.19 needs 3.14 and 4.18), and Layer 0 has no counterpart in a source.

Downstream use: the permit and the cost of RestrictionSpacesOfStationsPartVI (Visa(s, a, a′, A) and dep(s, p, a); from the filed Scope and the first consumer line), 9 clauses: stamp and slot → RestrictionSpacesOfStations §1.6; lattice modes, validity → RestrictionSpacesOfStationsPartII §1.6; local family, vertical, OkLocal → RestrictionSpacesOfStationsPartII §1.2; Tax → 3.16(b); pen → 2.7; Note → 3.16(a) with RestrictionSpacesOfStationsPartIV §4.17 and the room of 3.10; berth → 3.10; the type of the permit → RestrictionSpacesOfStationsPartII §2.7; drag, stow, buoy, res → 3.13 with HyperfiniteLengthCategoriesPartII §§1.4(b), 2.6. RestrictionSpacesOfStationsPartVI, as accepted on the board, uses Visa and Note in this form.

Downstream use: the node volume 4.19(e), 6 clauses: Pairing(s, t, p, k) → RestrictionSpacesOfStationsPartII §2.7; joint, freejoint → 4.17; plain(t) → 3.10; vol → 1.6; ≈ at G → HyperfiniteLengthCategoriesPartII §1.2; ν_t → RestrictionSpacesOfStations §1.6.

Downstream use: the floor volume 1.6(h), 6 clauses: menu, bar, lanes → RestrictionSpacesOfStations §1.7; hyperfinite I, # → HyperfiniteLengthCategories §3.6; Fl, O^I → 1.2; vol → 1.6; multiple → 1.6; moderate → HyperfiniteLengthCategoriesPartII §1.2. In Lean: no file at the design stage.

Source independence: 12 passages compared with 3 sources (the seven items of the Provenance with the manuscripts at their locators, and the statements of 1.3, 2.7, 3.12, 3.16 and 4.18 with the declarations of the library files, which are Lean signatures with no prose in common), longest shared run 3 words; largest share OAI26lib, 22 of 22 Locators lines; contents compared with the folder tree of OAI26lib: Layers 1–4 resemble Engine, Deck, Dock and Lens but do not map one to one (Engine/Rod is 2.7; Deck/Fog, Drizzle and Ink serve 1.2–1.4; Dock/Moored and Slack serve 1.5; Basin serves 1.5 and 2.9; Compass/Trim is 4.20; Layer 0 has no counterpart), the order is forced by the dependencies, and the division into four layers is the filed one: independent.

Research link: README Summary and OAI26TSF §16.1: the volumes, berths, depths and node lengths are the formal counterparts of the local length and lattice options (OAI26TSF Definitions 16.5, 16.9, Theorem 16.10; OAI26BSD Theorem 3.34) that the OpenAI 2026 preprints use towards rank equals order of vanishing over ℚ and finiteness of Tate–Shafarevich groups.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance: every notion of Layers 1–4 is in openai/math, folder lean/OAI (643 declarations located), unrefereed. Field: mathematics (lattices over rings, nonstandard analysis). Layer 0 rests on Mathlib alone; the rest on eight roadmaps not yet on main.

Filed text: 21 sections compared (with the Scope, the statuses, the Conventions, the list of what is owned elsewhere and "Why it matters"), board issue 41564; departures: none. Each of §§1–20 is carried reworded under the minor id of its filed number, clause by clause, with its status ("T1; proved in the collection's Lean development", or definitions); §21 is the Provenance, its seven lines carried. The filed citations follow the texts to their present ids (PressureLawsAndTaggedPacketsPartIII §7 is its §3.7; Parts I–IV and the two HyperfiniteLengthCategories roadmaps by minor id). The meshes, panes and scanners that the filed text cites from PressureLawsAndTaggedPacketsPartIV §7(1)–(2) are stated in 1.1, with that route named in prose, since that roadmap states them only inside a route; the fact e_(i+k)·p^k = e_i in the route of 4.19(d) is cited from RestrictionSpacesOfStationsPartIV §1.3(d) beside PressureLawsAndTaggedPacketsPartIII §3.7, which stays on the needs line. The end goal of "Why it matters" is the opening of the Summary. Beyond the filed text: 0.22, 0.23 (R01 is in this added material), every Check, the equality of the weights in 1.3(a), and the printed pages of the Provenance.

## Not verifiable

- RestrictionSpacesOfStationsPartII is a design still under review (read at the head def1996 of its board pull request); its ids may move. The other five family suppliers are designs accepted on the board, not yet in the roadmap repository.
- The proofs of the supplier clauses used (RestrictionSpacesOfStationsPartIV §§4.17, 5.18, 5.21; RestrictionSpacesOfStationsPartII §4.18) belong to the reviews of those designs; I confirmed that the clauses are stated with the hypotheses used.
- Nothing was built from the library: "proved in the collection's Lean development" was checked as the presence of the declarations with their statements, not by compiling them.
- The consumer InterpolationAtRetainedPlaces was not opened.
- Automatic checks set aside as false positives: the six citations listed as found nowhere (RestrictionSpacesOfStations §1.7, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartII §1.1, RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStationsPartIII §2.7, RestrictionSpacesOfStationsPartIV §1.1) resolve in the designs on the board.

## Source issues

- none

## For the human reviewers

- **Scope.** 0.22 and 0.23 are general forms that no source states: OAI26lib has the laws only for lands at an atlas and the telescoping only for the shell (1, p), as their Locators lines say. They follow from Mathlib lemmas.
- **Licence.** All three sources are machine-written, unrefereed files of the repository openai/math (Apache-2.0, per the manifest); the README restates definitions and statements of its folder lean/OAI throughout.
- **Suppliers.** Six of the eight supplier roadmaps exist only as board designs (five accepted, RestrictionSpacesOfStationsPartII under review); the merge order this review was given lists none of them, the board's current one lists three.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8315fbb0aebffacc5ccdd1fa601a1cd1802485d9", "job": "REV-DESIGN-RestrictionSpacesOfStationsPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
