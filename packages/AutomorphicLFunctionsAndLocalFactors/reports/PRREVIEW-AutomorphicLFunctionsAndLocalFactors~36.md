# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 3ada124)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `2cecffc` (0 lines), so this round read the pull request's title and description against this head. Every sentence of the description about this roadmap agrees with the head, and the three small corrections of the previous round are all applied in it. No finding, no small correction, and one format note that asks for nothing. One point stays with the human reviewers: Rudnick–Sarnak 1996 could not be read.

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)` (read at its head). The second to merge renumbers its addition and its citations. The description already states this order (#3027 is rebased on this pull request and its unit takes a free number), so nothing is asked here.

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 and the reference list cite the published Duke article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried from the previous round.)

## Previous findings

The previous report (of `2cecffc`) had no finding; its three small corrections, all on the description, are accounted for here.

- C01 (sources of AL.3.3.9 and AL.3.3.10 missing from the note on sources) — repaired: "§AL.3.3.9 cites Zelevinsky (1980), 1.11, 9.1 and §9.3, and … Tadić (arXiv:1601.07602v1), Corollary 6.1 and Proposition 6.2; §AL.3.3.10 cites Jacquet–Piatetski-Shapiro–Shalika, Theorem 3.1 … as stated in Cogdell's Fields lectures, Proposition 6.6".
- C02 (Summary and Conventions edit unstated) — repaired: "in AutomorphicLFunctionsAndLocalFactors, the exception of the new §§AL.3.3.9 and AL.3.3.11, stated in characteristic zero, to what the Summary and the Conventions say of every local field".
- C03 (no order against #3027 for this README) — repaired: "#3027 is rebased on this pull request before either merges: its local converse theorem then takes a number this README does not use"; a further bullet covers #4186, #4189, #4349, #4355, #4396, #4628 and #4629.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.8.3, `vol_(dg^d)(GL_n(O))=∏_(j=1)^n(1−q^(−j))` when `ν(ψ)=0` (cited by the description's note on sources) | `n=1`; `n=2`, `q=2` | `n=1`: `(q−1)/q=1−q^(−1)`. `n=2,q=2`: `#GL₂(𝔽₂)·2^(−4)=6/16=3/8`; `(1/2)(3/4)=3/8` | holds | none |
| AL.3.8.3, Leslie's real measure is `Γ_ℝ(1)⋯Γ_ℝ(n)·dg^d`, different from `dg^d` for `n≥2` | `n=1`, `n=2` | `Γ_ℝ(1)=π^(−1/2)Γ(1/2)=1`; `Γ_ℝ(2)=π^(−1)Γ(1)=1/π≠1` | holds | none |
| Description, "55 new units in 12 supplier roadmaps" | the table of new units, counted | 3+3+13+10+1+2+8+7+2+4+1+1 = 55 over 12 rows; this roadmap's 10 are the 10 headings the head adds | agrees | none |
| Description, "README files (37) and four Lean files" | the change against the base, counted | 37 `README.md`, 4 `Suggested.lean`, none in this folder; 37 folders touched, all under `TauCetiRoadmap/` | agrees | none |

The rows for the statements of the folder, none of which changed, stand as in the previous review, of `2cecffc`.

- The folder: 0 lines changed since `2cecffc`; against the merge base 258 insertions and 8 changed lines in the README, 0 headings removed, 10 added, no Lean declaration changed, no layer removed or retitled.
- Description sentences about this roadmap checked against the head: 9 (the ten new units; the Summary and Conventions exception; ZerosOfLFunctions and LFunctions as first-time suppliers; the sources of AL.3.3.9, AL.3.3.10 and AL.3.8.3 and the three works added to the references; the MetaplecticAutomorphicForms row naming §§AL.0.3.1, AL.0.5 and AL.0.6.1, which exist; the consumers' citations of the new units in CongruenceSpectralGap, ExoticMonoidalStructuresAndAbstractAutomorphicity and GanGrossPrasadUnitaryGroups; the two paragraphs on #3027 and on the AL.3 dependency line). None contradicted.
- #3027 read at its head: it adds §AL.3.3.8a and an §AL.3.9.7 (local converse theorem) and a Zelevinsky (1980) reference entry, as the description says.
- Locators of Luo–Rudnick–Sarnak and Rudnick–Sarnak in the new units are those CongruenceSpectralGap gives on `main` (its entries lrs95 and rs96), so they need no mention among the description's exceptions; Leslie §1.5.4 is new and is listed.
- Cross-roadmap sections the description names as newly cited by this README, resolved on `main`: LFunctions §0.1, ZerosOfLFunctions §§0.2, 0.3 and 1.2, AlgebraicCurves §3.3, AdelicAlgebraicGroups §2.4, SmoothRepresentationsOfLocalGroups SR.1.3 and SR.5.2.
- Seeded sample (the Check for the theta-Mellin formula, in AL.3.4): it lies in untouched text, verified in an earlier round; not repeated.
- Dependency check: `depcheck: 34 roadmaps, 171 edges, 0 problem(s)`. The worker's automatic checks all passed; `lake env lean` on `Suggested.lean` gave only the 14 `sorry` warnings.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (no passage changed). No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; the folder has no changed passage, so no passage was compared this round (the previous round compared 5 passages with 4 sources, none shared; largest share of those locators Zelevinsky 1980, 3 of 7). The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The conflicts of this README with the heads of #4186, #4189, #4349, #4355, #4396, #4628 and #4629 are taken from the computed overlap of the heads; only #3027's head was opened.
- The description was read in full from the live pull request; the copy quoted to this review was cut before its last paragraphs.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
