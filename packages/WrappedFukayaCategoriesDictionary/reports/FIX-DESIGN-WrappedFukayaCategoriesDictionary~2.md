# FIX-DESIGN-WrappedFukayaCategoriesDictionary~2

Repair of the findings of `REV-DESIGN-WrappedFukayaCategoriesDictionary` (design round 2). Files
changed: `packages/WrappedFukayaCategoriesDictionary/design/README.md`,
`packages/WrappedFukayaCategoriesDictionary/design/plan.json`,
`packages/WrappedFukayaCategoriesDictionary/sources.toml`. Every finding was checked against the
source at its locator before it was repaired; source line numbers below refer to the operator's
cached extractions.

## F01 (P2) — applied

§3.1: "complete, tangent to `∂X` outside a compact set" → "tangent to `∂X` outside a compact set";
added: the forward flow is defined for all time near infinity, and over a compact set the field may
be transverse to `∂X`, hence incomplete. GPS20 lines 398–404 ask completeness only at infinity. New
Check: half-plane with `λ + dg`. plan.json 3.1 follows.

## F02 (P2) — applied differently

§3.4 first step → "straighten `X` and `Y`: … `Z I = I` on all of its domain (GPS24a Lemma 12.12 and
Remark 12.13, which take `α = 1`)". The review's `Z I = α I` is not what Lemma 12.12 gives (GPS24a
lines 4698–4737), and the product needs one exponent. Cited fact and Check relabelled for
straightened factors; plan.json follows.

## F03 (P2) — applied differently

§5.2 Check → "A `ℤ`-graded Lagrangian need not be orientable": a grading orients
`det TL ⊗ ξ|_L`, obstruction `w₁(TL) + w₁(ξ|_L)`, zero on a zero section; Klein bottle. The
review's `TL ⊗ ξ|_L` fails for even `n` (`−1` on `ℝ²` has determinant `+1`). Body clause → "allows
non-orientable `L`". plan.json test replaced.

## F04 (P2) — applied

§1.5 defines **stratified by isotropic submanifolds** (finite disjoint union; each closure meets
other strata only in smaller dimension), proves the claim, and adds a Check: GPS24a Example 1.9
violates the condition. Same pattern in §9.5's Proposition 4.10 Check ("in the sense of §1.5"); §9.5
Needs and Layer 9 Dependencies add §1.5.

## F05 (P2) — applied

§9.4: alternation and parity become Prove items with proofs (relabelling; radical
`≅ (λ₂∩λ₃)⊕(λ₃∩λ₁)⊕(λ₁∩λ₂)`; signature ≡ rank); only the cocycle identity stays cited. §9.5,
option (b): the microstalk is "computed with `φ`"; independence is a cited fact (KS90 7.5.3; Gui23
1.4.1 and §10.5); the Prove item is the shift compatibility. Summary bullet 3, Overview and Scope
follow.

## F06 (P2) — applied

Option (ii). Downstream consumers: GPS24b Theorem 1.1 now names a real-analytic `M` and a
subanalytic closed isotropic `Λ ⊆ S*M`, "with DGAInfinity §5.5 for `Perf` and EnhancedDerivedSheaves
E0.8 for compact objects". New Scope paragraph: subanalytic geometry lies outside this roadmap
(RealAnalyticGeometry excludes it). Contracts, plan suppliers and DGAInfinity Scope bullet list
these.

## C01 (small correction) — applied

§6.4: "and GPS20 Lemma 3.37 compares the two" → "Rival model, cited: for Liouville domains AS10 §3
defines `HW` as the direct limit, over the slopes, of Floer cohomology of Hamiltonians linear at
infinity." §6.5 first Check → "(GPS20 Lemma 3.37; GPS24a Lemma 2.16; both cited)" (GPS20 lines
2205–2207). plan.json 6.5 `homology_eq_HW` likewise.

## C02 (small correction) — applied

§3.2 second Prove item → for Liouville manifolds `X`, `X′`, a domain `X₀` with completion `X` and a
domain `X′₀` with completion `X′` whose interior contains `ι(X₀)`, `ι` satisfies
`TauCeti.IsExactLiouvilleEmbedding` from `X₀` to `X′₀`; `X′₀` exists by forward flow and
compactness. Field `mapsTo_interior` confirmed at the pin. plan.json 3.2 follows.

## C03 (small correction) — applied

§2.1: inequality cited to HS26 §2.3 alone; GiP17 Definition 1.8 "says gradient-like without
displaying an inequality". Check: "is a Lyapunov function" → "increases along every nonconstant
trajectory … satisfies neither the inequality here nor Eli18's (L1)". Also: Eli18 prints (L1)
strict (Eli18 line 59), impossible at zeros; README now writes `≥` and says so. plan.json test
renamed.

## C04 (small correction) — applied

§8.2: "(Sei01 §(5b))" → "(Sei01 §(5b) for directed `A∞`-categories, §(6a) for the directed category
of a configuration of vanishing cycles, there over the field `ℤ/2`)" (Sei01 lines 505, 627,
641–650). plan.json 8.2 API and the Sei01 manifest locator follow.

## C05 (small correction) — applied

Contract unit: "bar constructions (§4.1)" → "`Tᶜ(sA) ⊠ Tᶜ(sB) → Tᶜ(sC)` … (Conventions, item 8, and
§0.2) … a coalgebra map intertwining the coderivations `b ⊗ 1 + 1 ⊗ b` and `b`". §7.1 Needs, Layer 7
Dependencies and the DGAInfinity Scope bullet drop §4.1; plan.json 7.1 prerequisites, supplier row
and gap detail and needs follow.

## C06 (small correction) — applied

§10.3: the datum is the null-homotopy of `S → BSp → BU → B(U/O) → B(τ_(≤2)(U/O))` through
`τ_(≤2)(Sp) = 0` (CKNS Lemma 3.7, Definition 3.8); the complex microstalk is a functor
`ω_p^(−1) : (μsh_L)_p → C`, an equivalence, up to non-canonical invertible natural transformation
(CKNS Corollary 1.3). Base space `S` and support `L` avoid a third `X`. plan.json 10.3 follows.

## C07 (small correction) — applied

§3.3: the Remark 12.13 sentence → "GPS24a Definition 12.2 asks for `α = 1` … The common exponent `α`
is this roadmap's extension". Lemmas 12.1, 12.4 are cited for every `α` (their proofs use only the
conditions on `dI_i` and orthogonality); smoothing and the wrapped category stay at `α = 1`.
plan.json 3.3 follows.

## C08 (small correction) — applied

§6.5: cones "which are twisted complexes over `O` (DGAInfinity §5.2; GPS20 Definitions 3.10, 3.17)";
Needs and Layer 6 Dependencies → "DGAInfinity §§2.3, 5.2, 7.3"; the DGAInfinity Scope bullet and
contract list §5.2. plan.json 6.5 statement and prerequisite `roadmap:DGAInfinity §5.2` follow.

## N01 (format note) — applied

All nine "planned addition" lines and both "The package adds them there" sentences now cite
`DGAInfinity §2.5` and `EnhancedDerivedSheaves E2.10`, the next free ids (Layers 2 and E2 end at
§2.4 and E2.9 on main), and so do the contract labels. plan.json gap `section` fields and the Lyu15
manifest entry follow.

## N02 (format note) — applied

§2.2: a line break before `**coupled (k, ℓ)-handle**` splits the 181-character run-on line in two;
the definition now opens its own line.

## Checks

**Dependency check** (the command of the brief, run on the final README):

```text
candidate: WrappedFukayaCategoriesDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 31 roadmaps, 124 edges, 0 problem(s)
```

Exit status 0; no UPWARD or CYCLE line.

**Plan validation**: `tauceti_roadmap_worker.lanes.design.validate_plan` on the new `plan.json`
returns `[]` (it returned `[]` before the edits too). `plan.json` was edited by exact text
replacement, so its hand-compact layout is kept, and it parses as JSON.

**Manifest**: `sources.toml` parses (16 sources, none added).

**Citation resolver** (`tauceti-roadmap roadmaps resolve` on the README, against main and 321 open
roadmap pull requests): one line, the expected one —
`1148: EnhancedDerivedSheaves E2.10: EnhancedDerivedSheaves has no E2.10`. E2.10 is the supplier
unit that the package stage writes from gap `cat-valued-sheafification`. Lean names found nowhere:
none. DGAInfinity §2.5 is not reported, although no copy of DGAInfinity has one: a search for
`^### 2\.5 ` over main and the open heads finds no DGAInfinity match. The resolver checks ranges
less strictly, so this is not evidence that the id is taken.

**Lean**: a design has no `Suggested.lean`, so nothing was elaborated and there was no `#check`
step. The only Lean names added to the README are library names already cited there
(`QuadraticForm.sigPos_add_sigNeg_add_radical`, `TauCeti.IsExactLiouvilleEmbedding`).

**Form**: the README still has the same seven lines over 100 characters that it had before; none
are new. It holds no `gap:` token and no "must provide" wording.

## Adversarial pass

One row per statement added or changed.

| statement | instances tried | values computed | result |
|---|---|---|---|
| §1.5 stratified ⇒ mostly Lagrangian | axes in `ℂ`; GPS24a Example 1.9 | axes: strata origin (dim 0) and four rays (dim 1); lower part `{0}` closed; rays a Lagrangian of `ℂ ∖ 0`. Example 1.9: closure of the second Legendrian meets `𝔣`, same dimension, so the condition fails | true with the condition; Check true |
| §1.5 proof steps | limit point of a stratum `S` with `dim S < n` | lies in `S` or in `T` with `dim T < dim S`; `S × ℝ^(n−1−dim S)` has dimension `n − 1 < n` | true |
| §2.1 `\|z\|⁴` Check and (L1) | `φ = r⁴`, `Z = ½ r ∂_r` | `dφ(Z) = 2r⁴`, `\|Z\|² = r²/4`; `2r⁴ ≥ c r²/4` fails for `r² < c/8`; strict (L1) at `r = 0` reads `0 > 0` | true |
| §3.1 field need not be complete | half-plane, `λ = ½(x dy − y dx) + dg`, `g = y` near `0` | `ι_V(dx∧dy) = dy` gives `V = ∂_x`; at `(0, y)` the field is `∂_x + ½y ∂_y`, inward; `dI(∂_y) = 1`; `Z y = ½ y` off `supp g` | true |
| §3.2 library comparison | completion `X′` of `X′₀` | interiors of `φ_t(X′₀)` increase and exhaust `X′`; compact `ι(X₀)` lies in one | true |
| §3.3 common `α` | `ℂ_(Re≥0)²`, `I_j = y_j` | `Z y_j = ½ y_j`, `dI₁(∂_(y₂)) = 0`, `{y₁, y₂} = 0`; for `α ≠ 1`, `[Z, X_I] = (α − 1) X_I` | true; extension declared |
| §3.4 straightened product | `Z I_X = I_X` on its domain | `Z(I_X ∘ pr₁) = (Z_X I_X) ∘ pr₁ = I_X ∘ pr₁`; `{I_X ∘ pr₁, I_Y ∘ pr₂} = 0` since `ω` splits | true |
| §3.4 relabelled Check | half-plane, `I = y + g` | radial `Z` tangent at every boundary point; `Z I − ½ I = Z g − ½ g ≠ 0` where `g` is not `½`-homogeneous | true |
| §5.2 `ℤ`-graded, not orientable | zero section of `T*K`, `K` a Klein bottle; `n = 2` | mod-2 cover = orientations of `det Λ ⊗ det ξ`; `w₁(TK) + w₁(T*K) = 2w₁(TK) = 0`; `w₁(TK) ≠ 0`; `−1` on `ℝ²` has det `+1`, so `Λ ⊗ ξ_x` misses the twist | true |
| §6.5 cones as twisted complexes | cone of `c : L^w → L` | object `L^w[1] ⊕ L` with one off-diagonal entry `c`; `δ ∘ δ = 0`, one-sided | true |
| §2.5 contract (C05) | `Tᶜ(sA) ⊠ Tᶜ(sB)` | `(b ⊗ 1 + 1 ⊗ b)² = b² ⊗ 1 + 1 ⊗ b² = 0`, cross terms cancel by the Koszul sign of odd `b`; `k + l = 1` gives degree `0` | true |
| §8.2 directed category | Sei01 §(6a) over `ℤ/2`; `z³ − 3z` | ground ring `ℤ/2` on the diagonal; critical values `∓2`; fibre `{0, ±√3}`; `A₂` | true |
| §9.4 alternation | swap `λ₁ ↔ λ₂`; cyclic shift | `σ(x₂, x₁) + σ(x₁, x₃) + σ(x₃, x₂) = −q`; cyclic relabelling returns `q` | true |
| §9.4 parity | pairwise transverse lines (`n = 1`); `λ₁ = λ₃ ≠ λ₂`; all equal | `Σ = 0`, `τ = ±1 ≡ 1`; `Σ = n`, `τ = 0 ≡ 2n`; `Σ = 3n`, radical `3n`, `τ = 0` | true |
| §9.4 radical | polar form of `q` | coefficient of `y₁` is `σ(y₁, x₂ − x₃)`, so `x₂ − x₃ ∈ λ₁` (and cyclically); `(b + c, a + c, a + b)` satisfies these; the inverse gives `a = ½(x₂ + (x₃ − x₁)) ∈ λ₂` and `a = ½(x₃ + (x₂ − x₁)) ∈ λ₃` | true |
| §9.5 shift compatibility | `φ₀`, `φ₁` | `(RΓ_(φ₀))[½(τ₀ − τ₁)][½(τ₁ + n − d)] = (RΓ_(φ₀))[½(τ₀ + n − d)]` | true |
| §9.5 zero section | `φ = Σ x_i²/2` in a centred chart | `τ_φ = n · (−1) = −n`, `d_p = 0`, shift `½(−n + n − 0) = 0` | true |
| §9.5 integrality | `Λ_φ` a graph | `τ_φ ≡ n + d_p + 0 + 0` mod `2` by the parity formula | true |
| §10.3 canonical datum | homotopy of `Sp` | `π₀ = π₁ = π₂ = 0` (Bott), so `τ_(≤2)(Sp)` is contractible | true |
| F06 consumer clauses | GPS24b Theorem 1.1 (GPS24b lines 269–274) | `Perf` → DGAInfinity §5.5; compact objects → EnhancedDerivedSheaves E0.8 at `κ = ω`; subanalytic → no owner | as stated |

## Supplier citations

Citations in the sections this round changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.5, Layer 6 Dependencies, Scope | DGAInfinity §5.2 | yes, on main | yes: twisted objects (`TauCeti.DGTwistedObject`, twisting matrix `δ`) and one-sided ones | new (C08) |
| §6.5 | DGAInfinity §§2.3, 7.3 | yes, on main | yes | unchanged |
| §7.1, Layer 7 Dependencies | DGAInfinity §§2.3–2.4 | yes, on main | yes | §4.1 dropped (C05) |
| §7.1, contracts | DGAInfinity §2.5 | not yet: Layer 2 ends at §2.4 | the supplier unit stated in the contracts | written by the package stage from gap `ainfinity-two-entry-functors` |
| §2.5 contract | DGAInfinity Conventions item 8, §0.2 | yes, on main | yes: `Tᶜ(sA)` with its coderivation `b`, coaugmented in modules and bimodules | new (C05) |
| Downstream consumers, contracts | DGAInfinity §5.5 | yes, on main | yes: `Perf(C)` = compact objects of `D(C)` | new (F06) |
| Downstream consumers, contracts | EnhancedDerivedSheaves E0.8 | yes, on main | yes: `κ`-compact objects, `IsKappaCompact` | new (F06) |
| §10.1, Layer 10 Dependencies, contracts | EnhancedDerivedSheaves E2.10 | not yet: Layer E2 ends at E2.9 | the supplier unit stated in the contracts | written by the package stage from gap `cat-valued-sheafification` |
| §10.1 | EnhancedDerivedSheaves E0.5, Layer E2; GeneralizedCohomology §2.11 | yes, on main | yes | unchanged |
| §9.5 | CotangentLagrangian §1.2 | yes, on main | yes | unchanged |
| Scope (subanalytic) | RealAnalyticGeometry | yes, on main | named as a non-owner: its README excludes subanalytic sets in its opening and its scope | not a supplier |

## Notes for the maintainer

- **Ids for the package stage.** `DGAInfinity §2.5` (next free id after §2.4) and
  `EnhancedDerivedSheaves E2.10` (next free id after E2.9). Neither README on main names either id,
  no open head has them, and no other board package's additions claim them. plan.json keeps the gap
  slugs `ainfinity-two-entry-functors` and `cat-valued-sheafification`; their `section` fields now
  open with these ids. The gap `needs` of `ainfinity-two-entry-functors` now names the coalgebra
  map `Tᶜ(sA) ⊠ Tᶜ(sB) → Tᶜ(sC)` in place of the bar constructions (C05).
- **Source issues.** Sei00 Example 2.7 (Sei00 lines 307–315) writes the mod-2 cover through
  `Λ ⊗ ξ_x`. For even `n` this does not depend on `ξ`, so the README reads `det Λ ⊗ ξ_x`; this is
  recorded in the Sei00 `version_note`. Eli18 (L1) is printed strict, which no field with a zero
  satisfies; the README reads `≥`.
- **Ownership against open work.** Subanalytic subsets of a real-analytic manifold: no owner on main
  or in the open heads. RealAnalyticGeometry excludes them. LogicAndDefinabilityInNumberTheory
  treats only globally subanalytic subsets of `ℝⁿ` (`ℝ_an`-definability). The new Scope paragraph
  assigns them to the roadmap that states GPS24b Theorem 1.1. Nothing else is newly owned here.
- **Answers to the review's questions.**
  - Q1 (`W(T*M, Λ)` for non-compact `M`): GPS24b §5.2 (GPS24b lines 1392–1423) treats `T*M` as an
    open Liouville sector exhausted by `T*M_p`, with `M_p` compact codimension-0. It defines `W` as
    the localization of the directed category of a universal cofinite tuple (GPS20 §3.8). §3.1
    defines open sectors, but Layer 6 defines `W` only for sectors. This round adds no target for
    it: no finding asks for one. A later revision of §6.5 could add it.
  - Q2 (common `α`): GPS24a Lemmas 12.1 and 12.4 hold for every `α`. Lemma 12.7's `t_i` satisfies
    `Z t_i = (1 − α) t_i`, since `[Z, X_I] = (α − 1) X_I`, so straightening and smoothing are
    claimed only for `α = 1` (§3.3, C07).
  - Q3 (local form of KS90 Proposition 7.5.3): KS90 is uncertified. The local form is cited to the
    opening of Gui23 §10.5 (Gui23 lines 6628–6660), which treats `Λ` Lagrangian near `p` only, and to
    GPS24b §4.4 for `ξ = 0`.
- **plan.json renames.** Inside this roadmap: test `lyapunov_not_weinstein` → `quartic_not_weinstein`;
  test `integer_graded_orientable` → `integer_graded_klein_bottle`; API
  `TauCeti.microstalk_independent` → `TauCeti.microstalk_iso_of_shift`, since what is proved is the
  shift compatibility. New entries: `frontier_condition_needed`, `incomplete_field_sector`,
  `TauCeti.inertiaIndex_alternating`, `TauCeti.inertiaIndex_parity`, and the cited
  `TauCeti.inertiaIndex_cocycle`. No other roadmap cites these names.
- **Suspicious text.** None of the fetched or quoted material contained instructions.
