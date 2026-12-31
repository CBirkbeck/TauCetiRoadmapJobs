# Review of UnitaryLieSuperalgebras (pull request #10636 at f585b04)
**Verdict:** needs changes

**Summary.** Changes are still needed, for two reasons that do not touch the truth of any statement: `Suggested.lean` still does not build at this head, because the roadmap module it imports is not in the tree, and §0.5 still plans the conjugacy of compact conjugations, which two roadmaps on main state. The locators asked for are now at every claim, the two *Needs:* lines and the module docstring are repaired, and no changed passage was found false. There are two format notes, carried over, neither blocking. The cited papers still cannot be read legally, so the new locators are unchecked against the texts; this is noted for the human reviewers.

## R01 (P2) — `Suggested.lean` still does not build at this head: its first import is a module that the tree does not contain

Nothing changed here since the previous review. Line 1 of `TauCetiRoadmap/UnitaryLieSuperalgebras/Suggested.lean` is `import TauCetiRoadmap.LieSuperalgebras.Suggested`, the folder `TauCetiRoadmap/LieSuperalgebras/` is added by another open pull request and is absent from this tree and from main, and the build of `TauCetiRoadmap.UnitaryLieSuperalgebras.Suggested` stops with "bad import". Until it builds the file is no acceptance test.

The missing module is the only cause: a scratch copy with the `Suggested.lean` of LieSuperalgebras at its open head placed in front of this file elaborates at this repository's pins with `sorry` as the only warning (21 of them, no error), and the eight elaborated theorem signatures agree with the README (table below). The smallest change is unchanged: rebase onto main once LieSuperalgebras is there, so that the import resolves.

## R02 (P2) — §0.5 still plans the conjugacy of compact conjugations, which LieGroups §7.10 and RealSemisimpleLieGroups §0.2 on main already state

The contract sentence that misdescribed LieGroups §7.10 is corrected, but the target itself stands: §0.5 (line 163) still reads "Prove that two compact conjugations τ, τ′ of a semisimple complex Lie algebra are related by an automorphism exp(ad X)", the *Needs:* line of §0.5 cites no roadmap for it, and the scope section (line 773) now gives the reason "It is proved here so that this roadmap does not wait for the group-level theorem in LieGroups §7.10." That a statement is quicker to reach here is not a ground for a second owner: the library would get the theorem planned twice, and a reader of either roadmap cannot tell which one owns it.

The statement has a purely Lie-algebraic owner on main besides LieGroups §7.10. `TauCetiRoadmap/RealSemisimpleLieGroups/README.md` §0.2 states that any two Cartan involutions θ, θ′ of a real semisimple Lie algebra satisfy `θ′ = e^{ad Z} θ e^{−ad Z}`, with the step "two commuting Cartan involutions are equal" in its route, and its §0.3 states that a compact real form of a complex semisimple Lie algebra, viewed as real, gives a Cartan involution. Applied to the underlying real Lie algebra this is the second paragraph of §0.5 word for word (it is Knapp, Corollary 6.20, deduced from Corollary 6.19 in the same way). The pinned Tau Ceti has `TauCeti.IsCompactConjugation.exists_exp_ad_commute` and `TauCeti.IsCompactConjugation.exists_lieEquiv_commute` in `Algebra/Lie/CompactRealForm/`, and no declaration that concludes equality or conjugacy, so the last step is still a roadmap statement and not a library fact.

Smallest change: on the *Needs:* lines of §0.5 and §1.4 cite RealSemisimpleLieGroups §§0.2–0.3 (or LieGroups §7.10) for the conjugacy; turn the second paragraph of §0.5 from "Prove that …" into a remark that says how the conjugacy follows from the cited section and from the two library declarations; and replace the two sentences that speak of waiting (line 773, and "If that statement is available first as a separate theorem, use it in §0.5", line 804) by a plain statement of what the cited section supplies. The second of these also leaves the route open, which a contract should not.

## N01 — The mathematics is still written in TeX delimiters throughout

`$…$` and `$$…$$` are on almost every line of the README, including the new source paragraphs (for example line 39), where the house style asks for Unicode with ASCII in code spans.

## N02 — Form of `Suggested.lean`

The namespace is still `UnitaryLieSuperalgebras`, not `TauCetiRoadmap.UnitaryLieSuperalgebras`. The missing docstrings were added and five theorem names now appear in the README; the other twelve Lean names (for example `GlAdmissibleOne`, `glAdmissibleOne_of_unitary`) still do not.

## Previous findings

- R01 — not repaired: line 1 is still `import TauCetiRoadmap.LieSuperalgebras.Suggested`; the folder is absent and the build stops at the import. Raised again as R01.
- R02 — partly repaired: the contract now describes §7.10 correctly, but §0.5 still says "Prove that two compact conjugations … are related by an automorphism exp(ad X)" with no citation of an owner. Raised again as R02.
- R03 — repaired: every section now carries a paragraph in parentheses with theorem, equation and page of the source, or "Derived here"; all pages lie within the page ranges of the reference list. Not checked against the texts (see Not verifiable).
- C01 — repaired: §3.3 no longer lists §3.2 on its *Needs:* line and says "Only this Check uses §3.2"; the Check of §4.1 says "Only this Check uses that section."
- C02 — repaired: the module docstring lists the results with no statement (§§0.1–0.5, §1.4, §§2.2–2.3, §3.6, §3.7, §4.2, §5.1) and the carrier each lacks; the reasons agree with LieSuperalgebras' own file at its open head.
- N01 — not repaired: carried as N01.
- N02 — partly repaired: docstrings added, namespace unchanged; carried as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.5 conjugacy of compact conjugations | sl₂, τ = −X†, τ′ = −gX†g⁻¹, g = diag(4,1); commuting τ, τ′ on the −1 eigenspace of ττ′ | h = diag(2,1): hτ(h⁻¹Xh)h⁻¹ = −gX†g⁻¹; τ′x = −τx gives H_τ′(x,x) = −H_τ(x,x), so x = 0 | holds; owned elsewhere | R02 |
| 0.5 against RealSemisimpleLieGroups §0.2 | L as real Lie algebra, θ = τ, θ′ = τ′, Z ∈ i𝔲 | `θ′ = e^{ad Z} θ e^{−ad Z}` with Z ∈ L is `exp(ad X)` of §0.5 | same statement | R02 |
| 3.3 without §3.2 on its needs line | inputs of the statement; Check gl(1\|2), Λ = (1\|1,1) | complete reducibility §1.1, tensor products §1.2, natural module §1.3; `λ₁+ω₂ = 2 > n−1 = 1` | needs line right; Check true | none |
| 4.1 Check, n = 1, Λ = (0\|ω) | ω < 0; ω = 0 | factors `−ω > 0`, `2−ω > 0`; at ω = 0 first factor 0, trivial module, `w ≤ −l₀ = 0` holds | agrees with `osp_unitary_one_iff` | none |
| 3.4 and docstring of `GlUnitary.exists_real_weight` | type (1), type (2) | README §1.1: weights of a unitary module are real for both stars; Lean quantifies over `s : ℤˣ` | agree | none |
| new locators, page ranges | each cited page against its article | 2553–2558 in 2552–2559; 1526 in 1524–1534; 1890–1893 in 1889–1897; 221–228 in 221–229; 147–154 in 146–154; 425 in 419–427; 136 in 118–175 | consistent | none |
| Lean: eight theorems | elaborated signatures in a scratch copy | binders `[FiniteDimensional ℂ V]`, `A.Simple`, weights `a, b`, `l, w` present; `> n` for `> n−1` at rank n+1; `2(n+1) − j` | agree with README | R01 |

The rows of the previous review, of `b8a463e`, stand for the statements this change does not touch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | LieSuperalgebras §0.3, §1.4, §3.2, §4.4 | yes | yes | open head; §3.2 of this roadmap dropped from the line |
| 0.5 | LieSuperalgebras §3.1, §3.3, §§3.5–3.6 | yes | yes | no owner cited for the conjugacy: R02 |
| 4.1 | LieSuperalgebras §3.6, §§4.2–4.3, §5.2 | yes | yes | §5.1 there used by the Check only, now said |

- Source locators checked against the text: 0 of about 40 added; no cited text could be read legally. Page numbers were checked against the page ranges only.
- Library declarations opened at the pin: `TauCeti.IsCompactConjugation.exists_exp_ad_commute` (`Algebra/Lie/CompactRealForm/Inner.lean`), `exists_lieEquiv_commute`, `exists_isCompactConjugation_commute`, `exists_isCartanInvolution` (`…/Commute.lean`), `isCartanInvolution_restrictRealForm` (`…/CartanInvolution.lean`); none concludes conjugacy or equality of two compact conjugations.
- Cross-roadmap citations resolved: every section id of LieSuperalgebras that the *Needs:* lines cite exists at its open head; LieGroups §7.10 and RealSemisimpleLieGroups §§0.2–0.3 read on main.
- Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`. Section check: `0 finding(s)`, citations of LieSuperalgebras read against its open head.
- Elaboration: fails at this head on the first import (R01); the scratch copy with the supplier's file in front elaborates with `sorry` as the only warning; `#check` of the eight theorems and four definitions compared with the README, no difference.
- No file outside the folder changes; `metadata.toml` has `math.RT` and `core = true`. The title and description agree with this head.
- Filed text: none found.

Overlap check: read LieSuperalgebras (open), RepresentationTheory/LieGroups §7.10 and RealSemisimpleLieGroups §§0.2–0.3 (main); LieSuperalgebras keeps the algebras and modules and hands star operations and forms to this roadmap; the conjugacy of compact conjugations is owned by RealSemisimpleLieGroups §0.2 and LieGroups §7.10 (R02).

Source independence: changed passages only; 0 passages compared with 0 sources, because no cited text could be read legally; largest share Gould–Zhang 1990a, about 12 of about 40 locators; contents not compared (no layer added, removed or reordered).

Research link: the headline theorems are those of Gould and Zhang (1990) on star representations of gl(m|n) and of Zhang and Gould (1990) for C(n+1) = osp(2|2n); §3.7 is the theorem of Sergeev (1985) and Berele and Regev (1987). This rests on the README's reference list.

Scope: mainstream mathematics — representation theory of Lie superalgebras; headline theorems in Journal of Mathematical Physics 31 (1990) and Letters in Mathematical Physics 20 (1990), tensor powers in Math. USSR-Sbornik 51 (1985) and Advances in Mathematics 64 (1987); venues verified from the DOI registry records; no cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The new locators of the fifteen sampled targets (0.1–0.3, 1.3, 2.1–2.3, 3.1–3.7, 4.3) against their sources: the four Journal of Mathematical Physics papers answer with a refusal at the publisher's page, the Letters in Mathematical Physics and Advances in Mathematics papers are behind a paywall, and the page of the Sbornik paper timed out twice; no open copy was found.
- Whether the wording of the new source paragraphs follows a source: not tested, for the same reason.

## Source issues

- none

## For the human reviewers

- Not tested: none of the cited papers could be read legally, so the roughly forty locators added at this head are unchecked against the texts, and wording and arrangement were not compared with them.
- The description names Mark Gould, an author of the cited papers, as willing to review the mathematics.
