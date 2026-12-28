# FIX-DESIGN-NeronModelsAndHeightsPartII~2

Repair of `packages/NeronModelsAndHeightsPartII/design/README.md` and `design/plan.json` against the
review REV-DESIGN-NeronModelsAndHeightsPartII of a1deb5e (3 findings, 1 small correction, no format
notes). `sources.toml` is unchanged. Read against content main fe69d2831, the pins of
`lake-manifest.json`, the board's main branch (merge order at 1c698f814) and the head d70d3be of the
open board design submission of AbelianDualityAndLifting.

## REV-DESIGN-NeronModelsAndHeightsPartII/F01 (P1) — not actionable in this package: admitting AbelianDualityAndLifting ahead of this roadmap is the intake's merge-order decision

No edit of this package can place another roadmap. NeronModelsAndHeights has since been accepted and
inserted in the board's merge order after DivisorClassesOnSurfacesOverFiniteFieldsPartII; every id cited
here exists there. AbelianDualityAndLifting's design is under review, and its head has §§1.1, 2.4 and
Addition 6 as cited. Re-planning them here would duplicate the filed owners. Evidence below.

## Evidence for F01

- *The filed text names both owners.* Filed §2(c) quantifies over "every Néron model N of A (Part I
  §2(a))" with "the local volume of N at v of Part I §4(c)"; filed §2(e3) uses "clause (4) of Part I
  §2(b)"; the filed route of §4(b) takes "the identity models of Part I §3(b)–(c)"; and the filed
  Notation makes "the class of the dual of ADL §4" a class hypothesis of §§2, 4, 5, "proved there".
  Citations as filed are carried, never re-pointed, and what another roadmap plans is imported, not
  planned again. A supplier addition can go only to a roadmap on main, which neither is.
- *NeronModelsAndHeights is now an earlier roadmap.* Board main has `2e6444766 Board:
  REV-DESIGN-NeronModelsAndHeights~2 (accepted)` and `1c698f814 Merge order: insert NeronModelsAndHeights
  after its last supplier` (ORDER line 552, after DivisorClassesOnSurfacesOverFiniteFieldsPartII at 551).
  This branch's `merge-order/ORDER.txt` predates that commit.
- *AbelianDualityAndLifting is under review.* Board main has `3ea25c41a Board:
  REV-DESIGN-AbelianDualityAndLifting (needs_changes)`; its design is the open board submission #48149 at
  d70d3be. Its admission and placement are decided by its review and the intake.
- *The cited ids at those texts* (NeronModelsAndHeights: board main, `packages/NeronModelsAndHeights/design/README.md`;
  AbelianDualityAndLifting: head d70d3be):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 (c), (e3) | NeronModelsAndHeights §2.2 (a), (b) | yes | yes: Néron model of a commutative group over `K`; `c_v(G)`, the geometric components fixed by every `κ(v)`-automorphism; clause (4), bijectivity of `N(s) → N(t)` for every `φ : O_v → R` with `φ(m_v)R = m_R` | (4) is T1 there |
| 2.2 (c) | NeronModelsAndHeights §3.4 (c) | yes | yes: `vol_v(G) = #G(κ(v))/#Lie_v(G)` | |
| 3.4 (1), 3.5 | NeronModelsAndHeights §2.3 (b), (c) | yes | yes, with one correction: the identity component of every Néron model is good, an open immersion, has unique extension and finite index unconditionally, and is quasi-projective when the Néron model is (§2.2 (b) (2) there, under (R₀)) | §3.4 step (1) now says so |
| 3.4 (library's route) | NeronModelsAndHeights §1.1 (d) | yes | yes: tools on bases | prose of the status only |
| contracts, route of addition (5) | NeronModelsAndHeights addition (A2) | yes | yes: finite index of the sections of the identity component, added to NeronModelsAndSemistableAbelianVarieties Layer 2 | |
| 2.2 (d), 2.8 | AbelianDualityAndLifting §2.4 | at d70d3be | yes: existence, isogenous, injective rows, torsion, multiplication, polar and diagonal clauses | design under review |
| Conventions | AbelianDualityAndLifting §1.1 | at d70d3be | yes: groups over a base, pairings, rows | prose only |
| contracts, route of addition (3c) | AbelianDualityAndLifting Addition 6 | at d70d3be, as GroupSchemesOverABase §5.6 | yes: `[n]` étale on a smooth commutative group scheme over any base where `n` is invertible | GroupSchemesOverABase on main ends Layer 5 at §5.5; pinned Tau Ceti has only the elliptic-curve case (`etale_mulBy_left_of_forall_intCast_ne_zero`) |

- *No cycle.* Neither design cites NeronModelsAndHeightsPartII on a *Needs:* line (NeronModelsAndHeights
  names it in its Summary and Downstream consumers only; AbelianDualityAndLifting not at all).
- *Dependency check* (outputs under Checks): with this branch's order, placed after
  DivisorClassesOnSurfacesOverFiniteFieldsPartII; with board main's order, after NeronModelsAndHeights
  (one more edge); with a scratch copy of board main's order that adds AbelianDualityAndLifting after
  NeronModelsAndHeights, after AbelianDualityAndLifting (two more edges). No problem in any of the three.
- *Changed while verifying.* Old §3.4 step (1): "their identity models (NeronModelsAndHeights §2.3 (b),
  (c)): good and quasi-projective, …". New: "their identity components, which satisfy every clause of
  an identity model but quasi-projectivity …; quasi-projective when `N` and `M` are, … under (R₀); only
  the library's route below uses that". The T1 route of §3.4 never uses quasi-projectivity, so its status
  "T1 given additions (2) and (5)" now holds as written. The contract under NeronModelsAndHeights says
  the same.

## REV-DESIGN-NeronModelsAndHeightsPartII/F02 (P2) — applied

§2.1 Check "Characteristic `p` is needed": `ζ_p` → a primitive `p²`-th root of unity `ζ` (`ζ = i` for
`p = 2`), with `ℚ_p(ζ)/ℚ_p` totally ramified of degree `p(p − 1) ≥ 2`; a sentence notes `ζ_2 = −1 ∈ ℚ_2`.
At `p = 2` this is the review's `ζ₄`. Plan test `mixed_char` follows; no other `ζ_p` occurs.

## REV-DESIGN-NeronModelsAndHeightsPartII/F03 (P2) — applied

§2.2's opening "Fix a base, an abelian variety, a place" → (a), (b) for every field, map of fields and
commutative group; (d) for abelian varieties over every field; (c), (e)–(g) at places of a base. Same
narrowing repaired in the Summary, Layer 2's opening, (b)'s §2.8 sentence and the plan. New 𝔾_m Check:
`P = 1 − t`.

## REV-DESIGN-NeronModelsAndHeightsPartII/C01 (small correction) — applied

"acts on residues by the `m`-th power" → "inverts the `m`-th power on residues" in §2.1 and §2.2 (g),
with a gloss; the Summary states the congruence. Formulas unchanged. New §2.1 Check *Direction*: for
`a ∈ 𝔽_8`, `(a⁴)² = a` but `(a²)² = a² + a ≠ a`. Plan 2.1, 2.2g and a test follow.

## Checks

Dependency check, as the brief gives it (this branch's `merge-order/ORDER.txt`), on the edited README:

```text
candidate: NeronModelsAndHeightsPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1080 edges, 0 problem(s)
```

The same with a scratch copy of the board main's merge order (NeronModelsAndHeights at line 552):

```text
candidate: NeronModelsAndHeightsPartII is not in the merge order yet; checked as if placed after NeronModelsAndHeights (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1081 edges, 0 problem(s)
```

The same with AbelianDualityAndLifting added after NeronModelsAndHeights in that scratch copy:

```text
candidate: NeronModelsAndHeightsPartII is not in the merge order yet; checked as if placed after AbelianDualityAndLifting (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1082 edges, 0 problem(s)
```

The unedited README gave the same lines for the first two orders (1080 and 1081 edges). No UPWARD or
CYCLE line.

Section check on the edited README:

```text
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:452: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:452: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:452: NeronModelsAndHeights §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:539: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:704: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:704: NeronModelsAndHeights §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:706: SchemeAndStackFoundations §3.9: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:750: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:750: NeronModelsAndHeights §2.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 9 finding(s) against fe69d2831ce4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The unedited README gave the same nine lines (the review's nine, against fe69d2831). Eight are the
citations of NeronModelsAndHeights and AbelianDualityAndLifting, which content main does not have and
no roadmap pull request adds yet: they are the subject of F01 and go when those roadmaps reach content.
The ninth, SchemeAndStackFoundations §3.9, is defined only by open pull requests (below), as the review
also found.

`plan.json`: the worker's `design.validate_plan` returns `[]`; `design_summary` gives "3 layers, 10
targets, 32 tests, 7 gaps (7 for suppliers)" (30 tests before: the two new Checks). No `Suggested.lean`
exists at the design stage, so no elaboration and no `#check` comparison was run; this lane does not
elaborate.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.1 Check, characteristic `0` (F02) | `p = 2`, `ζ = i`; `p = 3`, `ζ_9`; `ζ_2` | `[ℚ_2(i):ℚ_2] = 2`, `x² + 1` at `x = y + 1` is `y² + 2y + 2`, Eisenstein; `σ(i) − i = −2i`, valuation `1 > 0`, while `σ(i) ≠ i`; `[ℚ_3(ζ_9):ℚ_3] = 6 = 3·2`; `ζ_2 = −1`, degree `1`, `σ(ζ_2) − ζ_2 = 0` | Check true for every `p`; old form false at `2` | F02 |
| §2.1 residue condition, renamed (C01) | `m = 1`; `𝔽_2[[t]]`, `m = q = 2`, `a ∈ 𝔽_8`, `a³ + a + 1 = 0` | `m = 1`: `σ(x) − x` a non-unit for all `x` iff `σ` is trivial on residues; `φ⁻¹(a) = a⁴`, `(a⁴)² = a⁸ = a`; `φ(a) = a²`, `(a²)² = a⁴ = a² + a ≠ a` | formula unchanged; the name now matches it | new Check *Direction* |
| §2.1 (b) at `m = 2`, `p` odd | squaring on `C` | `(−1)² = 1² = 1`, so a `σ` with `σ(ζ)² = ζ` would be a right inverse of squaring and additive, giving `2xy = 0` | no `σ`, as the exponent Check says | none |
| §2.2 (a), (b) at the filed generality (F03) | `𝔾_m` over `K` of a base, `q_v = 2`; `A = 0`; `𝔾_a`; split `I_n` | `𝔾_m`: units of `K̄[x, x⁻¹]` modulo `ℓ^n`-th powers are `ℤ/ℓ^n` (generated by `x`), `Pic = 0`, so `H_ℓ = ℚ_ℓ(−1)`, Frobenius `2`, inertia `1`, `det(1 − (t/2)·2) = 1 − t`, value `0` at `1`; `A = 0`: empty determinant `1`; `𝔾_a`: `H¹(𝔸¹_K̄, ℤ/ℓ^n) = 0`, `P = 1`; split `I_n`: `P = 1 − t/q_v`, `P(1) > 0` | (a), (b) hold beside (c); `P(1) > 0` only for abelian varieties | new 𝔾_m Check |
| §2.2 (b), junk `q` | `q = 0`; `K = K_v = ℂ`, `q = 2` | `q = 0`: `σ(x)^0 = 1 ≠ x` for a root of unity `x ≠ 1`, so no geometric Frobenius and no polynomial; `ℂ`: `Gal_v` trivial, `x² = x` fails at `x = −1` | no polynomial, so no `t/0` is ever evaluated | none |
| §2.2 opening sentence (F03) | (c), (d), (e), (f), (g) against their own texts | (d) reads "every field, every map of fields, every abelian variety"; (c) and (g) "every base, every place"; (e) and (f) work at `v` with `K_v ≅ k_v((t))` | the sentence matches each clause | none |
| §2.2 (g), renamed (C01) | `σ` inertia; `τ = 1 ⊗ fr` of (e1) | inertia: `σ(x) − x` a non-unit for all `x`; `τ`: `τ(ζ)^(q_v) = ζ` on constants | the equivalences of §2.1 at `m = 1`, `m = q_v` | none |
| §3.4 step (1), verified at the accepted supplier | constant `E₀ × ℙ¹`; a split `I_n` fibre | `G = N`, cokernel `0`; index of `G(X)` in `E(K)` at most `n`; steps (2)–(5) use only that `G ×_X J` is smooth of finite type over the noetherian regular `X` | quasi-projectivity unused by the T1 route | step (1) and contract reworded |

## Ids only an open revision defines

SchemeAndStackFoundations §3.9 (§3.4 step (2), *Needs:* of §3.4, contracts), unchanged by this repair:
defined at the heads of #8864 (DivisorClassesOnSurfacesOverFiniteFieldsPartIII, earlier in the merge
order and a supplier), #8224 and #8268, as the overlap report lists.

## For the maintainer

- Merge order: NeronModelsAndHeights is in the board's merge order; AbelianDualityAndLifting must be
  accepted and placed before this roadmap. Until both reach the content repository, the section check
  keeps the eight UNRESOLVED lines above.
- Ownership: this repair states no new construction; the two new Checks and the corrected Check are
  computations on objects the README already has. No name that another roadmap cites changed: the
  consumers cite §2.2 (g) by its id, and the renamed residue condition is a term of the prose only.
- Sources: no source was added or fetched; `sources.toml` is unchanged.

## Beyond the filed text

The §2.1 Checks (a section the design added) with the corrected characteristic-zero instance and the new
*Direction* instance; the §2.2 Check on `𝔾_m`.

## Doubts about the filed text

None beyond those of the design report.

## Filed text

| filed section | where | disposition |
| --- | --- | --- |
| §2 (a)–(b), local Galois data and local polynomials | §2.2 (a), (b) | reworded, now at the filed generality: every field, every map of fields, every commutative group (F03) |
| §2 (g), the local setup | §2.2 (g) | reworded: the residue condition is named "inverts the `m`-th power on residues" (C01); its formula and the statement as filed |
| §4 (b), route step (1) | §3.4 (b), route (1) | reworded: the identity components with the clauses NeronModelsAndHeights §2.3 (c) proves, quasi-projectivity under (R₀) for the library's route; the filed citation Part I §3(b)–(c) stays as NeronModelsAndHeights §2.3 (b), (c) |
