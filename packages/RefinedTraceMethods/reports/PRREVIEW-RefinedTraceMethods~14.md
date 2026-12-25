# Review of RefinedTraceMethods (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of 27 changed lines since `279a23c`: the change replaces the four Lean-style names attributed to AInfCohomology §AI.7.2 by the title of the unit that states the objects, names the space EG in the C₂ Check of §2.11 and drops the supplier clause that Check no longer needs; a merge of `main` adds `core = true` to `metadata.toml`. Accepted with no finding: both small corrections of the previous review are repaired, the cited unit states the Tate orbit lemma and the p-complete Tate comparison with the hypotheses the citing sections use, and the Check is true as written. One format note remains, not blocking; nothing new is left for a human to decide.

## N01 — The *Needs:* lines beside three of the re-pointed citations still cite the whole layer E5:spectra-comparison

The prose of §2.1 (line 444), the relative THH unit of §2.6 (line 666) and §2.11 (line 885) cite EnhancedDerivedSheaves §E5:spectra-comparison.2, .1 and .2, while their *Needs:* lines (468, 684 and 903) cite the layer. That is true, and the description says such citations stay layer citations; but it makes the relative THH unit wait on the concrete-spectra comparison of .2. The three lines could name .2, .1 and .2.

## Previous findings

- none: the previous report (of `279a23c`, accepted) had no finding. Its two small corrections are repaired: no `AInf.Trace` name remains in the README and every citation of §AI.7.2 names the unit *Circle actions, homotopy fixed points and Tate constructions*; the §2.11 Check takes EG = `S^∞` with the antipodal action and its *Needs:* line no longer cites BordismFormalGroups §F6.5. Its format note is written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result/change |
|---|---|---|---|
| §2.11, the C₂ Check with EG = `S^∞` (changed; seeded sample target 2.11) | G = C₂; fixed points and underlying space of the cofiber of EG₊ → S⁰ | `S^∞` antipodal: free, contractible, two cells per dimension. Underlying cofiber: unreduced suspension of a contractible space, so 0. Fixed points: ∅₊ → S⁰, cofiber S⁰, so ΦᴳX ≃ S, π₀ = ℤ. | Pass; a wrong "underlying" reading gives π₀ = 0, as the Check says. |
| AInfCohomology §AI.7.2, the p-complete Tate comparison `(X^{tT})^∧_p ≃ (X^{tC_p})^{h(T/C_p)}`, bounded-below X (cited by the changed lines of §§2.9, 2.16, 3.1, 3.5) | X = Hℚ and X = H𝔽_p, trivial action | Hℚ: left `ℚ[t^{±1}]` p-completed = 0, right `(0)^{hT}` = 0. H𝔽_p: left `𝔽_p[t^{±1}]`; right: `π_*X^{tC_p}` = `𝔽_p[t^{±1}]⊗Λ(e)`, residual fixed points give `𝔽_p[t^{±1}]`. | Pass; completion is needed (Hℚ before completion: nonzero against 0). |
| AInfCohomology §AI.7.2, the Tate orbit lemma `(X_{hC_p})^{t(C_{p²}/C_p)} ≃ 0`, bounded-below X (cited by §§2.3, 3.4, 4.15, 4.19) | X = Hℚ trivial; the hypothesis against §2.3's dual | Hℚ: `X_{hC_p}` = Hℚ, Tate construction of a rational spectrum for `C_p` is 0. Supplier: bounded below, orbits; §2.3: bounded above, fixed points (NS Lemmas I.2.1 and I.2.2). | Pass; "dual to the Tate orbit lemma" in §2.3 names the right statement. |
| §2.16, replacing `X^{tC_{p^n}}` by `(X^{tC_p})^{hC_{p^{n−1}}}` through §AI.7.2 | n = 1, 2 | n = 1: identity on `X^{tC_p}`. n = 2: the supplier's finite-stage Check gives `X^{tC_{p²}} ≃ (X^{tC_p})^{h(C_{p²}/C_p)}` for bounded-below X; §2.16 assumes bounded below for this step. | Pass. |

The rows of the previous reviews for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 The Tate fixpoint lemma (route, line 539) | AInfCohomology §AI.7.2 | yes (unit *Circle actions, homotopy fixed points and Tate constructions*) | yes | API bullet: `(X_{hC_p})^{t(C_{p²}/C_p)}≃0` for bounded-below `C_{p²}`-spectra. |
| §2.9 The Nikolaus–Scholze formula for TC | AInfCohomology §AI.7.2 | yes | yes | The completed comparison, natural, multiplicative, compatible with can, on bounded-below circle spectra. |
| §2.9 same line | KTheoryFiniteLocalFields §4.0 | yes | yes | Item unchanged by the diff; the heading stands at this head. |
| §2.11 Genuine G-spectra | EnhancedDerivedSheaves E5:abstract | yes | yes | Item unchanged; the F6.5 clause removed, and the Check no longer uses a supplied space. |
| §2.16 The restriction pullback | AInfCohomology §AI.7.2 | yes | yes | Finite-stage identification stated in the unit's route and Check. |
| §3.1 (line 1258) | BordismFormalGroups §F6.5; KTheoryFiniteLocalFields §4.0; AInfCohomology §AI.7.2 | yes | yes | First two items unchanged; third as for §2.9. |
| §3.4 TR as V-complete topological Cartier modules | AInfCohomology §AI.7.2; KTheoryFiniteLocalFields §4.4; EnhancedDerivedSheaves E3 | yes | yes | Tate orbit lemma as for §2.3; the other two items unchanged. |
| §3.5 TR with a null cyclotomic Frobenius | AInfCohomology §AI.7.2 | yes | yes | Completed comparison. |
| §4.15 Stable TC is THH | AInfCohomology §AI.7.2; GeneralAlgebraicKTheory Layers 5–6 | yes | yes | Tate orbit lemma; the layer citation unchanged. |
| §4.19 The TC assembly map for `C_p` | BordismFormalGroups §F6.5; AInfCohomology §AI.7.2 | yes | yes | Tate orbit lemma; F6.5 item unchanged. |
| Supplier contract, AInfCohomology bullet (line 4146) | AInfCohomology §AI.7.2 | yes | yes | The bullet now describes the unit's four contents in words; each is in the unit's API list. |
| §2.3 | BordismFormalGroups §F6.5 | yes (heading *6.5 Local group actions and completion comparisons (F6.5)*) | yes | Untouched item: Borel finite-group actions, homotopy orbits and fixed points, norm and Tate cofiber, as the parenthesis says. |
| §2.3 | KTheoryFiniteLocalFields §4.5 | yes (*4.5 Tate cochains, products and the filtered Tate spectrum*) | yes | Untouched item, cited on both *Needs:* lines of the section: the Tate cochain comparison, products and the sequence `0 → Ĥ⁻¹ → M_G → M^G → Ĥ⁰ → 0`. |
| §2.3 | GeneralizedCohomology G3.8 | yes (*3.8 Spectral homotopy limits and Postnikov covers (G3.8)*) | yes | Untouched item: tower homotopy limits and Postnikov covers, used for the Postnikov bounds. |
| §2.3 | StableHomotopyKTheory §§7.14–7.18 | yes (five headings 7.14, 7.15, 7.16, 7.17, 7.18) | yes | Untouched item: the p-completeness criterion, closure, mod-p detection, bounded exponent and `E/pʳ` complete. |
| §2.11 | GeneralizedCohomology Layers 2–3 | yes (*Layer 2: A concrete spectral model and represented theories*, *Layer 3: Brown representation, arbitrary CW and infinite comparisons*) | yes | Untouched items of the changed line: the spectral model, omega spectra and Eilenberg–MacLane spectra, homotopy groups. |
| §2.11 | StableHomotopyKTheory Layer 5 | yes (*Layer 5: Comparisons for the supplied symmetric spectra*) | yes | Untouched item of the changed line: the symmetric-spectrum comparisons and stable model structure. |
| §3.4 | GeneralizedCohomology G3.8 | yes | yes | Untouched item: Postnikov covers and tower limits for the t-structure, as for §2.3. |
| §3.5 | KTheoryFiniteLocalFields §4.0 | yes (*4.0 Genuine equivariant and cyclic foundations*, bold label *Genuine cyclotomic foundations*) | yes | Untouched item: genuine and modern cyclotomic spectra with their Frobenius maps, as for §2.9. |
| §4.19 | K2SymbolsBrauer §§13.1, 13.7, 13.12, 13.13 | yes (four headings: Dennis–Stein symbols; relative Steinberg group and relative `K_2`; square-zero ideals; dual numbers) | yes | Untouched items: §13.13 gives `K₂(R[ε],εR)≅M_R` for commutative R and `Ω¹_{R/ℤ}` when 2 is invertible, the hypothesis §4.19 states. |
| §4.19 | KTheoryLowDegrees §§13.2–13.4 | yes (headings 13.2, 13.3, 13.4) | yes | Untouched item: §13.2 gives `K₂` as the central kernel of `St R → E(R)`, §13.4 the isomorphism `β_A : K₂(A) ≃ π₂BG_A⁺`. |

- The change since `279a23c`: 13 lines of `README.md` (11 citations of §AI.7.2, the §2.11 Check and its *Needs:* line) and one line of `metadata.toml` (`core = true`, from `main`; the roadmap is math.KT, a core area). No heading, layer, statement, source or Lean declaration added or removed; 9 layers at the merge base and 9 here.
- Source locators checked against the text: 3 (ns line 1973, Proposition II.2.14 on Acta p. 255, whose proof at lines 1984–1989 builds the cofiber of EP₊ → S⁰ the Check specialises; ns lines 610 and 615, Lemmas I.2.1 and I.2.2, Acta pp. 218–219).
- Cross-roadmap citations resolved: 21 rows above (the ten untouched items read on main); AInfCohomology §AI.7.2 read at this head (heading at its README line 3527, unit at 3529, API bullets at 3544–3545).
- Automatic checks: all passed on this head, with a note on the bare `import Mathlib` (never a finding). Dependency check output: `depcheck: 124 roadmaps, 578 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. No `gap:` token and no "must provide".
- Elaboration: `lake env lean` on `TauCetiRoadmap/RefinedTraceMethods/Suggested.lean` exits 0 with no output. The file is unchanged, declares nothing and names the headlines as not statable, so no binder comparison or one-tactic probe applies.
- Pull request text: the description's sentence on RefinedTraceMethods ("Lean-style names that no roadmap or library declares are replaced by the titles of the units meant. The `C₂` Check of RefinedTraceMethods §2.11 takes the infinite sphere for `EG`.") matches this head, as does "91 READMEs and 15 `Suggested.lean` files" (counted: 91 and 15, plus the classification file). The other open pull request that changes this folder merges cleanly with this head.
- Filed text: none found.
- Seeded sample: of the 15 targets only 2.11 lies in a changed passage (row 1); the changed line of §2.16 stands before the heading of 2.17.

Overlap check: read RefinedTraceMethodsPartII, HabiroCohomologyFoundationsPartII, HabiroCohomologyFoundations; nothing shared. The change adds no object.

Source independence: changed passages only. 3 passages compared with 1 source (ns: the §2.11 Check against the proof of Proposition II.2.14, and the two reworded citations against Lemmas I.2.1–I.2.2), none shared (longest common run under 8 words, a standard name); largest share w, 66 of 318 locators. Contents not compared: the diff adds, removes or reorders no layer.

Research link: the layers state the trace theorems of Dundas–Goodwillie–McCarthy (1997) and Clausen–Mathew–Morrow (2018), the Cartier description of Antieau–Nikolaus (2018), Wagner's q-Hodge comparison over ku (2025) and the Beilinson square of Antieau–Mathew–Morrow–Nikolaus (2020). The line rests on the README's overview and the sources cmm, an, ammn and w.

Scope: mainstream mathematics — algebraic K-theory and trace methods: Nikolaus–Scholze, Acta Math. 221 (2018), read in the journal's file; Clausen–Mathew–Morrow and Antieau–Nikolaus, J. Amer. Math. Soc. 34 (2021), and Dundas, Acta Math. 179 (1997), per their entries; Wagner (arXiv 2025) is a preprint resting on these. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report was available for this head, so the kinds the pull request's record file gives for this folder's sections (the reworded *Needs:* lines of §§2.9, 2.11, 2.16, 3.1, 3.4, 3.5, 4.15 and 4.19) were not compared.
- The page of bms Lemma 2.5 cited in §2.6 (p. 15) is a page of the arXiv version; the cached text is the published version, where the lemma has the same number. The page of that untouched locator was not compared.
- The journal data of cmm, an and ammn were read from the README's entries and the arXiv headers of the cached texts, not from the journals' pages.

## Source issues

- none

## For the human reviewers

- **Scope/Licence (unchanged by this pull request).** The source with the largest share of locators, `w` (66 of 318), is a 2025 arXiv preprint (Wagner); `d-thesis` is a 2025 Ph.D. thesis.
