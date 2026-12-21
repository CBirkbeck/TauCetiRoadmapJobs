# Repair report: FIX-DESIGN-RankGapsOnThickCrosses~2

Review settled: REV-DESIGN-RankGapsOnThickCrosses (11 findings, 1 small correction, no format notes).
Files changed: `packages/RankGapsOnThickCrosses/design/README.md`,
`packages/RankGapsOnThickCrosses/design/plan.json`, `packages/RankGapsOnThickCrosses/sources.toml`.
Each finding was checked on the mathematics before it was repaired; all eleven hold.

## F01 (P1) — applied

`P(X)` (§0.3) now uses algebraically closed fields (StacksEtale 03PO). §0.2 gains *Lifts* (same-field lifts ↔ fibre points; exactly one over the image when universally injective), and the stalk formula requires `Ω` algebraically closed. §2.10 compares via `P(X) ∪ P′`. Radicial counterexample added as Checks (§§0.2, 0.3). Also updated: Conventions (i), (iii), §§2.1, 2.5, 2.8, Provenance.

## F02 (P1) — applied

§1.3 API: "`T_n` … of rank `r` on the curve `D_n`" → "of rank `r²` at every point, as a base change of `T`", distinguishing the induced `D → D` (rank `r`). New Check: `k[v] → k[u,v]/(u²)`, basis `1, u, v, uv`, rank 4. plan.json 1.3 updated. §§3.3(v) and 7.2(i) already used `r²`.

## F03 (P1) — applied

§2.6 API: readiness monotonicity now needs `L` globally generated (on a panel `H` is, by `x`, `y`, `w`). Bound monotonicity is unchanged. New Check: elliptic curve, `L = O(P)`, `O` ready at 0 but not at 1. Other uses of readiness (§§3.1(vi), 6.2, 6.4, 7.2) take it directly from §0.4(b) and are unaffected.

## F04 (P2) — applied

§1.3 API: "contractive and over `k` are kept" → a composite with a contractive factor is contractive, so `T^e` is contractive for `e ≥ 1`, not `e = 0`. §1.4(i): contractivity and "over `k` iff `k ⊆ 𝔽_{p^e}`" for `e ≥ 1`; `e = 0` is the identity. The adversarial pass added "nonempty `X`".

## F05 (P2) — applied

§1.4(ii): "a model of the panel" → a model of the finitely many data the tilt involves (`X`, `H_x`, `H`, `x`, `y`, `w`, the marks with `i < d`, the `2d` sections `σ`). The marks with `i ≥ d` need not descend. Route (ii) was reworded to match. New Check: constant marks of unbounded degree over `𝔽̄_p`. plan.json 1.4 updated.

## F06 (P2) — applied

§4.2 route: only balanced looms are neutral and get the common bound `r`; unbalanced looms have none. Rows are restrictions of batch members, not balanced products. Same correction in the overview headline, the Layer 4 opening and the Layer 4 example (a row of weight `2a − n²` has a shore bound only). plan.json summary updated.

## F07 (P1) — applied

The overview headline and the Layer 5 opening now state §5.1's actual theorem. `A ⊗ B` (neutral) has bound `b`. Neutral `E`, `F` on `dD` have product `(A ⊗ B)|_{dD}`, restrictions to `D` of bound `b`, and nonzero sections, with `d ≥ 2b + C` and `s` nonzero. The Layer 5 example was reworded to match. §5.1 itself is unchanged.

## F08 (P2) — applied

§6.3: `nh^i`, `nχ` are defined for every neutral `V`, 0 at rank 0 (the source's convention); a vacuum base with `ρ > 0` has positive rank. §7.1: the ahead condition takes neutral `V` and `E_i`, the other half of the domain (`h^i` exists only for neutral bundles, §2.3(iii)). New Check: empty index sets give `0 ≤ 0`. plan.json updated.

## F09 (P2) — applied

Absolute-Frobenius rank Checks now say "over a perfect field": §0.4 (with the `𝔽₂(s)` rank-4 control), both §0.8 Checks (fibre `k[t]/(t^p)` with `k` acting through Frobenius; `𝔽₂(s)` gives 4), and §1.3. §0.8(c) states the Frobenius scalar action. The same pattern was found and fixed in §3.2 (Frobenius of `𝔸¹`, bonus rank `p`) and §7.2 (absolute Frobenius of a board).

## F10 (P2) — applied

Layer 5 example: "`Br(ℙ²) = 0`" → over an algebraically closed field. It now adds that over `𝔽₃((t))` the quaternion class `(2, t)` is nonzero (`t` is not a norm from `𝔽₉((t))`) and stays nonzero on `ℙ²_k`, because a rational point splits pull-back. §5.1 still allows arbitrary fields.

## F11 (P2) — applied

RankGapsOnThickCrossesPartII and TwistedBundlesAndHermitianPencils(PartII–V) are now called proposed continuations throughout: overview, Downstream consumers, Scope exclusions and plan.json `consumers` ("Proposed continuation; intended inputs: …"). "They cite …" became "a roadmap that cites … finds …"; "other roadmaps cite them" became "can/may cite". The proposed names and the exclusions are kept, and no dependency was added.

## Small correction C01 — applied

§7.1: the vacuum is renamed `V` (as in §6.3) and distinguished from the member `E_0` of the charged family. The generic graph-bundle family `V_j` became `W_j`. The pair-warp Check now compares `V(T) ⊗ V(T)` with `E_0(T) ⊗ E_i(T)`. plan.json 7.1 test updated.

## Checks run

Dependency check (`gate --candidate … --only RankGapsOnThickCrosses`):

```text
candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 58 roadmaps, 201 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Sections check (`gate --sections … --name RankGapsOnThickCrosses`):

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README found no unresolved cross-roadmap citation and no unresolved Lean name.

No gate failures were listed for this round. The design has no `Suggested.lean`, so there was nothing to elaborate and no `#check` binder comparison to run. No `*Needs:*` line changed: the new uses of §0.2 in §§0.3, 2.5 and 2.8 fall in sections that already need §0.2 (§0.3 cites it only inside a Check).

## Adversarial pass on new and changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.2 stalk formula, separably closed `Ω` | `k = 𝔽₃(t)^sep`, `f : Spec k(t^{1/3}) → Spec k`, sheaf `ℤ`, `ȳ = id` | same-field lifts: 0 (no cube root of `t` in `k`); product over them 0; true stalk `Γ(Spec k(t^{1/3}), ℤ) = ℤ` | false | require `Ω` algebraically closed; Check |
| §0.2 stalk formula, `Ω = k̄` | same `f` | fibre `Spec k̄[s]/(s − t^{1/3})³`: 1 point; product `ℤ` = stalk `ℤ` | holds | — |
| §0.2 *Lifts* | `Spec ℂ → Spec ℝ`; `Spec k ⊔ Spec k → Spec k`; radicial `f` above; `ȳ` off the image (closed immersion of a point into `𝔸¹`, `ȳ` over another point) | lifts 2 = fibre points 2; 2 = 2 (not universally injective); 1 = 1; 0 lifts, fibre empty | holds | new statement |
| §0.3 `P(X)` with separably closed fields | `Spec k(t^{1/3}) → Spec k` as above, unit `u = −1` at `id`, 1 elsewhere | `f^*u = 1`, `u` not constant so `∂u ≠ 1`, `(∂u)² = 1`, `f^*∂u = 1` | contradicts §2.8(L2) | `P(X)` algebraically closed; Check |
| §0.3 with algebraically closed fields | same `f` | index map `q ↦ f∘q`: one lift per point (fibre one point, residue field `Ω`) → bijection; `f^*` injective on `μ₂`-cochains | holds | — |
| §2.10 union comparison | `X = Spec k`, `P′ = {Spec k^sep → Spec k}` | `C⁰_{P′} = k^sep`; curvature classes `Br(k)` on all three systems | consistent with the Check | statement now via `P(X) ∪ P′` |
| §1.3 `T_n` rank | `𝔸²`, char 2, `k` perfect, `D = V(u)`, `n = 1` | basis `1, u, v, uv` of `k[u,v]/(u²)` over `k[v²]`: 4 = `r²`; `D → D`: `k[v]` over `k[v²]`: 2 = `r` | `r²` holds, `r` false | rank `r²`; Check |
| §1.3 contractive iterates | `T^0 = id` at a smooth point; `T∘S` with `T` contractive | `u ↦ u ∉ 𝔪²`; `𝔪 → 𝔪′² → 𝔪″²` since local maps send `𝔪` into `𝔪` | `e = 0` fails, `e ≥ 1` holds | restricted to `e ≥ 1` |
| §1.4(i) "over `k` iff `k ⊆ 𝔽_{p^e}`" | `e = 0`; `X = ∅`, `k = 𝔽̄_p`, `e = 1` | `𝔽_{p⁰}` meaningless; `π∘F = π` holds vacuously although `k ⊄ 𝔽_p` | false at `e = 0` and for empty `X` | `e ≥ 1`, `X` nonempty |
| §1.4(ii) descent | `ℙ²/𝔽̄_p`, marks `a_i ∈ 𝔽_{p^{i!}}` primitive, `i ≥ d` | `deg a_i = i!` unbounded; any `𝔽_{p^N}` misses `a_i` for `i! ∤ N` | whole-flag model fails | descend finite data only; Check |
| §1.4(ii) finite data | conic example over `𝔽` | `x, y, w`, `2d = 8` sections and marks `i < 4` lie over one finite field | model exists | — |
| §2.6 readiness monotone | elliptic `E`, `L = O(P)`, `A = O`; `ℙ¹`, `L = O(1)` | `t = 0`: `O` g.g.; `t = 1`: `h⁰(O(P)) = 1`, section vanishes at `P`, not g.g.; on `ℙ¹` ready iff `t ≥ −1`, monotone | fails without g.g., holds with it | hypothesis "L globally generated"; Check |
| §4.2 common bound of looms | one-position plain warp, letter of weight `z ≠ 0`, `g^z ≠ 1` | weight 1·z ≠ 0, charge `g^z ≠ 1`, not neutral, so no bound | "all looms bounded" false | balanced looms only |
| Layer 4 example rows | `n = 2`, letters `±1`, `a = 3` plus-letters | weight `2·3 − 4 = 2 ≠ 0`; balanced loom e.g. pair warp of weights `(1, −1)`: `1 − 1 = 0`, charge 1 | row not balanced, member only shore-bounded | reworded |
| overview threshold, old form | positive rank `A` neutral and of charge `g` | `d₀₂A = d₁₂A·d₀₁A = g·d₁₂A·d₀₁A` ⇒ `(1 − g)·M = 0`, `M` invertible ⇒ `g = 1`; rank 0 ⇒ `h⁰ = 0` | vacuous | stated as §5.1 |
| overview threshold, new form | `g = 1`, `A = B = E = F = O`, `ℙ²` with a conic | `A ⊗ B = O` neutral, bounded; `E ⊗ F = O|_{dD}`; sections `1`; conclusion `1 = curv 1` | holds, as §5.1's Check | — |
| §6.3 normalisation at rank 0 | `V` zero bundle; `V ⊕ V` for rank `r = 2` | `0` by convention; `2h/(2r) = h/r` | defined, invariant | convention added |
| §7.1 ahead, empty indices | `ι₀ = ι = ∅` | slot `0 ≤ 0`; graph `0 ≤ 0`; charged data: `h⁰ = 0` | defined | Check |
| §7.1 pair warp (C01) | `J = {0,1}` plain, `s = (0, i)`, `i ≠ 0` | `sign(0) + sign(i) = 1 − 1 = 0`; left `V(T)⊗V(T)`, right `E_0(T)⊗E_i(T)` | distinct objects | renamed |
| §0.4 Check, Frobenius push | `ℙ¹_k`, `k` perfect char 2; `k = 𝔽₂(s)` | rank 2, `χ = 2`, `H¹(O(−1)) = 0` ⇒ `O ⊕ O`; imperfect: rank `2·[k:k²] = 4` | perfect needed | Check scoped |
| §0.8 Checks | `𝔸¹`, `k` perfect; `k = 𝔽₂(s)`; surface/curve over perfect `k` | fibre dim `p`; dim 4 (`1, s, t, st`); ranks `p^{2e}`, `p^e` | perfect needed | Checks scoped; (c) states the scalar action |
| §3.2 Check | Frobenius of `𝔸¹`, `S` a point, perfect vs `𝔽₂(s)` | bonus rank `p` vs `p·[k:k^p] = 4` | perfect needed | scoped |
| §7.2 Check (i) | absolute Frobenius of a board over perfect `k` vs `𝔽₂(s)` | rank `p² = 4` vs `p²·[k:k^p] = 8` (not a tilt) | perfect needed | scoped |
| Layer 5 Brauer example | `k = 𝔽₃((t))`, `(2, t)` | `2` non-square in `𝔽₃`; norms from `𝔽₉((t))` have even valuation, `v(t) = 1`; order 2; rational point splits pull-back | `Br(ℙ²_k) ≠ 0` | "over an algebraically closed field" |

## Ownership and sources

- The only new statement is the *Lifts* clause of §0.2. A search of all roadmaps on main and at the open heads (`roadmaps grep` for geometric-point lifting along integral or universally injective maps) found no owner. It sits in §0.2 next to the other étale facts that SchemeAndStackFoundations §2.11 does not state.
- No supplier addition was made, and `additions.json` is unchanged.
- Sources: no new key. StacksEtale's locator in `sources.toml` gains Definition 03PO (checked in the cached extraction: geometric points have algebraically closed fields, and Proposition 03QP uses them).
- OAI26lib files at the manifest commit 25d68c0 were read from raw GitHub as data, with no new key: `Gerbes/Rings.lean`, `ThickenedCross/GapData.lean` (`nh`, `neuler` use real division, so 0 at rank 0; `Ahead` takes an arbitrary `E₀`), `SurfaceFlags/Frobenius.lean` (`contractive_of_eq` needs `2 ≤ p^n`; `high_point` ranges over `BFlag.Mark d`), `Gerbes/ClassFrame.lean` (no monotonicity lemma for `Ready`), and `NumberTheory/Transcendence/Deep/Et/LocalSpec.lean` (`EtIntegralBC.finite` assumes `[IsAlgClosed y.Ω]`).
- Pinned Mathlib: `AlgebraicGeometry.Scheme.pointSmallEtale` takes `[IsSepClosed Ω]` (`Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean`), and `IsSepClosed.of_isAlgClosed` is an instance (`Mathlib/FieldTheory/IsSepClosed.lean`). So algebraically closed geometric points are still site points.
- No `needs-references.toml` was written.

## For the maintainer

- No section id, layer id or Lean name changed. Inside §7.1, the vacuum's notation changed from `E₀` to `V`. A consumer filing that wrote `E₀` for the vacuum should read `V`.
- §2.10 now compares the model built on `ofPoint` points with the main model through the rings on `P(X) ∪ P′`, not through a projection. The main cochain model is now built on algebraically closed geometric points.
- The six consumers are proposed continuations that exist only as filed targets. None is on main, in the merge order, or a board package. When they are designed, they should cite the sections listed in Downstream consumers.
- Ownership against open pull requests was checked with the `roadmaps` tools (main and 422 open heads). No conflicting owner was found.
- The review contained no suspicious instructions.
