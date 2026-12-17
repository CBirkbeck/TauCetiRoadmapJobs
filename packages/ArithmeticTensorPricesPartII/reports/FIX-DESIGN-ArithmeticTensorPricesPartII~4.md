# FIX-DESIGN-ArithmeticTensorPricesPartII~4

Repair of the findings of REV-DESIGN-ArithmeticTensorPricesPartII~3 (one finding, four small corrections, one format note). Files changed: `packages/ArithmeticTensorPricesPartII/design/README.md` and `packages/ArithmeticTensorPricesPartII/design/plan.json`; `sources.toml` is unchanged (no new source).

## F01 (P2) — applied

8.1, Compression bullet: "a patch without legs in which each state of b marked vertices carries a bit" → "a patch without legs, with terminals 0, …, b − 1 marked at its vertices, at most one at each vertex, whose map is a connected disk in which every terminal lies at exactly one vertex, whose dart at port 0 is a stub, with these stubs on the boundary in the order of the terminals; each state of a vertex carries a bit".

Evidence: `Slab` has the field `panel : G.Panel terminal` (OAI26lib, Diagonal/GrammarSpec.lean; worker extraction line 44), and `Panel` asks connectedness, one vertex per terminal, a stub at port 0 of each terminal and the disk identity with these stubs as boundary, in terminal order (Diagonal/Disk.lean, extraction lines 79–84). `HasCompression` quantifies over `Slab`s only (GrammarSpec.lean, lines 117–123). The reviewer's instance (ports 0 and 1 of the terminal paired) now fails the hypothesis: port 0 is not a stub. A slab with two components fails it too, since it is not connected.

Same pattern found once more, in the same group of definitions. The patch bullet said "darts at the vertices", with no number of darts. The library's `Map` has the four ports `Port := Fin 4` at each vertex (Diagonal/Map.lean, lines 28–37), and `LocalRule.msg` has the type `state → Port → ℕ × ℕ` (Diagonal/PatchLocal.lean, line 504). So the patch rule and input (b) were stated for more patches than the modules cover, and "port 0" in the slab sentence had no meaning. The change: "given by darts at the vertices" → "given by four darts at each vertex, at the ports 0, 1, 2, 3". This now agrees with the Kits bullet ("a map with four darts at each vertex"). The route of 8.1 uses (b) and (c) only through their statements, so it needs no change. In plan.json the `CompressionProperty` and `PatchRule` statements were updated to match.

## C01 (small correction) — applied

8.2, step 3: before "Put P = cost(𝒱) − δ/2", one sentence is added. A block discount with p ≥ 1 has δ ≤ cost(𝒱) (library: delta_le). The reason: V^⊗|H| has an entry equal to 1, which is not (p|H|)-close to 0. So F_1 is nonempty, and one of its words gives 0 ≤ Σπ ≤ (cost(𝒱) − δ)|H|, because UP ≥ 0 by definition (SpectralPointsOfPlacedTensors 6.1). Hence P ≥ δ/2 > 0.

Pattern: the Check "Matrices at two points" of 7.2 divides by ℓ = ‖a − b‖. It now reads "ℓ > 0".

## C02 (small correction) — applied

5.2, trajectory paragraph: "a nonempty set x(n) of placed tensors over ℂ with legs in S" → "…with legs in S, up to relabelling of indices". The plan.json `Trajectory` entry was updated to match. 5.2's modular functionals and 8.4's objects already take classes, and 5.4 and the baskets of 8.2 use the trajectories of 5.2, so no other place changes.

## C03 (small correction) — applied

2.4, step 4: "those of the places of ℚ(x) above v raised to t" → "for x ∈ A and F ⊇ ι(K)(x) … the restriction of u_(F,v) to the number field ι(K)(x) extends |·|_v^t, so it is the t-th power of one of the finitely many places of ι(K)(x) above v". The F with F ⊇ ι(K)(x) form a tail, and the ultrafilter contains every tail.

## C04 (small correction) — applied

3.3, Check "A trivial wire": the Check now takes q = 1 and adds the hypotheses "a and the legs of T lie in a set S with V₁(S) ≤ w, and #X ≤ p^D". It also adds that for D ≥ 1 the size condition holds for every large p, and that for D = 0 and #X ≥ 2 it fails for every q, so (recover) says nothing. The plan.json test `trivial_wire` was updated to match.

## N01 (format note) — applied differently

2.2, second Check. The lower bound is taken from a supplier theorem instead of from a geometric price over ℂ (9.1) or from averaged cut prices. E_ab(4) has rank 4 between its legs, so the two-site rule (SpectralPointsOfPlacedTensors 6.4, (R10)) gives UP_ℂ(E_ab(4)) = 3·log₂ 4 = 6. The Check now says "every geometric price H over ℂ has H(E_ab(4)) = 6", so it no longer assumes such a price exists. 2.2's *Needs* already lists SpectralPointsOfPlacedTensors 6.1–6.4. plan.json test `upper_bound_on_wire` was updated to match.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (Check) | SpectralPointsOfPlacedTensors 6.4 (R10) | open head | yes | UP(T) = d(a, b)·log₂ rank T for legs at a and b |
| 8.2 step 3 | SpectralPointsOfPlacedTensors 6.1 | open head | yes | UP(T, x) is an infimum over p ≥ 0, so UP ≥ 0 |
| 8.2 step 3 | ArithmeticTensorPrices 7.1, 3.1 | board design (read from the board history) | yes | discount: z_λ, π_λ ≥ UP(z_λ), F_k, (pk\|H\|)-closeness; P-closeness with \|e\| ≤ 2^(−P) |
| 8.1 | OAI26lib Diagonal/GrammarSpec.lean, Disk.lean, Map.lean, PatchLocal.lean | cached module texts | yes | Slab.panel, Panel, Port := Fin 4, LocalRule.msg |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.1 slab | one vertex, terminal 0, ports 0 and 1 paired; two components; one vertex with four stubs, terminal 0 | port-0 dart not a stub; not connected; connected, port-0 stub, boundary [(v, 0)] | excluded; excluded; a slab | F01 |
| 8.1 patch | vertex with five darts | not a `Map` (Port = Fin 4) | no longer a patch | pattern of F01 |
| 8.2 step 3, δ ≤ cost | p = 1, \|H\| = 1: 1 against 0; p = 0; cost = 2, δ = 3 | \|1 − 2g\| ≥ 1 > 1/2 for every g ∈ ℤ[i]; 1 = 2⁰·1 + 0 is 0-close to 0; 0 ≤ (2 − 3)·\|H\| < 0 | F_1 ≠ ∅ needs p ≥ 1, which the route has; no discount with δ > cost | C01 |
| 7.2 Check, ℓ | a = b | ℓ = 0, w = 0, N·2^(−gn/0) undefined | ℓ > 0 needed | pattern of C01 |
| 5.2 trajectories | T ⊗ U against U ⊗ T; ⟨1⟩ ⊗ T | index sets I × J and J × I; {∗} × I ≅ I | equal as classes; relabelling is restriction by permutation matrices (entries 0/1), so ≤ and the size bounds respect classes | C02 |
| 2.4 step 4 | K = ℚ(√2), x = √3, v above 23 | ℚ(√3) does not contain √2; 2 ≡ 5², 3 ≡ 7² mod 23, so ℚ(√2, √3) has 2 places above v, \|√3\|_w = 1 | finitely many values over ι(K)(x) | C03 |
| 3.3 Check | D = 0, #X = 2; D = 1, #X = 4 | 2q² ≤ 1 for no q ≥ 1; 4·1 ≤ p for p ≥ 5 | says nothing; applies for large p | C04 |
| 2.2 Check | E_ab(4), d = 3 | rank 4, 3·log₂ 4 = 6; supply cost 6 | UP_ℂ = 6 without a price over ℂ | N01 |

## Checks run

Dependency check (after the last edit):

    candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
    depcheck: 38 roadmaps, 135 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name missing. plan.json parses as JSON; it keeps its 9 layers, 29 targets and no gaps. This is a design: there is no `Suggested.lean`, so no elaboration and no `#check` comparison was run.

## For the maintainer

- No supplier addition and no new source. No name that another roadmap cites has changed.
- Ownership is unchanged by this round: no new construction was added.
- The review's question for the author (are compressions of non-disk slabs wanted?) is answered by the change: no section uses them. The slabs of Phase A come from patches and are panels.
