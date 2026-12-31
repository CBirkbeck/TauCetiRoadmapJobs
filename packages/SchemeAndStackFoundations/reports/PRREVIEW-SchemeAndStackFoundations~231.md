# Review of SchemeAndStackFoundations (pull request #7915 at d15c48c)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `f0368bc`, so this round reads the pull request's title and description against the head, and the consumer's citations of §§4.27–4.28 that changed outside the folder. The description now names the two pull requests that add sections under the same numbers, which repairs the one small correction of the previous review, and every sentence of it that bears on this folder agrees with the head. Accepted; no small correction and one format note, not blocking; nothing is left for a human to decide.

## N01 — The lists do not mention the new sections

As in the previous reviews: `## Downstream consumers` names nobody for §§4.27–4.28 (TwistedBundlesAndHermitianPencilsPartII uses §4.27 in its 2.1 and §4.28 in its 2.2), and Layer 4's `### Dependencies` could say that §4.27 uses §§0.3, 0.8 and 4.11 and StableReduction §4.1, and §4.28 uses §§0.8, 2.6 and 4.13.

## Previous findings

- none: the previous report (of `f0368bc`) had no finding. Its small correction and format note stand as follows.
- C01 (the description named two other pull requests and not the two that add the same numbers) — repaired: "CrystalsAndSyntomicWindows (#9840) also adds a SchemeAndStackFoundations §4.27, and AbelianDualityAndLiftingPartII (#9941) a §4.27 and a §4.28, each on another subject". The open heads confirm both.
- N01 (lists do not mention the new sections) — not repaired: written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.27, first statement, as cited by TwistedBundlesAndHermitianPencilsPartII 2.1 | `ℙ²`, `p = [0:0:1]`, `H = 𝒪(1)`, `t = (x, y)`; `𝔸²`, origin, `H = 𝒪` | `x, y` generate `I_p(1)`; image `{x·T_1 = y·T_0} ⊂ ℙ² × ℙ¹`; `𝒪(1)` ↦ `b^*H − E`: `(H − E)² = 1 − 1 = 0` (fibre class), `(H − E)·E = 1` (`E` a section); affine case gives `𝒪(−E)` | holds | none |
| §4.28(a), as cited by TwistedBundlesAndHermitianPencilsPartII 2.2 | `ℙ²`, `𝒪(2)`, `s = xy`; `ℙ² ⊔ ℙ²`; curve of genus `g`, degree 2 | two lines meeting in one point: connected; two disjoint lines, `X` not connected; two points, depth 1 < 2 | holds; hypotheses each needed | none |

The rows of the previous review for the other statements stand as in that review, of `f0368bc`: the folder's text is unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.27 | StableReduction §4.1 | yes, on main ("Blowups as projective morphisms") | yes | unchanged since `f0368bc` |

- Change since `f0368bc`: 0 lines in the folder. Outside it, TwistedBundlesAndHermitianPencilsPartII moves its *Needs:* citations from SchemeAndStackFoundations §§4.26 and 4.27 to §§4.27 and 4.28 (2.1 and 2.2) and from AlgebraicModuliForArithmeticGeometry §1.10 to §1.11; all 10 places where that README cites §4.27 or §4.28 now name the section this head has under that number, with its title where given.
- The description against the head (7 sentences bearing on this folder): `main` has §4.26 and the head adds §§4.27–4.28 at the end of Layer 4 (headings read at both); `main` has AlgebraicModuliForArithmeticGeometry §1.10 and the head adds §1.11; AlgebraicVectorBundles gains §4.3; outside the consumer's folder the diff changes only the three supplier READMEs (diffstat: 15, 63 and 100 added lines, none removed); "nothing else in those folders changes" (0 deletions, 0 Lean declarations changed); #9840 and #9941 add the same ids at their heads; the suppliers the new sections cite (StableReduction) are on main. None contradicted, no change of this folder left unstated.
- Seeded sample: none of the 15 sampled targets lies in changed or affected text; no locator is flagged unverified.
- Automatic checks: all passed. Dependency check: `depcheck: 160 roadmaps, 1140 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c2642d634799 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 66 `sorry` warnings and no other message; the file is unchanged since `f0368bc` and the pull request adds no declaration, so there is no signature to compare and no padding probe to run.
- Record: against the merge base the folder gains 100 lines and loses none; 0 layers or items removed, 0 ids changed, no fingerprint of an existing unit changes; `core = true` is set; nothing changes outside the four folders of the pull request.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII, and StableReduction Layer 4; shared: the blow-up as a relative Proj with `𝒪(1) = 𝒪(−E)`, owned by StableReduction §4.1 and cited, not restated. Two open pull requests add other sections under the ids §4.27 and §4.28, as the description now says: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared at this head (the previous review compared 6 passages with 2 sources, none shared; largest share in the change: the Stacks project, 4 of 4 locators); arrangement not compared, the change adding, removing and reordering no layer.

Research link: the roadmap is the scheme-theoretic base of the arithmetic-geometry roadmaps (README Summary). The added classical results (Stacks project, Varieties §33.48; blow-ups as in EGA II) are used by TwistedBundlesAndHermitianPencilsPartII 2.1–2.2 toward the Tate conjecture for divisors on surfaces over finite fields (both READMEs).

Scope: mainstream mathematics — the change adds classical scheme theory to a roadmap on main. §4.28(a) is Stacks Lemma 33.48.3 (0FD9), read in the Varieties chapter. §4.27 rests on EGA II (Publ. Math. IHÉS 8, 1961), Prop. 3.1.8(iii) and §8.1, and on Stacks Lemmas 31.33.13 and 54.3.1.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
