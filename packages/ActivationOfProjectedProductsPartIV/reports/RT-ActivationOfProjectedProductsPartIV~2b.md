<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45278#issuecomment-8069993362 -->
Red team round 2 pass b (claude) of 7a274c5

Verdict: needs_changes

**Source independence:** 11 passages compared with 2 sources (7 docstrings and structures of OAI26lib: Bank, ATest, Meets, Impl, quote, depth, Good.Ready; 4 paragraphs of OAI26TSF: Definition 8.44 with Theorem 8.45 and its rules, the opening of §8.6.2, the paragraph on p. 212 with the copy distance, Definition 8.61 with Assumption 8.62), none shared, the longest common runs being names of objects; largest share OAI26lib, cited in 19 of 19 sections (OAI26TSF in 9 and in the consumers); contents compared with OAI26lib: it has no table of contents, its seven folders (Weave, Chorus, Bank, Prism, Mist, Hoist, Radar) are spread over four layers with Bank/API.lean in Layer 1 and the tests and quotes of RankCircuits in 1.19, and the needs lines force the order of the layers except 2 and 3: independent.

**Research link:** the bank class, light with its beacons, and the radar are the interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on Tate–Shafarevich groups (OpenAI, 2026); README, Downstream consumers, and OAI26TSF pp. 203–204, 207, 212 and 222, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: Bank, earn_literal, pool_bank, from_scene, Light, Beacon and Radar are declarations of openai/math (2026, unrefereed), which I opened. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are the roadmap's generalisations of carried statements.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Section 1.19 defines implementing tapes, and proves that quotes are well defined, with the local worlds and profiles of 2.5, while 2.5 needs 1.19, and the needs line of 1.19 hides the cycle

   An implementer who takes the sections in the order the needs lines give reaches 1.19 before 2.5 and cannot carry it out: both its definition of an implementing tape and its route of (b) use objects that only 2.5 defines. The route of 1.19(b) (line 158) says so in its own words: a further implementing tape "does not raise it because every test of ts already meets its target in the local world (c, t, E), and a test whose target is met is bought at fee 0". Local worlds, the value of a word in one, and its profile (what "meets its target" is measured in) are defined in 2.5 (lines 220–226), and the needs line of 1.19 (line 160) does not list 2.5. The definition has the same dependence: 1.19 calls an implementing tape "the probe tape prepared for its test followed by its final tap … not unfolded here", and in the library a prepared probe is a structure quantified over all local worlds (OAI26lib RC/Virtual/Probe.lean, Prep, whose field spec ranges over every world W on every finite nonempty set mapped onto α and gives an equality of the engine's costs in W and an output of W), and Impl.dup_le, which the route names, is proved through Impl.pass, a statement about the profile of a world (RC/Virtual/Implement.lean, Impl.pass and Impl.dup_le). In the other direction 2.5 needs 1.19 (line 250) for Passes, endpoint, Amplifies and the lift (c). So 1.19 → 2.5 → 1.19. The section check reports no cycle only because the edge 1.19 → 2.5 is not written; were it written it would be one. The mathematics has no cycle: the paragraphs of 2.5 from "Naming" to "Values and profiles" use no test and no quote, and only "Passes, Shines and Amplifies" and (c) use 1.19.

   The smallest repair that makes the order true gives those definitions a place that both sections can need. Move the definition paragraphs "Naming", "Local worlds and taps", "The evaluation algebra", "Supports and projections" and "Values and profiles" of 2.5 into a section of their own in Layer 1 with a new id (1.20, say; its needs are those 2.5 lists for them: ActivationOfProjectedProductsPartIII §3.15, PressureLawsAndTaggedPacketsPartV §2.3, PressureLawsAndTaggedPackets §1.3, PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5, PressureLawsAndTaggedPacketsPartIII §1.1); add it to the needs lines of 1.19 and 2.5; keep 2.5 with its id, its remaining definitions and its statements (a)–(d). Checked on the instance that shows the defect: with that section in place, the route of 1.19(b) uses only 1.19(a), the new section and the engine law, and 2.5 needs 1.19 and the new section, with no edge back. The Numbering table, the Scope paragraph and the Dependencies paragraphs of Layers 1 and 2 follow. No statement changes.

2. **F02** (P2) Five sections are stated with objects of ActivationOfProjectedProductsPartII §4.14 and their needs lines do not list it, so the section check does not read that supplier at all

   3.9 (activation problems and groupings), 3.10 (boxes and dens), 3.11 (tangents), 3.13 (ranges and groupings) and 4.14 (ranges, validity of groupings) use §4.14 of that roadmap in their statements or routes; their needs lines (388, 412, 443, 504, 548) omit it, and the Conventions bullet "Needs lines and Dependencies" (line 41) sends the reader to two prose paragraphs instead. Both passes of the first round raised this, and the repair left it because the supplier was then only a design on the board, so that the citation could not be resolved. That has changed: ActivationOfProjectedProductsPartII is now an open pull request that adds the roadmap, and I read its §4.14 at that head (clauses (a), (c), (d), (e) and the boxes of its Conventions state what is used; table below). The consequence is measurable. At this head the section check lists the eight suppliers it read and ActivationOfProjectedProductsPartII is not among them: the edge from this roadmap to that one is invisible to the tool that orders the sections. On a copy of the README with "ActivationOfProjectedProductsPartII §4.14" appended to those five needs lines, the same check reads that roadmap at its open head and reports 0 findings.

   The repair is the one the first round described: add "ActivationOfProjectedProductsPartII §4.14" to the needs lines of 3.9, 3.10, 3.11, 3.13 and 4.14, add it to the first Dependencies sentence of each in Layers 3 and 4, and delete the Conventions bullet "Needs lines and Dependencies" with the two "also use" paragraphs (lines 523 and 684), which then say nothing the needs lines do not.

**Summary.** Two findings (P2), both about the order of supply and neither about the truth of a statement. The section added in the first repair, 1.19, defines implementing tapes and proves that quotes are well defined by means of the local worlds and profiles of 2.5, while 2.5 needs 1.19, and the needs line of 1.19 does not show it (S01). Five sections are stated with objects of ActivationOfProjectedProductsPartII §4.14 and keep that citation off their needs lines, for a reason that held at the first repair and no longer holds (S02). One small correction. Every repair of the first round that was applied is in place and introduced no false statement; every statement, Check and constant recomputed below holds; the filed text is carried without departure.

Source independence: 11 passages compared with 2 sources (7 docstrings and structures of OAI26lib: Bank, ATest, Meets, Impl, quote, depth, Good.Ready; 4 paragraphs of OAI26TSF: Definition 8.44 with Theorem 8.45 and its rules, the opening of §8.6.2, the paragraph on p. 212 with the copy distance, Definition 8.61 with Assumption 8.62), none shared, the longest common runs being names of objects; largest share OAI26lib, cited in 19 of 19 sections (OAI26TSF in 9 and in the consumers); contents compared with OAI26lib: it has no table of contents, its seven folders (Weave, Chorus, Bank, Prism, Mist, Hoist, Radar) are spread over four layers with Bank/API.lean in Layer 1 and the tests and quotes of RankCircuits in 1.19, and the needs lines force the order of the layers except 2 and 3: independent.

Research link: the bank class, light with its beacons, and the radar are the interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on Tate–Shafarevich groups (OpenAI, 2026); README, Downstream consumers, and OAI26TSF pp. 203–204, 207, 212 and 222, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: Bank, earn_literal, pool_bank, from_scene, Light, Beacon and Radar are declarations of openai/math (2026, unrefereed), which I opened. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are the roadmap's generalisations of carried statements.

## The first round's remarks at this head

| remark of round 1 | state | witness at this head |
| --- | --- | --- |
| pass b, F01 (P2): the bank inequality is over every normed field, its tests and quotes only over ℂ_p | repaired | 1.1(c), line 61: "Let 𝔽 be a normed field … f_i : α → 𝔽 … the tests over 𝔽 … (1.19(a); for 𝔽 = ℂ_p the tests of PressureLawsAndTaggedPacketsPartIII §1.2(a))"; new section 1.19 (lines 138–168) with tests, Valid, Meets, implementing tapes, quotes and (a)–(c); 2.5 line 232 cites 1.19 for Passes and endpoint. The library has each at that generality (table of locators below). The repair brought S01. |
| pass b, C01: Ready and the fit were stated for the beat log 2/8 and used at every beat | repaired | 4.14(c), line 539: "For B good at some beat (3.13(c); …)"; 4.14(d), line 541: "If B is good at some beat b … J fits the desk … with threshold 2b, which is desk(d) when B is good (b = log 2/8)"; route of 4.17(f), line 638, cites 4.14(d). Recomputed below. |
| pass a, C03 and pass b, C02: the reason given for "{p_∗ > 0} is not a momentum cell" | repaired | 3.10, Checks, line 421: "a cell that does not contain 0 avoids a neighbourhood of 0 … Its Λ-mass is infinite, as is that of the cell Mom, so the mass alone does not tell cells from other sets." |
| pass a, C02: the ring of the Check of 1.2 | repaired | line 108: "at x = (1, 1) in A = ℤ". |
| pass a, C04 and pass b, N01: the Lean file's opening sentence | repaired | module docstring: "None of the roadmap's headline theorems is statable at the pins … the file states, with `sorry`, the one step of their proofs that is statable there." |
| pass a, N01 and pass b, N02: two roadmaps named as if readable | repaired | lines 35 and 43: "the planned ActivationOfProjectedProducts", "the planned SimultaneousArithmeticRealizationPartV". Neither has a folder on main or at an open head today. |
| pass a, N02: the Check of 2.8 on the constant engine | repaired | line 359 cites PressureLawsAndTaggedPacketsPartIII §1.3, Checks. |
| pass a, C01 and pass b, C03: ActivationOfProjectedProductsPartII §4.14 missing from five needs lines | not repaired; the repair's reason has lapsed | S02. |
| pass b, N03: the merge order lists Part V before this roadmap | no edit asked of the package | unchanged; no edge of this README points upward. |

## C01 — "What is used of it is the Statement below" is not all that 2.5 uses of implementing tapes

1.19 (line 142) says of the construction of implementing tapes that what is used of it is (a)–(c). The route of 2.5(c) (line 247) uses two further facts: that the presence of an implementing tape of held tests "makes every later profile meet their targets" (the library's Impl.pass) and that such tests "are free once they pass in every extension" (Impl.dup_le). Neither follows from (a)–(c): the tape that is always empty satisfies (a)–(c) for an engine and makes no profile meet anything. Once S01 gives local worlds and profiles a section that 1.19 can need, state the two facts in 1.19 as (d) and (e), with those locators, and cite them in the route of 2.5(c); until then the sentence would read true as "what is used of it is the Statement below and the two facts named in the route of 2.5(c)".

## Supplier citations

Read at main (none of these roadmaps is on main) and at the open heads the section check names, with ActivationOfProjectedProductsPartII read at its open head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 2.5, 3.9, 3.13 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | "Chunks, fleets, wet rates and payoffs" |
| 1.2, 1.19, 2.4, 2.5, 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | cages and hydro engines; (a) a cage on every family of windows; rows R(S, L) |
| 2.8 | ActivationOfProjectedProductsPartIII §3.16 | yes | yes | (a): K a field, L normed of characteristic 0, nominal inner datum; equivalently every prime, v : K → ℂ_p and representative of fin(v) |
| 1.1, 1.2, 1.3, 1.19, 3.9, 3.10, 3.11 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes, frames, cells |
| 1.1, 1.3, 3.9, 4.14 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ, masses, moments |
| 1.2, 2.5 | PressureLawsAndTaggedPackets §1.3 | yes | yes | signal models and the laws of projections |
| 4.15 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | ghosts; worlds; the world rules |
| 4.17 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 1.1, 1.19, 2.4, 2.5, 4.15, 4.16 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | sites, configurations, holding, costs |
| 1.19, 2.4, 2.5 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | engines over rows at v : K → L; the law mono_tap is named there |
| 2.8 | PressureLawsAndTaggedPacketsPartII §§1.4, 1.13, 2.7, 2.9, 3.10 and 3.11 | yes | yes | means; modular prices; formulas; the product formula from modular prices; inner tolls; costs from a formula |
| 1.19, 2.5, 4.15 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | realizable profiles, words over every normed field, compactness |
| 1.1, 1.19, 4.15, 4.17 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes, over ℂ_p | tests, Valid, Meets as 1.19 reads them over 𝔽; the clauses base, mono, model, wall, test, add_test and copy_bit read word for word against 4.15 and 4.17 |
| 1.19, 2.8 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes, over ℂ_p | pools, implementing tapes ("the library's … not unfolded"), quotes, the three API facts; route of (a), step 1, which the Check of 1.19 cites |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | the ghost ring |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | "(d) WAPI holds." |
| 1.3, 3.9, 3.10, 3.13, 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | slope sectors and their mass |
| 1.2, 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (b): an action of S over a commutative ring K on a commutative K-algebra, the laws of signal models and no norm |
| 1.3, 3.11, 4.14 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (c) the image of Λ under x ↦ a·x is a·Λ; (d) Λ({‖x‖ > s}) < ∞ |
| 2.8 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | scenes with modular prices |
| 4.18 | ArithmeticTensorProductFormulaPartX §§3.3 and 4.2 | yes | yes | the star scene; (a′) modular prices for every set of axes |
| 3.9, 3.10, 3.11, 3.13, 4.14 (Dependencies paragraphs only) | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | (a) problems and range at (p + q)_∗ = 1; (c) groupings, valid when edge holds exactly when E holds of the groups; (d) cites Part III §2.18; (e) tangent(c, z) = 2cz − c² with 2·abs(z − c) < abs(c − c′) ⇒ tangent(c′, z) < tangent(c, z); box(c, w) in its Conventions (S02) |

Direction check: `depcheck: 134 roadmaps, 645 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Section check: `sections: 0 finding(s) against 2860313376ca (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the citations read at the heads of the open pull requests that add ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPackets and its Parts II, III, IV and V, and ArithmeticTensorProductFormulaPartII and PartX. It reads only what the needs lines write, which is why S01 and S02 do not show in it.

## Declarations and targets

| item | context | values computed | result |
| --- | --- | --- | --- |
| `exists_one_le_linearMap_of_isCompact_lexPos` (Suggested.lean; README 3.12(c)) | no section variables; `n : ℕ` explicit, `K` implicit, `hK`, `hpos` explicit; elaborated type `∀ (n : ℕ) {K : Set (Fin n → ℝ)}, IsCompact K → (∀ x ∈ K, toLex 0 < toLex x) → ∃ f, ∀ x ∈ K, 1 ≤ f x` | n = 0: the one vector is 0 and `toLex 0 < toLex 0` is false, so K = ∅. n = 1: K compact in (0, ∞) has minimum m > 0 and f = x/m. n = 2: on K ∩ {x₀ = 0}, x₁ ≥ m > 0; B = 2/m gives B·x₁ > 1 near it, x₀ ≥ δ > 0 on the rest, where B·x₁ ≥ −C, and A = (1 + C)/δ serves. K = {(0, 1, 0)} ∪ {(1/m, −1, 0)}: β ≥ 1 and α/m − β ≥ 1 for all m is impossible | true as typed; equals 3.12(c); not in the pinned Mathlib or Tau Ceti; not a one-step consequence of the library |
| 1.1 | S, C, F, G; 𝔽 normed, α finite nonempty in (c); K a number field and ℂ_p in (d) | Check: 1 ≤ 4·0.01·25 = 1, payoff 0.8, credit 1.6; 4·0.01·24 = 0.96 < 1. (c) against the library: full = (C, U(i), 0, leaf f_i, d, 0), ask = (C, Z(j), 0, song_j, h_k, 0), song over the pairs with edge(j; tag i, tag i′) of products of cut leaves | holds |
| 1.2 | A commutative ring; ultrametric normed ring in (iv); action over a commutative ring in (b) | (i) I = {1, 2}, φ constant: (1 + 1)² = 4 against 1 + 1 = 2 in ℤ. (iv) in ℂ_2: 1 − 9 = −8 of norm 1/8; (9/4)² − (1/4)² = 5 of norm 1 with the norm of 9/4 equal to 4. (b) second claim: upper part plus a point of {q₁ > −a/4} lies in {q₁ > a/4}; two lower parts sum into {q₁ < a} | holds |
| 1.3 | window with compact closure | (d): a_σ + a_τ − b_ζ = m_σ + m_τ − n_ζ, the shifts cancelling; kept hits within 3·δ/3; other present hits ≥ d − δ | holds |
| 1.19 | 𝔽 normed field, K a field, v : K → 𝔽, α finite nonempty | (a) ts = ∅: the empty tape; (b) at ts = ∅ the only implementing tape is empty; (c) E ≡ ±∞: equality. Wrong model "always the empty tape": satisfies (a)–(c) (C01). Library: Impl, implement_fresh with a finite set to avoid, Impl.physical, Impl.uniq and quote_lower under Valid, for a normed field L, a field K and v : K →+* L | statements hold; order of supply S01 |
| 2.4 | 𝔽, K, v, R(S, 𝔽), E, c good | (a) at the empty command: Reach(b, β, true) ⇔ cost(b) ≤ β | holds |
| 2.5 | as 2.4 | Check: α = {1, 2} with no record at core(x): the two retractions send the leaf (1, 0) to the constants 1 and 0 | holds |
| 2.6, 2.7 | good J fitting L, lens with route, stage | (e): tickets (has, q + cap, 0, h) and (has, p, 2a, 2b − 2δ) have midpoint (has, (q + cap + p)/2, a, b + h/2 − δ); with (kept, p, 2d′ − a, 4d′ − b − δ) the midpoint is (kept, (q + cap + 3p)/4, d′, 2d′ + h/4 − δ); (d) gives 4p + 4·payoff ≤ q + cap + 3p. Check: (6, 1, 2.375), (2, 1, 1.875), midpoint (4, 1, 2.125) | holds |
| 2.8 | K a number field, v : K → ℂ_p | (a): p_i + credit ≤ q_i + cap for each i, real and bounded; a monotone, additive, normalised mean keeps it | holds |
| 3.9, 3.10 | ι finite, Mom | tints (10⁻⁶, 10⁻⁶, 10⁻¹², 0) good, (…, 2·10⁻¹², 0) not; ι = ∅: box [1, 2] of mass 1/2 offers (1 − q)/4 | holds |
| 3.11 | good tint | n = ⌊692800.6⌋ = 692800; c_(n−1) = 2·e^(−0.0002469) = 1.999506 ≤ 1.999968; (1 + 100q)(1 − 500q) = 1 − 400q − 50000q²; 2 ≤ (2 − 32q)(1 + 32q) ⇔ q ≤ 1/32; (1 + 32q)(1 − 2q) = 1 + 30q − 64q² > 1 + 10q; (b): (c_i + c_k)·20qh < 2qh contradicts c_i + c_k ≥ 2; (d): the first coordinate is 0 once i = j = k | holds |
| 3.12 | ℝ³ and ℝⁿ | f = 21x₁ + 4x₂ + x₃ on (0, 0, 1), (1, −5, 0), (0, 1, −3): 1, 1, 1 | holds |
| 3.13 | chart a, problem A, beat b > 0 | credit = b·(1 − 2q)(1 − 20q)·n·Σ fuel; 692800·0.999978/692454 = 1.000478; threshold c_i(1 − 2q)b ≤ 2b and ≤ b·p_∗ on the z-zones | holds |
| 4.14 | sector K with an interior slope; B good at some beat | Check: (log 2/0.1)·0.05 = 0.346574 < 0.693147. (d): (1 + 10q)(1 − q) = 1 + 9q − 10q² ≥ 1 + q; (2 − 10q + 2q²)(1 + q) = 2 − 8q − 8q² + 2q³ ≤ 2; p′_∗ ≥ (1 + q)δ − d > δ; p_∗ > (1 + 10q)(1 − (1 + q)q) − q² > 1; no beat clause used; fit: h_k ≤ 2b, 2b > 0, cone ⊆ halo | holds at every beat |
| 4.15 | prime p, band of ratio p, d·b_b ≤ log p | at p = 2, b = (1, 2): d ≤ log 2/2 = 0.346574; the radar's d·b_b = 4·beat = log 2/2 | holds |
| 4.16, 4.17, 4.18 | v : K → ℂ_2, and v : K → ℂ_p with b, dep admissible | p·log 2/4 − log p at 2, 3, 5, 7, 11, 13, 17: −0.347, −0.579, −0.743, −0.733, −0.492, −0.312, +0.113. (c) at p: chord = air + Σ echo + p·m in ℤ, norm of p equal to 1/p, 2b ≤ log p/p ≤ log p. (e) at p: slack −2b + dep·q₁ ≥ 0 on band_p; target after slack 2b + 0·r, the Full test; fee = −2b·mass + dep·moment; loss_p(d) = Σ(dep·moment(area_p) + d) → Σ dep·log p·mass. Theorem: H(c + In) ≤ H(c + Out) − credit + loss(d), and loss(d) → toll. Toll at 2: (log 2)²/4 = 0.120113; p = 3: log 3/18 = 0.061034, 9b = 0.549306 ≤ log 3 | holds |

## Verified sound

- Declarations read: 1 of 1 in Suggested.lean, with its elaborated type compared with 3.12(c); no section context, no `set_option`, no sorry'd data, `theorem`; four Mathlib imports. Headline theorems (2.7(f), 2.8(b), 3.13(b) and (d), 4.17 with (f) and 4.18): each is named in the module docstring as not statable, with the carriers it lacks, and none of those carriers is in the pinned libraries.
- Targets read: all 19 sections with every clause, the Conventions, the consumers, the scope and the contracts.
- Locators verified this round: OAI26TSF, 8 (Proposition 8.43 on p. 203; Definition 8.44, Theorem 8.45 with its rules and hM(1 − M/B) on p. 204; §8.6 on p. 205; s = log p/(2p²) on p. 207; the copy distance sp/a on p. 212; Definition 8.61 with hA(1 − A/M) and Assumption 8.62 on p. 222). OAI26lib, 9 files opened and 35 declarations found where the README puts them: Bank; ATest, Meets, ATest.Held, Valid; Impl, implement_fresh, implement, Impl.physical, Impl.pass, Impl.mono, Impl.dup_le, Impl.dup, Impl.uniq_disj, Impl.uniq; quote, Impl.quote, quote_lower; Prep; song, full, ask, Full, Ask, full_valid; Passes, enter, pay_pass; depth, band, area, moment_limit, desk, fits; Coast, joins, Good.Ready. The statement of the first repair that quote_upper and quote_test need the library's Integral v is right (RC/Virtual/Quote.lean), so leaving them out of 1.19 is right.
- Checks tested: 13 recomputed (1.1 scalar chunk, 1.2 both, 1.19, 2.5 retraction, 2.7, 3.9 tints, 3.10 box, 3.11 bins, 3.12 form and non-closed set, 3.13 credit, 4.14 halo, 4.16 admissible beats, 4.17 toll and constants at 3); none false, none vacuous.
- Sibling citations checked: 22 rows above, each cited heading opened at its head, and the clauses quoted in the notes read.
- Policy: the pull request changes only the package folder; no supplier addition (the list is empty) and no gap; no pull-request number, line locator, machine path or `lemma` in the README or the Lean file.
- Ownership: implementing tapes and quotes are stated elsewhere only in PressureLawsAndTaggedPacketsPartIII §1.3, over ℂ_p; that roadmap is an open pull request, so 1.19 standing here with the sentence saying where it belongs is right.
- Filed text: 17 sections compared, with the Scope, Notation, "Why it matters" and sources fields (board issue 41538); departures: none. §1(c) and §5 are carried as corrected by the first round's finding on the normed field (pass b, F01), which I checked against PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3 and the library: the filed form is the case 𝔽 = ℂ_p. §14(c) and (d) are carried with the filed form as the case b = log 2/8. The repair S01 asks for moves definitions of the filed §5 into a section of their own and changes no statement of it.

## Not verifiable

- The proofs behind "proved in the collection's Lean development": the library was read as text, not built.
- OAI26lib RC/Virtual/Names.lean and the body of Probe.lean beyond the structure Prep were not reread this round; the first round's pass compared them.
- The second Check of 3.9 was checked on its score conditions; I did not construct the sets.
- Ownership against open pull requests was checked for the heads given; no other roadmap states stencils, banks, beacons, halos or the radar.

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are in the repository openai/math under Apache-2.0 with the copyright placeholder unfilled, machine-written and unrefereed (sources.toml, both entries); the one Lean declaration here has no counterpart of the same name or binders in that library (AX/Prism/Height.lean treats ℝ × ℝ × ℝ).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7a274c5c82abc8fc158c368e7bcb7b7843790f4a", "job": "RT-ActivationOfProjectedProductsPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
