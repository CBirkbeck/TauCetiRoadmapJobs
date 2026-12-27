<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47605#issuecomment-8114677719 -->
Review (claude) of 83a9656

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (OAI26TSF, OAI26lib), none shared; Serre1979 could not be read (paywalled, uncertified); largest share OAI26lib, about 35 of 53 locators; contents compared with OAI26lib's file list: independent.

**Research link:** the headline statements are those of the formal library of the OpenAI Math Release (2026), which the preprint "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (OpenAI, 2026, unrefereed) uses in its §2.2 to bound discriminants by local differents; the classical input is Hilbert's different formula (Serre, Local Fields, 1979). Rests on OAI26TSF pp. 20–21 and OAI26lib, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed), whose declarations Pads, pads, extension_rel, discr_sum and last_break I opened. Field: algebraic number theory, met on its own. Classical comparisons rest on Serre, Local Fields (Springer, 1979; venue not verified, text not read).

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: no finding. Every law, clause and Check I recomputed holds, `Suggested.lean` elaborates against the pins with `sorry` as its only warning, every cited library declaration and supplier section exists and states what is used, and all locators into the manuscript and the formal library were read at their place and agree. There are two small corrections (two lower bounds of the first headline are in the Summary but neither in the Lean file nor named in its docstring; the needs lines name two suppliers without section ids) and one format note, none blocking.

## C01 — The two lower bounds of the contact-formula headline are stated in the Summary but not in the Lean file, whose docstring says every headline is stated

A reader who matches the Summary's first headline against the Lean file finds the formula, the existence of a uniformiser, `idx = e_𝔭` and the sum of contacts, but not the two inequalities the same bullet states: each nonzero cost is at least `(log p)/idx(K, e)`, and `localDiff(K, e) ≥ (log p)/2` unless it vanishes (README, Summary, first headline; 1.2(b)). The module docstring of `Suggested.lean` says "Every headline of the roadmap is statable at the pins" and lists what stays a README target (the consequences of 1.1(c), fibres, averages, representatives, the added section); the two bounds are in neither list.

Both are statable with the definitions the file already has (the first as a bound on each term of the `finsum` of `localDiff_eq_finsum_cost` for a coset other than the identity, the second as `localDiff p K e = 0 ∨ Real.log p / 2 ≤ localDiff p K e`). Either state them, or add "the lower bounds of §1.2(b)" to the docstring's list of README targets. No statement of the README changes.

## C02 — The needs lines of 1.1–1.3 name Part I without section ids, and those of 1.2 and 1.3 name the added section by its layer

The needs lines end with "the sections of LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section", and cite "RamificationOfCompleteDiscretelyValuedFields Layer 4a (its section on normalized differents …)" (lines 98, 183, 220). Read on their own they say that each section needs all of Part I and all of Layer 4a of the supplier, although 1.1 uses only §§1.1, 1.2, 2.3, 2.4 of Part I and 1.2–1.3 use only §4a.4; the exact lists are in the Dependencies paragraph (line 235) and in the Conventions, and I checked that they are right. So nothing is wrong, but the schedule built from the needs lines is coarser than the text knows it to be.

When the two texts are where a needs line can cite them by id (Part I as a roadmap text, §4a.4 in the supplier), write the ids on the lines themselves: `LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3 and 2.4` (1.1), with `§§3.5, 3.8 and 3.9` added for 1.2 and `§3.8` for 1.3, and `RamificationOfCompleteDiscretelyValuedFields §4a.4`.

## N01 — In the Check "Law 4 without an inclusion", `X² − 3` is not Eisenstein at 2, unlike the `X² − 2` of the Check before it

The value is right (`ℤ_2[√3]` is the integer ring of `ℚ_2(√3)`, of discriminant 12, so the different is `(2√3)`, of valuation 2), but the reader who has just used an Eisenstein polynomial may stop here. A clause would help, for instance "`ℤ_2[√3] = ℤ_2[1 + √3]`, and `1 + √3` is a root of the Eisenstein polynomial `X² − 2X − 2`" (line 107).

## Questions for the author

- The supplier's Lean file states headline theorems for its §§3a.1–4a.2 and none for §4a.3; the package adds §4a.4 as a README unit with no declaration. I took that as following the supplier's practice for §4a.3. Was a declaration for (iv) (the subgroup formula over a complete base) considered and found not statable at the pins?

## Checks run

- Elaboration, from the content repository, of `packages/LocalDifferentsThroughEmbeddingsPartII/Suggested.lean`: passes; seven warnings, all `declaration uses sorry` (the seven theorems). No `set_option`, no `lemma`, no `#eval`, no sorried data; 230 lines.
- Dependency check: `depcheck: 170 roadmaps, 968 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Section check: `sections: 0 finding(s)` (it read PressureLawsAndTaggedPacketsPartIII at the head of its open pull request).
- One-tactic probe on a scratch copy, all seven sorried theorems, each with `first | rfl | simp [the file's definitions] | infer_instance | constructor <;> simp`: none closes. The instance `numberField` is needed: without it `NumberField ↥K` is not found for `K : IntermediateField ℚ ℂ` with `[FiniteDimensional ℚ K]` at the pin.
- `#check`-level comparison of the 17 elaborated signatures with the README: every declaration carries its binders in its own signature (there is no `variable` block); none lost a hypothesis.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Law 1 (1.1(a)) | `ℚ(i)` at 2; `ℚ(i)` at 5 | largest value below 1 is `2^(−1/2) = ‖e(1+i)‖`; at 5 it is `1/5` | holds | none |
| Law 4, no inclusion | `K = ℚ(i)`, `L = ℚ(√−5)`, p = 2 | `−5/3 ≡ 1 (8)` so `ℚ_2(√−5) = ℚ_2(√3)`; `5/(−3) ≡ 1 (8)` so `√5 ∈ ℚ_2(√−3)` unramified; both local differents `(2/2)·log 2` | `log 2 ≤ log 2` | none |
| Law 5 | `ℚ(√−3)` at 2; `ℚ(i)` at 2 | `√−3 = 2ζ_3 + 1 ∈ ur e`, value 0; `ℚ(i)`: conjugation in inertia, value `log 2 ≠ 0` | both directions hold | none |
| Law 6 / Law 11 | `ℚ(i)`, `ℚ(√2)`; `ℚ(i)`, `ℚ(√5)` | `2 log 2 ≤ log 2 + (3/2) log 2`; `R: (log 256)/4 = 2 log 2 ≤ 2.5 log 2`; coprime case `(log 400)/4 = (log 4)/2 + (log 5)/2` | strict, and equality | none |
| Law 7 and 1.2(e) | `ℚ(√2) ⊆ ℚ(ζ_8)`, p = 2; `ℚ ⊆ ℚ(i)`; `d = 0` | law 7: `2 ≤ 3/2 + 1 + 1`; (e): `r = 2`, `2 ≤ 3/2 + 1 + 1`; `ℚ ⊆ ℚ(i)`: `1 ≤ 0 + 1 + 1`; `‖F′(e(x))‖ = 2^(−1/2)`, resp. `1/2`, both `≥ ‖2‖_2/2 = 1/4`; `d = 0` makes the hypothesis `[L:ℚ] ≤ 0` false | holds; `log 0` junk never reached | none |
| Law 8, direction of composition | `ℚ(i)`, g conjugation | image of `e` on `g(K)` is `e(g(K))`, the image of `e∘g` on K; Lean `(g).trans e` applies g first | agrees with README | none |
| Law 9 needs Galois | cubic of discriminant −23 at 23 | `23 = 𝔭₁𝔭₂²`, `f = 1`; local differents `0` and `(1/2) log 23 ≈ 1.5677`; `diffLog = (log 23)/3 ≈ 1.0452` | equation fails at both pads; hypothesis needed | none |
| Law 10 and 1.2(g) (sum formula) | same cubic; `ℚ(ζ_8)` at 2; `ℚ(i)` at 3 | `0 + 2·(log 23)/2 = log 23 = −log‖−23‖_23`; `4 × 2 log 2 = log 256`; at 3 both terms 0 and `3 ∤ −4` | holds | none |
| Law 12 | `K = ℚ`, `L = ℚ(i)`, `S = {2}`, `c(2) = log 2`; `S = {2,3}`, `c(3) = −1` | `R_L = log 2 ≤ 0 + log 2`; second: hypothesis at 3 reads `0 ≤ −1`, false, and the conclusion `log 2 ≤ log 2 − 1` is false | holds; the hypothesis at every prime of S is needed | none |
| Law 13 | any K, g | `RingEquiv.rootDiscr_eq` along `K ≃ g(K)` closes the Lean field in one rewrite (scratch) | holds; a field of the filed class, README names the declaration | none |
| 1.1(c) bound `localDiff ≤ log p + log[K:ℚ]` | `ℚ(ζ_8)` at 2 | `2 log 2 ≤ log 2 + log 4`; variant `≤ log p` fails | holds | none |
| 1.2 notation: `1 ≤ idx ≤ [K:ℚ]`, `rad^idx = 1/p` | `ℚ`; `ℚ(i)` at 2, 3, 5 | idx `1; 2, 1, 1`; rad `1/p; 2^(−1/2), 1/3, 1/5` | holds | none |
| 1.2(a) clusters, both directions | `ℚ(i)` at 3 and at 2 | at 3: `‖v(i) − w(i)‖ = ‖2‖_3 = 1`, w not in the orbit, orbit a point; at 2: `‖2i‖ = 1/2 < 1`, w in the orbit | holds | none |
| 1.2(b), (b′)(i) contact formula | `ℚ(ζ_8)` at 2, `π = ζ_8 − 1`; `ℚ(√3)` at 3; `K = ℚ` | costs for `a = 3, 5, 7`: `(2/4, 4/4, 2/4)·log 2`, sum `2 log 2 = (8/4) log 2`; each `≥ (log 2)/4`; tame: `−log‖2√3‖_3 = (log 3)/2 = (1 − 1/2) log 3`; `ℚ`: one coset, term `−log 0 = 0`, value 0 | holds; lower bounds attained in the tame case | none |
| Lean `localDiff_eq_finsum_cost` | `K = ⊥`; identity coset | `p^(−1/1) = 1/p` at `x = p`; `a.out ∈ stab` fixes x, term `−log 0 = 0` | junk value is the intended 0 | none |
| Lean `localDiffAt` | prime of `e` on `ℚ(i)` at 2 | `multiplicity = 2`, `ramificationIdx ℤ = 2`, value `(2/2)·log 2`; `Ideal.ramificationIdx` at the pin is the index of the prime over its contraction to `ℤ`, nonzero for a prime | equals `d(K_v)·log p` | none |
| 1.2(c), (d) fibres and relative formula | `ℚ(√2) ⊆ ℚ(ζ_8)` | `r = 2`, `rad(L)² = 2^(−1/2) = rad(K)`; over `a`: `σ_3, σ_5` with `1/2 + 1 = 3/2 = cost_K(a)`; over 1: `σ_7`, `3/2 + 1/2 = 2` | holds | none |
| 1.2(e′) | `L = ℚ(i)`, p = 2 | `diffLog = log 2 ≤ log 2 − log‖2‖_2 = 2 log 2`; `idx ∣ [L:ℚ]` gives `‖[L:ℚ]‖_p ≤ ‖idx‖_p` | holds | none |
| 1.2(h) last break | `ℚ(ζ_8)` at 2; variant "any g moving L" on `ℚ(i, ζ_3)` | `j = 3`, `g = σ_5` moves `√2`, `√−2` (differents `3/2`): `2 ≤ 3`; variant: Frobenius lift moves `ℚ(ζ_3)` of different 0, `1 ≤ 0` false | holds; `g ∈ inertia` is needed and stated | none |
| 1.2(j), (k) | `x = 2` in `ℚ(i)` at 2; `p^k c` normalisation | `‖e(2)‖ = 1/2 < 2^(−1/2)`, both conjugates equal 2; a coefficient with `‖e(c_i)‖ ≥ p` gives a term `≥ p^(1/idx) > 1` | hypothesis on the radius needed; argument closes | none |
| §4a.4 (i), normalisation | `ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ_8)` | `d: 8 = 2 + 2·3`; `ν: 2/4 + 3/2 = 2`; dividing by `e(F′/F)` gives `2/2 + 3/2 = 5/2 ≠ 2` | holds; wrong normalisation excluded | none |
| §4a.4 (iii) | `r = 2`, `e(F′/ℚ_2) = 4`; tame `r` prime to p; `r = 0` in K | `1/4 ≤ 2/4 ≤ 1/4 + 1`; tame: `v_K(r) = 0`, equality `(r−1)/e`; terms of `f′(π)` have valuations `≡ i − 1 (mod r)`, pairwise distinct; `v_K(r) = ∞` makes the upper bound empty | holds | none |
| §4a.4 (iv) | `ℚ_2(ζ_8)`: `G_0 = G_1 = G`, `G_2 = G_3 = {1,5}`, `G_4 = 1` (lower indices `2, 4, 2` for `a = 3, 5, 7`) | `U = {1,7}`: `(2+2+1+1)/4 = 3/2`; `U = {1,5}`: `(2+2+0+0)/4 = 1`; `U = 1`: `8/4 = 2`; subadditivity `2 ≤ 3/2 + 1`; number-field form: `e(N/F)·d(F/K) = 2·3 = 6` | holds; matches the Tau Ceti statement at a prime | none |
| §4a.4 (v) | as 1.2(h); `F = N = ℚ_2(i, ζ_3)` | `ν = 1` for `ℚ_2(i)`, `ℚ_2(√3)` (disc 12, `2/2`), F; 0 for `ℚ_2(ζ_3)` | holds with `g ∈ G_0` only | none |
| §4a.4 (vi) | `U = 1 ≤ U′ = {1,7}`, `σ = 5` | `v_N(−2√2) = 4 + 2 = 6`; cosets `{5}, {3}`: `v_N(−2ζ) + v_N(ζ(ζ²−1)) = 4 + 2` | holds | none |
| Conventions with witnesses | sign of contact; radius; log units; `‖2‖_2`; order of composition | `sup = ‖2i‖ = 1/2`, contact `+log 2`; `−4 = (1+i)⁴` gives the value `1/4 < 2^(−1/2)`; `δ = 2`, `e = 2`, `1·log 2`; `log 2 − log(1/2) = 2 log 2`; `emb(a)(i) = e(−i)` | all as stated | none |

## Citations of other roadmaps on the needs lines

Part I (LocalDifferentsThroughEmbeddings) is on the board as an accepted design; its citations are resolved against that text. PressureLawsAndTaggedPackets and its Part III were read as packages on the board; the others on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | `n_K`, `R_K = log abs(d_K)/n_K` |
| 1.1 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | `Unram`, `diffLog(K, p) = v_p(disc K)·log p/n_K` |
| 1.1 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4 (through Dependencies) | yes | yes | 1.1(d)–(e), 2.3(a), 2.4(a)–(b): fixing calculus, `padQ`, `padAlg`, contact, local differents, `ur`, inertia, "every g ∈ inertia e fixes padQ e" |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | (c) integral weak approximation; (d′) an integer of valuation 1 at every prime above p |
| 1.2 | PressureLawsAndTaggedPacketsPartIII (Conventions); PressureLawsAndTaggedPackets (Conventions) | yes | yes | as for 1.1 |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §3a.1 | yes | yes | monogenic different `(f′(x))`, lower index at a generator, Hilbert's formula |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §4a.3 | yes | yes | uniformiser generates the integer ring of a totally ramified Galois extension, Eisenstein minimal polynomial; Serre I §6 Prop. 18 covers the non-Galois `K_e/K₀` |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields Layer 4a, the added §4a.4 | the unit of this package; `4a.4` is the next free id after `### 4a.3` | yes | clauses (i)–(vi) as summarised in the contracts; used over `ℚ_p` and its finite unramified extensions |
| 1.2 | PadicPeriodRings §0.5 | yes | yes | residue-trivial automorphisms are the inertia group, fixing the maximal unramified extension |
| 1.2 | PadicPeriodRings §1.1 | yes | yes | Galois automorphisms extend uniquely and isometrically to `ℂ_p` |
| 1.2 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.5, 3.8, 3.9 (through Dependencies) | yes | yes | 1.2(b)–(c) surjectivity of restriction and index `[K:ℚ]`; 2.3(c), (e); 2.4(b) surjection onto the inertia group of `ℚ_p`; 3.5(e) the count `n_𝔭 = e_𝔭 f_𝔭`; 3.8(b) statement 7 and (c); 3.9(a)–(b) |
| 1.3 | PressureLawsAndTaggedPackets (Conventions); PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | as for 1.1 |
| 1.3 | RamificationOfCompleteDiscretelyValuedFields Layer 4a, the added §4a.4 | as above | yes | (i)–(iv) for laws 4–7 |
| 1.3 | PadicPeriodRings §0.5 | yes | yes | law 2 |
| 1.3 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.8 (through Dependencies) | yes | yes | 3.8(c): `R_K = Σ_(p∈s) diffLog(K, p)` |
| §4a.4 (the addition) | 3a.1 of its own roadmap | yes | yes | lower groups of a subgroup, `#G_0 = e`, unramified criterion `G_0 ≤ H`, maximal unramified subextension, monogenicity, lower index at a generator, Hilbert's formula: each is in §3a.1 on main |

## The supplier addition

`additions/normalised-differents-perfect-residue.md` adds `### 4a.4 Normalized differents of finite separable extensions` to RamificationOfCompleteDiscretelyValuedFields, Layer 4a. The layer's last unit on main is `### 4a.3` (a heading of the same level), and no heading or label there opens with `4a.4`. The subject (normalized differents over a complete base with perfect residue field, finite subextensions of a separable closure) is the layer's own setting; the statement is over every such base and every pair `F ⊆ F′`, not the consumer's `ℚ_p`. It carries a title, statement, source line, proof, needs line and Checks in the supplier's form, no record line, no gap wording, no hidden text. Its source line cites Serre at locators this roadmap's References give (I §6 Prop. 18; III §4; III §6 Prop. 13; IV §1 Props. 2 and 4); its statements also follow from §3a.1 and the named library declarations by the proof written, which I checked clause by clause (rows above). Not stated already: Tau Ceti has the normalized different only over nonarchimedean local fields (`TauCeti.localRootDiscrExp`, with tower law, vanishing and tame value) and the subgroup formula only at a prime of a Galois extension of number fields; §4a.3 of the supplier has the invariance of `d/e` under completed unramified base change; PadicExtensionFamilies §2.3 has the formula `e(M/E)·d(E/K) = Σ(#G_t − #(G_t ∩ H_E))` inside a proof, for local fields. No roadmap on main or open states the relative form, the subadditivity for composita, (v) or (vi).

## Duplication and overlap

Searched, by object, the pinned libraries and all roadmaps on main and at the open heads: the local different as a sum of contacts, the inertia orbit of a p-adic embedding, the class of laws, the last break, subadditivity of root discriminants under composita. Tau Ceti has `RingEquiv.rootDiscr_eq` (law 13 in standard form), `TauCeti.NumberField.rootDiscr_le_of_extension` (the last consequence of 1.1(c) for `L ⊆ K`) and `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr` (the equality case of law 11); the README names each where it applies, and law 13 remains a field of the filed class. No general `R_(K⊔L) ≤ R_K + R_L` exists at the pin. RestrictionSpacesOfStationsPartIII §0.14 owns `R_K = Σ diffLog(K, p)`, which this roadmap uses only through LocalDifferentsThroughEmbeddings §3.8(c) and does not restate. The overlap report lists no shared pull request, no dropped id and no second adder of `4a.4`.

Overlap check: read PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartIV, RamificationOfCompleteDiscretelyValuedFields, PadicExtensionFamilies, NumberFieldArithmetic; nothing shared (the factorisation of `R_K` into `diffLog` is RestrictionSpacesOfStationsPartIII's and is cited through Part I; the lower filtration and Hilbert's formula are RamificationOfCompleteDiscretelyValuedFields', which receives §4a.4).

## Headline theorems

From the README's Summary and the filed text: the class of laws and the theorem that it holds (`Pads`, `pads`); the contact formula (`localDiff_eq_finsum_cost`, `idx_eq_ramificationIdx`, `localDiffAt_eq_sum_contact`); the sharp extension bound (`localDiff_le_add_log_sub_log_norm_relIndex`); the sum formula (`neg_log_norm_discr_eq_sum_localDiffAt`); the last break (`exists_lastBreak`). All are stated; C01 concerns two attendant inequalities. Nothing is padding: no theorem closes under the probe, and every definition is used by a headline.

## Copyright, licences and scope

Wording: I put beside the roadmap's text the manuscript's Definition 2.3 (OAI26TSF line 853), Definition 2.7 (line 971) and the three paragraphs after it (lines 981–988, 989–1006, 1007–1014), against "Relation to the manuscript" and the proofs of §4a.4 (iii), (iv), (v); and the library's docstrings and statements in API.lean, Defs.lean, Radius.lean, Contact.lean, Extension.lean, Join.lean and Global.lean against 1.1(a), 1.2(a), (b), (e), (h), the Remark of 1.2 and the docstrings of `Suggested.lean`. The arguments are the same where the mathematics is the same; no sentence is shared, and the longest common runs are formulas.

Arrangement: the formal library carries most locators. Its files are API (class and consequences), thirteen route files, and Global (the term). The README's 1.1 and 1.3 are the class and its proof, and 1.3 must come last (its needs line names §1.1 and §1.2); 1.2's twelve clauses regroup the route files in another order ((a), (j) from Radius; (b), (l) from Contact; (i) from Orbit, placed ninth; (f) from Global), and (b′), (e′), the classical routes and §4a.4 have no counterpart there.

Source independence: 14 passages compared with 2 sources (OAI26TSF, OAI26lib), none shared; Serre1979 could not be read (paywalled, uncertified); largest share OAI26lib, about 35 of 53 locators; contents compared with OAI26lib's file list: independent.

Research link: the headline statements are those of the formal library of the OpenAI Math Release (2026), which the preprint "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (OpenAI, 2026, unrefereed) uses in its §2.2 to bound discriminants by local differents; the classical input is Hilbert's different formula (Serre, Local Fields, 1979). Rests on OAI26TSF pp. 20–21 and OAI26lib, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed), whose declarations Pads, pads, extension_rel, discr_sum and last_break I opened. Field: algebraic number theory, met on its own. Classical comparisons rest on Serre, Local Fields (Springer, 1979; venue not verified, text not read).

## Beyond the filed text

Reviewed as the rest: clause (b′)(ii); the Checks of 1.1–1.3 and of §4a.4 beyond the two filed ones; the conventions with witnesses; the third difference from the manuscript (the subgroup formula); the Lean definitions and the three statements of (b′)(i) and (h) in `Suggested.lean`. All true by the rows above.

## Verified sound

- Elaboration, probes and both gates as listed under "Checks run".
- Some 50 library names in the README and the addition opened at the pins, each found with its namespace and the statement the text gives it: among them `TauCeti.localRootDiscrExp` and its six lemmas (NumberTheory/LocalField/Discriminant/Normalized.lean), `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField` (NumberTheory/NumberField/LocalGlobal/Different/Permutation.lean), `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top` (RingTheory/DiscreteValuationRing/LowerIndex.lean; its group `H` is arbitrary, as (vi) says), `RingHom.padicPrime` and `RingHom.mem_padicPrime_iff` (NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean), `TauCeti.maximalUnramifiedExtension_eq_adjoin`, `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one`, `IntermediateField.le_maximalUnramifiedExtension_iff` (NumberTheory/LocalField/Unramified/Maximal.lean), `RingEquiv.rootDiscr_eq`, `TauCeti.NumberField.rootDiscr_le_of_extension`, `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`, Mathlib `differentIdeal_eq_differentIdeal_mul_differentIdeal`, `conductor_mul_differentIdeal`, `conductor_eq_top_of_adjoin_eq_top`, `NumberField.absNorm_differentIdeal`, `Subgroup.relIndex_mul_index`, `Polynomial.sub_dvd_eval_sub`, `Lagrange.interpolate`, `Ideal.ramificationIdx`.
- Every backticked name the README gives as this roadmap's own (`numberField`, `ur`, `inertia`, `stab`, `idx`, `contact`, `localDiffAt`, `localDiff`, `Pads`, `pads` and the six theorem names) is declared in `Suggested.lean`.
- Sources, all three sampled sections. OAI26TSF: Definition 2.3 is on printed p. 18, Definition 2.7 on p. 20, the bounds on pp. 20–21, and the three stated differences are what those pages say. OAI26lib: the class Pads with its thirteen fields in the README's order and the eleven lemmas of its namespace (API.lean); every declaration named in the locators of 1.2 (Orbit, Radius, North, Expansion, Contact, Fiber, Relative, Extension, Discr, Join, Defs, Wild: 51 names, none missing), with `extension_rel`, `derivative_le`, `last_break`, `discr_sum`, `diff_eq`, `cost_lb`, `diff_lb`, `exists_uniform` compared as statements; the closed term `pads` with the thirteen lemmas the locator of 1.3 lists (Global.lean). The files other than Global.lean were fetched through the sources service at the manifest's commit; the manifest is unchanged.
- The thirteen named consumers exist as packages on the board; TateShafarevichFiniteness is on main and states finiteness from a period bound entering as a predicate, as the Summary says.
- `metadata.toml`: `math.NT`, `core = true`, right for number theory. `sources.toml`: three works, each cited work recorded, no local path.
- No machine path, pull-request number, LaTeX delimiter or process narrative in the README, the Lean file, the addition or the manifest.
- In the Lean encoding law 3 holds by unfolding (`localDiffAt` is a quotient of naturals times `log p`); it is a field of the filed class and stays.
- Downstream use: the class of laws and `pads` (1.1(a), 1.3), 4 clauses: number fields in ℂ → `IntermediateField ℚ ℂ` with `numberField`; pads → `ℂ ≃+* ℂ_[p]`; `localDiff` → `localDiffAt` on `RingHom.padicPrime`, identified with `d(K_e)·log p` by LocalDifferentsThroughEmbeddings §2.4 Remark; `R_K`, `Unram`, `diffLog` → Mathlib `NumberField.rootDiscr`, `NumberField.discr`. A scratch statement derived `localDiff p K e ≤ Real.log p + Real.log (Module.finrank ℚ K)` from `Pads` (laws 5 and 7 at `⊥ ≤ K`) with no instance beyond those of the file.
- Downstream use: the sharp extension bound (1.2(e)), 3 clauses: `stab`, `rel` → `stab`, `Subgroup.relIndex`; the bound → (A2)(i)–(iii) = §4a.4; `‖r‖_p` → norm in `ℂ_[p]`.
- Downstream use: the sum formula (1.2(g)), 3 clauses: all ring maps `K → ℂ_p` → `K →+* ℂ_[p]` (finite); count above a prime → LocalDifferentsThroughEmbeddings §3.5(e); norm of the different → Mathlib `NumberField.absNorm_differentIdeal`.
- Filed text: 3 sections compared (§§1–3 of the filed text of board issue 42587, with its scope, notation and the addition (A2)); departures: none. Statuses are as filed (the class "proved in the collection's Lean development by a closed term", (a)–(l) proved there, routes T1/T2). (A2) stands at the end of Layer 4a, not under §3a.1, as the accepted design placed it, in the supplier's notation `ν`; (A1) is cited where Part I states the count, §3.5(e); file-and-line locators are given as declaration names and printed pages; the route of (e′) uses (g) where the filed route used law 9, the statement unchanged.

## Not verifiable

- Serre1979 (uncertified, paywalled): the four locators were not read; they agree with those the supplier's README and the Tau Ceti docstrings give (Different/Tower.lean, Different/Wild.lean, Different/Basic.lean).
- LocalDifferentsThroughEmbeddings has no package text yet: its sections were read in its accepted design on the board, where every cited id and clause exists and states what is used. If its package changes an id, the citations here follow.
- The clauses each consumer plans to cite were not checked against the consumers' texts.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` shares the names `Pads`, `pads`, `ur`, `inertia`, `localDiff`, `localDiffAt` and four field names with openai/math, lean/OAI/NumberTheory/ShaFiniteness/Pad/API.lean and Defs.lean (Apache-2.0 per the manifest); statements are rewritten on Mathlib carriers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "83a96565293aa70380cbf26101d74ce5fedfb69b", "job": "REV-PKG-LocalDifferentsThroughEmbeddingsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
