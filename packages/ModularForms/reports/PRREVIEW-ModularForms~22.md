# Review of ModularForms (pull request #4811 at 8679e99)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `2defaf5`: in the proof paragraph of §10E the two expressions `H⁰(C;E*⊗K_C(−nD))` and `H⁰(C;E*⊗K_C)` are now code spans, which stops their two asterisks from pairing as emphasis; the mathematics is unchanged and was recomputed on two instances. The previous review had no finding, and none arises; its three small corrections and two format notes are untouched by the change and are written again below, none blocking. Accepted, with three small corrections (one about untouched text), two format notes (one about untouched text) and one question; nothing is left for the human reviewers to decide.

## C01 — The two new units give no source locator for their statements

Not repaired (the text is unchanged). §7.2 (lines 585–621) and §10E (lines 1389–1421) each state a standard theorem with its proof written out, but neither cites a source, unlike the other units of this README. A reader who wants to check the bad-prime form of the Euler factor or the vanishing theorem against the literature has nowhere to look. Nothing is unsupported: both statements hold, and every input of both proofs is named in its *Needs:* line. The pull request's description says that units without a source line derive their statement from the sections their *Needs:* line names; the README itself does not say so.

The smallest change would be one locator to a standard text in each unit (for §7.2, Diamond–Shurman §5.9, already cited by §7.1 for the L-series), or one clause in each saying that the argument given is this roadmap's own.

## C02 — The supplier contracts do not list ComplexKahlerGeometry, the one roadmap supplier the change adds

Not repaired. The *Needs:* line of §10E (lines 1419–1421) adds ComplexKahlerGeometry §§2.5, 4.1, 4.4 and 5.10. But `## Exact supplier contracts` (from line 1633) has subsections only for AlgebraicCurves, FuchsianOrbifolds, ModularCurves and PolynomialGaloisGroups, and Scope and ownership does not name it either: the name occurs in the README only at line 1419. A reader who takes the contracts as the list of suppliers misses it.

Add a `### From TauCetiRoadmap.ComplexKahlerGeometry` subsection naming what is assumed:
- holomorphic vector bundles of locally constant finite rank, with tensor products and duals (4.1, 4.4);
- the bundle-valued Dolbeault comparison (2.5);
- finite-dimensionality and Serre duality on a compact base, with varying rank, several components and the empty base allowed (5.10).

## C03 — Untouched text: Downstream consumers and Scope and ownership name a roadmap EllipticPeriods that does not exist

Lines 1517, 1619 and 1626 of the README say that EllipticPeriods §2.4 consumes the lattice–modular comparison `g₂ = (4π⁴/3)E₄` of §10D. No roadmap of that name is on `main` or in an open pull request. In a separate pull request, name the roadmap that takes the comparison, or drop the clause.

## N01 — Layer 7's title and the Dependencies paragraphs of Layers 7 and 10 describe only the earlier units

Layer 7 is titled "sharp L-series convergence", and its Examples and Dependencies (lines 623–630) speak only of §7.1. Layer 10's Dependencies (lines 1430–1438) mention neither §10E nor ComplexKahlerGeometry. A sentence for each new unit in its layer's Dependencies would do. If Layer 7 is retitled, it keeps its old anchor.

## N02 — Untouched text: the subsection "Real Fourier expansions and self-duality of modular forms" of §9.1 is written in TeX

Lines 885–912 use dollar delimiters and macros (`\mathrm{GL}_2(\mathbb R)`, `f^\rho`) where the rest of the README uses Unicode, so the formulas do not render. These could be rewritten in Unicode in a separate pull request.

## Questions for the author

- §10E forms `E⊗𝒪(nD)` with `𝒪(nD)` "built on each component as in §10B". §10B builds the divisor sheaf over its own holomorphic structure sheaf. ComplexKahlerGeometry 4.1 forms tensor products of its native bundles, and rebuilds a bundle only from a locally free module over its structure sheaf R. Is §10B's structure sheaf meant to be that R, so that 4.1's reconstruction turns `𝒪(nD)` into a bundle? Or is a comparison needed that no unit states? What stopped me: §10B does not say which carrier its line bundles live on, and I did not trace FuchsianOrbifolds Layers 4–5 for it.

## Previous findings

- The previous report (of `2defaf5`) had no finding R01, R02, …: it accepted with small corrections C01–C03, format notes N01–N02 and one question. None is repaired (their text is unchanged); each is written again above. The change introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed (statement / other side) | Result | Change |
|---|---|---|---|---|
| §10E proof, Serre-duality step in the changed sentence (line 1404) | ℙ¹, D=P, E=𝒪(−3)⊕𝒪, n=1, 2 | n=1: `E*⊗K(−D)=𝒪⊕𝒪(−3)`, h⁰=1; `h¹(E(D))=h¹(𝒪(−2))+h¹(𝒪(1))=1`. n=2: `𝒪(−1)⊕𝒪(−4)`, h⁰=0=h¹ | holds; agrees with Check 1 (n₀=2) | none |
| Same sentence: `H⁰(E*⊗K(−nD))` as a decreasing chain in `H⁰(E*⊗K)` | genus one, E=𝒪, D=P | `H⁰(K)=ℂ`; n=0: dim 1 = h¹(𝒪); n=1: `H⁰(𝒪(−P))=0` = h¹(𝒪(P)) | holds; chain 1, 0, 0, … | none |
| The change itself | line 1404 before and after | before: `E*…E*` outside code, the two asterisks pair as emphasis; after: both expressions in code spans, characters identical | rendering repaired, text unchanged | none |

The rows for the untouched statements stand as in the previous review, of `2defaf5`.

- Change since `2defaf5`: 1 insertion, 1 deletion in `TauCetiRoadmap/ModularForms/README.md` (line 1404); `Suggested.lean` unchanged. Against `main` the folder still shows 73 insertions and 0 deletions; no layer, item, heading or anchor is removed or retitled.
- Sample: no seeded target falls in the changed sentence; it carries no source locator, and the README flags none as unverified. Source locators checked: 0.
- Library declarations opened: 0 new (the changed sentence names none).
- Cross-roadmap citations resolved again (3): ComplexKahlerGeometry is on `main` (the *Needs:* line of §10E); CMRankZeroConverse (lines 250, 300, 334) and QSeriesPartitionsAndMockModularForms (line 1293) at this head still cite §7.2 and §10E, as the consumer line 1529 says.
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` gives 11 `sorry` warnings and nothing else. Automatic checks: the only failures are the TeX delimiters and macros of lines 885–904 (N02).
- Pull request's text: for this folder it names §7.2, §10E and the new dependency on ComplexKahlerGeometry, which is what the head has; nothing changed outside the roadmap folders the pull request owns.
- Overlap check: read HalfIntegralWeightModularForms, MaassForms, SiegelModularForms; nothing shared with the change. The other open pull requests listed as conflicting with this one conflict in other folders, not in this one.

Source independence: 1 changed passage compared (changed passages only) with 0 sources, since it cites none; no layer was added, removed or reordered, so the contents were not compared.

Research link: per the README's References and Downstream consumers, the roadmap is the classical theory beneath Deligne–Serre 1974 (weight-one forms, §8.1), Atkin–Li 1978 (twists of newforms) and Popa–Zagier 2017 (the trace formula, §11.1). §7.2 supplies CMRankZeroConverse's central L-values.

## Not verifiable

- none: the change cites no source and names no declaration.

## Source issues

- none

## For the human reviewers

- none
