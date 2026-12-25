<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44995#issuecomment-8054382742 -->
Red team round 2 pass a (claude) of ecd2edf

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (3 paragraphs of OAI26RHE, 6 files of OAI26lib), none shared beyond formulas and declaration names; largest share OAI26lib, a Locators line in 11 of 11 sections (OAI26RHE in 7, Neukirch99 in 1); contents compared with OAI26RHE 3.6 (independent: the roadmap's order is 3.6.3, 3.6.8, 3.6.5, 3.6.14, 3.6.6) and with the file layout of OAI26lib (the sections follow groups of its files, as the filed text fixes section by section; the order Layer 1 → 2 → 4 and 3 → 4 is forced by the needs lines of 2.7, 2.8 and 4.11). Neukirch99 is uncertified and was not read.

**Research link:** The gate step (4.11) supplies Engines(P, C), the hypothesis of the packet estimates of PressureLawsAndTaggedPacketsPartXII, through which the family reaches the statements on zeros of elliptic L-functions, rank and order of vanishing and Tate–Shafarevich groups of OpenAI (2026), The Riemann hypothesis for elliptic curves over Q and their symmetric powers; README Summary and OAI26RHE 3.6.6–3.6.14.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files Sharp/Payload/Supply, Sharp/Payload/Complete, Sharp/Test/Transmission and Sharp/Gates I opened and which state the digit supply, the layout supply and the gate step. Field: number theory, passes. The pull request's author matches no author of a source.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and one format note, none blocking. The one finding of round 1 (the liveness of the machine game in 2.7(g)) is repaired, and the repaired route was recomputed against the definitions of its supplier; the ten small items of round 1 are applied, and the one that was disputed was rightly disputed. No repair introduced an error. The full pass was run again: every statement recomputed (tables below), every supplier section reopened at its current head, every pinned declaration reopened, and 48 files of the formal library opened, among them 39 that round 1 left unopened and that carry 1.1, 1.2, 1.5, 1.6, 2.7 and 2.8.

Source independence: 9 passages compared with 2 sources (3 paragraphs of OAI26RHE, 6 files of OAI26lib), none shared beyond formulas and declaration names; largest share OAI26lib, a Locators line in 11 of 11 sections (OAI26RHE in 7, Neukirch99 in 1); contents compared with OAI26RHE 3.6 (independent: the roadmap's order is 3.6.3, 3.6.8, 3.6.5, 3.6.14, 3.6.6) and with the file layout of OAI26lib (the sections follow groups of its files, as the filed text fixes section by section; the order Layer 1 → 2 → 4 and 3 → 4 is forced by the needs lines of 2.7, 2.8 and 4.11). Neukirch99 is uncertified and was not read.

Research link: The gate step (4.11) supplies Engines(P, C), the hypothesis of the packet estimates of PressureLawsAndTaggedPacketsPartXII, through which the family reaches the statements on zeros of elliptic L-functions, rank and order of vanishing and Tate–Shafarevich groups of OpenAI (2026), The Riemann hypothesis for elliptic curves over Q and their symmetric powers; README Summary and OAI26RHE 3.6.6–3.6.14.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files Sharp/Payload/Supply, Sharp/Payload/Complete, Sharp/Test/Transmission and Sharp/Gates I opened and which state the digit supply, the layout supply and the gate step. Field: number theory, passes. The pull request's author matches no author of a source.

## The findings of round 1 at this head

**Round 1, pass b, F01 (P2): the route of 2.7(g) did not show that the machine game is live. Repaired.** The route now has four steps, "*Liveness*", "*Restriction*", "*Compact clause*" and "*Split clause*" (README line 294): "some value f(b) of D is taken at the seats seat(b, k) for infinitely many k … The cabins c₁ with seat₁(b, n) = seat(b, k_b(n)) … are injective and restrict c along the identity", then "A watch watch(s, h) it sees has h(a) ∈ room₁(sym(a)) for every a, so D ∘ h = f ∘ sym", and for the split "u ∘ h = read ∘ pr₁ ∘ sym and v ∘ h = read ∘ d ∘ sym". I recomputed it against PressureLawsAndTaggedPacketsPartV §2.4(b) and §3.7(b)–(c): Get(g, Π) is Win(e^(−g), Π); the restriction is a step of cost 0 (Step(y, y, id, 0), room₁(b) ⊆ room(b)); the compact move costs e^(−g) and its state (β, y′, c₁) sees only watches with h(a) ∈ room₁(sym a), on which χ ∘ h = read ∘ f ∘ sym, so 2.7(e) applies to f with the finite range Pad(e^g); in the split, seat₂((j, b), n) = seat₁(b, ν(j, n)) is injective and room₂(j, b) ⊆ room₁(pr₂(j, b)), u has size 8g ≤ 32g, and v = read(f(b) − j) on room₂(j, b) with abs(f(b) − j) ≤ e^g + e^(8g), log(e^g + e^(8g)) ≤ 8g + log 2 ≤ 32g. The instance of the repair (Ω = ℕ, one-point β, D(n) = (n mod 3) − 1): k(n) = 3n, D = −1 on room₁, as it says. `Finite.exists_infinite_fiber` (Mathlib/Data/Fintype/Pigeonhole.lean) and `Nat.nth` with `Nat.nth_injective` (Mathlib/Data/Nat/Nth.lean) exist at the pin with the statements the supplier list gives. The status T1 of (g) is borne out for liveness; see C02 for the last paragraph of the route.

**Round 1, pass a, C01: the filed remark on import closures was not carried. Repaired.** The bullet "The analytic input" (line 40) now ends "the import closures of TS/Transmission.lean (125 files of the collection) and of PL/Complete.lean (54 files) contain no file of RC/Analytic/Zeta or RC/Analytic/DES and not RC/Analytic/PNT.lean, and SH/Gates.lean reaches RC/Analytic/PNT.lean only through SH/Flowering.lean". I traced the import lines of the library's files: from Sharp/Test/Transmission.lean 122 modules are reached with 7 files unreadable, from Sharp/Payload/Complete.lean 53 with one unreadable, from Sharp/Realize/Console.lean 104, none of them under Analytic/Zeta, Analytic/DES or Analytic/PNT; Sharp/Gates.lean imports exactly those of Transmission, Console and Flowering (OAI26lib, Sharp/Gates.lean lines 7–9), and Flowering reaches Analytic/PNT. This agrees with the sentence; the exact counts 125 and 54 are within what the unreadable files can add and were not completed.

**Round 1, pass a, C02 with pass b, N03: two passages restated their owner. Repaired.** The route of 1.1(d)(ii) (line 73) now states finite interpolation in one sentence, cites PressureLawsAndTaggedPacketsPartXI §1.2(d)(ii) and adds "it is applied to the subalgebra of still functions of (i)"; that section states the lemma for a field, a finite set and a subalgebra. The Check of 2.7 (line 305) now reads "The numbers are those of the Check 'The fresh desk pays for the split' of PressureLawsAndTaggedPacketsPartV §3.7 … What this section adds is the bound δ(8g + 2) + 4e^(−7g) ≈ 0.003648"; recomputed: log 5961 = 8.692994, log 5967 = 8.694000, cost 0.000503, bound 0.003648, e^(−1) = 0.367879.

**Round 1, pass a, C03: the route of 1.1(d)(iv) was said to use an additivity of matching that the cited clause lacks. Disputed, and the dispute is right.** PressureLawsAndTaggedPacketsPartVI §1.4(d) has the bullet "Separation of slopes. If Slope(l, a, x), Slope(−l, b, y) and −b < t < a, then Matches(high(l, t), x + y, x)" (line 163 of that README at its head), which is the conclusion the route uses. No change was needed and none was made.

**Round 1, pass a, N01. Repaired.** The docstring of `digitSupply` ends "As in DigitSupply, the number fields range over `K : Type`; every number field has a model there." The library's DigitSupply has that binder (OAI26lib, Sharp/Zoom.lean line 81).

**Round 1, pass a, N02. Repaired.** 2.7 opens "Throughout, x is a desk of P on a finite set α; in (a) and (b), f is a map from α to a set β."

**Round 1, pass b, C01. Repaired.** The entry under "Downstream consumers" reads "takes Engines(P, C), which asks Gates(κ, C, D) for every κ (PressureLawsAndTaggedPackets §2.10), as a hypothesis of its packet estimates; 4.11 proves it for every setup with the pressure laws". PressureLawsAndTaggedPacketsPartXII at its head names this roadmap four times, each as the place where the gate step or the layouts are proved, and cites no section of it.

**Round 1, pass b, C02. Repaired.** The first headline bullet ends "So DigitSupply holds; the grid of 81 buckets, a chip system, makes its constants explicit", which agrees with the module docstring's list of targets that are not headlines.

**Round 1, pass b, N01. Repaired.** The ultrafilter is 𝒰 throughout 1.1(b), its route, 1.4 and the route of 1.4(b); U is only a cell.

**Round 1, pass b, N02. Repaired.** The needs line of 1.4 ends "PressureLawsAndTaggedPacketsPartVI §1.3 (for the third Check only)", and the Dependencies paragraph of Layer 1 says the same.

**Round 1, pass a, the question on Neukirch99. Answered.** The References entry reads "Chapter I, (7.3): the logarithms of the units form a full lattice in the trace-zero hyperplane, the lattice statement within Dirichlet's unit theorem". The text is uncertified and was not opened.

No repair changed a statement, a section id or a Lean declaration; the changed passages are true (rows marked "repair" in the table below).

## C01 — The collapse clause of 1.5(e) does not say that Seeded is assumed

The second sentence of the Theorem of 1.5(e) (line 197) reads: for a decoder 𝔇 at 2, if every x_i − p_i and y are frozen for hue(𝔇), then every p_i and every x_i is frozen. Read by itself it has no hypothesis tying y to the x_i and p_i, and then it fails (x_i = p_i not frozen, y = 0). The route ("Collapse", line 210) uses the specialize clause of Seeded(π, m, ε; x, p; y) with the π of the decoder, and the library's statement has that hypothesis (OAI26lib, Sharp/Test/Seeding.lean, Seeded.collapse, whose second argument is the relation). The sentence stands inside the Theorem on Seeded, so a reader will supply it, and the filed text has the same wording; the companion clause of 1.5(f) does say "Chord … give". Would read: "If moreover Seeded(π, m, ε; x, p; y) holds with the π of a decoder 𝔇 at 2, and every x_i − p_i and y are frozen for hue(𝔇), then every p_i and every x_i is frozen for hue(𝔇)."

## C02 — Two routes of 2.7 marked T1 are shorter than the outlines of the same claims in the roadmap that leaves their proofs here

The route of 2.7(e) (line 292) goes from the barrier, a vanishing of proj_U(g ∘ f) for maps g : β → A_inf, to slices of tune(g ∘ f ∘ sym) for g : β → K in one clause ("carried to the station's world, puts it under the ceiling"). The step between the two, that g is a K-combination of the indicators of the finite set β, so that tune(g ∘ f ∘ sym) is a K-combination of elements each killed by the projections beyond the wall, is where the finiteness of β is used, and it is not said. The last paragraph of the route of 2.7(g) ("*Consoles*", line 294) closes with "the seats at row 0 give the step at cost b, the task, and at every station the safety and the watch in the scope" without the three facts behind it: base ∘ r = prev because the room of i lies in {prev(i)} × ℕ; a station of y is a station of z along the carry of the ground step, with the same radio and map; and safety along sym gives safety along r ∘ sym, since tune(f ∘ r ∘ sym) is tune(g ∘ sym) for g = f ∘ r. I checked each of them against PressureLawsAndTaggedPacketsPartV §3.6(b) and §3.7(c)–(d) and they hold, so nothing stated is in doubt; but PressureLawsAndTaggedPacketsPartV §3.7 spells out exactly these steps (its route of (a), and steps 3 and 4 of its outline of (e)) while marking them outlines whose proof this roadmap gives. Would add the clause on indicators to (e) and the three facts to the Consoles paragraph, or cite those passages of PressureLawsAndTaggedPacketsPartV §3.7 for them.

## N01 — The Lean file's `Mode.focus` and the README's "focus(σ)" name the same object under two descriptions of σ

README 3.9 takes modes from PressureLawsAndTaggedPacketsPartV §4.8(b), where σ ∈ Arch K; the Lean constructor takes `σ : K →+* ℂ`. The Conventions say that Arch K is the set of ring maps K → ℂ, so the two agree; the paragraph "*In `Suggested.lean`.*" of 3.9 could say so in four words.

## Verified sound

**Counts.** Declarations read: 9 of 9 (6 definitions, 3 theorems), each compared with its elaborated type and with the library's declaration it corresponds to. README sections read: 11 of 11, every line, with the Summary, Conventions, Scope, supplier contracts and References. Locators verified: 14 of OAI26RHE (OAI26RHE lines 12469, 12806, 12826, 13042, 13123, 13206, 13231, 13246, 13281, 13292, 14181, 14213, 14235, 14249, under the page markers 244, 251, 251, 255, 257, 258, 259, 259, 260, 260, 278, 278, 279, 279); 48 files of OAI26lib; the 199 declaration names that the Locators lines give for 43 of them were searched there and each is the name, or the last component of the name, of a declaration of its file, and none of the 48 files contains `sorry`. Checks tested: 22 of 22. Sibling citations checked: 44 rows below (one per section and roadmap), plus the 5 compared-only citations. Pinned declarations opened: 13 of Mathlib, 1 of Tau Ceti.

**Suggested.lean, declaration by declaration.** The file has no `variable` line, so no declaration can lose a binder; the elaborated types were compared one by one with the README.

| declaration | context | README statement | values compared | result |
| --- | --- | --- | --- | --- |
| `charge` | `ℝ → ℕ → ℝ` | 3.9(e): 1 + (H + 1)N(H + 2) | charge(1, 324) = 1 + 2·324·3 = 1945; the library's body 1 + (H+1)(N(1+(H+1))) is the same polynomial | agrees |
| `IsChipSystem` | `{𝒞 : Type*}`, bucket curried | 3.9(a) | grid: √2/4 = 0.353553 ≤ e⁻¹ = 0.367879, holds; grid of step 1/2: ±(0.24 + 0.24i) share a bucket at distance 0.678823, fails | agrees; separates the two |
| `Mode` | `(K) [Field K]` | PressureLawsAndTaggedPacketsPartV §4.8(b) | two constructors, focus at a ring map K → ℂ (N01) | agrees |
| `Mode.Admissible` | `[Field K]` | O_K in wide, O_K[1/2] in focus | ℚ: 3/4 admissible in focus (4·3/4 = 3), not in wide; 1/3 in neither | agrees |
| `Mode.active` | `[Field K]` | all embeddings in wide, σ in focus(σ) | `Set.univ`, `{σ}` | agrees |
| `Digitizes` | binds w, S, then n, bit, c, κ | Digits of PressureLawsAndTaggedPacketsPartV §4.8(b) | five clauses in the supplier's order; S = ∅ met by n = 0 (0 ≤ 1, 0 ≤ e^(D+w)); the library's structure (Sharp/Zoom.lean, Digits) has the same five fields, with ℤ-valued bits 0 or 1 | agrees |
| `digitizes_focus` | `[Fintype 𝒞]`, `IsChipSystem bucket`, `[NumberField K]`, `0 < H` in the signature | 3.9(e), (f′) | #Chip(focus σ) = 2·2·#𝒞; cost estimate recomputed below | true as typed |
| `digitizes_wide` | the same, K explicit | 3.9(e), (f′) | `4 * Fintype.card 𝒞 ^ Module.finrank ℚ K` is 4·(#𝒞)^n; #(K →+* ℂ) = finrank by `NumberField.Embeddings.card` | true as typed |
| `digitSupply` | closed | 3.9(f) | D = charge(H, 4#𝒞) ≥ 1 for the grid (#𝒞 = 81: D = 1 + 324(H + 1)(H + 2)); D′ = charge(H, 4·81^n) | true as typed, not vacuous |

No `set_option`, no `lemma`, no sorry'd data, no `True`, two Mathlib imports that exist at the pin, one namespace, a docstring on every declaration. One-tactic probe: the two `digitizes_*` theorems need the peel of 3.9(b)–(c) and the estimate of (e) (about 45 lines in the library); `digitSupply` needs them and a chip system; none is padding. Headlines: the digit supply is stated; the layout supply, the gate step, "tests read the world" and the theorems of Layer 2 are named in the module docstring with the carriers each lacks, and none of those carriers (designs, setups, worlds, ghost sequences, radios, layer structures) is declared in the pinned libraries or in the Lean file of PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII or PressureLawsAndTaggedPacketsPartV. No stand-in is stated.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), (a′) | M = ℤ, K = ℚ, I = 2ℤ; M = ℤ/2 | 2·1 = ι(2), ι(1) ∈ rational(2ℤ) = ℚ, 1 ∉ 2ℤ; 𝒬_M = 0, 𝔹_M = (ℤ/2)^n, only saturated ideal 𝔹_M | saturation needed, injectivity not | none |
| 1.1(c) | E = ℝ; r_o ∉ E; a slab of a band | slab ∩ U = ∅ off E, slice 0; slab_F(b) is a positive cell as a_b > 0 | holds | none |
| 1.1(d)(ii), repair | α = {a, b}, the line of the indicator of a | separates a, b; 1 not in the line, 1 has no distinct values | subalgebra needed; the cited lemma has it | none |
| 1.1(d)(iv) | −b < t < a | the cited clause gives Matches(high(l, t), tune x + tune y, tune x); a hue is All, so closed under high(l, t) | holds | none |
| 1.1(d)(v) | f : α → O_K | frozen ⇔ hear f on {0} ⇔ rec_(F,U)(f) = 0 for all positive U ⇔ proj(coord_i ∘ f) = 0 | forward by definition; converse by the T2 separation, as the status says | none |
| 1.2(b), (c) | n = 0; band j inside b, E = [a_j, b_j] | tags(v, 0) = 𝔹; E closed, contains q₁ on the slab | holds | none |
| 1.3(a) | d ≤ 0; p ∣ n and p ∤ n | bound exp(−p^j d) ≥ 1; n = pn′ reduces k + 1 to k; ap^k + bn = 1 | holds | none |
| 1.3(c) | depth track of (d, fee) | T(0, 0) = depth(0) = port(𝔹); depth(ad − j·fee)·depth(bd − k·fee) ⊆ depth((a + b)d − (j + k)fee) | a track | none |
| 1.3(d) | d < 0; d = 0; V ⊆ U with c ≤ q₁d; band about r_o in {b < rd} | d < 0: both sides empty conditions; forward: s_o ∈ depth(r_o d) ⊆ depth(c) on E = {c ≤ rd}; backward: q₁d > b on the slab, hit at c = b | both directions hold | none |
| 1.4(b), (c), Checks | ℚ (π = 2, r = 1); ℚ(i) (π = 1 + i, r = 2); y = 1 | −i(1 + i)² = 2; 4·hear x at level 4; 1 ∈ port_0, on the hue, 1 ∉ L_1 | the last law needs membership, as stated | none |
| 1.4 at every prime | strictness for m ≥ 2, p ∈ L_r | clauses of the definition "every prime" of PressureLawsAndTaggedPacketsPartIII §4.10 | as stated | none |
| 1.5(b) | tag track, r_o ∉ L·b | T(0, r) = port(𝔹); r_o ∈ L·b puts r_s in band_i | holds | none |
| 1.5(c) | fee = λ(r_o/L)(aμ_c + ε) | λ r_s aμ_i ≤ fee; m·fee = λ r_o (m/L)(aμ_c + ε) ≤ λ r_o(rate + ε) as m ≤ L | holds; the library's proof (Sharp/Test/Routing.lean, Routed.paid) is the same | none |
| 1.5(d) | L = 1, t = 1, δ = 0; t = 0 | w = r_s L/r_o = 1; log 0 = 0 reads as t = 1 | holds | none |
| 1.5(e) | ε = 1/10, a = 1, b = (0.9, 1.1), c = (0.8, 1.3); ε = 1 | δ = 10⁻⁴e⁻¹²⁸; 1.1 ≤ 1.53, 1.3 ≤ 1.36; w·b ⊆ (0.8775, 1.1275); at ε = 1, b_c > 5a/2 > 2a | Check correct; ε = 1 empty | none |
| 1.5(e) collapse | x_i = p_i not frozen, y = 0, no relation | conclusion fails without Seeded | hypothesis implicit | C01 |
| 1.5(g) | levels | g at level 0, t at level Lkr, recovery at n = kr; hear(boost) = 2^(−kL)t | holds from PressureLawsAndTaggedPacketsPartVII §3.9(b)–(c) | none |
| 1.6(a), (b) | q = 0; band (1, p) | equality; p^k > abs(f(a) − f(b)) separates a, b; the digit clause of Sound asks d ≥ h | holds | none |
| 2.7(a) | trivial hue | every slice of hear(enc ∘ f ∘ sym) is 0 by the slab clause; blind pairs of η are blind for {0} | holds without the T2 separation | none |
| 2.7(c) | home station (z_v, id) | prev frozen ⇒ id frozen ⇒ Quiet(id) ⇒ e_z = 0 | holds | none |
| 2.7(f) split bound | g = 1, t = 0; g ≥ 1 | 0.000503 ≤ 0.003648 ≤ 0.367879; ⌊r + s⌋ − ⌊s⌋ ≤ r + 1 ≤ 2r; price(e^(8g)) ≤ 8g + log 3; e^(31g) ≥ 16g + 4, e^(6g) ≥ 8 | holds | none |
| 2.7(g), repair | Ω = ℕ, β = {∗}, D(n) = (n mod 3) − 1, g = 1 | k(n) = 3n; u of size 8, v of size log(e + e⁸) = 8.0011 ≤ 32 | live | none (C02 for the last paragraph) |
| 2.8 | N = ∅ | injectivity of s ↦ (X s, R s) leaves at most one symbol | no gap | none |
| 3.9(a′), (a″) | grid; w = 0 | √2/4 = 0.353553 < 0.367879; #𝒞·πe⁻²/4 ≥ π, #𝒞 ≥ 29.556 | 81 buckets; at least 30 | none |
| 3.9(b), (c) | x = 0; x = q; q = 0 | the zero flag forces coef(tag 0) = 0, the target flag coef(tag q) = q | holds | none |
| 3.9(d) | n = 1; h = 1/2 | 1/(1 − e^(−1/h)) ≤ 1 + h ⇔ e^(1/h) ≥ 1 + 1/h; e^b > e^b/2 | holds; variant fails | none |
| 3.9(e) | N = 324, H = 1 | Σe^(−κ) ≤ N(H + 2)e^(−N(H+2)) = 972e⁻⁹⁷² ≤ 1; (H + 1)κ − i = D − 1 | weighted sum ≤ e^(D+w−1) | none |
| 3.10(a), (a′) | K = ℚ; general K | u = 2^(j+1), w = (j + 1)log 2 − h > W; ratio (abs(σe)/abs(e)_v)^n e^(h+q) → 0 | holds | none |
| 3.10(b) | σ above a complex v | har_σ, har_σ̄ → 1 give Re → 1, Im → 0 | holds | none |
| 3.10(c) | n = 0, 1, W = 0 | abs(axis) ≤ e^W(1/2 − 2^(−n−1)); 0 < x < 1/2 | holds | none |
| 3.10(d) | K = ℚ, k = 0, 1 | 1 and 2 classes; abs(σz) ≤ abs(Re) + abs(Im) = max(abs(har_σ z), abs(har_σ̄ z)) | holds | none |
| 3.10(f) | A = g = 1; "every real H" | 15360 ≤ 250000 = 10⁶/4; the library takes H from an existence lemma with these seven bounds and C = 1000000·A·A (Sharp/Payload/Complete.lean, high_exists, layouts) | as stated | none |
| 3.10 Comparison | complex place | max(abs(Re + Im), abs(Re − Im)) = abs(Re) + abs(Im) ∈ [abs(z), √2·abs(z)] | μ_M ≤ μ_H ≤ √2·μ_M | none |
| 4.11(a) | the library's proof | hypotheses PrismAPI, Local, DigitSupply, Layouts, ConsoleSupply; conclusion for every number field F (Sharp/Test/Transmission.lean lines 23–28) | as stated | none |
| 4.11(c), (c′) | grid; #𝒞 ≤ e^(10⁶)/10⁵³ | (10⁶ + 1)(10⁶ + 2) = 1000003000002; ×324 = 324000972000648; C₀ = 324000973000649 < 10¹⁵; 10⁴⁰C₀ < 10⁴⁷ + 0.400002·e^(10⁶); e^(10⁶) = 10^434294.48 | A = e^(10⁶), C = 10⁶e^(2·10⁶) | none |
| Conventions, repair | import lines of the library | 122, 53 and 104 modules reached from Transmission, Complete and Console; none under Analytic/Zeta, DES, PNT; Flowering reaches PNT | agrees | none |

**Citations of other roadmaps.** Each cited section was opened at the head of the open pull request that adds its roadmap (the heads are those of round 1), Isoperimetry on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 | yes | yes | positive cells, signal models, W(A), branch, signal, worlds, forward, Carries |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6 | yes | yes | 2.3(e) ports, All, hues; 2.5(c); 3.6(a)(ii)–(vii) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 1.5 | yes | yes | 1.3(d) slabs; 1.4(d) separation of slopes in the sum form; 1.5(e) |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(ii) for a field, a finite set and a subalgebra; (d)(iii) for a forward world |
| 1.2 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.9, 2.1 and 2.2 | yes | yes | branch(v, j), Tag, PowerTag, the tag rule for K Galois on horizontally bounded cells, Probing |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §§2.4, 3.7 and 4.9 | yes | yes | 2.4(e); PrismAPI; 4.9(a) kernel generated by the image of β(i), K Galois; (b) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (b) stations, home stations |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks |
| 1.3 | PressureLawsAndTaggedPackets §§1.4 and 1.5 | yes | yes | Deep_k, Hit_w(l, h, d, g) |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (c), (e) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks: All, scalar, T(0, 0) everything, products |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Quiet |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | both definitions; saturation is that of ⋂ L_n, which is what 1.4(a) uses |
| 1.4 | PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6 | yes | yes | germ stage, injectivity of ι |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §§2.5 and 3.9 | yes | yes | 2.5(a) layers; 3.9(a) Decode in the membership form |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d), for the third Check only |
| 1.5 | PressureLawsAndTaggedPackets §§1.9, 2.9 and 2.10 | yes | yes | Scale, Fit (a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b), rate = (m/L)aμ_b, designs |
| 1.5 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | padding, band with 2a_b < b_b |
| 1.5 | PressureLawsAndTaggedPacketsPartV §§3.6 and 4.8 | yes | yes | Supplies, tint, layouts, Valid |
| 1.5 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | On, Window, Like |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §§2.5, 3.8, 3.9 and 4.12 | yes | yes | Pure with its three clauses; Prefix; 3.9(b)–(d); g_ε = 32 − log ε, e^(−4g_ε) ≤ ε/100 |
| 1.5 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | (b) Upshot |
| 1.6 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.2 and 2.9 | yes | yes | Sound with its exact and digit clauses (band (a, pa), d ≥ h), the cold limit, Free |
| 1.6 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (b) |
| 2.7 | PressureLawsAndTaggedPackets §§1.5, 1.7, 1.9, 2.2, 2.3, 2.4 and 2.9 | yes | yes | Carries, Dom, Vanish, the quiet law, the merge clause, flankFee, Upgrade |
| 2.7 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 3.6 and 3.7 | yes | yes | 2.4(a)–(b) Win, Get, live games; 3.6(b)–(c); 3.7(a)–(e); its Scope leaves these proofs here |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) markers |
| 2.8 | PressureLawsAndTaggedPackets §§2.2, 2.3, 2.4, 2.5, 2.9 and 2.10 | yes | yes | Laws, SeedGate(D) clause by clause, Works |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI |
| 2.8 | PressureLawsAndTaggedPacketsPartV §§2.4, 3.6, 3.7 and 4.8 | yes | yes | one play from Win(0.9c, task_n) at cost #N·c |
| 2.8 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(z, C) |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §§4.11 and 4.12 | yes | yes | B = 1000·β(C, W); Win(0.9·Lε) with Cube(Lw + L·D·log(2L/ε)) |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §§3.9, 4.10 and 4.11 | yes | yes | Vocabulary; targetWidth; 4.11(d) under 32 ≤ A ≤ g |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b), the text the Lean file transcribes |
| 3.9 | Isoperimetry Layer 2 | yes | yes | the layer's opening text records the inequality for bounded sets; the Tau Ceti declaration asks only boundedness |
| 3.10 | PressureLawsAndTaggedPackets §§1.10, 2.8, 2.9, 2.10 and 2.12 | yes | yes | Cube, Forecast, Scale, Fit, Good, r_F ≥ 1 the radius of the chosen tiling |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes | yes | tilings; the box counts with n_K·R_K/2 |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (c) Layouts |
| 4.11 | PressureLawsAndTaggedPackets §§2.5 and 2.10 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors; Engines for Galois totally complex K |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.10 | yes | yes | PrismAPI holds; (a) Local holds, r ≥ 1 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §§3.7, 4.8 and 4.9 | yes | yes | ConsoleSupply; (a) GateStep, GateStepAll; (b) Transmission; (c) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | (a) the fuel supply from DigitSupply |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | (b) a prefix fuel once Fuel(wide, C) |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §§2.6 and 3.9 | yes | yes | reserve(C) = max(e^(10⁶), 10⁴⁰C); (e) under reserve(C) ≤ A and 1 ≤ m ≤ L ≤ 2m |

Compared only: GlobalFields, GeometryOfNumbersAndQuadraticArithmetic and IrreducibilityCriteriaAndPrimeDivisors are on main; RankAndOrderOfVanishing is earlier in the merge order; none is on a needs line. The prose claims of the Conventions on other parts hold at their heads: PressureLawsAndTaggedPacketsPartIV calls its ready reels stations (its 2.2), PressureLawsAndTaggedPacketsPartII has the chip agreement, PressureLawsAndTaggedPacketsPartVIII has its own tiles and Funded and says they are not those of this roadmap, PressureLawsAndTaggedPackets §1.9 has the simple tag and PowerTag.

**Direction.** Dependency check:

    depcheck: 120 roadmaps, 544 edges, 0 problem(s)

No UPWARD or CYCLE line. Section check (the citations of the eight parts not on main read at the heads of the open pull requests that add them):

    sections: 0 finding(s) against 3846301321ec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No cited roadmap names this one as a supplier: the other parts name it as the place where proofs are given, and PressureLawsAndTaggedPacketsPartXII, earlier in the order, takes Engines as a hypothesis. Every needs line writes its lists of another roadmap's sections after the roadmap's full name and a plural section sign.

**Pinned declarations.** Mathlib: `IsCompact.finite_cover_balls` (alias of `finite_cover_balls_of_compact`), `NumberField.Embeddings.card`, `Real.add_one_le_exp`, `NumberField.Units.dirichletUnitTheorem.exists_unit` (log (w u) < 0 at every w ≠ w₁), `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `Ideal.absNorm_span_natCast`, `NumberField.InfinitePlace`, `NumberField.IsTotallyComplex`, `NumberField.RingOfIntegers.basis`, `IsLocalization.mem_map_algebraMap_iff`, `Finite.exists_infinite_fiber`, `Nat.nth`, `Filter.Germ`. Tau Ceti: `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` in the file the README names, for a bounded set, with no measurability hypothesis.

**Policy and ownership.** The pull request changes only the package's folder; `additions.json` has no addition; no gap, no "must provide", no pull-request number, no process word, no machine path and no line number of a source in the README or the Lean file; every section has a needs line and locators. No roadmap on main or open states chip systems, the digit supply, rational ideals of this kind, read depths, decoders of a radio or signed binary cells; the claims of PressureLawsAndTaggedPacketsPartV that are proved here are stated there with the same hypotheses and its Scope leaves their proofs to this roadmap, as the Scope here says.

**Headline theorems.** The digit supply (stated in Lean), the layout supply, the gate step with its constant, and "tests read the world" (1.3(d), 1.4(d)); the last three are named in the module docstring as not statable, with their missing carriers.

Filed text: 11 sections compared, with the scope, analytic-input, status and notation paragraphs (board issue 40992); departures: none. C01 concerns wording the filed §5(e) shares; it is a small correction on the mathematics, not a departure. Statuses are as filed, section by section. 1.1(a′), 1.1(d), 1.3(b′), the clauses of 1.4 at every prime, 2.7(d)–(g), 3.9(a′), (a″), (f′), 3.10(a′), (b′), (d′), (e′), 3.10(f) for every admissible H and 4.11(b) with GateStepAll and (c′) are added beside the filed forms and are true (table above). The filed remark that PressureLawsAndTaggedPacketsPartXI uses the seed gate is not a statement; that roadmap takes seed gates only through the class SeedGate of PressureLawsAndTaggedPackets §2.9 and is a supplier here, so it is rightly not listed as a consumer.

## Not verifiable

- Neukirch99, Chapter I, (7.3): paywalled and recorded as uncertified; the route of 3.10(a) rests on the two Mathlib declarations, which I opened.
- The exact counts 125 and 54 of the import closures: seven files on the way could not be read (the service returned no text for them), so the counts reached are 122 and 53; no file read contradicts the sentence.
- OAI26lib: Sharp/Payload/Messages.lean and Sharp/Payload/Radio.lean, RankCircuits/W/{Tag, Branch, Depth}.lean, Sharp/Gate/{Lane, Selector, Vocabulary, Perturb}.lean and BSD/RADCOM/C02/Market/Sources.lean were not opened; the README names no declaration of the first two, and the others are named as located only.
- The T2 outline of 3.10(f), steps 1–10: its arithmetic (steps 1, 7), its use of 3.9(c), 3.10(a)–(e) and PressureLawsAndTaggedPacketsPartIV §4.8(c), and the library's final assembly were checked; the thirteen clauses of Valid and the entropy clause of Good were not derived.
- No Lean was elaborated in this pass; the types compared are the elaborated types supplied with the file, which the repair left unchanged.

## Source issues

- none

## For the human reviewers

- **Licence.** `charge`, `Digitizes` and `digitSupply` of `Suggested.lean` share name and statement with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Payload/Supply.lean and Sharp/Zoom.lean (Apache-2.0, copyright placeholder not filled in); binders and bodies differ.
- **Licence.** The sections correspond to groups of the library's files (1.3 to Test/DepthGauge, 1.4 to Test/Decoder, 3.9 to Payload/Peel and Supply, and so on), and README line 5 says the family restates that library, as the filed text asks.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ecd2edf8e3ce294ed39847bae10ba070d63b0054", "job": "RT-PressureLawsAndTaggedPacketsPartX~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
