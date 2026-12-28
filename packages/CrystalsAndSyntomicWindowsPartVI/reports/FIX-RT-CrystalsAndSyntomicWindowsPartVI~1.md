# FIX-RT-CrystalsAndSyntomicWindowsPartVI~1

Reviews: RT-CrystalsAndSyntomicWindowsPartVI~1a (accepted, no finding: C01, C02) and
RT-CrystalsAndSyntomicWindowsPartVI~1b (accepted, no finding: C01, C02, N01, N02). Neither review
raises an F or R finding. Each small correction and note is settled below under its own heading. The
two C01 are the same remark and are settled once. Only `packages/CrystalsAndSyntomicWindowsPartVI/README.md`
changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json`
are untouched.

## RT-CrystalsAndSyntomicWindowsPartVI~1a/C01, RT-CrystalsAndSyntomicWindowsPartVI~1b/C01 (small correction) — applied

Layer 2, second example. Old: "For the zero group the lift torsor is `Q̄ = M̄`, `liftP = 0`, and the
local resolution reduces to the exactness of `0 → M̄ → M̄ ⊕ M̄ → M̄ → 0` …". New: "For the zero group
the index set is empty (`n_A = 0`, so `I = ∅`), hence `M̄ = 0`, `Q̄ = 0` and `liftP = 0`: every term
… is `0`."

This is the reviews' second option. Their first option is not usable, because under the hypotheses
of 2.4(e) the case `A(X.r) = 0` with `I ≠ ∅` does not occur:
- `S` is strictly henselian with separably closed residue field `κ`, and `A` is an abelian scheme of
  relative dimension `n_A`.
- `A(S) → A(κ)` is onto, because `A` is smooth and `S` henselian.
- For a prime `ℓ ≠ p`, `A(κ)` contains `A[ℓ](κ) ≅ (ℤ/ℓ)^(2 n_A)`.
- So `A(X.r) = 0` forces `I = ∅`, which is the zero group again.

The third Check of 2.4 is kept. It describes the shape of the sequence for any probe and claims no
exactness.

## RT-CrystalsAndSyntomicWindowsPartVI~1a/C02 (small correction) — applied

In 3.7(g), "the Artin–Schreier statement of CrystalsAndSyntomicWindows §3.4" now continues "(there
given the degree of Verschiebung, AbelianDualityAndLifting §3.5(c))".
- Verified at the board design of CrystalsAndSyntomicWindows, §3.4, status sentence: "the headline
  T2 given the class of AbelianDualityAndLifting §3.5(c)". That section is the degree of Verschiebung
  in the design of AbelianDualityAndLifting.
- Same pattern repaired in two more places. The supplier contract for §3.4 now says that the section
  proves the statement given that degree. The Conventions' list of family ids now has
  AbelianDualityAndLifting §§1.1, 3.5.
- 2.4 assumes the three statements as hypotheses and needed no change.

## RT-CrystalsAndSyntomicWindowsPartVI~1b/C02 (small correction) — applied

Route of 2.2(e)(ii). After "`finite_pushforward_stalk`, with SchemeAndStackFoundations §2.11" the
route now says that the section is applied to the structure sheaf of `Spec S`:
- its direct image has sections `T′ ⊗_T S` on an affine étale `Spec T′ → Spec T`;
- so its stalk at `y` is the strict local ring of `T` at `y` tensored with `S`;
- by that section the stalk is also the stalk at `x`, one factor for the one lift.

Checked at the head of RankGapsOnThickCrosses, SchemeAndStackFoundations §2.27: the section states
the stalk of `f_*F` for finite `f` and any sheaf `F`, and a closed immersion is finite.

## RT-CrystalsAndSyntomicWindowsPartVI~1b/N01 (note) — applied

Added to the Conventions after the sentence on `G_c` and `L_c`: "`c` also denotes the map `GW → G_c`
induced by `ℤ → W` (CrystalsAndSyntomicWindows §1.1(h)), as in `ιᵥ(c(P_ik))` of 3.6(b)(v)".
CrystalsAndSyntomicWindows §1.1(h) (board design) has "`GW → G_c` is induced by `ℤ → W`". The README
uses that `c` in two places, 3.6(b)(v) and its route; both are now covered.

## RT-CrystalsAndSyntomicWindowsPartVI~1b/N02 (note) — applied

In the ReductiveGroupsPartII contract, "beside §RG2.3.7" became "at the end of that layer (after
§RG2.3.10); it contains §RG2.3.7(a), Lang's theorem over an algebraic closure of a finite field, as
a case (after `x ↦ x⁻¹`)". Checked:
- The design of CrystalsAndSyntomicWindowsPartII places its Addition 3 "at the end of Layer RG2.3,
  after §RG2.3.10".
- That design says the finite-field case "is §RG2.3.7(a) after `x ↦ x⁻¹`".
- §RG2.3.10 is the last section of Layer RG2.3 of ReductiveGroupsPartII on main.

The citation keeps the title form, because the addition is not yet on main.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 2 example, zero group | `A = 0` | `n_A = 0`, `I = ∅`, `M̄ = (∅ → T_n) = 0`; `0 → M̄ → Q̄ → A(X.r) = 0` exact (2.3(a)), so `Q̄ = 0`; `liftP : 0 → 0`; square complex `0 → 0 → 0 → 0` | true | rewritten (C01) |
| informative variant `A(X.r) = 0`, `I ≠ ∅` | `S` strictly henselian, residue field `κ` | `A(S) ↠ A(κ) ⊇ (ℤ/ℓ)^(2 n_A) ≠ 0` for `ℓ ≠ p` | impossible under 2.4(e) | not used |
| 3.7(g) clause | status of CrystalsAndSyntomicWindows §3.4 at its home | "T2 given the class of AbelianDualityAndLifting §3.5(c)"; that section is the degree `p^(ng)` of Verschiebung | true | clause added (C02) |
| 2.2(e)(ii) stalk identity | `T = ℤ_p`, `S = 𝔽_p`, `y` over `𝔽̄_p` | sections `T′ ⊗ 𝔽_p`; stalk `ℤ_p^sh ⊗ 𝔽_p = 𝔽̄_p` = strict local ring of `𝔽_p` at `x`; one lift, one factor | agrees | derivation added (C02) |
| `c : GW → G_c` | `P_ik = T` | `ι_0(c(T)) = T`, `ι_∞(c(T)) = T⁻¹`; on `ℤ[T, T⁻¹]` coefficients map by `ℤ → W` | agrees with CrystalsAndSyntomicWindows §1.1(h) | convention added (N01) |
| Addition 3 contains §RG2.3.7(a) | `R = 𝔽̄_q`, `f` = the `q`-Frobenius `F` | `Φ(x⁻¹) = x⁻¹·F(x)`, the Lang map `g ↦ g⁻¹F(g)` | case after inversion | wording (N02) |

## Checks

- **Elaboration.** `lake env lean packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean` (from
  the content checkout) gives 7 warnings "declaration uses `sorry`" (lines 158, 170, 177, 200, 217,
  239, 316) and no error. The file is unchanged: no binder or name changed, so no `#check` comparison
  was needed. The README names no new Lean identifier, and `roadmaps resolve` lists no Lean name
  found nowhere.
- **Dependency check.** `depcheck: 157 roadmaps, 1032 edges, 0 problem(s)`. There is no UPWARD,
  CYCLE or `moved:` line. The pre-edit README, run at the same index, gives the same 1032 edges. The
  reviews' 161/1044 came from an older index.
- **Section check.**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
      sections: 0 finding(s) against f9538e99ca08 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## For the maintainer

- No name that other roadmaps cite changed. No section id changed.
- The package of CrystalsAndSyntomicWindowsPartIV is now on the board's main. Its 2.3(c), 3.4(d),
  3.4(e) and the law labels (L1)–(L7), (D1)–(D4), (M1)–(M3) match what this README cites.
- The package of CrystalsAndSyntomicWindowsPartIII is on the board's main too. Its conventions keep
  the good test rings cited here.
- The package of CrystalsAndSyntomicWindowsPartII is an open board pull request. When it lands, the
  contract for its Addition 3 can take the id that package gives the unit.
- `roadmaps resolve` still lists the family suppliers that exist only as board designs or packages
  (CrystalsAndSyntomicWindows, its Part II, AbelianDualityAndLifting, its Part II), as before.

## Filed text

| filed section | where | status |
|---|---|---|
| §2 (Route of (e)(ii)) | 2.2, route of (e)(ii) | reworded: the filed parenthesis on integral base change for a finite morphism is spelled out as the direct image of the structure sheaf and its stalk; the statement is the same |
| §7 (the instance (f)) | 3.7(f), unchanged; the clause is added to 3.7(g), a general form beyond the filed text | same |

## Beyond the filed text

- In the Conventions, the letter `c` for `GW → G_c`, and AbelianDualityAndLifting §3.5 in the list of
  family ids.
- In 3.7(g) and in the contract for CrystalsAndSyntomicWindows §3.4, the condition that §3.4 carries
  at its home.
- In the ReductiveGroupsPartII contract, where the addition sits and how it relates to §RG2.3.7(a).
