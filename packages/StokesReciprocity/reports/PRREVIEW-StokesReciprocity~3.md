# Review of StokesReciprocity (pull request #10649 at 84627ef)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `ea3a862`. Accepted: no finding. The change adds one paragraph to Layer 3 naming the Tau Ceti declarations that realise it; I opened all 22 at the pinned Tau Ceti and each exists and states what the paragraph says of it, with the Layer 3 statements, the layer ids and `Suggested.lean` unchanged and the fingerprint change rightly recorded as editorial. There are three small corrections (two of them on untouched text) and two format notes, none blocking; nothing new is left for a human to decide.

## C01 — Additivity in the solution pair needs differentiable velocities as well as continuous work fluxes

The new paragraph of Layer 3 (line 208) says bilinearity holds "for continuous work fluxes". Three of the four named declarations do: `TauCeti.Stokes.boxBoundaryWork_add_right` assumes the two work fluxes continuous on the closed box, and the two scaling laws assume nothing. `TauCeti.Stokes.boxBoundaryWork_add_left` also assumes that both velocities are differentiable at every point of the closed box (its hypotheses `hu`, `hw`), which it needs for `σ(u+w,p+q) = σ(u,p) + σ(w,q)`. A reader who applies it with continuity of the fluxes alone is stopped. The hypothesis follows from the layer's standing `C²` regularity, so no statement of the layer is affected. Wording that would be exact: "for continuous work fluxes (and, for additivity in the solution pair, velocities differentiable on the closed box)".

## C02 — Untouched text: `Suggested.lean`, Layer 3, still states with `sorry` the two theorems the new paragraph says Tau Ceti proves

`box_boundary_work` and `box_reciprocity` in `TauCetiRoadmap/StokesReciprocity/Suggested.lean` (lines 142 and 162) are the general boundary-work identity and box reciprocity. The pinned Tau Ceti proves both, as `TauCeti.Stokes.boxBoundaryWork_add_setIntegral_dotProduct` and `TauCeti.Stokes.boxBoundaryWork_reciprocity` in `TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.lean`, under weaker hypotheses (`a ≤ b` in place of `aᵢ < bᵢ`, and no continuity of the forces). An acceptance test that still lists them as open asks an implementer for work that is done. The README is the record and keeps the statements; the two `sorry` statements would leave the Lean file, with the module docstring's Layer 3 bullet saying where they are proved. This is for a separate pull request; the present one need not make it.

## C03 — Untouched text: `metadata.toml` has no `core` key

`TauCetiRoadmap/StokesReciprocity/metadata.toml` holds only `topic = "math.AP"`. The roadmap builds integral identities of a linear elliptic system (stress algebra, divergence-theorem identities, a positive semidefinite boundary form), which is analysis; the neighbouring roadmaps on main of the same topic (PDE, IncompressibleFluids, EllipticSystemsAndElasticity) carry `core = true`. Without the key, workers that choose a roadmap for themselves pass this one over. Adding `core = true` after the topic would fix it, in a separate pull request.

## N01 — The paragraph names a commit of Tau Ceti `main` that is not this repository's pin

Line 190 gives "Tau Ceti `main` commit `38ecd6e1…`". The repository pins Tau Ceti at `cfcbe3f`, an ancestor of that commit, and all 22 declarations are already there in the two files named, so the parenthesis is not needed to locate them and will read as stale once the pin moves. The declaration names and the two file paths suffice; the parenthesis could go.

## N02 — Untouched text: the layers have no numbered subsections and no needs lines

Each layer is continuous prose, so tools that count and sample targets find none, and the new paragraph has to say "the statements of this layer except …" where numbered sections would let it sit under the item it realises. Raised in the earlier review of this roadmap; no change is asked of this pull request.

## Verified sound

Earlier review: it was of the pull request that added the roadmap, at another head, and was an acceptance with no finding; its small corrections and format notes concern untouched text. Its C02 (example 3 lacks `μ ≥ 0`) and N01 (no numbered sections, N02 above) still stand at this head in text this change does not touch; its C03 concerned that pull request's description.

Layer record: the README at the merge base has Layers 1–5; the head has the same five ids and titles, removes no line, and adds 26 lines after the last sentence of Layer 3.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `boxBoundaryWork`, `_eq_boxBoundarySum`, `_eq_sum_faceIntegrals` vs README `B_Q` | definition unfolded; sign of faces | sum over `i` of front (`insertNth (b i)`) minus back (`insertNth (a i)`) of `v·σeᵢ` over `Icc (a∘succAbove) (b∘succAbove)`; `(σv)ᵢ = v·σeᵢ` by symmetry of `σ` | same object as README formula | none |
| `boxBoundaryWork_fin_one` | `n=0`, `u=v=x`, `p=1`, `μ=0` on `[a,b]` | `σ=−1`; value `v(b)(−1) − v(a)(−1) = −(b−a)` | endpoint evaluation, as README says | none |
| `boxBoundaryWork_add_setIntegral_dotProduct` | same data, `f = −Div σ = p' = 0`; `a=b` | LHS `−(b−a)+0`; RHS `∫(0 − p·v') = −(b−a)`; degenerate box `0=0` | true; hypotheses weaker than README (`a ≤ b`, `f` arbitrary) | none |
| `trace_velocityGradient_stress_mulVec_of_stressDivergence_add_eq_zero` | product rule | `div(σv) = v·Divσ + σ:Dv = −v·f + 2μe(u):e(v) − p div v` | matches Layer 3 pairing identity; no incompressibility | none |
| `reciprocalFlux_dotProduct` | definition | `J = σ(u,p)v − σ(v,q)u`, `J·ν = v·σ(u,p)ν − u·σ(v,q)ν` using `σᵀ=σ` | matches `J·n` identity | none |
| `boxBoundaryWork_reciprocity`, `_of_force_eq_zero` | `n=0`: `u,v` constant, `f=p'`, `g=q'` | each side `−v(p(b)−p(a)) + v∫p' = 0`; `IsStokesSolutionAt` holds momentum and `div u = 0` | true; both equations assumed in the open box only | none |
| `boxBoundaryWork_add_right`, `_smul_right`, `_add_left`, `_smul_left` | hypotheses read | `add_right`: two continuous fluxes; `smul`: none; `add_left`: continuous fluxes and `DifferentiableAt` of `u`, `w` on `Icc a b` | true; paragraph omits one hypothesis | C01 |
| `continuousOn_stress_mulVec` | hypotheses | `u` `C¹` at each point, `p`, `v` continuous on the set | gives the fluxes under the layer's regularity | none |
| `boxBoundaryWork_add_pressure`, `…_of_trace_velocityGradient_eq_zero` | `n=0`, `v=x`; `v` constant | shift changes `B` by `−c(v(b)−v(a)) = −c(b−a) ≠ 0`; zero when `v'=0`; each face alone changes by `∓c·v` | matches "total invariant for incompressible `v`, faces not" | none |
| Five integrability declarations | hypotheses read | face: `u` `C¹`, `p`,`v` continuous, `c ∈ [aᵢ,bᵢ]`; volume: compact set, `C¹`/`C²` as stated; `v·f` from momentum equation | cover every face and volume integrand of the identity | none |
| `box_boundary_work`, `box_reciprocity` in `Suggested.lean` | compared with the two Tau Ceti theorems | same identities; Lean targets assume `aᵢ<bᵢ` and continuous forces in addition | proved at the pin | C02 |

- Filed text: none found.
- Library declarations opened at the pin: 22 named by the paragraph (19 in `TauCeti/Analysis/PDE/Stokes/BoxBoundaryWork.lean`, 3 in `TauCeti/Analysis/PDE/Stokes/LocalIdentities.lean`), plus `TauCeti.boxBoundarySum`, `TauCeti.boxBoundarySum_def` (`TauCeti/MeasureTheory/Integral/DivergenceTheorem/Box.lean`) and `TauCeti.Stokes.IsStokesSolutionAt`, `stress`, `stressDivergence`, `velocityGradient`, `reciprocalFlux`.
- Source locators checked against the text: 0; the change adds none, and the seeded sample named no target.
- Cross-roadmap citations: the changed passage cites no other roadmap, so no table of supplier citations is owed.
- Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ea3a8629d98c (CYCLE, UNRESOLVED and HELD block)`. No file changed outside the folder other than the pull request's own fingerprint record.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else; the file is unchanged by the pull request.
- Fingerprint change: one unit, Layer 3, recorded `editorial`; the text at `main` and at the head differ only by the added paragraph, which requires nothing more and changes no hypothesis or conclusion, so the kind is right.
- Pull request text: the title and description agree with the head (a naming paragraph in Layer 3; the one remark not covered is named).
- Overlap check: read EllipticSystemsAndElasticity, FluidInterfacesAndBoundaryLayersDictionary, FluidMechanicsAndKineticTheoryDictionary; nothing shared (their Stokes material is weak solvability, the Stokeslet and the Stokes operator; none states boundary work or reciprocity, and a search of the open heads for those objects found none).

Source independence: changed passages only; 1 passage compared with 0 sources (the added paragraph cites no source and is a list of library declarations); largest share Kim–Karrila, 3 of 4 locators, unchanged; the change adds, removes or reorders no layer, so the arrangement was not compared.

Research link: The Lorentz reciprocal theorem and the dissipation identity of Stokes flow, cited from Kim–Karrila 1991 (§2.2–§2.3) and Happel–Brenner 1983 (§3-5), which the README says give the context of resistance and mobility relations; rests on the README's reference list.

Scope: mainstream mathematics — the change adds no section, target or source. The headline identities are carried by Kim–Karrila, Microhydrodynamics (Butterworth–Heinemann, 1991) and Happel–Brenner, Low Reynolds Number Hydrodynamics (Martinus Nijhoff, 1983); publisher and year read from the publishers' catalogue pages, the texts not opened.

## Not verifiable

- Kim–Karrila §1.2, §2.2, §2.3 and Happel–Brenner §3-5, p. 85: no legal copy read; the change touches none of these locators.
- The description's statement that the declarations were checked at Tau Ceti commit `38ecd6e`: I checked them at the repository's pin, an ancestor of it, not at that commit.

## Source issues

- none

## For the human reviewers

- none
