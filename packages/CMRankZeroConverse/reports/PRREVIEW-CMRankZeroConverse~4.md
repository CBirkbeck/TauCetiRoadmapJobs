# Review of CMRankZeroConverse (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `7d85c93`. All three lines replace the declared gap for the newform conjugation and removed-Euler-factor identities with a citation of ModularForms §7.2, which this pull request adds. That section states both identities for every newform of weight k≥1, including the bad-prime factor 1−aₚX, so the routes of §3.1 and §4.2 close as written. The review checked the routes of §3.1 and §4.2 against §7.2, against Kato Theorem 12.5(1) and against BT Theorems 1.1, 2.6 and 3.1, and against the pinned Tau Ceti. It reran the build and the dependency check. Accepted with no findings: one small correction in affected text and two format notes about untouched text, none blocking. The human reviewers have a fact to note: the remaining twelve declared gaps.

## C01 — Layer 4's Dependencies still names “the central newform analytic contract”, which no longer exists under that name

The roadmap no longer has a contract by that name, so a reader looking for the provider of the newform identities in §4.2 finds no heading or gap with that name. Layer 4's Dependencies paragraph, line 334, ends with “the central newform analytic contract supplies the newform identities”. That phrase described the gap `newform-central-analytic-interface`, which this change removes everywhere else (no occurrence remains in the README). The provider is now ModularForms §7.2, and Layer 3's Dependencies paragraph, line 274, already says so (“ModularForms supplies the central conjugation and removed-factor identities”). Would “ModularForms §7.2 supplies the newform conjugation and removed-factor identities” serve?

## N01 — Untouched text: README locators give line numbers of the worker's text extractions

The README gives 69 locators of the form “BT lines 245–249” or “Kato lines 4053–4071” (on 45 lines, for example in §§3.1, 4.1 and 4.5). The References section adds that “line numbers refer to their source-service extractions” (line 678). A reader holding the arXiv or Astérisque text cannot resolve them. The theorem, equation and printed page beside each one already suffice, so these could be dropped in a separate pull request.

## N02 — Untouched text: the library line numbers in the supplier contracts have drifted at the pins

In `### From Mathlib` (line 558) and `### From Tau Ceti` (line 570), several declarations are given with line numbers that no longer match the pins. Examples: `HeckeRing.GL2.Newform.L_eulerProduct` is cited at line 217 of `EulerProduct.lean` but is declared at 244. `CuspForm.conj` is cited at line 309 but is at 281. `ModularForm.L` and `CuspForm.differentiable_L` are cited at lines 134 and 190 but are at 151 and 236. `LSeries.tendsto_atTop` is cited at 124 but is at 128. Each name and file is right, so the name and file alone would do.

## Previous findings

- None. The review of `121e457` raised no finding, and its text is unchanged here apart from the three lines reviewed above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Contract: L(f*,h)=conj L(f,h) (ModularForms §7.2, first bullet) | Δ, k=12, h=6; a newform with nonreal a₂ | Δ real coefficients so f*=Δ, L(Δ,6) real. At real h: conj(a₂)2^(−h)=conj(a₂2^(−h)); off axis 2^(−s)≠2^(−conj s). | Holds at real h, the only point used; §7.2 states it via conj s. No change. |
| Contract: L^(p)(f*,s)=P_p(f*,p^(−s))L(f*,s) on ℂ, bad factor at p∣N | 11a p=11 and p=2 at s=1; Δ p=2 at s=6; 27a p=3 | 1−1/11=10/11 (good-prime polynomial would give 1−1/11+11/121=1); 11a p=2: 1+1+2/4=2.5; Δ: 1+24/64+2048/4096=1.875; 27a: a₃=0, P₃=1. | §7.2 uses 1−aₚX at p∣N and χ(p)=0; matches the pin's `dirichletLift`. No change. |
| §3.1 route: nonfinite localization ⇒ L(f,h)≠0 (affected Needs) | k=2,4,6 with r=h | Kato exponent k−r−1=h−1: 0,1,2; sign (−1)^(h−1): +,−,+. P_p(p^(−h))=0 forces L^(p)=0, so it contradicts the hypothesis; no division. | Chain L^(p)(f*,h)≠0 ⇒ L(f*,h)≠0 ⇒ L(f,h)≠0 closes with §7.2. No change. |
| §4.2 route: corank zero over K ⇒ L(A/K,1)≠0 (affected Needs) | K=ℚ(i), A: y²=x³−x | Theta forms coincide with the 32a form, L(A/K,s)=L(32a,s)²; orders 0+0=0; nonzero a,b give ab≠0, a=0 gives 0. | §7.2 at k=2, h=1 applies to each theta form. No change. |
| §3.3 (seeded; consumer of §3.1) | BT Theorems 2.6, 3.1; p=2, K=ℚ(√−2) | BT lines 208–227, printed p. 5; proof lines 240–250, p. 6. ζ₈+ζ₈³=i√2, square −2. | Locator and statement agree (even weight, any p, λ∣p). No change. |
| §4.5 (seeded; consumer of §4.2) | BT Theorem 1.1, doubling at r=0,1 | BT lines 39–42 p. 1; lines 260–261 p. 6. 2r=0 ⇒ r=0 in ℕ; r=1 gives corank 2 over K. | Locator and statement agree. No change. |
| C01: Layer 4 Dependencies, line 334 | Search for the named contract | 12 gap slugs remain (41 tokens), 0 of `newform-central-analytic-interface`; no heading names a “central newform analytic contract”. | Small correction C01. |

- Source locators checked against the text, 6: Kato Theorem 12.5(1), printed pp. 221–222 (Kato lines 4052–4071; page feet 220 at line 4000 and 222 at line 4076). BT Theorem 1.1, p. 1 (lines 39–43). BT Theorems 2.6 and 3.1, p. 5 (lines 208–227). BT proof of Theorem 3.1, p. 6 (lines 240–250). BT proof of Theorem 1.1 and doubling, p. 6 (lines 253–261). Kato's L_{p} is the L-function without its Euler factor at p (line 4068), the L^(p) of §7.2.
- Library declarations opened at the pins: 9. `HeckeRing.GL2.Newform.conj` and `qExpansion_conj` (`Newforms/Conjugate.lean`), `L_eulerProduct_tprod`, `L_eulerProduct` and `L_eulerProduct_hasProd` (`LFunction/EulerProduct.lean`), `CuspForm.conj` (`ModularForms/Conjugate.lean`), Mathlib `ModularForm.L`, `CuspForm.differentiable_L` and `LSeries.tendsto_atTop`. The pinned Tau Ceti has no L-function conjugation or removed-factor theorem, so §7.2 duplicates nothing.
- Cross-roadmap citations resolved, 2: ModularForms §7.2 at this head (heading in Layer 7; its Downstream consumers names this roadmap), and Layer 3's Dependencies pointer to ModularForms. On `main`, KatoEulerSystems mentions the conjugate L-value only in a remark, not as a target.
- Record: 7 layers at the merge base and at the head; no heading, id, item or Lean declaration removed or changed; `Suggested.lean` is unchanged since the merge base.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. ModularForms is on `main`.
- Automatic checks rerun: every check passes except the list of files outside the folder (44 files, all in roadmap folders of this pull request; the diff outside those folders is empty). The board's design plan still lists `newform-central-analytic-interface` among its gaps.
- Title and description: the table row “ModularForms | §7.2, §10E”, “47 gap declarations become ordinary citations” and “Every cited roadmap is on `main`” agree with this folder's change; no supplier is added or dropped here (ModularForms was already a supplier).

Downstream use: §3.1, L(f,h)≠0 from nonfinite p-localization, 5 clauses: newform f → Tau Ceti `HeckeRing.GL2.Newform`; L(f,h) → Mathlib `ModularForm.L`; f* → `HeckeRing.GL2.Newform.conj`; period formula for L^(p)(f*,h) → KatoEulerSystems §5.3 and gap:all-coefficient-places-zeta; L^(p)(f*,h)≠0 ⇒ L(f*,h)≠0 ⇒ L(f,h)≠0 → ModularForms §7.2.

Overlap check: read ModularIwasawaMainConjecturesPartII, RankOneConverse, RationalTwoTorsionTwoConverse, KatoEulerSystems (open) and RankZeroOneBSDPartII (main), and searched every roadmap on `main` for the conjugation and removed-factor identities. The changed object (newform L-function conjugation and one removed Euler factor) has one owner, ModularForms §7.2. Nothing else is shared by the change.

Source independence: changed passages only: 3 passages compared with 2 sources (BT, Kato at the locators of §§3.1 and 4.2), none shared, since the changed lines cite only roadmap sections; largest share BT, about 30 of 58 locators; the layers are unchanged, so the contents were not compared again.

Research link: Layers 0–4 prove Burungale–Tian's rank-zero p-converse (BT, Theorems 1.1 and 3.1, 2025) through Kato's explicit reciprocity law and main conjecture (Kato, Theorem 12.5, 2004). Layers 5–6 give the twist nonvanishing statistics that use it with Smith's and Bhargava–Klagsbrun–Lemke Oliver–Shnidman's Selmer distributions (BKLOS 2019). Rests on the README and on BT §§1, 3.

## Not verifiable

- The sections of the other suppliers cited by untouched text were not reread this round; the citation resolver finds none missing at `main` or at the open heads.

Automatic checks set aside as false positives: the check of files outside the folder listed 44 files, all in roadmap folders that belong to this pull request, with nothing changed outside them.

## Source issues

- **Error** in BT at proof of Theorem 1.1, arXiv v2 p. 6: the source identifies the Pontryagin dual Selmer group tensored with the CM field with untwisted modular Bloch–Kato Selmer spaces; it should be a rational Tate-module comparison with central twists (1) and p-adic coefficients; affects the proof.

## For the human reviewers

- **Conditionality.** The headline theorems still rest on twelve declared supplier gaps (README, `## Exact supplier contracts`). The thirteenth, the newform analytic interface, is now cited as ModularForms §7.2, which this same pull request adds. The board's design plan still lists it as a gap.
- **Licence.** As before: BT was read as arXiv:2506.03465v2 and its locators are those of that version, not the Annals publication. BKLOS was read from an author's page (author-page class), with that version's pagination.
