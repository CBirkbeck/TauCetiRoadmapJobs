# Review of DerivedModuleAlgebra (pull request #5313 at 75279ac)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `8671a3a`. I checked the new §0.26 (edge morphisms and five-term sequence of a first-quadrant chain double complex, in homological indexing) and the consumer sentence added with it: both are true, §0.26 follows from §S.1 by the route it gives, no library or other roadmap on `main` states it, and it covers what CohomologyOfGroups cites it for. There are no findings. There is one small correction (the open pull request #5319 adds the same statement to this roadmap as §S.2, and the description does not say which of the two sections stays) and one format note; neither blocks. Nothing is left for a human to decide.

## C01 — #5319 adds the same theorem to this roadmap as §S.2, and the description does not say which of the two sections stays

If both pull requests merge as they are, DerivedModuleAlgebra states one theorem in two sections, and its consumers paragraph says of CohomologyOfGroups both that it uses §0.26 and that it uses §S.2. At #5319's head the README has "### S.2 Edge morphisms and the five-term sequence in homological indexing" (its line 1025) with the same hypotheses, the same two edge morphisms and the same exact sequence `H₂(Tot C) → E²_(2,0) → E²_(0,1) → H₁(Tot C) → E²_(1,0) → 0`, and a consumer sentence naming §S.2 (its line 2925). A trial merge of the two heads conflicts in `TauCetiRoadmap/DerivedModuleAlgebra/README.md`. The description now records the overlap ("whichever of the two merges second gives that roadmap a second statement of them") but stops there.

Adding one sentence to that note would settle it: the pull request that merges second drops its own section and consumer sentence and points its citations at the other's id. If #5313 is second, CohomologyOfGroups cites §S.2 in place of §0.26; if #5319 is second, it drops §S.2 and may carry its two extra clauses (the edge maps on classes; the image of the first and the kernel of the second) into §0.26.

## N01 — The layer guide does not place §0.26, and its number suggests Layer 2

Under "How to read the build" (`TauCetiRoadmap/DerivedModuleAlgebra/README.md` line 63), Layer 1 is §§0.I.1–0.3 with §S.1, and §§0.4–0.25 are the cotangent layer, so a reader looking for §0.26 by its number looks after §0.25 in Layer 2. One added clause there would place it, for example "§0.26, in Layer 1, gives the homological edge morphisms and five-term sequence of §S.1".

## Verified sound

Previous review: it had no findings. Its small correction on the description (title, counts and table leaving out §0.26) is repaired: the title reads "Close 5", the "New units" table has the row `DerivedModuleAlgebra | §0.26 | CohomologyOfGroups`, and the counts agree with the tables (7 units = 2+2+1+1+1; 5 closed + 2 kept + 17 rows = 24). Its correction on #5319 is partly repaired (C01). Its format note stands (N01).

Adversarial pass. §0.26 is the only statement the change adds. Indexing as in §S.1's homological form: `F_p Tot_n = ⊕_(i≤p) C_(i,n−i)`, `d_r` of bidegree `(−r, r−1)`.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.26 filtration ends | `p = −1`, `p = n` | `F_(−1)Tot_n` is an empty sum, so `F_(−1)H_n = 0`; `C_(i,n−i) = 0` for `i > n`, so `F_n H_n = H_n` | true | none |
| §0.26 edge `E²_(0,n) ↠ E^∞_(0,n) ≅ F_0H_n ↪ H_n` | `d_r` at `(0,n)`, `r ≥ 2` | leaving: target column `−r < 0`, zero; so each page is a quotient of the last; `E^∞_(0,n) = F_0/F_(−1) = F_0H_n` | true | none |
| §0.26 edge `H_n ↠ E^∞_(n,0) ↪ E²_(n,0)` | `d_r` at `(n,0)`, `r ≥ 2` | entering: source `(n+r, 1−r)`, row `< 0`, zero; each page a subobject; `E^∞_(n,0) = F_n/F_(n−1)` | true | none |
| §0.26 at `n = 0` | any `C` | `F_(−1)H_0 = 0`, `F_0H_0 = H_0`: both edge maps are isomorphisms `E²_(0,0) ≅ H_0` | true | none |
| §0.26 route in degrees 1, 2 | `(1,0)`, `(2,0)`, `(0,1)` | from `(1,0)`: column `1−r < 0`; from `(2,0)`: column `2−r < 0` for `r ≥ 3`; into `(0,1)` from `(r, 2−r)`: only `r = 2` | `E^∞ = E²`, `ker d²`, `coker d²` as stated | none |
| §0.26 exactness, place by place | general | at `E²_(2,0)`: image `E^∞_(2,0) = ker d²`; at `E²_(0,1)`: kernel of `E² ↠ coker d²` is `im d²`; at `H₁`: kernel `F_0H₁` = image; onto `H₁/F_0H₁ = E²_(1,0)` | exact | none |
| §0.26, single column (`C_(p,q) = 0`, `p > 0`) | `E²_(0,q) = H_q(Tot)` | `H₂ → 0 → H₁ ≅ H₁ → 0 → 0` | exact | none |
| §0.26, single row (`q > 0` zero) | `E²_(p,0) = H_p(Tot)` | `H₂ ≅ E²_(2,0) → 0 → H₁ ≅ E²_(1,0) → 0` | exact | none |
| §0.26, non-split `H₁` over `ℤ` | `e (0,1)`, `y (0,2)`, `b (1,0)`, `x (1,1)`; `d_v y = 2e`, `d_v x = 2b`, `d_h x = −e` | `Dx = −e − 2b`, `Dy = 2e`: `H₁ = ℤ²/⟨2e, e+2b⟩ = ℤ/4`, `H₂ = 0`; `E²`: `ℤ/2` at `(0,1)`, `(1,0)`, `0` at `(2,0)`; `0 → 0 → ℤ/2 → ℤ/4 → ℤ/2 → 0` | exact | none |
| §0.26 Check (README lines 1202–1205) | §S.1's generators `a (2,0)`, `b (1,1)`, `c (1,0)`, `e (0,1)`; `d′a = c`, `d″b = c`, `d′b = e` | `Da = c`, `Db = c + e`, matrix `[[1,1],[0,1]]`, `H_* = 0`; vertical homology `R` at `(2,0)`, `(0,1)`; `D(a−b) = −e`, so `d²[a] = [−e]` | `0 → R ≅ R → 0 → 0 → 0`, exact | none |
| Check's negative control | zero middle map | at `E²_(2,0)`: kernel `R`, image of `H₂ = 0` is `0` | not exact for `R ≠ 0`, as the Check says | none |
| Direction of `d²` | homological against §S.1's cohomological | here `(2,0) → (0,1)`; in §S.1 `d₂ : E₂^{0,1} → E₂^{2,0}`; both agree with §S.1's Check on the same four generators | consistent | none |
| Consumer sentence (README lines 2780–2781) | CohomologyOfGroups at this head | cites §S.1 (lines 61, 132, 458, 466, 490, 2217) and §0.26 (lines 1385, 1405, 1540, 1649, 2221, 2705); no gap token for the low-degree sequence remains | true | none |

Downstream use: the homological five-term sequence as CohomologyOfGroups' supplier entry states it (its README lines 2705–2709), 4 clauses: first-quadrant chain double complex in an abelian category → §S.1 homological form; edge morphisms `H_n(Tot C) → E²_(n,0)` and `E²_(0,n) → H_n(Tot C)` → §0.26 first bullet; naturality in `C` → §0.26 ("both natural in `C`") and §S.1's naturality bullet; exact sequence with middle map `d²` → §0.26 second bullet.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.26 | DerivedModuleAlgebra §S.1 | yes (README line 879) | yes: increasing column filtration, `d_r : E^r_(p,q) → E^r_(p−r,q+r−1)`, `E^∞_(p,q) ≅ F_p/F_(p−1)`, finite filtrations, naturality in both indexings, the homological four-generator Check | a section of this roadmap; the change cites no other roadmap |

- Source locators: §0.26 cites none; its derivation from §S.1 is written out in its route and was recomputed above. No record line, no gap wording, no hidden text (no link, HTML or zero-width character in the added lines).
- Library declarations opened at the pin: Tau Ceti `TauCeti/Algebra/Homology/SpectralSequence/FirstQuadrant.lean` (`Convergence.fiveTerm_exact`, `toAbutmentOfFirstQuadrant`, `fromAbutmentOfFirstQuadrant`), stated for a cohomological spectral sequence with differentials `(r, 1−r)` and the cohomological bidegree assignment only. A search of the Mathlib and Tau Ceti pins for five-term sequences finds no homological form; the other hits are a triangle lemma and the Bloch-group and transgression files.
- Cross-roadmap checks: SpectralSequencesAndConvergence §3.6 (cohomological edge morphisms and five-term sequence; that roadmap consumes §S.1, so it cannot supply this one); InductionRestrictionPartII 0.1 (the five-term sequence of a central group extension, not of a double complex); #5319's §S.2 (C01); #5331's head adds nothing on this subject.
- Record: no heading, layer or declaration removed; `Suggested.lean` unchanged since `8671a3a`; the diff outside the eight folders of the pull request is empty. §0.26 stands after §0.3, the last unit of Layer 1, before its Examples.
- Automatic checks: the worker's all pass. My own run passes every check except the one set aside below.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedModuleAlgebra/Suggested.lean` exits 0 with 33 "declaration uses `sorry`" warnings and nothing else. No signature changed, so no `#check` comparison or one-tactic probe was due.
- Seeded sample: only 0.26 lies in changed or affected text. The other targets (0.2.1, 0.3, 0.4, 0.7–0.10, 0.12, 0.14, 0.15, 0.17, 1.3, 1.6, 1.9) are untouched and unaffected and were not re-read. The README flags no locator as unverified.

Overlap check: read DerivedDeRhamCohomology (main), EnhancedDerivedSheaves (main and #3923), SpectralSequencesAndConvergencePartII (main and this head; its new §4.5 is Künneth naturality); nothing shared with another roadmap. The one shared object is §S.2 of #5319, in this same roadmap (C01).

Source independence: changed passages only; 4 passages (statement, route and Check of §0.26, the consumer sentence) compared with 1 source, StacksHom §12.25, which has no edge morphisms or five-term sequence; none shared. Largest share StacksMA, 45 of 196 locators; contents not compared, since no layer is added, removed or reordered.

Research link: §0.26 supplies the low-degree sequence of the homological Lyndon–Hochschild–Serre spectral sequence in CohomologyOfGroups 6.3–6.7 (Hochschild–Serre 1953, as that README cites it); the roadmap as a whole serves derived de Rham, prismatic and perfectoid theory (Bhatt 2012; Bhatt–Morrow–Scholze 2019; Bhatt–Scholze 2019). Rests on the READMEs.

## Not verifiable

- NSW (2.1.1), which §S.1 cites for the cohomological five-term sequence: the cached text is 41 lines of a landing page, not the book. The changed text does not cite it.

Automatic checks set aside as false positives: my run of the checks without the list of this pull request's own folders reported the edits to CohomologyOfGroups, RefinedTraceMethodsPartII, SpectralSequencesAndConvergencePartII and SymplecticReidemeisterTorsionModSquares as changes outside the folder; all four are folders of this pull request with reviews of their own.

## Source issues

- none

## For the human reviewers

- none
