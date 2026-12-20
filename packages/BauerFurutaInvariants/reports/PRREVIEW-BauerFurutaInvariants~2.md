# Review of BauerFurutaInvariants (pull request #7220 at 8e9b8ed)
**Verdict:** needs changes

**Summary.** The verdict is needs changes, on six findings. The folder is unchanged since the previous review, so its three findings stand: the stabilisation bijection of §1.3 is false without a hypothesis on the added Hilbert space, the index classes of §§1.2, 2.1 and 4.2 live in equivariant real K-theory that no supplier defines, and the Layer 2 Dependencies list SeibergWittenTheory sections without the roadmap's name. Three findings are new: the Scope hands the definite-form theorem to FourManifolds §5.4, which closes a cycle between the two roadmaps; `Suggested.lean` states Furuta's theorem through a substitute for "spin" although the pinned Tau Ceti has spin structures; and the third bullet of §1.1 lacks a continuity hypothesis. There are five small corrections and four format notes, one question for the author, and nothing for a human to decide.

## R01 (P2) — The stabilisation bijection of §1.3 needs a hypothesis on `H₁`: without one, stabilising can enlarge the set of classes.

Not repaired: the text is as it was. The Stabilisation bullet of §1.3 (line 199) claims `π⁰_G(Y; l ⊕ id) ≅ π⁰_G(Y; l)` for every `G`-Hilbert space `H₁`. The Naturality bullet of §1.4 (`[f ⊕ A] = [f]`), "The form of Bauer and Furuta" in §2.1 and the route of §4.2 rest on it, and as stated it cannot be proved.

Take `G = ℤ/2`, `Y` a point, `H = ℓ²` with trivial action, `l = id`, and `H₁ = ℓ²` with the generator acting by `−1`.
- For `l`, every admissible subspace is trivial, so `π⁰_G(pt; l) = colim [S^V, S^V] = ℤ`, and every class has total degree equal to its fixed-point degree.
- For `l ⊕ id`, every `ℝ^p ⊕ ℝ̃^q` is admissible. The map `x ↦ −x` of `(ℝ̃)⁺`, suspended by `ℝ^p`, has total degree `−1` and fixed-point degree `+1`; both survive suspension, so its class is not in the image of `π⁰_G(pt; l)`. The stabilised set is the Burnside ring `A(ℤ/2) ≅ ℤ²`.
- Bauer and Furuta fix a `G`-universe for this reason (p. 8 of arXiv v1; BF04 line 296), and in the proof of Theorem 2.6 they note that passing to equivalences of cocycles needs further discussion of universes (BF04 line 338).

The smallest repair is to add, in both bullets, the hypothesis that every irreducible representation occurring in `H₁` occurs in `H` with infinite multiplicity. Both uses satisfy it: in §2.1 the added summands are trivial for `S¹` and `H^{s−1}(iΛ⁺)` is an infinite sum of trivial summands; in §4.2 they are copies of `ℝ̃`, of which `H^{s−1}(iΛ⁺)` is an infinite sum.

## R02 (P2) — The index bundle of §1.2 is a class in equivariant real K-theory, which no cited section provides.

Not repaired. Three places use groups that an implementer finds defined nowhere: §1.2 (line 164) asserts that `[F(V)] − [Y × V]` "in the equivariant real K-theory of `Y`" does not depend on `V`; §2.1 identifies this class for the monopole map; §4.2 (line 662) gives the index of `l₀` "in the real representation ring of `Pin(2)`".

§1.2 cites TopologicalKTheory T6.1 and T6.5, but T6 is complex: T6.2 builds `K_G` and the complex ring `R(G)` on Mathlib's `ContRepresentation` over ℂ, T6.5 defines `[ker(D,W)] − [W]` there, and T6.1's density theorem is stated for complex Banach spaces. TopologicalKTheory T7 is real K-theory without a group. A search of main and of the open roadmap pull requests for an equivariant `KO`, an equivariant real K-theory or a real representation ring finds only these two lines of this README.

The smallest repair is to define, in §1.2, `KO_G(Y)` as the Grothendieck group of real `G`-vector bundles over the compact space `Y`, with `RO(G) = KO_G(pt)`, and to cite T6.1 only for invariant metrics and splittings. A supplier addition at the end of TopologicalKTheory T6, which this pull request already extends, would do as well.

## R03 (P2) — The Dependencies paragraph of Layer 2 lists SeibergWittenTheory sections without the roadmap's name.

Not repaired. Lines 526–527 read "SeibergWittenTheory Layers 1 to 5 for the configuration space and the estimates, and §§7.1, 7.2, 8.2, 9.1, 9.2 for orientations, …". After "and", the repository's tools read `§§7.1–9.2` as sections of this roadmap; it has none today, and if it gains one the supplier edge to SeibergWittenTheory is dropped without warning. Write "…, and SeibergWittenTheory §§7.1, 7.2, 8.2, 9.1, 9.2 for …".

## R04 (P2) — The Scope gives the definite-form theorem to FourManifolds §5.4, which needs §3.2 here, while §3.2 needs FourManifolds §§4.1 and 4.2: the two roadmaps supply each other.

Neither roadmap can then come first in the merge order. Line 866 says the theorem "belongs to FourManifolds §5.4, which combines §3.2 with OddUnimodularLatticesAndShadows §4.1"; the overview (lines 48–52) and the Elkies entry of the References say the same. At this head the *Needs:* line of FourManifolds §5.4 reads "BauerFurutaInvariants §3.2; OddUnimodularLatticesAndShadows §4.1", and §3.2 here (line 588) needs "FourManifolds §§4.1, 4.2". FourManifolds is on main and earlier in the order; SeibergWittenTheory, which this roadmap rests on throughout, also takes its Spinᶜ structures from FourManifolds §4.1, so the edge from here to FourManifolds cannot be removed. The dependency check reports no problem only because it does not follow the edge that this pull request adds to FourManifolds.

The repair moves ownership downstream: state the theorem here, as a new section at the end of Layer 3 after §3.2 ("for a closed connected oriented smooth four-manifold with definite form, the form on `H²` modulo torsion is diagonalisable over `ℤ`, with no hypothesis on `π₁`"), with *Needs:* §3.2, OddUnimodularLatticesAndShadows §4.1 and the FourManifolds Conventions, and change the three passages above to say so. OddUnimodularLatticesAndShadows cites neither roadmap, so no new cycle arises. The review of the FourManifolds folder at this head asks for the same move from its side.

## R05 (P2) — `Suggested.lean` states Furuta's theorem through a substitute for "admits a spin structure", on the ground that the pinned libraries have no spin structures; the pinned Tau Ceti has them.

The acceptance test for the headline is then a statement about the cup square on `H²(M; 𝔽₂)`, and an implementer must prove the Wu-formula equivalence before the test says anything about spin manifolds. The module docstring (lines 20–23 and 25–27) says the pins have "no spin structure on a manifold" and "no Spinᶜ structures". At the pin, `TauCeti/Topology/VectorBundle/SpinStructure/Basic.lean` declares `TauCeti.SpinStructure` and `TauCeti.SpinCStructure` for a real vector bundle with fibre inner products, `FirstChernClass.lean` beside it declares `TauCeti.SpinCStructure.firstChernClass`, and `TauCeti/Analysis/PDE/SeibergWitten/Bundle/DifferentialForm.lean` already uses `SpinCStructure EM (fun x : M ↦ TangentSpace I x) 4` on a manifold. In a copy of the file, with the two instances

```lean
[RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 4) x)]
[IsContinuousRiemannianBundle (EuclideanSpace ℝ (Fin 4)) (fun x : M ↦ TangentSpace (𝓡 4) x)]
```

added to the section variables and `hspin` replaced by

```lean
(hspin : Nonempty (TauCeti.SpinStructure (EuclideanSpace ℝ (Fin 4))
  (fun x : M ↦ TangentSpace (𝓡 4) x) 4))
```

`five_mul_abs_signature_add_eight_le` elaborates with `sorry` as its only warning. The inequality does not depend on the orientation, so no compatibility between the spin structure and `o` is needed. The smallest repair is to state the theorem this way, as statement 3 of §4.4, and to correct the two sentences of the docstring. Statement 5 of §4.4 is true and can stay in the README as the cohomological form. The pair `P`, `N` for the signature is a fair encoding: the pin has no signature of an integral form on cohomology. I also tried the first bullet of §3.2 with `s.firstChernClass`; it does not typecheck against `intersectionForm` as it stands, because `firstChernClass` takes values in cohomology with coefficient module `ULift ℤ` and `integralCohomology` in `ℤ`, so that one needs a change of coefficients first.

## R06 (P2) — The third bullet of §1.1 concludes that `l′` is a Fredholm family from fibrewise compactness of `l − l′` alone; norm continuity of `l′` has to be assumed.

Line 131: "If `l − l′` is fibrewise a compact operator and `c′ = c + l − l′`, then `l′` is a Fredholm family". Take `G` trivial, `Y = {0} ∪ {1/n}`, `E′ = Y × ℓ²`, `l = id`, `c = 0`, and `l′ = l − K` with `K₀ = 0` and `K_{1/n}(x) = ⟨x, eₙ⟩ e₁`. Each `K_y` has rank at most one, `K` is continuous on `E′` (if `xₘ → x` then `⟨xₘ, e_{nₘ}⟩ → 0`) and maps bounded sets into a bounded subset of a line, so `c′ = K` is a compact map and `f = l′ + c′`. But `‖l′_{1/n} − l′₀‖ = 1` for every `n`, so `l′` is not continuous into the bounded operators with the norm topology and is not a Fredholm family in the sense of this layer; the segment `(1 − t) l + t l′` is not one either. Add the hypothesis that `l′` is norm-continuous in local trivialisations (or, equivalently, that `y ↦ l_y − l′_y` is). The converse half and the use in §1.4, where both `l` and `l′` are given as Fredholm families, are unaffected.

## C01 — §3.1 attributes to Bauer–Furuta Lemma 3.8 a more general statement than the lemma makes.

Lemma 3.8 (p. 17 of arXiv v1; BF04 line 617) assumes that the fixed-point map has degree 1; §3.1 assumes only nonzero degree. The route through `φ ∧ φ` and TopologicalKTheory T6.10 proves the general case (`α · u^{m−n} = D²` fails at `t = 1` for every `D ≠ 0`), so the statement stands; the locator should say that the source states the case of degree 1.

## C02 — The supplier contract for `TauCeti.thomSpace` promises a comparison that no section states.

Lines 896–898 say that "§1.2 compares it with the one-point compactification of the total space over a compact base"; neither §1.2 nor §1.3 does. At the pin `TauCeti.thomSpace` is the quotient `D(E)/S(E)`, the Conventions define `T(E′)` as a one-point compactification, and §1.3 cites `TauCeti.thomSpace`, so the comparison is used. Add it as a bullet of §1.2 (for a finite-rank bundle with fibre norms over a compact Hausdorff base, `D(E)/S(E)` is pointed homeomorphic to the one-point compactification of `E`), or drop the sentence.

## C03 — The module docstring gives the wrong reason for not stating the stable cohomotopy sets.

Lines 25–27 of `Suggested.lean` explain the absence of the cohomotopy sets, the monopole map and the invariant together by missing Sobolev spaces and Spinᶜ structures. `π⁰_G(Y; l)` needs neither: it is a colimit of equivariant pointed homotopy classes over Thom spaces of kernel bundles of Fredholm families, a heavy definition kept as a README target. Give it that reason.

## C04 — "In Mathlib's vocabulary" points at vocabulary Mathlib does not have.

The phrase stands in the overview (line 37) and heads statement 4 of §4.4 (line 779). The pinned Mathlib has no cup product of spaces and no fundamental class (the ones used are Tau Ceti's `TopCat.singularCup` and `TauCeti.HomologicalOrientation`), and statement 4 is not in `Suggested.lean`. "For simply connected `X`, in terms of the form" would be accurate.

## C05 — `metadata.toml` lacks `core = true`.

The roadmap is topology (`topic = "math.GT"`), a core area, and its neighbours SeibergWittenTheory and FourManifolds carry the key on main. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## N01 — Seven of the nine declarations of `Suggested.lean` are not named in the README.

The properness statement of 1.1, Kuiper's theorem in both forms, the case `a = 0` of 3.1, the inequality of 4.3, `pinAct` and `intersectionForm`. Naming each in its section, as §§3.2 and 4.4 do, would let a reader match prose to formal statement.

## N02 — The hypothesis `hκ` restates a Tau Ceti predicate by hand.

In `intersectionForm_self_add_finrank_le_zero`, `hκ` is `LinearMap.BilinForm.IsCharacteristic` (`TauCeti/LinearAlgebra/BilinearForm/Characteristic.lean`, defined as `∀ x, 2 ∣ B w x − B x x`) written with `Even`. Using the predicate would tie the statement to the library's notion.

## N03 — Two docstrings name the wrong place in the README.

`isProperMap_add_of_isFredholm` says "(README 1.1)" but is the case of 1.1 with `Y` a point and `G` trivial. `five_mul_abs_signature_add_eight_le` says "README 4.4, statement 3", while the README calls it statement 5.

## N04 — Several sections carry no source locator.

§§1.2, 1.3 and 4.1 cite no source; Bauer–Furuta pp. 8–9 (the groups `π^n_{G,H}` and Lemma 2.5, item 1) and Bryan §3.1 (Theorem 3.1 and the paragraph before it, for the products and the restriction of `R(Pin(2))`) would serve. Kuiper's theorem in §1.5 is cited by the paper's title, with no theorem number.

## Questions for the author

- §4.4 and the References say that Theorem 1 of Furuta's paper is stated "for every closed oriented spin four-manifold whose form is not definite". Bryan (p. 1; BRY98 line 17) describes Furuta's hypothesis as nonzero signature, and Furuta–Kametani (Corollary 3 and Remark 4) as an indefinite form. Which does Theorem 1 carry, and is the reduction to `b₁ = 0` in the first paragraph of Furuta's §2? I could not read the paper: the publisher's page refused the request and there is no arXiv version.

## Verified sound

Earlier findings at this head (the folder has not changed since the previous review): R01, R02, R03 not repaired, raised again above. Earlier small corrections C01–C04 and format notes N01–N04 stand. The earlier C05 (the route for statement 5 of §4.4) is withdrawn: a rational form that is positive on every nonzero integral vector is positive semidefinite on the real span by density of the rational points, and the README's remark on the rational radical then gives definiteness.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 properness (BF04 Lemma 2.2, line 147) | `arctan` on ℝ; `l = 0` on ℓ² | preimage of `[−2,2]` is ℝ; preimage of the compact closure contains the unit ball | holds, Checks true | none |
| 1.1 decompositions | `Y = {0}∪{1/n}`, `K_{1/n} = ⟨·,eₙ⟩e₁` | `K` continuous and compact, `‖l′_{1/n} − l′₀‖ = 1` | forward half false as written | R06 |
| 1.2 stabilised kernels | `Y` a point, `l` injective, `dim coker = b` | `dim F(V) = dim V − b`; `pr_U ∘ l` iso from `F(W) ⊖ F(V)` to `U` | holds | R02 |
| 1.3 stabilisation | `G = ℤ/2`, `H` trivial, `H₁ = ℓ²(ℝ̃)` | `π⁰(l) = ℤ`; `−id` on `ℝ̃⁺` has degrees `(−1, +1)`; target `A(ℤ/2) = ℤ²` | false | R01 |
| 1.3 Checks | trivial `G`: `l = id`; kernel of dim 1 | `colim [Sⁿ,Sⁿ] = ℤ`; `colim [S^{n+1},Sⁿ] = ℤ/2` | true | none |
| 1.4 class (BF04 Lemmas 2.3, 2.5, Thm 2.6; lines 190, 321, 330) | `x³ − x` with `l = ∓1`; `x² + 1`, `l = 0` | `deg f⁺ = 1 = (−1)(−1) = (+1)(+1)`; `deg (x²+1)⁺ = 0`; on `S(W^⊥)` the `W^⊥`-part has norm 1 > 1/2 | true | none |
| 1.5 Kuiper | `U(n)`; clutching `−1` over `S¹` | `π₁U(n) = ℤ`; rotation by `πt` per plane is norm-continuous; `det(−1) = −1` in odd dimension | true | source unread |
| 2.1 monopole map | K3 spin; coexact `β` with `d⁺β = 0` | `δ = 2`, `b⁺ = 3`, rank `2δ − b⁺ = 1`, `d = 0`; `∫dβ∧dβ = −‖dβ‖²` | true | none |
| 2.1 symmetry | `u` with `−2u⁻¹du` | `D_{A−2u⁻¹du}(uψ) = uD_Aψ + du·ψ − du·ψ`; lattice `4πiH¹(X;ℤ)` as SeibergWittenTheory §4.3 | true | none |
| 2.2 boundedness (BF04 Prop 3.1, line 411) | `F_A⁺ = q(ψ) + ω`; `φ = ω = 0` | from SW §3.2: `Scal f/4 + f²/4 ≤ |D⁻φ|√f + √2|ω|f/2`; `f ≤ −Scal`; `H^{s−2} ⊂ C⁰` iff `s ≥ 5` | true | none |
| 2.3 invariant and fibre (BF04 Thm 1.1, Cor 3.2; lines 41, 462) | `S⁴`; `b⁺ = 0` | `l` iso, class = identity of `S⁰`; fixed map `(ℝ^a)⁺ → (ℝ^a)⁺` linear iso, degree ±1 | true | none |
| 2.4 `t_o` (BF04 Prop 3.3, line 475) | Hopf cone; dimensions | preimage dim `b₁ + 2δ − b⁺ − 2m = 1`; both sides of `Λ_e` of dim `b₁ + a + 2(n+δ)`; one free orbit | true | none |
| 3.1 `S¹` count (BF04 Lemma 3.8, line 617) | `m > n`; `g ∧ id`, `deg g = 2` | `V ⊗ ℂ = a·1 ⊕ m(t ⊕ t⁻¹)`, `e = u^m`; `α u^{m−n} = D²` gives `0 = D²` at `t = 1`; `α = 4` | true; source states degree 1 | C01 |
| 3.2 definite manifolds (BF04 Cor 3.9, line 624) | `#ₙ(−ℂP²)`; `−E₈`; `ℂP²`; `S¹ × S³` | `−Σaᵢ² ≤ −n`; `0 + 8 > 0`; `1 + 1 = 2 > 0` with `b⁺ = 1`; `0 ≤ 0` | true | none |
| 3.2 Lean statement | torsion classes; `S⁴` | torsion in the radical, `finrank = b₂`; `Even (Qκx − Qxx)` ⇔ `2 ∣ …`; `0 + 0 ≤ 0` | matches the README | N02 |
| 4.1 `R(Pin(2))` (BRY98 §3.1, lines 234–242) | `h²`, `Λ²h`, `1 − c̃` | `4 = 2+1+1`, at `j`: `0 = 0+1−1`; `j` on `h`: `i·(−i) = 1`; `χ_{1−c̃}` is 0 on `S¹`, 2 on `jS¹` | true | none |
| 4.2 `Pin(2)` symmetry (FK05 §10, lines 1119–1165) | `J(a·ψ)`; `T⁴`; `S¹ × S³` | `D_{A₀−a}Jψ = J D_{A₀+a}ψ`; `2⁴` fixed classes; `t ∈ {0, ½}` fixed, `¼ ↔ ¾` | true | R02 for the ring |
| 4.3 `Pin(2)` count (BRY98 §3.4 and Thm 3.3, lines 351, 333) | K3 (`k = 1`, `b = 3`); `b = 0` | `χ_α(j) = 2^{a+b+2n}/2^{a+2n+2k} = 2^{b−2k}`, `α₀ = 2^{b−2k−1}`; `3 ≤ 3`; identity violates for `b = 0` | true | none |
| 4.3 Lean statement | `m = n + k` | `2m + 1 ≤ 2n + b` ⇔ `2k + 1 ≤ b`; `pinAct 1` on the circle, `pinAct (−1)` at `j` | matches | none |
| 4.4 Furuta (BRY98 Thm 1.1, line 27; FK05 Cor 3, line 144) | K3, K3#K3, `S²×S²`, `2(−E₈)⊕2H`, `T⁴` | `22 = 20+2`; `44 ≥ 42`; `2 = 0+2`; `20 < 22`; `24 ≥ 8`; `b₂ = 2b⁺ − σ ≥ −5σ/4 + 2` | true | none |
| 4.4 Lean statement | K3 with `P = 0`, `rank N = 1`, `19`; `ℂP²` | `13 ≤ 88`; `103 > 88` so `hPN` is needed; `x ⌣ x ≠ 0` so `hspin` fails | true; stated through a substitute | R05 |
| headline: finite-dimensional approximation | as 1.1–1.4 | as above | true except stabilisation and 1.1, third bullet | R01, R06 |
| headline: the invariant and its comparison | as 2.3–2.4 | as above | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | IndexTheory §1.1 | yes | yes | orthogonal packages and normal forms |
| 1.2 | TopologicalKTheory T6.1 | yes | partly | density for complex Banach spaces |
| 1.2 | TopologicalKTheory T6.5 | yes | no | `[ker(D,W)] − [W]` in complex `K_G`; R02 |
| 1.2 | IndexTheory §1.1 | yes | yes | normal forms |
| 1.3 | TopologicalKTheory T6.1, T6.2 | yes | yes | invariant metrics; `R(G)` |
| 1.5 | TopologicalKTheory T6.4 | yes | yes | principal bundles with topological structure group |
| 1.5 | IndexTheory §1.5 | yes | yes | unitary group connected (complex case) |
| 2.1 | SeibergWittenTheory §§1.3, 2.3, 3.1, 3.3, 3.4 | yes | yes | `∇_{A+a} = ∇_A + a/2`; `q` and its Sobolev bounds; `D_{A+a} = D_A + c(a)/2`; index; cokernel `iH⁰ ⊕ iH⁺` |
| 2.1 | SeibergWittenTheory §§4.1, 4.3 | yes | yes | `s ≥ 3`; slice `ℋ¹_i × B × F`, lattice `4πiH¹` |
| 2.1 | SeibergWittenTheory §§9.1, 9.2 | yes | yes | Picard torus; Hilbert bundles of the Dirac family (at `H¹ → L²`) |
| 2.1 | ComplexKahlerGeometry §5.7 | yes | yes | Hodge theorem and estimates |
| 2.2 | SeibergWittenTheory §§3.2, 5.2, 5.3 | yes | yes | Weitzenböck with `η`; maximum principle for `φ = 0`; `W^{1,p}` estimate and bootstrap |
| 2.2 | ComplexKahlerGeometry §5.7 | yes | yes | elliptic estimates |
| 2.3 | SeibergWittenTheory §§4.3, 9.1, 9.2 | yes | yes | slice, `T`, family index |
| 2.4 | SeibergWittenTheory §§3.5, 6.3, 7.1, 7.2, 8.2, 8.3 | yes | yes | `ℒ` with target order; regular parameters; determinant line; standard-character line; `SW^r`; chambers |
| 3.1 | TopologicalKTheory T6.2, T6.7, T6.10 | yes (T6.10 at this head) | yes | `R(S¹)`; Thom classes; restriction identity with `e(V) = λ₋₁(V*)` |
| 3.2 | SeibergWittenTheory §3.3 | yes | yes | `δ = (c₁² − σ)/8` |
| 3.2 | FourManifolds §§4.1, 4.2 | yes | yes | torsor, `c₁ ≡ w₂`, change by `2x`; Wu identities and parity; cycle through §5.4, R04 |
| 4.1 | CompactGroups §§2.2, 6.1, 6.2 | yes | yes | complete reducibility; characters; orthonormality |
| 4.1 | TopologicalKTheory T6.2 | yes | yes | `R(G)` |
| 4.2 | SpinGeometry §6.7 | yes | yes | `J±`, `J⁻c(v) = c(v)J⁺`, `J⁻D⁺ = D⁺J⁺` |
| 4.2 | IndexTheory §7.5 | yes | yes | `8 ind D⁺ = −σ`, `σ = −16α` |
| 4.2 | SeibergWittenTheory §§1.2, 2.3, 4.3 | yes | yes | spinor bundles, `q`, slice |
| 4.2 | ComplexKahlerGeometry §5.7 | yes | yes | Hodge decomposition |
| 4.3 | TopologicalKTheory T6.2, T6.7, T6.10 | yes | yes | restriction; Thom classes; character formula |
| 4.4 | FourManifolds §§4.1, 4.2 | yes | yes | `w₂`, orientation reversal; even form implies spin without 2-torsion in `H₁` |
| 4.4 | IndexTheory §7.5 | yes | yes | Rokhlin |
| Layer 2 Dependencies | SeibergWittenTheory Layers 1 to 5, §§7.1, 7.2, 8.2, 9.1, 9.2 | yes | yes | form of the citation, R03 |

- Source locators checked against the text: 17 (BF04 11, BRY98 4, FK05 2), all found at their numbers in the arXiv versions. FUR01 (5 locators) and KUI65 (1) could not be read.
- Library declarations opened at the pins: Mathlib `ContinuousLinearMap.IsFredholm`, `RiemannianBundle`, `IsContinuousRiemannianBundle`; Tau Ceti `TauCeti.HomologicalOrientation.cupPairing`, `TopCat.integralCohomology`, `LinearMap.BilinForm.IsCharacteristic`, `TauCeti.thomSpace`, `ContMDiff.isMeagre_image_criticalPoints_of_isFredholm`, `TauCeti.SpinStructure`, `TauCeti.SpinCStructure`, `TauCeti.SpinCStructure.firstChernClass`. Not at the pins: Kuiper's theorem, a cup product in Mathlib, a signature of a form on cohomology.
- Cross-roadmap citations resolved: 54, in the table above; all on main, except TopologicalKTheory T6.10 and FourManifolds, read at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives seven `sorry` warnings and nothing else. Every theorem keeps its `ConnectedSpace` and `IsManifold` binders; `intersectionForm` drops them and its body does not need them.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `omega`, `exact?`, `aesop`, each on all seven theorems): none closes.
- Dependency check with the candidate order: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`. It does not see the edge FourManifolds §5.4 → §3.2 of this pull request; that cycle was traced by hand (R04). Section check: `sections: 0 finding(s)`.
- Changes outside the four folders of the pull request: none.

Overlap check: read SeibergWittenTheory, TaubesGromov, IndexTheory, FourManifolds, TopologicalKTheory, TangentialBordism, SurgeryTheory; Kuiper's theorem is owned here (IndexTheory §1.5 has connectedness only); the definite-form theorem for arbitrary `π₁` is given to FourManifolds §5.4 and has to be owned here (R04); the K-theoretic degree is owned by TopologicalKTheory T6.10.

Downstream use: Furuta's theorem (§4.4 statement 3), 6 clauses: closed oriented smooth `X` → Mathlib `IsManifold`, Tau Ceti `TauCeti.HomologicalOrientation`; spin → SpinGeometry §6.7, and in Lean `TauCeti.SpinStructure` on the tangent bundle (R05); `b₂`, `σ` → Conventions, in Lean `P` and `N`; the `Pin(2)` fibre map → §4.2; its class → §§1.2–1.4; the count → §4.3 with TopologicalKTheory T6.10 and §4.1.

Downstream use: the definite inequality (§3.2), 5 clauses: `b⁺ = 0` → Conventions; `𝔰`, `c₁` → FourManifolds §4.1; the fibre representative → §2.3; the `S¹` count → §3.1; characteristic elements as images of `c₁` → FourManifolds §§4.1–4.2.

Downstream use: `BF(X, 𝔰)` and `t_o` (§§2.3–2.4), 6 clauses: the monopole map → §2.1; boundedness → §2.2; `π⁰_{S¹}(T; l)` → §§1.3, 1.5; the index bundle → §1.2, no provider for `KO_G` (R02); the Seiberg–Witten invariant → SeibergWittenTheory §8.2; orientations → SeibergWittenTheory §§7.1–7.2.

Source independence: 14 passages compared with 3 sources (BF04, BRY98, FK05), none shared beyond titles and forced phrases; largest share BF04, 11 of 22 locators; contents compared with BF04: Layer 1 ↔ §2 and Layers 2–3 ↔ §3 in coarse order only, forced by the *Needs:* lines of §§2.1, 2.3 and 3.2; §§1.2, 1.5, 2.4 and Layer 4 have no counterpart there: independent. Furuta's and Kuiper's texts could not be read.

Research link: §2.3's class is the invariant of Bauer–Furuta (2004), whose sequel uses it for connected sums (BF04 abstract). Layer 4 is Furuta's 10/8 theorem (2001), sharpened by Bryan (1998) under `ℤ/2^p` actions and by Furuta–Kametani (2005) from the same monopole map. Rests on the sources read.

Scope: mainstream mathematics — Bauer–Furuta, Invent. Math. 155 (2004) 1–19; Furuta, Math. Res. Lett. 8 (2001) 279–291; Bryan, Math. Res. Lett. 5 (1998) 165–183; Kuiper, Topology 3 (1965) 19–30; venues verified from the Crossref records of their DOIs. No cited author is the pull request's author.

## Not verifiable

- FUR01, Furuta 2001 (Theorem 1; §2; Lemma 4.1; Proposition 5.1; Lemma 5.4): the publisher's page refused the request (HTTP 403) and there is no arXiv version.
- KUI65, Kuiper 1965: the DOI resolves only to a paywalled page; cited by its locator alone.
- BF04 numbering was checked in arXiv v1, not in the Inventiones printing.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged braces that stand inside fenced code blocks indented under list items (lines 411, 649, 669) and inside a code span that runs over a line break (lines 716–717); the check that a pull request changes nothing outside its roadmap folder, run by hand, flags FourManifolds, OddUnimodularLatticesAndShadows and TopologicalKTheory, which belong to this pull request and each have a review of their own.

## Source issues

- **Misprint** in BF04 at References, item [9], p. 17 (arXiv v1): the source gives Furuta's 11/8 paper as Math. Res. Lett. 8, pp. 293–301; it should be pp. 279–291 (DOI 10.4310/MRL.2001.v8.n3.a5); affects nothing.

## For the human reviewers

- none
