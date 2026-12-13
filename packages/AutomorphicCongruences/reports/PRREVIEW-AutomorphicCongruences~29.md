# Review of AutomorphicCongruences (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `66d1f26`. The change narrows eight supplier citations from layers to sections (AutomorphicGaloisRepresentationsPartII §§AG2.5.4 and AG2.6.3, SerreModularityByCompatibleSystems §S6.3). Each cited section exists at this head and states what §§1.8, 2.6 and 3.2 take from it, with hypotheses that cover the use, so no stated result changes and there are no findings. There are three small corrections, none blocking: the conversion is uneven (eleven citations that name one section's title are still layer citations, so the description overstates it for this README); §3.2's *Needs:* line does not list the §S6.3 its text now names; and, in untouched text, the twenty-one supplier gaps inherited from `main`. There is one format note on untouched text and nothing for a human to decide.

## C01 — Eleven citations that name one section's title are still layer citations, so the description's sentence on this does not hold for this README

The description says that "Citations elsewhere that name a single section's title or object now name that section". In this README the change narrows eight such citations, but eleven stay layer citations. "Layer AG2.2 (geometric existence in the Shin-regular range)" is §AG2.2.1 and appears three times, at lines 509, 572 and 2285. "Layer AG2.2 (Galois assembly for discrete unitary transfer)" is §AG2.2.4 and appears five times, at lines 509, 572, 714, 1101 and 2285. "Layer AG2.6 (polarized admissibility at the coefficient prime)" is §AG2.6.3 and appears three times, at lines 572, 1101 and 2285. Lines 572 and 2285 are lines this change edits: each now names §AG2.5.4 and still names Layer AG2.6. The Dependencies of Layer 1 and the contract with AutomorphicGaloisRepresentationsPartII therefore cite at a coarser grain than §1.8's *Needs:* line, which says §AG2.6.3. Every one of these citations is still true, since a layer citation covers its sections. One fix would be to write §AG2.2.1, §AG2.2.4 and §AG2.6.3 at those eleven places. The other would be to say in the description that only some citations in this README were narrowed.

## C02 — §3.2 now names SerreModularityByCompatibleSystems §S6.3 as an input, but its *Needs:* line does not list it

In §3.2, the hypothesis paragraph at line 1146 calls the existence of a classical point of the Serre weight an input and cites §S6.3 for it. The section's *Needs:* line, at line 1156, lists no section of SerreModularityByCompatibleSystems. So someone who schedules §3.2 from its *Needs:* line misses this supplier. The Dependencies of Layer 3, at line 1389, record it only as Layer S6. `main` had the same gap, with "Layer S6" in place of §S6.3. The fix is to add "SerreModularityByCompatibleSystems §S6.3" to §3.2's *Needs:* line.

## C03 — Untouched text: README, Layers 0–7 and the supplier contracts: twenty-one supplier gaps inherited from `main` are still declared

Each of these gaps leaves a statement this roadmap uses with no owner: `gap:divisorial-char-ideal`, `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent`, `gap:gl2-essential-vectors` and `gap:paskunas-p3-freeness`. This change adds none and removes none. Three of the lines it edits (509, 572 and 714) carry `gap:unitary-galois-imaginary-quadratic` over unchanged. The fix is the same for each: state the statement in the named supplier as a new section at the end of the layer its contract names, and cite that section; or state it in this roadmap if it is special to it. The open pull request #5289 already closes `gap:paskunas-p3-freeness` through PadicLocalLanglandsForGL2Qp §6.12.

## N01 — Untouched text: README, line 885: the anchor line before §2.15 keeps an old heading id that no roadmap links to

Nothing on `main` or at this head links to `#215-λ-adic-beilinsonflach-classes-for-a-hida-family-and-the-cm-family`, so the line can go. #5289 removes it already.

## Previous review

The previous review of this folder, made at another pull request's head, had no findings. Its one small correction was the inherited supplier gaps. It is not repaired: twenty-one distinct gap tokens stand at this head, as at the merge base. It is restated as C03, a remark on untouched text.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.8 ← AutomorphicGaloisRepresentationsPartII §AG2.5.4 (good-place polynomial) | Frobenius eigenvalues 1, 2, 3, 4; `v ∣ p` | supplier: `X⁴−10X³+35X²−50X+24`; §1.8: `1−10X+35X²−50X³+24X⁴ = X⁴P(1/X)`; trace 10 both; `v ∣ ℓ = p` excluded, `p ∈ S` | consistent | none |
| Frobenius direction across §1.8 and §AG2.5.4 | cyclotomic character at `ℓ = 5` | arithmetic Frobenius ↦ 5, geometric ↦ 1/5; supplier uses geometric, SU its own convention | the dictionary is in Conventions; same supplier content as the old citation | none |
| §1.8 and §2.6 ← §AG2.6.3 (crystalline at spherical `v`) | `Π_p = Ind(χ₁⊗χ₂)` unramified, Satake ratio `α/β = p^{±1}` and `≠ p^{±1}` | `p^{±1}`: reducible, Steinberg piece Iwahori-only, semistable; otherwise irreducible spherical, crystalline; §2.6 forces `≠ p^{±1}` | supplier covers the use | none |
| §1.8 field: imaginary quadratic `K` against AG2.2/AG2.6 | `[K⁺:ℚ] = 1` | §AG2.6.3: any CM field, `K` included; §AG2.2.1 existence needs `[F⁺:ℚ] ≥ 2`, `1 < 2` | descent over `K` is the declared gap, as the contract says | C03 |
| §3.2 ← SerreModularityByCompatibleSystems §S6.3 | `p = 3`, `p = 5`; FW Assumption 2.1(1) | abs. irreducible on `G_ℚ(√p*)` ⇒ on `G_ℚ`; modular ⇒ odd (FW p. 16); FW Lemma 2.2 weights `1+pa+b`, `p = 3`: 2, 3, 6 ≤ `p²−1 = 8` | §S6.3's hypotheses hold; it gives FW Prop. 2.4's Serre-weight form | C02 |
| §3.2 at `p = 2` | `p = 2` | §3.2 assumes `p` odd; FW's square root in `1+ϖO` needs `p` odd; §S6.3 also covers `p = 2`, unused | consistent | none |
| Description: single-section citations "now name that section" | every Layer AG2/S6 citation in the README | 8 narrowed (509 ×2, 572, 714, 1146, 2220, 2285, 2357); 11 not (§AG2.2.1 ×3, §AG2.2.4 ×5, §AG2.6.3 ×3) | partly true for this README | C01 |
| Record (layers and items) | merge base against head | 9 layers both sides; 0 headings removed or added; 0 Lean declarations changed | kept | none |
| Inherited gaps | gap tokens, merge base and head | 21 distinct both sides; none added or removed | inherited | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes (head = `main`) | yes: unramified off the excluded set, `det(X−r(Frob_v))` the Hecke polynomial | over CM fields; descent to `K` is the gap |
| §1.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: de Rham, crystalline at spherical `v` | the ordinary filtration comes from the gap's statement |
| §1.8 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 (two titles) | yes: §§AG2.2.1, AG2.2.4 | yes | C01 |
| §1.8 | IntegralHeckeAndGaloisDeterminants §§4.1, 4.2 | yes | yes: determinant gluing and interpolation | unchanged citation |
| Layer 1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes | yes | Layer AG2.6 kept: C01 |
| §2.6 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: crystalline for unramified principal series | — |
| §2.6 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 (Galois assembly) | yes: §AG2.2.4 | yes | C01 |
| §2.6 | GL2ModularityLifting §§8.7, 8.8, 10.5 | yes | yes: de Rham lifting, Pan's theorem with residual modularity | unchanged citation |
| §3.2 | SerreModularityByCompatibleSystems §S6.3 | yes (added by this pull request's sectioning of Layer S6) | yes: newform of weight `k(ρ̄)`, level `N(ρ̄)` | not in §3.2's *Needs:*: C02 |
| §3.2 | LocalGaloisDeformationRings §§1.1, 3.4, 6.12, 8.3, F.2.5, F.2.9; GlobalGaloisDeformations §§3.7, 3.8; CompletedCohomologyAndLocalGlobalCompatibility §6.2; DeformationAndDerivedPatchingAlgebra §§3.1, 3.4 | yes (headings on `main`) | subjects match: local and global deformation rings, Böckle's R = T, complete intersections | unchanged *Needs:* line |
| §3.2 | GL2ModularityLifting §§8.7, 8.8 | yes (file same as on `main`) | yes: odd `p`, 3 included; `ρ̄ ≅ ρ̄_f`, `ρ̄` abs. irreducible on `G_ℚ(√p*)` (FW Assumption 2.1(1)); de Rham, weights `{0, k−1}` ⇒ `ρ_g`, weight `k`: ordinary and crystalline-short points classical | pointwise, under that roadmap's LL1–LL3, CC4–CC5; unchanged *Needs:* line |
| Scope table; contract with SerreModularityByCompatibleSystems | §S6.3 | yes | yes: Serre's conjecture, strong form | — |
| Contract with AutomorphicGaloisRepresentationsPartII | §AG2.5.4 | yes | yes | — |

- Source locators checked against the text: 3, all in FW (§2.1, p. 16, modular hence odd; Assumption 2.1 and Lemma 2.2, p. 17; proof of Prop. 2.4, p. 18). Seeded sample: none of the fifteen targets lies in a changed or affected passage. The README flags no locator as unverified.
- Supplier text read at this head: §§AG2.5.4 and AG2.6.3 in full and the headings of Layer AG2.2 (the file is the same as on `main`); SerreModularityByCompatibleSystems §§S6.1–S6.5, with `main`'s unsectioned Layer S6 for comparison; the opening statements of IntegralHeckeAndGaloisDeterminants §§4.1–4.2 and GL2ModularityLifting §§8.7 and 10.5.
- Library declarations opened: none, since the change names none. `Suggested.lean` is unchanged and declares nothing, so there is nothing for `#check` or a one-tactic probe.
- Automatic checks: the only hits were the inherited gaps and the anchor line at 885 (C03, N01). Dependency check: `depcheck: 35 roadmaps, 177 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean` exits 0 with no message. No file outside the pull request's own folders changed. A trial merge of this head with `main` (`ded20da`) is clean.
- Overlap: the open pull request #5289 conflicts with this one in this README at one place only: the adjacent rows of the scope table at lines 2219–2220 (a three-way merge of the two READMEs leaves one conflict hunk). The description states the rule that whichever merges second is rebased onto the first. #5417 merges cleanly. No cited id is dropped by an open pull request.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII and BeilinsonFlach. Shared objects: the SU and FW reverse divisibilities and Nakamura's zeta morphism, owned by this roadmap (§§1.11, 2.21, 3.7–3.9) and consumed by ModularIwasawaMainConjectures; the general Beilinson–Flach classes, owned by BeilinsonFlach, whose CM specialization is §§2.15–2.16 here. The change touches none of them.
- Pull request text: the title, the prose and the summary of this folder were read against the diff. The count of 87 READMEs matches the head. The note that AutomorphicGaloisRepresentationsPartII is cited by `main`'s ids matches §§AG2.5.4 and AG2.6.3. The single-section sentence holds only in part (C01). The downstream-use check was not run, because this is a review of the change.

Source independence: changed passages only. Of the 7 changed lines, one sentence (§3.2's input paragraph) has a source passage, FW's proof of Prop. 2.4, p. 18; compared, they share no run of more than two words. The other changed lines are citations. Largest share: FW, 44 of 178 linked locators. Contents were not compared, since no layer was added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014) and Fouquet–Wan (2021). The changed citations feed §1.8's GU(2,2) pseudo-character (SU Thm 7.1.1, Prop. 7.2.1), §2.6's CAP exclusion (Castella–Liu–Wan 2021, Thm 8.2.1) and §3.2's R = T (FW Prop. 2.4). This rests on README §§1.8, 2.6 and 3.2 and on FW p. 18.

## Not verifiable

- HLTT Corollary 7.14 and BLGGT Theorem 2.1.1, the sources of the newly cited §§AG2.5.4 and AG2.6.3, are not among the cached texts. The supplier's statements were read; their sources were not.
- Edixhoven's weight theorem, which FW cites as [31] in the proof of Prop. 2.4, is not cached. The match with §S6.3 rests on FW's own wording and on §S6.3 at this head.

## Source issues

- **Misprint** in FW at the proof of Proposition 2.4, p. 18: the congruence for `(det ρ)⁻¹χ` writes the inverse of `det ρ̄_f` where `det ρ̄_f` is meant, and the next sentence writes `det ρ̄` for `det ρ`; it should be `(det ρ̄)⁻¹ det ρ̄_f ≡ 1`, and `(det ρ)⁻¹χ` takes values in `1 + ϖO`; affects nothing.

## For the human reviewers

- none
