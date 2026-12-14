# Review of AutomorphicCongruences (pull request #4629 at 6355df4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `0c812c7`, and a reading of the pull request's title and description against this head. The change adds SerreModularityByCompatibleSystems §S6.3 to §3.2's *Needs:* line and deletes the unused anchor line before §2.15; both are correct, §S6.3 exists at this head and states what §3.2 takes from it, and the description's entry for this roadmap now agrees with the README sentence by sentence. There are no findings. One small correction is carried, on untouched text and not blocking: the twenty-one supplier gaps inherited from `main`. Nothing is left for a human to decide.

## C01 — Untouched text: README, Layers 0–7 and the supplier contracts: twenty-one supplier gaps inherited from `main` are still declared

Each leaves a statement this roadmap uses with no owner: `gap:divisorial-char-ideal`, `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent`, `gap:gl2-essential-vectors` and `gap:paskunas-p3-freeness`. The README on `main` has the same twenty-one; this pull request adds none and removes none. The repair is the same for each: state the statement in the named supplier as a new section at the end of the layer its contract names and cite that section, or state it in this roadmap if it is special to it.

## Previous findings

The previous review, of `0c812c7`, had no findings (no R-numbered remark); its three small corrections and one format note are accounted for here.

- C01 — repaired: the description now has an entry for this roadmap that lists which citations name §AG2.5.4, §AG2.6.3 and §S6.3 and which stay layer citations; each clause was checked against lines 479–2355 of the README.
- C02 — repaired: §3.2's *Needs:* line (line 1154) now opens "§3.1; SerreModularityByCompatibleSystems §S6.3; LocalGaloisDeformationRings §§1.1, 3.4, …".
- C03 — not repaired: twenty-one gap slugs at this head, the same as on `main`; written again as C01 above.
- N01 — repaired: the anchor line before §2.15 is deleted; no file of the repository at this head contains that anchor id.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.2 ← SerreModularityByCompatibleSystems §S6.3 (the new *Needs:* item) | `p = 3`, `p = 5`; `p = 2`; `ρ̄` under FW Assumption 2.1 | §3.1: `ρ̄` odd, abs. irreducible on `G_ℚ(√p*)` ⇒ on `G_ℚ`; §S6.3 needs odd, abs. irreducible; weight range `2..p²−1`: 2..8, 2..24; `p = 2` excluded by §3.2 | §S6.3 gives the weight-`k(ρ̄)` newform FW Prop. 2.4's proof starts from | none |
| §3.2 *Needs:* against its own text | suppliers named in §3.2's hypothesis paragraph (line 1144) against line 1154 | text names §S6.3 and the local rings; *Needs:* now lists §S6.3 and LocalGaloisDeformationRings §§1.1, 3.4, 6.12, 8.3, F.2.5, F.2.9: 0 missing | agree | none |
| Deleted anchor before §2.15 | links to the id on this head, whole repository | 0 occurrences; heading `### 2.15` keeps its id and title | nothing breaks | none |
| Description entry for this roadmap | each clause against the README | §AG2.5.4: lines 509, 572, 2283 (3 of 3 claimed); §AG2.6.3: 509, 714 (2 of 2); §S6.3: 1144, 1154, 2218, 2355 (4 of 4); Layer AG2.6 kept: 572, 1099, 2283; Layer S6 kept: 1172, 1387, 2355; scope row 2215 kept | every clause true | none |
| Record (layers and items) | merge base `66d1f26` against head | 9 layers both sides; 0 headings removed or added; 0 Lean declarations; folder diff 8 insertions, 10 deletions | kept | none |
| Inherited gaps | gap slugs on `main` and at head | 21 and 21, same set | inherited | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | SerreModularityByCompatibleSystems §S6.3 | yes (heading "S6.3 Serre's modularity conjecture, strong form" at this head) | yes: for odd absolutely irreducible `ρ̄` a newform of weight `k(ρ̄)`, level `N(ρ̄)` | new item; the supplier's README changed since `0c812c7` only in Layer S1 |
| §3.2 | LocalGaloisDeformationRings §§1.1, 3.4, 6.12, 8.3, F.2.5, F.2.9 | yes, six headings | yes (unchanged citation; folder unchanged since `0c812c7`) | — |
| §3.2 | GlobalGaloisDeformations §§3.7, 3.8 | yes | yes: presentation over the local rings; dimension lower bound (unchanged citation, folder unchanged) | — |
| §3.2 | CompletedCohomologyAndLocalGlobalCompatibility §6.2 | yes | yes: Böckle's `R = T` for the completed Hecke algebra (unchanged citation, folder unchanged) | — |
| §3.2 | GL2ModularityLifting §§8.7, 8.8 | yes | yes: modularity lifting for de Rham lifts at odd `p`, `p = 3` included (unchanged citation, folder unchanged) | — |
| §3.2 | DeformationAndDerivedPatchingAlgebra §§3.1, 3.4 | yes | yes: depth; regular-sequence ideals and complete intersections (unchanged citation, folder unchanged) | — |

- Source locators checked against the text: 2 re-read for the changed item (FW Assumption 2.1, p. 17, FW line 923; "modular (hence odd)" at FW line 855); the eight FW locators of §3.2 stand as read at `0c812c7`. Of the fifteen seeded targets only §3.2 lies in a changed passage; the README flags no locator as unverified.
- Library declarations opened: Mathlib `IsRegularLocalRing` (`Mathlib/RingTheory/RegularLocalRing/Defs.lean`) and `IsReduced` (`Mathlib/Algebra/GroupWithZero/Basic.lean`), both named on the changed *Needs:* line, exist at the pin.
- Cross-roadmap citations resolved: 14 section ids on the changed line, all found at this head; §§AG2.2.1, AG2.2.4, AG2.5.4, AG2.6.3 and §§S6.1–S6.5 found for the description's clauses.
- Automatic checks: all pass on this head; the only notes are the bare `import Mathlib` and the inherited gaps (C01). Dependency check: `depcheck: 28 roadmaps, 148 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing (its docstring names each headline and the carrier it lacks), so there is no signature to compare and no one-tactic probe to run.
- Pull request text: title, the opening paragraph, the entry for this roadmap, the closing context paragraph and the merge-order block read against the head. "against `main` it changes 87 READMEs" matches (87 README files in the diff against `main`). "No layer is divided" matches (0 headings added). The quoted description is cut inside the shared-folders list; what follows the cut was not read.
- Overlap: #5289 changes this README and a three-way merge from the common base `66d1f26` conflicts in two hunks (Layer 1's Dependencies, line 572, and the adjacent scope-table rows near line 2218); the description lists #5289 under this folder and states that whichever merges second is rebased onto the first, so the order is stated. #5417 merges cleanly. No cited id is dropped by an open pull request; this pull request drops no id.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; shared objects are the SU and FW divisibilities and Nakamura's zeta morphism (owner: this roadmap, §§1.11, 2.21, 3.7–3.9) and the general Beilinson–Flach classes (owner: BeilinsonFlach; §§2.15–2.16 here are the CM specialization). The change touches none.

Source independence: changed passages only; the change adds one citation item and deletes one anchor line, so 0 passages of prose were there to compare with a source; largest share FW, 44 of 178 linked locators (as counted at `0c812c7`); contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; the changed citations feed §1.8 (SU Thm 7.1.1), §2.6 (CLW Thm 8.2.1) and §3.2 (FW Prop. 2.4). Rests on the README and FW pp. 17–20.

## Not verifiable

- HLTT Corollary 7.14 and BLGGT Theorem 2.1.1, the sources of the cited §§AG2.5.4 and AG2.6.3, are not among the texts held for this roadmap; the supplier's statements were read, their sources were not.
- Edixhoven's weight theorem (FW's reference [31] in the proof of Prop. 2.4) is not held; the match with §S6.3 rests on FW's wording and on §S6.3 at this head.

## Source issues

- **Misprint** in FW at the proof of Proposition 2.4, p. 18: the source says the determinant ratio is congruent to a product of two inverses, and then names the residual determinant where the lift's is meant; it should be `(det ρ̄)⁻¹·det ρ̄_f ≡ 1`, with `(det ρ)⁻¹χ` valued in `1 + ϖO`; affects nothing.

## For the human reviewers

- none
