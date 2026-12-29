# Review of ModularityAndLanglandsExtensions (pull request #10086 at 3926cdb)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 6 changed lines since `9db03a8`. Checked: the three re-pointed citations against AutomorphicFormsOnReductiveGroups and EnhancedDerivedSheaves, every supplier citation of §§1.2, 5.7 and 5.8, how the content repository's reader parses the rewritten lines, the fingerprint kinds, the description, and the overlap with #4629. The new targets are the right sections (§5.8a for the anemic eigensystems; E0.2, E0.4 and E5:presentability.1 for equivalences, stability and Ind-completion), but the two rewritten EnhancedDerivedSheaves lists have no `§§`, so the reader treats every id after the first as one it may drop (R01, P2). There are four small corrections (one of them on untouched text), no format notes, and nothing left for the human reviewers.

## R01 (P2) — The rewritten *Needs:* lines of §5.7 and §5.8 list EnhancedDerivedSheaves sections after a bare roadmap name, a form the repository's reader treats as ambiguous

The scheduling tools order work from these lines. An id in this form is dropped whenever this roadmap defines the same id, so the edges from §5.7 to E0.4 and E5:presentability.1, and from §5.8 to E5:presentability.1, can disappear without any warning. Line 2754 now reads "EnhancedDerivedSheaves E0.2, E0.4 and E5:presentability.1" and line 2796 reads "EnhancedDerivedSheaves E0.4 and E5:presentability.1". At the merge base, line 2796 cited the single id E5, so its list is new in this change.

`read_citations` in `.github/scripts/gen_umbrella.py` gives each id after the first the form `list/implicit/bare`. `drop_ambiguous` in the same file discards that form whenever the citing README defines the id. Today all three ids survive only because this roadmap has no section E0.4 or E5:presentability.1. With the sign written they read as `list/implicit/§§`, which is kept in every case.

The fix: write "EnhancedDerivedSheaves §§E0.2, E0.4 and E5:presentability.1" on line 2754 and "EnhancedDerivedSheaves §§E0.4 and E5:presentability.1" on line 2796. This edit changes the fingerprints of §§5.7 and 5.8 again. The two `to_fp` values in this pull request's record under `goals/fingerprint-changes/` then need to be regenerated with `check_fingerprint_changes.py --base main`; the kind stays editorial.

## C01 — The body of §1.2 still sends the reader to AutomorphicFormsOnReductiveGroups §5.8 for the shared eigensystems, which the corrected *Needs:* line now places in §5.8a

Line 172 reads "using AutomorphicFormsOnReductiveGroups §5.8's [shared eigensystems](…#anemic-eigensystems)". In that roadmap, §5.8 (its line 1100) defines `TorsionEigenSystem`, a character with a nonzero eigenclass. The presentation, `AgreesAwayFromFinite` and `twist` that §1.2 uses are defined only in §5.8a (line 1122). That README also has no `anemic-eigensystems` anchor, so the link opens at the top of the page. Write "§5.8a's" and link to `#58a-universal-anemic-presentation-and-eigensystems`. This edit changes §1.2's fingerprint again, so its record entry also needs regenerating (still editorial), and the description's §1.2 bullet would then mention this sentence too.

## C02 — This head and #4629 rewrite the same two *Needs:* lines, and the description states no merge order

#4629, which divides large layers into sections, replaces "AutomorphicGaloisRepresentationsPartII AG2.6" on lines 2754 and 2796 with §§AG2.6.11, AG2.6.12 and §AG2.6.13. It keeps "EnhancedDerivedSheaves E0 and E5" and "E5". A trial merge of its head (5ec944d) with this head conflicts on exactly those two lines of this README. In this README #4629 merges cleanly with `main`, so the conflict comes from this change. Say in the description which pull request merges first. The second one keeps both edits: the AG2.6 subsections and the EnhancedDerivedSheaves sections written with `§§`.

## C03 — Two of the lines this change rewrites keep inherited citations that already lose supplier edges

On line 205, "GL2AutomorphicRepresentationsAndTransfer R16.4.4/r16-4-strong-multiplicity-one and R17.5.5/r17-5-artin-all-place-upgrade" is read as R16.4.4 alone. Yet §1.2's rank-two upgrade applies R17.5.5. On line 2796, the shorthand "SR §§SR.6.1–SR.6.2" names no roadmap the reader knows, so it gives no edge. "SchemeAndStackFoundations, quotient-stack charts" on the same line names no section. Running `gen_goals.Closure` at this head confirms both: §1.2's only GL2 edge is R16.4.4, and §5.8 has no edge to SmoothRepresentationsOfLocalGroups or SchemeAndStackFoundations.

These words come from `main` and read the same way at the merge base, so this remark does not block. Since the lines are being edited anyway, three rewrites would restore the edges:

- "GL2AutomorphicRepresentationsAndTransfer §§R16.4.4 and R17.5.5", tested with the reader;
- "SmoothRepresentationsOfLocalGroups §§SR.6.1–SR.6.2", tested with the reader;
- a section for the quotient-stack charts, for instance "SchemeAndStackFoundations §1.21" (Quotient stacks, line bundles with a section, root stacks).

## C04 — Untouched text: the *Needs:* line of §3.2 (README line 1361) loses EndoscopicTransferAndUnitaryTraceComparison §5.2; three other lines have the R01 form

On line 1361, "§§4.7, 4.10, 5.2, 6.18" comes after the singular opener "§2.17". The reader therefore reads 5.2 as `list/implicit/§`, and because this roadmap has its own §5.2 it drops the id. §3.2's edges at this head include 4.7, 4.10 and 6.18 but not 5.2. Putting `§§` directly after the roadmap name keeps it: "EndoscopicTransferAndUnitaryTraceComparison §§2.17 (…), 11.0a–11.0c (…), 11.0d and 11.0g (…) and 4.7, 4.10, 5.2, 6.18". Lines 1126 ("AutomorphicGaloisRepresentationsPartII AG2.2 and AG2.6"), 2625 ("ReductiveGroupsPartII RG2.5.2 and RG2.5.4") and 2832 ("EnhancedDerivedSheaves E5:presentability and E5:abstract") take `§§` the same way. This is for a separate pull request.

## Previous findings

The previous review, of #10020, made two remarks on this text:

- C01: §1.2's *Needs:* cited "AutomorphicFormsOnReductiveGroups §5.8/anemic-eigensystems". Repaired on line 205, which now cites §5.8a. The same pointer remains in §1.2's body (C01 above).
- C02: §§5.7–5.8 cited "EnhancedDerivedSheaves E5" for stable categories and Ind-completion. Repaired in substance on lines 2754 and 2796, but written as unsigned lists (R01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.2 weak predicate through §5.8a `AgreesAwayFromFinite` | Good-place pairs (1,−1) and (2,−2) | t=0 for both; q·s=−1 against −4, so s differs | Both coordinates needed; §5.8a defines the relation, §5.8 does not | C01 |
| §1.2 twist law through §5.8a `twist` | Over 𝔽₇, (t,s)=(2,3), χ=2 | Twist gives (4, 4·3=12≡5); a linear second coordinate would give 6 | Agrees with unramified ρ⊗χ: trace times χ, determinant times χ² | none |
| §1.2 Check through the R16.4.4 Galois adapter and §5.8a coordinates | ρ with arithmetic eigenvalues (ζ₃,ζ₃) | ρ∨(Φ_v) eigenvalues (ζ₃,ζ₃): t=2ζ₃, q·s=ζ₃²; (X−ζ₃)²=X²−2ζ₃X+ζ₃² | Consistent with the stated (2ζ₃, q⁻¹ζ₃²) | none |
| §§5.7–5.8 stability through E0.4 | N(Mod_ℤ) against D(ℤ), cospan 0→ℤ←0 | N(Mod_ℤ): pullback 0, and the pushout of 0←0→0 is 0≠ℤ; D(ℤ): pullback ℤ[−1] | E0.4's stability excludes the ordinary module category | none |
| §5.7 compact generators and §5.8 `Ind Perf(BĜ)` through E5:presentability.1 | D(k): k and ⊕_ℕ k | Hom(k,⊕V_i)=⊕Hom(k,V_i); identity of ⊕_ℕ k factors through no finite ⊕ k | k compact, ⊕_ℕ k not; Ind-completion supplied in the same section | none |
| §5.7 equivalences through E0.2 | ℤ against dg ℤ⊕ℤε, deg ε=−1 | π₁ of endomorphisms: H⁻¹=0 against H⁻¹=ℤ | Mapping-space equivalence separates them | none |
| §§5.7–5.8 *Needs:* lines as read (R01) | Reader at merge base and head; probe with `§§` | Head forms: E0.4 and E5:presentability.1 `list/implicit/bare`; with `§§`: `list/implicit/§§`, kept | Kept today only because this roadmap has no such ids | R01 |
| §1.2 and §5.8 inherited items on rewritten lines (C03) | `gen_goals.Closure` at head; `read_citations` probes | §1.2: R16.4.4 only, R17.5.5 lost; §5.8: no SR or SchemeAndStackFoundations edge; rewrites read R17.5.5, SR.6.1, SR.6.2 | Edges lost at merge base and head alike | C03 |
| Fingerprint kinds, editorial ×3 | §§1.2, 5.7, 5.8 at merge base and head | Only *Needs:* lines differ; statements, hypotheses, Checks identical; E5 compatibility layer used by neither section | Editorial is right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | AutomorphicFormsOnReductiveGroups §5.8a | yes | yes: presentation, `AnemicEigenSystem`, `AgreesAwayFromFinite`, `twist` | main, line 1120; changed citation |
| 1.2 | GL2AutomorphicRepresentationsAndTransfer R16.4.4 | yes | yes: geometric-Frobenius Galois adapter `Eig(ρ∨)`, unitary conversion | main, line 832 |
| 1.2 | GL2AutomorphicRepresentationsAndTransfer R17.5.5 | yes | yes: weak matching to every finite place | main, line 2721; edge not read (C03) |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | yes: global standard L-function | main, line 1210 |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | yes: strong multiplicity one | main, line 1789 |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes: Rankin–Selberg boundary nonvanishing | main, line 1758 |
| 1.2 | AdelicAlgebraicGroups §2.4 | yes | yes: *convergence-factors* inside §2.4 | main, lines 1774 and 1881 |
| 1.2 | AnalyticNumberTheoryPartI §2.18 | yes | yes: norm-regrouped Artin coefficients | main, line 1571 |
| 1.2 | AnalyticNumberTheoryPartI §2.31 | yes | yes: Artin continuation near the line one | main, line 1781 |
| 1.2 | Chebotarev Layer 10 | yes | yes: Dirichlet-density Chebotarev | Completed/Chebotarev, line 410 |
| 5.7 | AutomorphicGaloisRepresentationsPartII AG2.6, relative curves | yes | yes: §AG2.6.11 | main, line 2464 |
| 5.7 | AutomorphicGaloisRepresentationsPartII AG2.6, bundle strata | yes | yes: §AG2.6.12 | main, line 2497 |
| 5.7 | EnhancedDerivedSheaves E0.2 | yes | yes: categorical equivalences, mapping-space criterion | main, line 95; changed citation |
| 5.7 | EnhancedDerivedSheaves E0.4 | yes | yes: limits, colimits, stability | main, line 111; changed citation |
| 5.7 | EnhancedDerivedSheaves E5:presentability.1 | yes | yes: compact generation, `Ind_κ`, compact-object comparison | main, line 1619; changed citation |
| 5.7 | SmoothRepresentationsOfLocalGroups Layer SR.0d | yes | yes: derived smooth category | main, line 1265 |
| 5.8 | AutomorphicGaloisRepresentationsPartII AG2.6, parameter stack | yes | yes: §AG2.6.13 | main, line 2596 |
| 5.8 | LanglandsParameterStacks §§1.5, 1.8–1.11, 1.16–1.18 | yes | yes: every heading matches its gloss | main, lines 282–465 |
| 5.8 | SR §§SR.6.1–SR.6.2 | yes | yes: finite-wild parameters, finiteness | SmoothRepresentationsOfLocalGroups, lines 4841 and 4928; shorthand unread (C03) |
| 5.8 | SchemeAndStackFoundations | yes | yes: quotient stacks in §1.21 | main, line 4112; no section named (C03) |
| 5.8 | EnhancedDerivedSheaves E0.4 | yes | yes: stability | main, line 111; changed citation |
| 5.8 | EnhancedDerivedSheaves E5:presentability.1 | yes | yes: Ind-completion | main, line 1619; changed citation |
| 5.8 | ReductiveGroupsPartII RG2.5 | yes | yes: integral dual data | main, line 6540 |
| 5.8 | ClassFieldTheory Layer 9 | yes | yes: local Weil group | main, line 1348 |

- Supplier citations: 24 citations of §§1.2, 5.7 and 5.8 resolved on `main`; the five re-pointed ones state what the sections use.
- Source locators: the change adds or alters none. The seeded sample (0.2, 1.6, 1.14, 2.3, 2.4, 2.6, 2.28, 2.44, 2.51, 3.3, 3.26, 3.30, 4.40, 5.6, 5.12) lies outside the changed and affected passages and was not reopened.
- Suggested.lean is unchanged. `lake env lean` elaborates it with only the `sorry` warning at line 65. The three elaborated types keep `[E.IsElliptic]` and `¬E.HasGeometricCM`.
- Automatic checks: every check passed at this head. Dependency check rerun: `depcheck: 169 roadmaps, 1209 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 9db03a827091 (CYCLE, UNRESOLVED and HELD block)`.
- Citation-sign reading of the README: 6 unsigned lists at head against 5 at the merge base. The new one is line 2796, and line 2754 was rewritten in the same form (R01). A probe copy with the R01 and C03 rewrites leaves only the untouched lines 1126, 1361, 2625 and 2832 (C04).
- Fingerprints: three units, all recorded and read as editorial; confirmed by reading base and head. Live head equals 3926cdb. No file outside the folder changed except the record. `core = true` is present.
- Trial merges: with #4629 (5ec944d), conflict only on README lines 2754 and 2796, and none against `main` in this README; #6810 merges cleanly.
- Filed text: none found.

Overlap check: read ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII and AutomorphicGaloisRepresentationsPartII; nothing shared. The change adds no object. Anemic eigensystems are owned by AutomorphicFormsOnReductiveGroups §5.8a, which AutomorphicGaloisRepresentationsPartII also cites as a consumer. Stability and Ind-completion are owned by EnhancedDerivedSheaves.

Source independence: changed passages only; 3 *Needs:* lines compared with the 2 supplier READMEs, no source prose involved, nothing shared. No layer is added, removed or reordered, so the arrangement was not compared again.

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
