# FIX-DESIGN-WeakFactorizationOfBirationalMaps~3

This round repairs the design (`packages/WeakFactorizationOfBirationalMaps/design/README.md`, `design/plan.json`,
`sources.toml`) after the review REV-DESIGN-WeakFactorizationOfBirationalMaps~2. I checked all three findings
against the sources and repaired them. I applied the four small corrections and the two format notes; none is
disputed.

## F01 (P2) — applied

Changed (2.2): the Prove sentence now reads "inert ⇒ fiberwise inert ⇒ pointwise inert, and strongly equivariant
morphisms are inert; for locally Noetherian X and X′, fiberwise inertness is equivalent to …, and for f with
reduced fibres …". I added the review's instance as a negative-control Check. Plan 2.2 gained the hypothesis, its
statement and the test `non_noetherian_fixed_points`.

Evidence. Lemma 5.5.2 assumes locally Noetherian X and X′ (abramovich-temkin2018 line 1524). Its proof of
(iii) ⇒ (ii) uses finite generation of `B_l` over `B₀` (line 1548), and (iii) ⇔ (iv) uses Lemma 4.6.4, which is
stated for a Noetherian local algebra (line 809). The trivial implications and Remark 5.5.4 (i) need no
hypothesis, so they stay general.

I recomputed the instance. `B ⊗_A K = K` because `K/A` is torsion, and `B ⊗_A k = k` because `K/A` is divisible.
Every point is fixed, so special orbits go to special orbits. `X′^{𝔾_m} = Spec A` but `X^{𝔾_m} ×_X X′ = Spec B`.

Pattern sweep. 2.3 already assumes locally Noetherian. No other section uses Lemma 5.5.2. The other Lemma 5.x
results the README cites state no Noetherian hypothesis (lines 1188, 1226, 1353, 1470).

## F02 (P2) — applied

Changed (0.4): blowings up with boundary are "not necessarily separated". Their weak factorization is now a
chain of regular Noetherian blow-ups `V_i` of the `J_i`, the `ϕ_i` birational over X₂ with graph closures in
`V_{i−1} ×_{X₂} V_i`. For separated X₂ it is a weak factorization in the first sense, with `i₀ = 0`. I added
the doubled-line Check.

Evidence. abramovich-temkin2019 §1.2 (lines 42–69) has the `V_i → X₂` as blow-ups and assumes no separatedness.
In the review's instance, the closure of the diagonal of the line with doubled origin has four points over the
origins. It is not separated over X₂, so the old definition gave no factorization.

Pattern sweep. The 6.2 comparison with 6.1 (whose cobordisms are separated) now says "and separated X₂". The 8.5
route now says that its factorizations are of the first sense. The Summary, 7.3 and 8.4 need no change. Plan
0.4, 6.2 and 8.5 match.

## F03 (P2) — applied

Changed (6.4 route): "least d with `J·O_{B_I}(d)` generated, `B ⊆ P(π_*(J·O_{B_I}(d)))`" became "least n with
`J̃(n)` generated; `B ⊆ B_I ×_{X₂} P(π_*J̃(n))`, Segre into `P(E_I ⊗ π_*J̃(n))`; d = n + 1". Added: the weight
bound `[0, 2d]`, n stable under arrows, "d ≥ 1" in the statement, an `I = O` Check. Plan 6.4 matches.

Evidence. abramovich-temkin2019 Appendix A, Step 3b (lines 1718–1727) cites Hartshorne II.7.10(b), whose
embedding uses the Segre product with the base.

The weights stay in range: sections of `J̃(n)` are determined on the dense `ℙ¹_U`, where `O_{B_I}(1) = O(2)`, so
they have weights in `[0, 2n]`.

On `I = O` the repaired route gives n = 0, Ẽ = E_I, walls 0 and 2 and d = 1. This agrees with the Checks of 6.2
and 6.5.

## C01 (small correction) — applied

Changed (0.1, second item): "a composite … is one" became "compose as partial isomorphisms; proper birational
when `φ₁` is a morphism (closure in `X₁ ×_{X₂} Γ₂`), when `φ₂⁻¹` is, or when all are proper over a separated S".
Plan api `comp` matches. Layers 0–8 use only these cases or composites of partial isomorphisms.

## C02 (small correction) — applied

Changed: in the Summary's second headline, "every regular surjective morphism `X₂′ → X₂`" became "every regular
surjective morphism `X₂′ → X₂` of Noetherian quasi-excellent schemes".

## C03 (small correction) — applied

Changed: in the *Needs:* line of 4.2, "0.4 (normalized blow-up)" became "Conventions (normalized blow-up)". Plan
4.2 has no `target:0.4`, so it needed no change.

## C04 (small correction) — applied

Changed: in the second Check of 1.3, "The trivial action on `Spec k`" became "The trivial action of 𝔾_m on
`Spec k`". I checked WeightedBlowUps §0.5: for `μ_n`, `{0} ⊆ ℤ/n` has finite index, so that ring is periodic. The
plan test says so.

## N01 (format note) — applied

Changed (1.1, third item): "strongly equivariant exactly when it is the preimage of `D(g)` …, in particular when f
has degree zero" became "an equivariant open, strongly equivariant when f has degree zero (then the preimage of
`D(f) ⊆ Spec A₀`) but not in general (Checks)". This follows Example 5.1.6 (abramovich-temkin2018 lines 1174–1176).

## N02 (format note) — applied

Changed (1.1, third Check): the reason "connected" became "constant on the dense orbit and on the invariant opens
`{b ≠ 0}`, `{a ≠ 0}`, whose invariant functions are constants; so an affine map would make `ℙ¹_k` affine". The
4.3 Check, which refers to this one, is unchanged.

## Checks

- Dependency check (the brief's command, run on the final README):

      candidate: WeakFactorizationOfBirationalMaps is not in the merge order yet; checked as if placed after ToricWeakFactorization (the intake inserts it when its design is accepted)
      depcheck: 47 roadmaps, 184 edges, 0 problem(s)

  There is no UPWARD or CYCLE line, and no supplier citation was added.
- Plan validation (the worker's `validate_plan`) reports no problems: 9 layers, 35 targets, 74 tests (three
  new: 0.4 `doubled_line`, 2.2 `non_noetherian_fixed_points`, 6.4 `trivial_blowup`) and 3 gaps.
  `plan.json` is still `json.dumps(indent=2)` with no trailing newline.
- Citation resolver: it gives the same single lead as before, "ToroidalEmbeddings §§2.2". ToroidalEmbeddings is a
  design package on the board and in the merge order, and the section exists there. No Lean name was missing.
- `sources.toml` parses (13 sources). `cited_for` now records Lemma 5.5.2's hypothesis (abramovich-temkin2018) and
  the Segre reading of Appendix A, Step 3b (abramovich-temkin2019). No new source was needed, and
  `needs-references.toml` was not written.
- Suggested.lean: there is none at the design stage. So the `#check` comparison did not apply, and nothing was
  elaborated.
- Ownership: the repairs add no new object. Ownership against the open pull requests did not need a new check.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2, Noetherian equivalences | `B = A ⊕ K/A` over `k[t]_{(t)}`; `x ↦ x²` | fibres `K`, `k`; `X′^G = Spec A ≠ Spec B`; stabilizers trivial upstairs and `μ₂` below | fails without Noetherian; trivial implications hold | hypothesis, Check |
| 0.4, relative definition | doubled line over ℚ, `I = O`; `𝔸²`, `I = (x, y)`, `D₂ = ∅`; separated X₂ | `l = 0`, `J₀ = J_l = O`; graph of `Bl₀ ⇢ 𝔸²` closed in `Bl₀ ×_{𝔸²} 𝔸² = Bl₀`; `V_{i−1} ×_{X₂} V_i` closed in the product | holds; reduces to the first sense with `i₀ = 0` | rewritten, Check |
| 0.4, pull-back item | g flat; `V_i′ = Bl_{g*J_i} X₂′ = V_i ×_{X₂} X₂′` | regular (regular base change of finite type), Noetherian | holds | — |
| 6.2, comparison | X₂ the doubled line, `I = O` | `B = ℙ¹_{X₂}` not separated, so it is no cobordism in the sense of 6.1 | needs separated X₂ | scoped |
| 6.4, embedding | `I = O`, X₂ = `Spec ℚ`; `I = (x, y)` on `𝔸²` | n = 0, Ẽ = E_I, weights 0, 1, 1, 2, d = 1; `J̃ = O` on `ℙ¹_U`, weights of `π_*J̃(n)` in `[0, 2n]` | holds; "least d" gives `P(π_*O) = Spec ℚ ⊉ ℙ¹` | route, Check |
| 6.4, n under arrows | g regular surjective | `π_*` commutes with flat base change; surjectivity of `π^*π_*J̃(n) → J̃(n)` descends along faithfully flat g | n unchanged, `Ẽ′ = g*Ẽ` | — |
| 0.1, composites | `φ₁` a morphism; `φ₂⁻¹` a morphism; proper over S | closure in `X₁ ×_{X₂} Γ₂`, proper over X₁ and X₃; inverse case; closure in `X₁ ×_S X₃` | holds in the stated cases | restricted |
| 1.1, `Spec A_f` | `𝔾_m ⊆ 𝔸¹` (f = x, degree 1); f of degree 0 | quotient `Spec k` = that of `𝔸¹`, not a preimage; `D(f)` in `Spec A₀` | holds | wording |
| 1.1, `ℙ¹` Check | invariant f on `ℙ¹` | `k[a/b]^{𝔾_m} = k`, `k[b/a]^{𝔾_m} = k`; both opens contain `{ab ≠ 0}` | constant; affine f would make `ℙ¹` affine | reason fixed |
| 1.3, Check 2 | 𝔾_m and `μ_n` on `Spec k` | unit degrees `{0}`: index ∞ in ℤ, n in ℤ/n | holds for 𝔾_m only | "of 𝔾_m" |
| 6.2, Check | `I = O`, `B° = 𝔾_{m,X₂}` | fixed locus ∅; no two components to compare | quasi-elementary | wording |

## For the maintainer

- No layer or section id and no name changed. The README gained three Checks (0.4, 2.2, 6.4), and the plan
  gained three tests.
- Downstream: the second definition of 0.4 is now relative to X₂ and needs no separatedness, as in
  Abramovich–Temkin 2019 §1.2; for separated X₂ nothing changes. `roadmaps grep` finds this roadmap named only by
  ConeComplexesAndSubdivisions and ToricWeakFactorization, as a consumer; neither cites 0.4.
- The source gap the review noted at abramovich-temkin2019 Appendix A, Step 3b is recorded in the manifest's
  `cited_for`.
- The review's question for the author (6.2, "elementary" with no fixed point) is settled by one word. AKMW
  Definition 2.1.5 (akmw2002 line 790) asks for a connected fixed-point set, and under the usual convention the
  empty space is not connected. So the 6.2 Check and its plan test now say "quasi-elementary with no fixed
  point in `B°`", which holds vacuously. Nothing depends on it.
