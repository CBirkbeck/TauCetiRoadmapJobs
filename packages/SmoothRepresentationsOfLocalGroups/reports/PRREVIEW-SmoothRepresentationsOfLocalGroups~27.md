# Review of SmoothRepresentationsOfLocalGroups (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines of §SR.5.4 changed since `010f360`, together with the pull request's title and description read against this head. The changes repair the earlier remarks on the direction of rec, on the construction of σ(τ) from semisimple types and on TeX outside code spans; the repaired sentences agree with [CEGGPS] §3.6 and Theorem 3.7 and with the two Checks, and the title and description describe this folder's change correctly. There is no finding; one small correction and one format note remain, both in text the change does not touch and neither blocking. Nothing is left for a human to decide.

## C01 — §SR.6.1 names the Weil group under a namespace that does not exist

A reader who searches for the carrier named after *crossed-cocycles* finds nothing: the sentence places the discretized subgroup "inside the pinned Weil group `TauCetiRoadmap.ClassFieldTheory.WeilGroup`" (line 4651). At the Tau Ceti pin the carrier is `TauCeti.ClassFieldTheory.WeilGroup`, in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`, and no roadmap's `Suggested.lean` declares the name as written. Writing the Tau Ceti name would make the pointer resolve. The change does not touch this sentence.

## N01 — The restriction of a parameter to inertia is a pinned Tau Ceti declaration

`TauCeti.WeilDeligneParameter.inertialType` (`TauCeti/RepresentationTheory/WeilDeligne/InertialType.lean`) restricts a Weil–Deligne parameter to inertia. Naming it where §SR.5.4 restricts ρ_π to I_F (line 4552) would tie the section to the pinned carrier, as the README does with `WeilDeligneParameter.IsFrobeniusSemisimple`.

## Previous findings

The previous report (at `010f360`) had no finding; its small corrections and format notes are accounted for here.

- C01 (direction of rec) — repaired: "the parameter ρ_π with rec(ρ_π) ≅ π has restriction to I_F isomorphic to τ and monodromy operator N = 0" (line 4552), and "the restriction of ρ_π to I_F" in the normalisation sentence (line 4565).
- C02 (Scope and the construction of σ(τ)) — repaired: "it is an input theorem here: the construction of σ(τ) … from the semisimple Bushnell–Kutzko type of the Bernstein component corresponding to τ, is not part of this roadmap" (lines 4559–4562).
- C03 (second §SR.5.4 in #4856) — repaired in the description, which now says that #4856 also adds a §SR.5.4 to this roadmap and that the second to merge renumbers its addition and its citations.
- C04 (Weil group namespace, untouched text) — not repaired: line 4651 still reads `TauCetiRoadmap.ClassFieldTheory.WeilGroup`; C01 above.
- C05 (special cases in LocalGaloisDeformationRings §2.26.1 and PadicLocalLanglandsForGL2Qp §4.4) — not repaired and not raised again: it concerns two other roadmaps, which consume this one, and asks nothing of this folder.
- N01 (TeX outside code spans) — repaired: `σ(τ)_C ⊗_{C,ι} ℂ ≅ σ(τ)` is a code span, τ⁻¹ is in Unicode, and the two `rec(π)|_{I_F}` are replaced by prose.
- N02 (pinned `inertialType`) — not taken up; N01 above.

## Verified sound

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.5.4, repaired criterion (line 4552) against CEGGPS Thm 3.7 | clause by clause | source: σ(τ) ⊂ π restricted to K iff rec_p(π) on I_F is τ and N = 0, unique copy. README: the same for ρ_π with rec(ρ_π) ≅ π | agrees | none |
| SR.5.4, direction of rec | README line 4389 against line 4552 | rec: parameters → representations of GL_n(F); ρ_π is a parameter, rec(ρ_π) a representation; types now match | holds | none |
| SR.5.4, n = 1 | π = χ, τ a character of I_F | ρ_χ = χ∘Art_F⁻¹; restricted to I_F it is τ iff χ on O_F^× is τ∘Art_F; N = 0 automatically; equals Check 1's σ(τ) | holds | none |
| SR.5.4, n = 2, τ trivial | 1_G, Steinberg, unramified principal series | 1_G: N = 0, contains 1_K once; St: N ≠ 0, St^K = 0; principal series: dim π^K = 1 | holds, agrees with Check 2 | none |
| SR.5.4, added input-theorem sentence (lines 4559–4562) | CEGGPS §3.6 | source: σ(τ) is an irreducible summand σ_P(λ) of Ind_J^K λ, (J, λ) the semisimple type of the component Ω of τ. README: the same | agrees | none |
| SR.5.4, normalisation sentence (lines 4563–4565) | n = 1; general n | Art_geom = Art_arith⁻¹ gives inverse character; general n: dual parameter (r∨, −Nᵗ), N = 0 iff −Nᵗ = 0; CEGGPS's type of τ is σ(τ∨) here | holds | none |
| Scope sentence on types (lines 5063–5068) against SR.5.4 | τ trivial, n = 2 | σ(1) = 1_K is not a type (1_G and unramified principal series lie in one component, St contains no 1_K); "not here, with one exception" stays true | consistent | none |
| Consumers row (line 4953) | n = 1 | consumer's geometric r_p-type of τ is τ⁻¹∘Art_arith = σ(τ∨) here; consumer cites §SR.5.4 at its lines 436, 450, 603, 605 | true | none |
| Description, statements about this folder | counted at this head | table: 35 units in 16 rows (this roadmap: §SR.5.4); 25+2+1+17 = 45; 24 folders changed, 8 with a Lean file; folder diff 34 insertions, 0 deletions, 1 heading added | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `010f360`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.5.4 | this roadmap *classical-llc-normalization* | yes | yes | rec from parameters over ℂ to representations, arithmetic reciprocity, dual parameter (r∨, −Nᵗ) |
| SR.5.4 | this roadmap *bernstein-components*, *bernstein-decomposition*, *compact-induction*, *distinguished-cuspidal-types* | yes | yes | unchanged by the diff; no other roadmap is cited by the changed section |
| CompletedCohomologyAndLocalGlobalCompatibilityPartII §§6.2–6.3 (consumer, this head) | SmoothRepresentationsOfLocalGroups §SR.5.4 | yes (line 4544) | yes | its contract converts through τ∨ as §SR.5.4 says |

- Source locators read at the text: 2 in CEGGPS (§3.6, CEGGPS lines 1602–1628; Theorem 3.7 with Remark 3.8, lines 1651–1668, under the running head of p. 41).
- Seeded sample: none of the 15 targets lies in the changed passages or is cited by them.
- Library declarations opened at the pin: `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`, `TauCeti/RepresentationTheory/WeilDeligne/InertialType.lean` (both present).
- Cross-roadmap citations resolved: 4 (the consumer's lines 436, 450, 603, 605 at this head).
- Dependency check: `depcheck: 25 roadmaps, 103 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `Suggested.lean` (not changed by the pull request): 12 `sorry` warnings, no error. No statement was added or changed, so no signature was compared anew.
- Record: against the merge base the folder has 34 insertions and no deletion; no heading, layer, item or Lean declaration removed. No file outside the pull request's 24 roadmap folders changes.
- Pull request text: title and description read in full; every sentence about this folder agrees with the head, and no change of this folder is left unstated.

Overlap check: read LocalFactorsOfTwistsAndTypes, SmoothRepresentationsOfLocalGroupsPartII and LocallyAnalyticRepresentationsOfLocalGroups as in the previous review; nothing shared. #4856 adds another §SR.5.4 and conflicts in this README, which the description states (the second to merge renumbers); #3027 and #5417 merge cleanly.

Source independence: changed passages only; 3 passages compared (the repaired criterion, the added input-theorem sentence, the normalisation sentence) with 1 source (CEGGPS); the longest shared run is about 7 words of the theorem's statement, forced by the mathematics; largest share Ber92, 43 bracketed citations; no layer added, removed or reordered, so contents were not compared.

Research link: §SR.5.4 is the inertial local Langlands correspondence for GL_n in the potentially crystalline case (Schneider–Zink 1999 and Dat 1999, as stated by Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin 2016, Theorem 3.7), used in patching and in density of potentially crystalline points; rests on CEGGPS §3.6 and Remark 3.8 and on the consumer's §§6.2–6.3.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
