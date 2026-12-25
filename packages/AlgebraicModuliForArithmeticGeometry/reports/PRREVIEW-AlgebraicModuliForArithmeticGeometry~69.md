# Review of AlgebraicModuliForArithmeticGeometry (pull request #7915 at 4fb3f95)
**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review: the folder has no change since `ebd44f1`, so this round read the pull request's title and description against the head and ran the checks again. The description agrees with the head in every sentence that concerns this folder (the §1.10 addition, the renumbering against RankGapsOnThickCrosses, the places in the consumer that cite §1.10), and `Suggested.lean` elaborates with `sorry` as its only warning. There is no finding; one small correction and two format notes are carried from the previous review, none blocking, and nothing is left for a human to decide.

## C01 — Another open pull request also adds a §1.10 to this README

RankGapsOnThickCrosses (#7685) adds §§1.8–1.10 at the end of Layer 1, and its §1.10 (detection of cohomology on thickenings) is a different section; the two heads conflict in this README. The second to merge renumbers its addition and its citations. The description says so already: this pull request's §1.10 becomes §1.11 when it is rebased onto #7685. The consumer's citations that then follow are in `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md`: 2.1 (lines 436 and 466), Layer 2's Dependencies (line 623), the Scope (line 1119) and the supplier contracts (line 1325).

## N01 — The first Check of §1.10 calls `a` "the identity", but `a` maps to projective space over ℤ

In §1.10's first Check (line 892), `a : X → P^I` has target `P¹` over ℤ, so for `X = P¹_k` it is the projection `P¹_k → P¹_ℤ`, the identity only after base change to k. The Check holds read that way. "a the projection `P¹_k → P¹_ℤ`" would make it literal.

## N02 — The roadmap's lists do not record §1.10's consumer or its Tau Ceti inputs

`## Downstream consumers` has no sentence for TwistedBundlesAndHermitianPencilsPartII, which cites §1.10, and the From Tau Ceti part of `## Exact supplier contracts` does not name `AlgebraicGeometry.Proj.segre`, `AlgebraicGeometry.Proj.isClosedImmersion_segre` or `AlgebraicGeometry.Proj.veroneseIso`, which §1.10's *Needs:* line uses. One sentence at the end of each list would record them.

## Previous findings

- The previous report, at `ebd44f1`, had no finding. Its small correction and two format notes concern text this head leaves as it was; they are C01, N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.10, powers (cited by the description; no statement changed) | `X=Y=P¹_k`, `n=2`; `n=0` | `n=2`: graph of `[s:t]↦[s²:st:t²]`, pullback of `O(1)` is `O(2)`. `n=0`: `P^{I_0}=Spec ℤ`, `(f,v∘a)=f`, not an immersion for `P¹_k→Spec k` | Holds with `n≥1` as stated; none |
| §1.10, composites | blow-up `p:R→P²_k` of a point, `L=H−E`, `N=O(1)` | `(H−E)²=1−1=0`; `(2H−E)²=4−0−1=3`, the cubic scroll in `P⁵` via `P²×P¹` | Holds; none |

The rows of the previous review, of `ebd44f1`, stand for the remaining statements: no statement of the folder changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | SchemeAndStackFoundations §0.3 | yes; this pull request adds §§4.26–4.27 to that README and leaves §0.3 as on main | yes: `relativeProj_veronese` (`d ≥ 1`) and `relativeProj_closedImmersion` (degree-one part of finite type, generated in degree one) | unchanged since the previous review |

- **The change.** Since `ebd44f1`: 0 lines in the folder. Against the merge base `8894460`: 15 README lines (§1.10, before Layer 1's Examples), no line removed, no layer or item removed, retitled or renumbered; `Suggested.lean` and `metadata.toml` (`math.AG`, `core = true`) unchanged. Outside the folder, since `ebd44f1`, the READMEs of AlgebraicVectorBundles, SchemeAndStackFoundations and TwistedBundlesAndHermitianPencilsPartII changed; none of those changes touches SchemeAndStackFoundations §0.3 or the consumer's citations of §1.10.
- **The pull request's text, sentence by sentence for this folder.** "Supplier additions … new sections at the end of a layer … nothing else in those folders changes": the three supplier diffs are 15, 63 and 100 added lines, 0 removed, with the headings §1.10, AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations §§4.26–4.27. "#7685 adds AlgebraicModuliForArithmeticGeometry §§1.8–1.10": read at that head (its §1.10 is "Detection of cohomology on thickenings"). "citations of it (in 2.1, Layer 2's Dependencies, the Scope and the supplier contracts)": lines 436 and 466, 623, 1119, 1325 of the consumer's README. The dependency sentences (RankGapsOnThickCrosses on the *Needs:* lines of 1.2, 3.1 and 4.2; TwistedBundlesAndHermitianPencils on those of 4.2 and 4.3) match lines 348, 704, 969–970 and 1050. The merge-order block names #7685 and #3027 as also changing this folder. The summary block describes the consumer roadmap, not this folder.
- **Library declarations opened at the pin (3):** `AlgebraicGeometry.Proj.segre` and `isClosedImmersion_segre` (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/Segre.lean`), `AlgebraicGeometry.Proj.veroneseIso` (`ProjectiveSpectrum/Veronese.lean`).
- **Elaboration.** `lake env lean` on `Suggested.lean`: five `sorry` warnings, nothing else.
- **Automatic checks.** All passed. `depcheck: 134 roadmaps, 647 edges, 0 problem(s)`. `sections: 0 finding(s) against 8894460201b2 (CYCLE, UNRESOLVED and HELD block)`. No fingerprint of the folder changes.
- **Sources.** No locator is added or changed, none of the seeded sample falls in a changed passage, and the README flags no locator as unverified.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (§0.3 at this head), FunctionFieldArithmeticPartII, FunctorOfPoints and ResolutionOfSingularitiesCharacteristicZero as in the previous review; nothing shared.

Source independence: changed passages only; the folder has no changed passage since `ebd44f1`, so nothing new was compared (previous review: 2 passages of §1.10 against Stacks, tag 01WE, nothing shared). Arrangement not compared: no layer is added, removed or reordered.

Research link: §1.10 belongs to the theory of relatively very ample sheaves, on which Layer 1 builds the projective embeddings behind the roadmap's Hilbert and Hom families; TwistedBundlesAndHermitianPencilsPartII 2.1 uses it toward the Tate conjecture for divisors on surfaces over finite fields. This rests on the two READMEs and on Stacks, section 29.44.

Scope: mainstream mathematics — the change adds no headline: one Layer 1 unit on relative very ampleness. EGA II (Publ. Math. IHÉS 8, 1961; read on Numdam), Prop. 4.4.8 and Cor. 4.4.9(ii), states the Segre and power steps; Stacks Lemma 29.44.7 (01WE), read, the composite. No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The head of #3027, which also changes this README, was not among the checkouts I could read, so whether its conflict touches the lines around §1.10 was not tested.

## Source issues

- none

## For the human reviewers

- none
