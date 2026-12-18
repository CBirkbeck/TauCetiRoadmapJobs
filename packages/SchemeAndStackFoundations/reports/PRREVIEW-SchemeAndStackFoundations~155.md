# Review of SchemeAndStackFoundations (pull request #6898 at ff443dc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 102 changed lines since `8643c41`. I checked the two added sections (§1.33 on good moduli spaces, §5.14 on Segre classes) against Alper 2013 and the Stacks project at every locator, and recomputed the statements and Checks. All three findings and both small corrections of the previous review are repaired at this head: *affineQuotient* now assumes `G` separated and its diagonal step is correct, the universal property is stated for quasi-separated targets, and coherence on locally Noetherian stacks is defined with a locator that holds. No finding remains. There is one small correction, not blocking, and nothing is left for the human reviewers.

## C01 — Another open pull request, #7182 (TannakaDualityForStacks), also adds a §1.33 to this roadmap, on a different subject, and the description does not say so

The head of #7182 adds `### 1.33 Tensor products of quasi-coherent modules on stacks` at the end of the same layer, and the two heads conflict in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`. The description's list of pull requests that share this folder (#5447, #2450, #6668, #4629, #5417) does not name #7182 and states no order against it. The second to merge renumbers its addition and its citations. On this side those are the citations of SchemeAndStackFoundations §1.33 in DonaldsonThomasTheoryDictionary (its 4.2, 4.4, 5.4 and 8.2, and its supplier contracts).

A sentence in the description would settle it, for example: "#7182 also adds a SchemeAndStackFoundations §1.33 (tensor products of quasi-coherent modules on stacks); whichever of the two merges second renumbers its section to the next free id and its citations with it." Nothing in the roadmap folder needs to change.

## Verified sound

Earlier findings, at this head:

- R01 (separatedness of `G` in *affineQuotient*; the false "morphism of affine schemes" step): repaired. The item reads "a separated linearly reductive group scheme `G` over `Spec R`", and the route reads "which is quasi-compact and separated because `G → Spec R` is". The doubled-point group over a DVR is now excluded.
- R02 (universal property for all algebraic spaces): repaired. The item reads "every morphism from `X` to a quasi-separated algebraic space factors uniquely through `φ`". This matches Alper 2013, Theorem 6.6 under §2's convention that an algebraic space has quasi-compact diagonal (alper-2013 lines 198–201, 1136–1138).
- R03 (coherent modules on stacks undefined): repaired. The item defines coherence on a locally Noetherian algebraic stack by finite type on one, equivalently every, smooth atlas, citing Stacks, Lemma 103.17.1 (0GR5) and Definition 103.17.2 (0GR6). I read both tags; conditions (1) and (4) of the lemma give the definition and the "one, equivalently every" clause.
- C01 (tame Check outside the setting): repaired, "a tame stack (§1.23) with quasi-compact separated diagonal and quasi-separated coarse space".
- C02 (`k` algebraically closed in the first two Checks): repaired, "For `k` algebraically closed" in both.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Definition of *IsGoodModuliSpace* | `[𝔸¹/𝔾_m] → Spec k`; `[ℙ¹/𝔾_m] → Spec k`; `B(ℤ/p)/𝔽_p`; `Spec k[x] → Spec k` | unit `k → k[x]^{𝔾_m} = k` iso and exact; unit iso, not cohomologically affine; `N ↦ p = 0`; affine, `k → k[x]` not iso | both clauses needed | none |
| *surjective*, *.universallyClosed* | `[𝔸¹/𝔾_m] → Spec k`; `[𝔸¹/μ_2] → Spec k[x²]`, char ≠ 2 | image is the point; `𝔸¹/±1 → 𝔸¹` surjective and closed | holds | none |
| *points_bijective* | `[𝔸¹/𝔾_m]`, `[ℙ¹/𝔾_m]`, `k` algebraically closed | two classes of points, one ∼-class, `Y(k)` one point; `0 ∼ η ∼ ∞`, `0 ≁ ∞` | holds; matches Theorem 4.16 (iv) | none |
| *isLocallyNoetherian*, *.pushforward_coherent*, coherence | `[𝔸¹/𝔾_m]`, shifted module `k[x](n)`; atlas `𝔸¹` | degree-zero part of dimension ≤ 1, finite type over `k`; pullback `k[x]`, finite type | holds; coherence now has a carrier | none |
| *universal* | maps `[𝔸¹/𝔾_m] → 𝔸¹`; target `𝔸¹_ℚ/ℤ` | `k[x]^{𝔾_m} = k`, maps constant, factor through `Spec k`; target not quasi-separated, now excluded | holds as the source states it | none |
| *affineQuotient* | `𝔾_m` on `𝔸¹`; `μ_2` on `𝔸¹`, char ≠ 2; doubled point over a DVR; abelian scheme | `A^G = k`; `k[x²]`; not separated, now excluded; `G × Spec A` proper over `Spec A`, so separated and quasi-compact | holds; route steps hold | none |
| Check `[ℙ¹/𝔾_m]` | fixed points `[0:1]`, `[1:0]` | `Γ = k`; both closed, both in the closure of the open orbit | holds | none |
| Check on tame stacks | `Bμ_p`, `B(ℤ/p)` over `𝔽_p`; `𝔸¹_ℚ/ℤ` | `Γ = 𝔽_p`, degree-zero part exact; invariants not exact; not quasi-separated, now excluded | holds | none |
| *segreClassCone* | zero cone; `C = 𝔸¹_X`; wrong model `ℙ(C)` | `ℙ(C ⊕ 1) = X`, `s = [X]`; `ℙ¹_X`, `s = 0 + [X]`; `ℙ(X) = ∅` gives `0` | holds; `⊕ 1` needed | none |
| *segreClassCone_vectorBundle* | rank `e`, `E ⊕ O` of rank `e + 1` in §5.4's convention; `E = 0` | `i`-th term `p_*(c_1^{e + (i − e)} ∩ p^*[X]) = s_{i−e}(E ⊕ O) ∩ [X]`; `[X]` | holds | none |
| *segreClass_regular* and Checks | `κ[t]/(t²) ⊂ 𝔸¹`; origin of the node; smooth point of dimension `d` | cone `𝔸¹_Z`, `[ℙ¹_Z] = 2[ℙ¹]`, `s = 2[pt]`; `V(xy) ⊂ ℙ²`, `s = 2[pt] ≠ [pt]`; `ℙ^d`, `deg h^d = 1`, `s = [P]` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| DonaldsonThomasTheoryDictionary 0.2 | SchemeAndStackFoundations §5.14 | yes, at this head | yes: `s(Z, Y)` for a closed immersion of finite-type schemes over a field | |
| DonaldsonThomasTheoryDictionary 4.2, 4.4, 5.4, 8.2 | SchemeAndStackFoundations §1.33 | yes, at this head | yes: the definition, the points statement, the universal property for quasi-separated targets | |
| §1.33, §5.14 (*Needs:*) | this roadmap only: §§1.18–1.23; §0.3, §§5.1–5.5 | yes | yes | no other roadmap cited |

- Downstream use (DonaldsonThomasTheoryDictionary 0.2): Euler obstruction, 3 clauses: Segre class of a closed subscheme → §5.14; Chern classes → §5.4; degree → §5.2.
- Downstream use (DonaldsonThomasTheoryDictionary 4.2): semistable quiver moduli, 2 clauses: good moduli space → §1.33; descent of a function to it → §1.33 *universal* (target `𝔸¹`, quasi-separated).
- Source locators checked against the text: Alper 2013, 7 of 7 (§2 at line 198; Definition 4.1; Remark 4.2 at line 567; Theorem 4.16 (iv) at line 797; Theorem 6.6 at line 1136; Examples 8.2, 8.4; Example 12.9 at line 1956); Stacks 0GR5 and 0GR6, read at the Stacks project site.
- Library at the pins: no good moduli space and no Segre class of a cone in the pinned Mathlib or Tau Ceti.
- Record: the change is 102 insertions and no deletion; no heading, layer or Lean declaration is removed or renumbered. Nothing changes outside the pull request's four roadmap folders.
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 154 edges, 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` (unchanged by the diff): no error; 66 warnings, each "declaration uses `sorry`".
- Seeded sample: none of the 15 targets lies in the changed text or in text the change affects.
- Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations; nothing shared. The §1.33 of #7182 is a different object (tensor products of quasi-coherent modules), see C01.

Source independence: changed passages only; 7 passages compared with 2 sources (Alper 2013, Stacks project), none shared beyond forced terms; largest share in the changed text Alper 2013, 7 of 10 locators; arrangement not compared (no layer added, removed or reordered); Fulton 1998 could not be read.

Research link: §1.33 is the theory of good moduli spaces (Alper 2013), the frame for moduli of semistable objects that DonaldsonThomasTheoryDictionary 4.2 uses. §5.14 is the Segre class of Fulton 1998, §4.1, the input of the local Euler obstruction behind the Behrend function. Rests on the README and the consumer's README.

Scope: mainstream mathematics — the added sections state results of Alper, Annales de l'Institut Fourier 63 (2013), venue read from the article's running head, and of Fulton, Intersection Theory, Springer 1998, as the README's references give it; neither is the pull request author's work.

## Not verifiable

- Fulton 1998, §4.1 (cones and Segre classes in §5.14): no legal copy is readable here; the statements were verified by computation.

## Source issues

- **Misprint** in alper-2013 at Example 12.9, p. 2395: the source says the target of the good moduli space is the pushed-forward structure sheaf of the quotient stack; it should be the relative spectrum of that sheaf; affects nothing.

## For the human reviewers

- none
