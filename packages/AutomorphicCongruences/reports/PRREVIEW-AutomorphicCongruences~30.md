# Review of AutomorphicCongruences (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `66d1f26`. The change narrows eight supplier citations from layers to sections (AutomorphicGaloisRepresentationsPartII §§AG2.5.4 and AG2.6.3, SerreModularityByCompatibleSystems §S6.3); each cited section exists at this head and states what §§1.8, 2.6 and 3.2 take from it, with hypotheses that cover the use, and §3.2's locators into Fouquet–Wan were read at the text, so no stated result changes and there are no findings. The folder is the same as at the head the previous review read, so its three small corrections stand, none blocking: eleven citations that name one section's title are still layer citations, so the description overstates the conversion for this README; §3.2's *Needs:* line does not list the §S6.3 its text names; and, in untouched text, the twenty-one supplier gaps inherited from `main`. There is one format note on untouched text and nothing for a human to decide.

## C01 — Eleven citations that name one section's title are still layer citations, so the description's sentence on this does not hold for this README

The description says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it has no entry for this roadmap. In this README the change narrows eight such citations and leaves eleven. "Layer AG2.2 (geometric existence in the Shin-regular range)" is §AG2.2.1 and stands three times (lines 509, 572, 2285). "Layer AG2.2 (Galois assembly for discrete unitary transfer)" is §AG2.2.4 and stands five times (lines 509, 572, 714, 1101, 2285). "Layer AG2.6 (polarized admissibility at the coefficient prime)" is §AG2.6.3 and stands three times (lines 572, 1101, 2285). Lines 572 and 2285 are lines this change edits: each now names §AG2.5.4 and still names Layer AG2.6, so Layer 1's Dependencies and the contract with AutomorphicGaloisRepresentationsPartII cite more coarsely than §1.8's own *Needs:* line, which says §AG2.6.3. Likewise line 2357 now imports §S6.3 and two sentences later says the residual modularity "comes from Layer S6".

Every one of these citations is true, since a layer citation covers its sections. Either write §AG2.2.1, §AG2.2.4 and §AG2.6.3 at those eleven places (and §S6.3 in the last sentence of line 2357), or add an entry for this roadmap to the description saying that only its citations of AG2.5, of AG2.6 in §§1.8 and 2.6, and of S6 in §3.2, the scope table and the contract were narrowed.

## C02 — §3.2 names SerreModularityByCompatibleSystems §S6.3 as an input, but its *Needs:* line does not list it

The hypothesis paragraph of §3.2 (line 1146) calls the existence of a classical point of the Serre weight an input and now cites §S6.3 for it; this is the step with which the proof of FW Prop. 2.4, p. 18, begins. The section's *Needs:* line (line 1156) lists no section of SerreModularityByCompatibleSystems, so someone who schedules §3.2 from that line misses the supplier; Layer 3's Dependencies (line 1389) record it only as Layer S6. `main` had the same omission with "Layer S6" in the text. Add "SerreModularityByCompatibleSystems §S6.3" to §3.2's *Needs:* line.

## C03 — Untouched text: README, Layers 0–7 and the supplier contracts: twenty-one supplier gaps inherited from `main` are still declared

Each leaves a statement this roadmap uses with no owner: `gap:divisorial-char-ideal`, `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent`, `gap:gl2-essential-vectors` and `gap:paskunas-p3-freeness`. This change adds none and removes none; three of the lines it edits (509, 572, 714) carry `gap:unitary-galois-imaginary-quadratic` over unchanged. The repair is the same for each: state the statement in the named supplier as a new section at the end of the layer its contract names and cite that section, or state it in this roadmap if it is special to it. The open pull request #5289 removes `gap:paskunas-p3-freeness` from this README at its head.

## N01 — Untouched text: README, line 885: the anchor line before §2.15 keeps an old heading id that no roadmap links to

Nothing on `main` or at this head links to `#215-λ-adic-beilinsonflach-classes-for-a-hida-family-and-the-cm-family`, so the line can go; #5289 removes it at its head.

## Previous review

The previous review of this folder, at `233ef48`, had no findings. The folder has not changed since (the two later commits touch other folders), so its small corrections are not repaired and are restated: C01 (line 572 still reads "Layer AG2.6 (polarized admissibility at the coefficient prime)"), C02 (line 1156 still lists no section of SerreModularityByCompatibleSystems), C03 (twenty-one gap tokens at this head, as at the merge base) and N01 (the anchor line at 885 stands). None blocks.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.8 ← AutomorphicGaloisRepresentationsPartII §AG2.5.4 (good-place polynomial) | Frobenius eigenvalues 1, 2, 3, 4; `v ∣ p` | supplier, monic: `X⁴−10X³+35X²−50X+24`; §1.8 Check, reciprocal: `1−10X+35X²−50X³+24X⁴`; trace 10 on both; `v ∣ ℓ` excluded by supplier | consistent | none |
| §1.8 and §2.6 ← §AG2.6.3 (crystalline at spherical `v ∣ ℓ`) | `π_v` spherical; `π_v` Iwahori-fixed only | supplier: spherical ⇒ crystalline, Iwahori ⇒ semistable; §§1.8, 2.6 use only the unramified case | supplier covers the use | none |
| §1.8 base field against Layer AG2.2 | imaginary quadratic `K`, `[K⁺:ℚ] = 1` | §AG2.6.3: any CM `F`; contract: AG2.2 existence needs degree `≥ 2`, and `1 < 2` | descent to `K` is the declared gap | C03 |
| §3.2 ← SerreModularityByCompatibleSystems §S6.3 | `p = 3`, `p = 5`; FW Assumption 2.1(1) | abs. irreducible on `G_ℚ(√p*)` ⇒ on `G_ℚ`; §S6.3 needs odd, abs. irreducible; weight bound `p²−1`: 8, 24 | §S6.3 gives the weight-`k(ρ̄)` form FW Prop. 2.4's proof starts from | C02 |
| §3.2 at `p = 2` | `p = 2` | §3.2 assumes `p` odd; FW's square root of a `1+ϖO`-valued character needs `p` odd | consistent | none |
| §3.2 (seeded sample): FW locators | Prop. 2.4, Cor. 2.5, Prop. 2.6, Cor. 2.7, §1.2, §1.2.2 | printed pages read: 18, 19, 20, 20, 9, 14; README: 18, 19, 20, 20, 9, 14; Krull dimension 4 = relative 3 + 1 | all match | none |
| Description: single-section citations "now name that section" | every Layer AG2/S6 citation in the README | 8 narrowed (509 ×2, 572, 714, 1146, 2220, 2285, 2357); 11 not (§AG2.2.1 ×3, §AG2.2.4 ×5, §AG2.6.3 ×3) | partly true here | C01 |
| Record (layers and items) | merge base against head | 9 layers both sides; 0 headings removed or added; 0 Lean declarations changed | kept | none |
| Inherited gaps | gap tokens, merge base and head | 21 distinct slugs both sides | inherited | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes (file identical to `main`) | yes: unramified off the excluded set, `det(X−r(Frob_v))` the Hecke polynomial | over CM fields; descent to `K` is the gap |
| §1.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: de Rham, crystalline at spherical `v` | ordinary filtration comes from the gap's statement |
| §1.8 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 (two titles) | yes: §§AG2.2.1, AG2.2.4 | yes | C01 |
| §1.8 | IntegralHeckeAndGaloisDeterminants §§4.1, 4.2 | yes | yes (unchanged citation; read at the previous head, supplier file unchanged since) | — |
| Layer 1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes | yes | Layer AG2.6 kept: C01 |
| §2.6 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: crystalline for unramified `π_v` | — |
| §2.6 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 (Galois assembly) | yes: §AG2.2.4 | yes | C01 |
| §2.6 | GL2ModularityLifting §§8.7, 8.8, 10.5 | yes | yes (unchanged citation; supplier file unchanged since the previous head) | — |
| §3.2 | SerreModularityByCompatibleSystems §S6.3 | yes (this pull request sections Layer S6) | yes: newform of weight `k(ρ̄)`, level `N(ρ̄)`, for odd absolutely irreducible `ρ̄` | not in §3.2's *Needs:*: C02 |
| §3.2 | LocalGaloisDeformationRings §§1.1, 3.4, 6.12, 8.3, F.2.5, F.2.9 | yes, all six headings (folder identical to `main`) | yes: framed and universal rings, fixed-determinant rings, potentially semistable quotients, fixed-weight ordinary rings, low-weight crystalline ring formally smooth for `2≤k≤p` | unchanged citation |
| §3.2 | GlobalGaloisDeformations §§3.7, 3.8 | yes (folder identical to `main`) | yes: presentation over the local rings with `g = dim H¹_rel` generators; dimension lower bound for odd `p`, `p ∤ n` | unchanged citation; `n = 2`, `p` odd covers the use |
| §3.2 | CompletedCohomologyAndLocalGlobalCompatibility §6.2 | yes (folder identical to `main`) | yes: `R_{ρ̄,Σ} → T_{ρ̄,Σ}` an isomorphism for `p ≥ 3`, `ρ̄` modular, irreducible on `G_{ℚ(ζ_p)}`, two local shapes excluded | unchanged citation; its complete-intersection remark is unobstructed-only, which §3.2 says not to use |
| §3.2 | GL2ModularityLifting §§8.7, 8.8 | yes (folder unchanged by this pull request; same headings on `main` now) | yes: de Rham lifts with distinct weights of a modular `ρ̄` irreducible on `G_{ℚ(ζ_p)}` are modular, odd `p`, `p = 3` included | unchanged citation |
| §3.2 | DeformationAndDerivedPatchingAlgebra §§3.1, 3.4 | yes (folder unchanged by this pull request; same headings on `main` now) | yes: depth along short exact sequences; regular-sequence ideals, with `c` elements regular over a CM local ring iff the quotient has dimension `dim A − c` | unchanged citation |
| Scope table; contract with SerreModularityByCompatibleSystems | §S6.3 | yes | yes: Serre's conjecture, strong form | "Layer S6" kept in the contract's last sentence: C01 |
| Contract with AutomorphicGaloisRepresentationsPartII | §AG2.5.4 | yes | yes | — |

- Source locators checked against the text: 8, all in FW (Assumption 2.1 and Lemma 2.2, p. 17; Prop. 2.4 and the opening of its proof, p. 18, FW lines 986–990; Cor. 2.5, p. 19; Prop. 2.6 and Cor. 2.7, p. 20; §1.2, p. 9; §1.2.2, p. 14); printed page numbers agree with the README. Of the fifteen seeded targets only §3.2 lies in a changed passage; the README flags no locator as unverified.
- Supplier text read at this head: §§AG2.5.4 and AG2.6.3 in full and the headings §§AG2.2.1–AG2.2.5; SerreModularityByCompatibleSystems §§S6.2–S6.3 in full. Neither supplier file, nor this folder, differs from the head the previous review read.
- Library declarations opened: none; the change names none. `Suggested.lean` is unchanged and declares nothing, so there is nothing to `#check` or probe.
- Automatic checks: the only hits are the inherited gaps and the anchor line at 885 (C03, N01). Dependency check: `depcheck: 35 roadmaps, 177 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean` exits 0 with no message. The pull request changes 87 READMEs, all in its own folders. A trial merge of this head with `main` (`c2df3bc`) is clean.
- Overlap: #5289 conflicts with this pull request in this README in one hunk, the adjacent scope-table rows at lines 2217–2223 (three-way merge of the two READMEs); the description's rule that whichever merges second is rebased onto the first covers it. #5417 merges cleanly. No cited id is dropped by an open pull request.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; shared objects are the SU and FW divisibilities and Nakamura's zeta morphism (owner: this roadmap, §§1.11, 2.21, 3.7–3.9) and the general Beilinson–Flach classes (owner: BeilinsonFlach; §§2.15–2.16 here are the CM specialization). The change touches none.
- Pull request text: the title, prose and summary read against the diff and the head. "against `main` it changes 87 READMEs" matches; the note that AutomorphicGaloisRepresentationsPartII is cited by `main`'s ids matches §§AG2.5.4 and AG2.6.3; the single-section sentence holds only in part (C01). The downstream-use check is not run in a review of the change.

Source independence: changed passages only; 1 passage (§3.2's input sentence) compared with 1 source, FW proof of Prop. 2.4, p. 18, no run of more than two words shared; the other changed lines are citations. Largest share FW, 44 of 178 linked locators; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; the changed citations feed §1.8 (SU Thm 7.1.1), §2.6 (CLW Thm 8.2.1) and §3.2 (FW Prop. 2.4). Rests on the README and FW pp. 17–20.

## Not verifiable

- HLTT Corollary 7.14 and BLGGT Theorem 2.1.1, the sources of the cited §§AG2.5.4 and AG2.6.3, are not among the texts held for this roadmap; the supplier's statements were read, their sources were not.
- Edixhoven's weight theorem (FW's reference [31] in the proof of Prop. 2.4) is not held; the match with §S6.3 rests on FW's wording and on §S6.3 at this head.

## Source issues

- **Misprint** in FW at the proof of Proposition 2.4, p. 18: the source says the determinant ratio is congruent to a product of two inverses, and then names the residual determinant where the lift's is meant; it should be `(det ρ̄)⁻¹·det ρ̄_f ≡ 1`, with `(det ρ)⁻¹χ` valued in `1 + ϖO`; affects nothing.

## For the human reviewers

- none
