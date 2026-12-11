# Review of PrismaticCohomologyPartII (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `88b1f7a`. The change is §3.27 at the end of Layer 3 and one sentence appended to the downstream consumers; the folder is unchanged since the previous review, which left no finding, and none arises now. I recomputed every clause of §3.27 and its three Checks (the q-de Rham-to-crystalline negative control included), read BL22 Remark 5.1.10 and BS22 Theorem 15.2 (3) at their locators, and resolved its four supplier citations on `main`; all statements are true. There are three small corrections (the *Needs:* line of §3.27, the wording of the consumer sentence, and a sentence of the pull request's description that this head contradicts) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The *Needs:* line of §3.27 cites PrismaticCohomology §1.10, which gives base change only under a Tor-amplitude hypothesis, and omits PrismaticCohomology §2.7 and DerivedDeRhamCohomology §§1.14 and 1.17

An implementer who follows the *Needs:* line (README line 592) to PrismaticCohomology §1.10 finds the equivalence `Δ ⊗̂^L_A A′ ≃ Δ_{R′/A′}` only when `A′` has finite `(p, I)`-complete Tor amplitude over A, for smooth R. §3.27 is stated for every map of bounded prisms and animated R, and such maps can have infinite Tor amplitude: for `A = W(F_p[t_i^{1/p^∞} : i ∈ N])`, `B = Z_p`, both with `(p)`, and `t_i ↦ 0`, one computes `Tor_n^{A/p}(F_p, (A/p)/(t_1, …, t_n)) = F_p` for every n. What clause (a) uses, where it says "compatible … with the completed base change of `Δ_{R/A}`", is PrismaticCohomology §2.7 (animated R, any map of bounded prisms, no flatness), which the line does not list; §1.21, which it does list, covers smooth formal schemes only. "Equivalence of filtered objects" and the multiplications `Fil^i ⊗ Fil^j → Fil^(i+j)` use the filtered derived category and filtered completed tensor products of DerivedDeRhamCohomology §§1.14 and 1.17, which §§3.14 and 3.16 cite and this line does not.

The smallest repair: replace "PrismaticCohomology §1.10" by "PrismaticCohomology §2.7" and add "DerivedDeRhamCohomology §§1.14 and 1.17". No statement changes.

## C02 — The added consumer sentence says HabiroCohomologyFoundations §4.26 uses §3.27, while §4.26 at this head cites only §§3.13–3.16

The sentence appended to the downstream consumers (README line 1999) reads "HabiroCohomologyFoundations §4.26 also uses the coherent completed base change of the relative Nygaard filtration of §3.27". At this head, §4.26 of HabiroCohomologyFoundations (its README line 1510) lists "PrismaticCohomologyPartII §§3.13–3.16" among what it uses and still names its two declared contracts; §3.27 is mentioned only in the text of the Nygaard contract (its line 2493), which says §3.27 states the general case and the contract is for the rest. A reader who opens §4.26 to see the use finds no mention of §3.27. Either say here that HabiroCohomologyFoundations uses §3.27 "through the Nygaard supplier contract of its §4.26", or have §4.26 list §3.27 among what it uses (a change in that folder).

## C03 — The description says the two HabiroCohomologyFoundations contracts are "replaced by ordinary entries"; at this head both stay declared, with one sentence added

The description's paragraph on declarations stated in their consumers says that `gap:finite-projective-nygaard` and `gap:finite-projective-filtered-decalage` "become part of its §4.26 … derived from PrismaticCohomologyPartII §3.27 and AInfCohomology §AI.1.8 …; the two contracts are replaced by ordinary entries for these sections", and the row of the table of new units for this roadmap says "the rest is stated in its §4.26". At this head §4.26 of HabiroCohomologyFoundations is unchanged from `main` (it still says the equivalences are conditional on the two contracts), and the change to that README is one sentence appended to each of the two contract lines, each ending "this contract is for the rest". A reader of the description expects §3.27 to be cited from §4.26 and finds a contract instead. The text that would be right: list the two under "Declarations that stay declared with a sentence added" (§3.27 and §AI.1.8 state the general base change; still requested: the same on the glued twisted inputs, with the divisor maps), and let the row read "HabiroCohomologyFoundations (in part)".

## N01 — §3.27 could cite BL22 Remark 5.1.10, a locator §3.14 already gives

BL22 Remark 5.1.10 (p. 119) states the filtered isomorphism of (a) for any morphism of bounded prisms and animated R, characterised up to homotopy by functoriality in R and its value in filtration degree zero; (c) is part of that statement and (b) follows from the uniqueness. Naming it in the proof route would source (a)–(c) with no new reference.

## N02 — Untouched text: README §3.13, hypotheses paragraph (line 373), cites "(§0.81)" with no roadmap name

This roadmap has no §0.81; PrismaticCohomology §0.81, listed in the *Needs:* line of §3.13, is meant. For a separate pull request.

## Verified sound

Previous review (at `bcc3230`): no finding to repair. Its small corrections C01 and C02 and its format notes N01 and N02 concern text this head leaves as it was; they are repeated above as C01, C02, N01, N02.

| Statement | Instances tried | Computed left side | Computed right side | Result; change |
| --- | --- | --- | --- | --- |
| §3.27 (a), Check 1, R = Ā | q-de Rham → crystalline, `q ↦ 1`, p = 3, i = 2 | `([3]_q)^2 ⊗ 1 ↦ (1+1+1)^2 = 9` | `J^2 = 9 Z_3` | `I^i ⊗_A B ≅ J^i`; holds |
| §3.27 Check 3, negative control | p = 2 and general p, i ≥ 1 | `φ^{-1}(([p]_q)) = (q−1)` since `f(q^p)` mod `[p]_q` at `q = ζ_p` is `f(1)`; image under `q ↦ 1` is 0 | Target Nygaard ideal of `(Z_p, (p))` is `p^i Z_p ≠ 0` | Untwisted reading fails, twisted holds; Check true and separating |
| §3.27 Check 3, map of prisms | `φ(q) = q^p`, `q ↦ 1` | `φ` commutes: `q^p ↦ 1`; `[p]_q ↦ p` | `φ = id` on `Z_p`, `J = (p)` | A map of bounded prisms |
| §3.27 (b), Check 2 | Diagonal `A → A × A`, then `pr_1`; R = Ā | `a ∈ I^i ↦ (a, a) ↦ a` | `β_id` = identity of `I^i` | Composition law holds; `(A × A, I × I)` is a bounded prism, free of rank 2 |
| §3.27 (d) | `B = A^2`; non-example `Z_p → Z_p⟨t⟩`, `M = Z_p⟨s⟩` | `M ⊗ A^2 = M ⊕ M`, complete; `Z_p⟨s⟩ ⊗ Z_p⟨t⟩` misses `Σ p^n s^n t^n` | That sum lies in the completion `Z_p⟨s, t⟩` | Finite projectivity suffices and cannot be dropped |
| §3.27 degenerate cases | B = 0; R = 0; f = id | `M ⊗̂ 0 = 0`; `Δ_{0/A} = 0`; `M ⊗̂_A A = M` | 0; 0; `β_id = id` | Hold |
| §3.27 proof route, large case | S large quasisyntomic, `x` with `φ_rel(x) ∈ I^iΔ` | image of x has `φ_rel ∈ J^iΔ_{S_B/B}` since `IB = J` | BS22 Theorem 15.2 (3): formation of `Fil^i_N` commutes with base change in A | Route's first step is the source's statement |
| §3.27 *Needs:* PrismaticCohomology §1.10 (C01) | `W(F_p[t_i^{1/p^∞}]) → Z_p`, `t_i ↦ 0` | `Tor_n(F_p, (A/p)/(t_1..t_n)) = F_p`, all n | §1.10 needs finite complete Tor amplitude | Not the section used; §2.7 is |
| Consumer sentence (C02) | HabiroCohomologyFoundations §4.26 at this head | uses list: PartII §§3.13–3.16, AInfCohomology AI.1 | §3.27 only in its contract text | True through the contract only |
| §3.13 (seeded; rests under §3.27) | BS22 Theorem 15.2, printed p. 102 (BS22 line 3860) | Source: discrete, flat, initial; `Fil^i_N` by `φ` into `I^iΔ`; (3) base change | README: same, "bounded-prism completed base change" | Locator and hypotheses hold |
| §3.12 (seeded; rests under §3.27) | BS22 Definition 15.1, p. 102 (BS22 line 3853) | Source: surjection from completed root-polynomial algebra | README: same, plus mod-p criterion of BL22 | Locator holds |
| §3.14 `relFilBaseChange` (cited by §3.27) | BL22 Remark 5.1.10, p. 119 (BL22 line 5370); Example 5.1.4, p. 115 | Filtered isomorphism `B ⊗̂ Fil^• ≃ Fil^•` over B; `Fil^n = I^n` for R = Ā | README: the same equivalence in each degree | Holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.27 | PrismaticCohomology §1.10 | yes, on main | no, for a general map | Equivalence only under finite complete Tor amplitude, smooth R; not needed (C01) |
| §3.27 | PrismaticCohomology §1.21 | yes, on main | yes | Base change of `Δ` for smooth formal X along any map of bounded prisms; used by the `φ̃` clause |
| §3.27 | PrismaticCohomology §2.1 | yes, on main | yes | Derived `Δ_{R/A}` for animated R with its Frobenius |
| §3.27 | DerivedModuleAlgebra §§1.1–1.9 | yes, on main | yes | Derived completeness and the completion reflector (§§1.2, 1.3), used by (b) and (d) |
| §3.27 | §§3.13, 3.14, 3.15, 3.16 (this roadmap) | yes | yes | Large case and its base change; `relFilBaseChange`; graded pieces; `φ̃` with base change |

- Scope: 24 changed lines, all in `README.md`; no Lean declaration changed; no layer or item of the README at the merge base removed, renumbered or retitled; §3.27 stands after §3.26 and before the layer's Examples, with the next free id.
- Seeded sample: of the fifteen targets, §3.27 is the change and §§3.12, 3.13 are what it rests on; these were checked. The other twelve lie in untouched text the change does not affect.
- Source locators checked against the text: 6 (BS22 Definition 15.1, Theorem 15.2 (1)–(3) and the first paragraph of its proof, Lemma 4.20; BL22 Proposition 5.1.1, Example 5.1.4, Remark 5.1.10), printed pages 102, 115, 119 as cited.
- Library at the pin: `TauCeti/RingTheory/Prismatic/Nygaard.lean` has the ideal-level filtration `fil` and its divided Frobenius (for one ring with an endomorphism); it has no relative prismatic cohomology and no base-change statement, so §3.27 duplicates nothing there. Mathlib has none.
- Cross-roadmap citations resolved: 4 of §3.27 on main, plus PrismaticCohomology §2.7, DerivedDeRhamCohomology §§1.14, 1.17 and HabiroCohomologyFoundations §4.26 with its contract at this head. No other roadmap on main or at an open head states a filtered base change of the relative Nygaard filtration.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing (its docstring names the headline theorems and the missing carriers), so there is no signature or one-tactic probe to run.
- Automatic checks: all passed; the one note is the bare `import Mathlib`. Hidden text in the added lines (HTML comments, links, zero-width or bidirectional characters): none.
- Downstream use: HabiroCohomologyFoundations §4.26, finite-projective base change of twisted q-Hodge filtrations, 3 clauses: finite projective map → §3.27 (d); coherent completed base change of the relative Nygaard filtration → §3.27 (a)–(c); the same on the glued twisted inputs with divisor maps → that roadmap's own declared contract.

Overlap check: read PrismaticCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, HabiroCohomologyFoundations, AInfCohomology; base change of the relative Nygaard filtration is owned here (§§3.14, 3.27) and consumed by HabiroCohomologyFoundations; nothing else shared. The open pull requests listed as changing this pull request's files conflict in other folders, not in this one.

Source independence: changed passages only; 5 passages (the statement of §3.27, its hypotheses paragraph, its Checks, its proof route, the consumer sentence) compared with 2 sources (BL22 Remark 5.1.10 and Example 5.1.4, BL22 lines 5218–5376; BS22 Theorem 15.2 and its proof, BS22 lines 3860–3892), none shared beyond the opening clause that the notion of a map of bounded prisms forces; largest share BS22 (about 133 of 340 locator mentions, BL22 next); no layer added, removed or reordered, so the contents were not compared again.

Research link: §3.27 completes the relative Nygaard filtration of Bhatt–Scholze 2022 (BS22 §15, Theorems 15.2–15.3) and Bhatt–Lurie 2022 (BL22 §5.1, Remark 5.1.10) with its change-of-prism coherence; the layer feeds the syntomic complexes after Bhatt–Morrow–Scholze 2019. Rests on the README's purpose statement and on BS22 §15 and BL22 §5.1 as read.

## Not verifiable

- The end of the pull request's description (its "Notes for review" and the last rows of its table of declarations not closed): the copy read is cut off there; the paragraphs and rows naming this roadmap were read in full.

## Source issues

- none

## For the human reviewers

- none
