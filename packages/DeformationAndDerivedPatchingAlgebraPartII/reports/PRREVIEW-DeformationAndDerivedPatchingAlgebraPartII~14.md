# Review of DeformationAndDerivedPatchingAlgebraPartII (pull request #5319 at b85e5fc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `35182ab`: in the Needs line of the target on the annihilator product and the non-Cohen–Macaulay locus (K0.7), the two bare citations "§2.21" and "§2.7" now name their roadmap, SchemeAndStackFoundations. Both sections exist on main and state what the target uses, and the change, which comes from main, alters no statement and nothing the pull request's text describes. No findings and no small corrections; one format note, not blocking; nothing is left for a human to decide.

## N01 — Three proof sketches still cite SchemeAndStackFoundations by a bare section sign

In the proof sketch of the annihilator product target (lines 679 and 681, "§2.21 `NormalizedDualizing.localization_shift`" and "§2.7's depth vanishing") and in that of the defect set for arbitrary support (line 709, "§2.7's depth vanishing and nonvanishing") the roadmap's name is missing, while the Needs lines beside them now carry it. This roadmap has no §2.7 or §2.21 of its own, so nothing is ambiguous; the name before each would make the sketches read like their Needs lines.

## Previous findings

- The previous review (of `35182ab`) had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

`k` is a field. The diff changes no statement; the row is for the statement whose Needs line it changes.

| Statement | Instances tried | Left / construction value | Right / comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Annihilator product and non-CM locus: `V(a_𝔪(M,d))` = non-CM primes of `Supp M`, equidimensional support | `R = M = k⟦x,y⟧/(x²,xy)`, `d = 1`; DVR with `ω = R[1]` at the generic point; `M = 0` | `H⁰_𝔪(R) = (x) ≅ k`, so `a(R) = 𝔪`, `V = {𝔪}`; DVR: `ω_0[−1] = K[0]`; `a(0) = R`, `V = ∅` | `depth R = 0 < 1` at `𝔪`; `R_(x) = k((y))` a field, CM; `K[0]` normalized over `K`; no primes in `Supp 0` | Equal in all three | — |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `35182ab`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| K0.7, annihilator product and non-CM locus | SchemeAndStackFoundations §§0.16–0.17 | yes, on main: "0.16 Catenary and universally catenary rings", "0.17 Depth, Cohen–Macaulay modules and Serre's conditions" | yes | `Excellence.IsCatenary` (§0.16) and `Module.IsCohenMacaulay` with its localization (§0.17) are named there; citation unchanged by the diff |
| K0.7, annihilator product and non-CM locus | SchemeAndStackFoundations §2.21 | yes, on main: "2.21 Dualising complexes" | yes | defines `NormalizedDualizing` and states `NormalizedDualizing.localization_shift`: `ω_p[−dim A/p]` is normalised over `A_p`, the shift the sketch uses |
| K0.7, annihilator product and non-CM locus | SchemeAndStackFoundations §2.7 | yes, on main: "2.7 Cohomology with supports and local cohomology" | yes | `depth_localCohomology_vanishing` (`H^q_I(M) = 0` for `q < depth_I M`, `A` Noetherian, `M` finite) and `depth_localCohomology_nonvanishing`; zero module has depth `⊤` |
| K0.7, normalized local duality for finite modules | ArithmeticGaloisDuality D7.1, *Grothendieck local duality for a complete Noetherian local ring* | yes, on main: the bold-labelled target of that title inside "D7.1 The coefficient algebra" | yes | states `RHom_R(K, ω) ≅ D(RΓ_𝔪(K))` for `K ∈ D^b_{fg}(R)`, `R` complete, with `RΓ_𝔪(ω) ≅ E[0]` and the extended Čech step as parts of the target; K0.7 uses it at `K = M` and owns the noncomplete extension; section untouched by the diff |
| K0.7, normalized local duality for finite modules | DerivedModuleAlgebra §§1.M.1–1.M.2 | yes, at this pull request's head and on main: "1.M.1 Matlis duality for arithmetic coefficients", "1.M.2 Matlis duality and completion inputs" | yes | §1.M.2 covers an arbitrary residue field: biduality on finite and Artinian modules over a complete ring, the Artinian criterion from a finite dual, and `Hom_{R̂}(N̂,E) ≅ Hom_R(N,E)` for finite `N`; section untouched by the diff |
| K0.7, normalized local duality for finite modules | DerivedModuleAlgebra §§1.3 and 1.5 | yes: "1.3 The derived completion reflector", "1.5 When ordinary quotient towers compute completion" | yes | §1.3 gives `DerivedDeRham.derivedCompletion` as `Λ_I M = RHom_A(C_I, M)`; §1.5 states that over Noetherian `A` the cohomology of the derived completion of a complex with finite cohomology is the `I`-adic completion (Stacks 0A06) |

- The change: 2 lines of one Needs line, each gaining the roadmap's name before a section sign; the folder's difference from main is the same 81 insertions and 5 deletions as at `35182ab`, so the 4 lines are main's own text taken in by the merge.
- Cross-roadmap citations resolved: 6 (the table): 3 against SchemeAndStackFoundations and 1 against ArithmeticGaloisDuality as on main (their READMEs at this head are identical to main's), 2 against DerivedModuleAlgebra at this head (the four cited sections are unchanged from main).
- Source locators: none in the changed lines; the targets of the seeded sample lie in untouched text and were not re-read.
- Pull request text against this head, for this folder: the title, the table row "§K0.8 | DirectSummandsAndBigCohenMacaulay" and the note on the pins; none is contradicted, and the change since `35182ab` is not one the description owes a sentence.
- Record: the README at the merge base has 5 layers; the head keeps them all, with their titles.
- Supply direction: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head (one note of form on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: exit 0, 9 `sorry` warnings and nothing else; no `set_option`. Nothing changes outside the pull request's ten folders.
- Overlaps: no cited id dropped or defined only by an open revision; no id added twice; the one other open pull request that changes this folder merges cleanly with this one.

Overlap check: read DeformationAndDerivedPatchingAlgebra, IntegralClosureOfIdealsAndReductionsPartII, DirectSummandsAndBigCohenMacaulay (the list by results is empty); the transport of systems of parameters is owned only here (§K0.8) and cited by DirectSummandsAndBigCohenMacaulay; nothing else shared.

Source independence: changed passages only; 1 passage (the Needs line of K0.7, a list of section citations) compared with 1 source (stacks, Lemmas 47.17.3, 47.17.4 and 47.16.5, which the unit cites), none shared; largest share cesnavicius, about 48 locators; no layer added, removed or reordered, so contents not compared.

Research link: Layers K2–K4 state Kawasaki's Cohen–Macaulay blowing-up theorem (Kawasaki 2000), the input to Macaulayfication of Noetherian schemes in Česnavičius (2018); §K0.8 serves the reductions for André's big Cohen–Macaulay algebras in DirectSummandsAndBigCohenMacaulay §§0.4 and 4.7. Rests on the README's Summary and the consumer's README.

## Not verifiable

- Nothing in the changed passage. schenzel1982 and huneke1982 (settled as uncertified) are cited only in untouched text. The description is quoted up to a cut inside its generated merge-order block; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
