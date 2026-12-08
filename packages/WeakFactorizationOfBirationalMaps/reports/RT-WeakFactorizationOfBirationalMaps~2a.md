<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/28031#issuecomment-7531601416 -->
Red team round 2 pass a (claude) of 39a98c5

Verdict: needs_changes

**Source independence:** 16 passages compared with 4 sources (0.1, 0.4, 2.1, 2.2, 2.3, 3.3, 3.4, 4.3 twice, 4.4, 6.1 twice, 7.3, 8.1, the route of 8.5, and the docstring of `IsProperBirational`), none shared beyond formulas, standard names and lists of conclusions of a theorem; the closest are the definition of the toroidal quotient in 3.3 (nine consecutive words, abramovich-temkin2017 line 852) and the conclusions (i)–(v) of the second item of 4.4, which keep the order of the source's theorem in shorter words; largest share abramovich-temkin2019, 35 of about 122 locators; contents compared with abramovich-temkin2019 (sections 1–6 and Appendix A): independent. Its §3 is Layer 7 and comes after its §4 (Layers 5 and 6, which also take Appendix A, its §5.1 and the cobordisms of Abramovich–Karu–Matsuki–Włodarczyk §2); its §2 is spread over Layer 0 and the gaps; Layer 8 keeps the order of its §§5.2–5.4, which the lines 8.1 → 8.2 → 8.3 → 8.4 force; Layers 1–4 come from two other papers.

**Research link:** 8.5 and 8.4 are the weak factorization theorem of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003, 2009) in the functorial form of Abramovich–Temkin (2019) for quasi-excellent ℚ-schemes; Layers 1–4 are Abramovich–Temkin (2017, 2018); Bittner (2004) uses 8.5 to present the Grothendieck ring of varieties. Rests on the README's sources and consumers, read at their locators.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Three stated results speak of taut, loose and potentially taut or loose actions, which the roadmap never defines

   An implementer cannot state these targets, and a reader is likely to take "the action is taut" to mean
   "the quotient is taut", which makes the first of them circular. The README defines taut and loose only for
   a toroidal *quotient* (3.3, lines 671–672: U strongly equivariant; `V = U⫽G`). The notions for *actions* are
   used in the first item of 3.3 (line 679, "the quotient is taut or loose exactly when the action is"), in the
   third item of 4.2 (line 810, "taut or loose if the action on (X, D) is") and in the torifying property of 4.3
   (line 826, "potentially taut or loose actions become taut or loose"); a search of the README for "taut" and
   "loose" finds these six lines and no definition, and ToroidalEmbeddings does not have the words. The source
   defines them separately (abramovich-temkin2017 lines 914–923 and 1128–1139, its §§3.3.8 and 3.4.3): for a
   toroidal action with `φ_x : M̄_{X,x} → L_x` the grading of 3.1, the action is taut at x when `Ker φ_x`
   contains an element lying in no proper face of `M̄_{X,x}`, and loose at x when `(Ker φ_x)^gp = Ker(φ_x^gp)`;
   a simple action is potentially taut or loose at x when the toroidal action obtained by enlarging the
   boundary (3.4) is. The smallest repair is to add these two definitions to 3.3 (the potential form to 3.4)
   with their locators. Tested on the README's own example: for weights `(1, −1)` on `(𝔸², V(xy))`,
   `φ(a, b) = a − b` and the kernel contains `(1, 1)`, so the action is taut, as the Check of 3.3 says of the
   quotient. A negative control that would make a useful Check: for weights `(1, 1)` on `(𝔸², V(xy))` the
   kernel is 0 while `Ker(φ^gp) = ℤ(1, −1)`, so the action is neither taut nor loose, and indeed the quotient
   is a point while `U⫽G = Spec k[x/y, y/x] = 𝔾_m`. No target of Layers 5–8 uses these clauses, so dropping the
   three clauses is the other consistent repair; the author chooses.

2. **F02** (P2) "Blow-ups through a modification" in 0.2 is false for a non-reduced Z; it needs Z integral

   The item (0.2, lines 198–201) is stated for X integral and "a proper birational morphism `Z → X`", and the
   roadmap's own notion of modification, Tau Ceti's `TauCeti.AlgebraicGeometry.IsModification` (proper, an
   isomorphism over a dense open with dense preimage; cited in 0.1), does not make Z reduced. Counterexample:
   X = Spec A integral of dimension at least one, p a closed point, `Z = Spec(A ⊕ κ(p)ε)` with `ε² = 0`, the
   scheme X with an embedded point at p. `Z → X` is finite, an isomorphism over `X ∖ {p}`, with dense
   preimage. Take I the unit ideal: `Bl_I X = X → X` factors through Z by the closed immersion `X = Z_red → Z`,
   but `Bl_{I·O_Z} Z = Z`, and `X → Z` is not an isomorphism. The step of the route that fails is "the
   universal property of `Bl_I X` gives the inverse": that the composite `Bl_{I·O_Z} Z → Bl_I X → Z` is the
   structure map is deduced from agreement on a dense open, which needs the source reduced. With Z integral the
   route is complete (two maps to Z over X from a reduced scheme, agreeing on a dense open, Z separated over
   X). Every use in the roadmap has Z integral (`W_i` and `W^tor_{i±}` in 8.3, `Z₂` in 8.5), so the smallest
   repair is the word: "factors through a proper birational morphism `Z → X` with Z integral". The same
   hypothesis is silent in the source (Source issues).

Two findings (both P2), one small correction and two format notes. Every repair of round 1 is in place
and none introduced an error. The whole README (1724 lines) and the whole `Suggested.lean` (158 lines)
were read. No Lean was run in this pass (it is read-only); the elaborated types of the five declarations
supplied with the review were compared with the README statements, and nothing differs.

Source independence: 16 passages compared with 4 sources (0.1, 0.4, 2.1, 2.2, 2.3, 3.3, 3.4, 4.3 twice, 4.4, 6.1 twice, 7.3, 8.1, the route of 8.5, and the docstring of `IsProperBirational`), none shared beyond formulas, standard names and lists of conclusions of a theorem; the closest are the definition of the toroidal quotient in 3.3 (nine consecutive words, abramovich-temkin2017 line 852) and the conclusions (i)–(v) of the second item of 4.4, which keep the order of the source's theorem in shorter words; largest share abramovich-temkin2019, 35 of about 122 locators; contents compared with abramovich-temkin2019 (sections 1–6 and Appendix A): independent. Its §3 is Layer 7 and comes after its §4 (Layers 5 and 6, which also take Appendix A, its §5.1 and the cobordisms of Abramovich–Karu–Matsuki–Włodarczyk §2); its §2 is spread over Layer 0 and the gaps; Layer 8 keeps the order of its §§5.2–5.4, which the lines 8.1 → 8.2 → 8.3 → 8.4 force; Layers 1–4 come from two other papers.

Research link: 8.5 and 8.4 are the weak factorization theorem of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003, 2009) in the functorial form of Abramovich–Temkin (2019) for quasi-excellent ℚ-schemes; Layers 1–4 are Abramovich–Temkin (2017, 2018); Bittner (2004) uses 8.5 to present the Grothendieck ring of varieties. Rests on the README's sources and consumers, read at their locators.

## Round 1: the repairs, item by item

| Item of round 1 | State at this head | Witness |
|---|---|---|
| pass a C01 (U-admissible blow-ups attributed to a section that does not define them) | repaired | 0.2 now reads "the blow-up along a coherent ideal whose zero locus is disjoint from U, the notion of AdicCoefficientsAndComparisonsPartII §0.6"; that section on main has "a U-admissible blow-up S′ → S (centre disjoint from U, cut out by a finite-type ideal)"; the contract of SchemeAndStackFoundations §4.12 keeps only `modification_domination` |
| pass a C02 (Check of 0.3 attributed to a Check with another boundary) | repaired | "the parameters cutting out the two branches of D are unit multiples of x and y, and neither cuts out `V(y − x²)`. With the boundary `V(y)` alone it fails as well"; recomputed: the classes of x, y in `m/(m² + (y − x²))` are dependent; the supplier's Check has `H = {y = 0}` |
| pass a C03 (objects of `TorFact_rs`) | repaired | 7.3: "chains as in the second notion of 0.4, read without the quasi-excellence of X₂, with `D₂ = X₂ ∖ U_{X₂}` … toroidal blow-ups (normalized blow-ups) of X₂ along toroidal ideals `J_i`" |
| pass a C04 (6.3 and a construction made over a field) | repaired | 6.3: "for X₂ locally of finite type over a field it is the construction of SchemeAndStackFoundations §5.5 … a comparison that no route here uses"; §5.5 is gone from the *Needs* of 6.3 |
| pass a C05 (Part II of WeightedBlowUps) | repaired | consumers: "Weak factorization of orbifolds … is a consumer that no roadmap states" |
| pass a C06 (a Check with no cobordism) | repaired | 6.1, third Check, now computes `χ(F) = b_min(x) < b_max(x) = χ(F′)` on the cobordisms of 6.2; recomputed on `B_I`, `I = (x, y)` |
| pass a N01 ("proper toroidal birational map") | repaired | 7.2 and the Summary say "toroidal birational map"; ToroidalEmbeddings §4.5 at its open head defines exactly that, by a toroidal scheme with toroidal modifications to both |
| pass a N02 (toroidalization) | repaired | scope: "toroidalization of morphisms (AdicCoefficientsAndComparisonsPartII §6.1) and its classical forms with semistable reduction (ToroidalSemistableReduction)" |
| pass a N03 and pass b N01 (singular locus of `B_I`) | repaired | 6.4: "which lies in `B_I ∩ P((E_I)₁)`, the complement of the regular `(B_I)^{ss}_0 ∪ (B_I)^{ss}_2`" |
| pass b C01 (the `needs` sentences of the plan) | repaired | the three `needs` of `design/plan.json` now carry "projectively the identity outside Z ∪ Sing(X)", "centres over D ∪ V(I)" with tori, and Kato's hypotheses with both cases; each agrees with its README contract |
| pass b C02 (domination with the open prescribed) | repaired | contract: "for every open U of a Noetherian integral scheme over which a modification is an isomorphism, the modification is dominated by a U-admissible blow-up"; the route of 8.5 names the two opens |
| pass b N02 (equivalence in 6.1) | not changed, rightly | akmw2002 lines 905–907: Lemma 2.4.1 states both directions, so the locator supports the equivalence |
| pass b N03 (wording of 6.2) | repaired | the closing clauses of 6.2 are reordered and reworded; the longest run shared with abramovich-temkin2019 lines 986–990 is now under six words |

No repair introduced an error: the new sentences of 0.2, 0.3, 6.1, 6.3, 6.4, 7.2, 7.3 and 8.5 were each
recomputed (table below).

## C01 — Five further terms of Layers 3 and 4 are used in statements without a definition

A reader who does not hold Abramovich–Temkin 2017 cannot read the hypotheses in which they occur; none
changes a result once the source's meaning is supplied. They are: "strictly local" action (3.2, lines 657
and 665; 3.4, lines 713–724; 8.2 only explains it in passing as "closed orbit O a point"; the source,
abramovich-temkin2017 line 586, defines it as a local action whose closed orbit is a point); the "centre C"
of a toroidal scheme (3.4, line 706; its union of closed strata, source §2.3.6, a word ToroidalEmbeddings
does not have); a "sharp central equivariant chart" (3.2, line 657; ToroidalEmbeddings §2.3 has central
charts, not sharp ones); the "reduced image" of a multiset of characters (3.4, line 713, and 4.1, line 767:
the image with the zeros removed, source line 1187); and a "locally finite coherent" multiset (4.4, line
875), where 4.1 defines only "coherent" and "locally constant". One clause each, at first use, settles them.

## N01 — `design/plan.json`, target 7.2, still reads "A proper toroidal birational map" (line 1140), while the README dropped the word; the two agree in substance, since the notion of ToroidalEmbeddings §4.5 has properness as a consequence for varieties.

## N02 — In 6.2 (line 1069) the pieces `B_{a_i}` of Abramovich–Karu–Matsuki–Włodarczyk, Definition 2.4.2, are said to be "the `B^{ss}_{a_i}` of 5.2"; computed inside `B°`, that holds at the interior walls, and at `a₀` the piece is `B^{ss}_{a₀+}` (the points with `b_min = a₀ < b_max`). Adding "for the interior walls" would say which indices are meant.

## Questions for the author

- Does the published text of Abramovich–Temkin 2019 (Algebra Number Theory 13) already take the charts of
  its §§5.3.4–5.3.6 at the walls? Only arXiv v1 is held, so "as corrected here" in 8.2 could not be
  compared with the journal version.

## Dependency check

    depcheck: 50 roadmaps, 205 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The roadmap stands in the merge order directly after
ToricWeakFactorization, its last supplier.

## Record of the adversarial pass

Declarations of `Suggested.lean` (namespace `TauCetiRoadmap.WeakFactorizationOfBirationalMaps`; no
`variable` block, every binder in the declaration's own signature).

| Declaration | Section, binders, instances | Instances tried and values | Result |
|---|---|---|---|
| `IsProperBirational` (0.1) | `{X Y : Scheme.{u}} (φ : X.PartialIso Y)`; density of source and target are fields of Mathlib's `PartialIso` | identity of a separated X: image the diagonal, proper over both. `𝔸¹ ⊂ ℙ¹`: image the graph, `Γ → ℙ¹` an open immersion, not proper: false. Empty schemes: true. Quasi-compactness of `U₁ → X₁ × X₂`: source Noetherian, target quasi-separated | agrees with 0.1 |
| `IsBlowupAlongRegularCentre` (0.2, 0.4) | `{V W} (f : V ⟶ W) (S : Set W)` | unit ideal: empty centre, `f` an isomorphism. Zero ideal on a component C of `X ⊔ C`: blow-up X, centre C, passes; excluded by `isDominant` one level up | as README |
| `WeakFactorization` (0.4) | `{X₁ X₂} (φ : X₁.PartialIso X₂)`; fields regular, Noetherian, separated, `ι`, open immersion, dominant, ends, steps | `l = 0`: `first`, `last`, `ι_first`, `ι_last` force φ to extend to an isomorphism. Step: centre in the target of the blow-up, disjoint from `range ι` of that target, in both disjuncts. Chain `X → X ⊔ C ← X`: fails only `isDominant` | agrees with 0.4 with `U = U₁` |
| `WeakFactorization.IsProjectivityIndex` (0.4) | `{φ} (F) (i₀ : Fin (F.length + 1))` | `i = 0`: `J = ⊤`. Cremona, `l = 2`: `i₀ = 1` holds (Z is the blow-up of three points of either plane). The ideal on X₂ is the unit ideal on `φ.target = φ(U₁)` | agrees with 0.4 |
| `exists_weakFactorization` (8.5) | instances `IsRegular`, `IsNoetherian`, `IsSeparated` on both; `hX_i` (G-ring and open regular locus of finite type algebras, on every affine open, `B : Type u`); `hℚ_i`; `φ`, `hφ` | route with `U = U₁`: `Γ → X₁` an isomorphism over `U₁` (graph closed, X₂ separated); `Z₂`, `Z₁`, R blow-ups of both ends with centres off `U₁` and `φ(U₁)`; 8.4 with `D₂ = ∅` applied to `(X_i, I_R, ∅)`, whose open contains `U₁`; index at R. Several components with chains of different lengths: pad with empty centres on either side of the index. Dimension ≤ 1: quasi-finite by the dimension inequality, `l = 0`. Empty schemes: `l = 0` | true as typed; generality equals the README's |

Statements and Checks of the README for which a value was computed in this pass.

| Statement | Instances tried and values | Result |
|---|---|---|
| 0.2 U-admissible (repaired) | Noetherian X: opens quasi-compact, coherent = finite type; U = X: identity only | holds |
| 0.2 blow-ups through a modification | `Z = Spec(A ⊕ κ(p)ε)`, I = O: `Bl_I X = X`, `Bl_{IO_Z} Z = Z ≠ X` | false without "Z integral": S02 |
| 0.2 ideal `I_f` | `F₁ = M·I_f`, `(O : I_f) = O` in codimension ≥ 2, so `I_f = F₁^*F₁`; `(x², xy) = (x)(x, y)` | holds |
| 0.3 simple versus étale-local for strict D | the condition is: the `t_j ∉ I_Z` are independent in `m/(m² + I_Z)`; unchanged by a faithfully flat local map with `m′/m′² = m/m² ⊗ k′` | holds |
| 0.3 Checks | `V(y − x²)`, `D = V(xy)`: ȳ = 0 in `m/(m² + I_Z)`, fails; `D = V(y)`: same; node: last non-trivial step of any factorization of `(𝔸²_ℚ, m_z, D)` blows up z | hold |
| 0.4 second notion, separated X₂ | `i₀ = 0`: `V₀ = X₁`, every `V_i` a blow-up of X₂ along `J_i`, unit on U | holds |
| 1.3 route and Check 2 | fibre ring modulo its maximal homogeneous ideal is a graded field with degree-zero part `k(y)`; trivial 𝔾_m on `Spec k`: homogeneous unit degrees `{0}`, infinite index, not periodic in the sense of WeightedBlowUps §0.5 | hold |
| 1.4 formula and Check | weights `(1, 1, −1)`: limit at 0 exists iff `z₃ = 0`; `X₋ = {z₃ ≠ 0}`, quotient `k[z₁z₃, z₂z₃]` | holds |
| 2.2 against the source | definitions as abramovich-temkin2018 lines 1518–1566; strongly equivariant maps carry special orbits to special orbits (the closed orbit of `X_y ⊗ k(y′)` lies over that of `X_y`) | holds |
| 2.3 (i), Check 3 | `k[x]/(x²)`: `H₁(L) = xA·e`, `H₁(L) ⊗ k = k·xe`, `H₁(L ⊗^L k) = k·e`, map zero, cokernel `Tor₁(k, k) = k`; weights 3 and 2 | holds |
| 3.3 taut and loose | weights `(1, −1)`: kernel ∋ `(1, 1)`, taut; weights `(1, 1)`: kernel 0, `Ker φ^gp = ℤ(1, −1)`, neither | the notions for actions are undefined: S01 |
| 3.4 signature against the source | README: nonzero characters on the image of the conormal module in `Ω_C`; source line 1237: on the log stratum; equal by the source's proof of its Theorem 3.6.11 | holds |
| 4.1 Check 2 | `(1, 1, −1)`: sum 1, add −1, `I₁ = (x, y)`, `I_{−1} = (z)`, product `(x, y)²(z)²` | holds |
| 4.3 Check 2 | chart of `B_Z` where f generates: fibre coordinate `u = s/f` of weight 1, `I₁ = (u)`, the strict transform of `X × {0}`; `X = 𝔸¹`: chart `(s, x/s)`, weights `(1, −1)` | holds; the source names the wrong divisor (Source issues) |
| 4.3 Check 3, 4.4 Check 2 | `σ⁰ = {1, 1, −2}`, `A_{−2} = 0`, ideal 0, empty blow-up; on `B_Z`, `I₁·I_{−1} = 0` | hold |
| 4.4 "free on a dense strongly equivariant open, so full" | `A^{W′}_l = A^W_l ⊗ A^{W′}_0` for `W′ ⊆ W` in the free locus, invertible there | holds (source line 1775) |
| 4.4 (v) | `I_{σ⁰}` restricts to O on V, so `((I_{σ⁰})^n)^nor` does for every n, whatever the threshold | holds |
| 5.1 loci, items 1 and 3 | semistable iff `b_min ≤ a ≤ b_max`; inclusion fails iff some `E_b ≠ 0`, `a₁ ≤ b < a₂` (take a point with coordinates in `a_min` and b) | hold |
| 5.2 items 3 and 4 | `(B^{ss}_{a_i})₊ = {b_max > a_i} = B^{ss}_{a_i+1}`; under Assumption 4.2.3 the generic point of each component has `b_min = a₀`, `b_max = a_m` | hold |
| 6.1 toric model, Check 1 | weights `(−1, −1, 1)`, `(X_Θ)₋ = {z₁ ≠ 0 or z₂ ≠ 0}`, quotient `Bl₀𝔸²`, the upper boundary | holds |
| 6.2 comparison | `B°₋ = {b_min = a₀ < b_max} = B^{ss}_{a₀+1}`; pieces of Definition 2.4.2 inside `B°` | holds; N02 |
| 6.3 graded algebra | coefficient of `T₀^jT₁^k` in degree d is `I^{max(0, d−k)}`; `X₁ = {U₁ = 0}`, the strict transform; `ss₂ = {T₁ ≠ 0}`; `ss₀`: fibre coordinate `(T₁/T₀)/f`, the total space of `I·O_{X₁}`; invariants at weight 1: `O·(T₀T₁)^d`, quotient X₂ | holds |
| 6.4 route | weight of `J̃(n)` on the zero section `X₁′` is locally constant and is 0 over U, so the preimage of `(B_I)^{ss}_0` lies in `B^{ss}_0`; `Ẽ₀` nonzero at every point; `I = O`: `n = 0`, `d = 1` | holds |
| 7.2 route | ToroidalEmbeddings §4.5 gives Z with toroidal modifications to both; ToricWeakFactorization §7.3 gives the chain with an index refining Z; Cremona: stars at `e₁ + e₂`, `−e₁`, `−e₂` | holds |
| 8.2 Check | chart `(a, b, t)`, weights `(−1, −1, 1)`, `σ⁰ = {−1, −1, 1, 1}`, invariant part of `(a, b)²(t)²` is `(x, y)²`; `W_{1+} = {t ≠ 0}⫽𝔾_m = 𝔸²`, `Y₋ = Bl₀𝔸²` | holds |
| 8.2 thresholds | a chart `W_x → Y` is not surjective, so the threshold of Y may exceed ñ; the text fixes ñ and uses normality of `W^tor_{i±}` (8.1) for the normalized blow-up | holds |
| 8.3 first item | uses 0.2 with `Z = W_i`, `W^tor_{i±}`, integral | holds with S02's hypothesis |
| 8.4 centres | permissible centres have normal crossings with the preimage of `D₂`, a union of components of the accumulated boundary; closures of strata likewise | holds |
| 8.5 Checks | Cremona `l = 2`, `i₀ = 1`; irreducible centres `l = 6`, `i₀ = 3`; quadric cone: both small resolutions blown up along their curve give the blow-up of the vertex | hold |

## Verified sound

- Declarations of `Suggested.lean` read: 5 of 5, with the module docstring. One `sorry`, in the theorem; no
  sorry'd data, `set_option`, `lemma`, placeholder or padding (each of the four definitions is used by the
  theorem). Headline theorems: 8.5 (stated); 8.4, 7.2 with 7.3, 4.4 with 3.3, and 2.3 (each named in the
  docstring with the missing carrier). Checked at the pins: no log structure, normal crossings divisor,
  quasi-excellence predicate or regular morphism of schemes in Mathlib or Tau Ceti; Tau Ceti's graded
  relative Spec (`TauCeti.AlgebraicGeometry.gradedRelativeSpec`) is for nonnegatively graded algebras, as the
  docstring says.
- README targets read: all 35 numbered sections of Layers 0–8, the Conventions, consumers, scope and
  contracts.
- Pinned declarations opened in this pass: 12 (Mathlib `AlgebraicGeometry.Scheme.PartialIso` with its
  fields and `trans`; Tau Ceti `blowupMap`, `isPullback_blowupMap_of_flat`,
  `isIso_blowupToBase_restrict_of_disjoint_support`, `isProper_blowupToBase` with its finite-type
  hypothesis, `blowupLift`, `TauCeti.AlgebraicGeometry.IsModification`, `IsModification.isIso_of_isFinite`
  with reduced source and integral normal target, `TauCeti.SchemeAction.orbit`, the graded relative Spec).
- Locators read at the source in this pass: 41 (abramovich-temkin2019: 12; abramovich-temkin2017: 15;
  abramovich-temkin2018: 6; akmw2002: 8). All support the statements they are cited for, except the gap
  recorded in S02.
- Checks and worked examples recomputed: 34, in the table; none false.
- Sibling citations opened in this pass: 22 sections in 9 roadmaps (AdicCoefficientsAndComparisonsPartII
  §§0.6, 4.2, 4.3, 6.1; SchemeAndStackFoundations §§0.21, 4.12, 4.17, 5.5 by heading and §4.12 in full;
  ResolutionOfSingularitiesCharacteristicZero §§1.3, 1.5, 7.0, 7.5, 7.6, 7.7; ToroidalEmbeddings §§2.3, 4.5
  and its section list; ToricWeakFactorization §§7.3, 7.4; WeightedBlowUps §§0.2–0.5, 4.7;
  TopologicalMirrorSymmetryForHitchinSystems for the gap `equivariant-grothendieck`; LogCalabiYauPairs
  and MixedHodgeModulesAndIrregularHodgeTheory exist as named). All exist with the cited subject.
- Gaps: the three slugs agree between `design/plan.json` and the README, each with a named supplier and
  section; §§7.5–7.7 of the supplier do not provide the functorial pair resolution or principalization
  ("No claim … that this pair construction is functorial for all regular morphisms").
- Ownership: weak factorization of birational maps, birational cobordisms, torification and relatively
  affine actions were searched by object on main and at the open heads; the only hits are
  ToricWeakFactorization, ToroidalEmbeddings, WeightedBlowUps and ToroidalSemistableReduction naming weak
  factorization of birational maps as outside their scope. No declaration of `Suggested.lean` shares a qualified name with another
  roadmap's.
- Policy: the pull request changes only the package folder; no pull-request number, process narrative,
  machine path or source line number in the README or the docstrings; no computational algorithm.

## Not verifiable

- Elaboration of `Suggested.lean`: not run in this pass; the types compared are those supplied.
- The inner steps of the long proofs restated as routes (the homogeneous form of Kato's description in 3.2,
  the threshold theorem behind 4.4, the `𝔾_a^k` argument of 8.3) were compared with the sources' statements
  and hypotheses, not rechecked line by line.
- Włodarczyk 2000, Definitions 2 and 4; Włodarczyk 2003, §§3–9 and statement 0.0.1; Włodarczyk 2009,
  Theorem 0.0.1; Bonavero; Luna, II §2; Matsuki; Bittner; Temkin 2018: not reopened in this pass (round 1
  read them); they support attributions, Checks and scope remarks.
- The published versions of the three Abramovich–Temkin papers: only the arXiv texts are held.
- The source issues that round 1 recorded and this pass did not reopen (abramovich-temkin2019 §§5.3.4–5.3.6, Lemma 4.2.1 (1)
  and (3), §5.4.1; abramovich-temkin2017 Lemma 3.2.8; akmw2002 Example 2.2.1) are not repeated below.

## Source issues

- **Gap** in abramovich-temkin2019 at Lemma 2.1.9 (arXiv v1): the source says a blow-up of an integral scheme factoring through a proper birational morphism from Z is the blow-up of Z along the pulled-back ideal; it should assume Z integral (an embedded point on Z refutes it); affects a stated result.
- **Misprint** in abramovich-temkin2019 at §1.6 (arXiv v1): the source says the dominating blow-up is a blow-up of the first scheme mapping to the second and factoring through the first; it should be a blow-up of the second scheme that factors through the first; affects nothing.
- **Error** in abramovich-temkin2017 at Lemma 4.7.4 (arXiv v4): the source says the action on the whole blow-up is relatively affine and that the torification blows up the exceptional divisor; it should restrict to the complement of the strict transform of the centre times the line, the torific ideal being that of the strict transform of the zero fibre; affects a stated result.
- **Misprint** in abramovich-temkin2017 at Lemma 5.5.5 and Proposition 5.5.6 (i) (arXiv v4): the source blows up, and takes the fibre product with, the quotient of the blown-up scheme; it should be the quotients of the plus and minus loci of the original scheme, as its (iii) has; affects nothing.

## For the human reviewers

- **Licence.** akmw2002 was read from the page of its second author; the file is the journal's typeset article and carries the publisher's redistribution notice on each page (akmw2002 lines 2 and 123); `sources.toml` records it as `author-page`.
- **Not tested.** The published text of abramovich-temkin2019 was not available; the README departs from arXiv v1 in 8.2, 5.2 and 8.3, and whether the journal version already agrees is unchecked.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "39a98c57aa0416a68e089f7baaaabe7a7aa2abdb", "job": "RT-WeakFactorizationOfBirationalMaps~2a", "model": "fable", "worker": "chris-x29"} -->
