# Review of TrainTracks (pull request #6809 at 93632ca)
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 9 lines changed since `2cc258f`, which give the stretch factor theorem of §7.3 its locators in bestvina11. The three locators were read in arXiv:1001.0325v2 and each says what the README says of it; no finding. One small correction remains (the sentence says the source states all four items, and it states counterparts of three of them, one in one direction only), no format note; the human reviewers are asked the same three things as before.

## C01 — bestvina11 does not state all four items of §7.3

The new sentence in §7.3 (line 864) reads "bestvina11 states them for metric graphs", where "them" is the four items above it. A reader who looks for the third item (the growth rate of §2.3, measured on generators, equals `λ(φ)`) or for the invariance under conjugation finds neither in that paper, which has no growth rate of words. What the paper has is what the rest of the sentence lists, correctly: the exact stretching of a legal loop by `λ ^ k` (Corollary 7 and its proof), the minimality of the displacement at a graph with a train track map (Remark 8), and, in §3.1, one direction of the last item (a class fixing a point of outer space has finite order; the other direction follows from Corollary 7 with `Φ ^ k = 1`, and is not stated there).

Replace "states them" by what holds, for example "bestvina11 states the first two and one direction of the fourth for metric graphs", and say that the equality with the growth rate of §2.3 is proved here without a source.

## Previous findings

- C01 — repaired: §7.3 now cites "Corollary 7 and its proof … Remark 8 … and §3.1" of bestvina11, in the numbering of arXiv:1001.0325v2; all three read at their locators. The wording "states them" is this report's C01.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 7.3 first item against Corollary 7 | `a↦ab, b↦bab` on the rose (the source's Figure 2) | matrix `[[1,1],[1,2]]`, `λ=(3+√5)/2=2.618`; lengths `ℓ(a)=0.382`, `ℓ(b)=0.618`: `λℓ(a)=1=ℓ(a)+ℓ(b)`, `λℓ(b)=1.618=ℓ(a)+2ℓ(b)`; legal loop length times `λ^k` | agrees |
| 7.3 second item against Remark 8 | triangle inequality of the remark | `k·d(Γ,ΓΦ) ≤ 2 sym. terms + k·d(Γ',Γ'Φ)`; divide by `k`: `d(Γ,ΓΦ) ≤ d(Γ',Γ'Φ)`, so `log λ(f)` is least | agrees with `λ(f) ≤ λ(f')` |
| 7.3 fourth item against §3.1 and Corollary 7 | rotation `a↦b, b↦c, c↦a` (source's Figure 1); `Φ^k=1`; rank 1 | isometry of a fixed graph has finite order for `n ≥ 2`; `Φ^k=1` gives `k log λ = d(Γ,Γ)=0`, `λ=1`; §3.1 gives one direction only | true; source states one direction (C01) |
| 7.3 third item (growth rate) | search of bestvina11 | no growth rate of words in the paper; README proves it from §§2.3, 5.1 | unsourced, proved here (C01) |

The rows of the previous review for untouched statements stand as in that review, of `2cc258f`.

The changed lines cite no other roadmap; the *Needs:* line of §7.3, whose text the change touches, cites one, resolved again on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 | FreeGroupsAndLimitGroups §1.1 | yes, on main: `### 1.1 Conjugacy criterion: cyclic reductions agree up to cyclic permutation` | yes | For `x`, `y ∈ FreeGroup α` with decidable equality: conjugate iff the cyclic reductions are rotations of each other. 7.3 uses it so that the cyclic length `‖·‖` is a function of the conjugacy class (rotations have equal length); hypotheses cover the use. The line is unchanged since `2cc258f`. |

Overlap check: read SphereSystemsInThreeManifolds (open), GraphsOfSpaces, FreeGroupsAndLimitGroups, AutomorphismsOfFreeGroups (main); marked graphs, the forest-collapse isomorphism and the `3n − 3` bound are shared with SphereSystemsInThreeManifolds §7.1: this README names itself the owner, and that roadmap's text at its head still claims them (for the human reviewers); nothing else shared, and the diff adds no object.

- Source locators checked against the text: 3 of 3 added (bestvina11 Corollary 7 with its proof, Remark 8, §3.1; bestvina11 lines 175–185, 253–268). The published numbering in Fund. Math. was not read; the README cites the arXiv version's numbering and says so.
- Library declarations opened at the pin: none; the diff names none.
- Cross-roadmap citations resolved: none in changed lines.
- Dependency check: 55 roadmaps, 186 edges, 0 problems, no UPWARD or CYCLE line. Section check: 0 findings.
- Elaboration of `Suggested.lean`: no error, 36 `sorry` warnings, nothing else. The diff changes no Lean line.
- No change outside the folder; no `set_option`, no sorried data, no machine path.
- The pull request's title and description read against this head: nothing the 9 lines contradict; the description does not mention bestvina11 and need not.

Source independence: changed passages only; 3 passages compared with 1 source (bestvina11), none shared (the longest common run is the formula `λ ^ k`); the diff adds no layer, so the arrangement was not compared again; largest share now lyman22, clayMargalit17 and bestvinaHandel92 with 7 of 26 locators each, of which the last two could not be read.

Research link: §7.2 is the train track theorem of Bestvina and Handel (1992), reproved by Bestvina (2011) through the Lipschitz metric and extended to graphs of groups by Lyman (2022); relative train tracks and the dynamics of `Out(F_n)` build on it. Rests on lyman22 §2 and bestvina11 as read, and on the README.

Scope: mainstream mathematics — Bestvina–Handel, Ann. of Math. 135 (1992) (its DOI resolves to the journal's record; text not read); Lyman, read as arXiv:2102.02848v3, Groups Geom. Dyn. 16 (2022) as the README gives it; Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Not verifiable

- clayMargalit17, Office Hour 6: no legal copy found, as in the previous reviews; no changed passage rests on it.
- bestvinaHandel92: behind a paywall, as in the previous reviews; no changed passage rests on it.
- bestvina11 as printed in Fund. Math. 214: not read; the numbering was checked in arXiv:1001.0325v2, which is the version the README cites.

Automatic checks set aside as false positives: five names of the pinned Tau Ceti library (`Matrix.IsIrreducible.exists_mulVec_eq_smul`, `exists_vecMul_eq_smul`, `eq_of_mulVec_eq_smul_of_nonneg`, `exists_pos_eq_smul_of_mulVec_eq_smul`, `mulVec_eq_smul_of_smul_le_mulVec`) were read as names this roadmap claims to declare, because Tau Ceti declares them in the root namespace `Matrix`; all five exist in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 and bestvinaHandel92, two of the three sources with the largest share of locators, could not be read; the wording and arrangement of Layers 1–3 were not compared with Office Hour 6.
- Scope: the proof route of §7.2 (subdivide, then fold whole edges) and its auxiliary statements, the exchange of §6.2, the small folds of §6.5 and the bound of §7.1, cite no source; the description says the route is the roadmap's own.
- Ownership: this README claims the marking, the collapse item and the `3n − 3` bound; the open pull request #7149 (SphereSystemsInThreeManifolds, scope section) still says marked graphs "are owned by 7.1 here".
