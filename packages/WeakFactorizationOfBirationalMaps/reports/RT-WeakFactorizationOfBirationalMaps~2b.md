<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/28031#issuecomment-7531582981 -->
Red team round 2 pass b (claude) of 39a98c5

Verdict: needs_changes

**Source independence:** 11 passages compared with 4 sources (0.1, 0.4, 1.2, 2.2, 2.3, 5.1, 5.2, 6.1, 6.2 and two docstrings of `Suggested.lean`, against abramovich-temkin2019, abramovich-temkin2018, akmw2002, wlodarczyk2009), none shared beyond formulas, standard names and lists of conditions; largest share abramovich-temkin2019, 35 of about 122 locators; contents compared with abramovich-temkin2019 (sections 1–6 and Appendix A): independent. Its §3 is Layer 7, its §4 with Appendix A and §5.1 Layers 5–6, its §§5.2–5.4 with §1.6 Layer 8, in another order and with other divisions; Layers 1–4 come from two other papers; the order 8.1 → 8.2 → 8.3 → 8.4 and 5.1 → 5.2 is forced by their *Needs* lines.

**Research link:** 8.4 and 8.5 are the main theorems of Abramovich–Temkin (2019), which extend the weak factorization theorem of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003, 2009) to quasi-excellent schemes; Layers 1–4 are Abramovich–Temkin (2017, 2018); Bittner (2004) uses 8.5. Rests on the README's sources, read at the locators above, and on its Downstream consumers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The last Check of 8.4 asserts that base change by any field extension of ℚ is an arrow of `Bl_rs`; the base change need not be Noetherian

   The Check (8.4, last item, line 1404) says "Base change by a field extension `ℚ ⊆ L` is regular and surjective:
   the factorization of `(X₂ ⊗ L, I ⊗ L, D₂ ⊗ L)` is the base change of that of `(X₂, I, D₂)`", for an arbitrary
   object and an arbitrary L. An implementer who turns it into a test of 8.4 has a statement about an object that
   does not exist. Take `X₂ = Spec ℚ̄`, `I = O`, `D₂ = ∅`, an object of `Bl_rs` (a field of characteristic zero),
   and `L = ℚ̄`: the spectrum of `ℚ̄ ⊗_ℚ ℚ̄` is the profinite set `Gal(ℚ̄/ℚ)`, so the ring has infinitely many
   minimal primes and is not Noetherian; `X₂ ⊗ L` is not an object of `Bl_rs` (0.4 asks for a Noetherian
   quasi-excellent scheme), `X₂ ⊗ L → X₂` is no arrow, and 8.4 assigns it no factorization. The same happens for
   two extensions of infinite transcendence degree. The smallest change is a clause: "…, when `X₂ ⊗ L` is again
   Noetherian and quasi-excellent (for instance X₂ of finite type over ℚ, or L finitely generated over ℚ), is
   regular and surjective: …". On the witness, neither case applies, and the Check no longer speaks of it; for
   `X₂ = ℙ²_ℚ` it reads as before. The Summary's second headline and 8.4 itself already carry the hypothesis
   ("regular surjective morphism `X₂′ → X₂` of Noetherian quasi-excellent schemes"), so no stated result changes.

One finding (S01, P2: a Check of 8.4 that is false as quantified; a one-clause repair), two small corrections
and two format notes. Every round-1 remark is repaired at this head, and no repair introduced an error. The
whole README (1724 lines) and the whole `Suggested.lean` (158 lines) were read. No Lean was run in this
pass; the elaborated types of the five declarations, as supplied with this head, were compared by hand with
the README statements, and nothing differs.

## Round 1: each remark at this head

| Round-1 remark | State | Witness at this head |
|---|---|---|
| pass a, C01 (U-admissible blow-ups attributed to a section that does not define them) | repaired | 0.2 now defines the notion in place ("the blow-up along a coherent ideal whose zero locus is disjoint from U, the notion of AdicCoefficientsAndComparisonsPartII §0.6"); that section on main has "U-admissible blow-up S′ → S (centre disjoint from U, cut out by a finite-type ideal)". The contracts keep SchemeAndStackFoundations §4.12 for `modification_domination` only. |
| pass a, C02 (Check of 0.3 attributed to a Check with another boundary) | repaired | 0.3, first Check: "the parameters cutting out the two branches of D are unit multiples of x and y, and neither cuts out `V(y − x²)`. With the boundary `V(y)` alone it fails as well, `y − x²` and y having the same class in `m/m²`". Recomputed: the subsets of `{xe, ye′}` cut out X, `V(x)`, `V(y)` and the origin, never the parabola; and `ȳ·c`, `ȳ` are dependent in `m/m²`. |
| pass a, C03 (7.3 applied 0.4 to an object outside 0.4) | repaired | 7.3: "chains as in the second notion of 0.4, read without the quasi-excellence of X₂, with `D₂ = X₂ ∖ U_{X₂}` the toroidal boundary and with the toroidal blow-ups (normalized blow-ups) of X₂ along toroidal ideals `J_i`". The open of 0.4 is then `U_{X₂}`, where toroidal ideals are the unit ideal. |
| pass a, C04 (6.3 identified an open of `B_I` with a construction made only over a field) | repaired | 6.3: "for X₂ locally of finite type over a field it is the construction of SchemeAndStackFoundations §5.5 … a comparison that no route here uses"; §5.5 is gone from the *Needs* of 6.3 and from the Dependencies of Layer 6. |
| pass a, C05 (Part II of WeightedBlowUps misdescribed) | repaired | Downstream consumers: "Weak factorization of orbifolds … is a consumer that no roadmap states." |
| pass a, C06 (a Check of 6.1 with no witness) | repaired | 6.1, third Check now computes: a non-fixed x has limits in `P(E_{b_min(x)})` and `P(E_{b_max(x)})`, so `F ≺ F′` gives `χ(F) < χ(F′)`. Recomputed on `B_I`, `I = (x, y)`: `X₁ ≺ F ≺ X₂` with χ = 0, 1, 2. |
| pass a, N01 ("proper toroidal birational map") | repaired | 7.2: "a toroidal birational map (ToroidalEmbeddings §4.5; the properness … follows for varieties, as noted there)"; the Summary has no "proper" there. |
| pass a, N02 (toroidalization attributed to one roadmap) | repaired | Scope: "toroidalization of morphisms (AdicCoefficientsAndComparisonsPartII §6.1) and its classical forms with semistable reduction (ToroidalSemistableReduction)". |
| pass a, N03 and pass b, N01 (singular locus "over" `P((E_I)₁)`) | repaired | 6.4: "which lies in `B_I ∩ P((E_I)₁)`, the complement of the regular `(B_I)^{ss}_0 ∪ (B_I)^{ss}_2`". Recomputed: `B ∖ (ss_0 ∪ ss_2) = B ∩ P(E₁ ⊕ E₂) ∩ P(E₀ ⊕ E₁) = B ∩ P(E₁)`. |
| pass b, C01 (the plan's `needs` sentences asked for less than the contracts) | repaired | The three `needs` of `design/plan.json` now carry "projective birational … projectively the identity outside Z ∪ Sing(X)", "centres over D ∪ V(I) … actions of 𝔾_a^k and of tori", and Kato's hypotheses with both cases; each agrees with its README contract, slug for slug. |
| pass b, C02 (`modification_domination` with U unbound) | repaired | Contract: "for every open U of a Noetherian integral scheme over which a modification is an isomorphism, the modification is dominated by a U-admissible blow-up"; route of 8.5: "with the open prescribed". See C01 below for the one case this wording still leaves open (U not dense). |
| pass b, N02 (6.1 states an equivalence, the locator one direction) | withdrawn | The repair's dispute is right: akmw2002 lines 905–907, Lemma 2.4.1, states the converse as well ("Conversely, suppose B is collapsible…"). No change is needed. |
| pass b, N03 (6.2 close to its source's wording) | repaired | 6.2 closes "Such a B is *regular* when it is a regular scheme on which `D_B` … and it *respects* U when …"; set beside abramovich-temkin2019 lines 986–990, the order of the clauses and the wording are the README's own. |

## C01 — The route of 8.5 dominates the graph by a U-admissible blow-up without saying that U may be taken dense

8.5 is stated for any open U on which φ is an isomorphism, the empty one included, and its route (lines
1413–1417) starts "dominate `Γ → X₂` by a φ(U)-admissible blow-up `Z₂ → Γ` of X₂". With the definition of 0.2
(a coherent ideal whose zero locus misses U) and U empty or not dense in a component, the zero ideal on that
component is admissible, its blow-up is empty there, and the empty scheme dominates every modification; the
later steps (0.2, composites, which ask for nonzero ideals; the resolution of `Z₁`) then have nothing
birational to work with. The theorem is not affected: 0.4 already says that U lies in the dense source
`U ∪ U₁` of a representative and that respecting the larger open respects U. One sentence at the head of the
route would close it: "Replace U by the source of a representative containing it (0.1, 0.4), so that U is
dense." The contract line for SchemeAndStackFoundations §4.12 could say "dense open" for the same reason.

## C02 — The Examples of Layer 8 offer "regular schemes over a discrete valuation ring of characteristic zero"

In the Examples after 8.5 (line 1454) the phrase covers `ℤ_p`, a discrete valuation ring of characteristic
zero whose schemes with a nonempty special fibre are not ℚ-schemes, so 8.5 does not apply to them; the Scope
section itself lists mixed characteristic as not treated. "of residue characteristic zero" (for instance
`ℚ⟦t⟧`) says what is meant. The Examples of Layer 7, which are in mixed characteristic on purpose, are right as
they stand.

## N01 — 0.1 claims the composite of two proper birational maps only when one is a morphism or over a proper base; it is proper birational in general for reduced separated Noetherian schemes (the image of `Γ₁ ×_{X₂} Γ₂` in `X₁ × X₃` is closed, contains the graph closure, and a closed subscheme dominated by a scheme proper over `X₁` is proper over it). The text is true as it stands; the general statement would spare 0.4 and 8.5 the case distinction.

## N02 — 1.4 cites Włodarczyk 2009, Definition 1.1.2, for the opens `X₋`, `X₊`; that definition (wlodarczyk2009 line 118) is the existence of the two limits, which is what the README's sentence uses, and the opens come after it. "Definitions 1.1.2 and following" would be exact.

## The adversarial pass: record

Declarations of `Suggested.lean` (one namespace, no `variable` block, every binder in the declaration's own
signature).

| Declaration | Context | Instances tried and values | Result |
|---|---|---|---|
| `IsProperBirational φ` (0.1) | `{X Y : Scheme.{u}} (φ : X.PartialIso Y)` | Two distinct discrete valuation rings R, R′ of one field K, `φ` the identity of `Spec K`: the image of `R ⊗ R′ → K` is `RR′ = K`, Γ = `Spec K`, not closed over `Spec R`: false, as wanted. `𝔸¹ ⊂ ℙ¹`: Γ the graph, an open immersion into `ℙ¹`: false. Identity of a separated X: the diagonal: true. Quasi-compactness of `U₁ → X₁ × X₂`: graph (closed, X₂ separated) followed by a base change of `U₁ ⊆ X₁` (X₁ locally Noetherian): the image is the reduced closure | as 0.1 |
| `IsBlowupAlongRegularCentre f S` (0.2, 0.4) | `{V W} (f : V ⟶ W) (S : Set W)` | Unit ideal: empty support, f an isomorphism. Zero ideal on a component C of `X ⊔ C`: `Z.subscheme = C` regular, support C disjoint from the image of X, blow-up X: passes here, excluded by `isDominant` | as README |
| `WeakFactorization φ` (0.4) | fields as listed | `l = 0`: `first`, `last`, `ι_first`, `ι_last` make φ extend to an isomorphism. Chain `X → X ⊔ C ← X`: `ι` into `X ⊔ C` has range X, not dense: `isDominant` fails. Step: centre in the target, disjoint from `range ι` of the target, in both disjuncts | as 0.4 with `U = U₁` |
| `WeakFactorization.IsProjectivityIndex F i₀` (0.4) | `{φ} (F) (i₀)` | `i = 0`: `J = ⊤`. Cremona, `l = 2`, `i₀ = 1`: `V₁` the blow-up of three points of either plane, supports off the torus. The two equations fix the morphisms to X₁, X₂ on the dense U, hence everywhere (targets separated, sources reduced) | as 0.4 |
| `exists_weakFactorization` (8.5) | six instances, `hX₁`, `hX₂` (G-ring and open regular loci of finite type algebras on every affine open, `B : Type u`), `hℚ₁`, `hℚ₂`, `φ`, `hφ` | Empty schemes: `l = 0`. Dimension ≤ 1: the dimension inequality gives residue fields of the fibre points algebraic over the base point, so `Γ → X_i` is quasi-finite, finite, an isomorphism: `l = 0`. Cremona over ℚ: `l = 2`, `i₀ = 1`. Route recomputed with U the dense source: `Γ_U = Γ_{φ(U)}`, `Z₂`, `Z₁`, R blow-ups of both ends, 8.4 with `D₂ = ∅` twice, index at R. The conclusion names the roadmap's objects | true as typed, at the README's generality |

Targets and Checks of the README.

| Statement | Instances tried and values | Result |
|---|---|---|
| 0.1 representatives and opens | `φ(U ∩ U₁)` is dense in `φ(U)`, hence in its open `φ(U) ∩ U₂`; the two inverses agree there. Doubled origin: both origins go to 0 | holds; negative control right |
| 0.1 composition | `X₁ ×_{X₂} Γ₂ ⊆ X₁ × X₃` closed (base change of `Γ₂ ⊆ X₂ × X₃`); general case computed (N01) | holds |
| 0.2 blow-ups through a modification | two maps `Bl → Z` over X agree on a dense open, Z separated over X: needs Z integral, which "birational" gives | holds |
| 0.2 ideal without invertible factors | `F = M·I`, `codim V(I) ≥ 2`: `F^∨ = M⁻¹`, trace ideal `F^∨F = I`; flat pull-back keeps the codimension; `(x², xy) = (x)(x, y)` | holds |
| 0.3 strict versus étale-local | descent of the two conditions (containment of ideals, independence in `m/m²`) along `O_{X,z} → O_{X′,z′}`; nodal cubic: `uv = y² − x²(1 + x)` for `u = y − xs`, `v = y + xs`; last-index argument: regular centres of a two-dimensional regular local scheme are ∅, a curve (isomorphism), the point | hold |
| 0.4 second notion in the first sense | `i₀ = 0`: `V₀ = X₁` with the unit ideal, every `V_i` a blow-up of X₂ along `J_i` | holds |
| 0.4 Check 3 | closure of the diagonal of the doubled line is `X ×_{𝔸¹} X`, four origins; fibre over one origin has two points with a common generization | holds |
| 1.2 fixed points | `μ₂` on `ℤ[x]`, x odd: coinvariant ideal `(x)`; `V(2x) = V(2) ∪ V(x)` singular at `(2, x)`. abramovich-temkin2018 line 1226 states regularity for `X^G`; applied to H it gives every `X^H` | holds |
| 1.3 Checks | trivial grading of k: degrees of units `{0}`, not of finite index, not periodic in the sense of WeightedBlowUps §0.5, quotient geometric | holds |
| 1.4 formula and Checks | weight 1 on `𝔸¹`: `X₋ = ∅`, `X₊ = 𝔸¹ ∖ 0`. Weights `(1, 1, −1)`: limit at 0 exists iff `z₃ = 0`; `X₋ = {z₃ ≠ 0}`, invariants `z₁z₃, z₂z₃`; `{0}⁺ = {z₃ = 0}` | holds |
| 2.2 | lemma read at abramovich-temkin2018 lines 1524–1538: (ii) ⇔ (iii) ⇔ (iv), (i) ⇒ them ⇒ (v), reduced fibres give (v) ⇒ (iii). `x ↦ x²`: stabilizers trivial above, `μ₂` below. `B = A ⊕ K/A`: `B ⊗ k = k`, `Ω ⊗ k = (K/A) ⊗ k = 0`, `X′^{𝔾_m} = Spec A` | holds |
| 2.3 (i), (ii) and Check 3 | theorem read at lines 1634–1643. `k[x]/(x²)`: `H₁(L) = xA·e`, weight of `x·e` is 3, of e is 2; `{x ≠ 0} ⊆ 𝔸²` with weights `(1, −1)`: the orbit `{y = 0, x ≠ 0}` is special above, not below, so (ii) does not apply | holds |
| 3.3 Checks | `(1, 1, −1, −1)`: `M₀ = {a + b = c + d}` generated by `xz, xw, yz, yw`, `uv = st`. Torsion of `M^gp/M₀^gp` embeds in that of L | hold |
| 3.5 Check 1 | weights `(1, −1)`: limit at ∞ exists iff `x = 0`, `X₊ = {x ≠ 0}`, `k[x, x⁻¹, y]₀ = k[xy]` | holds |
| 4.1, 4.3, 4.4 | `(1, 1, −1)`: `I_1 = (x, y)`, `I_{−1} = (z)`, `σ⁰ = {1, 1, −1, −1}`. `B_Z`: chart `A[I/f][s/f]`, fibre coordinate of weight 1, zero section the strict transform of `X × 0`; `I_{−1} = 0`. Free on a dense strongly equivariant open: every `A_l` invertible there, so full | hold |
| 5.1 inclusion criterion | both directions with `x ∈ ss_a ⇔ b_min ≤ a ≤ b_max`: a point with coordinates in `E_{a_min}` and `E_a`, `a₁ ≤ a < a₂`, lies in `ss_{a₁} ∖ ss_{a₂}`. Weights 0, 2: `ss_1 = {T₀T₂ ≠ 0} ⊆ ss_2 = {T₂ ≠ 0}` with `E_1 = 0` | holds |
| 5.2 | `(B^{ss}_{a_i})₊`: limit at ∞ stays semistable iff `b_max = a_i`; removing gives `b_min ≤ a_i < b_max = B^{ss}_{a_i+1}` under 4.2.2. Generic point of a component meeting both ends has `b_min = a₀`, `b_max = a_m`. Counterexamples to the source's two "precisely when" recomputed (Source issues) | holds |
| 6.1 toric model | `v₀ = r₃ − r₁ − r₂`: weights `(−1, −1, 1)`, `X₋ = {z₁ ≠ 0 or z₂ ≠ 0}`, quotient the star subdivision (upper boundary) | holds, same orientation as 1.4 and 6.2 |
| 6.2 comparison | `B°₋ = {b_min = a₀ < b_max} = B^{ss}_{a₀+1}`; pieces of Definition 2.4.2 equal `{b_min ≤ a_i ≤ b_max}` with the README's `F^±` | holds |
| 6.3 | `I_B(2)` generated by `I·T₀², T₀T₁, T₁²`; `{0} × X₂ = {T₁ = 0}`; `ss_0` the chart where I generates, fibre coordinate `s/f`, a section of `O(E)`, so the total space of `I·O_{X₁}`; for `I = (x, y)` the normal bundle of the strict transform is `O(−E)`; invariants of `ρ_1` are `O[T₀T₁]`, quotient X₂; exceptional divisor `P(C ⊕ 1) = ℙ²` meets X₁ in E | holds |
| 6.4 | `π_*J̃(n)` has weights in `[0, 2n]`, Ẽ in `[0, 2n + 2]`; `I = O`: `n = 0`, `d = 1` | holds |
| 6.5 Check | walls 0, 2: `m = 1`, `W_{0+} = W_{1−} = X₂′`, no interior wall | holds |
| 7.1 | `dim O_{x′} − dim O_{x′}/I_xO_{x′} = dim O_x − dim O_x/I_x` by flatness | holds |
| 7.2 Check 1 | stars at `e₁ + e₂`, `−e₁`, `−e₂`, and at `−e₁ − e₂`, `e₁`, `e₂`: the six rays `±e₁, ±e₂, ±(e₁ + e₂)` both times | holds |
| 8.1 | over U, `B = ℙ¹_U`, the action `t·[T₀ : T₁] = [T₀ : tT₁]` is unchanged by the re-embeddings, semistable locus at an interior wall `𝔾_{m,U}`, free | holds |
| 8.2 Check | chart `a = x/s`, `b = y/s`, `t = s`: weights `(−1, −1, 1)`, sum −1, `σ⁰ = {−1, −1, 1, 1}`, `(a, b)²t² ∩ ℚ[x, y] = (x, y)²`; `W_{1+} = {t ≠ 0}/𝔾_m = 𝔸²`, `W_{1−} = Bl₀𝔸²`; in the chamber the orbit `{a = b = 0, t ≠ 0}` is free | holds |
| 8.4 route | a centre with normal crossings with `D ∪ E` has them with D; strata closures of the snc `D^can` have them with its sub-divisor, the preimage of `D₂` | holds |
| 8.4 Check 4 | `Spec ℚ̄`, `L = ℚ̄` | fails: S01 |
| 8.5 Checks and Examples | Cremona `l = 2`, `i₀ = 1` and `l = 6`, `i₀ = 3`; small resolutions of the quadric cone: the blow-up of the vertex is the blow-up of the exceptional curve of either | hold; C02 for the fourth example |

## Dependency check

```
depcheck: 50 roadmaps, 205 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The roadmap stands in the merge order directly after
ToricWeakFactorization, its last supplier.

## Verified sound

- **Declarations read: 5** (four definitions with real bodies, one theorem with the file's only `sorry`). No
  `set_option`, `lemma`, placeholder, sorry'd data or line over 100 characters; imports are single modules. No
  padding: each definition is used by the theorem. The elaborated types show the six instances and four
  hypotheses of `exists_weakFactorization` in its own signature.
- **Headline theorems: 4** (8.5; 8.4; 7.2 with 7.3; 4.4 with 3.3), and Luna's lemma 2.3. 8.5 is stated; the
  module docstring names the others with the carrier each lacks. At the pins: no normal crossings divisor, no
  regular morphism of schemes (Tau Ceti has `TauCeti.Excellence.RegularAlgebraMap`, for rings), no log
  structure, no quasi-excellence predicate for schemes; Mathlib's `AlgebraicGeometry.Scheme.PartialIso` is in
  `Mathlib.AlgebraicGeometry.Birational.Birational`. Nothing in Tau Ceti's birational, blow-up or
  modification modules states a proper birational map or a weak factorization.
- **Targets read: 35** sections 0.1–8.5 with every Check, the Conventions, consumers, scope and contracts.
- **Locators opened in this pass: 26** (abramovich-temkin2019: §1.2 conditions (2)–(5), Theorem 1.2.1,
  Definitions 1.3.1, 1.3.2, §1.6, Lemma 4.1.2 (3), (4), Lemma 4.2.1, Assumptions 4.2.2, 4.2.3, Remark 4.2.4,
  §4.3, Proposition 4.4.1; abramovich-temkin2018: Proposition 5.1.16, §5.5.1, Lemma 5.5.2, §5.5.3, Remark
  5.5.4, Theorem 5.6.4; akmw2002: Lemma 2.4.1; wlodarczyk2000: Definitions 2, 4; wlodarczyk2003: 0.0.1;
  wlodarczyk2009: Theorem 0.0.1, Definition 1.1.2; luna1973: II §2). The three that round 1 left unlocated
  (wlodarczyk2000, wlodarczyk2003, luna1973) are where the README puts them.
- **Checks recomputed: about 40**, listed above; one fails (S01).
- **Sibling citations:** the resolver finds every cross-roadmap citation of the README on main or at an
  open head; read in this pass: AdicCoefficientsAndComparisonsPartII §0.6, SchemeAndStackFoundations §4.12,
  WeightedBlowUps §0.5 (open head), ResolutionOfSingularitiesCharacteristicZero §§7.0–7.7 (headings, and
  §7.7's statement). No open pull request drops an id this README cites.
- **Gaps: 3**, the same slugs in the plan and under the supplier's subsection of the contracts, each with a
  named supplier, each `needs` now with its hypotheses. §§7.6, 7.7 of the supplier on main do not contain the
  resolution of pairs with a boundary or the principalization of triples; CrystallineCohomology's README has no
  statement on completed local rings of log regular schemes.
- **Ownership.** Searched by object in Tau Ceti and through the overlap lists: the closest roadmaps
  (ToroidalEmbeddings, ToricWeakFactorization, WeightedBlowUps, ToroidalSemistableReduction) are cited as
  suppliers or excluded by name; no declaration of `Suggested.lean` has a same-name hit in the libraries.
- **Policy.** The pull request changes only the package folder. No pull-request number, process word, machine
  path or source line number in the README or the docstrings; no algorithm.

Source independence: 11 passages compared with 4 sources (0.1, 0.4, 1.2, 2.2, 2.3, 5.1, 5.2, 6.1, 6.2 and two docstrings of `Suggested.lean`, against abramovich-temkin2019, abramovich-temkin2018, akmw2002, wlodarczyk2009), none shared beyond formulas, standard names and lists of conditions; largest share abramovich-temkin2019, 35 of about 122 locators; contents compared with abramovich-temkin2019 (sections 1–6 and Appendix A): independent. Its §3 is Layer 7, its §4 with Appendix A and §5.1 Layers 5–6, its §§5.2–5.4 with §1.6 Layer 8, in another order and with other divisions; Layers 1–4 come from two other papers; the order 8.1 → 8.2 → 8.3 → 8.4 and 5.1 → 5.2 is forced by their *Needs* lines.

Research link: 8.4 and 8.5 are the main theorems of Abramovich–Temkin (2019), which extend the weak factorization theorem of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003, 2009) to quasi-excellent schemes; Layers 1–4 are Abramovich–Temkin (2017, 2018); Bittner (2004) uses 8.5. Rests on the README's sources, read at the locators above, and on its Downstream consumers.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean command belongs to this pass; the types compared are those supplied
  with this head.
- abramovich-temkin2019 §§5.3.4–5.3.6: the README's example for 8.2 was recomputed, the source's text there was
  not reread in this pass, so the phrase "as corrected here" rests on round 1's reading.
- The three Abramovich–Temkin papers were read as arXiv texts, the numbering the README says it cites; the
  published versions are not held.
- The inner steps of the longer routes (the homogeneous form of Kato's description in 3.2, the threshold
  theorem of 4.4, the `𝔾_a^k` argument of 8.3) and the statements of ToroidalEmbeddings and
  ToricWeakFactorization behind 7.2, 7.3, 8.2 and 8.3 were compared by statement, not reproved.

## Source issues

- **Error** in abramovich-temkin2019 at Lemma 4.2.1 (1) (abramovich-temkin2019 line 925): the source says the semistable locus of B is nonempty precisely between its extreme walls; it should assume every component meets both extreme summands (two fixed points of weights 0 and 2 have none at 1); affects nothing.
- **Error** in abramovich-temkin2019 at Lemma 4.2.1 (3) (abramovich-temkin2019 line 929): the source says the inclusion of semistable loci holds precisely when B misses the intermediate summands; it should say "if" (an orbit closure from weight 0 to 4 with a fixed point of weight 2); affects nothing.
- **Misprint** in abramovich-temkin2019 at §1.6 (abramovich-temkin2019 line 189): the source says a blow-up of an ideal of the first scheme maps to the second and factors through the first; it should be a blow-up of the second scheme factoring through the first; affects nothing.

## For the human reviewers

- **Licence.** The manifest records akmw2002 as read on the page of its second author, in the journal's typesetting (`sources.toml`, its `version_note`), with class `author-page`.
- **Not tested.** abramovich-temkin2019 was read as arXiv v1 only; the README departs from it in 5.2, 8.2 and 8.3, and whether the published text already agrees was not checked (`sources.toml`, its `version_note`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "39a98c57aa0416a68e089f7baaaabe7a7aa2abdb", "job": "RT-WeakFactorizationOfBirationalMaps~2b", "model": "fable", "worker": "chris-x26"} -->
