# Review of CMRankZeroConverse (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `7d85c93`. The three changed lines replace the declared gap for the newform conjugation and removed-Euler-factor identities by a citation of ModularForms §7.2, which this pull request adds; §7.2 states both identities for every newform of weight k≥1 with the factor 1−aₚX at primes dividing the level, so the routes of §3.1 and §4.2 close as written. Checked: the two routes against §7.2, Kato Theorem 12.5(1) and BT Theorems 1.1 and 3.1, the pinned libraries, the elaboration and the dependency check. Accepted with no finding; one small correction in affected text and two format notes on untouched text, none blocking. One fact is left for the human reviewers (the twelve gaps that stay declared).

## C01 — Layer 4's Dependencies still names “the central newform analytic contract”, which no longer exists under that name

A reader looking for the provider of the newform identities used in §4.2 finds no heading and no gap of that name. Layer 4's Dependencies paragraph (line 334) ends “the central newform analytic contract supplies the newform identities”; the phrase described the gap this change removes everywhere else (no occurrence of its slug remains in the README). The provider is now ModularForms §7.2, as Layer 3's Dependencies paragraph (line 274) already says. Would “ModularForms §7.2 supplies the newform conjugation and removed-factor identities” serve?

## N01 — Untouched text: README locators give line numbers of the worker's text extractions

The README carries 69 locators of the form “BT lines 245–249” or “Kato lines 4053–4071” (on 45 lines, for example in §§3.1, 4.2 and 4.5), and References (line 678) says that line numbers refer to source-service extractions. A reader holding the arXiv or Astérisque text cannot resolve them; the theorem, equation and printed page beside each one suffice. For a separate pull request.

## N02 — Untouched text: library line numbers in the supplier contracts have drifted at the pins

In `### From Mathlib` and `### From Tau Ceti` (lines 558–570) several declarations carry line numbers that no longer match the pins: `HeckeRing.GL2.Newform.L_eulerProduct` is cited at line 217 of `EulerProduct.lean` and stands at 244; `CuspForm.conj` at 309, stands at 281; `ModularForm.L` at 134, stands at 151. The names and files are right, and those alone would do.

## Previous findings

- The previous review (at `dbb3079`) raised no finding. The folder is unchanged since that head; its small correction C01 and format notes N01 and N02 are not taken up and are repeated above (none blocks).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Contract, first half: L(f*,h)=conj L(f,h) (ModularForms §7.2, first bullet) | real h; nonreal s; Δ at h=6 | Termwise conj(aₙ)n^(−h)=conj(aₙn^(−h)) for real h; for nonreal s need conj s, as §7.2 writes. Δ: f*=Δ, value real. | Holds at central h=k/2, the only point used. No change. |
| Contract, second half: L⁽ᵖ⁾(f*,s)=P_p(f*,p⁻ˢ)L(f*,s), bad factor at p∣N | 11a at p=11, s=1; p²∣N (27a, p=3); Δ, p=2, s=6 | 11a: a₁₁=1, factor 1−1/11=10/11 (quadratic form would give 1). 27a: a₃=0, P₃=1. Δ: 1+24/64+2048/4096=1.875. | §7.2's P_p with χ(p)=0 at p∣N is the linear factor. No change. |
| §3.1 route (changed Needs): nonfinite localization ⇒ L(f,h)≠0 | k=2,4,6, r=h | Kato exponent k−r−1=h−1: 0,1,2; sign (−1)^(h−1): +,−,+. P_p value 0 forces L⁽ᵖ⁾=0, contradicting the hypothesis: no division. | L⁽ᵖ⁾(f*,h)≠0 ⇒ L(f*,h)≠0 ⇒ L(f,h)≠0 by §7.2's two bullets. No change. |
| §4.2 route (changed Needs; seeded): corank 0 over K ⇒ L(A/K,1)≠0 | K=ℚ(i), y²=x³−x; one factor zero | L(A/K,s)=L(f,s)L(f̄,s); at s=1 the two are conjugate, so ab=|a|²≠0 iff a≠0; a=0 gives 0. | §7.2 at k=2, h=1 serves both theta forms; BT Theorem 1.1 agrees. No change. |
| §3.3 (consumer of §3.1) | BT Theorem 3.1 and proof | BT lines 240–249: basis z, loc_p(z) not finite, then Kato 12.5(1) gives order 0 at k/2. | Statement and locator agree. No change. |
| §4.5 (seeded; consumer of §4.2) | r=0, 1 | BT lines 260–261: corank and order over K are twice those over ℚ; 2r=0 ⇒ r=0; r=1 gives 2. | Agrees. No change. |
| C01: Layer 4 Dependencies, line 334 | search for the named contract | 12 distinct gap slugs remain; 0 occurrences of `newform-central-analytic-interface`; no heading with the quoted phrase. | Small correction C01. |

- Source locators checked against the text: 5. Kato Theorem 12.5(1), printed pp. 221–222 (Kato lines 4052–4071; page head 222 at line 4076); BT Theorem 1.1, p. 1 (BT lines 39–43); BT proof of Theorem 3.1 (BT lines 240–250); BT proof of Theorem 1.1 and the doubling (BT lines 253–261).
- Library declarations opened at the pins: 7. `HeckeRing.GL2.Newform.conj`, `HeckeRing.GL2.Newform.qExpansion_conj` (`Newforms/Conjugate.lean`); `HeckeRing.GL2.Newform.L_eulerProduct`, `L_eulerProduct_hasProd` (`LFunction/EulerProduct.lean`); `CuspForm.conj` (`ModularForms/Conjugate.lean`); `HeckeRing.GL2.Newform.analyticRank_eq_zero_iff`; Mathlib `ModularForm.L`. The pinned Tau Ceti has no theorem conjugating the L-function or removing one Euler factor, so §7.2 duplicates nothing.
- Cross-roadmap citations resolved: 2. ModularForms §7.2 at this head (in Layer 7; its consumer line names this roadmap); Layer 3's Dependencies pointer to ModularForms. The citation resolver lists nothing missing.
- Record: 7 layers at the merge base and at the head; no heading, id, item or Lean declaration removed or changed; `Suggested.lean` identical to the merge base.
- Elaboration: `lake env lean` on `Suggested.lean`: 7 `sorry` warnings, nothing else.
- Dependency check: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. ModularForms is on `main`.
- Automatic checks: all pass at this head. Other open pull requests: #4628 and #4629 each change two other lines of this README (266 and 480) and merge with this head without conflict in this folder; the description states the rebase order for the folders where they do conflict.
- Title and description: the row “ModularForms | §7.2, §10E”, “47 gap declarations become ordinary citations” and “Every cited roadmap is on `main`” agree with this folder's change; no supplier is added or dropped here.

Downstream use: §3.1, L(f,h)≠0 from nonfinite p-localization, 5 clauses: newform f → Tau Ceti `HeckeRing.GL2.Newform`; L(f,h) → Mathlib `ModularForm.L`; f* → `HeckeRing.GL2.Newform.conj`; period formula for L⁽ᵖ⁾(f*,h) → KatoEulerSystems §5.3 and gap:all-coefficient-places-zeta; L⁽ᵖ⁾(f*,h)≠0 ⇒ L(f,h)≠0 → ModularForms §7.2.

Overlap check: read ModularIwasawaMainConjecturesPartII, RankOneConverse, RationalTwoTorsionTwoConverse, KatoEulerSystems (open) and RankZeroOneBSDPartII (main) for the changed object; the newform L-function conjugation and removed Euler factor have one owner, ModularForms §7.2; nothing else is shared by the change.

Source independence: changed passages only: 3 passages compared with 2 sources (BT and Kato at the locators of §§3.1 and 4.2), none shared, the changed lines being roadmap citations; largest share BT; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 0–4 prove the rank-zero p-converse of Burungale–Tian (BT Theorems 1.1 and 3.1, 2025) through Kato's reciprocity law (Kato Theorem 12.5, 2004); Layers 5–6 are the twist nonvanishing statistics that use it with Bhargava–Klagsbrun–Lemke Oliver–Shnidman (BKLOS, 2019). Rests on the README and BT §§1, 3.

## Not verifiable

- Kato's displayed period formula in Theorem 12.5(1): the extraction is garbled at the formula (Kato line 4068), so that its L-value is that of f* without the factor at p was read from the surrounding text and from Kato line 5105, not from the display itself.
- The supplier sections cited by untouched text were not reread this round; the citation resolver finds none missing.

## Source issues

- **Gap** in BT at proof of Theorem 1.1, arXiv v2 p. 6: the source identifies the dual Selmer group tensored with K with untwisted modular Bloch–Kato spaces without argument; it should give the Tate-module comparison with the central twist and λ-adic coefficients; affects the proof.

## For the human reviewers

- **Conditionality.** The headline theorems still rest on twelve declared supplier gaps (`TauCetiRoadmap/CMRankZeroConverse/README.md`, Exact supplier contracts). The thirteenth is now a citation of ModularForms §7.2, added by this same pull request; the board's design plan still lists it as a gap.
- **Licence.** BT was read as the arXiv version (v2) and its locators are that version's; BKLOS was read from an author's page.
