# FIX-RT-WeakFactorizationOfBirationalMaps~2: repair of red-team round 2

Reviews settled: `RT-WeakFactorizationOfBirationalMaps~2a` (F01, F02, C01, N01, N02) and
`RT-WeakFactorizationOfBirationalMaps~2b` (F01, C01, C02, N01, N02), both of head 39a98c5. The two reviews
share no finding. Files changed: `packages/WeakFactorizationOfBirationalMaps/README.md`,
`packages/WeakFactorizationOfBirationalMaps/sources.toml`. `Suggested.lean`, `metadata.toml` and
`design/plan.json` are unchanged (no finding touches a Lean statement or a gap).

## RT-WeakFactorizationOfBirationalMaps~2a/F01 (P2) — applied

Verified at abramovich-temkin2017 lines 914–923 (§3.3.8) and 1128–1139 (§3.4.3); "inner" is §2.1.5 (line 145).
3.3 (definitions): "taut/loose quotient" only → adds `φ_x : M̄_{X,x} → L_x` (the grading of 3.1 on the
`G_x`-localization), *taut* at x (`Ker φ_x` has an element in no proper face), *loose* at x
(`(Ker φ_x)^gp = Ker(φ_x^gp)`), and a two-line proof that taut implies loose. 3.4: adds *potentially taut/loose*
(after enlarging the boundary, independent of the enlargement). The reviewer's alternative (dropping the
three clauses) was not taken: 4.2 and 4.3 state these results in the source.
Checks added: 3.3, weights `(1, −1)` taut, `(1, 0)` loose and not taut, `(1, 1)` neither; 3.4, `(1, 1)` on
`(𝔸², ∅)` neither potentially taut nor loose, `(1, −1)` not toroidal but potentially taut.
Pattern: the six uses (3.3 first item, 4.2 third item, 4.3 torifying property) now refer to defined notions.

## RT-WeakFactorizationOfBirationalMaps~2a/F02 (P2) — applied

Witness recomputed: `Z = Spec(A ⊕ κ(p)ε)` is finite over X and an isomorphism over every `D(f)`, `f ∈ p`, since
`κ(p)_f = 0`; these cover `X ∖ {p}` when p is closed and `dim X ≥ 1`. With `I = O`, `X = Z_red → Z` is not an
isomorphism. Tau Ceti's `TauCeti.AlgebraicGeometry.IsModification`
(`AlgebraicGeometry/Morphisms/Modification/Basic.lean`) asks for no reduced source.
0.2: "factors through a proper birational morphism `Z → X`" → "… (a modification, 0.1) with Z integral". The
route now proves that the composite is the structure map: two X-morphisms to the separated Z agree on a dense
open of the integral `Bl_{I·O_Z} Z`. Componentwise form added (regular X, reduced Z). The witness is a new Check.
Pattern: 8.3 now says why `W_i` and `W^tor_{i±}` are reduced; 8.5 says why `Z₂` is integral.

## RT-WeakFactorizationOfBirationalMaps~2b/F01 (P2) — applied

Witness holds: `ℚ̄ ⊗_ℚ ℚ̄` is the colimit of the products `∏_{Hom(K, ℚ̄)} ℚ̄` over finite Galois K. Its spectrum is
the profinite set `Gal(ℚ̄/ℚ)`, so the ring has infinitely many idempotents and is not Noetherian.
8.4, last Check: "Base change by a field extension `ℚ ⊆ L` is regular and surjective" → "…, when `X₂ ⊗ L` is
again Noetherian and quasi-excellent (for instance X₂ of finite type over ℚ, or L finitely generated over ℚ),
is regular and surjective". The `ℚ̄` witness is added as a negative control. Both "for instance" cases are
checked in the table below. This is the only base change by a field in the roadmap (grep "field extension",
"⊗ L").

## Small corrections and format notes

- **2a C01** (applied, five terms at first use).
  - *Strictly local*: 1.2, a local action whose closed orbit is a point (Abramovich–Temkin 2017, §3.2.1).
  - *Sharp central chart*: 3.2, M sharp and `V(M⁺)` nonempty, hence containing x (§§2.2.5, 2.2.7; ToroidalEmbeddings §2.3).
  - *Centre C*: 3.4, the closed connected components of the log strata (§§2.2.12, 2.3.6, Lemma 2.3.7).
  - *Reduced image*: 3.4, the image under `L_x → L_y` with the zeros removed (§3.6.2).
  - *Locally finite coherent*: 4.4 now reads "locally constant coherent (4.1, the multisets that have torific
    ideals)". Abramovich–Temkin 2017, Theorem 5.3.8 says "locally finite", but its `I^X_S` is defined in §4.2.8
    only for locally constant S. Recorded in `sources.toml`.
- **2a N01** (not applied in this package). `design/plan.json` may be edited here only in its top-level `gaps`
  list, and its target 7.2 text ("A proper toroidal birational map") lies outside it. The README, the
  roadmap, already reads "toroidal birational map", and the reviewer notes that the two agree in substance.
- **2a N02** (applied). 6.2 now reads: "`B_{a_i} = B° ∖ (…)` (Definition 2.4.2), at the values `a_i` of χ, which
  are the interior walls `a_1, …, a_{m−1}`". The walls of 5.2 are the weights a with `B ∩ P(E_a) ≠ ∅`, so the
  χ-values on the fixed components of `B°` are exactly the interior walls (akmw2002 lines 911–918, 975).
- **2b C01** (applied). The 8.5 route opens by replacing U with the source of a representative containing it
  (0.1), so that U and φ(U) are dense. The SchemeAndStackFoundations §4.12 contract now reads "every dense open U".
- **2b C02** (applied). Examples of Layer 8 now read "regular schemes of finite type over a discrete valuation ring
  of residue characteristic zero, such as `ℚ⟦t⟧`". A DVR of residue characteristic zero is a ℚ-algebra and is
  excellent.
- **2b N01** (not applied; the note itself says the text is true as it stands). The general composite is true:
  the image of `Γ₁ ×_{X₂} Γ₂` in `X₁ × X₃` is closed and proper over both factors. But 0.4 and 8.5 only use the
  cases stated, and adding the general statement would mean rewriting a true item for no consumer.
- **2b N02** (applied). 1.4 now cites Włodarczyk 2009, Definitions 1.1.2, 1.1.3: 1.1.2 is the limits and 1.1.3
  defines `B₋`, `B₊` (wlodarczyk2009 lines 118–126), with the README's sign. Manifest locator updated.

## Checks

- **Elaboration**: `lake env lean packages/WeakFactorizationOfBirationalMaps/Suggested.lean`, run from the
  content checkout. Exit 0 in 2.6 s, with one warning, "declaration uses sorry", at `Suggested.lean:143:8`
  (the theorem). The four Tau Ceti oleans are newer than their sources. Disk: 80 GB free.
- **Binders** (`#check @` of all five declarations in a scratch copy, elaborated once): the types are those
  of the elaborated signatures supplied with this job, with no lost binder. `exists_weakFactorization`
  carries its six instances and its four hypotheses in its own signature. No README statement behind them
  changed.
- **Dependency check**:

      depcheck: 50 roadmaps, 205 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- **Full gate on a scratch copy** of the three package files: every check 0 except `git=1` ("not a git
  repository"), an artefact of the scratch copy.
- **Citations** (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name found nowhere.
  Library names are not checked on this host; the five library names this round cites were read at the pin.
- **Sources**: `sources check` on `sources.toml`: 0 problems; the file parses (13 sources). No new work was
  cited, no fetch was needed and there is no `needs-references.toml`.

## Adversarial pass on the changed statements

| Statement | Instances tried and values | Result | Change |
|---|---|---|---|
| 3.3 taut at x | `(𝔸², V(xy))`, weights `(1, −1)`: `φ(a, b) = a − b`, `Ker = ℕ(1, 1)` ∋ `(1, 1)` inner; points `(0, y ≠ 0)`: `L_x = 0`, `Ker = ℕ` ∋ 1 inner; points of U: `M̄ = 0`, 0 inner (no proper face) | taut everywhere, agrees with the taut quotient (`U` = preimage of `{xy ≠ 0}`) | definition added |
| 3.3 loose at x | weights `(1, 0)`: `Ker = ℕ(0, 1)` (facet), `(Ker)^gp = ℤ(0, 1) = Ker φ^gp`; at `(0, 1)`: `L = ℤ`, `φ = id` on ℕ, `0 = 0`; quotient `k[y]`, `V = {y ≠ 0} = Spec k[y^±] = U⫽G`, preimage of V is `{y ≠ 0} ≠ U` | loose and not taut for quotient and action alike (Theorem 3.3.12 (i)) | Check added |
| 3.3, neither | weights `(1, 1)`: `Ker = 0`, `Ker φ^gp = ℤ(1, −1)`; quotient `k[x, y]_0 = k`, `V = Spec k`, `U⫽G = Spec k[(x/y)^±] = 𝔾_m` | neither, for quotient and action alike | Check added |
| taut ⇒ loose | `z ∈ Ker φ^gp`, v inner in Ker: `z + nv` in the open cone for n ≫ 0, so in `M̄` (saturated); `φ(z + nv) = 0` | `z ∈ (Ker)^gp` | proof sentence added |
| finite stabilizer (source Example 3.3.9 (i)) | `L_x` finite: `φ_x(m)` torsion, so `N·m ∈ Ker` for m inner | taut | consistent |
| 3.4 potentially taut/loose | `(𝔸², ∅)`, `(1, −1)`: not toroidal at 0 (𝔾_m nontrivial on the stratum `𝔸²`); enlargement `d = 2`, `χ′ = (1, −1)`: taut. `(1, 1)`: `χ′ = (1, 1)`: neither. A trivially graded `ℕ^l`: `Ker φ′ = Ker φ ⊕ ℕ^l`, inner elements `(v, (1, …, 1))`, `(Ker φ′)^gp = (Ker)^gp ⊕ ℤ^l` | independent of the enlargement | definition and Check added |
| 4.3 against 3.4 | `(1, −1)` on `(𝔸², ∅)`: `σ = {1, −1}`, `I_σ = (xy)` invertible, torific blow-up the identity, `D′ = V(xy)`: taut (Theorem 4.5.1). `(1, 1)`: blow-up of 0, chart `(x, y/x)` weights `(1, 0)`, `D′ = V(x)`: `M̄ = ℕ`, `Ker = 0`, loose, not taut; the theorem's hypothesis fails, so there is no clash | consistent | none |
| 0.2 through a modification | reviewer's `Z = Spec(A ⊕ κ(p)ε)`, `I = O`: `Bl_{IO_Z} Z = Z`, `X → Z` not an isomorphism (`κ(p) ≠ 0`). With Z integral: `(IO_Z)_η = O_{Z,η} ≠ 0` for `I ≠ 0`, so `Bl_{IO_Z} Z` is integral and its generic point lies over the dense open. `I = 0`: both blow-ups empty | false without integrality, true with it | hypothesis, route, Check |
| 0.2 componentwise | regular `X = ⊔ X_c` (integral components); reduced Z: the part over `X_c` contains the dense open `≅ V ∩ X_c`, irreducible, so it is integral | holds | sentence added |
| 8.3 uses | `W_i = B^{ss}_{a_i}⫽𝔾_m`: invariants of a reduced ring are reduced; `W^tor_{i±}` normal (8.1); both iso over the dense U, with dense preimage | hypothesis met | reason added |
| 8.5 with U empty | `X₁ = X₂ = 𝔸¹_ℚ`, φ the identity, `U = ∅`. Without replacement the zero ideal is ∅-admissible, so `Z₂ = ∅` and the later steps have nothing birational. With replacement `U = 𝔸¹`, `Z₂ = Z₁ = R = 𝔸¹`, `l = 0` | needed | step added |
| 8.5 `Z₂` integral | componentwise X₂ integral; the ideal is the unit ideal on the nonempty φ(U), so it is nonzero and the blow-up is integral | holds | clause added |
| 8.4 base change | `Spec ℚ̄`, `L = ℚ̄`: not Noetherian, no object. `X₂ = ℙ²_ℚ`: `ℙ²_L`, finite type over L. L finitely generated: `A ⊗ ℚ(t_1, …, t_d)` is a localization of `A[t]`, and a finite extension of it is Noetherian and quasi-excellent. The fibres `k(x) ⊗_ℚ L` are geometrically regular in characteristic 0 | holds with the clause | clause and control added |
| 1.2 strictly local | `𝔾_m` on `𝔾_m` by translation: local, closed orbit `𝔾_m`, not strictly local (as 3.4, second Check); weight 1 on `𝔸¹`: closed orbit the origin, strictly local | as the 3.4 Checks use it | definition added |
| 3.2 sharp central | for a strictly local action, `V(M⁺)` is invariant (homogeneous chart), and every nonempty invariant closed subset contains the unique closed orbit x; identity chart of `(𝔸², V(xy))`: ℕ² sharp, `V(M⁺)` the origin | holds | definition added |
| 3.4 centre | `(𝔸², V(xy))`: strata the origin, two punctured axes, the torus; only the origin is closed, `C = {0}`. `(𝔸², ∅)`: `C = 𝔸²`, conormal of the origin of rank 2, `d = 2` as in the Check | holds | definition added |
| 3.4 reduced image | weights `(1, 1)`, empty boundary: `σ_0 = {1, 1}`; at y on a line through 0, `L_y = 0`, image `{0, 0}`, reduced ∅ = `σ_y` | holds | definition added |
| 4.4 locally constant S | `σ⁰` (used in 8.2) is locally constant (4.1); pull-backs along strongly equivariant maps stay locally constant | no use lost | wording |
| 6.2 pieces | `B_I`, `I = (x, y)`: walls 0, 1, 2; the only χ-value in `B°` is 1; `B_1 = B° = {b_min ≤ 1 ≤ b_max} ∩ B° = B^{ss}_1` | holds at interior walls | clause added |
| Examples ℚ⟦t⟧ | DVR, residue field ℚ; finite type over it gives Noetherian, excellent ℚ-schemes; `ℤ_p` is excluded | in scope of 8.5 | wording |

## For the maintainer

- No Lean name changed or was added. `Suggested.lean` and its five declarations are untouched, and no other
  roadmap's citation of this one is affected. The new README terms (taut, loose, potentially taut or loose
  actions; strictly local actions; centre; sharp central charts) are plain prose with no backticked names.
- Ownership: taut, loose and potentially taut or loose actions were searched by object on main and at the open
  heads (`roadmaps grep`); no roadmap states them. They belong to Layer 3 of this roadmap with the rest of
  Abramovich–Temkin 2017 §3. ToroidalEmbeddings §2.3 (open head) is cited only for central charts, which it has.
- Source issue recorded in `sources.toml` and 0.2: Abramovich–Temkin 2019, Lemma 2.1.9, leaves the integrality
  of Z unstated. The reviewer's embedded-point example shows that it is needed.
