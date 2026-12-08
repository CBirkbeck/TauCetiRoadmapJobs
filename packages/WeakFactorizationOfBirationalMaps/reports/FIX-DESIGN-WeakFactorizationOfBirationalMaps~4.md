# FIX-DESIGN-WeakFactorizationOfBirationalMaps~4

This round repairs the design (`packages/WeakFactorizationOfBirationalMaps/design/README.md`, `design/plan.json`,
`sources.toml`) after the review REV-DESIGN-WeakFactorizationOfBirationalMaps~3. There is one review, so the findings
keep their plain ids (the review's own table calls F01–F04 "R01–R04"). I checked all four findings against the
sources and the suppliers. All four are right, and I repaired them. I also applied both small corrections; neither is
disputed.

## F01 (P1) — applied

Changed (Conventions): "parameters of `O_{X,z}`" → "an étale neighbourhood `(X′, z′)` with parameters of
`O_{X′,z′}` cutting out `Z ×_X X′` and each component of `D ×_X X′` through z′". 0.3: "simple" uses parameters of
`O_{X,z}` (equivalent for strict D), plus a nodal-cubic Check. Plan 0.3 and test `node_etale_local` match.

Evidence. SchemeAndStackFoundations §4.17 (main) defines `IsNormalCrossings` as strict normal crossings after a
surjective étale base change. Its Checks list `V(y² − x²(x + 1))` as normal crossings but not strict, with the blow-up
of the node having SNC reduced preimage `C̃ + E`. abramovich-temkin2019 line 387 says "normal crossings Z (not
necessarily simple)". Lines 398–400 say the standard algorithm first blows up the maximal-multiplicity locus, which is
the node.

I recomputed the instance. `y² − x² − x³` is an irreducible cubic, so it stays prime in `O_{𝔸²_ℚ,0}`, and it lies in
`m²`. On `s² = 1 + x` (étale near `(0, 0, 1)`, residue field ℚ), `u = y − xs` and `v = y + xs` satisfy
`u + v = 2y` and `v − u = 2xs` with s a unit. So `(u, v) = (x, y)`, `D = V(uv)` and `z = V(u, v)`.

The no-factorization argument goes as follows. Take the last index j with `V_j` not an isomorphism over
`Spec O_{X₂,z}`. A morphism `X₂ → V_j` would be a section of a separated morphism, hence a closed immersion with dense
image, hence an isomorphism. So `V_j → V_{j+1} ≅ X₂` blows up a regular centre through z that is not Cartier, and
that centre is the point z.

Why the two notions agree for SNC D. A regular component of D is a domain locally, so it is a single branch. The
existence of the parameters is equivalent to two things: whether each equation lies in `I_Z`, and the linear
independence of the classes in `m/m²` (of `f_i ∈ I_Z` within `(I_Z + m²)/m²`, and of the other `f_i` modulo it).
Faithful flatness and `m′/m′² = m/m² ⊗ k′` preserve and reflect both.

Pattern sweep. 0.3's first Prove item still holds: blow-ups commute with étale base change, and the nodal blow-up
gives `C̃ + E`, which is SNC. The parabola Check still holds, since `y − x²` and `y` have the same class in `m/m²`.
The other uses (Summary, 0.4, 6.2, 7.3, 8.4, the resolution gap's Assumption 2.2.7) refer to the Conventions and need
no edit.

## F02 (P1) — applied

Changed (8.2): chamber charts → wall charts: `B_x = B^{ss}_{a_i} ×_{W_i} Spec O_{W_i,x}`, `Y = A_{P₀,ℚ}`,
`Y_± = (A_{P,ℚ})_±⫽𝔾_m`, `(W_{i±})_x = W_x ×_Y Y_±`, `J_Y = ((J̃_Y)^ñ)^nor` (wall threshold ñ); `Y^tor`, `Y^tor_±`,
`Y^res_±` defined; a Check added. Also 4.4 (fixed-power Theorem 5.3.8 (iii), (iv)), the 8.3 route, plan 4.4/8.2/8.3.

Evidence. abramovich-temkin2019 line 1032 defines `J_{i±} = J_iO_{W_{i±}}`. Lines 1101–1124 localize at
`x ∈ W_{i±}` and claim `J_{i±}|W_x = J_YO_{W_x}`.

I recomputed the instance `(𝔸²_ℚ, (x, y), ∅)`. The blow-up of `(x, y, s)` with s of weight 1 gives the chart
`a = x/s`, `b = y/s`, `t = s` with weights `(−1, −1, 1)`. Then `σ⁰ = {−1, −1, 1, 1}` and `I = (a, b)²t²`, whose degree-0
part is spanned by `(at)^i(bt)^j` with `i + j ≥ 2`, which is `(x, y)²`. So `J_1 = J_{1+} = (x, y)^{2ñ}`. The chamber
chart has a free action, so `P = K_O = ℤ`, Y is a point and `J_Y = O`, and the source's claim fails. The wall chart
has `P = ℕ³`, `Y = Spec ℚ[at, bt]`, `Y₊ = 𝔸²` and `Y₋ = Bl₀𝔸²`, and `J_{Y₊} = (u, v)^{2ñ}` matches. As a further
check, `W_{1−} = X₁′ = Bl₀𝔸²` agrees with `Y₋`, and `W_{1+} = X₂ = 𝔸²` agrees with `Y₊`.

AKMW Lemma 4.2.2 (akmw2002 lines 1575–1599) builds its charts on the wall's `B` and restricts them to `B_±`. That is
the order 8.2 now uses. abramovich-temkin2017 Theorem 5.3.8 (iii), (iv) (lines 2030–2031) need no surjectivity.

The route steps:
- `(W_{i±})_x = W_x ×_Y Y_±` follows from 5.2, 1.4 (third item) and the base change of quotients in 1.1.
- `(W^tor_{i±})_x = W_x ×_Y Y^tor_±` follows from ToroidalEmbeddings §5.2 (base change of toroidal blow-ups along
  strict morphisms; checked on the board design). `W^tor_{i±}` is normal by 8.1, so the plain blow-up is the
  normalized one.

## F03 (P2) — applied

Changed (3.1, third item): "For a local action with closed orbit O" → "For a simple local action with closed orbit
O … (§3.2.7, which assumes the action simple)". The swap Check now shows that `(1, 0)` has no homogeneous lift. Plan
3.1 statement, locator (§3.2.7) and test `swap` match.

Evidence. abramovich-temkin2017 line 633 says "If G acts simply". The proof of Lemma 3.2.8 uses simplicity at lines
649 and 652. Recomputed: `yσ(u) = ±xu` with x and y distinct primes of the local UFD forces `x ∣ σ(u)`, which is
impossible for a unit. The sweep found no other use of `M_O`/`χ_O` without simplicity or toroidality (3.2, 3.3 and
3.4 all assume one or the other).

## F04 (P2) — applied

Changed (3.4): "for local actions the same holds after multiplying by `D_{K^tor}`" → "for a simple local action,
`K_O = Ker(L → L_O)`, `|K_O^tor| = N` invertible: `(X, U) × D_{K_O^tor} → (A_P, E)` over `ℤ[1/N]`,
`P = M_O ⊕ K_O ⊕ ℕ^{σ_O}`". Added the translation Check. Pattern: 3.2 now names its chart target `A_{M_O ⊕ K}`.

Evidence. abramovich-temkin2017 Theorem 3.6.11 (lines 1261–1266) and Proposition 3.2.10 (ii) (lines 671–673).
Recomputed: `𝔾_{m,ℤ} ×_{Spec ℤ} Spec k = 𝔾_{m,k}`, while `Spec ℤ ×_{Spec ℤ} Spec k = Spec k`.

## C01 (small correction) — applied

Changed (8.2): h now "factors through `A_{P,ℚ} = Spec ℚ[P]`, B being a ℚ-scheme, and all toric models below are taken
over ℚ". `Y`, `Y_±` and their opens `A_{(P_f)₀,ℚ}` are then charts in the gap's sense (`A_{M,ℚ}`).

## C02 (small correction) — applied

Changed (4.1, first Check): "at the origin the signature is `{1, −1}`" → "with empty boundary the signature at the
origin is `{1, −1}`, balanced (with the boundary `V(xy)` of 3.1, 3.3 and 4.4 … the signature is empty)". Plan test
matches.

## Repairs the changed route needed

- **Gaps.** The 8.2 and 8.3 routes localize (`W_x = Spec O_{W_i,x}`) and restrict to the affine toric opens of `Y_±`.
  Neither map is surjective. So `gap:functorial-resolution-of-pairs` now also asks for compatibility, as a morphism,
  with every regular morphism of pairs, including localizations and open immersions (Temkin 2018, Theorem 1.1.11;
  temkin2018 lines 165–168). `gap:functorial-principalization-of-monoidal-triples` now asks for compatibility with
  all regular morphisms (Hypothetical Statement 2.3.6 (1); abramovich-temkin2019 lines 502–505). The supplier's own
  §7.6 on main already proves this for the non-embedded resolution. The old route needed the same compatibility
  through its localization `W_x`.
- **Answer to the review's second question.** The affine toric opens of `Y_±` suffice, given compatibility with
  open immersions.
- **Layer 8 Dependencies.** "Layers 0, 6, 7" became "Layers 0–7", since 8.1 and 8.2 use Layers 1–5.

## Checks

- **Dependency check** (after the last edit):

      candidate: WeakFactorizationOfBirationalMaps is not in the merge order yet; checked as if placed after ToricWeakFactorization (the intake inserts it when its design is accepted)
      depcheck: 48 roadmaps, 189 edges, 0 problem(s)

  No UPWARD or CYCLE line. The README at the round-3 head also gives 189 edges today, so the edits add no edge. No
  notion moved down.
- **Plan.** `validate_plan` returns `[]`. No `target:` prerequisite points forward or to a missing id. The plan.json
  round-trips with `indent=2` and no trailing newline. `sources.toml` parses (13 sources).
- **Citation resolver.** It reports one lead, `ToroidalEmbeddings §§2.2`. That is a false positive: ToroidalEmbeddings
  is an accepted design on the board, and §2.2 exists there. The new citations (ToroidalEmbeddings §§1.3, 5.2;
  SchemeAndStackFoundations §4.17, Checks) were read at those texts.
- **Lean.** There is no `Suggested.lean` at the design stage, so there was no `#check` elaboration.

## Adversarial table

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| Conventions/0.3 nc of centre | node of `y² = x²(x+1)`; origin vs `V(xy)`; parabola vs `V(xy)` | `(u, v) = (x, y)` on `s² = 1+x`; `x, y`; `ȳ − x̄² = ȳ` in `m/m²` | étale reading holds; Zariski reading fails at the node | F01 |
| 0.3 simple ⇔ nc for SNC D | `V(y)`, Z a curve or a point | conditions are `f_i ∈ I_Z` and rank in `m/m²` | invariant under `⊗ k′` | new sentence |
| 0.3 Check: no factorization (Zariski) | `(𝔸²_ℚ, m_z, D)` | section ⇒ closed immersion with dense image ⇒ iso; centre is z | holds | new Check |
| 3.1 `χ_O` | swap; `(1, −1)` with `V(xy)` | `x ∣ σ(u)` contradiction; chart `(a, b) ↦ a − b` | needs simple | F03 |
| 3.4 local chart | translation on `𝔾_{m,k}`; `(1, 1)` on `𝔸²` | `P = ℤ`, base change gives `𝔾_{m,k}`; `K_O = 0`, `P = ℕ²` | holds | F04 |
| 3.2 chart target | strictly local | `K = 0`, target `A_{M_O}` | holds | name added |
| 4.1 signature | `(1, −1)`, empty vs `V(xy)` | `{1, −1}` vs `∅` | holds | C02 |
| 4.4 fixed power | B_x → B^{ss} (flat), h (not surjective) | thresholds may drop; `(Ĩ^ñ)^nor` pulls back | holds per Thm 5.3.8 (iii), (iv) | added |
| 8.2 `(W_{i±})_x = W_x ×_Y Y_±` | `(𝔸², (x, y), ∅)`, wall 1 | `Y₊ = 𝔸² = W_{1+}`, `Y₋ = Bl₀𝔸² = W_{1−}` | holds | F02 |
| 8.2 torifications | same | `J_{1+} = (x, y)^{2ñ} = J_{Y₊}`; chamber `J_Y = O` | wall agrees, chamber fails | F02 |
| 8.2 resolutions | same, E = ∅ | `Y^res_± = Y_±`, `W^res_{1±} = W_{1±}` | holds | — |
| 8.2 stabilizers | wall: fixed point; μ_n orbit | `K_O = 0` or `nℤ` (N = 1) | both occur at walls | wording |
| 8.3 route | same | `W^can_{1+} = Bl₀𝔸² = W^tor_{1+}` | holds | Y → Y_± |

## For the maintainer

- **Review question 1** (is `σ_X` of 4.1 only for simple actions?). Yes: 4.1 takes `σ_x` from 3.4, which defines it for
  simple actions. The third item of 4.3 forms `I_σ` only after the barycentric modification has made the action
  simple. No edit.
- **Supplier gaps.** ResolutionOfSingularitiesCharacteristicZero is asked for slightly more than before: compatibility
  with non-surjective regular morphisms, for both gaps. No other roadmap cites changed names.
- **Ownership.** No new construction is owned. 0.3 already owned normal crossings of centres, and a search of the
  roadmaps on main for the phrase finds uses, not definitions. The open-PR hits of the grep were not read
  individually.
- **Errata.** The README states the source slips of abramovich-temkin2019 as corrections (Conventions, 0.3: §1.2 (4)
  read étale-locally; 8.2: §§5.3.4–5.3.6 chamber charts), and its `version_note` only points there; the `version_note`
  of abramovich-temkin2017 records its Lemma 3.2.8 correction. The
  `cited_for` entries of akmw2002 and temkin2018 and the abramovich-temkin2017 locator were updated.
- **Human confirmation.** The review asked for a human to confirm the corrected route of 8.2. It follows AKMW Lemma
  4.2.2's wall charts, and I verified it on the review's instance.
