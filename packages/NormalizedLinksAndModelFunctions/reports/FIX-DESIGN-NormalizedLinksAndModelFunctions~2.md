# Repair report: FIX-DESIGN-NormalizedLinksAndModelFunctions~2

Files changed: `packages/NormalizedLinksAndModelFunctions/design/README.md`,
`packages/NormalizedLinksAndModelFunctions/design/plan.json` (27 targets, 64 → 71 tests, 0 gaps),
`packages/NormalizedLinksAndModelFunctions/sources.toml`. One review (`REV-DESIGN-NormalizedLinksAndModelFunctions`)
with four findings, six small corrections and two format notes; its adversarial table calls the
findings R01–R04. All four findings are true. Three are applied as asked, and F04 is applied
differently.

## F01 (P2) — applied

1.7 bullet: "bijective exactly when `X` is proper" → "bijective when `X` is proper, and, for `X` of
finite type, only then", marked as a source correction. The route proves the converse (Nagata
compactification, a point of 1.3 centred outside `X`). New Check: `⊔_ℕ Spec k`. Plan 1.7 is updated, and
the Th `version_note` records the slip.

## F02 (P2) — applied

3.3: "Moreover it suffices to test the finitely many points" → "Moreover, if `Z` is quasi-compact (for
instance `X` Noetherian), it suffices …". The route adds the cover of `Z` and localization (§5.2). New
Check: the reviewer's `⊔_ℕ 𝔸²` instance, with `J = 𝒪` on an untested plane. Plan 3.3 has the statement
and a test.

## F03 (P2) — applied

5.3 now assumes that distinct irreducible components of `Y` are disjoint (for instance `Y` normal or
regular). The zero cell is the component through `c(x)`, the morphism bullet asks the same of `Y′`, and
the continuity route uses it. New Check: the axes `uw = 0`, `D = V(u − 1)`. Pattern: 5.2's homeomorphism
now has its own inverse argument.

## F04 (P2) — applied differently

Scope: "No other roadmap owns these objects" → LogCalabiYauPairs also plans them over fields. "Compared,
not imported" now has LogCalabiYauPairs §§3.1–3.3, the common range, and why the Noetherian statements
stay here. The comparison is new Checks in 5.1 and 5.2, not a target. A target would make an open roadmap
outside the merge order a supplier.

## C01 (small correction) — applied

2.2: "a morphism `Spec V → X` sending the generic point to `ξ`" → "… extending the canonical morphism
`Spec κ(ξ) → X`", which is AdicCoefficientsAndComparisonsPartII §PA.1.3's "extending ε". New Check: the
reviewer's `u ↦ u²` gives the point `x_{r²}` twice under the weaker condition. Plan 2.2 has the
statement and a test.

## C02 (small correction) — applied

4.3: "proper models are directed" → "proper models exist and are directed". The route adds existence:
Nagata compactification of `X → Spec R`, scheme-theoretic closure (flat, generic fibre `X`), then
normalization; for projective `X`, the normalized closure in `ℙⁿ_R`. EtaleCohomologyFoundations §G.2 is
added to 4.3's *Needs* and plan prerequisites.

## C03 (small correction) — applied

4.4 route over a field: the divisorial valuations of ArakelovGeometryAndAbelianHeightsPartII §2.4 lie in
`X^div`. The chain is §12.7 divisoriality by §8.1, excellent ⇒ Nagata (§0.21), analytic unramifiedness
(§11.2 (d)), §12.7 (a), and a normalized projective closure. *Needs*, Layer 4 Dependencies, Scope, the
IntegralClosure contract and the plan are updated.

## C04 (small correction) — applied

1.5 Check: §7.6 (1) "is the action" → "is, over a trivially valued field, the action". Over a
nontrivially valued field it is no self-map: for `ℚ₂` and `a = 2`, `|2|` passes from `1/2` to `1/4`. The
same restriction is added in "Compared, not imported", and plan 1.5 gets a compatibility test.

## C05 (small correction) — applied

1.1 route: compactness, Hausdorffness and pull-back are TropicalAndBerkovichArithmetic §§0.7–0.9 for the
trivial norm. Every ring map is then bounded. `M₁(A)` is its own carrier only because a bare ring has no
norm, and the rest of the section is new. "(for the comparison)" is dropped from *Needs*, and plan 1.1
gains §§0.7–0.9.

## C06 (small correction) — applied

The contract for §0.22, "Hausdorff for separated and compact for proper `X`", becomes "Hausdorff and
compact for proper `X`, the only case used here, separation being tested on chart overlaps for `X` locally
of finite type". The sweep found no other use of Hausdorffness for non-proper `X^an`. 1.7, 2.4, 4.3 and
4.4 use only proper `X`.

## N01 (format note) — applied

All 14 paragraphs and bullets with a line over 110 characters (by character count) were rewrapped at
105 with a backtick-safe script, words unchanged; a word diff confirms only the intended edits. No line
now exceeds 110 characters.

## N02 (format note) — applied

The dF venue in `sources.toml`, "(volume not confirmed from an opened copy)", becomes "371 (2019), no. 5,
3593-3626" from the Crossref record of DOI 10.1090/tran/7441. The README References entry becomes
"Transactions of the AMS 371 (2019), 3593–3626".

## Evidence and verification

- F01: Th Proposition 1.10 (2) (`Th` line 776) states the equivalence for locally algebraic `X`. Its proof
  (`Th` lines 804–806) invokes EGA II 7.3.8, which concerns morphisms of finite type. On `⊔_ℕ Spec k` each
  local ring is `k`, with the trivial absolute value only. The converse route was checked on `𝔸¹ ⊆ ℙ¹`:
  `ζ = ∞` gives `|f| = e^{t·deg f}`, which the existing Check already places outside the image.
- F02: the counterexample was recomputed. With `J|_m = 𝒪` and `J = I` elsewhere, `v_x(J) = v_x(I)` at every
  `x ∈ F` (none is centred on `m`), and `1 ∉ 𝔪`.
- F03: in `𝒪_{Y,η₂} = k(w)` the germ `u` is `0`, so `v_{σ(η₂)}(u) = ∞ > t`. On `k[u, w]/(uw)`, `x_t(f) → 1`
  if `f(0,0) ≠ 0` and `→ 0` otherwise, which is `σ(O)`. `s(σ(O)) = O ∉ Supp D`.
- F04: LogCalabiYauPairs was read at its open head with `roadmaps show`: §3.1 (complex of branches,
  `𝒟(D)`, `Σ(D)`), §3.2 (`v_{c,w}`, vertex `0` ↔ trivial valuation), §3.3 (star subdivision at
  `(1, …, 1)`), and its scope paragraph, which claims them. It is not in the merge order and not on main.
  For `D` strict relative to `k`, `D̃_J = ⊔_ι D_{ι(J)}` over injections `ι`, with `S_J` acting freely, so
  its cells are our stratum points. The ownership decision for the common range is the humans'. The
  review lists it under "Scope", and LogCalabiYauPairs could cite 5.1–5.2 for strict divisors.
- C05: TropicalAndBerkovichArithmetic §0.1 (normed commutative unital ring, `p ≤ ‖·‖`), §0.7
  (compactness), §0.8 (Hausdorff), §0.9 (pull-back along bounded maps) on main.
- C06: §0.22 on main reads "For separated proper X it is Hausdorff compact … separation is tested on chart
  overlaps".
- C03: IntegralClosureOfIdealsAndReductionsPartII (open head) §12.7 (a) and §11.2 (d), and
  SchemeAndStackFoundations §0.21 (`Excellence.IsQuasiExcellentRing.isNagata`, stability under finite
  type) on main.

## Adversarial pass (statements added or changed)

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 1.1 trivial-norm comparison | `A = 0`; `A = ℤ`; `ℤ → 𝔽₂` | both spectra empty; `|·|₂ ≤ 1` in, `|2|_∞ = 2` out on both sides; `‖φ(2)‖ = 0 ≤ 1` bounded | holds |
| 1.5 Check (C04) | `ℚ₂`, `a = 2`; trivial `K` | `1/2 ↦ 1/4`; `1^a = 1` fixed | holds |
| 1.7 bijective ⇐ proper, ⇒ for finite type | `⊔_ℕ Spec k`; `𝔸¹`; `ℙ¹`; doubled origin; `X = ∅` | bijection, not qc (excluded); `ζ = ∞` gives `e^{t deg}` not in image; bijective; not injective; empty is proper | holds |
| 2.2 valuative points (C01) | `𝔸¹`, `u ↦ u²`; doubled origin | weak condition: 2 triples for `x_{r²}`, strong: 1; two extensions = the two twins | holds |
| 3.3 finite test, `Z` qc | `𝔸²`, `𝔪`, `J = (u)`; `⊔_ℕ 𝔸²`; `Z = ∅` | Rees `ord_𝔪`: `1 ≥ 1`, `u ∈ 𝔪`; fails without qc; empty test, `I = 𝒪` | holds |
| 4.3 existence (C02) | `ℙ¹_K`; `Spec K`; `Spec L`, `L/K` finite | `ℙ¹_R`; `Spec R`; `Spec 𝒪_L` after normalization | holds |
| 4.4 route (C03) | `ord_p` on `ℙ¹`; `ord_E` over `0 ∈ 𝔸²`; `(1, √2)` | trdeg `0 = 1 − 1`, `S = A`; trdeg `1 = 2 − 1`, `S = A[w/u]`, `Q = (u)`; value group rank 2, not discrete, not produced | holds |
| 5.1 emptiness (question 2) | `D₁ = ∅`, `D₂ = V(u)`; all `D_i = ∅` | one vertex `{2}`, vertex set `I` would leave a vertex with no face; `Δ = ∅ = Supp D` | holds |
| 5.1 Check vs LogCalabiYauPairs §3.1 | `V(xyz) ⊆ ℙ²`; two curves meeting twice | 3 vertices, 3 edges, support of `Σ` is `ℝ²` on both sides; 2 vertices, 2 edges on both | holds |
| 5.2 inverse of `Mon` | axes `uw = 0`, `D = V(u − 1)` | `σ(η₂)` isolated in `Sk` (`|u| = 0` vs `1`); other cells read off `v(u − 1)` | holds |
| 5.2 Check vs §3.2 | weights `(2, 1)` on `V(uw)` | `v(u + w) = min(2, 1) = 1` on both; zero cell ↔ `v_0` | holds |
| 5.3 with disjoint components | axes example; two disjoint planes; cuspidal curve, `D` a smooth point | no continuous `ρ` (excluded); two zero cells, continuous; one component, cusp points ↦ `σ(generic)` | holds |

## Checks run

Dependency check, after the last edit:

    candidate: NormalizedLinksAndModelFunctions is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 46 roadmaps, 207 edges, 0 problem(s)

There is no UPWARD and no CYCLE line, and the output is the same as on the unedited README. A scratch run
with a LogCalabiYauPairs § citation also added no edge.

- `sources check`: 0 problems. `roadmaps resolve`: no cross-roadmap citation or Lean name found
  nowhere. Mathlib and Tau Ceti names were not resolved on this host, and no library name was added.
- `plan.json` re-serialises identically (`indent=1`). The *Needs* lines of the edited sections agree with
  the plan prerequisites. 1.7 gained the §0.15 it cited, and `target:` prerequisites stay acyclic.
- No `Suggested.lean` exists at the design stage, so there was no elaboration or `#check` step.

## For the maintainer

- Ownership against open pull requests: LogCalabiYauPairs was checked by object (dual and cone complexes,
  monomial valuations, stratum blow-ups) at its open head. This roadmap stays the owner of the strict case
  on Noetherian schemes, which 5.4–5.6 need. LogCalabiYauPairs cannot be its supplier: it is open,
  outside the merge order, and over a field. A single owner for strict divisors on varieties needs a
  change in LogCalabiYauPairs (citing 5.1–5.2) or a human decision.
- Review question on 5.4 (not a finding, left unchanged): the route follows JM Remarks 3.3–3.4. Remark
  3.3 needs a divisor that restricts to the coordinate divisor on `W` and contains `Exc(π)`, which
  presupposes `Exc(π) ∩ W ⊆ Supp D_W` near the centre. On the blow-up of `𝔸²` with coordinates at a point
  of `E` that do not define `E` this fails. The statement is true (JM Proposition 3.7 with LocalUniformization
  §6.3), but the route step deserves an author's look.
- Review question on 5.1 (empty components): answered with a one-clause edit. SchemeAndStackFoundations
  §4.17's `SNCData` allows `D_i = ∅`, so "empty exactly when `Supp D` is" and the vertex set
  `{i : D_i ≠ ∅}`.
- No Lean names exist at this stage. No id another roadmap cites changed.
