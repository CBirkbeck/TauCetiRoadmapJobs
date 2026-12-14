# Review of RelativeFarguesFontainePartII (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of 51 changed lines since `84083f4`. `README.md` and `Suggested.lean` are unchanged: the 51 lines are the generated `STATUS.md` and `PROGRESS.md`, which arrived with the merge of `main` and are not part of this pull request's change against `main` (that is still six lines of the README, in §§6.1 and 10.6). The supplier VectorBundlesAndIsocrystals did change in this pull request since the last review (its Layer 5 is now divided in part), and every citation of it from this roadmap still resolves and states what is used. The description now has an entry for this roadmap, and the entry is true at this head. Accepted, with one small correction and one format note, both on untouched text and both carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: Exact supplier contracts (lines 2230, 2240, 2250, 2256, 2262, 2268) still leave six statements for suppliers to provide

The six paragraphs opening "What <Supplier> must provide" (the degree-two obstruction, the quantitative cochains, the pro-final radius, Lubin–Tate modules over all local fields, the closed infimal convolution, the scheme torsor) are on `main` and this pull request does not touch them. As they stand, the sections that use them rest on statements no roadmap states. A separate pull request would close each one: state it as a new section at the end of the supplier's layer that the paragraph names (VectorBundlesAndIsocrystals Layer 5, PerfectoidSpaces Layer P3, the layer of CrystallineCohomology §CR.1.1, the layer of LubinTateFormalModulesAndQuasiCanonicalLifts that holds its formal-module interfaces, OptimalTransport Layer 5, the layer of SchemeAndStackFoundations §1.23) and cite that section; or state it in this roadmap where it is special to it.

## N01 — Untouched text: "Their specializations" has no clear antecedent in Scope and ownership (line 2198)

"Their specializations supply integral period geometry and Berkovich arithmetic." follows the sentence on §8.4 and the rings B_I, which is not what it is about. It would read correctly placed directly after "…and the analytic-field differential criterion to §11.2 here."

## Previous findings

- The previous review (at `84083f4`) had no findings (no R-numbered remark). Its C01 (the description had no entry for this roadmap) is repaired: the description now says "RelativeFarguesFontainePartII: no layer is divided. Its citations of VectorBundlesAndIsocrystals Layers 3 and 4 in §§6.1 and 10.6 name §3.2 and §4.2", and lists the layer citations that stay; each clause was checked against the README (below). Its C02 and N01 concern untouched text and are carried as C01 and N01.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §2.2 reduction invariance of the Q-limit (cited by the new `STATUS.md` and `PROGRESS.md` text) | R=S[ε]/(ε²), S perfect, π=0, Q=X^q, J=(ε) | (a+bε)^q=a^q, so every coordinate x_n=x_(n+1)^q has no ε-part: limit ≅ S = (R/J)^♭ | bijection, as stated | none |
| §2.2, same | R=ℤ_p, J=(p), Q=X^p | sequences: 0 and Teichmüller systems, p elements; (𝔽_p)^♭=𝔽_p, p elements | bijection | none |
| §2.2, completeness is needed (its first Check) | R=ℤ, J=(5), Q=X^5 | compatible sequences in ℤ: constant 0, 1, −1, three elements; (ℤ/5)^♭ has 5 | fails without completeness: Check true | none |
| §2.2 against its source | FF17 Prop. 2.1.2, hypotheses | source: I closed, A separated complete for I+(π); README: J closed, R complete for (J,π) | same hypotheses | none |
| §6.10 supplier fit after the division of VectorBundlesAndIsocrystals Layer 5 | the two units cited by title | both are now subsections of §5.1, inside Layer 5; "Layer 5, <title>" still names them | resolves | none |
| §11.6 and the contract paragraph, same | "Banach–Colmez section and hypercohomology sheaves" | first subsection of §5.1, inside Layer 5 | resolves | none |

The rows of the previous review, of `84083f4`, for the untouched statements (§§6.1, 10.6 and the four theorems of `Suggested.lean`) stand as written there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 | VectorBundlesAndIsocrystals §3.2, Norm topology on twisted Frobenius invariants | yes, a subsection of §3.2 | yes | supplier text of §3.2 unchanged since `84083f4` |
| §6.10 *Needs:* | VectorBundlesAndIsocrystals Layer 5, Lubin–Tate universal cover and sections of O(1); The fundamental untilt sequence and degree-one divisors | yes, both now in §5.1 of Layer 5 | yes | units moved under a numbered heading, text unchanged |
| §6.10, §7.6, §6.1, §10.6 *Needs:* | VectorBundlesAndIsocrystals Layer 2, Slope-sensitive cohomology of standard bundles | yes, in §2.2 | yes | its own *Needs:* now cites §5.1; statement unchanged |
| §10.6 *Needs:* | VectorBundlesAndIsocrystals §4.2, Classification and Hom/Ext calculations | yes, heading of §4.2 | yes | its *Needs:* now lists §5.1 in place of Layer 5; statement unchanged |
| §11.6 and supplier contract | VectorBundlesAndIsocrystals Layer 5, Banach–Colmez section and hypercohomology sheaves | yes, in §5.1 of Layer 5 | yes | text unchanged |
| §2.12 *Needs:* | RelativeFarguesFontaine §0.12 | yes, heading "0.12 Q-Teichmuller lift" | yes | the 12 lines that roadmap changed since `84083f4` are in its §§6.13–6.15 and are not cited here |

- Source locators checked against the text: 1 (FF17 Proposition 2.1.2, Lemme 2.1.3, Remarque 2.1.5, printed pp. 99–100; FF17 lines 4066–4125). No seeded-sample target lies in a changed passage.
- The changed files: `STATUS.md` and `PROGRESS.md` only (generated; the status and coverage blocks and the progress entry). Their section numbers (§§0.1, 0.4, 1.12, 2.1–2.13) exist in the README and "four headlines in Suggested.lean" matches its four theorems.
- Library declarations: `Suggested.lean` unchanged since `84083f4`; one instance and four theorems; no binder lost.
- Cross-roadmap citations resolved: 6 rows above, plus all 51 lines of the README naming VectorBundlesAndIsocrystals read against its headings at this head.
- The description's entry for this roadmap, clause by clause: Layer 0 by the title of §0.1 in the *Needs:* of §§0.1, 0.10, 1.12, 2.1, 2.3, 2.4 (lines 84, 250, 486, 589, 629, 644); Layer 2 in those of §§6.1, 6.10, 7.6, 10.6 (lines 1312, 1471, 1593, 2010); Layers 3 and 4 in the contract (line 2228): all as the head has them.
- Dependency check: `depcheck: 24 roadmaps, 110 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` note raises no remark. Elaboration of `Suggested.lean`: four `sorry` warnings (lines 66, 74, 96, 111), nothing else.
- Change against `main`: 6 lines of the README, no heading or declaration removed; outside roadmap folders the pull request changes nothing. One other open pull request changes this folder and merges cleanly; no cited id is dropped.

Overlap check: read RelativeFarguesFontaine, VectorBundlesAndIsocrystals, PadicHodgeTheory; the Banach topology of twisted Frobenius invariants is owned by VectorBundlesAndIsocrystals §3.2, the bundle classification by its §4.2, the Banach–Colmez section sheaves and Lubin–Tate cover by its §5.1; nothing else shared by the changed passages.

Source independence: changed passages only; 2 passages compared (the status and progress paragraphs on §2.2) with 1 source (FF17 §2.1), none shared; largest share FF17; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 0–10 are the function theory of the curve of Fargues–Fontaine (2017), on which the classification of vector bundles and p-adic Hodge theory on the curve rest; Layer 11 states results of Kedlaya–Temkin (2016), Berger (2008) and Poonen (1993). Rests on the README's References.

## Not verifiable

- none

## Source issues

- **Misprint** in FF17 at Corollaire 2.1.4, printed p. 100: the source says the transition maps of the inverse limit of A/πA are the q-Frobenius of A/pA; it should be the q-Frobenius of A/πA; affects nothing.

## For the human reviewers

- none
