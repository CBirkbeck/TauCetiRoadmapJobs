# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 146eab3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `70e094a`, and of the pull request's title and description against this head. The change adds source locators to §§2.17 and 2.18, qualifies the locator of §12.23, and corrects two paragraphs of Scope and ownership; I read each added locator in its source and resolved the supplier citations of the changed paragraphs, and all are right. No finding. There are three small corrections (one about the description, two carried from the previous review about untouched text) and one format note, none blocking; one licence question is left for the human reviewers.

## C01 — The description says the suppliers' old text gains only added entries, but this roadmap's Scope and ownership has a sentence rewritten

The description says of the supplier roadmaps: "The other changes to suppliers are entries added to their own lists (what a layer depends on, which roadmaps use it, what the roadmap owns)". In this folder one old sentence is changed, not extended: on `main` the Scope and ownership paragraph says AdelicAlgebraicGroups AA.2 owns "adelic and Tamagawa measures, quotient integration and continuous central-character extension"; at this head (line 5619) it says AA.2 owns the measures and quotient integration, and that LocallyCompactAbelianGroups §1.4 owns the extension of continuous characters from closed subgroups. The new sentence is the correct one (AdelicAlgebraicGroups states no extension theorem; LocallyCompactAbelianGroups §1.4 does). A clause in the description would cover it, for example: "in EndoscopicTransferAndUnitaryTraceComparison, the Scope and ownership paragraph on Hecke characters now names LocallyCompactAbelianGroups §1.4, not AdelicAlgebraicGroups, as the owner of character extension".

## C02 — Untouched text: §6.3 and the AdelicAlgebraicGroups contract still take character extension from AdelicAlgebraicGroups, against the corrected scope paragraph

The scope paragraph now names LocallyCompactAbelianGroups §1.4 as the owner of character extension, but the route of §6.3 (line 2167) still says "Take the extension and its restriction identity from AdelicAlgebraicGroups §2.4", a section on gauge forms and Tamagawa normalization, and the supplier contract for AdelicAlgebraicGroups §§2.1–2.4 (line 5677) still lists "central-character extension". No section of AdelicAlgebraicGroups extends characters from a closed subgroup (§2.1 treats characters, logarithms and the split centre; §2.4 gauge forms). Pointing §6.3 and its Needs line at LocallyCompactAbelianGroups §1.4, and dropping the two words from the contract, would make the three places agree. Raised in the previous review; it may go in a separate pull request.

## C03 — Untouched text: §7.10a and a supplier contract name `TauCeti.EtaleDuality.CohCorr`, which exists nowhere

§7.10a (line 3034) and the supplier contract at line 5702 present `TauCeti.EtaleDuality.CohCorr` and `CohCorr.rgammac` as the API of EtaleDualityAndPerverseSheaves §6.2. Neither name occurs in the pinned Tau Ceti or Mathlib, so a reader who looks them up finds nothing. Cite §6.2 by section, or by the declarations it does name. Raised in the previous review; for a separate pull request.

## N01 — Some dependencies of the new units are missing from the dependency lists

The Needs line of §6.30 (line 2750) does not list §1.8, whose CM field `F = F⁺F₀` part `(c)` uses. Layer 2's Dependencies do not name ReductiveGroupsPartII §RG2.4.4, which §2.21 needs, and Layer 6's do not name LocallyCompactAbelianGroups §1.4, which §6.30 needs.

## Previous findings

- none: the previous report (of `70e094a`) had no finding. Its small corrections: C01 (locators for §§2.17, 2.18) applied; C02 (the source of §12.23 divides by `p^ℤ`) applied; C03 and C04 (the two scope paragraphs) applied; C05 and C06 not applied, written again as C02 and C03; N01 not applied, written again.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §12.23 locator: source's quotient by `p^ℤ` equals `M_LT,m/ϖ_E^ℤ` iff `ϖ_E = p` | `E` unramified; `E = ℚ_p(√p)`, `p = ϖ_E²` | height shift of `p`: `v_E(Nrd p) = 2e`; `e=1`: 2 classes, same quotient; `e=2`: 4 classes against 2 | new sentence true |
| §2.18 locator: kernel, not all of `H¹(F, N)` | `G = T` the norm-one torus of a quadratic `L/F` | `N = T`, `H¹(F,T) = F^×/N L^×` of order 2; kernel of `H¹(T) → H¹(T)` trivial: 1 class, as the Check says; the source's count would be 2 | README right; cited for finiteness only, as stated |
| §2.17 locator: elliptic case, `p`-adic | `GL₂(F)`, `T = L^×` elliptic, `Ω = K` | `t` conjugate into `K` ⇒ integral with unit norm ⇒ `t ∈ 𝒪_L^×`, compact, while `T(F) = L^×` is not compact | statement nontrivial for elliptic `T`; source states exactly this case |
| Scope: character extension from closed subgroups (LocallyCompactAbelianGroups §1.4), as used in §6.30 | `HU ⊂ C_K` | `H` closed, `U` compact ⇒ `HU` closed; §1.4 assumes `H` closed and gives surjective restriction `Ĝ → Ĥ` | hypothesis covered |
| Scope: additional targets listed | §§2.17, 2.19, 2.20, 2.21 | titles at the head: relatively compact support on a torus; inversion; invariant quotient; cuspidal classes and descent | list agrees with the sections |

The rows for the untouched statements stand as in the previous review, of `70e094a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (Hecke characters) | LocallyCompactAbelianGroups §1.4 | yes, on main | yes | every continuous character of a closed subgroup extends |
| Scope and ownership (Hecke characters) | AdelicAlgebraicGroups Layer 2 (AA.2) | yes | yes | §§2.2–2.4: quotient integration, Tamagawa measures; no character extension, as the paragraph now says |
| Scope and ownership (orbital integrals) | AutomorphicSpectralTheory §§6.9, 6.18–6.19 | yes | yes | invariant orbital integrals; pseudo-coefficients; Euler–Poincaré functions |

- Source locators read in the text: 3. Hansen 2026 §2.3, printed p. 10 (lines 483–487): elliptic tori, `E/ℚ_p` finite, asserted without proof. Hansen–Kaletha–Weinstein arXiv v4, proof of Lemma 3.1.1, printed p. 16 (lines 589–593). Colmez–Dospinescu–Nizioł 2023 §4.3.3, printed p. 48 (lines 2020–2023): quotient by `p^ℤ`, tower over a finite `F/ℚ_p` (§3.1, line 1387).
- Seeded sample: §§2.17 and 2.18 fall in the changed passages and were checked as above.
- Supplier citations resolved: 3 (table above). The three added locators were already given by consumers of these units (ExcursionOperatorsAndSpectralActionPartII for the first two, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower for the third), as the description's note on sources requires.
- Base against head: 205 insertions, 2 deletions; the two deletions are the two scope sentences rewritten (C01); no layer, section or item removed or retitled; 8 headings added. Nothing changes outside the pull request's 37 roadmap folders.
- Dependency check: `depcheck: 34 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged, declares nothing (its docstring says why no headline is statable) and elaborates with no error or warning; there is no declaration for `#check` or the one-tactic probe.
- Pull request text: title and description read against the head. For this folder they name the eight new sections, the new supplier LocallyCompactAbelianGroups and Kazhdan's theorem as a cited target in §2.20; the one sentence the head contradicts is in C01.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, AutomorphicGaloisRepresentationsPartII; nothing shared. AutomorphicSpectralTheory §6.9 owns `O_γ`, which §§2.17–2.21 consume. Several open revisions also add a §2.17 to this roadmap: the second to merge renumbers its addition and its citations.

Source independence: 3 passages compared with 3 sources (changed passages only): the parentheticals of §§2.17, 2.18 and 12.23 against Hansen 2026 §2.3, Hansen–Kaletha–Weinstein Lemma 3.1.1 and Colmez–Dospinescu–Nizioł §4.3.3; none shared beyond standard terms. Largest share in the changed text: one locator each. Contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the new §§2.17–2.21 are harmonic-analysis inputs of Hansen (2026). Rests on the README summary and references.

## Not verifiable

- The seeded-sample targets other than §§2.17 and 2.18 (§§2.5, 2.6, 4.5, 4.10a, 6.4, 7.4, 8.7, 8.9, 8.20, 10.28, 12.15, 12.21, 13.6) are untouched since the head the previous review read and were not re-verified in a review of the change.
- The description is longer than the part quoted to this review; what follows the cut (after the note on AbelianSurfacesModularity begins) was not checked.
- Textual conflicts of this README with the other open pull requests that edit it were not recomputed.

## Source issues

- **Error** in Hansen–Kaletha–Weinstein, On the Kottwitz conjecture for local shtuka spaces (arXiv v4) at proof of Lemma 3.1.1, p. 16: the source says a rational conjugating element exists and all of `H¹(F, N(T,G))` classifies rational maximal tori up to conjugacy; it should be a geometric conjugating element and the kernel of `H¹(F, N(T,G)) → H¹(F, G)`; affects nothing.

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
