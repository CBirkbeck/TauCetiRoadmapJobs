<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47543#issuecomment-8113292761 -->
Review (claude) of 813790f

Verdict: accepted

**Source independence:** 23 locators and 6 further prose passages (the Summary, the five layer openings and the module docstring against the library's doc comments and the manuscripts' statements) compared with 3 sources, none shared; largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib's files: sections and files correspond (Echo ↔ 1.1–1.3, Ribbon ↔ 2.4, Harp ↔ 2.5–2.6, MM ↔ 3.7, Peer ↔ 3.8, Bench ↔ 3.9–3.10, Rig ↔ 4.11–4.13, Sleeve ↔ 4.14, Trim ↔ 5.15, ScaleOracle ↔ 5.16), the sectioning being the filed text's and the order forced by the dependency lines except for 3.7–3.8 and 5.16: independent. A roadmap of one formal development cites it most.

**Research link:** Its guard theorem and radix synchronization are inputs of the arrangement theorem that the OpenAI Math Release manuscripts (OpenAI 2026: OAI26BSD, OAI26TSF) use for zeros and rank of elliptic curves over ℚ and for finiteness of Ш; rests on the README's Summary and on OAI26TSF §§17–18, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines and every notion are carried by the OpenAI collection's Lean library (unrefereed), which meets the tests of published and personal mathematics and of importance and fit; field: number theory, mathematics; the source's author (OpenAI) is not the pull request's author.

**Summary.** The package is accepted: no finding. Every one of the 16 sections was read against the declarations of the formal library it names (all 10 files, 126 declaration names), against the filed text, and against the 13 supplier roadmaps it cites (75 grouped citations, all resolved); the Lean file elaborates with no message and states nothing, which is right, since none of the four headline theorems is statable at the pins. There are four small corrections and two format notes, none blocking.

## C01 — On the prerequisite lines seven suppliers are cited without the section sign, and while those suppliers are absent from the tree the section check reads none of these citations

A reader of the check's result ("0 findings") would take the 16 `*Needs:*` lines and the five Dependencies paragraphs as verified section by section; for seven suppliers they are not read at all. The Conventions (the paragraph after the suppliers' table, line 49) say that HyperfiniteLengthCategories and its Parts II, III and V, VerticalFluxReduction, RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII are written "without the section sign" on those lines. I restored the sign on one line of a scratch copy (the prerequisites of 5.16, written as `HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 5.14; HyperfiniteLengthCategoriesPartV §1.1`) and ran the section check: it then reports those four citations, and twelve more of HyperfiniteLengthCategoriesPartII on other lines, as unresolved ("no roadmap has that name"), where the package's text gives none. So the unsigned form is not resolved, it is unread, as long as the supplier has no folder on main and no pull request. The roadmap-level edges are intact: the dependency check still reports all seven suppliers when they are moved below this roadmap in a scratch order, so the merge order is not affected.

I checked the 37 unsigned grouped citations by hand against the accepted board designs instead (the table under Verified sound). The smallest change: when each of the seven suppliers has a pull request, write its citations on these lines with the sign (`RestrictionToSynchronizedIntervalsPartIII §§5.16 and 5.18`), as the six other suppliers already are, and drop the sentence of the Conventions that describes the unsigned form.

## C02 — Three Checks compute with values that no station takes, without saying that they illustrate a formula

A reader could take "For loft = 3, ports = 11" (the first Check of 4.14, line 496), "depth = 2, k = 3, N = 1 and ports = 11" (the first Check of 4.11, line 422) and "At n = 10 and E = 3" (the third Check of 5.15, line 538) for instances of the theory. They are not: loft exceeds every standard power of v(basic) ≥ 2 (RestrictionSpacesOfStationsPartII §1.1(b): 1 ≺_v(basic) loft), so loft and ports are infinite; n is infinite (T⁴ ≺_v(sharp) n with 1 ≺_v(sharp) T, RestrictionSpacesOfStations §1.7(c)); and a rig asks 1 ≺_v(G) N. The arithmetic is right in each (4·24·3·8·121 = 278 784; ⌈9⌉ + 2 = 11; ⌊10/log 2⌋ = 14 and 42 ≤ 64). One clause in each would do: "the formula, evaluated at standard values for illustration". The second Check of 1.1 already says it is about "every real loft".

## C03 — The first Check of 4.14 reads as if the link were bijective only because μ_s + cuff = ports holds exactly

In the first Check of 4.14 (line 496), "μ_s + cuff = 11 holds exactly, which is what makes link(μ_s, cuff, ports) a bijection by the section page, not only up to a tiny error" suggests that exactness is needed. RestrictionToSynchronizedIntervalsPartIII §5.17(b), which the route cites, gives bijectivity for widths with x + y =ₐ_v(sharp) w, so an equality up to a tiny error suffices; the exact equality is simply what the definition cuff = ports − μ_s gives. Would "holds exactly, so the hypothesis x + y =ₐ w of the link is met with nothing to estimate" say what is meant?

## C04 — "The noise of a pencil in RestrictionToSynchronizedIntervalsPartIII §1.2" points at a term that section does not use

In the table of words with two meanings (line 60) the evaluation leakage spill is set against "the noise of a pencil in RestrictionToSynchronizedIntervalsPartIII §1.2". In that roadmap's text the word occurs once, in the route of its §3.12 (referring back to §1.2(e)); §1.2 itself states its bounds without naming a noise. A reader who looks for the definition there finds none. Point at the place where the word is used, or describe the quantity ("the error term n of the pencil bounds of §1.2").

## N01 — "Classification: elementary, stated inline." stands in 2.4, 3.8 and 3.9 without the README saying what a classification is

The line (lines 210, 331, 362) is a label of the filed form; the Conventions explain statuses and locators but not this one. Say in the Conventions what it records, or fold it into the status line.

## N02 — The table of words with two meanings has no row for "ribbon"

A ribbon here is an internal map Gal → ℕˢ (2.4); in InterpolationAtRetainedPlacesPartIV §5.20, ribbon(s, x, y, A) is the hull of a pair zone in V(x) × V(y), on the same plates and branch families. A row for it (line 54 onwards) would spare a reader of both the confusion.

## Questions for the author

- In the last Check of 3.9 (line 360), "the library takes the band (1, 2) and thickness 1" for the fixed slot of shape: `Bench.shape` uses `default` of the stamp type, whose instance is in none of the ten files the Locators name. Which file declares it? The Check's argument does not depend on the value (any transferred standard slot has a band of standard length), so nothing hangs on the answer.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RestrictionToSynchronizedIntervalsPartIV/Suggested.lean`, run from the content repository: exit 0, no message (no `sorry` warning either: the file declares nothing). No `set_option`, no sorry'd data, one module docstring, one empty namespace. The file has no declaration, so the one-tactic probe and the `#check` comparison have no subject: 0 declarations probed, 0 padding.

**Headline theorems.** Four, from the Summary: hearing at every width (1.3), branch stability (2.6), the guard theorem with radix synchronization (4.12, 4.13(c)), the probe law (4.14(d)). Each is named in the module docstring as not statable, with the carriers it lacks. I checked the reason against the suppliers as they are: internal types, scales, length categories at a scale, plates, slots, marquees and cuts are planned in HyperfiniteLengthCategories (and Parts II, III, V), RestrictionSpacesOfStations (and Parts II, III) and RestrictionToSynchronizedIntervalsPartIII, none of which is on main; the pinned Tau Ceti has `TauCeti/CategoryTheory/Abelian/HaradaSai.lean` (finite-length abelian categories, no scale, no residue-valued dimension), as the README says. The clauses 2.4(a′) and 2.4(c′) are statable but are pointwise identities of functions into a ring; I agree that they are not headlines and that stating them would be padding.

**Library names at the pin** (16, all found; elaborated together in a scratch file with `#check @name`): `Function.invFun`, `Function.leftInverse_invFun` (Mathlib/Logic/Function/Basic.lean); `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean); `Real.log_le_sub_one_of_pos`, `Real.log_le_self`, `Real.log_nonneg` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean; `0 < x → log x ≤ x − 1`, `0 ≤ x → log x ≤ x`, `1 ≤ x → 0 ≤ log x`, as the contracts say); `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean: `Fintype.card (K →+* A) = finrank ℚ K`); `IsGalois.card_aut_eq_finrank` (Mathlib/FieldTheory/Galois/Basic.lean); `Nat.pow_log_le_self` (Mathlib/Data/Nat/Log.lean); `Fintype.equivFin` (Mathlib/Data/Fintype/EquivFin.lean); Lean core `Nat.mod_mod`, `Nat.mod_mod_of_dvd`, `Nat.testBit_eq_decide_div_mod_eq`. The README attributes no backticked name to this roadmap.

**Sources: the sample (15 targets) and 3.8.** I read all ten files of OAI26lib that the Locators name (Dense/Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim; Rebase/MM, Peer; ScaleOracle; the manifest keys the entry by Dense/Rig.lean and I read the nine others at the same commit through the sources service). Every declaration name in the 16 Locator lines exists in the file named (126 names), and for each sampled target the hypotheses of the declaration are those of the README:

| target | declaration (file) | hypotheses read in the declaration | agrees |
| --- | --- | --- | --- |
| 1.1 | Live.offstage, Extra.ports, matinee, session, jingle, voice, listen (Echo) | listen: Pages, plus slot, cues for all i; matinee and session need the marquee | yes |
| 1.2 | Hear, listen_br, Hear.low, Hear.shift, noise, Hear.step (Echo) | listen_br: full, live; low: PlusPage, plus, width x ≤ ports; shift: no PlusPage, live; step: PlusPage, live, width | yes; (b) correctly asks no plus page |
| 1.3 | Hear.ev, Hear.ver (Echo) | heard, full, live, width; ver: OK A and ht A moderate at d | yes |
| 2.4 | gate, Fit, Beat, half₀, half₁, wind, split, flat, calm_iff, unpack, CalmReel.* (Ribbon) | gate: 0 if f σ mod 2^(j+1) < 2^j else 1; unpack: Fit k, OkB A; diff: x + 1/n; wind: x + logSize i + 1/n + 1/n ≤ y | yes |
| 2.5 | scansion, phrase, toll, toll_mod, toll_step (Harp) | toll = x + (k − j)·(k + 1)⁻¹ in ℝˢ; toll_mod: j ≤ k; toll_step: i, k moderate at G | yes |
| 2.6 | stable_ok, stable_br (Harp) | fork-ready at G, Fit k, live, full, heard, bit matrices for j < k; OkB with htB moderate, resp. CheapB | yes |
| 3.7 | mem_MM, mem_ev_ker, MM_zero, ht_MM_zero, ev_view, MM_width_le, MM_width, MM_slot (MM) | (a) for plates plain or not, no page; (b)–(e) Pages, live; (e) t ≤ s, μ close at v(G), CheapB | yes |
| 3.8 | log_close, inv_close, Peer, ell, mu, nu, self, meet, MM_peer (Peer) | 1/x moderate at g, x =ₐ y at v(g); Peer: both live, 1 ≼_v(G) μ_s, a, b, t close | yes |
| 3.9 | Axis, Row, step, round, shape, chair, shaped, log, inside, Extra.inner (Bench) | round: 0 < n, 0 ≤ x ≤ n; inside: 1 ≺_v(G) n, Mod_G(s), res μ_s ≠ 0 | yes (Nodes, tick are the README's names for Row, step) |
| 3.10 | inner_res, Tuned, tune (Bench) | Pages, PlusPage, full, plus s, t ≤ s, equal residues, t heard | yes |
| 4.11 | Selector, Guards, Rig, branchChoice, pick, select, alarm, Attuned (Rig; OAI26lib lines 22–80) | Selector = Fin 4 × paddles × [k] × Row n × Ports; Rig: 0 < k, dial, fit, 1 ≺_v(G) n | yes |
| 4.12 | play (Rig; OAI26lib line 86) | Pages, PlusPage, rig, height zero, every alarm keeps U | yes |
| 4.13 | spread_mass, Full.strut, Attuned.radix (Rig; OAI26lib lines 129–149) | spread_mass: Pages only; Full.strut: no page; radix: both pages | yes |
| 4.14 | cuff, Load, tube, cuff_width, close_bij, tube_surj, packed, reach_ht, pocket, probe_eq, probe_zero (Sleeve) | Pages, Quota small at G, client; pocket: full; probe_eq: full and height zero | yes |
| 5.15 | log_nmod, polar, runner, depth_bound, windup, notch_span, guardTrim (Trim) | polar, runner: pocket scale g ≤ G, k moderate at g; notch_span: W > 0 | yes |
| 5.16 | step, slow (private), log_horizon, log2_horizon, log3_horizon, slack_precision, low_slack, cloud_thin (ScaleOracle) | index 510000000; low_slack: 0 < j | yes |

Manuscript locators (What the manuscripts state), read in the PDFs' text with their running heads: OAI26TSF Theorem 17.15 on p. 467 (line 23332), Definition 17.16 and Theorem 17.17 on p. 472 (lines 23569, 23584), Definition 18.1 on p. 476 (line 23792), Definition 18.9 on p. 489 (line 24496), the proof of Theorem 18.10 on p. 490 saying that B0 is infinite (line 24530); OAI26BSD Definition 3.62 on p. 85 (line 4166). Each of the seven items describes what the manuscript states there (.58 in Theorem 17.17(i); log a rounded down and log b, t up in Definition 18.9; |AU| − |U ∩ AU| in Definition 3.62). The manifest records all three works; no cited work is missing from it.

**Adversarial pass** (values computed by me):

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) port margin | loft = 3; loft = 1/2 | loft² + 2 = 11 vs loft + 1 = 4; 2.25 vs 1.5; difference (loft − 1/2)² + 3/4 | holds for every real loft | none |
| 1.1(a) live ⊂ plus, strictly | band (1, 2), t = 1; band (1/bar, 2/bar), t = 1 | first: 2, 1, 1 ≤ slotCap (slotCap > 2); second: 1/a = bar ≤ bar², b = 2/bar ≤ slotCap, 1 ≤ loft, but bar > slotCap | first live and plus, second plus not live | none |
| 1.1(b) jingles | i = 0 | natMat(base⁰) = 1, so jingle(0) = vx(1, ports, 1) | the unshifted component is a jingle | none |
| 1.2(d) the identity D(V ⊔ P, P) = D(V, P) | two distinct lines V, P in a plane | D(V ⊔ P, P) = 2 − 1 = 1, D(V, P) = 1 − 0 = 1; mirror D′: 1 − 1 = 0 vs 1 − 0 = 1 | holds for leakage, fails for its mirror, as the Check says; follows from HyperfiniteLengthCategoriesPartIII §2.8(b) with U = V, W = P | none |
| 1.2 heard, extremes | U = ⊥; U = V(1) under SectionPage | reaches ⊥; reaches the whole sections (digits bijective, hall above every cold zone) | every slot heard, spill ≡ 0 | none |
| 1.3(a) mean value step | leakages (0, 1, 0, 1), x̂ = 3 | spill(0) − spill(3) = −1; i = 0: 3·(0 − 1) = −3 ≤ −1; i = 2: −3 ≤ −1; i = 1: 3·(1 − 0) = 3 > −1 | without 1.2(d) nothing forces spill(3) = 0; with it the left side is ≥ 0, so spill(x̂) ≤ 0 | none |
| 1.3(a) x̂ = ⌊x⌋ + 1 | x = 0; x = 2.5 | 1 with 0 < 1 ≤ 1; 3 with 2.5 < 3 ≤ 3.5; ⌈0⌉ = 0 gives no step | positive count in both | none |
| 1.3(b) width | ht A = 1/2 at target width μ_s | Pass(μ_s, μ_s, A) asks μ_s + 1/2 ≲ μ_s: false; Pass(μ_s, μ_s + ht A, A): equality | target width μ_s + ht A needed | none |
| 2.4 bit matrix | f(σ) = 5, j = 0..3 | 5 mod 2 = 1 ≥ 1 → 1; 5 mod 4 = 1 < 2 → 0; 5 mod 8 = 5 ≥ 4 → 1; 5 mod 16 = 5 < 8 → 0; ⌊5/2^j⌋ mod 2 = 1, 0, 1, 0 | binary digits 1, 0, 1, 0; agrees with `Nat.testBit` | none |
| 2.4(a′) split | a beating at 2, j = 1, f(σ) = 6 and 5 | 6: bit 1, a(0) + (a(2) − a(0)) = a(2) = a(6); 5: bit 0, a(1) = a(5) | holds | none |
| 2.4(a′) beat needed | R = ℤ, a(i) = i, j = 1, f(σ) = 6 | right side 0 + 1·(2 − 0) = 2, left side 6 | fails without the beat at j + 1 | none |
| 2.4(a′) centrality | 2 × 2 integer matrices | E₁₂E₂₁ = E₁₁ ≠ E₂₂ = E₂₁E₁₂; values 0, 1 central | bit family central, a general family not | none |
| 2.4(c′) | Γ empty; f(σ) = f(τ), σ ≠ τ | empty: read_f(a) = A for all a, no a with values in the empty set of values of A; non-injective: read_f(a)(σ) = read_f(a)(τ) | both hypotheses needed | none |
| 2.5(c) allowance | k = 3, j = 0..3; k = j = 0 | x + 3/4, x + 1/2, x + 1/4, x; al(x, 0, 1) = x − 1, step asks logSize(i) + 2/n ≤ 1; truncated difference would ask ≤ 0, false since 2/n > 0 | real difference is the right reading; matches toll | none |
| 2.5(b) children | bit ≡ 1; bit ≡ 0; k = 1 | map = child at i = 1; map = child at i = 0; samples(1) = 8 | consistent with the fork f = a + z∘b | none |
| 2.6(b) clearing | ℚ(i), A = vert(scalar(1/2)), c = 2 | priceB(A) = (log 2)/n; c·A = vert(1), OkB of height 0 ≤ (log 2)/n + 1/n; home(2)/n = (log 2)/n | (a) does not apply to A, (b) does | none |
| 2.6 fit | Gal = {σ, τ}, f ≡ 0 | every bit matrix 0 (0 < 2^j); read_f(a) constant | the hypothesis is empty without injectivity; Fit excludes it | none |
| 3.7(b) | A = 0; y = μ_s | MM = v(x) × zone of ker ev(s, y), height 0 + height(kernel zone); ker = ⊥, zone den, height 0 | first coordinate is acted on, as the convention says | none |
| 3.8(a′) | x = ε, y = 2ε, ε tiny | x − y tiny; log y − log x = log 2; 1/x − 1/y = 1/(2ε); 1/x = 1/ε not moderate | hypothesis needed and excludes it; with 1/x ≤ s^c: the distance of x and y is ≤ s^(−c−1) ≤ x/2 gives 1/y ≤ 2s^c | none |
| 3.8(b) meet | bands (1, 2), (1 + ε, 2); bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | meet (1 + ε, 2), μ = log 2; max a = 1 + 2ε > 1 + ε = min b | the bound 1 ≼_v(G) μ_s is what gives the meet | none |
| 3.9(a) | N = 10, x = 0.37; x = N | ⌊3.7⌋ = 3: 0.3 ≤ 0.37 ≤ 0.4; ⌈3.7⌉ = 4: 0.37 ≤ 0.4 ≤ 0.47; i = 100 = N² < N² + 1 | both roundings in Axis(N) | none |
| 3.9(c) | band (1.05, 2.1); band (1, 1.95), t = 1; band (1, 1 + 1/(2N)) | (1.1, 2.1): 2.1 ≤ 2.2; (1.0, 2.1) breaks b ≤ 2a; (1.0, 1.9), t = 1.0 below s; third: at most one mesh point in [a, b], μ ≤ 1/(2N) tiny | inward rounding; residue zero rightly excluded | none |
| 3.10(a) | res μ_t < res μ_s, unit > 0 | dim X(t) = unit·res μ_t < dim X(s) | surjective, not injective: equal residues needed | none |
| 3.10(b) | res μ_s = 0 | dim V(μ_s) = 0, R_(μ_s) = ⊤ = ⊥ | tuned for every cut, as the route's first case | none |
| 4.11(a) count | depth 2, k = 3, N = 1, ports = 11 | 4·24·3·2³·11² = 278 784 | formula right (see C02 on the values) | C02 |
| 4.11(c) pick | tags 0–3, s live / plus not live / not plus | ad(e); notch; voice of ev or notch; voice of br∘ev, voice of ev, notch | matches `pick` and `branchChoice` | none |
| 4.12 | U = ⊥, U = V(1); k from the dial | both kept by every endomorphism, height 0, full, every slot tuned; logUnit(n) = ⌊n/log 2⌋ ≥ n ≥ 2 and W > 0 give 2^k ≥ 2 | theorem agrees; k > 0 is implied by the dial, as the README says | none |
| 4.13 | U = ⊥; U = V(1) | mass 0 = dim ⊥, dim Z = 0; mass = unit, dim Z = W·unit = res W·mass | RadixSync dimension clause holds | none |
| 4.14(d) | cart 0; U = V(1) | kernel (V(c.x)^Quota × ker ev(s, c.y)) × ⊥, cost = height of zone of ker ev(s, c.y), the value of 3.7(b); both sides 0 | agrees with 3.7(b) | none |
| 4.14(a) | loft = 3, μ_s = log 2 | ports = 11, cuff = 11 − 0.693 = 10.307 ≥ 1 | formula right | C02, C03 |
| 5.15(b) | 3 lanes, dg = 2; dg = 4; n = 10, E = 3 | depth ⌊log₂ 6⌋ = 2, 1.386 ≤ 1.792; k = 2: log 4 = 2 log 2, k = 1 fails; logUnit = 14, 42 ≤ 64, log 60/log 2 = 5.91 so k = 6 | hold | C02 |
| 5.15(a) | k = 0 | log 0 = 0, moderate | junk value handled | none |
| 5.16 step (i) | y = 10, x = 5e¹⁰ | log x = 11.609 ∈ [5, 20] | holds | none |
| 5.16(b) | j = 0; Cloud_1 against precision | log Slack_0 = Qbits·log 2 ≍ l, log precision = l/log log l: precision < Slack_0; log Cloud_1 = 2^⌊Qbits/idx⌋ exceeds any standard multiple of Qbits ≥ log precision | SlackS_0 not low; Cloud_1 thin only against the ceiling | none |

Context and generality: every statement carries its own hypotheses (Pages, PlusPage, full, live or plus, marquee) in its sentence or its section's opening line, and they match the library's `variable` blocks as listed above; there is no Lean signature to compare. Definitions: bit_f, al, tuned, attuned, rig, guard and tube each have a Check that separates the plausible wrong variant (bit j − 1; truncated difference; branch clause off live slots; a menu without tag 3; ⌈x⌉ for x̂; outward rounding).

**Supplier citations.** Dependency check, output: `depcheck: 169 roadmaps, 964 edges, 0 problem(s)` (no UPWARD, no CYCLE, no moved line). Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags; InterpolationAtRetainedPlacesPartII; RestrictionSpacesOfStations; RestrictionSpacesOfStationsPartII; RestrictionSpacesOfStationsPartIII; InterpolationAtRetainedPlacesPartIII` and `sections: 0 finding(s)` (see C01 for what it does not read). All 13 suppliers are earlier in the merge order than this roadmap; none is on the list of roadmaps never to be cited; no `gap:` token and no "must provide"; the package makes no supplier addition (`additions.json` is empty and the accepted plan declares no gap). Every `*Needs:*` item, one row per section and supplier; "found" means the cited ids are headings of the supplier's README, "states" that I read there what the section uses:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.18 | yes | yes | accepted board design |
| 1.1 | RestrictionSpacesOfStations §§1.6, 1.7 | yes | yes | head of its open pull request |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.16, 5.19 | yes | yes | head of its open pull request |
| 1.1 | InterpolationAtRetainedPlacesPartII §1.9 | yes | yes | head of its open pull request |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes | yes | head of its open pull request |
| 1.1 | HyperfiniteLengthCategories §§4.9, 4.11 | yes | yes | accepted board design |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | accepted board design |
| 1.1 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | accepted board design |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.17, 5.18 | yes | yes | accepted board design |
| 1.2 | RestrictionSpacesOfStationsPartII §§3.9, 3.16, 5.19 | yes | yes | head of its open pull request |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes | yes | head of its open pull request |
| 1.2 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.9, 3.14 | yes | yes | accepted board design |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII §§1.7, 5.18 | yes | yes | accepted board design |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes | yes | head of its open pull request |
| 1.3 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.9, 3.16, 5.19 | yes | yes | head of its open pull request |
| 1.3 | HyperfiniteLengthCategories §2.5 | yes | yes | accepted board design |
| 1.3 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | accepted board design |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | accepted board design |
| 2.4 | RestrictionSpacesOfStations §§1.5, 1.7 | yes | yes | head of its open pull request |
| 2.4 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | head of its open pull request |
| 2.4 | HyperfiniteLengthCategories §2.5 | yes | yes | accepted board design |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §§1.3, 3.12, 3.13, 4.15, 5.16, 5.17 | yes | yes | accepted board design |
| 2.5 | RestrictionSpacesOfStations §1.7 | yes | yes | head of its open pull request |
| 2.5 | RestrictionSpacesOfStationsPartII §§1.2, 2.7, 3.9, 3.16 | yes | yes | head of its open pull request |
| 2.5 | RestrictionSpacesOfStationsPartIII §1.4 | yes | yes | head of its open pull request |
| 2.5 | VerticalFluxReduction §1.1 | yes | yes | accepted board design |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | accepted board design |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §§3.12, 5.17 | yes | yes | accepted board design |
| 2.6 | RestrictionSpacesOfStationsPartII §§1.2, 3.16, 5.19 | yes | yes | head of its open pull request |
| 2.6 | RestrictionSpacesOfStationsPartIII §§1.1, 1.4 | yes | yes | head of its open pull request |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 3.14 | yes | yes | accepted board design |
| 3.7 | RestrictionSpacesOfStations §5.19 | yes | yes | head of its open pull request |
| 3.7 | RestrictionSpacesOfStationsPartII §§1.1, 1.4, 2.7, 3.8, 3.9, 3.13, 3.16 | yes | yes | head of its open pull request |
| 3.7 | RestrictionSpacesOfStationsPartIII §§1.3, 1.4, 1.5 | yes | yes | head of its open pull request |
| 3.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | accepted board design |
| 3.7 | HyperfiniteLengthCategoriesPartIII §§2.5, 3.9, 3.13 | yes | yes | accepted board design |
| 3.8 | RestrictionSpacesOfStations §1.6 | yes | yes | head of its open pull request |
| 3.8 | RestrictionSpacesOfStationsPartII §§1.1, 3.16 | yes | yes | head of its open pull request |
| 3.8 | HyperfiniteLengthCategories §2.5 | yes | yes | accepted board design |
| 3.8 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2 | yes | yes | accepted board design |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes | yes | head of its open pull request |
| 3.9 | RestrictionSpacesOfStationsPartII §§1.1, 5.19 | yes | yes | head of its open pull request |
| 3.9 | HyperfiniteLengthCategories §2.5 | yes | yes | accepted board design |
| 3.9 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 | yes | yes | accepted board design |
| 3.10 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes | yes | accepted board design |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes | yes | head of its open pull request |
| 3.10 | RestrictionSpacesOfStationsPartII §§1.1, 3.8, 3.9, 3.16, 5.19 | yes | yes | head of its open pull request |
| 3.10 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | accepted board design |
| 3.10 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 3.14 | yes | yes | accepted board design |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII §§4.15, 5.18 | yes | yes | accepted board design |
| 4.11 | RestrictionSpacesOfStationsPartII §§2.7, 3.16 | yes | yes | head of its open pull request |
| 4.11 | ExtractionOfGaussianFlags §1.1 | yes | yes | head of its open pull request |
| 4.11 | HyperfiniteLengthCategories §§3.6, 4.9, 4.11 | yes | yes | accepted board design |
| 4.12 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes | yes | accepted board design |
| 4.12 | RestrictionSpacesOfStationsPartII §§3.8, 3.16, 5.19 | yes | yes | head of its open pull request |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.18 | yes | yes | accepted board design |
| 4.13 | RestrictionSpacesOfStations §3.13 | yes | yes | head of its open pull request |
| 4.13 | RestrictionSpacesOfStationsPartII §§1.1, 3.16, 5.19 | yes | yes | head of its open pull request |
| 4.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes | yes | head of its open pull request |
| 4.13 | InterpolationAtRetainedPlacesPartIII §1.1 | yes | yes | head of its open pull request |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.17, 5.18 | yes | yes | accepted board design |
| 4.14 | RestrictionSpacesOfStations §5.19 | yes | yes | head of its open pull request |
| 4.14 | RestrictionSpacesOfStationsPartII §§1.1, 2.7, 3.8, 3.9, 3.16 | yes | yes | head of its open pull request |
| 4.14 | RestrictionSpacesOfStationsPartIII §§1.4, 2.8, 2.9, 2.10 | yes | yes | head of its open pull request |
| 4.14 | ExtractionOfGaussianFlags §1.1 | yes | yes | head of its open pull request |
| 4.14 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13 | yes | yes | accepted board design |
| 5.15 | RestrictionToSynchronizedIntervals §4.12 | yes | yes | accepted board design |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §§1.7, 2.11, 3.12, 4.15, 5.18 | yes | yes | accepted board design |
| 5.15 | RestrictionSpacesOfStations §§1.5, 1.7 | yes | yes | head of its open pull request |
| 5.15 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | head of its open pull request |
| 5.15 | InterpolationAtRetainedPlacesPartII §1.9 | yes | yes | head of its open pull request |
| 5.15 | HyperfiniteLengthCategories §2.5 | yes | yes | accepted board design |
| 5.15 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14 | yes | yes | accepted board design |
| 5.16 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14 | yes | yes | accepted board design |
| 5.16 | HyperfiniteLengthCategoriesPartV §1.1 | yes | yes | accepted board design |

What I read for the main uses: RestrictionToSynchronizedIntervalsPartIII §5.18 gives ports = ⌈loft²⌉ + 2, parcel(k)(U^[k]) = reach(U, k), the membership rule for vx(x, y, 1), full cuts with exact length and splice, cues, rows and the dial theorem (dial: logUnit(n)·W ≤ 2^k, k fork-ready, depth ready), exactly as 1.1, 1.2, 4.11–4.13 use them; §5.17 gives the link formula copair(vx(x, w, 1), vx(y, w, natMat(cursor x))), Pass for cursors, logSize(a) =ₐ 0 for G-moderate a, and torsion-freeness; §1.7(a) is the mean value in the form n·(F(i + 1) − F(i)) ≤ F(n) − F(0) that 1.3(a) applies to F = −spill; §3.12(b) is the descent with samples(k) = 4k + 4 and the predicate ok that 2.6(a) instantiates. RestrictionSpacesOfStationsPartII §1.2(b) defines Pass(x, y, A) as "x, y widths, A OK, x + ht A ≲ y", which is what the third Check of 1.3 and every Pass in the routes compute with; §3.9 has the clauses (1), (3)–(9), (13) with "live s" as cited; §5.19(a) has the plus-slot condition and PlusPage (1)–(3). HyperfiniteLengthCategoriesPartIII §2.8(b) gives D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W), §3.9(c) D = 0 ⟺ ≤ and equality from equal dimensions, §3.13(a) surjective with dim X ≤ dim Y is bijective, §3.14(b) equality of D under injective maps. HyperfiniteLengthCategoriesPartII §5.14 has c = 57/100000, L = exp(c·log Q_K), Slack_0 = Q_K, Slackbits_i = ⌊Qbits_K/idx^i⌋ and Cloud_i = exp(Slack_i), as 5.16 and its Checks use; HyperfiniteLengthCategoriesPartV §1.1(c) has precision, ceiling, low and thin as used. RestrictionSpacesOfStationsPartIII §2.10 lists the six clauses of Sync and the two further clauses of RadixSync that the route of 4.13(c) goes through one by one; §2.8 gives emitCols(u, v) = ev(s, y)v − Σ br(s, c_i)(ev(s, x)u_i), which gives the zero-cart Check of 4.14.

**Duplication and ownership.** Searched by object in the roadmaps on main and at the heads of the open roadmap pull requests (jingle, attuned, guard menu, slot mesh, probe law, evaluation leakage: no match outside this package), and in the packages and designs on the board (the words occur only in this package). Mathlib has `Nat.testBit` and no statement of 2.4(a′) or (c′) for a ring-valued function read through a labelling; the pinned Tau Ceti has none of the carriers. Plus slots are owned by RestrictionSpacesOfStationsPartII §5.19(a); this roadmap states two facts about them (1.1(a), 3.9(d)) and says so under Scope and ownership. The mesh sales of RestrictionSpacesOfStationsPartIII §2.11 and the meshes of ExtractionOfGaussianFlags §3.10 are other objects, as the table of words says.

Overlap check: read RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIV, RestrictionSpacesOfStationsPartII, InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartV; nothing shared (plus slots, MM, Sync and RadixSync are cited from RestrictionSpacesOfStationsPartII and RestrictionSpacesOfStationsPartIII, their owners; "ribbon" in InterpolationAtRetainedPlacesPartIV §5.20 is another object, see N02).

**Completeness.** Five layers, 16 numbered sections, each with its statement, hypotheses, a route, a `*Needs:*` line that lists what the statement and route use, Checks and a locator; each layer ends with Examples and Dependencies. The Dependencies paragraphs repeat the `*Needs:*` lines item for item. No forward reference: 3.10 needs 1.1, 1.2, 3.9; 4.11 needs 1.1, 2.4, 3.9, 3.10; 5.15 needs 2.4, 4.11; the comparison of 4.14 with 3.7(b) is marked as used by the Check only. Every Check was recomputed (table above) and each tests something. No LaTeX delimiter, no pull-request number, no path, no process word in the README or the Lean file. `metadata.toml` has `topic = "math.NT"` and `core = true`, which fits what the roadmap builds.

Downstream use: the guard theorem with radix synchronization (4.12, 4.13(c); taken from the Summary and from the consumer RestrictionToSynchronizedIntervalsPartVIII), 11 clauses: plain plates z → RestrictionSpacesOfStationsPartII §2.7; Pages(z), PlusPage(z) → RestrictionSpacesOfStationsPartII §§3.16(a), 5.19(a); marquee m with grid action g and W → RestrictionToSynchronizedIntervalsPartIII §5.16; ribbon f fitting k → 2.4; k > 0 and the dial at k → 4.11(b), RestrictionToSynchronizedIntervalsPartIII §5.18(d); 1 ≺_v(G) N → HyperfiniteLengthCategoriesPartII §§1.1, 1.2; U ∈ Sub V(1) → HyperfiniteLengthCategoriesPartIII §3.9, RestrictionSpacesOfStationsPartII §1.4; height(zone of U) = 0 → RestrictionSpacesOfStationsPartII §1.4(a), RestrictionSpacesOfStations §5.19; Guards(k, N) and guard(a) → 4.11(a), (c) with 3.9 and RestrictionToSynchronizedIntervalsPartIII §§4.15(a), 5.18(c); attuned → 4.11(d), 3.10(b), 1.2; RadixSync(g, W, zone of spread U) → RestrictionSpacesOfStationsPartIII §2.10. Not in `Suggested.lean`: not statable, no carrier at the pins, so no scratch statement could be written.

Downstream use: the probe law (4.14(d); from the Summary and the consumer RestrictionToSynchronizedIntervalsPartVIII), 8 clauses: plain plates with a marquee and Pages → as above; Quota small at G → RestrictionSpacesOfStationsPartIII §2.9(a), HyperfiniteLengthCategoriesPartII §2.7(d); client quote c → RestrictionSpacesOfStationsPartIII §2.9(a)–(b); cart f → §2.9(b) there; U full with zone of height zero → RestrictionToSynchronizedIntervalsPartIII §5.18(b); tube(c, f) → 4.14 (parcel, link: RestrictionToSynchronizedIntervalsPartIII §§5.17(b), 5.18; emitCols: RestrictionSpacesOfStationsPartIII §2.8); U^Ports → ExtractionOfGaussianFlags §1.1(a); costCart(c, f, zone of spread U) → RestrictionSpacesOfStationsPartIII §2.9(c), RestrictionToSynchronizedIntervalsPartIII §5.16(c). Not statable at the pins, as above.

The Summary opens with the three end goals and the chain to them (through RestrictionToSynchronizedIntervalsPartVIII), as the filed "Why it matters for the library" gives them; TateShafarevichFiniteness is on main, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmaps.

Filed text: 17 sections compared, with the four opening paragraphs (board issue 42330); departures: none

Every clause of §§1–16 is carried with its hypotheses and its status (T1; definitions for §11; "proved in the collection's Lean development"), and the seven items of §17. Reworded only: noise → spill, step → tick, Row(n) → Nodes(N), the notch-span W → E, L → Λ, res(s, t) → resX(s, t), Gal(k) → Gal with K the station field (each declared in the Conventions with the library's name). The short references of the filed text follow the cited texts to the ids they have now (the two tables of the Conventions). The line numbers of the filed Source lines are replaced by file and declaration names, as the rule on locators asks.

Beyond the filed text: the clauses 2.4(a′), 2.4(c′) and 3.8(a′), each beside the filed clause it implies; the Checks; the Conventions with their witnesses; and the remark in item (7) that the proof of Theorem 18.10 uses B0 infinite (read at OAI26TSF line 24530, p. 490).

Source independence: 23 locators and 6 further prose passages (the Summary, the five layer openings and the module docstring against the library's doc comments and the manuscripts' statements) compared with 3 sources, none shared; largest share OAI26lib, 16 of 23 locators; contents compared with OAI26lib's files: sections and files correspond (Echo ↔ 1.1–1.3, Ribbon ↔ 2.4, Harp ↔ 2.5–2.6, MM ↔ 3.7, Peer ↔ 3.8, Bench ↔ 3.9–3.10, Rig ↔ 4.11–4.13, Sleeve ↔ 4.14, Trim ↔ 5.15, ScaleOracle ↔ 5.16), the sectioning being the filed text's and the order forced by the dependency lines except for 3.7–3.8 and 5.16: independent. A roadmap of one formal development cites it most.

Research link: Its guard theorem and radix synchronization are inputs of the arrangement theorem that the OpenAI Math Release manuscripts (OpenAI 2026: OAI26BSD, OAI26TSF) use for zeros and rank of elliptic curves over ℚ and for finiteness of Ш; rests on the README's Summary and on OAI26TSF §§17–18, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines and every notion are carried by the OpenAI collection's Lean library (unrefereed), which meets the tests of published and personal mathematics and of importance and fit; field: number theory, mathematics; the source's author (OpenAI) is not the pull request's author.

## Not verifiable

- Seven suppliers (HyperfiniteLengthCategories and its Parts II, III and V, VerticalFluxReduction, RestrictionToSynchronizedIntervals, RestrictionToSynchronizedIntervalsPartIII) are accepted designs on the board, earlier in the merge order, with no folder on main and no pull request. I resolved the 37 grouped citations of them against those designs; their ids can still move when they are packaged, and the citations must be resolved again then.
- That the declarations of OAI26lib are proved ("a closed term"): the files were read as text, nothing was built, and their imports (the files below `EllipticRank` and `RankCircuits` that define plates, marquees and the tactics) were not opened. The status is the filed one and stays.
- The fixed slot of `Bench.shape` (the question above).
- Ownership against open pull requests was checked through the search over their READMEs and Lean files at their heads, not by reading each of the 171.
- Automatic checks set aside as false positives: the seven "found nowhere" leads for cross-roadmap citations (the seven roadmaps of the first item exist as board designs in the merge order).

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "813790fe954ba5a3ad0075d3592636bbaac8098f", "job": "REV-PKG-RestrictionToSynchronizedIntervalsPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
