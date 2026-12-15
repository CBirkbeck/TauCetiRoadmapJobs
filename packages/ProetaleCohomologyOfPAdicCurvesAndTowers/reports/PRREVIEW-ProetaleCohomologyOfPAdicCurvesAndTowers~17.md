# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #6292 at 1218b8b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `c50442c`. I checked the two changed passages (§1.1, whose rational étale cohomology is identified with the continuous ℓ-adic cohomology of ClassicalAdicEtaleCohomology §1.11, and §5.1, which takes weak formal schemes and their dagger generic fibres from AdicSpacesPartIV §§F1.17–F1.18), the nine supplier citations of their *Needs:* lines, their source locators, §5.3 (which rests on both), the dependency check and the elaboration of `Suggested.lean`. There is no finding. The folder is the same as at the previously reviewed head, so the two small corrections of that review stand unrepaired; neither blocks (one is about untouched text, for a separate pull request). There are no format notes and nothing is left for a human to decide.

## C01 — The Layer 1 and Layer 5 Dependencies and the supplier contracts do not list the three sections that §§1.1 and 5.1 now need

A reader who looks at a layer's Dependencies or at `## Exact supplier contracts` to see what this roadmap takes from ClassicalAdicEtaleCohomology and AdicSpacesPartIV does not find the new needs. The *Needs:* lines of §1.1 (line 154) and §5.1 (line 566) cite ClassicalAdicEtaleCohomology §1.11 and AdicSpacesPartIV §§F1.17 and F1.18, but Layer 1's Dependencies (line 219) still cite only "ClassicalAdicEtaleCohomology §1.3" and Layer 5's Dependencies (line 630) only "AdicSpacesPartIV §§F1.5–F1.9". The AdicSpacesPartIV contract (line 963, "§§F1.5–F1.9 and F1.11"), the ClassicalAdicEtaleCohomology contract (lines 974–982) and the Scope entry for ClassicalAdicEtaleCohomology (line 910) have the same omission. The description's sentence that "Dependencies, Scope sections and supplier contracts name the new sections" is therefore not true of this roadmap.

The fix: add §1.11 to Layer 1's Dependencies, to the ClassicalAdicEtaleCohomology contract (for example "§1.11: continuous ℓ-adic cohomology `RΓ_cont(X, ℤ_ℓ(r))` and its rationalization, used for `RΓ_ét(X, ℚ_ℓ(r))` in §1.1") and to its Scope entry; add §§F1.17–F1.18 to Layer 5's Dependencies and to the AdicSpacesPartIV contract ("weak formal schemes, their dagger generic fibres and tubes, used in §5.1").

## C02 — Untouched text: README §5.1, second bullet (line 558) — ClassicalAdicEtaleCohomology §4.6 defines semistable formal schemes only over finite extensions of ℚ_p

The bullet says that every Stein semistable weak formal scheme is semistable in the sense of ClassicalAdicEtaleCohomology §4.6 after completion. Layer 5's `K` is any complete discretely valued field of characteristic 0 with perfect residue field (line 549), while §4.6 opens "Let `K` be a finite extension of `ℚ_p`" and records "This uses `K/ℚ_p` finite". For `K = W(𝔽̄_p)[1/p]` the bullet points to a definition that does not apply; the same citation carries the nearby cycles in §5.3. The text predates the change, and the change does not affect it.

The fix, in a separate pull request: limit the bullet to `K` finite over `ℚ_p`, or have the supplier state its chart definition over every complete discretely valued `K` of mixed characteristic (the charts `Spf(O_K{X_1,…,X_n}/(X_1⋯X_r − ϖ_K))` make sense there).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1: `(Rlim_n RΓ_ét(X, ℤ/ℓⁿ(r)))[1/ℓ]` is `RΓ_cont(X, ℤ_ℓ(r)) ⊗ᴸ ℚ_ℓ` of §1.11 | `X = Spa(C, O_C)`, `r = 0` | left: `H⁰ = (lim ℤ/ℓⁿ)[1/ℓ] = ℚ_ℓ`, higher 0; §1.11: `H⁰_cont = ℤ_ℓ`, `⊗ ℚ_ℓ = ℚ_ℓ`; `ℚ_ℓ` flat, so `⊗ᴸ = [1/ℓ]` | agree | none |
| same, `X` not quasi-compact | `X = ⊔_{n∈ℕ} Spa(C, O_C)` | étale side: bounded-denominator sequences, `(ℓ^{−n})_n` absent; pro-étale `H⁰ = ∏ ℚ_ℓ` contains it (§1.11's last Check) | differ; (a) assumes qcqs, so consistent | none |
| §1.11's hypotheses cover §1.1's `X` | locally noetherian over `ℚ_p`; `ℓ = p`, `ℓ ≠ p`; `r ≠ 0` | `ℓ ∈ ℚ_p^×` is a unit of `O_X(X)`; strongly noetherian Tate ⇒ `A⟨T⟩` noetherian ⇒ strongly sheafy | covered | none |
| §1.1 Check 3 under the identified definition | closed disc over `C`, `ℓ ≠ p`, degree 1 | `H¹(D, μ_{ℓⁿ}) = O(D)^×/ℓⁿ ⊕ Pic[ℓⁿ]`; units `C^×·(1 + 𝔪-small)` are ℓ-divisible, `Pic = 0`: both sides 0 | true | none |
| §1.1(a) route | qcqs `X`, `ℓ = p` | CDN-STEIN proof of Cor. 3.46, p. 29: torsion comparison, `RΓ`–holim commute, coherent site commutes with colimits | supports the route | none |
| §1.1 Check 2 | open unit disc, `C` not spherically complete | CDN-STEIN Remark 1.4, p. 3: étale → pro-étale need not be injective for the open unit ball there | matches | none |
| §1.1 degree-one remark | affinoid curve | CDN-CURVES Remarque 0.2(ii), p. 4: `H¹_proét = H¹_ét` with `ℚ_ℓ(1)`, every `ℓ`, by quasi-compactness | matches | none |
| §5.1 definition | CDN-STEIN §3.1.1, pp. 13–14 | source: Zariski-local étale maps to `Spwf(O_K[X]^†/(X₁⋯X_r − ϖ))`, `1 ≤ r ≤ n`; `Y_s ⊂ U_s ⊂ Y_{s+1}`; tubes a Stein covering | matches | none |
| §5.1 degenerate chart | `n = r = 1` | chart `Spwf(O_K)`: special fibre `Spec k`, generic fibre `Sp(K)` (F1.18 Check 1); one point, Stein semistable | consistent with the last Check | none |
| §5.1 node chart against F1.18 | `n = r = 2` | special fibre two axes of `𝔸²_k`, not proper; generic fibre the dagger annulus `{|ϖ| ≤ |X| ≤ 1}` (F1.18 Check 3) | a chart, not a model | none |
| §5.1 `𝔸¹` chain Check against F1.17 | `X₁ = ϖ^{m+1}T`, `X₂ = ϖ^{−m}T^{−1}` | `X₁X₂ = ϖ`; both `≤ 1` on `|ϖ|^{−m} ≤ |T| ≤ |ϖ|^{−m−1}`; F1.17 is local, no quasi-compactness asked | true | none |
| §5.1 naive-disc non-example | `S_m = ϖ^m T` | `S_{m+1} = ϖ·S_m ↦ 0` mod `ϖ`: constant map `𝔸¹_k → 𝔸¹_k`, not an open immersion | true | none |
| §5.1 generality | Layer 5's `K` | F1.17–F1.18: any complete DVR; CDN-STEIN: mixed characteristic; ClassicalAdicEtaleCohomology §4.6: `K/ℚ_p` finite only | untouched bullet over-reaches | C02 |
| §5.3 (seeded sample; rests on §§1.1, 5.1) | CDN-STEIN Prop. 1.11 (pp. 4–5), Cor. 3.46 (p. 29), Prop. 6.1 (p. 44), §3.3.1 (p. 28) | source: both `α_FM` strict quasi-isomorphisms after `τ≤r`; `ℤ_p(r)′ = (p^a a!)^{−1}ℤ_p(r)`; `p = 2`, `r = 2`: `a = 2`, `2²·2! = 8` | matches | none |
| `generalizedSteinberg_isIrreducible` | `d = 0`; `d = 1`, both `J` | `d = 0`: `Sp_∅ = A`; `d = 1`: `Sp_{s} = A`, `Sp_∅ = LC(ℙ¹(K), A)/A`; residue characteristic excluded by hypothesis | true | none |
| `nonempty_equiv_generalizedSteinberg_iff` | `d = 1`, `∅` against `{s}` | dimensions infinite and 1: not isomorphic; `J = J′` gives the identity | iff holds both ways | none |
| `exists_compositionSeries_generalizedSteinberg_multiplicity_eq_one` | `d = 0, 1` | `d = 1`: `0 ⊂ A ⊂ LC(ℙ¹(K), A)`, length `2 = 2¹`; `d = 0`: length 1 | true | none |
| `nonempty_equiv_hyperplaneCocycles` | `r = 0`; `d = r = 1` | `r = 0`: `Sp = ℤ`, constant cocycles; `d = r = 1`: cocycles `g(H₁) − g(H₀)` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | ClassicalAdicEtaleCohomology §1.3 | yes | yes | (c): `ν: X_proét → X_ét` comparison for locally noetherian `X` |
| §1.1 | ClassicalAdicEtaleCohomology §1.11 | yes, added by this pull request | yes | (i) `RΓ_cont = Rlim_m RΓ(X, F_m)`; (iii) inverts `ℓ` after the limit, globally; names §1.1 as consumer |
| §1.1 | AdicEtaleGeometry A1 | yes | yes | *proetale-quasicompactness-detection*; *proetale-coherence* |
| §1.1 | EnhancedDerivedSheaves E2 | yes | yes | derived limits and Milnor sequences |
| §5.1 | AdicSpacesPartIV §F1.7 | yes | yes | dagger spaces, Stein coverings |
| §5.1 | AdicSpacesPartIV §F1.8 | yes | yes | dagger–rigid comparison |
| §5.1 | AdicSpacesPartIV §F1.17 | yes, added by this pull request | yes | weak formal schemes over any complete DVR; `Spwf`; étale on every reduction `𝔛_m` |
| §5.1 | AdicSpacesPartIV §F1.18 | yes, added by this pull request | yes | glued dagger generic fibre; dagger tubes `]Z[^†` of locally closed `Z` |
| §5.1 | ClassicalAdicEtaleCohomology §4.6 | yes | only for `K/ℚ_p` finite | untouched entry; C02 |

- Earlier remarks at this head: C01 not repaired (lines 219, 630, 910, 963 and 974–982 unchanged); C02 not repaired (untouched text, line 558). The folder is identical to the previously reviewed head; the supplier folders ClassicalAdicEtaleCohomology, AdicSpacesPartIV, AdicEtaleGeometry and EnhancedDerivedSheaves are unchanged since then too.
- Source locators checked against the text: 8 (CDN-STEIN §3.1.1, §3.3.1, Corollary 3.46 with its proof, Remark 1.4, Proposition 1.11, Proposition 6.1, §1.3; CDN-CURVES Remarque 0.2(ii)).
- Supplier sections opened at this head: the 9 of the table.
- Dependency check: `depcheck: 27 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed; the one note (a bare `import Mathlib`) is form and not raised.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `declaration uses 'sorry'` warnings and nothing else; the file is unchanged since `main`, with no `set_option` and no sorry'd data.
- Record: the README has the same 8 layers at the merge base and at this head; no heading or declaration removed; the pull request changes nothing outside the roadmap folders it names.
- The pull request's text: its two sentences on this roadmap (§1.1 identifies its continuous ℓ-adic cohomology with ClassicalAdicEtaleCohomology §1.11; §5.1 cites AdicSpacesPartIV F1.17–F1.18) agree with the head; the bookkeeping sentence does not, for this roadmap (C01).

Downstream use (review of a change; the changed definition only): §5.1's Stein semistable weak formal scheme, as §§5.2–5.5 and 6.1 use it, 5 clauses: weak formal scheme → AdicSpacesPartIV §F1.17; étale chart → §F1.17; log structure of the special fibre → CrystallineCohomology §CR.6.5 (cited by §5.2); dagger generic fibre and tubes → §F1.18; Stein covering → §F1.7.

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; nothing shared in §1.1 or §5.1: continuous ℓ-adic cohomology is owned by ClassicalAdicEtaleCohomology §1.11 and weak formal schemes with their dagger generic fibres by AdicSpacesPartIV §§F1.17–F1.18, both cited; "Stein semistable" is defined in this roadmap only. One other open pull request touches this folder and the two heads merge cleanly.

Source independence: 5 passages compared with 2 sources (changed passages only, and §5.3), none sharing more than four consecutive words; largest share CDN-CURVES, 122 of 310 source-key citations; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 5–7 are the comparison theorems and the Drinfeld half-space and tower computations of Colmez–Dospinescu–Nizioł (CDN-STEIN 2018, CDN20 2017, CDN23 2022), the cohomological inputs for realizing the p-adic local Langlands correspondence for GL₂(ℚ_p) in the Drinfeld tower; rests on the README summary and CDN-STEIN Remark 1.4, read.

## Not verifiable

- Seeded sample targets §§0.4, 0.5, 2.1, 4.2, 4.3, 4.6, 4.9, 6.3, 7.2, 7.3, 7.4, 7.6, 7.7 and 7.8 lie outside the changed and affected text and were not checked in this review of the change; §5.3 was checked because it rests on §§1.1 and 5.1.

## Source issues

- none

## For the human reviewers

- none
