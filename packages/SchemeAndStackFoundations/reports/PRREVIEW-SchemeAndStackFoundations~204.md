# Review of SchemeAndStackFoundations (pull request #6898 at 3b35981)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 102 changed lines since `1852cce`. The change is two new sections, §1.33 (good moduli spaces) and §5.14 (Segre classes of cones and of closed subschemes), a supplier addition for DonaldsonThomasTheoryDictionary; every statement, route and Check of both was recomputed, the Alper and Stacks locators were read at the source, and the automatic checks and the elaboration pass. There is no finding; there are two small corrections, both to the pull request's description, and no format note. Nothing is left for the human reviewers.

## C01 — The description places §1.33 "at the end of Layer 1", but at this head §1.34 follows it

The description says "§1.33, good moduli spaces, at the end of Layer 1" and, of the two §1.33 of this pull request and #7182, "Both are appended after §1.32 at the end of Layer 1". Since the branch merged `main`, Layer 1 ends with `### 1.34 Galois gerbs with smooth kernel in positive characteristic` (README line 4650), and §1.33 stands between §1.32 and §1.34 (line 4596); the head of #7182 has the same order. A reader who looks for the new section at the end of the layer finds another one. The same paragraph says "no order is fixed between them", while the merge-order block below it lists #7182 after this pull request in the folder's order. Text that would be right: "§1.33, good moduli spaces, in Layer 1 after §1.32 and before §1.34" and "Both are placed after §1.32, before §1.34, so the two heads conflict in that README; #7182 merges after this pull request and renumbers its section".

## C02 — The description does not say that #8113 also adds a SchemeAndStackFoundations §5.14

The description names the second §1.33 of #7182 but not the second §5.14: the head of #8113 (TwistedBundlesAndHermitianPencilsPartIII) has `### 5.14 Dilatations of a section by a section of a line bundle on the base` after §5.13, where this pull request has `### 5.14 Segre classes of cones and of closed subschemes` (README line 10155), and the two heads conflict in this README. The second to merge renumbers its addition and its citations; on this side those are the citations of SchemeAndStackFoundations §5.14 in DonaldsonThomasTheoryDictionary 0.2 and in its supplier contracts. One sentence beside the #7182 paragraph, naming #8113, its §5.14 and these citations, would state it.

## Previous findings

The previous review (of `5bc8f57`) had no finding, no small correction and no format note. The text of §1.33 and of §5.14 at this head is identical to the text at `5bc8f57`; the 550 lines changed since then are `main`'s, merged into the branch.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.33 definition *IsGoodModuliSpace* | `[𝔸¹/𝔾_m] → Spec k`; `[ℙ¹/𝔾_m] → Spec k`; `B(ℤ/p)`, `Bμ_p` over `𝔽_p` | unit `k → k[x]^{𝔾_m} = k` iso, pushforward exact; unit iso but two closed points in one fibre; invariants of `𝔽_p[ℤ/p] → 𝔽_p` send `N` to `p = 0`; `μ_p` diagonalizable | both clauses needed; matches Alper Definition 4.1 | none |
| *surjective*, *universallyClosed* | `[𝔸²/𝔾_m]`, weights `1, −1`, over `Spec k[xy]` | fibre over `t ≠ 0` one orbit, over `0` three orbits; image of the closed axis is `{0}`, closed | holds; Alper Theorem 4.16 (i), (ii) | none |
| *points_bijective* | `[𝔸¹/𝔾_m]`; `[ℙ¹/𝔾_m]`, `k` algebraically closed | two classes, origin in closure of open orbit, one class onto `Y(k) = pt`; `0 ∼ U ∼ ∞` but `0 ≁ ∞` | holds; relation fails to be transitive on the non-example | none |
| *isLocallyNoetherian*, *pushforward_coherent* | `[𝔸²/𝔾_m]`, weights `1, −1`, line bundle of weight `n` | `A^G = k[xy]` Noetherian; weight-`n` part is `xⁿ·k[xy]`, finitely generated | holds; Alper Theorem 4.16 (x); coherence as in Stacks 0GR5 (1) ⇔ (4) | none |
| *universal* | `[𝔸¹/𝔾_m] → Z`, `Z` quasi-separated algebraic space | both points have one image, map factors through `Spec k`; Alper's algebraic spaces have quasi-compact diagonal | hypothesis "quasi-separated" matches source convention | none |
| *affineQuotient* and its route | `𝔾_m` on `𝔸¹`; `G = ℤ/p` over `𝔽_p` (not linearly reductive) | `q = a∘φ`, `a` affine so `φ` qcqs; diagonal pulls back to `(g, x) ↦ (x, gx)`, graph then projection, separated and quasi-compact as `G` is; `a_*` of the unit is `id` of `A^G` | route closes; `G` flat finitely presented (§1.22a) gives quasi-compactness | none |
| §5.14 *segreClassCone* and finiteness | `X = pt`, `C = 𝔸^e` | `ℙ(C ⊕ 1) = ℙ^e`; `q_*(hⁱ ∩ [ℙ^e]) = [pt]` for `i = e`, `0` otherwise; `s = [pt]` | definition is Fulton's; sum finite | none |
| *segreClassCone_vectorBundle* | `E = O(1)` on `ℙ¹`; `E = 0` | on `ℙ(O(1) ⊕ O)`: `ζ² = −hζ`, terms `0`, `[ℙ¹]`, `−[pt]`; `c(E)⁻¹ ∩ [ℙ¹] = [ℙ¹] − [pt]`; rank 0 gives `[X]` | agree; the quotient convention would give `+[pt]`; index `i − e` right for rank `e + 1` | none |
| *segreClass_regular* | double point in `𝔸¹`; identity of `Y`; smooth rational point | `[Z] − c_1(N) ∩ [Z] = 2[pt]`; `Proj O_Y[z] = Y`, `s = [Y]`; `[P]` | holds; `E = (I/I²)^∨` is §5.5's `N` | none |
| Check, node `V(xy)` at the origin | — | `gr = κ[x, y]/(xy)`; two lines in `ℙ²`; `i = 0` term in `CH_1(pt) = 0`; `i = 1` term `1 + 1 = 2` | `s(P, Y) = 2[pt] ≠ [P]`, not regular; true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.33, §5.14 (*Needs:*) | this roadmap only (§§1.18–1.23; §§0.3, 5.1–5.5) | yes | yes | no other roadmap cited by the changed sections |
| DonaldsonThomasTheoryDictionary 4.2, 5.4, 7.1, 8.2 and supplier contracts | SchemeAndStackFoundations §1.33 | yes, at this head | yes | consumer's citations, read at this head |
| DonaldsonThomasTheoryDictionary 0.2 and supplier contracts | SchemeAndStackFoundations §5.14 | yes, at this head | yes | |

- Source locators read at the text, 11: Alper 2013 §2 (p. 2353), Definition 4.1 and Remark 4.2 (p. 2362), Theorem 4.16 (i), (ii), (iv), (x) (pp. 2367–2368), Theorem 6.6 (p. 2375), Examples 8.2 and 8.4 (p. 2380), Example 12.9 (pp. 2394–2395); Stacks Lemma 103.17.1 (0GR5) and Definition 103.17.2 (0GR6). All hold as cited.
- Seeded sample: "1.33 Good moduli spaces" lies in the change and was verified in full; the other 14 targets lie in untouched text the change does not affect.
- Supplier sections of this roadmap opened for the routes: §1.22a (linear reductivity includes flat and finitely presented; the quotient Check), §1.23 (*IsTame.iff_isCohomologicallyAffine*), the Layer 5 conventions (`ℙ(E) = Proj Sym E^∨`, lines), §5.2, §5.4 (Segre classes with exponent `e + i` in rank `e + 1`), §5.5 (`normalCone`, `N = (I/I²)^∨`).
- Record: 0 headings, layers or Lean declarations removed or renumbered; the change is 102 insertions and 0 deletions in the README; no other file of the folder changes; nothing changes outside the four folders of the pull request and its fingerprint record.
- Automatic checks: all passed. Dependency check: `depcheck: 180 roadmaps, 1100 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1852cceb1965 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`: no error; 66 warnings, each "declaration uses `sorry`". The change adds no Lean declaration, so no signature and no padding probe was owed.
- Duplication: no `GoodModuli` or `segreClass` declaration in the pinned Mathlib or Tau Ceti; no other roadmap, on main or open, states Segre classes of cones. WeightedBlowUps 0.3 on main proves the diagonalizable affine case of a good moduli space directly and says the general notion is not its own; the general notion's owner is this roadmap's §1.33.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations; nothing shared

Source independence: changed passages only; 6 passages compared with 2 sources (Alper 2013, the Stacks project), none shared; largest share among the changed passages Alper 2013, 7 of 10 locators; arrangement not compared (no layer added, removed or reordered); Fulton 1998 could not be read.

Research link: §1.33 is the theory of good moduli spaces (Alper 2013), the frame for moduli of semistable objects that DonaldsonThomasTheoryDictionary 4.2 uses. §5.14 is the Segre class of Fulton 1998, §4.1, the input of the local Euler obstruction behind the Behrend function. Rests on the README and the consumer's README.

Scope: mainstream mathematics — the added sections state results of Alper, Annales de l'Institut Fourier 63 (2013), venue read from the article's running head, and of Fulton, Intersection Theory, Springer 1998, as the README's references give it; neither is the pull request author's work.

## Filed text

Filed text: none found.

## Not verifiable

- Fulton 1998, §4.1 (cones and Segre classes in §5.14): no legal copy is readable here; the definition and both formulas were verified by computation instead.

## Source issues

- none

## For the human reviewers

- none
