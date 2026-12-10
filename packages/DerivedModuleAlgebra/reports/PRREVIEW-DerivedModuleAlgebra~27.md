# Review of DerivedModuleAlgebra (pull request #5313 at 153219d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `8671a3a`. I checked the new §0.26 (homological edge morphisms and the five-term sequence of a first-quadrant chain double complex) and the consumer sentence added with it. Both are true, and §0.26 follows from §S.1 by the route it gives. Nothing in Mathlib, Tau Ceti or another roadmap already states the homological sequence, and it covers what CohomologyOfGroups uses. There are no findings. There are two small corrections, neither blocking: the description still says this pull request leaves DerivedModuleAlgebra alone, and the open pull request #5319 adds the same statement to this roadmap as §S.2. There is one format note. Nothing is left for a human to decide.

## C01 — The description says this pull request does not change DerivedModuleAlgebra, but this head adds §0.26 and closes the request it gives as still open

A reader of the description would expect CohomologyOfGroups' request for the homological low-degree sequence to stay open until #5319 merges. At this head it is closed. The "Declarations that are not closed" table still has a row for CohomologyOfGroups `homological-low-degree`, which reads "This pull request does not change DerivedModuleAlgebra. #5319 adds the requested statement there as §S.2 … CohomologyOfGroups can cite that section once #5319 has merged." In fact the head adds §0.26 to this README, and CohomologyOfGroups cites §0.26 in 6.3, 6.4, 6.7, its Layer 6 Dependencies, its ownership paragraph and its supplier contracts. Its request token is gone.

The repair has three parts:
- Delete that row.
- Add a row `| DerivedModuleAlgebra | §0.26 | CohomologyOfGroups |` to the "New units" table.
- Count this unit and the request it closes in the totals: the title's "Close 4", "6 new units in 4 supplier roadmaps", "4 gap declarations become ordinary citations" and "18 are not closed" all leave it out.

## C02 — The open pull request #5319 adds the same statement to this roadmap as §S.2, so merging both would state it twice

If both merge, DerivedModuleAlgebra would contain two sections with one theorem, and its consumers paragraph would contain two sentences about CohomologyOfGroups naming different sections. At #5319's head the README has "### S.2 Edge morphisms and the five-term sequence in homological indexing" (its line 1024), with the same hypotheses, the same two edge morphisms and the same exact sequence `H₂(Tot C) → E²_(2,0) → E²_(0,1) → H₁(Tot C) → E²_(1,0) → 0`. Its consumers paragraph (line 2924) says CohomologyOfGroups uses §S.2. CohomologyOfGroups' citations of §0.26 are in this pull request.

Whichever of the two merges second should drop its own section and consumer sentence, and point its citations at the other's id. One way is for #5319 to drop §S.2 and, if wanted, carry its two extra clauses into §0.26: the edge maps described on classes, and the image of the first edge map and the kernel of the second. The other is for this pull request to drop §0.26 and cite §S.2, which would make it depend on #5319. The choice is the author's. The description's merge-order note says the second to merge is rebased onto the first; it would help to say also that one of the two sections goes.

## N01 — The layer guide does not place §0.26, and its number points a reader to the wrong layer

The guide under "How to read the build" (line 63) gives §§0.I.1–0.3 and §S.1 to Layer 1, and §§0.4–0.25 to the cotangent layer. A reader who looks for §0.26 by its number therefore looks in Layer 2. The rule for additions allows one added line in that guide. A line such as "§0.26, in Layer 1, gives the homological edge morphisms and five-term sequence of §S.1" would place it.

## Verified sound

There were no previous findings to check: the last review accepted this roadmap with none.

Adversarial pass. §0.26 is the only statement the change adds; its rows below use the homological indexing of §S.1, README:915–925.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.26 filtration ends | `F_p Tot_n = ⊕_(i≤p) C_(i,n−i)` | `p = −1`: empty sum, so `F_(−1)H_n = 0`. `p = n`: `C_(i,n−i) = 0` for `i > n`, so `F_nH_n = H_n` | True | none |
| §0.26 edge `E²_(0,n) ↠ E^∞_(0,n)` | outgoing `d_r` from `(0,n)` | target `(−r, n+r−1)` is in a negative column, so `E^(r+1)_(0,n) = E^r/im`: a quotient. `E^∞_(0,n) = F_0/F_(−1) = F_0H_n` | True | none |
| §0.26 edge `H_n ↠ E^∞_(n,0) ↪ E²_(n,0)` | incoming `d_r` to `(n,0)` | source `(n+r, 1−r)` has a negative row for `r ≥ 2`, so `E^(r+1) = ker`: a subobject. `E^∞_(n,0) = F_n/F_(n−1) = H_n/F_(n−1)H_n` | True | none |
| §0.26 at `n = 0` | `C` arbitrary | Both edge maps are isomorphisms `E²_(0,0) ≅ H_0` because `F_(−1)H_0 = 0` | True | none |
| §0.26 route, total degrees 1 and 2 | `d_r` at `(1,0)`, `(2,0)`, `(0,1)` | From `(1,0)`: column `1−r < 0`, so `E^∞ = E²`. From `(2,0)` with `r ≥ 3`: column `< 0`, so `E^∞ = ker d²`. Into `(0,1)` from `(r, 2−r)`: only `r = 2`, so `E^∞ = coker d²` | True | none |
| §0.26 five-term, single column `C_(p,q) = 0` for `p > 0` | `E²_(0,q) = H_q(Tot)` | `H₂ → 0 → E²_(0,1) ≅ H₁ → 0 → 0` | Exact | none |
| §0.26 five-term, single row `C_(p,q) = 0` for `q > 0` | `E²_(p,0) = H_p(Tot)` | `H₂ ≅ E²_(2,0) → 0 → H₁ ≅ E²_(1,0) → 0` | Exact | none |
| §0.26 five-term, non-split `H₁` | over `ℤ`: `e` at `(0,1)`, `y` at `(0,2)`, `b` at `(1,0)`, `x` at `(1,1)`; `d_v y = 2e`, `d_v x = 2b`, `d_h x = −e` | `E²`: `ℤ/2` at `(0,1)` and `(1,0)`, `0` at `(2,0)`. `Tot_1/⟨2b−e, 2e⟩ = ℤ/4`, `H₂ = 0`. Sequence `0 → 0 → ℤ/2 → ℤ/4 → ℤ/2 → 0` | Exact; `H₁` not determined by `E²` | none |
| §0.26 Check (README:1202–1205) | §S.1's homological four generators: `a (2,0)`, `b (1,1)`, `c (1,0)`, `e (0,1)` | `Da = c`, `Db = c + e`, matrix `[[1,1],[0,1]]`, so `H_* = 0`. `E²`: `R` at `(2,0)` and `(0,1)`. `D(a−b) = −e`, so `d²[a] = [−e]` | True: `0 → R ≅ R → 0 → 0 → 0` | none |
| Check's negative control | zero middle map | Kernel `R` against image `0` at `E²_(2,0)` | Fails, as the Check says | none |
| Convention: direction of `d²` | homological bidegree `(−2, 1)` | `d²` runs from `(2,0)` to `(0,1)`, as computed in the Check; the cohomological `d₂` of §S.1 runs from `(0,1)` to `(2,0)` | Consistent with §S.1 | none |
| Consumer sentence (README:2780–2781) | CohomologyOfGroups at this head | Cites §S.1 (lines 44, 61, 132, 458, 466, 490) and §0.26 (lines 1385, 1405, 1540, 1649, 2221, 2705) | True | none |
| Use by CohomologyOfGroups 6.7 | `ℤ/2 ⊂ ℤ/4`, `M = ℤ` | `0 → 0 → ℤ/2 → ℤ/4 → ℤ/2 → 0`, the shape §0.26 gives with `H_q(N,ℤ)` as rows | Consistent | none |

Downstream use: the homological five-term sequence of CohomologyOfGroups 6.7, with 5 clauses:
- first-quadrant chain double complex → 6.3's `C_N(M)` with Mathlib `Rep.standardResolution`;
- `E²_(p,q) = H_p(Q, H_q(N,M))` → §S.1 homological form plus `columnFiltrationSpectralSequenceSecondPageXIso`;
- abutment `H_n(G,M)` → 6.3;
- edge maps and exactness → §0.26;
- naturality for 6.4 → §0.26 ("natural in `C`") and §S.1's naturality bullet (README:941).

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.26 | DerivedModuleAlgebra §S.1 | yes, README:879 | yes: homological filtration, `d_r` bidegree `(−r, r−1)`, `E^∞ ≅ F_p/F_(p−1)`, stabilisation, finite filtrations (README:915–925), naturality in both indexings (README:941) | internal citation; no other roadmap is cited |

Counts:
- **Source locators.** §0.26 cites none. Its derivation from §S.1 is written out in its route.
- **Library declarations opened (Tau Ceti):**
  - `TauCeti/Algebra/Homology/SpectralSequence/FirstQuadrant.lean` (`Convergence.fiveTerm_exact`, `toAbutmentOfFirstQuadrant`, `fromAbutmentOfFirstQuadrant`): cohomological only;
  - `TauCeti/Algebra/Homology/SpectralSequence/Bicomplex/Naturality.lean`: naturality of the column-filtration spectral sequence;
  - `TauCeti/Algebra/Homology/SpectralSequence/Bicomplex/SecondPage.lean`: page 3 at `(−k−2p, p)`.
- **Library declarations searched (Mathlib).** A grep of the Mathlib pin for edge maps and five-term sequences of spectral sequences finds none. Neither library has the homological sequence.
- **Cross-roadmap checks.**
  - SpectralSequencesAndConvergence §3.6 states only the cohomological first-quadrant edge morphisms and five-term sequence, with the standard assignment. That roadmap lists DerivedModuleAlgebra §S.1 among its suppliers, so a citation from here would make a cycle.
  - SpectralSequencesAndConvergencePartII §1.3(a′) is cohomological.
  - DGFloer has only a Check using `d²: E²_{2,0} → E²_{0,1}`.
  - #5319's §S.2 duplicates §0.26 (C02).
  - #5331 adds nothing on this subject.
  - The request this unit replaces (CohomologyOfGroups at the merge base, line 2703) asked for exactly the two edge morphisms and the five-term sequence.
- **Automatic checks.** The worker's checks all pass, including the targeted build. My gate run on this head passes every check except one, set aside below.
- **Dependency check:** `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line.
- **Elaboration and files.**
  - `lake env lean` on `Suggested.lean` exits 0, with 33 "declaration uses `sorry`" warnings and no other message.
  - `Suggested.lean`, `lake-manifest.json` and `lean-toolchain` are unchanged since `8671a3a`. The pins are Mathlib 9a422c5 and Tau Ceti f98bd9c.
  - No signature changed, so the `#check` comparison and the padding probe of the last round stand.
  - `git diff --stat` outside the nine folders of the pull request is empty.
  - None of the names the citation resolver could not find lies in the changed lines.
- **Seeded sample.** Of the seeded targets, only 0.26 falls in changed or affected text, and it is covered above.
  - 0.2, 0.2.2, 0.3, 0.4, 0.6, 0.7, 0.9, 0.10, 0.12, 0.14, 0.16, 1.2, 1.3 and 1.7 lie in untouched, unaffected text. Earlier rounds checked them; this round does not re-read them.
  - The README flags no locator as unverified.

Overlap check: I read the following, and only one object is shared:
- DerivedDeRhamCohomology, on main and at the open heads, and EnhancedDerivedSheaves, on main and at #3923: neither states a homological edge morphism or five-term sequence;
- SpectralSequencesAndConvergencePartII, on main and at this head, whose new §4.5 is the Künneth naturality and is disjoint from §0.26;
- SpectralSequencesAndConvergence, on main: its §3.6 has the cohomological case only, and it consumes §S.1.

The one shared object is with #5319's §S.2 in this same roadmap (C02).

Source independence: changed passages only. I compared 4 passages (the statement, route and Check of §0.26, and the consumer sentence) with 1 source, StacksHom §12.25, which has no five-term sequence; nothing is shared. NSW, which §S.1 cites for the cohomological sequence, is not readable in the cache. The passages cite no source. The largest share of locators is StacksMA, 45 of 196 bracketed citations. Contents were not compared, because no layer was added, removed or reordered.

Research link: §0.26 is the input to the homological Hochschild–Serre five-term sequence of CohomologyOfGroups 6.7 (Hochschild–Serre 1953; Löh 2019, as that README cites them), which feeds Hopf's formula in its 6.8. The roadmap's own purpose is derived de Rham, crystalline and perfectoid theory (BMS19, Bhatt12, Prisms in its sources). This rests on the READMEs.

## Not verifiable

- NSW (2.1.1), cited by §S.1 for the cohomological five-term sequence. The cached NSW text is only the book's landing page. The changed text does not cite NSW.
- IllusieCC is recorded as uncertified, which settles it; the change does not touch it.

Automatic checks set aside as false positives: my gate run without the pull request's own folder list flagged the edits to CohomologyOfGroups, RefinedTraceMethodsPartII and SymplecticReidemeisterTorsionModSquares as changes outside the folder. All three are consumer folders of this pull request, each with its own review.

## Source issues

- none

## For the human reviewers

- none
