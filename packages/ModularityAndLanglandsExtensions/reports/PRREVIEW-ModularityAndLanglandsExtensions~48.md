# Review of ModularityAndLanglandsExtensions (pull request #10086 at 0368a14)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `9db03a8`. Checked: each remark of the previous review against this head, every supplier citation of §§1.2, 5.7 and 5.8 against the cited roadmaps on `main`, the three rewritten links, how the content repository's reader parses the rewritten *Needs:* lines, the fingerprint kinds, the description, and the elaboration of `Suggested.lean`. The one finding of the previous review and its three corrections on changed text are repaired, and no finding remains: accepted, with one small correction on untouched text, no format notes, and nothing left for the human reviewers.

## C01 — Untouched text: the *Needs:* line of §3.2 (README line 1361) loses EndoscopicTransferAndUnitaryTraceComparison §5.2; three other lines list a supplier's sections with no `§§`

On line 1361, "§§4.7, 4.10, 5.2, 6.18" comes after the singular opener "§2.17", so the reader takes 5.2 as an id that may be this roadmap's own, and because this roadmap has a §5.2 it drops it: §3.2 keeps its edges to 4.7, 4.10 and 6.18 but not to 5.2. Putting `§§` directly after the roadmap's name keeps it: "EndoscopicTransferAndUnitaryTraceComparison §§2.17 (…), 11.0a–11.0c (…), 11.0d and 11.0g (…) and 4.7, 4.10, 5.2, 6.18". Lines 1126 ("AutomorphicGaloisRepresentationsPartII AG2.2 and AG2.6"), 2625 ("ReductiveGroupsPartII RG2.5.2 and RG2.5.4") and 2832 ("EnhancedDerivedSheaves E5:presentability and E5:abstract") take `§§` the same way. None of these lines is in this change; this is for a separate pull request.

## Previous findings

- R01 (the EnhancedDerivedSheaves lists of §§5.7 and 5.8 had no `§§`): repaired. Line 2754 reads "EnhancedDerivedSheaves §§E0.2, E0.4 and E5:presentability.1" and line 2796 "EnhancedDerivedSheaves §§E0.4 and E5:presentability.1"; `read_citations` of `.github/scripts/gen_umbrella.py` now gives E0.4 and E5:presentability.1 the form `list/implicit/§§`, which is kept whatever ids this roadmap defines.
- C01 (the body of §1.2 cited §5.8 and a missing anchor): repaired. Line 172 reads "AutomorphicFormsOnReductiveGroups §5.8a's [shared eigensystems]" and links to `#58a-universal-anemic-presentation-and-eigensystems`, the anchor of that README's heading "5.8a Universal anemic presentation and eigensystems". The two links into GL2AutomorphicRepresentationsAndTransfer now open its headings R16.4.4 and R17.5.5.
- C02 (no stated order with #4629): repaired. The description's "Merge order" section says this pull request merges first and that #4629 keeps both edits of each line on its rebase.
- C03 (inherited citations on the rewritten lines that lost edges): repaired. Line 205 reads "GL2AutomorphicRepresentationsAndTransfer §§R16.4.4 and R17.5.5" (R17.5.5 is now read, as `list/implicit/§§`); line 2796 reads "SmoothRepresentationsOfLocalGroups §§SR.6.1–SR.6.2" and "SchemeAndStackFoundations §1.21" (SR.6.1, SR.6.2 and 1.21 are all read).
- C04 (untouched lines 1126, 1361, 2625, 2832): not in this change; it stands as C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.2 weak predicate through §5.8a `AgreesAwayFromFinite` | Systems with t_v=0 and s_v=1 against s_v=−1 | Trace coordinate 0=0; second coordinate 1≠−1 at infinitely many places | Both coordinates needed; §5.8a defines the relation, §5.8 (torsion eigenclasses) does not | none |
| §1.2 twist through §5.8a | Over 𝔽₇, (t,s)=(2,3), χ=2 | (2·2, 2²·3)=(4,12≡5); a linear second coordinate gives 2·3=6 | Trace times χ, determinant times χ², as for ρ⊗χ | none |
| §1.2 rank-two upgrade through R17.5.5 | Hypotheses of R17.5.5 against §1.2's sentence | R17.5.5 assumes both-coordinate agreement off a finite set and archimedean parameters `ρ∨`; §1.2 assumes the same two | The cited section states the upgrade used; no hypothesis dropped | none |
| §§5.7–5.8 stability through E0.4 | N(Mod_ℤ) against D(ℤ), cospan 0→ℤ←0 | N(Mod_ℤ): pullback 0, pushout of 0←0→0 is 0≠ℤ; D(ℤ): pullback ℤ[−1] | E0.4's pullback–pushout condition excludes the ordinary module category | none |
| §5.7 compact generation and §5.8 `Ind Perf(BĜ)` through E5:presentability.1 | D(k): k and ⊕_ℕ k | Hom(k,⊕V_i)=⊕Hom(k,V_i); the identity of ⊕_ℕ k factors through no finite sum | k compact, ⊕_ℕ k not; Ind-completion is in the same section | none |
| §5.7 equivalences through E0.2 | ℤ against the dg algebra ℤ⊕ℤε, deg ε=−1 | H⁻¹ of endomorphisms: 0 against ℤ | Mapping-space equivalence separates them, homotopy categories do not | none |
| §5.8 quotient-stack charts through SchemeAndStackFoundations §1.21 | Groupoid (X,R) with R=X (trivial) | [X/R]: objects X(T), arrows identities, so [X/X]=X; R≃X×_{[X/R]}X gives X≃X×_X X | §1.21 defines the quotient stack and its atlas, what the charts use | none |
| §5.8 cocycle carrier through SR.6.1 | Crossed cocycle law at γ=δ=1 | c(1)=c(1)·α(1)(c(1))=c(1)², so c(1)=1 | SR.6.1 defines the crossed cocycles and gauge action §5.8 names | none |
| *Needs:* lines of §§1.2, 5.7, 5.8 as read | `read_citations` on lines 205, 2754, 2796 | 10, 5 and 13 citations; R17.5.5, E0.4, E5:presentability.1 `list/implicit/§§`; SR.6.2 `list/range/§§`; 1.21 `base` | Every listed id is read with its roadmap | none |
| Fingerprint kinds, editorial ×3 | §§1.2, 5.7, 5.8 at merge base and head | Only citations, link targets and *Needs:* lines differ; statements, hypotheses and Checks identical | Editorial is right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | AutomorphicFormsOnReductiveGroups §5.8a | yes | yes: presentation, `AnemicEigenSystem`, `AgreesAwayFromFinite`, twist | main, line 1120; changed citation |
| 1.2 | GL2AutomorphicRepresentationsAndTransfer §R16.4.4 | yes | yes: Hecke-data comparison, Galois adapter, unitary conversion | main, line 832; changed form |
| 1.2 | GL2AutomorphicRepresentationsAndTransfer §R17.5.5 | yes | yes: weak matching to every finite place | main, line 2721; edge now read |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | yes: global standard L-function | main, line 1210 |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | yes: strong multiplicity one | main, line 1789 |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes: Rankin–Selberg boundary nonvanishing | main, line 1758 |
| 1.2 | AdelicAlgebraicGroups §2.4 | yes | yes: *convergence-factors* inside §2.4 | main, lines 1774 and 1881 |
| 1.2 | AnalyticNumberTheoryPartI §2.18 | yes | yes: norm-regrouped Artin coefficients | main, line 1571 |
| 1.2 | AnalyticNumberTheoryPartI §2.31 | yes | yes: Artin continuation near the line one | main, line 1781 |
| 1.2 | Chebotarev Layer 10 | yes | yes: Dirichlet-density Chebotarev | Completed/Chebotarev |
| 5.7 | AutomorphicGaloisRepresentationsPartII AG2.6, relative curves | yes | yes: §AG2.6.11 | main, layer at line 2164 |
| 5.7 | AutomorphicGaloisRepresentationsPartII AG2.6, bundle strata | yes | yes: §AG2.6.12 | main, line 2497 |
| 5.7 | EnhancedDerivedSheaves §E0.2 | yes | yes: categorical equivalences, mapping-space criterion | main, line 95; changed citation |
| 5.7 | EnhancedDerivedSheaves §E0.4 | yes | yes: limits, colimits, stability | main, line 111; changed citation |
| 5.7 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes: compact generation, Ind-completion | main, line 1619; changed citation |
| 5.7 | SmoothRepresentationsOfLocalGroups Layer SR.0d | yes | yes: derived smooth category | main, line 1265 |
| 5.8 | AutomorphicGaloisRepresentationsPartII AG2.6, parameter stack | yes | yes: §AG2.6.13 | main, line 2596 |
| 5.8 | LanglandsParameterStacks §§1.5, 1.8–1.11, 1.16–1.18 | yes | yes: each heading matches its gloss | main, lines 282–465 |
| 5.8 | SmoothRepresentationsOfLocalGroups §§SR.6.1–SR.6.2 | yes | yes: crossed cocycles, finite-wild parameters, finiteness | main, lines 4841 and 4928; changed form |
| 5.8 | SchemeAndStackFoundations §1.21 | yes | yes: quotient stacks and their atlas | main, line 4112; changed citation |
| 5.8 | EnhancedDerivedSheaves §E0.4 | yes | yes: stability | main, line 111; changed citation |
| 5.8 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes: Ind-completion | main, line 1619; changed citation |
| 5.8 | ReductiveGroupsPartII RG2.5 | yes | yes: integral dual data | main, line 6540 |
| 5.8 | ClassFieldTheory Layer 9 | yes | yes: local Weil group | main, line 1348 |

- Supplier citations: 24 citations of §§1.2, 5.7 and 5.8 resolved on `main`; the nine changed ones were reopened and state what the sections use. The three rewritten links match the headings' anchors.
- Source locators: the change adds or alters none. The seeded sample (0.3, 1.11, 1.13, 1.15, 2.17, 2.28, 2.29, 3.3, 3.10, 3.18, 3.20, 3.26, 4.41, 5.1, 5.10) lies outside the changed and affected passages and was not reopened.
- `Suggested.lean` is unchanged; `lake env lean` elaborates it with only the `sorry` warning at line 65; its three declarations keep their binders.
- Automatic checks: every check passed at this head. Dependency check rerun: `depcheck: 169 roadmaps, 1209 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 9db03a827091 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: three units (§§1.2, 5.7, 5.8), each recorded and read as editorial; confirmed by reading base and head.
- Outside the folder: nothing changes except the pull request's own record under `goals/fingerprint-changes/`. `metadata.toml` has `core = true`.
- Description read against the head: every sentence holds (§5.8a on the *Needs:* line and in the text, the three links, the signed lists, the stated order with #4629).
- Filed text: none found.

Overlap check: read ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII and AutomorphicGaloisRepresentationsPartII; nothing shared. The change adds no object: anemic eigensystems stay with AutomorphicFormsOnReductiveGroups §5.8a, stability and Ind-completion with EnhancedDerivedSheaves, quotient stacks with SchemeAndStackFoundations §1.21.

Source independence: changed passages only; 5 changed lines (two sentences of §1.2 and three *Needs:* lines) compared with the 5 supplier READMEs they cite, no source prose involved, nothing shared. No layer is added, removed or reordered, so the arrangement was not compared again.

Research link: §§5.7–5.8 are the geometric inputs of Fargues–Scholze's categorical local Langlands conjecture, and §1.2 is Langlands's conjecture for Artin representations (Khare–Wintenberger 2009, §10). The headlines are Sato–Tate (Barnet-Lamb–Geraghty–Harris–Taylor, 2011), symmetric power functoriality (Newton–Thorne, 2021) and the Bianchi Ramanujan conjecture (Boxer–Calegari–Gee–Newton–Thorne, 2025). Rests on the README.

Scope: mainstream mathematics — number theory; the change re-points supplier citations and adds no section, target or source. Headlines: BLGHT, Publ. RIMS 47 (2011); Newton–Thorne, Publ. Math. IHÉS 134 (2021); BCGNT, Forum Math. Pi 13 (2025); venues verified in Crossref records. No cited work is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
