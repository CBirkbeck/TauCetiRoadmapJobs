# Review of PurityForFlatCohomology (pull request #8224 at 0e20112)
**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `8fbc132`: clause (c) and the *Needs* line of §7.16, and one new entry in the downstream consumers. The previous review had no finding; of its four small corrections two are repaired (the whole-layer citation is now HeightsRationalPointsAndObstructions §2.30, and clause (c) is quoted from that section with the sign `α_i`), one is partly repaired and one concerns text the pull request did not write. The changed text is correct against the supplier sections at this head and raises no finding. Accepted with two small corrections, none blocking; the title and description agree with this head for this folder. Nothing is left for a human to decide.

## C01 — Three of the README's lists still do not record what §7.16 uses

A reader who looks up this roadmap's suppliers does not learn that §7.16 rests on HeightsRationalPointsAndObstructions §2.30 and on AlgebraicModuliForArithmeticGeometry §4.20. The *Needs* line of §7.16 (lines 3018–3019) cites both, but the Dependencies paragraph of Layer 7 (line 3037 onwards) names "AlgebraicModuliForArithmeticGeometry §§4.1–4.3" only and no section of HeightsRationalPointsAndObstructions; `## Exact supplier contracts` has no entry for HeightsRationalPointsAndObstructions, and its AlgebraicModuliForArithmeticGeometry entry (lines 681–688) stops at §4.3. The consumer entry for TwistedBundlesAndHermitianPencilsPartIV asked for last time is now there (lines 3469–3470) and is accurate.

Three added lines would complete it: a sentence at the end of the Dependencies paragraph of Layer 7 ("§7.16 uses §7.10, HeightsRationalPointsAndObstructions §2.30, AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20 and SchemeAndStackFoundations §2.22"); a sentence at the end of the AlgebraicModuliForArithmeticGeometry entry naming §4.20 for §7.16; a subsection `### From TauCetiRoadmap.HeightsRationalPointsAndObstructions` naming §2.30. The description's list of what the pull request adds to this folder would then name them as it names the consumer entry.

## C02 — Untouched text: the contract with PrismaticCohomologyPartII under Exact supplier contracts (README, line 810) is a supplier gap inherited from main

The paragraph that opens "What PrismaticCohomologyPartII must provide" asks that roadmap for the prismatic Dieudonné equivalence over perfectoid rings ([ALB23] Theorem 5.4), which PrismaticCohomologyPartII Layer 4 on `main` does not state. This pull request did not write the paragraph and a repair of this review leaves it alone. A separate pull request would state the equivalence in PrismaticCohomologyPartII, as a new section at the end of its Layer 4, and cite it here; or state it in this roadmap if it is special to it.

## Previous findings

The previous report (of `8fbc132`) had no finding. Its small corrections:

- C01 — partly repaired: "TwistedBundlesAndHermitianPencilsPartIV imports the Brauer comparison of §7.10 and the common rank … of §7.16(b), used in its 7.5" is added; Layer 7's Dependencies and the supplier contracts are unchanged (C01 above).
- C02 — repaired: "*Needs:* §7.10; HeightsRationalPointsAndObstructions §2.30; AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20; SchemeAndStackFoundations §2.22."
- C03 — repaired: "by HeightsRationalPointsAndObstructions §2.30, `End(E)` descends to an Azumaya algebra of degree `r` and `𝒢_i` is equivalent, by a band-preserving equivalence, to the gerbe of local splittings … is `α_i`."
- C04 — not repaired, and not the pull request's text: written again as C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.16(c) at this head | `Spec ℚ_p`, `α` of invariant `1/3`, `E` of weight one, rank `3` | `End(E)` central simple of degree `3`; §2.30: `𝒢` ≃ gerbe of local splittings, band-preserving, so class `1/3`; README now `α_i = 1/3`; [dJ02] §2.13: `1/3` | agrees with supplier and source | none |
| 7.16(c), sign convention | `X = Spec k`, `A = Mat_r(k)`, object `(k^r, id)`, scalar `λ` | §2.30's morphisms (pullback of `V′` to `V`): `λ` acts on the tautological module by `λ`, weight `+1`; the opposite direction gives `λ⁻¹`, weight `−1`, class `−α` | the `+` holds with "the convention of that section", which (c) names | none |
| 7.16(c), neutral gerbe | `B𝔾_m` over `ℙ¹`, `E = O ⊕ O(2)` | `End(E)` Azumaya of degree `2`, class `0 = α`; not `Mat₂(O)` (5 global sections against 4), still class `0` | holds | none |
| Check 3 of 7.16 against new (c) | class `β` of infinite order, `E` of constant rank `r` | (c): class of `End(E)` is `β`; degree `r` kills it: `rβ = 0`, contradiction | true, consistent with (c) | none |
| consumer entry | TwistedBundlesAndHermitianPencilsPartIV 7.5 | its route uses §7.16 clause (b); its *Needs* cites §§7.10 and 7.16; entry says §7.10 and §7.16(b), "used in its 7.5" | true | none |

The rows of the previous review for the untouched statements (7.16(a), (b), Checks 1 and 2, §7.10) stand as in the previous review, of `8fbc132`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.16 | HeightsRationalPointsAndObstructions §2.30 | yes, at this head | yes: weight-one locally free modules on `𝔾_m`-banded gerbes over any `X`, pullback, tautological module of rank the degree, descent of `End(E)` to an Azumaya algebra of degree the rank, band-preserving equivalence to the gerbe of local splittings, "the two have the same class" | unchanged since `8fbc132` |
| 7.16 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, on main | yes: band-preserving classes of `A`-gerbes classified by `H²(A)` | none |
| 7.16 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, on main | yes: the class of a banded gerbe on an arbitrary site, with its orientation | none |
| 7.16 | SchemeAndStackFoundations §2.22 | yes, on main and at this head | yes: `toH2` built from the gerbe of local splittings, its band by `𝔾_m` and the associated `H²` class; degree; `End(E)` | §2.22 does not write the direction of the gerbe's morphisms; §2.30 does, for "the gerbe of local splittings (SchemeAndStackFoundations §2.22)", and (c) names that convention |

- Supplier sections opened at this head: HeightsRationalPointsAndObstructions §2.30 (statement, route, four Checks), SchemeAndStackFoundations §2.22 (the `toH2` paragraph), AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20; the consumer's 7.5, its *Needs* line and its supplier contract for this roadmap.
- Source locator read again: [dJ02] §2.13 (the class of the endomorphism algebra of an `α`-twisted sheaf is `α`); the new clause (c) shares no wording with it.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 137 roadmaps, 686 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`. Citation signs: 0 problems. Supplier-gap check: no new gap; the inherited one is C02.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) exits 0 with 15 `sorry` warnings and no error. The diff changes no Lean statement; §7.16 has no Lean declaration (neither pinned library has modules on a gerbe).
- Record: no layer or item removed, renumbered or retitled against `aac8359`; the folder's change is 32 inserted lines (§7.16 after §7.15, and the consumer entry); nothing outside the pull request's five folders changes.
- Seeded sample: none of the 15 sampled targets lies in the changed passages; §7.10, which §7.16 cites, is untouched and was checked in the previous review.
- Pull request's text: for this folder the description says "new sections at the end of a layer, cited from this roadmap" and "also one entry in its downstream consumers, naming the sections of it that this roadmap's 7.5 uses", and lists "PurityForFlatCohomology §7.16 (its statement and its *Needs* line)" among the citations of §2.30 that follow a renumbering: each is what the head shows. The title names the roadmap the pull request adds.
- Filed text: none found.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings, LocalPurity, SchemeAndStackFoundations; nothing shared with §7.16 by them. Clause (c) is now a quotation of HeightsRationalPointsAndObstructions §2.30, its owner. The two other open pull requests that change this roadmap merge cleanly with this head.

Source independence: changed passages only, 2 passages (clause (c) of §7.16, the consumer entry) compared with 2 sources ([dJ02] §2.13; the text of HeightsRationalPointsAndObstructions §2.30), none shared beyond standard terms; largest share [CS24], 137 of 225 bracketed source citations; arrangement not compared (no layer added, removed or reordered).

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
