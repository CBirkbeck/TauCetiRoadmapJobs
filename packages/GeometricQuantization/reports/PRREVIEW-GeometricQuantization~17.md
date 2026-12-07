# Review of GeometricQuantization (pull request #4352 at cdf5b6b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 104 changed lines since `5bf1356`. Every changed line of `TauCetiRoadmap/GeometricQuantization/` was read: the change replaces "moment (map)" by "momentum (map)" in prose and docstrings, alters no statement, formula, hypothesis, locator, layer or Lean declaration, and the mathematics of the changed passages was recomputed and holds. Changes are needed for one reason only, which is not mathematical: the pull request also edits `Completed/AnalyticToricGeometry/README.md`, a file outside every roadmap folder it is reviewed for. There are three small corrections and no format note; one point is left for a human (whether that out-of-folder line may ride along).

## R01 (P2) — The pull request edits a completed roadmap, `Completed/AnalyticToricGeometry/README.md`, which lies outside every folder this pull request is reviewed for

A change outside the reviewed roadmap folders is read by no folder's review, and here it touches the record of a completed roadmap. The diff of the pull request against its merge base lists 22 files; 21 lie in the fourteen roadmap folders and the SymplecticGeometry index, and the remaining one is `Completed/AnalyticToricGeometry/README.md`, line 48, where "symplectic moment maps" becomes "symplectic momentum maps" in the sentence listing what that roadmap leaves out.

I read the line: the substitution is the same rename, in a scope sentence, and changes no statement of that roadmap. The objection is to where it sits, not to what it says. The smallest change is to take that one line out of this pull request (`git checkout origin/main -- Completed/AnalyticToricGeometry/README.md`) and propose it separately, and to drop "and the completed AnalyticToricGeometry" from the description.

## C01 — Eight other open pull requests change this README and conflict with this one, and no order is stated

The heads of #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each conflict with this head in `TauCetiRoadmap/GeometricQuantization/README.md`. Since this change is a mechanical substitution that is cheap to redo and those re-cite or divide sections, the natural order is that this one is rebased on whichever of them merges first and the substitution rerun on the result; a sentence in the description saying so would settle it.

## C02 — The heading of 6.1 changes its words, so its link anchor changes, and the old anchor is not kept

"### 6.1 The geometric character and moment map" (README line 922) becomes "… and momentum map"; the id 6.1 and the subject stay. I found no roadmap on `main` or at an open head that links to the old anchor, so nothing breaks today, but a line `<a id="61-the-geometric-character-and-moment-map"></a>` before the heading keeps outside links valid. The description lists derived terms and one retitled ConvexityToric layer but does not say that a heading of this roadmap is retitled; one clause would do ("the heading of GeometricQuantization 6.1 changes with it").

## C03 — Untouched text: README §3.2, last Check (line 463–464): the point-orbit test `exp(2πiμ)=1` is the criterion only at ℏ=1, which the bullet does not say

The pull request changed only the noun in this bullet. Section 3.2 states the criterion as `λ(exp(tξ))=exp(it μ₀(ξ)/ℏ)` for general ℏ, so on a point orbit of Circle the condition is `exp(2πiμ/ℏ)=1`: at ℏ=1/2 the momentum 1/2 gives the character z and does not fail. The two neighbouring Checks say "With ℏ=1"; this one would read correctly with the same three words, or with μ/ℏ in the exponent. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.4 global distribution limit, `ν_n → (2π)⁻ᵈ μ_*(ωᵈ/d!)` (changed: "momentum coordinate", "momentum image") | ℂP¹ weights (0,2); ℂP² with O(1); point of weight κ | ℂP¹: mass (n+1)/n→1, `(2π)⁻¹∫ω=1`; density 1/2 on length-2 interval, total 1. ℂP²: C(n+2,2)/n²→1/2, `(2π)⁻²(2π)²/2=1/2`. Point: δ_κ both sides | holds | none |
| §6.1 twist rule "κ sends μ to μ+κ, λ to λ+nκ" (changed: heading, dictionary sentence) | ℂP¹, n=1, twist by 1; point with character κ | Weights 0,−2 → 1,−1 (shift nκ=1), multiplicities sum 2 = dim H⁰(O(1)); point: weight nκ, λ/n=κ=momentum | holds | none |
| §2.3 descent Check (changed: "constant momentum map") | Circle on a point, μ¹≡ℏ and μ¹≡ℏ/2 | Fibre action exp(−itμ/ℏ): at t=2π gives exp(−2πi)=1 (descends), exp(−πi)=−1 (does not) | holds | none |
| §2.3 translation Check (changed: "zero momentum defect") | (ℝ²,dq∧dp), μ^q=q, μ^p=p; μ equivariant | Cocycle `{q,p}−μ^[·,·]=±1−0`, constant, lift defect (c/ℏ)V of size 1/ℏ; equivariant μ gives c=0 | holds | none |
| §3.2 fixed-momentum character criterion (changed: three nouns) | Circle point orbit, μ=0,1,1/2 at ℏ=1 and ℏ=1/2 | ℏ=1: exp(2πiμ)=1,1,−1 → characters 1, z, none. ℏ=1/2: μ=1/2 gives exp(2πi)=1, character z | holds at ℏ=1 only | C03 |
| §3.2 SO(3) Check (context of changed lines) | radius 1/2 and 1, ℏ=1 | r=1/2: area 2π, degree 1, μ(2Z)=1, −I acts by exp(iπ)=−1. r=1: 2, 2, +1 | holds | none |
| §6.7 norm growth along the translated norm-square flow (changed: "momentum-square") | sign against Sjamaar proof of Thm 2.15 | Source: norm of invariant section increases along −grad; README: derivative `4n‖μ−ξ‖²‖s‖²≥0` | agrees | none |
| §6.10 `μ=wt(β)+q^*μ′` (changed: "momentum map relation") | point with fibre character κ, K⁰=T | Twist by −β with β=κ: μ′=κ−κ=0, weight nκ=nβ+0, multiplicity 1 both sides | holds | none |
| `finrank_thetaSections` (only its file's module docstring changed) | k=1, α=β=0 | The proved `example` puts `jacobiTheta₂ · τ` in `thetaSections 1 τ 0 0`; recursion gives one free coefficient per class mod k | unchanged; not closable by one tactic (read, not probed) | none |

- Source locators checked against the text: 4 of 4 readable in changed passages. Sjamaar §2.2, equation (2.3) and the section-action formula, printed p. 24 (Sjamaar1995 lines 1233–1254), for §6.1 and §6.10; Theorem 2.15, printed p. 27, proof p. 28 (lines 1439–1449), for §6.7; Vergne Theorem 3.2, printed p. 5 (Vergne line 208), for §6.4.
- Seeded sample: of the fifteen targets, 6.1, 6.7 and 6.10 carry locators in changed passages and were checked; 3.2's changed lines adjoin a Graham–Vogan locator (not readable, below); in 2.2, 3.1, 3.3, 3.4, 4.1, 4.2, 5.2, 6.2, 6.3a, 6.5 and 6.11 the diff changes no line or only a noun with no locator.
- Library declarations opened: none new; the diff leaves every backticked `TauCeti.SmoothTwoForm.IsMomentMap…` name and the file `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean` as on `main` (11 lines still containing "Moment", all identifiers or that path).
- Cross-roadmap citations resolved at this head: HamiltonianReduction R1 (§R1.4, the equivariance defect); ConvexityToric T3 (the negative-gradient semiflow of `‖μ‖²` in 3.1) and T4 (Liouville and Duistermaat–Heckman); HamiltonianReduction's consumer line for this roadmap uses the new term.
- Record: 6 layers at the merge base, 6 at the head, none removed, retitled or added; 0 Lean declarations removed, added or restated; `STATUS.md` and `PROGRESS.md` of the folder contain no occurrence of the old term.
- Dependency check: `depcheck: 50 roadmaps, 225 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/GeometricQuantization/Suggested.lean`: one warning, `declaration uses sorry` at line 93; single `import Mathlib`, no `set_option`. Signatures not rechecked with `#check`: no declaration changed.
- Pull-request text against the head: the claims "Lean identifiers and file paths unchanged", "only comments change in the Suggested.lean files" and "cited paper titles unchanged" hold for this folder; the omission is in C02. The downstream-use check belongs to a full review and was not run.

Overlap check: read HamiltonianReduction, ConvexityToric, SymplecticGeometry (index); the momentum map and its cocycle are Tau Ceti's, the group-level defect is HamiltonianReduction R1's, the norm-square flow and the Duistermaat–Heckman measure are ConvexityToric T3/T4's; this roadmap cites each and the change moves no ownership.

Source independence: changed passages only; 4 passages compared with 2 sources (Sjamaar1995, Vergne), none shared, the changes being single-word substitutions; most-cited work Sjamaar1995, named 9 times in the README (next: Meinrenken 6, Graham–Vogan 5, Demailly 5, Vergne 4; locators not counted one by one); contents not compared (no layer added, removed or reordered). Graham–Vogan could not be read.

Research link: Layer 6 states the torus multiplicity asymptotics and the regular-chamber case of quantization commuting with reduction, after Sjamaar (alg-geom/9304004), Meinrenken, Meinrenken–Sjamaar and Vergne (arXiv 1612.04651); Layer 3 uses Graham–Vogan's orbit data. Rests on the README's references and the two texts read.

## Not verifiable

- Graham–Vogan, Definition 6.4, p. 37 (cited beside changed lines of §3.2): the README links a copy on a personal page that the sources service does not accept as shown to be an author's page; not read. The sentence carrying the locator is unchanged.
- The one-tactic probe of `finrank_thetaSections` was decided by reading, not by elaboration: the statement is unchanged from `main`.

Automatic checks set aside as false positives: none. (A tool message about an unknown identifier `modulo` comes from reading the word in a docstring as a declaration; the file itself elaborates.)

## Source issues

- none

## For the human reviewers

- Scope of the pull request: the only blocker is the one-word edit at `Completed/AnalyticToricGeometry/README.md` line 48, outside the reviewed folders. The edit is the same rename and changes no statement; a human may allow it to stay.
- Terminology: the README's prose now says "momentum map" while the Tau Ceti declarations it names keep `IsMomentMap`, `momentCocycle` and `MomentMap.lean`; Sjamaar's text uses "momentum map", Vergne's "moment map". Whether the project adopts the term is a human's choice.
- Licence: the README's link for Graham–Vogan is `math.mit.edu/~dav/quant.pdf`, described there as an author manuscript; the sources service could not classify the host as an author's page.
