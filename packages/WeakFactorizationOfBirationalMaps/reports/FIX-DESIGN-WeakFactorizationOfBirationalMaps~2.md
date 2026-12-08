# FIX-DESIGN-WeakFactorizationOfBirationalMaps~2

Repair of the design (`packages/WeakFactorizationOfBirationalMaps/design/README.md`, `design/plan.json`,
`sources.toml`) after the review REV-DESIGN-WeakFactorizationOfBirationalMaps. All five findings were
verified and repaired; all six small corrections and five format notes were applied (none disputed).

## F01 (P2) — applied differently

Changed: the 4.3 Check now takes `B_Z ⊆ B`, the complement of the strict transform of `Z × 𝔸¹`, a line
bundle over `Bl_Z X`: `σ = {1}`, torific ideal of the zero section, torific blowing up the identity. A
negative control shows B itself is not relatively affine. The 4.4 Check now gives `I_{σ⁰} = 0` on `B_Z`, so
an empty blow-up.

Why "differently": the review's two-word change for the 4.4 Check ("blow-up of the zero section, the
identity") is false. 4.4's torifying blowing up uses the balanced `σ⁰` (abramovich-temkin2017 §5.4.1, line
2080–2082), and on `B_Z` `σ⁰ = {1, −1}` with `A_{−1} = 0` (the weight-one fibre coordinate has no inverse),
so `I_{σ⁰} = I_1·I_{−1} = 0` and the blow-up is empty. That is exactly why Theorem 5.4.2 (iv) needs a full
action (line 2099), and `B_Z` has no dense strongly equivariant free open (every nonempty strongly
equivariant open meets the zero section). The Check now records this as the instance showing the
hypothesis is needed. The 4.3 Check is about the torification of Lemma 4.7.4, which is that of
Theorem 4.6.5 (lines 1801–1804, unbalanced `I_σ`), and there the review's repair holds.

Evidence for the finding: abramovich-temkin2017 lines 1846–1866 (Lemma 4.7.4 and proof: only the charts
`B_i`, `i ≤ m`, with last coordinate printed as x instead of `x/t_i`). Computation for `X = 𝔸¹`, `Z = 0`:
`B = Bl₀𝔸²`, `E ≅ ℙ¹` with `t·[x : s] = [x : ts]`. Any invariant `f : B → W` with W affine restricts on
`E ∖ {[0:1]} = Spec k[v]` (v of weight 1) to a map through `k[v]₀ = k`, so f is constant on E and E would lie
in the affine `f⁻¹(W)`: not relatively affine. Chart `k[s, x/s]` has weights `(1, −1)`; chart `k[x, s/x]`
is `B_Z`, with `I_1 = (s/x)`.

## F02 (P2) — applied

Changed: "in particular `Ỹ_± = Bl_{Ĩ_±}(Ỹ)`" → "in particular, for `S = σ⁰` … `Ỹ_± = Bl_{Ĩ_±}(X̃_±)` with
`X̃_± = X_±⫽𝔾_m`, `Ỹ_± = Y_±⫽𝔾_m` and `Ĩ_± = Ĩ_X·O_{X̃_±}`", the symbols defined in the sentence. Added a
4.4 Check with the review's instance: weights `(1, 1, −1)` on `(𝔸³, V(xyz))` give `Bl₀𝔸²` on the
corrected side, `𝔸²` on the misprinted one.

Evidence: abramovich-temkin2017 line 2177 (Lemma 5.5.5 prints base `Ỹ`) against line 2187
(Proposition 5.5.6 (iii): `Ỹ_± = Bl_{Ĩ_±}(X̃_±)`). I used `Ĩ_X` (the ideal of the quotient torifying blowing
up, README 4.4) rather than the review's `Ĩ`, because in the README `Ĩ` names `π_*(I_{σ⁰}) ∩ O`, whose
normalized power is the blown-up ideal. 8.1 relies on this clause and already reads it correctly
(`W^tor_{i±} = Bl_{J_{i±}} W_{i±}`), so 8.1 needed no change.

## F03 (P2) — applied

Changed: in the Summary's second headline, "`X₁ → X₂` is the blow-up of a coherent ideal with X₁ regular"
→ "`X₁ → X₂` is the birational blow-up of a coherent ideal with X₁ regular and the inverse image of D₂ in X₁
a normal crossings divisor". This is now 0.4's blowing up with boundary, the hypothesis of 8.4.

Evidence: abramovich-temkin2019 lines 42–45 (the boundary `(D₁, D₂)` with both normal crossings) and
line 78 (Theorem 1.2.1: "birational blowing up"). The counterexample holds. For `X₂ = 𝔸³`, `D₂ = V(xz)` and
`I = (x − y², z)`, with `u = x − y²` and chart `z = us`, the inverse image of D₂ is `V((u + y²)·u·s)`.
`u + y²` and u agree modulo `m²`, so they are not part of a regular system of parameters. If l ≥ 1, the first
step makes `D₁` normal crossings (0.3) or puts a centre in `X₁`, which needs `D₁` normal crossings.
`I = 0` gives `X₁ = ∅`. Pattern search: 0.4, 8.4 and its Checks already carry both hypotheses.

## F04 (P2) — applied

Changed: 2.3 (i) "acts trivially on `H¹` of the cotangent complex, Mathlib `Algebra.H1Cotangent` … tensored
with `k(x′)`" → "acts trivially on `H₁(L_{X′/X} ⊗^L k(x′))`", which receives `H1Cotangent ⊗ k(x′)` with
cokernel `Tor₁(Ω_{X′/X}, k(x′))`. Added a Check (`k → k[x]/(x²)`: lines `x·e` of weight 3 and `e` of weight 2,
zero map, `μ₃`). Also updated the Mathlib contract line and plan 2.3.

Evidence: abramovich-temkin2018 line 1638 (Theorem 5.6.4 (i): `H1(L_{X′/X} ⊗^L k(x′))`). Cokernel: the
spectral sequence `Tor_p(H_q(L), k) ⇒ H_{p+q}(L ⊗^L k)` gives the exact sequence
`Tor₂(H₀, k) → H₁(L) ⊗ k → H₁(L ⊗^L k) → Tor₁(H₀, k) → 0`. On the example, `Ω_{A/k} = k·dx` and
`Tor₁^A(k, k) = k`, consistent with the zero map. In characteristic 2 the map is an isomorphism and
`Tor₁ = 0`, also consistent. Pattern search: "H¹" occurred nowhere else; 2.2's `Ω_{X′/X} ⊗ k(x′)` is
`H₀(L ⊗^L k)` and is right.

## F05 (P2) — applied

Changed: in 0.2, "A *U-admissible blow-up* is the blow-up along a coherent ideal …" → "U-admissible
blow-ups are those of SchemeAndStackFoundations §4.12 (…)", with *Needs:* §4.12 added. The isomorphism
sentence is kept. "U-admissible blow-ups" was removed from the owned list in the Scope, and the Scope and
the §4.12 contract now name it. Layer 0 Dependencies and plan 0.2 prerequisites gained §4.12.

Evidence: SchemeAndStackFoundations on main, §4.12 (`flattening_by_blowup`, `modification_domination`, citing
Stacks 080K), uses `U`-admissible blow-ups, and its ownership paragraph assigns "admissible blow-ups" to
StableReduction Layers 0–4. StableReduction's README never uses the word "admissible", so §4.12 is the
citable place. §4.12 reads the same at the head of SchemeAndStackFoundations' open revision. The statements
of 0.2 and 8.5 are unchanged.

## Small corrections and format notes

All applied as asked; none disputed.

- **C01**: in the 0.2 fourth-item route, `O_Y(1)` is replaced by its least power for which `⊕_k f_*O_Y(kn)` is
  generated in degree one. Surjectivity of `Sym A_n → A_{kn}` is preserved and reflected by flat surjective
  base change, so the choice commutes with g (abramovich-temkin2019 lines 283–286).
- **C02**: the 5.1 Check now uses the review's instance (two points, weights 0 and 2, `a = 1`).
- **C03**: the 1.3 Check now says two orbit types.
- **C04**: the 3.3 Check now says "x of odd degree".
- **C05**: "Definitions 3.1.1 and 3.1.4" (akmw2002 lines 1144, 1179–1188). The comparison now says what
  AKMW's ideal is: a product over a finite set C, so the README's `I_C`. `sources.toml` locator and
  `cited_for` updated.
- **C06**: the plan's gap `needs` now uses the README's normal-crossings wording (abramovich-temkin2019
  lines 388–391).
- **N01**: the broken bullet in 0.2 was reflowed.
- **N02**: "(ii)" in 3.3 and "(iv) of Theorem 4.6.3" in 4.3 are now named in words. The remaining "(i)–(v)"
  references in 2.3 and 4.4 are the README's own labels.
- **N03**: 8.1 (twice) and the Layer 8 preamble now speak of semistable loci at the interior walls and
  quotients at walls and chambers; plan 8.1 matches. The section titles are kept.
- **N04**: "all four constructions" → "the G-normalization and the degree-zero normalization". The source's
  four are these two plus the two reductions (abramovich-temkin2017 lines 1483–1490). "Conversely" → "Also".
- **N05**: the plan's CrystallineCohomology sections are now CR.5:log-algebra.1–4. 3.1's prerequisites gain
  .2. The README contract names .3, log smoothness, which reaches 3.3 and 3.5 through toroidal morphisms.

## Questions for the author

- **0.1, composites: over which base is the product taken?** The product `X₁ × X₂` is the absolute one over
  `Spec ℤ`, as in akmw2002 Definition 1.5.3 and abramovich-temkin2019 §1.6 (line 184).
  - The image of `Γ₁ ×_{X₂} Γ₂` in `X₁ × X₃` is closed and universally closed over both ends. Its finite
    type over `X₁` is clear in two cases:
    - when the three schemes are affine (affine and proper means finite, and Artin–Tate applies);
    - when the first map is a morphism (the graph closure then lies in the closed `X₁ ×_{X₂} Γ₂`).
  - I did not settle the general case, and 0.1 is unchanged.
  - Nothing in Layers 0–8 needs more than this: the chains of 0.4 compose as partial isomorphisms, and
    "isomorphism on U" is defined for partial isomorphisms.
  - A later round may want to restrict the composite sentence of 0.1 to those cases.
- **0.3, comparison with ResolutionOfSingularitiesCharacteristicZero.** Yes: the comparison is with the
  centre condition of §1.5, for SNC boundaries of §1.3. §1.3's simultaneous SNC of a submanifold excludes a
  submanifold inside a component it uses, and 0.3 does not exclude this. The 0.3 item now says so.

## Checks

- Dependency check (the brief's command, final README):

      candidate: WeakFactorizationOfBirationalMaps is not in the merge order yet; checked as if placed after ToricWeakFactorization (the intake inserts it when its design is accepted)
      depcheck: 47 roadmaps, 184 edges, 0 problem(s)

  No UPWARD or CYCLE line. Its counts differ from the review's 46/174, which came from the review's index.
  The only new supplier citation is SchemeAndStackFoundations §4.12 in 0.2, a roadmap on main that was
  already a supplier.
- Plan validation (the worker's `design.validate_plan`): no errors. Summary line: 9 layers, 35 targets,
  71 tests (two new: 2.3 `derived_H1_not_naive`, 4.4 `quotient_base`), 3 gaps (3 for suppliers).
- Full gate on a scratch copy (README plus a placeholder `Suggested.lean` and `metadata.toml`): every
  check 0 except `depcheck=1` ("NOT IN ORDER", expected at the design stage) and `git=1` (the scratch copy
  is not a repository).
- Citation resolver: one lead, "ToroidalEmbeddings §§2.2". ToroidalEmbeddings is a design package on the
  board and has the section, as in the previous round; the resolver does not see board packages. No Lean
  name was found missing.
- `sources.toml` parses (13 sources). akmw2002 gained Definition 3.1.4. abramovich-temkin2017's `cited_for`
  records how Lemmas 4.7.4 and 5.5.5 are read.
- Suggested.lean: none at the design stage, so the mechanical `#check` comparison was not applicable and
  no Lean was elaborated.
- Ownership: U-admissible blow-ups were checked against main and the open SchemeAndStackFoundations
  revision (F05). The new Checks introduce no object another roadmap owns.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary headline 2 | `I = (x − y², z)`, `D₂ = V(xz)` in `𝔸³`; `I = 0`; `I = (x, y)`, `D₂ = V(xy)` in `𝔸²` | `V((u + y²)us)`, `u + y² ≡ u mod m²`: not normal crossings, excluded; `X₁ = ∅`, excluded; `E` plus two strict transforms, normal crossings, admitted | holds | hypotheses added |
| 0.2 U-admissible (cited) | `𝔸¹`, `U = 𝔸¹ ∖ 0`, `I = (x)`; `U = X` | Cartier, so the blow-up is the identity; only the unit ideal is admissible | holds | — |
| 0.2 item 4 route, least power | `Y = Bl₀𝔸²` with `O(1) = O(−E)`, then `O(−2E)` | `⊕ m^k`, n = 1, `I_f = m`; with `O(−2E)`, `I_f = m²` and `Bl_{m²} = Bl_m`; the ideal depends on the embedding, as stated | holds | clause added |
| 0.3 comparison with §§1.3, 1.5 | `V(x, y) ⊆ V(x)` in `𝔸³`; `V(y − x²)` against `V(y)` | §1.5 admits the line and §1.3's submanifold condition excludes it; the parabola fails both | holds | wording |
| 1.3 Check | weights (1, 1) on `𝔸²` | quotient `Spec k`; orbits are `{0}` (stabilizer 𝔾_m) and the punctured lines (trivial): 2 types | holds | count fixed |
| 2.3 (i) module | `k → k[x]/(x²)`, char ≠ 2; char 2; `k → k[x]` | `H₁(L)⊗k = k·xe` (weight 3), `H₁(L⊗^L k) = k·e` (weight 2), map 0, cokernel `Tor₁(k dx, k) = k`; char 2: iso, `Tor₁ = 0`; smooth: both 0 | holds | object fixed, Check added |
| 3.3 Check, μ₂ in char 2 | x odd, boundary `V(x)` | invariants `k[x²]`; log map `ℕ → ℕ`, `1 ↦ 2`, cokernel `ℤ/2` of order 2 = char: not log smooth | holds | wording |
| 4.1 Check vs AKMW | weights (1, 1, −1), `C = {1, −1}` | AKMW `I_C = (x, y)(z)`; README `I_{σ⁰} = (x, y)²(z)²`: different multisets, and the Check claims only `I_C` | holds | locator |
| 4.2 normalizations commute with localization | trivial grading on `k[x, y]/(y² − x³)` | G-normalization = degree-0 normalization = normalization `k[t]`; localization commutes | holds | wording |
| 4.3 Check, `B_Z` | `X = 𝔸¹`, `Z = 0`; `Z = ∅`; `Z = X` | `B_Z = Spec k[x, s/x]`, quotient `k[x]`, `σ = {1}`, `I_1 = (s/x)`, identity; `Z = ∅`: `B_Z = X × 𝔸¹`, `I_1 = (s)`; `Z = X`: `B_Z = ∅ = Bl_X X` | holds | Check rewritten |
| 4.3 negative control, whole B | `Bl₀𝔸²` | `E ≅ ℙ¹`, `t·[x:s] = [x:ts]`; invariant maps are constant on E, so not relatively affine; chart `k[s, x/s]` has weights `(1, −1)` | holds | added |
| 4.4 Check, `B_Z` | `B_Z` over `Bl_Z X` | `A_{−1} = 0`, `σ⁰ = {1, −1}`, `I_{σ⁰} = 0`, `Bl_0 = ∅`; strongly equivariant opens meet the zero section | holds | Check rewritten |
| 4.4 last clause | weights (1, 1, −1) on `(𝔸³, V(xyz))` | `σ⁰ = ∅`, `Ĩ_X = O`; `Ỹ₊ = X₊⫽𝔾_m = Bl₀𝔸² = Bl_O(X̃₊)`; the misprint gives `𝔸²` | corrected form holds | clause fixed, Check added |
| 5.1 Check | two points, weights 0 and 2, `a = 1` | `P(E)` = two points = `P(E₀) ∪ P(E₂)` = unstable locus; semistable locus ∅ with `0 ≤ 1 ≤ 2` | holds | Check replaced |
| 8.1 wording | `I = O` (walls 0, 2); over U | m = 1, so no interior wall and the clause is vacuous; over U, `B^{ss}_a = 𝔾_{m,U}` for `0 < a < 2`, free | holds | wording |

## For the maintainer

- No name that another roadmap cites changed. No section, layer or target id changed. The README gained
  four Checks (2.3, 4.3 negative control, two in 4.4 replacing one) and the plan two tests.
- Per the review's source issues, `sources.toml` records the readings of abramovich-temkin2017 Lemmas 4.7.4
  and 5.5.5. The README cites Lemma 4.7.4 "whose proof covers exactly this open".
- One question is left open for a later round or a human: the finite-type point of composites in 0.1
  (above).
