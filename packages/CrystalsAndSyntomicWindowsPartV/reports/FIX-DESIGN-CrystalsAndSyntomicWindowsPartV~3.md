# FIX-DESIGN-CrystalsAndSyntomicWindowsPartV~3: repair of the design, round 3

Review answered: REV-DESIGN-CrystalsAndSyntomicWindowsPartV~2 (head 5c40e18). It has three findings (F01, F02,
F03, all P2), no small corrections, no format notes, and one question for the author. Files changed:
`packages/CrystalsAndSyntomicWindowsPartV/design/README.md` and `packages/CrystalsAndSyntomicWindowsPartV/design/plan.json`.
`sources.toml` is unchanged. All three findings are right and have been applied.

## F01 (P2) — applied

Old → new: the route of §0.3 called `R/𝔪^(N − r)` local even when `r = N`. It now handles `r = N` first
(`𝔪^0 = R`, covering `N = 0`), then passes to the quotient, nonzero and local as `N − r ≥ 1`. The `N = 0`
Check gains the review's full-rank witness; the plan test follows.

## F02 (P2) — applied

Old → new: in §0.4, "the leading coefficient of `F` is a nonzero integer, … so the degrees agree" became:
`ℤ → R` and `ι` are injective, so natural degrees are kept, `F = 0` included (possible only for
`P = Q = 1`). The degree-zero Check now names the zero test; the plan test follows.

## F03 (P2) — applied

Old → new: on the Needs lines of §§1.1 and 2.2 and in both Dependencies paragraphs, every citation of the seven
family suppliers now carries a sign. For example, `CrystalsAndSyntomicWindows 1.1; … 2.3; … 3.4` became
`CrystalsAndSyntomicWindows §§1.1, 2.3 and 3.4`. The plan's supplier sections and its 30 family prerequisites
are signed the same way.

## Evidence for F01

- At the Mathlib pin, `IsLocalRing` extends `Nontrivial`. For `M = [1]` over `ℤ` with `𝔪 = 2ℤ` we have
  `r = N = 1`, and `ℤ/𝔪^0 = 0` is not local. The theorem still holds there: `1 ∈ ℤ`.
- The new case split. If `r = N`, the claim is `det M ∈ R`. If `N − r ≥ 1`, then `𝔪^(N − r) ⊆ 𝔪 ≠ R`, so the
  quotient is nonzero. A prime `P ⊇ 𝔪^k` contains every `x ∈ 𝔪` (because `x^k ∈ P`), so `P = 𝔪`. Hence
  `R/𝔪^k` has the single maximal ideal `𝔪/𝔪^k`, and `det Z ∉ 𝔪` is a unit there.
- Pattern search for the same construction: no other route of the README passes to a quotient by a power of an
  ideal. The other locality claims concern rings that are nonzero:
  - §1.1 (a): `R` maps onto a field;
  - §2.2 (c): `W(k)`;
  - the planned §R07.1.45: `Λ` has a counit onto `k`, and for `r = 0` the matrix `(D_i(u_j))` is empty.

## Evidence for F02

- At the pin, `Polynomial.resultant f g m n` takes the degrees `m = f.natDegree`, `n = g.natDegree` as defaults.
  `resultant_map_map` (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean:137`) is stated at explicit
  degrees, and `resultant_zero_right_deg` (line 163) gives `resultant f g m 0 = g.coeff 0 ^ m`.
- So for `deg Q = m ≥ 1`, `Res(Q, 0) = 0^m = 0` and the zero test drops out. For `m = 0` (`P = Q = 1`),
  `Res(1, 0) = 0^0 = 1`. This is the review's example, and every hypothesis of §0.4 holds in it.
- The new argument. A nonzero integer `n` is a non-zero-divisor of the nonzero ring `R`, so `n·1 ≠ 0`, and
  `ℤ → R` is injective. `ι` is injective, as §0.4 already states. Then `natDegree F_R = natDegree F_(ℤ_p) =
  natDegree F` and `natDegree P = natDegree P₀`. `resultant_map_map` at those degrees gives
  `Res(P, F) = ι(Res(P₀, F))` with no assumption that `F ≠ 0`.
- Pattern search:
  - §2.2 (a) takes the degree of `F_R` as its default and asserts nothing about leading coefficients.
  - §2.2 (f), at `g = 0`, has `b_G = 1`, `I` empty and `w = F(v)` with `F = 0`. Both sides are `1`, consistent
    with the new degree-zero Check.
  - The planned §A6.44 compares `∏ F(a_i)` over the roots of monic polynomials. That product does not depend on
    the degree of the test, and its integer approximants of `cQ` keep the leading coefficient `c`.
  - The plan's statements contain no leading-coefficient claim.

## Evidence for F03

- Where the suppliers stand now. Six of the seven have accepted designs on the board's main:
  - CrystalsAndSyntomicWindows, "REV-DESIGN-…~2 (accepted)", 53bc0c5;
  - its Part III, eae3d4b;
  - its Part IV, 9b13b67;
  - AbelianDualityAndLifting, cf4b5e5;
  - AbelianDualityAndLiftingPartII, a689547;
  - NeronModelsAndHeightsPartII, 407c739.

  The six also stand in the board-main `merge-order/ORDER.txt` (lines 552–559), though not yet in this
  branch's copy. TransferToTheTorus has its triage only. Its triage table maps filed §1(a)–(f) to sections
  1.1–1.6, so its trace sums (filed §1(c)) are §1.3.
- The reason given last round (the tools cannot read these names yet) concerns the tools, not the text. The
  brief's house rule asks for a sign on every supplier section on a Needs line or in a Dependencies paragraph.
- The bare form did not in fact lose edges in the dependency check. Against board-main's ORDER, the old README
  and the signed README both give "179 roadmaps, 1074 edges, 0 problem(s)" and are placed after
  CrystalsAndSyntomicWindowsPartIV. Against the branch ORDER, both give 1068. The sign is still the house rule,
  and `depgraph.sign_problems` returns `[]` for both the changed lines and the whole README.
- Every signed id was checked by heading and clause at the accepted designs (table below).
- Pattern: the remaining unsigned family citations stand in route and Conventions prose, which no dependency
  reader parses. The previous repair signed none of them, and this round leaves them as they are (rule 4a). The
  supplier-contract subsections already name their roadmap in the heading.

## Supplier citations of the changed sections

The table lists the citations of §§1.1 and 2.2 whose form changed. Ids were read at the accepted designs on board main
(`git show origin/main:packages/<X>/design/README.md`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §1.1 | yes (accepted design) | yes | (c) `GW`, (e) Teichmüller evaluation, (f) Witt vectors, (l) Frobenius lifts and `E` |
| 1.1 | CrystalsAndSyntomicWindows §2.3 | yes | yes | (b) Fr/Ver on fibres, (e) maps of universal vector extensions, (f) dimensions, (g) coordinates, (h) `pc`, (i) `ṽ` |
| 1.1 | CrystalsAndSyntomicWindows §3.4 | yes | yes | headline (1) `ṽ` injective; (a) fibrewise criterion with the differential ingredient; (b) kernels of isogenies |
| 1.1 | CrystalsAndSyntomicWindowsPartIII §3.3 | yes | yes | (d) "Tangent maps of lifts" |
| 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (e) packages, (g) the class of crystal theories |
| 1.1 | AbelianDualityAndLifting §1.1 | yes | yes | (a) groups over a base, (g) tangent modules |
| 1.1 | AbelianDualityAndLifting §2.3 | yes | yes | (image), (surjectivity criterion), (dim), (positive degree), (degree of a composite), (rank) |
| 1.1 | AbelianDualityAndLiftingPartII §1.1 | yes | yes | (a) weak completeness and dagger-finiteness (iii)–(iv), (b) reductions |
| 1.1 | AbelianDualityAndLiftingPartII §1.2 | yes | yes | (c) universality, (e) existence |
| 1.1 | AbelianDualityAndLiftingPartII §3.5 | yes | yes | (e) (H2): models |
| 2.2 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (c), (e), (f), (l) as above |
| 2.2 | CrystalsAndSyntomicWindows §2.3 | yes | yes | (b) `Ver ∘ Fr = p` on fibres |
| 2.2 | CrystalsAndSyntomicWindows §3.4 | yes | yes | (AS), first statement |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (e) naturality of `P`, (g) (C1)–(C4) |
| 2.2 | AbelianDualityAndLifting §2.3 | yes | yes | the clauses of (Isog) |
| 2.2 | AbelianDualityAndLiftingPartII §1.1 | yes | yes | (a) dagger-finiteness of `W(k)`, (b) `π_W` a reduction |
| 2.2 | AbelianDualityAndLiftingPartII §1.2 | yes | yes | (e) (UV) |
| 2.2 | AbelianDualityAndLiftingPartII §3.5 | yes | yes | (e) (Mod) |
| 2.2 | NeronModelsAndHeightsPartII §1.1 | yes | yes | (a) the fitted (Frobenius) polynomial in `ℚ[X]` and its trace, (b) the theorem for `G`, (c) (FP) |
| 2.2 | TransferToTheTorus §1.3 | planned id (triage only) | the filed §1(c) states it | trace sums `Σ_x tr(A_x)`; the triage maps filed §1(c) to 1.3 |

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 route, case `r = N` | `M = [1]` over `ℤ`, `𝔪 = 2ℤ`; `N = 0`; identity `2 × 2` over a field | `r = N`, `𝔪^0 = R`, `det = 1 ∈ R` each time; `ℤ/𝔪^0 = 0` | trivial case, no quotient used | split added |
| §0.3 route, `N − r ≥ 1` | `[[2,1],[2,3]]` over `ℤ` at `2ℤ`; `diag(p,p)` over `ℤ_p`; `diag(1,0)` over a field; `diag(x, 1+y)` over `𝔽_p[x,y]` at `(x,y)` | first: `Z = [[0,1],[1,0]]`, `MZ = [[1,2],[3,2]]`, `det(MZ) = −4 = det M · det Z`, `det Z = −1` a unit mod 2, `det M = 4 ∈ 2ℤ`; second: `Z = I`, `p² ∈ (p²)`; third: `R/0` a field, `det M = 0`; fourth: `r = 1`, `det = x(1+y) ∈ 𝔪` | quotient nonzero and local in each; conclusion holds | none |
| §0.3, the claim that `R/𝔪^k` (`k ≥ 1`) is local | `R = ℤ`, `𝔪 = 2ℤ`, `k = 2` | primes of `ℤ/4` are those containing `4`, so only `(2)`; `3` is a unit (`3·3 = 9 ≡ 1`) | true | stated with its reason |
| §0.3 Check, full rank | `M = [1]`, `𝔪 = 2ℤ` | `det = 1 ∈ ℤ = 𝔪^0`; `ℤ/ℤ` has no maximal ideal | true; separates the route's two cases | Check extended |
| §0.4 route, degrees | `F = 0` with `deg Q = 0`; `F = 0` with `deg Q = 2`; `F = 2X + 1`, `R = ℤ_2`; `F = 2X + 1`, `R = W(κ) × W(κ)` | `Res(1,0) = 0^0 = 1`; `Res(Q,0) = 0² = 0`, excluded; `2 ≠ 0` in `ℤ_2`, degree `1` kept; `2 ↦ (2,2) ≠ 0`, degree `1` kept | the degrees agree for every admitted `F` | sentence replaced |
| §0.4 route, the rest with `F = 0`, `P = Q = 1` | `R = ℤ_p`, `s = ι = id` | `Res(P,0) = 1 = 1·1`, `y = 1` fixed, `z = 1`, `abs(Res(P₀,0))_p = 1 ≤ 1` | the route goes through | none |
| §0.4, injectivity of `ℤ → R` | `R` nonzero, `n ≠ 0` a non-zero-divisor; `R = 𝔽_p` (excluded) | `n·1 = 0` would make `n` kill `1 ≠ 0`; in `𝔽_p`, `p·1 = 0` and the hypothesis fails | needs exactly the stated hypothesis | none |
| §0.4 Check, degree zero | `P = Q = 1` and the tests `F = 0`, `F = 3`, `F = X` | `Res = 1`, `1`, `1` (degree-`0` first argument: `Res(1, F) = 1`) | true; the hypothesis holds for every test | Check extended |
| Signed citations (F03) | depcheck against the branch ORDER and against the board-main ORDER, old and new README | 1068 = 1068 edges; 1074 = 1074 edges, placed after CrystalsAndSyntomicWindowsPartIV, 0 problems | no edge lost or added | signs added |

## Checks

Dependency check (the command of the brief) on the final README:

    candidate: CrystalsAndSyntomicWindowsPartV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 179 roadmaps, 1068 edges, 0 problem(s)

There is no UPWARD or CYCLE line. On the README before this round the same command gave the same two lines.

Section check (the command of the brief) on the final README (`TauCetiRoadmap/CrystalsAndSyntomicWindowsPartV/README.md` shortened to `README.md`):

```text
UNRESOLVED: README.md:372: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: README.md:372: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: README.md:372: CrystalsAndSyntomicWindows §3.4: no roadmap has that name
UNRESOLVED: README.md:372: CrystalsAndSyntomicWindowsPartIII §3.3: no roadmap has that name
UNRESOLVED: README.md:373: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: README.md:373: AbelianDualityAndLifting §2.3: no roadmap has that name
UNRESOLVED: README.md:373: CrystalsAndSyntomicWindowsPartIV §3.4: no roadmap has that name
UNRESOLVED: README.md:374: AbelianDualityAndLiftingPartII §1.1: no roadmap has that name
UNRESOLVED: README.md:374: AbelianDualityAndLiftingPartII §1.2: no roadmap has that name
UNRESOLVED: README.md:374: AbelianDualityAndLiftingPartII §3.5: no roadmap has that name
UNRESOLVED: README.md:585: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: README.md:585: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: README.md:585: CrystalsAndSyntomicWindows §3.4: no roadmap has that name
UNRESOLVED: README.md:585: CrystalsAndSyntomicWindowsPartIV §3.4: no roadmap has that name
UNRESOLVED: README.md:586: AbelianDualityAndLifting §2.3: no roadmap has that name
UNRESOLVED: README.md:586: AbelianDualityAndLiftingPartII §1.1: no roadmap has that name
UNRESOLVED: README.md:586: AbelianDualityAndLiftingPartII §1.2: no roadmap has that name
UNRESOLVED: README.md:586: AbelianDualityAndLiftingPartII §3.5: no roadmap has that name
UNRESOLVED: README.md:587: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: README.md:587: TransferToTheTorus §1.3: no roadmap has that name
sections: 20 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before this round the check gave 0 findings, because it ignores a bare `Name 1.1` when it knows no roadmap of
that name. All 20 lines are the signed family citations that F03 asked for. The cause is the same in each: the
check resolves names only among the content repository's main and open roadmap pull requests. Six of the
suppliers are accepted designs on the board, and TransferToTheTorus has a triage only. No line concerns a
section that is missing at an accepted design (see the table above), and there is no CYCLE or HELD line. The
lines clear once the suppliers reach the content repository, or open roadmap pull requests.

`roadmaps resolve` on the final README lists two kinds of citation:
- the seven family names, for the same reason;
- the two planned additions, AbelianSchemesAndArithmeticModuli §A6.44 and FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §R07.1.45. At content main eb05099 their layers end at `### A6.43` and `### R07.1.44`, and no open pull
  request takes either id.

It found no Lean name missing. It could not check Lean names outside TauCetiRoadmap on this host; the round adds
no Lean name.

Worker checks, run with the worker's python on the edited files:
- `validate_plan`: `[]`;
- `design_summary`: "3 layers, 4 targets, 26 tests, 2 gaps (2 for suppliers)", unchanged;
- `depgraph.sign_problems`: `[]`, both for the changed lines and for the whole README.

No changed line is longer than 110 characters.

Lean: a design has no `Suggested.lean`, so nothing was elaborated and no `#check` file was needed. The round adds
no declaration.

## Sources

No source was fetched or added. `sources.toml` is unchanged, and `needs-references.toml` was not written. The
repairs rest on the pinned Mathlib (`IsLocalRing`, `Polynomial.resultant`, `resultant_map_map`,
`resultant_zero_right_deg`) and on elementary algebra.

## Ownership against open work

The round adds no construction and changes no owner. The two planned additions keep their suppliers and ids.

## For the maintainer

- No id that another roadmap cites changed. §2.2 (e), which FunctionFieldLeadingTermsPartIII and PartIV cite, is
  untouched.
- The question for the author: which records hold the family contracts. Six of the seven suppliers are accepted
  designs on the board's main (commits listed under F03), and each is in board-main `ORDER.txt` at lines
  552–559. TransferToTheTorus has its triage only; §1.3 is the id its triage gives filed §1(c). Against
  board-main's ORDER this design is placed after CrystalsAndSyntomicWindowsPartIV, with 0 problems.
- The 20 section-check lines above will block at the package stage if the family suppliers are still off the
  content repository then. They are not a defect of the citations. The choice is between merging the suppliers
  first and having the check hold such lines.

## Beyond the filed text

- §0.3 (the design's own general form): its route now handles `r = N` first, and its first Check gains the
  full-rank witness.
- §0.4: its degree-zero Check names the zero test.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Recovery statement after §2(b) | §0.4 | statement unchanged (moved, as before); one sentence of its route reworded (F02) and its degree-zero Check extended |
| §1 Needs | Needs of §1.1 and the Layer 1 Dependencies | reworded: the family citations carry `§`/`§§` (F03); the same sections are cited |
| §2 Needs | Needs of §2.2 and the Layer 2 Dependencies | reworded: the family citations carry `§`/`§§` (F03); the filed "TransferToTheTorus (the trace sum)" stays at its planned id §1.3 |
