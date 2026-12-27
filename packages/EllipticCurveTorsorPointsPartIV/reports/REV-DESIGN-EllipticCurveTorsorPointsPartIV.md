<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47611#issuecomment-8114929979 -->
Review (claude) of e49836a

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: number theory. Headline 5.21(a)–(b) is carried by openai/math (SF/Seed/Approx.lean, approx; verified in the repository; unrefereed), which decision 1 of the maintainers ("Roadmaps whose headline targets…") covers. Headline 5.21(c) (no hardness, every level n) is the design's own, "argued here": neither development states it and no refereed source was found. No author's name matches (the sources name OpenAI).
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 33 passages compared with 2 sources (the statements and docstrings of 20 Lean files, 13 manuscript locators), none shared beyond lemma titles of at most four words; largest share OAI26lib, 21 of 21 Locators lines (OAI26TSF: 13 locators, all in the closing comparison); contents compared with OAI26lib (a folder of files, no order of its own) and with OAI26TSF §§2.4–2.8: independent.

**Research link:** 5.21 is the counterpart, for an elliptic curve over ℚ, of Proposition 2.4 of the preprint OpenAI (2026) on the Tate–Shafarevich conjecture, which TateShafarevichFiniteness reduces to a period bound; rests on the README's comparison and OAI26TSF p. 18.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the second headline, 5.21(c), is carried by neither formal development nor a refereed source; the first is covered by the maintainers' decision. The design is accepted with no finding: every sampled statement agrees with the declaration it restates, the routes and numerical inequalities I recomputed hold, and all 22 filed sections are carried. There are three small corrections and two format notes, none blocking. One supplier the filed text names, LocalDifferentsThroughEmbeddingsPartIII, has no text anywhere I could read, so eleven citations of it are unverified; that is for the human reviewers, not the author.

## C01 — The Check "Degree 0" of 1.3 says the constant 1 is not tight for k ≥ 1, which fails when there are no marks

A reader testing the definition of tightness on the empty family gets the opposite answer. In the Checks of 1.3 (line 156) the constant 1 is said to be cheap of cost 0 "but for k ≥ 1 it is not tight, since its canonical value is 1 > r_p^k on the discs". Tightness (1.3(a)) only constrains points within r_p of some A(e, i); for ι empty there is no such point, so every cheap section, the constant 1 included, is tight for every k. The design itself uses the empty family (Checks of 1.5 and 3.11).

Smallest change: "for k ≥ 1 and ι nonempty it is not tight". For ι = ∅ the sentence then says nothing, and for one mark it is the stated computation 1 > r_p^k at the mark.

## C02 — The consumer entry for EllipticCurveTorsorPointsPartV names 5.21 only, while that roadmap also applies 1.8(a)

Under "Downstream consumers" (line 738) Part V "applies 5.21". The filed text of EllipticCurveTorsorPointsPartV cites this roadmap's §21 four times and its §8 and §8(a) three times, so a reader of the consumer list would think 1.8 has no user in the elliptic family. Add "and the monotonicity of 1.8(a)" to that entry (and to the `consumers` entry of `design/plan.json`).

## C03 — The manifest records OAI26TSF as cited for 5.20(c), 5.21 and 5.21(c), which do not cite it

In `sources.toml` the entry OAI26TSF has `cited_for = ["5.20(c)", "5.21", "5.21(c)"]`. Sections 5.20 and 5.21 carry no locator into the manuscript; the README says (Conventions, "Statuses and sources") that the manuscript "serves only the comparison after Layer 5", and its thirteen printed-number locators all stand in "Relation to the manuscript". The entry should name that section.

## N01 — Five suppliers are cited without the section sign, so no check reads those supplier edges

The Conventions say that only EllipticCurveEnvironments carries "§" in statements of dependency. I checked both spellings: as written, the section check reports nothing and the dependency check places the roadmap after LocalDifferentsThroughEmbeddingsPartII; with the sign on one `*Needs:*` line, every citation of EllipticCurveTorsorPoints is reported as naming no roadmap (47 lines). So neither spelling can meet both rules while EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII and LocalDifferentsThroughEmbeddingsPartIII are outside the merge order. Give each citation its sign when its roadmap enters the order, as the design report already proposes.

## N02 — Several Locators lines name private declarations without saying so

Only `Game.single` (5.20) is marked private. `Harvest.field` (2.10), `bulk_radius` (1.7), `template` in SF/Seed/Landing.lean (1.6), `squares` and `squares_param` (4.14), `Wallet.sup` and `Wallet.map` (5.18) are private too, so they cannot be found from outside their files. Mark them as 5.20 does.

## Questions for the author

- LocalDifferentsThroughEmbeddingsPartIII is cited at 1.1(a), 1.1(d), 1.5(a)–(c), 1.7(d) and 2.8(a)–(b). I found no package, design or pull request for it, so I could not confirm that these ids are the ones its text will carry. Where was it read?
- AbelianTorsorPointsPartVI is listed as applying 1.8(a). Its filed text has one "Part IV §8", which may be its own family's Part IV. Which is meant?

## Verified sound

**Principles.** No route-specific shortcut beyond the filed scope (an elliptic curve over ℚ, stated as such under "Scope and ownership"); nothing of another roadmap is planned again (1.8 cites); no algorithm; the design has no Lean file, so no sorry'd data and no `set_option`.

**Sources: the seeded sample.** All fifteen sampled targets were read against the declarations their Locators lines name, in the formal library at commit 25d68c0 (20 files fetched from the authors' repository).

| target | declarations opened | agreement |
| --- | --- | --- |
| 1.1 | rad, rad_sq, dst, dst_triangle, dst_far, samples (SF/Seed/Distance.lean); dst_auto (Marks.lean) | hypotheses padQ e ⊆ K, Q ∈ E(K), k ≤ p; conclusion ≤ r_p and pairwise = r_p: same |
| 1.2 | Marks, Marks.mono, Marks.dst_auto, pins, auto_pins, marks_pins | three fields of Marks; correction term n(U − g∗U); p ∤ N, E[N] ⊆ E(K), injective offsets: same |
| 1.5 | Clusters, exists_clusters, Clusters.test | four clauses; 2J < N², #ι·k + 2 ≤ J, \|N\|_e = 1; r_p² or r_p^(2+k): same |
| 1.6 | Landed, Landed.transport, template (private), force_landing | same; the Lean's template asks J < N², implied by 2J < N² |
| 1.7 | Bulk, bulk_radius (private), force_bulk | Bulk quantifies over nonempty finite stable sets of zeros; q good, J even, Φ cheap: same |
| 1.8 | Often.imp, Often.mono, often_cover; Often in SF/Twist/Approx.lean | r·[K : ℚ] ≤ #s; stability under g fixing K; ι finite nonempty: same |
| 2.10 | Harvest.field (private), division_extension, Harvest.release | all four bounds of (c), with K ≤ L and n ≠ 0: same |
| 3.11 | disk_bound, sparse | k·(#ι·k) < μ·d and the cost inequality, term by term: same |
| 3.12 | move (private), span_moved | Ω ≥ adelicCost + 2d·height + Σ log q; d²·[F : ℚ] < η; 2 ≤ d, 2d < n; cost Ω + H + κd + κn: same |
| 4.13 | twoOrThree, Auxiliary | same, U algebraic and q ∈ S ∪ {p} |
| 4.14 | squares, squares_param (private), Blocks, exists_blocks | n < ℓ^(2c), count ≤ ℓ²c; #ι + 2 ≤ P^104; separation r_q^(#I+4): same |
| 4.15 | sum_grid, root, sum_root, sep_root, inj_root, root_padAlg, twist_root, fixed_root, probe; template | exponent 1 + (ν + 4 + 2b)ν, hypothesis r_q^b·s_e ≤ 1: same |
| 4.17 | auxiliary, with patch, small_root, cost_bound | costs P^212, P^214, P^220 as in the route |
| 5.18 | Game, Wallet, Ready, Ready.cost, Wallet.sup, Wallet.map, prepare | 10^15·L, weight 4, P^230; conclusion of prepare: same |
| 5.19 | firstDeg, stageDeg, stageDeg_min, Game.stageDeg_le, Game.stage | 1 ≤ b ≤ P, 10^6·J_u·b, 2(e^(−P) + 10^9·b/n²): same |

The manuscript locators of the closing comparison were read at their printed pages (OAI26TSF lines 830, 858, 878, 905, 1120, 1373, 1381, 1543, 1552, 1626, 1658, 1705, 1781 and 1800): Definition 2.2 p. 17, Proposition 2.4 and (2.1) p. 18, Proposition 2.6 p. 19, Lemma 2.11 p. 23, §2.4 and Lemma 2.13 p. 28, §2.5 and Lemma 2.14 p. 32, §2.6 p. 33, Lemma 2.16 p. 34, §2.7 p. 35, §2.8 p. 36, Definition 2.17 p. 37. The compared quantities (P ∼ (log M)^(1/102), f = P^(−2/5), 1 ≤ D ≤ P^B, P/D², 1 + P·f^(1+1/g), P^103, (log n)/n²) are as the README reports them.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, cluster radius | y² = x³ − 2, Q = (3, 5) at 5 | slope 27/10; x(2Q) = 729/100 − 6 = 129/100; y(2Q) = −383/1000; \|x(2Q)\|_5 = 25; \|x/y\|_5 = \|1290/383\|_5 = 1/5; 4a³ + 27b² = 108, prime to 5 | witness true | none |
| 1.1(a) equality | Q = R, dist(Y, R) = 1/5 | left 0, right 1/5; hypothesis 1/5 < 1/5 false | strictness needed, as the Check says | none |
| 1.2(b) | n = 1, ω = 0, PadIso(e∘g, e, g) | g·(ctr(e∘g) − U) = ctr(e) − c(g) − g·U = pin(e) + (U − g∗U) | agrees with the first law of centres in EllipticCurveTorsorPoints 3.6(a) | none |
| 1.3 Check, degree 0 | ι = ∅, k = 1 | no point within r_p of a mark, so 1 is tight | Check false there | C01 |
| 1.5(b) | counts in the final pair | (J − 2) + (J − 2) + 4 = 2J < N² | holds | none |
| 1.5(c) | Z_R = ∅; #Z_R = k | product r_p²·1; ≥ r_p²·r_p^k | holds | none |
| 1.6(b) | isolated R; R near a mark | r_p³ < r_p²; r_p^(3+k) < r_p^(2+k); then fee f(R) < fee f(Y) | landing comparison strict | none |
| 1.7(b) | J = 2, Z = {Q, −Q}; z² for z | \|y\| = ρ(Q)² = \|z\|, #Z = 2 = J; with z²: \|y\|^J = \|z\|^(2#Z), only 2#Z ≥ J | uniformiser law used | none |
| 1.8(a) | J = 2P^200 and 2P^200 − 1 | 1 − 2/J = 1 − P^(−200); smaller | sharp | none |
| 2.9(b) | covering | k zeros near A(e, i) ↦ k indices R with dist_(e∘g_R)(Y, A(e∘g_R, i)) ≤ r_p; k = (k/J)·J | 1.8(b) applies | none |
| 2.10(c) | Y = nQ, Q₁ = U + Q | Y − pin = n(Q₁ − ctr(e)) − ω_i; height ≤ 2h(U) + 2H/n² | sign and bound hold | none |
| 3.11(a) | k = 0; two Y_i sharing a zero | 1 ≤ 1; dist(Y_i, Y_j) < r_p against = r_p | injectivity holds | none |
| 3.12(b) | f(Q) = 0 = f(g⁻¹(Q + V)) | Y = U + g⁻¹(Q + V) ∈ Z, g∗Y = g∗U + Q + V = U + Q ∈ Z | contradiction with the choice of g | none |
| 4.14(a) | ℓ = 2, c = 2, n = 13 | 13 = 1 + 4·3, 3 = 3 + 4·0; family 1, 2, 2, 2; 1 + 4 + 4 + 4 = 13; 4 ≤ 8 | holds | none |
| 4.14(c) | q = 2 and q odd, both cases of U′ | q = 2: \|2\|·r = 1/4 = r² ≥ r³, and r⁴ = 1/16 < 1/2; other case ρ(ℓ^c(U′ − V′)) = ρ(ℓ^c(U′ + V′)) ≥ r²; depths of A_i from 5 to #ι + 4 < #ι + 6 | separation holds | none |
| 4.15(b) | lower bound at a probe | each factor ≥ r^b·ϱ/s_e ≥ r^(ν+4+2b); γ > r | exponent 1 + (ν + 4 + 2b)ν | none |
| 4.16(d) | m = 2, b = 1 | ν = 4; 1 + 10·4 = 41 | holds | none |
| 4.17 | exponent chain | 2P^210 + P + 2P^103 ≤ P^212; 2P^103 + P + 3P^211 + P^212 ≤ P^214; 2(2(P^212 + P^214) + P + 1 + P^104) ≤ P^216; P^214·e^(−2P) ≤ e^(−P) | holds for P ≥ 2^100 | none |
| 5.18(b) | ready cost | 100(1 + 4P^104)² + 4P^220 ≤ P^230 | holds | none |
| 5.19 | budget; local differents | X^23000 < 8X^30000; 4·10^15 + 1 + 4·10^8 + 400 = 4000000400000401 ≤ 10^16 ≤ √L | holds | none |
| 5.20(b) | counts | 2k_u² = 128X^59920 < 512X^59920; 2m_u·P = 1024·d_u·X^20; d_u²·D⁴ = X^(60000 + 8·10^10) < X^(2·10^11); 2d_u + 6d_u = J_u; k_u/J_u = X^(−40) | holds | none |
| 5.20(c), 5.21(c) | n = 1; n = D; trivial twist | height ≤ 2(e^(−P) + 10^9·P) ≤ P²; e^(−P)·D² ≤ 1 since 4·10^8·log P ≤ P; orbit of 0 is {0} | (a) is the case n = D; hardness unused on the route | none |
| 5.21(a)–(b) | against Approx in SF/Twist/Approx.lean | P²/D², 1 − P^(−200), X^20·√X, X^(−40), Fine's six clauses | same | none |

**Library declarations opened at the pin.** `IntermediateField.finrank_sup_le` (Mathlib/FieldTheory/IntermediateField/Adjoin/Basic.lean), `IntermediateField.equivMap` (Mathlib/FieldTheory/IntermediateField/Basic.lean), `NumberField.house` (Mathlib/NumberTheory/NumberField/House.lean, the norm of the canonical embedding): all exist and say what 1.1(c) and 3.11(b) use.

**Supplier citations resolved.**
- LocalDifferentsThroughEmbeddings (accepted design on the board): 1.1(d), 2.3(a), (e), 2.4(a)–(b), 3.8(a), (b), (g), 4.10(a), 4.11(a) exist and state what is used.
- LocalDifferentsThroughEmbeddingsPartII (accepted design): laws 1, 3, 4, 6, 7, 8, 10, 11, 12, 13 of 1.1(a), the consequences 1.1(c) and 1.3, as used in 1.7, 2.10, 5.18 and 5.19.
- EllipticCurveEnvironments (open pull request, head 597216f): §1.1(b), §4.11(a)–(c).
- EllipticCurveTorsorPoints (its design, submitted on the board): 1.1, 2.5(b), 3.6 (first law g·ctr(e∘g) + c(g) = ctr(e); hardness as a lower bound on orbits), 3.7, 3.8(c), 3.9(b), 3.10(b)–(c), 3.11(b), (d), 3.12(d), 3.13(a)–(d).
- EllipticCurveEnvironmentsPartII (its design, submitted on the board): 2.7(a)–(b), 4.14(b)–(c).
- EllipticCurveTorsorPointsPartIII and EllipticCurveEnvironmentsPartIII: read in their filed texts only (family §§4, 7, 9, 10, 11 and §§1, 2), which state what 2.9, 2.10, 3.11, 3.12, 4.17 and 1.1, 3.11 use.
- NewtonPolygons §6.1 (main) exists; TateShafarevichFiniteness (main) says the manuscript's last step lies outside it.

**Duplication audit.** "Harvested point" and "Siegel's lemma with congruences" occur in no roadmap on main or in an open pull request; cluster sets, tight spans and the approximation property in the sense used here have no other owner (the hits are unrelated subjects). Nothing of Mathlib or Tau Ceti is restated.

Overlap check: read EllipticCurveEnvironments, PressureLawsAndTaggedPacketsPartVII, GlobalAndLocalRegistersPartIII, PressureLawsAndTaggedPacketsPartIII, SimultaneousNearMinimizers; nothing shared.

**Supplier order.** Dependency check: "EllipticCurveTorsorPointsPartIV is not in the merge order yet; checked as if placed after LocalDifferentsThroughEmbeddingsPartII"; "171 roadmaps, 991 edges, 0 problem(s)". Section check: "0 finding(s)", with EllipticCurveEnvironments read at the head of the open pull request that adds it. No UPWARD or CYCLE line. See N01 for what these two checks do not read. The plan declares no gap, and the README has no "must provide" line.

**Completeness.** Every section has hypotheses, a route, a `*Needs:*` line, a Locators line and a status; every layer has Examples and Dependencies. The layers are the filed ones and their order is not the manuscript's (its §2.4, the origin, is Layer 4 here). Elaboration: not available (this lane does not elaborate, and a design has no Lean file).

**Headlines and downstream use.** Headlines: 5.21(a)–(b) and 5.21(c).
- Downstream use: 5.21(a)–(b), the hypothesis of EllipticCurveTorsorPointsPartV, 9 clauses: metrized theta model → EllipticCurveEnvironments §4.11(c); good primes → §4.11(b); "for all large u", P, X, D → EllipticCurveTorsorPoints 1.1; twist, centre, killed, hard → 3.6 there; Input, Fine, Often → 3.13(a)–(c) there; height → 2.4 there; ρ_e → EllipticCurveEnvironmentsPartII 2.7; localDiff, Unram, R_K → LocalDifferentsThroughEmbeddings 2.4 and its Conventions; E[D] → EllipticCurveEnvironments §1.1(b).
- Downstream use: 5.21(c), 3 further clauses: Input′ → 4.13(b); the level n → 5.20(c); E[n] → EllipticCurveEnvironments §1.1(b).
- Downstream use: 1.8(b), the covering form SmallSectionsOnAmbientAbelianVarietiesPartIII applies, 3 clauses: Often → EllipticCurveTorsorPoints 3.13(c); e∘g → Conventions; the criterion → LocalDifferentsThroughEmbeddingsPartIII 2.8(b) (not readable, below).

Source independence: 33 passages compared with 2 sources (the statements and docstrings of 20 Lean files, 13 manuscript locators), none shared beyond lemma titles of at most four words; largest share OAI26lib, 21 of 21 Locators lines (OAI26TSF: 13 locators, all in the closing comparison); contents compared with OAI26lib (a folder of files, no order of its own) and with OAI26TSF §§2.4–2.8: independent.

Research link: 5.21 is the counterpart, for an elliptic curve over ℚ, of Proposition 2.4 of the preprint OpenAI (2026) on the Tate–Shafarevich conjecture, which TateShafarevichFiniteness reduces to a period bound; rests on the README's comparison and OAI26TSF p. 18.

Scope: POSSIBLY OUT OF SCOPE — field: number theory. Headline 5.21(a)–(b) is carried by openai/math (SF/Seed/Approx.lean, approx; verified in the repository; unrefereed), which decision 1 of the maintainers ("Roadmaps whose headline targets…") covers. Headline 5.21(c) (no hardness, every level n) is the design's own, "argued here": neither development states it and no refereed source was found. No author's name matches (the sources name OpenAI).

**Filed text, section by section** (board issue 42646). §§1–21 are 1.1–5.21 with their clause letters, statuses and citations; §22 is "Relation to the manuscript". Rewordings that are not departures: tightness (§3(a)) is defined for any family of points, as the filed §12(b) already applies it to pins that need not be marks; the filed parenthesis of §4(c) is stated as 1.4(d); the NewtonPolygons comparison of §7 is a Remark; "LocalDifferentsThroughEmbeddingsPartII §1(b)" is cited as its 1.3, where that text stands; the filed Part I §12(c) is used through 3.12(d) there. The end goal of the filed "Why it matters" opens the Summary.

**Beyond the filed text.** 1.4(d); Input′ and the weak auxiliary statement 4.13(b); 4.17(b); weak games 5.18(d)–(e); 5.19(b); 5.20(c); 5.21(c); the Checks; the witnesses of the Conventions; printed pages for the manuscript. Each added clause is derived by a written route from cited sections; I followed the routes of 5.20(c) and 5.21(c).

Filed text: 22 sections compared; departures: none

## Not verifiable

- LocalDifferentsThroughEmbeddingsPartIII 1.1(a), (d), 1.5(a)–(c), 1.7(d), 2.8(a)–(b): no package, design or pull request holds this roadmap, so 1.4, 1.8, 2.9, 3.11, 4.16 and 4.17 rest on sections I could not open.
- The designs of EllipticCurveTorsorPointsPartIII and EllipticCurveEnvironmentsPartIII are on other board pull requests; I read their filed texts instead, so their section ids are checked only through the family table of the Conventions.
- SF/Seed/Pair.lean (5.20(b)) could not be fetched (the host answered 503); 5.20 is outside the sample. SF/Seed/Cheap.lean, Sizes.lean and Auxiliary/Local.lean were fetched but only the sampled targets were compared in full.
- Whether the Lean proofs of Game.stage, prepare and auxiliary avoid the hardness field of Input was not checked; the README's routes for the weak forms do not use it.

## Source issues

- none

## For the human reviewers

- Scope: the Summary lists 5.21(c) as a headline; it and 4.13(b), 4.17(b), 5.18(d)–(e), 5.19(b), 5.20(c) are stated by no source and proved by routes written in `design/README.md`.
- Supplier: LocalDifferentsThroughEmbeddingsPartIII, cited by this design and by the filed texts of its siblings, has no package on the board and no pull request; five suppliers are outside the merge order, so the dependency check places this roadmap too early.
- Licence: every theorem of 1.1–5.21 restates, with the same hypotheses and constants, declarations of 22 files of openai/math (Apache-2.0 at the repository root; the files carry no copyright line).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e49836aa2080884d8a1a279302ca72244c85be2f", "job": "REV-DESIGN-EllipticCurveTorsorPointsPartIV", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x68"} -->
