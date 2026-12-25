# FIX-RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~1

Repair of red-team round 1 (passes a and b) on the package's pull request. Findings: `~1a/F01`,
`~1a/F02`, `~1a/F03`, `~1b/F01` (all P2); small corrections `~1a/C01`–`C04`, `~1b/C01`–`C03`; format
notes `~1a/N01`–`N02`, `~1b/N01`–`N03`. Files changed: `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/README.md`,
`Suggested.lean` (two docstrings only), `sources.toml` (locators of DG16 and BAL24) and
`additions/completed-path-algebra.md` (one Check). `metadata.toml`, `design/plan.json` and
`additions.json` are unchanged.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~1a/F01, RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~1b/F01 (P2) — applied

One false Check, raised by both reviews. §1.2, old: "… is not symmetrizing". New: "… is not the
canonical trace" (the `(0 1; 1 c)` form kept), plus: in `A₁` it is still a nondegenerate trace
(commutative algebra, determinant `−1`); in `A₂` it is not a trace (`T_t·T_{ts}` has `T_s`-coordinate
`1`, `T_{ts}·T_t = T_{tst}` has `0`). No other occurrence.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~1a/F02 (P2) — applied

McKaySkewGroup §§5.1 and 5.3 (main) state the algebra. New §4.2 bullet:
`H_{t,c} = (T(V) ⋊ W)/([x,y] − z)` with `V = 𝔥* ⊕ 𝔥`, basis `(x, y)` and central
`z = −t + 2Σ_S c(s)s`. The `ℤ/2` Check gives `z`. Updated: §4.2 *Needs:*, Layer 4 Dependencies, the
McKaySkewGroup supplier entry. Scope: "rank one included" → a citation of McKaySkewGroup.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~1a/F03 (P2) — applied

§3.1, old: "any two differ by a function `A/X → ℂ^×`". New: two with the same restriction to `X`
differ by `μ : A/X → ℂ^×` (Schur's lemma); in general `P′` is such a multiple of `M P M⁻¹`. The Tau
Ceti predicate now covers the fixed-restriction case only, as its field `apply_inclusion` (line 96
of its file) requires. §§3.2–3.3 use only existential choices.

## RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~1a/C01 (small correction) — disputed

The six layer-and-title citations stay: the section check refuses `§0.2` on a *Needs:* line until
the unit is in the supplier. Probe (scratch copy, §5.1 citing `RepresentationTheory/QuiverRepresentations §0.2`):
`UNRESOLVED: …:1025: QuiverRepresentations §0.2: not in the README`, `sections: 1 finding(s)`
(blocking). The switch belongs to the port (previous round's N01).

## Small corrections and format notes applied

- `~1a/C02`: `IsRightEquivalent` docstring "automatically continuous" → "for finite arrow sets, …
  automatically continuous". Same qualifier in §5.4's sentence on `IsRightEquivalent`.
- `~1a/C03`, `~1b/C02`: §2.5 now defines `π : 𝔤 → 𝔤(λ, −1)` as the projection along the other weight
  spaces (BDT20, Lemma 6.5; BDT20 line 1002).
- `~1a/C04`: §6.1 de Rham context now reads "`k` algebraically closed of characteristic `0`, `e = k`
  (AGKRRV, §1.1.2)". AGKRRV line 1099 requires `e` algebraically closed, and line 1101 sets `e = k` in
  de Rham.
- `~1a/N01`: §7.3 now cites "DG16, §1.4.2, after Corollary 1.4.3" (DG16 line 472).
  `sources.toml` locator updated.
- `~1a/N02`: the module docstring of `Suggested.lean` now says the §1.1 facts are standard facts,
  not headline theorems.
- `~1b/C01`: §5.7 and the scope section now say both settings of the splitting theorem are targets.
  They are proved by DWZ08's route, and without loops there is no symmetric form, so no condition on
  `char k` is needed. This is what `Suggested.lean` already states. The loop-free case was previously
  listed as "cited".
- `~1b/C03`: the unit's first Check now uses: `1 − x` is a unit of `k[[x]]`, and its image `−x` is not.
- `~1b/N01`: §4.2 now says that BAL24, §2.3, writes the homogenized family in the exchanged
  convention (BAL24 lines 323–335: `x ∈ 𝔱`, `y ∈ 𝔱*`). The `sources.toml` locator is updated.
- `~1b/N02`: TypeAHeckeAlgebras §§1.1 and 1.4 (on main) were added to the §1.2 *Needs:* line, to the
  Layer 1 Dependencies, and as a new supplier subsection, as the README already does for other
  comparisons (§2.6, §6.5).
- `~1b/N03`: the Layer 6 Dependencies now list every item of the §§6.1–6.5 *Needs:* lines. This also
  adds GlobalShtukasAndFunctionFieldLanglands §1.4 for §6.2, which the note did not list.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.2 Check, coordinate `τ′` on `T_s` | `A₁`, any `c`; `c = 0`; `A₂` with `s, t` | `A₁`: `τ′(T_1²)=0`, `τ′(T_1T_s)=1`, `τ′(T_s²)=c`, det `−1`, algebra commutative; `A₂`: `T_tT_{ts} = (cT_t+1)T_s = cT_{ts}+T_s` → `1`; `T_{ts}T_t = T_{tst}` (`ℓ = 3`) → `0`; at `c = 0` `1` vs `0` | trace in `A₁`, not a trace in `A₂`; not the canonical trace in both | reworded, `A₂` witness added |
| §3.1 uniqueness | `A = X = S₃`, `χ` of degree 2, `P′ = MPM⁻¹`; `(Q₈, Z, χ)`; `A = X = C₂` | different restrictions: covered by the conjugate clause with `μ = 1`; equal restrictions: `μ : Q₈/Z → ℂ^×`; `A/X = 1` gives `P′ = P` | true in each case | restated |
| §3.1 proof step | `P′(a)P(a)⁻¹P(x)` | `= P′(a)P′(a⁻¹xa)P(a)⁻¹ = P′(x)P′(a)P(a)⁻¹`; `μ(ax) = P′(a)P′(x)P(x)⁻¹P(a)⁻¹ = μ(a)` | commutes, constant on cosets | — |
| §4.2 rank one | `ℤ/2` by `−1`; `ℤ/3` by `ζ`; trivial `W`; `ℤ/4` via `ℤ/4 → ℤ/2`; `t = c = 0` | `α_s = ax`, `α_s^∨ = by`, `ab = 2`, product `2`; `z = −t + 2cs`, values `2c − t` / `−2c − t`; `z = −t + 2c(g)g + 2c(g²)g²`; `z = −t`, Weyl algebra for `t ≠ 0` (McKaySkewGroup §5.3 Check); `S = {g, g³}`, kernel `{1, g²}`; `z = 0`, `Sym(V) ⋊ W` (both roadmaps' Checks) | the ideals coincide, `z` central | bullet and Check added |
| §4.2 sign | `[y,x] = t − 2cs` (EM10 Ex. 3.4) against `cbhRelator = ι(b0)ι(b1) − ι(b1)ι(b0) − z` | `xy − yx = −t + 2cs`; reversed reading gives `z = t − 2cs` | `b0 = x`, `b1 = y` with `z = −t + 2Σc(s)s` | pinned in the Check |
| §4.2 BAL24 | BAL24 §2.3 at `ℏ = t` | `t⟨y,x⟩ − tΣ c(s)⟨y,α_s^∨⟩⟨x,α_s⟩s` = exchanged convention with `c ↦ tc` | agrees with `H_ℏ ⊗ ℂ_{ℏ=t} ≅ H_{t,tc}` | attribution reworded |
| §5.7 loop-free status | no loops, `char 2`: `W = ab`; `W = ab + ba`; 2-cycle pairing `A_{12} × A_{21}` | trivial; `ab + ba ∼ 2ab = 0`, reduced; rank normal form by independent base changes, no `1/2` | route (i) needs no `char` condition without loops | status sentence |
| §6.1 de Rham | `k = ℂ`; `k = ℚ` | `e = ℂ` algebraically closed; `e = ℚ` excluded by AGKRRV §1.1.2 | hypothesis forced by `e = k` | stated |
| `IsRightEquivalent` continuity | finitely many arrows; infinitely many loops `x_i` | `𝔪ⁿ = (𝔪)ⁿ` (finitely many paths of length `n`); `Σ_i x_i²` is in `𝔪²` but not a finite sum of products | argument needs finiteness | docstring qualified |
| unit Check `x ↦ 1 + x` | `k[[x]]`, any field | `(1 − x)⁻¹ = Σ xⁿ`; image `1 − (1 + x) = −x`, constant term `0`, not a unit | no endomorphism | witness replaced |
| §2.5 `π` | BDT20 Lemma 6.5 | `γ(v) = π(φ_spr(v))`, `π` the natural projection | matches | defined |

## Checks run

- **Elaboration** (`lake env lean` on `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/Suggested.lean`,
  from the content repository): four warnings `declaration uses 'sorry'` (lines 81, 184, 203, 224),
  nothing else, exit 0. Only two docstrings changed, and no signature or binder did. I did not rerun
  the `#check @name` comparison: the elaborated types in the job's `signatures.md` still apply
  (none lost a binder).
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 124 roadmaps, 577 edges, 0 problem(s)`.
  No UPWARD, CYCLE or `moved:` line.
- **Section check** (`gate --sections`):
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)`
  and `sections: 0 finding(s) against a6a25d8cea3b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- `roadmaps resolve`: one lead, `QuiverRepresentations §0.2`, the package's own supplier addition
  (`additions/completed-path-algebra.md`), which is expected before the port.
- No gate failures were listed for this round.

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | TypeAHeckeAlgebras §1.1 | yes (main) | yes | the carrier `TauCeti.TypeAHeckeAlgebra` |
| 1.2 | TypeAHeckeAlgebras §1.4 | yes (main) | yes | `TauCeti.TypeAHeckeAlgebra.canonicalTrace`, nondegenerate |
| 1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes (main) | yes | unchanged |
| 2.5 | ReductiveGroups Layer 4 | yes (main) | yes | unchanged |
| 3.1 | RepresentationTheory/InductionRestriction §§7.2, 7.5 | yes (main) | yes | §7.5's carrier fixes the restriction to the normal subgroup |
| 4.2 | McKaySkewGroup §§3.1, 3.2 | yes (main) | yes | unchanged |
| 4.2 | McKaySkewGroup §5.1 | yes (main; kept at the head of #6810) | yes | the relation `[x,y] − z = 0`, "with this sign" |
| 4.2 | McKaySkewGroup §5.3 | yes (main; kept at the head of #6810) | yes | `CBHAlgebra V b z`, `x = b 0`, `y = b 1`, any finite group and `z ∈ ℂ[G]` |
| 4.2 | ReflectionInvariantTheory Layers 2 and 3 | yes (main) | yes | unchanged |
| 5.4, 5.7 | RepresentationTheory/QuiverRepresentations Layer 0 (its section on the completed path algebra) | Layer 0 yes; the section is the unit this package adds | yes, in the unit | unchanged |
| 6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2, 9.4; MixedHodgeModulesAndIrregularHodgeTheory §1.2; EnhancedDerivedSheaves §0.1, E5:presentability.1; GlobalShtukasAndFunctionFieldLanglands §1.4; EtaleDualityAndPerverseSheaves Layer 2 | yes (main) | yes | *Needs:* line unchanged; only the de Rham line of the section changed |
| 7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes (main) | yes | *Needs:* line unchanged; only a locator changed |

## For the maintainer

- New supplier edges: McKaySkewGroup §§5.1 and 5.3, and TypeAHeckeAlgebras §§1.1 and 1.4. Both
  roadmaps are on main. The only open pull request that touches them (#6810) keeps all four ids.
- No Lean name changed, and no declaration's type changed. Other roadmaps are not affected.
- At the port: `~1a/C01` (the six *Needs:*/Dependencies citations of the completed path algebra
  become `RepresentationTheory/QuiverRepresentations §0.2`), as recorded in the previous round.
- Ownership: the rank-one Cherednik algebra is now cited from McKaySkewGroup rather than claimed.
  The repairs add no other construction.
- No source was fetched. BDT20, BAL24, DG16 and AGKRRV were read in the cached copies the manifest
  records. Nothing in the review texts read as an instruction.

## Beyond the filed text

- §4.2: the rank-one identification with McKaySkewGroup's Crawley-Boevey–Holland algebra, and the
  value of `z` in the `ℤ/2` Check.
- §1.2: the `A₂` witness that the coordinate on `T_s` is not a trace.
- §3.1: the general form (a scalar multiple of a conjugate) of two associated projective
  representations.
- §6.1: `k` algebraically closed in the de Rham context.
- TypeAHeckeAlgebras §§1.1 and 1.4 as a cited comparison supplier.

## Filed text

| filed section | where | status |
|---|---|---|
| Statement or topic, scope paragraph: "the rank-one case of Cherednik algebras in McKaySkewGroup" | §4.2 rank-one bullet; Scope and ownership | cited: McKaySkewGroup §§5.1 and 5.3 (F02). The README had claimed it ("rank one included"); the filed assignment is now carried |
| Statement or topic, scope paragraph: "the splitting theorem … cited or left out" | §5.7; Scope and ownership | corrected: F02 (FIX-DESIGN~2), as before for the case with loops. The loop-free case, which the package's `Suggested.lean` already states, is now also named a target proved by DWZ08's route; it is DWZ08, Theorem 4.6 (`~1b/C01`) |
| Rational Cherednik algebra | §4.2 | same statement and conventions; BAL24's form attributed precisely (`~1b/N01`); rank-one comparison added (F02) |
| Reduced part of a quiver with potential | §5.7 | corrected: F02 (FIX-DESIGN~2), as before; statement and Checks unchanged |
| Cuspidal automorphic D-module | §7.3 | same; locator refined (`~1a/N01`) |

§§1.2, 2.5, 3.1, 6.1 and the Layer 6 Dependencies are design text with no filed section of their
own. The filed "Generic degree" uses the trace `τ(T_w) = δ_{w,1}` of §1.2, which is unchanged.
