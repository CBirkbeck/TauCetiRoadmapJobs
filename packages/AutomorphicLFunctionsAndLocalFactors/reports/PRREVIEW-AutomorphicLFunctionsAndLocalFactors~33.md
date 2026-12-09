# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 2cecffc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `70e094a`, and of the pull request's title and description against this head. The two mathematical points of the previous round are repaired: the converse half of Bernstein's classification in AL.3.3.9 now has a published proof and a route (Tadić, Corollary 6.1 and Proposition 6.2), and AL.3.3.10(ii) names the primary source for the multiplicativity of γ; both were checked against the texts, and no finding remains. There are three small corrections and no format note, none blocking, all about the description: two carried from the previous round and one that the repair makes necessary. One point is left for the human reviewers: Rudnick–Sarnak 1996 could not be read.

## C01 — The description's note on sources does not list the sources that AL.3.3.9 and AL.3.3.10 now cite

The description says "A new unit cites only a source and locator that the consumer's or the supplier's README already gave, with these exceptions", and the exceptions that follow name no unit of this roadmap. At this head AL.3.3.9 (line 1501) cites Zelevinsky, *Induced representations of reductive p-adic groups II*, 1.11, 9.1 and §9.3, and Tadić, *Remark on representation theory of general linear groups over a non-archimedean local division algebra*, Corollary 6.1 and Proposition 6.2; AL.3.3.10 (line 1552) cites Jacquet–Piatetski-Shapiro–Shalika, Theorem 3.1, and Cogdell's Fields lectures, Proposition 6.6. No README on `main` gives the Zelevinsky or the Tadić locators (Tadić's note is cited nowhere on `main`), and this README on `main` gives neither of the other two. A reader of the note would take these four citations as already reviewed elsewhere.

Add them to the exceptions, for example: "AutomorphicLFunctionsAndLocalFactors §AL.3.3.9 cites Zelevinsky (1980), 1.11, 9.1 and §9.3, for Bernstein's classification and Tadić (arXiv:1601.07602v1), Corollary 6.1 and Proposition 6.2, for the proof of its converse half, both added to that README's references; §AL.3.3.10 cites Jacquet–Piatetski-Shapiro–Shalika, Theorem 3.1 (paywalled, cited by its locator alone), through Cogdell's Fields lectures, Proposition 6.6."

## C02 — The description still does not say that this README's Summary and Conventions are edited

The description says "No existing statement of a supplier is moved or renumbered, and one is changed", names AdelicAlgebraicGroups §3.1, and then lists "the other changes to suppliers" as list entries, reference entries and one clause in PeriodsAndSpecialValues. The opening Summary (line 3) and the Conventions (line 37) of this README, both on `main`, also change: the sentence on every local field gains the exception of AL.3.3.9 and AL.3.3.11, stated in characteristic zero. The edit is right; the description omits it. Add to the list of other changes, for example: "in AutomorphicLFunctionsAndLocalFactors, the Summary and Conventions sentence on every local field gains the exception of the new §§AL.3.3.9 and AL.3.3.11, stated in characteristic zero."

## C03 — The description gives no order against #3027 for this README

The description states an order against #4629 for this README, and against #3027 for AutomorphicSpectralTheory, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups and MetaplecticAutomorphicForms. The heads of this pull request and of #3027 also conflict in `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md`, which the description does not mention. Add this README to the #3027 paragraph with the same order as for AdelicAlgebraicGroups (#3027 rebased on this pull request). The open revisions #4186, #4189, #4349, #4355, #4396 and #4628 conflict in this README too; one sentence can cover them.

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 and the reference cite the published Duke article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it.

## Previous findings

The previous report (of `70e094a`) had no finding; its four small corrections are accounted for here.

- C01 (converse of Bernstein's classification unproved at its locator) — repaired: "It is proved by Jacquet modules in Tadić … Corollary 6.1 and Proposition 6.2, read with the division algebra F, for which the note's reducibility step `ν_ρ` is ν", with a route; Needs adds "Jacquet modules and Frobenius reciprocity".
- C02 (multiplicativity of γ without a primary source) — repaired: "for the multiplicativity of γ in (ii), which that proof quotes, Jacquet–Piatetski-Shapiro–Shalika, *Rankin–Selberg convolutions*, Theorem 3.1, stated … in Cogdell, Fields lectures, Lecture 6 §5, Proposition 6.6".
- C03 (description silent on the Summary and Conventions edit) — not repaired: "The other changes to suppliers are entries added to their own lists … reference-list entries … and, in PeriodsAndSpecialValues, a clause"; written again as C02.
- C04 (no order against #3027 for this README) — not repaired: the #3027 paragraphs cover AutomorphicSpectralTheory, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups and MetaplecticAutomorphicForms only; written again as C03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.3.9, converse of Bernstein's classification, first step (support is a segment) | `GL₂`, support `{ν^(x₁)χ₁, ν^(x₂)χ₂}` with irreducible product | π embeds in both orders; Casselman gives `x₁>0` and `x₂>0`; unitary central character gives `x₁+x₂=0`: contradiction. Tadić Cor. 6.1: same | holds | none |
| AL.3.3.9, "the note's reducibility step `ν_ρ` is ν" | field case of Tadić §2; Zelevinsky 1.11 | `ν^tρ×ν^(−t)ρ` reducible iff `ν^(2t)ρ≅ν^(±1)ρ`; central character `\|z\|^(d(2t∓1))=1` gives `t=±1/2`; so `s_ρ=1`, `ν_ρ=ν` | holds | none |
| AL.3.3.9, "reducible exactly when `t=±1`" | real t, ρ cuspidal of `GL_d` | Zelevinsky 1.11: reducible iff `ρ′≅νρ` or `ρ≅νρ′`; `ν^(t∓1)ρ≅ρ` forces `d(t∓1)=0` | holds | none |
| AL.3.3.9, conclusion `π≅L(Δ)`, `Re x=0` | `GL₁`; Tadić Prop. 6.2 | `GL₁`: `a=d=1`, every character is `St(1,χ)ν^x`; source: `σ=δ(Δ)` with `Δ⁺=Δ`, δ the subrepresentation of the decreasing product, as L of SR.5.2 | holds | none |
| AL.3.3.10(ii) multiplicativity of γ | `n=2,m=1`; `n=m=1`; general n by iteration | Cogdell Prop. 6.6 with `r₁=r₂=1`: `γ(s,π×χ′)=γ(s,χ₁χ′)γ(s,χ₂χ′)`; `n=m=1` an identity; `χ₂×⋯×χ_n` irreducible generic when π is | holds | none |
| AL.3.3.9 Needs line | Jacquet modules, Frobenius reciprocity in SR.2–SR.3 | SmoothRepresentationsOfLocalGroups SR.2.1 (*frobenius-reciprocity*), SR.2.2 (*jacquet-module*), SR.3.3 (*casselman-criterion*), SR.5.2 (*segment-representations*): all on `main` | resolves | none |

The rows for the statements the change does not touch stand as in the previous review, of `70e094a`.

- Source locators checked against the text: 4 (Tadic2015 lines 164–250 and 594–720, §2, Corollary 6.1, Proposition 6.2; Zelevinsky1980 lines 418–435, 1.11, printed p.175; CogdellFields lines 2495–2515, Lecture 6 §5, Proposition 6.6 and the sentence after it, printed p.50; LuoRudnickSarnak1995 lines 300–324, printed pp.393–394, the ε-product quoted from Jacquet–Piatetski-Shapiro–Shalika).
- Seeded sample (the theta-Mellin Check): it lies in untouched text; verified in the previous review, not repeated.
- Cross-roadmap citations resolved at this head: 4 ids of SmoothRepresentationsOfLocalGroups, on `main` and unchanged by this pull request.
- Dependency check: `depcheck: 36 roadmaps, 171 edges, 0 problem(s)`.
- The automatic checks all passed. `lake env lean` on `Suggested.lean` gave only the 14 `sorry` warnings; the change touches no Lean file, so the one-tactic probe was not repeated.
- Record: the change since `70e094a` removes no heading, layer or item; against the merge base 0 headings removed, 10 added, no Lean declaration changed.
- No file outside the pull request's own roadmap folders is changed.
- Title and description read against this head: the table of new units lists this roadmap's ten units, which are the ten headings added; "ZerosOfLFunctions and LFunctions" as first-time suppliers agrees with the contracts; three omissions, C01–C03.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared with the changed passages. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only. 5 passages compared with 4 sources (Tadić 2015, Zelevinsky 1980, Cogdell's Fields lectures, Luo–Rudnick–Sarnak 1995); none shared beyond formulas. Largest share of the changed passages' locators: Zelevinsky 1980, 3 of 7. The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone; the statement was checked in Cogdell's Fields lectures, Proposition 6.6, which gives it without proof.
- The journal data of Tadić's note (Rad HAZU 19 (2015), 27–53): only the arXiv version was read, whose numbering the README says its locators follow.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The conflicts of this README with the heads of #3027, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 are taken from the computed overlap of the heads; I did not merge them myself this round.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
