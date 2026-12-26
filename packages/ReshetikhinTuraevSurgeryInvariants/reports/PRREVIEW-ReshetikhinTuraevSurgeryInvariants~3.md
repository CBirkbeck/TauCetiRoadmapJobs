# Review of ReshetikhinTuraevSurgeryInvariants (pull request #6675 at 25ff4f0)
**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired: the converse Kirby theorem is now consumed from KirbyCalculus §3.4 with this roadmap keeping only the transport through the filling comparison, and the relative surgery theorem of 2.1 is reduced, in three stated targets, to Roberts' theorem for manifolds with boundary; I checked that reduction step by step and recomputed every formula, value and Check. There are one small correction (the description's validation paragraph) and three format notes, none blocking, and one question on a theorem label in Kirby's article. Nothing is left for a human to decide beyond the final approval and the order with the open KirbyCalculus pull request, which the description already names as a dependency.

## C01 — The description's validation paragraph speaks of changes to a file the pull request adds, and its list of suppliers leaves out GeometricTopology and PivotalSpherical

"`Suggested.lean` has no statable headline theorem …; its changes are comments only" and "unchanged executable Lean commands and scalar normalization formulas" describe a step between two heads of the branch. Against the base the pull request adds the whole folder (`README.md`, `Suggested.lean`, `metadata.toml`, 482 lines), so there is nothing the file's "changes" are relative to. The supplier sentence names DiagrammaticCoherence, FourManifolds, KirbyCalculus and BraidedFusionAndModularData; the README also consumes GeometricTopology §§1.1, 1.5, 1.7.2, 3.3, 5.2 (Dehn filling, Lickorish–Wallace, isotopy extension, the torus mapping class group) and PivotalSpherical §§2.1, 6.9, 10.1.

Text that would be right: "`Suggested.lean` states no declaration: no headline is statable at the pins, and its module docstring says what each lacks", and add to the supplier sentence "GeometricTopology §§1.1, 1.5, 1.7.2, 3.3, 5.2 supplies fillings, Lickorish–Wallace, isotopy extension and the torus mapping class group; PivotalSpherical §§2.1, 6.9, 10.1 the traces".

## N01 — In step 2 of the relative theorem (2.1, line 248) "§§1.1, 3.3" and "§1.5" are GeometricTopology's sections, written bare

"extend the correction over a collar using §§1.1, 3.3 after matching the tubes with §1.5" follows "GeometricTopology §1.7.2", but a bare §1.1 is this roadmap's own sliding section. Write "GeometricTopology §§1.1, 3.3" and "GeometricTopology §1.5". (The `*Needs:*` line of 2.1 has them right.)

## N02 — "They differ on S³ exactly when D≠1" (2.1, line 199) has no antecedent

The preceding sentence is "Retain the choice of D." Write "WRT_C and τ_C differ on S³ exactly when D≠1".

## N03 — The module docstring of `Suggested.lean` says the file "gives suggested forms", and it gives none

The file declares nothing. "This file is not the roadmap; it would state the headline theorems statable at the pins, and none is yet" says what a reader finds.

## Questions for the author

- Kirby's main theorem is cited as "Theorem 1, p. 36" (0.2 and References). In the scan I read (Inventiones 45, printed p. 36) the statement is headed by the word "Theorem" followed by a mark the character recognition did not resolve, and the article afterwards speaks of "the Theorem" and titles §2 "Proof of the Theorem", while its propositions are numbered. Is the theorem numbered in print? If not, "the Theorem of §1, p. 36" is the locator. The page is right either way.

## Verified sound

Previous findings at this head. R01 (two owners of the converse Kirby theorem): repaired. 0.2 now reads "Consume KirbyCalculus §3.4 in the following form" and "KirbyCalculus owns the completeness proof, including its bordism and handle reductions … This roadmap owns that transport, not another proof of the converse theorem"; KirbyCalculus is in the `*Needs:*` of 0.2 and 2.1 and has a contract; CerfTheory and TangentialBordism are gone from the needs. R02 (relative theorem unsourced, two unproved assertions): repaired. 2.1 now gives "the following reduction to Roberts' theorem, supplied by KirbyCalculus §3.4" in three targets (decorated unlink reduction, exterior comparison, decorated elimination of O3); the "local lifting lemma" and "no further diagram events" are gone. C01 repaired ("with L oriented integer-framed", "orientation changes of surgery components preserving their integer framings"). C02 repaired (1.1: "the Kirby-color sliding identity for a strand of every object X over an Ω-colored component"). C03 repaired (only BraidedFusionAndModularData §3.3 is cited). C04 repaired (`core = true`). C05 repaired ("Add the roadmap ReshetikhinTuraevSurgeryInvariants"). N01 repaired (abstract-page link). N02 partly (N03 above).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `Δ+Δ−=Dim`, `θ_i=(T_ii)⁻¹` | Vec; semion `d=(1,1)`, `θ=(1,i)` | `1·1=1`; `(1+i)(1−i)=2=1²+1²`; BFMD §3.3 has `T=diag(θ_i⁻¹)` | holds; SozerVirelizier line 346 | none |
| 0.1 Ω-unknot values, Checks | Vec `n=0`; semion `n=0,±1,2` | `1`; `1+iⁿ=2, 1±i, 0`; `Δ±` at SozerVirelizier line 375 | holds | none |
| 0.1 orientation independence | reverse one Ω component | label `i→i*`, coefficient `d_(i*)=d_i`, sum reindexed: same value | holds | none |
| 0.2 converse Kirby theorem | `∅` vs `±1` unknot; `(0)` vs `(2)`; one component reversed | both `S³`, one stabilization; `H₁=ℤ` vs `ℤ/2`, hypothesis fails; orientation change is a listed move | holds; Kirby p. 36 (line 102), KirbyCalculus §3.4 | question |
| 0.2 `b₁=m−e+−e−` | `(0)`, `(±1)`, `(2)`, `diag(0,1)→[[1,1],[1,1]]` | `1,0,0`; nullity `1` before and after the slide; Mathlib `sigPos+sigNeg+finrank radical=finrank` | holds | none |
| 1.1 encircling scalar `Σ_i d_i S_ij/d_j` | `j=𝟙`; semion `j≠𝟙`, `S=[[1,1],[1,−1]]`; Vec | `Σd_i²=Dim`; `(1−1)/1=0`; `1` (so identity only in Vec) | holds | none |
| 1.1 sliding for every `X` | `X=𝟙`; `X=Ω` | trivial; Ω-over-Ω by linearity; SozerVirelizier lines 366–374 state it for any object, arc knotted or linked | holds | none |
| 1.2 `WRT=Δ+^(−e+)Δ−^(−e−)F(L(Ω))`, Checks | unknot `±1, 0, 2`; split union | `Δ±/Δ±=1`; `Dim`; semion `0/(1+i)=0`; `e±` additive and `F` multiplicative | holds; SozerVirelizier lines 445, 452 | none |
| 1.2 `WRT_C(−M)=WRT_(C^mirror)(M)` | general `L`; `+1` unknot | `Δ+(C)^(−e−)Δ−(C)^(−e+)F_C(mirror L)=Δ−(Cᵐ)^(−e−)Δ+(Cᵐ)^(−e+)F_Cᵐ(L)`; `1=1` | holds | none |
| 2.1 `τ` surgery formula and values | general; `S³`, `S¹×S²`, `M#N` | `D^(−(m−e+−e−)−1)Δ+^(−e+)Δ−^(−e−)=D^(−m−1)κ^(−e++e−)` by `Δ±=Dκ^±1`; `κ·Δ−/D=Dim/D²=1`; `D⁻¹`; `D⁻²Dim=1`; `D·τ·τ` | holds; SozerVirelizier lines 476–478 | N02 |
| 2.1 Vec Check, "differ exactly when D≠1" | Vec `D=1`; Vec `D=−1` | `F≡1`, `WRT=τ=1`; `τ(S³)=−1≠1=WRT(S³)` | holds | none |
| 2.1 relative theorem, statement | `K=∅`; `L=∅` vs `L=±1` unknot linking `K̃` once | reduces to 0.2; one slide of `K̃` over `L` unlinks it, framing of `K̃` shifts by `∓1`, then destabilize: listed moves suffice | holds | none |
| 2.1 step 1 (unlink reduction) | `±1` unknot around one strand; around two strands of one component; of two components | framing `∓1`; crossing change, framing `0` or `∓4`; crossing change, each framing `∓1`, corrected by one-strand twists of either sign | sound | none |
| 2.1 step 2 (exterior comparison) | boundary torus of `ν(U_a)` | pair map preserves orientation of `M` and `K`, so `μ↦μ`, framed `λ↦λ`; trivial in `SL₂(ℤ)`, isotopic to identity (GeometricTopology §1.7.2); `E` compact connected oriented: Roberts' Theorem 1 applies | sound | N01 |
| 2.1 step 3 (O3 with `U` present) | strand of `U` slid over `μ` | `lk(U,μ)=0`, framing of `μ` is `0`: framing of `U` changes by `0+2·0`; strand passes through `A`; `A∪μ` ends as a Hopf pair in a ball | sound; KirbyCalculus §1.2 | none |
| 2.1 `WRT(M_L,K̃)` | `K=∅`; `L=∅`, `K` unknot colour `X_j`; slide of `K̃` over `L` | 1.2's value; `d_j`; `B_L` unchanged, `F` unchanged by 1.1 | holds; SozerVirelizier line 455 | none |
| 2.1 Kirby Remark 4 sentence | — | Kirby p. 53 (lines 547–558): no relative version fixing a common sublink `L₀`; counterexample in `S¹×S²` | as the README says | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DiagrammaticCoherence §§7.1, 8.1–8.2 | yes, main | yes: framed tangles and ribbon comparison, evaluation functor, closure = trace, dual on reversal, mirror | |
| 0.1 | PivotalSpherical §§2.1, 6.9, 10.1 | yes, main | yes: scalar traces, nonvanishing in characteristic zero, spherical-to-ribbon | |
| 0.1 | BraidedFusionAndModularData §3.3 | yes, main | yes, over algebraically closed `k` of characteristic zero: `d_j≠0`, `S`, `T=diag(θ_i⁻¹)`, `D≠0`, Gauss identity | |
| 0.2 | FourManifolds §§1.4–1.5 | yes, main | yes: handlebody, full linking matrix, slides `PᵀQP`, `⟨±1⟩`, boundary diffeomorphisms, `H₁(∂W)≅coker(Q)` | |
| 0.2 | GeometricTopology §5.2 | yes, main | yes: link fillings, framing number, Lickorish–Wallace | |
| 0.2 | DiagrammaticCoherence §7.1 | yes, main | yes | |
| 0.2 | KirbyCalculus §3.4 | yes, open pull request adding it | yes: Kirby's theorem in `S³` for orientation-preserving diffeomorphism, isotopy, O1, O2 | |
| 1.1 | BraidedFusionAndModularData §3.3 | yes, main | yes: characters `S_ia/d_a`, fusion identity | |
| 1.1 | DiagrammaticCoherence §7.1 | yes, main | yes | |
| 1.2 | DiagrammaticCoherence §8.2 | yes, main | yes: mirror with `c⁻¹`, `θ⁻¹` | |
| 1.2 | BraidedFusionAndModularData §3.3 | yes, main | yes | |
| 2.1 | FourManifolds §§1.4–1.5 | yes, main | yes | |
| 2.1 | GeometricTopology §§1.1, 1.5, 1.7.2, 3.3, 5.2 | yes, main | yes: collars; tubular neighbourhoods; `Mod⁺(T²)≅SL₂(ℤ)`; isotopy extension; fillings | |
| 2.1 | KirbyCalculus §§1.2, 3.4 | yes, open pull request adding it | yes: O3 in `S³` is a composite of O1, O2; Roberts' Theorem 1 for compact connected orientable `M` with boundary, rel boundary | |
| 2.1 | DiagrammaticCoherence §§7.1, 8.2 | yes, main | yes | |

- Source locators checked against the text, all agree: Sözer–Virelizier §2.8 pp. 6–7, §4.1 p. 8, Theorem 4.1 p. 8, §4.2 p. 8, §4.3 pp. 8–9, §6 p. 13 (SozerVirelizier lines 329–376, 423–455, 456–490, 685–691); Turaev–Virelizier v4 §11.1 p. 34, Lemma 13.1 p. 55 (TuraevVirelizier lines 2035–2057, 3635–3671); Roberts, Introduction, Theorem 1, Stage 1 (Roberts lines 15–43, 59–91); Kirby p. 36 and §5 Remark 4 p. 53 (Kirby lines 99–103, 547–558).
- Library declarations opened at the pin: Mathlib `sigPos`, `sigNeg`, `QuadraticMap.Equivalent.sigPos_eq`, `sigNeg_eq`, `sigPos_weightedSumSquares`, `sigNeg_weightedSumSquares`, `sigPos_add_sigNeg_add_radical` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`); Tau Ceti `RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`), `LinkDehnFilling` (`TauCeti/LowDimTopology/DehnSurgery/Link/Filling.lean`); no framed-link or Kirby-move declaration in the pinned Tau Ceti, so the docstring's seven "not statable" entries stand.
- Cross-roadmap citations resolved: 15 rows, 13 on main, 2 at the head of the open KirbyCalculus pull request (another author's, adding a new roadmap; named as a dependency in the description).
- Dependency check: `depcheck: 143 roadmaps, 713 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)` (KirbyCalculus read at its open head). No supplier gap; no change outside the folder.
- Elaboration of `Suggested.lean`: no message. No declaration, so no `#check` comparison and no one-tactic probe.
- Downstream use: `WRT_C` is an invariant of closed connected oriented 3-manifolds (Summary; consumed by the open TuraevViroCentreComparison, GradedCentresAndHQFTComparison, ModularFunctorsAndAnomalyReconstruction), 7 clauses: modular `C` over `k` → Conventions, BFMD §3.3; `F_C(L(Ω))` → 0.1, DiagrammaticCoherence §§7.1, 8.1–8.2; `M_L` → 0.2, GeometricTopology §5.2; `e±` → Mathlib `sigPos`, `sigNeg`; every `M` is some `M_L` → GeometricTopology §5.2; diffeomorphic fillings give move-equivalent links → KirbyCalculus §3.4 through 0.2; invariance under the moves → 1.1, 1.2, FourManifolds §1.4. In Lean: not attempted, no framed-link carrier at the pins.
- Downstream use: `τ_C(M,K)=D^(−b₁(M)−1)WRT_C(M,K)` with its surgery formula (2.1), 4 clauses: `D` → 2.1; `b₁(M_L)` → FourManifolds §1.5 through 0.2; `WRT_C` → 1.2; independence of the presentation of `(M,K)` → the relative theorem of 2.1, its three targets resting on KirbyCalculus §§1.2, 3.4 and GeometricTopology §§1.1, 1.5, 1.7.2, 3.3.
- Overlap check: read KirbyCalculus, TuraevViroCentreComparison, ModularFunctorsAndAnomalyReconstruction, GradedCentresAndHQFTComparison, TuraevViroStateSum (open), DiagrammaticCoherence, KnottedSurfaceMovies, FourManifolds (main); Kirby's and Roberts' theorems: owner KirbyCalculus §3.4, cited here; framed-link moves and `H₁`: owner FourManifolds §§1.4–1.5, cited; the relative ribbon-graph calculus of ModularFunctorsAndAnomalyReconstruction §2.3 extends 2.1 and cites it; nothing has two owners.
- Filed text: none found.

Source independence: 14 passages compared with 4 sources (Sözer–Virelizier §§2.8, 4.1, 4.2, 4.3, 6; Turaev–Virelizier §§11.1, 13.2; Roberts, Introduction and Stages 1–3 against the three steps of 2.1; Kirby p. 36 and Remark 4; the Lean docstring), none shared beyond formulas; largest share Sözer–Virelizier, 8 of 14 locators in the layers; contents compared with Sözer–Virelizier: independent (its §2.8 is split between 0.1 and 1.1 and used after its §4.1; the order evaluation, surgery, sliding, invariant, normalization is forced by the `*Needs:*` lines of 1.1, 1.2 and 2.1). Reshetikhin–Turaev 1991 not read.

Research link: The invariant is that of Reshetikhin–Turaev (1991) in the categorical form surveyed by Sözer–Virelizier (2024, Theorem 4.1); Turaev–Virelizier (2010, §11.1) compare the Turaev–Viro state sum with it for the centre; presentation independence rests on Kirby (1978) and Roberts (1997). Rests on the README's sources, the last four read.

Scope: mainstream mathematics — Reshetikhin–Turaev, Invent. Math. 103 (1991), carries the invariant (venue from Sözer–Virelizier's bibliography); Kirby, Invent. Math. 45 (1978) 35–56, the calculus (running head of the scan read); Roberts, Turkish J. Math. 21 (1997) (venue from the README; arXiv text read). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Reshetikhin–Turaev, Invent. Math. 103 (1991): the publisher's page is paywalled; cited as the original construction only, with no locator.
- Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, §8.27.9: the book was not available to me; it appears in the reference list only and carries no statement of a layer.
- The number of Kirby's theorem (see the question): the scan's character recognition does not settle it.

Automatic checks set aside as false positives: the check that `Suggested.lean` has an import line; the file declares nothing, elaborates with no message and so needs no module.

## Source issues

- **Error** in Roberts at Introduction, p. 1 (second paragraph): the source says every compact connected orientable N with boundary identified with ∂M arises by surgery on M, since the glued closed manifold is orientable; it should be required that the identification make the glued manifold orientable (fails for `S²×[0,1]` with a reflection on one end); affects nothing.

## For the human reviewers

- The roadmap depends on the open pull request #7166 (KirbyCalculus, another author) for §§1.2 and 3.4; it merges after it, as its description states.
