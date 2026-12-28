# FIX-RT-AbelianDualityOnToriPartII~2: repair of red-team round 2 (passes a and b)

Neither review raises a finding. Both have the verdict "accepted".

- RT-AbelianDualityOnToriPartII~2a lists two small corrections (C01, C02) and one format note (N01).
- RT-AbelianDualityOnToriPartII~2b lists two small corrections (C01, C02) and one format note (N01).

a/C02 and b/N01 make the same remark, so this report settles them in one section. Each note has a section
below. The `## For the human reviewers` sections of both reviews list no finding, and nothing was changed
because of them.

## RT-AbelianDualityOnToriPartII~2a/C01 (small correction) — applied

Change (Setting of Layers 2 and 3): "(2.4(b), and `cLaw` wherever it occurs) take `Y` smooth" →
"(in 2.4(b), the clause on (Cross) and the Four, not the one on the kernel of `u`; and `cLaw` wherever it
occurs) take `Y` smooth".

Evidence. 2.4(b) states three things:

- (Cross) for `J`, given (RV) and a dual pair;
- `F(Y(s))` is the kernel of `u`, under (Cart);
- the Four, given (Cart), (RV) and a dual pair.

The middle clause is (Cart)(2) of CrystalsAndSyntomicWindowsPartII §2.4. I re-read it in that roadmap's
design on the board: it asks only that `Frob ∘ s = s′` and that `A` have a tangent basis on a finite `I`. It
asks no smoothness, and only clause (4) there asks `A` smooth. The Theorem of that section proves (Cart) with
no class argument. `u` is `dlog_δ` in the coordinates of `P.basis`, a tangent basis, so neither `V_Y` nor `J`
enters it.

The V-character of 3.8(d) takes exactly this clause ("−χ vanishes on the kernel of `u` at the torus (2.4(b))").
3.8(d) is stated "with no (RV) and no dual pair", and its route uses `pcLaw`, not `cLaw`. So the old
parenthesis read a smoothness hypothesis on `Y` into 3.8(d) that neither filed §8(d) nor the route has.

The new parenthesis keeps the hypothesis where `J` or `cLaw` enters: (Cross) is about `J`, and the Four ends
in `cLaw`. "`cLaw` wherever it occurs" still covers the four-term hypothesis `e` of the Setting of 3.8(a), (b).

## RT-AbelianDualityOnToriPartII~2b/C01 (small correction) — applied

Change: needs line of 2.4 "§1.1; …" → "§§1.1 and 1.2; …"; Layer 2 Dependencies "2.4 uses 1.1, …" → "2.4 uses
1.1, 1.2, …". By the same pattern (below): needs line of 3.9 "§§1.3 and 3.8" → "§§1.2, 1.3 and 3.8"; Layer 3
Dependencies "3.9 uses 1.3, 3.8" → "3.9 uses 1.2, 1.3, 3.8".

Evidence:

- 2.4(a) defines `vector : column n → U.E` and `pcLaw : U.E → column n`. 2.4(b) defines `cLaw : column n →
  column n`. `column m` is defined in 1.2(e) ("the album of the vector group `𝔾_a^m`") and nowhere in 1.1.
- The second Check of 2.4 compares (b) for `𝔾_m` with `J = id` against the Four of 1.2(a). There
  `C = π − 1 = C₁`, `u = dlog₁` and `cLaw = wild`, which is the sequence `power`, `dlog`, `wild` of 1.2(a).
- 1.2 needs only §§0.11 and 1.1 (and suppliers), so §1.2 before 2.4 or 3.9 makes no cycle. The section check
  below gives 0 findings.

## RT-AbelianDualityOnToriPartII~2b/C02 (small correction) — applied

Change (route of 1.1(f)): "`O_x` is a regular local ring, hence a domain (…)" → "`O_x`, the colimit of the
étale neighbourhoods of a regular local ring of `X` pointed at `x`, is regular (Tau Ceti
`TauCeti.StrictHenselization.isRegularLocalRing`), hence a domain (…)". The name is also on the needs line of
1.1 and under `### From Tau Ceti`.

Evidence. I read `TauCeti/RingTheory/RegularLocalRing/StrictHenselization.lean` at the pinned Tau Ceti
(`f98bd9c`, the rev of `lake-manifest.json`). Line 59 has
`instance isRegularLocalRing [IsRegularLocalRing R] : IsRegularLocalRing (algebra R Ω)` in namespace
`TauCeti.StrictHenselization`, with these variables:

- `R` a commutative local ring;
- `Ω` a field with `Algebra R Ω` and `IsLocalHom (algebraMap R Ω)`;
- both in one universe `u`.

`algebra R Ω` is the colimit of the étale neighbourhoods of `R` pointed in `Ω` (the file's docstring; Stacks
06LN). The stalk `O_x` at a geometric point `Spec Ω → X` over `x₀` is that colimit for `R = O_(X,x₀)`, which is
regular by the hypothesis of (f), with the local map `O_(X,x₀) → κ(x₀) → Ω`. So the step the reviewer found
underived now has its pinned input.

The module has no object file at the pins: `#check` failed with "object file … does not exist". I may not
build it, since it is not an import of `Suggested.lean`, so the declaration was checked in the source as
above.

## RT-AbelianDualityOnToriPartII~2a/N01 (format note) — applied

Change (`sources.toml`, OAI26lib `locator`):

- "Duality.lean lines 106-153 (the instance)" → "Duality.lean (watch_both, test_char, duality and the
  instance theory)";
- "QC.lean lines 15-17" → "QC.lean (the class QCEt)";
- "BirchSwinnertonDyer.lean lines 267-270 and 295-311 (closed terms)" → "BirchSwinnertonDyer.lean (the closed
  terms QCEt.functionBSD and Flat.Theory.functionBSD)".

Evidence. I read the cached extractions at commit 25d68c0 (extraction line = file line + 4):

- Duality.lean: `watch_both` is at OAI26lib line 114, `test_char` at 125, `duality` at 141 and the instance
  `theory` at 154.
- QC.lean: `class QCEt` is at extraction line 19.
- BirchSwinnertonDyer.lean: `QCEt.functionBSD` is at extraction line 271 and `Flat.Theory.functionBSD` at
  line 299.

These are the places the old line ranges covered. The brief allows no line numbers of a source in the
manifest, and declaration names survive edits to the files. `sources check` gives 0 problems.

## RT-AbelianDualityOnToriPartII~2a/C02, RT-AbelianDualityOnToriPartII~2b/N01 (small correction) — not actionable in this package: the renumbering falls to whichever addition to SchemeAndStackFoundations Layer 3 merges second, at the port

No change. Layer 3 of SchemeAndStackFoundations on main (`55e517fd7`) still ends at `### 3.8 Invariant
differentials and the pullback of forms along Abel–Jacobi`. So `3.9` is the id the rule for additions gives
today, and `additions.json` keeps it.

`scratch/overlaps.md` lists the same id added by three open pull requests and three other board packages, with
other subjects. The brief makes this one remark, which "decides nothing else". The worker applies the unit
under the id main leaves free at the port and makes this roadmap's citations follow it. In this README those
are 0.13, the paragraph after 1.2(e), the Conventions, the Layer 0 Dependencies, the contracts and the
References.

## Pattern search

- **The Setting (a/C01).** I grepped for "tangent map", "`Y` smooth" and "Y smooth" in the README, the Lean
  file and the unit. The only other occurrence is the route of 2.4(b): "(Cross) … follows from
  CrystalsAndSyntomicWindowsPartII 2.8 for the smooth `Y`". It concerns (Cross), so it is correct.
- **Own sections used but not listed on a needs line (b/C01).** I scanned every section for references to
  own ids outside its needs paragraph.
  - **3.9** names (QC) of 1.2(b) among the fourteen classes of its statement and listed only §§1.3 and 3.8.
    It now lists §1.2 too. Before, it was reached only through 1.3 and 3.8.
  - **2.5** cites 0.11(d) in two Checks. 0.11 is a need of 1.2, which is on 2.5's needs line, and a Check
    is no need, so this is left as is.
  - **Forward pointers.** 0.11 → 0.13 and 1.2(d), 0.13 → 1.2(d), 1.1 → 1.2(a) (a Check), 1.2 → 0.13 and
    3.9 → 3.12 are comparisons or forward pointers. They are not needs, and listing them would make cycles.
- **Underived regularity (b/C02).** The other places where regular local rings enter are:
  - the route of (e): "(f) applied to `B.gp` (whose specialization maps are injective, `X` having regular
    local rings)" uses the third clause of (f) itself;
  - the route of (h): "a principal ideal domain is noetherian, of dimension at most one, with regular local
    rings" concerns the local rings of `X`.

  Neither needs the new declaration.
- **Line numbers in locators (a/N01).** No `line N` or `lines N–M` remains in the README, `sources.toml`, the
  Lean file or the unit.

## A citation resolved this round: NeronModelsAndHeights

Round 1 note a/N01 asked for section ids on the needs lines once the family's suppliers have folders in the
roadmap repository. Round 1 did not apply it because none had one. That condition now holds for one of them:

- `roadmaps list` shows NeronModelsAndHeights as an open new-roadmap pull request (`9bc9937`, adding the
  folder; main has none). `scratch/open-pull-requests.md` gives its checkout.
- At that head, §1.1 (a) states the end maps `ι_e` over every ring, with `ι_∞ = ι_0 ∘ invert`. §1.1 (b)
  states the line, its torus inclusion and its two ends.
- The README cites exactly these clauses.

So the needs lines of 0.11, 0.13 and 1.1 now cite `NeronModelsAndHeights §1.1` with its sign, instead of
naming it in the pointer clause. The Conventions bullet *The family's suppliers* now says that the needs
lines cite NeronModelsAndHeights by section.

Effects of the change:

- The section check now reads NeronModelsAndHeights at that head and gives 0 findings.
- The supplier edges of this README, computed by the worker's `depgraph.supplier_edges` before and after, have
  the same ten supplier roadmaps; only line numbers moved.

The other six family suppliers have no open content pull request (`roadmaps resolve` lists them as found
nowhere) and keep the pointer form.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Setting: the kernel of `u` needs no smoothness of `Y` | `Y = 𝔾_a` over `G_p` with basis `∂`; `Y = α_p` (tangent basis, not smooth) | `𝔾_a`: `dlog_δ a = δa = T·da/dT`; `δ(Σ c_i^p T^i) = Σ i·c_i^p T^i = 0` iff only `i ≡ 0 mod p` survive, i.e. `a = c_0^p ∈ R^p = F(Y(s))`; `T ↦ δT = T ≠ 0`, `T^p ↦ 0`. `α_p`: (Cart)(2) applies (a tangent basis), while AbelianDualityAndLifting §3.5(a) gives no `V` for it | the clause holds without smoothness; (Cross) and the Four do need `V_Y` | parenthesis narrowed |
| Setting: what keeps `Y` smooth | (Cross) for `J`; the Four; the hypothesis `e` of 3.8(a), (b); the V-watch of 3.8(d) | (Cross) mentions `J = T(V_Y)`; the Four's last map is `cLaw`, built from `L`, the matrix of `J`; `e` names `cLaw`; the route of 3.8(d) uses `u`, `pcLaw`, `loomV` and `V_X` (`X` an abelian scheme, by the Setting) | every use of `V_Y` stays covered; 3.8(d) is free of it | none |
| 2.4 needs §1.2 | order of sections; the Check with `𝔾_m`, `J = id` | 1.2 needs §§0.11, 1.1 only; for `𝔾_m`: `C = π − id = C₁`, `u = dlog₁`, `cLaw = wild`, `F = power`; this is 1.2(a)'s Four `0 → 𝔾_m → 𝔾_m → 𝔾_a → 𝔾_a → 0` | no cycle; the Check's comparison is now covered | needs, Dependencies |
| 3.9 needs §1.2 | order; the class list | (QC) is defined in 1.2(b) and is the eighth class at `p`; 1.2 needs no Layer 3 section | no cycle | needs, Dependencies |
| 1.1(f): `O_x` regular, hence a domain | `X = Spec 𝔽_p[T]` at `(T)`; `X = Spec 𝔽_p[x, y]/(xy)` at the origin; `X` with a zero-dimensional local ring | DVR `𝔽_p[T]_(T)`: pointed colimit `𝔽̄_p{T}`, regular of dimension 1, a domain, and `O_x → O_y` (generic geometric point) is injective. Node: the local ring is not regular, `x·y = 0` in `O_x`, and `x ↦ 0` in the stalk at the generic point of the branch `x = 0`, so the map is not injective. A field `κ`: the colimit is a separable algebraic extension field, regular of dimension 0 | true under the hypothesis, false without it (the node) | route cites the pinned instance |
| 1.1(f): hypotheses of `TauCeti.StrictHenselization.isRegularLocalRing` | `R = O_(X,x₀)`, `Ω` the field of the geometric point | `R` local and regular (hypothesis of (f)); `R → κ(x₀) → Ω` is local; `R`, `Ω` in one universe for schemes in universe `0` | all satisfied | none |
| NeronModelsAndHeights §1.1 on three needs lines | its §1.1 at the open head | (a): `ι_∞(T + T⁻²) = T⁻¹ + T²`, as its Check, matching 0.11's `ι_∞` with `ι_∞(w)[−i] = w[i]`; (b): `j : Spec G_p → ℙ¹`, ends `[0 : 1]`, `[1 : 0]`, as 0.13 uses | states what is used | needs lines signed |
| OAI26lib locator by names | the four Duality declarations; `QCEt`; the two closed terms | found at OAI26lib lines 114, 125, 141, 154; QC.lean extraction line 19; BirchSwinnertonDyer.lean extraction lines 271, 299 | the names cover the old ranges | locator |

## Supplier citations of the changed sections

The needs lines of 0.11, 0.13, 1.1, 2.4 and 3.9 changed. Their other supplier items are unchanged pointer
clauses, whose ids the Dependencies list. I confirmed again that those section headings exist:

- CrystalsAndSyntomicWindows §§2.3 and 3.4;
- CrystalsAndSyntomicWindowsPartII §§1.1, 1.2, 2.4, 2.7, 2.8 and 3.5;
- CrystalsAndSyntomicWindowsPartVI §1.1;
- AbelianDualityAndLifting §§1.1, 2.3, 2.4, 3.5 and 3.6;
- AbelianDualityAndLiftingPartII §1.2.

All of these are on the board's designs. AbelianDualityOnTori §§1.1, 1.3, 1.4, 1.5, 2.6, 2.8, 3.9 (a)–(e),
3.10, 3.11 (a)–(e) and 3.12 (a)–(d) are in its latest design text on the board (branch of
FIX-DESIGN-AbelianDualityOnTori~2). Both passes of this round read what each clause states.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | NeronModelsAndHeights §1.1 | yes, at the head of its open pull request (`9bc9937`) | yes | (a): the end maps over every ring, the identity on coefficients and `T^i ↦ T^(sgn(e)·i)`; `ι_∞ = ι_0 ∘ LaurentPolynomial.invert` |
| 0.13 | NeronModelsAndHeights §1.1 | yes, same head | yes | (b): `ℙ¹` over `𝔽_p`, the torus inclusion through the chart with `T = X₀/X₁`, the ends `[0 : 1]` and `[1 : 0]` |
| 1.1 | NeronModelsAndHeights §1.1 | yes, same head | yes | (a): `G_p`, `L_p` and the end maps, for the tips `Spec ι_v` |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, at its open head (`f01f9a3`, read by the section check) | yes | unchanged item |
| 2.4 | CrystalsAndSyntomicWindowsPartII §2.4 (via the Dependencies) | yes, board design, heading "2.4 The Cartier sequence" | yes | (2) asks a tangent basis and no smoothness; (4) asks `A` smooth; the Theorem: (Cart) holds |
| 2.4 | CrystalsAndSyntomicWindows §§2.3(h), 2.3(i), 3.4; CrystalsAndSyntomicWindowsPartII §§1.1(e), 2.8, 3.5(c), 3.5(e); AbelianDualityAndLifting §§1.1(b), 1.1(g), 3.5(a), 3.5(c), 3.6(a); AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c) (via the Dependencies) | yes, board designs | yes | unchanged items |
| 3.9 | AbelianDualityOnTori §§1.1(c), 1.1(d), 1.3(c), 1.4(b), 1.5(b), 2.6(b), 2.6(d), 2.8(e), 3.9(b)–3.9(e), 3.10(c), 3.10(e), 3.11(c), 3.11(d), 3.12(c) (via the Dependencies) | yes, its design on the board | yes | unchanged items; clause letters present |
| 3.9 | AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII sections of the Dependencies | yes, board designs | yes | unchanged items |

## Checks

`Suggested.lean` is unchanged. `lake env lean packages/AbelianDualityOnToriPartII/Suggested.lean`, run from the
content checkout, exits 0. Its only output is six warnings "declaration uses `sorry`", at lines 76, 82, 88, 95,
114 and 121. Because the file did not change, its ten elaborated types are those of `scratch/signatures.md`,
so no `#check` pass was needed again.

Dependency check:

    depcheck: 161 roadmaps, 1044 edges, 0 problem(s)

The same command on the unchanged README (from `HEAD`) gives the same line. One earlier run printed
"156 roadmaps, 1025 edges, 0 problem(s)" for the edited README. Re-runs of both versions then gave the line
above, so the difference was in the environment between runs, not in this README.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 55e517fd7b03 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Further checks:

- `sources check packages/AbelianDualityOnToriPartII/sources.toml`: 0 problems.
- The worker's README scans all return `[]`: `scan_process_residue`, `scan_tex_residue`, `scan_latex`,
  `scan_pr_numbers`, `scan_private_paths` (README and `sources.toml`) and `readme_identifiers_missing`.
- `roadmaps resolve` lists the six family suppliers with no open content pull request (unchanged; their ids
  stand in the Dependencies) and no Lean name found nowhere.

## For the maintainer

- NeronModelsAndHeights is now cited with its sign on three needs lines, so its open pull request is a supplier
  edge that the scheduler sees. Its §1.1 must keep clauses (a) and (b) as they are at `9bc9937`.
- No name of this roadmap changed, and no Lean declaration changed. The supplier addition (SchemeAndStackFoundations
  §3.9) is unchanged.
- The §3.9 id of SchemeAndStackFoundations is shared with six other additions in flight (see the section on
  a/C02 and b/N01 above).

## Beyond the filed text

- The route of 1.1(f) now derives the regularity of `O_x` from the pinned
  `TauCeti.StrictHenselization.isRegularLocalRing`. The filed route says only "`O_x` is a domain (a regular
  local ring)". The same name is listed in the needs line of 1.1 and under `### From Tau Ceti`.
- §1.2 is on the needs lines of 2.4 and 3.9.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Setting of §§4–8 ("`d : Y′ → Y` likewise") | Setting of Layers 2 and 3 | reworded (as in round 1); the smoothness of `Y` is now attached to the clauses of 2.4(b) that use `V_Y` or `J`, not to the clause on the kernel of `u` |
| §1 (f), its route | 1.1(f), route and needs line | reworded; the filed step "`O_x` is a domain (a regular local ring)" is kept and given its pinned input for regularity |
| §1 (needs) | 1.1, needs line | same statement; NeronModelsAndHeights cited by section |
| §2, the facts (i)–(v) about `diff` | 0.11, needs line | same statement; NeronModelsAndHeights cited by section |
| §2, the Addition's "Use here" | 0.13, needs line | same statement; NeronModelsAndHeights cited by section |
| §4 (needs) | 2.4, needs line and Dependencies | same statement; §1.2 added to the needs |
| §9 (needs) | 3.9, needs line and Dependencies | same statement; §1.2 added to the needs |
