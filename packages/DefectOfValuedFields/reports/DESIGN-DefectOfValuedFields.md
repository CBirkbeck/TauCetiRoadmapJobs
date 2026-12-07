# Report: DESIGN-DefectOfValuedFields

The design is in `packages/DefectOfValuedFields/design/README.md` (README shape: overview, how to
read the build, conventions, Layers 0–10, downstream consumers, scope and ownership, exact supplier
contracts, references) and `packages/DefectOfValuedFields/design/plan.json` (48 targets, no gaps).
`packages/DefectOfValuedFields/sources.toml` is updated (27 entries; `sources check`: 0 problems).

## What the design covers

All eleven final targets of `target.md` and every item of the filed statement (issue 26490, read in
full because the brief truncates it) are planned, reorganized by what the final targets need:

| Final target of `target.md` | Sections of the design |
|---|---|
| 1 Ostrowski's defect formula | §1.1 (fundamental inequality, defect), §1.4 (Ostrowski, degree formula) |
| 2 Defectless fields and the henselization | §2.1, §2.2 (criterion, finite extensions), §2.3 (classes) |
| 3 Defectless and algebraically maximal | §2.4, §2.5 (Delon), §5.4 (K10a Theorem 1.2) |
| 4 Tame fields | §6.1 (dictionary), §6.3 (K16 Theorem 3.2), §6.5 (Rzepka–Szewczyk) |
| 5 Immediate extensions and distances | §3.2, §3.3, §3.4, §3.5 |
| 6 Classification of degree-`p` defect | §5.1–§5.3, §5.6, §5.7 |
| 7 Deeply ramified fields | §7.1, §7.2, §7.3 |
| 8 Generalized stability theorem | §8.1, §8.2 |
| 9 Inertial generation | §8.4 |
| 10 Henselian rationality | §9.1–§9.3 |
| 11 Integral closures | §10.1–§10.3 |

For the consumer LocalUniformization, whose filed statement cites the target's numbering, the
correspondence is: dictionary of the opening and (2.1) → Conventions and §6.1; (1.1) → §2.1;
(1.2) → §2.3; (1.3) → §2.2; (2.7) → §6.6; P1 and the opening of Layer 6 → §8.1; (6.1) → §8.2;
(6.5)(a)–(c) → §8.4; (7.3)(a) → §9.3, first bullet. The full map of the filed numbering: (0.1),
(0.2), (0.4) → §1.1 and §2.1; (0.3), (0.10) → §1.3–§1.4; (0.5) → §1.2; (0.6) → §0.3; (0.7) → §1.5;
(0.8) → §1.6; (0.9) → §1.3; (1.4)–(1.8) → §§2.2–2.3; (1.9)–(1.10) → §2.4; (1.11) → §2.5;
(2.2)–(2.4) → §6.3; (2.5) → §6.4; (2.6) → §6.5; (3.1)–(3.2) → §3.3; (3.3) → §3.4; (3.4)–(3.5) → §3.5;
(4.1) → §5.1; (4.2) → §5.2; (4.3) → §5.3; (4.4)–(4.7) → §5.4; (4.8) → §5.5; (4.9) → §5.6;
(4.10) → §5.7; (5.1) → §7.1; (5.2), (5.5) → §7.3; (6.2)–(6.3) → §8.2; (6.4) → §8.3; (6.5)(d) → §8.4;
(7.1) → §9.1; (7.2)–(7.3), (7.5) → §9.3; (7.4) → §9.2 (descent); (8.1) → §10.1; (8.2) → §10.2;
(8.3) → §10.3; P2 → §§3.1–3.2; P3 → §2.4; P4 → §6.2; P5 → §0.3; P6 → §0.2; P7 → §0.1.

The build order is forced by the dependencies, not by any source's arrangement: completions
(Layer 4) are needed by the degree-`p` classification (Layer 5, dependent defect means "outside the
completion"); the classification is needed by Kuhlmann's characterization of henselian defectless
fields and by the tame-field theory (Rzepka–Szewczyk's mixed-characteristic constructions), so tame
fields come after it (Layer 6), not before distances as in the target's numbering; the stability
theorem (Layer 8) uses Artin–Schreier and Kummer normal forms (§5.1); henselian rationality (Layer 9)
uses tame fields, distances and the stability theorem; integral closures (Layer 10) use §8.2 for the
Gauss-valuation instance.

## Decisions that differ from `target.md`, with reasons

1. **The prerequisites P1–P7 are owned here, not recorded as gaps of roadmaps on main.** No roadmap on
   main or in an open pull request plans any of them (searched by object, below). P7 (`e` of a
   prolongation), P6 (initial index), P5 (Krull-valued valuation bases), P1 (transcendence defect,
   standard valuation transcendence bases, the value formula and finite generation) and P4 (value group
   and residue field of maximal purely wild extensions) are each needed only by this roadmap and its
   consumers. LocalFieldsRamificationPartII uses `[Γ_L : Γ_K]` only inside a statement (§2.4) and the
   Abhyankar inequality only for the height bound (§5.3); PadicallyClosedFields §0.3 uses the initial
   index only for `p`-valued fields; PadicDifferentialEquationsAndRigidCohomology §RD.0.47 has
   real-valued norms. None of them needs the general form in its own direction, and the one other
   user, LocalUniformization (P1), is downstream of this roadmap, so the single direction of supply
   holds. Each general form is compared with the special form on main (§§0.1, 0.2, 0.3, 8.1). This
   removes five amendments to roadmaps on main that nobody has planned and that would have blocked
   Layers 0, 6 and 8.
2. **The `Valuation.addValValueGroup` comparison (NewtonPolygons Layer 1) is not needed.** The Lean
   carriers are the multiplicative value groups of LocalFieldsRamificationPartII's conventions;
   additive notation is used only in prose, with the sign convention of that roadmap.
3. **The deeply-ramified theorem (CKR Theorem 1.3) is planned with a route that avoids the general
   theory of deeply ramified fields.** CKR derives it from KR23 Theorem 1.10(1), whose proof rests on
   Gabber–Ramero's valuative characterization (GR03 Theorem 6.6.12), part of the general theory the
   target leaves to a planned roadmap — which would come later in the merge order and cannot supply
   this one. The design instead uses: vanishing of `H₁` of the cotangent complex for separable
   algebraic extensions of valuation rings (GR03 Theorem 6.3.28(ii), planned here as §7.2), Mathlib's
   Jacobi–Zariski sequence (`Algebra.H1Cotangent.exact_δ_mapBaseChange`) and faithful flatness to get
   `Ω_{W/V} = 0` for finite separable extensions of a deeply ramified field, CKR Theorem 1.4 (a ⇔ d),
   and the passage from `K` to `K(ζ_p)` (item 7 below). §7.2 is the notion moved down (below).
4. **Completions of arbitrary height are planned here (Layer 4)**: henselianity of `K̂` for henselian
   `K`, separable-algebraic closedness, Krasner's lemma over a henselian field of arbitrary height,
   and agreement of splitting fields of close polynomials (Warner89 Theorems 32.19, 32.20, used by K10a
   Theorem 5.2 and KN Lemmas 2.4, 2.9). LocalFieldsRamificationPartII §4.1 has Krasner's lemma only for
   rank-one normed fields, and its continuity of roots (stated for every valued field) is the input.
5. **The discrete-valuation case (§2.3) and the forward direction of §10.1 use Mathlib directly**:
   `Ideal.sum_ramification_inertia_eq_finrank` (finite flat extensions of a domain; the older
   `Ideal.sum_ramification_inertia` is deprecated at the pin) with flatness over Bézout rings and
   freeness over local rings. This replaces the identification of AbhyankarLemma §0.1's indices that
   the target asked for (AbhyankarLemma is now a comparison only). The design also proves that
   Mathlib's `Ideal.ramificationIdx` at a valuation ring is the initial index `ε`, not `e` (§0.2), with
   the Check `ℚ_p((t))`, `K(√t)`: `ε = 1 < e = 2`.

## Risks of `target.md`, settled

1. **The henselization criterion** (Kbook Theorem 11.12, unpublished): its proof is short and is
   written out in §2.2 from LocalFieldsRamificationPartII §1.4 (degree formula) and §2.8
   (`Lʰ = L·Kʰ`). Kbook's own proof (Kbook line 183–206: Lemma 11.11 and Theorem 11.12) was read and
   agrees. The inseparable form uses `Kʰ = K·(Kʰ)ᵖ` for the separable algebraic `Kʰ/K`.
2. **Errata re-verified** (all corrected in the README statements):
   - K10a Lemma 2.17(1) and KR23 Lemma 2.2(1): the equality of distances and the symmetry fail
     without `v(z − K) ⊆ Γ_K`. Counterexample computed: `z = √p`, `y = 0` over `ℚ` (`p`-adic):
     `Λ(z, ℚ) = {n ≤ 0}`, `z ∼ y`, `Λ(y, ℚ) = ℤ`, `y ≁ z` (K10a line 715–735; KR23 line 498–507). §3.2.
   - K10a Lemma 2.27: "if `v(a) ≥ 0` then `v(ϑ) = v(a)`" fails for roots of residue `1, …, p − 1`
     (K10a line 895–900); the author's corrected version of 24.2.2020 states it for `v(ϑ) > 0`
     (corrected version line 913). §5.1.
   - K10a Lemma 2.31: arXiv v1 refers the uniqueness of the prolongation to another text (K10a line
     957); the corrected version proves it through K11b Theorem 1 and its Theorem 2.23 (corrected
     version line 984–1015). The design gives that route. §5.1.
   - KR23 Theorem 3.4 / (2): `Σ_σ` contains `∞` unless `σg ≠ g` is imposed (KR23 line 121–126; CKR (5)
     line 113–118 has the restriction). Stated for Galois `E` with `σg ≠ g`. §5.6.
   - KN Proposition 1.1: stated for finite extensions only (for an infinite h-finite extension,
     e.g. `L = Kʰ` in height two, `L̂/K̂` need not be finite). §5.5.
   - Found here: KN Lemma 2.10's display has `d(L|K, v)` where `d(L|K, w)` is meant (KN line 311–313);
     K10a Lemma 2.25 has `dist(cz, K)` on both sides (K10a line 866); KN Theorem 1.5's quotient
     `d(L|K)/d(L.F|F)` loses its fraction bar in the extraction (checked on the rendered page 4);
     K10b Theorem 1.3's hypotheses are on the residue fields (`F̄|K̄` separable, `ȳⱼ` separating), the
     bars being lost in the extraction (checked on the rendered page 3).
3. **The prolongation count of K10a Lemma 2.28 in characteristic `0`**: its proof uses automorphisms
   of `K(ϑ)/K`, which need not exist (K10a line 918–928). The design derives the count from
   LocalFieldsRamificationPartII §1.4: `Xᵖ − X − a` splits into `p` distinct linear factors over `Kʰ`.
   Witness: `X³ − X − 3` over `ℚ` at `3` (irreducible, discriminant `−239`, not Galois, `3`
   prolongations). §5.1.
4. **The passage from `K` to `K(ζ_p)` in CKR Theorem 1.3**: `K(ζ_p) ⊆ Kᵗ` (KR23 Corollary 2.15);
   `E′ = L·K(ζ_p)/K(ζ_p)` is a Galois defect extension of degree `p` with `dist E′ = dist E` by KR23
   Proposition 2.13 and Theorem 3.4 (valid for any generator, KR23 line 914–917, 603–611), and
   independence is a property of the distance (KR23 Proposition 3.7(2), stated for every Galois defect
   extension of prime degree, KR23 line 1018–1022). KR23 Proposition 3.8 is stated for
   Artin–Schreier or Kummer generators, but its proof (line 1056–1059) uses only that `a` generates.
   §§5.6, 7.3.
5. **The dictionary with LocalFieldsRamificationPartII**: §6.1, from its §§2.4, 2.6, 2.7, 2.8.
6. **The trivially valued case of separably tame hulls**: `K` itself (LocalFieldsRamificationPartII
   §2.7, Checks: trivially valued fields are separably tame); the descriptions of `Γ_{K′}` and `κ_{K′}`
   are stated for nontrivial `V` only, with the trivially valued `𝔽_p(t)` as negative Check. §6.6.
7. **Nontriviality in Rzepka–Szewczyk Theorems 1.2 and 4.14**: printed without it (RS line 58, 746),
   their proofs rest on Theorem 1.1, which assumes it (RS line 48); a trivially valued imperfect field
   refutes the unrestricted statements. Stated with the hypothesis and the counterexample as a Check.
   §6.5.

## The adversarial pass

One row per statement; values are computed.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Defect convention (`d` the power, not the exponent) | `𝔽_p(t, s)/𝔽_p(t, sᵖ)` | `n = p`, `e = f = 1`, `d = p` | consistent | witness in Conventions |
| Additive sign convention | `ℚ_p`, `p` | `v(p) = 1 ≥ 0`, `p ∈ ℤ_p` | consistent | none |
| Left sum of cuts | `0⁻ + 0⁺` in `ℚ` | left `0⁻`, right `0⁺` | consistent with K10a §2.3 | witness in Conventions |
| `p = ringExpChar κ_K` | `ℚ_p`; `ℂ((t))` | `p`; `1`, so every defect `1` | consistent | none |
| §0.1 `e`, `f` | `ℚ_p(√p)`; unramified quadratic; trivial valuation, `L = 𝔽_p(t^{1/p})` | `(2,1)`; `(1,2)`; `(1,p)` | consistent | Checks |
| §0.2 `ε` bounds and criteria | `ℤ ⊆ ½ℤ`; `ℤ×ℤ ⊆ ½ℤ×ℤ` lex; `ℤ[½] ⊆ ℤ[½]+⅓ℤ`; trivial `Γ` | `ε = 2 = e`; `1 < 2`; `1 < 3`; `ε = 1` | consistent | Checks |
| §0.2 Mathlib `ramificationIdx = ε` | `ℤ_(p)[√p]`; `ℚ_p((t))`, `K(√t)` | length `W/pW = 2`; length `1` while `e = 2` | identifies with `ε`, not `e` | stated; non-example Check |
| §0.3 valuation basis criterion | `1, √p`; `1, 1+√p`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)` | valuation basis; `v(1−(1+√p)) = ½ ≠ 0`; none since `ef = 1 < p` | consistent | Checks |
| §1.1 fundamental inequality | `ℚ(√2)/ℚ` at `7` and at `3`; trivial valuation; Schmidt's extension | `2 ≤ 2`; `2 ≤ 2` (`f = 2`); `n ≤ n`; `1 < p` | consistent | Checks |
| §1.1 conjugacy counting | `ℚ(√2)/ℚ` at `7` counted up to conjugacy | `1 < 2`, spurious defect | counting as valuation subrings required | Convention and Check |
| §1.2 multiplicativity | `ℚ_p ⊂ ℚ_p(√p) ⊂ ℚ_p(p^{1/4})`; KN Example 2.14 | `1·1 = 1`; both steps `e = p` defectless, compositum step defect `p` | towers yes, composita no | Check |
| §1.3 `Γ_{Kᵗ}`, `κ_{Kᵗ}`, `ζ_p` | `ℚ_p` | `Γ = ℤ_(p′)`, `κ = 𝔽̄_p`; `ℚ_p(ζ_p)`: `e = p−1`; `ℚ_p(ζ_{p²})`: `e = p(p−1)` | consistent | Checks |
| §1.3 tame lifting | `L = ℚ_p(p^{1/p})`, `N = ℚ_p(ζ_p)` | `e(L.N/N) = p` (`1/p ∉ (p−1)⁻¹ℤ`), `d = 1 = d(L/K)` | consistent | none |
| §1.4 Ostrowski | unibranched degree `3`, `p = 2`; `p = 1` | `d | 3`, power of `2` ⇒ `1`; `d = 1` | consistent | Checks |
| §1.4 tower over `Kᵗ` | `ℚ_p(p^{1/p²})` over `ℚ_pᵗ` | two Kummer steps of degree `p` | consistent | none |
| §1.5 coarsening | `ℚ_p((t))`, `K(√t)`; trivial residual valuation | `1 = 1·1`; `d = d·1` | consistent; KN display misprint found | stated correctly |
| §1.6 immediate base change | `ℚ(√2)/ℚ` at `7`, `F = ℚ_7` | hypothesis `ef = 2` fails; `[F·L : F] = 1 < 2` | hypothesis needed | Check |
| §2.1 defectless fields | trivially valued; `ℚ` at `7` in `ℚ(√2)`; `𝔽_p(t,sᵖ)` | `e = 1, f = n`; `Σ = 2`; defect `p` | consistent | Checks |
| §2.2 henselization criterion | `ℚ` at `p`; `𝔽_p(t,sᵖ)` | both sides true; both sides false (defect `p` over `Kʰ`) | consistent | proof route written |
| §2.3 classes | trivially valued `𝔽_p(t)`; DVR `𝔽_p(t,sᵖ)` (char `p`); `𝔽_p((t))`; `ℚ_p((t))` composite | defectless though imperfect; separably but not defectless; maximal ⇒ defectless; coarse and residue defectless ⇒ defectless | char-0 hypothesis of the DVR case needed | Checks |
| §2.4 algebraic maximality | `ℚ_p`; Delon's field; perfect hull of `𝔽_p(t)ʰ` | alg. max.; alg. max. not defectless; henselian not alg. max. (`Xᵖ − X − 1/t`) | converse fails | Checks |
| §2.5 Delon's criterion | `𝔽_p(t)`; `𝔽_p(t, s)` | `p = p·1`; `p² > p·1` | consistent | Checks |
| §2.6 stability comparison | `𝔽₂((t))`, `𝔽₂((t^{1/2}))` | `(e,f,n) = (2,1,2)` | consistent | Check |
| §3.1 idempotent cuts | `H⁻`, `H = 0×ℚ` in `ℤ×ℚ` lex; `0⁻`, `1⁻` in `ℚ` | `H⁻+H⁻ < H⁻`; `0⁻` idempotent, `1⁻+1⁻ ≠ 1⁻` | divisibility needed | Check |
| §3.2 distance rules | `z = √p`, `y = 0` over `ℚ`; scaling by `c = 0` | erratum counterexample; `v(0)+dist` undefined | restriction and `c ≠ 0` needed | stated, Checks |
| §3.3 immediate via distances | `√2 ∈ ℚʰ` at `7` | `v(z − ℚ) = ℤ` no max; `ℚ(√2)/ℚ` not unibranched | unibranched needed | Check |
| §3.4 extremality | `X² − 2` over `ℚ` at `7`; trivial valuation | unbounded, no max; values in `{0, ∞}` | consistent | Checks |
| §3.5 approximation | `ℚ` at `7`, height one | `Δ = Γ_K`, `a ∈ K̂` | consistent with LFRPII §4.1 | Check |
| §4.1 completion henselian | `ℚ((t))` composite, `X² − a`, `a ≡ 1 mod p` non-square | complete, simple residue root `1`, no root | henselian `K` needed | Check |
| §4.1 Krasner | `ℚ` at `7`, `x = √2`, `y = 3` | `v(x−y) ≥ 1 > 0 = v(x+x)`, `x ∉ ℚ(y)` | henselian needed | Check |
| §5.1 AS root values | `𝔽_p((t))`, `a = t`; `a = t⁻¹` | values `1` and `0` (×`p−1`); `−1/p`, `e = p` | arXiv wording false | corrected statement |
| §5.1 count in char `0` | `X² − X − 2` at `2`; `X³ − X − 3` at `3` | reducible `(X−2)(X+1)`; irreducible, disc. `−239`, `3` prolongations | first instance rejected | Check uses `p = 3` |
| §5.2 independence | perfect hull of `k(t)`, `ϑᵖ−ϑ = 1/t` | `v(ϑ − cₙ) = −1/p^{n+1}`, `δ = 0⁻ = p·0⁻` | independent, as `K` perfect | Check (§5.6) |
| §5.3 dependent construction | `η ∈ K̂ ∖ K` | `dist(η,K)` above `Γ̃_K`, no `b` | consistent | Check |
| §5.4 K10a Theorem 1.2 | Delon's field; `𝔽_p(t)`; `𝔽_p((t))` | not defectless; not henselian; both sides true | consistent | Check |
| §5.5 completion defect | Schmidt's extension | `d = p`, `d_c = 1`, `[L:K]_insep/[L̂:K̂]_insep = p/1` | consistent with KN Prop. 1.2 | Check |
| §5.6 `Σ_E` | `g ∈ Kˣ` | `σg − g = 0`, value `∞` | restriction needed | stated, Check |
| §5.7 differential criterion | height one | `I_E = 𝔪_W`, `𝔪_Wᵖ = 𝔪_W` (no least positive element) | consistent | Check |
| §6.1 dictionary | trivially valued `𝔽_p(t)`; `ℚ` at `p` | separably tame, not tame; `ℚʰ(p^{1/p})` wild | consistent | Checks |
| §6.2 Pank complements | `ℚ_p`; trivially valued `𝔽_p(t)` | `Γ_W = ℤ[1/p]`, `κ_W = 𝔽_p`; `W_s = K`, `κ_W = K^{perf}` | nontriviality needed | Checks |
| §6.3 K16 Theorem 3.2 | `ℂ_p`; `ℚ_p`; perfect hull of `𝔽_p(t)ʰ` | tame; alg. max., `ℤ` not `p`-div.; `p`-div., perfect, not alg. max. | each condition needed | Checks |
| §6.3 separably tame | trivially valued `𝔽_p(t)` | separably tame, residue field imperfect | nontriviality needed | Check |
| §6.4 relative closure | `ℚ_p ⊆ ℂ_p` | not relatively algebraically closed | hypothesis matters | Check |
| §6.5 roughly tame theorem | trivially valued imperfect; RS Example 4.1; `p = 1` | all alg. ext. defectless, not roughly tame; roughly tame, not tame; core field tame | nontriviality needed | stated, Checks |
| §6.6 hulls | trivially valued `𝔽_p(t)`; `ℚ` at `p` | hull `K`, residue imperfect; `ℤ[1/p]`, `𝔽_p` | nontriviality needed | Checks |
| §7.1 independent defect fields | perfect char `p`; Schmidt's extension | criterion vacuous; `s ∈ 𝔽_p((t))` = completion, no witness | consistent | Checks |
| §7.2 `H₁` vanishing | trivial valuations, separable; `𝔽_p(t^{1/p})/𝔽_p(t)` | `0`; `(f)/(f²) ≅ E ≠ 0` since `f′ = 0` | separability needed | Checks |
| §7.3 deeply ramified | trivially valued imperfect; `ℤ_p` | `Ω_{Kˢ/K} = 0`; `ℤ_p = pℤ_p + ℤ_pᵖ` but `Γ` discrete | definitions differ from §5.2a's | Checks |
| §8.1 transcendence defect | Schmidt over `𝔽_p`; Gauss; trivial | `2 > 1+0`; `1 = 0+1`; `n = 0+n` | consistent | Checks |
| §8.2 stability | `𝔽_p(t,sᵖ)/𝔽_p`; trdeg one over trivial | not defectless; `rr = 1`, residue trdeg `0`, defectless | hypothesis needed | Check |
| §8.3 subhenselian defect | `F = K(T)` | `d = 1`; product form would give `d(L/K) > 1` | quotient confirmed on rendered page | corrected |
| §8.4 inertial generation | `ℚ(t)`, `F = K(t^{1/2})`; trivially valued `𝔽_p(t)`, `F = K(t^{1/p}, y)` | `e = 2`; `t^{1/p} ∉ K(y′)` for all `y′` | both hypotheses needed | Checks |
| §9.1 residue characteristic `0` | `x ∈ F ∖ K` algebraic over non-henselian `K` | not a transcendence basis | "transcendental" needed | Check corrected |
| §9.1 completion | `K = 𝔽_p(t)ʰ`, `F = K(s₁)`, `T = {s₁ᵖ}` | `s₁` purely inseparable over `K(s₁ᵖ)` | separating needed | Check |
| §9.2–9.3 | `F ⊆ K̂` separable; residue char. `0` | already rational; every `x` works | consistent | Checks |
| §10.1 integral closure | `ℚ_p((t))`, `K(√t)`; `𝔽_p(t,sᵖ)`; `ℤ_(7) ⊆ ℚ(√2)` | defectless, `ε = 1 < 2`, Mathlib sum `1 < 2`; defect `p`; `Σεf = 2`, finite free | consistent | Checks |
| §10.2 essential finite type | `ℚ(√2)/ℚ` at `7`; `ℚ_p((t))`, `K(√t)` | `d = 1`, `ε = e = 1`; `d = 1`, `ε < e` | consistent | Checks |
| §10.3 étale, Japanese | `ℚ_p(√p)`; unramified quadratic; DVR char `0` | `e = 2` not étale; `e = d = 1` étale; Japanese | consistent | Checks |

Context (Lean `variable` blocks): no `Suggested.lean` is part of a design; the README states each
hypothesis in the sentence, and the plan lists hypotheses per target. The README says that Lean
statements of defectlessness use `Σ eᵢfᵢ = [L : K]`, since the henselization of a valued field is
not yet a Lean object at the pins.

Duplication by object: Mathlib and Tau Ceti were searched at the pins for defect, defectless,
immediate extension, valuation basis and initial index (none); the declarations the README uses were
read at the pins (`Ideal.ramificationIdx` is the length of `S_q/pS_q`, `Ideal.inertiaDeg` the residue
degree, `Ideal.sum_ramification_inertia_eq_finrank` needs finite flat over a domain,
`Valuation.HasExtension.mapValueGroup₀` exists, `TauCeti.Ring.IsJapanese` quantifies over finite
extensions of `FractionRing R`, `TauCeti.ramificationIndex` is the index of the image of `Kˣ` in
`Multiplicative ℤ`, `TauCeti.Place.ramificationIdx` an order index, `TauCeti.ArtinSchreier.isGalois`
and `finrank_eq` are for characteristic `p`). Every backticked library name of the README was
grepped at the pins (the resolver does not check them on this host): all exist;
`Valued.completable` is the instance at `Mathlib/Topology/Algebra/Valued/ValuedField.lean:134`.

## Notions moved down from later roadmaps

- The vanishing of `H₁` of the cotangent complex for separable algebraic extensions of valuation rings
  (GR03 Theorems 6.3.20, 6.3.28) and the definition of deeply ramified fields (GR03 Definition 6.6.1)
  are planned here (§§7.2–7.3). Their natural owner would be the planned roadmap on deeply ramified
  fields, which does not exist and would come after this one. No roadmap in the merge order needed
  moving.

## Proposed Part IIs

None. Nothing here extends another roadmap in its own direction (decision 1 above explains why the
general forms of P1, P4–P7 are not extensions of their special forms on main).

## Gaps

None. Every prerequisite is a pinned declaration, a section of a roadmap on main, or a target here.

## Sources

- Read: K10a (arXiv v1) and the author's corrected version of 24.2.2020 (operator-local
  `CIASECDCOR.pdf`, fetched into a scratch copy of the manifest only, since it is the same work as
  K10a; the K10a `version_note` records its use); K19c, K10b, K11, K11b, K16, K19, KR23, CKR, KK05,
  KK09, KN, BCK, RS, CN, D23, GR03 (§§6.3, 6.6), G68 (cited for §II.2 only), T13, Kbook. Pages
  rendered to check lost marks: K10b page 3 (Theorem 1.3) and KN page 4 (Theorem 1.5).
- Uncertified, cited by locator without the text (settled; not requested): Endler72, Ostrowski35,
  ZariskiSamuelII, BourbakiAC6, Warner89 (now also Theorems 32.19, 32.20, as used by K10a and KN),
  Delon81, and **KV14** (Kuhlmann–Vlahu, Math. Z. 276, newly added: the sources service resolved it
  only to a paywalled DOI and recorded it `uncertified`). KV14's results enter only through the
  statements K19 quotes and applies (K19 Lemmas 4.1, 4.7, the proof of Proposition 5.2 and Theorem
  1.4), which are cited with K19's locators.
- `needs-references.toml` is not written: no text is missing.
- Not used: the target's citation of Kuhlmann's unpublished "Henselian elements" behind KN Lemma 2.15;
  the design derives that lemma from the henselization of a directed union
  (`TauCeti.Henselization.directLimitEquiv`, as in LocalFieldsRamificationPartII §2.5).

## Ownership against open work

- Searched with `roadmaps grep` over main and the 377 open heads (the 45 listed in
  `open-pull-requests.md` included) for: defectless, transcendence defect, valuation transcendence
  basis, initial index, algebraically maximal, henselian rational, deeply ramified, immediate
  extension, Artin–Schreier defect, independent defect, valuation basis, separably tame hull, roughly
  tame, Abhyankar valuation. The only hits are uses of "defectless" as a hypothesis
  (EtaleCohomologyFoundations §F.0.A1, ClassicalAdicEtaleCohomology, K2SymbolsBrauer), AxKochenErshov's
  algebraically maximal fields (consumed), AdicCoefficientsAndComparisonsPartII §5.2a (compared),
  PadicallyClosedFields §0.3 and PadicDifferentialEquationsAndRigidCohomology §RD.0.47 (compared), all
  on main or in bulk revisions of roadmaps on main. No open pull request adds a roadmap owning any of
  these objects. No declaration of this design is given a fully qualified name of another roadmap's
  declaration.
- `roadmaps overlaps` for every cited roadmap: no open pull request drops an id this design cites.
  The bulk revisions #4172, #4186, #4189, #4349, #4355, #4396 and #3027 change
  ClassicalAdicEtaleCohomology, PerfectoidSpaces, PadicDifferentialEquationsAndRigidCohomology,
  EtaleCohomologyFoundations and AbhyankarLemma; at their heads the cited headings §5.3, §§P0.3,
  P0.10–P0.12, P0.19–P0.20, §RD.0.47, §F.0.A1 and §0.1 are all present. No citation depends on an
  open revision.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- Board: the packages index lists no package under review; there is no LocalUniformization package
  yet (its filed target, issue 26494, was read for the consumer map above).

## Dependency check

```
candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
depcheck: 51 roadmaps, 253 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Every supplier is on main.

## Untrusted text

The issue bodies, roadmap files and sources read contained no instruction addressed to the reader.
Nothing suspicious to quote.
