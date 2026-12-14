# Review of BaseChangeAndGaloisRepresentationsForUnitaryGroups (pull request #4629 at 84083f4)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 58 changed lines since `66d1f26`. The change replaces layer labels of AutomorphicGaloisRepresentationsPartII by section ids on 29 lines; the folder is the same as at the head read last time. Each of the ten ids it introduces was opened again on main: it exists under the title this README gives it and states what the citing sentence uses, so no stated result changes and there is no finding. Accepted, with two small corrections and one format note, none blocking, all three carried over unrepaired: the description has no entry for this roadmap although thirteen single-section citations stay layer labels, and the *Needs:* line of 16.1 omits the §AG2.0.8 its route uses. Three facts are left for the human reviewers.

## C01 — The description gives no entry for this roadmap, though thirteen of its citations that name one section stay layer labels

The description says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise". No entry below names this roadmap, so a reader takes its rewrite to be complete. At this head thirteen citations in its README still give a layer label with the title of one section (the list is in N01), five of them on lines the change rewrote (lines 25, 812, 1034, 1077, 1101). The smallest repair is to finish the rewrite (N01). Otherwise add an entry: "BaseChangeAndGaloisRepresentationsForUnitaryGroups: no layer is divided. Its citations of AutomorphicGaloisRepresentationsPartII name §§AG2.0.4, AG2.0.6, AG2.0.8, AG2.3.1, AG2.3.8, AG2.5.1, AG2.6.3, AG2.6.10, AG2.7.14 and AG2.7.15; its other citations of that roadmap stay layer citations, among them those that name the titles of §§AG2.2.3–AG2.2.5, AG2.5.2 and AG2.5.3."

## C02 — The *Needs:* line of 16.1 omits the AutomorphicGaloisRepresentationsPartII section its route uses for uniqueness

The route of 16.1 (line 1034) takes the uniqueness of a semisimple attached representation from AutomorphicGaloisRepresentationsPartII §AG2.0.8, which this change now cites by its id. The *Needs:* line below it (lines 1039–1041) lists 14.1, AG2.2, AG2.3, §AG2.5.1, §AG2.6.3, EndoscopicTransferAndUnitaryTraceComparison §6.29 and AutomorphicFormsOnReductiveGroups §§7.4–7.5, but no item of Layer AG2.0. The layer's Dependencies (line 1069) do name AG2.0, so the build order is not affected, but an implementer working from the *Needs:* line alone would not see §AG2.0.8. Add "AutomorphicGaloisRepresentationsPartII §AG2.0.8 *A Galois representation attached to `π` at the good places* (uniqueness)" to that line.

## N01 — Thirteen citations still name one section of AutomorphicGaloisRepresentationsPartII by its layer label

With the id each title carries on main:
- line 25: AG2.2 *Twisting…* (§AG2.2.3), AG2.0 *A Galois representation attached to `π` at the good places* (§AG2.0.8), AG2.6 *Polarized admissibility…* (§AG2.6.3);
- lines 737, 747, 1034: AG2.2 *Twisting…* (§AG2.2.3);
- lines 739 and 747: AG2.5 *Caraiani's full away-prime compatibility* (§AG2.5.3);
- lines 739–740: AG2.0 *The `l`-adic character* (§AG2.0.4);
- lines 803, 812 and 903: AG2.2 *Attachment under cuspidal solvable base change* (§AG2.2.5);
- lines 803 and 813: AG2.5 *Varma's semisimplified comparison…* (§AG2.5.2);
- line 1037: "AG2.2's discrete assembly" (§AG2.2.4);
- lines 1077 and 1101: AG2.6 *Full polarized local–global compatibility at `ℓ`* (§AG2.6.10).

Lines 1077 and 1101 pair a layer label and a section id in one sentence. The headings of AG2.5.2 and AG2.5.3 write the apostrophe as ’, this README as ', which may be why those titles were not matched. If every label becomes an id, the convention at line 21 ("A label AG2.k followed by a title in italics…") could say how a §AG2.k.n label reads instead.

## Previous findings

- The previous review (of this pull request at `233ef48`) raised no finding. The folder has not changed since that head, and neither have the suppliers it cites (AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensions, AutomorphicFormsOnReductiveGroups, PotentialAutomorphyInfrastructurePartII).
- Its C01 (description): not repaired. The sentence now carries "except where an entry below says otherwise", but no entry names this roadmap; raised again as C01 with the entry that would be right.
- Its C02 (*Needs:* of 16.1, lines 1039–1041): not repaired; the line still lists no item of AG2.0. Raised again as C02.
- Its N01 (thirteen layer labels): not repaired; the same thirteen stand at the same lines. Raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Global notation (line 25): existence, continuity, semisimplicity, uniqueness of `r_{ℓ,ι}(π)` via §AG2.3.1, AG2.2 twist, §AG2.0.8 | `n = 1`; `n = 2` unipotent competitor | `n = 1`: §AG2.3.1 says class field theory. Trivial and `[[1,m],[0,1]]` share `(X−1)²`, not isomorphic; §AG2.0.8 "uniqueness needs semisimplicity", README says semisimple | holds | none |
| 10.35, second Check of (d) (line 539) via §AG2.5.1 | `n = 1`, `χ(ϖ) = 2` unramified; `n = 2` Steinberg | χ: `rec^T(χ)` unramified, geometric Frobenius `↦ 2 = P_v` root. Steinberg: not spherical, `N ≠ 0`; §AG2.5.1 covers spherical `π_v` only | holds | none |
| 14.1 (lines 720–733) as the away-from-`ℓ` part of §AG2.7.14 | `n = 1`; `n ≥ 2` | `n = 1`: no premise. `n ≥ 2`: §AG2.7.14 carries `ExtremelyRegularIrreducibility n`; ModularityAndLanglandsExtensions §2.43 heading: irreducibility for density-one `l` | holds | none |
| 14.1 alternative route, twist step via §AG2.0.4 | `ψ = ‖·‖` over `ℚ`, `w = p ≠ ℓ` | §AG2.0.4: `r(‖·‖) = ε_ℓ`, `Art` geometric; `ε_ℓ(Frob_p^geom) = p⁻¹ = ‖p‖_p`; both sides `p⁻¹` | holds | none |
| 14.2, second route via §AG2.3.8 | `n = 2`, `π` induced from quadratic `K/E` | `η_{K/E}` self-twist; `BC_{K/E}(π) = χ ⊞ χ^σ` not cuspidal; §AG2.3.8 enlarges `M` to exclude self-twist extensions | holds | none |
| 15.1 via §AG2.6.10 and §AG2.6.3 | spherical `BC(π)_u`; `χ = ‖·‖` over `ℚ` at `ℓ` | §AG2.6.3: spherical ⇒ crystalline, Iwahori ⇒ full WD. `r = ε_ℓ`: `D_cris` Frobenius `ℓ⁻¹ = ‖ℓ‖_ℓ` | holds | none |
| 15.2 via §AG2.0.6 | `n = 2`, `w = 0`, `a_τ = (1,0)`, `a_{τc} = (0,−1)` | `HT_τ = {2,0}`; `HT_{τc} = {1,−1}`; formula `{w+n−1−h}` gives `{−1,1}`; equal | holds | none |
| 16.1 (lines 999–1002), contrast with §AG2.7.15 | trivial `Π`, `n = 2`; block count | §AG2.7.15: two blocks `n₁+n₂ = n`, `F⁺ ≠ ℚ`, no coefficient-prime comparison. 16.1: `Speh(1,2)` gives `1 ⊕ ε_ℓ⁻¹`, eigenvalues `{1, q}`; `P_w = (X−1)(X−q)` | holds | none |
| 16.1 *Needs:* line (C02) | route citations against items listed | Route: §AG2.3.1, AG2.2, §AG2.0.8, 14.1, §AG2.5.1, §AG2.6.3. *Needs:* has no AG2.0 item; Dependencies (line 1069) list AG2.0 | omission | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 25) | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes: unique continuous semisimple attached `r`, every CM field, `ℓ`, `ι`; polarized case by twist | id changed here |
| 10.35 (Check, line 539) | AutomorphicGaloisRepresentationsPartII §AG2.5.1 | yes | yes: spherical `π_v` gives unramified `rec^T` with the Hecke polynomial | id changed here |
| 10.35 | EndoscopicTransferAndUnitaryTraceComparison §§10.20, 10.26; SmoothRepresentationsOfLocalGroups SR.4.3; FiniteReductiveGroups §§6.3–6.4; InductionRestriction Layer 5 | yes, all | headings match the use | untouched |
| 14.1 | AutomorphicGaloisRepresentationsPartII §AG2.7.14 | yes | yes: full F-ss WD comparison at every finite place, premise `ExtremelyRegularIrreducibility n` for `n ≥ 2` | id changed here |
| 14.1 | ModularityAndLanglandsExtensions §2.43 | yes | yes (heading: irreducibility of `r_{l,ι}(π)` for density-one `l`) | untouched; supplier also changed by this pull request, same heading |
| 14.1 | AutomorphicGaloisRepresentationsPartII §AG2.5.1 | yes | yes | id changed here |
| 14.1 | AutomorphicGaloisRepresentationsPartII AG2.5 *Caraiani's full away-prime compatibility* | yes, §AG2.5.3 | yes | layer label (N01) |
| 14.1 | AutomorphicGaloisRepresentationsPartII AG2.2 *Twisting…* | yes, §AG2.2.3 | yes | layer label (N01) |
| 14.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: `ι∘r|_{W_{F_v}}∘Art = χ_v` for `v ∤ l`, geometric Artin | id changed here |
| 14.1 | EndoscopicTransferAndUnitaryTraceComparison §10.30 | yes | heading matches the use (identification with the classical correspondence, twists) | untouched |
| 14.1 | 14.0a → AutomorphicLFunctionsAndLocalFactors AL.3.4.3, AL.3.7.1 | yes | headings match (multiplicity one, strong multiplicity one) | untouched |
| 14.2 | FiniteReductiveGroups §§6.2, 6.3, 6.4 | yes | headings match the use | untouched |
| 14.2 | EndoscopicTransferAndUnitaryTraceComparison §6.24 | yes | heading matches (all-place compatibility of cyclic base change) | untouched |
| 14.2 | AutomorphicGaloisRepresentationsPartII AG2.2 *Attachment under cuspidal solvable base change* | yes, §AG2.2.5 | yes | layer label (N01) |
| 14.2 | AutomorphicGaloisRepresentationsPartII §AG2.3.8 | yes | yes: totally real cyclic prime-degree steps, local conditions, self-twist fields excluded | id changed here |
| 14.2 | AutomorphicGaloisRepresentationsPartII AG2.5 *Varma's…* | yes, §AG2.5.2 | yes | layer label (N01) |
| 14.2 | LocalFactorsOfTwistsAndTypes §6.3; ArithmeticGaloisDuality §R02.4.6; ClassFieldTheory Layer 9 | yes, all | headings match the use | untouched |
| 15.1 | AutomorphicGaloisRepresentationsPartII §AG2.6.10 | yes | yes: full WD comparison at `v ∣ ℓ` with monodromy, premise for `n ≥ 2` | id changed here |
| 15.1 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: de Rham with `HT_τ = {a_{τ,i}+n−i}`, crystalline when spherical, Iwahori case full comparison | id changed here |
| 15.1 | AutomorphicGaloisRepresentationsPartII §AG2.3.8, §AG2.0.4, AG2.2 (two titles) | yes | yes | ids changed here; AG2.2 names two sections and stays a layer label |
| 15.1 | ModularityAndLanglandsExtensions §2.43; PadicHodgeTheory §5.3; NoncommutativeAndEquivariantIwasawa §F.6.3; ArithmeticGaloisDuality §R02.4.6 | yes, all | headings match the use | untouched |
| 15.1 | EndoscopicTransferAndUnitaryTraceComparison §§6.24, 10.20; LocalFactorsOfTwistsAndTypes §6.3; SmoothRepresentationsOfLocalGroups SR.5.2; ArithmeticGaloisRepresentations §§2.4–2.6; InductionRestriction Layers 3, 5 | yes, all | headings match the use | untouched |
| 15.2 | AutomorphicGaloisRepresentationsPartII §AG2.0.6 | yes | yes: `HT_{τ∘c}(a) = {w + n − 1 − h}` for `a ∈ (ℤⁿ)_w` | id changed here |
| 15.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes | id changed here |
| 16.1 | AutomorphicGaloisRepresentationsPartII AG2.2, AG2.3 | yes | yes (§§AG2.2.3–AG2.2.4, §AG2.3.1) | layer labels in *Needs:* |
| 16.1 | AutomorphicGaloisRepresentationsPartII §AG2.5.1, §AG2.6.3, §AG2.0.8 (route) | yes | yes; §AG2.0.8: two semisimple attached `r` are isomorphic | ids changed here; §AG2.0.8 missing from *Needs:* (C02) |
| 16.1 | AutomorphicGaloisRepresentationsPartII §AG2.7.15 (contrast, not a need) | yes | yes: two blocks, CS Corollary 5.5.5 datum, no coefficient-prime comparison | id changed here |
| 16.1 | EndoscopicTransferAndUnitaryTraceComparison §6.29; AutomorphicFormsOnReductiveGroups §§7.4–7.5 | yes | headings match the use | untouched |

- **Section ids introduced by the change: 10**, each opened at this head; AutomorphicGaloisRepresentationsPartII is identical at the merge base, at this head and on main.
- **Other cross-roadmap citations of the changed sections resolved: 25 ids or layers in 13 roadmaps**, by heading at this head.
- **Source locators checked against the text: 4 of 5.** The seeded sample falls in the change at 14.1, 15.1 and 15.2 only. Their [FormalProof] locators were read in a copy at a later commit than the one cited: `WeightsConjBis.lean` declares `UpperTheory.GalStar.Row0b`, `AboveB`, `PropsB` (whose field `weights_conj` is `HT (τ∘c) = (HT τ).map (wt − ·)`, the form 15.2 records), and `ThirdPlaceSeries/WeightsConj.lean` declares `UpperTheory.GalS.PairUAlt`. [CS] Corollary 5.5.5 was not readable (below).
- **Record:** against the merge base no heading is removed, added or retitled; `Suggested.lean` and the family index are unchanged.
- **Headline theorems:** the four of the Summary (10.29a, 10.34, 14.1/14.2/15.1, 16.1). `Suggested.lean` names each as not statable at the pins and declares nothing, so neither the one-tactic probe nor a signature comparison applies.
- **Elaboration:** `lake env lean` on `Suggested.lean` prints nothing (exit 0).
- **Dependency check:** `depcheck: 29 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks:** all pass at this head. The pull request changes 87 READMEs, all in folders it names as its own, and no other file.

Overlap check: read LocalFactorsOfTwistsAndTypes, FiniteReductiveGroups and CongruenceModulesOfThetaLifts; nothing shared: the change adds no object and no statement. The only other open pull request that changes this README conflicts with this head; the description's merge-order block says that whichever of the two merges second is rebased onto the first. No open pull request drops an id this roadmap cites, and this pull request drops none.

Source independence: changed passages only. Two passages compared with one source (the [CS] sentence of 16.1 against Caraiani–Scholze arXiv v1 §5.5, and the [FormalProof] sentence of 15.2 against its declaration); no wording shared. The other changed lines are supplier ids. Largest share: [FormalProof], 32 file-path locators. Contents not compared: the change adds, removes and reorders no layer.

Research link: Layer 10 makes the local Langlands correspondence for `GL_n` explicit at depth zero (Henniart 1992; Bushnell–Henniart 2005; Harris–Taylor 2001). Layers 14–16 give the Galois representations of polarized cuspidal representations and of definite unitary groups through weak base change (Labesse 2011; Caraiani–Scholze 2017; HLTT 2016), for the family's theta-lift congruence roadmaps. This rests on the README's Summary, Scope and References.

## Not verifiable

- [CS] Corollary 5.5.5 (16.1, line 1000): the README cites the published numbering (Ann. of Math. 186, 2017, paywalled). The arXiv version (1511.02418v1) numbers §5.5 differently and has no Corollary 5.5.5. The sentence was checked against AutomorphicGaloisRepresentationsPartII §AG2.7.15, which cites the same corollary.
- [FormalProof] at the cited commit: the four names above were read in a copy at a later commit, not at the first commit the README cites. Its other file paths were not reread; the change touches none of them.
- The seeded targets 10.0a, 10.27, 10.29a, 10.30, 10.33a–10.33d, 10.34, 13.0a, 13.8a and 14.0a lie in untouched text the change does not affect and were not rechecked.

## Source issues

- none

## For the human reviewers

- Scope: 10.27, 10.29a, 14.1–16.1 record the forms of [FormalProof] (README "Statements of the formal proof", line 27; References), a Lean formalisation announced in November 2026; the change touches none of these forms.
- Licence: [FormalProof], the source with the largest share of locators (32 file paths), was read only at four declarations this round, and its repository's licence was not checked here.
- Order: #3027 also changes this README and conflicts with this head; the description leaves the order open (whichever merges second is rebased), and #3027 still cites these sections by layer labels.
