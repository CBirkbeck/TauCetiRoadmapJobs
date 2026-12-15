# FIX-RT-HigherTeichmullerTheoryDictionary~2

This round repairs red-team round 2. Pass a raised 2 findings and 2 small corrections. Pass b raised
1 finding, 1 small correction and 2 format notes. No two items overlap, and every item is applied.
Files changed: `packages/HigherTeichmullerTheoryDictionary/README.md`, `Suggested.lean` (one
docstring) and `sources.toml` (one locator). `additions.json`, the addition unit and
`design/plan.json` are unchanged.

## RT-HigherTeichmullerTheoryDictionary~2a/F01 (P2) — applied

9.1 identifies `M^α_L(H, V)` with the source sets only for connected `G^ℝ` (then `H` is connected,
6.1, and 8.1's dictionary applies): BCGGO24's gauge orbits, and, for `L = ω_X`, the disjoint union
over classes `d` of GGM09's `M_d(G^ℝ)`. A new Check gives `SL₂(ℝ)` pairs of degrees `0` and
`g − 1`. *Needs:* gains 6.1.

## RT-HigherTeichmullerTheoryDictionary~2a/F02 (P2) — applied

5.4, second item from DGK24, Corollary 4.10(3): "acts cocompactly on a closed convex subset" →
"on a nonempty closed convex subset". A clause adds that the source leaves nonemptiness implicit,
since its proof starts from a point of the subset. The parabolic Check now says that the empty set
would otherwise qualify.

## RT-HigherTeichmullerTheoryDictionary~2b/F01 (P2) — applied

1.2, first Check: `B = ℙ({x : x₀² > x₁² + ⋯ + x_d²})` → `B = ℙ({x : x₀ > 0, x₀² > x₁² + ⋯ + x_d²})`,
the open future light cone. Added: the double cone has the same image but is not convex (`±e₀` lie
in it, their midpoint `0` does not), and its closure contains `±e₀`.

## RT-HigherTeichmullerTheoryDictionary~2a/C01 (small correction) — applied

New sentence in 2.1, after BV25 Definitions 3.3–3.4: BV25 states Definitions 3.2–3.9 in the sphere
of rays; for a nonempty properly convex `K ⊆ ℙ(V)` they are read through either lift of `K` (1.2),
and the lift makes no difference. It covers 2.2 and 2.3, which the review named, and 2.1, which
has the same pattern.

## RT-HigherTeichmullerTheoryDictionary~2a/C02 (small correction) — applied

Downstream consumers: "Yu23, §3, p. 13" → "Yu23, §3.2.3, p. 16". The heading of §3.2.3 is at Yu23
line 771, and the page footer printing 16 is at line 787. In `sources.toml`, the Yu23 `locator`
changes from "§3 (printed p. 13)" to "§3.2.3 (printed p. 16)".

## RT-HigherTeichmullerTheoryDictionary~2b/C01 (small correction) — applied

4.1, *Generating sets* item: a sentence is added saying that the argument uses nothing about the
gaps, so the integral statement holds for any `R`, `K` and `ϖ`. The statement keeps the
hypotheses of the setting, which the conjugation item needs. The docstring of
`isIntegralKAnosov_iff_of_generators` says the same. The signature is unchanged, as the review
allows.

## RT-HigherTeichmullerTheoryDictionary~2b/N01 (format note) — applied

9.2: a paragraph after the two clauses. `T`, `B` and `α` (7.2, 8.1) are chosen over an algebraic
closure `k̄` of `k`. Over an algebraically closed `K ⊇ k` (a geometric fibre, or the `K` of the
second clause) they are carried to `H_K` along an embedding of `k̄` over `k`. Both conditions are
required for every such embedding.

## RT-HigherTeichmullerTheoryDictionary~2b/N02 (format note) — applied

In "From TauCetiRoadmap.RealSemisimpleLieGroups", "§4.2 (standard parabolic subgroups `Q_I`)" →
"`Q_{Π′}`". This is the notation of RealSemisimpleLieGroups §4.2 on main and of 3.1 here. The
line was reflowed.

## Checks run

- **Elaboration.** `lake env lean packages/HigherTeichmullerTheoryDictionary/Suggested.lean`, run
  from the content checkout, exits with 0 in 1.9 s. The only messages are 8 warnings "declaration
  uses `sorry`", at lines 92, 127, 137, 147, 206, 213, 221 and 229, one per theorem. No `TauCeti.*`
  module had to be built.
- **Signatures.** A scratch copy of the file with `#check @name` for all 20 declarations elaborates
  with exit 0. Every elaborated type is the same as before the round. The only Lean change is a
  docstring, and each type agrees with its README statement. `isIntegralKAnosov_iff_of_generators`
  still carries `[IsDomain R] [IsDiscreteValuationRing R] [IsFractionRing R K]`, `hϖ₀` and `hϖ`, as
  the README's setting does.
- **Dependency check**, as run:

      depcheck: 27 roadmaps, 118 edges, 0 problem(s)

- **Scratch gate.** The package's README, `Suggested.lean` and `metadata.toml` were placed in a
  scratch repository under `TauCetiRoadmap/HigherTeichmullerTheoryDictionary/` and the gate run
  with `--base HEAD~1`, after the last edit:

      gate HigherTeichmullerTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

## Pattern search

- "Nonempty": every other cocompactness statement in Layer 5 already has it: naively convex
  cocompact (5.2, 5.4), DGK24 Remark 1.2 (5.4), and the convex cocompact definitions of 5.2 and
  5.4. The equivalence of 5.2 (`Hull ⊆ Γ·C` iff cocompact on the closure of the hull) holds with
  the hull empty, where both sides are true.
- The ball: no other set in the README or `Suggested.lean` is written as `ℙ` of a non-convex set.
  The simplex, the half-plane cone of 1.2 and the cones in 2.2 and 5.3 are convex cones.
- Source sets of Higgs moduli: 9.2's existence item already says "connected `G^ℝ` and a fixed
  topological class". 8.1's dictionary already says "connected `H`". The Summary and the scope make
  no such identification.
- BV25 in the sphere: 1.2 (Definition 3.1) and 2.4 (Definitions 3.10, 3.12) already say `S(V)`.
  2.1 (Definitions 3.2–3.4) has the same pattern as 2.2–2.3, and the new sentence covers it.

## The adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2 Check, `B` as the future light cone | `x, y` in the cone; `±v` in its closure; `d = 0` | `x₀ + y₀ > ‖x′‖ + ‖y′‖ ≥ ‖x′ + y′‖`, a convex cone; `±v` in the closure gives `x₀ ≥ 0` and `−x₀ ≥ 0`, so `x₀ = 0`, `‖x′‖ ≤ 0`, `v = 0`: salient; `d = 0`: the cone is `(0, ∞)` and `B` is a point | true | new cone |
| 1.2 Check, the double cone as the wrong variant | `e₀`, `−e₀` | `1 > 0` for both; midpoint `0`: `0 > 0` fails, so the set is not convex; its closure contains `±e₀`; the image is the same, because `v` or `−v` has `x₀ > 0` | true | added |
| 2.1, BV25 read through a lift | `K = Δ`; `dim V = 1` | `π⁻¹(Δ)` = positive and negative orthants, exchanged by `−1`; `S(ker φ) = π⁻¹ℙ(ker φ)`; the closure of the positive lift is `S` of the closed orthant, mapped homeomorphically onto `Δ̄` (1.2, two lifts, applied to `K̄`); `dim V = 1`: `K` is the point and the lifts are the two rays | true | added |
| 4.1, integral generating sets for any `R`, `K`, `ϖ` | `F` an arbitrary function | `c|γ|_S − C ≤ F` and `|γ|_{S′} ≤ m|γ|_S` give `(c/max(m, 1))|γ|_{S′} − C ≤ c|γ|_S − C ≤ F`; `Γ` trivial: `m = 0`, constant `c` | true | clause |
| 4.1, conjugation needs the setting | `R = ℂ[[t]]`, `K = ℂ((t))`, `ϖ = 1`, `ρ(n) = [[1, n], [0, 1]]`, `h = diag(t⁻¹, 1)` | `ρ(n) ∈ GL₂(R)`, so every monotone `a` (constant `a` too) is an exponent vector and the gap can be `0`: not Anosov; `hρ(n)h⁻¹ = [[1, n t⁻¹], [0, 1]] ∉ GL₂(R)` for `n ≠ 0`, no exponents: Anosov with `c = 1`, `C = 0` | the conjugation theorem fails without `hϖ`. The review's witness `R = K = ℚ`, `ϖ = 1` does not separate: there both sides say that `Γ` is finite | clause |
| 5.4, Corollary 4.10(3) with `C ≠ ∅` | parabolic cyclic group; boost group; `Γ_λ` on `Δ`, `C = Δ` | parabolic: `C = ∅` is excluded, and no nonempty `C` works (one limit point, so `C^cor = ∅`). For nonempty `C`: `C` is not compact (an infinite orbit is closed and discrete, 2.4); a ray `[y, z)` of `C` is pushed by `γ_n` into a compact set and gives a segment through `Ω` whose ends lie in `∂_iC ⊆ Λ^orb` (DGK24, Corollary 4.10(1)), so `C^cor ≠ ∅`; boost, axis: `C^cor` = the axis; `Δ`: `C^cor = Δ` | true | "nonempty" |
| 5.4 Check, parabolic | `C = ∅` | closed, convex (in any chart, the image is `∅`), contains `C^cor = ∅`, cocompact with `K = ∅` (CoarseGeometryOfGroupsDictionary §2.1); conclusion "core nonempty" false | the hypothesis is needed | sentence |
| 9.1, identification for connected `G^ℝ` | `SL₂(ℝ)`; `GL₁(ℝ)` (`H = μ₂`); `PGL₂(ℝ)` (`K = O(2)`) | `SL₂(ℝ)`: `H = SO₂(ℂ)` is connected, and the set meets the classes `0` and `g − 1`; `GL₁(ℝ)` and `PGL₂(ℝ)`: `π₀(H) = π₀(K) ≠ 1`, so they are now outside the sentence, where 8.1's dictionary is not stated | true | restricted |
| 9.1 Check, `SL₂(ℝ)` | `(M, 0)`, `deg M = 0`; `M² ≅ ω_X`, `γ = 1`, `β = 0`, `g ≥ 2`; `g = 1` | `(M, 0)`: every `n` tests, `n·0 = 0 ≤ 0`, equality, `L(n) = H`, so polystable and not stable; uniformising pair: `n > 0` needs `γ = 0`, so it does not test; `n < 0`: `n(g − 1) < 0`; `Z_V = 0` (weights `±2`), so stable; `g = 1` would give both degree `0`, hence `g ≥ 2` | true | added |
| 9.2, data over `k̄` | `GL₁`, `B(1, 1) = 1`, `α = μ` | `X_*(T) = ℤ` and `B`, `α` are unchanged by every embedding; the `GL₁` Check of 9.2 is unchanged | definitional | added |
| From RealSemisimpleLieGroups §4.2 | the section on main | "Define `Q_{Π'}` as the Tau Ceti `standardParabolic` …" | matches | `Q_{Π′}` |
| Yu23 locator | Yu23 §3.2.3 | heading at line 771 (the stack `Higgs_{n,e}`, stability by slopes of `θ`-stable subbundles, coarse moduli of stable objects); page footer 16 at line 787; §3 opens at printed p. 13 with Levi notation | matches | §3.2.3, p. 16 |

The sources of the findings were opened at the cited places: GGM09 §3.2 (lines 1108–1130: "we
shall assume that G is connected", `M_d(G)` with `c(E) = d`, `G`-Higgs bundles `K`-twisted);
BCGGO24 §6.1 (lines 1939–2005: `G` complex reductive, not assumed connected; `M_L(G^ℝ)` as gauge
orbits); BCGGO24 Definition 5.2 (lines 1674–1683); DGK24 Corollary 4.10 (lines 1467–1489: "some
closed convex subset C", proof "for z ∈ ∂_iC and y ∈ C"); BV25 §3.1 (lines 826–883: "convex
subsets of S^d").

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes, at the latest board submission of that package | yes | word length; `|g|_Q ≤ M·|g|_P` for finite `P` (unchanged citation) |
| 5.4 | CoarseGeometryOfGroupsDictionary §2.1 | yes, at the same submission | yes | cocompact (`G·K = X`) and quotient-cocompact (unchanged citation) |
| 9.1 | SchemeAndStackFoundations §1.18 | yes, on main | yes | stacks in groupoids (unchanged citation) |
| 9.2 | SchemeAndStackFoundations §§1.18, 1.23, 3.7 | yes, on main | yes | `IsCategoricalModuliSpace`, `IsUniform`, Picard stacks (unchanged citations) |
| From RealSemisimpleLieGroups | RealSemisimpleLieGroups §4.2 | yes, on main | yes | `Q_{Π'}` as `standardParabolic` |

No new cross-roadmap citation was added. The only new *Needs:* item is 6.1 of this roadmap, in 9.1.

## For the maintainer

- No Lean name changed or was added. No section id changed. No supplier edge was added, and
  `additions.json`, `additions/associated-coefficient-change-of-group.md` and `design/plan.json`
  are unchanged.
- Ownership: the round introduces no new object or construction, so no ownership search was needed.
- The review's "Source issues" lines are not findings. The DGK24 gap (Corollary 4.10) is now noted
  in 5.4. The BCGGO24 misprint (Definition 6.1, `s = 0`) was already a Check of 8.1. The Lan14 and
  Kha26 remarks call for no edit. 9.1 and 9.2 cite Lan14 for Jordan–Hölder filtrations and for
  the construction of the moduli space, not for its geometric points, and 5.2 has nonemptiness
  in its definition.
- No suspicious text was found in the reviews.
