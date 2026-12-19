# Review of CyclotomicHeckeAlgebras (pull request #7174 at 23680f6)
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 69 lines changed since `7ff99f0`, and both findings and both small corrections of the previous review are repaired without introducing a new problem. §2.3 now grades the Specht module by Brundan–Kleshchev–Wang's vectors `ψ_(w_𝔱) z_λ` and its new worked example (the standard basis vector `T₂z_λ` of `S((2,1))` is not a weight vector) is correct as computed; the *Needs:* line of §3.4, the level-one remark of §0.4 and the locators of §3.4 agree with the sources and the pinned library. There are no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: "has a grading such that the vectors `v^𝔱 = ψ_(w_𝔱) z_λ` are homogeneous of degree `deg 𝔱` (BKW (4.2) and Corollary 4.6 …)", with Proposition 4.5, Lemma 4.4 and Theorem 4.10 (i), (ii) at the right places.
- R02 — repaired: the *Needs:* line of §3.4 reads "KacMoodyPartII §§1.4, 5.3 and 5.5; GeometricKLRAlgebras §3.6; QuantumEnvelopingAlgebras §1.2".
- C01 — repaired: §0.4 says Tau Ceti's cell datum "orders the cells by the order dual of the lexicographic order of partitions …, which refines dominance", and that the case `ℓ = 1` "is proved here with the others".
- C02 — repaired: "GDN §3.9, after Hypothesis 3.7, citing Lusztig's book §27.3 and §24.1, and Brundan–Kleshchev, *The degenerate analogue of Ariki's categorification theorem* §2.3"; the References list §§3.8, 3.9, 3.11–3.12 and the new entry.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 2.3 graded Specht module (changed) | BKW (4.2), Lemma 4.4, Prop 4.5, Cor 4.6, Thm 4.10 (BKW lines 716–806) | `v_T = ψ_(w_T)z_μ`; weight space `e(i^T)S(μ)`; triangular to `z_T` with nonzero diagonal; basis; grading independent of reduced words, `e(i)v_T = δv_T` | matches | none |
| 2.3 new Check, `λ = (2,1)`, `𝔰 = 13/2` | `ξ² ≠ 1`, `k₁ = 0`; residues `(0,1,−1)`, `(0,−1,1)` | `X₃T₂z_λ = T₂X₂z_λ + (ξ−1)X₃z_λ = ξz_𝔰 + (1−ξ⁻¹)z_λ`; eigenvector for `ξ` is `z_𝔰 + z_λ/(ξ+1)`, so `z_𝔰` has a nonzero `ξ⁻¹`-component | holds | none |
| Conventions relation used by the Check | from `T X_r T = qX_(r+1)`, `T² = (q−1)T + q` | `X_(r+1)T = q⁻¹TX_r((q−1)T + q) = (q−1)X_(r+1) + TX_r`; BKW (2.3) has the same normalisation | holds | none |
| 0.4 level-one remark (changed) | `n = 5`, `n = 6`; pinned cell datum | dominance total for `n ≤ 5`; `(4,1,1)`: sums `4,5,6`, `(3,3)`: `3,6,6`, incomparable; datum over `(n.Partition)ᵒᵈ` for the lexicographic order | holds | none |
| 3.3 tensor-order sentence (changed) | GDN §3.4, §3.6, §3.7; KacMoodyPartII Conventions | stacking in §3.4, row-above in §3.6; GDN cancels `−+`, `f̃` at rightmost `+`; Kashiwara's rule (`f̃` on first factor iff `φ₁ > ε₂`) cancels `+−` | holds | none |
| 3.4 `e = 0` bar involution (changed) | GDN §3.9 (lines 962–990); Brundan–Kleshchev, *Degenerate analogue*, §2.3 (lines 333–363) | construction after Hypothesis 3.7 with Lusztig §27.3, §24.1; §2.3 builds the involution from the quasi-R-matrix with triangular `M_A‾`; `L_λ` of `F(Λ)` defined in §3.9 | matches | none |
| 3.4 *Needs:* line (changed) | the dependency check on the README and on a copy with an added unit `5.5` | 173 edges, 0 problems, in both; every listed id now carries the plural sign | holds | none |
| References (changed) | GDN section titles §§3.1, 3.4, 3.6–3.12, Proposition 4.16; Crossref record of the new entry | titles as listed; Proposition 4.16 is the isomorphism `δ` cited in §3.5; Math. Z. 266 (2010), 877–919 | matches | none |

The rows for untouched statements stand as in the previous review, of `7ff99f0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | TemperleyLieb §5.1 | yes (main) | yes | cellular algebras; unchanged citation |
| 2.3 | SymmetricGroupBlocks Conventions and Scope | yes (main) | yes | dual Specht modules and Murphy's cell modules |
| 3.3 | KacMoodyPartII §0.3, §3.2, §4.1, Conventions | yes (main) | yes | abstract crystals, `B(λ)`, closed families, Kashiwara's tensor rule (read this round) |
| 3.3 | SymmetricGroupBlocks Conventions | yes (main) | yes | `p`-restricted partitions |
| 3.4 | KacMoodyPartII §§1.4, 5.3 and 5.5 | yes (main) | yes | §5.5 read this round: bar invariance, `κ(G(b))u_λ` |
| 3.4 | GeometricKLRAlgebras §3.6 (open pull request, new roadmap) | yes (its head) | yes | `𝐁 = {G(b)}` with `v = q⁻¹`, read this round |
| 3.4 | QuantumEnvelopingAlgebras §1.2 | yes (main) | yes | coproduct |

- Source locators checked against the texts this round: 17, in BKW (7: (4.2), Lemma 4.1, Theorem 4.2, Lemma 4.4, Proposition 4.5, Corollary 4.6, Theorem 4.10), GDN (9: §§3.1, 3.4, 3.6, 3.7, 3.8, 3.9, Hypothesis 3.7, §§3.11–3.12, Proposition 4.16) and Brundan–Kleshchev, *The degenerate analogue of Ariki's categorification theorem* (§2.3); all agree.
- Library declarations opened at the pin: `TauCeti.PartitionLex.partitionLinearOrder` (`Combinatorics/Enumerative/Partition/Dominance.lean`), `TauCeti.TypeAHeckeAlgebra.murphyCellularBasis` (`Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.lean`, a cell datum over `(n.Partition)ᵒᵈ` under `open scoped TauCeti.PartitionLex`).
- Cross-roadmap citations resolved: 7 rows, on main and at the head of the open GeometricKLRAlgebras pull request.
- Automatic checks: all pass except two lines of the section check, set aside below. Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`. Section check: `UNRESOLVED: … README.md:694: GeometricKLRAlgebras §3.6: no roadmap has that name`, `UNRESOLVED: … README.md:770: GeometricKLRAlgebras §6.2: no roadmap has that name`.
- Elaboration: `lake env lean` of `Suggested.lean` gives 13 `sorry` warnings and nothing else; the file is unchanged since `7ff99f0`, so the signature comparison and the one-tactic probe of the previous review stand.
- The pull request's title and description were read against this head: no sentence is contradicted by the change, which adds no section, target, declaration or supplier.
- Nothing outside the roadmap folder is changed.

Overlap check: read KLRAlgebras, SymmetricGroupBlocks, TwoKacMoodyAlgebras (main), GeometricKLRAlgebras, TensorProductAlgebrasAndKnotHomology, BMWAlgebras (open); nothing shared. The change adds no object; the ownership stated in the previous review stands.

Source independence: changed passages only; 5 passages compared with 3 sources (BKW §§4.1–4.3, GDN §§3.4–3.9, Brundan–Kleshchev *Degenerate analogue* §2.3), none shared beyond formulas and notation; largest share GDN, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–4 build the block isomorphism of Brundan–Kleshchev (2009), the graded Specht modules of Brundan–Kleshchev–Wang (2011), the graded cellular bases of Hu–Mathas (2010) and the graded form of Ariki's theorem (Ariki 1996; Brundan–Kleshchev 2009), the generalized Lascoux–Leclerc–Thibon conjecture; README Summary and GDN §§5.1–5.5, read.

Scope: mainstream mathematics — headline targets in Brundan–Kleshchev, Invent. Math. 178 (2009); Brundan–Kleshchev, Adv. Math. 222 (2009); Hu–Mathas, Adv. Math. 225 (2010); Brundan–Kleshchev–Wang, J. reine angew. Math. (2011); the source added, Brundan–Kleshchev, Math. Z. 266 (2010), verified from its Crossref record. No cited author is the pull request's author.

## Not verifiable

- Lusztig's book §§24.1 and 27.3 (§3.4): cited only through GDN §3.9, which was read; the book was not opened.
- Whether the reader of *Needs:* lines keeps `KacMoodyPartII §5.5` once this roadmap has a section 5.5 could be tested only through the roadmap-level edge count (unchanged on a copy with such a section), since KacMoodyPartII is cited elsewhere too; the line is now in the form that reader is specified to keep.

Automatic checks set aside as false positives: the section check reports the two citations of GeometricKLRAlgebras (§3.6 in the *Needs:* line of §3.4, §6.2 in that of §4.1) as naming no roadmap, because it looks only at main; GeometricKLRAlgebras is the new roadmap of the open pull request this pull request declares as its supplier and places before itself in the merge order, and both sections exist at its head and state what is used.

## Source issues

- none

## For the human reviewers

- none
