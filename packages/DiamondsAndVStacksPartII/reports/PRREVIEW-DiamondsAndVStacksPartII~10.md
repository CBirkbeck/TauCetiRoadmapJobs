# Review of DiamondsAndVStacksPartII (pull request #4629 at 358c31c)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 20 lines changed since `d6ad8f0`, with no finding. D9.7 now takes the pre-adic space `t(𝔛)` of a formal scheme of finite ideal type from AdicSpacesPartIV R4.10, which states that gluing and its functoriality, and cites AdicSpacesPartIII R2.15 under its own name for the affine specialization only; the previous finding, small correction and format note are all repaired. There is one small correction, not blocking; the two notes for a human on the References are unchanged.

## C01 — The worked example on `Spf ℤ_p` still speaks of "the comparison", which the text no longer defines

In the worked examples (line 1863) the sentence reads "the comparison restricts to R2.3's functor". Before this change D9.7 called `t` "the fully faithful pre-adic comparison" of R2.15; D9.7 now takes `t` from AdicSpacesPartIV R4.10 and no passage names a comparison, so the reader cannot tell which map is meant, and R4.10 itself does not state agreement with R2.3's `t`. What holds, and what D9.7 now says, is the affine statement of R2.15 (iv). The sentence would be right as: "for this noetherian ring the specialization and its section are R2.3's maps for `t(Spf ℤ_p) = Spa(ℤ_p, ℤ_p)` (AdicSpacesPartIII R2.15)".

## Previous findings

- R01 — repaired: D9.7 (line 762) reads "The pre-adic space t(𝔛) is that of AdicSpacesPartIV R4.10 (*pre-adic-generic-fibre*) for O_K = ℤ_p and ϖ = p"; R2.15 is cited as *finite-ideal-spa-specialization* for the chart maps; "fully faithful" is gone from D9.7, the contract and the scope sentence.
- C01 — repaired: the contract (line 1810) reads "§0.34 supplies weakly normal and absolutely weakly normal rings and schemes (AGLR Definition 2.12; seminormality being DiamondsAndVStacks D6.9's)".
- N01 — repaired: the *Needs:* line of D11.15 (line 1668) ends "D10.4, D11.1, D11.8"; the proof sketch uses both ("valuative by D11.1", "Huber's density theorem (D11.8)").

The repair of R01 left one sentence of the worked examples without a referent: C01 above.

## Verified sound

**Adversarial pass** (statement | instances | values on each side | result | change).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| D9.7 → R4.10, affine nonnoetherian | A = O_C, O_K = ℤ_p, ϖ = p | t = Spa(O_C, O_C) = {η, s}; sp(η) = sp(s) = 𝔪_C; analytic locus {η}; non-analytic {s} = Spec k_C = (𝔛_red)^perf | theorem and Check agree | none |
| D9.7 → R4.10, non-affine | formal P¹ over O_C: charts O_C⟨T⟩, O_C⟨1/T⟩, p-adic, ideal (p) finitely generated | R4.10 glues the two Spa(A, A) along {\|T\| ≥ 1}; morphism to Spf ℤ_p exists; t(𝔛) defined (was undefined at `d6ad8f0`) | supplied | none |
| Gluing locus, README {\|g\| = 1} against R4.10 {\|f\| ≥ 1} | x ∈ Spa(A, A), g ∈ A | \|g(x)\| ≤ 1 for all x (plus ring A), so {\|g\| ≥ 1} = {\|g\| = 1}; R2.15: preimage of D(g) is R(1/g) = {\|g\| = 1} | same set | none |
| D9.7 analytic locus against R4.10's generic fibre | 𝔛 = Spf ℤ_p[[T]] | t(𝔛)_a contains 𝔽_p((T)) point with \|p\| = 0; R4.10's 𝔛_η = {\|p\| ≠ 0} omits it; D9.7 uses t(𝔛)_a, the contract takes t only | no conflation | none |
| D9.7, full faithfulness of t dropped | valuative criterion step, maps from Spa(K, K⁺) | Spa(K, K⁺) has a unique closed point, so a map to t(𝔛) lands in one chart Spa(A, A): continuous A → K⁺; chart-level only | not needed | none |
| Carrier of (𝔛^ad)^♢ | D6.6 of DiamondsAndVStacks against R4.10 | D6.6: pre-adic spaces over Spa(ℤ_p, ℤ_p) are the Yoneda-adic spaces of AdicEtaleGeometry A1.16; R4.10: t(𝔛) Yoneda-adic over Spa^Y(O_K, O_K), same A1.16 | same carrier | none |
| Worked example Spf ℤ_p (line 1863) | A = ℤ_p noetherian | Spa(ℤ_p, ℤ_p) = {generic, closed}; R2.15 (iv) gives R2.3's π, ι; "the comparison" names nothing at this head | true, unclear | C01 |
| D11.15 *Needs:* | proof sketch inputs | D11.1 (valuative), D11.8 (density), D11.17, D9.8, D10.4, D6.5, D11.14 all listed | complete | none |

The rows for untouched statements stand as in the previous review, of `d6ad8f0`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D9.7 | AdicSpacesPartIV R4.10 *pre-adic-generic-fibre* | yes, on main (`TauCetiRoadmap/AdicSpacesPartIV/README.md`); not in this branch's tree, whose merge base precedes it | yes: t(𝔛) glued from Spa^Y(A, A) along {\|f\| ≥ 1}, no noetherian or sheafiness hypothesis; (a) functoriality over Spf O_K; specialization λ | new supplier |
| D9.7 | AdicSpacesPartIII R2.15 *finite-ideal-spa-specialization* | yes, at this head | yes: sp, section ι, (i), (ii), (iv) agreement with R2.3 for noetherian A | name and use corrected |
| D9.7 | AdicSpacesPartIII R2.3, F0.3, F0.11 | yes | yes, as in the previous review | unchanged |
| D9.7 | DiamondsAndVStacks D6.6 *pre-adic-diamondification* | yes, on main and at this head | yes: X^◇ for any pre-adic space over Spa(ℤ_p, ℤ_p), nonanalytic loci included; for formal affine (A, A) with finitely generated ideal of definition the analytic locus is an open immersion into Spd(A, A) | unchanged citation |
| D9.7 | DiamondsAndVStacks D3.8 (valuative criterion; the proof sketch writes D3) | yes | yes: a map of v-stacks is separated iff 0-truncated, quasiseparated and unique on Spa(K, O_K) → Spa(K, K⁺) diagrams | unchanged citation |
| D11.15 | D11.1, D11.8 (own sections) | yes (lines 1248, 1417) | yes | added to *Needs:* |
| D11.15 | DiamondsAndVStacks D6.5 *etale-site-comparison* | yes | yes: for analytic Y over ℤ_p, Y^◇ is locally spatial with \|Y^◇\| = \|Y\|, so connectedness of the tube and of its diamond agree | unchanged citation |
| D11.15 | SchemeAndStackFoundations §0.21 | yes, on main and at this head | yes: excellent rings and regular maps; regular maps of noetherian rings preserve normality, so the completed local ring of a normal excellent ring is normal | unchanged citation |
| Layer D9 Dependencies | AdicSpacesPartIV R4.10 | yes | as above | added |
| contract for §0.34 | SchemeAndStackFoundations §0.34; DiamondsAndVStacks D6.9 | yes | yes: §0.34 defines weak and absolute weak normality, seminormality is D6.9's | reworded |

- Source locators checked against the text: 1 (SW13 Proposition 2.2.1, SW13 line 561: formal schemes that locally admit a finitely generated ideal of definition, adic spaces over Spa(O, O); the specialization x ↦ x̄ at SW13 line 568). The other targets of the seeded sample lie outside the changed passages and were not reopened.
- Library declarations opened at the pin: none; the diff names none and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 10 rows above. AdicSpacesPartIV names this roadmap only as a consumer of R4.10 in its Scope and ownership; R4.10 needs AdicSpacesPartIII and AdicEtaleGeometry, so no cycle.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form and is not raised. Dependency check output: `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean`; the only message is the `sorry` warning of the theorem at line 74.
- Record: against the merge base the folder's change adds two headings (D7.12 and the contract heading for AdicSpacesPartIV) and removes none; no layer, item or tag is removed or retitled.
- Pull request text: the title and the description were read against this head. The paragraph on this roadmap ends "D9.7 takes the pre-adic space `t(𝔛)` from AdicSpacesPartIV R4.10, a new supplier", and the opening section says that main has R4.10 and the merge base does not; both agree with the head. No heading or Lean declaration is removed.
- Changes outside the folder since `d6ad8f0`: two files of EllipticCurveModularity, a roadmap folder of this pull request with its own review.

Overlap check: read DiamondSixOperations, DiamondsAndVStacks, GeometricSatakeAndFusionPartII; nothing shared. The functor `t` on formal schemes of finite ideal type has one owner, AdicSpacesPartIV R4.10 on main, and this roadmap cites it. The ids that this pull request and another open one both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) are not cited by this roadmap: the second to merge renumbers its addition and its citations.

Source independence: changed passages only: 4 passages (the D9.7 paragraph on `t`, the scope sentence, the contracts for R2.15 and R4.10) compared with 2 sources (SW13 §2.2, GLE Convention 1), none shared; largest share GLE, 52 of 75 locator paragraphs; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers D10–D11 state the integral-model and specialization theorems of Gleason (GLE, 2020) and Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022), used by Kisin–Pappas–Zhou (KPZ, 2024) for local models and by Gleason–Lim–Xu (GLX, 2022) for connected components of affine Deligne–Lusztig varieties; rests on the README Summary and AGLR §2.2.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Scholze–Weinstein, Annals of Mathematics Studies 207, Princeton University Press 2020; Gleason, Mathematische Annalen 391 (2024); Anschütz–Gleason–Lourenço–Richarz, Annals of Mathematics 204 (2026); venues verified in Crossref's records; no cited author is the pull request's author; D7.12 specialises SW20 §10.2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (`TauCetiRoadmap/DiamondsAndVStacksPartII/README.md`, References). This pull request does not change them.
- GLE and AGLR are cited in the References as arXiv preprints only; Crossref records them as Mathematische Annalen 391 (2024) and Annals of Mathematics 204 (2026). Whether the entries should carry the journal references is yours to decide.
