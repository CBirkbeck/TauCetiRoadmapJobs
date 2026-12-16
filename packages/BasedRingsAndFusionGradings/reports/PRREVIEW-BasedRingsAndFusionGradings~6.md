# Review of BasedRingsAndFusionGradings (pull request #6418 at 949015e)

**Verdict:** accepted

**Summary.** Accepted: the two small corrections of the previous review are applied and the six changed lines introduce no defect. Section 0.2 now says that §§2.1–2.2 apply for a fusion category and §2.2 for a multifusion one, and asserts nothing for a nonsemisimple finite tensor category; its *Needs:* line and the supplier paragraph name FiniteTensorAndExactModuleCategories §2.1. There is no finding, no small correction and no format note; the two points for the human reviewers stand.

## Previous findings

The previous review had no finding (R); its two small corrections are accounted for here.

- C01 — repaired: "For a fusion category C, §§2.1–2.2 apply; for multifusion C, §2.2 applies. These based-ring bounds are not asserted here for a general nonsemisimple finite tensor category."
- C02 — repaired: the *Needs:* line of 0.2 reads "FiniteTensorAndExactModuleCategories §§0.5, 1.1–1.2, 2.1", and the supplier paragraph adds "§2.1 supplies exactness and indecomposable module components".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2, fusion `C`: §§2.1–2.2 apply to `Gr(M)` | `Vec` over `Vec_G`; `Vec_{C₂}` regular | `Gr(M)=ℤ`, `χ(g)=1`, `v=1`, rank 1 ≤ N; rank 2, `s=1+g`, `s²=2s`, `N=2`, `2 ≤ 2` | true: `Gr(C)` a fusion ring, `Gr(M)` irreducible (EGNO 7.7.2) | none |
| 0.2, multifusion `C`: §2.2 applies | `M₂(Vec)` on `Vec²` | `Gr(C)=M₂(ℤ)`, unit `E₁₁+E₂₂` (two unit indices, so no fusion ring and no single character: 2.1 not claimed); `s²=2s`, `N=2`, rank `2 ≤ 2` | true: `Gr(C)` based by EGNO 4.9.1; 2.2 is stated for based rings | none |
| 0.2, nonsemisimple `C`: nothing asserted | Remark 4.9.2 | `[X⊗X*:𝟙]` can exceed one, so `Gr(C)` is not a based ring; the sentence makes no claim | consistent with the earlier sentence of 0.2 | none |

The rows for untouched statements stand as in the previous review, of `e7c49fc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FiniteTensorAndExactModuleCategories §§0.5, 1.1–1.2 | yes | yes | Frobenius–Perron theory of finite tensor categories, actions, algebra-object modules |
| 0.2 | FiniteTensorAndExactModuleCategories §2.1 | yes | yes | "Projectivity and components": exactness (`IsExactModule`) and the finite decomposition into indecomposable module components |

- Source locators checked against the text (changed passages): EGNO Proposition 7.7.2 (EGNO line 7075: indecomposable exact module category, `Gr(M)` irreducible over `Gr(C)`), Proposition 4.9.1 (line 4123: semisimple multitensor gives a based ring), Remark 4.9.2 (line 4135), Definition 3.1.3 (line 2800); all support the new sentences.
- Cross-roadmap citations resolved at this head: the two rows above; the nine BraidedFusionAndModularData headings cited by 4.2 (§§1.1–1.2, 2.1–2.3, 3.1–3.2, 4.1–4.2) are still present after that folder's change; FusionArithmeticAndLifting and ModularDataClassificationCertificates cite §§0.2, 1.2, 2.1, 3.1–3.3, 4.1–4.2 of this roadmap, all present.
- Elaboration: `Suggested.lean` (unchanged since `e7c49fc`), `sorry` the only warning, 11 warnings for 11 theorems. The diff changes no Lean statement; the signatures stand as compared in the previous review.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. FiniteTensorAndExactModuleCategories does not cite this roadmap, so the added §2.1 edge creates no cycle.
- Automatic checks: all passed; none set aside. No change outside the pull request's own folders.
- Pull request text: the description states this change ("categorical based-ring bounds retain fusion/multifusion hypotheses, exactness names its §2.1 supplier"); nothing in it contradicts this head.
- Overlap check: read PivotalSpherical, BraidedFusionAndModularData, TensorMoritaAndCentres, ConcreteFusionCategories; exact module categories → FiniteTensorAndExactModuleCategories §2.1 (cited); categorical Grothendieck ring and Frobenius–Perron character → Tau Ceti / PivotalSpherical (cited); ring-level theory → this roadmap; nothing owned twice.
- Source independence: changed passages only; 3 passages compared with 1 source (EGNO), none shared beyond standard names; largest share EGNO, 10 of 11 target source lines; no layer added, removed or reordered, so the arrangement stands as in the previous review: independent.
- Research link: the ring-level theory behind Etingof–Nikshych–Ostrik 2005 (cyclotomic characters, EGNO Theorem 9.3.11), Gelaki–Nikshych 2008 (square-class grading, universal grading and nilpotence; EGNO §3.9 attributes Proposition 3.5.7 to it) and Ostrik 2009 (formal codegrees, Lemmas 2.3 and 2.6 read); rests on the README's references and those texts.

## Not verifiable

- Gelaki–Nikshych 2008 and Etingof–Nikshych–Ostrik 2005 are listed in the References and cited at no target; not opened (the statements were read in EGNO).
- Positivity of formal codegrees (4.2) is not in Ostrik's Lemmas 2.3 or 2.6; it follows from 4.1 and was checked by that argument, not at a locator.

## Source issues

- **Gap** in EGNO at the paragraph after Proposition 7.7.2, printed page 141: the source says Proposition 3.4.6 gives finiteness over `Gr(C)` for a finite multitensor category; it should be noted that 3.4.6 is stated for based rings, which `Gr(C)` need not be, though its proof extends; affects nothing.
- **Misprint** in EGNO at §3.5, the paragraph before Theorem 3.5.2, printed page 58: the source says the regular element is that of "Definition 3.3.11"; it should be Proposition 3.3.11 (or Definition 3.3.12); affects nothing.
- **Misprint** in EGNO at the proof of Proposition 3.4.6, printed page 57: the source takes the minimising index in the basis index set of the ring; it should be in the index set of the module's basis; affects nothing.

## For the human reviewers

- Scope/licence: ten of the eleven target source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice); the two research papers besides Ostrik's in the References are cited at no target.
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
