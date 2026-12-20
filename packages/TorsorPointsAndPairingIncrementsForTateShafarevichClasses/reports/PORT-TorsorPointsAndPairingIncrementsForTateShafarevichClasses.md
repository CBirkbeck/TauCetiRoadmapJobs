# Port report: TorsorPointsAndPairingIncrementsForTateShafarevichClasses

- Branch: `roadmap/torsor-points-and-pairing-increments-for-tate-shafarevich-classes`.
- Head: `f9a3a6916f31c9855b9a82040a57212dec25dfd3`.
- Base: `7aa8c96`. The worktree was clean when the job started.
- Commit message: `TorsorPointsAndPairingIncrementsForTateShafarevichClasses: roadmap (README, Suggested.lean, metadata)`.
- Committed files: `TauCetiRoadmap/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/README.md`, `TauCetiRoadmap/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/Suggested.lean` and `TauCetiRoadmap/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/metadata.toml`. Nothing outside the folder changed.
- Supplier additions: none. All five gap records of `additions.json` name this roadmap as their supplier (sections 2.3, 2.4, 3.3, 3.4, 3.5), so the port touches no other folder.
- Final state: the worktree is clean. Nothing was pushed, and no pull request, issue or comment was written. No Lean process is running.

## Validation

`lake build TauCetiRoadmap.TorsorPointsAndPairingIncrementsForTateShafarevichClasses.Suggested` exited 0. Its exact outcome line:

```text
Build completed successfully (14860 jobs).
```

There are **4 warnings**, each `declaration uses 'sorry'`, at lines 161, 234, 244 and 289. These are the four theorems `finite_sha_iff_exponentExists`, `shaFiniteness_tfae`, `weierstrass_sha_tfae` and `finrank_tateModule_pSelmer_of_periodBound`. There is no other warning and no error.

The push gate, run after the commit on a clean tree. Its exact summary line:

```text
gate TorsorPointsAndPairingIncrementsForTateShafarevichClasses: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The run before the commit differed only in `dirty=1`, for the untracked folder.

Dependency check (`gate --depcheck … --movable`), exact output:

```text
depcheck: 52 roadmaps, 178 edges, 0 problem(s)
```

There is no `UPWARD`, `CYCLE` or `moved:` line.

Section check (`gate --sections … --base origin/main`), exact output:

```text
sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the ported README found no cross-roadmap citation and no Lean name missing everywhere. It did not check names outside TauCetiRoadmap on this host, so those were checked in Lean, as follows.

**Signature and library check.** A temporary copy of `Suggested.lean` was elaborated once with the brief's build command, then restored. It had the extra imports needed and one `#check @name` line for each of:

- the 22 declarations of the file;
- 68 library names the README cites: every `TauCeti.*`, `WeierstrassCurve.*` and Mathlib name on a *Needs:* line or in the supplier contracts.

All 90 elaborated with no error. The pins are Mathlib `9a422c5` and Tau Ceti `f98bd9c`, and both package checkouts are at those commits.

Each elaborated type was compared with its README statement. No declaration lost a binder:

- `finite_sha_iff_exponentExists` and `weierstrass_sha_tfae` carry `[NumberField _]`, and `weierstrass_sha_tfae` also carries `[W.IsElliptic]`;
- `sha` and `pSelmer` carry `[NumberField K]`;
- `IsSymmetricPrincipal` takes `{A}` and an `InvertibleSheaf A.toScheme`;
- `finrank_tateModule_pSelmer_of_periodBound` is `PeriodBound → ∀ {K} [Field K] [NumberField K] (A) (p) [Fact p.Prime], …`.

Nothing changed in any signature. The only Lean edit is a docstring (below).

## Draft pull request body

This roadmap reduces the Tate–Shafarevich finiteness conjecture for abelian varieties over number fields to a bound on periods, and develops the descent theory at a prime power that finiteness yields.

- **Exponent bounds (Layer 1).** The kernels of restriction to a finite extension, of push-forward along an isogeny and of the product decomposition are each killed by an explicit integer. Since every Ш(A/k)[n] is finite, Ш(A/k) is finite exactly when it has finite exponent.
- **The reduction (Layer 2).** Five statements are proved equivalent:
  - (i) finiteness of every Ш;
  - (ii) finite exponent of every Ш;
  - (iii) the period bound for geometrically simple abelian varieties;
  - (iv) the same bound for those carrying a symmetric ample line bundle whose polarisation is an isomorphism;
  - (v) the persistence form at which a recent machine-written manuscript's torsor-point and pairing-increment argument aims.

  The layer also proves, in its suppliers' generality, the two facts the reduction needs: geometric simplicity is invariant under algebraic extension and isogeny, with the splitting into geometrically simple factors over the endomorphism field; and symmetric principally polarised models exist after a finite extension.
- **Descent at prime powers (Layer 3).** The change of level for abelian Selmer groups, the abelian p^∞ Selmer group with its exact sequence, structure and corank, and the action of field automorphisms. From these, given the period bound: the finiteness of Ш for elliptic curves, and for every abelian variety the identification of the divisible part of Sel_(p^∞) with A(K) ⊗ ℚ_p/ℤ_p, the equality of its corank with the Mordell–Weil rank, and the equivariant description of its rational Tate module.

The roadmap proves no case of the conjecture. Torsor points and pairing increments themselves are outside it, as its Summary says. `Suggested.lean` states the finiteness/exponent equivalence, the five predicates and their equivalence, the elliptic comparison and the corank theorem against the pinned Mathlib and Tau Ceti. The principal polarisations are expressed through Tau Ceti's Mumford family into the rigidified Picard functor.

## Roadmaps this one depends on that are still pull requests

None. Every cited roadmap is on main: SelmerIwasawaCohomology, ProfiniteCohomology, HeightsRationalPointsAndObstructions, AbelianSchemesAndArithmeticModuli, SatoTateGroups, EllipticCurves, AbelianVarietiesOverFiniteFields and KatoEulerSystems. RiemannHypothesisStatementsAndConsequences is also cited, in prose only; it is the nested roadmap under RiemannHypothesisForDirichletLFunctions. No section cites an id that only an open revision defines.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:

- four headline theorems;
- the definitions they need, each with a real body: the geometric-points carrier and its Galois action, `galoisModule`, `sha`, `RationalPoints`, `IsSimple`, `IsGeomSimple`, `IsSymmetricPrincipal`, the five predicates, `primaryPoints`, `primaryInclusion` and `pSelmer`;
- no sorry'd data, no `set_option`, no examples.

The module docstring names 3.2(a), (c) and (d) as not statable, because the pinned Tau Ceti has no Kummer map for abelian varieties. This was rechecked at the pin: no Tau Ceti file mentions both `Kummer` and `AbelianVariety`.

No headline statable at the pins is missing. 3.1(b) follows in one step from `weierstrass_sha_tfae` and `shaFiniteness_tfae` (index 3 → 1), and stays README-only. I considered stating "the kernel of Sel_(p^∞) → Ш[p^∞] is the maximal divisible subgroup" without the Kummer map. I rejected it: it is a weakened stand-in for 3.2(a), since it omits the identification with A(K) ⊗ ℚ_p/ℤ_p.

The one Lean edit applies the review's format note N05. The docstring of `IsGeomSimple` now says that over a field of characteristic zero it is the predicate of SatoTateGroups §8.3, and that the statements use it over number fields only. The README's Conventions now define `IsGeomSimple` over every field, as the Lean does. They add that in characteristic zero, the only case used, it is SatoTateGroups §8.3's predicate. The README and the Lean are now equally general.

## Supplier replacements and duplication removals

- **Added supplier citation.** Tau Ceti `TauCeti.AddCommGroup.maxDivisible` (`TauCeti/GroupTheory/Divisible/MaxDivisible.lean`: the greatest divisible subgroup, with a complement). It is now cited where 3.4(e) names the maximal divisible subgroup, on 3.4's *Needs:* line, and under "From Tau Ceti" in the supplier contracts. The README restated nothing about it, so nothing was deleted.
- **Duplication sweep, by object.** Searched on main and at the heads of the 407 open roadmap pull requests (`roadmaps grep`), and in the pinned Tau Ceti and Mathlib. Objects searched:
  - abelian Sel_(p^∞);
  - geometric simplicity under extension or isogeny;
  - symmetric principal polarisations after a finite extension;
  - finite exponent of Ш, restriction kernels on Ш, and Ш of a product;
  - `IsGeomSimple`, `sha`, `GeometricPoints`, `galoisModule`, `pSelmer`, `RationalPoints` and `PeriodBound` in every `Suggested.lean`;
  - a Galois module of abelian-variety points, simplicity, or `tateShafarevich` on abelian varieties in Tau Ceti.

  Results:
  - No second owner and nothing to delete.
  - SatoTateGroups §8.3 has the predicate and the test over the endomorphism field, not 2.3(a)–(d).
  - AbelianSchemesAndArithmeticModuli §A3.11 has principal quotients over an algebraically closed field, not symmetric models.
  - ArakelovGeometryAndAbelianHeights assumes a symmetric principal L and does not construct one.
  - The open revision of SelmerIwasawaCohomology that adds §2.12b (Weil restriction) uses the abelian `Sel_{p^∞}(A/K)` without defining it. Being a revision, it is not cited.
  - Neither SatoTateGroups' nor AbelianSchemesAndArithmeticModuli's `Suggested.lean` declares `IsSimple` or `IsGeomSimple`. HeightsRationalPointsAndObstructions' `Suggested.lean` does not declare `ShaFinitenessConjecture`.
  - No declaration here has the fully qualified name of a declaration in another roadmap.
- **Ownership against open work.** The 54 sibling checkouts and the open revisions were searched through `roadmaps grep` as above. `overlaps.md` lists no pull request that changes this roadmap, and no dropped or revision-only id.
- **"Scope and ownership" additions** (review C04). KatoEulerSystems §7.9 on main uses the abelian Sel_(p^∞)(A/K) as the direct limit of the Selmer groups of SelmerIwasawaCohomology §2.12a. Its target abelianBlochKatoComparison compares that group with the Bloch–Kato Selmer group. 3.4 is the definition and structure theory of that same group, so the two roadmaps agree and there is no second owner.

## Review remarks applied (accepted review of the package)

- **C01.** In "Scope and ownership", "the five predicates and their equivalence" now reads "the predicates (ii)–(v) of 2.1 and the equivalence of all five". 2.1 adds that `ShaFiniteness` is HeightsRationalPointsAndObstructions §6.5's `ShaFinitenessConjecture`, written for the number fields of the universe u: one object under two names.
- **C02.** 1.2 now says that for an isogeny φ, φ_* on Ш is the map whose kernel ends the descent sequence of φ in SelmerIwasawaCohomology §2.12a, since both are induced by φ on geometric points. A matching API bullet is added.
- **C03.** The overview opening is rewritten. Its first two sentences say what the roadmap builds: the reduction to a period bound and the descent theory. They also say that it contains neither the points of torsors nor pairing increments, and that the title names the manuscript's argument. The headline theorems, neighbours and layer guide are unchanged in content, and no claim is added. The overview is 560 words.
- **C04.** Applied, as described under the duplication sweep above.
- **N01.** In the supplier contracts, AbelianSchemesAndArithmeticModuli §A6.31 is split out as "used only in a Check of 2.3". A line for HeightsRationalPointsAndObstructions §1.3 is added: "used only in the Conventions", for the class of `y² = −(x⁴ + 1)`, which is §1.3's Check.
- **N03.** "descent to a finite field of definition" now reads "descent to a field of definition finite over the base field".
- **N04.** The Tate-module remark of 3.2 now cites 3.4(c)–(e).
- **N05.** Applied, as described above.
- **N02** (a textbook locator for 2.3): **not applied.** No legal textbook source with verified locators is in this package's manifest. Adding a reference with an unverified page would break the locator rule. The section derives (a)–(d) from SatoTateGroups §§8.2–8.3 and AbelianSchemesAndArithmeticModuli §§A3.3–A3.4 and A6.3–A6.5, and its route shows the derivation, which the brief allows.

The red-team rounds' remarks had already been applied in the package (FIX-RT~1 and ~2). Their texts were kept.

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Galois action `σ·P = P ∘ Spec σ` | `y² = x³ − x`, P = `(i, 1 − i)`, σ = complex conjugation; composition | `(1 − i)² = −2i = i³ − i`; `(1 + i)² = 2i = (−i)³ + i`; Spec(στ) = Spec σ ≫ Spec τ in diagrammatic order, so `(στ)·P = Spec σ ≫ Spec τ ≫ P = σ·(τ·P)` | left action, on coordinates | none |
| Conventions, upward Selmer maps | E(ℚ) = ℤP, levels 2 → 4 | `2Q = P ⇒ 4Q = 2P`, so `[P] ↦ [2P]`, of order 2 in ℤ/4; colim of ℤ/p^m along ·p is ℚ_p/ℤ_p | multiplication by p, not reduction | none |
| 1.1 restriction kernel | K = k; Reichardt–Lind `2y² = x⁴ − 17` over ℚ(√2) | index 1, kernel 0; `Y = 2y`: `Y² = 2x⁴ − 34`, points at infinity `Y/x² = ±√2`; the class has period 2 (a quartic double cover carries a degree-2 divisor, so period divides index 2) and dies over ℚ(√2); `[ℚ(√2):ℚ] = 2` | holds; bound attained | none |
| 1.2 push-forward, ψ∘φ = [n] | φ = ψ = id; φ = [n], ψ = id; φ = 0 on dim > 0 | kernel 0; kernel = Ш[n]; `ψ∘0 = 0 ≠ [n]` since [n] is an isogeny | holds; hypothesis needed | C02 sentence and API bullet |
| 1.2, φ_* = map of §2.12a's descent sequence | φ an isogeny | both maps are H¹ of the coefficient map A(k̄) → B(k̄) given by φ | agree | added |
| 1.3 products | B = 0; A = B = E; exponents 2 and 3 | Ш(A × 0) = Ш(A); `#Ш(E×E)[2] = (#Ш(E)[2])²` against the diagonal's `#Ш(E)[2]`; lcm 6, and 1, 2, 3 each fail on one factor | holds | none |
| 1.4 finite ⇔ finite exponent | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | finite G[n], infinite, no exponent; exponent 2, infinite G[2]; G[n] = 0, no exponent, infinite; exponent 1, finite | both directions hold under finite torsion; each hypothesis needed | none |
| 2.1 `IsSymmetricPrincipal` | `O((0))`, `O(2·(0))`, `O((P))` with 2P ≠ 0, `O(−(0))` on E; supersingular E in characteristic 2 | `t_a^*O((0)) = O((−a))`, so φ(a) = `O((−a) − (0))`, an isomorphism; φ_{L²} = 2φ_L with kernel E[2] of rank 4; `[−1]^*O((P)) = O((−P))` ≅ `O((P))` iff 2P = 0; degree −1 is not ample; E[2] is infinitesimal, so its field points are only 0, but the inclusion E[2] → E and 0 are distinct E[2]-points with the same image | passes, fails, fails symmetry, fails ampleness only; the quantifier over every T is needed | none |
| 2.1 criterion (φ_L iso ⇔ Mumford family injective on all T) | φ_L an isomorphism; kernel H ≠ 0 | composite of an isomorphism and the injection A^∨ ⊂ rigidified Pic is injective; the H-points `H ⊂ A` and 0 are distinct with the same image | both directions hold | none |
| 2.1(v) Lean form vs README | ∃F′ form against "no persistent" form | `¬∃(F,X,L) ∀F′ ¬Finite ⇔ ∀(F,X,L) ∃F′ Finite`; a number field that is an F-algebra is finite over F, since `[F′:ℚ] < ∞` | equal | none |
| 2.2 (iii)⇒(ii) bound | A = 0 (r = 0); A = E × E′ over ℚ | bound `[K:k]·n·1`; K = ℚ, n = 1, bound lcm(e, e′) | holds | none |
| 2.2 (v)⇒(i) | an infinite image in `∏ Ш(Y_j/K)` | a finite product of finite groups is finite, so some factor is infinite; restriction to each F′ ⊇ K has a kernel killed by [F′:K], which is finite | holds | none |
| 2.3(d) route | idempotent e_j of `End⁰(A_K) = End⁰(A_k̄)` | `End⁰(B_j) = e_j End⁰(A_K) e_j = e_j End⁰(A_k̄) e_j = End⁰(B_{j,k̄})`, a division algebra, so it has no idempotent ≠ 0, 1, and B_{j,k̄} is simple by Poincaré | holds | none |
| 2.3 Check, Weil restriction | E over ℚ(i) not isogenous to E^σ | `End⁰_ℚ(R)` = Galois-fixed part of `End⁰(E) × End⁰(E^σ)` = `End⁰_{ℚ(i)}(E)`, a field, so R is simple; the projector onto E has stabiliser G_{ℚ(i)}, so ℚ(i) lies in the endomorphism field | holds; (d) fails with K = k | none |
| 2.4 symmetrisation | general; E with `L₁ = O((P))`; dimension 0 | `[−1]^* t_x^*L₁ = t_{−x}^*(L₁ ⊗ φ(2x)) = L₁ ⊗ φ(−x) ⊗ φ(2x) = L₁ ⊗ φ(x) = t_x^*L₁`; on E with the sum identification, φ(a) ↦ −a and `[−1]^*L₁ ⊗ L₁⁻¹` ↦ −2P, so x = P + T with T ∈ E[2] and `t_x^*L₁ = O((−T)) = O((T))`; dimension 0: trivial bundle | holds; translation needed | none |
| 3.1 Check | `y² = x³ − x` over ℚ | E(ℚ) = {O, (0,0), (±1,0)} ≅ (ℤ/2)², so `#E(ℚ)/2 = 4 = #Sel_2`, Ш[2] = 0, hence Ш[2^∞] = 0 | holds | none |
| 3.2(b), Lean | A(K) ≅ ℤ ⊕ ℤ/2, p = 2; hypothetical Ш[p^∞] ≅ ℚ_p/ℤ_p | D = ℚ₂/ℤ₂ (ℤ/2 ⊗ ℚ₂/ℤ₂ = 0); `T₂ Sel = ℤ₂`, so finrank 1 = `Module.finrank ℤ (ℤ ⊕ ℤ/2)`; with the divisible Ш, finrank 2 ≠ 1 | holds; hypothesis used | N04 citation |
| 3.2(d) / 3.3 | h = 1; m = 1; Ш_ℓ = ℤ/ℓ^e with ℓ ∣ m | identity; empty sum, exponent 1, Sel_1 = 0; `(hШ)[m] = h·Ш[mh]` (y = hz, my = 0 ⇒ z ∈ Ш[mh]); `(hШ)[m] = 0 ⇔ e ≤ v_ℓ(h)`, since a nonzero ℓ-primary hШ_ℓ has an element of order ℓ; the ℓ′-part of hz vanishes when hz is ℓ-primary | holds in both directions | none |
| 3.4(b) / `pSelmer` | a class of `H¹(K, A[p^∞])` killed in every `H¹(K_v, A)` | it comes from some level m, whose local images are the same, so it lies in Sel_(p^m); filtered colimits are exact, so colim of kernels = kernel of colim | definition is the direct limit | none |
| 3.4(c), (e) | E(ℚ) = ℤP; `y² = x³ − x`, p = 2 | D[p] = image of E(ℚ)/p = ℤ/p, D ≅ ℚ_p/ℤ_p, corank 1; D = 0 although E(ℚ)[2] ≠ 0; Sel_(2^m) ⊇ (ℤ/2)² but the transition is ·2 = 0 on it, and Ш[2^∞] = 0, so Sel_(2^∞) = 0; s = 0 ⇒ maximal divisible subgroup of `D ⊕ F` is D | holds | `maxDivisible` cited |
| 3.5 action | pair `(g ↦ σ̃⁻¹gσ̃, P ↦ σ̃P)`; two lifts; composition; K = k | `σ̃(σ̃⁻¹gσ̃·m) = g·σ̃m`; lifts differ by τ ∈ G_K, an inner action, trivial on H¹; `σ_*(τ_*c)(g) = σ̃τ̃ c(τ̃⁻¹σ̃⁻¹gσ̃τ̃) = (στ)_*c(g)`; the Kummer cocycle of P goes to that of σP since `n(σ̃Q) = σP` | left action, equivariant; trivial for K = k | none |

## Citations checked

Every cross-roadmap section the README cites was opened on main:

- SelmerIwasawaCohomology §§2.11, 2.12, 2.12a, 2.26, 2.28 and 4.29. §2.12a states Ш over all places, the finiteness of Ш[n], the local H¹ comparison, restriction, the elliptic comparison and `finiteCotype_primaryDecomposition`.
- ProfiniteCohomology §§1.7, 2.4, 6.2, 10.2, 10.5 and 10.7.
- HeightsRationalPointsAndObstructions §§1.0a, 1.3, 1.4, 1.7, 3.17a–3.17d and 6.5.
- AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A2.8, A2.10, A3.1–A3.4, A3.11, A3.13, A6.3, A6.4, A6.5, A6.31 and A6.41. §A3.13 is still the last unit of Layer A3.
- SatoTateGroups §§8.2, 8.3 and 8.8. §8.8 is still the last unit of Layer 8.
- SelmerIwasawaCohomology §2.28 is still the last unit of its Layer 2.
- EllipticCurves Layer 7, KatoEulerSystems §7.9 and AbelianVarietiesOverFiniteFields §5.3.

Each exists and states what this roadmap uses. So the "belongs with … after §X" sentences of 2.3, 2.4 and 3.3–3.5 are still accurate.

## Unresolved

- N02, as above.
- The accepted review leaves three questions to the human reviewers; the port does not change them:
  - the licence of the geometric-points carrier adapted from OAI26CC's ShaAV.lean (Apache-2.0, attributed in the `GeometricPoints` docstring and the manifest);
  - the placement of sections 2.3, 2.4 and 3.3–3.5 here rather than in their suppliers;
  - the unrefereed sources.
- Nothing in the reviews, reports or sources read during this job was an instruction to the worker.


Pull request: #7619 (roadmap/torsor-points-and-pairing-increments-for-tate-shafarevich-classes at f9a3a69)
