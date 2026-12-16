# Review of AdicCoefficientsAndComparisonsPartII (pull request #6668 at 8768789)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `05dde72`. I checked the rewritten §0.6, the new supplier citation in §1.6, the scope and contract sentences, and the untouched passages that rely on §0.6 (§§0.7, 1.6, 5.6 and the Layer PA.0 Dependencies), and found nothing blocking: §0.6 keeps its id, heading and both statements with their full hypotheses, now taken from SchemeAndStackFoundations §4.12a, which states parts (i) and (ii) exactly as Stacks 081R and 0815 do. The verdict is accepted, with two small corrections (a stale item in the Layer PA.0 Dependencies, and the finite-presentation clause that §1.6 takes from Stacks rather than from §4.12) and one format note on untouched text; nothing is left for a human to decide.

## C01 — The Dependencies of Layer PA.0 still list the noetherian-approximation item that only the old route of §0.6 used

The Dependencies paragraph of Layer PA.0 (line 343) still names "SchemeAndStackFoundations §0.9, noetherian approximation and finite-presentation descent". At the merge base only the *Needs:* line of §0.6 cited that item. At this head no *Needs:* line of the layer cites it (lines 69–335), because §0.6 now needs only §4.12a. The paragraph names §4.12a only through the range §§4.11–4.20. Replacing the item with "TauCetiRoadmap.SchemeAndStackFoundations §4.12a" would make the paragraph match the *Needs:* lines again.

## C02 — Generic flatness as SchemeAndStackFoundations §4.12 states it gives flatness only, while §0.6 (i) also needs finite presentation over a quasi-compact open

§1.6 now cites SchemeAndStackFoundations §4.12 for generic flatness (line 490). Its route flattens Y_j → X_i over an integral, possibly non-noetherian X_i by §0.6 (i). That part needs Y_U → U to be flat and locally of finite presentation over a quasi-compact open U. §4.12 states only a dense open over which f is flat, and its signature `Formal.generic_flatness` concludes only flatness of the restriction. The finite presentation comes from Stacks Proposition 29.28.1 (052A), whose conclusion is "flat and of finite presentation"; the route cites it by tag, and temkin17 uses it for exactly this step (proof of Lemma 3.1.6, p. 115). Quasi-compactness comes from shrinking U to a nonempty affine open of the integral X_i. One clause in the route would close the interface: "a dense open over which Y_j → X_i is flat and of finite presentation (SchemeAndStackFoundations §4.12; Stacks 052A), shrunk to a nonempty affine open".

## N01 — Untouched text: README, route of §PA.4.4 (line 943): the proviso on strict localizations is always met

The contract on LefschetzPencilsAndVanishingCycles §0.16 (line 1718) admits only strict localizations whose strict local rings are quasi-excellent. The route of §PA.4.4 lists strict localizations with no proviso. For the X of §PA.4.4 the proviso always holds, since quasi-excellence passes to strict henselizations (ilo14, Exposé I, §8). A clause saying so would remove the apparent mismatch. This note is carried over from the previous review.

## Questions for the author

- DirectSummandsAndBigCohenMacaulay §7.9 is on main and comes earlier in the order of supply than this roadmap. Its *Needs:* line and route still cite AdicCoefficientsAndComparisonsPartII §0.6 (i) for this same flattening over a quasi-compact quasi-separated base, and its text says the statement belongs in Layer PA.0 after §0.6. Now that SchemeAndStackFoundations §4.12a exists, is that citation meant to move there in a separate pull request? The citation still resolves at this head, so nothing in this folder depends on the answer.

## Verified sound

Previous review (of an earlier pull request, at `faf2a9e`): no findings. Its format note N01 is not repaired; it lies in untouched text that this change does not affect, so it stands as N01 above. Its question about another pull request's description does not apply here.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6 (i), line 199, against §4.12a (i) and Stacks 081R | Clause-by-clause comparison; U = S | S qcqs, U qc, f finite type qs, X_U → U flat lfp ⇒ strict transform flat, fp, on both sides. U = S: identity blow-up; lfp + qc + qs ⇒ fp, true | Agree | None |
| §0.6 (i) on a non-noetherian base | S = Spec V, V a rank-one non-discrete valuation ring, a ∈ m nonzero, Y = Spec V[t]/(at), U = D(a) | Y not flat (t is a-torsion); Y_U ≅ U; the blow-up of (a) is the identity; strict transform V[t]/(t) = V, flat, fp | Holds without noetherian hypothesis | None |
| §0.6 (ii), against §4.12a (ii) and Stacks 0815 | S = X = A¹_k, U = G_m, F = k[t]/(t) | Both: X qc lfp, F finite type, F_U fp flat. F_U = 0; identity blow-up of (t); strict transform 0, flat; F not flat | Agree | None |
| §0.6, "no noetherian, integral or properness hypothesis" | S = Spec k[x,y]/(xy), X = two axes A¹ ⊔ A¹, U = S ∖ {0} | Node blow-up = normalization S′ ≅ X; X ×_S S′ = two lines + two points; strict transform = diagonal ≅ S′, flat; S non-integral | True; §4.12 does not cover this case | None |
| §0.6, "extends flattening_by_blowup from proper to finite-type" | S noetherian integral, U dense with f flat over U; X = Bl_0 A² ∖ {p} → A² | Proper f over noetherian S: finite type, qs, lfp. Non-proper X: origin blow-up; strict transform = graph of an open immersion, flat | True, with the flatness-over-U hypothesis kept | None |
| §1.6 *Needs:* SchemeAndStackFoundations §4.12 | Y_j → X_i finite type, X_i integral qcqs, possibly non-noetherian | §4.12: dense open, f flat, no noetherian hypothesis. §0.6 (i) also needs lfp, qc U. Stacks 052A: flat and fp; affine shrink: qc | Supported through Stacks 052A | C02 |
| Layer PA.0 Dependencies (line 343) against *Needs:* lines 69–335 | Every supplier item | "§0.9, noetherian approximation …": 0 citing *Needs:* lines at head, 1 (§0.6) at base; §4.12a named only via §§4.11–4.20 | Stale item | C01 |
| Scope bullet (line 1635) and contract (line 1692) against SchemeAndStackFoundations §§4.12, 4.12a | Clause comparison | §4.12: f proper, S noetherian integral, U dense. §4.12a: S qcqs, U qc, (i) finite type qs, (ii) modules. README matches | True | None |
| Sample 0.7, non-separated Chow (needs §0.6) | ilo14 X Proposition 3.1.8, Lemma 3.1.9, pp. 157–158 | Both: qcqs, finite type, finitely many maximal points; projective modification, blow-up of f.g. ideal, nowhere dense support; X′ → S pseudo-projective | Agree; §0.6 is unchanged in content | None |
| §0.6 locator line, kept under the new text | temkin17 pp. 115, 120; ilo14 X Theorem 3.4 Steps 2 and 7 | temkin17 p. 115: Lemma 3.1.6 proof uses 081R, 052A; p. 120: flattening in 3.3.6; ilo14 pp. 160–161: Raynaud–Gruson, Steps 2, 7 | Locators correct | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 | SchemeAndStackFoundations §4.12a (i) and (ii) | yes, at this head (a supplier addition of this pull request; the supplier is on main) | yes: same hypotheses and conclusions as Stacks 081R and 0815 | the earlier owner in the order of supply |
| §1.6 | SchemeAndStackFoundations §4.12, generic flatness | yes, on main and at this head | flatness over a dense open, with no noetherian hypothesis; finite presentation comes from Stacks 052A in the route | C02 |
| §1.6 | §0.6 (this roadmap) | yes | yes: (i) over a qcqs base | unchanged |
| Scope and ownership, line 1635 | SchemeAndStackFoundations §§4.11–4.20, §4.12, §4.12a | yes | yes | parenthetical matches both sections |
| Exact supplier contracts, line 1692 | SchemeAndStackFoundations §4.12a | yes | yes | both parts, with their hypotheses |

- Review of the change: 18 changed lines (6 insertions, 12 deletions), README only. There are 7 layers at both ends, and no heading or Lean declaration was added, removed or restated. §0.6 keeps its id, heading and both statements. Its proof route moved word for word into SchemeAndStackFoundations §4.12a, and its blow-up-of-the-origin example became Check 3 there. No completed item is involved.
- Source locators checked against the text: 9. Stacks 0815, 081R, 052A, 080D and 080E were read at stacks.math.columbia.edu. temkin17 Lemma 3.1.6 with its proof (lines 707–759) and Theorem 3.3.6 (lines 939–950) were read in the extraction. ilo14 X Theorem 3.4 Steps 2 and 7 (lines 7383–7387, 7413–7415) and Proposition 3.1.8 with Lemma 3.1.9 (lines 7246–7269) were read in the extraction.
- Seeded sample: 0.7 falls in the affected text and was checked. The other fourteen targets lie in untouched text that the change does not affect.
- Library: no flattening-by-blow-up theorem in the pinned Mathlib or Tau Ceti. Tau Ceti has only blow-up strict transforms, in TauCeti/AlgebraicGeometry/Blowup/StrictTransform. I opened the supplier's `generic_flatness` and `IsAlteration.IsGenericallyEtale` in TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean.
- Cross-roadmap citations resolved: the 5 in the table. Other roadmaps cite §0.6: DirectSummandsAndBigCohenMacaulay §7.9 on main, and WeakFactorizationOfBirationalMaps at its open head. Both still resolve, because the id and the statements stay.
- Elaboration: `lake env lean` on TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean exits 0. The only warnings are two `sorry` (lines 127, 137); this change touches no Lean file.
- Automatic checks: all passed. Dependency check output: `depcheck: 37 roadmaps, 149 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The only files changed outside this folder are in SchemeAndStackFoundations, CrystallineCohomologyPartII and EtaleDualityAndPerverseSheavesPartII, all folders of this pull request.
- Pull request text: the title and the sentences about this roadmap were read against the head and are true of it. "§0.6 keeps its id and heading and takes both statements from §4.12a", and the edited sections include §1.6. It revises a roadmap on main; no section, headline or declaration is removed, and no supplier roadmap is added or dropped.

Overlap check: read LocalUniformization, ToroidalSemistableReduction, LogicAndDefinabilityInNumberTheoryPartII (on main) and EtaleDualityAndPerverseSheavesPartII. None owns flattening by blow-up. The owner of flattening over quasi-compact quasi-separated bases is SchemeAndStackFoundations §4.12a, which §0.6 cites. Searching open heads for Stacks 0815 and 081R finds only SchemeAndStackFoundations §4.12, the proper case. The one other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only. I compared 4 passages (the §0.6 paragraph, the §1.6 *Needs:* line, the scope bullet and the contract paragraph) with 2 sources (Stacks 0815 and 081R, temkin17 Lemma 3.1.6); they share nothing beyond the hypothesis names the mathematics forces. Largest share: ilo14, about 97 of 260 source mentions. No layer was added, removed or reordered, so contents were not compared.

Research link: Layers PA.2–PA.6 lead to Temkin's desingularization by char(X)-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023). The flattening of §0.6 is the Raynaud–Gruson input of temkin17 Lemma 3.1.6 and ilo14 X Theorem 3.4. This rests on the README's summary, temkin17 §3.1 and ilo14 X §3.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation lookup reports the generic-étaleness predicate on alterations, named in the SchemeAndStackFoundations contract (line 1684), as found nowhere. It is declared in that roadmap's own Suggested.lean, which the lookup does not search.

## Source issues

- none

## For the human reviewers

- none
