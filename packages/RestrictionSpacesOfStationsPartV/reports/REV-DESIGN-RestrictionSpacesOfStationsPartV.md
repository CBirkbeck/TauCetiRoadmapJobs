<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45092#issuecomment-8074443679 -->
Review (claude) of 5f96b1b

Verdict: needs_changes

**Source independence:** 10 passages compared with 3 sources (the six manuscript passages behind the Provenance, and the statements of four library files), one run of 13 shared words (C02), none else above 6; largest share OAI26lib, 22 of 22 Locators lines (the manuscripts carry the 7 comparison lines of the Provenance); contents compared with the folder tree of OAI26lib: Layers 1–4 resemble Engine, Deck, Dock and Lens but do not map one to one (Engine/Rod is 2.7; Deck/Fog, Drizzle and Ink serve 1.2–1.4; Basin serves 1.5 and 2.9; Compass/Trim is 4.20; Layer 0 has no counterpart), and the order is forced by the dependencies: independent.

**Research link:** README Summary and OAI26TSF §16.1: the volumes, berths, depths and node lengths are the formal counterparts of the local length and lattice options (OAI26TSF Definitions 16.5, 16.9, Theorem 16.10; OAI26BSD Theorem 3.34) that the OpenAI 2026 preprints use towards rank equals order of vanishing over ℚ and finiteness of Tate–Shafarevich groups.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance: every notion of Layers 1–4 is in openai/math, folder lean/OAI (643 declarations located), unrefereed. Field: mathematics (lattices over rings, nonstandard analysis). Layer 0 rests on Mathlib alone; the rest on eight roadmaps not yet on main.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The `*Needs:*` lines and the Dependencies paragraphs cite six supplier roadmaps by bare ids (`RestrictionSpacesOfStationsPartIV 2.9`), which are not read as supplier citations, so every edge to these suppliers is lost

   The work is scheduled, and the merge order is built, from the `*Needs:*` lines. On the 22 `*Needs:*` lines of the design, 103 citations of RestrictionSpacesOfStations, its Parts II, III and IV, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII are written as the roadmap's name followed by an id with no section sign; the Conventions say so on purpose ("Citations of the family", line 31: "these six roadmaps are written without the section sign"). An id with no sign after a bare opener is read as possibly this roadmap's own and is dropped whenever this roadmap has a section of that number, and here 14 of the 26 distinct ids cited this way are also section ids of this roadmap (1.1–1.6, 2.7, 2.8, 2.9, 3.10, 3.13, 3.14, 4.17, 4.18: for instance `RestrictionSpacesOfStationsPartIV 2.9` on the `*Needs:*` line of 1.2, and `RestrictionSpacesOfStationsPartII 1.2` on that of 1.1).

   How I know: the section check on the README as it stands reports 0 findings and names only PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII as roadmaps read; on a copy in which only the sign is restored on the `*Needs:*` lines and in the Dependencies paragraphs it reports 103 `UNRESOLVED` lines, one for each of these citations ("no roadmap has that name"). So as written none of the 103 is seen at all, and the dependency check accordingly places the roadmap "after PressureLawsAndTaggedPacketsPartIII", with no edge to the six roadmaps whose sections every layer from 1 on uses. The clean result of both checks is the result of the citations not being read, not of their being resolved.

   The smallest change: write these citations with the sign, as the rest of the README already does in prose (`RestrictionSpacesOfStationsPartIV §2.9`; a list as `RestrictionSpacesOfStationsPartIV §§1.1, 1.4, 2.6 and 2.9`), on the `*Needs:*` lines and in the four Dependencies paragraphs, and change the sentence of the Conventions that announces the unsigned form. The six suppliers are designs on the board and not yet in the roadmap repository, so the section check will then list these citations as unresolved until they arrive; that is the true state and should be visible. If a form that the check accepts today is wanted, cite the layer with the section's title (`RestrictionSpacesOfStationsPartIV Layer 2 (crates)`), which is read as an edge to the roadmap. I resolved the ids themselves against the six designs at their board heads (table under "Verified sound"): all 26 exist with the subjects used, so nothing but the form has to change.

2. **F02** (P2) The first Check of 2.7 says that `O` and `U·O` have index `q_c`; the index is infinite and both volumes are 0

   The Check "The volume clause on a computed pair" (line 368) is the only computed instance of the law `vol(r^*(Y), X) = vol(Y, r_*(X))`, and it states that with `r = time(1)`, `X = O`, `Y = U²·O` "both sides of (b) are the volume of a pair of index q_c". An implementer who tests the definition of the volume on it finds 0 on both sides, and the Check then tells no volume law from another.

   How I know: `[O : U·O] = #T/(U)`. For every k the crate `C(k, 1) = p^k·O + U·O` contains `U·O`, and `[O : C(k, 1)] = q^(k·n_K)` (RestrictionSpacesOfStationsPartIV §2.9(b), read in its design), so `[O : U·O] ≥ q^k` for every k and the index is infinite. By the convention of the README itself (Conventions, "Lengths with a witness": the relative index is 0 when infinite and log 0 = 0) both `vol(U·O, O)` and `vol(U²·O, U·O)` are 0. The index `q_c` belongs to the canonical lattice of a cabin, not to `O`: for K = ℚ and a cabin (j, 1), `U` acts on `lat(X_j)` with step μ (the witness of the Conventions; RestrictionSpacesOfStationsPartIV §4.16(d)).

   The smallest change: take `X = lat(X_j)` and `Y = U²·lat(X_j)` for a cabin (j, 1) over ℚ. Then `r^*(Y) = U·lat(X_j) = r_*(X)`, and both sides are the volume of a pair of index `q_c`: `[lat(X_j) : U·lat(X_j)] = q_c` by the step μ, and `[U·lat(X_j) : U²·lat(X_j)] = q_c` because multiplication by U is injective. The Examples line of Layer 2 ("Multiplication by U at one chip over ℚ and its volume law") then stays true as it is.

3. **F03** (P2) The Check "The mass condition of (a)" of 1.4 takes H "infinite"; for an infinite H that is moderate at G its two assertions both fail

   The Check (line 247) says that for the counting measure on H points, "H infinite", the integrands `f = 1/H` and `g = 0` are ≈ at every point and the mass H is not ≼ 1. Here ≈ is equality up to an element tiny at G (Conventions), and tiny at G means `x ≺_v(G) 1`, that is `|x|·v(G)^n < 1` for every standard n (HyperfiniteLengthCategoriesPartII §§1.1(a) and 1.2(d), read in its design). Take `H = ⌈v(G)⌉`: it is infinite, since v(G) > v(u) and `1 ≺_2 v(u)`. Then `(1/H)·v(G)² > 1`, so 1/H is not tiny and f is not ≈ g; and `H ≤ 2·v(G)`, so the mass is ≼ 1. Neither assertion of the Check holds for this H, and a reader takes away that "infinite" and "not moderate" are the same, which is the confusion the scale G exists to prevent.

   The smallest change: replace "H infinite" by "H with 1/H tiny, for instance H = n" (1/n is tiny by F4, and n is not moderate, as `T⁴ ≺_v(sharp) n` with G ≤ sharp). With H = n: f ≈ g pointwise, ∫f = 1, ∫g = 0, and the mass n is not ≼ 1, which is what the Check is for.

**Summary.** The design carries all twenty-one filed sections with their statuses, its statements agree with the supplier designs and with the collection's Lean files wherever I compared them, and the recomputed values of the Checks are right with two exceptions. Changes are needed on three points (all P2): the `*Needs:*` lines cite six supplier roadmaps by bare ids that the tools do not read as supplier citations, and two Checks assert something false (a finite index for `[O : U·O]` in 2.7, and "infinite" standing for "with tiny inverse" in 1.4). There are three small corrections and two format notes, none blocking.

## C01 — The first headline of the Summary calls the weighted length "monotone" with no hypothesis; 0.22(c) needs the outer families linked

The bullet *Weighted lengths* (line 9) attaches "when the outer indices are finite" to additivity only and then lists "monotone". Without linking it fails: in ℤ with W = 0 ≤ X = 2ℤ and Y = Z = ℤ, `vol(X, Y) = log 2 ≈ 0.693147` and `vol(W, Z) = log 0 = 0`. Statement 0.22(c) is right (it assumes W ⇄ Z); the Summary should say "monotone between linked families". The same bullet says "invariant under automorphisms" where 0.22(e) proves invariance under every family of injective linear maps; either wording is true, the second is what the layer states.

## C02 — Item 1 of the Provenance follows the sentence of OAI26TSF Definition 16.5 nearly word for word

The item (line 892) shares a run of thirteen consecutive words with the definition (OAI26TSF line 21910–21912; the run ends "… and passing to the residue"), and that sentence is the whole definition. It is one sentence in a comparison, and the three operations can only come in this order, so I do not count it as a copied passage; but it should be in the roadmap's words. For instance: "M2 Definition 16.5 (p. 439) defines the local length as a residue: the module length is integrated over the shell with respect to dr/r² and normalised by n²ND before the residue is taken; the volume of 1.6 is …".

## C03 — The Conventions promise a companion Lean file that states the remaining results "against the companion files of those roadmaps"

"Formal statements" (line 47) says that everything beyond 0.22, 0.23, the ceiling inequalities of 1.1(c) and 1.3 is stated in the companion Lean file against the companion files of the supplier roadmaps. A roadmap's Lean file cannot import another roadmap's module, so an implementer of the package would be sent to write a file that is refused. Say instead that those statements are not statable at the pinned Mathlib and Tau Ceti, and name the missing carriers (prisms, the lattices of a prism, internal types and scales, slots and modes), which the paragraph already lists.

## N01 — Three symbols do double duty

`R` is the residue field at G (Conventions), the local ring of a prism (line 42), the root of the library's paths (line 46) and the ring `R_c` of 0.22; `J` is the integer of an atlas (1.1) and an internal type in 4.20; `h` is a scale of the station (F1) and a height throughout Layer 1 and Layer 3. One clause in the Conventions would spare the reader.

## N02 — A suggested Check for 3.10(a)

The room is the cabin `(min(lap, J), m)`; the shifts of a prism are the integers j ≤ J (PressureLawsAndTaggedPacketsPartIII §3.7), and a lap can be negative: at p = 2 and N = 10 the band (0.55, 0.9) lights the cells 2–7 at lap −1 (2^(−0.8) ≈ 0.574349 > 0.55, 2^(−0.2) ≈ 0.870551 < 0.9). A Check on it would show why the room is not defined with a natural shift.

## Questions for the author

- 3.10, third Check: "The reverse inclusion fails as soon as m_t(n) < m_s(n) at a lit chip, since then g_room(s) ⊊ g_room(t)". I agree with the conclusion for the canonical mode (if `X_j^(m_t)·F ⊆ O + X_j^(m_s)·F`, then p would be invertible modulo X_j), but strict inclusion of the ghosts alone does not give it. Is the intended argument that `lat_t/lat_s` is infinite while the berths of s are commensurable? If so, one clause would close the Check.
- 0.22 and RestrictionSpacesOfStationsPartIV §1.1: the one-component case of 0.22(a)–(c) and (f) with weight μ/log q is §1.1(c)–(d) there, with the same route for the additivity of gaps. The Boundaries paragraph says so and I raise nothing; would the author want PartIV §1.1 to cite 0.22 once both exist, so that the calculus has one proof?

## Verified sound

**Dependency check** (output):

    candidate: RestrictionSpacesOfStationsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
    depcheck: 138 roadmaps, 679 edges, 0 problem(s)

No UPWARD or CYCLE line. **Section check** (output, pull-request numbers written out):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3)
    sections: 0 finding(s) against 9502198e6dca (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both are clean for the reason R01 gives. This lane does not elaborate, and a design has no Lean file.

**Supplier citations resolved** (each design read at the head of its board pull request; the two PressureLaws roadmaps at their open heads). None of the six family suppliers cites this roadmap or Part VI on a needs line, so there is no cycle.

| Supplier (where read) | Ids cited | Found | Content checked against the use |
| --- | --- | --- | --- |
| RestrictionSpacesOfStations (board pull request 45063, head 0f1cd90) | 1.5, 1.6, 1.7 | all three | 1/2 ≤ log p (1.5); stamp = band with t > 0 and b ≤ 2a (1.6); 1 ≺_v(u) bar, bar moderate at r, T⁴ ≺_v(sharp) n, area = dg·#L·n·n (1.7) |
| RestrictionSpacesOfStationsPartII (board pull request 45094, head d58d6e2) | 1.1, 1.2, 1.6, 2.7, 3.10, 4.18 | all six | live = s.b, 1/s.a, s.t ≤ slotCap; width = x ≥ 0 moderate at d (1.1); x ≤ fare(p, step(p, x)) ≤ max(x, 0) + log p/n (1.2(d)); valid modes, ord(notch(s, i)) = min(ord s, max(i, 1)) (1.6); Pairing(s, t, p, k) as quoted in 4.19 (2.7); sepBill = 2·ord(s)·⌈diff(p)/log p⌉, ratioBill = ord(s) (3.10) |
| RestrictionSpacesOfStationsPartIII (merged on the board, head 53d99ce) | 1.2, 1.6 | both | diff(p) ≤ rd, both moderate at u (1.2(d)); vertical(p, scalar x) commutes with every local family (1.2(a)); fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p) and s.t ≤ ratioBill/n ≤ s.t + 1/n (1.6(d)) |
| RestrictionSpacesOfStationsPartIV (board pull request 45071, head e8bcd2d) | 1.1–1.5, 2.6–2.9, 3.13, 3.14, 4.15–4.17, 5.18, 5.21 | all sixteen | ind(C(k, d), O) = q^(k·d·n_K), C(k, d + e) ∩ U^d·O = U^d·C(k, e) (2.9); steps m·n_K·μ and m·n_K·p^(−j)·log p for K Galois (4.16(d)); p^(2m·cl)·sep ⊆ lat, ind² = q^(m²·contact) (3.13); the five clauses of 5.18(b)–(c) that the route of 4.19 uses, with exactly its inequalities |
| HyperfiniteLengthCategories (board pull request 45021, head b8bf133) | 2.4, 2.5, 3.6, 3.7, 4.9–4.11 | all seven | headings and subjects |
| HyperfiniteLengthCategoriesPartII (board pull request 45038, head c84f4eb) | 1.1, 1.2, 1.4, 2.6, 4.10, 4.11 | all six | the four relations (1.1(a)); moderate and tiny (1.2(d)); mid with both gaps (1.4(b)); 4.11(b) is stated for slim μ and legal f, g, as the Boundaries of this README say |
| PressureLawsAndTaggedPacketsPartIII (open head) | §3.7 | yes | shifts are the integers j ≤ J; e_j·μ = p^(−j)·log p; Ξ_j = p·a − u^(e_j)·b; PrismAPI with the clause *fine* for Galois K |
| PressureLawsAndTaggedPackets (open head) | Conventions, §1.1 | yes | band = (a, b) with 0 < a < b, μ_b = 1/a − 1/b; frames |

All six family suppliers are designs under review, not accepted texts; their ids may still move.

**Library names at the pin.** Opened in the pinned Mathlib: the nine `relIndex` lemmas of 0.22 (`GroupTheory/Index.lean`, each generated by `to_additive` from the `Subgroup` lemma of the same name), `Commensurable.equivalence` (`GroupTheory/Commensurable.lean`), the `IsModularLattice` instance on `Submodule R M` (`LinearAlgebra/Span/Basic.lean`), `sup_inf_assoc_of_le` (`Order/ModularLattice.lean`), `Submodule.gc_map_comap`, `Submodule.map_inf` (`Algebra/Module/Submodule/Map.lean`), `Submodule.mem_sup` (`LinearAlgebra/Span/Defs.lean`), `IsLocalization.linearMap_compatibleSMul` (`RingTheory/Localization/Basic.lean`), `Real.one_sub_inv_le_log_of_pos` (`Analysis/SpecialFunctions/Log/Basic.lean`), `Real.add_one_le_exp` (`Analysis/Complex/Exponential.lean`), `Finset.sum_range_sub` (additive form of `prod_range_div`, `Algebra/BigOperators/Group/Finset/Basic.lean`), `Nat.le_ceil`, `Nat.ceil_lt_add_one` (`Algebra/Order/Floor/Semiring.lean`), `PadicComplex` (`NumberTheory/Padics/Complex.lean`). The pinned Tau Ceti has nothing on weighted lengths, meshes or these lattices (its uses of `relIndex` are in representation theory and covering spaces).

**Sources: the sample.** Every name on the 22 Locators lines was searched in the cached file it is attributed to: 643 names, all found (two are primed names). For the sampled sections I read the statements themselves in OAI26lib: `Dock/Room.lean` (room = ⟨min lap J, if lit then s.m n else 0⟩; `slot_lap`, `freq_lit`, `room_part`, `fog_of_sub`: 3.10(a)); `Dock/Keel.lean` (`buoy`, `stow`, `drag_twist` under moderate load at G, `wharf_sep`, `wharf_twist` under validity and load moderate at d: 3.13, the headline on depths); `Dock/Fares.lean` (`density_gust`, `vol_gust`, `debt_ballast`, `debt_sep`: 3.12(c)); `Dock/Slack.lean` (`no_later`, `no_earlier`, `pulse_low`, `pulse_high`, `ballast_le_roll`, `roll_le_ballast`, with e ∈ ℕˢ in the last only: 1.5(e), 3.14(e), (g)). Hypotheses and conclusions agree with the README in each. The manuscript locators of the Provenance: OAI26TSF Definitions 16.5 and 16.6 and Example 16.7 on p. 439, Definition 16.9 and Theorem 16.10 on p. 441; OAI26BSD Definition 3.33 on p. 52, Theorem 3.34 on p. 53, Definition 3.81 on p. 104 and the inequality after it on p. 105; all as cited. The author flagged no locator as unverified.

**Adversarial table** (sampled targets, headlines, and the targets of the findings).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.22(a) | ℤ: 0 ≤ 2ℤ ≤ ℤ; 4ℤ ≤ 2ℤ ≤ ℤ | 0 + log 2 ≠ 0; log 2 + log 2 = log 4 ≈ 1.386294 | true with ⇄, false without | none |
| 0.22(c) and the Summary | W = 0, X = 2ℤ, Y = Z = ℤ | vol(X, Y) = 0.693147 > vol(W, Z) = 0 | (c) true as stated; Summary drops ⇄ | C01 |
| 0.22(d) | (4ℤ, 2ℤ, 3ℤ); (4ℤ, ℤ, 2ℤ) | [6ℤ : 12ℤ] = 2 = [2ℤ : 4ℤ]; log 2 against log 4 | true; hypothesis needed | none |
| 0.22(e) | r = 2· on ℤ, X = ℤ, Y = 4ℤ | r⁻¹Y = 2ℤ, rX = 2ℤ: log 2 = log 2 | true | none |
| 0.23 | δ = (log 2)/10, (1.05, 1.9); α = β | S = {1, …, 8}; 0.593064 − 0.554518 = 0.038546 ≤ 0.138629; 0.426065 − 0.397146 = 0.028919 ≤ 0.136711; α = β: S = ∅, 0 ∈ [0, 2e] | true; end pieces are increments at z_α − 1 and z_β, both with pt(z + 1) ≥ α | none |
| 1.1(c) | μ = 1/100, b_i = 3/2, h = 1, 1.001, −1; b < 0 | 150; 151 with 1.5015 ≤ 1.51 ≤ 1.5115; h = −1: depth 0, upper bound fails; b < 0: 2bn·b_i < 0 ≤ 8·beat·μ | true as stated | none |
| 1.2 | crates_0; K = ℚ, I a point | C(0, d) = O; index q^(8·k_A·beat) | true | none |
| 1.3(a), (d) | p = 2, N = 10; Fog(3, 3.8) | weight err = 0.071773, M = 0.717735 ∈ [0.693147, 0.742897]; cells 6–8 at lap 1, 3·err = 0.215320, 0.236389 ≤ 0.358867, 0.215320 ≤ 0.253356 | true | none |
| 1.3(b) | p = 2, N = 1, band (0.9, 9.5) | three layers of one cell; 2.356652 − 0.693147 = 1.663505 > 1.386294 | β ≤ pα needed, as stated | none |
| 1.3(c) last clause | chip in Fog(y, r) ∩ Fog(x, y), r ≤ xp | both layers in (x, r), so one lap j; p^j·b_i < y < p^j·a_i impossible | true | none |
| 1.4(a) Check | H = ⌈v(G)⌉; H = n | H = ⌈v(G)⌉: (1/H)·v(G)² > 1, H ≤ 2v(G); H = n: 1/n tiny, n not ≼ 1 | Check false for an infinite moderate H | R03 |
| 1.5(b), (e) | h = −1; b = min(h, x − 1/n) | pulse 0, height 0; heights ≤ x − 1/n + 1/n² ≤ x for n ≥ 1 | true | none |
| 1.6(f), (h) | density of the floor | #I·K_p·8beat·[k:ℚ]·μ/(freq·[k:ℚ]·#L·n²) = multiple·(K_p/n)·(8beat·tick/(freq·n)); log p·multiple·(bar²/log p)·2bar | = 2·bar·multiple(I)·bar², as the headline says | none |
| 2.7(b) Check | X = O, Y = U²·O; X = lat(X_j) | [O : U·O] ≥ [O : C(k, 1)] = q^k for all k: infinite, both volumes 0; with lat(X_j): index q_c on both sides | Check's value false | R02 |
| 2.8(b), (c) | e = −1; ℓ ≠ p; M = (1/p) | p⁻¹·O ⊋ O; κ(ℓ) a unit of T; O ↦ p⁻¹·O | true | none |
| 2.9(a) | W(j, 8) ⊔ U^(4)·W(j, 2); the modular step | p^j·O + U^(6β)·O after dropping U^(4β)p^j·O and U^(8β)·O; Fl ≤ W(j, 6) for j ≤ K_p | true | none |
| 2.9(b), (c) | bar = 2; bows (1.05, 1.9), (1.9, 3.8) at p = 2; bow(a, b)·bow(a, b′) | 3 ≤ 4; Fog(1.9, 3.8) = cells 0–8 at lap 1, meets cells 1–8; the layer for the smaller of b, b′ serves both | true | none |
| 3.10(a) | band (3, 3.8); band (0.55, 0.9) | pitches 3.24901, 3.48220, 3.73213; lap −1, a shift since shifts are all j ≤ J | true | N02 |
| 3.11 | ℚ(i) at 2; ℚ(√−3) at 3; unramified | diff = log 2, cl = 1, b_full = 3m (9 at m = 3); diff = 0.549306, cl = 1; diff = 0, sepBill = 0 | true; p^(b_full)·ratio ≤ p^(sepBill)·sep ≤ lat | none |
| 3.12(a), (c) | the three Δ; altitude of (3, 3.8) | d·m·μ/(b_i·n²); e·m·log p/(p^j·b_i·n²); m²·diff/(2·p^j·b_i·n²); ∫alt = 0.061934, 0.070175 − 0.061934 = 0.008241 ≤ 0.047849 | true | none |
| 3.13(d), headline | e > 0; unramified p | drag falls by ≈ fare·ν_s, so dep(a.twist e) = dep(a) − res(fare·ν_s); dep(sep) = 0 | true; agrees with `wharf_twist`, `wharf_sep` | none |
| 3.14(a), (b) | p = 3, j = 1, m = 2, n = 10; y = −d; x ↦ −x | score = 2·log 3/10 = 0.219722 for every b_i, μ; tax + d ≤ e_j·x and tax + e_j·x ≤ d from tax ≤ e_j·x + y | true | none |
| 3.15(a) | m = 2, k = 1, d = e_j; m = k = 1 | X_j² ∈ (p, U^(e_j)); only d = 0 | true | none |
| 3.16(b), (c) | twist by e < 0; a′ = a.twist 1 with A = 1 | vertical(p^(−e))·vertical(p^e) = 1; \|v(1/p)\| = p > 1, so no visa | true | none |
| 4.17(a) | bands (1.05, 1.9), (2.1, 3.8), p = 2 | cells 1–8 at laps 0 and 1 | true | none |
| 4.19(d), (e), headline | t.t·n = 5, p^k = 2; bands (1, 2), (3, 6), p = 3 | j = ⌈5/2⌉ = 3, 5 ≤ 6; ν_t = t.t/6, node ≈ 0.183102·s.t·t.t; fare(p, m_s(n)) = ask(p, s) ≈ s.t·log p | true | none |
| 4.20 | q = 0; h = 0 | order min(m, max(0, 1)) = 1; statement keeps each ghost | true | none |

**Duplication and ownership.** Searched the open roadmaps and main for the objects (weighted lengths of families of submodules, geometric meshes and their telescoping, ceiling depths, clearing exponents, lens matches): no other statement of them. PressureLawsAndTaggedPacketsPartIV defines meshes, panes and scanners only inside the route of its §3.7 (read there), as the Boundaries say. No planned additions to suppliers (the plan's `gaps` is empty), and none is needed: 1.4(a) is stated here with the sentence saying where it belongs.

Overlap check: read PressureLawsAndTaggedPacketsPartIII (§3.7 and its scope), PressureLawsAndTaggedPacketsPartIV (§3.7), PressureLawsAndTaggedPackets (Conventions); of the other two roadmaps closest in vocabulary (PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProductsPartV) I searched the texts for this roadmap's objects and did not read the scopes; nothing shared. One-module lengths and gaps: owner RestrictionSpacesOfStationsPartIV §1.1, cited; the weighted multi-module form: this roadmap (0.22).

**Organisation.** The layers are in an order their `*Needs:*` lines force (1.6 needs 1.1–1.5; 2.7 needs 1.6; 3.10 needs 2.9; 3.14 needs 3.13; 4.19 needs 3.14 and 4.18; 4.20 needs 3.16), and Layer 0 has no counterpart in any source.

Downstream use: the permit and cost of RestrictionSpacesOfStationsPartVI (Visa(s, a, a′, A) and dep(s, p, a); taken from the filed Scope and the first consumer line), 9 clauses: stamp and slot → RestrictionSpacesOfStations §1.6; lattice modes, validity → RestrictionSpacesOfStationsPartII §1.6; local family, vertical, OkLocal → RestrictionSpacesOfStationsPartII §1.2; Tax → 3.16(b); pen → 2.7; Note (realisation at the room) → 3.16(a) with RestrictionSpacesOfStationsPartIV §4.17 and the room of 3.10; berth B_s(a) → 3.10; the type of the permit → RestrictionSpacesOfStationsPartII §2.7; drag, stow, buoy, res → 3.13 with HyperfiniteLengthCategoriesPartII §§1.4(b), 2.6.

Downstream use: the node volume 4.19(e) (third headline pair of the Summary; OAI26TSF Example 16.7), 6 clauses: Pairing(s, t, p, k) → RestrictionSpacesOfStationsPartII §2.7; joint, freejoint → 4.17; plain(t) → 3.10; vol → 1.6; ≈ at G → HyperfiniteLengthCategoriesPartII §1.2; ν_t → RestrictionSpacesOfStations §1.6.

Downstream use: the floor volume 1.6(h), 6 clauses: menu, bar, lanes → RestrictionSpacesOfStations §1.7; hyperfinite I, # → HyperfiniteLengthCategories §3.6; Fl, O^I → 1.2; vol → 1.6; multiple → 1.6; moderate → HyperfiniteLengthCategoriesPartII §1.2. In Lean: no file at the design stage (C03 concerns what the Conventions promise of it).

Source independence: 10 passages compared with 3 sources (the six manuscript passages behind the Provenance, and the statements of four library files), one run of 13 shared words (C02), none else above 6; largest share OAI26lib, 22 of 22 Locators lines (the manuscripts carry the 7 comparison lines of the Provenance); contents compared with the folder tree of OAI26lib: Layers 1–4 resemble Engine, Deck, Dock and Lens but do not map one to one (Engine/Rod is 2.7; Deck/Fog, Drizzle and Ink serve 1.2–1.4; Basin serves 1.5 and 2.9; Compass/Trim is 4.20; Layer 0 has no counterpart), and the order is forced by the dependencies: independent.

Research link: README Summary and OAI26TSF §16.1: the volumes, berths, depths and node lengths are the formal counterparts of the local length and lattice options (OAI26TSF Definitions 16.5, 16.9, Theorem 16.10; OAI26BSD Theorem 3.34) that the OpenAI 2026 preprints use towards rank equals order of vanishing over ℚ and finiteness of Tate–Shafarevich groups.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance: every notion of Layers 1–4 is in openai/math, folder lean/OAI (643 declarations located), unrefereed. Field: mathematics (lattices over rings, nonstandard analysis). Layer 0 rests on Mathlib alone; the rest on eight roadmaps not yet on main.

Filed text: 21 sections compared (with the Scope, the statuses, the Conventions and "Why it matters"); departures: none. Every section is carried reworded under the minor id of its filed number, with its status; the definitions the filed text cites from PressureLawsAndTaggedPacketsPartIV §7(1)–(2) (meshes, panes, scanners) are stated in 1.1 with that route cited in prose, the roadmap stating them only inside a route, and its length formula is cited from RestrictionSpacesOfStationsPartIV §1.1, which the filed text also names. Beyond the filed text: 0.22, 0.23, every Check, the equality of the weights in 1.3(a), and the printed pages of the Provenance; R02 and R03 are in this added material.

## Not verifiable

- The routes of RestrictionSpacesOfStationsPartIV §§4.17 and 5.21 and of RestrictionSpacesOfStationsPartII §4.18 behind 3.16(a) and 4.20: I confirmed that the sections exist with the clauses cited, not the clauses' proofs; those belong to the reviews of those designs.
- The Check of 4.20 "Every pair A, B has a universal order of exponent 0" cites a Check of RestrictionSpacesOfStationsPartIV §5.21 that I did not recompute.
- Nothing was built from the library; "proved in the collection's Lean development" was checked as the presence of the declarations named, not by compiling them.
- Automatic checks set aside as false positives: the six citations listed as found nowhere (RestrictionSpacesOfStations §1.7, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartII §1.1, RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStationsPartIII §2.7, RestrictionSpacesOfStationsPartIV §1.1) resolve in the designs on the board.

## Source issues

- none

## For the human reviewers

- **Scope.** 0.22 and 0.23 are general forms that no source states: OAI26lib has the laws only for lands at an atlas and the telescoping only for the shell (1, p); the README says so on their Locators lines. They follow from Mathlib lemmas.
- **Licence.** All three sources are machine-written, unrefereed files of the repository openai/math (Apache-2.0, per the manifest); the README restates definitions and statements of its folder lean/OAI throughout.
- **Suppliers.** Six of the eight supplier roadmaps exist only as designs under review on the board (five open, one merged there); none is in the merge order or the roadmap repository yet.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5f96b1bc27aaa57b156dcc0e4df0b19cfa951f98", "job": "REV-DESIGN-RestrictionSpacesOfStationsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
