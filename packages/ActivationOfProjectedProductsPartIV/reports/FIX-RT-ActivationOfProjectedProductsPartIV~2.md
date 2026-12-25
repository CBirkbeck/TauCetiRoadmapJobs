# FIX-RT-ActivationOfProjectedProductsPartIV~2

This report covers red-team round 2, passes a and b. Each pass raised two P2 findings, and the two passes overlap:
- F01 of both passes: a hidden needs cycle between 1.19 and 2.5.
- F02 of both passes: ActivationOfProjectedProductsPartII §4.14 is missing from five needs lines.

Both are repaired. The small corrections 2a/C01, 2a/C02 and 2b/C01 are applied (section near the end). No statement of a headline theorem changes.

## RT-ActivationOfProjectedProductsPartIV~2a/F01, RT-ActivationOfProjectedProductsPartIV~2b/F01 (P2) — applied differently

Old → new: 2.5's definitions of local worlds through blocks, which 1.19 used without citing them → a new section 1.20 that both 1.19 and 2.5 cite. In 1.19, "not unfolded here" → the prepared probe stated as a property, with new statements (d) and (e). 2.5 is retitled "Dials and amplification".

**Verified.** Both findings hold.
- 1.19 defined an implementing tape as "the probe tape prepared for its test followed by its final tap … not unfolded here". In the library a prepared probe is the structure `Prep`. Its field `spec` ranges over every local world on every finite set mapped onto α, and states an equality of costs and the property `World.Output`, which is about evaluability, values and projections (OAI26lib line numbers in the worker's extractions: RC/Virtual/Probe.lean lines 49–71).
- `prepare` builds the probe from `Block.first` of a `Job`, then `compile` and `project` (Probe.lean lines 88–100). Those are the jobs and blocks of 2.5.
- The route of 1.19(b) used "meets its target in the local world (c, t, E)", and 1.19(a) used "physical tape", which 2.4 defines.
- 2.5 needs 1.19 for Passes and endpoint. So the true edges were 1.19 → 2.5 → 1.19, and the needs line of 1.19 hid the first one.
- The sentence "what is used of it is the Statement below" was also false. The route of 2.5(c) uses `Impl.pass` and `Impl.dup_le`, and neither follows from (a)–(c): every multiset implemented by the empty tape satisfies (a)–(c) (Implement.lean lines 72–82 and 113–130).

**Change.**
- The paragraphs Naming, Local worlds and taps, The evaluation algebra, Supports and projections, Values and profiles, and Jobs, trials and blocks move word for word from 2.5 to a new section **1.20 "Local worlds, evaluation algebras, values and blocks"** at the end of Layer 1. The Check on the separation quotient moves with them.
  - 1.20 uses no test, no quote and nothing from Layer 2.
  - "Physical tape", t ≤ u and pull-backs are now defined in the Conventions bullet on R(S, L). 2.4 cites that bullet.
- In 1.19, the prepared probe is now stated as a property, which is the library's `Prep`: physical; owns its signal; free when apart in every pulled-back local world that holds the test; once present, its signal is evaluable everywhere, has the value e_(F,U)(value of the word) at the centre, and is steep along a cutting sequence of U that has a fence of negative level. The final tap and the inductive definition of implementing tapes are written out too.
- 1.19 gains (d), which is `Impl.pass`, and (e), which is `Impl.mono` with `Impl.dup_le`. The routes of (b) and (c) now run through (e), and the route of 2.5(c) cites 1.19(d) and (e).
- Needs: 1.19 adds §1.20. 2.5 adds §1.20 and drops PressureLawsAndTaggedPacketsPartV §2.3, PressureLawsAndTaggedPackets §1.3 and `SeparationQuotient`, which moved with the text that uses them. 2.6 adds §1.20, since its old_i and tone_σ are values and projections.
- 2.5's heading becomes "Dials and amplification", the filed title. Its opening now cites 1.20.

**Why "differently".** Pass a preferred putting the local-world paragraphs into 1.19 itself, or into 2.5 before the quotes. Pass b asked for a new section 1.20 with the paragraphs from Naming to Values and profiles. I followed pass b, and added "Jobs, trials and blocks" on pass a's evidence: `prepare` uses jobs and blocks.

Both passes' instances are now covered:
- The edges are 1.1 → 1.19 → 1.20 and 2.5 → {1.19, 1.20, 2.4}, and no edge leads back. The section check reports 0 findings (below).
- The "empty tape" model is ruled out by the definition: an implementing tape of {t} contains t's final tap. It is also ruled out by (d), as the new Check of 1.19 computes.

**Pattern.** Every other reference to the moved objects now points to 1.20:
- Conventions: the Choices bullet (naming, retraction), Words with other meanings (local world) and the Numbering table (row for 1.20; "local worlds" removed from the row for §§4–8);
- 1.2's remark on evaluation algebras;
- the Summary guide and the introductions of Layers 1 and 2;
- Scope and ownership: the two bullets, and the sentence on where the local worlds come from;
- the Examples and Dependencies of Layers 1 and 2;
- the `Suggested.lean` docstring ("local worlds (README 1.20)");
- the `cited_for` of OAI26lib in `sources.toml`.

No other section uses local worlds. The profiles in 4.15 are those of worlds of PressureLawsAndTaggedPackets §1.5.

## RT-ActivationOfProjectedProductsPartIV~2a/F02, RT-ActivationOfProjectedProductsPartIV~2b/F02 (P2) — applied

Old → new: the needs lines of 3.9, 3.10, 3.11, 3.13 and 4.14 did not name ActivationOfProjectedProductsPartII → they now name ActivationOfProjectedProductsPartII §4.14. The Conventions bullet "Needs lines and Dependencies" is deleted, and the Dependencies sentences follow.

**Verified.**
- ActivationOfProjectedProductsPartII now has an open pull request that adds the roadmap. At its head, §4.14 states activation problems and their ranges (a), groupings and their validity with `box(c, w)` "as in Conventions" (c), and the citation of chunks and fleets (d). It also states the knots and tangent(c, z) = 2cz − c², with 2·abs(z − c) < abs(c − c′) giving tangent(c′, z) < tangent(c, z) (e). Its Conventions define box(c, w) with full widths.
- That roadmap is earlier in the merge order. The first round's reason for keeping the citation off the needs lines no longer holds: the section check then reported `UNRESOLVED … no roadmap has that name`, and it no longer does.
- The filed needs lines carry the citation: §9 "Part II §14(a), (c), (d)", §10 "§14(c)", §11 "§14(e)" and §14 "§14(a), (c)". The filed §13 uses ranges and validity in its statement.

**Change.**
- "ActivationOfProjectedProductsPartII §4.14" is added to the needs lines of 3.9, 3.10, 3.11, 3.13 and 4.14, and to the sentences for those sections in the Dependencies of Layers 3 and 4.
- The Conventions bullet "Needs lines and Dependencies" is deleted. It would now be false.
- The two paragraphs on what each section uses of §4.14 stay, since they name the clause each section uses (pass a). Their opening "also use ActivationOfProjectedProductsPartII (Conventions)" now reads "The clauses of ActivationOfProjectedProductsPartII §4.14 that these sections use". Pass b asked to delete them; they are true and more precise than the needs lines.

The section check now reads ActivationOfProjectedProductsPartII at its open head and reports 0 findings.

## Small corrections applied

- **2b/C01** (also part of 2a/F01): the two facts that 2.5(c) uses of implementing tapes are stated as 1.19(d) and (e), and 2.5(c) cites them (section above).
- **2a/C01:** 4.16 used depth(i) = 2·beat/minima(i), which 4.14(c) defines only when B is good at some beat (δ > 0).
  - Old: "Let B be a beacon for (A, a), C a coast of B, …".
  - New: "Let B be a beacon for (A, a) that is good at some beat (3.13(c)), so that its depths depth(i) are defined (4.14(c)), C a coast of B, …".
  - 4.16(a) keeps its own beacon at beat b with depths dep(i) as data. 4.17 assumes good beacons already, and ActivationOfProjectedProductsPartV uses 4.16 only with them.
- **2a/C02:** the Choices bullet now counts four definitions with a choice. The new one: "the implementing tape in a quote (1.19), on which the quote can depend only at a pair (c, ts) that is not valid (1.19(b)), and the statements here use quotes at valid pairs only".

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.19, prepared probe against `Prep` | the three fields; Apart for surjective g | physical = `Physical p`; owns = vars z ⊆ used p; for surjective g, used(g*p) = used(p) (`used_copy`), so "g*p and u′ share no variable" is `Apart W.tape p`; Output = evaluable at every x, val at centre = e(F, U, value of the word), and a path with Keeps and Away | same object | stated |
| 1.19, implementing tapes against `Impl` | ts = ∅; {t}; {t, t} | ∅: only the empty tape (zero, or add of two empty implementations, 0 + 0); {t}: p₀ + final, nonempty; {t, t}: p₁ + p₂ apart | same relation | stated |
| 1.19(d) | ts = ∅; a test that c′ does not hold; d = 0, h = 5 | ∅: vacuous; unheld: no claim (`Impl.pass` asks Held); d = 0: abs(value of w cut V) ≤ e^(−5) ≈ 0.006738 for every cell V ⊆ U | true; the wrong model "empty tape" would force norm 0 at every h, refuted by a norm m > 0 at h > −log m (m = 0.5: h > 0.693147) | added, with a Check |
| 1.19(e), first claim | E′ ≡ +∞; E′ ≡ −∞; ts = ∅ | +∞ ≤ +∞; −∞ ≤ −∞; ∅: p = empty, equality | true | added |
| 1.19(e), second claim | us = ts, q = u; us not containing t | q = u: `Impl.dup` gives equality; t ∉ us: no claim (`Impl.dup_le` asks t ∈ us) | true | added |
| 1.19(c) from (e) | world (c, empty tape, E), c valid | valid ⇒ good, empty tape physical, every test held: E(c, 0) ≤ E(c, 0 + p) | true | route |
| 1.19(b) from (a), (e) | t, t′, t″ apart | (c, t, E): E(c, t + t″) = E(c, t); (c, t″, E): E(c, t″ + t) = E(c, t″); t + t″ = t″ + t as multisets | true | route |
| 1.20, does it need 1.19 or Layer 2? | each of its six definition paragraphs and its Check | no test, quote, log or stage; "physical tape" from the Conventions; fences from ActivationOfProjectedProductsPartIII §3.15 | no edge back | new section |
| 2.5 after the move | voices, dials, rehearsals, Passes, Amplifies, (a)–(d) | uses 1.20 (A_(W_u)(0), guards, regions, values, jobs, blocks), 1.19 (Meets, quotes), 2.4 (stage, logs) | needs complete | needs |
| 3.9–4.14 against ActivationOfProjectedProductsPartII §4.14 | the five sections | 3.9: (a), (c); 3.10: box(c, w) (Conventions, in (c)); 3.11: (e) with 2·abs(z − c) < abs(c − c′); 3.13: range [(1 − q)δ, (1 + q)δ] and validity; 4.14: same | stated there | needs |
| 4.16 with "good at some beat" | δ = 0; δ = 10⁻¹², q = h = 10⁻⁶ | δ = 0: depth of a Y-wire is 2·beat/0, undefined, now excluded; δ = 10⁻¹²: depth = 2·0.086643/10⁻¹² = 1.73287·10¹¹ | defined | hypothesis |
| Choices, fourth item | invalid c | without validity, `Impl.uniq` does not apply, and the library's `quote` takes a chosen tape | true | added |
| `exists_one_le_linearMap_of_isCompact_lexPos` | unchanged; `#check @` | `∀ (n : ℕ) {K : Set (Fin n → ℝ)}, IsCompact K → (∀ x ∈ K, toLex 0 < toLex x) → ∃ f, ∀ x ∈ K, 1 ≤ f x` | as 3.12(c) | docstring only |

## Citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | ActivationOfProjectedProductsPartIII §§2.18 and 3.15 | yes | yes | unchanged; only the remark now names 1.20 |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (b) normals and actions over a commutative ring |
| 1.2 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes | yes | cells and cuts; signal models and the laws of projections |
| 1.19 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells, and the cut of U by (x, c), with c ≠ 0 when 0 ∈ U; used for the cutting sequence |
| 1.19 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | holding; extras tap(z, p) with p a sequence of pairs (site, score), tapes, pull-back of tapes, the law mono_tap |
| 1.19 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 1.3 | yes | yes, §§1.2 and 1.3 at ℂ_p | words over every normed field (1.1); the ℂ_p tests and implementing tapes that 1.19 reads over 𝔽 |
| 1.19 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | fences (u, γ) with side {⟨u, k⟩ < γ}; west(ϱ) = (−H, −ϱ); rows R(S, L) of its Conventions |
| 1.20 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes | yes | frames, cells, site_F; the laws of the projections of a signal model |
| 1.20 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | good configurations, holding; tapes, Has, extras, engines over R at v |
| 1.20 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | words on α over L, with w∘f "leaves composed with f"; signal models over L |
| 1.20 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (b) actions of a scene over a commutative ring |
| 1.20 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | fences and sides |
| 2.4 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | rows and engines; unchanged |
| 2.4 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | unchanged |
| 2.5 | ActivationOfProjectedProductsPartIII §§2.18 and 3.15 | yes | yes | Wet, payoff; cages, spawn, emit, hydro engines |
| 2.5 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | holding; Mix_(1/2) |
| 2.5 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | words |
| 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | (a) a cage exists on every family of windows |
| 3.9 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | (a) problems with sectors s_X, s_Y, s_Z and edge; (c) groupings X′, Y′, Z′ with relation E |
| 3.9 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | chunks, fleets, Wet |
| 3.9 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | cells; Λ |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | sectors, cones, faces |
| 3.10 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | box(c, w) with full widths, "as in Conventions" in (c) |
| 3.10 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) interiors, (c) density |
| 3.11 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | (e) tangent(c, z) = 2cz − c² and the comparison |
| 3.11 | PressureLawsAndTaggedPackets §1.1 | yes | yes | dilates of cells |
| 3.11 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (c) dilation of Λ, (d) finite mass |
| 3.13 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | (a) range; (c) valid groupings |
| 3.13 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | fleets, payoff |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | sectors, mass(K) |
| 4.14 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | (a) range at (p + q)_∗ = 1; (c) validity: edge exactly when E holds of the groups |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) closed cones, face inequalities; (c) polar form |
| 4.14 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ of a slab |
| 4.14 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (d) finite mass |
| 4.16 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes | yes | holding passes to c + x; costs; unchanged |

## Checks

- **Elaboration.** `lake env lean packages/ActivationOfProjectedProductsPartIV/Suggested.lean`, run from the content checkout, gives the one expected warning `declaration uses 'sorry'` (line 67) and no error. Only the docstring changed.
- **`#check`.** `#check @exists_one_le_linearMap_of_isCompact_lexPos` on a scratch copy gives the type in the table above. It matches 3.12(c), and no binder was lost.
- **Dependency check.** `depcheck: 134 roadmaps, 645 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check.** `sections: 0 finding(s) against c240c0df20d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. It read the roadmaps that are not on main at the heads of their open pull requests: ActivationOfProjectedProductsPartIII (#8480), PressureLawsAndTaggedPackets (#7656), PressureLawsAndTaggedPacketsPartII (#8410), PressureLawsAndTaggedPacketsPartIII (#8415), PressureLawsAndTaggedPacketsPartV (#8425), ArithmeticTensorProductFormulaPartII (#7877), PressureLawsAndTaggedPacketsPartIV (#8422), ArithmeticTensorProductFormulaPartX (#8408) and, new this round, ActivationOfProjectedProductsPartII (#8982).
- **Full gate on a scratch copy** of the three package files: every count is 0 except `git=1`. The copy is not a git repository; that is the only cause.
- **Gate failures listed in the brief.** None.

## For the maintainer

- **Section ids.** New section 1.20; no id changed. 2.5's heading lost "Local worlds" (now "Dials and amplification", the filed title). No roadmap cites the old heading or its anchor. ActivationOfProjectedProductsPartV cites 1.1, 1.2, 2.8, 3.9–3.13, 4.14, 4.16 and 4.17; none of these changed meaning, and 4.16 now says that its beacon is good at some beat.
- **Where 1.19 and 1.20 belong.** Both stand where 1.19 already stood, under the same reasoning. Tests, implementing tapes and quotes over a normed field belong to Layer 1 of PressureLawsAndTaggedPacketsPartIII, which is still an open pull request. The scope of that roadmap leaves the local worlds to this roadmap. Ownership: `roadmaps grep` finds local worlds and prepared probes only in this package and, by locator, in the route of PressureLawsAndTaggedPacketsPartIII §1.3.
- **Merge order.** The new needs edge to ActivationOfProjectedProductsPartII points to a roadmap earlier in the order, so this roadmap now also waits for it, as its Dependencies paragraphs always said.
- **Plan and additions.** `design/plan.json` (gaps: none) and `additions.json` (no additions) are unchanged.
- **Sources.** No new source and no missing text. The OAI26lib files read this round, all at commit 25d68c0 under the existing key, were Probe, Implement, Acquire, Pull, Fence, Block, Evaluation, Value and Names.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Statement and topic (Notation) | Conventions | Reworded. The bullet "Needs lines and Dependencies" is deleted (2a/F02, 2b/F02). Physical tapes, ≤ and pull-backs are now stated in the Conventions, as the filed §4 states them. The Choices bullet gains the quote (2a/C02). |
| §2 Chords and products that miss a window | 1.2 | Same statement. A remark names 1.20. |
| §4 Stages, reaches and the midpoint step | 2.4 | Same; the sentence on physical tapes points to the Conventions. |
| §5 Dials and amplification | 2.5 and 1.20 | Moved. The filed definitions of local worlds through blocks are 1.20, word for word as before (2a/F01, 2b/F01). Voices, dials, rehearsals, Passes, Shines, Amplifies and statements (a)–(c) stay in 2.5, under the filed title. 2.5 continues to carry "corrected: RT-ActivationOfProjectedProductsPartIV~1b/F01" for the citations of tests and quotes, which go to 1.19. |
| §6 Reels, tunes and rigs | 2.6 | Reworded: its needs line adds 1.20. |
| §9 Tints, spots, facets, prisms and light | 3.9 | Same. Its needs line now carries the filed "Part II §14" as ActivationOfProjectedProductsPartII §4.14. |
| §10 Momentum cells and boxes | 3.10 | Same; the needs line likewise. |
| §11 Bins and zones | 3.11 | Same; the needs line likewise. |
| §13 Beacons and the shine theorem | 3.13 | Same. Its needs line adds ActivationOfProjectedProductsPartII §4.14, whose range and validity the filed statement uses. |
| §14 Halos, first moments, coasts and the desk of a beacon | 4.14 | Same. The needs line carries the filed "Part II §14(a), (c)". |
| §16 Cabins, shields and the radar statement | 4.16 | corrected: RT-ActivationOfProjectedProductsPartIV~2a/C01. Filed: "Let B be a beacon for (A, a), C a coast". Now: "Let B be a beacon for (A, a) that is good at some beat (3.13(c)), so that its depths depth(i) are defined (4.14(c)), C a coast". The filed toll and In use depth(i), which the filed §14(c) defines only for a good B. |

## Beyond the filed text

- Section 1.20, which holds the filed §5 definitions of local worlds through blocks as a section of its own.
- In 1.19: the prepared probe and the final tap stated as properties; the inductive definition of implementing tapes; statements (d) and (e); the Check "A test needs its final tap".
- The fourth item of the Choices bullet, and the Numbering-table row for 1.20.

## Doubts about the filed text

None new. The filed §16 uses depths that the filed §14(c) defines only for good beacons. The small correction 2a/C01 settles that, and the row above records it.

## Untrusted text

Nothing I read asked me to run commands, change files, contact services or change how I work. I read the two reviews, the filed text, the supplier READMEs at their heads and the cached OAI26lib extractions.
