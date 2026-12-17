# FIX-DESIGN-EntropyProfilesAndGaussianModelsPartII~3

One review: REV-DESIGN-EntropyProfilesAndGaussianModelsPartII~2. It has one finding (F01) and two small corrections (C01, C02). All three are applied. Its "For the human reviewers" section (scope, licence, supply, ownership, the binary seed model) lists no finding, and nothing was changed for it.

## F01 (P2) — applied

Summary: "carry the steps of F x to those of F(g·x)" → "… for every path x in Q". 9.1 API: "φ_g((F x)_b) = (F(g·x))_b" → "… for finitely supported x". Same pattern: the Check of 8.5 (README and `plan.json` test `disjoint_renaming`): "x on a set disjoint from I" → "x with Q(x) on a set disjoint from I".

## Evidence for F01 and its pattern

8.5 proves φ_g((F x)_b) = (F(g·x))_b only when Q(x). Off Q, F is unconstrained. The reviewer's witness refutes the unrestricted form: Q = {zero}, F(x₀) = const_1 with g·x₀ ≠ x₀, and the step at level 1/2 has rank 1 against rank 0.

The old Check of 8.5 also fails off Q. In a represented Gaussian model, let g swap two halves of I and put F x := F y, with y finitely supported on one half. Then φ_g carries (F x)_b to (F(g·y))_b, which is independent of (F y)_b, so the two differ (computation in the table below).

5.1 and 5.2 already say "finitely supported" and were not changed.

## Small corrections

- **C01** applied. At 4.1's source line, "The source states 4.1–4.3 for the mixed alphabet with this bin. The statements for every alphabet …" → "The source states 4.1 and 4.3 for the mixed alphabet with this bin, and 4.2 for every alphabet. The statements of 4.1 and 4.3 for every alphabet …". This now agrees with 4.2's own source line: the 4.2 statement in AAC26, SRI/SetoidComap.lean, holds for every N′ and every filtration on I.
- **C02** applied. Under "Downstream consumers":
  - ArakelovDegreesOnArithmeticGaussianGeometries Part II: "5.1–5.3" → "5.1–5.4".
  - PrimePowerFiltrationSystems: "with 5.2 and 5.3" → "(5.1) with 5.2–5.4".

  The numbering table sends §10(a) to 5.3 and 5.4. The `plan.json` consumers and the consumers paragraph of `target.md` both give §§10, 10(a), 10(b) for both roadmaps, which is 5.1–5.4. All three places now agree.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary rigidity, last sentence (restricted to x in Q) | Q = {zero}, x = zero; reviewer's x₀ ∉ Q | x = zero: steps of const_0 are W (t ≤ 0) and 0 (t > 0) on both sides, and φ_g fixes them. x₀ is not in Q, so it is not covered. Q(x) ⇒ Q(g·x) by base 8.5, as the route of 8.5 needs | holds | restricted |
| Same sentence without the restriction | F(x₀) = const_1, F = const_0 elsewhere | step at level 1/2: rank 1 (W) against rank 0 (0) | false | — |
| 9.1 API (finitely supported x) | Q = finitely supported filtrations (closure conditions by base 8.5); x₀ not finitely supported with F(x₀) = const_1 | x₀ is excluded by the restriction; on finitely supported x this is 8.5 with Q = finitely supported | holds | restricted |
| 8.5 Check (with Q(x)) | g a renaming on I, x with Q(x) on a disjoint set | g·x = x (base 4.4, bullet 5), so φ_g((F x)_b) = (F(g·x))_b = (F x)_b | holds | Q(x) added |
| 8.5 Check without Q(x) | represented Gaussian model (9.1), Q = finitely supported. I = I₁ ⊔ I₂, g a renaming on I swapping I₁ and I₂, y ≠ zero finitely supported on I₁. x not finitely supported on a set disjoint from I, with F x := F y (F is unconstrained off Q) | φ_g((F x)_b) = (F(g·y))_b. By prod, the steps of F y and F(g·y) are independent. At b > 0 with p = P(‖y‖Z ≥ b) ∈ (0, 1) (8.1(b)), the meet has rank p² < p, so (F(g·y))_b ≠ (F y)_b = (F x)_b | false | — |
| 4.1 source line (C01) | 4.2's source line; SetoidComap statement for general N′ | 4.2's statement uses only the coordinate maps A, A′ of 2.2, with no bin, so it is general in the source | consistent | reworded |
| Consumers (C02) | numbering table rows §10 → 5.1, §10(a) → 5.3, 5.4, §10(b) → 5.2 | §§10, 10(a), 10(b) → {5.1, 5.2, 5.3, 5.4} = 5.1–5.4 | consistent | 5.1–5.4 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.5 Check | EntropyProfilesAndGaussianModels 4.4 | yes (board main) | yes | "a renaming on I fixes every filtration on a set disjoint from I" |
| 8.5 (used by the Summary sentence) | EntropyProfilesAndGaussianModels 8.5 | yes (board main) | yes | closure conditions include Q(g·x) for g ∈ 𝒢, and Q(x) ⇒ finitely supported |
| 9.1 API | EntropyProfilesAndGaussianModels 8.5 | yes (board main) | yes | finitely supported filtrations satisfy the closure conditions |

No other cross-roadmap citation was added or changed. The consumer paragraphs name planned roadmaps and are not suppliers.

## Checks run

Dependency check, after the last edit:

    candidate: EntropyProfilesAndGaussianModelsPartII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartII (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 132 edges, 0 problem(s)

No UPWARD or CYCLE line.

`design/plan.json` parses as JSON after the edit. A design has no `Suggested.lean`, so no `#check` elaboration applies this round. No gate failures were listed.

## For the maintainer

- No section was renamed or renumbered, and no name was added or removed. Citations from other roadmaps are unaffected.
- `sources.toml` was not changed. No new source was cited.
- Ownership against open pull requests: no new object was introduced, so no new search was needed. The review's overlap check stands: Layer 6 is stated here only.
- The review's scope warning (all headline targets rest on AAC26 alone) and its licence and supply remarks are for the human reviewers. This round does not touch them.
- The plan's one `gaps` entry (`closed-system-realisation`) names this roadmap as its supplier (Layer 6). `additions.json` is not among the files this job may edit, so its record is left to the worker.
