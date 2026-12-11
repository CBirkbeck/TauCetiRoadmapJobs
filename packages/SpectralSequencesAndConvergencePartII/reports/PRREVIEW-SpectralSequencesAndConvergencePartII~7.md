# Review of SpectralSequencesAndConvergencePartII (pull request #5313 at 61a854f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 52 lines changed since `13f2ee2`, and of the pull request's title and description against this head. Accepted: no finding. The two small corrections of the previous review are repaired (the file path and index type of Tau Ceti's Künneth sequence; the new Check of 4.3 on Tau Ceti's Künneth spectral sequence), and every claim the new text makes about the pinned library was opened and holds. One small correction on a sentence of the new Check and two carried format notes remain, none blocking. The title and description agree with the head for this folder. Nothing is left for a human to decide.

## C01 — In the new Check of 4.3, "counted from the first page of that filtration" does not give the conclusion "page `3` is the `E₂`"

The Check of 4.3 on Tau Ceti's Künneth spectral sequence (line 1322) says "Its pages are counted from the first page of that filtration, so its page `3` is the `E₂` here". A reader who counts from the first page takes the first page to be page `1`, and then gets page `2` for `E₂`, the reading the Check's last sentence warns against. What makes the conclusion true is that the first page of the column filtration is numbered `2` at the pin (`HomologicalComplex₂.columnFiltrationSpectralSequenceFirstPageXIso` is stated on `page 2`, and the module docstring of `Kunneth/SpectralSequence.lean` says `E¹` is `page 2` and `E²` is `page 3`), the same shift as the Conventions' "the classical term `E_r^{p,q}` is page `r + 1`". The fix: "The first page of that filtration is numbered `2` (the classical `E_r` is page `r + 1`, as in the Conventions), so its page `3` is the `E₂` here".

## N01 — The *Needs:* line of 4.5 lists a declaration that only a Check uses

The *Needs:* line of 4.5 (lines 1415–1416) lists Tau Ceti `HomologicalComplex.homologyKunnethShortComplexMap`, which only the second Check uses; "(for the second Check)" would say so. The line also writes this roadmap's own sections with a section sign ("§§1.2, 2.6, 4.3"), where the other *Needs:* lines write them without.

## N02 — The *Used in* lists of three supplier-contract entries do not name 4.5

The supplier-contract entries for SpectralSequencesAndConvergence §§1.2–1.4 (line 2102), §3.3 (line 2134) and §3.4 (line 2141) each end by saying where the section is used; none names 4.5, which uses all three.

## Previous findings

- The previous review (of `13f2ee2`) had no finding (no R01). Its small corrections and format notes:
- C01 (file path and "ℕ-indexed") — repaired: the entry now reads "`Kunneth/Sequence/Basic.lean`" and "indexed by an additive cancellative commutative monoid `I` with tensor signs for `ComplexShape.down I` (for instance `ℕ`)"; the scope paragraph reads "indexed, for instance, by `ℕ`".
- C02 (Tau Ceti's Künneth spectral sequence unnamed in 4.3) — repaired: 4.3 has the Check "*Tau Ceti's Künneth spectral sequence.*" (lines 1318–1339) and *From Tau Ceti* an entry for its seven declarations (lines 2063–2078). One sentence of the Check is C01 above.
- N01, N02 — not repaired: the *Needs:* line of 4.5 and the three *Used in* lists are unchanged. Written again.

## Verified sound

Sections refer to `TauCetiRoadmap/SpectralSequencesAndConvergencePartII/README.md` at `61a854f`. The diff since `13f2ee2` changes no statement and no line of `Suggested.lean`; the rows are for 4.3, which the new Check tests, and for the two library descriptions the diff rewrites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.3 `E₂` against Tau Ceti page `3` (new Check) | `R = ℤ`, `K = ℤ[0]`, `L = ℤ/2[0]` | Page 3 at `(p, q)`: `Tor_p(ℤ, ℤ/2)` for `q = 0`: `ℤ/2` at `p = 0`, `0` for `p ≥ 1`; `0` for `q > 0`. 4.3: `E₂^{0,0} = ℤ ⊗ ℤ/2 = ℤ/2`. Agree. | holds | none |
| Same, page `2` as the wrong reading | same | Page 2 at column 0, degree 0: `H₀(K) ⊗ H₀(Q.X 0) = ℤ ⊗ P₀ = P₀`, `P₀ ↠ ℤ/2`, so nonzero and free; `≠ ℤ/2`. | Check true and discriminating | none |
| Index translation `E₂^{−p,−q}` | `K = L = ℤ/2[0]`, `(p, q) = (1, 0)` | Page 3 at `(−2, 1)`: `Tor₁(ℤ/2, ℤ/2) = ℤ/2`; 4.3's first Check: `E₂^{−1,0} = ℤ/2`. With `H^{−i} = H_i`: `⊕_{i′+j′=−q} Tor_p(H^{i′}, H^{j′}) = ⊕_{i+j=q} Tor_p(H_i, H_j)`. | holds | none |
| "the case of the third item above" | 4.3's items | Third item: `K` bounded above and flat, `Tot(K ⊗ L)` computes `K ⊗^L L`; the pin's `quasiIso_kunnethBicomplexAugmentation` assumes `[∀ p, Module.Flat R (K.X p)]`. | holds | none |
| Naturality sentences of the Check | pin, `Kunneth/Naturality.lean` | Left: `.hom 3` at `(−q − 2p, p)` equals map induced by `homologyMap f i` on `Tor p`; right, any `ψ` over `g`: by `homologyMap g j`; two lifts agree for `r ≥ 3`. | holds | none |
| Künneth sequence entry, index type | pin, `Kunneth/Sequence/Basic.lean` | Section variables: `[AddCancelCommMonoid I] [One I] [Small.{u} I] [(ComplexShape.down I).TensorSigns]`, `(m : I)`; projective cycles and quotients; none on `K`. Entry matches (it omits the size condition `Small.{u} I`). | holds | none |

The rows for the other statements stand as in the previous review, of `13f2ee2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | SpectralSequencesAndConvergence §5.3 | yes, on main | yes | "Convergence under cohomological boundedness"; *Needs:* line untouched by the diff |
| 4.3 | SpectralSequencesAndConvergence §1.3 | yes, on main | yes | "Stabilisation, regularity and degeneration" |
| 4.3 | SpectralSequencesAndConvergence §3.4 | yes, on main | yes | "Finite filtrations" |
| 4.3 | DerivedModuleAlgebra §0.2 | yes, on main | yes | "Derived tensor products on module derived categories" |
| 4.5 | SpectralSequencesAndConvergence §§1.3, 1.4, 3.3, 3.4 | yes, on main | yes | unchanged since the previous review; headings present at main `c59b852` |
| 4.5 | DerivedModuleAlgebra §0.2 | yes, on main | yes | as above |

- Library declarations opened at the pinned Tau Ceti: 9. `kunnethSpectralSequence`, `kunnethSpectralSequenceSecondPageXIso` (`Kunneth/SpectralSequence.lean`); `quasiIso_kunnethBicomplexAugmentation` (`Kunneth/CartanEilenberg.lean`); `kunnethSpectralSequenceMapLeft` (with `_id`, `_comp`), `kunnethSpectralSequenceMapRightOfLift_hom_eq`, `kunnethSpectralSequenceSecondPageXIso_hom_naturality`, `…_hom_naturality_rightOfLift` (`Kunneth/Naturality.lean`); `homologyKunnethShortComplex_shortExact`, `homologyKunnethShortComplexMap` (`Kunneth/Sequence/Basic.lean`). All in namespace `HomologicalComplex`, in the files the README names; `columnFiltrationSpectralSequence` opened in `SpectralSequence/Bicomplex/Basic.lean` for the page numbering.
- Source locators checked: 0. The changed passages cite no source; the seeded sample falls in none of them.
- Cross-roadmap citations resolved: 6 rows above, against main at `c59b852`. CohomologyOfGroups at this head still cites §4.3 and §4.5 (its lines 987–989, 1019, 1270).
- Automatic checks: all of the worker's checks passed; the one note (a bare `import Mathlib`) is no remark. Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: 11 `sorry` warnings and nothing else.
- Base README against head: no layer or item removed, retitled or renumbered; one heading added (4.5); 0 Lean declarations removed, added or restated.
- Pull request text against this head: title (5 gaps closed), "7 new units in 5 supplier roadmaps", "Citations in 3 consumer roadmaps", "README files (8)" with two docstrings of `RefinedTraceMethodsPartII/Suggested.lean` (the diff against main has 8 READMEs and that file), "24 requests, 17 not closed" (5 + 2 + 17 rows), the row "SpectralSequencesAndConvergencePartII | §4.5 | CohomologyOfGroups", and the paragraph on this folder's changes to existing text (path, index type, the Check of 4.3 and its *From Tau Ceti* entry, page `3` as `E₂`) all agree with the head. No change outside the pull request's own eight folders. No remark.
- Overlaps: no open pull request changes this roadmap, drops an id it cites, or adds §4.5 too.

Overlap check: read SpectralSequencesAndConvergence, CohomologyOfGroups and DerivedModuleAlgebra (on main; CohomologyOfGroups and DerivedModuleAlgebra also at this head); nothing shared. The new Check and entry describe Tau Ceti's Künneth spectral sequence as a library construction compared with 4.3, not as a second target.

Source independence: changed passages only; the 3 changed passages cite no source, so 0 passages were compared with 0 sources (the new Check and entry were read beside the module docstrings of the pinned Tau Ceti files they describe: own wording). Largest share as in the previous review: stacks-05QI, 17 of 87 source mentions in the layers. No layer was added, removed or reordered, so the contents were not compared again.

Research link: the roadmap builds the standard spectral sequences of Grothendieck (1957, §2.4) and Cartan–Eilenberg (1956) in the convergence language of SpectralSequencesAndConvergence. CohomologyOfGroups uses them for group hyperhomology, the extension spectral sequences and, through 4.5, the natural Künneth theorem of group homology (its §5.1). This rests on the README's Summary and *Downstream consumers*.

## Not verifiable

- weibel1994 and cartan-eilenberg1956, cited in 4.3, are settled as uncertified; no text was read. The changed passages cite neither.
- The seeded sample falls in no changed passage, so it was not re-read in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
