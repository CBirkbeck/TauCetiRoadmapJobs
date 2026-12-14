# Review of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 60 lines that changed in the folder since `22651bd`, all of which arrived by merging `main` (eight `*Needs:*` lines of the README now cite four suppliers by their present layer and section numbers; the generated status and progress files were refreshed). Every renumbered citation resolves at this head to a section that states what is used, as does every other supplier citation of the eight changed lines except one layer number (LieHighestWeight Layer 5 in 2.4, whose content is supplied by Layer 7 of the same citation), and the pull request's own change to this folder is still the seven one-word replacements of "moment" by "momentum" that the title and description describe. There are no findings; one small correction and two format notes, none blocking. Two points are left for the human reviewers: the main source's text could not be opened on this machine, and the naming decision itself.

## C01 — The Casimir eigenvalue that 2.4 takes from LieHighestWeight is in its Layer 7, not its Layer 5

A reader who follows "LieHighestWeight Layers 3, 5 and 7" in the `*Needs:*` line of 2.4 (line 415), or the supplier contract "Layer 5 (the Casimir and its eigenvalue on L(λ))" (line 1421), finds nothing on the Casimir in Layer 5: at this head and on `main` that layer is "opposition and invariant forms" (duals `L(−w₀λ)`, the opposition involution), and the supplier's own table of former layers says that the earlier Layer 5 content is Tau Ceti's `TauCeti.casimirElement` and that "the present Layer 5 holds opposition and the symmetry of invariant forms". The eigenvalue `⟨λ+ρ,λ+ρ⟩ − ⟨ρ,ρ⟩` that the route of 2.4(i) uses is stated in Layer 7, §7.1 (`vermaCentralCharacter_casimirElement`; for 𝔰𝔩₂ at λ = 1 the Casimir polynomial `h² + 2h` gives 3), and the top-degree statement of 2.4(ii) is §7.1's too (the Harish-Chandra map differs from the identity by degree ≤ n − 1). Layer 7 is cited in the same line, so nothing is unsupplied; the text is `main`'s and not this pull request's. The smallest change: drop "5" from the `*Needs:*` line of 2.4 and write "Layer 7 (the Casimir eigenvalue on L(λ))" in the contract.

## N01 — The README now cites the same supplier sections in two numberings

The eight `*Needs:*` lines that changed cite "NilpotentOrbits §2.1, §2.3", "GeometricMeasureTheory Layer 2", "ConvexityToric Layer 4" and "NoncompactQuantumSymmetry Layer 3", while untouched text beside them keeps the former labels for the same sections: the proof route of 8.4 (line 1199, "N2.1 … N2.3"), the Check of 5.7 (line 883, "G2 coarea"), the Dependencies of Layers 2, 3 and 5 (lines 460 and 611, "M0", "T4", "N1.1 and N2.2") and the supplier contracts (lines 1429, 1447, 1459, 1473). Both forms resolve, since each supplier keeps its former labels (a table in NilpotentOrbits and in GeometricMeasureTheory, a sentence in ConvexityToric, the layer title in NoncompactQuantumSymmetry). This text is `main`'s, not this pull request's; one numbering throughout would read better when the roadmap is next revised.

## N02 — The supplier gaps the roadmap has on `main` are still written as gaps

The README carries 22 `gap:` contracts that it already has on `main` (for example `gap:vogan-minimal-ktype` in the changed `*Needs:*` line of 2.4, line 415, and `gap:free-stable-quotient-bundle` in that of 5.3, line 811). This pull request introduces none. The repair is the usual one, and belongs to a revision of the roadmap rather than to this rename: state each in its supplier as a new section at the end of the layer whose subject it is, and cite that section; or state it here where it is special to this roadmap.

## Previous findings

- none: the previous report (of `22651bd`) had no findings, small corrections or format notes to account for.

## Verified sound

Citations of the changed sections, resolved in the suppliers as they are at this head (ConvexityToric, HamiltonianReduction and FormalConnectionsOpers are the pull request's own folders; the others are as on `main`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoncompactQuantumSymmetry Layer 3, item 1 | yes: "Layer 3: M0 — Smooth vectors, compact types …", numbered item 1 | yes: Nelson operator `N = 1 − Σ dπ(X_i)²`, essential self-adjointness, graph cores of its powers, enveloping Sobolev bounds | strongly continuous unitary representations of a finite-dimensional Lie group, as 0.2 assumes |
| 0.2 | SmoothBanachRepresentations Layer 2, §2.1 | yes: "Layer 2: Orbit regularity and the smooth-vector topology", "2.1 Finite regularity and real smooth topology" | yes: `E^k`, `E^∞`, the seminorms `p_m(v) = Σ_{|w|≤m} ‖A_w v‖`, the complete metrizable locally convex topology with continuous injective inclusion into E | Banach representations over ℝ or ℂ; a unitary representation on a Hilbert space is covered |
| 2.4 | NoncompactQuantumSymmetry Layer 3 | yes | yes: the Nelson operator of item 1 | former label M0 is the layer's title |
| 2.4 | LieHighestWeight Layer 3 | yes: "Layer 3: enveloping algebra, Verma modules, and `L(λ)`", §3.1 | yes: the PBW filtration and its graded pieces, used in 2.4(ii) | |
| 2.4 | LieHighestWeight Layer 5 | yes: "Layer 5: opposition and invariant forms" | no: the layer holds duals and the opposition involution, not the Casimir the contract names; that is in Layer 7, cited in the same line | C01 |
| 2.4 | LieHighestWeight Layer 7 | yes: "Layer 7: the center of `U(L)`, Harish-Chandra, Freudenthal, and Serre's relations", §7.1 | yes: Casimir eigenvalue `⟨λ+ρ,λ+ρ⟩ − ⟨ρ,ρ⟩`; the Harish-Chandra map preserves degree ≤ n and differs from the identity by degree ≤ n − 1 | Killing-semisimple, algebraically closed; the reductive form is the contract's FormalConnectionsOpers F4.3 and AutomorphicFormsOnReductiveGroups §2.2 |
| 3.1 | ConvexityToric Layer 4 | yes: "Layer 4: Liouville and Duistermaat–Heckman", §4.1 | yes: Liouville measure of the density `|ω^n/n!|` | former label T4 kept by the supplier's reading guide |
| 3.1 | SymplecticGeometry HamiltonianReduction R2 | yes: "R2: coadjoint orbits and the Kirillov–Kostant–Souriau form", §R2.1–R2.2 | yes: `ω_ν(ξ_O, η_O) = ν([ξ, η])` on the orbit as a homogeneous manifold; 3.1's `σ_ξ` at ξ = iν is `ν([x,y])` | §R2.1–R2.2 hold for an arbitrary finite-dimensional Lie group, as 3.1 needs |
| 3.1 | LieGroups Layer 1 | yes: "Layer 1: the adjoint representations `Ad` and `ad`", §§1.1–1.2 | yes: `Ad`, its smoothness, `ad = d(Ad)`; the coadjoint action is its dual, built in HamiltonianReduction §R2.1 | |
| 3.2 | NilpotentOrbits §1.1 | yes: "1.1 The adjoint quotient and the nilpotent scheme" | yes: `χ : 𝔤 → 𝔤//G` | |
| 3.2 | NilpotentOrbits §2.2 | yes: "2.2 Gradings, weighted Dynkin diagrams and the open orbit in degree two" | yes: nilpotent orbits inject into the finite set of weighted Dynkin diagrams | §2.4 builds the finite orbit set from §2.2 |
| 5.3 | NilpotentOrbits §1.1 | yes | yes: the quotient map `𝔤 → 𝔤//G` | |
| 5.3 | FormalConnectionsOpers F4.3 | yes: "4.3 The lower analytic dictionary, Chevalley–Kostant adapter and Drinfeld–Sokolov normal form (F4.3)" | yes: `S(𝔤*)^G ≃ S(𝔥*)^W` for reductive 𝔤 with `𝔤 = 𝔷(𝔤) ⊕ [𝔤,𝔤]`, W trivial on the centre, group invariants equal Lie-algebra invariants | stated over ℂ with base change to any characteristic-zero field; 5.3 is over an algebraically closed one |
| 5.7 | DifferentialGeometry Layer 5 | yes: "Layer 5: integration and Stokes' theorem", items 5.2 and 5.5a | yes: integration of top forms; `Density` for every finite-dimensional real model and its integration | the Check's "5.5 densities" is 5.5a by the supplier's own note on the former single 5.5 |
| 5.7 | GeometricMeasureTheory Layer 2 | yes: "Layer 2: rectifiability, area and coarea", §2.4 | yes: coarea formula for Lipschitz maps between Euclidean spaces | applied in charts, as the supplier contract says |
| 5.9 | GeometricMeasureTheory Layer 2 | yes | yes: same §2.4 | |
| 8.4 | LieGroups Layer 1 | yes: same layer, §§1.2–1.3 | yes: `ad` and conjugation against the exponential, for the Lie centralizer `𝔤_ξ` | |
| 8.4 | NilpotentOrbits §2.1 | yes: "2.1 Jacobson–Morozov in the group" | yes | |
| 8.4 | NilpotentOrbits §2.3 | yes: "2.3 The regular orbit" | yes: regular orbit, centralizer of dimension r, regular in 𝔫 iff every simple-root coefficient is nonzero | complex semisimple; the real form is 8.4's own target |

Adversarial table (the change since `22651bd` alters no statement; the rows are the statements whose `*Needs:*` lines changed, recomputed against the cited sections).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1 normalized measure `ω_O = σ^d/(d!(2π)^d)` against the Liouville density `|ω^n/n!|` of ConvexityToric Layer 4 | SO(3) sphere of radius r, d = 1; point orbit, d = 0 | KKS area `4πr`, so mass `4πr/(2π) = 2r`; dilation by t gives `2tr = t¹·2r`; point: mass 1. | holds; agrees with the Checks | none |
| 3.2 finitely many orbits in each fibre, via NilpotentOrbits §§1.1, 2.2 | 𝔰𝔩₂: fibre over 0, over `a²+bc = c` with c > 0 and c < 0 | Over ℂ: 2 nilpotent orbits, diagrams (0) and (2). Over ℝ: 3 orbits (0 and two half-cones); 1 orbit (one sheet); 2 orbits (two sheets). Bound 3. | holds | none |
| 5.9 disintegration by coarea (GeometricMeasureTheory §2.4) | `f(x) = |x|` on the unit disc of ℝ², J f = 1; an empty fibre | `∫_{B₁} 1 dx = π`; `∫₀¹ 2πr dr = π`; level `r > 1` is empty and contributes 0. | holds | none |
| 8.4 regular nilpotent criterion and centralizer, via NilpotentOrbits §§2.1, 2.3 | 𝔰𝔩₃: `E₁₂+E₂₃`, `E₁₂+E₁₃`; 𝔤𝔩₂: `E₁₂` | `E₁₂+E₂₃`: both simple coefficients ≠ 0, centralizer dimension 2 = rank. `E₁₂+E₁₃`: α₂-coefficient 0, rank one, type (2,1), centralizer dimension 4. 𝔤𝔩₂: centralizer `span(1, E₁₂)`, abelian, dimension 2, contains the centre. | holds | none |

The rows for the untouched statements stand as in the previous review, of `22651bd`.

- Folder change since `22651bd`: 60 lines in three files. README: 8 lines, each a `*Needs:*` line (lines 77, 415, 476, 491, 811, 886, 914, 1201), each a supplier id rewritten and nothing else; the status and progress files: generated, refreshed for the symbol classes of §0.4. `Suggested.lean` is byte-identical.
- The same 60 lines are `main`'s: against `main` the folder differs by 14 lines (7 insertions, 7 deletions), the seven "moment" → "momentum" words of the README; 0 headings, layers or Lean declarations removed, added or retitled against the merge base `e8d110d`.
- Cross-roadmap citations resolved at this head: 19 (the table above). Library declarations opened: 0 new (no library name is touched).
- Source locators checked against the text: 0 (no changed passage carries one; see Not verifiable).
- Changes outside the pull request's own roadmap folders, against `origin/main`: none (the diffstat is empty; the pull request is 24 files, 316 insertions and 294 deletions, all in the folders the description names and the SymplecticGeometry family index).
- Pull request text against the head: the thirteen roadmaps named plus the SymplecticGeometry family equal the folders changed; "Only comments change in the Suggested.lean files" holds (GeometricQuantization, ConvexityToric, TensorProductCombinatorics: docstring and comment lines only); the moment bounds of this roadmap are unchanged; ConvexityToric Layer 2 is titled "Morse–Bott and momentum map topology". Another open pull request (closing supplier gaps of the automorphic roadmaps) now conflicts with this one in this README; the description states the order (the others go first, the rename is reapplied), so nothing is left unstated.
- Dependency check: `depcheck: 24 roadmaps, 114 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` from the repository root: seven `declaration uses sorry` warnings and nothing else; no `set_option`. The one-tactic probe and the `#check` comparison were not rerun (the Lean file and the pins are unchanged since the full review).

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII, AutomorphicFormsOnReductiveGroups; nothing shared beyond the supplier citations the earlier review resolved (the change adds no object). No id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Source independence: changed passages only; 8 changed `*Needs:*` lines, which hold supplier ids and no prose from a source (compared with 0 sources), none shared; largest share nv21, about 120 locators in the README; the arrangement was not compared (no layer added, removed or reordered); the nv21 text could not be read on this machine.

Research link: the roadmap formalizes the microlocal calculus on unitary representations and the asymptotic formula for averaged Gan–Gross–Prasad periods of Nelson and Venkatesh (2021, Acta Mathematica 226), resting on Rossmann's character formula (1978); from the README's summary and its references.

## Not verifiable

- NV21 §6.1 (p. 42) and §11.1 (p. 83), the locators of 3.2, and NV21 Lemmas 27.5 and 27.12 (pp. 183, 186), those of 8.4, two sampled or changed sections: the text extraction of nv21 is still empty (0 pages; no PDF text extractor on this machine). The change alters no locator and no statement they support.

## Source issues

- none

## For the human reviewers

- **Not tested.** nv21 holds the largest share of the README's locators (about 120). Its text could not be opened here, so the passages that cite it were compared only with the accepted text on `main`.
- **Terminology.** Whether the project adopts "momentum map" tree-wide while Tau Ceti declarations keep `moment` in their names (the description says so) is a naming decision; this folder's Lean file names no such declaration.
