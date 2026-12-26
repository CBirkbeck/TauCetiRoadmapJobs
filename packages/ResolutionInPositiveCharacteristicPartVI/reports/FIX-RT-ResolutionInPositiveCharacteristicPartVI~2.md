# FIX-RT-ResolutionInPositiveCharacteristicPartVI~2

Repair of the package after red-team round 2 (passes a and b) on 7a8022a. Pass a raises one finding
(F01, P2), four small corrections and three format notes. Pass b raises three small corrections and
three format notes. Overlapping items are settled once. No stated result was found false, and none
changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json`
are unchanged. One unit changed: `additions/pcii-superdiagonal-quotients.md`, its *Needs:* line only.

## RT-ResolutionInPositiveCharacteristicPartVI~2a/F01 (P2) — applied

Old → new. *Algebraic frames*: "A frame carrying a tuple over `H` to a point with wound reduction has
integral ratio with a frame algebraic over `H`" → "If `y` is a finite tuple with entries in `H` and
`g ∈ U_n(M)` is such that `g·y` has wound reduction for a frame action, some `g′ ∈ U_n(M)` with
entries algebraic over `H` has `‖g′/g‖ ≤ 1`". *Frame gaps* and *Factorisation* rewritten likewise.

Evidence and remarks.

- *The finding holds.* I read the docstrings in the cached library files. `exists_frame_factorization`
  (OAI26lib, FrameFactorization.lean, lines 425–427 of the extraction) and the old *Factorisation*
  sentence share the run "`e`·`f` with `e` integral, `f` based at `g`", nine tokens, and both end
  on the twisted (there "transformed") reduction of `e` having polynomial translation ratio.
  `exists_algebraic_frame` (AlgebraicFrames.lean, lines 331–334) and `norm_frame_ratio_le_one`
  (FrameRatios.lean, lines 561–564) share "over `H` to a point with wound reduction" with the old
  *Algebraic frames* and *Frame gaps* sentences.
- *New wording.* Each sentence now follows the statement of its section (5.4(a), 4.3, 8.4), using the
  section's own terms. *Frame gaps*: "Let `D` be a complete subfield of a complete algebraically
  closed field, with all radii, …, and `H ⊆ C_i ⊆ D` complete subfields with `D/C_i` finite separable
  and …. If `y` is a finite tuple with entries in `H`, `g ∈ U_n(D)` is such that `g·y` has wound
  reduction for a frame action, and `g` has separated branches over every `C_i` with one gap
  `Δ > 1`, then `(C_i)` is not strictly decreasing." *Factorisation*: "If `g ∈ U_n(D)` and a tuple `l`
  whose `τ`-images are polynomials are such that `g·l` has wound reduction for a frame action, there
  are an integral additive substitution `A` and a frame `f` with constant term `g` and entries in the
  polynomial ring of `A` such that `τ(g)/f` is integral and the twisted map of the reduction of `A`,
  applied to the entries of its reduction, gives a frame of polynomial translation ratio." This is
  8.4's conclusion. It names no `e`, and it no longer says "based at".
- *Mechanical check.* I compared the old and new Summary, and every other sentence this round adds,
  with the comment text of the 4875 cached files of the library at commit 25d68c0, counting runs of
  six or more words. Old Summary: the 9- and 8-word runs above. New text: the longest run is 7 words,
  "the image of a p-spanning family of", a fixed mathematical phrase. It lies in the unchanged first
  sentence of *Algebraic frames*, and the match is in an unrelated file (FR/Etale.lean).
- *The pattern elsewhere.* The docstrings of `Suggested.lean` for the same theorems are already worded
  from the statements ("If `y` is a finite tuple over `H` and `g` a frame over `M` with `g·y` of wound
  reduction …"), so they need no change. Pass a's mechanical comparison of the whole README found no
  other shared run of eight words or more in prose.

## RT-ResolutionInPositiveCharacteristicPartVI~2a/C01 (small correction) — applied

Old → new: the *Needs:* line of 5.3 "2.1; AdicSpacesPartII §R0.5; …" → "2.1, 5.1; AdicSpacesPartII
§R0.5; …". The Dependencies paragraph of Layer 5 now reads "5.3 uses 2.1, 5.1, AdicSpacesPartII
§§R0.5 and R0.23 and …".

Evidence. 5.3 assumes "a subfield with a common p-basis", which 5.1 defines, and step 2 of its route
uses the orthonormality in that definition. 5.1 needs no section of this roadmap, so the new edge
makes no cycle. The section check confirms it (below).

## RT-ResolutionInPositiveCharacteristicPartVI~2a/C02, RT-ResolutionInPositiveCharacteristicPartVI~2b/C01 (small correction) — applied

Old → new (ResolutionInPositiveCharacteristicPartIV sections added to the Dependencies paragraphs):
4.2 +§§3.1, 5.1; 4.3 +§5.1; 5.4 +§§1.2, 5.1, 5.2; 8.2 "and its Checks use
ResolutionInPositiveCharacteristicPartIV §§3.2 and 3.5"; 8.4 +§§1.2, 5.1. Pattern sweep: 4.1 +§1.2;
8.3 +§§2.1, 3.1; 9.2 +§§1.2, 2.1; 10.1 +§§1.2, 2.1; 10.4 +§§1.2, 2.1, 2.2, 8.1.

Evidence and remarks.

- The Conventions promise that each layer's Dependencies paragraph names, for every section, the
  sections of ResolutionInPositiveCharacteristicPartIV that it uses. I read the statement of each
  section of the README for the notions of that roadmap it names, and checked each id in its design
  on the board. The frame norm `‖g‖` is §1.2. Bounded series, Tate series and `red` are §2.1. Motions
  and trivial reduction are §2.2. Orthonormal p-bases are §3.1, defined in its opening paragraph.
  Frame actions are §5.1, wound reduction §5.2 and Plücker actions §8.1.
- 8.2: the third Check rests on §3.2 (its second Check: `(s)` is an orthonormal p-basis of
  `𝔽_p(s)((t^ℝ))`) and on §3.5(d) (the unique contractive lift with `Y = C(s) + T`, admissible as
  `‖C(s) + T‖ = 1 ≤ ‖s‖`). These are marked as used by the Checks only, as pass a asks.
- The sweep added only sections whose notions the statement names. Examples: `‖v‖ = δ` in 4.1, `B(K)`
  and an orthonormal p-basis in 8.3, `v ∈ U_m(B(D))` with `‖v‖ ≤ 1` in 9.2 and 10.1, and
  `‖τ(g)/f‖ ≤ 1`, `red`, a motion with trivial reduction and the Plücker action in 10.4. Every layer
  already cited that roadmap, so no supplier edge is new. The dependency check counts 694 edges, up
  from 689.

## RT-ResolutionInPositiveCharacteristicPartVI~2a/C03, RT-ResolutionInPositiveCharacteristicPartVI~2b/C02, RT-ResolutionInPositiveCharacteristicPartVI~2b/C03 (small correction) — applied

Old → new. After the route of 9.3: a sentence saying the scale hypothesis is OAI26lib's, the route does
not use it, and the statement holds without it. 10.1 step 2 now shows that `β` preserves scales and
that `dist(β, ι_*) = dist(β∘C, C∘ι)`. Step 4 shows that the extension `χ^` preserves scales.

Evidence and remarks.

- *Scales.* Let `φ` be a ring map from a field of characteristic `p` into `L[[T]]`, and `d = w^(p^m)`.
  Then `φ(d) = φ(w)^(p^m) = Σ_j φ_j(w)^(p^m)·T^(j·p^m)`, which has no coefficient in degrees
  `1, …, p^m − 1`. An element of the perfect `k` has such roots for every `m`, so its image is
  constant (ResolutionInPositiveCharacteristicPartIV §7.3, second Check). `k ⊆ D` (a complete
  coordinate basis has `k ⊆ D`), and `k` has all radii (ResolutionInPositiveCharacteristicPartIV
  §7.1). This applies to `φ = β∘C` and to `χ`, and `χ^(C(d)) = χ(d)`. The source argues the same way:
  OAI26lib AR/Newton.lean `preservesScales` (line 466 of the extraction), applied in
  FrameRatioCriterion.lean (line 405).
- *Negative control.* The Taylor substitution `f ↦ f(s + T, t)` on `𝔽_p(s)((t))` moves `s`, which has
  no `p`-th root, to `s + T`. It sends `s^p` to `s^p + T^p`, with no coefficients in degrees
  `1, …, p − 1`, as the argument says for `m = 1`.
- *Distance.* `β` is a contractive ring map with `β(T) = T`, so `β = (β∘C)^` by the uniqueness in
  9.1(c). Likewise `ι_*(T) = T` and `ι_*∘C = C∘ι`, so `ι_* = (C∘ι)^`. Then 9.1(c) gives
  `dist(β, ι_*) = dist(β∘C, C∘ι)`, so the inequality of 9.1(a) holds with equality. This is pass b's
  witness, and it holds.
- *9.3.* Steps 1–5 use 9.1(c), 9.1(d) and distance estimates, none of which mentions scales. 9.1(d)
  covers non-integral `x ∈ Q` by `f(x) = f(C(d))·f(C(d⁻¹)·x)`. The hypothesis is filed (filed §13(iii))
  and stays in the statement. The added sentence says that the statement also holds without it.

## RT-ResolutionInPositiveCharacteristicPartVI~2a/C04, RT-ResolutionInPositiveCharacteristicPartVI~2b/N01 (small correction) — applied

Old → new. The [OAI26lib] entry listed `Tensor/{Seminorm, Pushout}`, `NormedSpace/HahnBanach`,
`BerkovichSpectrum/Idempotents`, `Frobenius/NormedLift` and `Unitriangular/CoefficientReduction`
under "Files cited". They now stand in their own sentence: no section cites them, and they hold the
source's forms of statements taken from the suppliers.

Evidence. No locator of the README or of the six units names these six files (grep of the README
and `additions/`). Every other listed file is cited somewhere. I read each file's module docstring
in the cache to confirm what it holds: Seminorm, the ultrametric projective seminorm (AdicSpacesPartII
§§R0.5 and R0.23); Pushout, pushouts of Banach rings (TropicalAndBerkovichArithmetic §0.33);
HahnBanach, projections contractive on a finite family (AdicSpacesPartII §R0.23(a)); Idempotents,
idempotents and clopen sets (TropicalAndBerkovichArithmetic §0.25); NormedLift, contractive lifts of
p-basis images (ResolutionInPositiveCharacteristicPartIV §3.5); CoefficientReduction, reduction of
matrices of bounded series (ResolutionInPositiveCharacteristicPartIV §§1.3 and 2.1).

## RT-ResolutionInPositiveCharacteristicPartVI~2a/N01, RT-ResolutionInPositiveCharacteristicPartVI~2b/N03 (format note) — applied

Old → new, Summary: "derives from them the named input" → "derives from the second the named
input". This now agrees with Downstream consumers and with ResolutionInPositiveCharacteristicPartIV
(its Summary: "derive from the second the named input of ResolutionInPositiveCharacteristicPartIII";
its Downstream consumers: "derives from 9.2 the named input").

## RT-ResolutionInPositiveCharacteristicPartVI~2a/N02 (format note) — applied

Old → new. "From Mathlib" now lists `Module.Projective.exists_dual_eq_one`, with a gloss. In the unit
for ProfiniteCohomologyPartII, `UpperUnitriangularGroup.superdiagonalSubgroup` →
`TauCeti.UpperUnitriangularGroup.superdiagonalSubgroup`.

Evidence. Both names were checked at the pins. `Module.Projective.exists_dual_eq_one` is in
`Mathlib/LinearAlgebra/Dual/Lemmas.lean`, line 210, inside `namespace Module`, over a semifield and
a nonzero vector. `TauCeti.UpperUnitriangularGroup.superdiagonalSubgroup` is in
`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Nilpotent.lean` (namespace
`TauCeti.UpperUnitriangularGroup`). The unit's id, placement and every other line are unchanged.

## RT-ResolutionInPositiveCharacteristicPartVI~2a/N03 (format note) — applied

Old → new, 9.1: "Subrings `S ⊆ T` of `B(L)` form a *step* if `T` lies in the unit ball … `x, y ∈ T`"
→ "Subrings `S ⊆ V` … if `V` lies … `x, y ∈ V`". The definition of improvement changes the same way
("every step `S ⊆ V`", "`t ∈ V`", "`β(C(x)) ∈ V`", "`Y_j ∈ V`"). No other text of 9.1 uses the
letter `V`, and no other section uses steps by letter.

## RT-ResolutionInPositiveCharacteristicPartVI~2b/N02 (format note) — applied

Old → new, opening of Layer 3: "`D` a normed `C`-algebra that is a field" → "`D` a normed field that
is a normed `C`-algebra". This matches `[NormedField D]` in `HasSeparatedBranches` and filed §3 ("Let
C, D, M be normed fields, D a normed C-algebra"). The reading it excludes is a field with a merely
submultiplicative algebra norm, such as `max(‖a‖, ‖b‖)` on `ℚ_p(√p)`.

## Checks

**Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristicPartVI/Suggested.lean`
from the content checkout prints only `declaration uses 'sorry'` for the four theorems (lines 177,
201, 228 and 249), with exit 0. `Suggested.lean` did not change this round, so I ran no new `#check`
comparison. Its 13 elaborated types are those of the worker's `signatures.md`, which round 2 compared
with the README; no README statement of a Lean declaration changed.

**Dependency check.**

    depcheck: 141 roadmaps, 694 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Other checks.** The worker's `gates.scan_*` scans on the README and on the changed unit return
nothing except `scan_no_imports`, a Lean-file scan that has nothing to read in Markdown. The sign
check (`depgraph.sign_problems`) gives 0. `additions.package_problems` and `additions.apply_package`
give 0 problems, with all six units at their ids. `additions.citation_table_problems` lists 5.3 as
the changed section that cites another roadmap; it has rows in the table below.

## Adversarial pass on the changed text

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| Summary, *Algebraic frames* vs 5.4(a) | standard action of `U_2`, `y = (y_0, y_1)` over `H`, `g = e₀₁(a)`; `n ≤ 1` | wound reduction of `g·y = (y_0 + a·y_1, y_1)` gives `‖y_1‖ = 1`, `‖y_0 + a·y_1‖ ≤ 1`; `g′ = e₀₁(−y_0/y_1)` over `H`, `g′/g = e₀₁(−(y_0 + a·y_1)/y_1)` of norm `1`; `n ≤ 1`: `g′ = g = 1` | sentence equals 5.4(a) | reworded (F01) |
| Summary, *Frame gaps* vs 4.3 | `n ≤ 1`; one gap for all `i` | every ratio `1 < Δ`, so embeddings agreeing on `C_i` are equal, `[D : C_i] = 1`, chain constant; the Lean `hgap : ∀ i, HasSeparatedBranches (C i) g Δ` has one `Δ` | sentence equals 4.3 | reworded (F01) |
| Summary, *Factorisation* vs 8.4 | `τ = C`, `c = 0` | `A` identity, `f = C(g)`: constant term `g`, constant entries in `P_id`, `τ(g)/f = 1`, `α_id(red 1) = 1` additive | sentence equals 8.4 | reworded (F01) |
| 10.1 step 2, scales | `d ∈ k`, `d = w^(p^m)`; the Taylor substitution on `𝔽_p(s)((t))` | `φ(d) = Σ_j φ_j(w)^(p^m)·T^(j·p^m)`: degrees `1, …, p^m − 1` vanish for every `m`, so constant; `s ↦ s + T` (no `p`-th root), `s^p ↦ s^p + T^p` | holds; perfectness needed | sentence added |
| 10.1 step 2, distance | `β = ι_*`; `β(T) = T` vs `T ↦ T + T²` | `β = (β∘C)^`, `ι_* = (C∘ι)^`, `dist = dist(β∘C, C∘ι)`; `ι_*`: both `0`; `T ↦ T + T²` is excluded by `β(T) = T` in a formal square | inequality of 9.1(a) with equality | sentence added |
| 10.1 step 4, scales of `χ^` | `d ∈ k` | `χ^(C(d)) = χ(d)`, constant by the computation above; `k` all radii | hypothesis of 9.3 met | sentence added |
| 9.3 without the scale hypothesis | `τ = C`; non-integral `x ∈ Q` | conclusion `dist(C, C) = 0`; `f(x) = f(C(d))·f(C(d⁻¹)·x)` with `‖d‖ ≥ ‖x‖` and `f(C(d)) ∈ Q` (9.1(d)) | route uses no scales | remark added |
| 5.3 needs 5.1 | cycle test | 5.1 needs PadicFunctionalAnalysis §1.3, Tau Ceti and Mathlib only | no cycle (section check 0) | Needs and Dependencies |
| Dependencies, added Part IV ids | each id against its section in the Part IV design | §1.2 frame norm; §2.1 `B`, Tate, `red`; §2.2 motions; §3.1 orthonormal p-basis (opening paragraph); §3.2 second Check `(s)`; §3.5(d) lift with `‖C(s) + T‖ = 1 ≤ ‖s‖`; §5.1 frame actions; §5.2 wound reduction; §8.1 Plücker action | each named in the statement | ids added |
| Layer 3 opening | `ℚ_p(√p)` over `ℚ_p` with the spectral norm; `max(‖a‖, ‖b‖)` | spectral norm multiplicative, a normed field and algebra; `‖√p·√p‖ = p⁻¹ < 1 = ‖√p‖²` under the max norm, not a field norm | the reading is fixed | reworded |
| 9.1 letter `V` | other uses of `V` in 9.1 | none in 9.1; 9.2 uses `V` for the `D`-span of `Y`, another section | no clash | renamed |
| References | the six files | 0 locators in the README and the units; module docstrings read | statement true | sentence split |
| `Module.Projective.exists_dual_eq_one` in 6.1(d) | `K` over `K^q`, `x = 1` | `[Semifield K^q]`, `K` free hence projective, `1 ≠ 0`: a form `λ` with `λ(1) = 1` | hypotheses met | contract added |

## Supplier citations of the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | AdicSpacesPartII §R0.5 | main | in part | the formula `inf max` over presentations is there, for Banach modules over complete Tate rings; for the field `K`, which need not be complete, the README names Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm` beside it, as before |
| 5.3 | AdicSpacesPartII Layer R0 (its section on the product seminorm over an arbitrary nonarchimedean field, §R0.23) | unit of this package; Layer R0 on main ends at R0.22 | yes | (a) the projection lemma for step 2; (b) the cross norm gives `abs(1 ⊗ 1) = 1` |
| 8.2 (Checks) | ResolutionInPositiveCharacteristicPartIV §3.2 | accepted design on the board | yes | second Check: `(s)` orthonormal in `𝔽_p(s)((t^ℝ))` |
| 8.2 (Checks) | ResolutionInPositiveCharacteristicPartIV §3.5 | accepted design on the board | yes | (d): unique contractive lift with prescribed `Y_i` of norm at most `‖x_i‖` |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §7.1 | accepted design on the board | yes | `k` perfect with all radii; `k ⊆ D` for a coordinate basis |
| 10.1 | ResolutionInPositiveCharacteristicPartIV §7.3 | accepted design on the board | yes | second Check: an element with `p^m`-th roots for every `m` goes to its constant term |
| 4.1, 4.2, 5.4, 8.4, 9.2, 10.1, 10.4 | ResolutionInPositiveCharacteristicPartIV §1.2 | accepted design on the board | yes | the frame norm |
| 4.2, 4.3, 5.4, 8.4 | ResolutionInPositiveCharacteristicPartIV §5.1 | accepted design on the board | yes | frame actions |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §5.2 | accepted design on the board | yes | wound reduction |
| 4.2, 8.3 | ResolutionInPositiveCharacteristicPartIV §3.1 | accepted design on the board | yes | orthonormal p-bases |
| 8.3, 9.2, 10.1, 10.4 | ResolutionInPositiveCharacteristicPartIV §2.1 | accepted design on the board | yes | bounded series, Tate series, `red` |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §2.2 | accepted design on the board | yes | motions, trivial reduction |
| 10.4 | ResolutionInPositiveCharacteristicPartIV §8.1 | accepted design on the board | yes | Plücker data and action |

## For the maintainer

- No section id, Lean name or statement changed. ResolutionInPositiveCharacteristicPartVII cites 4.3,
  5.4, 8.4, 10.3, 10.4 and the degree bound of 7.1, all unchanged.
- The unit for ProfiniteCohomologyPartII changed only in its *Needs:* line (the `TauCeti.` prefix,
  now on a line of its own). Its id, 1.7, and its placement are unchanged.
- Pass a asks, as a question for the author, why 6.2(d) and 9.1(b) ask for an orthonormal p-basis
  when the source asks for a finite p-basis with monomial bound `1`. Every use in this roadmap has
  an orthonormal p-basis: 8.3 assumes one, and in 10.1 `D` has one by
  ResolutionInPositiveCharacteristicPartIV §7.1(b) and `L` has the axis `a`. Nothing was changed for it.
- No source was fetched. Everything read is in the worker's cache: the OAI26lib files at commit
  25d68c0 and the ResolutionInPositiveCharacteristicPartIV design on the board.
- No `gaps` entry of the plan turned out to be stated already.

## Beyond the filed text

The remark after 9.3 that its statement holds without the scale hypothesis. The two sentences in the
route of 10.1 that meet the scale and distance hypotheses of 9.1(a) and 9.3, with the locator OAI26lib
AR/Newton.lean `preservesScales`. The sentence of [OAI26lib] on the six files that no section cites.

## Doubts about the filed text

- 9.3 (filed §13(iii)) assumes that the extension of `χ` preserves scales. The route uses no scale
  hypothesis, and the README now says so. The hypothesis stays in the statement as filed.

## Filed text

| filed section | where | row |
|---|---|---|
| §3 (preamble) | Layer 3 opening | same: "a normed field that is a normed `C`-algebra" is filed §3's "normed fields, D a normed C-algebra" (format note of pass b) |
| §4 | 4.1, 4.2 | same statements; Dependencies paragraphs list more ResolutionInPositiveCharacteristicPartIV sections |
| §5 | 4.3 | same statement; Dependencies paragraph lists §5.1 |
| §7 | 5.3, 5.4 | same statements; the *Needs:* of 5.3 adds 5.1 and the Dependencies paragraphs list more sections |
| §11 | 8.2, 8.3 | same statements; Dependencies paragraph lists the sections the Checks of 8.2 use, and §§2.1 and 3.1 for 8.3 |
| §12 | 8.4 | same statement; Dependencies paragraph lists §§1.2 and 5.1 |
| §13 (i)–(iii) | 9.1, 9.2, 9.3 | same statements; the larger ring of a step is written `V`; 9.3 keeps the scale hypothesis as filed, with a remark that its route does not use it |
| §14 (i) | 10.1 | same statement; the route meets the scale and distance hypotheses of 9.1(a) and 9.3 in words |
| §16 | 10.4 | same statement; Dependencies paragraph lists §§1.2, 2.1, 2.2 and 8.1 |
