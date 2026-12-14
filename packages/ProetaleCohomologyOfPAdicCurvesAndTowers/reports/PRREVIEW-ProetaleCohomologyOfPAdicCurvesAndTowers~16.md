# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `c50442c`. I checked the two changed passages: §1.1 now identifies its rational étale cohomology with the continuous ℓ-adic cohomology of ClassicalAdicEtaleCohomology §1.11, and §5.1 now takes weak formal schemes and their dagger generic fibres from AdicSpacesPartIV §§F1.17–F1.18. I also checked the nine supplier citations of their *Needs:* lines, the locators those passages give, the dependency check and the elaboration of `Suggested.lean`. There is no finding: the identification in §1.1 is exact, and the new supplier sections state what §5.1 uses at Layer 5's generality. The review is accepted with two small corrections, none blocking (one is about untouched text, for a separate pull request), and no format notes. Nothing is left for a human to decide.

## C01 — The Layer 1 and Layer 5 Dependencies and the supplier contracts do not list the three sections that §§1.1 and 5.1 now need

A reader who looks at a layer's Dependencies or at `## Exact supplier contracts` to see what this roadmap takes from ClassicalAdicEtaleCohomology and AdicSpacesPartIV does not find the new needs. The *Needs:* lines of §1.1 (line 154) and §5.1 (line 566) now cite ClassicalAdicEtaleCohomology §1.11 and AdicSpacesPartIV §§F1.17 and F1.18. But Layer 1's Dependencies (line 219) still cite only "ClassicalAdicEtaleCohomology §1.3", and Layer 5's Dependencies (line 630) cite only "AdicSpacesPartIV §§F1.5–F1.9". The same gaps are in the AdicSpacesPartIV contract (line 963, "§§F1.5–F1.9 and F1.11"), the ClassicalAdicEtaleCohomology contract (lines 974–982) and the Scope entry for ClassicalAdicEtaleCohomology (line 910). The pull request's description says that Dependencies and supplier contracts name the new sections, but for this roadmap they do not.

The fix: add §1.11 to Layer 1's Dependencies, to the ClassicalAdicEtaleCohomology contract (for example "§1.11: continuous ℓ-adic cohomology `RΓ_cont(X, ℤ_ℓ(r))` and its rationalization, used for `RΓ_ét(X, ℚ_ℓ(r))` in §1.1") and to its Scope entry. Add §§F1.17–F1.18 to Layer 5's Dependencies and to the AdicSpacesPartIV contract ("weak formal schemes, their dagger generic fibres and tubes, used in §5.1").

## C02 — Untouched text: README §5.1, second bullet (line 558) — ClassicalAdicEtaleCohomology §4.6 defines semistable formal schemes only over finite extensions of ℚ_p

This bullet says that every Stein semistable weak formal scheme becomes semistable in the sense of ClassicalAdicEtaleCohomology §4.6 after completion. Layer 5's `K` is any complete discretely valued field of characteristic 0 with perfect residue field (line 549). But §4.6 opens with "Let `K` be a finite extension of `ℚ_p`" and records "This uses `K/ℚ_p` finite". So for `K = W(𝔽̄_p)[1/p]`, for instance, the bullet points to a definition that does not apply. The same citation of §4.6 carries the nearby cycles in §5.3. This text predates the change and the change does not affect it.

The fix, in a separate pull request: limit the bullet to `K` finite over `ℚ_p`, or have the supplier state its chart definition for every complete discretely valued `K`. The latter costs nothing mathematically, because §4.6's charts make sense over any complete discrete valuation ring.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1: `(Rlim_n RΓ_ét(X, ℤ/ℓⁿ(r)))[1/ℓ]` is `RΓ_cont(X, ℤ_ℓ(r)) ⊗ᴸ ℚ_ℓ` of §1.11 | `X = Spa(C, O_C)`, `r = 0` | left: `H⁰ = (lim ℤ/ℓⁿ)[1/ℓ] = ℚ_ℓ`, higher 0; §1.11: `H⁰_cont = ℤ_ℓ`, `⊗ ℚ_ℓ = ℚ_ℓ`; `ℚ_ℓ` flat, so `⊗ᴸ = [1/ℓ]` | agree | none |
| same, not quasi-compact | `X = ⊔_{n∈ℕ} Spa(C, O_C)` | étale side: bounded-denominator sequences, without `(ℓ^{−n})_n`; pro-étale `H⁰ = ∏ ℚ_ℓ`, with it (§1.11 Check) | differ, which (a)'s qcqs hypothesis allows | none |
| §1.11's hypotheses cover §1.1's `X` | locally noetherian `X/ℚ_p`; `ℓ = p`, `ℓ ≠ p`; `r ≠ 0` | `ℓ ∈ ℚ_p^×`, so `ℓ` is a unit of `O_X(X)`; strongly noetherian `A` ⇒ `A⟨T⟩` noetherian ⇒ sheafy: locally strongly sheafy | covered | none |
| §1.1 Check 3 under the new definition | closed disc `D` over `C`, `ℓ ≠ p`, degree 1 | `H¹(D, μ_{ℓⁿ}) = O(D)^*/ℓⁿ ⊕ Pic[ℓⁿ] = 0`: units `C^*·(1 + small)`, ℓ-divisible; `Pic = 0`; both sides 0 | true | none |
| §1.1(a) route | qcqs `X`, `ℓ = p` | CDN-STEIN Cor. 3.46 proof, p. 29: torsion comparison, `RΓ`–holim commutation, coherent `X_proét` commutes with colimits | supports the route | none |
| §1.1 Check 2 | open disc, `C` not spherically complete | CDN-STEIN Remark 1.4, p. 3: étale → pro-étale map need not be injective for the open unit ball there | matches | none |
| §1.1 degree-one remark | affinoid curve | CDN-CURVES Remarque 0.2(ii), p. 4: `H¹_proét = H¹_ét` with `ℚ_ℓ(1)`, all `ℓ`, affinoid quasi-compact | matches | none |
| §5.1 definition (seeded sample) | CDN-STEIN §3.1.1, pp. 13–14 | source: Zariski-local étale maps to `Spwf(O_K[X]^†/(X₁⋯X_r − ϖ))`, log structure, `Y_s ⊂ U_s ⊂ Y_{s+1}`, tubes a Stein covering | matches | none |
| §5.1 degenerate chart | `n = r = 1` | chart is `Spwf(O_K)`: special fibre `Spec k`, `Y₀ = U₀ = Y`, tube `Sp(K)` (F1.18 Check); Stein semistable, one-point generic fibre | consistent with third Check | none |
| §5.1 local node chart | `n = r = 2` | special fibre: two axes `𝔸¹_k`, not proper; F1.18: dagger annulus `{|ϖ| ≤ |X| ≤ 1}` | a chart, not a model; consistent | none |
| §5.1 `𝔸¹` chain Check against F1.17 | node `X₁ = ϖ^{m+1}T`, `X₂ = ϖ^{−m}T^{−1}` | `X₁X₂ = ϖ`; on `|ϖ|^{−m} ≤ |T| ≤ |ϖ|^{−m−1}` both `≤ 1`; F1.17 is local, so non-quasi-compact is allowed | true | none |
| §5.1 naive-disc non-example | `S_m = ϖ^m T` | `S_{m+1} = ϖS_m ↦ 0` mod `ϖ`: constant map `𝔸¹_k → 𝔸¹_k`, not an open immersion | true | none |
| §5.1 base-change bullet | `K′/K` unramified vs `e = 2` | unramified: `ϖ` still a uniformizer; `e = 2`: `X₁X₂ = ϖ′²u`, an `A₁` singularity, not semistable | restriction needed and stated | none |
| §5.1 generality | Layer 5 `K`: discretely valued, char 0, perfect residue field | F1.17–F1.18: any complete DVR; CDN-STEIN: mixed characteristic; ClassicalAdicEtaleCohomology §4.6: `K/ℚ_p` finite only | untouched bullet over-reaches | C02 |
| `generalizedSteinberg_isIrreducible` | `d = 0`; `d = 1`, both `J` | `d = 0`: `Sp_∅ = A`; `d = 1`: `Sp_{s} = A`, `Sp_∅ = LC(ℙ¹(K), A)/A`; char `ℓ ≠ p` excluded by hypothesis | true | none |
| `nonempty_equiv_generalizedSteinberg_iff` | `d = 1`, `∅` vs `{s}` | dimensions infinite vs 1, so not isomorphic; `J = J′` gives the identity | iff holds in both directions | none |
| `exists_compositionSeries_generalizedSteinberg_multiplicity_eq_one` | `d = 0, 1` | `d = 1`: `0 ⊂ A ⊂ LC(ℙ¹(K), A)`, length `2 = 2¹`, each factor once; `d = 0`: length `1` | true | none |
| `nonempty_equiv_hyperplaneCocycles` | `r = 0`; `d = r = 1` | `r = 0`: `J` all, `Sp = ℤ`, cocycles constant; `d = r = 1`: `J = ∅`, cocycles `g(H₁) − g(H₀)` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | ClassicalAdicEtaleCohomology §1.3 | yes, main and head | yes | `Hⁿ(X_ét, F′) = Hⁿ(X_proét, ν^*F′)` for locally noetherian `X`; `Ẑ_p` and lisse towers |
| §1.1 | ClassicalAdicEtaleCohomology §1.11 | yes, added by this pull request | yes | `RΓ_cont = Rlim_m RΓ(X, ℤ/ℓᵐ(i))`; (iii) inverts `ℓ` globally; hypotheses hold over `ℚ_p` |
| §1.1 | AdicEtaleGeometry A1 | yes | yes | *proetale-quasicompactness-detection* (vii): `X_proét` coherent iff `|X|` is |
| §1.1 | EnhancedDerivedSheaves E2 | yes, Layer E2 | yes | derived limits, Milnor sequence |
| §5.1 | AdicSpacesPartIV §F1.7 | yes | yes | dagger spaces, Stein spaces, Stein coverings `U_i ⊂† U_{i+1}` |
| §5.1 | AdicSpacesPartIV §F1.8 | yes | yes | partially proper dagger and rigid spaces, Stein ones included |
| §5.1 | AdicSpacesPartIV §F1.17 | yes, added by this pull request | yes | weak formal schemes over any complete DVR, locally of finite type; `Spwf`; étale on every `𝔛_m` |
| §5.1 | AdicSpacesPartIV §F1.18 | yes, added by this pull request | yes | glued dagger generic fibre; dagger tubes `]Z[^†` of locally closed `Z` |
| §5.1 | ClassicalAdicEtaleCohomology §4.6 | yes | only for `K/ℚ_p` finite | untouched entry; C02 |

- Source locators checked against the text: 4 (CDN-STEIN §3.1.1, Corollary 3.46 with its proof, Remark 1.4; CDN-CURVES Remarque 0.2(ii)), plus CDN-STEIN's mixed-characteristic standing hypothesis (§1).
- Supplier sections opened at this head: the 9 of the table, plus AdicEtaleGeometry *strongly-sheafy-huber-pair*, CrystallineCohomology §CR.6.5 and CstConjectureForDaggerVarieties 3.6.
- Library: the pinned Tau Ceti has dagger algebras (`TauCeti/RingTheory/Dagger/…`) but no weak formal scheme and no dagger space, so the module docstring's list of missing carriers for §5.5 stays accurate.
- Dependency check: `depcheck: 26 roadmaps, 133 edges, 0 problem(s)`. ClassicalAdicEtaleCohomology §1.11 names this roadmap only as a consumer in prose, not as a need.
- Automatic checks: every check passed. The one note, about the bare `import Mathlib`, concerns form and is not raised.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `declaration uses 'sorry'` warnings and nothing else. The file is unchanged since `main`, with no `set_option` and no sorry'd data; the elaborated signatures carry `CharZero A ∨ CharP A p` and `r ≤ d` as the README states.
- Record: at the merge base and at this head the README has the same 8 layers, none removed, retitled or added, and no heading or declaration is removed. `main`'s README equals the merge base's, and there is no change outside the roadmap folders the pull request names.
- Ownership against the 28 open pull requests given: "Stein semistable" is defined only here; LocallyAnalyticDistributions §0.CR.6.6 (cited) treats semistable Stein curves.

Downstream use (review of a change; for the changed definition only): §5.1's Stein semistable weak formal scheme, as §§5.2–5.5 and 6.1 use it, has 5 clauses. Weak formal scheme → AdicSpacesPartIV §F1.17. Étale chart → §F1.17. Log structure of the special fibre → CrystallineCohomology §CR.6.5 (cited by §5.2, not by §5.1; untouched). Dagger generic fibre and tubes → §F1.18. Stein covering → §F1.7.

Overlap check: read PadicLocalLanglandsForGL2QpPartII (main, #4856, #5417), CstConjectureForDaggerVarieties (main, #5417) and PadicHodgeTheory (main, #4856, #3027). None of them owns anything in §1.1 or §5.1: continuous ℓ-adic cohomology belongs to ClassicalAdicEtaleCohomology §1.11, and weak formal schemes and dagger generic fibres to AdicSpacesPartIV §§F1.17–F1.18, both cited. CstConjectureForDaggerVarieties 3.6 uses the same AdicSpacesPartIV sections and defines no Stein semistable class. #5417 also touches this folder, and the two heads merge cleanly.

Source independence: 4 passages compared with 2 sources (changed passages only), none sharing more than four consecutive words with the source. Largest share: CDN-CURVES, 122 of 310 source-key citations. Contents not compared, because no layer is added, removed or reordered.

Research link: Layers 5–7 are the comparison theorems and Drinfeld half-space and tower computations of Colmez–Dospinescu–Nizioł (CDN-STEIN 2018, CDN23 2022), the cohomological inputs for realizing the p-adic local Langlands correspondence for GL₂(ℚ_p) in the cohomology of the Drinfeld tower. Rests on the README summary and on CDN-STEIN Remark 1.4, which I read.

## Not verifiable

- The seeded sample targets other than §5.1 (§§2.1, 2.3, 2.4, 3.1, 3.3, 3.4, 3.5, 4.1, 4.3, 4.9, 5.3, 6.7, 7.2, 7.3) are outside the changed and affected text, so they were not checked in this review of the change.

Automatic checks set aside as false positives: the signature listing read the docstring words "instance `Nontrivial Kˣ`" on line 71 of `Suggested.lean` as an instance declaration and then failed to `#check` it. The file declares no instance, and the four theorems take `Nontrivial Kˣ` as an instance argument.

## Source issues

- none

## For the human reviewers

- none
