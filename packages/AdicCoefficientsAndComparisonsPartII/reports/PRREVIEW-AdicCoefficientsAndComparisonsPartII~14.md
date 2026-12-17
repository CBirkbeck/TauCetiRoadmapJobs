# Review of AdicCoefficientsAndComparisonsPartII (pull request #6668 at 8768789)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `05dde72`. I checked the rewritten §0.6 against SchemeAndStackFoundations §4.12a and against Stacks 0815 and 081R, the new supplier citation in the *Needs:* line of §1.6, the scope and contract sentences, and the untouched passages that rely on §0.6 (§§0.7, 1.6 and 5.6). Nothing blocks: §0.6 keeps its id, its heading and both statements with their hypotheses, and the section it now cites states exactly those. The verdict is accepted, with one small correction (the finite-presentation clause that the route of §1.6 takes from Stacks and not from the cited §4.12) and one format note; nothing is left for a human to decide.

## C01 — Generic flatness as SchemeAndStackFoundations §4.12 states it gives flatness only, while the use of §0.6 (i) in §1.6 also needs finite presentation over a quasi-compact open

The *Needs:* line of §1.6 (line 490) now cites SchemeAndStackFoundations §4.12 for the generic flatness that its route applies to Y_j → X_i over the integral, possibly non-noetherian X_i, before flattening by §0.6 (i). Part (i) asks that the morphism be flat and locally of finite presentation over a quasi-compact open U. §4.12 states only a dense open over which the morphism is flat, and over a non-noetherian base finite type does not give finite presentation for free. An implementer who reads the *Needs:* line alone is one clause short.

The clause is true and the route already points at its source: Stacks Proposition 29.28.1 (052A) concludes "flat and of finite presentation" over a dense open, which is what temkin17 uses at this step (proof of Lemma 3.1.6, p. 115); a nonempty affine open of the integral X_i inside it is quasi-compact and still dense. One clause in the route would close the interface, for example: "over a nonempty affine open of X_i the morphism Y_j → X_i is flat and of finite presentation (SchemeAndStackFoundations §4.12 for flatness; Stacks 052A for finite presentation)".

## N01 — The Dependencies paragraph of Layer PA.0 keeps an item that only the former route of §0.6 cited

The paragraph (line 343) lists "SchemeAndStackFoundations §0.9, noetherian approximation and finite-presentation descent" as an item of its own. At the merge base the *Needs:* line of §0.6 was the only one of the layer to cite it in that form; at this head none does (§0.9 is still cited through the range §§0.9, 0.16–0.21), and §4.12a appears only inside the range §§4.11–4.20. Naming §4.12a there in place of that item would make the paragraph match the *Needs:* lines.

## Verified sound

Previous review (same head): no findings to repair. Its two small corrections are C01 and N01 above, reweighed; its format note on §PA.4.4 concerns untouched text this change does not affect and is not carried, since I did not reverify it.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6 (i) (line 199) against §4.12a (i) and Stacks 081R (flat.pdf text lines 4263–4268) | Clause comparison; U = S | All three: S qcqs, U qc open, f finite type qs, X_U → U flat lfp ⇒ strict transform flat, fp. U = S: identity blow-up; flat lfp qc qs ⇒ fp | Agree | None |
| §0.6 (ii) against §4.12a (ii) and Stacks 0815 (lines 4209–4218) | S = X = A¹_k, U = G_m, F = k[t]/(t) | Five hypotheses agree. F_U = 0; centre (t) invertible, blow-up = identity; strict transform F/(t-power torsion) = 0, flat; F itself not flat | Agree | None |
| §0.6, "No noetherian, integral or properness hypothesis" | S = Spec k[x,y]/(xy), X = the two axes, U = S ∖ {0} | X_U ≅ U. Blow-up of (x,y) = normalization ≅ X; X ×_S S′ = 2 lines + 2 points over E; strict transform = 2 lines ≅ S′, flat | True on a reducible base | None |
| §0.6, "extends flattening_by_blowup from proper to arbitrary finite-type" | S noetherian integral, U dense, f flat over U; X = Bl_0 A² ∖ {p} → A² | Noetherian S: finite type ⇒ qs and lfp, so (i) applies. Non-proper X: blow-up of 0; strict transform = graph of open immersion into Bl_0 A², flat | True (flatness over U kept, as in §4.12) | None |
| §1.6 *Needs:* SchemeAndStackFoundations §4.12 (line 490) | Y_j → X_i finite type, X_i integral, not noetherian | §4.12 `generic_flatness`: dense open, flat only. Stacks 052A (morphisms.pdf text lines 2285–2292): flat and fp. §0.6 (i) needs flat + lfp + U qc | Supported by the route's Stacks citation, not by §4.12 alone | C01 |
| §5.6 (sample; route cites §0.6), against temkin17 Theorem 4.2.1 | Hypothesis comparison; use of §0.6 | Source (line 999, pp. 121–122): S noetherian qe, f maximally dominating finite type, char(X) ⊆ P. README: char(S) ⊆ P plus the char(X) variant. S noetherian ⇒ §0.6 (i) applies | Agree; §0.6 still supplies the step | None |
| §0.7 (route cites flattening; needs §0.6) | Hypotheses of §0.6 (i) at the use | X, S qcqs, f finite type (so quasi-separated), finitely many maximal points: (i) applies with U a qc open; statement of §0.6 unchanged in content | Still supplied | None |
| Scope paragraph and SchemeAndStackFoundations bullet (lines 1631, 1635); contract (line 1692) | Against §§4.12, 4.12a at this head | §4.12: proper, noetherian integral, U dense. §4.12a: qcqs base, finite-type morphisms (i), modules (ii). README says the same; "finite-type flattening" no longer listed as owned here | True | None |
| Layer PA.0 Dependencies (line 343) | *Needs:* lines 69–335 | Item "§0.9, noetherian approximation …": cited by 1 *Needs:* line at the base (§0.6), 0 at head | Leftover item | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 | SchemeAndStackFoundations §4.12a, parts (i) and (ii) | yes, at this head (added by this pull request to a roadmap on main) | yes: hypotheses and conclusions identical to Stacks 081R and 0815 | |
| §1.6 | SchemeAndStackFoundations §4.12, generic flatness | yes, on main and at this head | partly: flatness over a dense open of an integral base; finite presentation comes from Stacks 052A | C01 |
| §1.6 | §0.6 of this roadmap | yes | yes, part (i) | unchanged |
| Scope and ownership (line 1635) | SchemeAndStackFoundations §§4.11–4.20, §4.12, §4.12a | yes | yes | |
| Exact supplier contracts (line 1692) | SchemeAndStackFoundations §§4.11–4.12, §4.12a | yes | yes, both parts with their hypotheses | |

- The change: README only, 6 insertions and 12 deletions; 7 layers at both ends; no heading, layer, item or Lean declaration removed, added or retitled. §0.6 keeps id, heading, both statements and its locator line; its route now stands in SchemeAndStackFoundations §4.12a.
- Source locators checked against the text: 7. Stacks 0815, 081R and 052A in the Stacks chapters' text; temkin17 proof of Lemma 3.1.6 (line 747, printed p. 115), Theorem 3.3.6 flattening step (line 946, p. 120), Theorem 4.2.1 (pp. 121–122); ilo14 X Theorem 3.4 Steps 2 and 7 (lines 7384, 7413, pp. 160–161).
- Seeded sample: 5.6 lies in affected text and was checked; the other fourteen targets lie in untouched text the change does not affect.
- Library: `Formal.generic_flatness` opened in TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean (conclusion: flatness only); no Lean file changes and §4.12a has no signature.
- Cross-roadmap citations resolved: the 5 of the table. §0.6 is cited by DirectSummandsAndBigCohenMacaulay §7.9 on main and by WeakFactorizationOfBirationalMaps at its open head; both resolve, since the id and the statements stay.
- Elaboration: `lake env lean` on TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean exits 0; the only warnings are the two `sorry` (lines 127, 137).
- Automatic checks: all passed. Dependency check: `depcheck: 38 roadmaps, 141 edges, 0 problem(s)`, no UPWARD or CYCLE line. Changes outside the folder: only the three other folders of this pull request.
- Pull request text: title and the sentences on this roadmap read against the head and true of it ("§0.6 keeps its id and heading and takes both statements from §4.12a"; edited sections §0.6 and §1.6). It revises a roadmap on main; nothing is removed or renumbered and no supplier roadmap is added or dropped.

Overlap check: read LocalUniformization, ToroidalSemistableReduction, LogicAndDefinabilityInNumberTheoryPartII (main) and EtaleDualityAndPerverseSheavesPartII (this pull request); none states flattening. Flattening over quasi-compact quasi-separated bases has one owner, SchemeAndStackFoundations §4.12a, which §0.6 cites; other open heads carrying Stacks 0815/081R state only §4.12's proper case. The other open pull request changing this folder merges cleanly with this head.

Source independence: changed passages only: 4 passages (the §0.6 paragraph, the §1.6 *Needs:* line, the scope bullet, the contract paragraph) compared with 3 sources (Stacks 0815 and 081R, temkin17 Lemma 3.1.6), none shared beyond the hypothesis names the mathematics forces; largest share temkin17, 46 of 120 keyed locators; no layer added, removed or reordered, so contents not compared.

Research link: the layers lead to Temkin's desingularization by p-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023); §0.6 is the Raynaud–Gruson flattening input of temkin17 Lemma 3.1.6 and ilo14 X Theorem 3.4. Rests on the README's summary and those two texts.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation lookup reports the generic-étaleness predicate on alterations named in the SchemeAndStackFoundations contract (line 1684) as found nowhere; it is declared in that roadmap's own Suggested.lean, which the lookup does not search.

## Source issues

- none

## For the human reviewers

- none
