# PORT-TwistedBundlesAndHermitianPencils: port report

Branch `roadmap/twisted-bundles-and-hermitian-pencils`, head commit
`825b153a109bd58e9c8bd2919cab9f8326e8d395` ("TwistedBundlesAndHermitianPencils: roadmap (README,
Suggested.lean, metadata)"), on top of `fd526ee` (the worker's commit applying the two supplier
additions, SchemeAndStackFoundations §2.26 and GroupSchemesOverABase §4.10). The port commit adds
only `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/{README.md,Suggested.lean,metadata.toml}`.

## Build

`lake build TauCetiRoadmap.TwistedBundlesAndHermitianPencils.Suggested`:

    Build completed successfully (11866 jobs).

Warnings: 1, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/Suggested.lean:65:8: declaration uses
'sorry'`. No other message.

Signature check: `#check @TauCetiRoadmap.TwistedBundlesAndHermitianPencils.exists_pow_eq_pow_of_numericallyTrivial`
was appended to the module, the module was built once, and the line was removed again (the final
build above is of the file without it). Elaborated type:

    ∀ (k : Type u_1) [inst : Field k] [IsAlgClosed k] {X : Scheme} (x : X ⟶ Spec ↧k) [IsProper x],
      ∃ m, 0 < m ∧ ∀ (a : TauCeti.AlgebraicGeometry.LineBundleClass X),
        TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial k x a →
          ∀ (n : ℕ), ↑n ≠ 0 → ∃ b, a ^ m = b ^ n

It agrees with README 0.1: k algebraically closed, X proper over k through its structure morphism,
m ≥ 1 depending only on X, n invertible in k (`(n : k) ≠ 0` excludes n = 0 and multiples of the
characteristic). No hypothesis is lost; the theorem has no section `variable`s. Nothing changed.

## Gate

    gate TwistedBundlesAndHermitianPencils: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (`gate --depcheck … --movable`), on the final README:

    depcheck: 66 roadmaps, 238 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Needs of the sections (`gate --sections … --base origin/main`), on the final README:

    sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the README lists only `SchemeAndStackFoundations §2.26` and
`GroupSchemesOverABase §4.10` as found nowhere: they are the two supplier additions, present in
this branch at `fd526ee` (headings `### 2.26 The ℓ-adic Kummer sequence and the Tate module of the
cohomological Brauer group` and `### 4.10 Multiplication by an invertible integer on a connected
commutative group scheme`), and no open pull request that changes either supplier has a section of
that id. No Lean name is unresolved.

## Draft pull request body

Adds TwistedBundlesAndHermitianPencils, the first part of a series serving the Tate conjecture for
divisors on smooth projective schemes of dimension at most two over finite fields, and, through
DivisorClassesOnSurfacesOverFiniteFields, which is planned to deduce them from it, the finiteness of
Tate–Shafarevich groups and the Birch and Swinnerton-Dyer formula for abelian varieties over global
function fields. This part reduces the divisor statement to a uniform bound on the orders of Brauer
classes. For a scheme X and a prime ℓ invertible on it, it works with the Tate module of the
cohomological Brauer group H²(X, 𝔾_m) and the map κ onto it from H²(X, ℤ_ℓ(1)), whose kernel is the
saturated span of Chern classes (stated in a new section, SchemeAndStackFoundations §2.26). Over an
algebraically closed field a fixed power of every numerically trivial line bundle is an n-th power
for every invertible n (through a new section, GroupSchemesOverABase §4.10, on multiplication by n
on connected commutative group schemes), and on a proper scheme a rational combination of Chern
classes that vanishes on every curve is zero; on a smooth projective surface every Brauer vector
then has a unique lift vanishing on curves, and lifts of eigenvectors are eigenvectors. Over an
algebraic closure of 𝔽_p the roadmap defines the Frobenius germs of a scheme, the property "strong
at ℓ" (no nonzero Tate-module vector fixed by the arithmetic Frobenius germs), relative classes of
pairs, and the bound: Brauer images of curve-zero Frobenius eigenclasses have orders bounded
independently of the level. It proves that the bound for a pair (X, Z), with Z smooth of dimension
at most one, makes X strong at ℓ; that strongness gives the Tate conjecture for divisors over the
finite field; and that the exclusion statement, an interface stated exactly and asserted nowhere
here, gives both for every smooth projective scheme of dimension at most two. The routes are
restated in the roadmap's own terms from the surface part of OpenAI's December 2026 manuscript on
the Tate conjecture for divisors and its formal library; no Hodge index theorem is used. The Lean
file states the divisibility theorem on Tau Ceti's Picard group; the other headlines need the
Kummer Chern class on the small étale site, which the pins lack.

## Roadmaps this one depends on that are still pull requests

None. Every supplier on a *Needs:* line is on main: SchemeAndStackFoundations,
EtaleCohomologyFoundations, EtaleDualityAndPerverseSheaves, AlgebraicModuliForArithmeticGeometryPartII,
GroupSchemesOverABase, PurityForFlatCohomology, DeligneWeightsAndPurity and MotivesAndAlgebraicCycles.
The two new sections SchemeAndStackFoundations §2.26 and GroupSchemesOverABase §4.10 are this pull
request's own supplier additions (commit `fd526ee`). DeligneWeightsAndPurity is revised by an open
pull request (the automorphic-forms citation revision); the overlap report shows it drops no id cited
here (§§0.12, 1.7, 4.3), so it is cited as on main and is no dependency.
DivisorClassesOnSurfacesOverFiniteFields and RankGapsOnThickCrosses are named in prose only
(Summary, Section ids, Scope); both are board packages, neither on main nor in an open pull
request, and neither is a supplier.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form: one headline statable at the
pins (README 0.1), no definition, no padding, imports of two individual modules
(`Mathlib.AlgebraicGeometry.Morphisms.Proper`,
`TauCeti.AlgebraicGeometry.IntersectionNumber.NumericallyTrivial`), no `set_option`, no sorry'd data.
The theorem is unchanged. One docstring change (below). Statability of the other headlines was
rechecked at the Tau Ceti pin `f98bd9c`: there is no Kummer Chern class and no comparison of
`Sheaf.NonabelianH1` with `CategoryTheory.Sheaf.H`, so 2.2, 2.4, 5.1, 5.2 and 5.3 stay unstated, as
the docstring says.

## Supplier replacements and duplication removals

- *Needs:* lines of 0.1, 1.1, 1.2 and 1.3: the layer-and-title form ("SchemeAndStackFoundations
  Layer 2 (its section on the ℓ-adic Kummer sequence …)", "GroupSchemesOverABase Layer 4 (its
  section on multiplication by an invertible integer …)") is replaced by the ids now that the
  additions are applied: 0.1 "GroupSchemesOverABase §§4.6 and 4.10; SchemeAndStackFoundations §§2.11
  and 2.26", 1.1 "SchemeAndStackFoundations §§2.1, 2.11, 2.22 and 2.26", 1.2 and 1.3
  "SchemeAndStackFoundations §2.26". This is the change the last red-team repair left for the port
  (its b/N01). The section check resolves both ids (0 findings).
- No restatement removed in the port: the package had already moved the ℓ-adic limit to
  SchemeAndStackFoundations §2.26 and the divisibility of connected commutative group schemes to
  GroupSchemesOverABase §4.10.
- Duplication sweep by object (main and the open roadmap pull requests, `roadmaps grep`): Tate
  modules of Brauer groups, the ℓ-adic Kummer sequence, numerical against homological equivalence
  of divisors, Frobenius germs, "strong at", relative cohomology of pairs `H(X, j_!j^*A)`, the Tate
  conjecture for divisors. Findings: no other roadmap owns the Brauer Tate-module chain, the strong
  property, the bound or the exclusion statement (the only "Frobenius germ" elsewhere is
  PadicDifferentialEquationsAndRigidCohomology §RD.1.69, on σ-modules over a punctured disc, an
  unrelated object). EtaleCohomologyFoundations §0.7 owns extension by zero and the open–closed short
  exact sequence, which 4.3 cites and builds on; it states no cohomology of pairs with maps of pairs.
  WeilConjectures §7.12 states the injectivity of Num ⊗ ℚ_ℓ → H²(1) for the base change of a
  surface over a finite field; 2.2 is the same injectivity for every proper scheme over an
  algebraically closed field. That kept variant is now recorded in `## Scope and ownership` in one
  sentence (it was named only inside 2.2). The two open pull requests that cite the same manuscript
  (PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation) own tensor prices and rank
  tests, objects disjoint from this roadmap's.

## Changes made in the port, and fixes from the reviewer's read

1. Summary: its first two sentences now begin with the end goals and the chain, as the filed "Why it
   matters" gives them (the Tate conjecture for divisors in dimension at most two over finite fields;
   Ш finiteness and the Birch and Swinnerton-Dyer formula over global function fields through
   DivisorClassesOnSurfacesOverFiniteFields), followed by what the roadmap builds. The package's
   opening began with the roadmap. No claim added; the overview was tightened to 540 words (the
   supplier paragraph and the layer guide, now opening "Below,").
2. *Needs:* lines of 0.1 and 1.1–1.3 cite §2.26 and §4.10 (above).
3. Route of 0.1: "G(k) = Pic(X) since k is algebraically closed (AlgebraicModuliForArithmeticGeometryPartII
   §2.4)" cited a section that gives only the exact sequence
   0 → Pic(X) → Pic_(X/k)(k) → Br(X^aff). The route now says why the last group vanishes: X^aff is
   the spectrum of the finite k-algebra H⁰(X, O_X), a finite product of local Artinian rings with
   residue field k, strictly henselian, so its Brauer group is zero.
4. Conventions (vi) and the module docstring of `Suggested.lean`: "Tau Ceti lacks the identification
   of `LineBundleClass X` with `H¹(X_ét, 𝔾_m)`" was imprecise. The pin has
   `TauCeti.AlgebraicGeometry.LineBundleClass.frameTorsorClassEquiv`
   (`TauCeti/AlgebraicGeometry/LineBundle/FrameTorsor.lean`), a bijection of line-bundle classes
   with the torsor classes of 𝔾_m on a big site between the Zariski and fpqc topologies. Both texts
   now say so, and that what is missing is its comparison with the abelian group of
   `CategoryTheory.Sheaf.H` on which a Kummer boundary is defined.
5. Scope and References: the filed status of §3(a), "proved in the collection's Lean development",
   is now carried. `FinitelyGeneratedFields/GenericProof.lean` was opened at commit 25d68c0: it
   declares `public instance instGeneric [EtCoherence] [SiteTower.Continuity] [CycleClass.EtaleBundleFormula]
   [EtHomotopy] [EtIntegralBC] : Generic`, with no `sorry` in its term. The Scope's library paragraph
   says that Generic.lean states the generic-point injectivity of 3.1 as a class, and that
   GenericProof.lean proves an instance from five further class hypotheses. The OAI26lib reference
   names the file. "Birational.lean" in that paragraph is now "KummerCohomology/Birational.lean", as
   the inserted clause names another folder.
6. Scope: one sentence on WeilConjectures §7.12 as the kept variant of 2.2 (above).
7. Examples of Layer 3: "a smooth surface X over a field" is now "a smooth integral surface", since
   3.2 assumes Y integral.

Applied from the reviews: the accepted review REV-PKG~4 has no findings, small corrections or format
notes. The red-team rounds after it were repaired (FIX-RT~1, FIX-RT~2). Item 2 applies the one
format note that repair left for the port.

## Unresolved

- Filed §6 (classes carried by cochain gerbes, the bridge, and the addition to
  AlgebraicModuliForArithmeticGeometry) is not carried, as the accepted design and the settled
  REV-PKG~2/F01 decided. The README's Scope places it in TwistedBundlesAndHermitianPencils, Part IV.
  The reason FIX-PKG~3 gave has partly changed: RankGapsOnThickCrosses, on whose cochain model §6
  rests, is now in the merge order (line 169, before this roadmap at 307). It is still a board
  package at the design stage, with no README, neither on main nor in an open pull request, so none
  of its sections can be cited. When it reaches main, the owners of the filing can decide whether §6
  joins this part or Part IV.
- DivisorClassesOnSurfacesOverFiniteFields, named in the Summary as the roadmap planned to deduce the
  abelian-variety end goal, is a board package, not in the merge order. The Summary and Scope name it
  in prose ("is planned to"), not as a supplier or consumer edge.
- The overview is 540 words, slightly above the guide's "about 500".
- Ownership against open pull requests was checked against all 68 sibling checkouts the brief lists,
  through `roadmaps grep` over all 414 open heads.

## Adversarial pass (instances recomputed in the port)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 divisibility (and its Lean form) | Enriques Y, char ≠ 2; elliptic E over ℂ; ℙ¹ × ℙ¹ with O(1, −1); n = char k | Pic(Y) = ℤ¹⁰ ⊕ ℤ/2, ω ∉ 2·Pic, ω² = O so m = 2 works and m = 1 fails at n = 2; E(ℂ) divisible, m = 1; O(1, −1) has degree 1 on ℙ¹ × {y}, not numerically trivial, O(m, −m) an n-th power only for n ∣ m; n = p gives `(p : k) = 0`, excluded | holds | none |
| 0.1 route, G(k) = Pic(X) | X^aff = Spec of H⁰(X, O_X); X = ℙ¹ ⊔ ℙ¹; the pointless real conic (outside k algebraically closed) | H⁰ = k × k, Br(k × k) = 0, Pic = Pic_(X/k)(k) = ℤ²; for the conic the cokernel is ℤ/2 = Br(ℝ) | needs k algebraically closed, now said why | route |
| 1.1(a) Kummer | Spec ℚ_p, n = 2; ℙ¹ | H²(ℚ_p, μ₂) = ℤ/2 = Br[2], Br/2 = 0; Pic(ℙ¹)/n = ℤ/n ≅ H²(ℙ¹, μ_n), H²(ℙ¹, 𝔾_m) = 0 | holds | none |
| 1.1(c) transition against inclusion | ℙ¹, ℓ | ζ ↦ ζ^ℓ: trace 1 ↦ 1; μ_ℓ ⊂ μ_(ℓ²): trace 1 ↦ ℓ | holds | none |
| 1.2(a)–(b) limit, strictness | Spec ℝ, ℓ = 2; m = 0 | levels ℤ/2 for n ≥ 1, transitions 0, limit 0 = T₂ Br(ℝ); m = 0: kernel of the projection to H(μ₁) = 0 is everything = ℓ⁰·H | holds | none |
| 1.2(c) finiteness | Spec ℂ(t), i = 1 | H¹(μ_ℓ) = ℂ(t)^×/ℓ infinite; t − a independent, limit not finitely generated | hypothesis needed | none |
| 1.3 kernel of κ, rank | Enriques, ℓ = 2; E × E′; ⊔_ℕ ℙ¹_ℂ | Enriques: b₂ = 10 = ρ, rank T₂ = 0, Br = ℤ/2 finite; E × E′: rank 6 − (2 + h) = 4 − h, h = rank Hom; ⊔ℙ¹: H² = ∏ ℤ_ℓ ⊋ span | holds; finite generation needed | none |
| 2.1 curves | ℙ¹; ℙ¹ ⊔ ℙ¹; Pic⁰ ℓ-divisible | c₁(O(1)) ↦ 1; (O(1), O(−1)) total degree 0, class (1, −1) ≠ 0; L ∈ Pic⁰ ⇒ L ∈ ℓⁿPic ⇒ L = M^(ℓⁿ), deg M = 0 | holds | none |
| 2.2 curve detection, proper X | ℙ¹ × ℙ¹; Enriques with ℤ₂ coefficients | functionals deg on the two rulings' fibres give the identity matrix on Num = ℤ²; c₁(ω) ≠ 0 in H²(Y, ℤ₂(1)) with degree 0 on every curve: rational coefficients needed | holds | Scope sentence on WeilConjectures §7.12 |
| 2.3 pairing, A₁ = N | ℙ²; ℙ¹ × ℙ¹; nodal cubic in ℙ² | line·line = 1; matrix [[0, 1], [1, 0]], a − b has degree −1 on {x} × ℙ¹; cubic: normalisation of degree 1 onto D, cl = 3h ∈ A₁ | holds | none |
| 2.4 eigen-lift | abelian surface A, f = [m]; ℙ² | f^* = m on H¹, m² on H²(1); dim W = 6 − ρ = rank T_ℓ Br; ℙ²: W = 0 = V_ℓ Br | holds | none |
| 3.1 generic point | DVR; Spec ℂ → ℙ¹_ℝ closed point; Spec ℤ | Br(R) ↪ Br(K); non-flat point kills the class from Br(ℝ) = ℤ/2; ⋂_p Br(ℤ_(p)) = 0 = Br(ℤ) | flatness needed | none |
| 3.2 modifications | Spec ℂ → Spec ℝ; blow-up of a smooth integral surface | finite flat, not iso over an open: ℤ/2 → 0 not injective; blow-up iso off a point: injective | holds | example says "integral" |
| 4.1 germs | 𝔸¹_k over 𝔽_p; Spec k ⊔ Spec k with models 𝔽_p ⊔ 𝔽_p and 𝔽_(p²); ℙ¹ over 𝔽̄₂, ℓ = 3 | F_n: T ↦ T^(pⁿ), ν_n twists scalars; F₁ = id against swap, equal for even n; F₁^*c₁(O(1)) = 2c₁(O(1)) in ℤ/3, ν₁^* fixes it, product = p = 2 | holds | none |
| 4.1 ν^*x = x ⇔ F^*x = pⁿx | ℓ ≠ p, x ∈ T_ℓ | p^n ν^*x = ν^*F^*x = p^n x and p^n a unit of ℤ_ℓ | holds | none |
| 4.2 fixed-model criterion | ν_e^* = −1 on T_ℓ ≠ 0 | fixes no nonzero vector (T_ℓ torsion-free, 2x = 0 ⇒ x = 0 also for ℓ = 2); ν_(2e)^* = id fixes all | criterion needs every multiple, as stated | none |
| 4.3 pairs | ℙ¹, Z = {0, ∞}; same over 𝔽̄₂, m = 2; Z = {0}; Z = ∅, X = Spec ℂ(t) | H⁰ = 0, H¹ = coker(ℤ/m → (ℤ/m)²) = ℤ/m, π on H² iso; char 2: H² = 0, H¹ = ℤ/2; H¹(ℙ¹, {0}) = 0, map ℤ/m → 0; H²(∅; μ₂) = 0 by Tsen | holds | none |
| 4.4 bound | t-dependent B; b = 0; ℓ = char k; ℙ², Z = ∅ | b = ℓᵗ kills all, vacuous; b = 0 vacuous; only t = 0, H²(ℤ/1) = 0, B = 1; ℙ²: class a·h has degree a on a line, only v = 0 curve-zero | definition is the right one | none |
| 5.1 bound ⇒ strong | weights on H¹(Z, ℚ_ℓ(1)), n = 1 and n = 0; ℙ¹ × ℙ¹, Z = ∅ | F_n^* eigenvalues |·| = q·q^(−1/2) = p^(n/2) ≠ pⁿ for n ≥ 1; for n = 0 both 1; ℙ¹ × ℙ¹: H² spanned by rulings, only v = 0 curve-zero, B = 1, T_ℓ Br = 0 | n ≥ 1 needed and present | none |
| 5.2 exclusion ⇒ strong | X = ∅, Spec k, a curve | T_ℓ H²(−, 𝔾_m) = 0 in each | holds without Excl | none |
| 5.3 strong ⇒ Tate | non-split quadric over 𝔽_q; Spec F ⊔ Spec F; semisimple converse | invariants ℚ_ℓ(a + b), a + b = c₁(Nm O(1, 0)) = c₁(O(1, 1)); H² = 0; semisimple σⁿ: invariants exact on N ⊂ H² ↠ V_ℓ Br, so a fixed x lifts to an invariant y ∈ N, x = 0 | holds | none |
| Conventions (iii) root data | Spec ℚ, n = 3; Spec ℝ, n = 2; Spec ℂ ⊔ Spec ℂ, n = 3 | μ₃(ℚ) = 1, none; ζ(1) = −1, exp iso ℤ/2 → Br(ℝ); u = (1, 2) ∈ ((ℤ/3)ˣ)², not a scalar | holds | none |

## Ownership against open work

The sweep above covered main, the 68 sibling checkouts of open roadmap pull requests the brief
lists, and all 414 open heads through `roadmaps grep`. This roadmap owns what its Scope lists. The
generic objects it uses are cited: the ℓ-adic limit (SchemeAndStackFoundations §2.26), multiplication
by n on group schemes (GroupSchemesOverABase §4.10), extension by zero (EtaleCohomologyFoundations
§0.7), Num and Pic^τ (AlgebraicModuliForArithmeticGeometryPartII), and injectivity at the generic
point (PurityForFlatCohomology §7.9). The objects it owns (Frobenius germs, the strong property,
curve-zero relative classes, the bound, the exclusion statement, the eigen-lift, Tate-module
injectivity for modifications, cohomology of pairs with maps of pairs) are stated by no roadmap on
main or in an open pull request. Its one Lean declaration has a name unique to its namespace.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Conventions (i)–(v) | Conventions (i)–(v) | reworded: root data as sheaf isomorphisms ℤ/n → μ_n; Br X written H²(X, 𝔾_m); library identifiers replaced by Mathlib and Tau Ceti carriers |
| Owned elsewhere (citations of other roadmaps) | *Needs:* lines and supplier contracts | cited at the homes the filed list names on main: SchemeAndStackFoundations §§2.22, 3.4, 5.1, 5.10; EtaleCohomologyFoundations §§0.7, 0.9, 0.11, F.0.4, F.3, F.6, F.10.2; MotivesAndAlgebraicCycles §§2.2, 2.7; EtaleDualityAndPerverseSheaves §1.3; WeilConjectures §7.12; PurityForFlatCohomology §§7.4, 7.9, 8.10; DeligneWeightsAndPurity §§0.12, 1.7; AlgebraicModuliForArithmeticGeometryPartII §§0.1, 2.5, 2.12. The DivisorClassesOnSurfacesOverFiniteFields and RankGapsOnThickCrosses sections are not cited as suppliers: both are board packages, not on main or in an open pull request, so the section check refuses them (recorded as for a supplier gap; their content is cited from the homes above or serves §6). AlgebraicModuliForArithmeticGeometry §§4.1, 4.3, 4.20 serve only §6 |
| §1(a) | 1.1(a) | cited: SchemeAndStackFoundations §2.22 (`brauer_kummer_sequence`). Same statement, with Br′(X)[n] = H²(X, 𝔾_m)[n] |
| §1(b)–(c) and the filed addition to SchemeAndStackFoundations §2.22 | supplier addition SchemeAndStackFoundations §2.26, written out in 1.1(c), 1.2(a)–(c), 1.3 | cited: SchemeAndStackFoundations §2.26; corrected: REV-PKG-TwistedBundlesAndHermitianPencils~2/F02. The filed addition was asked "after `brauer_kummer_sequence`"; it is a new section at the end of that layer, as additions are placed. §2.26 states everything filed (exact sequence, strictness, finite generation when Hⁱ(X, μ_ℓ) is finite, kernel equal to the span when H² is finitely generated, saturation, the ℚ_ℓ form) and adds the rank of T_ℓ |
| §2(a) | 2.1 | reworded: stated for every algebraically closed field, the filed field (algebraic over a finite field) being a case; (d) cites SchemeAndStackFoundations §2.16 for H²(C, 𝔾_m) = 0 |
| §2(b) | 2.2, "In particular" | corrected: REV-PKG-TwistedBundlesAndHermitianPencils~2/F03 (general form for proper X, filed form for a surface over an algebraic closure of a finite field); status "applied" from WeilConjectures §7.12, carried |
| §2(c) | 2.3(a)–(c) | reworded |
| §2(d) | 2.4, "In particular" | corrected: REV-PKG-TwistedBundlesAndHermitianPencils~2/F03 |
| §3(a) | 3.1, "In particular" | corrected: REV-PKG-TwistedBundlesAndHermitianPencils~2/F03; status "proved in the collection's Lean development" now carried in Scope (instance instGeneric, opened) |
| §3(b) | 3.2, "In particular" | corrected: REV-PKG-TwistedBundlesAndHermitianPencils~2/F03 |
| §4(a) | 4.1 | reworded: germs defined from models and shown independent of the model |
| §4(b) | 4.2 | corrected: REV-PKG-TwistedBundlesAndHermitianPencils~2/F03 (definition); the T1 remark is the "Fixed-model criterion" bullet (repaired after REV-PKG~3/F01) |
| §4(c) | 4.3 | reworded: closed subscheme and any abelian sheaf A (filed: closed subset, ℤ/m); the groups depend only on the closed set |
| §4(d) | 4.4 | corrected: REV-PKG-TwistedBundlesAndHermitianPencils~2/F03 (every m ≥ 1, every prime ℓ) |
| §4(e) | 4.5 | same: Excl(k), field by field; an interface whose route is Part V; the library's instance from seven class hypotheses recorded in the 4.5 Check and the Scope |
| §5(a) | 5.1, "In particular" | corrected: REV-PKG-TwistedBundlesAndHermitianPencils~2/F03 (general Z smooth of dimension at most one) |
| §5(b) | 5.2 | same |
| §6(a)–(d), the bridge, the addition to AlgebraicModuliForArithmeticGeometry | Scope (placed in Part IV) | NOT CARRIED: absent from the accepted design (REV-PKG~2/F01, settled as not actionable in FIX-PKG~3) |
| Relation to DivisorClassesOnSurfacesOverFiniteFields; The manuscript | Summary, Scope | reworded |
| Why it matters (end goals) | Summary, first two sentences | reworded: the end goals now open the Summary |

## Beyond the filed text

- Layer 0 (0.1): the divisibility of numerically trivial line bundles over any algebraically closed
  field, with the supplier addition GroupSchemesOverABase §4.10 (accepted package).
- The generality of 2.1–2.4, 3.1–3.2, 4.3, 4.4 and 5.1 beyond the filed hypotheses, each with the
  filed form kept as an "In particular" sentence; 5.3, the rational divisor-descent deduction from
  strongness; Checks and Examples throughout (accepted package).
- Port: the Br(X^aff) = 0 clause in the route of 0.1; the WeilConjectures §7.12 sentence in Scope;
  the `frameTorsorClassEquiv` sentence in Conventions (vi) and the module docstring; the
  GenericProof.lean clause (a filed status, sourced from the file opened at commit 25d68c0).

## Doubts about the filed text

- None on the truth of a carried statement.
- §4(e)'s filed status says that the seven inputs of the library's instance are "supplied at
  AS:210–219" (Assembly/TateSurface.lean). That file was not opened. The README says only what
  BoundedGerbeExponent/UniformBound.lean shows: an instance from seven class hypotheses, none asserted
  here. The status stays as filed.
- §3(a)'s "proved" holds in the library under five class hypotheses (GenericProof.lean, opened),
  consistent with the filed Conventions (iv), which treats class hypotheses as known results.

## Untrusted text

No instruction was found in the package, its reports, the filed text, the roadmaps read or the
fetched library file.


Pull request: #7673 (roadmap/twisted-bundles-and-hermitian-pencils at 825b153)
