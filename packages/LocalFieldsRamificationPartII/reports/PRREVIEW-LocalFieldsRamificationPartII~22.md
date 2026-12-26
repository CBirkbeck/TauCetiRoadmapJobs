# Review of LocalFieldsRamificationPartII (pull request #9170 at 3420867)
**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `9d95657`, and a check of the pull request's title and description against this head. The two small corrections of the previous review are repaired: the Dependencies of Layer 5 now record what §5.7 needs, and the References entry for Kuhlmann–Kuhlmann–Vişan 2016 carries definition (8) and Corollary 2.2. No statement changed, and the title and description agree with the head. Accepted; three small corrections and no format note, none blocking, and nothing for a human to decide.

## C01 — The eight fingerprint changes the description announces are classified in no record file

The description says that the new Dependencies sentence and the two added locators "change the fingerprints of Layer 5, of its sections §§5.1–5.6 and of that entry, and what they require is unchanged". That is right, but the pull request has no file under `goals/fingerprint-changes/`, so the eight units (`Layer5`, `5.1`–`5.6`, `kkv16`) are unclassified and the goals workflow fails while they are.

I read each unit at the merge base and at this head. The sentence added to the Dependencies names only what the new §5.7 needs and asks nothing more of §§5.1–5.6; the References entry gains two locators of a paper it already lists. All eight are `editorial`. The repair is a record file with those eight entries: `tauceti-roadmap fingerprints --pr 9170 --kinds FILE`.

## C02 — Two other open pull requests also add a §5.7 to this README

#8690 (ValuationsOfOrderedFields) and #9181 (ResolutionInPositiveCharacteristicPartII) each add a §5.7 at the end of Layer 5. The second to merge renumbers its addition and its citations. The description states this and the order in this folder (#8690, then this pull request, then #9181), so nothing is asked beyond the renumbering at the rebase: if #8690 merges first, the section added here takes the next free id, and the Dependencies sentence added at this head, the consumer entry, the two "Used in §5.7" contract entries and the citations in ResolutionInPositiveCharacteristicPartIII follow it.

## C03 — Untouched text: README, §2.1, §§3.4–3.5 and the supplier contracts keep three supplier gaps inherited from main

These are `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent`, under "What SchemeAndStackFoundations must provide" (EGA IV 17.7.5(iv) and 17.7.7), and `gap:char-p-galois-h2-vanishing`, under "What ProfiniteCohomology must provide". Both suppliers are on main. In a separate pull request, the repair would state each as a new section at the end of SchemeAndStackFoundations Layer 1 and of ProfiniteCohomology Layer 9 and cite it, or state it in this roadmap. This does not block, and this pull request leaves that text alone.

## Previous findings

- C01 — repaired: "§5.7 needs §§5.1 and 5.3, ClassicalAdicEtaleCohomology §5.3 (for clause (e) at weight `1`), Mathlib `Valuation.IsTrivialOn`, `Valuation.map`, `Valuation.extendToLocalization`, …, and Tau Ceti `Valuation.gauss`, …" (line 1472).
- C02 — repaired: the `kkv16` entry now ends "Lemma 2.1, p. 6; inequality (12), p. 8. Definition (8), p. 6; Corollary 2.2, p. 7." (line 2018).
- C03 — not repaired, and not repairable before a merge: a fact about the open pull requests, stated in the description; written again as C02.
- C04 — not repaired: untouched text, for a separate pull request; written again as C03.

The previous report had no finding (R).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.7(e), value group of the extension of `u_r` is `⟨Γ_u, r⟩` (cited by the new Dependencies sentence) | `u` trivial on `k`, `r = γ < 1`; `u` `p`-adic on `ℚ_p`, `r = \|p\|^{1/2}` in a larger group; `r = 1` | `γ^ℤ` = `⟨{1}, γ⟩`; values `\|p\|^i·r^j`, group `⟨\|p\|^{1/2}⟩ ⊋ \|p\|^ℤ`; `Γ_u` on both sides | holds | none |
| Dependencies sentence against the Needs line of §5.7 | item by item | Needs: §5.1, §5.3, CAEC §5.3, 9 Mathlib names, 4 Tau Ceti names; sentence: the same sections, 6 Mathlib and 4 Tau Ceti names; the other 3 Mathlib names stand in the paragraph's first sentence | agree | none |
| `kkv16` entry: definition (8), p. 6; Corollary 2.2, p. 7 | read at kkv16 lines 230 and 311–314, pages headed 6 and 7 | (8) is `min_i(vd_i + \|i\|δ)` on the page headed 6; Corollary 2.2, weight in any ordered group containing `vK`, on the page headed 7 | locators right | none |

The rows for the untouched statements stand as in the previous review, of `9d95657`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 (and the Layer 5 Dependencies sentence for it) | ClassicalAdicEtaleCohomology §5.3 | yes, on main at `047e82e`: "5.3 Amplitude, tame quotients and Gauss extensions" | yes: the Gauss valuation of `K(T)` for a valuation ring, with multiplicativity, value group and residue field | used for weight `1` only, as the sentence says |

- Source locators checked against the text: 2 (kkv16 definition (8) and Corollary 2.2, with the printed page heads 6 and 7). The seeded sample lies outside the changed passages.
- Library declarations opened at the pins: 8. Tau Ceti `Valuation.gauss`, `Polynomial.gaussValuation_mul`, `Polynomial.gaussValuation_comp_C_mul_X`, `Valuation.supp_gauss` (`TauCeti/RingTheory/Polynomial/Gauss/Valuation/Basic.lean`); Mathlib `Valuation.extendToLocalization`, `MonoidWithZeroHom.valueGroup`, `Valuation.map`, `Valuation.IsTrivialOn`. All exist under the names the sentence gives.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §5.3 on main; ResolutionInPositiveCharacteristicPartIII's citations of §5.7 at this head (its §§1.2, 3.5, 3.6 and 4.1, as the consumer entry says).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 169 roadmaps, 953 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f4e66f83ce6e`.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings only; the file is unchanged since `9d95657`.
- The pull request's text: the title and every sentence of the description about this folder were read against the change from the merge base (115 insertions, 1 deletion; no heading removed; one declaration added) and hold; no change outside the four folders the pull request names.
- Fingerprints: 8 transitions, all unclassified, all read as editorial (C01). The added lines hold no gap, no HTML and no hidden characters.
- Filed text: none found.

Overlap check: read DefectOfValuedFields (main and the heads of #9143, #9165, #9181), RamificationOfCompleteDiscretelyValuedFields and AdicCoefficientsAndComparisonsPartII; the Gauss valuation of weight 1 is owned by ClassicalAdicEtaleCohomology §5.3, the weighted Gauss valuation of `K[X]` by Tau Ceti (`Valuation.gauss`), and the graded ring of a valuation by §5.7 here; the change of this round adds no object.

Source independence: changed passages only; 2 passages compared with 1 source (the Dependencies sentence and the References entry against kkv16 at definition (8) and Corollary 2.2), none shared: both are lists of names and locators. The largest share is temkin17, as in the previous review. The arrangement was not compared: no layer was added, removed or reordered.

Research link: the roadmap's tameness theorem and separable export are the inputs of Temkin's tame distillation (Temkin 2017, Theorem 2.6.6 and §3). §5.7(e) is Kuhlmann–Kuhlmann–Vişan 2016, Corollary 2.2, and §5.7 serves the refinement steps of ResolutionInPositiveCharacteristicPartIII. This rests on the README and on temkin17 and kkv16 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Ann. of Math. 186 (2017), read on the cached print; §5.7(e) is Kuhlmann–Kuhlmann–Vişan, J. Algebra 464 (2016), Cor. 2.2 (Crossref); (a)–(d) are the classical graded algebra of a valuation. No cited author matches the pull request's author.

## Not verifiable

- The page numbers of the Journal of Algebra print of kkv16: the text read is the authors' preprint, whose pagination the References entry says it uses.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
