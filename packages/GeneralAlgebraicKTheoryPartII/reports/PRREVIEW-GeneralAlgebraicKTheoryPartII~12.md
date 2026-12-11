# Review of GeneralAlgebraicKTheoryPartII (pull request #5314 at a493cbc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `4b6d70e`, and a reading of the pull request's title and description against this head. The change repairs the previous small correction on §6.3: the last step of the route now passes from T(n)- to K(n)-localization through BordismFormalGroups F6.4 and §4.19, and the Needs line and Layer 6's Dependencies name what the route uses; the step agrees with Yuan's proof and with the cited sections. No finding. There are two small corrections (the description does not mention this last change to §6.3; the fifteen supplier gaps inherited from `main`) and one format note, none blocking; the humans are asked only to note that the source with the largest share of the locators could not be read.

## C01 — The description does not say that §6.3's route and Needs now rest on BordismFormalGroups F6.4 and on §§4.4, 4.19 and 4.24

The note "Two inputs that GeneralAlgebraicKTheoryPartII §6.3 now states itself" lists the changes to §6.3 down to the entries of its Needs line ("a bare "EllipticCohomology E2" entry … is dropped"), and it was written before the last change. At this head the route of §6.3 (line 1648) ends "as R^sh_𝔭 is T(n+1)-acyclic and T(n)- and K(n)-localization agree on p-local complex-orientable rings (BordismFormalGroups F6.4 with §4.19)", its Needs line (line 1662) gains §4.24, §4.4, §4.19 and BordismFormalGroups F6.4, and Layer 6's Dependencies (line 1739) read "BordismFormalGroups F1–F3, F6.2 and F6.4". A reader of the description learns of none of this, and F6.4 is a section of BordismFormalGroups that Layer 6 did not use on `main`.

A sentence at the end of that note would do: "The last step of the route, from purity's `T(n)`-localization of the strict henselization to its `K(n)`-localization, cites BordismFormalGroups F6.4 with §4.19; §6.3's Needs line gains §§4.4, 4.19, 4.24 and F6.4, and Layer 6's Dependencies gain F6.4." The rest of what the title and description say of this folder agrees with the head (rows under Verified sound).

## C02 — Untouched text: the README keeps fifteen supplier gaps inherited from `main`

README, the Needs lines of Layers 2, 3, 6, 7 and 9, §8.6 and the subsections of `## Exact supplier contracts`. The tokens gap:multiplicative-postnikov, gap:nilpotent-kzero, gap:spectral-etale-descent, gap:spectral-strict-henselian-detection, gap:suslin-algebraically-closed-comparison, gap:elliptic-level-three-galois, gap:elliptic-spectral-affineness, gap:localizing-nisnevich-descent, gap:localizing-derived-blowup, gap:abstract-blowup-noetherian-approximation, gap:abstract-blowup-platification-domination, gap:kh-simplicial-model, gap:kh-regular-comparison, gap:kv-relative-comparison and gap:kh-nilpotent-invariance were on `main` and this change leaves them as they were (it closes six others). For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier, or in this roadmap when the supplier cannot own it (as the description explains for the level-three Galois extension), and cite that section.

## N01 — Untouched text: the README's locators carry line numbers of text extractions

README throughout (for example "yuan line 58, Theorems A and C" at the head of §6.3). "<source id> line N" points into a file readers do not have; each such locator also gives the theorem and the printed page, so dropping "line N" loses nothing. The text this change adds carries none.

## Previous findings

- The previous report (at `4b6d70e`) had no finding (R); its other remarks:
- C01 (last step of §6.3's route) — repaired: "has nonzero T(n+1)-local K by purity, as R^sh_𝔭 is T(n+1)-acyclic and T(n)- and K(n)-localization agree on p-local complex-orientable rings (BordismFormalGroups F6.4 with §4.19)"; Needs and Dependencies name F6.4.
- C02 (fifteen inherited supplier gaps) — not repaired: untouched text; C02 above.
- N01 (line numbers of extractions in locators) — not repaired: untouched text; N01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.3 route, last step (changed) | N=R^sh_𝔭, R=E_(n+1)^tCp; n=1 | Purity: L_T(n+1)K(N)≃L_T(n+1)K(L_(T(n)∨T(n+1))N); N T(n+1)-acyclic, so the ring is L_T(n)N. F6.4: L_n^fN≃L_nN; §4.19 on L_nN: L_T(n)N≃L_K(n)N | sound; yuan lines 348–351 (proof of Theorem A, p.9) |
| "R^sh_𝔭 is T(n+1)-acyclic" (changed) | E_(n+1) is K(n+1)-local, so T(n+1)-local | §4.24: L_T(n+1)(E_(n+1)^tCp)=0; R^sh_𝔭 is an R-module, so T(n+1)⊗R^sh_𝔭=(T(n+1)⊗R)⊗_R R^sh_𝔭=0 | sound |
| L_T(n)N is T(n+1)-acyclic (needed for two-height localization = L_T(n)) | N as above | L_T(n)N is an N-algebra, so T(n+1)⊗L_T(n)N=0; N→L_T(n)N is a T(n)∨T(n+1)-equivalence to a local object | sound |
| "agree on p-local complex-orientable rings" | MU-module vs ring telescope T(n) | complex orientable ⇒ homotopy MU_(p)-module ⇒ F6.4 applies; for T(n) itself the comparison is the telescope conjecture, not claimed | sound; scope stated correctly |
| "height above n is excluded by L_K(n+1)R=0" (Needs now names its inputs) | R=E_(n+1)^tCp | §4.24 gives T(n+1)⊗R=0; §4.4 (R a ring, n+1≥1) gives K(n+1)⊗R=0 | sound; yuan line 364 (Lemma 4.6) |
| §6.3 theorem (headline; statement unchanged) | n=1, E₁=KU_p | lower bound L_T(2)K(KU_p)≠0 through E₂^tCp and the map E₁→L_K(1)R^sh_𝔭 | sound |
| Description: "14 gap declarations become ordinary citations" | gap slugs at merge base minus head, per consumer | this folder 6, ChromaticHomotopyTheory 2, InverseGalois…PartII 4, HermitianKTheory… 1, IndexTheory 1; total 14 | agrees |
| Description: EllipticCohomology row "GeneralAlgebraicKTheoryPartII (all six)" | E2 item 6, E3 item 1, E5 items 1–3, E6 item 1 | cited at README §§4.26–4.32, 6.1a–6.3, 8.4–8.6 and in the contracts; six slugs gone, fifteen remain | agrees |
| Description: "19 new units in 5 supplier roadmaps" | the table's rows | 7+2+6+2+2=19; 11 close gaps, 8 keep tokens | agrees |

The rows for untouched statements stand as in the previous review, of `4b6d70e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 | BordismFormalGroups F6.4 | yes | yes | item 1: L_n^fN≃L_nN for a homotopy MU_(p)-module N, "without equating L_n^f and L_n globally"; on `main`, untouched by this pull request |
| §6.3 | §4.19 (this roadmap) | yes | yes | L_T(n)X→L_K(n)X an equivalence for L_n-local X; its own Needs cite F6.4 |
| §6.3 | §4.24, §4.4 (this roadmap) | yes | yes | T(n)-local Tate vanishing for finite groups; T(n)⊗R=0 iff K(n)⊗R=0 for rings, n≥1 |
| §6.3 | BordismFormalGroups F1.5, F2.1; EllipticCohomology E2 items 2–3 and 6; RefinedTraceMethods §§2.3, 2.9; AInfCohomology §AI.7.2; KTheoryFiniteLocalFields §§1.6, 6.5a; Mathlib `HenselianLocalRing`, `IsSepClosed` | yes | yes | entries unchanged since `4b6d70e`, resolved there; the two spectral statements stay the inherited gaps the line names |
| Layer 6 Dependencies | BordismFormalGroups F1–F3, F6.2 and F6.4 | yes | yes | mirrors the Needs lines of §§6.1a–6.3 |

- Source locators checked against the text: 2 (yuan, end of the proof of Theorem A, p.9, where the T(n)/K(n) comparison for BP-modules is used; yuan Lemma 4.6, p.9).
- Cross-roadmap citations resolved at this head: BordismFormalGroups F6.4 (read at its item 1); the supplier contract "From BordismFormalGroups" already names F6.3–F6.4.
- Record: headings 0 removed, 0 added; 10 layers kept with their titles; Lean declarations unchanged.
- Seeded sample: none of the fifteen targets (§§3.3, 3.6, 4.14, 4.21, 4.28, 4.31, 4.37, 4.41, 4.43, 5.2, 6.1, 7.5, 7.6, 7.10, 9.4) lies in the changed passages or is cited by them.
- Automatic checks: every check passed. Dependency check, my run: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`. Nothing changed outside the pull request's own folders.
- Elaboration: `lake env lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else; `Suggested.lean` is unchanged, so the earlier `#check` comparison and one-tactic probe stand. The three names reported as found nowhere (README line 1008) are declared at lines 137, 157 and 175.
- The pull request's text: read whole against the change to this folder (63 lines against the merge base, no heading or declaration removed). The sentences about this folder agree with the head except for the omission in C01. Downstream-use check: not run (incremental).

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups. Agreement of finite and Johnson–Wilson localization on MU_(p)-modules: BordismFormalGroups F6.4, cited. T(n)- versus K(n)-localization on L_n-local spectra: §4.19 here. Morava E-theory at every height: EllipticCohomology E2 item 6. Faithful TMF[1/3]→TMF(3): ChromaticHomotopyTheory §5.1, downstream, so the contract stays. The seven open pull requests whose heads conflict with this README are ordered after this one in the description's shared-folder list.

Source independence: changed passages only. 1 passage (the added clause of §6.3's route) compared with 1 source (yuan, proof of Theorem A, p.9), none shared beyond the names of the localizations. Largest share: lmmt, not readable (settled as uncertified). Arrangement not compared: no layer added, removed or reordered.

Research link: the headline targets are Land–Mathew–Meier–Tamme's purity theorem and Theorem A (2024), the redshift lower bounds of Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent results of Clausen–Mathew–Naumann–Noel (2020, 2024). This rests on the README's overview and §§4.46, 5.5, 6.3–6.5, and on yuan §4, which I read.

## Not verifiable

- Hovey's Corollary 1.10 (the comparison for BP-modules that Yuan cites at this step): not in the roadmap's sources; the README cites BordismFormalGroups F6.4 for it, which I read.
- The seeded sample targets lie in untouched text that the change does not affect and were not reread this round.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators and is cited by locator only (settled as uncertified). The wording and arrangement checks could not compare the roadmap with it.
