# Review of AdicSpacesPartIII (pull request #4629 at ce4bb71)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 38 changed lines since `72435ad`. It checks the new §R2.15, its Needs line, its three Checks and the two reference lines it adds, against Gleason's Convention 1 and Proposition 4.16, Scholze–Weinstein §§2.1–2.2, the pinned Tau Ceti, and the roadmaps on main that own the neighbouring categories. There are two findings. First, R2.15 asserts full faithfulness into Tau Ceti's `PreAdicSpace`, which is Wedhorn's presheaf-based category 𝒱^pre, but both of its sources prove full faithfulness into Scholze–Weinstein's sheaf-theoretic category of adic spaces, a different category. Second, the section is stated only over `ℤ_p`, which is the consumer's case, while its source and this roadmap's Layer R2 work over `O_K`. There is also one small correction and one format note. Nothing is left for the human reviewers to decide.

## R01 (P2) — R2.15 takes full faithfulness into Tau Ceti's `PreAdicSpace` from two sources that prove it for another category

The section asks for "a fully faithful functor `X ↦ X^ad` from these formal schemes to pre-adic spaces over `Spa(ℤ_p, ℤ_p)` (Tau Ceti `TauCeti.PreAdicSpace`)". It says the full faithfulness is "taken from those sources and … not derived" (README.md, §R2.15, lines 8314–8321). As a result, the statement as written has no source and no route. The consumer cannot use it either: DiamondsAndVStacksPartII D9.7 applies DiamondsAndVStacks §D6.6 to `𝔛^ad`, and §D6.6 diamondifies objects of `Geometry.PreAdic`, which it defines as the lifted Yoneda-adic category, not objects of `TauCeti.PreAdicSpace`.

- **What the sources prove.** SW13 Proposition 2.2.1 (p. 15) lands in "adic spaces over Spa(O, O)" in the sense of its Definition 2.1.5 (pp. 13–14). Those are sheaves for rational covers on the opposite category of complete affinoid rings that are covered by affinoids. SW13 introduces them because Huber's presheaf on `Spa(A, A⁺)` is in general not a sheaf (p. 13). GLE Proposition 4.16 (p. 30) quotes SW13, and its footnote 6 says that GLE's pre-adic spaces are SW13's adic spaces.
- **What Tau Ceti's carrier is.** `TauCeti.PreAdicSpace` (`TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Basic.lean`, with morphisms in `Hom.lean`) is Wedhorn's 𝒱^pre: a presheafed space of complete rings with a valuation at each point. AdicEtaleGeometry §A1.16 on main records the same distinction: SW13 Definition 2.1.5 is its `YonedaAdicSpace`, and Wedhorn's 𝒱^pre is "a different, presheaf-based category".
- **Where the step fails at the pin.** Full faithfulness needs a morphism into `Spa(A, A)` to be determined by its map on global sections. The pinned Tau Ceti proves this only for a sheafy source (`TauCeti.ValuationSpectrum.presentationLimitAppTop_injective` takes `PreAdicSpace.isSheafy X`, in `PreAdicSpace/Affinoid/GlobalSections.lean`). For a non-noetherian `A`, which is the case R2.15 adds, sheafiness of `Spa(A, A)` is not available (GLE p. 9, footnote 3).

Two repairs would work.
- Option (a): state the functor into SW13's category, which in this repository is AdicEtaleGeometry §A1.16's Yoneda-adic spaces, and compare it with R2.3's `t` through §A1.16's `YonedaAdicSpace.ofAdicSpace`. AdicEtaleGeometry consumes this roadmap (its A2.9a uses R2.3 and R2.9), so a section in that form cannot cite §A1.16 from here. It would go to AdicEtaleGeometry, at the end of Layer A1 after §A1.16, or into DiamondsAndVStacksPartII itself.
- Option (b): keep `TauCeti.PreAdicSpace`, drop the attribution of full faithfulness to GLE and SW13, and give a route that says how a morphism out of a non-sheafy `Spa(B, B)` is determined on non-rational opens.

## R02 (P2) — R2.15 narrows the source's base `O_K` to `ℤ_p`, which is the consumer's case

A reader with a non-noetherian formal scheme over the ring of integers of a field that is not over `ℤ_p` cannot use R2.15, even though its source covers that case. The section opens "Let `X` be a formal scheme of finite ideal type over `Spf ℤ_p`" with `I ∋ p` (line 8311).

SW13 §2.2 (p. 15) fixes an arbitrary complete nonarchimedean field `K` with `ϖ ∈ O_K`. Proposition 2.2.1 is stated for formal schemes over `O_K` whose ideals of definition contain `ϖ`, mapping to adic spaces over `Spa(O_K, O_K)`. Only GLE Convention 1 specialises to `ℤ_p`. Layer R2's own setting (Convention 4, line 123) is `O_K` for any complete rank-one `K`, and F0 has no base at all.

Here is an instance. Let `C′` be the completed algebraic closure of `ℂ((t))` and take `Spf O_{C′}` with `I = (t)`. It is of finite ideal type and not noetherian, and SW13 Proposition 2.2.1 applies to it with `ϖ = t`. R2.15 excludes it, because `p` is a unit of `O_{C′}`.

A repair would take `K` as in Convention 4 with pseudouniformiser `ϖ`, formal schemes over `Spf O_K` locally `Spf A` with a finitely generated ideal of definition containing `ϖ`, and pre-adic spaces over `Spa(O_K, O_K)`, citing SW13 Proposition 2.2.1. It would note GLE Convention 1 and Proposition 4.16 as the case `K = ℚ_p`, `ϖ = p`, and keep the three Checks.

## C01 — The Needs line of R2.15 omits three inputs that the statement and its route use

1. The sources' formal schemes are Zariski sheaves on rings in which `p` is nilpotent (GLE Convention 1; SW13 §2.2). Applying them to F0's locally ringed carrier uses the description of morphisms through thickenings, §F0.3 *morphisms-as-compatible-systems-finite-ideal-type* (line 710), which DiamondsAndVStacksPartII D9.7 cites for this purpose.
2. "`X^ad` is glued from the `Spa(A, A)`" uses gluing in the target category: Tau Ceti `TauCeti.PreAdicSpace.GlueData`, or the Yoneda-adic gluing of AdicEtaleGeometry §A1.16 after R01.
3. The rational subsets `{|g| = 1}` are Tau Ceti `TauCeti.ValuationSpectrum.rationalSubset`.

Adding these three items to the Needs line at line 8328 would make it complete. §F0.1 already supplies the comparison `A_{g} ≅ A⟨1/g⟩` that the derivation uses.

## N01 — Downstream consumers does not record the new consumer

The line "DiamondsAndVStacksPartII D9.7 and D11.1 use F0.11" (line 11973) does not mention R2.15. A sentence would fix it: DiamondsAndVStacksPartII D9.7 and D11.4 use R2.15 (*finite-ideal-pre-adic-comparison*).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R2.15 (a): full faithfulness into `TauCeti.PreAdicSpace` | `A = O_C`, `I = (p)` (non-noetherian) | SW13 Def. 2.1.5: target is sheaves on CAffᵒᵖ. Pin: injectivity on global sections needs `isSheafy` | unsupported | R01 |
| R2.15 (b): `Spf A_{g} ↦ {|g| = 1}` | `g = 1`; `g = 0`; `g = T` on `ℤ_p⟨T⟩`; `g = T` on `ℤ_p⟦T⟧` with `(p,T)` | `A_{1} = A` ↔ whole space; `A_{0} = 0` ↔ ∅; `ℤ_p⟨T,T⁻¹⟩` ↔ `{|T|=1}`; `A_{T} = 0` (T ∈ √I) ↔ ∅ | holds | none |
| Derivation: `(A,A)(1/g) = (A_{g}, A_{g})` | rational subset `R(1/g)`, `T = {1}` open | `{|1| ≤ |g| ≠ 0} = {|g| = 1}` since `|g| ≤ 1`; ring of definition `A[1/g]`, ideal `I·A[1/g]`; plus ring integrally closed | holds | none |
| Derivation: `π⁻¹(D(g)) = {|g| = 1}` | `x ∈ Spa(A,A)` | `π(x) = {|a(x)| < 1}`: prime (all values ≤ 1), contains `I` (topologically nilpotent); `g ∉ π(x)` ⟺ `|g(x)| = 1` | holds | none |
| Agreement with R2.3's `t` | `ℤ_p⟨T⟩`, `I = (p)` | Both give `Spa(ℤ_p⟨T⟩, ℤ_p⟨T⟩)`, glued along the same `{|g| = 1}` | holds | none |
| Generality of the base | `Spf O_{C′}`, `C′` = completed algebraic closure of `ℂ((t))`, `I = (t)` | SW13 2.2.1 covers it (`ϖ = t`); R2.15 excludes it (`p` is a unit) | narrowed | R02 |
| Check 1: `Spa(O_C, O_C)` | valuation rings of `C` containing `O_C` | `O_C` gives the norm point; `C` gives the trivial valuation, not continuous (`{|a|<1} = {0}`); support `𝔪_C` gives trivial on `k_C`: 2 points; `√(p) = 𝔪_C` | holds | none |
| Check 2: Laurent and power-series cases | `ℤ_p⟨T⟩_{T}`; `ℤ_p⟦T⟧` with `(p,T)` | completion of `ℤ_p⟨T⟩[1/T]` is `ℤ_p⟨T,T⁻¹⟩`; only open prime `(p,T) ∋ T`, and `|T(x)| < 1` always | holds | none |
| Check 3: `Spa(𝔽_p, 𝔽_p)` | discrete `𝔽_p`, `I = 0` | only prime is `0`; valuations ≤ 1 on a field are trivial: 1 point; open support, so non-analytic | holds | none |
| Degenerate: empty formal scheme | `A = 0` | `Spf 0 = ∅`; `Spa(0,0) = ∅` (Tau Ceti `spa_eq_empty_iff_subsingleton`) | holds | none |
| Reference lines [GLE], [SW13] | arXiv stamps | GLE v4 dated 10 Aug 2025 (GLE line 49); SW13 v2 dated 13 Apr 2013 (SW13 line 5) | true | none |
| Seeded sample (outside the change): R2.14 | deJ Lemma 7.1.9, printed p. 78 | maximal ideals of `A ⊗ K` ↔ rigid points; completed local rings isomorphic (deJ lines 2553–2560) | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.15 | AdicSpacesPartIII §F0.1 *completed-localization* | yes (line 242) | yes: `A_{g}` and its comparison with `A⟨1/g⟩` | |
| R2.15 | AdicSpacesPartIII §F0.2 *formal-spectrum* | yes (line 377) | yes: `D(g) ≅ Spf A_{g}` | |
| R2.15 | AdicSpacesPartIII §F0.3 *thickening-colimit-finite-ideal-type* | yes (line 683) | yes: the finite-ideal-type carrier | the morphism comparison is missing (C01) |
| R2.15 | AdicSpacesPartIII §F0.11 *reduction-finite-ideal-type* | yes (line 3117) | yes: `X_red = Spec(A/√J)`, Check 1 only | |
| R2.15 | AdicSpacesPartIII §R2.3 *noetherian-formal-scheme-as-adic-space* | yes (line 4005) | yes: `t(Spf A) = Spa(A, A)`, formula for `π` | |
| R2.15 | Tau Ceti `TauCeti.PreAdicSpace` | yes (`PreAdicSpace/Basic.lean`) | no: it is Wedhorn's 𝒱^pre, not SW13's category | R01 |

- Downstream use: DiamondsAndVStacksPartII D9.7, "(𝔛^ad)^♢ is a prekimberlite", 3 clauses. The formal scheme of finite ideal type is supplied by AdicSpacesPartIII F0.3. `𝔛^ad` is supplied by R2.15, in `TauCeti.PreAdicSpace`. `(−)^♢` is supplied by DiamondsAndVStacks §D6.6 on the Yoneda-adic `Geometry.PreAdic`. Nothing carries a non-sheafy `𝔛^ad` from 𝒱^pre into Yoneda-adic spaces: §A1.16's `ofAdicSpace` is defined on adic spaces only.
- Source locators checked against the text: 5. These are GLE Convention 1 and Proposition 4.16 with footnotes 3 and 6 (GLE lines 1504–1517, 473); SW13 Definition 2.1.5, Proposition 2.1.6 and Proposition 2.2.1 with the §2.2 setup (SW13 lines 472–483, 488–515, 551–563); and deJ Lemma 7.1.9.
- Library declarations opened at the pin: `TauCeti.PreAdicSpace` (`PreAdicSpace/Basic.lean`), `PreAdicSpace.Hom` (`Hom.lean`), `presentationLimitAppTop_injective` (`Affinoid/GlobalSections.lean`), `homSpaEquiv` (`Affinoid/Hom/Spa.lean`), `PreAdicSpace.GlueData` (`Gluing.lean`), `glueMorphisms` (`GlueMorphisms.lean`) and `presentationLimitPreAdicSpace` (`PresentationLimit.lean`).
- Cross-roadmap passages resolved on main: AdicEtaleGeometry §A1.16 (opening note; *adic-spaces-in-yoneda-adic-spaces*; the identification of `YAdic` with SW13 Definition 2.1.5); DiamondsAndVStacks §D6.6; DiamondsAndVStacksPartII D9.7, D11.4 and its supplier contract at this head; and the gap on main that R2.15 closes.
- Overlap check: read AdicSpacesPartII (main, and its open heads through the search), AdicSpacesPartIV, AdicEtaleGeometry and ClassicalAdicEtaleCohomology. One object is shared: the category of SW13's generalized adic spaces, owned by AdicEtaleGeometry §A1.16 (`YonedaAdicSpace`). The functor of R2.15 is stated nowhere else: a search of main and the open heads for SW13 Proposition 2.2.1, `toPreAdicSpace` and the slug finds only this pull request. #5417 also changes this README and merges cleanly.
- Supplier order: `depcheck: 33 roadmaps, 128 edges, 0 problem(s)`. R2.15 cites only this roadmap and Tau Ceti.
- Elaboration: `lake env lean TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` gives 22 `sorry` warnings and nothing else. The change touches no Lean declaration. The automatic checks all passed, with a note on `import Mathlib` only.
- Record: no layer, section or item of the README at `72435ad` is removed, renumbered or retitled. The diff is 38 insertions: §R2.15 at the end of Layer R2 under the next free id, and two references. No other file of the folder changes, and nothing changes outside the pull request's own folders.
- Description: the sentence on AdicSpacesPartIII in the DiamondsAndVStacksPartII paragraph ("gains R2.15 … after GLE Proposition 4.16 and SW13 Proposition 2.2.1, cited by D9.7 and D11.4") matches the head.

Source independence: changed passages only. 6 passages (the statement of R2.15, its source-and-derivation paragraph, its Needs line and three Checks) were compared with 2 sources, GLE (Convention 1, Proposition 4.16, p. 30) and SW13 (§§2.1–2.2, pp. 12–15). Nothing is shared beyond the one-clause statement "extends to a fully faithful functor", which the mathematics forces. The largest share of the change's locators is GLE, 2 of 3. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: R2.15 is Scholze–Weinstein's comparison of formal schemes with adic spaces (Moduli of p-divisible groups, 2013, Prop. 2.2.1), used by Gleason (2025, Prop. 4.16) to make formal schemes kimberlites. The roadmap's layers are the formal-model and coherent-sheaf foundations (Raynaud's theorem, Kiehl 1967, Köpf's GAGA). This rests on the README summary and References.

## Not verifiable

- Whether full faithfulness holds in Wedhorn's 𝒱^pre for non-sheafy `Spa(B, B)`: neither source nor the pin settles it. R01 asks for a route or for the source's category, not for a counterexample.

## Source issues

- none

## For the human reviewers

- none
