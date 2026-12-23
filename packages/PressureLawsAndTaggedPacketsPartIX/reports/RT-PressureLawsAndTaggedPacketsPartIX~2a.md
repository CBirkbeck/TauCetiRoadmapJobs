<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43875#issuecomment-7996166675 -->
Red team round 2 pass a (claude) of 89791db

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (ten of OAI26RHE at its locators; the statements of 3.7(a), 3.8(a) and 3.8(b) and the docstrings of `Suggested.lean` against Gate/Tokens.lean of OAI26lib), none shared beyond formulas and titles given as titles; largest share OAI26lib, all 11 Locator lines (about 105 declarations) against about 24 printed locators of OAI26RHE; contents compared with OAI26lib by its file names only (six of seven files not readable): sections fall on its files by runs, in an order the needs lines force except between Layers 1 and 2; contents compared with OAI26RHE: independent.

**Research link:** Layers 3 and 4 are the formal counterparts of the token lemma (Lemma 3.121) and the perturbation lemma (Lemma 3.138) of OpenAI (2026), which that manuscript uses for the packet estimates toward the Riemann hypothesis for elliptic curves over ℚ; rests on the README's comparison paragraphs and on OAI26RHE 3.6.5 and 3.6.14, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection's Lean development (Gate/Tokens.lean read, with the token lemma; the others by name), which meets published mathematics, personal mathematics and importance and fit. Field: number theory, passes. No refereed source; OAI26RHE is an unrefereed preprint (read). The pull request's author is not an author of the sources.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and three format notes, none blocking. Of the three findings of round 1, one is repaired, one was disputed and the dispute is right, and one is settled as not actionable in this package for a reason that I checked and that holds: the roadmap cannot reach the roadmap repository before Parts V–VIII, which is for the maintainers (last section). No repair introduced an error. The full pass was run again, this time against the texts of Parts V–VIII and X, which round 1 could not open.

## Earlier findings

**Pass a F01 and pass b F01 (P1), Parts V–VIII are not roadmaps: settled as not actionable, and the reason holds.** The repair's reason is that the four parts have design texts at open board pull requests and that placing them in the merge order is the intake's decision. I opened all four at their current heads, which are the heads the repair names (Part V at 8eb8fb7, board pull request 43559; Part VI at 375e97e, 43537; Part VII at d3e6bb7, 43534; Part VIII at 26313c8, 43516; all open). Each has the family numbering the README assumes (Part V has headings 2.3, 2.4, 4.8; Part VI 1.3, 1.6, 2.7, 3.11, 3.12, 3.13; Part VII 2.5, 3.8, 3.10, 4.11; Part VIII 1.1, 2.3, 2.5, 3.6, 3.7, 3.8), and each cited section states what this roadmap takes (the table below, 64 rows). The one sentence both reviews asked for is repaired; the Conventions now read "are parts of the family planned in the common numbering this part uses, and the ids cited here are the ones planned for their sections". Not raised again. What remains is an order of merging, which no edit of this folder makes.

**Pass a F02 (P2), citations without a section sign are not read by the checks: disputed, and the dispute is right.** I tested the claim on a copy of the README in which one item of the needs line of 1.1 was replaced by `PressureLawsAndTaggedPackets 9.9` (a known roadmap, a bare id that does not exist) followed by `PressureLawsAndTaggedPackets 2.5` (a bare id that is also a section of this roadmap). The section check answered `UNRESOLVED: … README.md:49: PressureLawsAndTaggedPackets §9.9: not in the README`, one finding, and nothing for 2.5. So a bare id directly after a roadmap's full name is read as that roadmap's section, also when this roadmap has a section of the same number; the edges to Parts V–VIII are absent today because those names are in no order yet, not because of the form. Every cross-roadmap item of the eleven needs lines has its own full roadmap name before its one id; none is a list after one opener, and none is a shorthand. Not raised again.

**Pass b F02 (P2) and pass a C05, allocations stated for any triple where the filed text has shares: repaired.** 2.4(a) now reads "An *allocation* of k ∈ ℕ to a share s is a triple n ∈ ℕ³ …", 2.4(d) "Let n be an allocation of k to a share s", 2.6(b) "for every allocation n of k > 0 to a share", 2.6(e) "an allocation n of k to a share s"; the general forms stand beside them as 2.4(e) ("The five laws of (d) hold for an allocation n of k to any triple s ∈ ℝ³") and 2.6(g), said to contain the filed ones. Both new clauses are true (rows of the adversarial table), and the Lean names point at them.

**Small corrections and notes of round 1: all repaired.**

- Pass a C01 and pass b N01: the module docstring reads "Stated here, from Layer 2 (the arithmetic of the token recursion): the payment theorem and five results of that layer on which the token recursion rests", and the Conventions say the same. The count is right: 2.4(b), the centre law, the window law, 2.5(a), the square-root gap.
- Pass a C02: `PressureLawsAndTaggedPacketsPartV 2.3` is on the needs lines of 1.1, 1.2, 1.3 and 3.8 and in the Dependencies of Layers 1 and 3; Part V 2.3(e) defines points and hues.
- Pass a C03 and pass b C01: the consumer notes give Part X's sections (its 4.11, 2.8(b), 1.5(f)–(h), 3.10(f)). I opened Part X's design at c2ecfe8 (board pull request 43565): 1.5 has clauses (f) Chords, (g), (h), and (f) defines chords through 4.10(b) of this roadmap; 2.8(b) uses 3.9(c), 4.10(e) and 4.11(d); 4.11 uses 2.6(a), (c) and 3.9(e); 3.10 has a clause (f) and names Definitions 3.139 and 3.140.
- Pass a C04: the Check of 4.10 reads "the slice of Y − Z at every point vanishes" and adds that Y = 1 and Z = 0 are like on every hue; true by Part VI 1.3(d).
- Pass a N01: the response table is ℛ throughout 3.9(e), 4.10(e) and 4.11; the remaining R are stages and watches.
- Pass a N02: the Summary reads "a layout valid for that table and for the constant of the prefix fuel".
- Pass b C02: the Conventions separate 3.9(e) ("as soon as Arch K is nonempty (with Arch K empty, 3.9(e) has no address and holds trivially)"). True: an address contains an embedding.

## C01 — Addresses, response tables and modes are defined in Part V for a number field, and Layers 1–3 use them over any field without saying so

A reader who follows the citation of 3.9(b) to PressureLawsAndTaggedPacketsPartV 4.8(c) finds addresses and response tables defined inside "Let d be a design over K", with K a number field (its Conventions, "Number fields and bands"), and 4.8(b) opens "A *mode* of a number field K". Sections 1.2(d)–(e), 1.3(b), 3.8 and 3.9 use modes, addresses and response tables for any field K with an embedding. For modes the gap is closed elsewhere: PressureLawsAndTaggedPacketsPartVI 3.11, which those sections also cite, takes the definitions of Part V 4.8(b) "for any field K … with O_K the integral closure of ℤ in K". For addresses and response tables nothing says it. The definitions involve only Arch K, reals, flags and finite subsets of K, so nothing is false; the Conventions say "read for any field" of Arch K and of designs, and should say it of these too. One sentence in "Modes and widths" is enough: the modes of Part V 4.8(b) and the addresses, response tables and token error of its 4.8(c) are read for any field K, as Part VI 3.11 reads the modes.

## C02 — The Check and the comparison paragraph of 1.3 use two sections its needs line does not list

The Check "The factor (−2)^(−1)" and the paragraph before the Status line of 1.3 rest on tri(x, x, x) = −2·e_o(x), cited as PressureLawsAndTaggedPacketsPartVIII 1.1(d), and on the vanishing of the slice of 1, cited as PressureLawsAndTaggedPacketsPartVI 1.3(d). The needs line of 1.3 (line 96) has neither section; the first is reached only through 1.2 and 1.1, the second not at all. Round 1 made the same point for Part V 2.3 and it was applied. Add the two items to the needs line and to the Dependencies paragraph of Layer 1, or mark them there as used by the Check only.

## C03 — "The integral transaction" is this roadmap's name for what Part VII calls the integral prefix code

The Conventions, the route of 4.11(a), the Scope paragraph and the supplier contract cite "the integral transaction (PressureLawsAndTaggedPacketsPartVII 4.11(c))". Part VII 4.11(c) is headed "The integral prefix code", and the word "transaction" there belongs to its 4.12, the seed transaction. The statement cited is the right one (the table below), so only the name misleads a reader who searches Part VII for it. Say once, in the Conventions, that the integral transaction is the integral prefix code of Part VII 4.11(c).

## N01 — The third Check of 1.2 needs a point of Ω

"(−2)^(−1)·1 = −1/2 … has no width" holds for the constant signal on a nonempty Ω; on an empty Ω every signal has every width (Part VI 3.11, its first Check). Add "on a nonempty Ω".

## N02 — The constant C of targetWidth is not introduced where 4.10(e) uses it

The opening of Layer 4 fixes ϖ, soft, m, a, g and b; "targetWidth(special) = v_d + L·Cg" then uses a C that is neither C_f of the prefix fuel nor the fuel constant of Layers 1–3, but the C of "valid for (ϖ, soft, m, a, b, g, A, B, C, ℛ)", which appears only in 4.11. Add "C ∈ ℝ" to the letters fixed in 4.10 with a word on which C it is.

## N03 — One docstring line of `Suggested.lean` is longer than 100 characters

The second line of the docstring of `Allocation.payment` (line 134).

## Supplier citations of the changed sections

Every section is new, so every cross-roadmap item of every needs line is listed. Part I was read at the head of the open pull request that adds it; Parts V–VIII in their designs at the heads named above. The README writes these ids without a sign; the sign here only names the section.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (d) stages over a field with slices; (e) ports, All, ideals, points (i, r) with r > 0, "lies on", Slope, hues and the trivial hue |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (a) watches, games over a field, Win, Get, integer signals; (b) live games; (c) weakening, chaining and pairs at c + 1, batches n ≤ e^(a−b), finite families of Win |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes, in its design at the head 375e97e of its open board pull request | yes | knives (0 < η < t, t + η < 1; the corner knife (0.9, 0.01) is one), select_(N,p), Cuts |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, in its design at the head 375e97e of its open board pull request | yes | Width and Bound for a mode of any field K; (a) monotonicity, 0, negatives, products, sums at e^a + e^b ≤ e^c, #s ≤ e^(b−a), bounded constants, integer signals |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, in its design at the head 375e97e of its open board pull request | yes | Fuel(z, C): C ≥ 1 and D ≥ 1 with 10^6 + D ≤ C; (c) the binary selector at width a + b + Cg for g ≥ 32, e^(−g) ≤ η |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes, in its design at the head 375e97e of its open board pull request | yes | cut words, length, act, Reads; (b) reading at width a + C(g + abs(u) + 1)·abs(u) for g ≥ 32 |
| 1.1 | PressureLawsAndTaggedPacketsPartVIII §1.1 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) interior triples, corner knife, tri; (b) difference formula; (d) tri(x, x, x) = −2·s_p(x); (f) the triform at a watch |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (d) stages over a field with slices; (e) ports, All, ideals, points (i, r) with r > 0, "lies on", Slope, hues and the trivial hue |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (a) watches, games over a field, Win, Get, integer signals; (b) live games; (c) weakening, chaining and pairs at c + 1, batches n ≤ e^(a−b), finite families of Win |
| 1.2 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes, for a number field (C01) | (b) modes, admissible values, active embeddings; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed with its two bounds, layouts, every clause of validity that 4.11 uses |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, in its design at the head 375e97e of its open board pull request | yes | Width and Bound for a mode of any field K; (a) monotonicity, 0, negatives, products, sums at e^a + e^b ≤ e^c, #s ≤ e^(b−a), bounded constants, integer signals |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, in its design at the head 375e97e of its open board pull request | yes | Fuel(z, C): C ≥ 1 and D ≥ 1 with 10^6 + D ≤ C; (c) the binary selector at width a + b + Cg for g ≥ 32, e^(−g) ≤ η |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes, in its design at the head 375e97e of its open board pull request | yes | cut words, length, act, Reads; (b) reading at width a + C(g + abs(u) + 1)·abs(u) for g ≥ 32 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §2.3 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) a resolution is a real ρ ≥ 32 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §2.5 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) tiles: signals integer of size 10^25·ρ, cut words of length 6, Sound(w, v); (c) a sound tile reads its signals from v |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §3.6 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) out pairs and the output word of length 2 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) shares, children, Spare(c, v, x), patches, value, Replaces, Funded(prec, w, T, x, p, k) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §3.8 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) pages (at most e^(10^12·ρ)), folios, Sound, Eval, signs; (b) constant children, comparison on a hue, track law at prec = ρ; (c) reference folio at Get(ρ + 1), characteristic 0, live |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (d) stages over a field with slices; (e) ports, All, ideals, points (i, r) with r > 0, "lies on", Slope, hues and the trivial hue |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (a) watches, games over a field, Win, Get, integer signals; (b) live games; (c) weakening, chaining and pairs at c + 1, batches n ≤ e^(a−b), finite families of Win |
| 1.3 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes, for a number field (C01) | (b) modes, admissible values, active embeddings; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed with its two bounds, layouts, every clause of validity that 4.11 uses |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, in its design at the head 375e97e of its open board pull request | yes | Like, tracks, On, Window; (a) likeness compatible with sums, differences, scalars; (b) On gives every window, windows hold for 1, closed under sums and scalars, pass to smaller radii |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, in its design at the head 375e97e of its open board pull request | yes | Width and Bound for a mode of any field K; (a) monotonicity, 0, negatives, products, sums at e^a + e^b ≤ e^c, #s ≤ e^(b−a), bounded constants, integer signals |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, in its design at the head 375e97e of its open board pull request | yes | Fuel(z, C): C ≥ 1 and D ≥ 1 with 10^6 + D ≤ C; (c) the binary selector at width a + b + Cg for g ≥ 32, e^(−g) ≤ η |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) shares, children, Spare(c, v, x), patches, value, Replaces, Funded(prec, w, T, x, p, k) |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII §3.8 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) pages (at most e^(10^12·ρ)), folios, Sound, Eval, signs; (b) constant children, comparison on a hue, track law at prec = ρ; (c) reference folio at Get(ρ + 1), characteristic 0, live |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII §1.1 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) interior triples, corner knife, tri; (b) difference formula; (d) tri(x, x, x) = −2·s_p(x); (f) the triform at a watch |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) shares, children, Spare(c, v, x), patches, value, Replaces, Funded(prec, w, T, x, p, k) |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (a) watches, games over a field, Win, Get, integer signals; (b) live games; (c) weakening, chaining and pairs at c + 1, batches n ≤ e^(a−b), finite families of Win |
| 2.6 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes, for a number field (C01) | (b) modes, admissible values, active embeddings; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed with its two bounds, layouts, every clause of validity that 4.11 uses |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (d) stages over a field with slices; (e) ports, All, ideals, points (i, r) with r > 0, "lies on", Slope, hues and the trivial hue |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (a) watches, games over a field, Win, Get, integer signals; (b) live games; (c) weakening, chaining and pairs at c + 1, batches n ≤ e^(a−b), finite families of Win |
| 3.7 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes, for a number field (C01) | (b) modes, admissible values, active embeddings; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed with its two bounds, layouts, every clause of validity that 4.11 uses |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, in its design at the head 375e97e of its open board pull request | yes | Like, tracks, On, Window; (a) likeness compatible with sums, differences, scalars; (b) On gives every window, windows hold for 1, closed under sums and scalars, pass to smaller radii |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, in its design at the head 375e97e of its open board pull request | yes | Width and Bound for a mode of any field K; (a) monotonicity, 0, negatives, products, sums at e^a + e^b ≤ e^c, #s ≤ e^(b−a), bounded constants, integer signals |
| 3.7 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) shares, children, Spare(c, v, x), patches, value, Replaces, Funded(prec, w, T, x, p, k) |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (d) stages over a field with slices; (e) ports, All, ideals, points (i, r) with r > 0, "lies on", Slope, hues and the trivial hue |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (a) watches, games over a field, Win, Get, integer signals; (b) live games; (c) weakening, chaining and pairs at c + 1, batches n ≤ e^(a−b), finite families of Win |
| 3.8 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes, for a number field (C01) | (b) modes, admissible values, active embeddings; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed with its two bounds, layouts, every clause of validity that 4.11 uses |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes, in its design at the head 375e97e of its open board pull request | yes | (d) the slice of 1 vanishes at every point |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, in its design at the head 375e97e of its open board pull request | yes | Like, tracks, On, Window; (a) likeness compatible with sums, differences, scalars; (b) On gives every window, windows hold for 1, closed under sums and scalars, pass to smaller radii |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, in its design at the head 375e97e of its open board pull request | yes | Width and Bound for a mode of any field K; (a) monotonicity, 0, negatives, products, sums at e^a + e^b ≤ e^c, #s ≤ e^(b−a), bounded constants, integer signals |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, in its design at the head 375e97e of its open board pull request | yes | Fuel(z, C): C ≥ 1 and D ≥ 1 with 10^6 + D ≤ C; (c) the binary selector at width a + b + Cg for g ≥ 32, e^(−g) ≤ η |
| 3.8 | PressureLawsAndTaggedPacketsPartVIII §3.8 | yes, in its design at the head 26313c8 of its open board pull request | yes | (a) pages (at most e^(10^12·ρ)), folios, Sound, Eval, signs; (b) constant children, comparison on a hue, track law at prec = ρ; (c) reference folio at Get(ρ + 1), characteristic 0, live |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (d) stages over a field with slices; (e) ports, All, ideals, points (i, r) with r > 0, "lies on", Slope, hues and the trivial hue |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (a) watches, games over a field, Win, Get, integer signals; (b) live games; (c) weakening, chaining and pairs at c + 1, batches n ≤ e^(a−b), finite families of Win |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes, for a number field (C01) | (b) modes, admissible values, active embeddings; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed with its two bounds, layouts, every clause of validity that 4.11 uses |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, in its design at the head 375e97e of its open board pull request | yes | Width and Bound for a mode of any field K; (a) monotonicity, 0, negatives, products, sums at e^a + e^b ≤ e^c, #s ≤ e^(b−a), bounded constants, integer signals |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, in its design at the head 375e97e of its open board pull request | yes | Fuel(z, C): C ≥ 1 and D ≥ 1 with 10^6 + D ≤ C; (c) the binary selector at width a + b + Cg for g ≥ 32, e^(−g) ≤ η |
| 4.10 | PressureLawsAndTaggedPackets §2.10 | yes, at the head 4300cfd of the open pull request that adds it | yes | designs: M, I, bands b_i, w_i, prec_i, center_i, goal_i : M → O_K, pad, the real v; for a number field |
| 4.10 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (d) stages over a field with slices; (e) ports, All, ideals, points (i, r) with r > 0, "lies on", Slope, hues and the trivial hue |
| 4.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (a) watches, games over a field, Win, Get, integer signals; (b) live games; (c) weakening, chaining and pairs at c + 1, batches n ≤ e^(a−b), finite families of Win |
| 4.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes, for a number field (C01) | (b) modes, admissible values, active embeddings; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed with its two bounds, layouts, every clause of validity that 4.11 uses |
| 4.10 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, in its design at the head 375e97e of its open board pull request | yes | Like, tracks, On, Window; (a) likeness compatible with sums, differences, scalars; (b) On gives every window, windows hold for 1, closed under sums and scalars, pass to smaller radii |
| 4.10 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, in its design at the head 375e97e of its open board pull request | yes | Width and Bound for a mode of any field K; (a) monotonicity, 0, negatives, products, sums at e^a + e^b ≤ e^c, #s ≤ e^(b−a), bounded constants, integer signals |
| 4.10 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes, in its design at the head d3e6bb7 of its open board pull request | yes | (b) Pure(L, p, y) with its clauses quiet, level, next |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes, at the head 4300cfd of the open pull request that adds it | yes | Scale(m, L, a) (m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0) and Cube(w) of y ∈ O_K, as the README quotes them |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | yes, at the head 4300cfd of the open pull request that adds it | yes | designs: M, I, bands b_i, w_i, prec_i, center_i, goal_i : M → O_K, pad, the real v; for a number field |
| 4.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes | (a) watches, games over a field, Win, Get, integer signals; (b) live games; (c) weakening, chaining and pairs at c + 1, batches n ≤ e^(a−b), finite families of Win |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, in its design at the head 8eb8fb7 of its open board pull request | yes, for a number field (C01) | (b) modes, admissible values, active embeddings; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed with its two bounds, layouts, every clause of validity that 4.11 uses |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, in its design at the head 375e97e of its open board pull request | yes | Like, tracks, On, Window; (a) likeness compatible with sums, differences, scalars; (b) On gives every window, windows hold for 1, closed under sums and scalars, pass to smaller radii |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes, in its design at the head d3e6bb7 of its open board pull request | yes | (b) Pure(L, p, y) with its clauses quiet, level, next |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §3.8 | yes, in its design at the head d3e6bb7 of its open board pull request | yes | (a) Prefix(m, g, ϖ, tint, x, p, y): track clause at centre log r_o − log L and radius e^(−4g), specialize clause giving pure u_i |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes, in its design at the head d3e6bb7 of its open board pull request | yes, under the name "integral prefix code" (C03) | (b) prefix fuel, B = 1000·β(C, W), β = 16C + W + 1; (c) Get(g + 1, an O_K-valued y bounded by exp(Lw + β·L·(g + log L)) in the prefix relation), for a live game, Scale and g ≥ 32; (d) tint satisfies its hypothesis |

## Dependency and section checks

Dependency check: `depcheck: 96 roadmaps, 413 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 0 finding(s) against 1d78a1cfbf79 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both are silent on Parts V–VIII because those names are in no merge order and no roadmap pull request yet (see the first earlier finding), so neither check has tested those 61 items; I resolved them by hand in the table above.

## Declarations of Suggested.lean

The file has no `variable`, `include` or instance context; every binder is in the declaration's own signature, and the recorded elaborated types agree with the file. Namespace `TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIX`, one section, Layer 2.

| declaration | README | binders and context | values compared | result |
| --- | --- | --- | --- | --- |
| `Allocation` | 2.4(a) | `k : ℕ`, `s : Fin 3 → ℝ`, `n : Fin 3 → ℕ`; Prop, real body | total; n_j ≤ 0.99k; abs(n_j − s_j k) ≤ 4; n_j ≤ 50 s_j k; k = 1: only n = 0 passes the first clause, total 0 ≠ 1 | as README, any triple |
| `precision` | 2.4(a) | `t : ℝ`, `k : ℕ` | 100(t + log k); k = 0 gives 100t; t = 32, k = 1 gives 3200 | same |
| `radius` | 2.4(a) | `t : ℝ`, `k : ℕ` | e^(−5t)/k; k = 0 gives 0 | same |
| `Center` | 2.4(a) | `k : ℕ`, `a : ℝ` | abs(a − log k) ≤ 2 + 10^5/k; k = 1: abs(a) ≤ 100002 | same |
| `exists_allocation` | 2.4(b) | 2 ≤ k; 0 ≤ s_j; s_j ≤ 0.95; sum 1 | k = 2, s = (1/2, 1/2, 0): n = (1, 1, 0); k = 3, s_i ≥ 0.02: n = 2e_i + e_j, 2 ≤ 2.97, 2 ≤ 150·s_i | true; share hypotheses present |
| `Allocation.center` | 2.4(e) | allocation of any triple, 0 < n_j, Center k a | k = 100, n_j = 99: 10^5/100 + 200/99 = 1002.02 ≤ 10^5/99 = 1010.10 | true |
| `Allocation.window` | 2.4(e) | 32 ≤ t, 0 < n_j, 0 < r, 0 < q, two bounds | k = 100, n_j = 99: 1.002/100 = 0.01002 ≤ 1/99 = 0.010101; 1.002·0.99 = 0.99198 | true |
| `exists_centerNet` | 2.5(a) | 32 ≤ t, 1 ≤ k | t = 32, k = 1: 2.00004·10^8·e^160 + 1 = e^179.11 ≤ e^640 | true |
| `shape` | 2.6(a) | `k : ℕ` | 0, 1/2, 3, 95 at k = 0, 1, 4, 100 | same |
| `reserve` | 2.6(a) | `C : ℝ` | max(e^(10^6), 10^40·C); C = 1: e^(10^6), as log 10^40 = 92.10 | same |
| `speed` | 2.6(a) | `A t : ℝ`, `thin : Bool` | e^(−t) or A·t | same |
| `bonus` | 2.6(a) | `A t`, `thin`, `k : ℕ` | thin, k = 1: t + A·t²/10; not thin: 0 | same |
| `cost` | 2.6(a) | `A t`, `thin`, `k` | thin, k = 0: −t − A·t²/10; not thin, k = 1: A·t/2 | same |
| `Allocation.shape_gap` | 2.6(g) | allocation of any triple, 0 < k | (1, 1, 0) of 2: 1.0 ≤ 1.2915; (2, 1, 0) of 3: 1.7929 ≤ 2.1322; (34, 33, 33) of 100: 91.34 ≤ 94.99 | true |
| `Allocation.payment` | 2.6(g) | `thin : Bool`, 1 ≤ C, reserve C ≤ A, A ≤ t, 1 ≤ k, allocation of any triple | α_j = speed·shape(n_j) ≥ 0, β = need ≥ 0; not thin: need = 0 as A ≥ 10^35·C; thin, log k < 10t: 1.1·10^32·C·t ≤ 10^(−4)·A·t | true |

Headline theorems of the README: the correction theorem 1.3(b), the payment theorem 2.6(e), the token lemma 3.8, the lane theorem 4.11(d). Statable at the pins: the payment theorem alone, and it is stated. The others, with 2.5(c) and 3.9(a), (d), (e), are named in the module docstring with the carriers they lack; neither pinned library has games, stages, widths, folios or layouts, and no simple definition supplies them. Padding: none; no theorem follows from one tactic or one library lemma, restates a definition or mirrors a Check, and each definition is used by a stated theorem.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) | C = 1, g = 32; the corner knife | knife: 0 < 0.01 < 0.9, 0.91 < 1; e^(−34) ≤ 0.01; pairs: (g+2, g+2) → g+1, (g+1, g+2) → g; sums: e^S + e^(S+1) = 3.72·e^S ≤ e^(S+2) = 7.39·e^S; S + 3 ≤ Σa + 2Cg iff 2C + 3 ≤ Cg, 5 ≤ 32 | holds | none |
| 1.1(a) against Part VIII 1.1(a) | the three select terms | tri = s_p(X_0X_1X_2) − sel(X_0, X_1X_2) − sel(X_1, X_2X_0) − sel(X_2, X_0X_1); the route's selectors are on (x_0, x_1x_2), (x_1, x_2x_0), (x_2, x_0x_1) | agrees | none |
| 1.1(b) | C = 1, g = 32 | each term Σa − β + 68C; sum of three adds 2; ≤ Σa − β + 128C iff 60C ≥ 2 | holds | none |
| 1.1(c) and its Check | g = 32; x = 0 | 6C(32 + 7) = 234C ≤ 320C; 192C < 234C; act(u)(0) = 0 and 0 has every width | holds | none |
| 1.2(c) | C = 1, ρ = 32 | batch 3 ≤ e^(9·10^13ρ − 1); B_j − 1 = α_j + 10^26ρ − 1 ≥ 10^25ρ and ≥ α_j − β + 10^15ρ; output word of length 2: 2C(10^14ρ + 3); total Σα − β + (3·10^26 + 6·10^14)Cρ + 6C ≤ c − 9.9·10^28ρ; chain: 10^14ρ ≥ 10^13ρ + 2 | holds | none |
| 1.2(c) against Part VIII 3.7(a) | Replaces at the share σ of the patch | Reads(cut_j, x(σ)_j, Z_j) from Reads(cut_j, v, X_j) and Reads(cut_j, x(σ)_j − v, f_j); σ_j ≤ e^(−ρ) gives x(σ)_j = v by Spare(ρ), f_j = 0 | agrees | none |
| 1.2(d) and its Check | K = ℚ | −1/2 ∈ ℤ[1/2], abs = 1/2 ≤ e^0; −1/2 ∉ ℤ; on an empty Ω it has every width | holds | N01 |
| 1.2(e) against Part VIII 3.8(a) | Eval and Sound of a folio | Sound: s_p(e v) = (−2)^(−1)Σ value(X) for every n; y = v + (−2)^(−1)Σd gives s_p(e y) = (−2)^(−1)Σ value(Z) for large n; pages ≤ e^(10^12ρ) ≤ e^(10^13ρ − 2ρ); e^(10^12ρ) signals of width c − 10^12ρ sum to width c | holds | none |
| 1.3(b) | ρ = 32 | folio at ρ + 1 = 33; pair (64, 64) → 63; chain needs 63 ≥ 33; track law of Eval is at prec = ρ, as Correct(ρ, …) asks | holds | none |
| 1.3 Check | x positive, x² = 1; x = 1 | s_p(x) − 3s_p(x) = −2s_p(x); with 1/2 the result is −s_p(e v), different where the slice is nonzero (characteristic 0); s_p(1) = 0 | true | none |
| 2.4(b) | k = 2, 3; s = (1/2, 1/2, 0); s_0 < 1/50 | two coordinates ≥ 0.03 or ≥ 0.02; Σf ∈ {k−4, k−3, k−2}, ρ′ ∈ {1, 2, 3}; (k−2)/50 ≥ k/100 iff k ≥ 4; −2.9 < n_l − s_l k ≤ 4 | holds | none |
| 2.4(d), (e) | k = 100, n_j = 99; s = (2, −1, 0) | rows of the declarations table; a negative s_j forces n_j = 0, so no law has a positive n_j there | holds | none |
| 2.4 Checks | k = 0, 1, 2; (1, 0, 1) | k = 1: no allocation; (1, 1, 0) unique for (1/2, 1/2, 0); (1, 0, 1) passes without the third clause, distances 0, 1, 1 | true | none |
| 2.5(a) and its Check | t = 32, k = 1 | e^179.11 members against e^640; members within h of log k; cover within δ | holds | none |
| 2.5(c) | n = 1; step k → k + 1 | cost 0 at n = 1; e^(−10t)k^(−10) ≤ e^(−t)/(2k²) ≤ e^(−t)/(k(k+1)); batch e^(20(t+log k)) ≤ e^(90(t+log k)) | holds with the rules of Part V 2.4(c) | none |
| 2.6(b), (g) | rows of the declarations table | 1.003·√0.99 = 0.99797 < 1 | holds | none |
| 2.6(c) | A = t = 1000; k = 0 | thin: allowance + 1 = −999999999 ≤ cost(1) = −100001000; not thin: 100001 ≤ 500000; cost(0) = −t − At²/10 ≤ −t | holds | none |
| 2.6(d) | three cases | not thin: 10^32·C·t√k ≤ A·t√k/1000; thin, 10t ≤ log k: k^(1/4) ≥ e^(2.5t) ≥ 10^35·C·e^t as 10^35·C ≤ 10^(−5)e^t; thin, 10t > log k: log 0.99 = −0.01005 | holds | none |
| 2.6(f) and the reserve Check | C = 1; C = e^900000 | abs(a) ≤ 100002 < 10^6; 10^40·e^900000 = e^900092.1 ≤ e^(10^6) | holds | none |
| 3.7(b) | t = 32; k = 0 | 1.001·e^(−160) ≤ e^(−128); radius(t, 0) = 0 and On gives the window | holds | none |
| 3.7(c) against Part VIII 3.7(a) | Funded at prec = precision(t, k) | m = n(s), total k; n(s)_j = 0 when s_j ≤ e^(−prec); at q: T(0, r_q) from On, or the child's window by the window law with r = r_o, q = r_q | agrees | none |
| 3.7(d) | n(s)_j = 0; s_j = 0 | n_j ≤ 50·0·k = 0; zero difference has every width, also the negative width cost(A, t, thin, 0) | holds | none |
| 3.8(a) | k = 1; k ≥ 2 | leaf u = e^a a slot by 2.6(f); precision(t, k) ≥ 3200 ≥ 32; agrees with the library's grow_sign (OAI26lib line 103) | holds | none |
| 3.8(b) and Checks | bits 0, 1; A = t = 1000 | 1 − 2v ∈ {1, −1}; −2 is bounded by 1 (2 ≤ e); y − v = (−2)^(−1)(y′ − (1 − 2v)); back′ exchanges the bits; agrees with the library's grow (OAI26lib line 221) | holds | none |
| 3.9(a) and Checks | empty family; one factor; two pushes | one state, no watch, Step at cost e^(−g) by Step(s, s, 0) and monotonicity; push(push(w, f), f′).e(x) = w.e(x ∘ f′ ∘ f) | holds | none |
| 3.9(d) | the order of choices | the outputs are read at the full scope sees(s′), so F₀ is fixed before a factor is chosen; the pool is the same in every factor, so the glued inputs have finite range | holds | none |
| 3.9(e) | Arch K empty | no address | holds trivially, as the Conventions say | none |
| 4.10 Checks | L = 1; L = 2, g = 32; h = {0} | z_l + Bg; v_d + 64C and v_d + 2e^(−32); 1 and 0 alike | true | none |
| 4.11(a) against Part VII 3.8(a), 4.11(c) | Supply at u = 1 | track clause at centre log r_o − log L, radius e^(−4g), with On of the fillers: the hypotheses of Front's track clause; bound (16C_f + W + 1) ≤ 1000(16C_f + W + 1), g + log L ≥ 0 | agrees | C03 |
| 4.11(b) against Part V 4.8(c) | i = false, true | Feed normal bound e^(−At²) or e^(100t) = e^allowance(A, t, thin); special bound e^(−At²) = e^allowance(A, t, true); t_τ ≥ g shrinks e^(−4g); window of radius radius(t_τ, m) > 0 around log r_o | agrees | none |
| 4.11(c) against Part V 4.8(c) | both values of special | output clause: bound e^(Lz + BL(g + log L)) = e^frontWidth(B, g); cube v_d + L·Cg or v_d + L·e^(−g) = targetWidth | agrees | N02 |
| 4.11(d) and Checks | n_K = L = 1; m = 1, L = 2; C_f = 10^6 + 1, W = 0 | e^(−1) + 1/2 = 0.8679 ≤ 0.9; tint = (1, ϖ), n = 0 twice; B_f = 16000017000 | holds | none |

## Verified sound

- Declarations read: 15 of 15, each against its README statement and its recorded elaborated type; six theorems recomputed, true as typed and at the README's generality.
- Targets read: 11 sections with their 45 lettered clauses (the two new ones included), every route recomputed.
- Checks tested: 31 of 31; all true, none vacuous, none a restatement of its definition (N01 is wording).
- Locators verified: 13 of 13 printed locators of OAI26RHE, at OAI26RHE lines 12771–12792 (3.6.5, Definition 3.120, Lemma 3.121, p. 250), 12806 (Lemma 3.122, p. 251), 12974 (the proof of the token lemma, p. 254), 13123 (3.6.8, p. 257), 14097 (Lemma 3.138, p. 276), 14181 (3.6.14, p. 278), 14213 and 14235 (Definitions 3.139 and 3.140, pp. 278 and 279), 14304 (3.6.15, p. 280) and the heading of 3.6.16 on p. 282; and what the comparison paragraphs attribute to them (the two versions and two cases; the slot error e^(Ct) and token error e^(Cmt) in Far and e^(−A₂g/2) in Top, pp. 279–280; the coefficient near 2^(−j)·e^w in one coordinate; zero band projections of S − Y and e(Z + S) ≤ e(Z + Y)). The 18 declarations of the Locator lines of 3.7 and 3.8, and `allowance`, are in the library's Gate/Tokens.lean at commit 25d68c0 with the statements of 3.7(a)–(d) and 3.8(a)–(b), clause for clause, and no `sorry`.
- Sibling citations checked: 64 items of needs lines (table above), all found and all stating what is used; the consumer citations of Part X found at its design head (c2ecfe8).
- Library names at the pin: `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean), `Nat.floor_le` and `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `NumberField.RingOfIntegers` (Mathlib/NumberTheory/NumberField/Basic.lean; defined for any field, as the Conventions use it).
- Policy: the pull request changes only this package's folder; no supplier addition is made and none is owed; no gap, pull-request number, process word, `lemma`, `set_option`, sorry'd data, machine path, extraction line number or algorithm in the README or the Lean file; every section has a Locator and a needs line.
- Ownership: searched the roadmaps on main and the open roadmap pull requests for the token lemma, the token error, the width potential and nets of centres: no other owner; no declaration shares a fully qualified name with another roadmap.
- Filed text: 11 sections compared (and the preamble, statuses and citations); departures: none. Statuses are as filed (T1 throughout; 4.11(d) "T1, proved in the collection's Lean development"). The filed citations of Part I §8 follow that text to PressureLawsAndTaggedPackets §§2.9 and 2.10. The filed pointer "Part V §9" for the multiplier tint is cited as Part V 4.8(c): the filed text's own list of what is owned elsewhere places tint in Part V §8(c), and Part V 4.9 does not mention it. 2.4(e) and 2.6(g) are additions beside the filed statements.

## Not verifiable

- The Locator lines of 1.1–1.3, 2.4–2.6, 3.9, 4.10 and 4.11: of the library, only Gate/Tokens.lean is among the texts I could read. The names that file uses from the others exist (allocate, Allocation.lt, .center, .zero, .window, Center.root, Center.leaf, precision_big, share, pay, one, cost_le, reserve_big, reserve1000, Width.half, Allows, Correct, Game.correct). The sentence of the Conventions that every named declaration has a closed proof, and the filed status of 4.11(d), rest for the other six files on round 1, pass a, which read five of them; the status stays.
- That the designs of Parts V–VIII keep the cited ids and clause letters until they are packaged: Parts VII and VIII have design reviews asking for changes.
- The supplier statements themselves (the rules of Get, the laws of widths, the selector, the reference folio, the integral prefix code) were read, not reviewed.
- Nothing was elaborated in this pass; the types were read from the file and its recorded elaboration.

Source independence: 14 passages compared with 2 sources (ten of OAI26RHE at its locators; the statements of 3.7(a), 3.8(a) and 3.8(b) and the docstrings of `Suggested.lean` against Gate/Tokens.lean of OAI26lib), none shared beyond formulas and titles given as titles; largest share OAI26lib, all 11 Locator lines (about 105 declarations) against about 24 printed locators of OAI26RHE; contents compared with OAI26lib by its file names only (six of seven files not readable): sections fall on its files by runs, in an order the needs lines force except between Layers 1 and 2; contents compared with OAI26RHE: independent.

Research link: Layers 3 and 4 are the formal counterparts of the token lemma (Lemma 3.121) and the perturbation lemma (Lemma 3.138) of OpenAI (2026), which that manuscript uses for the packet estimates toward the Riemann hypothesis for elliptic curves over ℚ; rests on the README's comparison paragraphs and on OAI26RHE 3.6.5 and 3.6.14, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection's Lean development (Gate/Tokens.lean read, with the token lemma; the others by name), which meets published mathematics, personal mathematics and importance and fit. Field: number theory, passes. No refereed source; OAI26RHE is an unrefereed preprint (read). The pull request's author is not an author of the sources.

## Source issues

- none

## For the human reviewers

- **Merge order.** The roadmap is at line 63 of the merge order; its suppliers PressureLawsAndTaggedPacketsPartV, PartVI, PartVII and PartVIII are designs at open board pull requests 43559, 43537, 43534 and 43516 and are in no order. It should not be ported before them.
- **Licence.** The definitions `precision`, `radius`, `Center`, `shape`, `reserve`, `speed`, `bonus` and `cost` of `Suggested.lean` carry names of openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate (Shares.lean, Reserve.lean; names seen in use in Tokens.lean). The filed text reports Apache-2.0.
- **Arrangement.** Sections correspond to the library's files by runs (1.1–1.3 Correction, 2.4 Shares, 2.5 Sharing, 2.6 Reserve, 3.7–3.8 Tokens, 3.9 Vocabulary, 4.10–4.11 Perturb); the filed text (board issue 40990) asks for a restatement of that development in these four layers.
- **Not tested.** OAI26lib has the largest share of the locators and only Gate/Tokens.lean was readable in this pass; wording and arrangement were not compared with its other six files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "89791dba7b231069647986ca84e14ae9fcfbef2e", "job": "RT-PressureLawsAndTaggedPacketsPartIX~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
