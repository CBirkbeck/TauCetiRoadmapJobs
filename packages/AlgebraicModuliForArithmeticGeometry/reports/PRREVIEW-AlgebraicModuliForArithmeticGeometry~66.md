# Review of AlgebraicModuliForArithmeticGeometry (pull request #7915 at ebd44f1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `8894460`. The change is §1.10 (powers and composites of relatively very ample line bundles), added at the end of Layer 1 as a supplier addition for TwistedBundlesAndHermitianPencilsPartII; the folder is the same as at the head the previous review read. I recomputed the Veronese and Segre pullbacks of `O(1)`, the immersion route, the degenerate cases and both Checks, read the Stacks locator by its tag, and opened the SchemeAndStackFoundations §0.3 citation and the Tau Ceti and Mathlib inputs at the pins. All hold, and `Suggested.lean` (unchanged) elaborates with `sorry` as its only warning. There is no finding; there are one small correction and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — Another open pull request also adds a §1.10 to this README

RankGapsOnThickCrosses (#7685) adds §§1.8–1.10 at the same place, the end of Layer 1, and its §1.10 (detection of cohomology on thickenings) is a different section; the two heads conflict in this README. The second to merge renumbers its addition and its citations. The description already says so: this pull request's §1.10 becomes §1.11 when it is rebased onto #7685. The consumer's citations that then follow are in `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md`: three in 2.1 (lines 436, 449, 466), Layer 2's Dependencies (line 623), the Scope (line 1119) and the supplier contracts (line 1325).

## N01 — The first Check of §1.10 calls `a` "the identity", but `a` maps to projective space over ℤ

In §1.10's first Check (line 892), `a : X → P^I` has target `P¹` over ℤ, so for `X = P¹_k` it is the projection `P¹_k → P¹_ℤ`, the identity only after base change to k. The Check holds read that way, since `Y × P^{I_2}` is `P¹_k ×_k P²_k`. "a the projection `P¹_k → P¹_ℤ`" would make it literal.

## N02 — The roadmap's lists do not record §1.10's consumer or its Tau Ceti inputs

`## Downstream consumers` has no sentence for TwistedBundlesAndHermitianPencilsPartII, which cites §1.10, and the From Tau Ceti part of `## Exact supplier contracts` does not name `AlgebraicGeometry.Proj.segre`, `AlgebraicGeometry.Proj.isClosedImmersion_segre` or `AlgebraicGeometry.Proj.veroneseIso`, which §1.10's *Needs:* line uses. One sentence at the end of each list would record them.

## Previous findings

- The previous report on this folder, at `77b9f38`, had no finding. Its small correction and two format notes concern text this head leaves as it was (the folder has no change since that head); they are C01, N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.10, powers | `X=Y=P¹_k`, `|I|=2`; `n=1,2`; `n=0` | `n=1`: `I_1=I`, `v=id`. `n=2`: graph of `[s:t]↦[s²:st:t²]`, `L²=O(2)`. `n=0`: `P^{I_0}=Spec ℤ`, `(f,v∘a)=f`, no immersion for `P¹_k→Spec k` | Holds; `n≥1` needed and stated; none |
| §1.10, composites | blow-up `p:R→P²_k`, `|I|=2`, `|J|=3`, `Z=Spec k` | `R⊂P²×P¹` closed over `P²`; composite lands in `P⁵_k`; pullback of `O(1)` is `(H−E)+H=2H−E` | Holds; none |
| Veronese: closed immersion, `v*O(1)≅O(n)` | `ℤ[y_m : m∈I_n]→ℤ[x_I]^{(n)}` | Onto: a monomial of degree `kn` is a product of k of degree n. Degree-one part free of rank `|I_n|`; §0.3 Veronese: `O(1)↔O(n)` | Holds; none |
| Segre: `σ*O(1)≅O(1)⊠O(1)` | chart `D₊(Z_ij)` | `Z_kl/Z_ij ↦ (X_k/X_i)(Y_l/Y_j)`; generator `Z_ij↦X_i⊗Y_j`; along `(a,b∘f)` the pullback is `L⊗f*N` | Holds; a target of §1.10 (the pin has the map, not the pullback); none |
| Immersion route | `x↦(gf(x), bf(x), a(x))` | `(f,a)` immersion; `(g,b)×id` base change of an immersion; `id_Z×σ` base change of a closed immersion; composite an immersion | Holds; none |
| Degenerate index sets | `I=∅`; `|I|=1`; `J=∅` | `P^∅=∅` forces `X=∅`. `|I|=1`: `P^I=Spec ℤ`, `L≅O_X`, `(f,a)=f`, `I_n` one element. `J=∅`: `Y=∅=X` | Holds; none |
| "No properness or finiteness" | `X=𝔸¹_k⊂P¹_k`, `Y=Spec k` | `a` an open immersion; `v∘a` the conic less a point: an immersion, not closed | Holds; none |
| Check 1 | `a:P¹_k→P¹_ℤ`, `n=2` | `Y×P^{I_2}=P¹_k×_kP²_k`; graph of the conic; `L²=O(2)` | Holds; N01 |
| Check 2 | `L=H−E`, `N=O(1)` | `(H−E)²=1−1=0`, so not ample over k; `(2H−E)²=4−0−1=3`, the cubic scroll | Holds; none |
| Stacks locator | tag 01WE | Lemma 29.44.7, section "Projective morphisms": composite of H-projective morphisms, by base change and the Segre embedding; closed case, as cited | Holds; none |
| Consumer use (TwistedBundlesAndHermitianPencilsPartII 2.1) | `n>0`, `Z=Spec k` | `(p^*f^*H⊗E^(−1))^n⊗p^*A`: powers clause for `R⊂ℙ^N_T`, then composites with `T⊂P^J_k` for A | Fits §1.10's hypotheses; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | SchemeAndStackFoundations §0.3 | yes, on main; §0.3 unchanged by this pull request | yes: `relativeProj_closedImmersion` (degree-one part of finite type, generated in degree one: closed immersion, `O(1)` to `O(1)`), `relativeProj_veronese` (`O(n)↔O(dn)`, `d≥1`), and the Check that the symmetric algebra of `O_S^{n+1}` gives `ℙ^n_ℤ×S` | none |

Downstream use: TwistedBundlesAndHermitianPencilsPartII 2.1(b), "A′ = (p^*f^*H ⊗ E^(−1))^n ⊗ p^*A is very ample", 4 clauses: `p^*f^*H⊗E^(−1)` very ample relative to p through `ℙ^N_T` → that roadmap's 2.1(a) via SchemeAndStackFoundations §4.26; its n-th power, `n>0` → §1.10, powers; A very ample on T over k → the hypothesis on `(g,b)` with `Z=Spec k`; the tensor product → §1.10, composites, applied to `(p,v∘a)`.

- **The change.** 15 README lines (§1.10, before Layer 1's Examples); no line removed, no layer or item removed, retitled or renumbered, no list line added; `Suggested.lean` and `metadata.toml` (`core = true`, math.AG) unchanged. Since the head of the previous review the folder has no change.
- **Sources.** The one new locator was read by its tag on the Stacks project's site: 01WE is Lemma 29.44.7. The consumer's README gives the same lemma (its reference list, "Lemma 44.7 (tag 01WE)"), as the rule for a supplier addition asks. None of the seeded sample falls in the change, and the README flags no locator as unverified.
- **Library declarations opened at the pins (5):** `AlgebraicGeometry.Proj.segre` and `isClosedImmersion_segre` (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/Segre.lean`), `AlgebraicGeometry.Proj.veroneseIso` (`ProjectiveSpectrum/Veronese.lean`, for `d ≠ 0`), `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle` (`ProjectiveBundle/Basic.lean`), Mathlib's `IsImmersion` composition and base-change instances (`Mathlib/AlgebraicGeometry/Morphisms/Immersion.lean`). Neither library has a very-ample declaration.
- **Duplication.** Searched main by object (Segre, Veronese, very ample): no roadmap states §1.10. RealSurfacePeriodIndex and LefschetzPencilsAndVanishingCycles use the Segre and Veronese steps over a field inside proofs; §1.4's own route uses the Segre step for a globally generated twist, with no stated target.
- **Elaboration.** `lake env lean` on `Suggested.lean`: five `sorry` warnings, nothing else.
- **Automatic checks.** All passed. `depcheck: 130 roadmaps, 626 edges, 0 problem(s)`. `sections: 0 finding(s) against 8894460201b2 (CYCLE, UNRESOLVED and HELD block)`. No fingerprint of the folder changes.
- **The pull request's text.** "it adds AlgebraicModuliForArithmeticGeometry §1.10" and "nothing else in those folders changes" match the head; the renumbering against #7685 is stated, with the consumer's four places; the merge-order block names #7685 and #3027 as also changing this folder.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (§0.3 at this head), FunctionFieldArithmeticPartII, FunctorOfPoints and ResolutionOfSingularitiesCharacteristicZero for very ample sheaves and the Segre and Veronese maps; nothing shared.

Source independence: changed passages only; 2 passages (the statement and the route of §1.10) compared with 1 source (Stacks, tag 01WE); nothing shared beyond the formulas and the standard names Veronese and Segre. Largest share: Stacks, 1 of 1 new locator. Arrangement not compared: no layer is added, removed or reordered.

Research link: §1.10 belongs to the theory of relatively very ample sheaves, on which Layer 1 builds the projective embeddings behind the roadmap's Hilbert and Hom families; TwistedBundlesAndHermitianPencilsPartII 2.1 uses it toward the Tate conjecture for divisors on surfaces over finite fields. This rests on the two READMEs and on Stacks, section 29.44.

Scope: mainstream mathematics — the change adds no headline: one Layer 1 unit on relative very ampleness. EGA II (Publ. Math. IHÉS 8, 1961; read on Numdam), Prop. 4.4.8 and Cor. 4.4.9(ii), states the Segre and power steps; Stacks Lemma 29.44.7 (01WE), read, the composite. No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The head of #3027, which also changes this README, was not among the checkouts I could read, so whether its conflict touches the lines around §1.10 was not tested. The conflict with #7685 was confirmed by a trial merge of the two heads.

## Source issues

- none

## For the human reviewers

- none
