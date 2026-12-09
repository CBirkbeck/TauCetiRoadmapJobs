# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4880 at 8ee6911)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since `e0cd262` (0 lines), and the two commits added since touch six other roadmap folders, none in a passage that cites this roadmap or that it cites. The one finding of the previous review therefore stands unrepaired: NoncommutativeAndEquivariantIwasawa §F.6.3 still needs this roadmap's §RD.2.33 while §RD.2.33 needs that roadmap's §F.6.2, so the two roadmaps supply each other. The two small corrections (section titles quoted under their former wording; the description does not state this folder's change) also stand; no format note, and nothing is left for a human to decide.

## R01 (P2) — The logarithmic local monodromy theorem is still handed in both directions between this roadmap and NoncommutativeAndEquivariantIwasawa, so neither can be built before the other

An implementer cannot build either roadmap first, and the README's own contract is false as it stands: the supplier contracts say of the roadmaps they name, NoncommutativeAndEquivariantIwasawa among them, "each is built before this one" (line 14400).

How I know, read again at this head. In this folder the *Needs:* line of §RD.2.33 (line 4568) lists "NoncommutativeAndEquivariantIwasawa §F.6.2 … (logarithmic horizontal basis for finite coefficient fields)", and those of §RD.2.31 (line 4523) and §RD.2.32 (line 4545) list §F.6.2 likewise. In `TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/README.md`, unchanged since the previous review, §F.6.3 says "Use the perfect-residue case of the logarithmic local monodromy theorem of PadicDifferentialEquationsAndRigidCohomology §RD.2.33" (line 3990) and its *Needs:* line reads "§§F.6.1–F.6.2; PadicDifferentialEquationsAndRigidCohomology §RD.2.33; …" (line 4002). On `main` that roadmap names this one only in a consumer table and a scope paragraph, in no *Needs:* line. The chain is §F.6.2 → §RD.2.33 → §F.6.3: no cycle section by section, but a cycle between the two roadmaps, and the supplier stands earlier in the merge order (position 32 against 130), so its citation of §RD.2.33 points upward. The automatic direction check reports no problem; the finding rests on the *Needs:* lines quoted.

The smallest change gives the perfect-residue theorem one owner on one side. Either (a) NoncommutativeAndEquivariantIwasawa §F.6.2 states quasi-unipotence, finite-étale unipotence and the logarithmic horizontal basis for coefficient fields with perfect residue field (the case §F.6.3 uses; Kedlaya's Theorem 6.13 covers it), §F.6.3 needs only §§F.6.1–F.6.2, and the restriction clauses here ("When `K` is a finite extension of `ℚ_p` …" in §§RD.2.31–RD.2.33, and the scope paragraph at line 14138) are widened to match, this roadmap keeping imperfect residue fields and general Frobenius lifts; or (b) §F.6.3 keeps the domain it has on `main` (finite `K/ℚ_p`, through §F.6.2 alone) and the perfect-residue embedded lattice and semistabilization are stated in a roadmap built after this one. Under (b) this folder needs no further change.

## C01 — Nine citations quote the supplier's two sections under titles they no longer carry

A reader who searches the supplier for the quoted title finds nothing. This README cites "§F.6.1 *Field Robba and étale prefix*" (lines 191, 4184, 4341, 14596) and "§F.6.2 *Slope and local-monodromy prefix*" (lines 3843, 4523, 4545, 4568, 14597). At this head the headings are "F.6.1 Field Robba and étale realization" and "F.6.2 Field slopes and local monodromy" (`TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/README.md`, lines 3952 and 3975). Quote the new titles, or drop the italic titles and keep the numbers with their parenthetical descriptions.

## C02 — The description does not say that §F.6's stages became §§F.6.1–F.6.4, that consumer citations were renumbered, or that a supplier was added

The description speaks of "NoncommutativeAndEquivariantIwasawa §F.6" as a whole. It leaves out three things a reader of this folder must know: the numbered stages 1–4 of §F.6 are now the sections §F.6.1–§F.6.4; this folder's whole change against `main` is the renumbering of its 31 citations to match (no statement, heading or `Suggested.lean` declaration changes); and §F.6.3 now takes the perfect-residue logarithmic local monodromy theorem from PadicDifferentialEquationsAndRigidCohomology §RD.2.33 (the subject of R01). A sentence such as "The stages of §F.6 become §§F.6.1–F.6.4; PadicDifferentialEquationsAndRigidCohomology and the other consumers cite the new numbers" would cover the first two; the third follows the repair of R01.

## Previous findings

- R01 — not repaired: supplier §F.6.3 *Needs:* still reads "§§F.6.1–F.6.2; PadicDifferentialEquationsAndRigidCohomology §RD.2.33; …" (line 4002), and §RD.2.33 here still needs §F.6.2 (line 4568). Raised again as R01.
- C01 — not repaired: the nine italic titles "Field Robba and étale prefix" and "Slope and local-monodromy prefix" are unchanged; the supplier's headings are unchanged too. Raised again as C01.
- C02 — not repaired: the description still names "§F.6" only and does not state the renumbering or the new supplier edge. Raised again as C02.

## Verified sound

| Statement or passage | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.2.33, logarithmic horizontal basis, against supplier §F.6.2 (finite coefficient case) | `K=ℚ_p`, `φ(u)=u^q`, rank 2: `φe₁=e₁`, `φe₂=qe₂`, `∇e₁=0`, `∇e₂=e₁du/u` | `w₂=e₂−log(u)e₁`: `∇w₂=e₁du/u−e₁du/u=0`; `φw₂=qe₂−q·log(u)e₁=q·w₂`, kernel Frobenius-stable. Supplier Check: basis `e₁, e₂−log(u)e₁` | Equal; none |
| R01: supply chain between the two roadmaps | *Needs:* lines of §RD.2.31–2.33 here; of §F.6.2, §F.6.3 at head; supplier on `main` | §F.6.2 needs §F.6.1 only; §RD.2.33 needs §F.6.2; §F.6.3 needs §RD.2.33 (0 such *Needs:* lines on `main`, 1 at head); order positions 32, 130 | Mutual supply; R01 |
| C01: quoted titles | 9 italic titles here against the two headings at head | "Field Robba and étale prefix" ×4, "Slope and local-monodromy prefix" ×5; headings "Field Robba and étale realization", "Field slopes and local monodromy" | Differ; C01 |

The rows of the previous review for untouched statements stand as in that review, of `e0cd262`.

- Change read: 0 changed lines in the folder since `e0cd262`; two commits since, changing 6 READMEs of other folders of this pull request (100 insertions, 56 deletions). No changed line there names this roadmap or an `RD.` section; the only headings added (PhiGammaModulesAndIwasawaCohomology §3.4.1 and §3.6a) are cited nowhere in this README, and no heading is removed.
- Cross-roadmap citations resolved again: §F.6.1 and §F.6.2 of NoncommutativeAndEquivariantIwasawa (headings at lines 3952 and 3975 of its README at this head); §F.6.3's citation of §RD.2.33 resolves to the heading at line 4554 here.
- Record: 8 layers at the merge base and at the head; 0 headings and 0 Lean declarations removed, added or restated.
- Source locators checked against the text: 0 new (no passage changed; the seeded sample falls in no changed passage). Library declarations opened: 0 new.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error, no other message.
- Dependency check output: "depcheck: 36 roadmaps, 175 edges, 0 problem(s)"; no UPWARD or CYCLE line. R01 rests on the *Needs:* lines read, not on this output.
- Changes outside the folder: all in the other roadmap folders this pull request revises; none elsewhere. Other open pull requests conflict with this one only in other folders' files.

Overlap check: read NoncommutativeAndEquivariantIwasawa (§F.6.1–§F.6.3 at head, and its citations of this roadmap on `main`), PadicHodgeTheory (the hunks changed since `e0cd262`), CrystallineCohomology and PadicDifferentialEquationsAndRigidCohomologyPartII as in the previous review; the Robba and Amice carriers over discretely valued fields of characteristic 0 and the finite-coefficient monodromy theorems are owned by NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.2; the logarithmic local monodromy theorem over perfect residue fields is owned here (§RD.2.33) and consumed back by §F.6.3, which is R01.

Source independence: changed passages only; 0 passages changed since `e0cd262`, so none compared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (local monodromy theorem 2001, finiteness of rigid cohomology 2002, p-adic Weil II 2002); §RD.2.33 is Theorem 6.13 of the 2001 paper, the form Berger uses to prove that de Rham representations are potentially semistable. Rests on the README and Kedlaya-LMT.

## Not verifiable

- André, *Filtrations de type Hasse-Arf et monodromie p-adique*, Théorème 0.1.1, cited beside Kedlaya in §RD.2.33: not among the texts held for this roadmap; no change alters a locator into it.
- Berger's preprint, cited by the supplier's §F.6.3 for the reduction that uses §RD.2.33: a locator of the other folder, not read here.

## Source issues

- **Misprint** in Kedlaya-LMT at Theorem 6.13, proof, printed p. 83: the source says the connection applied to the i-th basis vector is a sum over j<i of coefficients times the i-th vector; it should be times the j-th vector; affects nothing.
- **Misprint** in Kedlaya-LMT at Theorem 6.13, proof, printed p. 83: the source says to expand the connection of the j-th vector in the new basis with coefficients indexed by i; it should be the connection of the i-th vector; affects nothing.

## For the human reviewers

- none
