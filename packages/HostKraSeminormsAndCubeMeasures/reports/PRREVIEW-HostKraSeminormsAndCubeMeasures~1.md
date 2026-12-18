# Review of HostKraSeminormsAndCubeMeasures (pull request #7210 at 5e144d1)
**Verdict:** needs changes

**Summary.** The mathematics holds up: every sampled Host–Kra and Bergelson–Tao–Ziegler locator says what the README claims, and the constant `max ℓ (√k)` of §3.2, which corrects a gap in the source, checks out case by case. Changes are needed for two findings. First, `Suggested.lean` leaves out headline theorems that can be stated at the pins (the functoriality of `Z_k`, the permanence and maximality of systems of order `k`, `Z_0`, and the cube measure of a rotation), and its docstring does not name them as unstatable. Second, a Check in §0.1 is false for actions that are not faithful. There are also five small corrections and three format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — `Suggested.lean` omits headline theorems that are statable at the pins, and its docstring names only the Gowers-norm comparison as unstatable

The overview lists these as headline theorems:
- the functoriality of `Z_k` ("`Z_k(Y)` is the part of `Z_k(X)` that is measurable over `Y`");
- "factors … of systems of order `k` are of order `k`, and `Z_k(X)` is the largest factor of `X` of order `k`";
- "`Z_0` is the σ-algebra of invariant sets";
- the description of `μ^[k]` for an ergodic rotation as an image of Haar measure.

None of them is in `Suggested.lean`. The docstring (lines 24–25) says only that §4.1 is not stated because `gowersNorm` is not at the pins. That reason covers the seminorm half of §4.1 but not its first item. An implementer therefore has no acceptance test for half the headline list.

I checked that each omitted statement elaborates against the file's own declarations and the pinned libraries, in a scratch copy:

```lean
theorem condExp_comp_hostKraFactor {π : X → Y} (hπ : IsFactorMapSMul Γ π μ ν) (k : ℕ)
    {f : Y → ℂ} (hf : Measurable f) (hb : ∃ C : ℝ, ∀ y, ‖f y‖ ≤ C) :
    μ[f ∘ π | hostKraFactor Γ μ k] =ᵐ[μ] (ν[f | hostKraFactor Γ ν k]) ∘ π := sorry
theorem IsOfOrder.of_factor {π : X → Y} (hπ : IsFactorMapSMul Γ π μ ν) {k : ℕ}
    (h : IsOfOrder Γ μ k) : IsOfOrder Γ ν k := sorry
theorem cubeMeasure_rotation … [PolishSpace K] (m : Measure K) [m.IsAddHaarMeasure]
    [IsProbabilityMeasure m] [MulAction Γ K] (c : Γ →* Multiplicative K)
    (hc : ∀ g x, g • x = (c g).toAdd + x) (hd : DenseRange c) (k : ℕ) :
    cubeMeasure Γ m k = (m.prod (Measure.pi fun _ : Fin k => m)).map
      (fun p => fun ω => p.1 + DiscreteCube.shift ω p.2) := sorry
```

Two more statements also elaborate:
- maximality of `Z_k`: every set of `MeasurableSpace.comap π` is a.e. equal to a `hostKraFactor Γ μ k` set when `ν` is of order `k`;
- `Z_0`: every `aeSMulInvariants Γ μ` set is a.e. equal to a `hostKraFactor Γ μ 0` set.

**Smallest change:** state these with `sorry`, and add a docstring sentence naming what cannot be stated at the pins: `Z_1 = kroneckerFactor` (the Kronecker factor is a target of ExtensionsAndCocyclesOfMeasurePreservingSystems), the permanence under inverse limits, and the equalities with `gowersNorm`/`gowersInner`/`gowersDual`.

## R02 (P2) — The third Check of §0.1 is false for actions that are not faithful

The Check (line 123) says that for a noncommutative group, `sideSMul 0 g` does not commute with the diagonal action of `h` unless `g` and `h` commute. A reader takes this as a property of every action.

On `X^[1]` the two composites send `(x, y)` to `(h • x, (g * h) • y)` and to `(h • x, (h * g) • y)`. They agree exactly when the commutator of `g` and `h` acts trivially on `X`. For `S₃` acting on two points through the sign, every pair gives equal composites, although `(1 2)` and `(1 2 3)` do not commute. The trivial action is a further counterexample.

**Repair:** restrict the Check to a free action, for example: "For `Γ` acting on itself by left multiplication, `sideSMul 0 g` commutes with the diagonal action of `h` only when `g` and `h` commute."

## C01 — `hostKraFactor_le` holds by one term, so as a target it asks nothing of an implementer

`hostKraFactor` is `generateFrom` of a family of measurable sets. The statement (Suggested.lean, line 179) closes with `MeasurableSpace.generateFrom_le fun _ h => h.1`, which I checked in a scratch copy. If you keep it, mark it as a sanity check in its docstring, or move the fact to the README as a Check of §2.1.

## C02 — Two Needs lines omit sections their routes use

- The face-marginal item of §0.2 (line 147) says it uses the symmetries of §0.3. The §0.2 Needs line (line 160) does not list §0.3, and §0.3 needs §0.2, so the two sections depend on each other.
- Step 3 of the transposition route in §0.3 (lines 202–207) uses the rotation `(Z, c)` and `ν_s` of ExtensionsAndCocyclesOfMeasurePreservingSystems §§1.3–1.4. The §0.3 Needs line (line 233) does not cite them.

**Repair:** move the face-marginal item to §0.3 (or mark it as using §0.3), and add those two sections to §0.3's Needs line.

## C03 — §1.4 and the headline §4.1 carry no source locator

Neither section cites a source, so a reader cannot check the statements against one.

- **§1.4:** Bergelson–Tao–Ziegler, Appendix A, Remark A.25 (formulas (A.6)–(A.8)), Remark A.28 and Remark A.31 give the dual function as a conditional expectation of the product over the other vertices, its pairing and Cauchy–Schwarz bound, functoriality and measurability over the factor.
- **§4.1:** Host–Kra §3.2, formula (9) and the paragraph after it, gives `k = 2` for the Kronecker rotation. Bergelson–Tao–Ziegler, Example A.17, gives finite groups.

Cite these, or say that §4.1 is derived by the stated route.

## C04 — Two Mathlib file paths in the supplier contracts point to the wrong file

`MeasureTheory.SMulInvariantMeasure` is declared in `Mathlib/MeasureTheory/Group/Defs.lean`, not `…/Group/Action.lean` (line 743). `MeasureTheory.MemLp` is declared in `Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean`, not `…/Basic.lean` (line 749).

## C05 — The `ZMod N` Checks of §0.2 and §0.3 need `N ≥ 2`

For `N = 1` the product measure also has a single atom, and every map is the identity. So "it is not the product measure" (line 172) and "not invariant under the map applying `x ↦ x + 1` to the single vertex" (line 241) both fail. Add `N ≥ 2`.

## N01 — About twenty backticked names of this roadmap's own are declared nowhere

Examples: `integral_cubeMeasure_succ`, `map_face_cubeMeasure`, `hostKraDual`, `mem_hostKraFactor_iff`, `comap_hostKraFactor`, `tendsto_average_sub_condExp_hostKraFactor`, `hostKraSeminorm_rotation`. A reader cannot tell a proposal from a declaration. Write them as proposed names in prose, or declare them (some will be declared under R01).

## N02 — The section "Downstream consumers" (line 700) names no consumer

It names only the supplier GowersUniformityNorms. Either name a consuming roadmap, or retitle the paragraph.

## N03 — Two Tau Ceti names lack their namespace

`Amenable.of_commGroup` and `amenable_iff_exists_seq` (lines 74 and 768–769) are `TauCeti.Amenable.of_commGroup` and `TauCeti.amenable_iff_exists_seq`.

## Questions for the author

- The ergodicity route of §0.3 (lines 214–216) shows that an invariant `F` is constant on each `κ_x × κ_x`, so it depends only on the ergodic component. Is the remaining induction meant to be spelled out? That step uses the side transformations `sideSMul i.succ` and the case `k`. I could not tell whether the sketch is meant to stop there.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 halves, side maps, Checks | `X^[1]`; `S₃` acting on two points through the sign | `sideSMul 0 g ∘ diag h = (hx, ghy)` vs `(hx, hgy)`; equal for all pairs since the image is abelian | Check 3 false | R02 |
| 0.2 cube measures | trivial action; rotation of `ZMod N` | `κ_x = δ_x`, `μ^[k]` diagonal; `μ^[2]` uniform on `(u, u+c, v, v+c)`, `N³` atoms; `N = 1`: product also 1 atom | sound for `N ≥ 2` | C05 |
| 0.2 iteration | `(μ^[k])^[1]` | `= μ^[k] ×_{𝓘^[k]} μ^[k] = μ^[k+1]`, new coordinate first via `Fin.cons`; induction on `ℓ` | sound | none |
| 0.2 ergodic decomposition | `k = 1` | `∫ κ_x × κ_x dμ = ∫ μ_x × μ_x dμ` since `κ_x = μ_x` ergodic; mixtures commute with relative squares | sound | none |
| 0.3 transposition route | `ν^[2]` for ergodic `ν` | integrand `f̃00(z) f̃01(sz) f̃10(tz) f̃11(stz)`; swapping `s, t` exchanges `f01, f10` | sound | C02 (Needs) |
| 0.3 functions of vertex 0 | `k = 0`; step `k → k+1` | `k = 0`: identity; `F = H(x')`, `sideSMul i.succ` acts on `x'` as `sideSMul i` | sound (= HK Prop 3.4) | none |
| 0.4 functoriality | `Y` a point; `Y × W`, `W` weakly mixing | `π^[k]` to a point; `μ^[k] = ν^[k] ⊗ m_W^{⊗2^k}`, invariants of `W^[k]` trivial | sound | none |
| 1.1 Gowers–Cauchy–Schwarz, seminorm | trivial action; weakly mixing; `k = 0`, `f = −1` | `‖f‖_{2^k}`; `‖∫f‖`; `k = 0`: `‖−1‖ = 1 > −1`, so `1 ≤ k` is needed | sound, hypothesis present | none |
| 1.1 monotonicity | `f` on `Fin.cons false ω`, `1` elsewhere | `|||f|||_k^{2^k} ≤ |||f|||_{k+1}^{2^k}·|||1|||_{k+1}^{2^k}` | sound | none |
| 1.1 Check without conjugation | `f = I`, `k = 1`, ergodic | `(∫f)² = −1 < 0` | true | none |
| 1.2 `k = 1, 2` | eigenfunction `e_λ`; irrational rotation `e(x)` | `∑|c|⁴ = 1 = |||e_λ|||_2⁴`; `|||e(x)|||_1 = 0`, `|||e(x)|||_2 = 1` | sound | none |
| 1.3 inductive formula | `F = ⨂ conjPow ω ∘ f` | `∫ F conj(g·F) dμ^[k] = hostKraInner_k(f·conj(g·f))`; `‖E(F|𝓘)‖² = |||f|||_{k+1}^{2^{k+1}}` | sound | none |
| 1.4 dual functions | trivial action; recursion; ergodic `k = 2` | `G = conj f^{2^{k−1}−1} f^{2^{k−1}} = |f|^{2^k−2} f`; `f·𝒟_k(|f|²) = f|f|^{2^{k+1}−2}`; pairing `∑|c_λ|⁴` | sound | C03 (locator) |
| 2.1 `Z_k` | `k = 0`; step 4 | `|||h|||_1 = ‖E(h|𝓘)‖₂`, so `Z_0 = 𝓘 mod μ`; `∫_B h = ‖h‖²` for `h = 1_B − E(1_B|Z')` | sound | none |
| 2.1 Anzai check | `f = e(y)` | `E(f|Z_1) = 0`, so `|||f|||_2 = 0`; degree-2 phase, so `|||f|||_3 = 1` | true | none |
| 2.2 minimality | `𝓐` satisfying the identity, `E(f|𝓐) = 0` | identity gives `|||f|||_{k+1}^{2^{k+1}} = 0`, so `E(f|Z_k) = 0`, so `Z_k ≤ 𝓐` | sound | none |
| 2.3 order `k` | trivial action on two points; ergodic order 0 | `Z_0` is everything, so order 0 and not ergodic; 0–1 measure on a standard Borel space is a Dirac mass | sound | none |
| 3.1 finite form | `L = 0`; `N = 0`; `L > N` | `0 ≤ (N−1)·0`; `0 ≤ (L−1)·0`; window proof needs no `L ≤ N` | sound | none |
| 3.1 limit form, Checks | `e(na)`; `e(n²a)`; constant `v` | LHS 0, `γ = 1`; `γ_m = 0` for `m ≥ 1`, RHS `1/M → 0`; both `‖v‖²` | sound | none |
| 3.2 constant `max ℓ (√k)` | `ℓ = 1`; `ℓ ≥ 2` both regimes; `k = 1` | `c·ℓ = k ≤ k+1`; `ℓ(ℓ−1) ≤ ℓ²`; `√k·ℓ ≤ max(k, ℓ²)`; `k = 1`: equality `|∫f₁|` | sound | none |
| 3.2 Anzai Check | `f³, conj f³, f` | exponents: `y`: `3−3+1 = 1`; `nx`: `3−6+3 = 0`; `a`: `(3−12+9)n²/2 + (−3+6−3)n/2 = 0` | true | none |
| 4.1 rotations | `k = 0, 1`; trivial `c` | diagonal image; `(x, x+h)` Haar on `K²`; `|||f|||_1 = ‖f‖₂` vs `gowersNorm = ‖∫f‖` | sound; statable | R01, C03 |
| Lean `limsup_norm_average_le_hostKraSeminorm` | `k = 1`, `ℓ = 0` | constant `max 1 1 = 1`; limit `‖∫ f₀‖ = |||f₀|||_1` | matches README | none |
| Lean `hostKraSeminorm_one` | ergodic `μ` | `ErgodicSMul` extends `SMulInvariantMeasure`; `μ^[1] = μ×μ`; `(|∫f|²)^{1/2}` | sound | none |
| Lean `hostKraFactor_le` | one-term probe | `generateFrom_le fun _ h => h.1` closes it | holds by definition | C01 |
| Headlines absent from Lean | scratch statements of R01 | all five elaborate, no errors | statable | R01 |

- Source locators checked against the text: 15 of Host–Kra (authors' version), 4 of Bergelson–Tao–Ziegler (arXiv v2, Appendix A); all as claimed.
- Library declarations opened at the pins: 13 in Tau Ceti (`actionComponentKernel`, `condExp_aeSMulInvariants_ae_eq_integral_actionComponentKernel`, `aeSMulInvariants`, `IsFactorMapSMul`, `conjPow`, `shift`, `prod_cons`, `conjPow_cons`, `integrable_prod_conjPow_comp`, `Amenable.of_commGroup`, `amenable_iff_exists_seq`, `sq_mul_norm_sum_Ioc_sq_le`, `ErgodicSMul.ae_actionComponentKernel_eq`); 11 in Mathlib (`ErgodicSMul`, `SMulInvariantMeasure`, `MemLp`, `condExpKernel`, `Measure.bind`, `Measure.pi`, `condExp`, `piFinSuccAbove`, `Fin.cons`, `Fin.consEquiv`, `Filter.limsup`).
- No Host–Kra seminorm, cube measure, Gowers norm, Kronecker factor, inverse limit or Hilbert-space van der Corput lemma exists at the pins.
- Cross-roadmap citations resolved: 16 sections (ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.1, 0.2, 1.1–1.4 at this head; ClassicalErgodicTheory §§0.1, 0.8, 2.4, 2.5; GeometryOfNumbersAndQuadraticArithmetic §4.2; GowersUniformityNorms §§0.1, 0.2, 3.2, 3.3, 4.2), all found and stating what is used.
- Dependency check output: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no change outside the pull request's own folders.
- Elaboration: `Suggested.lean` gives 16 `sorry` warnings and nothing else. I compared the elaborated types of all 26 declarations with the README. The 13 leads that suggested a dropped section binder are false: `[IsProbabilityMeasure μ]` and `[SMulInvariantMeasure Γ X μ]` appear in every one.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ExtensionsAndCocyclesOfMeasurePreservingSystems Conventions, §0.1 | yes | yes | factor maps, `mod μ`, `E(f | 𝓐)` |
| Conventions | ClassicalErgodicTheory §2.5 | yes | yes | left Følner families |
| 0.2 | ExtensionsAndCocyclesOfMeasurePreservingSystems §0.1 | yes | yes | conditional expectation on factor σ-algebras |
| 0.2 | ExtensionsAndCocyclesOfMeasurePreservingSystems §1.4 | yes | yes | `μ.prod μ = ∫ μ_s dm_Z(s)`, `μ_s` ergodic |
| 0.2 | ClassicalErgodicTheory §0.8 | yes | yes | relatively independent products |
| 0.2 | ClassicalErgodicTheory §2.4 | yes | yes | weak mixing iff products with ergodic systems are ergodic |
| 0.2 | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes | yes | `ActionErgodicKernel`, countable groups, standard Borel |
| 0.3 | ClassicalErgodicTheory §2.5 | yes | yes | mean ergodic theorem along Følner sequences |
| 0.3 (route step 3) | ExtensionsAndCocyclesOfMeasurePreservingSystems §§1.3, 1.4 | yes | yes | not on the Needs line (C02) |
| 0.4 | ClassicalErgodicTheory §§0.1, 2.5 | yes | yes | factor maps, isomorphism mod 0 |
| 1.2 | ExtensionsAndCocyclesOfMeasurePreservingSystems §§1.1, 1.3, 1.4 | yes | yes | `eigenvalueGroup`, eigenfunctions of modulus 1 |
| 1.2 | ClassicalErgodicTheory §2.5 | yes | yes | |
| 1.2 (Check) | GowersUniformityNorms §4.2 | yes | yes | `U²` Fourier identity |
| 1.3 | ClassicalErgodicTheory §2.5 | yes | yes | |
| 1.3 (Check) | GowersUniformityNorms §3.2 | yes | yes | finite-group inductive formula, `mulDeriv` convention |
| 1.4 | ClassicalErgodicTheory §2.5 | yes | yes | |
| 1.4 | GowersUniformityNorms §3.3 | yes | yes | same dual-function convention |
| 2.1 | ClassicalErgodicTheory §2.5 | yes | yes | for `Fin (k+1) → Γ`, amenable by `TauCeti.Amenable.of_commGroup` |
| 2.1 | ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.1, 1.1 | yes | yes | factor σ-algebras, `kroneckerFactor` |
| 2.2 | ExtensionsAndCocyclesOfMeasurePreservingSystems §0.1 | yes | yes | meet modulo `μ` |
| 2.3 | ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.2, 1.1, 1.3 | yes | yes | inverse limits, compact systems as rotations |
| 3.2 | ClassicalErgodicTheory §§0.1, 2.5 | yes | yes | ℤ-action of `T`, positive intervals |
| 4.1 | ExtensionsAndCocyclesOfMeasurePreservingSystems §1.2 | yes | yes | ergodic iff dense range |
| 4.1 | GowersUniformityNorms §§0.1, 0.2, 3.2, 3.3 | yes | yes | `shift`, `gowersInner`, `gowersNorm`, `gowersDual` |

Downstream use: the characteristic-factor theorem of §3.2, 7 clauses:
- ergodic invertible `T` → Mathlib `ErgodicSMul` on a `Multiplicative ℤ` action;
- `f_j` measurable and bounded by 1 → Mathlib;
- `L²` norm of averages → Mathlib `eLpNorm`;
- `|||f_ℓ|||_k` → §1.1 `hostKraSeminorm` on §0.2 `cubeMeasure` (Tau Ceti `actionComponentKernel`);
- `E(f_j | Z_{k−1})` → §2.1 `hostKraFactor`, Mathlib `condExp`;
- van der Corput → §3.1;
- inductive formula → §1.3, mean ergodic theorem → ClassicalErgodicTheory §2.5.

Downstream use: the characterization of `Z_k` in §2.1, 5 clauses:
- bounded `f` → Mathlib;
- `Z_k` → `hostKraFactor`;
- `|||·|||_{k+1}` → §1.1;
- `E(·|Z_k)` → Mathlib `condExp`;
- route inputs → §0.3 (functions of vertex 0), ClassicalErgodicTheory §2.5 for `Fin (k+1) → Γ`, amenable by Tau Ceti `TauCeti.Amenable.of_commGroup`.

Downstream use: the comparison of §4.1, 6 clauses:
- compact metrizable `K` with Haar probability → Mathlib (needs `PolishSpace K` in Lean, covered by "metrizable");
- dense-range `c` → Mathlib `DenseRange`;
- ergodicity → ExtensionsAndCocyclesOfMeasurePreservingSystems §1.2;
- `μ^[k]` → §0.2;
- `ω·h` → Tau Ceti `TauCeti.DiscreteCube.shift`;
- Gowers inner product and norm → GowersUniformityNorms §3.2 (not at the pins).

Overlap check: read GowersUniformityNorms (main and this head), ClassicalErgodicTheory (main and this head), GowersInverseTheorem and PolynomialOrbitsAndCubeGroups (open). Shared objects and owners:
- Gowers norms of compact abelian groups: GowersUniformityNorms, cited here.
- Cube measures of nilmanifolds: PolynomialOrbitsAndCubeGroups, excluded here.
- The finite scalar van der Corput inequality: ExplicitZetaBounds §4.2 and Tau Ceti `TauCeti.sq_mul_norm_sum_Ioc_sq_le`, cited here.
- Host–Kra cube measures and seminorms of general systems: owned here alone. The scope line of PolynomialOrbitsAndCubeGroups still assigns them to ClassicalErgodicTheory, which does not state them; this is a matter for that pull request.

Source independence: 25 passages compared with 2 sources (the 19 verified locators, plus the routes of §0.3 against HK Proposition 3.4, §1.1 against Lemma 3.9, §2.1 step 2 against Lemma 4.2, §3.2 against the proof of Theorem 12.1, §0.2 iteration against Lemma 3.1, and §2.3 against Proposition 4.11). None is shared beyond statements the mathematics forces; the longest run is the ten-word statement "a factor of a system of order `k` is of order `k`" (HK05 Proposition 4.11(1)). The largest share is HK05, with 15 of 19 locators. Contents compared with HK05: independent. The layer order is forced by the Needs lines (Layer 1 needs §§0.2–0.4; Layer 2 needs §§0.3, 1.1, 1.4; Layer 3 needs §§1.3, 2.1, 3.1). §§1.2–1.4 and Layer 4 have no counterpart section in HK05, and HK05 §§5–11 are not followed.

Research link: Layers 2–3 are the factors `Z_k` and Theorem 12.1 that Host and Kra (2005) use for `L²` convergence along arithmetic progressions. Bergelson, Tao and Ziegler (2010, Appendix A) use the same theory for countable abelian groups in their inverse theorem. Rests on the README and on HK05 §12 and BTZ10 Appendix A.

Scope: mainstream mathematics — headlines stated in Host–Kra, Ann. of Math. 161 (2005) 397–488, and Bergelson–Tao–Ziegler, Geom. Funct. Anal. 19 (2010) 1539–1596, App. A; venues confirmed on the Annals and Springer pages; ergodic theory; no cited source is the author's.

## Not verifiable

- HK05 as printed in the Annals: I read the authors' version dated 7 November 2003, on Kra's page, whose numbering the README declares it follows. Printed pagination not compared.
- Host–Kra, *Nilpotent Structures in Ergodic Theory* (AMS 2018): not read (no legal open copy). It is cited only in the References and by ExtensionsAndCocyclesOfMeasurePreservingSystems; no locator of this roadmap's layers rests on it.

Automatic checks set aside as false positives: the TeX-syntax hits at README lines 579–580 and 636–637, which lie inside code spans that continue over a line break.

## Source issues

- **Gap** in HK05 at Theorem 12.1 and its proof (pp. 57–58 of the authors' version): the source proves the bound with constant `ℓ` for `ℓ ≥ 2` and calls `ℓ = 1` similar. The analogous argument through `T⁻¹` yields `√k`, and `ℓ = 2` rests on `ℓ = 1` one dimension lower. It should state the constant `max(ℓ, √k)` or give a separate argument for `ℓ = 1`; affects a stated result.

## For the human reviewers

- none
