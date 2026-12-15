# Review of FiniteGraphConnectionEnergies (pull request #5421 at 5e76a4e)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired: the README now states its objects, hypotheses and conclusions, and `Suggested.lean` states the eight headline theorems on Mathlib's carriers. I recomputed every identity, constant, sign and Check (the two factors of eight, the degree budget, both criteria, the walk-product laws, both extension theorems, the colour swap) and found them correct. There are three small corrections and two format notes, none blocking. The scope is left to the human reviewers: the results rest on an unrefereed deposit by the author and its Lean companion, neither of which I could read from a legal place.

## C01 — The README's results carry locators into the Lean companion only; the paper's equation numbers are in the pull-request description and will not survive the merge

A reader of the merged README who wants the paper's statement of, say, the factor eight or the parity-twisted kernel finds only "[C1]"–"[C4]", which point at Lean declarations in a repository; the paper itself is cited once, with no locator (References, line 167). The description already has the table (§1 (1), (3), (4), (5); §2 (7); §3 (15), (16), (17); §6 (35), with pages). Putting each number at its claim in 1.2, 1.3, 1.4, 2.2 and 2.3, next to the companion reference, would make the README self-sufficient. I could not read the deposit, so I have not checked these numbers.

## C02 — `bipartite_swap` assumes `IsLinkFamily G A`, but the exchange holds for every family `A`

The hypothesis suggests that unitarity or skew reversal enters, and neither does. For adjacent `i, j` exactly one of `F i, F j` is negated, so `F i − A i j * F j * (A i j)ᴴ = ±(D i + A i j * D j * (A i j)ᴴ)` for arbitrary matrices `A i j`, and the two norms agree by `norm_neg`; both sign cases elaborate as one-line examples at the pin. Either drop `hA` from the signature (line 104), or keep it and say in 2.3 that the link conditions are not used.

## C03 — The README does not say what the results are for

No sentence names a later theory, a roadmap or a published result that uses the two energy identities or the extension theorems; "Scope and ownership" (line 146) only says that Bass formulas and "applications to projectors or arithmetic" are outside. One sentence would do: for instance that `E₋` is the quadratic form of the graph connection Laplacian for the conjugation action on Hermitian matrices (the reference to Bandeira, Singer and Spielman already supports this), and which statement a user of the library is expected to quote.

## N01 — None of the thirteen Lean names appears in the README

The README writes `E₋`, `E₊`, `H`, `W(p)`; the Lean file writes `minusEnergy`, `plusEnergy`, `assembled`, `walkProduct`, and the eight theorems have names the prose never uses. Naming each declaration once at its statement (1.1, 1.2, 1.3, 1.4, 2.1, 2.2, 2.3) lets a reader match the two.

## N02 — The *Needs:* line of 1.1 omits the Frobenius-norm input its isometry claim uses

1.1 proves that `Tᵢⱼ` preserves the Frobenius norm, which is the unitary-conjugation invariance of `TauCeti.Analysis.Matrix.Frobenius`; the line lists Mathlib only, and the Tau Ceti module first appears under 1.2.

## Verified sound

Previous findings at this head: R01 repaired (lines 55–107 of `Suggested.lean`: eight sorried theorems on `SimpleGraph`, `blockDiagonal`, `unitaryGroup`, `IsStarNormal`, `Walk`); R02 repaired (Conventions lines 17–25; "E₋ = (1/2) ∑ᵢ ∑ⱼ adjacent to i ‖Dᵢ − Tᵢⱼ(Dⱼ)‖²"; the two chains of 1.4; both kernels in 2.2; scalar comparison in 1.4); C01, C02, C03 repaired; C04 partly (C01 above); N01–N03 repaired.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `A∗ = −A`; `AⱼᵢAᵢⱼ = −I` (Check) | block (i,j) of `A∗` | `(Aⱼᵢ)∗ = −Aᵢⱼ`; `−Aᵢⱼ∗Aᵢⱼ = −I`; conjugation by `−I` is the identity | true | none |
| 1.1 `Tⱼᵢ = Tᵢⱼ⁻¹`, edge reversal | `Aⱼᵢ = −Aᵢⱼ∗` | `TⱼᵢX = Aᵢⱼ∗XAᵢⱼ`; `‖Dᵢ ∓ TᵢⱼDⱼ‖ = ‖Dⱼ ∓ TⱼᵢDᵢ‖`, any complex blocks | true | none |
| 1.2 `self_commutator_energy` | general block; scalar edge (2,3), link 1 | `HH∗−H∗H = 2(AΔ−ΔA)`, block `2(TᵢⱼDⱼ−Dᵢ)Aᵢⱼ`; `4·2·E₋`; edge: 8 = 8·1 | true | none |
| 1.2 `square_energy` | same | `H²−(H∗)² = 2(ΔA+AΔ)`, block `2(Dᵢ+TᵢⱼDⱼ)Aᵢⱼ`; edge: 200 = 8·25 | true | none |
| 1.2 Lean `minusEnergy`, `plusEnergy` | ordered sum over `G.Adj`, halved | each edge twice, halved: one term per edge; empty `V` or `n`: 0 | agrees with README | none |
| 1.3 `degree_budget` | arbitrary complex `D`; scalar edge; edgeless | parallelogram: `2‖Dᵢ‖²+2‖Dⱼ‖²` per ordered pair, halved: `2∑deg·‖D‖²`; 1+25 = 26 = 2(4+9); 0 = 0 | true without Hermitian | none |
| 1.4 `normal_iff_parallel` | `H∗ = Δ − A` needs `D` Hermitian; edgeless | normal ⇔ `E₋ = 0` ⇔ each term 0; edgeless: `H = Δ` Hermitian | true | none |
| 1.4 `hermitian_square_iff_antiParallel` | edge `(d, −d)`, unit link `u` | `(H²)∗ = (H∗)²`; `H² = (d² − 1)I` | true | none |
| 1.4 scalar specialization | `n` a point, `d` real | `E₋ = ∑_edges (dᵢ−dⱼ)² = dᵀLd`, `E₊ = ∑(dᵢ+dⱼ)² = dᵀQd` | true; matches GraphSpectra §1.1 | none |
| 2.1 `walkProduct` and its five laws | `nil`; one step `b→v`; reverse of `k` steps | `1`; `walkProduct A p * A w u` gives `Aᵥᵦ`; reverse: `∏(−A∗)` reversed `= (−1)^k W∗` | true; Lean order = README order | none |
| 2.1 `T`, `S` compose and invert | append, reverse | `T(pq) = T(q)T(p)`; `S(rev p) = (−1)^k T(p)⁻¹ = S(p)⁻¹` | true | none |
| 2.2 `parallel_extension` | scalar triangle; `X` not Hermitian; empty fibre | triangle: every real `X` fixed, constant field unique; `hX` needed (right side false otherwise); `n = ∅`: `0 ↔ F = 0` | true | none |
| 2.2 `antiParallel_extension` | scalar triangle; scalar single edge | triangle: 3-loop gives `X = −X`, only 0; edge: all loops even, `F = (X, −X)` | true | none |
| 2.2 well-definedness of extension | walks `p, q` from `b` to `v` | `S(rev q)S(p)X = S(p·rev q)X = X`, so `S(p)X = S(q)X`; appended edge gives `Fᵢ = −TᵢⱼFⱼ` | true | none |
| 2.3 `bipartite_swap` | edge (2,3) → (2,−3); arbitrary `A` | `E₋: 1 → 25`, `E₊: 25 → 1`; `‖−X − AYAᴴ‖ = ‖X + AYAᴴ‖` for any `A` | true; `hA` unused | C02 |
| `IsLinkFamily` determines its object | `i = j`; non-edge; wrong model `Aⱼᵢ = +Aᵢⱼ∗` | diagonal: `Aᵢᵢ = 0` consistent; Hermitian reversal gives `H` Hermitian, defect 0 ≠ 8 on edge (2,3) | excluded by Check of 1.4 | none |
| one-tactic probe, 8 theorems | `rfl`, `simp` with the definitions unfolded | none closes | no padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | GraphSpectra §1.1 | on main, heading and anchor as linked | yes: `uᵀLu = ∑(u_x − u_y)²`, `uᵀQu = ∑(u_x + u_y)²` over any commutative ring | none |

- Downstream use: energy identities and normality criterion, 7 clauses: finite simple graph → Mathlib `SimpleGraph`, `Fintype`; Hermitian complex fields → Conventions, `Matrix.IsHermitian`; links → 1.1, `IsLinkFamily`; `H` → 1.1, `assembled`; `E₋`, `E₊` → 1.2; Frobenius norm → Mathlib `Matrix.Norms.Frobenius`, Tau Ceti `Matrix.UnitaryGroup.frobenius_norm_conj`; normality → `IsStarNormal`.
- Downstream use: kernel theorems, 5 clauses: connectivity → `SimpleGraph.Connected`; walks → `SimpleGraph.Walk`; `W` → 2.1, `walkProduct`; parallel and anti-parallel fields → 1.4; evaluation equivalence → 2.2 (Lean: unique extension; a scratch statement as `≃ₗ[ℝ]` between two `Submodule ℝ` carriers elaborates, needing no further hypothesis).
- Source locators checked against the text: 1 of 10 (Bandeira–Singer–Spielman, display preceding (1.4), read in arXiv:1204.3873v2 §1.3, BSS line 200); the nine companion locators could not be read.
- Library declarations opened at the pin: `TauCeti/Analysis/Matrix/Frobenius.lean` (`frobenius_norm_sq_eq_sum_norm_sq`, `UnitaryGroup.frobenius_norm_mul_left`, `_mul_right`, `_conj`); `TauCeti/Combinatorics/SimpleGraph/Cohomology/Holonomy.lean` (`SimpleGraph.Walk.holonomy`, coefficients `[CommGroup A]`, as the scope paragraph says).
- Cross-roadmap citations resolved: 1 supplier (GraphSpectra §1.1, on main); CoboundaryExpansion's description in the scope paragraph agrees with its README on main.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (8); no `set_option`, no sorried data; the 13 elaborated types compared with the README: `assembled` drops `Fintype` binders its body does not need, nothing else changed.
- Dependency check: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. Automatic checks: all passed.
- The title and description agree with the head (new roadmap, five definitions, eight theorems, supplier GraphSpectra §1.1).

Overlap check: read ProjectorGeometryAndQuantumGeometricTensor, CoboundaryExpansion, WeisfeilerLemanAndFractionalIsomorphism; nothing shared (CoboundaryExpansion owns inverse-reversing group cochains and triangle holonomy, not matrix fields or walk transport; no roadmap, open or on main, plans a graph connection Laplacian).

Source independence: 1 passage compared with 1 source (Bandeira–Singer–Spielman §1.3), none shared; largest share the Beasley Lean companion, 9 of 10 locators; its text and the deposit's table of contents could not be read, so wording and arrangement were not compared with them (by the description's own table the paper's §1–§3 equations are spread over both layers).

Research link: `E₋` is the quadratic form of the graph connection Laplacian (Singer–Wu, as defined in Bandeira–Singer–Spielman 2013, §1.3) for conjugation on Hermitian matrices; the headline identities themselves are stated only in Beasley's 2026 deposit. Rests on the README's references and the Bandeira–Singer–Spielman text.

## Not verifiable

- Beasley, *Non-Normality Is Connection Energy*, v15 (Zenodo): the host is in no licence class of the sources service; the equation numbers of the description's table were not checked.
- The Lean companion at b6d82acd ([C1]–[C4]): a repository host in no licence class; the four declaration lists and line ranges were not opened.
- Bandeira–Singer–Spielman at the linked author page: the fetch failed on the host's certificate; the arXiv version was read instead, and the journal's numbering was not compared with it.

## Source issues

- none

## For the human reviewers

- **Scope.** The headline results are cited only to a 2026 Zenodo deposit by the pull request's author and that author's Lean repository (README lines 167–179); the one refereed source (Bandeira–Singer–Spielman 2013) is cited for context on the edge sum only.
- **Licence.** `Suggested.lean` states results that README lines 170–179 attribute to named declarations of the companion repository; the description calls it dual MIT/Apache-2.0. I did not read the repository or its licence.
- **Not tested.** The source with the largest share of locators (the companion, 9 of 10) and the deposit could not be read: wording and arrangement were not compared with them.
