# Review of TensorMoritaAndCentres (pull request #6631 at 8400cfa)
**Verdict:** accepted

**Summary.** An incremental re-review of the 81 lines changed since `7222026`. The previous review had no finding; its six small corrections and two format notes are all repaired at this head, each checked against the text of EGNO, the cited roadmaps and the pinned Tau Ceti, and the repairs introduce no new problem. Accepted, with no small correction and one format note, not blocking. One fact is left for the human reviewers: sections 2.3 and 4.3 rest on a section that only the open revision of FiniteTensorAndExactModuleCategories defines.

## N01 — The [EGNO] entry of the References still lacks five locators the text cites

Section 0.3 cites Examples 7.4.1 and 7.4.7, and Examples 2.3.12 and 2.5.3, Proposition 2.5.4 and Remark 2.5.5 (lines 113 and 150); the entry lists none of them.

## Previous findings

The previous review (of `7222026`) had no finding, six small corrections and two format notes. At this head:

- C01 — repaired: "Construct the preadditive-module Eilenberg–Watts equivalence and inverse tensor comparisons on the native preadditive module/bimodule carriers"; the *Needs* line of 0.3 now has "Tau Ceti native preadditive module/bimodule tensor and Yoneda APIs", which exist at the pin.
- C02 — repaired: "The semisimple classification in characteristic zero is owned by ConcreteFusionCategories. The exact classification of [EGNO] Corollary 7.12.20 in general characteristic is outside this roadmap"; the contract says "consumes §§0.1–0.2 and 2.2–3.2 here".
- C03 — repaired: "InductionRestriction §§7.2–7.3 for the factor-set/twisted-algebra dictionary; Tau Ceti `TauCeti.IsProjectiveRep.tensorProduct` and `TauCeti.IsProjectiveRep.comp` for tensor product and restriction", in the *Needs* line and the contract.
- C04 — repaired: "construct a module category over the untwisted pointed category `Vec_G` (ω=1), with action by the permutations F_g and scalar module associators".
- C05 — repaired: "This is the multitensor case of [EGNO] Proposition 4.6.1, p. 73, and is owned here"; the *Needs* line has "Proposition 4.6.1, p. 73, and Example 7.4.2, p. 136".
- C06 — repaired: the description now says "FusionExtensionsAndBrauerPicard also changes 16 lines: §0.3 consumes the two induction functors from TensorMoritaAndCentres §1.3".
- N01 — repaired: the repeated sentence of 0.3 is gone and the long lines of 0.3 and 4.4 are wrapped.
- N02 — repaired for what it named: Exercise 7.4.11 is gone from the [EGNO] entry, Proposition 4.6.1, Exercise 7.4.8 and Example 7.4.13 are in it; what the entry still lacks is N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.1 "multitensor case of Proposition 4.6.1, p. 73" | source statement; `C=Vec⊕Vec` | EGNO: product of multitensor categories is multitensor (running head 73); unit `𝟙⊠𝟙` has 2·2=4 simple summands | true | none (C05 repaired) |
| 4.4 factor set of `Res(W)⊗N` from the two pinned theorems | factor sets 1 and ψ; `f : L →* G` inclusion | `tensorProduct`: factor set `α*α'=1·ψ=ψ`; `comp`: `α(f g₁,f g₂)`, so restriction of 1 is 1; product `ψ(l,l')ρ_W(ll')⊗ρ_N(ll')` | true; not ψ², not ψ⁻¹ | none (C03 repaired) |
| 4.4 ownership of the classification | ConcreteFusionCategories conventions, §§1.2, 4.2 | supplier: `k` algebraically closed of characteristic 0, semisimple modules, group-theoretical case transported; Cor. 7.12.20: every exact indecomposable `Rep(G)`-module, no characteristic hypothesis | sentence now matches both | none (C02 repaired) |
| 4.5 pentagon over `Vec_G`, ω=1 | `b=ghtz` in `m(g,h,tz)m(gh,t,z)=m(h,t,z)m(g,ht,z)` | `m(g,h,tz)=Ψ(g,h,b)`, `m(gh,t,z)=Ψ(gh,t,b)`, `m(h,t,z)=Ψ(h,t,g⁻¹b)`, `m(g,ht,z)=Ψ(g,ht,b)`: the displayed identity, with no ω factor | true for the acting category now named | none (C04 repaired) |
| 0.3 general-module Eilenberg–Watts, constructed here | `A=k`; pinned Tau Ceti | `V↦V⊗−`, evaluation at `k` gives `V` back; pin has `Preadditive/ModCat/Bimod/Tensor`, `Preadditive/Yoneda`, no Eilenberg–Watts file, so "construct" is the true verb | consistent | none (C01 repaired) |

The rows for the untouched statements stand as in the previous review, of `7222026`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | FiniteTensorAndExactModuleCategories §0.3 | yes, main | yes: right exact iff `V⊗_A−` | |
| 4.1 | FiniteTensorAndExactModuleCategories §§0.2, 0.4, 1.1 | yes, main | yes: §0.4 for the underlying product only | |
| 4.4 | FiniteTensorAndExactModuleCategories §§1.1, 2.1 | yes, main | yes | |
| 4.4 | InductionRestriction §§7.2–7.3 | yes, main (`TauCetiRoadmap/RepresentationTheory/InductionRestriction/README.md`) | yes: projective representations and cocycles; coordinates on the twisted group algebra | |
| 4.5 | CohomologyOfGroups §§1.4, 6.1 | yes, main | yes: Shapiro; normalized cochains | |

- Source locators checked against the text this round: 8 in EGNO (Proposition 4.6.1 and Corollary 4.6.2, printed p. 73; Examples 7.4.6, 7.4.7, 7.4.9, Exercise 7.4.8, p. 136; Remark 7.4.12 and Example 7.4.13, p. 137; Corollary 7.12.20). EGNO line 3943, 3959–3980, 6861–6875, 6921–6929, 7935–7937.
- Seeded sample: 0.3, 4.1, 4.4 and 4.5 fall in the change and were checked; the other sampled sections are untouched and nothing changed cites them differently.
- Library declarations opened at the pin: `TauCeti.IsProjectiveRep.tensorProduct`, `TauCeti.IsProjectiveRep.comp` (`TauCeti/RepresentationTheory/ProjectiveRepresentation/Basic.lean`); files `TauCeti/CategoryTheory/Preadditive/ModCat/Bimod/Tensor.lean`, `TauCeti/CategoryTheory/Preadditive/Yoneda.lean`; no file of the pinned Tau Ceti mentions Eilenberg–Watts.
- Cross-roadmap citations resolved: 5 rows above, and ConcreteFusionCategories on main (its citations of §§0.1–0.2, 2.2–3.2 here; its §§1.2, 3.3, 4.2).
- Record against the merge base: no layer, section or item removed or retitled; the change since `7222026` adds, removes and renumbers no heading.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` is unchanged since `7222026` and elaborates with no warning and no `sorry`. Nothing changed outside the folder since `7222026`; against the base the pull request changes only this folder and FusionExtensionsAndBrauerPicard.
- The pull request's title and description were read against this head: no sentence contradicted, no change left unstated.
- Overlap check: read FiniteTensorAndExactModuleCategories (main and its open revision), ConcreteFusionCategories (main), FusionExtensionsAndBrauerPicard (this pull request); finite Eilenberg–Watts: owner FiniteTensorAndExactModuleCategories §0.3, cited; unit blocks: owner FiniteTensorAndExactModuleCategories §0.6 of the open revision, cited and named in the description as merging first; pointed and group-theoretical module classification: owner ConcreteFusionCategories §§1.2, 4.2, not stated here; induction functors: owner here (1.3). The other open pull request that changes this roadmap touches only its metadata and merges cleanly.

Source independence: 4 passages compared with 1 source (changed passages only: 4.1 with Proposition 4.6.1 and its proof, 4.4 with Corollary 7.12.20, 4.5 with Example 7.4.10, 0.3 with Examples 7.4.7 and 7.4.13), none shared; largest share EGNO, 31 of 41 source mentions; contents not compared again: the change adds, removes and reorders no layer.

Research link: Sections 2.3, 2.4 and 3.4 are the duality and Lagrange theorems of Etingof–Ostrik as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) §7.17; 1.3 is the α-induction of §8.7 there, used for Picard groups of braided categories; Layer 4 is the standard stock of module categories of §7.4. Rests on the README's sources and EGNO's notes to Chapters 7 and 8.

Scope: mainstream mathematics — every added section is stated in Etingof, Gelaki, Nikshych, Ostrik, *Tensor Categories*, Mathematical Surveys and Monographs 205, American Mathematical Society, 2015 (publisher read from the text's own page footers); no source is the pull request author's.

## Not verifiable

- The description's statements about a later Lean toolchain, the axioms of the two proofs, the count of unresolved section references and a separate consumer audit: only the elaboration at the pin was run.
- [DSPS], [CSZ] and [OU] are cited only by untouched sections and were not opened.

## Source issues

- none

## For the human reviewers

- Sections 2.3 and 4.3 cite FiniteTensorAndExactModuleCategories §0.6, which exists only at the head of that roadmap's open revision (`TauCetiRoadmap/TensorMoritaAndCentres/README.md`, lines 279, 296, 583); the description declares that revision as merging first.
- Layer 4 is a layer of examples whose sections 4.1–4.5 take up EGNO Examples 7.4.2, 7.4.4, 7.4.5, 7.4.9, 7.4.10 in that order (from line 473); the headline targets of Layers 0–3 do not use it.
