# Review of BeilinsonFlach (pull request #4458 at 14ff4c5)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and its one small correction and one format note are both repaired by the two changed lines, which introduce no new problem. The locator in §2.2 now points into the proof of KLZ15 Theorem 4.5.7, where the formula for `F^(p)_(0,1,b)` stands with the sign the README gives, and the docstring of `Suggested.lean` now names the p-stabilized Eisenstein input that §2.1 defines. No small correction and no format note; the small-prime extensions and the merge-order position of AutomorphicCongruences remain for the human reviewers.

## Previous findings

The previous report had no finding (R); its small correction and format note are accounted for here.

- C01 — repaired: the docstring of `TauCetiRoadmap/BeilinsonFlach/Suggested.lean` reads "together with the independently constructed improved (p-stabilized Eisenstein) Rankin value and its depletion comparison", as §2.1 defines the value.
- N01 — repaired: §2.2 reads "the series is `F^(p)_(0,1,b)=−(1−φ)log g_(0,b/N)` (KLZ15, proof of Theorem 4.5.7)"; the identity is the last display of that proof.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 2.2 formula at the exceptional point `j=k=k′`, with its new locator | indices `(k−k′,k′−j+1)` at `j=k=k′`; sign | indices `(0,1)`; KLZ15 proof of Thm 4.5.7, case `k=0`: `α_rig=−F^(p)_(0,1,b)=(1−φ)log g_(0,b/N)`, hence `F^(p)_(0,1,b)=−(1−φ)log g_(0,b/N)` | README sign and locator agree with the source | none |
| Docstring of `Suggested.lean` against §2.1's improved value | (k,k′,j)=(2,1,1); (1,1,1) | `U_p` eigenvalue `p^(k−j)`: p (not a unit), 1; so "p-stabilized", not "ordinary", is right for every geometric j | docstring agrees with §§2.1–2.2 | none |

The rows for untouched statements stand as in the previous review, of `9121346`.

- Source locators checked against the text: 1 (KLZ15 Theorem 4.5.7 and its proof, KLZ15 lines 817–836); correct.
- Library declarations opened at the pin: none (the diff changes one docstring line; the file has no declaration).
- Cross-roadmap citations in the changed passages: none; the change adds, removes or renumbers no section, so citations of BeilinsonFlach sections by AutomorphicCongruences are unaffected.
- Dependency check: `depcheck: 45 roadmaps, 216 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `TauCetiRoadmap/BeilinsonFlach/Suggested.lean`: no error, no warning; one import and a docstring, so no declaration for the one-tactic probe or the signature comparison; no `set_option`, no sorried data.
- Automatic checks: one form check flagged the anchor before the LZ25 reference entry (set aside below); the others passed.
- Changes outside the folder against the base: only AutomorphicCongruences, EulerSystemsAndKolyvaginSystems and PadicFamilies, the pull request's own (the branch has merged main since the previous head). Title and description agree with this head: the description's last paragraph states the merge of main and the docstring and proof-locator corrections.
- No second copy: main has no BeilinsonFlach folder; no other open pull request changes this roadmap, and no id it cites is dropped.

Overlap check: read KatoEulerSystems, ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, AutomorphicCongruences as in the previous reviews; the changed lines add no object; nothing newly shared (the improved Rankin value has no other owner; the ordinary Λ-adic Eisenstein family stays with PadicFamilies §0.12, cited).

Source independence: changed passages only; 2 passages compared with 1 source (KLZ15), none shared beyond the formula; largest share KLZ17 as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: The headline targets are Theorems A and B and the Selmer bounds of Kings–Loeffler–Zerbes (2017), the regulator formula of Kings–Loeffler–Zerbes (2015) and the Coleman-family results of Loeffler–Zerbes (2016), building on Lei–Loeffler–Zerbes (2014); AutomorphicCongruences §§2.15–2.16, 2.20 consume them. Rests on the README and the sources read.

## Not verifiable

- MR04 (Mazur–Rubin, *Kolyvagin systems*): no legal copy was read; (H.4a) was read only as EulerSystemsAndKolyvaginSystems §1.12 states it.
- LZ25 in the journal numbering: read as arXiv:2501.11472v2, the version the README cites.
- The dyadic statements of §§3.1–3.2 and the normalisation of `L_p^imp` against KLZ17 Theorem 2.7.4 have no source to check against; only their consistency with the cited statements was checked (previous review; untouched here).

Automatic checks set aside as false positives: the HTML anchor placed before the LZ25 reference entry is the target of the README's in-page links to that entry, not leftover process text.

## Source issues

- none

## For the human reviewers

- Scope: the family and reciprocity targets at `p=2` and `p=3` (§§3.1–3.2, 4.1–4.2, 5.1) and the Selmer theorems at `p=3` (§§6.1–6.4) are stated beyond KLZ15/KLZ17, which assume `p≥5` from §7.2 on; no refereed source states them.
- Merge order: AutomorphicCongruences stands before BeilinsonFlach in the candidate order, while at this head its §§2.15–2.16 and 2.20 consume BeilinsonFlach; that edge belongs to the review of AutomorphicCongruences.
- Not tested: MR04 was not read (no legal copy found); nothing in this folder states a result on its authority alone.
