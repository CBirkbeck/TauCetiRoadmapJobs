<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41277#issuecomment-7913627762 -->
Review (claude) of f849bb3

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 sources, none shared; largest share OAI26lib, 11 of 19 locators (a file or a numbered item counted once); contents compared with OAI26TCD and with the module tree of OAI26lib: independent.

**Research link:** Layers 1–5 are the Kummer-theoretic reduction of the Tate conjecture for divisors on surfaces over finite fields to a bound on Brauer orders, as in OpenAI (2026), Lemma 3.1 and Theorem 3.11, and its formal library; Layer 0 rests on Kleiman (2005), §6. Rests on the sources read and the README's Scope.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying the Kummer and surface-Tate interfaces here. The field is algebraic/arithmetic geometry; the opened Tate manuscript and Kleiman's Picard theory establish the research connection. Native schemes, Picard classes, numerical triviality and Tate modules provide contact with the pins. The wider statements have explicit classical supplier derivations.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed section on classes carried by cochain gerbes (§6(a)–(d) and its bridge) is not carried.

   The filed text (board issue 40654, §6 and its Needs) puts in this part four statements on classes and pair classes carried by cochain gerbes along a root datum, a bridge to pointed gerbes, and an addition to AlgebraicModuliForArithmeticGeometry after its §4.3 (relative gerbes classified by `H²(X, j_!j^*A)`). The package has none of them: `packages/TwistedBundlesAndHermitianPencils/README.md` ends at Layer 5, and its Scope paragraph (lines 954–961) says these classes "are outside this roadmap" and "planned for TwistedBundlesAndHermitianPencils, Part IV". A reader who takes the filed text as the specification finds a whole filed layer missing, and the later parts that were filed to cite §6 have nothing to cite.

   The cause is real and I verified it: every filed route of §6 rests on the cochain model of RankGapsOnThickCrosses (§2(a)–(b), (g), (h) there), and that roadmap is neither on main (no folder under `TauCetiRoadmap/`), nor an open roadmap pull request, nor in the merge order; on the board it has a triage and reports only. Citing it would be an unordered supplier edge, and restating its cochain rings here would plan its work a second time. The package could not restore the section either, since the accepted design lacks it. So the smallest change that makes the text faithful is not available to a fix round alone: either the section is stated here as Layer 6 (the ids 6.1–6.4 are unused) once RankGapsOnThickCrosses stands before this roadmap in the merge order, or the people who own the filing record that §6 moves to a later part. Until one of the two happens, the Scope paragraph should at least say that the filed §6 is the material it leaves out, so that the omission is visible in the text. This is also listed for the human reviewers.

2. **F02** (P2) The ℓ-adic Kummer limit was filed as an addition to SchemeAndStackFoundations §2.22 and is owned here instead.

   The filed §1 is headed "applied": its Route says that (b) and (c) "are the addition of Needs", and its Needs line writes that addition out, to stand in SchemeAndStackFoundations after `brauer_kummer_sequence` (the exact sequence `0 → lim Pic(X)/ℓⁿ → lim H²(X, μ_(ℓⁿ)) → T_ℓ H²(X, 𝔾_m) → 0`, strictness of the towers, finite generation, the span of `c₁(Pic X)` and its saturation). The package states exactly this as its own §§1.2–1.3 and claims it: "This roadmap owns the ℓ-adic Kummer theory of H²(X, 𝔾_m) for every scheme beyond the finite-level sequence (Layer 1)" and "the plain ℓ-adic limit, its strictness and the kernel of κ are stated here once" (README, Scope and ownership, lines 924–931). The filer's additions to other roadmaps are to be carried as filed, and the supplier is one that takes additions: SchemeAndStackFoundations is an active roadmap on main, with §2.22 at line 6227 of `TauCetiRoadmap/SchemeAndStackFoundations/README.md` stating `brauer_kummer_sequence` for `n` invertible on `X`. This is the pattern round 1 repaired for multiplication by `n` (a general statement of an active supplier's subject kept in the consumer), found a second time.

   The mathematics of §§1.2–1.3 is sound as written (rows of the table below), so nothing needs restating: the change is where it lives. The filed form is a unit appended at the end of the layer of SchemeAndStackFoundations that holds §2.22, carrying 1.2(a)–(c) and 1.3 with the transition clause 1.1(c) they use, recorded in `additions.json` like the GroupSchemesOverABase unit; Layer 1 then cites that section and keeps 1.1(b), 1.2(d), the Checks and the examples as the applied statements. If the maintainers prefer the design's choice (this roadmap as owner), that is their decision to record; a fix round cannot settle it by itself, and I list it for the human reviewers.

3. **F03** (P2) Five filed statements appear only in a wider form and two filed definitions in a narrower one, with the filed forms nowhere stated as such.

   The later parts were filed to cite these sections in the filed form, and a reader comparing the roadmap with the filing cannot tell which instance is the filed statement; where a statement is made more general, the filed one is to stay beside it, said to follow. I compared each with the filed text.

   Wider than filed: §2.2 (lines 397–402) is for every proper scheme over an algebraically closed field, where the filed §2(b) is for a surface over an algebraic closure of a finite field and cites WeilConjectures §7.12 and SchemeAndStackFoundations §5.10; the filed case survives only in a Check (lines 417–419). §2.4(c) (lines 471–472) takes `λ ∈ ℚ_ℓ` on a possibly disconnected surface, the filed §2(d) takes `q ∈ ℕ` on an integral one. §3.1 (lines 512–519) is for noetherian integral regular schemes and every prime; the filed §3(a) (X smooth and irreducible over an algebraically closed `k`, `η` flat and a monomorphism from a field, `n`-torsion with `n ≠ 0` in `k`) is mentioned only in the Check on the formal library (lines 540–543). §3.2 (lines 547–549) likewise against the filed §3(b). §5.1 (lines 797–799) allows any smooth closed `Z` of dimension at most one, the filed §5(a) a smooth integral curve `D`. In each case the filed statement is an instance (a smooth integral `k`-scheme is noetherian, integral and regular; `ℕ ⊂ ℚ_ℓ`; a curve is such a `Z`), so one sentence per section suffices: "In particular, for … (the form in which the continuations cite this section), …", with the filed citations on the sentence of §2.2.

   Narrower than filed: §4.2 (line 643) defines "strong at ℓ" only for `ℓ ≠ p`, the filed §4(b) for every prime `ℓ`; §4.4 (lines 725–729) defines curve-zero classes only for `m` invertible in `k` and the bound only for `ℓ ≠ char k`, the filed §4(d) for every `m ≥ 1` and every prime `ℓ`. Nothing stated becomes false (for `ℓ = char k` a root datum of order `ℓᵗ` exists only for `t = 0`, so the filed bound holds there with `B = 1`), but the filed definitions cover more. The smallest change: define both for every prime `ℓ` and every `m ≥ 1`, keep `ℓ ≠ p` and "m invertible" on the clauses that need them (the Brauer image, the `F_n`-form of 4.2, the bullets of 4.4), and add the `B = 1` remark as a Check.

**Summary.** Changes are needed, on fidelity to the filed text only: both findings of round 1 are repaired, and I found no false statement, no supplier drift and no Lean defect in the package as it stands. The three findings are departures from the filed text that the accepted design made and the package inherited: the filed cochain-gerbe section is absent, the ℓ-adic Kummer limit is owned here where it was filed as an addition to SchemeAndStackFoundations, and several filed statements appear only in a wider or narrower form. There are four small corrections and two format notes, none blocking.

## C01 — The Needs line of 0.1 names the new supplier section by a description, not by its id.

Lines 176–178 read "GroupSchemesOverABase §4.6 and GroupSchemesOverABase Layer 4 (its section on multiplication by an invertible integer on a connected commutative group scheme)", while the route, the Dependencies paragraph, the Scope and the contracts cite GroupSchemesOverABase §4.10. A scheduler reading the Needs line sees an edge to a whole layer. I understand why (the section does not exist on main until the addition is applied), so this is for the port: once the unit is in place the line should read "GroupSchemesOverABase §§4.6 and 4.10".

## C02 — The second Check of Conventions (v) changes prime in mid-sentence.

Lines 118–122 compute with `ℓ = 2` on `Spec ℝ` and then say that the colimit along `μ_(2ⁿ) ⊂ μ_(2ⁿ⁺¹)` on `ℙ¹` over `ℂ` is `H²(ℙ¹, ℚ_ℓ/ℤ_ℓ(1)) = ℚ_ℓ/ℤ_ℓ`, "where the limit is `ℤ_ℓ`". With the inclusions as written the values are `ℚ₂/ℤ₂` and `ℤ₂`; either write those, or write the inclusions as `μ_(ℓⁿ) ⊂ μ_(ℓⁿ⁺¹)`.

## C03 — The Scope paragraph describes the formal library's files as "containing the forms of" the statements, where the filed status is that they are proved there.

The filed text gives §§1–5 the status "proved in the collection's Lean development", with locators. The README (lines 963–971) says only that the files "contain the forms of" 1.1–1.3, 2.1–2.4, 4.2 and 5.1. I opened the declarations (`c1_zero_iff` and `toBr_zero_iff` in Kummer.lean, `toUTower_lim_surjective`, `strict`, `finite_Z_of_level` in LimExact.lean, `mem_spanZ`, `mem_spanQ`, `saturated` in Tate.lean, `curve_Q`, `curve_br`, `curve_detect` in CurveDetection.lean, `orthogonal`, `surface_lift` in SurfaceDecomposition.lean, `strong_of_bound` in SurfaceStrongProof.lean): each is a lemma with a proof term, under the class hypotheses the filed Conventions (iv) list. Would the paragraph say "state and prove" (adding, as the filing does, that nothing was built here)? That carries the filed status without claiming more.

## C04 — The route of the new GroupSchemesOverABase §4.10 uses three standard inputs it does not name.

In `packages/TwistedBundlesAndHermitianPencils/additions/multiplication-by-n-surjective-on-connected-commutative-groups.md` the route says that a morphism of smooth groups whose differential at a point is invertible is étale there, that étaleness descends along `Spec k̄ → Spec k`, and that a nonempty scheme locally of finite type over an algebraically closed field has a rational point; its Needs line lists none of them. An implementer has to find them. The second is at the pin: Mathlib's instance `DescendsAlong @Etale (@Surjective ⊓ @Flat ⊓ @QuasiCompact)` in `Mathlib/AlgebraicGeometry/Morphisms/LocalFlatDescent.lean`. Name it on the Needs line, and name what gives the other two (a pinned declaration, or a locator the supplier's README already has) or say in the route that they are proved on the way.

## N01 — The supplier's own lists do not yet mention §4.10: the Dependencies of GroupSchemesOverABase Layer 4 need "4.10 uses 4.5 and 4.6" and its Downstream consumers an entry for this roadmap's §0.1; a package unit cannot carry them, so they are for the port.

## N02 — The manifest's locator for OAI26lib lists Birational.lean, SurfaceStrong.lean and EffectivePlaces/FrobeniusGerm.lean, which the README never cites, although Birational.lean holds the library's form of 3.2 (`br_birational` has exactly its hypothesis, an isomorphism over a nonempty open). Cite the files where they are used or drop them from the locator.

## Questions for the author

- The Lean headline `exists_pow_eq_pow_of_numericallyTrivial` is a statement about Picard groups alone, on the carriers of AlgebraicModuliForArithmeticGeometryPartII's acceptance test (`LineBundleClass`, `NumericallyTrivial`), and the triage placed its home at that roadmap's §2.5. Is the divisibility half of 0.1 meant to stay here for good, with only the ℓ-adic consequence being this roadmap's subject? I did not settle which roadmap a text on Picard schemes would put it in, so I raise no remark.

## Verified sound

### Round 1 findings

- **F01 (multiplication by `n` belongs in GroupSchemesOverABase): repaired.** `additions.json` now records supplier GroupSchemesOverABase, layer "Layer 4: groups over a field and their ranks", id 4.10; the unit opens "### 4.10 Multiplication by an invertible integer on a connected commutative group scheme"; the README's route reads "The group G⁰(k) is n-divisible by GroupSchemesOverABase §4.10, as G⁰ is connected, commutative and of finite type over the algebraically closed field k and n is invertible in k". §0.2 is gone and nothing cites it. On main Layer 4 ends with §4.9 (line 806) before its Examples (line 854), the README mentions no 4.10, and no other open pull request or package adds one, so 4.10 is the id the layer takes. The Needs line is C01.
- **F02 (the ℙ¹ Check of 4.3 needs `m` invertible): repaired.** The Check now reads "For X = ℙ¹ over an algebraically closed field k, Z = {0, ∞} and m ≥ 1 invertible in k", and a second Check gives the characteristic-two control. Both recomputed below. The same pattern elsewhere: the Checks of 1.1 and 4.4 on `ℙ¹` and `ℙ²` stand under invertibility; the third Check of 4.3 (`H¹(ℙ¹, {0}; ℤ/m) = 0`) holds for every `m`, since `H¹(ℙ¹, ℤ/p) = 0` in characteristic `p` as well.

### Adversarial pass

Rows for the passages the repair changed or added, the fifteen sampled targets, the headlines and the targets the findings touch. Cohomology is étale.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| GroupSchemesOverABase 4.10, surjectivity | `𝔾_a`, char `p`, `n = p`; `μ_p/𝔽_p`, `n = p + 1`; constant `ℤ/2`, char ≠ 2, `n = 2`; `n = −1`; `n = 0` | `(p : k) = 0`, excluded, and `[p] = 0` misses 1; `t^(p+1) = t`, the identity, while `(μ_p)_red = 1`; image `{0}` of two points, not connected so excluded; inversion, bijective; `(0 : k) = 0`, excluded | holds exactly on the admitted cases | none |
| 4.10, étaleness without connectedness | `𝔾_m`: `d(tⁿ) = n·tⁿ⁻¹`; `n = p`; constant `ℤ/2`, `n = 2` | unit for `n` invertible; `0` for `n = p` (a homeomorphism, not étale); each copy of `Spec k` maps isomorphically onto the unit point | étale needs `n` invertible, not connectedness | none |
| 4.10, points | `𝔾_m` over `ℝ`, `n = 2`; over `ℂ` | fibre over `−1` is `Spec ℂ`, nonempty, no real point; every `z ≠ 0` has a square root | algebraic closure needed for points only | none |
| 4.10, Lean | both declarations appended to the supplier's file | `LocallyOfFiniteType G.X.hom`, `ConnectedSpace G.X.left` (resp. `Smooth G.X.hom`), `(n : k) ≠ 0` all in the elaborated types; 25 + 2 `sorry` warnings, nothing else | agrees with the unit | none |
| 0.1 and its Lean statement | Enriques `Y`, char ≠ 2, `n = 2`; `E/ℂ`, `P − Q` of infinite order; `O(1, −1)` on `ℙ¹ × ℙ¹`; `X = ∅`, `X = Spec k`; `n = 0` | `ω_Y = (0, 1) ∉ 2·(ℤ¹⁰ ⊕ ℤ/2)`, `ω_Y² = 1`, so `m = 2` and not 1; `E(ℂ)` divisible, `m = 1`, no power of `L` trivial; degree `1 − 1 = 0` on the diagonal, `1` on a ruling, `O(m, −m)` an `n`-th power iff `n ∣ m`; `Pic = 1`, `m = 1`, `b = 1`; `(0 : k) ≠ 0` false | holds; `m` needed; one curve does not suffice | none |
| 4.3 Check, `m` invertible | `ℙ¹` over `𝔽̄₂`, `Z = {0, ∞}`, `m = 3` | `H⁰ = ker(ℤ/3 → (ℤ/3)²) = 0`; `H¹ = coker = ℤ/3` (`H¹(ℙ¹) = 0`); `H¹(Z) = H²(Z) = 0`, so `π` is an isomorphism onto `H²(ℙ¹, ℤ/3) = ℤ/3` | true | none |
| 4.3 Check, char 2 | same pair, `m = 2` | Artin–Schreier: `x² − x` onto `k`, `H¹(O) = H²(O) = 0`, so `H¹(ℙ¹, ℤ/2) = H²(ℙ¹, ℤ/2) = 0`; relative `H² = 0`, relative `H¹ = ℤ/2` | true, and refutes the unhypothesised form | none |
| 1.1 | `Spec ℚ_p`, `n = 2`; `ℙ¹`, levels `ℓ`, `ℓ²` | `Pic/2 = 0`, `H²(μ₂) = ℤ/2 = Br[2]`, `Br/2 = (ℚ/ℤ)/2 = 0`; `ζ ↦ ζ^ℓ` is the triple (power, power, id) of Kummer sequences, so `c₁ ↦ c₁`; the inclusion is (incl, id, power), so `c₁ ↦ ℓ·c₁` | torsion term and both transition laws right | none |
| 1.2(a), (b) | `Spec ℝ`, `ℓ = 2`; `ℙ¹`; the strictness route step by step | levels `ℤ/2`, transitions `×2 = 0`, limit `0 = T₂Br(ℝ)`; `ℤ_ℓ ≅ lim Pic/ℓⁿ`, kernel of the projection to level `m` is `ℓᵐℤ_ℓ`; right square of (power, power, id) commutes (`ζ^(ℓⁿ⁺¹)` both ways), boundary images map onto each other, `ℓᵐ` on `μ_(ℓⁿ⁺ᵐ)` = transition then inclusion, so `(ℓᵐw)_(n+m) = incl(w_n) = x_(n+m)` | exact and strict for every scheme | none |
| 1.2(c) | `Spec ℂ(t)`, `i = 1` | `ℂ(t)^× = ℂ^× ×` free group on the `t − a`; `ℂ^×` divisible, so the limit is the ℓ-adic completion of a free group of infinite rank | hypothesis needed | none |
| 1.3 | Enriques, `ℓ = 2`; `⊔_ℕ ℙ¹_ℂ`; `E × E′` | `M = ℤ₂¹⁰ ⊕ ℤ/2 = S`, `Br′` finite so `T₂ = 0`; `M = ∏ℤ_ℓ = ker κ` (each `H²(ℙ¹, 𝔾_m) = 0`) but a vector with ℤ-independent coordinates is outside the span; rank `6 − (2 + rk Hom)` | saturation is of `M/S`; finite generation needed | none |
| 2.2 | `ℙ¹ × ℙ¹`; Enriques `ω_Y`; `X = ∅` | rulings give the functionals `(a, b) ↦ b` and `↦ a`, joint kernel `0`, `ρ = 2`; integral class nonzero with every curve degree `0`; `ρ = 0`, `N = 0` | holds over every algebraically closed field | R03 |
| 2.4 | abelian surface, `f = [m]`; `ℙ²`; dimension 3 | `m²` on `Λ²H¹(1)` and on the quotient; `W = 0 = V_ℓ`; `dim W = b₂ − dim A₁`, `dim V_ℓ = b₂ − ρ`, equal iff `dim A₁ = ρ` | holds; the remark on dimension ≥ 3 is right | R03 |
| 3.1 | a closed point of `ℙ¹_ℝ` with residue field `ℂ`; a flat `Spec L → X` | `ℤ/2 → Br(ℂ) = 0` kills a class that is nonzero at a real point; flat local map to a field makes `Spec O_(X,x)` one point, so `x` is generic, and a monomorphism of field spectra is an isomorphism | flatness needed; the API bullet is right | R03 |
| 3.2 | `Spec ℂ → Spec ℝ`; a dense open | kernel `ℤ/2`, no open over which it is an isomorphism; `η` factors | holds | R03 |
| 4.1 | `𝔸¹`; `Spec k ⊔ Spec k` with the model `Spec 𝔽_(p²)`; `ℙ¹` over `𝔽̄₂`, `ℓ = 3` | `F_n : T ↦ T^(pⁿ)`, `ν_n` on scalars, product `Φⁿ`; `a ⊗ c ↦ aᵖ ⊗ c` swaps the factors of `k × k`, `F₂ = id`; `F₁^*O(1) = O(2)`, so `F₁^* = 2`, `ν₁^* = 1`, product `2 = p` | germ canonical; twist convention as stated and as EtaleCohomologyFoundations §F.10.2's Checks (`q⁻¹` on `μ`) | none |
| 4.2 | `n = 0`; the variant `F_n^*x = x`; converse `F_n^*x = pⁿx ⇒ ν_n^*x = x` | `ν₀ = id`; eigenvalues of absolute value `pⁿ ≠ 1`; `F^*(ν^*x − x) = 0` and `ν^*F^* = pⁿ` injective on a torsion-free module | both forms equivalent for `ℓ ≠ p` | R03 |
| 4.3 | `Z = ∅`, `Z = X`; `(ℙ¹, {0}) → (ℙ¹, {0, ∞})` | `j_!j^*A = A`, resp. `0`; `f⁻¹(U) ⊂ U′` since `Z′ ⊂ f⁻¹Z`; induced map `ℤ/m → 0` | direction of maps of pairs right | none |
| 4.4 | `t = 0`; `b = ℓᵗ`; a unit `u`; `ℙ²`, `Z = ∅`; `ℓ = char k` | `ℤ/1 = 0` forces `B ≥ 1`; a `t`-dependent bound holds always; `β_(ζ∘u)(v) = u·β_ζ(v)`, same order; class `a` has degree `a` on a line, so only `0` is curve-zero; only `t = 0` has a root datum, `B = 1` | quantifier order essential | R03 |
| 5.1 | `q = pⁿ` against weights; `B = 3`; `Z = ∅` | on `H¹(Z, ℚ_ℓ(1))`: geometric Frobenius `p^(−n/2)`, times `pⁿ`, gives `p^(n/2) ≠ pⁿ` for `n ≥ 1`, also on the quotient that is the image; each `b ≤ 3` divides `3! = 6` and `6·ℓ^(a+b)x = 0` forces `x = 0`; no `H¹` term | route complete | R03 |
| 5.2 | point `⊔ ℙ¹ ⊔ ℙ²`; `∅` | all three Tate modules `0`; empty product `0` | holds | none |
| 5.3 | non-split quadric; the converse Check | invariants `ℚ_ℓ(a + b)`, `a + b = c₁(Nm O(1, 0))`, division by 2 in `ℚ_ℓ`; a semisimple operator lifts fixed vectors of a quotient, so a fixed `x ∈ V_ℓ` comes from `N`, hence is `0` | holds, rationally | none |
| Conventions (iii) | `Spec ℚ`, `n = 3`; two complex points | 1 section of `μ₃` against 3; the two data differ by `(1, 2)`, not a scalar; an isomorphism `ℤ/n → μ_n` is the same as the filed primitive root `ζ` (image of 1) | holds, and equals the filed definition | none |

### Sources, sampled

OAI26TCD and KLE05 were read in the cached texts; the formal library's files are cached one by one and I opened each one cited.

- KLE05: Remark 5.25 is on printed p. 51 (KLE05 line 2417: `X` normal, integral, projective over an algebraically closed field, the reduced `Pic⁰` an abelian variety); Theorem 6.3 on pp. 52–53 (line 2498: τ-equivalence and numerical equivalence, `X` projective); Proposition 6.12 on p. 57 (line 2724: open, and closed of finite type for `X` projective). 0.1 attributes the projective case to them and the proper case to AlgebraicModuliForArithmeticGeometryPartII §2.5, which is what that section states.
- OAI26TCD: Lemma 3.1 and display (3.1) on printed p. 18 (lines 928, 940), Definitions 3.2–3.3 on p. 19 (lines 973, 978), Theorem 3.11 on p. 21 (line 1105). The Scope paragraph describes them correctly (the manuscript's left term is `NS ⊗ ℤ_ℓ`, it uses the Hodge index theorem at line 944 and a norm argument at lines 934–937).
- OAI26lib, by sampled target: 1.1 Kummer.lean (`c1_zero_iff`, `toBr_zero_iff`, hypothesis `Good n X`); 1.2 LimExact.lean (`toUTower_lim_surjective`, `strict`, `finite_Z_of_level`); 1.3 Tate.lean (`mem_spanZ`, `mem_spanQ`, `saturated`, under `Module.Finite ℤ_[ℓ]`) and Strict.lean (`Strict.mem_of_dense`); 2.2 CurveDetection.lean (`curve_detect`: integral surface, `FFAlg k`); 2.4 SurfaceDecomposition.lean (`surface_lift`: `q : ℕ`); 3.1 Generic.lean (class `Generic`, as the Check says); 3.2 Birational.lean (`br_birational`); 4.1–4.2 Strong.lean (`motion`, `StrongTate`, quantified over a filter of large `n`); 4.3–4.4 CurveZero.lean and Exclusion.lean (`CurveZero`, `absBr`, `Bound`: `∃ B, ∀ t z v`, `0 < b ∧ b ≤ B`); 4.5 Exclusion.lean (class `Exclusion`, the bound inside the filter, so it may depend on `n`); 5.1 SurfaceStrongProof.lean (`strong_of_bound`: `X`, `D` integral). In every case the README's statement is the library's or wider, and where wider the README proves the extension by its own route. 5.2 and 5.3 have no locator of their own: 5.2 rests on 5.1, 3.2 and 4.2, and 5.3's norm step is the manuscript's (above). 0.1 is sourced to KLE05 and the suppliers.

### Supplier citations of the changed sections

Resolved on main at commit 8c9484b, the supplier READMEs under `TauCetiRoadmap/<Name>/README.md`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | line 35 | yes | degrees, finite pullback law |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | line 92 | yes | numerical triviality; normalisation form |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | line 186 | yes | `Num = Pic/Pic^τ`, on `numericallyTrivialClasses` |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | line 389 | yes | Picard scheme of every proper `k`-scheme, locally of finite type |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | line 442 | yes | cokernel in `Br(X^aff)`, zero over an algebraically closed field |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | line 455 | yes | `Pic^τ = ⋃[n]⁻¹(G⁰)`, open, closed, finite type, points = numerically trivial classes |
| 0.1 | GroupSchemesOverABase §4.6 | line 709 | yes | `G⁰` open, quasi-compact, geometrically irreducible |
| 0.1 | GroupSchemesOverABase §4.10 | the package's unit, applied after §4.9 | yes | divisibility of `G(k)` for `G` connected, commutative, locally of finite type, `k` algebraically closed |
| 0.1 | SchemeAndStackFoundations §2.11 | line 5389 | yes | `hilbert90` for every scheme |
| 0.1 | EtaleCohomologyFoundations §0.9 | line 1832 | yes | Kummer `c₁`, `n` invertible on a qcqs scheme |
| 1.1 | SchemeAndStackFoundations §2.1 | line 4650 | yes | `Sheaf.H.pullback` for an exact additive pullback with its comparison of constant sheaves; naturality |
| 1.1 | SchemeAndStackFoundations §2.11 | line 5389 | yes | small-site Kummer sequence and `hilbert90` |
| 1.1 | SchemeAndStackFoundations §2.22 | line 6227 | yes | `brauer_kummer_sequence`, `n` invertible on `X`; `Br′` |
| 1.1 | EtaleCohomologyFoundations §0.9 | line 1832 | yes | Kummer `c₁`, `n` invertible on a qcqs scheme |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | line 375 | yes | `Λ(1) = Λ ⊗ μ_n`, twists and all coefficient reductions |
| 1.2 | EtaleCohomologyFoundations §F.3 | line 1059 | yes | `Hⁱ(X, K)` finite for `X` proper of finite type over a separably closed field; nothing claimed for other schemes |
| 2.1 | EtaleCohomologyFoundations §0.11 | line 1899 | yes | smooth trace and curve duality, normalised by `c₁(O(1))` on `ℙ¹` |
| 2.1 | EtaleCohomologyFoundations §F.0.3 | line 375 | yes | finite twists and their reductions |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | line 1073 | yes | cycle class is `c₁` in codimension one; `Tr ∘ cl` is the degree on 0-cycles of a proper `X` over `k̄` |
| 2.1 | SchemeAndStackFoundations §2.16 | line 5625 | yes | `curve_Gm_cohomology`: smooth curve over an algebraically closed field |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | line 35 | yes | degree of a line bundle on a curve |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | line 92 | yes | numerical triviality tested on normalisations of integral curves |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | line 186 | yes | `Num = Pic/Pic^τ` |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | line 217 | yes | `Num` finite free for a proper scheme over a field |
| 2.3 | EtaleCohomologyFoundations §0.11 | line 1899 | yes | perfect trace pairing |
| 2.3 | EtaleCohomologyFoundations §F.3 | line 1059 | yes | finiteness at each level, hence finite-dimensional rational groups |
| 2.3 | EtaleCohomologyFoundations §F.6 | line 2004 | yes | Gysin map of a smooth pair and `i_*(a ∪ i^*b) = i_*a ∪ b` |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | line 1073 | yes | cycle class, proper pushforward and degree |
| 2.3 | SchemeAndStackFoundations §5.1 | line 9154 | yes | Chow groups of a locally Noetherian scheme and the divisor class comparison |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | line 92 | yes | the curve pairing that defines numerical triviality |
| 2.4 | EtaleCohomologyFoundations §F.3 | line 1059 | yes | finite generation, for the comparison of rational quotients |
| 3.1 | PurityForFlatCohomology §7.4 | line 2441 | yes | regular local rings are factorial |
| 3.1 | PurityForFlatCohomology §7.9 | line 2608 | yes | (b): noetherian, integral, regular; injection at the generic point and torsion |
| 3.1 | SchemeAndStackFoundations §2.22 | line 6227 | yes | `Br′` and its torsion through the Kummer sequence |
| 4.1 | SchemeAndStackFoundations §0.9 | line 767 | yes | schemes of finite presentation and their morphisms descend along a cofiltered limit with affine transitions |
| 4.1 | SchemeAndStackFoundations §0.29 | line 2458 | yes | `frobenius`, `frobenius_naturality`, with no Noetherian hypothesis |
| 4.1 | EtaleCohomologyFoundations §F.0.4 | line 423 | yes | topological invariance of the étale site, for Frobenius |
| 4.1 | EtaleCohomologyFoundations §F.10.2 | line 1398 | yes | `q`-power pullback is the geometric action, inverse to the arithmetic one; twists carried |
| 4.3 | EtaleCohomologyFoundations §0.7 | line 724 | yes | extension by zero, `j_! ⊣ j^* ⊣ j_*`, the open–closed sequence for abelian sheaves |
| 4.3 | EtaleCohomologyFoundations §F.3 | line 1059 | yes | finiteness for constructible coefficients on a proper scheme, applied to `j_!` |
| 4.3 | SchemeAndStackFoundations §2.1 | line 4650 | yes | cohomology pullback and its naturality |
| 4.3 | SchemeAndStackFoundations §2.11 | line 5389 | yes | exactness of finite pushforward |
| 5.1 | DeligneWeightsAndPurity §0.12 | line 274 | yes | purity for `(V, F)` at `q` iff for `(V, F^r)` at `q^r` |
| 5.1 | DeligneWeightsAndPurity §1.7 | line 532 | yes | `H¹` of a geometrically connected smooth proper curve has weight one |
| 5.1 | EtaleCohomologyFoundations §F.3 | line 1059 | yes | finite generation over `ℤ_ℓ`, to clear torsion |
| 5.1 | EtaleCohomologyFoundations §F.10.2 | line 1398 | yes | Frobenius conventions for the eigenvalues |
| 5.3 | MotivesAndAlgebraicCycles §2.7 | line 482 | yes | étale realisation with cycle classes and Galois action |
| 5.3 | MotivesAndAlgebraicCycles §7.2 | line 1449 | yes | Tate predicate in codimension one; its "strong Tate" is another notion, as 4.2 says |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | line 523 | yes | norm of Picard classes along a finite field extension, `Nm(pr^*L) = L^n` |
| 5.3 | SchemeAndStackFoundations §2.11 | line 5389 | yes | `Pic = H¹(𝔾_m)` and Kummer classes |
| 5.3 | SchemeAndStackFoundations §2.15 | line 5597 | yes | `etale_cohomology_limits` and the Galois comparison over a field |
| 5.3 | SchemeAndStackFoundations §3.5 | line 7078 | yes | `lineBundleNorm` along a finite locally free morphism |
| 5.3 | SchemeAndStackFoundations §5.1 | line 9154 | yes | `CH¹ = Pic`, on the regular integral components |
| 5.3 | EtaleCohomologyFoundations §F.3 | line 1059 | yes | finiteness at each level |
| 5.3 | EtaleCohomologyFoundations §F.4.2 | line 1470 | yes | `RΓ(X, K_ℤℓ) ≅ Rlim RΓ(X, K_n)` under the finiteness used here |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | line 1073 | yes | cycle class, pushforward and trace |
| 4.3 (Checks) | EtaleCohomologyFoundations §0.9 | line 1832 | yes | one `Λ(−i)` in degree `2i` for projective space over a separably closed field |
| 4.3 (Checks) | SchemeAndStackFoundations §2.11 | line 5403 | yes | `artinSchreier_sequence` |
| 4.3 (Checks) | SchemeAndStackFoundations §2.16 | line 5625 | yes | `tsen_theorem` |
| GroupSchemesOverABase 4.10 | GroupSchemesOverABase §4.5 | line 633 | yes | `exists_reduced_subgroup`, perfect field, locally of finite type |
| GroupSchemesOverABase 4.10 | GroupSchemesOverABase §4.6 | line 709 | yes | connected ⇒ `G = G⁰`; formation commutes with field extension |

For the sections no repair touched I rely on the round 1 table, which gives a line for each of its 57 citations at the same commit of main; I reopened the headings of all of them (every one is where that table says) and the text of the ones that carry hypotheses: SchemeAndStackFoundations §2.22 (`brauer_kummer_sequence`, `n` invertible on `X`), §2.16 (`curve_Gm_cohomology`, a smooth curve over an algebraically closed field), PurityForFlatCohomology §7.9(b) (noetherian, integral, regular), EtaleCohomologyFoundations §0.11 (trace normalised by `c₁(O(1))` on `ℙ¹`) and §F.10.2, AlgebraicModuliForArithmeticGeometryPartII §§1.2, 2.8, 2.12(b), DeligneWeightsAndPurity §1.7 (geometrically connected curve, also after finite extensions), MotivesAndAlgebraicCycles §7.2 (Tate in codimension `p`; "strong Tate" there is the Galois-stable complement, as 4.2 says), WeilConjectures §7.12.

Dependency check: `depcheck: 65 roadmaps, 236 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The roadmap stands in the merge order right after AlgebraicModuliForArithmeticGeometryPartII, its last supplier there; GroupSchemesOverABase and SchemeAndStackFoundations are on main.

### Library and Lean file

All 35 Mathlib and Tau Ceti names in the README, the module docstring and the unit resolve at the pins, checked together in one test file that elaborates with no error; among them `TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial` (`TauCeti/AlgebraicGeometry/IntersectionNumber/NumericallyTrivial.lean`: intersection number zero with every integral closed curve of dimension one), `AlgebraicGeometry.Scheme.GmEtale` and `muEtale` (`TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean`), `TauCeti.GroupScheme.surjective_of_isOpen_range` (`TauCeti/AlgebraicGeometry/GroupScheme/Surjective/AlgClosed.lean`), `AlgebraicGeometry.Scheme.Hom.qPowerFrobenius_baseChange` (`TauCeti/AlgebraicGeometry/Frobenius/FiniteField.lean`), `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing` (`Mathlib/RingTheory/Filtration.lean`).

`lake env lean` on `packages/TwistedBundlesAndHermitianPencils/Suggested.lean`: one warning, the `sorry` of its one theorem, nothing else; no `set_option`, no definition, no sorry'd data. `#check` shows every binder (`[Field k] [IsAlgClosed k]`, `x`, `[IsProper x]`) in the type, which is 0.1. One-tactic probe on that theorem: `simp`, `rfl`, `infer_instance` and `exact ⟨1, …⟩` with the trivial witness all fail; it is not padding.

Headlines against the Lean file: the divisibility statement of 0.1 is stated. The other four (1.2–1.3; 2.2 and 2.4; 5.1; 5.2–5.3) are named in the module docstring with what they lack. I checked the reason at the pins by writing the carriers out: `TauCeti.TateModule ℓ ((Scheme.GmEtale X).H 2)` and the map `Sheaf.H.map (Scheme.muToGmEtale X (ℓ ^ n)) 2` elaborate, so the target of κ and its levels exist on one scheme; what does not exist is the identification of `LineBundleClass X` with `H¹` of `GmEtale X` (no scheme-level Hilbert 90 in the pinned Tau Ceti, only the Galois-cohomology one) and any comparison of `f⁻¹μ_n` with `μ_n`. So the exact sequence, whose left term is `Pic`, is not statable, and stating the surjectivity of κ alone would be a weakened substitute; the docstring is right. The only backticked name the README gives as this roadmap's own, `exists_pow_eq_pow_of_numericallyTrivial`, is declared.

Downstream use: divisibility of numerically trivial bundles (Summary, 0.1), 5 clauses: proper over `k` → Mathlib `IsProper`; algebraically closed → `IsAlgClosed`; numerically trivial → Tau Ceti `NumericallyTrivial`; one `m` for all `L`, `n` → 0.1 via AlgebraicModuliForArithmeticGeometryPartII §2.5 and GroupSchemesOverABase §4.6; `n`-th roots → GroupSchemesOverABase §4.10. Stated in Lean; elaborates with no further hypothesis.

Downstream use: the bound gives the strong property (Summary, 5.1), 7 clauses: `k` an algebraic closure of `𝔽_p` → Layer 4 opening; surface → Conventions (ii); `Z` smooth of dimension ≤ 1 → 5.1; relative classes and `π` → 4.3; curve-zero classes, Brauer image, bound with `B` before `t` → 4.4; germs `F_n`, `ν_n` → 4.1; strong at ℓ → 4.2. Not statable: the pullback comparisons named in the docstring.

Downstream use: Tate for divisors over a finite field (Summary, 5.3), 6 clauses: `X₀` smooth projective over finite `F` → 5.3; `CH¹ = Pic` → SchemeAndStackFoundations §5.1; cycle class = `c₁` → EtaleDualityAndPerverseSheaves §1.3; Galois invariants and `ν_n` → 4.1 with EtaleCohomologyFoundations §F.10.2; strong at ℓ → 4.2, and under `Excl(p)` → 4.5, 5.2; the predicate concluded → MotivesAndAlgebraicCycles §7.2.

### Duplication and ownership

By object, on main and at the open heads: no roadmap states a Tate module of a Brauer group, the limit `lim Pic(X)/ℓⁿ`, a "strong" property of this kind, curve-zero classes, or the divisibility of numerically trivial bundles; "Frobenius germ" occurs only in PadicDifferentialEquationsAndRigidCohomology, for another object; "root datum" elsewhere is the root datum of a reductive group. Extension by zero and the open–closed sequence are EtaleCohomologyFoundations §0.7's and are cited. No open pull request changes this roadmap, drops an id it cites, or adds a §4.10 to GroupSchemesOverABase. Two open roadmaps built on the same manuscript (PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation) cite it as a reference and state none of these objects. DivisorClassesOnSurfacesOverFiniteFields and RankGapsOnThickCrosses, which the Scope names as planned, are board designs only; their texts are not in the checkout, so what they own was not compared (see the human reviewers' list).

Overlap check: read AlgebraicModuliForArithmeticGeometryPartII, PurityForFlatCohomology, SchemeAndStackFoundations, DynamicalDegreesOfRationalMaps and MinimalModelProgramDictionary; Picard scheme, `Pic^τ` and `Num` → AlgebraicModuliForArithmeticGeometryPartII; injectivity of `H²(X, 𝔾_m)` at the generic point → PurityForFlatCohomology §7.9; the finite-level Kummer sequence and `Br′` → SchemeAndStackFoundations §2.22 (the ℓ-adic limit is R02); nothing shared with the other two.

### Filed text

| filed | in the roadmap | carried |
|---|---|---|
| Conventions (i)–(iii), (v) | Conventions (i)–(iii), (v) | reworded; `Br X` written `H²(X, 𝔾_m)`; root datum as an isomorphism `ℤ/n → μ_n`, equivalent to the filed `ζ`; citations of DivisorClassesOnSurfacesOverFiniteFields §§1(a), 1(d)–(e), 2(a) not carried, that roadmap being a board design that cannot be cited, the objects taken from Tau Ceti, SchemeAndStackFoundations §§2.11, 2.22 and EtaleCohomologyFoundations §0.9 |
| Conventions (iv) | Conventions (iv) | same |
| §1(a) | 1.1(a) | cited: SchemeAndStackFoundations §2.22 |
| §1(b), (c) | 1.2, 1.3 | statements same; filed as an addition to SchemeAndStackFoundations §2.22, owned here: R02 |
| §2(a) | 2.1 | same, over every algebraically closed field |
| §2(b) | 2.2 | wider; filed form and its citations (WeilConjectures §7.12, SchemeAndStackFoundations §5.10) only in a Check: R03 |
| §2(c) | 2.3(b)–(c) | carried, as an equivalence |
| §2(d) | 2.4(c) | wider: R03 |
| §3(a), (b) | 3.1, 3.2 | wider: R03; PurityForFlatCohomology §8.10 (description of the image) not used |
| §4(a) | 4.1 | reworded: germs through models, the filed laws proved as bullets |
| §4(b) | 4.2 | narrower (`ℓ ≠ p`): R03 |
| §4(c) | 4.3 | carried, for sheaf coefficients and closed subschemes |
| §4(d) | 4.4 | narrower (`m` invertible, `ℓ ≠ char k`): R03 |
| §4(e) | 4.5 | same, as `Excl(k)` field by field and `Excl(p)`; hypothesis, never asserted, as filed |
| §5(a) | 5.1 | wider: R03 |
| §5(b) | 5.2 | same, under `Excl(k)` for the one field |
| §6(a)–(d), bridge, addition to AlgebraicModuliForArithmeticGeometry | none | NOT CARRIED: absent from the accepted design; R01 |
| statuses | Scope paragraph on the formal library | none made conditional; wording C03 |

Beyond the filed text: 0.1 (divisibility of numerically trivial bundles, with its supplier addition GroupSchemesOverABase §4.10), which replaces the filed route of §2(b) through torsion of numerically trivial bundles over finite fields; 5.3, the passage from the strong property to divisors, which the filed text leaves to DivisorClassesOnSurfacesOverFiniteFields §11; the Checks, examples and API bullets. Each is true by the rows above.

Filed text: 6 sections compared (20 lettered statements and the Conventions); departures: R01, R02, R03.

### Copyright and scope

Wording: 22 passages put beside the sources at their locators (the route of 0.1 and the Lean docstring against KLE05's three items; 1.2(a), the integral step of 5.1, the norm step of 5.3 and two Scope paragraphs against OAI26TCD p. 18–19; the statements and Checks of 1.2, 1.3, 2.2, 2.4, 3.1, 3.2, 4.1, 4.2, 4.4, 4.5, 5.1 against the docstrings and signatures of the eleven library files). No sentence is shared; the longest common run is four words ("but not on the", in the Check of 4.5 against the module docstring of Exclusion.lean), in a statement of a dozen words that the mathematics fixes. Arrangement: the manuscript's contents (fourteen sections in three parts, OAI26TCD lines 324–342) have no counterpart in Layers 0–5, which draw on its §3.1 alone; the library is a module tree, of which four files feed Layer 1, two Layer 2, two folders Layer 4, and none Layer 0 or 5.3; the order of the layers is forced by the Needs lines (1.1 → 1.2 → 1.3; 2.2 needs 0.1 and 2.1; 4.2 needs 1.3; 5.1 needs 2.4 and 4.4; 5.2 needs 3.2). Nothing is reused as it stands, and the one Lean declaration shares neither name nor statement with the library.

Source independence: 22 passages compared with 3 sources, none shared; largest share OAI26lib, 11 of 19 locators (a file or a numbered item counted once); contents compared with OAI26TCD and with the module tree of OAI26lib: independent.

Research link: Layers 1–5 are the Kummer-theoretic reduction of the Tate conjecture for divisors on surfaces over finite fields to a bound on Brauer orders, as in OpenAI (2026), Lemma 3.1 and Theorem 3.11, and its formal library; Layer 0 rests on Kleiman (2005), §6. Rests on the sources read and the README's Scope.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying the Kummer and surface-Tate interfaces here. The field is algebraic/arithmetic geometry; the opened Tate manuscript and Kleiman's Picard theory establish the research connection. Native schemes, Picard classes, numerical triviality and Tate modules provide contact with the pins. The wider statements have explicit classical supplier derivations.

`metadata.toml`: `topic = "math.AG"`, `core = true`, as an algebraic geometry roadmap should have. All three cited works are in the manifest, with printed pages.

## Not verifiable

- The formal library was read as text; nothing of it was built, so "proved there" means a lemma with a proof term in the file, under the class hypotheses the filing lists.
- KLE05 was read in arXiv v1; the numbering of the published chapter was not compared, as the manifest says.
- DivisorClassesOnSurfacesOverFiniteFields and RankGapsOnThickCrosses have no README in the board checkout and are not in the list of packages under review, so the filed citations of them, and whether 5.3 meets something the first plans, could not be checked.
- Theorem 3.11 of OAI26TCD was compared with 4.5 through the opening of its statement (OAI26TCD lines 1105–1106) and the filed text's account of it; I did not read its clauses (i)–(iv) in full.

Automatic checks set aside as false positives: the lead that GroupSchemesOverABase has no §4.10 on main (it is the section this package's addition creates), and the listing of a second declaration named "morphism" in the Lean file (a word of the theorem's docstring; the file declares one theorem).

## Source issues

- none

## For the human reviewers

- Filed §6 (cochain gerbes) is absent because RankGapsOnThickCrosses is a board design only; the design moved it to a planned Part IV (README lines 954–961). Decide whether that move stands (R01).
- The filed text places the ℓ-adic Kummer limit in SchemeAndStackFoundations after §2.22; the triage and design made this roadmap its owner (README lines 924–931). Decide which (R02).
- §5.3 states the passage from the strong property to divisors, which the filed text leaves to DivisorClassesOnSurfacesOverFiniteFields §11, a board design whose text I could not read.
- Scope, personal mathematics: the cited works are by OpenAI (manuscript and library) and S. L. Kleiman; I was given no name of a pull-request author to compare them with. Decision 1 covers the unrefereed sources.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f849bb37d4dc221661505c1274c0878d5853919a", "job": "REV-PKG-TwistedBundlesAndHermitianPencils~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
