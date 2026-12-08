# Review of ReducibleNonnegativeMatrices (pull request #4671 at 9848f55)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route step was found false. Every target was recomputed on its degenerate cases (empty index type, the `1 × 1` zero matrix, nilpotent and diagonal matrices), 3.2 was re-proved independently of its source, and 3.1 and 3.3 were tested exactly on 3,000 random matrices. There are two small corrections and two format notes, none blocking. None of the three cited sources could be read from a legal place, so no source locator, wording or arrangement was checked against the texts; that, and the declared overlap with an outside Lean library, are left to the human reviewers.

## C01 — Three declarations credited to Tau Ceti are Mathlib's

The Conventions ("Tau Ceti's `Quiver.StronglyConnectedComponent` for that quiver", line 52) and the supplier contract "From Tau Ceti" (lines 688–690) place `Quiver.StronglyConnectedComponent`, `Quiver.stronglyConnectedSetoid` and `Quiver.StronglyConnectedComponent.mk` in `TauCeti/Combinatorics/Quiver/StronglyConnectedComponent.lean`. An implementer who opens that file finds only `mk_surjective`, the `Finite` instance, `instPartialOrder` and `mk_le_mk`; the type, the setoid and `mk` are defined in `Mathlib/Combinatorics/Quiver/ConnectedComponent.lean`, which the Tau Ceti file imports.

Move those three names to the Mathlib contract with that file, and say in the Conventions that the type is Mathlib's and the order on it Tau Ceti's.

## C02 — The Summary uses "below" in two senses in one sentence

In the Frobenius–Victory bullet (lines 18–22), "every class below it" means the classes `D < C`, and then "positive on the classes below it and zero elsewhere" must include `C` itself (2.2 and the Lean statement have `classOf A i ≤ C`). Read with the first sense, the eigenvector would vanish on `C`, which is false already for `[[1, 1], [0, 2]]` and `r = 2`, where the vector is `(1, 1)`.

Write "positive on that class and the classes below it".

## N01 — One scope bullet describes a state of Tau Ceti later than the pin

"Tau Ceti's current main, beyond the pin, has … they are not used here" (lines 637–641) names three declarations that are absent at the pinned Tau Ceti, so a reader cannot check it, and it will read differently after the next bump. It also sits oddly beside the supplier contract, which does consume RegularSplittingsAndMMatrices 1.3, the same statement as the first of them. Would drop the bullet, or keep only the sentence that 1.3 is consumed through the roadmap section.

## N02 — The `*Needs:*` line of 4.2 omits a declaration its route uses

The route of 4.2 uses Tau Ceti `Matrix.spectralRadius_eq_of_mulVec_eq_smul` (to get `ρ = 1`); it is in the layer's Dependencies but not on the line of 4.2.

## Questions for the author

- The README names no consumer: which roadmap or statement is expected to use 2.2, 3.2–3.3 or 4.2–4.3? One sentence in the Summary or a short "Downstream consumers" section would let a reader test the interfaces against a use. (Nothing stopped the check; the README simply names none, so the downstream check below was run on the headline theorems themselves.)

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `block_isIrreducible_or` | `[[0,1],[0,0]]`; `[[1,1],[0,1]]`; empty | two trivial classes, second disjunct; two `1×1` blocks `(1)` with a loop, irreducible; no class | holds |
| 1.1 `exists_blockTriangular` | `[[0,1],[0,0]]`; `[[0,−1],[1,0]]` (negative control) | `b = (0,1)` forced by `A 0 1 ≠ 0`; control: both orders of `b` leave a nonzero entry | holds; orientation pinned |
| 1.2 `charpoly_eq_prod_block` | `[[1,1],[0,2]]`; `[[0,1],[0,0]]`; empty | `(X−1)(X−2)`; `X·X`; `1 = ` empty product | holds |
| 2.1 `spectralRadius_eq_iSup_classRadius` | `[[1,1],[0,2]]`; zero matrix; empty | `2 = max(1,2)`; `0 = 0`; trivial algebra has empty spectrum, `0 = ⨆ ∅` | holds |
| 2.2 `exists_nonneg_eigenvector_iff` | `[[2,1],[0,1]]`, `r = 1`; `r = 0` in general; `r < 0`; empty | eigenvectors `t(1,−1)`, class `{1}` not distinguished; `Ax = 0, x ≥ 0` iff a zero column, i.e. a trivial minimal class; `ofReal r = 0` excluded by `0 ≤ r`; both sides false | holds both directions |
| 2.2 `exists_eigenvector_of_distinguished` | `[[1,1],[0,2]]`, `r = 2` and `r = 1`; `[[1,1],[0,1]]` | `(1,1)`; `(1,0)`; only `{0}` distinguished, `(1,0)`; uniqueness: maximal class of `y − cx` would have eigenvalue `r >` its radius | holds |
| 2.3 `exists_pos_eigenvector_iff` | `[[1,0],[0,2]]`; `[[2,1],[0,1]]`; zero matrix; empty | eigenvectors `e₀, e₁` only, `{0}` final not basic; `(1,0),(1,−1)`, basic `{0}` not final; `x = 1`, all classes basic and final; both true | holds |
| 2.4 transpose criterion | identity; `[[1,1],[0,1]]`; `[[1,0],[0,2]]` | both sides true; arrow joins classes, no positive eigenvector; `{0}` not basic, none | holds |
| 2.5 `isGLB_collatzWielandt` | `[[2,1],[0,1]]`; empty (control) | `x = (1,ε)` gives `t = 2+ε`, infimum `2 = ρ`; empty: set is `ℝ`, no GLB, so `Nonempty` needed | holds |
| 2.5 `exists_pos_mulVec_le_iff` | `[[2,1],[0,1]]`; `[[1,0],[0,2]]`; `[[1,1],[0,1]]`; empty | `2x₀+x₁ ≤ 2x₀` impossible; `(1,2) ≤ (2,2)`; `x₀+x₁ ≤ x₀` impossible, basic `{0}` not final; both true | holds |
| 3.1 multiplicity | `[[1,1],[0,1]]`; zero `n×n`; empty; 3,000 random block-triangular matrices (classes `1×1` or `[[0,a],[a,0]]`) | `2 = 2`; `Xⁿ`, `n` trivial basic classes; `0 = 0`; `dim ker (A−ρ)^∞ = #` basic in all | holds |
| 3.2 `exists_preferredBasis` | `[[1,0],[1,1]]`; `[[1,1,0],[0,1,1],[0,0,1]]`; general argument | `x{1}=(0,1)`, `x{0}=(1,1)`, `c=1`; `(1,0,0),(1,1,0),(1,2,1)` with `(A−1)x₂ = x₁+x₀`; coefficient at a maximal basic `D<C` is `w·b_D / w·x_D > 0`, others made positive by adding `T·x_E` | holds; re-proved without [HS] |
| 3.3 index theorem | `[[2,1,0],[0,1,1],[0,0,2]]`; `[[0,1],[0,0]]`; empty; same 3,000 matrices, chains up to 5 | `rank(A−2) = 2`, index `2 =` chain `{0}<{2}`; `2`; `0 = 0`; least stabilising `k` of `rank (A−ρ)^k` equals longest basic chain in all | holds |
| 4.1 substochastic | `[[0,1],[0,1/2]]`; `[[0,0],[0,1]]`; empty | `ρ = 1/2`, both reach row 1; `ρ = 1`, index 1 reaches only itself; `0 < 1`, vacuous | holds both directions |
| 4.2 eigenvalue one | identity (2); `[[1/2,1/2],[0,1]]`; `[[0,1],[1,0]]`; empty | `2,2,2`; one final class, `(X−1/2)(X−1)`, eigenspace `ℝ(1,1)`; `X²−1`, multiplicity 1; all `0` | holds |
| 4.3 Cesàro limit | `[[0,1],[1,0]]`; `[[1/2,1/2],[0,1]]`; `N = 0` term | means → `[[1/2,1/2],[1/2,1/2]]`, rank 1; `P = [[0,1],[0,1]]`, `PA = AP = P`; `0⁻¹ • 0 = 0` | holds |
| Resolvent fact (Conventions) | `B = (0)`, `t > 0`; `B` empty | `X = (1/t) > 0`; radius `0 < t` gives `t > 0`, nothing to invert | holds |
| C01 | the Tau Ceti file at the pin | four declarations only; type, setoid and `mk` in `Mathlib/Combinatorics/Quiver/ConnectedComponent.lean` | small correction |
| C02 | `[[1,1],[0,2]]`, `r = 2` | eigenvector `(1,1)` is positive on `C = {1}` itself | small correction |

Downstream use: Frobenius–Victory (2.2, from the Summary), 5 clauses: nonnegative `A` → hypothesis; classes and order → `Class`, Mathlib's component type with Tau Ceti `instPartialOrder`; radius of a class → `classRadius` (Mathlib `spectralRadius`); distinguished → inline `∀ D < C`; eigenvector → `Matrix.mulVec`.
Downstream use: Rothblum's index theorem (3.3, from the Summary), 4 clauses: basic class → `IsBasic`; chain → `StrictMono (c : Fin k → Class A)`; index → Mathlib `Module.End.maxGenEigenspaceIndex`; `ρ` → `radius`. The statement elaborates as written.
Downstream use: Cesàro limit (4.3, from the Summary), 4 clauses: stochastic → Mathlib `Matrix.rowStochastic`; convergence → product topology on matrices; rank → `Matrix.rank`; final classes → `IsMax` on `Class A`.

Overlap check: read PeriodicNonnegativeMatrices, RegularSplittingsAndMMatrices, BrauerOvalsAndMinimalGersgorinSets (main), VonNeumannExpandingEconomy, GraphDirectedSystemsAndSchiefsTheorem, GeneralizedInversesOfMatrices (open), and ClassicalErgodicTheory §8.6, MCMCAsymptoticVariance 1.2, MarkovChainsAndRenewal; nothing shared. RegularSplittingsAndMMatrices excludes the Frobenius normal form, GraphDirectedSystemsAndSchiefsTheorem excludes reducible graphs, MCMCAsymptoticVariance's Cesàro statement is for irreducible kernels.

Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. The one roadmap supplier, RegularSplittingsAndMMatrices 1.3, is on main and its statement there (`spectralRadius_map_lt_one_iff`) agrees with the contract word for word.

Source independence: 0 passages compared with 0 sources (none of the three texts could be read); largest share HS, 12 of 32 locators (S 11, G 9); contents not compared with any source.
Research link: the headline targets are the graph-theoretic spectral theory of nonnegative matrices surveyed by Schneider (1986) and proved for M-matrices by Hershkowitz–Schneider (1988): Frobenius–Victory, the preferred basis, Rothblum's index theorem; this rests on the README's references only.

- Source locators checked against the text: 0 of 32 (see Not verifiable).
- Library declarations opened at the pin: 26 of Mathlib (`Module.End.eigenspace` and `maxGenEigenspace` through elaboration only) and 13 of Tau Ceti, each in the file the README names except the three of C01.
- Cross-roadmap citations resolved: 5 (RegularSplittingsAndMMatrices 1.3 and its scope, PeriodicNonnegativeMatrices scope, ClassicalErgodicTheory §8.6 item 1, MarkovChainsAndRenewal, MCMCAsymptoticVariance).
- Elaboration of `Suggested.lean`: clean, 16 `sorry` warnings and nothing else; single `import Mathlib` plus one Tau Ceti module; no `set_option`; no sorried data.
- `#check` of every declaration compared with the README: `Class`, `classOf`, `block` do not carry `[Fintype n] [DecidableEq n]`, and need neither; no hypothesis is lost; nothing changed.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `simp` with the definitions unfolded) on all 16 theorems: none closes; no padding.
- Headlines: all 16 targets of the README are stated; none is declared not statable.
- Automatic checks: all passed at this head.

## Not verifiable

- [S] Schneider 1986, every locator (§2; Corollary 3.5; Theorems 3.7, 4.1, 6.1, 7.1; Corollary 7.5): the DOI is paywalled and the sources service did not accept the copy on the author's page.
- [HS] Hershkowitz–Schneider 1988, every locator (Lemmas 3.1–3.3, 4.8; Theorem 4.14; Corollaries 4.38, 5.13; Remark 5.14): same two places, same result.
- [G] Gantmacher vol. II, ch. XIII §§3–4 (Proposition 4, (69), Theorems 6, 7; pp. 69–79): no legal copy found; the archive.org scan the README names was not opened.
- The dictionary of the Conventions (which direction "accesses" has in [S] and [HS], and that Gantmacher's isolated blocks are the final classes) rests on those texts and was not checked; the statements themselves were verified independently of it.
- The outside Lean declarations listed under "Prior formalization" and the bullet on Tau Ceti beyond the pin: not opened.

Automatic checks set aside as false positives: none failed. Two leads of the helper tools were dropped: the list of elaborated signatures counts the word after "theorem" in the module docstring as a declaration, and the citation resolver lists 33 names that the README attributes to outside repositories, not to the pinned libraries.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of [S], [HS], [G] could be read from a legal place, so wording and arrangement were not compared with any source; HS has the largest share (12 of 32 locators).
- **Licence.** `README.md` line 719 points to an archive.org scan of Gantmacher (Chelsea 1959); its copyright status was not settled.
- **Licence.** `README.md` lines 725 and 730 point to copies on Hans Schneider's university page; the sources service did not accept them as an author's page.
- **Licence.** `README.md` lines 548–615 declare overlap with google-deepmind/formal-papers (PaperLib, Apache-2.0, commit 91adefe); that repository was not opened, so names and binders of `Suggested.lean` were not compared with it.
