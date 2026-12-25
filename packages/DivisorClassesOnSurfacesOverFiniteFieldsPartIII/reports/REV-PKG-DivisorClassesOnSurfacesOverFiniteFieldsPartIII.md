<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45004#issuecomment-8051485610 -->
Review (claude) of 9685d1c

Verdict: accepted

**Source independence:** 10 passages compared with 5 sources (OAI26TCD Lemma 13.1 and the proof of Proposition 13.2; MilneADT II Lemma 5.5 with its proof; Stacks 59.53.1, 59.57.6 and 59.82.6–59.82.7; TAT66 §3; OAI26lib Spec.lean, PrimaryFiniteness.lean and SurfaceBr.lean with their docstrings), none shared beyond formulae and names of hypotheses; largest share OAI26lib, 15 of 24 locators; contents compared with OAI26lib's folder FunctionFieldBSD/TateShafarevich: independent (a Lean folder has no table of contents; the layers draw on five of the library's folders, and the order differs from the filed §§1–10: filed §8(a) is 2.2 and filed §6(a)–(b) stand before filed §5).

**Research link:** the roadmap proves, at the level of étale sheaves on the base curve, the direction "finite Brauer group of a regular fibred surface implies finite Ш" of the Artin–Tate comparison (Tate 1966, Séminaire Bourbaki 306, §3; Milne, Arithmetic Duality Theorems, 2006, II 5.5 and III 9.2), used for the Birch and Swinnerton-Dyer formula over function fields; README 4.2 and 5.3 and those texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the tests of published mathematics, personal mathematics and importance for the three headlines, carried by OAI26lib and OAI26TCD (github.com/openai/math, not refereed). Field: arithmetic geometry. Classical inputs read in Tate, Séminaire Bourbaki exposé 306 (1965/66, Numdam scan) and Milne, Arithmetic Duality Theorems (2nd ed., BookSurge 2006, author's page). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no unsupported citation and no departure from the filed text, the two mechanical checks are clean, and `Suggested.lean` elaborates with no message. The seven supplier sections it adds are true on every instance I computed, sit at the end of the right layers under ids those layers have free on main, and the one Lean declaration among them elaborates inside its supplier's file. There are four small corrections (an id shared with other open additions to the same supplier, a route that re-derives a theorem an open pull request adds, a "Prove" of a statement the pinned library already has, one missing item on a *Needs* line) and two format notes; none blocks.

Source independence: 10 passages compared with 5 sources (OAI26TCD Lemma 13.1 and the proof of Proposition 13.2; MilneADT II Lemma 5.5 with its proof; Stacks 59.53.1, 59.57.6 and 59.82.6–59.82.7; TAT66 §3; OAI26lib Spec.lean, PrimaryFiniteness.lean and SurfaceBr.lean with their docstrings), none shared beyond formulae and names of hypotheses; largest share OAI26lib, 15 of 24 locators; contents compared with OAI26lib's folder FunctionFieldBSD/TateShafarevich: independent (a Lean folder has no table of contents; the layers draw on five of the library's folders, and the order differs from the filed §§1–10: filed §8(a) is 2.2 and filed §6(a)–(b) stand before filed §5).

Research link: the roadmap proves, at the level of étale sheaves on the base curve, the direction "finite Brauer group of a regular fibred surface implies finite Ш" of the Artin–Tate comparison (Tate 1966, Séminaire Bourbaki 306, §3; Milne, Arithmetic Duality Theorems, 2006, II 5.5 and III 9.2), used for the Birch and Swinnerton-Dyer formula over function fields; README 4.2 and 5.3 and those texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the tests of published mathematics, personal mathematics and importance for the three headlines, carried by OAI26lib and OAI26TCD (github.com/openai/math, not refereed). Field: arithmetic geometry. Classical inputs read in Tate, Séminaire Bourbaki exposé 306 (1965/66, Numdam scan) and Milne, Arithmetic Duality Theorems (2nd ed., BookSurge 2006, author's page). No cited author matches the pull request's author.

## C01 — The ids §§2.26, 2.27, 2.28 and 3.9 of SchemeAndStackFoundations are also taken by sections that open pull requests add, so the second to merge renumbers its addition and its citations

A reader who follows "SchemeAndStackFoundations §2.26" from 3.2 (line 500) will, once the open TwistedBundlesAndHermitianPencils pull request is on main, land on a different section. At their current heads, that pull request adds to SchemeAndStackFoundations a §2.26 on the ℓ-adic Kummer sequence and the Tate module of the Brauer group (and its own §1.3 already cites "SchemeAndStackFoundations §2.26's theorems" in that sense); the DivisorClassesOnSurfacesOverFiniteFields pull request adds a §2.26 on universe invariance of sheaf cohomology; four further open pull requests add other sections numbered 2.26, and among them 2.27, 2.28 and 3.9, each on another subject (direct images along integral morphisms, Godement cochains, divisor sequences along nilpotent ideals; generation along thickenings; Riemann–Roch along a divisor; negative twists on curves). None states one of this package's four statements; I read every heading and the one section close in subject (C02). Main today ends Layer 2 at §2.25 and Layer 3 at §3.8, so the ids are right as the package stands.

Nothing is to be changed in the mathematics: the second to merge renumbers its addition and its citations. Both suppliers named above are earlier in the merge order, so it is this package's four sections and the citations in 2.1, 2.3, 3.2, 3.4, 4.1, 5.2, the Dependencies paragraphs, Scope and the supplier contracts that will move.

## C02 — The route of the new MotivesAndAlgebraicCycles §7.28 re-derives two theorems that the open TwistedBundlesAndHermitianPencils pull request adds to SchemeAndStackFoundations

An implementer of §7.28 would prove again what another section of the tree is about to own. The section that pull request adds to SchemeAndStackFoundations Layer 2 (its *ellAdic_kummer_sequence* and *ellAdic_kummer_kernel*) states, for every scheme `X` with `ℓ` invertible and `H²(X, ℤ_ℓ(1))` finitely generated, the exact sequence `0 → lim_n Pic(X)/ℓⁿ → H²(X, ℤ_ℓ(1)) → T_ℓ Br′(X) → 0`, that the kernel of the second map is the saturated `ℤ_ℓ`-span `S` of the Chern classes, and that `H²(X, ℚ_ℓ(1))/N(X) ≅ V_ℓ Br′(X)`. With the hypothesis of §7.28 (`N(Y)` is everything) this gives `V_ℓ = 0`, hence `T_ℓ H²(Y, 𝔾_m) = 0` and `S = H²(Y, ℤ_ℓ(1))`, in one line: the first two conclusions of §7.28. Its route (in the unit, from "the Kummer sequences give" to "so the span is `N = M`") proves the same sequence and the same closure statement by hand. The third conclusion (finiteness of the `ℓ`-primary part, from finiteness of `H²(Y, μ_ℓ)` over a finite field) and the hypothesis on the cohomology of `Y` itself are not in that section, so §7.28 stays a statement of its own; DivisorClassesOnSurfacesOverFiniteFields §2.2 has the argument only as a step of a route under divisor Tate.

The smallest change, when that section is on main under its final id: replace the first half of the route of §7.28 by a citation of it and add it to the unit's *Needs* line; statement and Checks stay.

## C03 — Part (a) of the new SchemeAndStackFoundations §2.26 asks to prove the five-term exactness that the pinned Tau Ceti already proves

Read as a target, (a) asks an implementer for nothing: the unit's own route says it "is Tau Ceti's five-term exactness" and names the four declarations, which I opened at the pin (`CategoryTheory.Sheaf.H.lerayEdge_one_injective` in `TauCeti/CategoryTheory/Sites/SheafCohomology/Leray/Edge/Basic.lean`; `exact_lerayEdge_one_lerayFiveTermMap`, `exact_lerayFiveTermMap_lerayTransgression` and `exact_lerayTransgression_lerayEdge_two` in `Leray/FiveTerm/Basic.lean`). A new section states only what is new; here that is (b), the splitting given a retraction.

The smallest change: open the unit with "Recall the five-term sequence … (Tau Ceti, the four declarations)" and keep "Prove" for (b) alone. The README's contract for §2.26 and its use in 3.2(d) are unaffected.

## C04 — 4.2(b) and its route use the Jacobian of `C`, and the *Needs* line of 4.2 does not list JacobianChallenge §D.8

The clause "for `A` the Jacobian of `C` one may take `n = 1`" (line 691) and its route (lines 702–703: `Pic C_(K^s) = J(K^s) ⊕ ℤ`, split by the degree at the `K`-point) rest on the Jacobian over any field and its points, which is JacobianChallenge §D.8; the README cites that section only in a Check of 3.5 and in the supplier contracts. The *Needs* line of 4.2 (line 715) lists `§§3.1, 3.2, 3.4, 3.5 and 4.1`, DivisorClassesOnSurfacesOverFiniteFields §5.1 and one Mathlib declaration, so the scheduling of 4.2 does not see this edge. JacobianChallenge is on main, so no order is at stake.

The smallest change: add `JacobianChallenge §D.8` to the *Needs* line of 4.2 and to the sentence for 4.2 in the Dependencies of Layer 4.

## N01 — Five *Needs* lines cite the new supplier sections by layer and title while the routes cite them by id

In 2.1, 2.3, 3.2, 3.4 and 5.1 the *Needs* line reads "SchemeAndStackFoundations Layer 2 (its section on …)" where the route, the Dependencies paragraph and the contracts read `§2.27`, `§6.16`, `§2.26`, `§3.9`, `§2.7`, `§7.28`. Once the units are in their suppliers, write the ids on those lines too, so that a section is scheduled behind one section and not a layer.

## N02 — The module docstring says `H²(X, 𝔾_m)` is `CategoryTheory.Sheaf.H` of `GmEtale X`; that term needs an instance hypothesis and a module the header does not import

With the file's own four imports `(Scheme.GmEtale Y).H 2` does not elaborate (no `HasSheafify` instance for the small étale site). It does with `Mathlib.AlgebraicGeometry.Sites.AffineEtale` and a binder `[HasExt.{w} (Sheaf (Scheme.smallEtaleTopology Y) AddCommGrpCat.{u})]`, written `Sheaf.H.{w} (Scheme.GmEtale Y) 2`, which is how the pinned Tau Ceti states étale cohomology. The file states nothing, so no statement is affected; a clause in the docstring naming the binder would save the next author the search.

## Verified sound

**Mechanical checks.**

```
depcheck: 124 roadmaps, 571 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields; TwistedBundlesAndHermitianPencils
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line (pull-request numbers and commit hashes left out of the second block).

**Elaboration.** `lake env lean` on `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/Suggested.lean`, run from the content checkout: exit 0, no message, no `sorry` warning (the file declares nothing). The declaration of `additions/pic-onto-flat-monomorphism.lean`, merged into a scratch copy of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` (its three imports in the header, the declaration after the last line): exit 0, 67 `declaration uses 'sorry'` warnings and no other message; `#check` prints `∀ {X Y : Scheme} [IsLocallyNoetherian X] [∀ x, IsDomain ↑(X.presheaf.stalk x)] [∀ x, UniqueFactorizationMonoid ↑(X.presheaf.stalk x)] [IsNoetherian Y] (j : Y ⟶ X) [Flat j] [Mono j], Function.Surjective (LineBundleClass.pullback j)`, which is the unit's statement (factorial local ring = domain with unique factorisation). One-tactic probe: no sorried theorem in `Suggested.lean` to probe; the supplier declaration is not closed by `simp`, `rfl` or `infer_instance` (it is a surjectivity of Picard groups with no library lemma of that shape; `LineBundleClass.pullback` at the pin has `pullback_one`, `pullback_mul`, `pullbackEquiv` for isomorphisms only).

**Principles.** No route-specific shortcut (4.1 and 4.2 for every natural `ℓ` prime to `n`, `p` included; 3.1–3.3 and the seven units for general schemes or sites); no supplier later in the order on any *Needs* line (DivisorClassesOnSurfacesOverFiniteFieldsPartII and ResolutionInPositiveCharacteristic stand in prose only); no algorithm, no copied passage, no sorry'd data, no `set_option`, no machine path, no pull-request number or date in the README, the Lean file or the units.

**Headline theorems** (Summary): the ℓ-primary implication (4.2(a), (b)); finite ℓ-primary Brauer groups from the strong property (5.1); the minimal finiteness statement (5.2(b), (c)). Each Summary statement has the hypotheses of its section. None is stated in `Suggested.lean`, and the module docstring names each with what it lacks. I checked the reasons at the pin: Tau Ceti's sheaf of points of a group object is group-valued (`CategoryTheory.GrothendieckTopology.isMulCommutative_uliftYonedaGrp_obj_obj`, `TauCeti/CategoryTheory/Sites/NonabelianCohomology/GrpObj.lean`), `GmEtale` and `muEtale` are the only `AddCommGrpCat`-valued sheaves of points on the small étale site (`TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean`), and nothing at the pins gives the completions `K_v` of a function field as schemes over `Spec K` with restriction maps on étale `H¹`; the strong property is recorded as not statable in the acceptance test of TwistedBundlesAndHermitianPencils at its open head. Scratch statement of the one statable fragment (the conclusion of 5.1), which elaborates:

```lean
example (Y : Scheme.{u}) [HasExt.{w} (Sheaf (Scheme.smallEtaleTopology Y) AddCommGrpCat.{u})]
    (ℓ : ℕ) : Prop :=
  Finite (AddCommGroup.primaryComponent (Sheaf.H.{w} (Scheme.GmEtale Y) 2) ℓ)
```

A conclusion without its hypothesis is no headline, so nothing statable is absent (N02 records the binder).

- `Downstream use: the minimal finiteness statement at p (filed §3(a), board issue 41545; the joint DivisorClassesOnSurfacesOverFiniteFields §10.7(b)), 6 clauses: base → that roadmap's §10.4 (finite field, smooth projective geometrically connected, Krull dimension one), through Conventions and 1.1; abelian variety over K → Tau Ceti TauCeti.AlgebraicGeometry.AbelianVariety with JacobianChallenge §E.2; Ш(A/K) over completions → 1.2, identified with Ш(A/K; R) of §10.4 by 1.2(e); primary part → Mathlib AddCommGroup.primaryComponent (defined for every natural number); hypothesis Strong(p) → TwistedBundlesAndHermitianPencils §4.2; hypothesis JR(K) → 3.5(b), whose conclusion DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a) states for infinite K`.
- `Downstream use: the ℓ-primary implication 4.2(a), 6 clauses: proper flat regular model with pointed smooth generic fibre → 3.4 and DivisorClassesOnSurfacesOverFiniteFields §5.1(a); R¹f_*𝔾_m, R¹g_*𝔾_m → 3.2 with SchemeAndStackFoundations §2.1 (Tau Ceti CategoryTheory.Functor.sheafHigherDirectImage); maps a, b with composite n → the hypothesis, or 3.5(c) from a witness; H²(X, 𝔾_m) → Conventions (Sheaf.H of GmEtale); embedding of H¹(B, R(f)) → 3.2(c) through the new SchemeAndStackFoundations §2.26; lift to Ш → 4.1 with 2.1 (new NeronModelsAndSemistableAbelianVarieties §6.16) and 2.2`.

**Adversarial table** (the fifteen sampled targets, the headlines, the seven units).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, primary parts | `M = ℤ/12`, `ℓ = 6, 1, 0` | Mathlib's membership is `∃ k, ℓ^k • g = 0` with no primality; `36 ≡ 0 (12)` so `M[6^∞] = M = ℤ/4 ⊕ ℤ/3`; `1^k = 1` gives `0`; `0¹ = 0` gives `M` | Check true | none |
| 1.1 | `ℙ¹` over `𝔽_4`, a place of degree 3; `T → B` over the generic point | `deg B = log_2 4 = 2`, `q_v = 4³ = 64`, `deg v = 6`, `2 ∣ 6`; base change of `η` to `T` is a surjective quasi-compact flat monomorphism, an isomorphism | holds; library has closed_iff, finite_closed, factor_η, cover_of_surjective in Cover.lean | none |
| 1.2 | `A = 𝔾_m` at a place; `A = 0` | stalk `(O^sh_v)^×` against `κ(v)^(s×)`; `H¹(K, 𝔾_m) = 0`, so `Ш = 0` | Checks true | none |
| 1.3 | `A = 0`; the supplier's joint | `Ш = 0`, every `ℓ ≠ p`; §10.7(b) concludes "a prime `ℓ ≠ char K` with the `ℓ`-primary part of `Ш(A/K; R)` finite" for all completions and data | same statement | none |
| 2.1(b), (c) | `Y = B`, `F = 𝔾_m` | `H¹(Ô_v, 𝔾_m) = Pic Ô_v = 0`; the square `Spec K_v → Spec Ô_v → B`, `Spec K_v → Spec K → B` commutes, so `res_v` factors through the pullback to `Spec Ô_v` | holds | none |
| 2.1(d) | `F = 𝔾_(m,B)`; `F = η_*𝔾_m` | `nis = Pic B`, of nonzero degree, against `Ш(𝔾_m) = 0`; `H¹(B, η_*𝔾_m) ↪ 0` and the divisor sequence gives `Pic B = coker(K^× → ⊕ℤ)` | the identification hypothesis is needed; Checks true | none |
| 2.2 | `F = (i_v)_*ℤ/n`; a section over quasi-compact étale `U` | `H¹ = Hom(Ẑ, ℤ/n) = ℤ/n`; support closed with closed points only, hence finite in a noetherian space | holds | none |
| 2.3(b), (c) | `U = B = ℙ¹`, `G = E₀ × B`; `B′ → B` the Frobenius (inseparable) | `H¹(B, G) ≅ Ш = 0`, the supplier's Check of §4.2; `K′ ⊗_K K_w` reduced because `K_w/K` is separable, a product of the `K′_v` | holds, inseparable covers included | none |
| 3.1 definition and (a) | open `V ∋ t` in `T`; `Spec κ(v) → B`; absolute Frobenius | `V → T` has a section, so `V = T`: every point specialises to `t`; `κ(v)^s ≠ O^sh_v`; `p`-th power on `O^sh_v` misses `ϖ` | étale and flat-mono cases hold; both non-examples true | none |
| 3.1(b) | `g = η`; a strict localisation at a place; nodal cubic | fibre over the generic point is one point with field local ring: `Spec K`, `Spec Frac O^sh_v`; at the node two minimal primes | holds; domain hypothesis needed | none |
| 3.2(c)–(e) | `id_S`; `ℙ¹_k → Spec k`; pointless real conic | `R = 0`; `edge : ℤ → ℤ` bijective and `Hom_cont(G_k, ℤ) = 0`; image `2ℤ` | holds; section needed | none |
| 3.3 | `f = id` | the test is `G_x̄ → F_x̄` | (a), (c) carry content | none |
| 3.4(a), (b) | constant family `C₀ ×_k B`; `X′ = X ×_B Spec O^sh_v` | `Γ(X′, O) ⊂ Frac O^sh`, the section puts it in `O^sh`; `X′` of finite type over `O^sh`, regular, `Y′ ⊂ X′` a flat monomorphism from a noetherian scheme, so §3.9 applies | holds | none |
| 3.5(b) against Part II §3.8(a) | `(C, 0, n)`; Jacobian with point `c` | `a = b = 0`; `b(L) = L − deg(L)·c`, `b∘a = 1`; the supplier's clause has the same quantifiers (every field, every endomorphism fixing the base, `n ≠ 0`) | same statement | none |
| 4.1 | `n = 0`; `ℓ = 6`, `z` of order 60 | `gcd(0, ℓ) = 1` forces `ℓ = 1`, `Ш[1^∞] = 0`; `z = z′ + z″`, orders 12 and 5, `d(z″)` is 6-primary of order dividing 5, so `0`; `n·x₁ = n·x₂` with `x_i` ℓ-primary and `gcd(n, ℓ) = 1` gives `x₁ = x₂` | holds for composite `ℓ` | none |
| 4.2(a) | `X = E₀ × ℙ¹`, `n = 1`; `ℓ = p` | `br X = Br(E₀) = 0` (the supplier's Check of §5.1), so `Ш[ℓ^∞] = 0`; no step inverts `ℓ` | agrees with `Ш = 0` | C04 (the Jacobian clause) |
| 5.1 | `Y = ∅`, `Spec k`, `ℙ²`; non-split quadric; weights | `H² = 0`, `Br k = 0`; invariants `ℚ_ℓ(a + b)` from `Pic Y`; eigenvalues on `H¹(Y_Ω, ℚ_ℓ(1))` have absolute value `q^(−1/2) ≠ 1`, so the coinvariants are finite | holds; the supplier's §5.3(a) has no bound on the dimension and no connectedness | none |
| 5.2(a)–(c) | `n = 6`, `p = 5`; `n = 0`; `A = 0` | `13 > 11`, `13 ∤ 30`; every prime divides `0`; every `ℓ ≠ p`; the supplier's model is a smooth projective surface, so Strong(p) applies | holds; the library's instance picks a prime above `n + p + 1` | none |
| 5.3 | the manuscript; the library | Lemma 13.1 and Proposition 13.2 as described (closed immersion into a Jacobian, resolved excellent surface, cited comparison, Mordell–Weil); finite_primary calls Resolution.curve_model | (i)–(vii) true | none |
| SchemeAndStackFoundations §2.26(b) | differentials at `(0,1)`, `(1,1)`; `f = id`; real conic | a left inverse of every edge map kills all differentials into row 0; `E_∞^(0,1) = E_2^(0,1)`; `F¹H² = E_2^(2,0) ⊕ (F¹ ∩ ker r)` with second summand `E_2^(1,1)`; `H¹ ↠ 0`; image `2ℤ` without a section | holds | C03 on (a) |
| §2.27 | `R = κ`; `ℤ_p` with `𝔾_m`, `q = 0, 1`; `ℤ_p` with `ℤ`, `q = 2`; `ℤ_(p)` with `ℤ/2` | identity; `ℤ_p^×` on both sides, `Pic ℤ_p = 0`; `H²(ℤ_p, ℤ) = Hom(Ẑ, ℚ/ℤ) = H²(𝔽_p, ℤ)`; unramified quadratic fields give extra classes | holds without torsion; henselian needed | none |
| §2.28 | `Spec 𝔽_q`, `ℤ`, `d = 0`; nodal curve over `k̄`, `ℤ`, `d = 1`; induction step at `d = 0` | `H⁰ = ℤ`, `H¹ = 0`, `H² = ℚ/ℤ`; `H¹ = ℤ` (not torsion, allowed since `1 ≯ 1`), `H²(ℚ) = 0`; the cokernel satisfies the hypothesis with `−1`, so is `0` | holds; bound sharp | none |
| §3.9 | DVR and its fraction field; cone `xy = z²` minus the vertex; two points over one | `0 → 0`; `Pic X = 0`, `Pic U = ℤ/2`; a common field extension gives two maps with one composite, so `j` is injective and `O_(X,j(y)) ≅ O_(Y,y)` | holds; factoriality needed; Lean form matches | none |
| NeronModelsAndSemistableAbelianVarieties §6.16 | `A = 𝔾_m`; `A = ℤ/2`, constant quadratic class, `q` odd; a class dying over `K_v` | both groups `0`; nonzero at `κ(v)` iff `[κ(v):k]` odd iff nonzero over `K_v`; it dies over some smooth `C[1/ϖ]`, and a section `C → O^h_v` pulls it back to itself | holds | none |
| GaloisActionOnEtaleCohomology §2.7 | `Spec k`, `ℤ/m`; `A = ℤ`; real conic | `H¹(k, ℤ/m) = ℤ/m`; `H¹(k, ℤ) = 0` against `coker(1 − φ) = ℤ`; multiplication by 2 with cokernel `ℤ/2` | (a) needs torsion stalks; (b) holds | none |
| MotivesAndAlgebraicCycles §7.28 | `Spec k`; `ℙ¹`; `E × E`, `E` ordinary | `0 → 0`; `ℤ_ℓ·c₁(O(1))`; `Λ²` of `(α, ᾱ, α, ᾱ)` divided by `q`: `1` four times, `α/ᾱ`, `ᾱ/α ≠ 1`; `ρ = 2 + rank End = 4`; arithmetic dimension 4 against geometric 6 | holds; Check true | C02 |

**Library declarations opened at the pins** (file under `Mathlib/` or `TauCeti/`). Mathlib: `CommGroup.primaryComponent` and its additive form (`GroupTheory/Torsion.lean`), `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` (`AlgebraicGeometry/Morphisms/FlatMono.lean`), `AlgebraicGeometry.IsProper.eq_valuativeCriterion` (`AlgebraicGeometry/ValuativeCriterion.lean`), `Algebra.FormallySmooth.exists_kerProj_comp_eq_id` (`RingTheory/Smooth/AdicCompletion.lean`), `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale` and `pointSmallEtale` (`AlgebraicGeometry/Sites/EtalePoint.lean`), `AlgebraicGeometry.Scheme.smallEtaleTopology`, `CategoryTheory.Sheaf.H`, `CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`, `ContinuousCohomology.tateShafarevich`, `HenselianLocalRing`, `AdicCompletion`, `IsDiscreteValuationRing`. Tau Ceti: `AlgebraicGeometry.Scheme.GmEtale` (`AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean`), `AlgebraicGeometry.Scheme.restrictSmallEtale` (`AlgebraicGeometry/Sites/Fpqc.lean`), `AlgebraicGeometry.Scheme.Hom.smallEtalePushforward` and `smallEtalePullback` (`AlgebraicGeometry/Sites/Etale/Pullback.lean`), `TauCeti.AlgebraicGeometry.LineBundleClass` and `LineBundleClass.pullback` (`AlgebraicGeometry/LineBundle/Class.lean`, `Functoriality.lean`), `TauCeti.AlgebraicGeometry.AbelianVariety`, `TauCeti.AlgebraicGeometry.IsProjective` and `IsProjective.isProper` (`AlgebraicGeometry/Morphisms/Projective.lean`), `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, `TauCeti.StrictHenselization.algebra`, `.isStrictlyHenselianLocalRing_algebra`, `.maximalIdeal_eq_map`, `.isRegularLocalRing`, `.isDiscreteValuationRing_algebra`, `.neighbourhoodLimitConeIsLimit`, `TauCeti.Henselization.algebra`, `CommRingCat.existsUnique_lift_localClosedPoint`, `CommRingCat.localClosedPointSheafFiberIso`, `CommRingCat.smallEtalePushforwardLocalClosedPointStalkIso`, `CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ` (`AlgebraicGeometry/Sites/Etale/StrictlyHenselian.lean`), `TauCeti.AlgebraicGeometry.Scheme.galoisStalkMap`, `CategoryTheory.Functor.sheafHigherDirectImage`, and the four Leray declarations of C03. All present under those names; none of the README's backticked names is presented as this roadmap's own.

**Supplier citations** (every item of a *Needs* line that cites another roadmap, in the README and in the units).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes: bases, places, "every base is good" | |
| 1.2 | SchemeAndStackFoundations §§0.14, 2.1 and 2.15 | main | yes: *henselian_smooth_lifting*; pullback on cohomology; `etale_galois_comparison` | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 | open head | yes: `Ш` over all places; restriction data, `Ш(A/K; R)` and its independence of `R` | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §§10.4 and 10.7 | open head | yes: (b) is a named input with this conclusion | |
| 2.1 | SchemeAndStackFoundations §2.1 | main | yes: naturality of pullback | |
| 2.1 | SchemeAndStackFoundations Layer 2 (cohomology of henselian local rings) | unit of this package, §2.27 | yes: every sheaf, every degree | by layer and title, N01 |
| 2.1 | NeronModelsAndSemistableAbelianVarieties Layer 6 (localization description) | unit, §6.16 | yes: a base is integral, regular, of dimension one, of finite type over `ℤ` | N01 |
| 2.2 | SchemeAndStackFoundations §§2.5 and 2.11 | main | yes: `cohomology_filtered_colimits`; `finite_pushforward_exact` | |
| 2.3 | SchemeAndStackFoundations §§0.14, 0.31, 1.15, 2.3 and 2.11 | main | yes: smooth lifting; regular completion map of a G-ring; torsors and their classes; finite pushforward | |
| 2.3 | SchemeAndStackFoundations Layer 2; NeronModelsAndSemistableAbelianVarieties Layer 6 | units, §2.27 and §6.16 | yes: classes on `Spec O^h_v`; a window is of the same kind as a base | N01 |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | main | yes: *lang-theorem* (b), `H¹(𝔽_q, H) = 1` for smooth connected `H` | |
| 3.1 | SchemeAndStackFoundations §§2.1 and 2.15 | main | yes: `higherDirectImage_iso_sheafify`; `etale_cohomology_limits` | |
| 3.2 | SchemeAndStackFoundations §§2.1, 2.2 and 2.11 | main | yes: higher direct images; `leray_spectral_sequence` with edge maps; `hilbert90` | |
| 3.2 | SchemeAndStackFoundations Layer 2 (split low-degree Leray) | unit, §2.26 | yes: (b) with `A = 𝔾_(m,X)`, `B = 𝔾_(m,S)` | N01, C01 |
| 3.4 | AlgebraicModuliForArithmeticGeometry §7.2 | main | yes: `universal_functions`, proper flat finitely presented with geometrically reduced connected fibres | |
| 3.4 | PurityForFlatCohomology §7.4 | main | yes: regular local rings are factorial | |
| 3.4 | SchemeAndStackFoundations Layer 3 (Pic along flat monomorphisms) | unit, §3.9 | yes | N01, C01 |
| 3.5 | SchemeAndStackFoundations §2.15 | main | yes: sheaves on `Spec k` are discrete Galois modules | |
| 4.1 | SchemeAndStackFoundations §§2.1 and 2.15 | main | yes | §2.28 is compared, not needed |
| 4.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | open head | yes: (a) proper flat, regular, projective, generic fibre the curve, smooth surface over the finite field | C04 |
| 5.1 | TwistedBundlesAndHermitianPencils §§4.2 and 5.3 | open head | yes: the strong property; (a) strong gives surjectivity onto the invariants | |
| 5.1 | DeligneWeightsAndPurity §4.3 | main | yes: weight `i` on `Hⁱ` of smooth projective | |
| 5.1 | EtaleCohomologyFoundations §F.3 | main | yes: finiteness for proper over separably closed | |
| 5.1 | GaloisActionOnEtaleCohomology Layer 2 (Frobenius fibre sequence) | unit, §2.7 | yes: (a) for `μ_(ℓⁿ)` | N01 |
| 5.1 | MotivesAndAlgebraicCycles Layer 7 (arithmetic surjectivity) | unit, §7.28 | yes | N01, C02 |
| 5.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1; TwistedBundlesAndHermitianPencils §4.2 | open heads | yes | |
| SchemeAndStackFoundations §§2.26–2.28, 3.9 (units) | their own §§0.14, 2.1, 2.2, 2.5, 2.11, 2.15, 3.4 | main | yes: finite étale equivalence over a henselian pair; `classGroup_picard_locallyFactorial` | |
| NeronModelsAndSemistableAbelianVarieties §6.16 (unit) | its own 6.4b; SchemeAndStackFoundations §§0.13–0.15, 0.31, 2.2, 2.15 and 2.27 | main, and the unit | yes: `L_S(A)` of 6.4b is the kernel over the closed points of `S`; *henselization_recognition*, `popescu_desingularization`, *IsGRing.henselization_adicCompletion* | |
| GaloisActionOnEtaleCohomology §2.7 (unit) | its own §§2.2, 2.5; SchemeAndStackFoundations §§2.5, 2.11 and 3.6 | main | yes: discreteness; the spectral sequence over a field; §3.6 is the curve case | |
| MotivesAndAlgebraicCycles §7.28 (unit) | SchemeAndStackFoundations §§2.11 and 2.15; EtaleCohomologyFoundations §F.3 | main | yes; MotivesAndAlgebraicCycles already cites that roadmap, which does not cite it back | |

Prose citations resolved as well: DivisorClassesOnSurfacesOverFiniteFields §§1.2(a), 2.2, 5.2, 10.1, 10.6, 10.8; TwistedBundlesAndHermitianPencils §§1.3, 4.5, 5.2; DivisorClassesOnSurfacesOverFiniteFieldsPartII §§3.8(a), 3.9; ResolutionInPositiveCharacteristic §§8.1, 9.2(c), 9.3; MotivesAndAlgebraicCycles §7.2 (the recorded equivalences for fibred surfaces); NeronModelsAndSemistableAbelianVarieties §6.4b; AlgebraicModuliForArithmeticGeometry §§7.6.1, 7.6.1a; ComplexComparisonPartII §C3.2d.4; JacobianChallenge §§D.8, E.2. The new units add no edge between roadmaps on main that was not there, so no cycle.

**The seven additions.** Each supplier is on main; each unit stands at the end of the layer `additions.json` names, in the form of that layer's last unit, under the next free id there (main ends at §2.25, §3.8, 6.15, §2.6, §7.27; no sentence of a supplier names one of the new ids). Each is in its supplier's generality (sites; henselian local rings; schemes with noetherian space; locally factorial schemes; Dedekind schemes of finite type over `ℤ`; quasi-compact quasi-separated schemes over a field; proper schemes over a finite field), carries no record line and no gap, and cites sources only at locators this README's References give. By object, over main and the open heads: no roadmap states morphisms inducing isomorphisms of strict localisations, the Jacobian witness, surjectivity of Pic along flat monomorphisms, or the others (C02 is the one near overlap).

**Sources.** Read at their locators: Stacks 59.53.1 (03Q9), 59.55.1 (03QO), 59.57.6 (0DV3), 59.82.6 (09ZH), 59.82.7 (09ZI); MilneADT I Remark 3.10 (printed p. 47), II Lemma 5.5 and (5.5.1) (pp. 201–202), III Proposition 9.2 (pp. 295–296); TAT66 §3, Theorem 3.1 (p. 424) and the remark after it (p. 425); OAI26TCD Lemma 13.1 and Proposition 13.2 (pp. 62–63). OAI26lib, read as text: Spec.lean (MinSha, Window.endKer, ShaOpen), Nis.lean (six names), RelPic.lean (twelve names), Strict.lean (seven), StrictPush.lean (three), Surface.lean (three), Retract.lean (three), Lift.lean (two), PointSupport.lean (detect), PrimaryFiniteness.lean (finite_primary, the instance, Base.infinite_K), Definition.lean (resH1, shaKer, Sha), Base.lean, Cover.lean, SurfaceBr.lean (class SurfaceBr), Assembly/BirchSwinnertonDyer.lean: every declaration the sampled locators name is there. All five cited works are in `sources.toml`; I added nothing to it.

**Duplication.** 5.1 and 5.2 also follow, in a stronger form, from TwistedBundlesAndHermitianPencils §5.3(a) with DivisorClassesOnSurfacesOverFiniteFields §§1.2(a), 2.2 and 5.2; the README says so at both places and cites them, and neither supplier states 5.1 or 5.2 in this form. The pinned libraries state none of the roadmap's targets.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencils (PartII and PartIII by their additions to SchemeAndStackFoundations), PurityForFlatCohomology, SchemeAndStackFoundations, TateShafarevichFiniteness; shared objects: the strong property and "strong implies Tate in codimension one" (owner TwistedBundlesAndHermitianPencils §§4.2, 5.3, cited); `Ш` over all places, regular models, finiteness of `H²(Y, 𝔾_m)` from divisor Tate and the minimal statement as a joint (owner DivisorClassesOnSurfacesOverFiniteFields §§4.2, 5.1, 2.2, 10.7, cited); Jacobian retracts (owner DivisorClassesOnSurfacesOverFiniteFieldsPartII §§3.8, 3.9, a named hypothesis here, this roadmap owning the witness predicate and 3.5(c)); the ℓ-adic Kummer sequence (owner: the section the TwistedBundlesAndHermitianPencils pull request adds to SchemeAndStackFoundations; C02).

Filed text: 10 sections compared (§§1–10 of board issue 41545, with its scope, notation and classes paragraphs and the seven additions); departures: none. §1 → 1.1; §2 → Conventions, 1.2, 3.1(d); §3(a) → 1.3 and 5.2(c); §3(b) → 2.3; §4 → 2.1 with the three additions as SchemeAndStackFoundations §§2.26, 2.27 and NeronModelsAndSemistableAbelianVarieties §6.16 (stated at the generality the filed route names); §5 → 3.2; §6 → 3.1, 3.3, 3.4 with SchemeAndStackFoundations §3.9; §7 → 3.5; §8 → 2.2, 4.1 with §2.28; §9 → 4.2 (the filed addition (ii)), 5.1, 5.2 with GaloisActionOnEtaleCohomology §2.7 and MotivesAndAlgebraicCycles §7.28; §10 → 5.3. The filed "Part II §8(a)" follows that text to its §3.8(a). The filed §§3(a) and 9(c) are carried given Strong(p), and the model of filed §9(a) comes from DivisorClassesOnSurfacesOverFiniteFields §5.1(a) with the filed citation recorded at ResolutionInPositiveCharacteristic §9.2(c): the filed text says its statements are written without the classes they are given and that nothing in it asserts those classes, and both rounds on the design read it so; I read it the same way, and it is put to the human reviewers below.

## Not verifiable

- OAI26lib files named only in the recorded routes (Approx.lean, Cont.lean, HenselCompare.lean, Low.lean, FinishSurfaceProof.lean, FiniteField.lean, HOne.lean, Descent.lean, HS.lean, Rational.lean, Assembly/TateSurface.lean, StatementComparison/EtalePullback.lean) were not opened this round; no statement rests on them. Nothing of that library was built.
- Whether the formal library's proof of its strong statement is complete: not examined; every statement here that uses the strong property has it as a hypothesis.
- Automatic checks set aside as false positives: the listing that reads this README's citations of SchemeAndStackFoundations §§2.26, 2.27, 2.28 and 3.9 as citations of other pull requests' sections of those numbers (they cite this package's own units; C01 says what remains of it); the two "found nowhere" citations NeronModelsAndSemistableAbelianVarieties §6.16 and MotivesAndAlgebraicCycles §7.28 (sections the units add).

## Source issues

- none

## For the human reviewers

- Filed §§3(a) and 9(c) (board issue 41545) carry no hypothesis; README 5.1 and 5.2 state them given Strong(p), reading the filed "classes" paragraph as above. Three reviews read it so.
- Jacobian retracts stay the hypothesis JR (README Conventions, 5.2(c)) because DivisorClassesOnSurfacesOverFiniteFieldsPartII is later in the merge order; with that roadmap first, 5.2(c) could cite its §3.8(a).
- OAI26lib and OAI26TCD are under Apache 2.0 with an unfilled copyright line (filed text, licence field; `sources.toml` version notes); the package quotes no line of either.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9685d1c3b7885fec9c1c60481454ae12148b5272", "job": "REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
