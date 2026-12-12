# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `0383a67`: accepted, with no finding. The change does two things, and both are correct: it follows the move of «The Caraiani–Scholze discrete normalization» from Layer AG2.2 to Layer AG2.3 of AutomorphicGaloisRepresentationsPartII (twelve citations on eleven lines), and it repairs the previous C01 (Scope and ownership and the *Needs:* line of §11.9 now name EndoscopicTransferAndUnitaryTraceComparison §6.30 for part (a)). Two small corrections and one format note remain, none blocking: one sentence of the description is out of date, the three supplier gaps the roadmap has on `main` stay declared, and the locators still carry line numbers of a text extraction. Nothing is left for a human to decide beyond the final approval.

## C01 — The description still says that #4172 and five other heads conflict with this README on the AG2.3 citations, but this head already contains that edit

A reader of the description expects a conflict to resolve at merge time where there is none left.

The description says: "IgusaVarietiesAndTorsionConcentrationPartII is also edited by #4172, #4186, #4189, #4349, #4355 and #4396, which write AutomorphicGaloisRepresentationsPartII AG2.3 for AG2.2 in step 3 and the *Needs:* line of §11.5 and in a paragraph of Scope and ownership … so each of those heads conflicts with this one there." #4172 has merged ("Order sections whose stated needs formed a cycle", the merge base of this head), and this head has `main` merged in: step 3 and the *Needs:* line of §11.5 (lines 534, 538) and the Scope paragraph (line 665) read AG2.3 «The Caraiani–Scholze discrete normalization» together with the §6.30 citations. Only two open pull requests still conflict with this README, and the description already orders both.

A sentence that would be right: "IgusaVarietiesAndTorsionConcentrationPartII: the renumbering of AutomorphicGaloisRepresentationsPartII AG2.2 «The Caraiani–Scholze discrete normalization» to AG2.3, from #4172, is on `main` and merged into this branch; no conflict remains on those lines."

## C02 — Three supplier gaps that the roadmap has on `main` stay declared

The README still asks its suppliers for three statements instead of citing sections that state them: base change and Galois representations for division-algebra unitary groups (AutomorphicGaloisRepresentationsPartII, Layer AG2.2), the discrete local comparison (Layer AG2.7), and parts (b) and (c) of the stable trace identity for `Res_{F⁺/ℚ}U(V) × T` (EndoscopicTransferAndUnitaryTraceComparison §§8.21, 6.25). All three are on `main` already and this pull request does not introduce them, so they do not block. The repair, here or in a later pull request, is the same as for a new gap: state each as a new section at the end of the supplier's layer and cite it, or state it in this roadmap if it is special to it.

## N01 — Untouched text: locators give line numbers of a text extraction

52 lines of the README cite sources by line numbers of a text extraction that a reader of the published papers cannot resolve, for example "CS17 lines 3950–3977" in §9.4 and "LTXZZ lines 10667–10680" in §11.9. Each already has its theorem or printed page beside it, so the line numbers can simply be dropped, in a separate pull request.

## Previous findings

The previous report (at `0383a67`) had no finding; its remarks at this head:

- C01 — repaired: Scope (line 665) reads "Its part (a), a Hecke character `ϖ` of `F` …, is EndoscopicTransferAndUnitaryTraceComparison §6.30(a) for the CM extension `F/F⁺`; the gap asks for … (part (b) …) and … (part (c) …)"; §11.9 *Needs:* cites "§§6.30, 13.1".
- C02 — repaired: the description now gives an order for the six pull requests ("Whichever of a pair merges second gets `main` merged in and keeps both changes on those lines"); that sentence is now itself out of date (C01 above).
- N01 — not repaired: untouched text, written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §9.4 (line 327) and its *Needs:* (line 337): `r_{Π^{S′},ℓ} = ⊕_i r_i ⊗ ε_i` is defined by AG2.3 «The Caraiani–Scholze discrete normalization» | supplier README at this head, at `main`, at `0383a67` | head and `main`: the heading stands in Layer AG2.3 (after «The polarization sign …»); at `0383a67` in Layer AG2.2. Section gives rank `N`, `⊕_{i=1}^2 r_i⊗ε_i`, unramified off `S∪{ℓ}`, Hecke polynomial at `v | q ∈ Spl_{𝒦/ℚ}` | citation resolves and states what is used |
| §11.5 step 3 and *Needs:* (lines 534, 538) | same section; AG2.7 «Residual representation of `π`» | both headings exist in the layers named; unramified off `S′_fin ∪ {ℓ}`: `S′ = S ∪ {p, ∞} ∪ Ram(ϖ)`, `Ram_ℚ(ϖ) ⊂ S` by §6.30(c), so `S′_fin = S ∪ {p}` | true |
| §11.9, trace side and concentration (lines 601–602): AG2.3's normalization "needs `𝒦` and the similitude factor" | hypotheses line of the supplier section | "specified imaginary quadratic `𝒦`", transfer `Π⃗ = ψ⊗Π₁⊗Π₂` with the similitude component `ψ`, twist `ϖ∘N_{F/𝒦}` | true: not available for a CM field without `𝒦` |
| §11.9 *Needs:* (line 604): §6.30 for the `ϖ` of `F/F⁺` | `K = F`, `K⁺ = F⁺`; `F = ℚ(ζ₈)` | §6.30(a) holds for any CM `K/K⁺`: `ϖ` trivial on units off `R`; `R` lies above primes ramified in `F`, so `R ⊂ Σ⁺_bad ⊂ Σ⁺` (line 585). `ℚ(ζ₈)/ℚ(√2)`: `R = {(√2)}`, above 2 | supported |
| Scope and ownership (line 665): three gaps; part (a) of the third is §6.30(a) | gap slugs in the README; contract at line 719 | 3 slugs (5, 8 and 5 occurrences); contract ends "§6.30 (a) … states (a); this contract is for the rest: (b) and (c)" | Scope and contract now agree |
| Scope (line 665) and contract (line 728): AG2.3 «The Caraiani–Scholze discrete normalization» builds `r` only for `F = F⁺𝒦`; AG2.3 «Arbitrary regular conjugate-self-dual existence» for any CM field | both headings in the supplier | both stand in Layer AG2.3 (first and fourteenth unit); titles tell them apart | consistent |
| Bare AG2.2 citations that remain (lines 469, 665, 729) | each sentence | all three are the division-algebra gap or "AG2.2's assembly" = «Galois assembly for discrete unitary transfer», which is in Layer AG2.2 | correctly left at AG2.2 |
| Layer 9 and Layer 11 dependencies (lines 376, 633) | the two lines | "AG2.3, AG2.7"; Layer 9 uses only the normalization (AG2.3) and AG2.7; Layer 10 (line 469) keeps "AG2.2 (gap…), AG2.3" | consistent |

The rows for statements the change does not touch stand as in the previous review, of `0383a67`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.4 | AutomorphicGaloisRepresentationsPartII AG2.3 «The Caraiani–Scholze discrete normalization» | yes, Layer AG2.3 | yes | `r = ⊕ r_i ⊗ ε_i`, Hecke polynomials at split places; citation changed by this head |
| §9.4 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes: «1.8 Brauer–Nesbitt», «5.9 Haar-measure Chebotarev» | yes | semisimple representations with equal traces agree; Frobenius density from Haar measure; untouched |
| §9.4 | IgusaVarietiesAndTorsionConcentration §1.8 | yes: «1.8 Alternating cohomology and its `S`-unramified part» | yes | the class in which `Π^{S′}` occurs; untouched |
| §11.5 | AutomorphicGaloisRepresentationsPartII AG2.3 «The Caraiani–Scholze discrete normalization» | yes, Layer AG2.3 | yes | citation changed by this head; use unchanged |
| §11.5 | AutomorphicGaloisRepresentationsPartII AG2.7 «Residual representation of `π`» | yes, Layer AG2.7 | yes | reduction of `r` modulo `ℓ`; untouched |
| §11.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes | Brauer–Nesbitt and Chebotarev density, as in §9.4; untouched |
| §11.5 | IntegralHeckeAndGaloisDeterminants §1.2 | yes: «1.2 Field structure and semisimple reconstruction» | yes | a determinant over a field comes from a semisimple representation; untouched |
| §11.5 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 | yes: «6.3 A Hecke character extending the CM quadratic character», «6.30 Extensions of the CM quadratic character with minimal ramification» | yes | `ϖ` of Case 2 and the bound `Ram_ℚ(ϖ) ⊂ S` of §6.30(c); untouched |
| §11.9 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8, 3.14, 3.17, 4.4, 4.5, 5.1, 5.5, 7.2 | yes: all thirteen headings («1.3 Mantovan’s finite-level Igusa varieties» … «7.2 Cohomologically generic Hecke homomorphisms») | yes | Igusa varieties and their cohomology, period fibres, perversity and minimal-stratum concentration, dual Hecke ideals, genericity; untouched |
| §11.9 | EndoscopicTransferAndUnitaryTraceComparison §§6.30, 13.1 | yes: §6.30 (added by this pull request; text identical to `0383a67`), «13.1 Weak unitary base change and standard pairs» | yes | §6.30(a) for any CM `K/K⁺` (citation added by this head); §13.1 for the standard indefinite `V` |
| §11.9 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.25, 8.21 (with the declared gap) | yes: «6.3», «6.25 Stable–twisted identity for unitary similitude groups», «8.21 Stable elliptic Igusa trace formula with all mass factors» | for the similitude data with `𝒦` only; parts (b), (c) for `Res_{F⁺/ℚ}U(V) × T` are the gap the README declares | on `main` already and not introduced here: C02 |
| §11.9 | AutomorphicGaloisRepresentationsPartII AG2.7 «Genericity transfer and projective qualification» | yes, Layer AG2.7 | yes | invariance of the genericity predicates under twists and field extension; untouched |
| §11.9 | AutomorphicGaloisRepresentationsPartII AG2.7 (with the declared gap) | layer yes; the statement no | no: the local comparison without `𝒦` is the gap the README declares | on `main` already: C02 |
| §11.9 | AutomorphicGaloisRepresentationsPartII AG2.3 «The Caraiani–Scholze discrete normalization» (named in the text as what does not apply) | yes | yes | needs `𝒦` and `ψ` |
| §11.9 | PELModuli §§M0.2, M0.6–M0.8, M2.8, M4.8, M4.9 | yes: all seven headings («M0.2 The Albert types A, C and D» … «M4.9 Torus-invariant cohomology and its trace») | yes | PEL data, the similitude group, representability, the torus-invariant part; untouched |
| §11.9 | PerfectoidShimuraVarieties §§2.2, 3.5 | yes: «2.2 The open Hodge-type tower is perfectoid», «3.5 The adic incarnation of … open Hodge-type period map» | yes | perfectoid tower and `π_HT`, Hodge type; untouched |
| §11.9 | BunGAndNewtonStrata §§1.30, 1.32 | yes: «1.30 Products and unramified restriction of scalars», «1.32 Quasi-split centralizer in the GL minuscule case» | yes | `B(G)` of a product and of an unramified restriction; only the ordinary class has quasi-split `J_b`; untouched |
| §11.9 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes | as in §9.4; untouched |
| Layers 9, 11 dependencies | AutomorphicGaloisRepresentationsPartII AG2.3, AG2.7 | yes | yes | layer ids |
| Scope and ownership; contracts | EndoscopicTransferAndUnitaryTraceComparison §6.30(a); AutomorphicGaloisRepresentationsPartII AG2.3 (both titles) | yes | yes | — |

- Change read: 12 lines replaced in the README (11 write AG2.3 for AG2.2, with the title «The Caraiani–Scholze discrete normalization» or as its layer; 2 repair the previous C01, line 665 doing both); `Suggested.lean` unchanged, so the one-tactic probes were not repeated.
- Record against the merge base: 36 changed lines, 0 headings removed or added, 4 layers kept, 0 Lean declarations changed.
- Cross-roadmap citations resolved at this head (4 sections): AutomorphicGaloisRepresentationsPartII «The Caraiani–Scholze discrete normalization», «Arbitrary regular conjugate-self-dual existence», «Residual representation of `π`»; EndoscopicTransferAndUnitaryTraceComparison §6.30 (compared with its text at `0383a67`: identical).
- Seeded sample: of the 15 targets only §11.9 contains changed lines (rows 3 and 4); no source locator is added or changed, so none was re-opened.
- Dependency check: `depcheck: 36 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note about the bare `import Mathlib`, not a remark). Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 89, 104) and nothing else.
- Changes outside the folder: none outside the 51 roadmap folders the pull request names as its own.
- Description against the head: the entry for gap:unitary-torus-igusa-trace under the contracts that stay declared and "README files (51) and seven Lean files" agree with this folder; the sentence on the six conflicting heads is out of date (C01).

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; nothing shared anew. The `ϖ` of Case 2 and of §11.9(a) is owned by EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 and the discrete normalization by AutomorphicGaloisRepresentationsPartII Layer AG2.3; both are only cited here. No open pull request drops an id this README cites.

Source independence: changed passages only; the 12 changed lines were read and none carries wording from a source (11 replace a section id, 2 cite a roadmap section for part (a)), so 0 passages needed comparing with the sources; largest share of locators CS17, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is the genericity input of Liu–Tian–Xiao–Zhang–Zhu 2022 for Rankin–Selberg motives. Rests on the README's references and on CS17 as read.

## Not verifiable

- The proof of [Shin-BCU] Proposition 1.4, cited by part (c) of gap:unitary-torus-igusa-trace: not opened; part (c) is unchanged.
- The heads of #4186, #4189, #4349, #4355 and #4396 were not opened; that they no longer conflict with this README rests on the renumbering being on `main` and on the computed list of open pull requests that change this folder.
- The description's counts over the whole pull request (111 gaps, 85 units, 26 suppliers): they concern other folders and were not checked here.

## Source issues

- **Misprint** in CS17 at Theorem 5.5.7, p. 747: the source says base change away from `p` is applied to the `S`-unramified Igusa class; it should be base change away from `S`, as the proof uses; affects nothing.

## For the human reviewers

- none
