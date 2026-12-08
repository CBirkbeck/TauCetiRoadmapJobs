# FIX-RT-LocalUniformization~2

Pass a raised one finding (F01, which its body calls S01), one small correction and one format note.
Pass b was accepted with three small corrections and one format note. Pass a's C01 and pass b's C02
concern the same step, and one section below settles both. Each item was checked against the cached
sources (NS14, T24), the roadmaps on main (SchemeAndStackFoundations, AdicCoefficientsAndComparisonsPartII),
the open head of IntegralClosureOfIdealsAndReductionsPartII, and Mathlib and Tau Ceti at their pins.

## RT-LocalUniformization~2a/F01 (P2) — applied

What changed: §6.4 also proves every valuation uniformizable. The route shows the class closed under
blow-ups (§3.2, §0.21, Cohen §8.1 (b)) and applies §3.3's second item. *Needs:* gains §3.3, §0.21 and
§8.1 (b). New Check: `(x², y²)` dominated by `Bl₀`. The scope bullet keeps only the logarithmic form.
New Lean headline: `isUniformizable_of_dim_le_three`.

Verified. Let `𝒮` be the integral Noetherian quasi-excellent schemes of dimension at most three, and
`X₁ = Bl_I(X)` with `X ∈ 𝒮` and `I` nonzero of finite type. Then `X₁` is integral (§3.2), of finite
type over `X`, so Noetherian and quasi-excellent (SchemeAndStackFoundations §0.21,
*IsGRing.of_finiteType*, *IsJ2.of_finiteType*). Take `x₁ ↦ x` and affine charts `A ⊆ B ⊆ K` with `B`
finitely generated. Cohen's inequality with `trdeg_A B = 0` (IntegralClosureOfIdealsAndReductionsPartII
§8.1 (b) at its open head; (a) is the finite-type case, owned by DeformationAndDerivedPatchingAlgebraPartII
§K3.6) gives `dim O_{X₁,x₁} ≤ dim O_{X,x} ≤ 3`. So `X₁ ∈ 𝒮`. §6.4 on `X₁` gives (c), which is a
desingularization in §3.3's sense, and §3.3's second item (T24 Remark 2.1.11 (ii), T24 lines 210–212)
then gives uniformizability.

The reviewer's instance, recomputed: in the chart `y = x·y₁`, `(x², y²) = x²(1, y₁²) = (x²)`; in the
chart `x = x₁·y` it is `(y²)`. So `Bl₀(A²)` factors through `Bl_{(x², y²)}(A²)` by the universal
property. It is regular, and it is the `J` of the cofinal form.

T24 Remark 2.1.11 (iv) (T24 lines 219–223) credits CP19 with *log* uniformizability in dimension at
most three, so the scope bullet still cites it for the logarithmic form. That form needs `f⁻¹(D ∪ Z)`
to be strict normal crossings, which (c) does not give: §6.2's first Check shows a regular `A²_ℚ` with
three concurrent lines.

About the Lean statement: the reviewer left it to the author whether this joins the headlines. It is
statable with the existing carriers and has the same hypotheses as `hasLocalUniformization_of_dim_le_three`.
Leaving a statable headline out would be a defect, so it was added, parallel to `isUniformizable_of_charZero`.
Its elaborated type (`#check @`) is
`[IsIntegral X] [IsNoetherian X], IsQuasiExcellentScheme X → topologicalKrullDim X ≤ 3 → ∀ V c, IsCentre V c → IsUniformizable V c`,
which matches README §6.4. The module docstring's headline list names the cofinal form as well.

Pattern: no other sentence of the README or `Suggested.lean` places the cofinal form in dimension at
most three out of reach. The checks covered the Summary, "How to read the build", Downstream consumers,
the module docstring and the Layer 6 Dependencies, which already list §0.21 and §8.1.

## RT-LocalUniformization~2a/C01, RT-LocalUniformization~2b/C02 (small correction) — applied differently

What changed: §2.3 gains a fourth assertion (NS14 §3.1): for `a ∈ R ∖ p` with
`a·y_{r+k} ∈ (y₁, …, y_r)`, the local blow-up along `(a, y₁, …, y_r)`, without the further generators,
removes `y_{r+k}` from the generators of the centre of `W`. It comes with a route and two Checks.
§7.1 applies it one generator at a time.

Both reviews are right that the third assertion (NS14 Lemma 2.19, NS14 lines 580–593) does not remove a
generator. The removal step is in the proof of NS14 Theorem 1.1 (NS14 lines 758–800), which blows up
along `(a₁, y₁, …, y_r)` with `a₁` taken from a relation. So the repair is a new assertion; it is not
added to the third one.

The new assertion uses the simpler relation `a·y_{r+k} ∈ (y₁, …, y_r)`, which exists because the `yᵢ`
generate `pR_p`. Proof: `a` is a `W`-unit, so `p′ ∩ R[y/a] = pR[y/a] + (y/a)`, and
`y_{r+k} = Σ cᵢ(yᵢ/a)`. The relations persist on the new ring (`p′ ∩ R = p`).

Pass b's witness does not separate choices of `a`. With `a = y`, the blow-up of `z² = xy²` along `(y, z)`
is `k[y, z/y]` (`x = (z/y)²`), which is regular. Only the blow-up along `(y, z, x)`, with the further
generator, gives the cone `z′² = x′y`. The Check records that.

## RT-LocalUniformization~2a/N01 (format note) — applied

What changed: "§1.2 (Checks)" joins §0.3's *Needs:* line and the Layer 0 Dependencies, and "§3.5
(Checks)" joins §3.4's *Needs:* line. A script compared each section's `§` references with its
*Needs:* line and found no other Check that uses a later section. The other forward hits are source
sections (MN15 §2.4.2, JM12 §3.1), a supplier section, or prose.

## RT-LocalUniformization~2b/C01 (small correction) — applied

What changed: §5.5's second Check now adds that `V`, the local ring of `A¹_k` at a regular point, is
strongly `k`-uniformizable (§3.4, Checks). The example marks where the route uses perfectness, not a
failure of density. Verified: each finite `Z ⊂ V` lies in `k[x][1/g]`, `g ∉ (x^p − t)`, where
`O_{X,x} = V`.

## RT-LocalUniformization~2b/C03 (small correction) — applied

What changed: §6.4's *Needs:* gains SchemeAndStackFoundations §0.21. §7.3's *Needs:* gains
SchemeAndStackFoundations §§0.21, 4.11 and Tau Ceti `TauCeti.AlgebraicGeometry.IsModification`. The
Layer 7 Dependencies gain §0.21 and `TauCeti.AlgebraicGeometry.IsModification`. Both sections exist on
main (SchemeAndStackFoundations "0.21 Regular maps, G-rings, …", "4.11 Modifications and strict
transforms"), and the declaration exists at the Tau Ceti pin.

## RT-LocalUniformization~2b/N01 (format note) — applied

What changed: References: dMN20 is now "J. Algebra 563 (2020), 100–110" and ELS03 is "Amer. J. Math. 125
(2003), 409–440". `sources.toml` venues were updated to match, and dMN20 gains
`doi = "10.1016/j.jalgebra.2020.05.028"`. The volume and pages come from the DOI's Crossref record and
the ELS03 issue citation. Neither arXiv extraction prints them.

## The adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.3 fourth assertion | cone `z² = xy`, `p = (x, z)`, `a = y` | `y·x = z² ∈ (z)`; chart `k[y, z/y]`, `x = y(z/y)²`; centre of `W` `(z/y)`: 1 generator instead of 2 | true |
| same | `z² = xy²`, `a = y²`; wrong variant `(y, z, x)` | `y²x = z²`; `k[y, z/y²]` regular; variant `z′² = x′y`, centre `(z′, x′)`: still 2 | true; variant excluded by "without the further generators" |
| same, degenerate | `a` a unit; `s = 0`; `r = 0`; `p = m` | blow-up is `R` and `y_{r+k} ∈ (y)` already; nothing to remove; `R_p` a field forces `p = 0`; every `a ∉ m` is a unit | true |
| §7.1 route | persistence after one step; cone at the end | `a_j y_{r+j} ∈ (y)R ⊆ (y/a)R′`, `a_j ∉ p′` as `p′ ∩ R = p`; `m′ = (y, z′)`, `r + t = 1 + 1 = 2 = dim` | regular |
| §5.5 second Check | `V = k[x]_{(x^p − t)}`, `k = 𝔽_p(t)` | `κ_V = k(t^{1/p})` inseparable, so §5.1 is excluded; `Z ⊆ k[x][1/g]`, `O_{X,x} = V` | Check true; `V` lies in the dense set |
| §6.4 cofinal form | `A²`, `I = (x², y²)`; `Spec K`; `A³` blown up at the origin; doubled-vertex cone | `J = m` (charts `(x²)`, `(y²)`); only `I = ⊤`, identity; dimension `3 ≤ 3`; centre factors through one copy, §3.2 | true |
| §6.4 class closure | local rings of `Bl_I(X)` over `x` | `ht q + trdeg κ(q)/κ(p) ≤ ht p + 0`, so `dim ≤ 3` | closed under blow-ups |
| `isUniformizable_of_dim_le_three` | context; `X = Spec K` | own binders only (outside `section Local`); `topologicalKrullDim = 0 ≤ 3`, `IsUniformizable` holds with `J = ⊤` | elaborates; type equals the README |
| Scope bullet (log form) | `A²_ℚ`, `D = V(xy(x − y))` | identity regular, i.e. (c), but `D` is not strict normal crossings at the origin | the log form is not implied |
| §6.4 new Check | charts of `Bl₀(A²)` | `x²(1, y₁²) = (x²)`; `y²(x₁², 1) = (y²)` | factors, regular |
| References | Crossref, ELS03 issue | 563, 100–110; 125 no. 2, 409–440 | recorded |

## Checks run

- Elaboration, from the content checkout: `lake env lean packages/LocalUniformization/Suggested.lean`
  exits 0 with 11 `declaration uses 'sorry'` warnings (the 11 theorems) and no other message.
- `#check @name` for all 18 declarations in one scratch file: exit 0. The 17 unchanged types equal
  those in the job's signature list. The new one is given under F01. No section binder is lost: the
  only `variable` line, `{K : Type*} [Field K]`, is mentioned by the three definitions of
  `section Local`.
- Dependency check:

      depcheck: 45 roadmaps, 197 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The new *Needs:* entries (SchemeAndStackFoundations
  §§0.21, 4.11 on main; IntegralClosureOfIdealsAndReductionsPartII §8.1 (b), earlier in the merge order)
  add no new supplier.
- Scratch gate (`gate … --base HEAD~2`, with this round's README, Lean and metadata against the
  committed package): every count 0, `OK`.
- Ownership: `roadmaps grep` for uniformizability finds no other roadmap stating the cofinal form in
  dimension at most three. AdicCoefficientsAndComparisonsPartII §§PA.0.10–PA.0.12 state global
  resolvability, which is imported. The 38 open heads listed for this job were covered by the search.

## For the maintainer

- `Suggested.lean` gains one declaration, `TauCetiRoadmap.LocalUniformization.isUniformizable_of_dim_le_three`.
  No name was removed or renamed.
- `design/plan.json` has no node for the new Lean name, because this job may edit only the plan's
  `gaps` list. Its node 6.4 still names `hasLocalUniformization_of_dim_le_three` alone.
- No source text was requested. The two publication records were read from the DOI's Crossref
  metadata and a search result, and no source passage was copied.
