# Review of BaseChangeAndGaloisRepresentationsForUnitaryGroups (pull request #4629 at 233ef48)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 58 changed lines since `66d1f26`. On 29 lines the change replaces layer labels of AutomorphicGaloisRepresentationsPartII by section ids. All ten ids it introduces exist on main, under the titles this README gives them, and each states what this roadmap takes from it, so no stated result changes and there is no finding. Accepted, with two small corrections and one format note. The corrections: the description says every single-section citation now names its section, and thirteen in this README still do not; and the *Needs:* line of 16.1 omits the §AG2.0.8 that its route uses. The format note lists those thirteen citations with their ids. Three facts are left for the human reviewers.

## C01 — The description says every citation that names one section now names that section, but this README keeps thirteen such citations as layer labels

A reader of the description would take this README's rewrite to be complete. The description says "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". At this head, thirteen citations in this README still give a layer label with the title of one section. One example is AG2.2 *Twisting an essentially self-dual form into unitary type*, which is §AG2.2.3; the full list is in N01. Five of them are on lines the change rewrote (lines 25, 812, 1034, 1077, 1101). The smallest repair is to finish the rewrite (N01). Otherwise, the sentence could be qualified: "…now name that section where the title matched a heading exactly; some, such as AG2.2 *Twisting an essentially self-dual form into unitary type* in BaseChangeAndGaloisRepresentationsForUnitaryGroups, stay layer citations."

## C02 — The *Needs:* line of 16.1 omits the AutomorphicGaloisRepresentationsPartII section its route uses for uniqueness

The route of 16.1 (line 1034) takes the uniqueness of a semisimple attached representation from AutomorphicGaloisRepresentationsPartII §AG2.0.8, which this change now cites by its id. The *Needs:* line just below it (lines 1039–1041) lists 14.1, AG2.2, AG2.3, §AG2.5.1, §AG2.6.3, EndoscopicTransferAndUnitaryTraceComparison §6.29 and AutomorphicFormsOnReductiveGroups §§7.4–7.5, but no item of Layer AG2.0. The layer's Dependencies (line 1069) do name AG2.0, so the build order is not affected, but an implementer working from the *Needs:* line alone would not see §AG2.0.8. Add "AutomorphicGaloisRepresentationsPartII §AG2.0.8 *A Galois representation attached to `π` at the good places* (uniqueness)" to that line.

## N01 — Thirteen citations still name one section of AutomorphicGaloisRepresentationsPartII by its layer label

These are the citations, with the id each title carries on main:
- line 25: AG2.2 *Twisting…* (§AG2.2.3), AG2.0 *A Galois representation attached to `π` at the good places* (§AG2.0.8), AG2.6 *Polarized admissibility…* (§AG2.6.3);
- lines 737, 747, 1034: AG2.2 *Twisting…* (§AG2.2.3);
- lines 739 and 747: AG2.5 *Caraiani's full away-prime compatibility* (§AG2.5.3);
- lines 739–740: AG2.0 *The `l`-adic character* (§AG2.0.4);
- lines 803, 812 and 903: AG2.2 *Attachment under cuspidal solvable base change* (§AG2.2.5);
- lines 803 and 813: AG2.5 *Varma's semisimplified comparison…* (§AG2.5.2);
- line 1037: "AG2.2's discrete assembly" (§AG2.2.4);
- lines 1077 and 1101: AG2.6 *Full polarized local–global compatibility at `ℓ`* (§AG2.6.10).

Lines 1077 and 1101 now pair a layer label and a section id in one sentence. The headings of AG2.5.2 and AG2.5.3 write the apostrophe as ’, this README as ', which may be why those titles were not matched. If every label becomes an id, the convention at line 21 ("A label AG2.k followed by a title in italics…") could say how a §AG2.k.n label reads instead.

## Previous findings

- The previous review of this folder was of another pull request's head (#3027 at `61d121e`) and raised no finding. Its two format notes do not apply to this head. N01 named two [FormalProof] declarations that this head's text does not contain. N02 concerned the referent of "its" in 14.2; here (line 770) the antecedent is `π_w`, the subject of the same clause.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Global notation (line 25): existence, continuity, semisimplicity, uniqueness of `r_{ℓ,ι}(π)` via §AG2.3.1, AG2.2 twist, §AG2.0.8 | `n = 1`; `n = 2` with a unipotent competitor | `n = 1`: §AG2.3.1 takes it from class field theory. The trivial and `[[1,m],[0,1]]` representations have the same polynomial `(X−1)²` but are not isomorphic; §AG2.0.8 requires semisimplicity, and so does the README | holds | none |
| 10.35, second Check of (d) (line 539) via §AG2.5.1 | `n = 1`, `χ(ϖ) = 2` unramified; `n = 2` Steinberg | χ: `GL₁(𝒪)`-fixed; `rec^T(χ)` is unramified, geometric Frobenius `↦ 2`. Steinberg: no `K`-fixed vector, `N ≠ 0`; §AG2.5.1 covers spherical `π_v` only, one direction | holds | none |
| 14.1 (lines 722–731) as the away-from-`ℓ` part of §AG2.7.14 | `n = 1`; `n ≥ 2` | `n = 1`: no premise (§AG2.6.10: rank one by class field theory). `n ≥ 2`: §AG2.7.14 assumes `ExtremelyRegularIrreducibility n`; ModularityAndLanglandsExtensions §2.43 gives a nonempty density-one set of primes | holds | none |
| 14.2, second route (steps 2 and 5) via §AG2.3.8, AG2.5 *Varma's…* | `n = 2`, `π` induced from a quadratic `K/E` | `η_{K/E}` is a self-twist; `BC_{K/E}(π) = χ ⊞ χ^σ`, not cuspidal; §AG2.3.8 excludes such fields; Varma's bound `F-ss ≺` parameter with `N = 0` forces `N = 0` | holds | none |
| 15.1 step (6) and the rank-one clause, via §AG2.6.3 and §AG2.6.10 | spherical `BC(π)_u`; `ℓ = 2`; `χ = ‖·‖` over `ℚ` | Spherical vectors are Iwahori-fixed, so the Iwahori clause gives the full WD comparison; §AG2.6.3 does not exclude `ℓ = 2`. `r = ε_ℓ`; `D_cris` has `φ = ℓ⁻¹`; geometric Frobenius acts by `ℓ⁻¹ = ‖ℓ‖` | holds | none |
| 15.2 via §AG2.0.6 | `n = 2`, `w = 0`, `a_τ = (1,0)`, `a_{τc} = (0,−1)` | `HT_τ = {2,0}`, `HT_{τc} = {1,−1}`; the formula `{w+n−1−h}` gives `{−1, 1}` | holds | none |
| 16.1 (lines 999–1002), contrast with §AG2.7.15 | trivial `Π`, `n = 2`; the block count | §AG2.7.15: `n₁+n₂ = n`, `F⁺ ≠ ℚ`, no comparison at `ℓ`. 16.1: `Speh(1,2)` gives `1 ⊕ ε_ℓ⁻¹`; `P_w = (X−q)(X−1)`, eigenvalues `{1, q}` agree | holds | none |
| 16.1 *Needs:* line (C02) | items listed against the route's citations | Route: §AG2.3.1, AG2.2, §AG2.0.8, 14.1, §AG2.5.1, §AG2.6.3, AG2.2.4. *Needs:* lists no AG2.0 item; layer Dependencies (line 1069) list AG2.0 | omission | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 25) | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes, heading "AG2.3.1 Arbitrary regular conjugate-self-dual existence" | yes: unique continuous semisimple attached `r`, every CM field, `ℓ`, `ι` | id changed here |
| 10.35 (Check, line 539) | AutomorphicGaloisRepresentationsPartII §AG2.5.1 | yes | yes: spherical `π_v` gives unramified `rec^T` with the Hecke polynomial | id changed here |
| 10.35 (Check) | EndoscopicTransferAndUnitaryTraceComparison §10.20 | yes | yes: unramified `σ_ss(π)` forces an Iwahori-fixed vector | untouched |
| 10.35 | EndoscopicTransferAndUnitaryTraceComparison §10.26; SmoothRepresentationsOfLocalGroups SR.4.3; FiniteReductiveGroups §§6.3–6.4; InductionRestriction Layer 5 | yes, all four | headings match the use (segment rule, `GL_n` Satake, labels, depth zero up to twist, Clifford theory) | untouched |
| 14.1 | AutomorphicGaloisRepresentationsPartII §AG2.7.14 | yes | yes: full F-ss WD comparison at every finite place, premise `ExtremelyRegularIrreducibility n` for `n ≥ 2` | id changed here |
| 14.1 | ModularityAndLanglandsExtensions §2.43 | yes, same at the merge base and this head | yes: proves that premise for every `n ≥ 2` | untouched; supplier also changed by this pull request |
| 14.1 | AutomorphicGaloisRepresentationsPartII §AG2.5.1 | yes | yes | id changed here |
| 14.1 | AutomorphicGaloisRepresentationsPartII AG2.5 *Caraiani's full away-prime compatibility* | yes, §AG2.5.3 | yes: full WD comparison at `v ∤ ℓ`, conjugate self-dual case | layer label (N01) |
| 14.1 | AutomorphicGaloisRepresentationsPartII AG2.2 *Twisting…* | yes, §AG2.2.3 | yes | layer label (N01) |
| 14.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: `ι∘r|_{W_{F_v}}∘Art = χ_v` for `v ∤ l`, geometric Artin | id changed here |
| 14.1 | EndoscopicTransferAndUnitaryTraceComparison §10.30 | yes | yes: twist compatibility transported to the trace map | untouched |
| 14.2 | FiniteReductiveGroups §§6.2, 6.3, 6.4 | yes | yes: `π_θ̃`, labels, depth zero up to twist | untouched |
| 14.2 | EndoscopicTransferAndUnitaryTraceComparison §6.24 | yes | yes: all-place compatibility of cyclic prime-degree base change | untouched |
| 14.2 | AutomorphicGaloisRepresentationsPartII AG2.2 *Attachment under cuspidal solvable base change* | yes, §AG2.2.5 | yes | layer label (N01) |
| 14.2 | AutomorphicGaloisRepresentationsPartII §AG2.3.8 | yes | yes: totally real cyclic prime-degree steps, local conditions, self-twist fields avoided | id changed here |
| 14.2 | AutomorphicGaloisRepresentationsPartII AG2.5 *Varma's…* | yes, §AG2.5.2 | yes: semisimplified comparison and monodromy bound at every `v ∤ p` | layer label (N01) |
| 14.2 | LocalFactorsOfTwistsAndTypes §6.3 | yes | yes: `|α_i| < 1/2` for unitary generic, differences `< 1` | untouched |
| 14.2 | ArithmeticGaloisDuality §R02.4.6; ClassFieldTheory Layer 9 | yes, both | yes (Grunwald–Wang; local Weil group and Artin maps) | untouched |
| 15.1 | AutomorphicGaloisRepresentationsPartII §AG2.6.10 | yes | yes: full WD comparison at `v ∣ ℓ` with monodromy; rank one by class field theory | id changed here |
| 15.1 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: de Rham, crystalline when spherical, Iwahori case full comparison | id changed here |
| 15.1 | AutomorphicGaloisRepresentationsPartII §AG2.3.8, §AG2.0.4, AG2.2 (two titles) | yes | yes | ids changed here; AG2.2 names two sections and stays a layer label |
| 15.1 | ModularityAndLanglandsExtensions §2.43; PadicHodgeTheory §5.3; NoncommutativeAndEquivariantIwasawa §F.6.3; ArithmeticGaloisDuality §R02.4.6 | yes, all four | yes | untouched |
| 15.1 | EndoscopicTransferAndUnitaryTraceComparison §§6.24, 10.20; LocalFactorsOfTwistsAndTypes §6.3; SmoothRepresentationsOfLocalGroups SR.5.2 | yes, all | yes | untouched |
| 15.1 | ArithmeticGaloisRepresentations §§2.4–2.6; InductionRestriction Layers 3, 5 | yes | headings match the use | untouched |
| 15.2 | AutomorphicGaloisRepresentationsPartII §AG2.0.6 | yes | yes: `HT_{τ∘c}(a) = {w + n − 1 − h}` for `a ∈ (ℤⁿ)_w` | id changed here |
| 15.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes | id changed here |
| 16.1 | AutomorphicGaloisRepresentationsPartII AG2.2, AG2.3 | yes | yes (§§AG2.2.3–AG2.2.4, §AG2.3.1) | layer labels in *Needs:* |
| 16.1 | AutomorphicGaloisRepresentationsPartII §AG2.5.1, §AG2.6.3 | yes | yes | ids changed here |
| 16.1 | AutomorphicGaloisRepresentationsPartII §AG2.7.15 (contrast, not a need) | yes | yes: two blocks, [CS] Corollary 5.5.5 datum, no coefficient-prime comparison | id changed here |
| 16.1 | EndoscopicTransferAndUnitaryTraceComparison §6.29 | yes | yes: Labesse weak base change, `[F:ℚ] ≥ 2` | untouched |
| 16.1 | AutomorphicFormsOnReductiveGroups §§7.4–7.5 | yes, same at the merge base and this head | headings match the use | untouched; supplier also changed by this pull request |

- **Section ids introduced by the change: 10**, each opened on main and at this head: AutomorphicGaloisRepresentationsPartII is the same on both (the pull request does not change it, and main has not changed it since the merge base). Each title matches and each body states what the citing sentence uses.
- **Suppliers that this pull request also changes:** ModularityAndLanglandsExtensions §2.43, AutomorphicFormsOnReductiveGroups §§2.4, 2.7, 4.2, 7.4, 7.5 and PotentialAutomorphyInfrastructurePartII §§3.1, 3.6 have the same headings at the merge base and at this head.
- **Source locators checked against the text: 0 of 1 attempted.** Of the seeded sample, 10.35, 14.2, 15.1 and 16.1 fall in the changed passages, but only through supplier citations. The one source locator on a changed line ([CS] Corollary 5.5.5, line 1000) could not be read in its published numbering (below).
- **Record:** against the merge base no heading is removed, added or retitled and no layer changes; `Suggested.lean` and the family index are unchanged.
- **Headline theorems:** the four of the Summary (10.29a, 10.34, 14.1/14.2/15.1, 16.1). `Suggested.lean` names each as not statable at the pins and declares nothing, so neither the one-tactic probe nor a signature comparison applies.
- **Elaboration:** `lake env lean` on `Suggested.lean` prints nothing (exit 0).
- **Dependency check:** `depcheck: 35 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks:** all pass at this head except the check for changes outside the folder (set aside below). The pull request changes 87 READMEs, all inside folders it names as its own, and no other file.

Overlap check: read LocalFactorsOfTwistsAndTypes, FiniteReductiveGroups and CongruenceModulesOfThetaLifts (their Scope and ownership sections); nothing shared: the change adds no object. The only other open pull request that changes this README conflicts with it; the description's merge-order block says that whichever of the two merges second is rebased onto the first. No open pull request drops an id this roadmap cites, and this pull request drops none.

Source independence: changed passages only. Two passages were compared with one source: the [CS] sentence of 16.1, against Caraiani–Scholze arXiv v1 §5.5, and line 25, against nothing (it holds supplier citations only); no wording is shared. The other changed lines are supplier ids. Largest share: [FormalProof], 32 file-path locators. Contents not compared: the change adds, removes and reorders no layer.

Research link: Layer 10 makes the local Langlands correspondence for `GL_n` explicit at depth zero (Henniart 1992; Bushnell–Henniart 2005; Harris–Taylor 2001). Layers 14–16 give the Galois representations of polarized cuspidal representations and of definite unitary groups through weak base change (Labesse 2011; Caraiani–Scholze 2017; HLTT 2016), for the family's theta-lift congruence roadmaps. This rests on the README's Summary, Scope and References.

## Not verifiable

- [CS] Corollary 5.5.5 (16.1, line 1000; README References): the README cites the published numbering (Ann. of Math. 186, 2017, paywalled). The only arXiv version (1511.02418v1) numbers §5.5 differently: it has Theorems 5.5.3–5.5.4 and Lemma 5.5.5 but no Corollary 5.5.5. The sentence was checked against AutomorphicGaloisRepresentationsPartII §AG2.7.15, which cites the same corollary.
- [FormalProof] file paths and declaration names: not reread this round; the change touches none of them.

Automatic checks set aside as false positives: run by hand, the check for changes outside the roadmap folder lists the pull request's 86 other READMEs. Each lies in a folder that this pull request names as its own, and each has its own review.

## Source issues

- none

## For the human reviewers

- Scope: 10.27, 10.29a, 14.1–16.1 record the forms of [FormalProof] (README "Statements of the formal proof", after line 26; References), a Lean formalisation announced on 20 November 2026; the change touches none of these forms.
- Licence: [FormalProof], the source with the largest share of locators (32 file paths), was not reread this round, and its repository's licence was not checked here.
- Order: #3027 also changes this README and conflicts with this head; the description leaves the order open (whichever merges second is rebased), and #3027 still cites these sections by layer labels.
