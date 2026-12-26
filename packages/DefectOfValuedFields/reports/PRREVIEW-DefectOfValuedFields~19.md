# Review of DefectOfValuedFields (pull request #9181 at 776b120)
**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `dbf164f`. The one finding of the previous review is repaired: §8.5 no longer schedules the comparison of transcendence defect with the graded ring as a target of its own, and attributes it to clause (c) of the supplier's section, which states it with hypotheses covering the use. No finding remains; two format notes on untouched text are carried, neither blocking. The three deferred points stay on record, and nothing new is left for a human to decide.

## Deferred findings

- D01 — stands
- D02 — stands
- D03 — stands

## N01 — Untouched text: the cross-references in §5.6's Checks still point at their old place

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, §5.6, Checks (lines 1125–1128), “the second assertion of the second bullet” means §3.3's second bullet, and “§5.6, Checks” means a later Check of the same section. A separate pull request could say so; this change does not affect them.

## N02 — Untouched text: §1.5's Checks do not distinguish multiplication by the residual defect from omitting it

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, §1.5, Checks (lines 384–386), both residual defects are `1`. A separate pull request could add the composite valuation on `k₀((π))` over a henselian `k₀` with an immediate defect extension of degree `p`: then `d′ = 1`, `d̄ = p` and `d = p`.

## Previous findings

- R01 — repaired: §8.5 now reads “By clause (c) of *The graded ring of a valuation and Gauss valuations* in LocalFieldsRamificationPartII Layer 5, interpreted using §8.1, `F/k` is without transcendence defect exactly when `trdeg_k gr_v F = trdeg_k F`”; no “Prove”, Checks kept.
- C01 — not repaired: deferred (D03)
- N01 — not repaired, in text the pull request neither changes nor affects: carried as N01 above.
- N02 — not repaired, in text the pull request neither changes nor affects: carried as N02 above.
- Earlier deferred points — not repaired: deferred (D01), (D02).

## Verified sound

| Statement | Instances tried | Claimed side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §8.5, equivalence as attributed to the supplier's clause (c) | `F = k`; `k(t)`, `t`-adic; `k(t)`, trivial valuation | no transcendence defect ⇔ `trdeg_k gr_v F = trdeg_k F` | `0 = 0+0`, graded degree `0`; `1 = 1+0`, `gr = k[τ,τ⁻¹]`, degree `1`; `1 = 0+1`, `gr = k(t)`, degree `1` | agrees in each | none |
| §8.5, strict case (Check 1) | `𝔽_p(t,s)/𝔽_p`, `s` a transcendental series | defect detected | `rr = 1`, residue degree `0`: graded degree `1 < 2`; §8.1's equality fails too | agrees, both directions | none |
| §8.5, hypotheses against clause (c) and §8.1 | finite transcendence degree, not finitely generated: perfect hull of `𝔽_p(t)` | both cited statements apply | clause (c) asks a field of finite transcendence degree over trivially valued `k`; §8.1 an extension of finite transcendence degree; `Γ = ℤ[1/p]`, `1 = 1+0` | covered | none |
| §8.5, “over the trivially valued `k` the condition of §8.1 is …” | `Γ_K = 0`, `κ_K = k` | `trdeg(F/k) = rr(Γ_F) + trdeg_k κ_F` | `rr(Γ_F/0) = rr(Γ_F)`; `trdeg(κ_F/κ_K) = trdeg_k κ_F` | agrees | none |
| Supplier-contract sentence on clause (c) | same instances | formula, and equality in the graded inequality ⇔ Abhyankar equality | the supplier's (c) states the formula for every field over `k` and the equivalence for finite transcendence degree, the only case §8.5 uses | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `dbf164f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.5 | DefectOfValuedFields §8.1 (own) | yes, line 1502 | yes: the definition, for extensions of finite transcendence degree | K10b (1.2) and the definition after it opened, K10b lines 57–64 |
| 8.5 | LocalFieldsRamificationPartII Layer 5, *The graded ring of a valuation and Gauss valuations* | yes, at the head of the open pull request for ResolutionInPositiveCharacteristicPartIII, its §5.7(c), README lines 1401–1404 | yes: the formula and the equivalence with the Abhyankar equality, for a field of finite transcendence degree over a trivially valued `k` | the description names that pull request as first in the merge order |

- Sources: 1 locator opened (K10b (1.2), with the definition of “without transcendence defect”); the seeded target §8.1 is cited by the change and its definition agrees with the source; no other seeded target falls in the changed passages.
- Cross-roadmap citations resolved: 1 (the row above); the consumer's entries for §8.5 in ResolutionInPositiveCharacteristicPartII (its README lines 35, 753, 831) agree with the section as it now reads.
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check; run again: `depcheck: 155 roadmaps, 807 edges, 0 problem(s)`; `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `Suggested.lean` unchanged since `dbf164f`; elaborated again, 15 `sorry` warnings and nothing else.
- Outside the folder: no change beyond the pull request's own roadmap folders and its record file.
- Fingerprints: seven Layer 2 entries read as editorial, correctly (only the Dependencies paragraph gained a sentence); the five Layer 8 entries are D03. §8.5 is a new unit and has no transition.
- Pull-request text: the description states the attribution of §8.5 to clause (c) “interpreted using §8.1” and that the Checks are retained; no sentence contradicts this head.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII (main, this head and the open head of ResolutionInPositiveCharacteristicPartIII's pull request), LocalUniformization (main), AxKochenErshov (main); the graded ring of a valuation and the equality criterion of its transcendence degree belong to LocalFieldsRamificationPartII, and §8.5 now cites them; nothing else shared by the changed passages.

Source independence: changed passages only; 2 passages (the statement of §8.5 and its derivation) compared with 1 source (K10b §1) and with the supplier's clause (c): nothing shared beyond the formula; largest share K10a, 75 of 328 source-key mentions, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the additions connect valuation independence (Blaszczok–Cubides Kovacsics–Kuhlmann, 2020) and Delon's inseparable-defect criterion (Kuhlmann, 2010, Theorem 3.5) to the Abhyankar equality used in local uniformization. This follows from the README's Summary, §§0.3, 2.5 and 8.1, and the opened sources BCK Proposition 3.1 and K10b §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §8.5(b)'s "only if" and count, carried by openai/math `OrthogonalPBasis.lean` (`OrthogonalPMonomials.isAbhyankar`, `IsAbhyankar.exists_orthogonal_pBasis`); §2.7(c) is K10a Theorem 3.5 (Illinois J. Math. 54, 2010) with BCK Proposition 3.1 (J. Algebra 555, 2020); field: mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- The supplier's section was read at the open head of the pull request that adds it; its presence in LocalFieldsRamificationPartII after the shared-folder rebase is not tested here (D01 and D02 cover the coordination).
- The `Scope:` line is written again from the previous report, the change adding no section, target or source; the external formal development it names was not reopened.

## Source issues

- none

## For the human reviewers

- none
