# FIX-DESIGN-NeronModelsAndHeights~2

Repair of `packages/NeronModelsAndHeights/design/README.md`, `design/plan.json` and `sources.toml`
against the review REV-DESIGN-NeronModelsAndHeights of 174d83b (2 findings, 6 small corrections, 2
format notes). Read against content main 4da5bd1ed3b3, the pins of `lake-manifest.json`, and the open
supplier heads DivisorClassesOnSurfacesOverFiniteFields (#8015), DivisorClassesOnSurfacesOverFiniteFieldsPartII
(#8589), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864) and ResolutionInPositiveCharacteristic
(#7690), as the section check reads them.

## REV-DESIGN-NeronModelsAndHeights/F01 (P2) — applied differently

The finding is right: the design posed §2.2(b)(2) without hypotheses, but its only route takes (R₀) and
the class of the dual, and the filed §2(c) makes the class conditional. Old → new: §2.2(b)(2) "every
Néron model is quasi-projective" → "given (R₀)_k of ResolutionInPositiveCharacteristic §8.1 for the
constant field `k`, every Néron model is quasi-projective"; (1), (3), (4) stay unconditional (T1), (2)
is T2. The filed form (all four given (R₀) and the class of the dual) is said to follow.

Why "differently": the review asks for the multiplication and cube clauses as hypotheses. Both are
theorems of AbelianSchemesAndArithmeticModuli, on main, so the route cites them instead:

- the library's `mul` (OAI26lib, AbelianVarieties/DualSpec.lean, `OAI26lib` line 111–113 of the
  extraction: `n ≠ 0`, `[n]` an isogeny over a locally Noetherian base) is a case of
  AbelianSchemesAndArithmeticModuli §A3.2 ("For `n ≠ 0`, `[n]` is finite locally free of rank
  `|n|^{2g}`, hence an isogeny", over any `S`);
- the library's `cube` (same file, lines 105–109) is `(x+y)^*L + (x−y)^*L = 2x^*L + y^*L + (−y)^*L`
  for points over any scheme over the field. It is the cube trivialisation of
  AbelianSchemesAndArithmeticModuli §A1.5 pulled back along `(x, y, −y)`: the seven partial sums are
  `x, y, −y, x+y, x−y, 0, x`, so `x − (x+y) − (x−y) − 0 + x + y + (−y) = 0` in `Pic`, and `0^*L` is
  trivial after rigidification. A hypothesis in Tau Ceti's `ParallelogramLaw` form (`2x^*c + 2y^*c` on
  the right) would be false for non-symmetric classes; the written formula is the library's, and its
  case `x = y` gives `[2]^*L = 3L + [−1]^*L`, as §A1.5 says.

The library's construction uses exactly these two fields (Construction/Cube.lean uses
`DualTheory.cube`, extraction line 85; Existence.lean uses `DualTheory.mul` for surjectivity, line 265).
So (2) needs (R₀)_k alone, and the second repair (an unconditional theorem from
Bosch–Lütkebohmert–Raynaud §6.4) is not taken: BLR90 is uncertified and its locator unread, and the
filed text says that quasi-projectivity over a general Dedekind base is not asserted (Scope keeps it).

The same pattern was repaired everywhere it occurs:

- the Summary's first two headlines (quasi-projectivity given (R₀), stated in words; `G`
  quasi-projective whenever `N` is);
- the Layer 2 opening;
- §2.2(c) status, rewritten; it now says ADL "plans" the class (C04);
- route of (2) steps (i), (iii) and (v), with §§A1.5, A3.2 cited;
- §2.2(d), where the manuscript's quasi-projective product is now "given (R₀)_k";
- §2.3(c), restated: `N⁰` satisfies every clause after the first, and is quasi-projective whenever
  `N` is; in particular, given (R₀)_k, identity models exist. The filed "given the class of §2(b)"
  follows;
- the §2.3 route bullet and its status;
- the Needs of §§2.2 and 2.3 (AbelianSchemesAndArithmeticModuli §§A1.5 and A3.2;
  ResolutionInPositiveCharacteristic §8.1), and the Layer 2 Dependencies;
- Scope (a new "leaves to" item, and the last sentence now names (R₀)_k as the one hypothesis);
- a new contract "From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli";
- plan.json: 2.2b, 2.3c, the summary and the suppliers.

## REV-DESIGN-NeronModelsAndHeights/F02 (P2) — applied

§2.3 Comparisons: "In the proof of Lemma 13.7 (p. 65) it states that passing to the open subgroup with
connected fibres changes the Weil-étale groups only by finite groups; …" → "The proof of its Lemma 13.7
(p. 65) uses that the Weil-étale groups of the Néron model and of this open subgroup differ by finite
groups; the finite cokernel of (b) is that comparison on global sections only." Checked against
`OAI26TCD` line 3240: no run of more than three words is shared. No other sentence of the README
reuses that passage.

## REV-DESIGN-NeronModelsAndHeights/C02 — disputed

DerivedDeRhamCohomology §0.23 on main (content 4da5bd1, unchanged since 2026-12-12) has two
paragraphs. Its second paragraph is headed "Without assuming the degree finite". It says that
`Ω¹_(k/F_p)` is finite-dimensional if and only if `[k : k^p]` is finite, and then
`[k : k^p] = p^(dim_k Ω¹_(k/F_p))`. That is exactly the contract and the use in §2.2(c) route of (4):
`dim Ω¹_(K/𝔽_p) = 1` is shown first, and finiteness of the degree follows. No edit.

## Small corrections and notes applied

- C01: "places of every large degree" → "places of arbitrarily large degree" (Summary, Layer 1
  opening). Witness: over `𝔽_4`, every `deg v` is even.
- C03: §2.2 Check "Index one matters": "the Tate parameter `√ϖ`" → "the class of `√ϖ` (`R`-valuation
  1) in `F^×/q^ℤ = E(F)`, `q` the Tate parameter of `R`-valuation 2". Same change in the plan test
  `index_two_fails`.
- C04: Conventions ("cartesian arrows that the family's AbelianDualityAndLifting plans"), §2.2(c)
  ("which the family's AbelianDualityAndLifting plans"), §3.4 Comparisons (the identification for
  every ring "is outside this roadmap: the family's AbelianDualityAndLifting plans it, as its Addition
  8 at SchemeAndStackFoundations §3.8"). ADL has a board triage only.
- C05: §2.2(a) gains: "For an abelian variety `A` over `K` these are the Néron model and the count
  `c_v` of DivisorClassesOnSurfacesOverFiniteFields §10.4 (the comparison (d) below); here `A` is any
  commutative group over `Spec K` and `G` any `X`-scheme." Checked at #8015: §10.4 defines both for
  abelian varieties.
- C06: (A1) Check: "the mapping property for `Spec O_(S,s)`" → "the compatibility of the Néron model
  with localisation at `s`". Same change in the plan's (A1) gap detail, which again equals the README
  unit.
- N01: §3.4(a): the locator Stacks 02G1 now follows the clause it proves (finite locally free, of rank
  the relative dimension; `Stacks` lines 3148–3151); the basis `dz_i` sentence follows it.
- N02: "(for the second route of (i))" removed from the §1.1 Needs line. The Dependencies paragraph
  already says it.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.2(b)(2) given (R₀)_k | `A = Spec K`; `A = E₀ × K`; `dim A = 3` | `N = X ⊂ ℙ⁰_X`; `N = E₀ × X` H-projective; route step (i) needs a 4-dimensional smooth model, RPC §9.2(c) given (R₀)_k (`k` finite, hence perfect, as RPC Layer 9 asks) | true; the hypothesis is used only in step (i) | stated with (R₀)_k |
| Library cube clause vs ASAM §A1.5 | `(x, y, −y)`; `x = y = id` on `E`; `L = O(P − O)` | partial sums `x, y, −y, x+y, x−y, 0, x` give `(x+y)^*L + (x−y)^*L = 2x^*L + y^*L + (−y)^*L`; `x = y`: `[2]^*L = 3L + [−1]^*L`, degree `4 deg L` on both sides; the symmetric form `2x^*L + 2y^*L` would give `[2]^*L = 4L`, off by `L − [−1]^*L ≠ 0` for `L ∈ Pic⁰`, `L` not 2-torsion | library form follows from §A1.5; symmetric form false | cited, formula written out |
| Library mul clause vs ASAM §A3.2 | `n = 1`; dimension 0; `n = p` in char `p` | `[1] = id`; identity on a point; `[p]` finite flat of rank `p^(2g)`, not étale | the library's clause is the case "locally Noetherian base, `n ∈ ℕ∖0`" | cited |
| §2.3(c) restated | constant `A`; `N` with a split `I_n` fibre; `A = Spec K` | `G = N`, quasi-projective as `N`; `G = N⁰ ≠ N`, quasi-compact open in `N`, so `G → N → ℙⁿ_X` a quasi-compact immersion; `G = N = X` | unconditional part T1; quasi-projectivity inherited | restated |
| "quasi-compact open of quasi-projective" | `G → N` with `G` quasi-compact over `X`, `N` separated | `G → N` is quasi-compact (source quasi-compact, target separated over `X`); composite of quasi-compact immersions is one | holds | — |
| Summary (R₀) paraphrase | RPC §8.1 at #7690 | `X` integral projective over `k`, `U` nonempty smooth open; `Y` smooth integral, `f` H-projective, dominant, iso over `U` | dominance follows from iso over nonempty `U` | — |
| C01 wording | `k = 𝔽_4`; (ii) as stated | `deg v ∈ 2ℤ`; (ii) asks `deg v > n` only | "every large" false, "arbitrarily large" true | C01 |
| C03 Check | split `I₁` at `v`, `e(R/O_v) = 2` | `v_R(q) = 2`, `v_R(√ϖ) = 1`; component group `ℤ/2` over `R`; class `1 mod 2` ≠ 0 | point off the identity component; `N ×_X Spec R` has connected special fibre | wording |
| C06 Check | `R = O_(S,s)`, identity | flat, fibres `κ(s)` and `K`, both geometrically regular; conclusion `N ×_S Spec O_(S,s)` is the Néron model there | localisation, not the mapping property for a non-smooth `Spec O_(S,s) → S` | wording |
| N01 locator | Stacks 02G1 | `rank_x Ω = dim_x X_(f(x))` = relative dimension at `x` | locator on the rank clause | moved |

## Checks

Dependency check (final README):

```
candidate: NeronModelsAndHeights is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1029 edges, 0 problem(s)
```

Section check (final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against 4da5bd1ed3b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:

- `depgraph.supplier_edges`, before and after: the one new edge is AbelianSchemesAndArithmeticModuli,
  on main (Needs of §2.2, Layer 2 Dependencies, its contract). No edge to AbelianDualityAndLifting.
  `sign_problems`: `[]`.
- `design.validate_plan`: `[]`.
- `design_summary`: design of NeronModelsAndHeights: 3 layers, 4 targets, 30 tests, 3 gaps (3 for
  suppliers).
- Every plan gap detail's unit equals the README's (A1)–(A3) text.
- `gates.scan_folder` on the README: every count 0 but the expected `no-imports` (no Lean file at the
  design stage), the same as before the repair.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere.
- `sources check`: 0 problems. The OAI26lib locator gains AbelianVarieties/DualSpec (the class
  DualTheory, fields mul and cube), read at commit 25d68c0 in the worker's cache. No new key, no
  request.

## For the maintainer

- §2.2(b) clause (2) and the full existence statement of §2.3(c) now carry (R₀)_k. These consumers
  take those clauses and should read them as conditional, as the filed text already had them:
  - FunctionFieldLeadingTermsPartII (§§13 and 21 take §2.2(b); it also uses §2.3(c));
  - NeronModelsAndHeightsPartII (§2.3(b)).
  No section id changed.
- New supplier: AbelianSchemesAndArithmeticModuli §§A1.5, A3.2, and §A1.3 named in §3.4/(A3), all on
  main.
- The review's question on BLR §6.4 Theorem 1 stays open: the text was not opened (uncertified), so no
  unconditional quasi-projectivity is planned. On (A3) and GroupSchemesOverABase Layer 5, no change was
  asked and none was made: the filed placement after NeronModelsAndSemistableAbelianVarieties §1.11 is
  kept.
- Ownership: `roadmaps grep` (open heads and main) for the theorem of the cube, and the READMEs on
  main for `[n]` as an isogeny. Both are owned on main by AbelianSchemesAndArithmeticModuli (§§A1.5,
  A3.2), which the other hits cite; JacobianChallenge Layer E has the field case. Cited, not restated.

## Beyond the filed text

- The explicit hypothesis (R₀)_k on §2.2(b)(2) in place of "(R₀) and the class of the dual", with the
  two clauses cited to AbelianSchemesAndArithmeticModuli §§A3.2 and A1.5, and the library's cube
  formula written out.
- §2.3(c)'s unconditional part (`N⁰` satisfies every clause after the first; quasi-projective whenever
  `N` is).
- C05's sentence relating §2.2(a) to DivisorClassesOnSurfacesOverFiniteFields §10.4.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §2 (b) the class of Néron models | §2.2(b) | reworded, as the filed §2(c) conditions it (F01): filed "the class holds given the class of the dual (ADL §4) and (R₀)"; now (1), (3), (4) unconditional, (2) given (R₀)_k, and the filed form is said to follow |
| §2 (c) status and route | §2.2(c), route of (2) | reworded (F01): status T1 for (1), (3), (4), T2 for (2) as filed; "proved in the collection's Lean development" kept; the multiplication and cube clauses that the class of the dual gives the route are cited to AbelianSchemesAndArithmeticModuli §§A3.2, A1.5 |
| §2 (d) comparisons | §2.2(d) | reworded: the manuscript's quasi-projectivity "given (R₀)_k" (F01) |
| §2 (a) definitions | §2.2(a) | same; one sentence added naming DivisorClassesOnSurfacesOverFiniteFields §10.4 (C05) |
| §3 (c) class of identity models | §2.3(c) | reworded (F01): filed "holds given the class of §2(b)"; now quasi-projective whenever `N` is, and existence given (R₀)_k through §2.2(b)(2) |
| §3 comparisons | §2.3 Comparisons | reworded in the roadmap's own words (F02) |
| §4 comparisons (ADL §1, Addition 8) | §3.4 Comparisons | reworded: "the family's AbelianDualityAndLifting plans it" (C04) |
| "Conventions and notation" (ADL §1(a)) | Conventions | reworded: "that the family's AbelianDualityAndLifting plans" (C04) |
| §1 (d)(ii) places of large degree | Summary, Layer 1 opening | reworded: "arbitrarily large degree" (C01); §1.1(d)(ii) itself unchanged |
| §1 addition (A1) | Exact supplier contracts, (A1) | same statement; its Check reworded (C06) |
