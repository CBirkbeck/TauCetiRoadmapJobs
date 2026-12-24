<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44507#issuecomment-8022395731 -->
Red team round 1 pass a (claude) of 87300b4

Verdict: accepted

**Source independence:** 23 passages compared with 2 sources (7 of OAI26RHE at its locators, 16 docstrings of OAI26lib), none shared beyond formulas and runs of at most seven words in the restatement of Lemma 3.118 (the list of what its constant depends on); largest share OAI26lib, about 60 of about 73 locators; contents compared with OAI26lib: Layers 1–4 correspond in order to its modules Tie, Crown, Prefix, Lane, a sectioning the filed text fixes and an order the needs of 2.5 on 1.2–1.3, of 3.8 on 2.5–2.6 and of 4.11 on 3.10 force (see the human reviewers' section); against OAI26RHE 3.6.4 and 3.6.8: independent.

**Research link:** Layers 1–2 are the formal library's form at the prime 2 of the power lemma (Lemma 3.118) of OpenAI (2026), and Layers 3–4 of its encoding of initial digits (3.6.8), steps toward the gate step behind that collection's results on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups. Rests on the README Summary and on OAI26RHE 3.6.4 and 3.6.8, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the four headlines are declarations of github.com/openai/math, opened at commit 25d68c0 (`Knife.diagonal`, `Crown.make`, `Decode.recover`, `Fuel.seed`); the preprint is unrefereed. Field: mathematics (number theory). No cited author matches the pull request's author. Fit: no carrier at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Two small corrections and one format note, none blocking. Every statement, route, Check, supplier citation and source locator of the README was recomputed or opened; the tables below carry the values.

## C01 — Section 2.6 uses hues, points and positive elements of PressureLawsAndTaggedPacketsPartV §2.3 that its needs line does not list

A reader who builds 2.6 from its `*Needs:*` line (line 217) finds 1.1, 1.2, 2.5 and three sections of PressureLawsAndTaggedPacketsPartVI, but the definition of a row quantifies over hues ("for every hue h", line 203), clause (d) asks every u_m to be positive (line 210), and the route of (d) takes a point o (line 215): all three notions are defined in PressureLawsAndTaggedPacketsPartV §2.3(e), which 2.5, 3.8 and 3.9 list for exactly these uses. The same holds for 1.4, whose route equates slices "at every point p" (line 137) with only PressureLawsAndTaggedPacketsPartV §2.4 listed. No edge of the merge order is lost (2.5 and 1.1 carry the section, and the roadmap already depends on that part), so this is not a finding. The smallest change: add `PressureLawsAndTaggedPacketsPartV §2.3` to the `*Needs:*` lines of 2.6 and 1.4 and to the two sentences of the Dependencies paragraphs of Layers 1 and 2 (lines 156 and 255).

## C02 — The Conventions say every library locator lies under Sharp/Gate, and 4.12 cites a file outside it

The bullet on sources (line 22) says that the locators of OAI26lib "are paths under lean/OAI/NumberTheory/RankCircuits/Sharp/Gate (written Gate/)". The locators of 4.12 (line 397) cite "OAI26lib Analytic/Hartley.lean (norm_le_har, abs_har_le)", which is lean/OAI/NumberTheory/RankCircuits/Analytic/Hartley.lean (opened at commit 25d68c0: both declarations are there), not a file under Sharp/Gate; a reader following the convention looks for Sharp/Gate/Analytic/Hartley.lean, which does not exist. The References entry (line 506) already names the right folder. Smallest change: in line 22 add "and, for the two Hartley bounds of 4.12, RankCircuits/Analytic/Hartley.lean", or write the full folder in line 397.

## N01 — One letter carries three meanings without a word in the Conventions

In 2.6 and 3.8, z is the real centre of a window; in 1.4, 2.7 and 3.10 it is a mode; in 1.1–1.3 and the route of 4.12 it is an element. The Conventions disambiguate h (line 45) and not z. A clause "z is a mode in Width(z, ·, ·), Fuel(z, ·) and Bound(z, ·, ·), a real in Window_T(·, z, ·, ·), and an element elsewhere" would do; a matter of taste.

## The pass: declarations of Suggested.lean

| declaration | section | context | README statement | result |
| --- | --- | --- | --- | --- |
| (none) | `namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVII`, empty | no `variable`, no instance, no `set_option`, one import (`Mathlib.NumberTheory.NumberField.Basic`, present at the pin) | the module docstring names the four headlines (1.3, 2.7, 3.9(c), 4.12(b) with 4.12(c)) as not statable and what each lacks | agreed: each statement mentions a stage (PressureLawsAndTaggedPacketsPartV §2.3) or a live game (its §2.4); neither pinned library has stages, scenes with tripods, actions or games (searched the pinned Tau Ceti for Tripod, Stage, Hartley: the only hits are CW towers and staged computability, unrelated). The four docstring statements were compared clause by clause with README 1.3, 2.7, 3.9(c) and 4.12: same hypotheses and constants. No stand-in, no padding, no sorry'd data. |

Headline theorems of the README (lines 8–11): the diagonal lemma (1.3), the power lemma at 2 (2.7), recovery (3.9(c)), the seed transaction (4.12(b), general form 4.12(c)). None is statable at the pins; each is named in the module docstring with the missing carriers. The arithmetic lemmas (2.6(c), 4.12(a)) are statable but are not headlines, and the file rightly leaves them out.

## The pass: README targets, with the values computed

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, knives | d = (1/2, 0.1), r = 1; d = (0.6, 0.1) | lo = 0.4, hi = 0.6, sum 1; lo + hi = 0.5 + 0.7 = 1.2 | as stated | none |
| Conventions, Bound | ℚ(i): c = 1 + i; c = (1 + i)/2 | abs = √2 ≈ 1.414 ≤ e; norm of (1 + i)/2 is 1/2, not integral | as stated | none |
| 1.1(b) Near gives a > 0 | r = 1, d = (1/2, 0.1); r = 0; r = −1 | a ≥ 0.4 > 0; Near(0, 0) holds with a = 0; lo(−1) = −0.4 > hi(−1) = −0.6, no a | true for r > 0 only, as stated; Check agrees | none |
| 1.1(c) near legs at t = 1/2 | d = (1/2, 0.1), r_p = 1, (a, b) = (0.3, 0.7), (0.7, 0.3), (0.45, 0.55) | a < lo: select(x, y) = 0, b = 0.7 > 0.6: select(y, x) = s_p(yx), tie = 0; a > hi: tie = s_p(xy) − s_p(xy) − 0 = 0; a in band: no conclusion drawn | true | none |
| 1.1 Check, why t = 1/2 | d = (0.6, 0.1): a = 0.4, b = 0.6; d = (0.4, 0.1): a = 0.2, 0.6 | lo = 0.5, hi = 0.7, b in band; lo = 0.3, hi = 0.5: a = 0.2 gives b = 0.8 > 0.5, a = 0.6 gives b = 0.4 in band; (1 − t + η) ≥ (t + η) iff t ≤ 1/2, (1 − t − η) ≤ (t − η) iff t ≥ 1/2 | as stated; both are knives (0 < η < t, t + η < 1) | none |
| 1.1 Check, the unit | x = y = 1 | s_p(1) = 0; 1 has rate 0 < lo(r_p), both selections 0; tie = 0 | true | none |
| 1.1(d) localisation | pairs with a + b ≠ r_p; a pair with a zero slice | value has rates r_p and a + b, hence 0; zero lies in V | route complete (expansion of PressureLawsAndTaggedPacketsPartVI §1.5(d) needs x, y positive: present) | none |
| 1.2(b) second sentence | Q = A, V = P an All ideal | P·A ⊆ P; y lies on A trivially | true | none |
| 1.2(c) differences | bilinear expansion | tie(x − x′, y) + tie(x′, y − y′) = tie(x, y) − tie(x′, y′) | true; x − x′, y − y′ positive since Ge(0) is a port | none |
| 1.2(d) and its Check | a = b = 2 | Tied(2x, 2y, 4z); a linear law would give 2 s_p z = 4 s_p z, so s_p z = 0 in characteristic ≠ 2 | Check is not vacuous: it excludes the linear reading | none |
| 1.3 diagonal lemma | route Steps 1–3 recomputed; the wrong model "V closed under halving" not assumed | tie(x, x) = tie(u, u) + tie(v, v) + 2 tie(u, v); tie(u, u) ∈ Lt(2c), tie(v, v) ∈ Gt(2c), 2c ≠ 0; s_p(y²) = tie(y, y) + 2 select(y, y); slices of y² at rates in [2a, 2b], 2a > 0 | true; agrees with the library's `Knife.diagonal` (OAI26lib line 175: same hypotheses P, Q All, V, W ports, twice, strict) | none |
| 1.3 Checks | S = ℤ: ϖ = 2, k = 1, x = 4 and x = 2; ϖ = 4, k = 0, x = 2 | 16 ∈ 8ℤ and 4 ∈ 4ℤ; 4 ∉ 8ℤ; 2 ∈ ℤ, 4 ∈ 4ℤ, 2 ∉ 4ℤ | as stated | none |
| 1.4 ties in a live game | C = 1, g = 32; C = 1, g = 2 | widths: a + b + C(g + 1) + 2 against a + b + 2Cg: 35 ≤ 64; 5 > 4 | margin C(g − 1) ≥ 2 holds for C ≥ 1, g ≥ 32; two Get(g + 1) give Get(g) by the pair rule (2/e ≤ 1) | none |
| 2.5(a) trivial layers | B_n = A; B_n = {0} | four laws hold in both (strict for {0}: u = 0) | as stated | none |
| 2.5(b) Pure(1, p, p); the zero output | L = 1; y = 0 over p of exact level l | 1·n = n; Level(Ll + 1, 0) holds, next would give Level(l + 1, p): excluded | definition determines its object against the zero model | none |
| 2.5(c) purity under a diagonal tie | P = B_(Ln), Q = B_(2Ln), V = B_(2Ln+1), W = B_(Ln+1) | twice at 2Ln; strict at Ln reads B_(Ln) ∋ u, B_(2Ln+1) ∋ u² ⇒ B_(Ln+1) ∋ u | hypotheses of 1.3 met exactly | none |
| 2.5 Check, twice | ℤ₂, ℤ₃ | 2u ∈ 2^(n+1)ℤ₂; 2 ∉ 3ℤ₃ | as stated | none |
| 2.6(b) rows of length one | m = 0, 1; η = 0 | window of order 0 from On; radius ε − 4η ≤ ε | true for η ≥ 0 | none |
| 2.6(c) log bound | η = 1/8, r = 1, a = 3/8 and 5/8; knife (1/2, 0.45), a = 0.05 | abs(log 0.75) = 0.2877, log 1.25 = 0.2231, both ≤ 0.5; log 10 = 2.3026 > 1.8 | true with η ≤ 1/8 (r ≤ (8/3)a ≤ 4a); fails without it, as the Check says | none |
| 2.6(d) doubling | radii at L = 1, 2 | 4η + ε − 8ηL ≤ ε − 4ηL iff 4η ≤ 4ηL; output radius ε − 4η·2L | true for L ≥ 1, η > 0 | none |
| 2.7 power lemma at 2 | L = 1, 2, 4, 8 | costs 4, 8, 16, 32 units of e^(−g); doubling 4L + 2L + 1 = 7, 13, 25 ≤ 8, 16, 32; widths w, 2w + 2Cg, 4w + 6Cg, 8w + 14Cg; 2(Lw + (L − 1)2Cg) + 2Cg = 2Lw + (2L − 1)2Cg; ties 2L − 2 + k = 3, 8 | true; indices (min(m, L), m − L) at L = 1: (0,0), (1,0), (1,1) | none |
| 3.8(b) from rows | L = 4, m = 2, tint = (1, 1, ϖ, ϖ), c = (1, ϖ, 1, ϖ); L = 0 | products 1, ϖ, ϖ², ϖ³; empty sum 0 lies in every T(m, r_o) | true | none |
| 3.9(a) Decode, Check | ℤ₂: ϖ = 2, 4, 1 | 2u ∈ 2^(n+1)ℤ₂ iff u ∈ 2^nℤ₂; 4 ∈ 4ℤ₂, 1 ∉ 2ℤ₂; 1 ∉ 2ℤ₂, 1 ∈ ℤ₂ | clause pins the order of ϖ | none |
| 3.9(c) recovery | inequalities of the double induction; L = 2 examples | L(n + 1) ≥ Ln + 1 + i for i < L; L(n + 1) + j ≥ Ln + 1 + i for j < i; Ln + j ≥ Ln + 1 + i for j > i; 1 − 2 = −1 level 0; 4 + 8 = 12 level 2 = min(2, 3); 4 + 2 = 6 level 1 | true; agrees with `Decode.recover` | none |
| 3.10 prefix code | g = 32, L = 1, 4; C = 1, W = 0 | t = 256, 267.09; log cost −254.61, −262.93, both ≤ −33; 4L²e^(−t) = 4L^(−6)e^(−8g); slack 16C·G + LW(G − 1) + LG = 544 at L = 1, 588.48 at L = 2 (G = g + log L); 4ηL = 4L^(−7)e^(−8g) ≤ e^(−4g) | true; (b) uses only mode-independent laws | none |
| 4.11(a) integral widths | ℚ(√2), n ↦ (√2 − 1)^n | bounded by 1 at one embedding, (1 + √2)^n at the other; infinite range | hypothesis at every σ is needed | none |
| 4.11(b) prefix fuel | ϖ = 1 + i | √2 ≤ e^1 and = e^(log √2); β ≥ 16 + 0 + 1 = 17, B ≥ 17000; W = max(T, 0) ≤ W + 1 ≤ e^W | true | none |
| 4.11(d), (e) | L = 4, m = 2; m = 0; (m, L) = (1, 4) | n = (0, 1, 0, 1); n = i with tint ≡ ϖ and exponent 0; Scale(1, 4, a) fails (4 > 2), (e) applies | true | none |
| 4.12(a) seed precision | ε = 1, e^(−1), e^(10) | g = 32, 33, 22; e^(−128) ≈ 2.6·10^(−56) ≤ 0.01 | true for 0 < ε ≤ 1 only | none |
| 4.12(b), (c) seed transaction | L = 1, ε = 1; L = 4, ε = 10^(−3); z = 1 + i | 34 ≤ 69.31; 42.29 ≤ 898.72; cost e^(−33)ε ≈ 4.66·10^(−15)ε; har_σ = 2, har_σ̄ = 0, (4 + 0)/2 = 2 = abs²; 2e^X ≤ e^(X+2)/2 iff 4 ≤ e² | true; agrees with `Fuel.seed` (Cube(Lw + L·D·log(2L/ε)), cost 0.9·Lε) | none |
| Comparison with the manuscript | each of the seven differences against OAI26RHE at its locator | ranges 0 < ε < 1/10, 0 < δ ≤ 1, width Pw + C log(2/(εδ)); 0 < β < 1/10, cost Lβ, width Lw + C·L·log(2/β); level min_i(P l_i + i) | as the manuscript states | none |

## Supplier citations of the sections

Read at the heads of the open pull requests that add PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages over a field (d); ports, Ge, Le, rates, points, "lies on", hues (e) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | P·Q ⊆ V; a port containing every slice contains the element |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | s_p(1) = 0 (d), used by the Check |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | All ports are Hardy (a); forms, flips, differences, a form followed by a slice (b); expansion over joined pairs for positive x, y (d) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | selector a form with values of rate r_p (b); the regimes a > hi, a < lo for x of rate a (c) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, All and ideal ports |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ⊤ = A is All (b) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge(0) is a port (a) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | form property |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ports closed under horizontal cuts at c ≠ 0 |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | port containing every slice (b) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | split, cuts on Lt and Gt, Lt(c)·Lt(c) ⊆ Lt(2c) for c ≠ 0 (a); locating a rate (c); slab laws and the slab criterion (d) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | form property with Hardy ports |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | the selector is a form (b) |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches (a); Get(a), Get(b) with c + 1 ≤ a, b give Get(c) (c) |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knives, Cuts_d |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | products add widths; difference of two signals of width a has width a + 1; monotone (a) |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel gives C ≥ 1; selector move (c) with width a + b + Cg, hypotheses g ≥ 32, e^(−g) ≤ η |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | All ports, hues |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | P·Q ⊆ V |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | closure of "lies on" under sums, differences, finite sums (d) |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | scalar ports |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge scalar (a) |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like; tracks with T(j, a)·T(k, b) ⊆ T(j + k, a + b); On gives every window; a window passes to a smaller radius (b) |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Win of an always-true predicate at cost ≥ 0, composition with a + b ≤ c, finite families (c); watch values positive (a) |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knife: 0 < η < t, t + η < 1 |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Width |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, hues |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | an ideal port is scalar (b) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | "lies on" closed under sums and, for scalar ports, scalars (d) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like compatible with sums and scalars; Like(x, y) and y on the hue put x on it (a); tracks scalar |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | closure laws of "lies on" |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like an equivalence; pointwise form (a) |
| 3.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | finite families; Win weakens in the cost |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | modes, admissible elements, active embeddings (b), stated there for a number field; the README says so and reads other fields through PressureLawsAndTaggedPacketsPartVI §3.11, which states them for every field |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Bound(z, b, c) scales a width by b; n signals of width a sum to width b when n ≤ e^(b − a) |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(z, C), C ≥ 1 |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale(m, L, a): m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | live games, Get |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | wide mode: admissible = O_K, every σ active (b); tint(ϖ, m, j) = 1 for j < m, ϖ for j ≥ m (c) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Width asks finite range, admissible values, bounds at active σ; Bound |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(wide, C) |
| 4.12 | PressureLawsAndTaggedPackets §1.10 | yes | yes | Cube; the sum of the squares of the Hartley coordinates at σ and σ̄ is 2 abs(σ(y))² (it concludes abs ≤ e^w/2; the README uses the weaker e^w) |
| 4.12 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale, Cube(w) of y ∈ O_K, SeedGate |
| 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Win weakens in the cost (c) |

Citations outside needs lines, also opened: PressureLawsAndTaggedPacketsPartV §4.9 (the outline's step on the seed gate names this roadmap's seed transaction and B = 1000(16C + W + 1)); RankAndOrderOfVanishing §4.1 (the statement P(σ), at the head of its open pull request); PDE §7.3 (paraproducts), DispersiveHarmonicAnalysis §2.2 (Coifman–Meyer), EntropyAndSourceCoding §2.1 (prefix codes), TypeTwoComputability §0.2 (prefix codes of streams), all on main with those subjects; PressureLawsAndTaggedPacketsPartIX at its head cites this roadmap's 2.5(b), 3.8(a), 3.10 and 4.11, ids that exist here with those subjects.

## Mechanical checks

Dependency check: `depcheck: 109 roadmaps, 500 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line; the three suppliers stand at lines 62, 567 and 568 of the merge order and this roadmap at 569.

Section check: `sections: 0 finding(s)` against main at 5006ff2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block); the citations of the three suppliers were read against the heads of the open pull requests that add them.

The pull request changes only `packages/PressureLawsAndTaggedPacketsPartVII/` (README.md, Suggested.lean, additions.json with no addition, metadata.toml, the package report). No `gap:` token, no "must provide" line, no `set_option`, no `lemma`, no pull-request number or process narrative in the README or the docstring, no machine path. Every needs-line list of another roadmap's sections carries the roadmap's full name and a section sign.

## Verified sound

- Declarations read: 0 (the file declares nothing); module docstring read in full, 4 headline statements compared with the README.
- Targets read: 12 sections, 32 lettered clauses and 3 unlettered statements (1.3, 1.4, 2.7), all routes recomputed (table above); 33 Checks tested, each against its section's statement: none false, none vacuous (each has an instance that fails for the wrong object: t ≠ 1/2, η = 0.45, ϖ = 4 and 1, the sum without multipliers, a bound at one embedding, ε > 1).
- Locators verified: 13 of 13 citations of OAI26RHE (Definitions 3.116 and 3.117, Lemma 3.118 on printed p. 246; Example 3.119 and "Selecting frequencies above the mean" from p. 247; "Exact divisibility" on p. 249; in 3.6.8, "Multiplying the order at a prime P" and "Encoding the initial digits" on p. 259, the latter ending on p. 260); the 60 declaration names of OAI26lib, opened at commit 25d68c0 in Sharp/Gate/Tie.lean, Crown.lean, Prefix.lean, Lane.lean and Analytic/Hartley.lean, each with the hypotheses the README gives (the general forms 3.10(b), 4.11(e), 4.12(c) are, as the README says, not the library's).
- Pinned Mathlib names: `Filter.atTop`, `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `NumberField.RingOfIntegers`, `NumberField.Embeddings.finite_of_norm_le` (finiteness of {x | IsIntegral ℤ x ∧ ∀ φ : K →+* A, ‖φ x‖ ≤ B}, A normed and algebraically closed), `AddValuation.map_add_of_distinct_val` (value of a sum is the minimum): all present with the stated meaning.
- Sibling citations checked: 47 needs-line citations (table) and 7 further ones; none missing, none written as if supplied.
- Ownership: no roadmap on main or open pull request states the tie, Tied, layers on a stage, Pure, Row, the prefix relation, Decode or the seed transaction (searched by object); PressureLawsAndTaggedPacketsPartIX cites them from here. PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX, named as owners of the triform and of layers on radios, are packages on the board.
- Filed text: 13 sections compared, with the preamble (scope, statuses, owned elsewhere, (R1)–(R5), notation); departures: none. Every filed clause is carried with its hypotheses, constants and status T1; (R1)–(R5) are carried as citations of PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11, 3.12; "Part I §8" follows that text to PressureLawsAndTaggedPackets §2.9 and "RankAndOrderOfVanishing §5" to its §4.1; the filed route's "B ≥ 1000" is sharpened to 17000 with the statement B ≥ 1 unchanged. Beyond the filed text: 3.10(b), 4.11(e), 4.12(c) beside their filed clauses, the Checks, the witnesses, the reading of modes over a general field; all verified above.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass; the file was read (a module header, one import that exists at the pin, a docstring, an empty namespace).
- PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX have no roadmap text at an open head; what the Downstream consumers section says they take (the triform, layers on radios, the seed gate) was compared only with their filed texts on the board, not with a README.
- The files of OAI26lib behind the recalled statements of PressureLawsAndTaggedPacketsPartVI (Rates, Form, Knife, Width, Selector) were not reopened: this roadmap cites that roadmap's sections, which were read.

## Questions for the author

- none

Source independence: 23 passages compared with 2 sources (7 of OAI26RHE at its locators, 16 docstrings of OAI26lib), none shared beyond formulas and runs of at most seven words in the restatement of Lemma 3.118 (the list of what its constant depends on); largest share OAI26lib, about 60 of about 73 locators; contents compared with OAI26lib: Layers 1–4 correspond in order to its modules Tie, Crown, Prefix, Lane, a sectioning the filed text fixes and an order the needs of 2.5 on 1.2–1.3, of 3.8 on 2.5–2.6 and of 4.11 on 3.10 force (see the human reviewers' section); against OAI26RHE 3.6.4 and 3.6.8: independent.
Research link: Layers 1–2 are the formal library's form at the prime 2 of the power lemma (Lemma 3.118) of OpenAI (2026), and Layers 3–4 of its encoding of initial digits (3.6.8), steps toward the gate step behind that collection's results on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups. Rests on the README Summary and on OAI26RHE 3.6.4 and 3.6.8, which I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the four headlines are declarations of github.com/openai/math, opened at commit 25d68c0 (`Knife.diagonal`, `Crown.make`, `Decode.recover`, `Fuel.seed`); the preprint is unrefereed. Field: mathematics (number theory). No cited author matches the pull request's author. Fit: no carrier at the pins.

## Source issues

- none

## For the human reviewers

- **Arrangement.** Layers 1–4 of `packages/PressureLawsAndTaggedPacketsPartVII/README.md` correspond one to one, in order, to the modules Tie, Crown, Prefix and Lane of OAI26lib; the filed text fixes this sectioning and the needs lines force the order.
- **Licence.** OAI26lib and OAI26RHE are read from raw.githubusercontent.com (openai/math, commit 25d68c0), recorded in `sources.toml` as author-page and Apache-2.0; the Lean files opened carry no copyright line.
- **Generalisations.** 3.10(b), 4.11(e) and 4.12(c), and the Summary's form of the seed transaction (m ≤ L, L a power of 2), are generalisations the library does not declare; its `Fuel.seed` and `Fuel.integral` assume Scale, and `Crown.code` the wide mode.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87300b4075b2e54289225cee1890db47d4af037d", "job": "RT-PressureLawsAndTaggedPacketsPartVII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
