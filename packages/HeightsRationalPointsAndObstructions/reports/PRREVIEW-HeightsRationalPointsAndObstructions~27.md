# Review of HeightsRationalPointsAndObstructions (pull request #7685 at 096c981)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `2ce376f`, all in §2.30, together with the pull request's title and description. The repairs are correct: the *Needs:* line now cites SchemeAndStackFoundations §0.32, which states the rank, projection-formula and base-change facts used; the base-change clause is restricted to noetherian X̃, which keeps it inside the carrier of §2.6a; and the Check's `ζ⁴=ζ` in μ₃ is right. There is no finding. There are three small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The README's supplier lists still do not record what §2.30 takes

A reader of the contracts misses the edge that §2.30 adds. Layer 2's `### Dependencies` paragraph (line 1456) names "SchemeAndStackFoundations §§0.8–9 and 2.22" and no section of AlgebraicModuliForArithmeticGeometry, and the SchemeAndStackFoundations entry of the supplier contracts (line 108) lists §§0.8–9, 1.13–17, 2.3, 2.11, 2.15, 2.22 and 3.1–7, while the *Needs:* line of §2.30 (line 1439) cites SchemeAndStackFoundations §0.32 and AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2. A sentence at the end of each would do, for instance "Section 2.30 uses SchemeAndStackFoundations §0.32 and AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2."

## C02 — The description does not say that #8224 adds a §2.30 to this roadmap as well

The description lists, for SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry, the other open pull requests that add a section under an id this one adds, and says which citations follow a renumbering; for HeightsRationalPointsAndObstructions it names none. TwistedBundlesAndHermitianPencilsPartIV (#8224) adds "2.30 Twisted modules on 𝔾_m-banded gerbes" at the end of Layer 2 at its head (its README, line 1437), where this pull request adds "2.30 Direct images of twisted modules" (line 1437), so the two conflict in this README. The second to merge renumbers its addition and its citations. The description would be right with a paragraph such as: "In HeightsRationalPointsAndObstructions, TwistedBundlesAndHermitianPencilsPartIV (#8224) adds a differently titled §2.30 at the end of Layer 2. If this pull request merges after it, its §2.30 takes the next free id of that layer, and the citations of it in RankGapsOnThickCrosses follow."

## C03 — Untouched text: README, References, line 3099, the Lieblich entry gives arXiv math/0511244 the wrong title

§2.30 cites "Lieblich Lemma 3.1.3.5 and Proposition 4.1.1.1", and the reader's way to the paper is the entry "M. Lieblich, Moduli of twisted sheaves (arXiv math/0511244), §3.1". The paper at that arXiv id is *Twisted sheaves and the period-index problem*, and the locators of §§2.6a, 2.6c and 2.30 are in it; only the title is wrong. For a separate pull request: correct the title and widen the locator to §§3.1 and 4.1.1.

## N01 — `TwistedModule.pushforward` is in code font, but `Suggested.lean` declares no such name

In §2.30 (line 1439) a reader cannot tell it from a declaration. Write it as a proposed name in prose, or declare it.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `2ce376f`) had no finding. Of its remarks: C01 (whole Layer 0 on the *Needs:* line) repaired, the line now ends "SchemeAndStackFoundations §0.32"; C02 (supplier lists) not repaired, carried as C01; C03 (base change) repaired, "along every X̃→X with X̃ noetherian"; C04 (Lieblich title) not repaired, carried as C03; C05 is deferred (D01); N01 (braces) repaired, "(f_𝒢)_*", "(f_𝒢)^*E", "ζ⁴=ζ"; N02 (code-font name) not repaired, carried as N01. No repair introduced a new problem.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, on main and at this head (README line 1906) | yes: gerbes with local nonemptiness and local isomorphism, stable under base change | untouched by this pull request |
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, on main and at this head (line 1980) | yes: abelian bandings compatible with restriction, so the μ_n-band restricts to 𝒢 ×_X X′ | untouched by this pull request |
| 2.30 | SchemeAndStackFoundations §0.32 | yes, added at this head (line 2661) | yes: *rank_pushforward* (constant rank r·m for f finite, flat, finitely presented of constant rank r), the projection formula, base change for affine f | id shared with other open additions (D01) |

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.30: base change along X̃→X, X̃ noetherian | X̃=Spec κ(x); X̃=X, identity; X̃=∅; X̃ a polynomial ring in infinitely many variables | Fibre of the image = sections over 𝒢′_x; identity: both sides (f_𝒢)_*F′; ∅: 0=0; non-noetherian X̃ now excluded, X′×_X X̃ finite over X̃ so noetherian | holds, inside §2.6a's carrier | none |
| §2.30 Check 1: ζ⁴=ζ | n=3, i=2, two-sheeted trivial cover | 4 mod 3 = 1, so ζ⁴=ζ; ζ²≠ζ as ζ≠1; rank 1→2=2·1 | true; excludes the degree-multiplied weight | none |
| §2.30 notation (f_𝒢)_*, (f_𝒢)^* | projection formula with E=O; X′=X⊔X | (f_𝒢)_*F′⊗O=(f_𝒢)_*F′; (F′₁⊗E)⊕(F′₂⊗E)=(F′₁⊕F′₂)⊗E | same statement as before, holds | none |
| §2.30 *Needs:* SchemeAndStackFoundations §0.32 | d=2, r=1; d=0 | supplier gives r·m: 2·1=2, 0·r=0; equals the d·r of §2.30 | supplier covers the use | none |

The rows of the previous review for untouched statements stand as in the previous review, of `2ce376f`.

- Source locators checked against the text: none new; the changed lines alter no locator. The README flags no locator as unverified, and none of the fifteen seeded targets lies in or cites the changed text.
- Library declarations: none newly opened; the changed lines name none.
- Cross-roadmap citations resolved: 3 (table above); RankGapsOnThickCrosses cites HeightsRationalPointsAndObstructions §2.30, which this head has.
- Record: against the merge base `784cd2c` the folder has 9 insertions and no deletion; no heading, layer, item or Lean declaration removed; `Suggested.lean` unchanged. No unit of the folder changes fingerprint.
- Dependency check: `depcheck: 128 roadmaps, 625 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 784cd2cc8ac9`. Every automatic check passed; no change outside the pull request's own folders and record.
- Elaboration of `Suggested.lean`: 7 `declaration uses sorry` warnings, no error.
- Title and description read against the head: one omission (C02); no sentence contradicted. The id §0.32 of SchemeAndStackFoundations is still added by #7690, #7710 and #8268 at their heads, as the description says.
- Filed text: none found.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII, ArakelovGeometryAndAbelianHeights; nothing shared. The §2.30 of #8224 (twisted modules on 𝔾_m-banded gerbes) states no direct image, so no object is owned twice; only the id is shared (C02).

Source independence: changed passages only; 2 passages (the base-change clause, the Check) compared with 1 source (Lieblich, arXiv math/0511244v4), none shared; largest share that source, 2 of 2 locators in the changed text; arrangement not compared, since no layer is added, removed or reordered.

Research link: §2.30 is the direct image of twisted sheaves along finite locally free maps that Lieblich (2008) uses to reprove Gabber's theorem and in period-index reductions; this README's §§2.6a–2.6d use it. Rests on the README's sections and on the source as read.

Scope: mainstream mathematics — the added §2.30 is stated in the proofs of Lemma 3.1.3.5 and Proposition 4.1.1.1 of Lieblich, *Twisted sheaves and the period-index problem*, Compositio Math. 144 (2008) 1–31. The venue was verified through its DOI's Crossref record, and the text read at arXiv math/0511244v4. The field is algebraic geometry. The author of the pull request is not the source's author.

## Filed text

Filed text: none found.

## Not verifiable

- The numbering of the published Compositio version of Lieblich's paper (paywalled); the locators were read in arXiv v4.

## Source issues

- none

## For the human reviewers

- none
