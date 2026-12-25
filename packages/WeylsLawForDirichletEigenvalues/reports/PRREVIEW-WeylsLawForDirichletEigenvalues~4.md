# Review of WeylsLawForDirichletEigenvalues (pull request #3529 at 54cea95)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change since the last review adds credits to two public formalizations and the `core` key, and changes no statement; every sentence it adds about PaperLib was read against that repository at the commit the description names, and all but one hold. The exception is the claim that Pólya's inequality for boxes was not found in Lean: PaperLib proves its Dirichlet half. There are three small corrections (that one, and two carried from the last review) and two format notes, none blocking. Four points are left to the human reviewers.

## C01 — PaperLib proves the Dirichlet half of Pólya's inequality for boxes (2.4), which the README and the description say was not found in Lean

A reader of the Summary ("Pólya's inequalities (2.4, 3.3) and the Neumann spectrum of boxes (2.2) were not found in Lean", lines 30–33) and of the Scope ("Not found there or elsewhere: Pólya's inequalities for boxes (2.4) …", line 647) takes all of 2.4 to be new, and 2.4 is the one section among 1.3–3.2 without a "Prior work" line. In google-deepmind/formal-papers at commit 6fbdced1, `PaperLib/Analysis/Spectral/DirichletMaxMin/Counting.lean` has `dirichletCountingLe_openBox_le_weyl`: for `d ≥ 1`, `aᵢ < bᵢ` and `λ ≥ 0`, `N(openBox a b, λ) ≤ ω_d |Q| / (2π)^d · λ^(d/2)`, for its own eigenvalues. That is the left inequality of 2.4 (on the unit square at `λ = 10π²` both give `6 ≤ 5π/2`). The same file has `dirichletCountingLe_openBox_eq_ncard`, which is 2.1 in the README's own form (the count of `m` with every `mᵢ ≥ 1` and `Σ (mᵢπ/Lᵢ)² ≤ λ`), a closer match than the enumeration the README cites. With the transfer theorem the README already lists, the box case gives Pólya's inequality for every set of which finitely many congruent copies tile a box; 3.3 for tiles of `ℝ^d` is still not there.

On the Neumann side, the sibling directory `PaperLib/Analysis/Spectral/NeumannSpectrum/` (where `neumannEigenvalue` and `neumannCountingLe` are defined, not in `DirichletMaxMin/` as the Scope's sentence suggests) has the Neumann eigenvalues of an interval (`neumannEigenvalue_intervalOpen` in `IntervalRectangle.lean`), the strict Neumann count of a product of two sets as the count of pairs with `μ_i(Ω₁) + μ_j(Ω₂) < λ` (`neumannCounting_prodOpen` in `Product.lean`), and the first three Neumann eigenvalues of a rectangle. So 2.2 is partly there for `d ≤ 2`; the cosine basis and the count in every dimension, and the right inequality of 2.4, were not found in the 27 files of the two directories.

The smallest change: in the Summary and in "Not found there or elsewhere", say "the Neumann half of 2.4" and "the Neumann spectrum of boxes in every dimension"; add a bullet for `dirichletCountingLe_openBox_le_weyl` (and, if wished, the product count) to the Scope list and a "Prior work" line to 2.4. The description's sentence "Not found there or elsewhere: Pólya's inequalities for boxes (2.4) …" needs the same change.

## C02 — The route of 1.3 re-derives the invariance of `H¹_Γ` under rigid motions and dilations, which the pinned Tau Ceti states

Carried from the last review; the passage is unchanged (lines 154–156 and 162–164). An implementer following the route would prove again, by hand ("A generator `φ` … goes to `φ ∘ g` … by continuity … and `g⁻¹` gives the inverse map", and "Generators and the inverse map `x ↦ x/t` are handled as for rigid motions"), two statements the pin has: `TauCeti.W1p.compAffineIsometryEquivL_mem_w1pVanishingOnSubmodule_iff` (`Analysis/Sobolev/W1p/BoundaryPart/ChangeOfVariables.lean`), and for dilations `TauCeti.W1p.compSMulL` with `W1p.value_compSMulL_ae`, `W1p.gradient_compSMulL_ae` and `W1p.compSMulL_mem_w1pVanishingOnSubmodule_iff` (`Analysis/Sobolev/W1p/Dilation.lean`), for `c ≠ 0` and `U = (c • ·)⁻¹(V)`, without the bounds `‖DΦ‖ ≤ L`, `c ≤ |det DΦ|` of `W1p.compL`.

Naming these in the route, in the `*Needs:*` line of 1.3 and in "From Tau Ceti" is enough; the statement of 1.3 is not in the library and stays as it is.

## C03 — The closing paragraph of 2.3 lists what the route uses of each piece and omits boundedness

Carried from the last review; the passage is unchanged (line 341). The paragraph says the route "uses of each `Q_i` only that it is open, that restrictions land in `H¹_∅(Q_i)`, and that `H¹_∅(Q_i)` carries a complete family". The route also uses that each `Q_i` is bounded: it gets "`Ω` is bounded" from `Ω ⊆ closure(⋃ Q_i)`, and everything after that is applied to a bounded `Ω`. Add "bounded" to the list.

## N01 — The units of Layer 1 are numbered 1.3 and 1.4, with no 1.1 or 1.2

Carried. Since the roadmap is not yet on main the numbers are free to start at 1.1; or one clause in the layer's opening sentence could say that the numbering begins at 1.3. Either is the author's choice.

## N02 — The locator for Pólya's theorem in 3.3 would be more exact as "Laugesen, pp. 66–67"

Carried (line 537). Page 66 has the conjecture and the sentence that Pólya proved the Dirichlet part for tiling domains; what a tiling domain is, is on p. 67.

## Previous findings

The last review, of `f28dbaa`, had no finding. Its small corrections and format notes:

- C01 (route of 1.3 re-derives library steps) — not repaired: "Generators and the inverse map `x ↦ x/t` are handled as for rigid motions"; C02 above.
- C02 (2.3's closing paragraph omits boundedness) — not repaired: "The route uses of each `Q_i` only that it is open, …"; C03 above.
- N01 (Layer 1 starts at 1.3) — not repaired; N01 above. N02 (locator p. 66) — not repaired; N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.4 against PaperLib `dirichletCountingLe_openBox_le_weyl` | unit square, `λ = 10π²`; `λ = 0`; index conventions | README: `6 ≤ 5π/2 ≈ 7.854`; PaperLib: `#{k ≥ 1, λ_k ≤ λ} = 6 ≤ π·1/(2π)²·10π² = 5π/2`; `0 ≤ 0` both | same inequality, Dirichlet half | C01 |
| 2.3 against PaperLib's cube-cover bound | `Ω = (0,2)×(0,1)`, two unit cubes, `λ = 10π²` | PaperLib: `M = #{m ∈ ℕ², m₁²+m₂² < 10} = 11`, bound `λ ≤ λ_23`; `Ω` has 10 eigenvalues `< λ`, 12 `≤ λ`, so `λ_23 > λ`; README: `12 ≤ 26` | README's "part of 2.3, for grid cubes" holds | none |
| 3.2 against PaperLib's offset form | `(0, π)`; index shift | README `λ_k/(k+1)²` (from 0) is PaperLib `λ_j/j^(2/d)` (from 1, offset 0): `j²/j² = 1 = 4π²/(2·π)²` | "same hypotheses and an arbitrary index shift" holds | none |
| 1.3, 1.4, 3.1 "Prior work" lines | hypotheses read in PaperLib | isometry and `a > 0` scaling for Dirichlet and Neumann eigenvalues and counts; 1.4 with `1 ≤ d`, nonempty pieces, bounded `Ω`; 3.1 with `[NeZero d]`, bounded, null frontier | as described | none |

The rows of the last review, of `f28dbaa`, stand for every statement: the diff changes none.

- Change read: 58 added lines of README.md (one Summary paragraph, seven "Prior work" lines, the Scope's PaperLib paragraph) and `core = true`; `Suggested.lean` unchanged; no section, target or `*Needs:*` line changed, so no supplier-citation table is owed.
- PaperLib read at commit 6fbdced1 (and at its main): 15 files of `DirichletMaxMin/` and 12 of `NeumannSpectrum/`, no `sorry` in any; the 9 declarations the README names all exist in the files it names, with the hypotheses it gives; `dirichletVariationalEigenvalue` is a max–min on `W1p0 volume Ω 2`, indexed from `1`. formal-papers-2022: Apache-2.0, commit a21e8204 exists; its `arxiv/2203.07696/` contents were not read.
- Pinned Tau Ceti (f98bd9c3): the four declarations of C02 exist in the files named; no Dirichlet counting function, Weyl or Pólya statement under `Analysis/`.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 138 roadmaps, 677 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Every automatic check passed at this head. No change outside the roadmap folder against the base.
- `metadata.toml`: `topic = "math.SP"`, `core = true`; spectral theory of the Laplacian is analysis, so the key is right.
- Pull request text against the head: the description states the added credits and is otherwise as at the last review; its one sentence the files contradict is in C01.
- Filed text: none found.

Overlap check: read PDE (main; its §4.4 still says Weyl's law is not a target), FirstDirichletEigenvalueAndFaberKrahn (owns the principal frequency `λ₁`; no counting function or asymptotic law), RegularSturmLiouvilleProblems (its §2.4 owns Weyl's asymptotics for Sturm–Liouville eigenvalues on an interval, defined through the differential equation and not as min–max values; no object of this roadmap); `H¹_Γ(Ω)`, the min–max eigenvalues and the box sine eigenfunctions are PDE's, cited through Tau Ceti; the diff adds no object, and nothing else is shared.

Source independence: changed passages only: 9 passages compared with 1 source (PaperLib's docstrings in the files named), none shared beyond formulas and declaration names; largest share Laugesen, 16 of 28 locators, unchanged; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: 3.3 is Pólya's theorem for tiles, the known case of Pólya's conjecture studied by Filonov–Levitin–Polterovich–Sher (2023, balls) and Freitas–Lagacé–Payette (2019); 3.1 is the bracketing case of the law Rozenblum proved for all open sets of finite measure, as Frank (2022) recalls. Rests on the README's references and the four texts read.

Scope: mainstream mathematics — Weyl's law and Pólya's inequality for tiling domains are stated in Filonov–Levitin–Polterovich–Sher, Inventiones mathematicae (Springer, 2023), and Freitas–Lagacé–Payette, Arkiv för Matematik 59 (2021); Pólya's theorem is Proc. London Math. Soc. (3) 11 (1961). Venues verified in Crossref's records; no cited repository is the author's.

## Not verifiable

- Boulton–Levitin, *Trends and Tricks in Spectral Theory* (IVIC, 2007), and Azarfar's notes: no legal copy found, as at the last review; the diff adds no locator into either.
- "Not found … elsewhere" (Scope): only the two PaperLib directories named above were searched; the rest of that repository (about a hundred entries under `Analysis/Spectral/` alone) and formal-papers-2022 were not.
- The other three formalizations named under "Prior formalization" were not opened; their sentences are unchanged.

## Source issues

- none

## For the human reviewers

- **Licence.** Azarfar's notes are unpublished and the README's last reference links them on a faculty page of a person other than their author; the text could not be read from a legal place.
- **Licence.** The README (Scope, "Prior formalization") records that facebookresearch/atlas-lean carries a notice excluding use for developing machine-learning models; `Suggested.lean` was not compared with that repository or with lean-dojo/PDEAtlas.
- **Not tested.** Boulton–Levitin (5 of 28 locators) could not be read; wording and locators were not compared with it. Laugesen, the source with the largest share, was read at every locator.
- **Scope.** google-deepmind/formal-papers (Apache-2.0) proves 1.4, 2.1, 3.1, 3.2 and the Dirichlet half of 2.4 without `sorry`, for its own eigenvalues, in files that import Tau Ceti and declare in the namespace `TauCeti.PDE`. Whether the roadmap plans these anew or a comparison with that development is a maintainer's choice.
