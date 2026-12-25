<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44995#issuecomment-8052028490 -->
Red team round 1 pass a (claude) of c225919

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (6 of OAI26RHE, 9 files of OAI26lib), none shared beyond formulas and declaration names; largest share OAI26lib, a locator line in 11 of 11 sections (OAI26RHE in 7, Neukirch99 in 1); contents compared with OAI26RHE §3.6 (independent: the roadmap's order is 3.6.3, 3.6.8, 3.6.5, 3.6.14, 3.6.6) and with the file layout of OAI26lib as far as the README names it (the library's Test folder is split over Layers 1, 2 and 4, its Realize folder enters 2.7 and its Payload folder is Layer 3; the order Layer 1 → 2 → 4 and 3 → 4 is forced by the needs of 2.7, 2.8 and 4.11). Neukirch99 could not be read (uncertified), and 49 of the 58 library files the README names were not opened.

**Research link:** The gate step (4.11) is the input Engines(P, C) of the packet estimates of PressureLawsAndTaggedPacketsPartXII, through which the family reaches the statements on zeros of elliptic L-functions, rank and order of vanishing, and Tate–Shafarevich groups of OpenAI (2026), The Riemann hypothesis for elliptic curves over Q and their symmetric powers; README Summary and OAI26RHE 3.6.6–3.6.14.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose Lean files Transmission, Gates, Supply and Complete I opened and which state the headline targets. Field: number theory, passes. The pull request's author matches no author of a source.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and two format notes, none blocking. Every statement I could compute was recomputed (tables below), every cross-roadmap citation of a `*Needs:*` line was opened at the cited roadmap's current head, every pinned declaration was opened at the pin, all thirteen manuscript locators were read, and nine of the formal library's files were read, among them the four that carry the headline theorems.

Source independence: 15 passages compared with 2 sources (6 of OAI26RHE, 9 files of OAI26lib), none shared beyond formulas and declaration names; largest share OAI26lib, a locator line in 11 of 11 sections (OAI26RHE in 7, Neukirch99 in 1); contents compared with OAI26RHE §3.6 (independent: the roadmap's order is 3.6.3, 3.6.8, 3.6.5, 3.6.14, 3.6.6) and with the file layout of OAI26lib as far as the README names it (the library's Test folder is split over Layers 1, 2 and 4, its Realize folder enters 2.7 and its Payload folder is Layer 3; the order Layer 1 → 2 → 4 and 3 → 4 is forced by the needs of 2.7, 2.8 and 4.11). Neukirch99 could not be read (uncertified), and 49 of the 58 library files the README names were not opened.

Research link: The gate step (4.11) is the input Engines(P, C) of the packet estimates of PressureLawsAndTaggedPacketsPartXII, through which the family reaches the statements on zeros of elliptic L-functions, rank and order of vanishing, and Tate–Shafarevich groups of OpenAI (2026), The Riemann hypothesis for elliptic curves over Q and their symmetric powers; README Summary and OAI26RHE 3.6.6–3.6.14.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose Lean files Transmission, Gates, Supply and Complete I opened and which state the headline targets. Field: number theory, passes. The pull request's author matches no author of a source.

## C01 — The filed remark that the import closures of the library's gate-step files contain no file on zeta zeros is not in the roadmap

The filed text, §11 (board issue 40992), ends with a remark that the import closures of the library's files for Transmission and for the layout supply (125 and 54 files, counted from import lines) contain none of the library's files on zeta zeros or its prime-count file, and that the file of the gate step reaches the prime-count file only through the file in which GateStep is defined. The README keeps the conclusion (the Conventions bullet "The analytic input", line 40: no section uses a zero of a zeta function or the prime-count statement) but not this evidence for it, and the package's report does not list the remark in its table. It is commentary on the library, not a numbered statement, so I do not count it as a departure; a reader who wants to know why the bullet holds for the library, and not only for the routes written here, loses the reason. Would add one sentence to that bullet, or to the prose after the route of 4.11, saying what the filed remark says. I could verify only the first step of it: the file of the gate step imports the Transmission file, the console file and the file that defines GateStep (OAI26lib, Sharp/Gates.lean, its three import lines); the counts 125 and 54 I did not recount.

## C02 — Two passages restate what the cited owner already carries

In the route of 1.1(d)(ii) (line 73), finite interpolation is cited from PressureLawsAndTaggedPacketsPartXI §1.2(d)(ii) and then proved again in full, by an argument other than the one that section gives (indicators of fibres here; an induction over finite subsets there). A reader cannot tell which of the two is the route, and an implementer would prove the lemma twice. Both arguments are correct (I recomputed the one here: χ_a(a) = 1, χ_a(b) = 0 when f(b) ≠ f(a), E_c the indicator of f⁻¹(c), f = Σ c·E_c). Would keep the citation and the one-sentence statement, and drop the second proof or mark it as an alternative.

The Check "The split bound at g = 1 and t = 0" of 2.7 (line 305) is the Check "The fresh desk pays for the split" of PressureLawsAndTaggedPacketsPartV §3.7 with the same numbers (log 5961, log 5967, 0.000503, 0.003648, 8.6935). The numbers are right (recomputed below); as 2.7(f) is where the bound is proved, the Check may stay, and a clause saying that it is the Check of that section would spare a reader the comparison.

## C03 — The route of 1.1(d)(iv) uses the additivity of matching, which the cited clause does not state

The route (line 75) says that the separation of slopes of PressureLawsAndTaggedPacketsPartVI §1.4(d) gives Matches(high(l, t), tune(x) + tune(y), tune(x)). That clause gives the two halves, Matches(high(l, t), u, u) from Slope(l, a, u) with t < a, and Matches(high(l, t), u′, 0) from Slope(−l, b, u′) with −b < t; the sum of the two needs that Matches(f, ·, ·) is additive for the additive map high(l, t), which is immediate from "s_o y = f(s_o x) at every point" and the additivity of slices, but is said nowhere. One clause in the route ("and matching is additive, high(l, t) and the slices being additive") closes it. The statement of 1.1(d)(iv) is unaffected.

## N01 — `digitSupply` quantifies over number fields in `Type`, the two other theorems over every universe

`digitizes_focus` and `digitizes_wide` take `K : Type*`; `digitSupply` takes `K : Type`, as the library's and Part V's DigitSupply do, while its docstring and the README say "every number field". Nothing is lost mathematically (a number field has a model in `Type`); the docstring could say that the binder follows the shape of DigitSupply.

## N02 — 2.7 uses x, α and f before introducing them

The statement of 2.7 (lines 271–285) speaks of Vanish_x(f), of stations of x and of f : α → β without saying that x is a desk of P on a finite set α and f a map out of α; the Layer 2 opening fixes only P, T, K and κ. One clause at the head of the statement would do.

## Questions for the author

- References, Neukirch99 (line 592): the entry calls Chapter I, (7.3) "Dirichlet's unit theorem". As I remember the book, (7.3) is the theorem that the logarithms of the units form a complete lattice in the trace-zero space, which is what 3.10(a) uses, and the statement named Dirichlet's unit theorem is (7.4). The text is paywalled and I did not open it, so this is a question, not a correction: is the label right for (7.3)?

## Verified sound

**Counts.** Declarations read: 9 of 9 (6 definitions, 3 theorems), each compared with its elaborated type. README sections read: 11 of 11, every line, with the Conventions, Scope, supplier contracts and References. Locators verified: 13 of 13 of OAI26RHE (printed pages equal the page positions: the running head of position 250 prints 250); 9 files of OAI26lib (Sharp/Test/Transmission, Sharp/Gates, Sharp/Flowering, Sharp/Zoom, Sharp/Payload/Peel, Sharp/Payload/Supply, Sharp/Payload/Complete, Sharp/Test/DepthGauge, Sharp/Test/Decoder), in which all 19 names cited for 1.3, all 22 cited for 1.4 from the Decoder file, and the names cited for 3.9, 3.10 (cofinal, high_exists, layouts) and 4.11 (ConsoleSupply, transmission, gates, GateStep) are declared, none with `sorry`. Checks tested: 22 of 22. Sibling citations checked: 100 rows below, plus the 5 "compared only" citations. Pinned declarations opened: 11 of Mathlib, 1 of Tau Ceti.

**Suggested.lean, declaration by declaration.**

| declaration | context | README statement | compared | result |
| --- | --- | --- | --- | --- |
| `charge` | no variables; `ℝ → ℕ → ℝ` | 3.9(e): 1 + (H + 1)N(H + 2) | charge(1, 324) = 1 + 2·324·3 = 1945; the library's body 1 + (H+1)(N(1+(H+1))) is the same polynomial | agrees |
| `IsChipSystem` | `{𝒞 : Type*}`, bucket curried | 3.9(a) | ‖x‖, ‖y‖ ≤ e^w and equal buckets give ‖x − y‖ ≤ e^(w−1); no map into an empty 𝒞 exists, so no vacuous instance | agrees |
| `Mode` | `(K) [Field K]` | Part V §4.8(b): wide, focus(σ), σ a ring map K → ℂ | two constructors | agrees |
| `Mode.Admissible` | `[Field K]` | O_K in wide, O_K[1/2] in focus | in ℚ: 3/4 admissible in focus (4·3/4 = 3), not in wide; 1/3 in neither | agrees |
| `Mode.active` | `[Field K]` | all embeddings in wide, σ alone in focus | `Set.univ`, `{σ}` | agrees |
| `Digitizes` | `[Field K]`; binds w, S, then n, bit, c, κ | Part V §4.8(b), Digits | the five clauses in order; S = ∅ is met by n = 0 (sums 0 ≤ 1, 0 ≤ e^(D+w)); D only weakens the last clause, so the predicate is monotone in D | agrees |
| `digitizes_focus` | `[Fintype 𝒞]`, `IsChipSystem bucket`, `[NumberField K]`, `0 < H` all in the signature | 3.9(e), (f′) | #Chip(focus σ) = 2·2·#𝒞; proof recomputed (below) | true as typed |
| `digitizes_wide` | the same, K explicit | 3.9(e), (f′) | `4 * Fintype.card 𝒞 ^ Module.finrank ℚ K` parses as 4·(#𝒞)^n; #(K →+* ℂ) = finrank ℚ K by `NumberField.Embeddings.card` | true as typed |
| `digitSupply` | closed statement | 3.9(f) | D = charge(H, 4#𝒞) ≥ 1 for a chip system, which exists (3.9(a); the grid of (a′)); D′ = charge(H, 4·#𝒞^n) ≥ 1 | true as typed; not vacuous |

No declaration lost a binder (elaborated types compared one by one). No `set_option`, no `lemma`, no sorry'd data, two Mathlib imports, one namespace. One-tactic probe: `digitizes_focus` and `digitizes_wide` need the peel of 3.9(b)–(c) and the cost estimate of (e); `digitSupply` needs them and the existence of a chip system (a compactness argument, about 25 lines in the library): none is padding. Headlines: the digit supply is stated; the layout supply, the gate step, "tests read the world" and the theorems of Layer 2 are named in the module docstring with the carriers each lacks (designs with Good and Cube; setups, Laws, Engines, the prism statement; worlds, ghost sequences, radios, layer structures), none of which exists at the pins or in a roadmap's Lean file (search of the Lean files of main and of the open roadmaps for Digitizes, IsChipSystem, DigitSupply, Mode: no declaration). No stand-in is stated.

**The adversarial pass.**

| statement | instance | values | result |
| --- | --- | --- | --- |
| 1.1(a), (a′) | M = ℤ, K = ℚ, I = 2ℤ | 2·1 = ι(2), so ι(1) ∈ rational(2ℤ) = ℚ, 1 ∉ 2ℤ | saturation needed, as the Check says |
| 1.1(a′) | M = ℤ/2 | 𝒬_M = 0, 𝔹_M = (ℤ/2)^n; 2y = 0 ∈ I forces I = 𝔹_M | holds without injectivity |
| 1.1(a′) route | general M | nι(x) = ι(y) ⇒ m(nx − y) = 0 ⇒ mnx = my ∈ I ⇒ x ∈ I | correct |
| 1.1(d)(ii) | α = {a, b}, line spanned by 1_{a} | separates a, b; 1 ∉ line, 1 has no distinct values | subalgebra needed |
| 1.2(a) | n = 0 | branch⁰ = 𝔹, port everything | agrees with Tag of order 0 (Part I §1.5) |
| 1.3(a) | d ≤ 0 | Deep_k asks ‖ghost_j(D^m x)‖ ≤ exp(−p^j d) ≥ 1 at every j (p^j d ≤ 0 ≤ log p); W(A) has all iterates of norm ≤ 1 | gauge(d) = 𝕎 |
| 1.3(a) saturation | p ∣ n, p ∤ n | n = pn′: Deep_(k+1)(d, p·n′x) ⇔ Deep_k(d, n′x), induct; p ∤ n: ap^k + bn = 1 | correct |
| 1.3(c) product | c < a + b | e with c − b < e < a; digit(e)·digit(c − e) ⊆ digit(c), c − e < b | correct |
| 1.4 Check ℚ(i) | π = 1 + i, r = 2 | (1 + i)² = 2i, −i·2i = 2 | correct |
| 1.4 Check on (b) | K = ℚ, A ≠ 0 | 1 ∈ port_0, slice of 1 at every point is 0 (Part VI §1.3(d)), 1 ∉ L_1 as 2 is no unit of the quotient (Part III §4.10 Check) | "lies on" would be false; membership is right, and is the library's hypothesis (Decoder file, quiet_port) |
| 1.5(c) | depth track of (λD − h, fee) | λ r_s aμ_i ≤ fee gives depth(r_s(λ(D − aμ_i) − h)) ⊆ T(1, r_s); m·fee = λ r_o (m/L)(aμ_c + ε) ≤ λ r_o(rate + ε) | correct, rate = (m/L)aμ_c as in Part I §2.9 |
| 1.5(d) | L = 1, t = 1, δ = 0 | w = 1, r_s = r_o | reduces to "b inside k" |
| 1.5(e) | ε = 1/10, a = 1, b = (0.9, 1.1), c = (0.8, 1.3) | Fit: 0.5 ≤ 0.9, 1.1 ≤ 2, 1.1 ≤ 1.53; 0.5 ≤ 0.8, 1.3 ≤ 2, 1.3 ≤ 1.36; 0.9 ≤ 0.9; 1.2 ≤ 1.3; w·b ⊆ (0.8775, 1.1275); δ = 10⁻⁴e⁻¹²⁸ | Check correct |
| 1.5(e) | ε = 1 | b_c ≥ b_b + a > a_b + a ≥ a_c + 2a ≥ 5a/2 > 2a ≥ b_c | hypotheses empty, as the Check says |
| 1.5(e) route | \|log w\| ≤ ε/100 | \|w − 1\| ≤ 2\|log w\| ≤ ε/50 ≤ ε/4; (ε/4)a_b < εa as a_b < 2a; (w − 1)aμ_c ≤ (ε/4)·2 | correct |
| 1.6(a) | q = 0 | both sides Q_z(v, 0, t + t′) | gift |
| 2.7(c) | station (z_v, id) at (2, v) | step clause with sym = id: prev frozen ⇒ id frozen ⇒ Quiet(id) ⇒ e_z = 0 | correct |
| 2.7(f) split bound | g = 1, t = 0 | ⌊e⁸⌋ = 2980, 2·2980 + 1 = 5961, log = 8.69299; ⌊e + e⁸⌋ = 2983, log 5967 = 8.69400; −8.69299 + (1/2 + δ/2)(17.38699) = 0.000503; δ·10 + 4e⁻⁷ = 0.003648 | Check correct |
| 2.7(f) bound, general g | g ≥ 1 | price(r + s) − price(s) ≤ 2(⌊r+s⌋ − ⌊s⌋)/(2⌊s⌋ + 1) ≤ 4r/s; price(e^(8g)) ≤ 8g + log 3; e^(31g) ≥ 16g + 4; e^(6g) ≥ 8 | correct |
| 2.8 | N = ∅ | injectivity of s ↦ (X s, R s) leaves α with at most one point, prev is constant, hence frozen | no gap at the empty family |
| 3.9(a′) grid | same bucket | real and imaginary parts within 1/4; distance ≤ √2/4 = 0.353553 < e⁻¹ = 0.367879 | chip system, 81 buckets |
| 3.9 Check, coarse grid | ±(0.24 + 0.24i) | 2·0.24 = 0.48 rounds to 0; distance 0.678823 > e⁻¹ | not a chip system |
| 3.9(a″) | w = 0 | #𝒞·π(e⁻¹/2)² ≥ π ⇒ #𝒞 ≥ 4e² = 29.556 | ≥ 30; outer measure suffices (Tau Ceti statement asks only boundedness) |
| 3.9(d) | n = 1; h = 1/2 | e^b ≤ (1 + h)e^b; h·e^b = e^b/2 < e^b | Check correct; in general 1/(1 − e^(−1/h)) ≤ 1 + h |
| 3.9(e) | N = #Chip, κ = N(H+2) + i/(H+1) | Σe^(−κ) ≤ N(H+2)e^(−N(H+2)) ≤ 1; (H+1)κ − i = D − 1, so w − i + Hκ = D + w − 1 − κ | weighted sum ≤ e^(D+w−1) ≤ e^(D+w); matches the library's proof (Supply file) |
| 3.9 Check constants | grid | 4·81 = 324; 4·81² = 26244; charge(1, 26244) = 157465; 972·e⁻⁹⁷² ≤ 1 | correct |
| 3.10(a) | K = ℚ | u = 2^(j+1), w = (j+1)log 2 − h ≥ W once 2^j > e^(W+h) | correct |
| 3.10(a) | general K | \|σu\|/e^(w−q) = (\|σe\|/\|e\|_v)^n e^(h+q) → 0, as \|σe\| < 1 ≤ \|e\|_v | correct |
| 3.10(c) | n = 1, W = 0; n = 0 | \|x − 1/4\| < 1/4 ⇔ 0 < x < 1/2; \|axis\| ≤ e^W(1/2 − 2^(−n−1)) | correct |
| 3.10(d) | K = ℚ, k = 0, 1 | 1 class; 2 classes, representatives 0, ±1, bound 2r_ℚ ≥ 2 (r_F ≥ 1 in Part I §2.12) | correct |
| 3.10(f) step 7 | A = g = 1 | 14400 + 960 = 15360 ≤ 250000 = 10⁶/4; in general 960g ≤ 235600·A·g² | correct |
| 3.10(f) | "every real H with …" | the library obtains H from an existence statement with exactly these seven bounds (Complete file, high_exists), so every such H serves | the wider reading is sound |
| 4.11(c′) | grid | (10⁶+1)(10⁶+2) = 1000003000002; ×324 = 324000972000648; C₀ = 324000973000649 < 10¹⁵; e^(10⁶) = 10^434294.5 | A = e^(10⁶), C = 10⁶e^(2·10⁶) |
| 4.11(c′) | #𝒞 ≤ e^(10⁶)/10⁵³ | 10⁴⁰C₀ < 10⁴⁷ + 4.00002·10⁵²·#𝒞 ≤ 10⁴⁷ + 0.41e^(10⁶) | A = e^(10⁶) |
| 4.11(a) route | steps 1–5 | follow the library's proof of transmission line by line (fuel supply, reserve, Layouts at the reserve, Local, console, prefix fuel, Layouts at (K, π, B_f), seed gate, response table, works) | agree |

**Citations of other roadmaps.** Each was opened at the head of the open pull request that adds the roadmap (Isoperimetry on main). "yes" means I read the clause used; "yes (terms)" means I read the section's heading and found there the definitions this roadmap takes from it, without reading every clause.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes (terms) | scenes, frames, cells, positive and horizontally bounded cells |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes (terms) | signal models and the laws of their projections |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | W(A), A_inf, Deep_k, e^W, branch(v, j), signal |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | worlds, forward, proj, Carries |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (e) ports, points, hues; (f)(ii) equal cuts of equivalent normals |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.5 | yes | yes | (c) the germ stage; germs lying 𝒰-most in a preserved subgroup form an All port, an ideal if the subgroup is |
| 1.1 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, injectivity (ii), tune (iii)–(iv), claims (v)–(vii) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) slab laws, 0 and 1 lie on every port |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (d) the two matching clauses; their sum is C03 |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | (e) product of positive elements lying on a hue |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(ii) T1, (d)(iii) T2, as this roadmap's status line says |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes | yes | branch(v, 0) |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Tag_w, Tag of order 0 always holds |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes (terms) | PowerTag, desks |
| 1.2 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the tag rule, on horizontally bounded cells, K Galois |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Probing: each desk Sound at its own world |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (e) A_inf-linearity of e^W |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | Witt prisms, PrismAPI |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (a) kernel generated by the image of β(i), K Galois; (b) tag rule under PrismAPI |
| 1.2 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (b) stations, home stations |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | yes | yes | Deep_k |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit_w(l, h, d, g), labels |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (c) Deep_k(h, x) ⇔ x ∈ (t, p^k); (e) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks: All, scalar, T(0, 0) everything, product law |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Quiet |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at every prime, with the clauses used (step, strictness for every m ≥ 2, saturation, silence, decoding) |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.5 | yes | yes | (c) |
| 1.4 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes | yes | (a) layers |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §3.9 | yes | yes | (a) Decode(B, h, ϖ), in the membership form |
| 1.5 | PressureLawsAndTaggedPackets §1.9 | yes | yes (terms) | desks |
| 1.5 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale, Fit (a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b), rate |
| 1.5 | PressureLawsAndTaggedPackets §2.10 | yes | yes | designs with centres, goals, pad |
| 1.5 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | padding clause, band with 2a_b < b_b |
| 1.5 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) |
| 1.5 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (c) Supplies, tint, layouts, Valid |
| 1.5 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks, windows, likeness |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes | yes | (b) Pure |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §3.8 | yes | yes | (a) Prefix |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §3.9 | yes | yes | (b) transfer and raising, (c) recovery, (d) decoding a prefix relation |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §4.12 | yes | yes | (a) g_ε = 32 − log ε, e^(−4g_ε) ≤ ε/100 |
| 1.5 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | (a) Supply, (b) Upshot |
| 1.6 | PressureLawsAndTaggedPackets §1.6 | yes | yes (terms) | reads, tests, exact reads |
| 1.6 | PressureLawsAndTaggedPackets §1.7 | yes | yes (terms) | flows, contexts |
| 1.6 | PressureLawsAndTaggedPackets §1.8 | yes | yes (terms) | the flow laws |
| 1.6 | PressureLawsAndTaggedPackets §1.9 | yes | yes (terms) | desks |
| 1.6 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Sound with its exact and digit clauses (band (a, pa)), the cold limit of Probing |
| 1.6 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 1.6 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (b) stations |
| 2.7 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Carries on horizontally bounded cells, transitive |
| 2.7 | PressureLawsAndTaggedPackets §1.7 | yes | yes (terms) | Dom |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes | yes (terms) | Vanish |
| 2.7 | PressureLawsAndTaggedPackets §2.2 | yes | yes | the quiet law: Quiet(id) at x_v gives e_x = 0 |
| 2.7 | PressureLawsAndTaggedPackets §2.3 | yes | yes (terms) | Grading with its merge clause |
| 2.7 | PressureLawsAndTaggedPackets §2.4 | yes | yes (terms) | Angular, the flank fee |
| 2.7 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (e) Mark, Slope, rooted |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes (terms) | watches, games, Win, live games |
| 2.7 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (b), (c) Step with its frozen clause, the upgrade claim |
| 2.7 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (a) Barrier, fee, Pad; (b) the three moves; (c)–(e) |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) under the ceiling (tilt_l(t), 0) at rate r gives Mark(l, t·r) |
| 2.8 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Probing |
| 2.8 | PressureLawsAndTaggedPackets §2.3 | yes | yes (terms) | Grading |
| 2.8 | PressureLawsAndTaggedPackets §2.4 | yes | yes (terms) | Angular |
| 2.8 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 2.8 | PressureLawsAndTaggedPackets §2.9 | yes | yes | SeedGate(D), clause by clause |
| 2.8 | PressureLawsAndTaggedPackets §2.10 | yes | yes | Works, clause by clause |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI |
| 2.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes (terms) | Win, tasks |
| 2.8 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (c) |
| 2.8 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (d) consoles, Games, one play at cost #N·c from Win(0.9c) |
| 2.8 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (c) Valid |
| 2.8 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(z, C) |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | (b) prefix fuel, B = 1000·β(C, W), β = 16C + W + 1 |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §4.12 | yes | yes | (b) Win(0.9·Lε, …) with Cube(Lw + L·D·log(2L/ε)) |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §3.9 | yes | yes | (c) Vocabulary |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | (e) targetWidth |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §4.11 | yes | yes | (d) Win(0.9·n_K·L·e^(−g), …) under 32 ≤ A ≤ g |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b), the text the Lean file transcribes |
| 3.9 | Isoperimetry Layer 2 | yes | yes | its opening text records the isodiametric inequality for bounded sets as proved in Tau Ceti; no numbered section of the layer states it, so the layer is the right citation |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes | yes | Cube, Hartley coordinates |
| 3.10 | PressureLawsAndTaggedPackets §2.8 | yes | yes | Forecast |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale, Fit |
| 3.10 | PressureLawsAndTaggedPackets §2.10 | yes | yes | Good |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1, the radius of the chosen tiling |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes | yes | tilings; (c) the box counts with n_K·R_K/2 |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (c) Layouts |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws contains Angular and Grading |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | yes | yes | Gates, Engines (Galois totally complex K) |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | PrismAPI holds (T2) |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | (a) Local holds (T2), r ≥ 1 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (e) ConsoleSupply |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | DigitSupply, Layouts |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.9 | yes | yes | (a) GateStep, GateStepAll; (b) Transmission; (c) the composition |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | (a) the fuel supply |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | (b) every ϖ has a prefix fuel once Fuel(wide, C) |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §2.6 | yes | yes | (a) reserve(C) = max(e^(10⁶), 10⁴⁰C); (c) reserve ≥ 1000 |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §3.9 | yes | yes | (e) the response table, from the focus fuel, reserve(C) ≤ A, 1 ≤ m ≤ L ≤ 2m |

Compared only (no need): GlobalFields §3.3 (strong approximation) and §3.5 (S-units, the lattice in the hyperplane), GeometryOfNumbersAndQuadraticArithmetic §4.4 (`latticeCoveringRadius`), IrreducibilityCriteriaAndPrimeDivisors §2.1 (it uses `NumberField.Embeddings.pow_eq_one_of_norm_le_one`), RankAndOrderOfVanishing §4.1 (the prime count): each exists and says what the README says of it.

**Direction.** No roadmap this one cites is later in the merge order, and no cited roadmap cites this one as a supplier: the other parts name it only as the place where proofs are given (Parts V, VI, VII, IX, XI) and Part XII takes the gate step through Engines of PressureLawsAndTaggedPackets §2.10. The claims of Part V that are proved here (its §3.6(a)(v)–(vii), the upgrade of §3.6(c), the slopes and moves of §3.7 and ConsoleSupply) are stated there and cited here with the same hypotheses; the Scope section says so.

Dependency check:

    depcheck: 124 roadmaps, 570 edges, 0 problem(s)

Section check:

    sections: 0 finding(s) against aa694dcb7596 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Pinned declarations.** Mathlib: `IsCompact.finite_cover_balls` (an alias of `finite_cover_balls_of_compact`), `NumberField.Embeddings.card`, `Real.add_one_le_exp`, `NumberField.Units.dirichletUnitTheorem.exists_unit` (statement as the supplier contract gives it), `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `Ideal.absNorm_span_natCast`, `NumberField.InfinitePlace`, `NumberField.IsTotallyComplex`, `NumberField.RingOfIntegers.basis`, `IsLocalization.mem_map_algebraMap_iff`. Tau Ceti: `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` in the file the README names, for a bounded set of a finite-dimensional real inner product space, with no measurability hypothesis, as the contract says.

**Policy.** The change is the package folder only; `additions.json` is empty and the README has no gap and no "must provide". No pull-request number, process word, machine path or line number of a source in the README or the Lean file. Every section has a needs line and locators.

**Ownership.** No roadmap on main or open states chip systems, the digit supply, rational ideals of this kind, read depths or signed binary cells (search of all READMEs); this roadmap is the owner the other parts name.

Filed text: 11 sections compared; departures: none (C01 is a remark of commentary, not a numbered statement). §1(c)'s citation "Part VI §1(a)" is followed to PressureLawsAndTaggedPacketsPartV §2.3(f), where the statement stands and which Part VI §1.1(a) itself cites. Statuses are as filed (T1, T2 and "proved in the collection's Lean development" section by section). 3.10(f) for every admissible H and 4.11(b) with GateStepAll are stated beside the filed forms and are true (table above).

## Not verifiable

- OAI26lib: 49 of the 58 files the README names were not opened (among them the Frozen, Routing, Seeding, Homing, Purchase, Reports, SeedGate and Perturbation files of the Test folder, the Realize folder, and sixteen files of the Payload folder). The declaration names cited from them, and the statuses "proved in the collection's Lean development" for 1.1, 1.2, 1.5, 1.6, 2.7 and 2.8, rest on the nine files read and on the reading of the earlier rounds.
- Neukirch99, Chapter I, (7.3): paywalled, cited by its locator (see the question above).
- The counts of the filed remark of C01 (125 and 54 files in two import closures).
- The T2 outline of 3.10(f), steps 1–10: I checked its arithmetic (steps 5, 7), its use of 3.9(c), 3.10(a)–(e) and Part IV §4.8(c), and the library's final assembly; the thirteen clauses of Valid and the entropy clause of Good were not derived.

## Source issues

- none

## For the human reviewers

- **Licence.** `charge`, `Digitizes` and `digitSupply` of `Suggested.lean` agree in name and statement with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Payload/Supply.lean and Sharp/Zoom.lean (Apache-2.0; its copyright placeholder is not filled in).
- **Licence.** The sections correspond one to one or two to the library's files (1.3 to Test/DepthGauge, 1.4 to Test/Decoder, 3.9 to Payload/Peel and Supply, and so on), as the filed text asks ("in the source's own form").
- **Not tested.** OAI26lib has the largest share of the locators; 9 of the 58 files the README names were read, so wording and arrangement were compared with those nine and with the file names only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c225919b0d80ec232d375da985a1b314e0dc5b5d", "job": "RT-PressureLawsAndTaggedPacketsPartX~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
