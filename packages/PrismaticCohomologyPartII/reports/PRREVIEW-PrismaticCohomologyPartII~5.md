# Review of PrismaticCohomologyPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `88b1f7a`. The change adds §3.27 at the end of Layer 3 and one sentence to the downstream consumers, and both are accepted. I computed every clause of §3.27 and all three of its Checks, including the q-de Rham-to-crystalline negative control at p = 2 and p = 3, and all of them are true. The supplier sections it cites exist on `main`, and the locators of §§3.13, 3.14 and 3.16, the sections it rests on, hold in BS22 and BL22. There are two small corrections: the *Needs:* line points one supplier citation at a section whose hypothesis a general map of bounded prisms does not meet, and it leaves out two that the statement uses; and the new consumer sentence names a section of HabiroCohomologyFoundations that does not itself cite §3.27. There are also two format notes. Nothing is left for a human to decide.

## C01 — The *Needs:* line of §3.27 cites PrismaticCohomology §1.10, whose hypothesis fails for a general map of bounded prisms, and leaves out PrismaticCohomology §2.7 and DerivedDeRhamCohomology §§1.14 and 1.17

The *Needs:* line is at README line 592. An implementer who follows it to PrismaticCohomology §1.10 finds an exchange of base change with totalization that holds only when `A → B` has finite `(p, I)`-complete Tor amplitude. §3.27 is stated for every map of bounded prisms, and many such maps have infinite Tor amplitude. Here is one. Let A be `W(F_p[t_i^{1/p^∞} : i ∈ N])` and B be `Z_p`, both with the ideal `(p)`, and map every `t_i` to 0. Then `B ⊗^L_A A/p = F_p` over `A/p = F_p[t_i^{1/p^∞}]`, and `Tor_n(F_p, (A/p)/(t_1,…,t_n)) = F_p` for every n. BS22 Lemma 4.20 adds the Tor hypothesis for exactly this reason. Nothing in §3.27 needs §1.10. The equivalence in (a) is already `relFilBaseChange` of §3.14 (BL22 Remark 5.1.10). The passage to the right Kan extension follows from the descent of `M ⊗̂ Δ` for bounded-below M (BL22 Lemma 5.1.7 and its proof).

The line also leaves out two kinds of supplier section that the statement uses:

- **PrismaticCohomology §2.7.** It states the base change of derived prismatic cohomology for animated R along any map of bounded prisms. Clause (a) uses this where it says "compatible … with the completed base change of `Δ_{R/A}`"; §1.21 covers only smooth formal schemes.
- **DerivedDeRhamCohomology §§1.14 and 1.17.** They supply the filtered derived category and completed filtered tensor products, which (a) uses for "equivalence of filtered objects" and the multiplications `Fil^i ⊗ Fil^j → Fil^(i+j)`. §§3.14–3.16 cite them next to DerivedModuleAlgebra §§1.1–1.9.

The smallest repair is to replace "PrismaticCohomology §1.10" by "PrismaticCohomology §2.7" and to add "DerivedDeRhamCohomology §§1.14 and 1.17".

## C02 — The added consumer sentence names HabiroCohomologyFoundations §4.26, which itself cites only §§3.13–3.16 of this roadmap

At README line 1999, the sentence appended to the downstream consumers says that "HabiroCohomologyFoundations §4.26 also uses the coherent completed base change of the relative Nygaard filtration of §3.27". At this head, the list of what §4.26 uses (HabiroCohomologyFoundations README line 1514) names PrismaticCohomologyPartII §§3.13–3.16 and its declared Nygaard contract. §3.27 appears only in the text of that contract (line 2493). A reader who opens §4.26 to see how §3.27 is used finds no mention of it. The sentence is true through the contract. It would read true at both ends if HabiroCohomologyFoundations §4.26 listed §3.27 among what it uses; that change belongs to that folder. Alternatively, this sentence could say that HabiroCohomologyFoundations uses §3.27 "through the Nygaard supplier contract of its §4.26".

## N01 — §3.27 could cite BL22 Remark 5.1.10, which this README already gives in §3.14

BL22 Remark 5.1.10 (p. 119) states the filtered isomorphism of (a) along any morphism of bounded prisms, for animated R. It characterises the isomorphism, up to homotopy, by naturality in R and by its value in filtration degree zero. That gives (c) directly, and (b) follows from the uniqueness. The locator is already in §3.14, so citing it in §3.27, for example in the proof route, would source (a)–(c) without adding a reference.

## N02 — Untouched text: README §3.13, scope paragraph (line 373), cites "(§0.81)" without a roadmap name

This roadmap has no §0.81; the section meant is PrismaticCohomology §0.81, which the *Needs:* line of §3.13 lists. Writing "PrismaticCohomology §0.81" would remove the ambiguity. The point is for a separate pull request.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result; change |
| --- | --- | --- | --- | --- |
| §3.27 (a), R = Ā (Check 3), q ↦ 1 | p = 3, i = 2 | Source `Fil^2 = ([3]_q)^2`, `[3]_q = 1+q+q^2 ↦ 3` | Target `Fil^2 = (3)^2 = 9Z_3`; image of generator is 9 | Equivalence holds; Check true |
| §3.27 Check 3, negative control | p = 2, `[2]_q = 1+q` | Untwisted `Fil^1_N A = φ^{-1}((1+q)) = (q−1)`: `a(q^2) mod (1+q) = a(1)` | Image under q ↦ 1 is 0, but the target's untwisted `Fil^1 = 2Z_2 ≠ 0` | Untwisted reading fails; Check separates |
| §3.27 (b), Check 2 | Diagonal `A → A×A`, then `pr_1` | `a ∈ I^i ↦ (a, a) ↦ a` | `β_id` = identity of `I^i` | Composite law holds |
| §3.27 (d), finite projective | `B = A^2`; then crystalline `Z_p → Z_p⟨t⟩`, `M = Z_p⟨s⟩` | `M ⊗ A^2 = M ⊕ M`, complete; `Z_p⟨s⟩ ⊗ Z_p⟨t⟩` lacks `Σ p^n s^n t^n` | That sum lies in `Z_p⟨s,t⟩`, the completion | Hypothesis needed and sufficient |
| §3.27 Check 1 | q-de Rham → crystalline, R = Ā | `[p]_q^i ⊗ 1 ↦ p^i` | `J^i = p^i Z_p` | `I^i ⊗ B ≅ J^i` holds |
| §3.27 degenerate | B = 0; R = 0 | Source `M ⊗̂ 0 = 0`; `Δ_{0/A} = 0` | Target 0 in both cases | Holds trivially |
| §3.27 cites PrismaticCohomology §1.10 (C01) | `W(F_p[t_i^{1/p^∞}]) → Z_p`, `t_i ↦ 0` | `Tor_n^{A/p}(F_p, (A/p)/(t_1..t_n)) = F_p` for all n | §1.10 requires finite complete Tor amplitude | Not applicable to every f; C01 |
| Added consumer sentence (C02) | HabiroCohomologyFoundations §4.26 at this head | Its list of what it uses: PartII §§3.13–3.16, AInfCohomology AI.1 | §3.27 named only in contract at line 2493 | True only through the contract; C02 |
| §3.13, cited by §3.27 | BS22 Theorem 15.2 (3), p. 102 (BS22 line 3870) | Source: formation of `Fil^i_N` commutes with base change in A | README: commutes with bounded-prism completed base change | Locator holds |
| §3.14 (seeded), cited by §3.27 | BL22 Example 5.1.4, p. 115 (BL22 line 5218) | `Fil^n = I^n` for n ≥ 0, A for n ≤ 0 | README Check: R = A/I gives `Fil^i ≅ I^i` | Holds; Prop. 5.1.1 p. 115, Lemma 5.1.7 p. 116, Remark 5.1.10 p. 119 |
| §3.16 (seeded), cited by §3.27 | BS22 Theorem 1.16 (4) p. 8, Theorem 15.3 p. 103 (BS22 lines 298, 3898) | φ factors through `Lη_I`; `φ̃` isomorphism | BL22 Cor. 5.2.14 p. 123: Beilinson connective cover | Holds; BMS2 Prop. 5.8 p. 32, BMS1 Lemma 6.10 p. 51 and Prop. 6.12 p. 52 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.27 | PrismaticCohomology §1.10 | yes, on main (README line 1722) | no, for general f | Exchange with totalization only along maps of finite complete Tor amplitude; not needed by §3.27 (C01) |
| §3.27 | PrismaticCohomology §1.21 | yes, on main (line 1931) | yes | Base change of `Δ` for smooth formal X along any bounded-prism map; used by the `φ̃` clause |
| §3.27 | PrismaticCohomology §2.1 | yes, on main (line 2124) | yes | Derived `Δ_{R/A}` with functoriality, identity and composition laws |
| §3.27 | DerivedModuleAlgebra §§1.1–1.9 | yes, on main (lines 1789–2362) | yes | Derived completeness closed under finite sums and retracts (§1.2) and the completion reflector (§1.3), used by (b) and (d) |
| §3.27 | §§3.13, 3.14, 3.15, 3.16 (this roadmap) | yes | yes | Large-case base change; `relFilBaseChange`; graded pieces; `φ̃` and its base-change compatibility |

- Incremental scope: 24 changed lines, all in `README.md`; 0 Lean declarations changed; the previous review left no open finding.
- Source locators checked against the text: 14 (BS22 Theorems 1.16 (4), 15.2 (1)–(3) with the paragraph after its proof, 15.3, Lemma 4.20; BL22 Proposition 5.1.1, Example 5.1.4, Lemma 5.1.7, Remarks 5.1.8–5.1.10, Corollaries 5.2.11, 5.2.14; BMS2 Proposition 5.8; BMS1 Lemma 6.10, Proposition 6.12); printed pages agree with the cited pages.
- Cross-roadmap citations resolved: 4 supplier sections of §3.27 on main, plus PrismaticCohomology §2.7 and DerivedDeRhamCohomology §§1.14, 1.17, 1.22; HabiroCohomologyFoundations §4.26 and its contract at this head.
- Duplication by object: no other roadmap on main or at this head states a filtered base change of the relative Nygaard filtration; within this roadmap, §3.14 `relFilBaseChange` and §3.16 (4) state the degreewise equivalence and the `φ̃` compatibility, and §3.27 says so and adds the coherence laws and (d).
- Dependency output: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing (0 named declarations), so the signature and one-tactic probes have nothing to test.
- Automatic checks rerun: every substance and form counter 0 except the check for edits outside the folder (below); the only note is the bare `import Mathlib`.
- Downstream use: HabiroCohomologyFoundations §4.26, finite-projective base change of twisted q-Hodge filtrations, 3 clauses: finite projective map → §3.27 (d); coherent completed Nygaard base change → §3.27 (a)–(c); twisted glued inputs and divisor maps → the consumer's own declared contract.

Overlap check: read PrismaticCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, HabiroCohomologyFoundations and AInfCohomology; the one object the change touches, base change of the relative Nygaard filtration, is owned here (§§3.14, 3.27) and consumed by HabiroCohomologyFoundations; nothing else shared.

Source independence: changed passages only; 5 passages (§3.27 statement, its standing-hypotheses paragraph, its Checks, its proof route, the added consumer sentence) compared with 2 sources (BL22 Remark 5.1.10 and Example 5.1.4 at BL22 lines 5218–5376; BS22 Theorem 15.2 and its proof at BS22 lines 3860–3892), none shared beyond the 8-word opening that the notion of a map of bounded prisms forces; largest share BS22, 133 of about 340 locator mentions (BL22 118); no layer added, removed or reordered, so the contents comparison is not reopened.

Research link: §3.27 extends the relative Nygaard filtration and `Lη_I` factorisation of Bhatt–Scholze 2022 (BS22 Theorem 15.3) and Bhatt–Lurie 2022 (BL22 §5.1, Remark 5.1.10), which PrismaticCohomologyPartIII uses for syntomic complexes after Bhatt–Morrow–Scholze 2019 (BMS2); rests on the README's statement of purpose and on BS22 §15 and BL22 §5.1, read at their locators.

## Not verifiable

- The description's "Notes for review" section, to which its first bullet refers: the quoted description is cut off before it, so only the rows naming this roadmap were read against the head.

Automatic checks set aside as false positives: on my rerun, the check for edits outside this folder flagged 25 changes in other roadmap folders. This pull request changes each of those folders as its own work, and each has its own review. The run made for this review passed it.

## Source issues

- none

## For the human reviewers

- none
