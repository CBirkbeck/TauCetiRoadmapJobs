# FIX-DESIGN-LocalCertificationOfGraphProperties~2: repair of the design review

Files changed:
- `packages/LocalCertificationOfGraphProperties/design/README.md`
- `packages/LocalCertificationOfGraphProperties/design/plan.json`
- `packages/LocalCertificationOfGraphProperties/sources.toml`

All three findings were right, and so were the three small corrections and the two format notes. All are applied. Nothing is disputed and nothing is marked not actionable.

## F01 (P2) — applied

The review's instance holds. Take F = the cycles, P = "n is odd", r = 1 and n = 10000. Then s(n) = 0, the left side is 2^6 = 64 and the right side is (2/3)·100 ≈ 66.7, so the bullet as written fails.

The Summary bullet changes from "for n ≥ 4r + 3, with q = 2 …" to "for n ≥ 4r + 3, with n odd for the first two properties, and q = 2 …". It now agrees with 3.5 and with filed §9(b).

Pattern: the working form in 3.5 ("if β ∈ ℕ and every n-cycle of the property …") had the same gap, because its hypothesis is empty at an even n. It now reads "The working form, for the same n: …".

The 3.5 Check at n = 2^20 used an even n for q = 1, which is valid only for (iv). It now uses the odd n = 2^20 + 1 (right side ≈ 682.7, so s(n) ≥ 4 in (i), (ii) and (iv)). A negative-control Check is added: for (i) at an even n, s(n) = 0, and at r = 0 the bound 4 > (2/3)√n fails for every even n ≥ 36. plan.json's 3.5 tests are updated to match.

## F02 (P2) — applied

The review is right. 3.2's "closed under lifts" is read through graph coverings, and these ignore the ports. So a property that reads the ports can have a scheme without being closed under lifts.

The Layer 3 opening changes from "with port numbers only, exactly the properties closed under lifts have one" to "with port numbers only, every property closed under lifts has one".

The review's instance is added to 3.2 as a negative-control Check (and to plan.json's 3.2 tests):
- P = "port_v(u) = port_u(v) on every edge" has a one-label star scheme that reads no identifier.
- The alternately numbered 4-cycle is in P. The 4-cycle with port 0 back and port 1 forward is not: v₀v₁ has port 1 at v₀ and port 0 at v₁.
- The identity map is a covering (`SimpleGraph.Hom.IsCovering`) that makes the second a lift of the first, so P is not closed under lifts.

The partial converse (for properties that do not depend on the port numbering) is not added as a target; doing so would widen the scope.

Pattern: no other "exactly"/"iff" sentence promises an unproved direction. The README's only other one-way characterisation, 1.8(b), has both directions, from 1.8(a) and 1.8(b). plan.json has no such sentence.

## F03 (P2) — applied

The review is right. P ⊆ F and the graphs of F are connected, so a disconnected D is not in P. The clause "the graph of D is connected" therefore follows from D ∈ P.

Old Check: "D = (path 1 – 2) ⊔ (isolated vertex 7) lies in P".

New Check: the clause follows from D ∈ P. It is needed when the last clause is read through a predicate Q on all descriptions, with P = Q ∩ F. For Q = "at least three vertices", D satisfies Q and passes every other condition at both vertices, so without the clause the path would be accepted.

plan.json's 3.1 test is updated to match. No other Check claims that an object outside F lies in P.

## Small corrections and format notes

- **C01, applied.** In 1.5, "As P is closed under isomorphism it suffices to range over instances on [n]" now reads "For a verifier of radius r, a star verifier or a local test it suffices to range over instances on [n], as P is closed under isomorphism and such verifiers carry accepted labellings along isomorphisms (API below)". The review's instance is right: take P = F and a verifier that depends on the vertex type; the two suprema then differ.
- **C02, applied.**
  - "3.4" is removed from GoosSuomela2016 `cited_for` in `sources.toml`.
  - plan.json's 3.4 locator is now `{"source": null, "where": "written here (…)"}`, matching the README.
  - Witness: [GS] Sect. 5.3 applies the Bondy–Simonovits theorem to a colour class (GoosSuomela2016 lines 560–565, printed p. 15) and has no four-cycle count.
  - `sources check`: 0 problems.
- **C03, applied.** The Conventions bullet *Formal statements* now also covers the other two headlines:
  - the working form of 3.5, with instances with identifiers (1.1), views of radius r (1.3) and verifiers of radius r (1.5) as definitions;
  - 4.8(a)–(c) for every sum scheme, with sum schemes (4.6), masked environments (4.7) and the systems of 4.8 with their test as definitions.

  Both are statable at the pins:
  - `SimpleGraph.induce`, `SimpleGraph.Iso`, `SimpleGraph.edist`, `Real.sqrt` and `Finset.sum` over an `AddCommMonoid` carry them;
  - the working form avoids the ℕ∞ supremum.

  No new backticked name is introduced; the package stage names the definitions.
- **N01, applied.** The Scope sentence now reads "non-3-colourability ([GS] Theorem 6.4) and … trees with a fixed-point-free automorphism ([GS] Theorem 6.3)". Witness: GoosSuomela2016 lines 739 and 756. This is also the attribution of the filed "Not in this roadmap".
- **N02, applied, and the pattern repaired.** At the Mathlib pin 9a422c5:
  - `SimpleGraph.completeBipartiteGraph` is in `Mathlib/Combinatorics/SimpleGraph/Basic.lean` (line 155) and now has that path.
  - `SimpleGraph.Free` is in `Copy.lean` (line 372).
  - The first contracts bullet had the same slip: it attached `Connectivity/Connected.lean` to `SimpleGraph`, `Adj`, `neighborSet` and `edgeSet`, which are in `Basic.lean`, and to `Walk`, which is in `Walk/Basic.lean`. Each now has its own path.

  Every other path in the Mathlib and Tau Ceti contracts was checked at the pins and is correct: `Metric.lean`, `Maps.lean` (`induce` line 313, `Iso` line 411), `Finite.lean`, `Acyclic.lean`, `CycleGraph.lean`, `Coloring/Vertex.lean`, `Bipartite.lean` (`IsBipartite` line 288), `Extremal/Zarankiewicz.lean`, `Algebra/Order/Chebyshev.lean` (line 143), `Logic/Function/Basic.lean` (line 1032), `Quiver/Covering.lean` (line 105), Tau Ceti `Covering.lean` and `RotationMap/Basic.lean`.

## Answer to the question for the author

The question asks whether the bit counts of 3.1 and 3.2 need N fixed. They do not:
- A label size bounds the length of the longest label. The verifier may be any function of what it reads, so it only needs an injective encoding of descriptions into bit strings within those lengths.
- Assign each description a budget ℓ(D) = n⌈log₂ N⌉ + n(n − 1)/2 + n⌈log₂ #X⌉, with N = 2^w its least power-of-two identifier bound. For each ℓ, at most Σ_n 2^ℓ/n! < (e − 1)·2^ℓ ≤ 2^(ℓ+1) − 1 descriptions have budget at most ℓ, and 2^(ℓ+1) − 1 is the number of strings of length at most ℓ. So encoding in increasing order of budget succeeds.
- For 3.2 the budgets m(m − 1)/2 + ⌈log₂ m⌉ are distinct, and Σ 2^(budget) ≤ 2^(ℓ+1) − 1, so the same argument applies.

No text changed for this.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary lower bounds, with "n odd for the first two" | (i) on F = cycles at n = 10000, r = 1; (i) at n = 7, r = 1; (iii) at n = 8, r = 1 | excluded (even); 7 ≥ 4r + 3 = 7, blocks ⌊7/2⌋ = 3 = 2r + 1 and 4; blocks 4 and 4 ≥ 3, glued 16-cycle with two marks | holds | F01 |
| 3.5 working form "for the same n" | (i), n even, β = 0, r = 0 | hypothesis empty; 4 > (2/3)√36 = 4 false | scoping needed | F01 pattern |
| 3.5 Check, n = 2^20 + 1 | r = 0, q = 1 | √1048577 ≈ 1024.0005, (2/3)· ≈ 682.67; 4^4 = 256 < 682.67 < 1024 = 4^5, so s ≥ 4 | holds | Check replaced |
| 3.5 Check, even n | (i), r = 0, n = 36 and n = 38 | s = 0; 4 > 4 false; 4 > 4.11 false | fails, as intended | negative control added |
| 1.5 restriction to [n] | P = F, verifier accepting all on vertex type [n] and only nonempty labels elsewhere; radius-r verifier with an isomorphism e | suprema 0 and 1 for n ≥ 1; views at v and e(v) isomorphic with λ∘e⁻¹, same least size | the clause on the kind of verifier is needed | C01 |
| Layer 3 opening | 3.2's statement | closed under lifts ⇒ scheme (3.2); converse refuted below | holds as one direction | F02 |
| 3.2 Check, converse | C₄ with edge ports 0, 1, 0, 1 at both ends; C₄ with port 0 back and port 1 forward | first: every vertex has ports {0, 1} and every edge has equal ends, so it is in P; second: v₀v₁ has ports (1, 0), so it is not in P; the identity is surjective and bijective on neighbourhoods | P has a scheme and is not lift-closed | Check added |
| 3.1 Check | path 1 – 2, D on {1, 2, 7} with edge 12; Q = "≥ 3 vertices" | at 1: neighbour 2 holds D, N_D(1) = {2} = id(N(1)), Q(D) holds (3 vertices); same at 2; path has 2 vertices, so it is not in P; with the clause, D is disconnected and rejected | holds | F03 |
| C03 statability | 3.5 working form; 4.8 for a sum scheme | carriers at the pin: `SimpleGraph.induce` (Maps.lean 313), `SimpleGraph.Iso` (411), `SimpleGraph.edist` (Metric.lean); 4.6 (U)/(S) as fields quantifying over finite types | statable | plan stated |

## Checks

Dependency check (`gate --candidate`), exit 0:

```
candidate: LocalCertificationOfGraphProperties is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 71 roadmaps, 241 edges, 0 problem(s)
```

Section check (`gate --sections`), exit 0:

```
sections: 0 finding(s) against 2cf5cc986ed6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other runs:
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The worker's earlier lead `IsDFSForest.isAncestor_iff` is declared in GraphSearchStructure's Lean file, as the review also says.
- `sources check sources.toml`: 0 problems.
- `plan.json` parses as JSON.
- No gate failures were listed for this round.

## For the maintainer

- No name that other roadmaps cite changed, and no section id changed.
- The C03 decision commits the package stage to state 3.5 (working form) and 4.8 (for every sum scheme) in `Suggested.lean`, with the definitions named in the Conventions.
- plan.json's 3.4 locator now has `"source": null` because the README writes the count itself. No other plan entry has that form.
- No suspicious text was found in the review.

## Beyond the filed text

- A negative-control Check in 3.2: a property with a scheme that is not closed under lifts.
- A negative-control Check in 3.5: why (i) and (ii) take n odd.
- The Conventions now plan Lean statements for 3.5 (working form) and 4.8.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §2 preamble (label size) | 1.5 | reworded, as before. The filed definition is unchanged; only the design's added remark on restricting to [n] gained the condition on the kind of verifier. |
| §8(a) | 3.1 | same. The corrected Check was added by the design; the filed Check is unchanged. |
| §8(b) | 3.2 | reworded, as before. A Check was added. The Layer 3 opening no longer says "exactly", a word the filed text never had. |
| §9(b) | 3.5 (and the Summary) | reworded, as before. The Summary now carries the filed "(n odd in (i) and (ii))". The design's working form is scoped to the same n, and the design's numeric Check uses an odd n. The filed statement is unchanged. |
| Not in this roadmap | Scope and ownership, last paragraph | same. The theorem numbers now match the filed "GS Theorem 6.4" (non-3-colourability) and "GS Theorem 6.3" (trees). |
