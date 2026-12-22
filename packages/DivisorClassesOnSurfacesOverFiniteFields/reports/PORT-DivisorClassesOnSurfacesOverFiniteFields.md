# PORT-DivisorClassesOnSurfacesOverFiniteFields

## Result

- Branch: `roadmap/divisor-classes-on-surfaces-over-finite-fields`, created at `6739925` (main `d6212b7` plus
  the worker's commit applying the two supplier additions, SchemeAndStackFoundations §2.26 and
  JacobianChallenge §E.8).
- Head commit: `56573881508a8f9eac77a08054cd9d39dfe6ac5a`
  ("DivisorClassesOnSurfacesOverFiniteFields: roadmap (README, Suggested.lean, metadata)"). It adds
  `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFields/{README.md,Suggested.lean,metadata.toml}` and
  touches nothing else.
- Build: `lake build TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields.Suggested` →
  `Build completed successfully (10276 jobs).` Warnings: 0. The file declares nothing, so there is no
  `sorry`.
- Gate: `gate DivisorClassesOnSurfacesOverFiniteFields: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  - The gate also printed this note: `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)`.
- Dependency check:

  ```
  depcheck: 81 roadmaps, 319 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or moved line.
- Section check:

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
  sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- `roadmaps resolve` on the ported README reports one lead: "JacobianChallenge §E.8: JacobianChallenge
  has no E.8 (checked main)". This is a false positive. §E.8 is the supplier addition that this branch
  carries (commit `6739925`, `TauCetiRoadmap/JacobianChallenge/README.md`, heading "### E.8 Abelian
  varieties in Jacobians of curves"). The resolver reports no Lean names.

## Draft pull request body

This roadmap builds, over finite fields and global function fields of characteristic `p`, the objects
around the Tate conjecture for divisors and what follows from it.

- **The divisor predicates.** For a smooth projective variety `X` over a finite field, it fixes the
  Kummer classes of line bundles in `H²(X_k̄, ℤ_ℓ(1))`. It defines the statement that these classes span
  the Frobenius-fixed part, rationally and integrally, and identifies it with "Tate in codimension one"
  of MotivesAndAlgebraicCycles §7.2. It proves the statement in dimension at most one.
- **Consequences of the surface case.** Write SurfaceTate(p) for the statement for every surface in
  characteristic `p`. Given SurfaceTate(p), the roadmap derives:
  - divisor Tate over every field finitely generated over `𝔽_p`, by the reductions of de Jong–Morrow,
    Ambrosi and Kahn, and the one-cycle statement;
  - for a single surface satisfying the divisor statement, after Tate and Milne: finiteness of the
    Brauer group, the order of the pole of the zeta function at `s = 1`, and the Artin–Tate formula.
- **Abelian varieties over a global function field.** The roadmap builds `Ш` over all places, the
  `L`-function with all its Euler factors, the regulator, and the Tamagawa and Lie factors. Given
  SurfaceTate(p), it proves that `Ш` is finite and that the Birch–Swinnerton-Dyer formula holds, through
  the Artin–Grothendieck comparison and the theorem of Kato and Trihan.
- **The surface statement itself.** The roadmap states SurfaceTate(p) given a planar input on spectral
  points of tensors and the three joint statements of the OpenAI manuscript. It also records the two
  headlines of that manuscript's formal statement files, with the packages of data they quantify over.

Several open roadmaps are written for these two headlines as their end goals: RankGapsOnThickCrossesPartII,
NoPatchRuleByDiagonalization and BooleanCircuitsAndBitArithmetic. PlanarPricesInPositiveCharacteristic
and RankTestsAndBlockApproximation address the roadmap's planar input and its rank-test step.

## Roadmaps this one depends on that are still pull requests

- SpectralPointsOfPlacedTensors: §§1.1–1.3, cited by §§6.1 and 6.3.
- ArithmeticTensorPricesPartII: §8.4, cited by §6.3.

Both are earlier in the merge order. Every other supplier is on main. There are two cases:
- The supplier sections SchemeAndStackFoundations §2.26 and JacobianChallenge §E.8 are carried by this
  branch's own commit `6739925`.
- No id cited here is defined only by an open revision. SchemeAndStackFoundations §2.26 is defined on
  this branch. Three open pull requests define a different §2.26 (see Unresolved).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` states no theorem. Its module docstring lists every headline
theorem and the carrier each one lacks at the pins. I re-checked those reasons at the pinned Tau Ceti
`f98bd9c`:
- `AlgebraicGeometry.Scheme.GmEtale` and `AlgebraicGeometry.Scheme.muEtale` exist on the small étale
  site (`TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean`). Only the kernel fork of
  `muEtale` is there; there is no epimorphism of the power map.
- `kummerSequence` and `kummerSequence_shortExact` live on `J.over S`, the big site
  (`TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean`).
- Nothing relates `LineBundleClass` to `Sheaf.H` in degree one.
- `TauCeti/AlgebraicGeometry/AbelianVariety/` has no dual abelian variety.
- Tau Ceti's Birch–Swinnerton-Dyer statement (`TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Statement.lean`)
  is for elliptic curves over `ℚ` only.

So no headline became statable, and the file is ported unchanged. All 8 imports exist at the pins: the
build elaborated them.

The `#check @name` comparison has nothing to compare, because the file declares nothing.

`metadata.toml` is unchanged: `topic = "math.AG"`, `core = true`. Algebraic geometry is a core area. The
key and topic match the folders of MotivesAndAlgebraicCycles and WeilConjectures on main.

## Supplier replacements and duplication removals

**Duplication removed.** §8.1 defined the charge of a twisted bundle on a `μ_n`-gerbe itself, with the
API "charges add under `⊗`" and "a bundle of charge `0` is the pullback of a bundle on `Y`".
HeightsRationalPointsAndObstructions §2.6a on main ("Twisted modules") already defines
`TwistedModule(𝒢, i)` by the band's character `ζ ↦ ζ^i`, with `tensor` adding weights and
`weightZero_descent`.
- §8.1 now defines the charge as that weight and cites §2.6a for both API facts.
- It keeps as its own only the change-of-band rule (pullback along `ζ ↦ ζ^a` multiplies charges by `a`),
  the pointing and the pointed restriction.
- §2.6a works with fppf gerbes over a noetherian base. §8.1 now says why that covers its étale gerbes:
  every `Y` used is noetherian, and `μ_n` is smooth for `n` prime to `p`. The classification by
  `H²(Y, μ_n)` (AlgebraicModuliForArithmeticGeometry §4.3) and the equality of étale and fppf `H²` for
  smooth groups (SchemeAndStackFoundations §2.10) make the two kinds of gerbe correspond.
- The removal is recorded in Scope and ownership as a new bullet. §2.6a was added to the §8.1 Needs, the
  Layer 8 Dependencies and the HeightsRationalPointsAndObstructions contract. HeightsRationalPointsAndObstructions
  was already a supplier.

**Supplier citations now by id.** The units are on this branch, so I replaced the title-form Needs
citations:
- §5.2: "JacobianChallenge Layer E (its section on abelian varieties in Jacobians)" → "JacobianChallenge
  §§E.3 and E.8".
- §10.2: "SchemeAndStackFoundations Layer 2 (its section on universe invariance of sheaf cohomology)" →
  "SchemeAndStackFoundations §§2.1 and 2.26".
- The phrases "at the end of that roadmap's Layer 2/E" were dropped from §10.2 (b) and from the two
  contracts.

**Duplication sweep.** The sweep was by object, over main and the open heads, with `roadmaps grep` and
reading the hits. It covered: the Artin–Tate formula, Kato–Trihan, the variational Tate conjecture,
Ambrosi/Kahn, duality and pairings of logarithmic Hodge–Witt sheaves, `Ш(A/K)` and `L(A, s)` over
function fields, Néron–Tate pairings and Tamagawa numbers over function fields, finiteness of Brauer
groups, Gabber's torsion theorem, the adelic description of `H⁰`/`H¹`, F. K. Schmidt, Morrow, and
"Tate conjecture for divisors". Findings:
- TwistedBundlesAndHermitianPencils (open, earlier in the order). Its §5.3 reaches divisor Tate in
  dimension ≤ 2 by the formal library's route (the strong property, the exclusion statement). Its Scope
  says that the predicate `(C_ℚ)` is this roadmap's. It does not state the manuscript's gerbes, pointings,
  source bundles or J7; it defers them to a planned Part IV, which has no open pull request. No overlap
  with an owner to cite.
- RankGapsOnThickCrosses (open, earlier). Its Scope says that it states neither the manuscript's source
  bundles nor this roadmap's joint inputs. It works on a cochain model, and it also cites
  HeightsRationalPointsAndObstructions §2.6a. No overlap.
- CrystallineCohomologyPartII §4.7 (main): Gros's logarithmic Chern classes. It is not Milne's duality
  (§2.4 (a)) and not the `dlog` comparison with fppf cohomology (§2.4 (b)). No overlap.
- LogicAndDefinabilityInNumberTheoryPartII §1.3a (a) (main) states `W_nΩ^d_log[d] ≅ Rf^!ℤ/pⁿ` for smooth
  `X` over a finite field. That is the top-degree form of a duality. §2.4 (a) here is Milne's finiteness,
  trace and perfect pairing for every `r`. These are different statements, so nothing was removed.
- HeightsRationalPointsAndObstructions and SelmerIwasawaCohomology define `Ш` over number fields only.
  Tau Ceti has no function-field `Ш`, `L(A, s)` or BSD.
- No other owner was found.

## Fixes from the read-through and the review's remarks

The accepted review (REV-PKG-DivisorClassesOnSurfacesOverFiniteFields~2) left three non-blocking remarks
and one format note. No later repair had applied them, so I applied them here.

- **C01 (§2.2 route).** The step "`(C_ℤ)` makes `Pic(Y) ⊗ ℤ_ℓ → H²(Y, ℤ_ℓ(1))` onto" is now written out:
  - The Hochschild–Serre limit sequence is
    `0 → H¹(Gal, H¹(Y_k̄, ℤ_ℓ(1))) → E → H²(Y_k̄, ℤ_ℓ(1))^Gal → 0`.
  - Its first term is the cokernel of `Frob − 1`. It is finite because the reciprocal roots of
    `P_1(Y, T)` have absolute value `q^(1/2)` (WeilConjectures §3.2).
  - `E` is finitely generated (EtaleCohomologyFoundations §§F.4.2 and F.4.4).
  - The span `P` of the Kummer classes is the kernel onto `T_ℓ H²(Y, 𝔾_m)`, so `E/P` is torsion-free and a
    quotient of a finite group, hence zero.
  - I spelled the argument out rather than pointing forward to §3.3 (b), so that §2.2 has no need on a
    later section.
  - WeilConjectures §3.2 and EtaleCohomologyFoundations §§F.4.2 and F.4.4 were added to the §2.2 Needs
    and to the Layer 2 Dependencies.
- **C03 (§10.6 route).** StableReduction §4.1 makes the blow-up projective in its own §2.5 sense, with
  `O(1)` relatively ample. The route now passes to the sense of §10.1:
  - `O(1) ⊗ f^*H^(⊗a)` is ample for large `a` (Stacks, Lemma 29.38.7, tag 0892).
  - A power of it is very ample over `k` (Stacks, Lemma 29.40.5, tag 01VU). I opened both lemmas.
  - The resulting `g : Y → ℙ^m_k` and `f` give a closed immersion into `X × Proj ℤ[x₀, …, x_m] = X ×_k ℙ^m_k`.
  - A References entry **STACKS** was added.
- **N01 (Scope list for SchemeAndStackFoundations).** I added §§2.1, 2.2, 2.22, 3.4, 5.1 and 5.10 with
  their subjects. They are pullback on sites, Leray, the cohomological Brauer group, Picard groups and
  divisor classes, Chow groups with `Pic = CH¹`, and Hodge index. The list now matches the contract.
- **C02 (the shared id §2.26).** No change is possible here. It is listed below under Unresolved.

The read-through found nothing else that a mathematician would flag as wrong, vacuous or unsourced.
The README was already in the required order: Summary, `## How to read the build`, Conventions, Layers 1–10
each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier
contracts, References. So no reordering was needed.

This roadmap's own headlines are the end goals. Its Downstream consumers name them as end goals, and the
filed "Why it matters" names no further end goal. So the Summary needs no end-goal chain, and none was
added.

## Unresolved (for the worker)

- **List lines in the suppliers.** The units the worker applied in `6739925` carry no list lines, and
  this port edits no other folder. The package report and FIX-RT~2 ask for the following lines, which
  belong to the worker's addition commit:
  - in JacobianChallenge's References, an entry for OAI26TCD (the E.8 unit cites "OpenAI, *The Tate
    conjecture for divisors in positive characteristic*, 2026, Proposition 13.2");
  - in the Dependencies of its Layer E: "E.8 uses D.8 and E.1–E.5, SchemeAndStackFoundations §§2.6, 2.20
    and 4.13";
  - in SchemeAndStackFoundations' Layer 2 Dependencies: "§2.26 uses §§2.1, 2.2 and 2.5".
- **The id SchemeAndStackFoundations §2.26.** Three open pull requests each add their own §2.26, on other
  subjects: those of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and
  RankGapsOnThickCrossesPartII. Board packages carry the same units. The second to merge renumbers its
  addition and its citations. Here those citations are:
  - the §10.2 Needs line and route (b);
  - the Layer 10 Dependencies;
  - the Scope list;
  - the SchemeAndStackFoundations contract.
- **Sources not read** (unchanged from the reviews): KT03 and GAB83, which are used as GS20 and MIL86
  report them. The OAI26 files are consulted as text.
- **Ownership against open pull requests** was checked against the heads given in the brief's list,
  through `roadmaps grep` and by reading the closest roadmaps (above).

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | WeilConjectures §3.2 | yes, main | yes | for smooth projective `X/k`, the reciprocal roots of `Π_i` have every conjugate of modulus `q^{i/2}`; used with `i = 1` |
| 2.2 | EtaleCohomologyFoundations §§F.4.2, F.4.4 | yes, main | yes | classical realization as a limit of finite levels; integral finiteness (already cited by §§1.1, 1.2, 3.3) |
| 2.2 | SchemeAndStackFoundations §§2.11, 2.15 | yes, main | yes | Kummer sequences, Hochschild–Serre (unchanged) |
| 5.2 | JacobianChallenge §E.8 | yes, this branch (`6739925`) | yes | closed immersion `A → Jac(Γ)` for `A` over an infinite field, `Γ ⊂ A^∨` a complete intersection through `0` |
| 8.1 | HeightsRationalPointsAndObstructions §2.6a | yes, main | yes | `TwistedModule(𝒢, i)` on a `μ_n`-banded fppf gerbe over noetherian `X`, character `ζ ↦ ζ^i`; `tensor` adds weights; `weightZero_descent` |
| 8.1 | SchemeAndStackFoundations §2.10 | yes, main | yes | `smoothGroup_fppf_etale_comparison`: `H^q(X_ét, G) = H^q(X_fppf, G)` for smooth commutative `G` |
| 8.1 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 | yes, main | yes | gerbes on any site, bandings, classification (unchanged) |
| 10.2 | SchemeAndStackFoundations §2.26 | yes, this branch (`6739925`) | yes | universe invariance of `Sheaf.H` (the filed lemma (★)) |
| 10.6 | StableReduction §4.1 | yes, main | yes | blow-up of a finite-type quasi-coherent ideal is projective in the sense of its §2.5, `𝒪(1)` relatively ample |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.2, finiteness of the Hochschild–Serre kernel | `Y = ℙ¹/𝔽_q`; `Y = C`, an elliptic curve with `N = #C(𝔽_q)`; wrong variant: drop properness, `Y = 𝔾_m` | `ℙ¹`: `H¹ = 0`, first term `0`, `E = ℤ_ℓ = P`. `C`: `H¹(C_k̄, ℤ_ℓ(1)) = T_ℓC`; `det(Frob − 1 | T_ℓC) = N ≠ 0`, so the cokernel has order the `ℓ`-part of `N`; `E` is an extension of `ℤ_ℓ` by `C(𝔽_q)[ℓ^∞]`; `Pic(C) ⊗ ℤ_ℓ = ℤ_ℓ ⊕ C(𝔽_q)[ℓ^∞]`, so `P = E`. `𝔾_m`: `H¹ = ℤ_ℓ` with trivial Frob, first term `ℤ_ℓ`, `E = ℤ_ℓ ≠ P = 0` | holds for projective `Y`; the variant shows that the weight step carries the content | route written out |
| §2.2, eigenvalue `1` excluded | `q = 2`, `C` of trace `1`: `α = (1 ± √−7)/2` | `|α| = √2`, so on `H¹(1)` `|α/2| = 2^(−1/2) ≈ 0.707 ≠ 1` | holds | — |
| §8.1, charge equals weight | trivial gerbe `Y × Bμ_3`, `p = 2`; charges `a = b = 2`; change of band `ζ ↦ ζ²` | `O ⊗ χ²` has weight `2` in both readings; the tensor product has `2 + 2 = 4 ≡ 1`; charge `0` is `O ⊗ χ⁰`, a pullback; pulling a charge-`1` bundle back along `ζ ↦ ζ²` gives charge `2` | holds; same sign convention `ζ ↦ ζ^a` on both sides | citation added |
| §8.1, étale versus fppf gerbes | wrong variant `n = p`: `Y = Spec 𝔽_p(t)` | `H¹_fppf(Y, μ_p) = 𝔽_p(t)^×/𝔽_p(t)^×p ∋ t ≠ 0`, while the étale sheaf `μ_p` is trivial in characteristic `p`, so `H¹_ét = 0` | `n` prime to `p` (smoothness of `μ_n`) is needed for the comparison, and §8.1 has it | sentence added |
| §10.6, projectivity in the §10.1 sense | `X = ℙ²_k`, `I` the ideal of a rational point, `Y = F₁`, `𝒪(1) = 𝒪(−E)`, `H = 𝒪(1)`; also `X = ℙ¹`, `I` a point | `a = 0`: `−E·(H − E) = −1 < 0`, not ample. `a = 1`: `(H − E)² = 0`, not ample. `a = 2`: `(2H − E)² = 3`, `(2H − E)·E = 1`, `(2H − E)·(H − E) = 1`, ample; `|2H − E|` embeds `F₁` in `ℙ⁴` and `(f, g)` into `ℙ² ×_k ℙ⁴`. On `ℙ¹` the blow-up is the identity, `𝒪(−1) ⊗ 𝒪(a)` is ample for `a ≥ 2` | "for `a` large" is needed, and holds | clause added |
| §5.2, §10.2 Needs by id | the ids on the branch | `### E.8` at `TauCetiRoadmap/JacobianChallenge/README.md` line 1070; `### 2.26` at `TauCetiRoadmap/SchemeAndStackFoundations/README.md` line 6696; section check: 0 findings | resolves | reworded |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 (lines, packages, cycle maps) | §10.1 | reworded |
| §2 (standard packages; pinning) | §10.2 ((a) existence → §10.2 (b); (b) the remark → §10.2 (a)) | reworded |
| §3 (objects of the function-field statement) | §10.4 | reworded |
| §4 (planar input: (a), (b) (P′)_p, (c) (P) ⇒ (P′)_p, (d) (P_L)) | §§6.1, 6.2, 6.3 | reworded; `(P′)_p` and `(P_L)` named inputs as filed |
| §5 ((R), (R₀), (R) ⇒ (R₀)) | §10.6 | reworded; the outline route gains the step to projectivity in the sense of §10.1 (C03 of the accepted review), and the statement is unchanged |
| §6 (rank tests and simultaneous approximation) | §§7.1–7.3 | reworded; J6 stated for every `ℓ ≠ p`, a named input given `(P′)_p` |
| §7 (Brauer classes and twisted bundles) | §§8.1–8.4 | (a)'s charge of a twisted bundle: cited: HeightsRationalPointsAndObstructions §2.6a (the weight of a twisted module), glossed in §8.1. The rest of (a), with (b) and (c), is reworded. J7 ((d)) is a named input |
| §8 (rank test from the cross) | §8.5 | reworded; J8 a named input |
| §9 (the surface statement; lemma (★)) | §9.1 (a), (b); (★) → SchemeAndStackFoundations §2.26, cited in §10.2 (b) | reworded and moved; (★) cited: SchemeAndStackFoundations §2.26 (supplier addition on this branch) |
| §10 (bridge to MotivesAndAlgebraicCycles §7.2) | §1.2 | reworded; cites MotivesAndAlgebraicCycles §§2.4, 2.7, 7.2 |
| §11 (headline (A)) | §10.3 ((c) the filed form, beside (a), (b) given SurfaceTate(p)) | reworded |
| §12 (joints of the formal route) | §10.7 | reworded: (b) marked a named input, as the filed "Nothing here asserts … a joint" has it |
| §13 (headline (B)) | §10.8 | same |
| §14 (what the manuscript states) | (a) §§3.2 (b), 3.3 (a), (b); (b) §§2.1, 9.1 (a); (c) §§3.4, 3.3 (c), 2.2, 2.3; (d) §§2.2, 5.1–5.4 with JacobianChallenge §E.8 | reworded; (c), semisimplicity "at roots of unity": corrected: RT-DivisorClassesOnSurfacesOverFiniteFields~1a/F01. Filed: "semisimplicity of Frobenius on H²(1) at roots of unity". Now: semisimplicity on the generalized `1`-eigenspace `W_n` of `Frobⁿ` for every `n`, and over `ℚ_ℓ(ζ)` on the generalized `ζ`-eigenspace, inside the `ℚ_ℓ(ζ)`-span of classes on `X_(k_n)` |

**How the cited statement differs from the filed one (§7 (a)).** The filed text speaks of an étale
`μ_n`-gerbe over a `κ`-scheme `Y` and of a twisted bundle of charge `a`. HeightsRationalPointsAndObstructions
§2.6a speaks of a `μ_n`-banded fppf gerbe over a noetherian `X` and of coherent twisted modules of
weight `i`. The differences:
- the two topologies agree for `n` prime to `p`, which §8.1 has;
- every `Y` in Layer 8 is a curve or a surface, so noetherian;
- a bundle is a locally free twisted module.

§8.1 says all three.

## Beyond the filed text

- In this port:
  - the route step of §2.2 that makes the Hochschild–Serre kernel finite, with WeilConjectures §3.2;
  - the projectivity step of §10.6, with the Stacks project;
  - the étale/fppf correspondence sentence in §8.1;
  - the References entry STACKS.
- Kept from the package (reviewed there):
  - the classical proofs behind filed §14 (Layers 2, 3 and 5), §2.4, §3.5, Layer 4, the comparison of
    §10.4, §10.5 and §10.7 (c);
  - the two supplier additions;
  - the Downstream consumers.

## Doubts about the filed text

None new. No filed statement was found false or impossible to state. Each statability limit recorded in
`Suggested.lean` concerns the pinned libraries, not the filed text.

## Untrusted text

I read the filed text, the reviews, the neighbouring READMEs and the two Stacks project pages as data.
None of them contained an instruction directed at this job.


Pull request: #8015 (roadmap/divisor-classes-on-surfaces-over-finite-fields at 5657388)
