# Review of ClassicalAdicEtaleCohomology (pull request #6292 at 711d69a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `17bb72a`, together with the pull request's title and description. The previous review had no finding; its two small corrections on the change are repaired, and the three new locators (Kedlaya–Liu §8.2, Jannsen §§2–3) were read in the texts and are right. There is no finding. Two small corrections (one on the description's count of References entries, one carried on untouched text) and three format notes (carried, two on untouched text) remain, none blocking. Nothing needs a human decision.

## C01 — The description's "ten References entries are added" is out of date; this folder's new Jannsen entry is among those it does not count

A reader who checks the Bookkeeping paragraph against the diff finds more entries than it announces. The sentence reads "three contracts and ten References entries are added". Under the References headings of the READMEs this pull request changes, the change against `main` inserts fifteen new entries: Jantzen (AdicSpacesPartII), Heuer21 (AdicSpacesPartIV), Jannsen (this roadmap, line 5976), Curry–Lebl (ComplexManifolds), Hamacher and Kim (FiniteFlatGroupsAndIntegralPadicHodgeTheory), Brownawell–Chang–Papanikolas–Wei (FunctionFieldArithmetic), FYZ (GlobalShtukasAndFunctionFieldLanglands), Kud16 (GrossZagierAndArithmeticHeights), ZZ and Kud16 (GrossZagierAndArithmeticHeightsPartII), BHKRY (ModularCurvesPartII), How15 and BHKRY20 (PELModuliPartII) and Deligne (ShimuraCompactifications). Even reading "Elsewhere" as leaving out the two entries other bullets announce (Kud16 and Curry–Lebl), thirteen remain.

The repair is in the description only: give the count as it is at this head, or drop the number ("References entries are added for the sources the new sections cite"). For this folder it would also be true to say that §1.11 cites Jannsen's *Continuous étale cohomology* and Kedlaya–Liu §8.2, with a new References entry for the former. The rest of what the title and description say of this folder agrees with the head: one new section, 1.11; the six re-pointed `*Needs:*` entries of §§1.1, 1.2, 1.3 and 4.5; and the §R4.8 entry of the étale–pro-étale comparison of §1.3.

## C02 — Untouched text: the `*Needs:*` line of Section 4.5a (line 2520) and the scope table (line 5920) give LefschetzPencilsAndVanishingCycles section titles that the cited sections do not have

Both lines call §0.8a "*Nearby-cycle and inertia comparison*", and line 2520 glosses §2.8 as "complex Milnor fibres". On `main` the headings read "0.8a Nearby-cycle and Betti comparison" and "2.8 The Picard–Lefschetz formula for a proper family". The repair is to use the headings' titles. This is for a separate pull request and does not block this one.

## N01 — "Constant tower" carries two meanings in Section 1.11

In the definition (line 704), "for `i = 0` it is the constant tower `ℤ/ℓᵐ` with the quotient maps" means the tower of constant sheaves; in the supporting statements "a sheaf `G` … read as a constant tower" means `(G, G, …)` with identity maps. "The tower of constant sheaves `ℤ/ℓᵐ`" in the first place would remove the clash.

## N02 — Untouched text: `## Exact supplier contracts` does not list four library inputs of Sections 1.10 and 10.6

`CategoryTheory.Sheaf.H.equiv₀_pullback_sheafPullback`, `CategoryTheory.Functor.sheafPullbackConstantSheafIso`, `Module.Baer.zmod_self` and `Abelian.Ext.mapExactFunctor_comp` are named in the layers (lines 683, 685, 5675, 5677) and nowhere under the contracts heading.

## N03 — Untouched text: the References entry for Ito's paper (line 6006) names no arXiv version

The page locator of 5.12 follows one version of arXiv:2008.07794, and the versions paginate differently; the entry would say which.

## Previous findings

The review of `17bb72a` had no finding (no R01). Its other remarks:

- C01 — repaired: line 360 now ends "`AdicSpacesPartIV`, §R4.8 (`boundary-complement-restriction`), for the non-example", and line 358 says §R4.8.
- C02 — repaired: line 700 cites Kedlaya–Liu Definitions 8.2.16, 8.2.19 and Lemma 8.2.17 (c); line 708 cites Jannsen §3, (3.1), Theorem 3.2 and Theorem 2.2; line 5976 is the References entry.
- C03 — not repaired (untouched text): C02 above.
- N01, N02, N03 — not repaired: N01, N02, N03 above.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Line 700, Kedlaya–Liu Def. 8.2.16 and Lemma 8.2.17 (c), p. 162 | arXiv v5 text, lines 6361–6380; foot of page "162" at line 6391 | Def. 8.2.16: surjective, finite étale, étale morphisms of preadic spaces; (c): stable under composition and fibred products. README (a), (d): same | locator and page right |
| Line 700, Def. 8.2.19 and the small étale site, pp. 162–163 | lines 6389–6397; page break at 6392 | set-theoretic coverings; `X_ét` = étale maps to `X` with those coverings. README: jointly surjective families (A1.9) | right |
| Line 708, Jannsen §3 definition and (3.1), p. 216 | Jannsen1988 lines 398–405; running head "216" at line 378 (the scan has a cover sheet) | derived functor of `(F_n) ↦ lim H⁰(X, F_n)`; `0 → lim¹ H^{i−1} → Hⁱ → lim Hⁱ → 0`. README (i) and supporting statements: same | right |
| Line 708, Theorem 3.2, pp. 216–217, on Theorem 2.2, p. 215 | lines 413–417 (head "217" at 416); Theorem 2.2 at line 360 (head "215" at 342) | Mittag-Leffler system on `Spec K`: `Hⁱ(X, (F_n)) = Hⁱ_cont(G_K, lim F_n)`. README Check 2 on `Spa(K, O_K)`: same | right |
| Milnor sequence cited by the new parenthesis | `X = Spa(C, O_C)`, `F_m = ℤ/ℓᵐ`, `n = 0, 1` | `H⁰` levels `ℤ/ℓᵐ` onto, `lim¹ = 0`, `H⁰_cont = ℤ_ℓ`; `H¹_cont`: `lim¹ H⁰ = 0`, `lim H¹ = 0`, so 0 | agrees with 1.11 Check 3 |
| 1.3 non-example (line 358) with §R4.8 | punctured closed disc in the disc, `D = {0}` | `U` = increasing union of annuli `|ϖ|ᵏ ≤ |T| ≤ 1`, no finite subcover: `j` not quasi-compact, so (ii) does not apply | consistent; §R4.8 is where `j` is built |
| References entry, line 5976 | Jannsen1988 line 6 onward, heads 214–217 | Math. Ann. 280, article pages from 207; cached text fetched from the GDZ volume `PPN235181684_0280` | right |

Rows for the untouched statements stand as in the previous review, of `17bb72a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 (line 360) | AdicSpacesPartIV §R4.8 (`boundary-complement-restriction`) | this head, line 1002 under the heading on line 999 | yes: boundary complement `j: U = X ∖ D → X` of a smooth pair, `j_ét`, the slice equivalence | new entry; used by the non-example only, as the entry says |
| 1.3 (line 360) | AdicSpacesPartIV §R4.3 (`proetale-site-functoriality`) | this head, line 278 under the heading on line 254 | yes: `f_proét` and its direct image | |
| 1.3 (line 360) | AdicEtaleGeometry §A1.12 (`proetale-projection-nu`, `nu-pullback-sections-qcqs`) | main, lines 4561, 4604 | yes: `ν` and sections of `ν^*` on qcqs objects | |
| 1.11 (site, line 702) | AdicEtaleGeometry §A1.2 (`finite-etale-affinoid-algebra`) | main, line 2006 | yes | unchanged entry |
| 1.11 | AdicEtaleGeometry §A1.9 (`etale-site-generalized`) | main, under the heading on line 3692 | yes: `X_ét^Y`, its pretopology, comparison with `X_ét` | unchanged entry |
| 1.11 | AdicEtaleGeometry §A1.16 (`huber-pair-rational-site`, `generalized-adic-presentation`, `yoneda-adic-open-immersions`, `yoneda-adic-ind-ringed-description`, `adic-spaces-in-yoneda-adic-spaces`, `yoneda-adic-analytic-tate-local`, `yoneda-adic-fibre-products`) | main, lines 5521, 5649, 5745, 5798, 5900, 5937, 5970 | yes, as read in the previous review | unchanged entries |
| 1.11 (continuous) | EnhancedDerivedSheaves §0.3 | main, line 380 | yes: module derived limit | unchanged entry |

- Source locators checked against the text (5): Kedlaya–Liu Definition 8.2.16, Lemma 8.2.17 (c), Definition 8.2.19 with the site after it (arXiv:1301.0792v5 text lines 6361, 6379, 6389–6397, printed pages 162–163); Jannsen §3 with (3.1), Theorem 3.2, Theorem 2.2 (Jannsen1988 lines 398–405, 413, 360; printed pages 216, 216–217, 215 from the running heads).
- Library declarations opened at the pin: none new; the change names no declaration.
- Cross-roadmap citations resolved: every item of the `*Needs:*` lines of the two changed units (table above), on `main` and at this head for AdicSpacesPartIV; AdicSpacesPartIV changed since `17bb72a` only in Layer F1 and its tables, not in R4.3 or R4.8.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 33 roadmaps, 135 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 78, 96, 114, 125) and nothing else; the file is unchanged by the pull request.
- Record: against the README at the merge base no layer, section or item is removed or retitled; one heading (1.11) is added.
- Pull-request text: title counts recomputed from the description's table (57 sections, 17 roadmaps; 38 in twelve and 19 in seven); the row for this roadmap, the §§1.1–1.3 and 4.5 bullet and the consumer sentence on §1.11 agree with the head; the References count does not (C01). Changes outside the folder are all in folders the pull request names as its own.
- Seeded sample (1.10, 2.2, 2.3, 3.1, 3.4, 4.1, 5.1, 5.4, 5.5, 8.2, 9.1, 9.5, 10.2, 10.5, 11.2): none falls in a changed passage; not rechecked.

Overlap check: read AdicEtaleGeometry, EtaleCohomologyFoundations and GaloisActionOnEtaleCohomology, as in the previous review; the change adds locators and one `*Needs:*` entry and moves no ownership. AdicEtaleGeometry A1.9 owns the site `X_ét^Y`; this roadmap's 1.11 owns continuous ℓ-adic cohomology on it; EtaleCohomologyFoundations §F.4.2 owns the scheme analogue. Nothing else shared. The one other open pull request changing this folder (a metadata change) merges cleanly with this one.

Source independence: changed passages only. Two added parentheses and one References entry compared with 2 sources (Jannsen 1988 §§2–3; Kedlaya–Liu §8.2): they are locators and a bibliographic entry, no shared wording. Largest share of the README's locators: Huber (1996), unreadable (uncertified); the change cites none of it. Contents not compared: no layer added, removed or reordered.

Research link: Section 1.11 transposes Jannsen's (1988) continuous étale cohomology to Kedlaya–Liu's (2015) étale site of preadic spaces. ProetaleCohomologyOfPAdicCurvesAndTowers §1.1 compares it with pro-étale cohomology, and GaloisActionOnEtaleCohomology §3.1 uses it for Galois representations. Rests on the READMEs and on Jannsen's and Kedlaya–Liu's texts.

## Not verifiable

- Huber (1996), the work with the most locators in the README: paywalled, recorded as uncertified. The change cites none of its locators.
- The description's count "three contracts": not recounted across the seventeen roadmaps.

## Source issues

- none

## For the human reviewers

- none
