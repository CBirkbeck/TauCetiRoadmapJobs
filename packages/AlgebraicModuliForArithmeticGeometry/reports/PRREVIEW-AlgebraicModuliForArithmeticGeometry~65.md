# Review of AlgebraicModuliForArithmeticGeometry (pull request #7915 at 77b9f38)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `8894460`. The change adds §1.10 (powers and composites of relatively very ample line bundles) at the end of Layer 1, as a supplier addition for TwistedBundlesAndHermitianPencilsPartII. I recomputed the Veronese and Segre pullbacks of `O(1)`, the immersion route, the degenerate cases and both Checks, and checked the Stacks locator, the SchemeAndStackFoundations §0.3 citation and the Tau Ceti and Mathlib inputs at the pins. All of them hold, and `Suggested.lean` (unchanged) elaborates with `sorry` as its only warning. There is no finding. There is one small correction and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — Another open pull request also adds a §1.10 to this README

RankGapsOnThickCrosses (#7685) adds §§1.8–1.10 at the same place, the end of Layer 1. Its §1.10 is a different section. Whichever of the two merges second renumbers its addition and the citations of it. The description already says that this pull request's §1.10 becomes §1.11 if it is rebased onto #7685. The consumer's citations at lines 434, 446, 464, 621, 1117 and 1323 of `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md` would then follow.

## N01 — The first Check of §1.10 calls `a` "the identity", but `a` maps to projective space over ℤ

In §1.10's first Check (line 892), `a : X → P^I` has target `P¹` over ℤ, so for `X = P¹_k` it is the projection `P¹_k → P¹_ℤ`. That projection is the identity only after base change to k. The Check holds when read that way, because `Y × P^{I_2}` is `P¹_k ×_k P²_k`. Writing "a the projection `P¹_k → P¹_ℤ`" would make it literal.

## N02 — Layer 1's bookkeeping lists do not record §1.10's consumer or its Tau Ceti inputs

`## Downstream consumers` has no sentence for TwistedBundlesAndHermitianPencilsPartII, which cites §1.10. The From Tau Ceti part of `## Exact supplier contracts` does not name `AlgebraicGeometry.Proj.segre`, `AlgebraicGeometry.Proj.isClosedImmersion_segre` or `AlgebraicGeometry.Proj.veroneseIso`, which §1.10's *Needs:* line uses. The rules for supplier additions allow one sentence at the end of each list.

## Previous findings

- The previous report on this folder read the head of #7685, not this pull request. It had no finding. Its remarks concern §§1.8–1.10 of #7685, which this head does not contain. Its remark on the two §1.10's is repeated above as C01.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.10, powers | `X=Y=P¹_k`, `|I|=2`; `n=1,2`; `n=0` | `n=1`: `I_1=I`, `v=id`. `n=2`: graph of `[s:t]↦[s²:st:t²]`, `L²=O(2)`. `n=0`: `(f,v∘a)=f`, which is not an immersion for `P¹_k→Spec k` | Holds; `n≥1` needed and stated; none |
| §1.10, composites | blow-up `p:R→P²_k`, `|I|=2`, `|J|=3`, `Z=Spec k` | `R⊂P²×P¹` closed over `P²`; immersion into `P⁵_k`; `L⊗p*N=2H−E` | Holds; none |
| Veronese: closed immersion, `v*O(1)≅O(n)` | `ℤ[y_m : m∈I_n]→ℤ[x_I]^{(n)}` | Onto: a degree-`kn` monomial is a product of `k` degree-`n` ones. `A_1` free of rank `|I_n|`; §0.3 Veronese gives `O(1)↔O(n)` | Holds; none |
| Segre: `σ*O(1)≅O(1)⊠O(1)` | chart `D₊(Z_ij)` | `Z_kl/Z_ij ↦ (X_k/X_i)(Y_l/Y_j)`; generator `Z_ij↦X_i⊗Y_j`; pullback along `(a,b∘f)` is `L⊗f*N` | Holds; none |
| Immersion route | `(g∘f,a,b∘f)` | `(f,a)` an immersion; `(g,b)×id` is a base change of an immersion; `id_Z×σ` is a base change of a closed immersion; composites are immersions | Holds; none |
| Degenerate sets | `I=∅`; `|I|=1`; `J=∅` | `P^∅=Proj ℤ=∅`, so `X=∅`. `|I|=1`: `P^I=Spec ℤ`, `L≅O_X`, `(f,a)=f`. `J=∅`: `Y=∅`, so `X=∅` | Holds; none |
| "No properness or finiteness" | `X=𝔸¹_k⊂P¹_k`, `Y=Spec k` | `a` an open immersion; `v∘a` is the conic minus a point, an immersion, not closed | Holds; none |
| Check 1 | `a:P¹_k→P¹_ℤ` | `Y×P^{I_2}=P¹_k×_kP²_k`; graph of the conic; `L²=O(2)` | Holds; N01 |
| Check 2 | `L=H−E`, `N=O(1)` | `(H−E)²=0`, so not very ample over k; `(2H−E)²=4−0−1=3` | Holds; none |
| Stacks locator | Lemma 29.44.7 (01WE), book p. 2528 | Composite of H-projective morphisms, by the Segre diagram: the closed case, as cited | Holds; none |
| Consumer use (TBHPPartII 2.1(b)) | `n>0` | `(p*f*H⊗E^{−1})^n⊗p*A`: powers clause, then composites with `(g,b)` for A over k | Fits §1.10's hypotheses; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | SchemeAndStackFoundations §0.3 | yes, on main, unchanged at this head | yes: `relativeProj_closedImmersion` (`A_1` of finite type, generated in degree one: closed immersion pulling `O(1)` to `O(1)`) and `relativeProj_veronese` (`O(n)↔O(dn)`, `d≥1`) | none |

Downstream use: TwistedBundlesAndHermitianPencilsPartII 2.1(b), "A′ = (p^*f^*H ⊗ E^(−1))^n ⊗ p^*A is very ample over k", 4 clauses: `p^*f^*H⊗E^(−1)` very ample relative to p through `ℙ^N_T` → that roadmap's 2.1(a), via SchemeAndStackFoundations §4.26; its n-th power, `n>0` → §1.10, powers clause; A very ample on T over k → hypothesis `(g,b)` with `Z=Spec k`; the tensor product → §1.10, composites clause applied to `(p,v∘a)`.

- **The change.** 15 README lines (§1.10, before Layer 1's Examples). No line removed; no layer or item removed, retitled or renumbered; no list line added; `Suggested.lean` unchanged.
- **Sources.** The one new locator was read: Stacks Lemma 29.44.7 (01WE), book p. 2528 (Stacks book text, line 120064). As cross-checks I read Stacks Lemma 29.40.8 (0FVC), whose proof uses the same Segre step for immersions (p. 2518), and EGA II (Publ. Math. IHÉS 8), Prop. 4.4.8 and Cor. 4.4.9(ii), printed pp. 80–81 (Numdam text `111834ef…`, lines 3042–3064). EGA states powers for every relatively very ample sheaf. None of the seeded sample falls in the change, and the README flags no locator as unverified.
- **Library declarations opened at the pins (5):** `AlgebraicGeometry.Proj.segre` and `isClosedImmersion_segre` (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/Segre.lean`, over any ring), `AlgebraicGeometry.Proj.veroneseIso` (`ProjectiveSpectrum/Veronese.lean`, needs `NeZero d`), `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle` (`ProjectiveBundle/Basic.lean`), and Mathlib's `IsImmersion` composition and base-change instances (`Mathlib/AlgebraicGeometry/Morphisms/Immersion.lean`). Neither library has a very-ample API.
- **Duplication.** No roadmap on main or at an open head states §1.10. StableReduction §2.9(b), added by #7690, composes H-projective morphisms without line bundles. ResolutionInPositiveCharacteristic §8.2, also #7690, only identifies `i^*O(1)` as very ample. LefschetzPencilsAndVanishingCycles §3.4, on main and a consumer of this roadmap, proves its own Veronese over k.
- **Elaboration.** `lake env lean` on `Suggested.lean`: five `sorry` warnings, nothing else.
- **Automatic checks.** All passed. `depcheck: 80 roadmaps, 296 edges, 0 problem(s)`. `sections: 0 finding(s) against 8894460201b2 (CYCLE, UNRESOLVED and HELD block)`. No fingerprint of the folder changes. `metadata.toml` has `core = true` (math.AG).
- **The pull request's text.** "it adds AlgebraicModuliForArithmeticGeometry §1.10" and "nothing else in those folders changes" match the head. The description gives the renumbering against #7685, and its merge-order block names #7685 and #3027 as also changing this folder.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (§0.3 at this head), FunctorOfPoints, StableReduction (main, and §2.9 at #7690), StableReductionPartII and ResolutionOfSingularitiesCharacteristicZero; nothing shared. The Veronese of LefschetzPencilsAndVanishingCycles §3.4 is a consumer's restatement over k; this roadmap, earlier in the order, owns §1.10.

Source independence: changed passages only; 3 passages compared with 2 sources (the statement and route of §1.10 against Stacks 29.44.7 and 29.40.8, and against EGA II 4.4.8–4.4.9). Nothing is shared beyond the formulas and the standard names Veronese and Segre. Largest share: Stacks, 1 of 1 new locator. Arrangement not compared: no layer is added, removed or reordered.

Research link: §1.10 belongs to the theory of relatively very ample sheaves (Grothendieck, EGA II, 1961, §4.4), on which this roadmap's Layer 1 builds the projective embeddings behind its Hilbert and Hom families. TwistedBundlesAndHermitianPencilsPartII 2.1 uses it toward the Tate conjecture for divisors over finite fields. This rests on both READMEs and on EGA II, which I read.

Scope: mainstream mathematics — the change adds no headline: one Layer 1 unit on relative very ampleness. EGA II (Publ. Math. IHÉS 8, 1961; read on Numdam), Prop. 4.4.8 and Cor. 4.4.9(ii), states the Segre and power steps; Stacks Lemma 29.44.7 (01WE), read, the composite. No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- Whether #3027's textual conflict with this pull request in this README falls next to the new §1.10 was not tested with a merge. Its Layer 1 differs from main only in §1.7a's ModularCurves citation, which §1.10 does not use.

## Source issues

- none

## For the human reviewers

- none
