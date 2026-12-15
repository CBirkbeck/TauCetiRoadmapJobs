# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #6292 at 17bb72a)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `c50442c`. The change is one sentence in §7.2 identifying the quadratic idele character `η` of `E/E⁺` with the character of ClassFieldTheory §11.3 (which this pull request adds), and that section added to the `*Needs:*` line of §7.2; the identification was recomputed on three ideles and against item 2 of §11.3, every supplier citation of §7.2 was resolved at this head, and the sources of §7.2 were opened. Accepted: no finding, no small correction, no format note; nothing is left for a human to decide beyond one text that could not be read.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.2, new sentence: `η` (1 on `a·z·z̄`, `a = ā`; −1 on the other conjugation-fixed ideles) is `η_{E/E⁺}` of ClassFieldTheory §11.3, kernel as in its item 2 | kernel as a set: §7.2 gives `E⁺ˣ·N(𝔸_Eˣ)`; §11.3 item 2 gives the preimage of `N(C_E)` in the ideles of `F = E⁺` | both `E⁺ˣ·N(𝔸_Eˣ)`, index 2 (§12.1 norm index) | agree | none |
| same, on the model `ℚ(i)/ℚ`, idele −1 at ∞ and 1 elsewhere | §7.2: `a·z·z̄` would need `a < 0` a local norm at every finite prime, against the product formula, so −1; §11.3: `η_∞(−1) = −1`, others 1 | −1 and −1 | agree | none |
| same, idele `ϖ_3` (3 inert) and `ϖ_5` (5 split) | §7.2: `ϖ_3` not `a·z·z̄` (odd valuation at an inert place forces one further nontrivial local symbol), `ϖ_5 = z·z̄` locally with `a = 1`; §11.3 item 3: inert −1, split 1 | (−1, 1) and (−1, 1) | agree | none |
| §7.2 (b), `υ = η` on conjugation-fixed ideles, against the new identification | idele with finite part 1 and one negative real component: `υ = −1` (proof route of §7.2); §11.3 item 5: `η_w` is the sign at each real place | −1 and −1 | agree | none |
| §7.2 (b), a uniformiser at `w = w̄` | under the 5040 condition `E/E⁺` is unramified at finite places, so `w = w̄` is inert; §11.3 item 3 gives `η(ϖ) = −1`; §7.2 (b) gives `υ(ι_w(ϖ)) = −1` | −1 and −1 | agree | none |
| §7.2 definition of `η` against [ShortProof] `New.Cohomology.IsRealTimesNorm`, `New.Cohomology.quadraticIdeleChar` | the formal definition: 1 when `x = a·(z·z̄)` with `a ∈ Eˣ`, `ā = a`, else −1 | same predicate, same two values | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | ClassFieldTheory §11.3 | yes, at this head (added by this pull request) | yes: the idele class character, reciprocity (item 1), kernel `N(C_E)` of index two (item 2) | §11.3 itself names §7.2 as its CM case, in prose only; no `*Needs:*` edge back |
| 7.2 | ClassFieldTheory §6.1 | yes | yes: finite local reciprocity | unchanged citation |
| 7.2 | ClassFieldTheory §7.1 | yes | yes: the absolute local Artin map | unchanged citation |
| 7.2 | ClassFieldTheory §10.1 | yes | yes: archimedean symbols | unchanged citation |
| 7.2 | ClassFieldTheory §11.1 | yes | yes: `globalArtinMap`, `globalArtinMap_local` named there | unchanged citation |
| 7.2 | ClassFieldTheory §12.1 | yes | yes: `card_ideleClassNormQuotient` named there | unchanged citation |
| 7.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §3.4 (a) | yes | yes: a conjugation-fixed unit of `Ô` is `ȳy`, under the 5040 condition | unchanged citation |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §3.1 | yes | yes: splitting characters defined there, and it cites §7.2 (b) for the restriction | unchanged citation |
| 7.2 | ThetaChainsOnDefiniteUnitaryGroups §2.4 (a) | yes (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsOnDefiniteUnitaryGroups/README.md`) | section present; its statement not reread | unchanged prose citation, not a `*Needs:*` item |

- Source locators checked against the text: 2 sources for §7.2, the one sampled target in the changed text. Raghuram arXiv:2207.03399 §4 (Proposition 25 in §4.3.2: an algebraic Hecke character of a CM field with a given pure infinity type exists; Raghuram line 719). [ShortProof] at the cited commit: `Lib/ClassField/Global/CMSplittingCharacters` declares all eight names §7.2 lists, and `Lib/Weil/Construction/WeilData` declares `New.SplittingChar`; `New.nonempty_splittingChar` has the two hypotheses of (a).
- The other fourteen sampled targets lie in text the change does not touch or affect; not re-verified.
- Library declarations opened: none needed (the change cites a roadmap section; `Suggested.lean` has no declaration).
- Cross-roadmap citations resolved: 9 (table above).
- README at the merge base against the head: 11 layers, none removed, none retitled; no item removed.
- Dependency check: `depcheck: 26 roadmaps, 115 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no error, no warning (the namespace is empty; no one-tactic probe and no `#check` comparison applies).
- Pull request text: the description's sentence on this folder (it identifies the quadratic character of §7.2 with ClassFieldTheory §11.3, and adds the citation to the `*Needs:*` line) matches the diff.
- Downstream use: not rerun (a review of a change; no statement of the roadmap changes).

Overlap check: read SelmerBoundsForAnticyclotomicTwists, CongruencesOfTwistedThetaLifts, GaloisRepresentationsOfUnitaryEigenforms; the quadratic character of `E/E⁺` is shared with ClassFieldTheory §11.3 (owner of the general character; §7.2 keeps the CM case by its kernel and now cites it) and ExplicitNumberFields §0.4 (the ray class form, named as a case in §11.3); the splitting character `υ` is owned by WeilRepresentationsOnBanachSpacesOfData §3.1 with existence in §7.2, and the three roadmaps only cite it. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 2 passages compared with 2 sources (Raghuram §4.3.2, [ShortProof] `CMSplittingCharacters`), none shared; the arrangement was not compared (the diff adds, removes and reorders no layer); largest share of locators [ShortProof], not recounted.

Research link: the roadmap states the class field theory, Selmer-group counts and cyclotomic class-group bounds used by the formal proof [ShortProof] of its family's goal, on the lines of Greenberg–Wiles, Kolyvagin and Rubin (1991) and Weil (1956) as the README's own origins give them; rests on the README.

## Not verifiable

- A. Weil, *On a certain type of characters of the idèle-class group* (1956), cited in the Origin of §7.2: no legal copy found by the sources service; the Origin's attribution to it was not checked.

## Source issues

- none

## For the human reviewers

- none
