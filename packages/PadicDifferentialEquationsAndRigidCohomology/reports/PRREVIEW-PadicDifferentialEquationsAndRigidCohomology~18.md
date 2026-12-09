# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4880 at e0cd262)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 62 changed lines since `a7c9b7b`. The folder's change is a renumbering of 31 citations of NoncommutativeAndEquivariantIwasawa (`§F.6 stage 1/2` to `§F.6.1/§F.6.2`); all 31 resolve at this head and the supplier still states what each citation takes from it. One finding: the same pull request makes the supplier's §F.6.3 need this roadmap's §RD.2.33, while §RD.2.33 needs the supplier's §F.6.2, so the two roadmaps now supply each other and the logarithmic local monodromy theorem is handed back and forth between them. Two small corrections (section titles quoted under their former wording; the description does not state this change), no format note; nothing is left for a human to decide.

## R01 (P2) — The logarithmic local monodromy theorem is now handed in both directions between this roadmap and NoncommutativeAndEquivariantIwasawa, so neither is built before the other

An implementer cannot build either roadmap first, and the README's own contract becomes false: the supplier contracts say of the roadmaps they name, NoncommutativeAndEquivariantIwasawa among them, "each is built before this one" (line 14400).

How I know. In this folder, §RD.2.33 takes the finite-coefficient case from the supplier: its *Needs:* line (line 4568, a line this pull request changes) lists "NoncommutativeAndEquivariantIwasawa §F.6.2 … (logarithmic horizontal basis for finite coefficient fields)", and so do §RD.2.31 (line 4523) and §RD.2.32 (line 4545). At this head, `TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/README.md` §F.6.3 says "Use the perfect-residue case of the logarithmic local monodromy theorem of PadicDifferentialEquationsAndRigidCohomology §RD.2.33" (line 3990) and its *Needs:* line reads "§§F.6.1–F.6.2; PadicDifferentialEquationsAndRigidCohomology §RD.2.33; …" (line 4002). On `main` that roadmap has no *Needs:* line naming this one: its stage 3 applied its own stage 2. The chain is therefore §F.6.2 → §RD.2.33 → §F.6.3. It has no cycle section by section, but it is a cycle between the two roadmaps and between the supplier's Layer F and this roadmap's Layer RD.2, and the supplier stands earlier in the merge order (position 32 against 130), so its new citation points upward. The automatic direction check reports no problem on either README; the two *Needs:* lines above are what I read.

The smallest change gives the perfect-residue theorem one owner on one side. Either (a) NoncommutativeAndEquivariantIwasawa §F.6.2 states quasi-unipotence, finite-étale unipotence and the logarithmic horizontal basis for coefficient fields with perfect residue field (the case §F.6.3 uses; Kedlaya's Theorem 6.13 covers it), §F.6.3 needs only §§F.6.1–F.6.2, and the restriction clauses here ("When `K` is a finite extension of `ℚ_p` …" in §§RD.2.31–RD.2.33, and the scope paragraph at line 14138) are widened to match, this roadmap keeping imperfect residue fields and general Frobenius lifts; or (b) §F.6.3 keeps the domain it has on `main` (finite `K/ℚ_p`, through §F.6.2 alone) and the perfect-residue embedded lattice and semistabilization are stated in a roadmap built after this one (PadicHodgeTheory §5.1 already presents that lattice). Under (b) this folder needs no further change.

## C01 — Nine citations quote the supplier's two sections under titles they no longer carry

A reader who searches the supplier for the quoted title finds nothing. This README cites "§F.6.1 *Field Robba and étale prefix*" (lines 191, 4184, 4341, 14596) and "§F.6.2 *Slope and local-monodromy prefix*" (lines 3843, 4523, 4545, 4568, 14597). Those were the bold labels of stages 1 and 2 on `main`; at this head the headings are "F.6.1 Field Robba and étale realization" and "F.6.2 Field slopes and local monodromy" (`TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/README.md`, lines 3952 and 3975). Quote the new titles, or drop the italic titles and keep the numbers with their parenthetical descriptions.

## C02 — The description does not say that §F.6's stages became §§F.6.1–F.6.4, that consumer citations were renumbered, or that a supplier was added

The description speaks of "NoncommutativeAndEquivariantIwasawa §F.6" as a whole. It leaves out three things a reader of this folder must know: the numbered stages 1–4 of §F.6 are now the sections §F.6.1–§F.6.4; this folder's whole change is the renumbering of its 31 citations to match (no statement, heading or `Suggested.lean` declaration changes); and §F.6.3 now takes the perfect-residue logarithmic local monodromy theorem from PadicDifferentialEquationsAndRigidCohomology §RD.2.33 (the subject of R01). A sentence such as "The stages of §F.6 become §§F.6.1–F.6.4; PadicDifferentialEquationsAndRigidCohomology and the other consumers cite the new numbers" would cover the first two; the third follows the repair of R01.

## Verified sound

| Statement or passage | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.2.33, logarithmic horizontal basis, against supplier §F.6.2 (finite coefficient case) | `K=ℚ_p`, `φ(u)=u^q`, rank 2: `∇e₁=0`, `∇e₂=e₁ du/u` | Here, step 2: `w₂=v₂−e₂₁w₁`, `de₂₁/du=1/u`, `e₂₁=log u`; `∇w₂=e₁du/u−e₁du/u=0`. Supplier Check: basis `e₁, e₂−log(u)e₁` | Equal; none |
| §RD.0.1 carriers "are those of §F.6.1" on complete discretely valued `K` of characteristic 0 | `K=ℚ_p(π)`; `W(k)[1/p]` with `k=𝔽_p(s)` imperfect; `K=𝔽_p((s))` | §F.6.1: characteristic 0, residue characteristic `p`, "no finiteness or perfectness condition": first two in, third out; README calls the third its own extension | Agree; none |
| Supplier-contract line for §F.6.2: adapter `deg_w=e_C·deg` | `C=ℚ_p(π)`, `π²=p`, `φ(e)=πe`; `φ(e)=pe` | `v_p`-slope 1/2, `e_C=2`, uniformizer slope `2·1/2=1`; `φ(e)=pe` has `v_p`-slope 1, so the two differ without the adapter | Agrees with §F.6.2's Check; none |
| §RD.2.25 / §RD.2.20 clauses "for `K` finite over `ℚ_p`, … §F.6.1's" | Unit module (rank 1, trivial representation); `φ(e)=pe` on a Cohen ring; `p`-torsion | §F.6.1 states the fixed-vector equivalence with fixed-field hypothesis on `C₀`, Frobenius-fixed bases for finite `C`, Artin–Schreier on `p`-torsion; `φ(e)=pe` excluded | Supplier states each; none |
| R01: supply chain between the two roadmaps | *Needs:* lines of §RD.2.31–2.33 here; of §F.6.2, §F.6.3 at head and stage 3 on `main` | §F.6.2 needs §F.6.1 only; §RD.2.33 needs §F.6.2; §F.6.3 needs §RD.2.33 (new: 0 such lines on `main`, 1 at head); order positions 32, 130 | Mutual supply; R01 |
| C01: quoted titles | 9 italic titles here against the two headings at head | "Field Robba and étale prefix" ×4, "Slope and local-monodromy prefix" ×5; headings: "Field Robba and étale realization", "Field slopes and local monodromy" | Differ; C01 |
| §RD.2.33 locator (on a changed line): Kedlaya, Theorem 6.13, pp. 82–83 of the arXiv version | Statement and proof read | Theorem 6.13 begins on printed p. 82 and ends on p. 83 (Kedlaya-LMT lines 3362–3383); nearly separable `L`, basis of `ker ∇` over the log ring, standard decomposition for `k` algebraically closed | Supports the statement; none |

- Change read: 31 changed lines of the README, all citations (11 of §F.6.1, 19 of §F.6.2, 1 of §§F.6.1–F.6.2); 31 of 31 resolve to headings of the supplier at this head. No `§F.6 stage` citation remains in any README of the tree.
- Supplier text: stages 1–2 on `main` compared word by word with §§F.6.1–F.6.2 at head; the carrier, Frobenius-extension, étale-equivalence, slope and finite-coefficient monodromy statements this roadmap consumes are unchanged; `K` in the cyclotomic part widens from finite `K/ℚ_p` to perfect residue field, which every "for `K` finite over `ℚ_p`" clause here is a case of.
- Record: 8 layers at the merge base and at the head; 0 headings and 0 Lean declarations removed, added or restated.
- Source locators checked against the text: 1 (Kedlaya-LMT, Theorem 6.13). The seeded sample names no target inside a changed passage beyond it.
- Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error, no other message. The file is unchanged; no one-tactic probe was rerun.
- Dependency check output: "depcheck: 36 roadmaps, 175 edges, 0 problem(s)" for this README, and "depcheck: 36 roadmaps, 169 edges, 0 problem(s)" for the supplier's README at head; no UPWARD or CYCLE line. R01 rests on the *Needs:* lines read, not on this output.
- Changes outside the folder: 19 files, all in the 17 other roadmap folders this pull request revises; none elsewhere. Other open pull requests conflict with this one only in other folders' files.
- Previous review: of another pull request (#4656), with no finding, correction or note; nothing to re-check.

Overlap check: read NoncommutativeAndEquivariantIwasawa (§F.6 in full, head and `main`), PadicHodgeTheory (its citations of §F.6), CrystallineCohomology and PadicDifferentialEquationsAndRigidCohomologyPartII (neither cites §F.6 or §RD.2.31–2.33); the Robba and Amice carriers over discretely valued fields of characteristic 0 and the finite-coefficient monodromy theorems are owned by NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.2; the logarithmic local monodromy theorem over perfect residue fields is owned here (§RD.2.33) and consumed back by §F.6.3, which is R01.

Source independence: changed passages only; 31 changed passages compared with 1 source (Kedlaya-LMT), none shared: every change is a section number. No layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (local monodromy theorem 2001, finiteness of rigid cohomology 2002, p-adic Weil II 2002); §RD.2.33 is Theorem 6.13 of the 2001 paper, the form Berger uses to prove that de Rham representations are potentially semistable. Rests on the README and Kedlaya-LMT.

## Not verifiable

- André, *Filtrations de type Hasse-Arf et monodromie p-adique*, Théorème 0.1.1, cited beside Kedlaya in §RD.2.33: not among the texts held for this roadmap; the change alters no locator into it.
- Berger's preprint, cited by the supplier's §F.6.3 for the reduction that uses §RD.2.33: a locator of the other folder, not read here.

## Source issues

- **Misprint** in Kedlaya-LMT at Theorem 6.13, proof, printed p. 83: the source says the connection applied to the i-th basis vector is a sum over j<i of coefficients times the i-th vector; it should be times the j-th vector; affects nothing.
- **Misprint** in Kedlaya-LMT at Theorem 6.13, proof, printed p. 83: the source says to expand the connection of the j-th vector in the new basis with coefficients indexed by i; it should be the connection of the i-th vector; affects nothing.

## For the human reviewers

- none
