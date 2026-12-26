<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45859#issuecomment-8084885544 -->
Red team round 2 pass b (claude) of 6373467

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (8 passages of the manuscripts at the Provenance locators, and the clauses 1.6(a)–(e), (h) with the 12 declarations of OAI26lib `R/Engine/Volume.lean`), none shared beyond 6 consecutive words ("a station bar of duration l", Provenance item 5, OAI26BSD line 5187, the manuscript's own term); largest share OAI26lib, 22 of 29 locator lines; contents compared with OAI26lib by the folders the Locators name, its tree not being held: independent (Layer 1 ↔ Engine without Rod, with Probe and parts of Deck and Basin; Layer 2 ↔ Deck with Engine/Rod and Basin; Layer 3 ↔ Dock; Layer 4 ↔ Lens with Compass/Trim; Layer 0 has no counterpart), the order being forced by the needs lines (1.6 needs 1.1–1.5; 2.7 needs 1.6; 3.10 needs 2.7–2.9; 4.17 needs 3.10). Only one file of the library is held as text (see the last section).

**Research link:** The volume, berths, depths and node lengths are the formal library's form of the local length, lattice options and node of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Definitions 16.5, 16.6 and 16.9 and Example 16.7; this rests on the README's Provenance and on that manuscript, read at those locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for Layers 1–4, carried by openai/math (lean/OAI, commit 25d68c0, unrefereed). Field: number theory. No cited author matches the pull request's author. Layer 0 is the common form of that library's volume laws and follows from pinned Mathlib lemmas.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. The two findings of round 1 are repaired at this head, one of them in part for a reason I confirmed; all small corrections and format notes of round 1 are applied, and no repair introduced an error. The 5 Lean declarations and the 22 sections were recomputed and nothing stated was found false. Two small corrections and one format note, none blocking.

Source independence: 14 passages compared with 3 sources (8 passages of the manuscripts at the Provenance locators, and the clauses 1.6(a)–(e), (h) with the 12 declarations of OAI26lib `R/Engine/Volume.lean`), none shared beyond 6 consecutive words ("a station bar of duration l", Provenance item 5, OAI26BSD line 5187, the manuscript's own term); largest share OAI26lib, 22 of 29 locator lines; contents compared with OAI26lib by the folders the Locators name, its tree not being held: independent (Layer 1 ↔ Engine without Rod, with Probe and parts of Deck and Basin; Layer 2 ↔ Deck with Engine/Rod and Basin; Layer 3 ↔ Dock; Layer 4 ↔ Lens with Compass/Trim; Layer 0 has no counterpart), the order being forced by the needs lines (1.6 needs 1.1–1.5; 2.7 needs 1.6; 3.10 needs 2.7–2.9; 4.17 needs 3.10). Only one file of the library is held as text (see the last section).

Research link: The volume, berths, depths and node lengths are the formal library's form of the local length, lattice options and node of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Definitions 16.5, 16.6 and 16.9 and Example 16.7; this rests on the README's Provenance and on that manuscript, read at those locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for Layers 1–4, carried by openai/math (lean/OAI, commit 25d68c0, unrefereed). Field: number theory. No cited author matches the pull request's author. Layer 0 is the common form of that library's volume laws and follows from pinned Mathlib lemmas.

## Round 1, finding by finding

**Pass a, F01 (P2), the weight in the Summary's description of the volume: repaired.** The second paragraph of the Summary (line 5) now reads "the *volume* of two lands sums their lengths, the length at a chip of the cell [a, b] with the weight 1/a − 1/b, divided by [k:ℚ]·area, a constant of the station described next (k its field, area = [k:ℚ]·#L·n² for its lanes L and precision n)". Against 1.6 (line 296): weight of the chip b_i(1/a_i − 1/b_i)/[k:ℚ] times density len/(b_i·area) gives (1/a_i − 1/b_i)·len/([k:ℚ]·area). At p = 2, N = 10: 0.066967 at the cell 0 and 0.035887 at the cell 9, against the old 0.071773 at every cell. The gloss on area agrees with RestrictionSpacesOfStations §1.7(d) at its head (area = dg·#L·n·n). No new error.

**Pass b, F01 (P2), the family suppliers cited without a section sign: partly repaired, and the remainder cannot be repaired in the package.** The 68 citations of RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartIV on the needs lines, and the same in the Dependencies paragraphs, now carry the sign (for example the needs line of 2.9, line 428: "RestrictionSpacesOfStationsPartIV §2.9; RestrictionSpacesOfStationsPartIV §4.15"), and the section check now reads all three at their open heads (output below). The 65 citations of RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII keep the unsigned form, as the Conventions say (*Citations of the family*, line 33). The repair's reason is that these three roadmaps are neither on main nor in an open pull request, so the signed form is refused. I tested it: on a copy of the README with the 65 ids signed, the section check prints 65 lines of the form "HyperfiniteLengthCategories §2.4: no roadmap has that name" and no other line; with the unsigned form it prints 0 findings, and it reads none of the 65 as a section of this roadmap (the needs line of 1.1 has `RestrictionSpacesOfStationsPartII 1.2` and no cycle 1.1 → 1.2 → 1.1 is reported). So the reason holds, and the three suppliers are before this roadmap in the merge order (lines 526, 528 and 623 against 625). What is lost meanwhile is said in C02 and to the human reviewers; it is not raised again as a finding.

**Pass a, C01 and pass b, C01 (`weightedLength_comap_eq_map` is one Mathlib lemma): repaired.** The declaration is gone from `Suggested.lean` (5 declarations remain); 0.22(e) keeps the statement, and *Formal statements* (line 49) says "the pull-back law of 0.22(e) is `AddSubgroup.relIndex_comap` applied to each summand". The module docstring names only the three theorems that remain.

**Pass a, C02 (`telescoping_geometricMesh` is not a headline): repaired.** Deleted from `Suggested.lean`; 0.23 stays in the README, and line 49 says "0.23 is a tool about a function of a real variable, not a headline". The Summary's bullet on weighted lengths now states the additivity of debts that `weightedDebt_add` states.

**Pass a, C03 (b ≤ 2a attributed to the wrong roadmap): repaired.** Line 43: "A stamp has a band (a, b) with 0 < a < b (PressureLawsAndTaggedPackets, Conventions), b ≤ 2a and a thickness t > 0 … (RestrictionSpacesOfStations §1.6)". Both read at their heads: a band is a pair with 0 < a < b; a stamp is a band with a thickness t > 0 and b ≤ 2a.

**Pass a, C04 and pass b, N02 ("stated there at an atlas"): repaired.** Locators of 0.22 (line 89): "stated there at a station". OAI26lib lines 32–36 put the six laws under station parameters z; only `Atlas.Link` (line 26) is at an atlas.

**Pass b, N01 (the last index in the route of 0.22(c)): repaired.** Line 82: "[Y_c : X_c ∩ Y_c] ≤ [Z_c : X_c ∩ Z_c] ≤ [Z_c : W_c ∩ Z_c]", which is what `AddSubgroup.relIndex_le_of_le_right` and `AddSubgroup.relIndex_le_of_le_left` give (both opened: each needs the larger index nonzero).

**Pass a, N01 and N02, pass b, C02 (needs lines omit sections the statements use): repaired.** For example the needs line of 3.12 (line 521) now lists RestrictionSpacesOfStations §§1.5, 1.6, 1.7 and RestrictionSpacesOfStationsPartII 1.1, 1.2, 1.6; that of 2.9 lists 1.1 and 1.2; that of 3.10 lists 1.2. The Dependencies paragraphs of Layers 1–4 repeat the needs lines of their 20 sections (compared by script: the same roadmap items in the same order), and that of Layer 0 says that 0.22 and 0.23 need only Mathlib. The additions create no cycle among this roadmap's sections: every own id on a needs line is smaller than the section's place in the build (2.9 → 1.1, 1.2; 3.10 → 1.2; 4.19 → 1.1). One residue of this repair is N01 below.

**Pass b, C03: the same sentence as pass a, F01; repaired.**

## C01 — The "menu" of a station is not a term of the section cited for it

A reader who opens RestrictionSpacesOfStations §1.7 to find the menu does not find it. The Standing hypotheses (line 34) give z "the element bar and the menu of internal primes" with the citation RestrictionSpacesOfStations §1.7(d), and "p in the menu" is then explained as "p belongs to the menu of z". At its open head, §1.7(c) calls this datum "a hyperfinite set primes of internal primes, light at u, with log p moderate at u for every p ∈ primes"; the word menu occurs in that README once, in a comparison with the manuscript. RestrictionSpacesOfStationsPartII and PartIII do say "the menu" for that set. Would the author add the identification, for example "the menu (the set primes of RestrictionSpacesOfStations §1.7(c))"? Nothing stated depends on it.

## C02 — The Conventions do not say why three suppliers are cited without the section sign, nor that the form is temporary

The sentence of *Citations of the family* (line 33) that RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII "are written without the section sign" on the needs lines reads as a choice of style. It is a consequence of the state of those three roadmaps (see the second item of the section on round 1), and while it stands no tool compares the 65 ids with the sections of the suppliers: I compared them by hand with the accepted designs on the board, and all 65 exist there with the content used (table below). When the package is ported, if the three roadmaps are then readable on main or in an open pull request, write the 65 citations with the sign like the others (`RestrictionSpacesOfStationsPartII §1.2`) and drop the sentence; nothing in the README needs to change before.

## N01 — Four Checks use a section that the needs line either lists without saying so or cannot list: the Checks of 2.7 and 4.18 are the only users of RestrictionSpacesOfStationsPartIV §§2.9, 4.16 and §§1.2, 1.3 on those two needs lines, and the Checks of 1.5 and 1.6 point forward to 1.6(h) and to the twin of 2.9(d). A word "(Check only)" on the first two, and "below" on the other two, would tell a reader that no statement rests on them.

## Verified sound

**Counts.** Declarations read: 5 of 5 (2 definitions, 3 theorems), with the module docstring. README: every line; 22 sections of 22, with every route and all 57 Checks, the Conventions, Provenance, consumers, scope and supplier contracts. Locators verified: 12 into the manuscripts (OAI26TSF §16.1 on p. 436, Definitions 16.5 and 16.6, the text after 16.5 and Example 16.7 on p. 439, Definition 16.9 and Theorem 16.10 on p. 441; OAI26BSD Definition 3.33 on p. 52, Theorem 3.34 on p. 53, Definition 3.81 on p. 104 and the inequality after it on p. 105, pages read from the running heads), and 12 declaration names of OAI26lib `R/Engine/Volume.lean`. Checks tested: 57 read against their sections, the numerical ones recomputed (values below). Supplier citations checked: 141 items of needs lines, 41 distinct sections, each opened at the open head of its roadmap or, for three roadmaps, in its accepted design on the board. Pinned declarations opened: 16 of Mathlib (`AddSubgroup.Commensurable` with its `equivalence`; `relIndex_mul_relIndex`, `inf_relIndex_right`, `relIndex_sup_left`, `relIndex_eq_one`, `relIndex_le_of_le_left`, `relIndex_le_of_le_right`, `relIndex_ne_zero_trans`, `relIndex_comap`, `relIndex_map_map_of_injective`; `Real.add_one_le_exp`, `Real.one_sub_inv_le_log_of_pos`, `PadicComplex.isAlgClosed`, `NumberField.Embeddings.card`, `IsLocalization.linearMap_compatibleSMul`, and `Finset.sum_range_sub`, the additive form of `Finset.prod_range_div`), all present with the hypotheses the routes use.

**Headline theorems** (Summary): weighted lengths (0.22(a), (c), (f) stated in Lean; (e) is one Mathlib lemma and is not stated, as the README says); the floor (1.6(h)); clearing exponents and depths (3.11, 3.13(d)); the node of a pairing (4.19(e)). The last three, and the existence of atlases, are named in the module docstring as not statable, with the missing carriers (prisms, lattices of one prism, station parameters, internal types and scales); none of these carriers is in the pinned Mathlib or Tau Ceti. No stand-in, no sorry'd definition, no `set_option`, `theorem` throughout, imports of two Mathlib modules. No name of the file is declared by another roadmap's file (searched in the open heads, main and the board's packages); neither pinned library has a logarithm of a relative index.

**Declarations and their context.** The file has no `variable` line; every binder is in each signature, and the elaborated types supplied with the review agree with what follows.

| declaration | README | binders and instances | instances and values | result |
| --- | --- | --- | --- | --- |
| `weightedLength` (def, real body) | 0.22 | C a `Fintype`; R_c rings (not assumed commutative); M_c modules; w : C → ℝ; X, Y families of submodules | Σ_c w_c·log of `(X c).relIndex (Y c)` = [Y_c : X_c ∩ Y_c], the README's order. ℤ, w = 1: (4ℤ, ℤ) ↦ log 4 = 1.386294; (ℤ, 4ℤ) ↦ log 1 = 0; (0, ℤ) ↦ log 0 = 0; C empty ↦ 0 | the README's object |
| `weightedDebt` (def, real body) | 0.22 | the same | vol(X, Y) − vol(Y, X): (2ℤ, 3ℤ) ↦ log 2 − log 3 = −0.405465; (X, X) ↦ 0 | the README's object |
| `weightedLength_add` | 0.22(a) | X ⇄ Z at every c, X ≤ Y ≤ Z, every real w | 4ℤ ≤ 2ℤ ≤ ℤ: log 2 + log 2 = log 4; w = −1: −log 4 on both sides; without the link, 0 ≤ 2ℤ ≤ ℤ: 0 + log 2 ≠ 0; C empty: 0 = 0 | true; link needed |
| `weightedLength_le_of_commensurable` | 0.22(c) | w ≥ 0, W ⇄ Z, W ≤ X, Y ≤ Z; X, Y otherwise free | W = 4ℤ, X = 2ℤ, Y = Z = ℤ: log 2 ≤ log 4; X = ⊤: 0 ≤ log 4; Y = 0: 0 ≤ log 4; ℤ² with W = X = 2ℤ ⊕ ℤ, Y = Z = ℤ ⊕ 2ℤ: log 2 ≤ log 2; w = −1: −log 2 > −log 4 | true; w ≥ 0 needed |
| `weightedDebt_add` | 0.22(f) | X ⇄ Y and Y ⇄ Z, every real w | 2ℤ, 3ℤ, 5ℤ: (log 2 − log 3) + (log 3 − log 5) = −0.916291 = debt(2ℤ, 5ℤ); ℤ²: X = 2ℤ ⊕ ℤ, Y = ℤ ⊕ 3ℤ, Z = ℤ²: (log 2 − log 3) + log 3 = log 2 = debt(X, Z) | true |

**Adversarial pass on the README.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.22(b), (d), (e) | (4ℤ, 6ℤ); (4ℤ, 2ℤ, 3ℤ) and (4ℤ, ℤ, 2ℤ); r = 2· with X = ℤ, Y = 4ℤ | [6ℤ : 12ℤ] = 2 = [2ℤ : 4ℤ]; log 2 = log 2 and log 2 ≠ log 4; log 2 on both sides | true; Y ≤ X + E needed | none |
| 0.22(f), the route through V = X + Y + Z | X = 2ℤ, Y = 3ℤ: V = ℤ | vol(X, V) − vol(Y, V) = log 2 − log 3 = debt(X, Y) | route sound | none |
| 0.23 | δ = (log 2)/10, (1.05, 1.9); α = β a mesh point; f = −log | 0.593064 − 0.554518 = 0.038546 ∈ [0, 0.138629]; 0.426065 − 0.397146 = 0.028919 ≤ 0.136711; z_β = z_α − 2 and the difference is 0; −0.038546 | true; monotonicity needed | none |
| 1.1(b), (c), (d) | p = 2, n = 1; b negative; n = 0 | bound 2.212678, err(3 cells) = 0.259921 ≤ 0.367879 < 0.414214; 8·beat·μ ≥ 2bn·b_i also for b < 0, the ceiling being ≥ its argument; e^(−n) < 1/n from e^n ≥ n + 1, false form 1 ≤ 1/0 at n = 0 | true | none |
| 1.2(b) | crates at j = 0; K = ℚ, I a point | C(0, d) = O; index q^(8·k_A·beat) from the supplier's q^(k·d·n_K) | true | none |
| 1.3(a)–(d) | p = 2, N = 10; N = 1 with (0.9, 9.5); Fog(3, 3.8); two layers of one cell in Fog(a, b) ∩ Fog(a, b′) | weight 0.071773, M = 0.717735 ∈ [0.693147, 0.742897]; 1.663505 > 1.386294; cells 6–8, 0.236389 ≤ 0.358867 and 0.215320 ≤ 0.253355; the smaller lap serves both fogs | true; β ≤ p·α needed | none |
| 1.4(a), (c) | x = y; bound of the route | empty fog, 0 = 0; M − log(y/x) ≤ err·log p and log(y/x) − M ≤ 2·err from 1.3(d) | true | none |
| 1.5(b)–(e) | h < 0; a′ = (1 + dust)·greatest height; b = min(h, x − 1/n) | pulse 0 of height 0; d·tick ≤ a′·n·freq/(1 + dust) = a′·n·lo; heights ≤ x − 1/n + 1/n² ≤ x | true | none |
| 1.6, definition, (d), (f), (h) | the displayed sum; Fl ≤ X, Y ≤ X ⊔ O^I; I = L | b_i(1/a_i − 1/b_i)/[k:ℚ] · len/(b_i·area) = (1/a_i − 1/b_i)·len/([k:ℚ]·area); vol(X, Y) = vol(X, X ⊔ Y) ≤ vol(X, X ⊔ O^I) = vol(X ⊓ O^I, O^I) ≤ vol(Fl, O^I); (#I/#L)·(K_p/n)·(8·beat·tick/(freq·n)); log p·(bar²/log p)·2·bar = 2·bar³ | true | none |
| 2.7(b), Check | r = U·, X = lat, Y = U²·lat; O in place of lat | r^*(Y) = U·lat = r_*(X), both terms log[lat : U·lat]; [O : U·O] ≥ q^(e·n_K) for every e, so both terms 0 | true | none |
| 2.8, 2.9 | W(j, 8) ⊔ U^(4)·W(j, 2); Digits and K_p; bows (1.05, 1.9), (1.9, 3.8) | p^j·O + U^(6β)·O; fare(p, j) ≤ x + 1 ≤ bar + 1 ≤ bar² needs bar ≥ 1.618…, true for bar ≥ 2; cells 1–8 in both fogs with 3.8 > 2.1 | true | none |
| 3.10 | bands (3, 3.8), (0.55, 0.9); an unlit room of t against a room of s of another shift | pitches 3.24901, 3.48220, 3.73213; cells 2–7 at lap −1, pitches 0.615572 to 0.870551, J ≥ 0; a cabin of order 0 divides every cabin by the supplier's definition (RestrictionSpacesOfStationsPartIV §4.16) | true | none |
| 3.11 | ℚ(i) at 2; ℚ(√−3) at 3; the chain of twists | diff = log 2, cl = 1, b_full = 3m; (log 3)/2, cl = 1; p^(sepBill + ratioBill)·ratio ⊆ p^(sepBill)·sep ⊆ lat | true | none |
| 3.12 | the three Δ; band (3, 3.8) | d·m·n_K·μ·#L/(b_i·n_K·#L·n²) = height·runs; e·m·p^(−j)·log p/(b_i·n²) = fare·runs/pitch; m²·p^(−j)·diff/(2·b_i·n²) = (diff/2)·runs²/pitch; 0.061934 against 0.070175, difference 0.008242 ≤ 0.047849 | true | none |
| 3.13 | band (1, 2), t = 1, e = n; e = 1 | dep(canon.twist n) = −res((log p)/2) < 0; residue 0 at e = 1; canon = (0, 0) in the supplier, so stowed modes have drag 0 | true | none |
| 3.14 | p = 3, j = 1, m = 2, n = 10; (b) at y = −d and at x ↦ −x | score = 2·log 3/10 = 0.219722; tax + d ≤ e_j·x and tax + e_j·x ≤ d | true | none |
| 3.15(a) | m = 2, k = 1, d = e_j; a monomial p^a·U^(e(m−a)) with a < k | exponent of U ≥ e(m − k + 1) ≥ d | true | none |
| 3.16 | Tax(a, a.twist e, ·), e < 0; Tax(a, a.twist 1, 1) | p^(−e)·p^e = 1; \|1/p\| = p > 1 | true | none |
| 4.17, 4.18 | bands (1.05, 1.9), (2.1, 3.8); a ∈ slit | laps 0 and 1; a = (a − f·a) + f·a with f·a ∈ joint ⊓ ghost(t) | true | none |
| 4.19 | (d) at t.t·n = 5, p^k = 2; (e) at p = 3, k = 1, band (1, 2); the five clauses of the supplier's §5.18(c) with X the room of s, Y that of t, e = e_(j_Y), f = p^k | j = ⌈5/2⌉ = 3, 5 ≤ 6; ν_t = t.t/6, 0.183102·s.t·t.t; g = m_s + j and max(m_s − j, 0); index [lat ∩ lat′ : lock] = [lat′ : p^(m_s)·lat′] | true | none |
| 4.20 | q = 0; the supplier's spring | order min(m, max(0, 1)) = 1; spring of order n is I(X_j^(min(m, max(n, 1)))) | true | none |
| Provenance 1–6 | each against the manuscript at its locator | dr/r², n²ND and the residue (16.5); hμ (after 16.5); tt′p^(−d)·log p·∫ dlog s/s with ∫_I dlog s/s = 1/s.a − 1/s.b (16.7); 2tR_p/a and tℓ/a (16.9); (h − nt)ℓp^(−j) ≥ lnρ (after 3.81) | as the manuscripts say | none |

**Supplier citations of the needs lines.** `additions.json` is empty and the package adds no supplier section and declares no gap; the one statement that belongs elsewhere, 1.4(a), is stated in a section of this roadmap with the sentence saying where it belongs, its owner not being on main. "open head" is the head of the open pull request that adds the roadmap; "board design" is the roadmap's accepted design on the board, the only text of it there is.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, open head | yes | frames; heading read, statement as in round 1 |
| 1.1 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (b) 1/2 ≤ log p ≤ num(p) |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 1.1 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, board design | yes | heading read; statement as in round 1 |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | heading read; statement as in round 1 |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | heading read; statement as in round 1 |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (c) order of scales, (d) moderate and tiny |
| 1.2 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | yes | ind, len, gap, lanes; (a) Mathlib laws, (c) additivity and #Λ, (d) gaps |
| 1.2 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | yes | F, ι, κ, lattices, ι(t)·L ⊆ L, steps (c) |
| 1.2 | RestrictionSpacesOfStationsPartIV §2.6 | yes, open head | yes | O, lat, cut with inclusions |
| 1.2 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | yes | (a)–(c): crates, index q^(k·d·n_K), meet with U^d·O |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | heading read; statement as in round 1 |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.10 | yes, board design | yes | (a)–(b) measures; (c) slim |
| 1.3 | PressureLawsAndTaggedPackets (Conventions) | yes, open head (heading Conventions) | yes | bands 0 < a < b; read in round 1, heading confirmed |
| 1.4 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (b) 1/2 ≤ log p ≤ num(p) |
| 1.4 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | heading read; statement as in round 1 |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | heading read; statement as in round 1 |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a)–(b) relations and laws |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (c) order of scales, (d) moderate and tiny |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.10 | yes, board design | yes | (a)–(b) measures; (c) slim |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.11 | yes, board design | yes | (b) bounds and =ₐ for slim μ, legal f |
| 1.5 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | heading read; statement as in round 1 |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | heading read; statement as in round 1 |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a)–(b) relations and laws |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (c) order of scales, (d) moderate and tiny |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a)–(b) residue field, res, val |
| 1.6 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (b) 1/2 ≤ log p ≤ num(p) |
| 1.6 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | yes | ind, len, gap, lanes; (a) Mathlib laws, (c) additivity and #Λ, (d) gaps |
| 1.6 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | yes | (a)–(c): crates, index q^(k·d·n_K), meet with U^d·O |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | heading read; statement as in round 1 |
| 1.6 | HyperfiniteLengthCategories 4.10 | yes, board design | yes | internal maps are legal ((b)) |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (c) order of scales, (d) moderate and tiny |
| 2.7 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | yes | (a)–(c): crates, index q^(k·d·n_K), meet with U^d·O |
| 2.7 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | yes | cabins, division (order 0 divides every cabin), (a)–(d) |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | heading read; statement as in round 1 |
| 2.8 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 2.8 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | yes | F, ι, κ, lattices, ι(t)·L ⊆ L, steps (c) |
| 2.8 | RestrictionSpacesOfStationsPartIV §4.15 | yes, open head | yes | (a) lanes, (b) entries, (c) masts |
| 2.9 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (b) 1/2 ≤ log p ≤ num(p) |
| 2.9 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 2.9 | RestrictionSpacesOfStationsPartII 1.1 | yes, board design | yes | d, slot cap, live slots, widths |
| 2.9 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | yes | (a)–(c): crates, index q^(k·d·n_K), meet with U^d·O |
| 2.9 | RestrictionSpacesOfStationsPartIV §4.15 | yes, open head | yes | (a) lanes, (b) entries, (c) masts |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | heading read; statement as in round 1 |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (c) order of scales, (d) moderate and tiny |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps with b ≤ 2a, order ⌈nt⌉, μ, ν, the order of stamps |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 3.10 | RestrictionSpacesOfStationsPartII 1.1 | yes, board design | yes | d, slot cap, live slots, widths |
| 3.10 | RestrictionSpacesOfStationsPartII 1.6 | yes, board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.10 | RestrictionSpacesOfStationsPartIV §4.15 | yes, open head | yes | (a) lanes, (b) entries, (c) masts |
| 3.10 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | yes | cabins, division (order 0 divides every cabin), (a)–(d) |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (c) order of scales, (d) moderate and tiny |
| 3.11 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps with b ≤ 2a, order ⌈nt⌉, μ, ν, the order of stamps |
| 3.11 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 3.11 | RestrictionSpacesOfStationsPartII 1.6 | yes, board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.11 | RestrictionSpacesOfStationsPartII 3.10 | yes, board design | yes | coherent, sepBill, ratioBill |
| 3.11 | RestrictionSpacesOfStationsPartIV §3.13 | yes, open head | yes | (c) p^(2m·cl)·sep ⊆ lat, (d) index, (e) gap for K Galois |
| 3.11 | RestrictionSpacesOfStationsPartIV §3.14 | yes, open head | yes | (a) clearing of p^a·U^b, (b) ratio lattice |
| 3.12 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (b) 1/2 ≤ log p ≤ num(p) |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps with b ≤ 2a, order ⌈nt⌉, μ, ν, the order of stamps |
| 3.12 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 3.12 | RestrictionSpacesOfStationsPartII 1.1 | yes, board design | yes | d, slot cap, live slots, widths |
| 3.12 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 3.12 | RestrictionSpacesOfStationsPartII 1.6 | yes, board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.12 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head | yes | (d) diff(p) ≥ 0 moderate at u; (a) as read in round 1 |
| 3.12 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | yes | ind, len, gap, lanes; (a) Mathlib laws, (c) additivity and #Λ, (d) gaps |
| 3.12 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | yes | F, ι, κ, lattices, ι(t)·L ⊆ L, steps (c) |
| 3.12 | RestrictionSpacesOfStationsPartIV §3.13 | yes, open head | yes | (c) p^(2m·cl)·sep ⊆ lat, (d) index, (e) gap for K Galois |
| 3.12 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | yes | cabins, division (order 0 divides every cabin), (a)–(d) |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (c) order of scales, (d) moderate and tiny |
| 3.13 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (b) 1/2 ≤ log p ≤ num(p) |
| 3.13 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 3.13 | RestrictionSpacesOfStationsPartII 1.1 | yes, board design | yes | d, slot cap, live slots, widths |
| 3.13 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 3.13 | RestrictionSpacesOfStationsPartII 1.6 | yes, board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.13 | RestrictionSpacesOfStationsPartII 3.10 | yes, board design | yes | coherent, sepBill, ratioBill |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head | yes | (d) diff(p) ≥ 0 moderate at u; (a) as read in round 1 |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head | yes | (d) the two toll bounds, for every slot and internal prime |
| 3.13 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | yes | ind, len, gap, lanes; (a) Mathlib laws, (c) additivity and #Λ, (d) gaps |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes, board design | yes | internal maps are legal ((b)) |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (c) order of scales, (d) moderate and tiny |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.4 | yes, board design | yes | (b) mid |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a)–(b) residue field, res, val |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 3.14 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (b) 1/2 ≤ log p ≤ num(p) |
| 3.14 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 3.14 | RestrictionSpacesOfStationsPartII 1.1 | yes, board design | yes | d, slot cap, live slots, widths |
| 3.14 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 3.14 | RestrictionSpacesOfStationsPartII 1.6 | yes, board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.14 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head | yes | (d) diff(p) ≥ 0 moderate at u; (a) as read in round 1 |
| 3.14 | RestrictionSpacesOfStationsPartIV §3.14 | yes, open head | yes | (a) clearing of p^a·U^b, (b) ratio lattice |
| 3.14 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | yes | cabins, division (order 0 divides every cabin), (a)–(d) |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a)–(b) relations and laws |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (c) order of scales, (d) moderate and tiny |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 3.15 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.2 | yes, open head | yes | (b) counts multiplicative, (c) powers in two-element ideals |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.3 | yes, open head | yes | (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n); (e) counts for K Galois |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | yes | clean elements, I(x), (c)–(d) |
| 3.15 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | yes | (a)–(c): crates, index q^(k·d·n_K), meet with U^d·O |
| 3.15 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | yes | cabins, division (order 0 divides every cabin), (a)–(d) |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 3.16 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 3.16 | RestrictionSpacesOfStationsPartII 1.6 | yes, board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | yes, board design | yes | printings with permit; heading and opening read |
| 3.16 | RestrictionSpacesOfStationsPartII 3.10 | yes, board design | yes | coherent, sepBill, ratioBill |
| 3.16 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head | yes | (d) diff(p) ≥ 0 moderate at u; (a) as read in round 1 |
| 3.16 | RestrictionSpacesOfStationsPartIV §4.17 | yes, open head | yes | realisations and portrait maps, (a)–(e); headed Letters |
| 3.16 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | heading read; statement as in round 1 |
| 4.17 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps with b ≤ 2a, order ⌈nt⌉, μ, ν, the order of stamps |
| 4.17 | RestrictionSpacesOfStationsPartII 2.7 | yes, board design | yes | printings with permit; heading and opening read |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.6 | yes, open head | yes | O, lat, cut with inclusions |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.7 | yes, open head | yes | forks, focus, (b), (c) distinct shifts fork |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.8 | yes, open head | yes | (a) the three clauses on the focus |
| 4.17 | RestrictionSpacesOfStationsPartIV §5.18 | yes, open head | yes | lock, slit, (a), (b), five clauses of (c) |
| 4.18 | RestrictionSpacesOfStationsPartIV §1.2 | yes, open head | yes | (b) counts multiplicative, (c) powers in two-element ideals |
| 4.18 | RestrictionSpacesOfStationsPartIV §1.3 | yes, open head | yes | (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n); (e) counts for K Galois |
| 4.18 | RestrictionSpacesOfStationsPartIV §2.7 | yes, open head | yes | forks, focus, (b), (c) distinct shifts fork |
| 4.18 | RestrictionSpacesOfStationsPartIV §2.8 | yes, open head | yes | (a) the three clauses on the focus |
| 4.18 | RestrictionSpacesOfStationsPartIV §5.18 | yes, open head | yes | lock, slit, (a), (b), five clauses of (c) |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 4.19 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (b) 1/2 ≤ log p ≤ num(p) |
| 4.19 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) settings: scales, bar, n > 0, T⁴ ≺ n, the set primes; (d) area |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | yes, board design | yes | d, slot cap, live slots, widths |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | yes, board design | yes | printings with permit; heading and opening read |
| 4.19 | RestrictionSpacesOfStationsPartIV §1.3 | yes, open head | yes | (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n); (e) counts for K Galois |
| 4.19 | RestrictionSpacesOfStationsPartIV §5.18 | yes, open head | yes | lock, slit, (a), (b), five clauses of (c) |
| 4.19 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | (a)–(b) relations and laws |
| 4.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a)–(b) residue field, res, val |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms at (v, J), shifts j ≤ J, e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI with fine |
| 4.20 | RestrictionSpacesOfStationsPartII 1.2 | yes, board design | yes | fare, load, OK, OkLocal, diff, step with (d) |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | yes, board design | yes | modes, twist, flag, valid; notch order min(ord, max(i, 1)) |
| 4.20 | RestrictionSpacesOfStationsPartII 4.18 | yes, board design | yes | tensor units, UniversalOrder, HasOrder, spin |
| 4.20 | RestrictionSpacesOfStationsPartIV §5.21 | yes, open head | yes | trim, whirl, springs, (a)–(c) |

PressureLawsAndTaggedPacketsPartIV §3.7 is cited in prose only (1.1, Boundaries), as the place whose route uses meshes, panes and scanners without stating them; not on a needs line.

**The dependency check** (output): `depcheck: 147 roadmaps, 750 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. The eight suppliers are earlier in the merge order than this roadmap (line 625); RestrictionSpacesOfStationsPartVI (line 626) and the InterpolationAtRetainedPlaces parts appear as consumers only.

**The section check** (output, with "pull request" written for the number sign):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3); RestrictionSpacesOfStations (pull request 9131 at 6d21986); RestrictionSpacesOfStationsPartIV (pull request 9137 at e5203eb); RestrictionSpacesOfStationsPartIII (pull request 9112 at cd41dea)
    sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Ownership.** RestrictionSpacesOfStationsPartIV §0.23 states lattice modes, tensor units and universal orders for a number field and says they belong in RestrictionSpacesOfStationsPartII; this roadmap cites RestrictionSpacesOfStationsPartII 1.6 and 4.18, whose design has the same definitions and their internal forms (modes at a station, HasOrder, spin), which are what 3.10–3.16 and 4.20 use: one notion, cited at the owner of the internal form. The one-module calculus of lengths is RestrictionSpacesOfStationsPartIV §1.1, cited in 1.6 and under Boundaries; 0.22 is the weighted sum over a family, stated nowhere else. Policy: no pull-request number, process word, machine path, gap or "must provide" in the README or the Lean file; the pull request changes only this package's folder.

**Consumers.** RestrictionSpacesOfStationsPartVI's design cites this roadmap by section; the five InterpolationAtRetainedPlaces packages on the board cite it in their filed texts.

Filed text: 27 sections compared (Scope, statuses, owned elsewhere, Conventions, §§1–21, why it matters, known sources) of board issue 41564; departures: none. The round-1 repair touched needs lines and the Summary only; every filed clause of §§1–20 stands under the minor id of its number with its status, §21 is the Provenance, and the end goal of "Why it matters" is the Summary's first paragraph.

## Beyond the filed text

0.22 and 0.23 (Layer 0), the Checks, the Lean file, and the supplier sections that the needs lines name where the filed needs lines leave them to the filed Conventions; all reviewed above.

## Not verifiable

- The declaration names of the library files other than `R/Engine/Volume.lean` that the Locators lines cite, and so the status "proved in the collection's Lean development" for the sections other than 0.22 and 1.6: one file of OAI26lib is held as text. That file has no `sorry`, axiom or `native_decide`; nothing was built.
- The statements of RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII as they will stand once packaged: only their accepted designs exist. The 65 citations were checked against those.
- No Lean was run in this pass; the truth of the three theorems rests on the computations above and on the pinned lemmas opened.

## Source issues

- none

## For the human reviewers

- Three suppliers (RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII) exist only as designs on the board; this README cites them 65 times on needs lines, in a form no tool reads until they are opened (C02).
- **Licence.** The three sources are machine-written, unrefereed texts of the repository openai/math at commit 25d68c0, recorded in `sources.toml` as Apache-2.0; the README restates the library's definitions under its own names and cites declaration names.
- **Not tested.** OAI26lib carries 22 of 29 locator lines; only `R/Engine/Volume.lean` is held, so wording and declaration names of the other files were not compared. By the Locators, Layer 3 draws on the folder Dock and, outside it, only on Lens/Match and Algebra/Order/MultiplicationBounds.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "637346767c643ef6823229f7dcffaaa37987abbd", "job": "RT-RestrictionSpacesOfStationsPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
