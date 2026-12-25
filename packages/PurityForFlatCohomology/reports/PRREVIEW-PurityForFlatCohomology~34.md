# Review of PurityForFlatCohomology (pull request #8224 at 8fbc132)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `aac8359`. The change is the one added section, §7.16 (twisted sheaves of a common rank on `𝔾_m`-gerbes with torsion classes over a scheme with an ample invertible sheaf); the folder is unchanged since the previous review, and the only change of the pull request since then is in HeightsRationalPointsAndObstructions §2.30, which §7.16 cites. I read §7.16's statement, route, *Needs* citations and three Checks against de Jong's note, the four supplier sections as they stand at this head, and computed instances: it is correct and raises no finding. Accepted with four small corrections, none blocking; the previous review had no finding, and its four small corrections stand as they were (C03 now with a sharper form, because §2.30 has since fixed the sign). Nothing is left for a human to decide.

## C01 — The README's lists do not record what §7.16 uses or which roadmap uses it

A reader who looks up this roadmap's suppliers or consumers does not learn that §7.16 rests on HeightsRationalPointsAndObstructions and on AlgebraicModuliForArithmeticGeometry §4.20, or that TwistedBundlesAndHermitianPencilsPartIV imports §§7.10 and 7.16 (its 7.5, *Needs* line and supplier contract). The *Needs* line of §7.16 (line 3016) cites both suppliers, but Layer 7's Dependencies paragraph names AlgebraicModuliForArithmeticGeometry §§4.1–4.3 only; `## Exact supplier contracts` has no HeightsRationalPointsAndObstructions entry and its AlgebraicModuliForArithmeticGeometry entry stops at §§4.1–4.3; `## Downstream consumers` names only FlatCohomologyOfHenselianAndCompleteRings.

Four added lines would complete them, each in a place a supplier addition may add to: a sentence at the end of the Dependencies paragraph of Layer 7; a sentence at the end of the AlgebraicModuliForArithmeticGeometry entry naming §4.20 for §7.16; a subsection `### From TauCetiRoadmap.HeightsRationalPointsAndObstructions` naming its section on twisted modules; a consumer entry for TwistedBundlesAndHermitianPencilsPartIV naming §§7.10 and 7.16. The pull request already does this for its additions to HeightsRationalPointsAndObstructions and EtaleCohomologyFoundations.

## C02 — §7.16 cites all of HeightsRationalPointsAndObstructions Layer 2 where it uses one section

The *Needs* line (line 3016) reads "HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on `𝔾_m`-banded gerbes)". Read section by section, that is a need of every section of the layer, the Brauer–Manin and adelic material included, where §7.16 uses one: §2.30 at this head, "Twisted modules on 𝔾_m-banded gerbes". Citing `HeightsRationalPointsAndObstructions §2.30` would be exact, as the consumer's own *Needs* line for its 7.5 already does. The pull request's description says this §2.30 becomes §2.31 if the open pull request that adds RankGapsOnThickCrosses merges first; the citation here would follow with the others listed there.

## C03 — Clause (c) of §7.16 restates the endomorphism statement of HeightsRationalPointsAndObstructions §2.30, and with a weaker sign than §2.30 now has

Two roadmaps carry the same target, and at this head they no longer say the same thing. HeightsRationalPointsAndObstructions §2.30 now fixes the direction of the morphisms of the gerbe of local splittings, and states that a locally free `E` of weight one and positive rank gives a band-preserving equivalence from `𝒢` to the gerbe of local splittings of the descended algebra, "so that the two have the same class". §7.16(c) (lines 3006–3009) still says the class of `End(E)` "is `α_i` or `−α_i`, the sign being that of the convention of AlgebraicModuliForArithmeticGeometry §4.20". That is true as a disjunction, so nothing stated is false; but it leaves open what the supplier has decided, and de Jong's §2.13 gives `α` itself.

The smallest change: write (c) as a consequence quoted from the supplier ("by HeightsRationalPointsAndObstructions §2.30, `End(E)` descends to an Azumaya algebra of degree `r` whose gerbe of local splittings is equivalent to `𝒢_i`, so its class under the map of SchemeAndStackFoundations §2.22 is `α_i`"), which leaves one owner. Check 3 of §7.16 is unaffected: it needs only that `r` kills the class.

## C04 — Untouched text: the contract with PrismaticCohomologyPartII under Exact supplier contracts (README, line 810) is a supplier gap inherited from main

The paragraph that opens "What PrismaticCohomologyPartII must provide" asks that roadmap for the prismatic Dieudonné equivalence over perfectoid rings ([ALB23] Theorem 5.4), which PrismaticCohomologyPartII Layer 4 on `main` does not state. This pull request did not write the paragraph and a repair of this review leaves it alone. A separate pull request would state the equivalence in PrismaticCohomologyPartII, as a new section at the end of its Layer 4, and cite it here; or state it in this roadmap if it is special to it.

## Questions for the author

- For C03: SchemeAndStackFoundations §2.22 builds `SchemeBrauerGroup.toH2` from "the gerbe of local splittings, its band by `𝔾_m` … the associated `H²` class" without saying that this class is the one AlgebraicModuliForArithmeticGeometry §4.20 attaches to a banded gerbe, nor with which direction of morphisms the band is taken. If it is that class with the banding HeightsRationalPointsAndObstructions §2.30 now writes out, the sign in §7.16(c) is `+`. Is that the intended reading of §2.22? I could not settle it from the three texts.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.16(a) nonempty, closed under multiples | `X = Spec ℝ`, splitting gerbe of `ℍ` | rank-`r` twisted sheaf = `ℍ`-module of `ℝ`-dimension `2r`; `ℍ`-modules have dimension `4k`; so `R = {2, 4, …}`, and `deg ℍ = 2 ∈ R` | holds | none |
| 7.16(a), constant-rank step of the route | `X = Spec(ℝ × ℂ)`, `α = ([ℍ], 0)` | `B = ℍ × ℂ` has degree `(2, 1)`; one copy and two copies give `(2, 2)`; rank `1` impossible on the `ℝ` piece; `R = 2ℕ_{≥1}` | holds; step needed | none |
| 7.16(a), quasi-compactness | `⊔_n Spec K_n`, `2α = 0`, index of `α` on `K_n` equal to `2^n` | constant `r` needs `2^n ∣ r` for all `n`: `R = ∅`; this `X` has no ample sheaf | hypothesis used | none |
| 7.16(a), empty base, rank 0 | `X = ∅`; `r = 0` | every `r ≥ 1` vacuously; `r = 0` excluded by `r ≥ 1` (the zero module would lie in every `R_i`) | holds | none |
| 7.16(b) | `Spec ℚ_p`, invariants `1/2`, `1/3`; `m = 0`; `m = 1` | `R_1 = 2ℕ`, `R_2 = 3ℕ`, `6` in both; `m = 0`: `r = 1`; `m = 1`: (a) | holds | none |
| 7.16(c) | `Spec ℚ_p`, invariant `1/3`, `E` of rank `3` | `End(E)` central simple of degree `3`; README: class in `{1/3, 2/3}`; §2.30 at this head and [dJ02] §2.13: `1/3` | true, weaker than supplier (C03) | none |
| Check 1 of 7.16 | `ℍ` over `ℝ`; neutral gerbe | `{2, 4, …}`; neutral: vector bundles of rank `r`, `{1, 2, …}` | true | none |
| Check 2 of 7.16 | `m = 0` | empty intersection is all `r ≥ 1`, contains `1` | true | none |
| Check 3 of 7.16 | class `β` of infinite order on a quasi-affine `U_R` (Segre-cone example of §7.12's Checks) | rank `r`: degree-`r` Azumaya class is `r`-torsion, equals `±β`, so `rβ = 0`: contradiction | true, not vacuous | none |
| 7.10 (cited) | `X = Spec K` | `Br(K) → H²(K, 𝔾_m)` bijective; route of 7.16 uses surjectivity onto torsion only | consistent | none |
| HeightsRationalPointsAndObstructions §2.30 at this head (cited) | `X = Spec k`, `A = Mat_r(k)`, object `(k^r, id)` | automorphism `λ` acts on tautological module by `λ`: weight `+1`, rank `r`; the route of 7.16 uses weight one and rank = degree | matches the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.16 | HeightsRationalPointsAndObstructions Layer 2 (its §2.30) | yes, at this head | yes: weight-`w` modules on `𝔾_m`-banded gerbes over any `X`, pullback along maps of gerbes, tautological module of weight one and rank the degree, descent of `End(E)` to an Azumaya algebra of degree the rank | whole-layer citation (C02); class now "the same", not ± (C03) |
| 7.16 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, on main | yes: classification of band-preserving classes by `H²` on a site with terminal object | small étale site of `X` has terminal object `X` |
| 7.16 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, on main | yes: the class of a banded gerbe and its orientation on arbitrary sites | names no Azumaya algebra (Question) |
| 7.16 | SchemeAndStackFoundations §2.22 | yes, on main and at this head | yes: `toH2` from the gerbe of local splittings, degree, endomorphism algebras, `toCohomologicalBrauer` | none |

- Source locators checked against the text: [dJ02] Theorem 1.1 (dJ02 lines 8–11), §2.13 and Lemma 2.14 (lines 117–141), proof of Lemma 3.4 (lines 169–181); §7.16 shares no wording with them.
- Cross-roadmap citations resolved: the four of the table at this head, and the consumer's seven citations of §7.16 (TwistedBundlesAndHermitianPencilsPartIV 7.5, its Dependencies, scope and contract): each names §7.16 or §§7.10 and 7.16 and uses clause (b).
- Automatic checks at this head: all passed. Dependency check: `depcheck: 137 roadmaps, 681 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`. Supplier-gap check: no new gap, the inherited one is C04.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) exits 0 with 15 `sorry` warnings and no error; the elaborated signatures show no lost binder. §7.16 has no Lean declaration: neither pinned library has modules on a gerbe, so it is not statable.
- Record: README at `aac8359` against this head: no layer or item removed, renumbered or retitled; 29 lines inserted after §7.15 and before Layer 7's Examples; ids 7.1–7.15 untouched.
- Seeded sample: none of the 15 sampled targets lies in the changed or affected text except §7.10 (cited by §7.16), whose locator [dJ02] Theorem 1.1 and hypothesis (ample invertible sheaf, EGA II 4.5.3) were read again and hold; the README flags no locator as unverified.
- Pull request's text: for this folder it says "new sections at the end of a layer, cited from this roadmap"; the head shows exactly that.
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencilsPartIV 7.5 (one common rank for finitely many torsion gerbes), 4 clauses: scheme with an ample invertible sheaf → §7.16's hypothesis (that of §7.10); `𝔾_m`-gerbes and classes → AlgebraicModuliForArithmeticGeometry §4.3; twisted sheaf of weight one → HeightsRationalPointsAndObstructions §2.30; common `r` → §7.16(b).

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings, LocalPurity, SchemeAndStackFoundations; nothing shared with §7.16 by them. Among §7.16's suppliers, clause (c) is shared with HeightsRationalPointsAndObstructions §2.30, its owner (C03). The open pull requests that also change this roadmap merge cleanly with this head.

Source independence: changed passages only, 5 passages of §7.16 (statement, route, three Checks) compared with 2 sources ([dJ02] §§2.13–2.14 and proof of Lemma 3.4; the text of HeightsRationalPointsAndObstructions §2.30), none shared beyond standard terms; largest share [CS24], 137 of 225 bracketed source citations; arrangement not compared (no layer added, removed or reordered).

Research link: §7.16 is the twisted-sheaf form (de Jong 2002, §2.13 and Lemma 2.14) of the Gabber–de Jong comparison that §7.10 states. Česnavičius–Scholze 2024 use that comparison to prove Gabber's conjecture on the local Brauer group of complete intersections (Theorem 7.2.5). Rests on README §§7.10 and 7.12 and [CS24] p. 90.

Scope: mainstream mathematics — §7.16 restates the twisted-sheaf form of Gabber's theorem in de Jong's note (author's page; §2.13, Lemma 2.14), which [CS24] (Ann. of Math. 199, 2024) invokes for Theorem 7.2.5; the headlines rest on [CS24] and [C19] (Duke Math. J. 168, 2019), venues read from the manifest's DOIs.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made for this head, and the pull request carries no record file under `goals/fingerprint-changes/`; whether the added §7.16 needs an entry was not checked.

## Source issues

- **Misprint** in dJ02 at the proof of Lemma 3.4, p. 5: the source says to make the rank of the twisted sheaf constant by taking suitable direct summands; it should be suitable direct sums (copies on each connected component), which raise the rank; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
