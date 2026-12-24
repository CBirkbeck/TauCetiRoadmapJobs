<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44518#issuecomment-8023192618 -->
Red team round 1 pass b (claude) of 9f2220f

Verdict: accepted

**Source independence:** 15 passages compared with 3 sources (8 README descriptions of the manuscript against OAI26RHE pp. 251–253, the definitions of interior triples, Prepared, Funded and compatibility and two docstrings of `Suggested.lean` against the library's docstrings and declarations, the Cramer step against Tre17 p. 93), none shared beyond a definition of a dozen words; largest share OAI26lib, 153 of 164 locators; contents compared with OAI26lib (its files and import order): sections one to one with its files in the order its dependencies force, layers and general forms independent.

**Research link:** The triform, tiles and folios are the ternary step of the gate calculus in the OpenAI Math Release preprint on the Riemann hypothesis for elliptic curves over ℚ (OpenAI, 2026; Lemma 3.122, Definitions 3.123–3.124), whose formal assemblies the README's Summary names as the end goals; rests on the README and on OAI26RHE pp. 251–253.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the OpenAI collection (openai/math, read at commit 25d68c0), which carries all four headlines (tri.sign, decompose, Compatible.close, Game.folio); neither source is refereed. Field: mathematics. No author matches the pull request's. Lowest rung far above the pinned libraries (stages are in neither).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; two small corrections and one format note, none blocking. No finding (P1 or P2) survived verification: every statement of the README was recomputed on the instances listed in the table below, every route's budget and size arithmetic was redone, every supplier section was opened at its current head, and the seven restated files of the formal library were read against the eight sections.

## C01 — Theorem 5.2 of [Tre17] is stated on printed page 92, not 93

The route of 3.6(b) (line 267), the reference entry for [Tre17] (line 422) and the `locator` of the manifest entry `Tre17` give "Chapter 3, Theorem 5.2 and Corollary 5.3 (p. 93)". In the cited version the statement of Theorem 5.2 (the cofactor formula for the inverse) is at the foot of the page whose running head reads "92  3. Determinants" (Tre17 line 4788, under the file's 102nd page); its proof and Corollary 5.3 (Cramer's rule) are on p. 93 (Tre17 lines 4792–4819), and §5.2 runs over pp. 93–94 as cited. A reader who opens p. 93 finds the proof and the corollary but not the statement of the theorem. Write "Theorem 5.2 (p. 92) and Corollary 5.3 (p. 93)" in the three places.

## C02 — The sentence on the manuscript in the Locators of 2.4 describes its first-axis step inaccurately

Line 200 says that the manuscript "separates each slot from the other two by slopes of opposite signs and octaves on one axis". In the paragraph "Three slots" (OAI26RHE lines 12898–12905, printed p. 252) the manuscript uses two axes for each distinguished slot: on the first it gives the *other two* slots slopes of strictly opposite signs to each other and records their octaves, with a unit bin for the distinguished slot; on the second it gives the distinguished slot a strictly negative slope on a line from one vertex. So the opposite signs are between the two slots that span the opposite side, and the separation of the third slot from them takes a second axis. No statement of the roadmap depends on the sentence (the filed text makes no comparison in this section). A wording that is true to the source: "On the first of two axes the manuscript gives two slots slopes of strictly opposite signs and records their octaves, with a unit bin for the third; the library's fence rows instead bound the third slot against a shelf below the other two on one axis."

## N01 — Other roadmaps are named by a possessive shorthand outside the needs lines

In the Conventions (lines 31 and 34) and in the Downstream consumers (line 358) sections of other parts are written "its 2.3", "its 1.5(f) and 2.7(e)", "its 1.1–1.3", "its 3.8". The needs lines and the Dependencies paragraphs all carry the full name and a section sign, so no edge is affected; `PressureLawsAndTaggedPacketsPartIX §3.8` and the like would make these readable out of context.

## The pass

Statements of `Suggested.lean` (7 declarations; no `variable`, no instance context; all binders explicit) and of the README (8 sections, 32 clauses), with the instances computed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `Interior` (1.1(a)) | (1/3,1/3,1/3); (0.95,0.05,0); (0.96,0.04,0); (0.5,0.5,0.1) | in; in; out (0.96 > 0.95); out (sum 1.1) | Lean body equals the README | none |
| `gap`, `radius`, `accuracy` (2.3(a)) | ρ = 32 | e^(−8192); e^(3.2·10⁸); e^(−3.2·10¹⁰); ε ≤ γ ≤ 1; 8e^(8192) ≤ Θ so 3e^(256ρ)+4 ≤ 7e^(256ρ) ≤ Θ | agree with README | none |
| mesh counts (2.3(a)) | ρ = 32 | coarse 6e^(16384) ≤ e^(19200); fine 6e^(1.01·10⁹ρ), out 48e^(1.01·10⁹ρ), both ≤ e^(10¹⁰ρ) | true | none |
| `labelDet` (2.5(a)) | ((1,0,0),(0,1,0)); swapped; s constant; expansion against det of rows (1,1,1), s, t | 1; −1; 0; the six monomials agree | true | none |
| `Compatible`, `Compatible.close` (3.6(a),(b)) | s=(1,0,0), t=(0,1,0), u=(0.5,0.3,0.2), v=(0.4,0.4,0.2); general bound; ρ = 32 | ζ=(0.1,−0.1,0), σ′=0.1, τ=−0.1, ζ₀Δ=0.1, ζ₁Δ=−0.1; abs ζ₀ ≤ 2·8ε·6Θ/γ² = 96εΘ/γ²; log(192εΘ) ≈ 5.26 − 3.168·10¹⁰ ≤ −32 − 16384 | true as typed; hypotheses and constants equal the README's; only Σ = 1 of interiority is used | none |
| 1.1(b) shift, slots, difference, rate | shift₁(a,b,c) = (b,c,a); X = Y in the difference formula | the three selects are permuted; 0 = tri(0,·,·)+tri(·,0,·)+tri(·,·,0) | true | none |
| 1.1(c) grading and ink | Ge, Le, Mark off the spindle, tracks with M = ℕ × ℝ; hue with P = V = h, Q = A | product law twice gives B(d₀+(d₁+d₂)); form property needs P·Q ⊆ V, which holds in each instance | true; the supplier states each instance law | none |
| 1.1(d) signs | x = 1; x with x² = 1 | x³ = x, each select is sel(x,1) = s_p(x); s_p(x) − 3s_p(x) = −2s_p(x); at x = 1 both sides 0 | true | none |
| 1.1(e), (g) exclusion and shape | rates (0.96,0.02,0.02)r_p; c = 0.9 and corner knife; κ = (0.5,0.1), c = 0.7; c ≥ 1 | 0.96 > 0.91 and 0.02 < 0.89 give 0; 0.9 fails t+η < c; 0.6 < 0.7 and 0.3 < 0.4; at c ≥ 1 exclusion is vacuous (d₀ > r_p impossible) | true; (e) is (g) at c = 0.95 | none |
| 1.1(f) | J empty; J = J′ one point | 0 = tri(0,0,X₂) = 0; identity | true | none |
| 1.1 Check on the product term | tri without s_p at (1,1,1) | 1 − 3s_p(1) = 1, of rate 0 ≠ r_p | the Check separates the two definitions | none |
| 1.2(a) laws | keep with ε < ε′; flip; clip with a < b; transport with m = ±l | a−ε′ < a−ε and a+ε < a+ε′; clauses exchange; b−ε ≤ b and −(b+ε) < −(a+ε); Mark(m,·) is safe for l | true | none |
| 1.2(b) meshes | (1,1); (0.4,1); N without +1 | N=2, labels −2..1, λ₂=2 ∈ (1,3]; N=4, eight labels ≤ 15, λ₄=1.6; N=1 gives λ₁ = H | true; the Check excludes the wrong N | none |
| 1.2(c) binning | ticks kδ on [−N,N), s = s′ = −H | t₋N < −H and H < t_N; 2N ≤ e^g; size 65g | matches the supplier's bins clause | none |
| 1.2(d) cover | rate r > 0 | λ₋N·r < −Hr gives x; Hr < λ_N·r gives 0 | true | none |
| 2.3(c) transport | Matches(f,x,y); word over j ≠ i | s_p y = f(s_p x); act(u) commutes with high and box on axis i | true | none |
| 2.3(d) preparation | budgets at ρ ≥ 32 | 42 ≤ 63 ≤ e⁸; 5·10⁴ρ ≤ 10⁵ρ−8; 2e^(−256ρ) ≤ e^(−128ρ); 32000ρ+1 ≤ 10⁵ρ; 900ρ+2 ≤ 1000ρ; e^(600ρ) ≤ e^(890ρ); 2ρ+2 ≤ 3ρ−8 for ρ ≥ 10 | Get(2ρ) follows | none |
| 2.4(b) separation | a=b=1, λ=−1, μ=0.5; a=b=0; counts at ρ=32 | u = true, shelves sum 0.5−2γ ≥ −2γ, other orientation −0.5−2γ; Spec trivial; 2e^(38400) ≤ e^(64000), e^(64000+9.6·10¹¹) ≤ e^(3.2·10¹²); 3 ≤ e^(997q); e^(2000ρ) ≤ e^(2q−1) | Get(q) follows | none |
| 2.5(b) second direction | γ=1/2, s=(1,0,0); γ=1, s=(1,2,0); γ=1, s=(2,1,0); j=0 for s=(2,1,0); γ=−1, s=0 | j=0, Δ=t₁−t₂ ≥ 1/2; j=1, Δ ≥ 2; j=2, Δ ≤ −2; Δ vanishes at (2x,x,0); Δ = 0 < 1 | true for every γ > 0; both negative controls hold | none |
| 2.5(c), (d) | budgets | ρ+3 ≤ 2ρ; e^(10¹¹ρ) ≤ e^(10¹⁸ρ−ρ−3); sizes 10¹⁷ρ, 10²⁴ρ ≤ 10²⁵ρ; raw length 2+2, cut length 6 | Get(ρ+1) follows | none |
| 3.6(c), (d) | v·s < λ−4ε; v·s > λ+4ε; cover | v·s+2ε < λ: both cuts kill; λ+ε < v·s−2ε: both fix; −8Θ ≤ −3Θ−2ε | true | none |
| 3.7(b), (c) | v_j = 0; v_j > 0; shares (1/3,1/3,1/3), (0.95,0.05,0) | σ_j ≤ e^(−ρ) so Z_j is the tile's signal and m_j = 0, T(0,0) = A; q = (i_j, v_j r_p) is a point with r_q/r_p = v_j | true | none |
| 3.8(a)–(d) | characteristic 0, 3, 2; constants 0, 1, 2 | page count e^(2.2·10¹¹ρ) ≤ e^(10¹²ρ); char 3: (−2)⁻¹ = 1; char 2: only sign is 1, s_p(1) = 0 and (−2)⁻¹ = 0, both sides 0; 2 is a sign iff 3 = 0 | (d) true over every field; (c) is its case | none |

Lean against README: the seven elaborated types were compared with 1.1(a), 2.3(a), 2.5(a) and 3.6(a)–(b); none lost a binder, and the generality is the README's (output labels any reals, as in the label form of 3.6(b)).

## Headline theorems and padding

The README's four headlines are the identity on signs (1.1(d)), the decomposition into tiles (2.5(d)), the closeness of compatible shares (3.6(b)) and the reference folio (3.8(c)–(d)). The third is stated (`Compatible.close`) with the five definitions its statement uses; it is not a one-tactic consequence of the library (the pinned Mathlib has `Matrix.adjugate_mul`, `Matrix.adjugate_fin_two`, `Matrix.det_fin_two` and `Matrix.cramer`, and no statement about these triples). The other three need stages, watches, games and cut words, which neither pinned library has, and the module docstring names each with its missing carriers. Nothing in the file is padding.

## Dependency and section checks

Direction check, output: `depcheck: 110 roadmaps, 503 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at 89e6608); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead)` and `sections: 0 finding(s) against 14af52f3e018`.

## Supplier citations of the sections

Read at the heads named by the section check (Part V at 89e6608, Part VI at 513bead).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages (d); ports, Ge, Le, rates, positive, points, Mark, hues (e) |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches (a), for 1.1(f) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | (b): A is All and an ideal |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (a) products of Ge, Le; (b) at most one rate; (d) s_p(1) = 0; (e) marker products |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | linear maps, Hardy ports, form property, location of an input with 0 ≤ a ≤ r, (f) seven axes |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks, each All, with the product law |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | (b) form of rate r_p, (c) regimes, (d) unit, for every knife; (e) seven axes |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | Slope, Mark |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | live games, Get |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) safety and the two cut laws at a rate |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (b) monotone slopes and cuts at a point; (c) boxes; (d) matched box gives slopes |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (d) bins: b − a ≤ e^g, size 65g, the two slope hypotheses |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | lines, Mark |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (b) compact clause with e^(32g); (c) bind, both, batch |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | markers |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (d) two takes give a matched box |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) sizes; (b) one cut, size 32g; (c) scatter, size 32g, slope e^(−32g) |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) words over another axis keep Mark and commute with high and box |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, rules of Get |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (a) forks of meet and away; (b) passage along forks |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (c) scatter on other(turn(l, u)) |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | words, length, over an axis, reads chain |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | rules of Get |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) safety for compatible lines |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (c) box of an element of rate r ≥ 0, a ≤ b |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size a gives size b ≥ a |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) rates kept, slopes kept on other axes, chain |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, Mark, rates |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (a) values of a watch positive and rooted |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) the two cut laws |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (b) slope at a slice of rate r ≥ 0 for a rooted element |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) commuting with boxes on another axis |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like with (a); tracks, T(0,0) = A |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) words are linear and keep All ports |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, "lies on" |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, Get |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | (b) an ideal port is scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) s_p(1) = 0 |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like, tracks scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size 0 gives size ρ |

Citations outside the needs lines: PressureLawsAndTaggedPacketsPartV §4.8(b) (focus modes admit O_K[1/2]) and PressureLawsAndTaggedPacketsPartVI §2.8(b) exist and say what the Boundaries say; DispersiveHarmonicAnalysis §2.2 (on main) is the section on bilinear Fourier multipliers; RankAndOrderOfVanishing §4.1 (open) defines P(σ); PressureLawsAndTaggedPacketsPartIX (open, and on the board) has 1.1–1.3 with the correction theorem and 3.8 the token lemma, and its supplier list for this roadmap names only clauses that exist here.

## Verified sound

- Declarations read: 7 of 7 in `Suggested.lean` (6 definitions with real bodies, 1 theorem with `sorry`); no `set_option`, no `lemma`, no sorry'd data, imports are two Mathlib modules that exist at the pin.
- Targets read: 8 sections, 32 clauses, every route line; every inequality of a route recomputed (table above).
- Locators verified: 4 of 4 in OAI26RHE (Lemma 3.122, p. 251; Definition 3.123 and the paragraph after it, p. 252; "Three slots", pp. 252–253; Definition 3.124 and its claim, p. 253; printed numbers read from the running heads); 3 in Tre17 (one page off, C01); the 153 declaration names of the seven files of OAI26lib, each found in its file, and each restated statement compared with the library's (constants 0.95, (0.9, 0.01), 32, 256, 10⁷, 10⁹, 65g, 10⁶q, 10²⁵ρ, 4ε, e^(−ρ), `CharZero` on the folio theorem).
- Checks tested: 25 Checks and 3 witnesses of the Conventions, all true; none vacuous (each names the wrong variant it excludes).
- Sibling citations checked: 42 rows of needs lines and 6 citations outside them.
- Pinned declarations: `Fintype.sum_prod_type`, `Matrix.adjugate_mul` (adjugate A * A = A.det • 1), `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`, `dotProduct` (root namespace, with `⬝ᵥ`), `Real.exp`, found in the pinned Mathlib; the pinned Tau Ceti has no stage, watch or game of this calculus.
- Ownership: the triform, slope bins, tiles, patches and folios are stated in no roadmap on main, open pull request or board package other than this one; the other parts of the family only consume them. Regular maps, which the filed text lists under Part VI, are stated in no other part at its head and are defined here in 1.1(a).
- Supplier additions: none made; no gap anywhere in the text.
- Beyond the filed text (board issue 40984, whose five preamble paragraphs were compared as well) and checked as the rest: 1.1(g), 2.5(b) for every γ > 0, the label form of 3.6(a)–(b), 3.8(d), the Checks, [Tre17].

Filed text: 8 sections compared; departures: none

## Not verifiable

- The formal library was read as text, not built: that its declarations have closed terms (the status of 3.8(c)) is what the file shows (`theorem Game.folio [CharZero K]` with a complete term), not a check by Lean.
- PressureLawsAndTaggedPacketsPartVII is an accepted design on the board, not yet a package: its 1.1(a) (the tie) and 2.7 (the power lemma at 2) exist there under those ids, which may change before it is packaged. Both citations are in the Boundaries only.
- PressureLawsAndTaggedPacketsPartX, ActivationOfProjectedProductsPartIV and ObstructionToMixing are filed targets on the board without a README: the sentences of "Words with other meanings" about their tiles, Funded, stencils, fences and folios were checked against the filed texts only.
- The docstring search of the library near-matches failed on the service's side; duplication was checked by grepping the pinned Mathlib for the objects instead.

## Copyright, licences and scope

Arrangement: the eight sections correspond to the seven files of the formal library (Triform, Binning, Preparation, Separation, Triangle, Simplex, and Patch for 3.7 and 3.8), which the filed text prescribes section by section. The order from 2.3 on is forced by the needs lines (2.4 needs 2.3; 2.5 needs 2.4; 3.6 needs 2.5; 3.7 needs 3.6; 3.8 needs 3.7), which are the library's import chain; 1.1 and 1.2 are independent. The three layers and the general forms (1.1(g), 2.5(b), 3.6(b) on labels, 3.8(d)) are the roadmap's own. The manuscript's order (Lemma 3.122, selectors, two slots, three slots, patches, ratios) is not followed. No finding; the fact is given to the human reviewers below.

Source independence: 15 passages compared with 3 sources (8 README descriptions of the manuscript against OAI26RHE pp. 251–253, the definitions of interior triples, Prepared, Funded and compatibility and two docstrings of `Suggested.lean` against the library's docstrings and declarations, the Cramer step against Tre17 p. 93), none shared beyond a definition of a dozen words; largest share OAI26lib, 153 of 164 locators; contents compared with OAI26lib (its files and import order): sections one to one with its files in the order its dependencies force, layers and general forms independent.

Research link: The triform, tiles and folios are the ternary step of the gate calculus in the OpenAI Math Release preprint on the Riemann hypothesis for elliptic curves over ℚ (OpenAI, 2026; Lemma 3.122, Definitions 3.123–3.124), whose formal assemblies the README's Summary names as the end goals; rests on the README and on OAI26RHE pp. 251–253.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the OpenAI collection (openai/math, read at commit 25d68c0), which carries all four headlines (tri.sign, decompose, Compatible.close, Game.folio); neither source is refereed. Field: mathematics. No author matches the pull request's. Lowest rung far above the pinned libraries (stages are in neither).

## Source issues

- none

## For the human reviewers

- Licence: `Interior`, `Compatible` and `Compatible.close` of `Suggested.lean` bear the names of declarations in openai/math, `lean/OAI/NumberTheory/RankCircuits/Sharp/Gate/Triform.lean` and `Simplex.lean` (Apache-2.0 per the filed text); statements are restated on label triples, binders differ.
- Arrangement: the eight sections match the seven library files one to one, as the filed text prescribes; the order is the dependency chain (see the section on copyright).
- Scope: 1.1(g), 2.5(b) for every γ > 0 and 3.8(d) over every field are generalisations the library does not state; the README proves each by the library's route. The Summary states the folio headline in the form of 3.8(d).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9f2220fd96a928f6abaa139d98becb9a9c485ec7", "job": "RT-PressureLawsAndTaggedPacketsPartVIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
