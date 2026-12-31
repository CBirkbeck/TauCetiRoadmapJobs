# Review of AlgebraicModuliForArithmeticGeometry (pull request #7915 at f0368bc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `c2642d6`. Accepted: the change is the one new unit §1.11 (powers and composites of relatively very ample line bundles) at the end of Layer 1; its statement was recomputed on its degenerate cases and its two Checks, every citation and library name on its *Needs:* line was opened, and `Suggested.lean` builds with `sorry` as the only warning. There is no finding; one small correction (the description says the consumer's citations use §1.11, and two of them still say §1.10) and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — The description says the consumer's citations use the new number, but two of them still cite §1.10

The description's sentence "the sections added here are AlgebraicModuliForArithmeticGeometry §1.11 … and this roadmap's citations of them use those numbers" does not hold at this head. In `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md`, the *Needs:* line of 2.1 (line 466) and Layer 2's Dependencies (line 623, "§§1.4 and 1.10 for relative very ampleness and its powers and composites") still cite §1.10, which on this head is "Detection of cohomology on thickenings", a different section. The prose of 2.1 (lines 436 and 448), the Scope (line 1119) and the supplier contracts (line 1325) do cite §1.11. A reader of this folder is not misled, but the schedule read from those two lines ties 2.1 to the wrong section of this roadmap and not to §1.11.

The smallest change is in the consumer: `AlgebraicModuliForArithmeticGeometry §§1.4 and 1.11` on both lines. The description's sentence is then true as it stands.

## N01 — The first Check of §1.11 calls `a` "the identity", but `a` maps to projective space over ℤ

In §1.11's first Check (line 1116), `a : X → P^I` has target `P¹` over ℤ, so for `X = P¹_k` it is the projection `P¹_k → P¹_ℤ`, the identity only after base change to k. The Check holds read that way; "a the projection `P¹_k → P¹_ℤ`" would make it literal.

## N02 — The roadmap's lists do not record §1.11's consumer or its Tau Ceti inputs

`## Downstream consumers` has no sentence for TwistedBundlesAndHermitianPencilsPartII, which cites §1.11, and the From Tau Ceti part of `## Exact supplier contracts` does not name `AlgebraicGeometry.Proj.segre`, `AlgebraicGeometry.Proj.isClosedImmersion_segre` or `AlgebraicGeometry.Proj.veroneseIso`, which §1.11's *Needs:* line uses. One sentence at the end of each list would record them.

## Previous findings

- The previous report, at `4fb3f95`, had no finding. Its C01 (another open pull request also added a §1.10 here) is repaired: that section is now on `main` as §1.10, and this head's unit is "### 1.11 Powers and composites of relatively very ample line bundles", placed after it and before Layer 1's Examples. Its N01 and N02 concern text this head keeps word for word under the new number; they are N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.11, powers | `X=Y=P¹_k`, `n=2`; `n=1`; `n=0`; `I=∅` | `n=2`: graph of `[s:t]↦[s²:st:t²]`, pullback `O(2)`. `n=1`: `v=id`. `n=0`: `P^{I_0}=Spec ℤ`, `(f,v∘a)=f`, no immersion for `P¹_k→Spec k`. `I=∅`: `X=∅`, `I_n=∅` | Holds with `n≥1` as stated; none |
| §1.11, composites | blow-up `p:R→P²_k` of a point, `L=H−E`, `N=O(1)`; `Y=Z`, `g=id`, `J` one element | `(H−E)²=1−1=0`, degree 0 on the ruling; `(2H−E)²=4−1=3`, image in `P⁵` via `P²×P¹`. One-element `J`: `σ=id`, `L⊗f*N=L` | Holds; none |
| §1.11, route | factorisation `(g∘f,a,b∘f)=((g,b)×id)∘(f,a)`, then `id_Z×σ` | `(g,b)×id` is the base change of `(g,b)` along `Z×P^J×P^I→Z×P^J`; Mathlib has composition and base change of `IsImmersion` with no compactness hypothesis | Holds for arbitrary f, g; none |
| §1.4 (cited by §1.11; unchanged) | `Y×P^I` as `P_Y(O^I)` | trivial bundle of finite rank is quasi-coherent, so the immersions of §1.11 witness §1.4's definition | Consistent; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.11 | SchemeAndStackFoundations §0.3 | yes, at this head (the pull request's additions there are §§4.27–4.28; §0.3 is as on main) | yes: the Veronese isomorphism for `d ≥ 1` with `O(n)↔O(dn)`, and the closed immersion for an algebra generated in degree one with `A_1` of finite type | the Veronese subring of a polynomial ring on finite I meets both hypotheses |

- **The change.** 15 README lines added (§1.11, lines 1104–1118), none removed; no layer or item removed, retitled or renumbered; no list line added; `Suggested.lean` and `metadata.toml` (`math.AG`, `core = true`) unchanged. Outside the folder the pull request changes only the folders named as its own.
- **Source locators checked against the text (1):** Stacks, Morphisms, Lemma 44.7 (tag 01WE), composition of H-projective morphisms by the Segre embedding (Morphisms chapter text, line 4697); the consumer's README gives the same locator. None of the seeded sample falls in the changed passage, and the README flags no locator as unverified.
- **Library declarations opened at the pin (6):** `AlgebraicGeometry.Proj.segre` and `AlgebraicGeometry.Proj.isClosedImmersion_segre` (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/Segre.lean`), `AlgebraicGeometry.Proj.veroneseIso` (`ProjectiveSpectrum/Veronese.lean`), `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle` (`ProjectiveBundle/Basic.lean`), `IsRelativelyVeryAmple` and its five lemmas (`ProjectiveBundle/VeryAmple.lean`: none on powers or tensor products), Mathlib `AlgebraicGeometry.IsImmersion` with its `comp` and base-change instances (`Mathlib/AlgebraicGeometry/Morphisms/Immersion.lean`).
- **Duplication.** A search of the roadmaps on main and at the open heads for very ampleness with Veronese or Segre finds the statement only here; §1.4 uses the Segre step inside a proof and RealSurfacePeriodIndex cites §1.4 for it. No other open pull request adds a §1.11 to this README.
- **Elaboration and build.** `lake env lean` on `Suggested.lean`: ten `sorry` warnings, nothing else. The targeted build, run again: `Build completed successfully (20016 jobs)`.
- **Automatic checks.** `depcheck: 165 roadmaps, 1144 edges, 0 problem(s)`. `sections: 0 finding(s) against c2642d634799 (CYCLE, UNRESOLVED and HELD block)`. No fingerprint of the folder changes.
- **The pull request's text.** Read sentence by sentence for this folder: the numbering paragraph (main carries §1.10; the addition is §1.11) and the validation paragraph agree with the head, and the merge-order block names #3027 as also changing this folder; the one sentence the head contradicts is C01.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (§0.3 at this head), FunctionFieldArithmeticPartII, FunctorOfPoints and ResolutionOfSingularitiesCharacteristicZero; nothing shared.

Source independence: changed passages only; 2 passages of §1.11 (the statement and the proof route) compared with 1 source, Stacks tag 01WE, none shared (the source argues for closed immersions by a diagram, the unit for immersions by a factorisation). Arrangement not compared: no layer is added, removed or reordered.

Research link: §1.11 belongs to the theory of relatively very ample sheaves, on which Layer 1 builds the projective embeddings behind the roadmap's Hilbert and Hom families; TwistedBundlesAndHermitianPencilsPartII 2.1 uses it toward the Tate conjecture for divisors on surfaces over finite fields. This rests on the two READMEs and on Stacks, Morphisms, sections 39 and 44.

Scope: mainstream mathematics — the change adds no headline: one Layer 1 unit on relative very ampleness. EGA II (Publ. Math. IHÉS 8, 1961; read on Numdam), Prop. 4.4.8 and Cor. 4.4.9(ii), states the Segre and power steps; Stacks Lemma 29.44.7 (01WE), read, the composite. No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The head of #3027, which also changes this README, was not among the checkouts read, so whether its conflict touches the lines around §1.11 was not tested.

Automatic checks set aside as false positives: the targeted build — it stopped on a missing object file of a Tau Ceti module in the package cache while other builds were writing there; the file is present now, and the same build run again on this head completes with `sorry` as the only warning.

## Source issues

- none

## For the human reviewers

- none
