# Review of EllipticCurveModularityPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed in the folder since `7bbc75a`. All of them arrive by the merge of `main`; the pull request's own change to this folder is still one line, the contract that cites EllipticCurveModularity §R29.3.5 in place of Layer R29.3, and that citation holds at this head. There are no findings and no small corrections; one format note on untouched text is carried over and does not block. Nothing is left for a human to decide.

## N01 — Untouched text: ImaginaryQuadraticClassNumber §3.6 is written §H3.6 in two places

In `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, the `*Needs:*` line of §5.0a (line 475) and the Layer 5 Dependencies (line 569) say §3.6, which is the heading that roadmap has; the scope paragraph (line 1036) and the contract under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 1096) say §H3.6, the former id. One spelling throughout would read better. This text is not the pull request's; it is for a separate pull request.

<details><summary>What was checked</summary>

- The change since `7bbc75a`: the new paragraph of §6.4 on the Jacobians of the mixed curves and their prime-to-p Hecke operators, with its `*Needs:*` line; the matching clause in Scope and ownership; the contract `mixed-modular-jacobians`, now a target of §6.4 and no longer a request to ModularCurvesPartII; the sentence of the `Suggested.lean` module docstring that names KatoEulerSystems and ModularIwasawaMainConjecturesPartII; `core = true` in `metadata.toml`; the generated progress and status files. Each of these is `main`'s text at the merge base `b25317f`: against that base the folder differs in one line of the README.
- The pull request's own line: EllipticCurveModularity at this head has the heading "R29.3.5 The newform of an elliptic curve", which defines the selected newform F_E of level N_E with the good-prime coefficients, and Layer R29.4 with "R29.4.3 The level is the conductor".
- The suppliers the merged passages name exist with the content used: ModularCurvesPartII §§3.9, 5.15, 9.5, 13.1–13.3; KatoEulerSystems §§0.0, 2.0, 3.3, 3a.3–3a.4, 7.9; ModularIwasawaMainConjecturesPartII §8.7a.
- The title and description against this head. The description has no entry for this folder and needs none: no layer of it is divided, no heading, section or Lean declaration is removed or renumbered, no supplier is added or dropped by the pull request; its one line is covered by the sentence "Citations elsewhere of a single section's title or object name that section". Recomputed: against `main` the pull request changes 91 READMEs and 15 `Suggested.lean` files and adds one classification file, as stated; the classification file holds 48 section entries marked strengthened and 85 roadmap entries marked editorial whose section counts sum to 2420, in 86 roadmaps, so 2468 in all, as stated.
- Automatic checks: all passed, the supplier-gap check included (the README has no "must provide" contract and no gap token). The bare `import Mathlib` is a note about form.
- Supplier order: the dependency check read 108 roadmaps and 514 edges and reported 0 problems, with no UPWARD or CYCLE line. The section check reported 0 findings against the merge base.
- Elaboration of `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else. No declaration changed; only its module docstring did.
- The seeded sample: none of its 15 targets lies in a changed passage; they stand as in the earlier full review.
- Overlaps: no other open pull request changes this README; no id it cites is dropped by an open pull request; this pull request drops no id of this roadmap. The ids ReductiveGroups §3A.8 and SchemeAndStackFoundations §§0.32–0.34, which this pull request and other open pull requests both add, belong to other folders' reviews: the second to merge renumbers its addition and its citations.
- Not verifiable: see below.

</details>

## Previous findings

- (The previous report, of `7bbc75a`, has no R findings.) N01 — not repaired: "ImaginaryQuadraticClassNumber §H3.6" at lines 1036 and 1096, "§3.6" at lines 475 and 569; N01 above, untouched text.
- The earlier C01 on the sentence "What ModularCurvesPartII must provide" — repaired by the merge of `main`: the contract now reads "Target §6.4 (mixed-modular-jacobians), using ModularCurvesPartII §§3.9, 5.15 and 13.1–13.2".

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Contract `elliptic-modularity` (README line 1122): a_q(F_E)=a_q(E) at good q, level = conductor; cites EllipticCurveModularity §R29.3.5 and R29.4 | E: y²+y=x³−x, conductor 37; q=2, 3 | Mod 2: x=0,1 give 2 points each, +∞: 5, a₂=−2. Mod 3: x³−x≡0, y=0,2 for each x, +∞: 7, a₃=−3. Newform 37a: q−2q²−3q³+…: a₂=−2, a₃=−3 | agree |
| The same contract against §R29.3.5 as it reads at this head | — | §R29.3.5 gives F_E of weight two, level N_E, coefficient a_ℓ(E) at good ℓ; the contract says the same | agree |
| §6.4 (merged from `main`): T_(ℓ^(k+1))=T_ℓT_(ℓ^k)−ℓT_(ℓ^(k−1)) for ℓ∤rp, T_(ℓ^k)=(T_ℓ)^k for ℓ∣r | level 11 form q−2q²−q³+2q⁴+…; ℓ=2, k=1; ℓ=11, k=2 | a₄=a₂²−2=4−2=2, the coefficient of q⁴ is 2. a₁₁=1, a₁₂₁=1=a₁₁² | agree |

The rows for untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract `elliptic-modularity` | EllipticCurveModularity §R29.3.5 | yes, "R29.3.5 The newform of an elliptic curve" | yes: the selected attached newform, level N_E, good-prime coefficients | the one line this pull request changes here |
| contract `elliptic-modularity` | EllipticCurveModularity R29.4 | yes, Layer R29.4 and its section "R29.4.3 The level is the conductor" | yes | unchanged by the pull request |
| 6.4 | ModularCurvesPartII §3.9 | yes, "3.9 Level-H structures away from the level" | yes: level-H structures for any open H containing Γ(n), n invertible; covers the mixed subgroups H′ and H′ with a subgroup of order ℓ | section 6.4 as merged from `main` |
| 6.4 | ModularCurvesPartII §5.15 | yes, "5.15 Level maps between coarse curves" | yes: the finite map X_{H′}→X_H for open H′⊂H, of degree [±H:±H′]; this is the leg forgetting D | |
| 6.4 | ModularCurvesPartII §9.5 | yes, "9.5 The split Cartan normalizer quotient" | yes: X₀(ℓ²)/⟨w_(ℓ²)⟩≃X_s⁺(ℓ) over ℚ for every prime ℓ, monomial subgroup at ℓ=2, as the Conventions use it | |
| 6.4 | ModularCurvesPartII §13.1 | yes, "13.1 Modular Jacobians and norms" | yes: Pic⁰ of a smooth proper geometrically connected coarse quotient, genus-zero branch, Picard pullback and norm along a finite flat map | |
| 6.4 | ModularCurvesPartII §13.2 | yes, "13.2 Upper and lower Jacobian Hecke operators" | yes: lower operator π₂*π₁^*, the convention of T_ℓ=β_*α^*; correspondences as norm after conorm | |
| 6.4 | ModularCurvesPartII §13.3 | yes, "13.3 The geometric integral Hecke algebra" | yes for the image algebra in End(J), finite free over ℤ; it is stated on J₁(N), and 6.4 defines its own T_n on the mixed Jacobians | end of the range §§13.1–13.3 |

- Source locators checked against the text: 0 (the pull request's change has none; the sample falls outside the change).
- Cross-roadmap citations resolved: 8 in the table (the 6 ModularCurvesPartII sections that 6.4 cites among them); 7 further section headings opened for the passages merged from `main` (KatoEulerSystems 6, ModularIwasawaMainConjecturesPartII 1).
- Library declarations opened: none (no declaration of `Suggested.lean` changed).
- Record: against the merge base, no heading, layer or item removed, retitled or added; no Lean declaration changed; the folder's diff is 1 line of the README.
- Outside the folder: every changed path lies in a roadmap folder the pull request lists as its own, or is its classification file.
- Description counts recomputed: 91 READMEs, 15 `Suggested.lean` files, 2420 + 48 = 2468 sections in 86 roadmaps; all as stated.
- Automatic checks: all passed; elaboration 17 `sorry` warnings only; dependency check 0 problems; section check 0 findings.
- Filed text: none found.

Overlap check: read EllipticCurveModularity (§R29.3.5, R29.4) as far as the change touches it; WindingQuotientsAndUniformTorsionBounds, EisensteinIdealAndRationalTorsion and ErdosProgressionPowers as in the previous reviews; the third list is empty; nothing shared.

Source independence: changed passages only, 1 passage (the contract line) compared with 0 sources, since it changes a citation of another roadmap and no source wording; none shared; largest share Lemos2017 by count of source mentions in the README; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020) that ErdosProgressionPowers uses; Layers 5–6 carry Mazur (1978), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. Rests on the README's summary and references.

Scope: mainstream mathematics — number theory; the revision adds no target. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020); Kraus, Canadian Journal of Mathematics 49 (1997); Mazur, Inventiones mathematicae 44 (1978); Kato, Astérisque 295 (2004), each venue read from the text's own first page. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report for this head could not be made, so the kinds were not checked; the record has no entry for this roadmap. Only the record's totals were compared with the description.
- The description's counts "Thirty-nine layers of more than 8,000 characters" and "Twelve unsectioned layers of that length": not recomputed in this round; they concern other folders.
- Kenku1982 (uncertified) is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
