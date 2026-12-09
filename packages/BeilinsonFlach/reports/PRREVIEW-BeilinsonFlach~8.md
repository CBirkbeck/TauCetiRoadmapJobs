# Review of BeilinsonFlach (pull request #4458 at 4cdc0a8)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding, no small correction and no format note, and the one commit since then (in PadicFamilies §§0.18, 4.2, 4.6 and its references) leaves every BeilinsonFlach citation of those sections valid. The pull request's title and description were read against this head and agree with it, including the new paragraph on Ghate–Kumar and Kumar and on the odd-prime and dyadic parts of PadicFamilies §4.6. No small correction and no format note; the small-prime extensions and the merge-order position of AutomorphicCongruences remain for the human reviewers.

## Previous findings

The previous report had no finding (R), no small correction and no format note; there is nothing to carry.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Conventions and §4.1 at `p=2`, citing PadicFamilies §0.18 (full `ℤ₂ˣ` action, parity `ψ(−1)ε₂(−1)=(−1)^k`) | `−1 mod 4`; `η(z)³η(7z)³` (k=3, `χ₋₇`, `ε₂=1`); 15a1; 11a1 | `−1≡3`, so `−1∉1+4ℤ₂`, index 2; `χ₋₇(−1)·1=−1=(−1)³`; `a₂=−1` unit; `a₂=−2` nonunit | §0.18 supplies what §4.1 cites; its Checks are consistent | none |
| §5.1 at `p=2` and `p=3`, citing PadicFamilies §4.6 | `M=ℤ_p` trivial; where §4.6 covers each prime | `D(M)=ℤ_p`, `φ=1`, kernel `H⁰=ℤ_p`, pole allowed; §4.6: odd `p` (KLZ17 Thm 8.2.3 for `p≥5`, same argument at 3), separate dyadic comparison | the cited dyadic regulator comparison exists in §4.6; `p=3` covered | none |

The rows for untouched statements stand as in the previous review, of `14ff4c5`.

- Source locators checked against the text: none; the folder's diff is empty, so no sampled target falls in a changed passage. The new PadicFamilies sources (Ghate–Kumar, Kumar) belong to that folder's review and were not read here.
- Library declarations opened at the pin: none (`Suggested.lean` has one import and a docstring, no declaration; nothing for the one-tactic probe or the signature comparison).
- Cross-roadmap citations resolved at this head: PadicFamilies §§0.17, 0.18, 4.1, 4.2, 4.6, 4.9 (headings present; §4.6 has the dyadic regulator comparison §5.1 cites); EulerSystemsAndKolyvaginSystems §§8.40, 8.41, 1.12; AutomorphicCongruences §§2.15, 2.16, 2.20. All present.
- Dependency check: `depcheck: 36 roadmaps, 180 edges, 0 problem(s)`; no upward or cyclic edge; BeilinsonFlach is last in the candidate order, after all its suppliers.
- Elaboration of `TauCetiRoadmap/BeilinsonFlach/Suggested.lean`: no error, no warning; no `set_option`, no sorried data.
- Automatic checks: one form check flagged the anchor before the LZ25 reference entry (set aside below); the bare `import Mathlib` is a note only; the others passed.
- Changes outside the folder against the base: `TauCetiRoadmap/AutomorphicCongruences/README.md`, `TauCetiRoadmap/EulerSystemsAndKolyvaginSystems/README.md`, `TauCetiRoadmap/PadicFamilies/README.md`, `TauCetiRoadmap/PadicFamilies/Suggested.lean` (a docstring line), all the pull request's own; nothing else.
- Title and description against this head: adds the roadmap (816 lines, 41 headings, no Lean declaration) and revises three roadmaps, as stated; merge base `e13c39f` as stated; the sections it names (PadicFamilies §§0.17–0.18, 4.1–4.2, 4.6; EulerSystemsAndKolyvaginSystems §§4.10, 8.40–8.41; AutomorphicCongruences §§2.15–2.16, 2.20) and the theorem numbers it gives (KLZ15 6.5.7–6.5.9; KLZ17 3.3.4, 10.2.2, 11.7.4) are as in the head; no sentence contradicted. No second copy: main has no BeilinsonFlach folder.

Overlap check: read KatoEulerSystems, ModularIwasawaMainConjecturesPartII, AutomorphicCongruences as in the previous reviews; the folder is unchanged and adds no object; nothing newly shared (dyadic ordinary control and its regulator comparison are owned by PadicFamilies §§0.18, 4.6 and cited here, not restated).

Source independence: changed passages only; the folder's diff is empty, so 0 passages compared; largest share KLZ17 as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: The headline targets are Theorems A and B and the Selmer bounds of Kings–Loeffler–Zerbes (2017), the regulator formula of Kings–Loeffler–Zerbes (2015) and the Coleman-family results of Loeffler–Zerbes (2016), building on Lei–Loeffler–Zerbes (2014); AutomorphicCongruences §§2.15–2.16, 2.20 consume them. Rests on the README and the sources read.

## Not verifiable

- MR04 (Mazur–Rubin, *Kolyvagin systems*): no legal copy was read; (H.4a) was read only as EulerSystemsAndKolyvaginSystems §1.12 states it.
- LZ25 in the journal numbering: read as arXiv:2501.11472v2, the version the README cites.
- The dyadic statements of §§3.1–3.2 and the normalisation of `L_p^imp` against KLZ17 Theorem 2.7.4 have no source to check against; only their consistency with the cited statements was checked (earlier review; untouched here).
- The description's statements about its own validation runs (topic validation of 978 roadmaps, the symbolic check of the `Qℓ/Pℓ` identity) were not reproduced.

Automatic checks set aside as false positives: the HTML anchor placed before the LZ25 reference entry is the target of the README's in-page links to that entry, not leftover process text.

## Source issues

- none

## For the human reviewers

- Scope: the family and reciprocity targets at `p=2` and `p=3` (§§3.1–3.2, 4.1–4.2, 5.1) and the Selmer theorems at `p=3` (§§6.1–6.4) are stated beyond KLZ15/KLZ17, which assume `p≥5` from §7.2 on; no refereed source states them.
- Merge order: AutomorphicCongruences stands before BeilinsonFlach in the candidate order, while at this head its §§2.15–2.16 and 2.20 consume BeilinsonFlach; that edge belongs to the review of AutomorphicCongruences.
- Not tested: MR04 was not read (no legal copy found); nothing in this folder states a result on its authority alone.
