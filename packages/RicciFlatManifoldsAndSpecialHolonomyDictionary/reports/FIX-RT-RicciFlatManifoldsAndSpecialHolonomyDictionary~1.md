# FIX-RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~1

Repair of red-team round 1: passes a and b. There are three findings: one is reported by both passes, and the other is the "central extension" in the SpinGeometry unit. I applied the small corrections of both passes and settled their format notes as described below.

## RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~1a/F01, RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~1b/F01 (P2) — applied

§4.2 defined a hyperkähler K3 surface only by `ω_I² = ω_J² = ω_K²` and vanishing mixed wedges. The definition now adds the clause "`ω_J + iω_K` is of type (2, 0) for the I with `ω_I = g_Σ(I·, ·)`". Equivalently, the triple is a hyperkähler triple of HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 for the orientation of `ω_I²`, which is the normalisation of K3Surfaces §2.1 (`IJ = K`). I added a bullet proving that the two forms agree, and a negative-control Check using `(ω_I, ω_J, −ω_K)`.

Verification. On ℝ⁴, `dz₁ ∧ dz₂ = (dx⁰² − dx¹³) + i(dx⁰³ + dx¹²) = ω_J + iω_K` for `z₁ = x⁰ + ix¹`, `z₂ = x² + ix³`. These are the holomorphic coordinates of I, since `ω_I(∂₀, ∂₁) = 1` gives `I∂₀ = ∂₁`. For the flipped triple, `ω_J − iω_K` is of type (0, 2), so `Ω_∞` has type (1, 2).

I computed B with a short exterior-algebra calculation:
- for `e¹²³ + e¹ω_I + e²ω_J − e³ω_K` (= φ₀, checked term by term), B = Id;
- for `e¹²³ + e¹ω_I + e²ω_J + e³ω_K`, which is the cylinder form of the flipped triple under `(e¹, e², e³) = (dθ, du, −dt)`, B = diag(1, 1, 1, −1, −1, −1, −1) with all off-diagonal values 0. That is signature (3, 4).

The equivalence bullet uses `IJ = ±K` (§0.2 there). With `IJ = K` we have `JI = −K` and `KI = J`, so `σ(Iu, v) = −ω_K + iω_J = iσ`. With `IJ = −K` we get `−iσ`.

Same pattern elsewhere:
- **§8.3.** `A_ϑ` has determinant 1, and `diag(1, −1, −1)` in its third bullet also has determinant 1. Both keep the clause.
- **§4.2, fourth bullet.** The phase rotation keeps the clause (it multiplies σ by `e^(iθ)`).
- **§8.4 and the Summary's third statement.** They use "hyperkähler K3 surfaces (§4.2)" and are now true as stated.
- **§7.1, second Check.** It lists only the wedge relations, but it claims only hypersymplecticity, which needs no orientation. It is the filed Check, so I kept it.

## RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~1a/F02 (P2) — applied

In `additions/spin-diffeomorphism.md`, the bullet "The group and its central extension" becomes "The group and its extension". The text now says: the spin diffeomorphisms form an extension by `H⁰(M; ℤ/2)`, in which conjugation by a spin diffeomorphism over f acts on the kernel by `ε ↦ ε ∘ f⁻¹`; on a connected M there are two lifts and the extension is central. I added a Check: the swap of `S¹ ⊔ S¹` sends `(−1, +1)` to `(+1, −1)`.

Verification. With the group law `(f, λ_f)(g, λ_g) = (fg, g*λ_f ∘ λ_g)`, we get `(f, λ)(id, ε) = (id, ε ∘ f⁻¹)(f, λ)`, because λ is Spin-equivariant and ε is central in Spin. The README's contract row for SpinGeometry §4.5 never claimed centrality, and nothing in this roadmap uses it.

## RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~1b/N01 (format note) — disputed

The note asks §§5.3, 6.1, 6.2, 9.3 and 9.7 to cite the added units by id (SpinGeometry §4.5, RiemannianGeometry §1.4, ComplexKahlerGeometry §1.5, ComplexComparisonPartII §C-1.6). I ran the section check on a scratch copy with exactly that change. It reports 6 blocking lines, for example:
- `UNRESOLVED: …:745: SpinGeometry §4.5: not in the README`
- `UNRESOLVED: …:797: RiemannianGeometry §1.4: in a heading or label, in a form the reader does not take as its definition`
- the same kind of line for ComplexKahlerGeometry §1.5 and ComplexComparisonPartII §C-1.6.

The check reads the suppliers as they are on main, without the package's units. The `*Needs:*` lines therefore keep the layer form, which resolves. The prose and `## Exact supplier contracts` cite the ids. When the units reach their suppliers, the Needs lines can take the ids.

## Small corrections and the other notes

- **1a/C01 (applied).** §9.1's Needs line and its Dependencies sentence now add ComplexKahlerGeometry §5.5 (integration with complex coefficients, for `∫(σσ̄)ⁿ > 0`) and CharacteristicClasses §3.2 (Chern classes, for `c₁(X) = −c₁(K_X) = 0`). The supplier contract rows add 9.1. No cycle (both suppliers are on main).
- **1a/C02 (applied, first option).** Both rows come from the filed text: "RepresentationTheory/SpinRepresentations (Spin(7) and its spin representation)" and "ComplexCurveModuli Layer 2 (analytic families)". So I kept them and said what is compared:
  - §5.1 now states that the real rank-8 spin representation of Spin(7) (CHNP15, Remark 2.30) is a real form of the complex spin representation of RepresentationTheory/SpinRepresentations Layer 4, which its §4.2 shows irreducible under compact Spin(7).
  - §9.3 now states that a restricted analytic nodal family of ComplexCurveModuli Layer 2 (§2.3) with all fibres smooth, over a connected base, is a family in the sense of §9.3. A family with a nodal fibre is not a submersion at its nodes.
  - The two rows are rewritten to match.
- **1a/C03 (applied, first option).** §9.7 now defines a Lagrangian smooth fibre by "σ restricts to zero" alone, which is the filed wording. Its dimension n is a target with the route `dim X − dim B = 2n − n`.
- **1a/N01, 1b/N02 (no change).** Two adders of ComplexComparisonPartII §C-1.6 (the package of SeveralComplexVariablesDictionary is the other). The second to merge renumbers its addition and its citations.
- **1a/N02 (applied).** The Needs line of §8.4 now says what K3Surfaces §5.2 provides: the twistor sphere, in which r pulls I₋ back to J₊. In §9.3, K3Surfaces §3.1 is now cited as "local families of K3 surfaces, proper holomorphic submersions and so families in the sense above". The README already writes "RiemannianGeometry §1.4" with its title, and the section check shows that the id form there would not resolve (above).
- **1b/C01 (applied in part).** The §3.2 Check now cites CH13, Example 4.5 for the rate (`−2n` in its sign convention, which is 4 here). I did not mark the potential's expansion as this roadmap's own: Example 4.1 itself writes Calabi's metrics as `i∂∂̄ Σ c_(n,k) r^(2−2nk)` away from a compact set (CH13 line 607), which gives `r² + O(r⁻²)` for n = 2. I added Example 4.5 to CH13's locator in `sources.toml`.
- **1b/C02 (applied).** §9.2: "for the complex quadratic extension of f to `H²(X; ℂ)`" now covers both the f-orthogonality of `H^(1,1)` to `H^(2,0) ⊕ H^(0,2)` and `f(σ) = 0`. Computed: `f_ℂ(λσ + β + μσ̄) = (n/2)∫β²(σσ̄)^(n−1) + λμ`, so `f(σ) = 0` and `f(σ + σ̄) = 1`.
- **1b/C03 (applied).** In §9.3, "Cha16, Theorem 2.4 (ii)" becomes "Huy99, 2.2". Cha16 (ii) covers `M_H(v)` with `v² > 0`, and `S^[n]` is `v = (1, 0, 1 − n)` with `v² = 2n − 2`, which excludes n = 1. Cha16's locator in `sources.toml` now reads "Theorem 2.4 (i) and (iii)".

## Adversarial pass on the new and changed text

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| §4.2 orientation clause | standard triple; `(ω_I, ω_J, −ω_K)`; `e^(iθ)σ`; `A_ϑ`; `diag(1, −1, −1)`; 2·triple | `dz₁∧dz₂ = ω_J + iω_K` passes; flipped σ̄ of type (0, 2) fails; det A_ϑ = 1, det diag = 1, scaling keeps type (2, 0) | holds; flipped triple excluded |
| §4.2 equivalence bullet | `IJ = K`; `IJ = −K` | `I∂₀ = ∂₁`, `J∂₀ = ∂₂`, `K∂₀ = ∂₃`, `IJ∂₀ = ∂₃`; `σ∘I = +iσ` and `−iσ` respectively | holds both ways |
| §4.2 negative Check | φ₀ form; flipped cylinder form | B = diag(1⁷); B = diag(1, 1, 1, −1, −1, −1, −1), off-diagonal 0 | (3, 4) as stated |
| SpinGeometry §4.5 extension | `S¹ ⊔ S¹` swap; connected M; T² with R | `(−1, +1) ↦ (+1, −1)`; kernel {±1} central; T² Check unchanged (two of four structures) | holds |
| §9.2 complex extension | general `λσ + β + μσ̄`; n = 1 | `nλμ + (1 − n)λμ = λμ`; n = 1: `½∫σ² = 0`, `½∫(σ + σ̄)² = ∫σσ̄ = 1` | holds |
| §9.7 dimension target | elliptic K3 (n = 1); `S₁ × S₂ → S₁` | fibre dim 1 = 2 − 1; fibres dim 2 = 4 − 2 but `σ|` = σ₂ ≠ 0, still excluded by the σ clause | holds; third Check unchanged |
| §9.1 needs | K3 | `∫σσ̄ = 4∫dx₁dy₁dx₂dy₂ > 0`; `c₁(T) = c₁(det T) = −c₁(K) = 0` (CharacteristicClasses §3.2, degree-2 coefficient = c₁ of the determinant) | holds |
| §3.2 Check (CH13) | n = 2 | exponents `2 − 4k`: 2, −2, −6; `i∂∂̄ r⁻²` is `O(r⁻⁴)`; Example 4.5 rate −2n = −4 | rate 4 here |
| §9.3 Huy99 for S^[n] | n = 1, 2 | Cha16 needs `v² = 2n − 2 > 0` (fails at n = 1); Huy99 2.2 holds for all n | holds |
| §9.3 nodal comparison | `xy = s(b)` with s(b₀) = 0; s nowhere 0; product chart | nodal fibre, not a submersion at (b₀, 0, 0); smooth, submersion; submersion | holds (smooth members only) |
| §5.1 spin comparison | Spin(7) | complex spin dimension 2³ = 8 = real rank (CHNP15, Remark 2.30); SpinRepresentations §4.2: odd full-spin irreducible under compact Spin | holds |
| §8.4 Needs clause | r with `r*ω^I₋ = ω^J₊`, r an isometry | `g₊(r*I₋ u, v) = ω^I₋(r_*u, r_*v) = ω^J₊(u, v)` gives `r*I₋ = J₊` | holds |

## Checks

- **`Suggested.lean`:** unchanged. `lake env lean` exits 0; the only output is six `declaration uses 'sorry'` warnings, at lines 81, 146, 151, 156, 163 and 169. No declaration changed, so I did not rerun the `#check @name` comparison; the worker's elaborated signatures still apply to every declaration.
- **Dependency check:** `depcheck: 133 roadmaps, 639 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check:** `sections: 0 finding(s) against b74ab0a8c9d9`. It reads the citations of HyperkahlerAndQuaternionKahlerGeometryDictionary, LengthSpacesAndPointedLimitsDictionary and MinimalModelProgramDictionary against the heads of the open pull requests that add those roadmaps. No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## For the maintainer

- No name that another roadmap cites changed. The SpinGeometry unit keeps id 4.5 and its title.
- The added units are still cited in the Needs lines by layer and in words, for the reason given under 1b/N01.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Asymptotically cylindrical Calabi–Yau manifold | §4.2 | corrected: F01 (second design review), carried as corrected. The "hyperkähler K3 surface" the filed text names without defining is now defined with its orientation clause (1a/F01, 1b/F01). Making an undefined term precise is no departure |
| Asymptotically conical Kähler metric | §3.2 | same; Check 1 now also cites CH13, Example 4.5 |
| G₂-structure | §5.1 | moved, as before; the filed citation RepresentationTheory/SpinRepresentations is now stated as a comparison in the cited facts |
| Beauville–Bogomolov–Fujiki form | §9.2 | moved, as before; `f(σ) = 0` is read for the complex extension |
| Hyper-Kähler manifold of K3^[n]-type | §9.3 | corrected: F03 (second design review), carried as corrected; the filed "ComplexCurveModuli Layer 2" is now stated as a comparison; the filed K3Surfaces §3.1 has its clause; cited locator Huy99, 2.2 in place of Cha16, Theorem 2.4 (ii) |
| Twisted connected sum | §8.4 | corrected: F01 (third design review), carried as corrected; the filed need K3Surfaces §5.2 has its clause |
| Lagrangian fibration | §9.7 | same; the definition asks only that σ restrict to zero, as filed |

## Beyond the filed text

- §4.2: the bullet proving that the two forms of the orientation clause agree, and the negative-control Check.
- SpinGeometry §4.5 unit: the Check on `S¹ ⊔ S¹`.
- §§5.1 and 9.3: the two comparison sentences.

## Doubts about the filed text

None.
