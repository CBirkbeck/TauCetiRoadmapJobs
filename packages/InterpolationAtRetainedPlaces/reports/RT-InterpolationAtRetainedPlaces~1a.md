<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46553#issuecomment-8098744801 -->
Red team round 1 pass a (claude) of a8b687f

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 sources (13 of OAI26TSF, 1 of OAI26BSD, the docstrings and statements of 8 library files), none shared; largest share OAI26lib, named on all 22 Locators lines, against 13 locators into OAI26TSF and 5 into OAI26BSD; contents compared with the file list of OAI26lib: 13 sections correspond to one file each and 9 gather several, the six layers cut across its folders, and the order is the one the *Needs:* lines force: independent.

**Research link:** the sections are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) and of the supply of its Theorem 8.19, which OpenAI's 2026 manuscripts on the zeros and rank of elliptic L-functions and on Tate–Shafarevich groups apply; this rests on the README's Summary and Boundaries and on the manuscripts at those locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, commit 25d68c0, 28 files opened: every compared statement is a declaration there). Field: number theory, passes. No refereed source carries a headline; the sources' author matches no name of the pull request.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Clauses (b), (c) and (d) of 6.20 rest on SimultaneousArithmeticRealization §§2.8, 3.12, 3.13 and 3.15, and that roadmap has no text this roadmap may consume

   An implementer of 6.20 cannot open the stages, demands, scripts, casts, Meets, Direct and extra(x) that the three clauses are stated in, and nobody can check that the cited sections state them with the hypotheses used. SimultaneousArithmeticRealization is not on main (neither under `TauCetiRoadmap/` nor under `Completed/`), is not among the open roadmap pull requests, and is not a line of `merge-order/ORDER.txt`: the order has SimultaneousArithmeticRealizationPartII to PartV (lines 624 and 633 to 635) and no base roadmap. On the board, `packages/SimultaneousArithmeticRealization/` holds a filed text, a triage and two design reviews that both asked for changes; it holds no design and no README. The filed text of this roadmap cites them as §§8, 12, 13 and 15 of that roadmap (board issue 41808, §20), so the ids 2.8, 3.12, 3.13 and 3.15 are a layout that no accepted text carries. The citation is made in the Layer 6 Dependencies (line 772), in the supplier contracts (lines 874 to 876) and in the statement and route of 6.20 (lines 721 to 731); on the *Needs:* line of 6.20 (line 733) it is written as a pointer to the Dependencies, without section ids, so the section check passes without having resolved it. The same holds, in prose only, for §§3.15(e), 4.16 and 4.17 in the Boundaries.

   The package cannot settle this alone, and I see two ways. Either the board gives SimultaneousArithmeticRealization an accepted text and a line in the merge order before this roadmap, after which the four ids are checked against that text and written on the *Needs:* line of 6.20 with their section signs; or 6.20(b)–(d), with the definitions of lines and broad scripts, move to the first part of the family that comes after SimultaneousArithmeticRealization in the order, and this roadmap keeps 6.20(a), RichAt and Rich, which need SimultaneousFeasibilityOfPrices alone (6.21 uses only Rich from 6.20). The second way departs from the filed text (board issue 41808, §20(b)–(d)), so it is a decision for a person, and it is listed below for the human reviewers. Clause (a) and the Lean statement `finite_setOf_codeVolume_le` are not affected: I checked them on the instance of the Check (masses 1/2 and 1/3, eight codes of volume at most 1).

**Summary.** One finding: three clauses of 6.20 rest on four sections of a roadmap that has no text anywhere the merge order allows. Everything else that I could compute or open holds: the 22 sections agree with the filed text, with the supplier sections at their heads, with the formal library at the cited commit and with the manuscripts at the cited pages. Four small corrections and three format notes follow; none of them blocks.

## C01 — Three Needs lines omit sections that their statements use

2.8 is stated "under the flow laws" for a flow F and cites neither PressureLawsAndTaggedPackets §1.7 nor §1.8 (line 288). 3.12(c) and 3.12(d) assume Grading, and the *Needs:* line of 3.12 (line 422) has no PressureLawsAndTaggedPackets §2.3. The statement of 5.19 takes a kit and a stamp with its order m_s(n), and its *Needs:* line (line 661) has neither RestrictionSpacesOfStations §1.4 nor §1.6. Each of these is reached through an earlier section, so no edge of the merge order is lost; a reader of the one line does not see what the statement rests on. Add the three citations to the lines and to the Dependencies paragraphs of Layers 2, 3 and 5.

## C02 — The Lean file calls its three statements headline theorems, and they are auxiliary counting facts

The Summary names four headline theorems (the ceiling, the spin, the discount, the dial), and the module docstring rightly lists all four as not statable. What the file states, and its docstring calls "the roadmap's headline theorems that are statable", is 2.7(b), 2.11(a) and 6.20(a): statements about injective maps into ℤ^I, two integers, and colourings of Fin n, which mention none of the roadmap's objects. `log_card_le_mul_add_two` is `log_card_le_mul_log_side` at x + 1 with log side(x + 1) ≤ x + 2, as the README's own route says. The docstring would say "statements of the roadmap that are statable at the pins"; and the second bound would leave the file (the README keeps it as 2.7(b)), or the file would state nothing and say why. All three statements are true as typed: I checked I empty (0 ≤ 0), m > 0 with Lean's floor division, x < 0 (the empty set of codes) and C empty.

## C03 — In 5.19 and 5.22 the letters P, F and v do not mean what the layer's standing sentence fixes

Layer 5 opens with "fix a prism P at (v, J) … with F, ι, κ and O" (line 555). In 5.19 (line 649) P is a setup over K, and the prisms are the P_v of the atlas, one for each embedding, so no single prism is fixed there. In 5.22 (line 675) F is a number field, G a setup over it and v an embedding of F, while P is still the layer's prism of K with its own embedding. The statement of 5.22 is right in this generality (the library's price has the prism over K and the setup over an unrelated field F; only the prime is shared), but a reader has to work that out. Say in 5.19 that P is the setup and the prisms are those of the atlas, and in 5.22 that F, G and v are the setup's and that the prism is any prism at the same prime; or rename.

## C04 — The list of homonyms misses the shards of SimultaneousArithmeticRealizationPartII

The Conventions list the words that other roadmaps use for other objects (line 51). SimultaneousArithmeticRealizationPartII, which 2.5 and 2.6 cite, calls a finite nonempty set of repetitions a shard (its §2.3); the shard of a load in 2.6(d) is a packet. Add it to the list.

## N01 — Notation of the hyperfinite suppliers is used without a pointer

ℝˢ, ★, res, val, ≼, R_G and "moderate" appear in 4.15, 6.21 and the Classification of 4.15 without the Conventions saying that they are those of HyperfiniteLengthCategories and its Part II. One line in the Conventions would do.

## N02 — One library name is given the wrong library

`Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` (lines 258, 263, 818) is used in Mathlib (`Mathlib/Data/Int/Basic.lean`) and declared in Lean's core library, not in Mathlib. Write "Lean core".

## N03 — A suggested extra Check for 2.9

The ceiling has no Check with all three terms nonzero. One that could fail: one stamp ((1, 2), t = 1), n = 2, b = 1, w = 2, o = 1 gives max(0, 2 − 2·log 2) ≈ 0.613706 and slush(2, 1, 1, 2, 1) = 1 + 100·log 13 ≈ 257.494936, so the bound is ≈ 258.108642·C.

## The pass: declarations and targets

Suggested.lean, six declarations, each read against its README statement and its elaborated type; no section variables are in scope, so nothing can be lost.

| declaration | context | README | instances tried, values | result |
| --- | --- | --- | --- | --- |
| `side` | none | 2.7 | side(0) = 1, side(1) = 3, side(2) = 8, side(2.5) = 13, side(−10) = 1 | agrees |
| `log_card_le_mul_log_side` | `[Fintype I] [Fintype α] [Nonempty α]` | 2.7(b), first bound | I empty: α has one point, 0 ≤ 0; α = X(1)², x = 1: log 9 = 2·log 3 ≈ 2.197225 (equality) | true, same generality |
| `log_card_le_mul_add_two` | the same, `0 ≤ x` | 2.7(b), second bound | x = 0, I one point, values {−1, 0, 1}: log 3 ≈ 1.0986 ≤ 2; without x ≥ 0, x = −10 and one value 0 gives 0 ≤ −8, false, so the hypothesis is needed | true |
| `chunk` | none | 2.11(a) | m = 3, b = 2: modulus side(2 − log 3) = 3; m = 0: quotient 0 | agrees |
| `eq_of_chunk_eq_of_modEq` | `0 < m` | 2.11(a) | (7, 1): chunks 2 ≠ 0; (10, 1): chunks equal, distance 9 > e² ≈ 7.389, so the distance hypothesis is needed; negative i with floor division: −2 and 1 at m = 3 have chunks −1 ≡ 2 and 0 | true |
| `finite_setOf_codeVolume_le` | `[Finite C]`, positive masses | 6.20(a) | masses 1/2, 1/3, x = 1: 1 + 2 + 4 + 1 = 8 codes; a mass 0 gives infinitely many; x < 0: none | true; grids have finitely many colours (SimultaneousFeasibilityOfPrices §1.1(a)) |

README targets, 22 sections. "Library" means that I opened the named file of the formal library at the cited commit and compared hypotheses and conclusion.

| statement | instances tried and values | result | change |
| --- | --- | --- | --- |
| Conventions, witness | band (1, 2), t = 1/2: ℓ = 0.693147, μ_b = 1/2, fine length 0.346574, m_s(3) = 2 | holds | none |
| 1.1 | nowhere-true predicate fails vanish and zero; A = 0; Carries and Vanish quantify over all maps out of the value type (supplier §§1.5, 1.9), so pulls are marks | holds | none |
| 1.2 | (1/2, 1/3) cleared by 6 to (3, 2) and by 12 to (6, 4); d = 0 would trivialise Pass; library Shade | holds | none |
| 1.3 | orders ⌈5·0.3⌉ = 2 ≥ ⌈5·0.2⌉ = 1, ⌈0.9⌉ = ⌈0.6⌉ = 1; c = 0 breaks (a); the stamp order s′ ≤ s is a′ ≤ a, b ≤ b′, t ≤ t′ at the supplier; library `tag_mul_cancel` has no finiteness of α, K Galois and PrismAPI | holds | none |
| 1.4 | A = 1: the mask tags v − u in every colour; the single entry A_12 = 1 needs sh(σ, 2) stronger than sh(σ, 1); library Crayon | holds | none |
| 2.5 | slice by 0 keeps e, slice by id has e = 0; meld adds entropies | holds | none |
| 2.6 | I empty: 0 ≤ 0; diagonal deck: ent y ≤ 2·ent y; the Quote route recomputed: gap_m(block(q, I), x) ≤ 2#I·u − 2·ent x from the two rules of the supplier's §4.15(a); library Shard | holds | none |
| 2.7 | as in the first table; d = 0 in the last clause of (a) is vacuous | holds | none |
| 2.8 | 2e³ ≈ 40.171 ≤ e⁴ ≈ 54.598; cube over ℤ at w = 1: support {0, 1, 2}, entropy log 3; I = ℕ for the sum law; library Capacity | holds | none |
| 2.9 | ℚ(i), stamps ((1, 1.5), 1/2), ((1.5, 2), 1), n = 4: ℓ = 1.961659, breadth 6 ≤ 10; I empty: 161.943791·C; slush(3, 1, 1, 0, 1) = 257.494936; both inequalities of the route from Harvest's second clause recomputed; library Ceiling | holds | none |
| 2.10 | mcap(2, ((1, 2), 1), 1, 1, 1, 1) = 252.490665; J empty; library Coat | holds | none |
| 2.11 | side(2 − log 3) = 3; log 2 ≤ 1.106531; log 21 = 3.044522 ≤ 3.367879; m = 0 in (b): bound positive since w + 2e^(−g) ≥ g + 2e^(−g) > 0; library Granule | holds | none |
| 3.12 | r_K ≤ 2 + 2D·e^B ≤ 10·D·e^B; ℚ(i): radius 3, r ≤ 4; duty and bill against both clauses of the packet estimates; floor and price of (d): #L·e_b and #L·h_b; 12/3 = 2·(12/6); library Swatch | holds | none |
| 3.13 | w = 2.5: log 13 = 2.564949; w = −1: one point; readiness 4 at the Check: 37.1422; entropy and height of the route summed over D colours; library Spin | holds | none |
| 3.14 | A = (1/2) over ℚ: d = 2, twist 2p₂ − p₁, flare = 12.693147, e^(flare − 4) ≈ 5961.9; 2e^q ≤ e^(q+6); library Twist | holds | none |
| 4.15 | notch 1.5 of ((1, 2), 1): 0.405465 + 0.287682 = 0.693147; reversed convention gives 0 against id; library Dial (the definition by cases, `dial_rank` with its hypotheses) | holds | none |
| 5.16 | k_D = 0: values are the ρ ≤ 0; windows t ≤ 0.133333 and t ≥ 0.2; constant blends | holds; (a), (c), (d) rest on library steps I did not open | none |
| 5.17 | order 0; K = ℚ; duo reduced to dispatch: d·z_i ≡ ι(t)·κ(d·y_i − act(dA(σ))(x)_i); library Dispatch, Bundle (K Galois, α finite there too) | holds | none |
| 5.18 | order 0: both lengths 0; (b) reduced to 5.16(e) with δ(σ, i) = β_X(σ); the transfer of indices has its three hypotheses; library Braid, Salvo | holds | none |
| 5.19 | D = 2, #L = 1, m = b = n = 1, p = 2: 9.056652 = 5.545177 + 3.511475; fee = 0 at X = B_s(sep); Σ_v wt = 1; atlas bounds err, μ ≤ e^(−n) at the supplier; library Sale, Price (`discount` with 0 ≤ b, s.b ≤ b, Laws) | holds | none |
| 5.22 | p = 2, N = 10, h = 1, μ = 0.01: 0.720167 ≤ 0.752897; p = 3, N = 5, h = 2, μ = 0.3: depths (9, 11, 13, 17, 20), 2.562739 ≤ 3.037151, 0.024573; N·err ≤ log p·(1 + err); library Value (`price`: the setup's field and the prism's field are unrelated) | holds | none |
| 6.20 | eight codes; mass 0; dyadic(0); library Rich, Broad, BroadGate for the definitions | (a) holds; (b)–(d) not checkable against their supplier | R01 |
| 6.21 | I empty; two factors; the dimension count of the route against the mill's clause (v) and the detection of zones by dimension; library Pool, OrePi | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes | yes | |
| 1.1 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes | yes | |
| 1.3 | RestrictionSpacesOfStations §1.6 | yes | yes | |
| 1.4 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | |
| 2.5 | RestrictionSpacesOfStations §4.14 | yes | yes | |
| 2.5 | RestrictionSpacesOfStations §4.16 | yes | yes | |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.2 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §1.8 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | |
| 2.6 | RestrictionSpacesOfStations §4.15 | yes | yes | |
| 2.6 | RestrictionSpacesOfStations §4.16 | yes | yes | |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.2 | yes | yes | |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | |
| 2.8 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | |
| 2.9 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 2.9 | RestrictionSpacesOfStations §1.4 | yes | yes | |
| 2.9 | RestrictionSpacesOfStations §1.6 | yes | yes | |
| 2.9 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | |
| 2.10 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | |
| 2.10 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | |
| 2.10 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.11 | PressureLawsAndTaggedPackets §1.8 | yes | yes | |
| 2.11 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPackets §1.10 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes | yes | |
| 3.12 | RestrictionSpacesOfStations §1.4 | yes | yes | |
| 3.12 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | |
| 3.13 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes | yes | |
| 3.14 | RestrictionSpacesOfStations §1.1 | yes | yes | |
| 3.14 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | |
| 4.15 | RestrictionSpacesOfStations §1.6 | yes | yes | |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes | yes | |
| 4.15 | RestrictionSpacesOfStations §3.11 | yes | yes | |
| 4.15 | RestrictionSpacesOfStations §3.12 | yes | yes | |
| 4.15 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | |
| 4.15 | HyperfiniteLengthCategories §4.9 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 4.15 | HyperfiniteLengthCategories §4.10 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 4.15 | HyperfiniteLengthCategories §4.11 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.4 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 4.15 | HyperfiniteLengthCategoriesPartII §2.6 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 4.15 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 5.16 | PressureLawsAndTaggedPackets §1.4 | yes | yes | |
| 5.16 | PressureLawsAndTaggedPackets §1.5 | yes | yes | |
| 5.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | |
| 5.16 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes | yes | |
| 5.16 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes | yes | |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.4 | yes | yes | |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.5 | yes | yes | |
| 5.16 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | |
| 5.16 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.4 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.5 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.6 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.7 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.10 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.12 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.15 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.17 | yes | yes | |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.4 | yes | yes | |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.5 | yes | yes | |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.10 | yes | yes | |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.12 | yes | yes | |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.15 | yes | yes | |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.17 | yes | yes | |
| 5.19 | PressureLawsAndTaggedPackets §1.9 | yes | yes | |
| 5.19 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | |
| 5.19 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes | yes | |
| 5.19 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | |
| 5.19 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | |
| 5.19 | RestrictionSpacesOfStationsPartV §1.2 | yes | yes | |
| 5.19 | RestrictionSpacesOfStationsPartV §1.6 | yes | yes | |
| 5.19 | RestrictionSpacesOfStationsPartV §2.7 | yes | yes | |
| 5.19 | RestrictionSpacesOfStationsPartV §2.8 | yes | yes | |
| 5.19 | RestrictionSpacesOfStationsPartV §3.10 | yes | yes | |
| 5.19 | RestrictionSpacesOfStationsPartV §3.16 | yes | yes | |
| 5.22 | PressureLawsAndTaggedPackets §1.4 | yes | yes | |
| 5.22 | PressureLawsAndTaggedPackets §1.5 | yes | yes | |
| 5.22 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 5.22 | PressureLawsAndTaggedPackets §1.7 | yes | yes | |
| 5.22 | PressureLawsAndTaggedPackets §1.8 | yes | yes | |
| 5.22 | PressureLawsAndTaggedPackets §2.2 | yes | yes | |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | |
| 5.22 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | |
| 5.22 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | |
| 5.22 | RestrictionSpacesOfStationsPartV §1.1 | yes | yes | |
| 6.20 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | |
| 6.20 | SimultaneousFeasibilityOfPrices §1.4 | yes | yes | |
| 6.20 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | |
| 6.20 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | |
| 6.20 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | |
| 6.20 | SimultaneousArithmeticRealization §2.8 | no | no | no text to read: R01 |
| 6.20 | SimultaneousArithmeticRealization §3.12 | no | no | no text to read: R01 |
| 6.20 | SimultaneousArithmeticRealization §3.13 | no | no | no text to read: R01 |
| 6.20 | SimultaneousArithmeticRealization §3.15 | no | no | no text to read: R01 |
| 6.21 | GlobalAndLocalRegisters §2.5 | yes | yes | |
| 6.21 | GlobalAndLocalRegisters §3.7 | yes | yes | |
| 6.21 | GlobalAndLocalRegisters §3.8 | yes | yes | |
| 6.21 | GlobalAndLocalRegisters §3.9 | yes | yes | |
| 6.21 | GlobalAndLocalRegisters §5.13 | yes | yes | |
| 6.21 | SimultaneousFeasibilityOfPrices §1.4 | yes | yes | |
| 6.21 | HyperfiniteLengthCategories §4.9 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 6.21 | HyperfiniteLengthCategories §4.10 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 6.21 | HyperfiniteLengthCategories §4.11 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 6.21 | HyperfiniteLengthCategories §4.12 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.7 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 6.21 | HyperfiniteLengthCategoriesPartII §4.12 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 6.21 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 6.21 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, in the accepted board design | yes | named on the Needs line without its id, listed in the Dependencies |
The three HyperfiniteLengthCategories roadmaps are lines 527 to 530 of the merge order and have accepted designs on the board and no pull request yet; I read the cited sections in those designs (legality and packing; scales, mids, the residue map and its additivity on moderate arguments, small types, residue sums; length categories, detection of zones by dimension, binary products, maps with rank–nullity, bijective maps, hyperfinite products and their dimensions). Their ids are the designs' ids and move if a package renumbers them.

## Dependency and section checks

The dependency check printed `depcheck: 158 roadmaps, 834 edges, 0 problem(s)`: no UPWARD line and no CYCLE line for this roadmap.

The section check printed `sections: 0 finding(s) against 885d10c4fb52 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, after reading the citations against the heads of the twelve open pull requests that add PressureLawsAndTaggedPackets and its Parts III, IV, V and XI, RestrictionSpacesOfStations and its Parts II, IV and V, SimultaneousArithmeticRealizationPartII, SimultaneousFeasibilityOfPrices and GlobalAndLocalRegisters. It read nothing of SimultaneousArithmeticRealization or of the three HyperfiniteLengthCategories roadmaps, which the *Needs:* lines name without ids (R01).

## Verified sound

- Declarations read: 6 of 6 in `Suggested.lean`, each against its elaborated type and its README statement; all true as typed and at the README's generality; no `sorry` in a definition, no `set_option`, `theorem` throughout, one Mathlib import.
- Targets read: all 22 sections, the Conventions, the consumers, the scope and the supplier contracts, every line.
- Checks tested: 54 Checks read, every numerical value in them recomputed (the values are in the table above); none false, none vacuous. The Check of 5.22 on the endpoint and the Check of 4.15 on the reversed convention each exclude a named wrong variant.
- Locators verified: 18 into the manuscripts (OAI26TSF: Definitions 8.12, 8.14, 8.16, 8.20, 15.2 and 15.16, Example 8.15, Theorems 8.19 and 15.1, the estimate before Definition 8.14, the paragraph after Theorem 8.19, §8.2.5 and §15.2, with the printed pages 172 to 176, 399, 405 and 406; OAI26BSD: Definitions 3.28, 3.32, 3.42 and 3.44 and Proposition 3.43, pages 50, 52, 63 and 68), all correct. 28 files of OAI26lib opened at commit 25d68c0 and compared with the sections that name them: Frost/{Shade, Crayon, Packet, Shard, Ceiling, Coat, Granule, Swatch, Spin, Twist, Dial}, Rectangle/{Tin, Capacity, Sale}, Rectangle/Mail/{Dispatch, Bundle, Braid, Salvo, Price}, Rectangle/Probe/{Blend, Reel, Value}, W/Tag and EllipticRank/Flux/{Rich, Broad, BroadGate, Pool, OrePi}. Every theorem clause I compared is a declaration there with the README's hypotheses (among them: `ceiling` without PrismAPI; `masked_cap`, `coat`, `twist_tag`, `spin`, `direct_load` with PrismAPI and K Galois; `rad_le` with 10 ≤ w; `dial_rank`; `Letter.value` with α finite; `price` with 0 ≤ h; `discount` with 0 ≤ b, s.b ≤ b and Laws).
- Sibling citations checked: 151 rows above; 147 found at the heads named, 4 not (R01).
- Library declarations at the pin: `IsLocalization.exist_integer_multiples_of_finite`, `exists_integral_multiples`, `Ideal.absNorm_mem`, `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos` and `Algebra.TensorProduct.basis` exist in Mathlib with the statements the contracts give (N02 for the tenth).
- Ownership: searched the roadmaps on main and the open pull requests for the saturation of tags, the dye mask, sinks and envelopes, swatches and wheels, wise restriction systems and the dial, hearing, values and weaves, mesh coupons and their price, RichAt and orePi, and for the integer box and the chunk: no second owner, and no `Suggested.lean` declares one of the six names. The bound r_K ≤ 10·D·e^B of 3.12(a) is stated in none of the PressureLawsAndTaggedPackets parts. 5.22 is stated here and says where it belongs, which is right for a supplier that is still a pull request.
- Policy: no pull-request number, no process narrative, no machine path, no gap token and no "must provide" line in the README or the Lean file; every section has a locator, a status and a *Needs:* line.
- Against the filed text (board issue 41808): §§1 to 21 and the scope paragraph are carried with their hypotheses, constants, statuses and citations. The names palette, flare, Fits, read, cap and rod of the filed §§4, 10, 16, 19 and 21 are written wire, spot, Reach, yield, mcap and pen, as the Conventions say; the end goal of the filed "Why it matters" opens the Summary.

Filed text: 21 sections compared; departures: none

## Beyond the filed text

The primed clauses without PrismAPI; section 5.22, which states the coupon bound that the filed §19 cites from the route of another roadmap; the Checks; the Mathlib citations for common denominators in place of the filed citation of LinearFormsInLogarithms §3.3. All were checked as the rest.

## Not verifiable

- 6.20(b)–(d): their supplier has no text (R01).
- The library files HueLink, Salvage, Ray, ScalarHit, Wave, Extend, Scan, Tune, Pays, Mesh, Depth, Local/{Annex, Dual}, W/Slope, Analytic/Box, Frost/Mark and the four files located for the family's headline: not opened. The T2 steps of 5.16(a), (c), (d) and of 5.22 that rest on them are taken from the README.
- The step of 1.3(a) that cancels the powers of the branch element in the ring of the world (the route cites primality in T): I read the library's statement, not its proof.
- The sections of the HyperfiniteLengthCategories roadmaps: read in board designs, which are not final texts.

## Source issues

- none

## Closing lines

Source independence: 22 passages compared with 3 sources (13 of OAI26TSF, 1 of OAI26BSD, the docstrings and statements of 8 library files), none shared; largest share OAI26lib, named on all 22 Locators lines, against 13 locators into OAI26TSF and 5 into OAI26BSD; contents compared with the file list of OAI26lib: 13 sections correspond to one file each and 9 gather several, the six layers cut across its folders, and the order is the one the *Needs:* lines force: independent.

Research link: the sections are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) and of the supply of its Theorem 8.19, which OpenAI's 2026 manuscripts on the zeros and rank of elliptic L-functions and on Tate–Shafarevich groups apply; this rests on the README's Summary and Boundaries and on the manuscripts at those locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, commit 25d68c0, 28 files opened: every compared statement is a declaration there). Field: number theory, passes. No refereed source carries a headline; the sources' author matches no name of the pull request.

## For the human reviewers

- R01 needs a decision: SimultaneousArithmeticRealization has no accepted text and no line in `merge-order/ORDER.txt`; 6.20(b)–(d) either wait for it or move to a later part, which departs from the filed §20.
- `Suggested.lean` shares names, binder names and statements with openai/math at 25d68c0: `side` and the two counting bounds (Rectangle/Tin.lean), `chunk` and its separation (Frost/Granule.lean), the finiteness of codes (EllipticRank/Flux/Broad.lean). The manifest records Apache-2.0.
- All three sources are machine-written and unrefereed, read from the publisher's public repository; the filed text says its licence file leaves the copyright line unfilled.
- Thirteen of the 22 sections correspond to one library file each; the sectioning §1 to §21 is the filed text's (board issue 41808).
- Not tested: about a dozen library files named on Locators lines were not opened (listed under Not verifiable).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8b687f43707b4717731db9fbc180805372a474e", "job": "RT-InterpolationAtRetainedPlaces~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
