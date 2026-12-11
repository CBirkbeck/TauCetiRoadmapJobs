# Review of CMRankZeroConverse (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `fdb3467`, and this round reads the pull request's title and description against the folder's change (four lines of the README, which replace `gap:newform-central-analytic-interface` by citations of the new ModularForms §7.2). The description states that change correctly, in its count of gap declarations that become citations of new sections and in its table of new sections, and no sentence of it is contradicted by this folder at this head. Accepted with no finding and no small correction; two format notes on untouched text are carried over, none blocking. One fact is left for the human reviewers (the eleven gaps that stay declared).

## N01 — Untouched text: README locators give line numbers of the worker's text extractions

The README still carries 69 locators of the form “BT lines 245–249” or “Kato lines 4053–4071” (for example in §§3.1, 4.2 and 4.5), and References says that line numbers refer to source-service extractions. A reader holding the arXiv or Astérisque text cannot resolve them; the theorem, equation and printed page beside each one suffice. For a separate pull request.

## N02 — Untouched text: library line numbers in the supplier contracts

`### From Mathlib` and `### From Tau Ceti` give a line number after each declaration (`WeierstrassCurve.Δ` “at line 131”, `HeckeRing.GL2.Newform` “line 104”, and so on). The names and files alone would do.

## Previous findings

- The previous review (at `fdb3467`) raised no finding and no small correction.
- N01 — not repaired: 69 extraction-line locators remain; repeated above as a format note.
- N02 — not repaired: the library line numbers remain; repeated above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §3.1 route (cited by the description's change): removed Euler factor through ModularForms §7.2 | y²=x³−x (N=32, k=2), p=2 (bad), p=3 (good, a₃=0), s=1; general k at s=k/2 | p=2: P₂=1, L⁽²⁾=L. p=3: P₃(3⁻¹)=1+3·3⁻²=4/3, L⁽³⁾(1)=(4/3)L(1). Roots of P_p have absolute value p^(−(k−1)/2) ≠ p^(−k/2). | §7.2 gives L⁽ᵖ⁾=P_p·L on ℂ with the bad-prime factor; central nonvanishing is equivalent on both sides. No change. |
| §4.2 route and supplier contract: conjugation through ModularForms §7.2 | real s=h; k=2, h=1 | §7.2: L(f̄,s)=conj L(f,conj s); at real h, L(f̄,h)=conj L(f,h). README contract: L(f*,h)=conjugate L(f,h). | Same identity, every newform of weight k≥1 in the supplier, k≥2 used. No change. |

Statements the change does not touch stand as in the previous review, of `fdb3467`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | ModularForms §7.2 | yes, at this head (this pull request adds it) | yes: removed-factor identity on ℂ, bad primes included | unchanged since `fdb3467` |
| §4.2 | ModularForms §7.2 | yes | yes: conjugation identity | its consumer line names this roadmap |
| Layer 4 Dependencies; From ModularForms | ModularForms §7.2 | yes | yes: both identities | heading quoted in the contract matches |

- Folder: 0 lines changed since `fdb3467`; against `main`, 4 insertions and 4 deletions in the README, no heading, layer, id or Lean declaration removed or added (7 layers at the merge base and at the head).
- Cross-roadmap citations resolved: 1 (ModularForms §7.2, heading “Conjugation and one removed Euler factor on the continued L-function”). ModularForms and EllipticCurveModularity READMEs are unchanged since `fdb3467`; ArithmeticGaloisDuality changed outside §D7.8 and §§R02.4.3–R02.4.4, the sections this roadmap cites.
- Source locators checked against the text: none this round; no passage changed, so no seeded target falls in a changed passage.
- Library declarations opened at the pins: none this round; `Suggested.lean` is unchanged.
- Title and description: read in full as they stand at this head. For this folder they state that gap declarations of consumer roadmaps become citations of new sections (this folder's one declaration is among the 39 cited to new sections) and list “ModularForms | §7.2, §10E” among the new sections; the folder is named in the generated merge-order block. No sentence is contradicted by the folder, and no removed section, declaration or supplier is left unstated (none is removed). The pull-request-wide counts (78, 56, 28) were not recounted here.
- Gaps: 11 distinct slugs remain in the README, all on `main` already; `gap:newform-central-analytic-interface` has no occurrence.
- Elaboration: `lake env lean` on `Suggested.lean`: 7 `sorry` warnings, no error.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Automatic checks: all pass at this head. Every change outside the folder lies in the pull request's other roadmap folders.

Overlap check: read ModularIwasawaMainConjecturesPartII, RankOneConverse, RationalTwoTorsionTwoConverse, KatoEulerSystems (open) and RankZeroOneBSDPartII (main) as in the previous review; nothing changed in the folder, so nothing new is shared. The central newform identities have one owner, ModularForms §7.2. #4628 and #4629 conflict with this pull request in other folders only.

Source independence: changed passages only: 0 passages compared with 0 sources, no passage of the folder having changed; largest share BT; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 0–4 prove the rank-zero p-converse of Burungale–Tian (BT Theorems 1.1 and 3.1, 2025) through Kato's reciprocity law (Kato Theorem 12.5, 2004); Layers 5–6 are the twist nonvanishing statistics that use it with Bhargava–Klagsbrun–Lemke Oliver–Shnidman (BKLOS, 2019). Rests on the README and BT §§1, 3.

## Not verifiable

- Kato's displayed period formula in Theorem 12.5(1): the extraction is garbled at the formula, as the earlier reviews record; not reread this round.
- The supplier sections cited by untouched text were not reread this round; the citation resolver finds none missing.

## Source issues

- **Gap** in BT at proof of Theorem 1.1, arXiv v2 p. 6: the source identifies the dual Selmer group tensored with K with untwisted modular Bloch–Kato spaces without argument; it should give the Tate-module comparison with the central twist and λ-adic coefficients; affects the proof.

## For the human reviewers

- **Conditionality.** The headline theorems rest on eleven declared supplier gaps (`TauCetiRoadmap/CMRankZeroConverse/README.md`, Exact supplier contracts). The board's design plan still lists two more, which the README now cites as ModularForms §7.2 and EllipticCurveModularity R29.6.
- **Licence.** BT was read as the arXiv version (v2) and its locators are that version's; BKLOS was read from an author's page.
