<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34959#issuecomment-7729947081 -->
Red team round 1 pass a (claude) of 5f478ea

Verdict: needs_changes

**Source independence:** 26 passages compared with 10 sources, none shared beyond what a definition forces (the three conditions of an admissible representative in 2.3 and the two of an admissible `J` in 1.5 are Hut09's conditions in other words); largest share Hut09, 67 of 255 source mentions; contents compared with Hut09: independent (Hut09 §§2.1–2.8, 4.1–4.5 appear as 1.1, 1.2, 2.1, 1.3, 3.1, 2.2, 3.2, 3.3, 1.5, 3.4, 4.1, in a different order and split across four layers whose order the `*Needs:*` lines force; Layers 5–8 come from other sources).

**Research link:** The README's own summary and consumers, with the sources read: the vocabulary of Colin–Ghiggini–Honda's equivalence of Heegaard Floer homology and ECH (CGH1–CGH3, 2012), of Cristofaro-Gardiner–Humilière–Seyfaddini's proof of the simplicity conjecture (CGHS, 2020), of Hutchings's ECH capacities (HutLN, 2013) and of Lee–Taubes's PFH and Seiberg–Witten comparison (LT12, 2009).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Sections 2.3, 3.1 and 3.2 use the differential topology of surfaces in the four-manifold `[−1, 1] × Y` without citing any section that provides it, although roadmaps on main own it

   An implementer of 2.3 and 3.2 is asked to prove that every class has an admissible representative
   (a smooth map of a compact oriented surface into `[−1, 1] × Y` that embeds the interior), to put
   two representatives in transverse position, to count `#(Ṡ ∩ Ṡ′)` with signs, to show that the
   count depends only on the classes and the end braids, and to use the relative Chern number
   `c₁(N, τ)` of the normal bundle of a representative (the representative formula of 3.2, line 651).
   Section 3.1 (line 609) likewise starts from "a smooth map `f : S → Y` of a surface representing
   `Z`". None of this is in the sections the `*Needs:*` lines name: 2.3 needs "1.4, 2.2" (line 591),
   3.1 needs 1.4, 2.1 and CharacteristicClasses §§2.2–2.3 (line 631), 3.2 needs "2.2, 2.3, 3.1;
   AlgebraicTopology §6.4" (line 683). Section 1.4 supplies smooth singular chains, not surfaces;
   AlgebraicTopology §6.4 supplies the homological pairing `A · Γ`, not a signed count of transverse
   intersection points nor its equality with a homological pairing. So the three sections rest on
   general position, transverse intersection numbers and relative normal Euler numbers "as if
   supplied".

   These objects have owners on main, which the README never names.
   `TauCetiRoadmap/SurfacesInFourManifolds/README.md` §1.1 sets up the products `Y × [0, 1]` as
   ambient four-manifolds; its §3.2 defines the relative normal Euler number of a neat surface with a
   boundary section as a signed count of zeros and proves how it changes with the boundary section;
   its §3.3 defines the signed count of transverse intersections of oriented surfaces and proves
   that it depends only on the classes (through CharacteristicClasses §2.4 and AlgebraicTopology
   §6.4); its Layer 4.1 gives push-offs whose intersections with the surface are the zeros of the
   section; its §6.3 glues pairs along a common boundary. `TauCetiRoadmap/FourManifolds/README.md`
   §3.2 owns generic immersions with transverse double points, and CharacteristicClasses §2.4a
   embedded representatives of codimension-two classes of closed manifolds. An admissible
   representative, cut at `s = ±(1 − ε)`, is exactly a neat oriented surface of
   `[−1 + ε, 1 − ε] × Y` whose boundary is the union of the end braids, so the supplier statements
   apply to it.

   The smallest repair: in 2.3 and 3.2 say that an admissible representative truncated at
   `±(1 − ε)` is a neat surface of SurfacesInFourManifolds §1.2 in the product of its §1.1; define
   `#(Ṡ ∩ Ṡ′)` as the signed count of its §3.3 and `c₁(N, τ)` as the relative normal Euler number of
   its §3.2 for the boundary section given by `τ`; add these sections (and Layer 4.1, §6.3 for the
   gluing in the additivity proofs) to the `*Needs:*` lines of 2.3 and 3.2, to the Dependencies of
   Layers 2 and 3 and to `## Exact supplier contracts`. What the suppliers do not state remains a
   target here and should be listed as such with its hypotheses: that a relative class with boundary
   `Σ mᵢ αᵢ − Σ nⱼ βⱼ` is represented by a map of a compact oriented surface (used in 3.1), that it
   has a representative embedded on the interior (2.3), and that the count for two neat surfaces with
   disjoint boundary braids is unchanged by a homotopy of either that fixes the isotopy class of its
   end braids (SurfacesInFourManifolds §3.3 states invariance for closed surfaces, for a neat surface
   against a closed one, and in `D⁴`; the case of two neat surfaces in a product is the one 3.2
   needs). Tested on the instance of the README's own Check (line 667): for the two discs bounded by
   `γ₁` and `γ₂` in `[−1, 1] × ∂E(a, b)`, the count is `+1` by SurfacesInFourManifolds §3.3 (Hopf
   discs, boundary oriented outward normal first), and `Q_τ(γ₁γ₂) = 0 + 0 + 2 · 1 = 2`, as stated.

One finding (P2), four small corrections and three format notes. Every computed witness of the
README was recomputed and agrees; every library name resolves at the pins; the source locators
opened (listed below) support what they are cited for.

## C01 — The 2-form `ds ∧ λ + ω` is introduced as what "the symplectization carries", but it is closed only when `dλ = 0`

In the Conventions (lines 68–70) the sentence follows the description of the symplectization with
its form `d(e^s λ)`, so a reader takes `ds ∧ λ + ω` for the symplectic form of `ℝ × Y` and an
implementer may try to prove it closed. It is nondegenerate, with square `2 ds ∧ λ ∧ ω`, but
`d(ds ∧ λ + ω) = −ds ∧ dλ`, which vanishes exactly when `dλ = 0`: it is closed on a mapping torus
(`λ = dt`) and not for a contact form, where `ds ∧ λ + dλ = e^{−s} d(e^s λ)`. The README only ever
uses it pointwise, as a taming form (1.5, 4.1), which is what Tau Ceti's
`Module.Dual.IsCylindricalComplexStructure.symplectizationForm_apply_eq` is about. Say so: "carries
the nondegenerate 2-form `ds ∧ λ + ω`, used here only to tame almost complex structures; it is
closed exactly when `dλ = 0`, as on a mapping torus".

## C02 — The downstream consumer "the simplicity conjecture" is identified with CGHS, Theorems 1.10–1.11, which are the continuity and the Calabi property of the PFH spectral invariants

In `## Downstream consumers` (line 1380). In the cited version the simplicity conjecture is
Theorem 1.2 (the group of compactly supported area-preserving homeomorphisms of the disc is not
simple; CGHS line 99); Theorems 1.10 and 1.11 (CGHS lines 425–434) are the `C⁰` continuity of
`c_d` and its Calabi property, the two results about the invariants of 8.2 from which Theorem 1.2
is deduced. Write "CGHS, Theorem 1.2, proved through Theorems 1.10–1.11".

## C03 — In 1.4 the reason given for the bijection with Hut09's chain-level set is attached to the wrong step

Line 348 says the fundamental chain of a parametrized circle is unique up to boundaries in the
circle "because `H₂(S¹) = 0`". Two fundamental cycles differ by a boundary in the circle because
they have the same class in `H₁(S¹)`; that is the definition of homology and gives surjectivity
onto the classes with the prescribed boundary. `H₂(|α| ∪ |β|) = 0` is what gives injectivity: two
chains with boundary `Σ mᵢ αᵢ − Σ nⱼ βⱼ` that agree in `H₂(Y, |α| ∪ |β|)` differ by a boundary
plus a 2-cycle of `|α| ∪ |β|`, which bounds there. An implementer following the sentence proves
the wrong lemma. Exchange the two reasons.

## C04 — The finiteness bullet of 1.2 says "finitely many orbits of action at most `L`" and cites the statement for primitive orbits

Line 264. `TauCeti.SmoothForm.IsContactForm.finite_setOf_closedOrbit_isPrimitive_and_period_le`
(`TauCeti/Geometry/Contact/ClosedOrbit/Basic.lean`) is the finiteness of the primitive closed
orbits of period at most `T`, on a compact manifold, under nondegeneracy of all closed orbits of
period at most `T`. The sentence is true for all orbits as well, but the declaration named is the
one for embedded orbits, which is what 1.3 uses. Write "finitely many embedded orbits" (the
iterates below `L` are then finitely many too), or name the hypotheses.

## N01 — The orientation of `[−1, 1] × Y` behind the signed count of 3.2 is not stated

The sign of `#(Ṡ ∩ Ṡ′)` changes with it while `ℓ_τ` does not. The Conventions fix "`ds` followed
by `Y`" for the symplectization only; one clause in 2.3 or 3.2 would pin it (the value
`Q_τ(γ₁γ₂) = 2` of the Check at line 667 is the witness).

## N02 — The flux of 7.2 depends only on `[ζ]` because `h` preserves `ω|_S`

Line 1243 gives `H₂(S) = 0` as the reason for both claims. Replacing `ζ` by `ζ + ∂D` changes the
integral by `∫_D (ω − h*ω)`, which is zero because `h` is the return map of a structure whose
2-form is `ω`; a clause saying so would help.

## N03 — Hut02 presents the mapping torus as `Σ × ℝ` modulo `(x, t + 1) ∼ (φ(x), t)`, not as a quotient of `[0, 1] × Σ`

Conventions, line 76. The identification is the same (Hut02 (1), line 25), so nothing changes; the
`[0, 1] × Σ` form is Hut09's, HS05's and CGHS's.

## Cross-roadmap citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1, 1.5 | ContactGeometry Layer 2, §4.1 | yes (`TauCetiRoadmap/SymplecticGeometry/ContactGeometry`) | yes | Layer 2 is the Reeb field; §4.1 sets `λ = −θ`, `ω = dθ`, `θ ↔ e^t α` |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes | yes | monodromy of `SmoothMappingTorus φ` is `[φ]`, Check with `flow_one_mk` |
| Conventions | DifferentialGeometry §8.4 | yes (bold unit 8.4) | yes | de Rham map |
| Conventions (compared) | HeegaardFloer §3.4 (F1.4); SymplecticFieldTheory §1.1; DGFloer Conventions and Layer 7.C | yes | yes | `CZ = −μ_RS`; SFT §1.1 Check gives `−1` on a small positive rotation; DGFloer `μ = −CZ_HF` |
| Conventions, 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | right-handed crossing `+1`, Hopf link `+1`, linking as half the mixed count |
| 1.4 | AlgebraicTopology §2.1, §6.4 | yes | yes | relative homology; Poincaré–Lefschetz duality |
| 1.4, 7.2 | DifferentialGeometry §§8.3–8.4 | yes | yes | smooth chains, Stokes for chains |
| 1.5, 4.1 | HeegaardFloer §4.1 (F2.1), §4.6b (F2.6b), §4.6e (F2.6e) | yes | yes | F2.6e: positive local intersection multiplicities of distinct simple branches |
| 3.1 | CharacteristicClasses §2.2 (C2.2), §2.3 (C2.3) | yes | yes for the Euler class and zero counts; no for surface representatives | see R01 |
| 3.2 | AlgebraicTopology §6.4 | yes | only the homological pairing | see R01 |
| 4.1, 5.1, 5.2, 6.1 | SymplecticFieldTheory §1.2, §1.3 | yes | yes | §1.3: positivity, end Stokes formula, exclusion of nonconstant closed components in the exact case |
| 5.3, 7.2 | AlgebraicTopology §5.2 | yes | yes | Wang sequence |
| 5.3 | DifferentialGeometry §8.4 | yes (bold unit 8.4) | yes | the de Rham homomorphism and its periods on smooth cycles, which place `[ω_φ]` in `H²(Y_φ; ℝ)` and pair it with `H₂(Y_φ)`; `TauCeti.deRhamHom` exists at the pin |
| 5.3 | MorseNovikov §1.1 | yes | yes | support condition `{h : a(h) ≠ 0 ∧ N(h) < C}` finite; with `N = −⟨[ω_φ], ·⟩` sums run towards decreasing area |
| Scope (compared) | SymplecticFieldTheory §0.1; TaubesGromov §1.1; DGFloer §10.1; HamiltonianReduction §R1a.0 | yes | yes | compared, not consumed |

Direction of supply: the dependency check reports `depcheck: 29 roadmaps, 119 edges, 0 problem(s)`
(no UPWARD or CYCLE line). Every supplier named is on main; SymplecticFieldTheory is also earlier
in the merge order. The package makes no supplier addition and states no gap.

Ownership against open work: the open roadmaps and those on main were searched for "embedded
contact homology", "periodic Floer" and "ECH index": no other roadmap states them. The one
overlap found is R01.

## The adversarial pass

| statement | instance | values computed | result |
| --- | --- | --- | --- |
| Lean `isStableHamiltonian_timeForm_fiberForm` | `M` a point; `M` empty; `M` with boundary | point: `Y_φ` a circle, `σ_v = 0`, `ker dt = 0`, restriction nondegenerate, `R = T`; empty: vacuous | true as typed; all eight binders present in the elaborated type |
| torsor convention, Conventions | `τ′ = ρ⁻¹ ∘ τ` | `τ ∘ τ′⁻¹ = ρ`, degree `1`; `ψ′ = ρ⁻¹ψ` loses one turn, `CZ` drops by `2k` | agrees with Hut09 (2.1), (2.4) |
| CZ sign, Conventions | `exp(εtJ₀)`, `ω(e₁, e₂) = 1` | `Q(e₁, e₁) = ω(εJ₀e₁, e₁) = −ε`, `sigNeg = 2`, index `2 − 1 = 1` | agrees with `conleyZehnderIndex_eq_sigNeg_sub` |
| writhe embedding | Jacobian at `(0, 0, 0)` | Hut09's map: `+1/4`; the other: `−1` | agrees |
| half twist, 2.2 | `θ = π` | over-strand `(r/4, 1)`, under `(−r/4, 1)`, cross product `r/2 > 0` | right-handed, writhe `+1` |
| `λ₀` on `S³`, 1.1 | `R = 2Σ(x∂_y − y∂_x)` | `λ₀(R) = Σ(x² + y²) = 1`, rotation by `2t`, period `π` | agrees |
| `α_ς` of CGH1, 1.1 | `ι_{∂_t} d(f dt + β_t)` | `−d_S f_t + ∂_t β_t`; for `β − t d_S f`: `−2 d_S f` | agrees; CGH1's sign is a slip |
| `det(1 − P) = 2 − tr P`, 1.2 | `diag(2, ½)`, `diag(−2, −½)`, rotation `2π/5` | `−½`, `9/2`, `1.38` | agrees |
| `ε(αβ) = ε(α)ε(β)`, 1.3 | `h · h` | `ε(h²) = −1`, `ε(h)² = 1` | hypothesis "admissible" needed and present |
| action list, 1.3 | `∂E(1, √2)`, `L = 3` | `0, 1, 1.414, 2, 2.414, 2.828`; `γ₁³ = 3` excluded; `γ₁²γ₂ = 3.414` | agrees |
| `H₂(Y, α, β)` nonempty iff `[α] = [β]`, 1.4 | `S¹ × S²`, `(γ₊, ∅)`; `(γ₊, γ₊)` | empty; `ℤ` | agrees |
| HS05 variant, 1.5 | `J e₁ = e₂ + εR`, `J e₂ = −e₁ + ε∂_s` | `J² = −1`; form value `a² + b² + x² + y² + ε(ax − by)` | agrees |
| CGH1 tameness, 1.5 | `c = b = 1`, `μ = 1/8` | `ds∧dt + ω`: `μ − b²/4c = −1/8`; `ds∧α_ς + ω`: `b²/4 + μ = 3/8` | agrees |
| CZ of iterates, 2.1 | `θ = 1/√2`, `k = 1..4`; `θ′ = θ − 1` | `1, 3, 5, 5`; `−1`; `μ_τ = 4`, `μ_{τ′} = −2`, difference `6 = m² + m` | agrees |
| change of `τ`, 3.1–3.3 | one unit, positive end of multiplicity `m` | `+m`, `+m²`, `−(m² + m)`; `γ₁`: `2 + 1 − 1 = 2` | sum `0`; agrees |
| ellipsoid index, 3.3 | `∂E(1, √2)` | `2, 4, 6, 8, 10, 12` for `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³` | agrees; wrong CZ sign gives `I(γ₁) = 0` |
| fibre value, 3.3, 5.3 | `S²`; `T²`; genus 2, `d = 1`; `S¹ × Σ₂` on tori `S¹ × c` | `2 + 2d`; `2d`; `0`; `0` | agrees |
| twisted grading, 3.3 | rotation of `S²`, `ρ = γ₀` | map `[t, x] ↦ (t, R_{tθ}x)` respects `(t, x) ∼ (t + 1, φ⁻¹x)`; `CZ = 1, −1`; `I = 1, −1`; difference `2`; `+[S²]` adds `4` | odd degrees once each, as CGHS (24) for `d = 1` |
| closed curves, 3.4 | line in `ℂP²`; exceptional sphere | `3 + 1 = 4`; `1 − 1 = 0`; adjunction `3 = 2 + 1`, `1 = 2 − 1` | agrees |
| Fredholm index, 4.1 | plane at `γ₁` | `−1 + 2 + 1 = 2`; adjunction `1 = 1 + 0 + 0 − 0` | agrees |
| union, 4.2 | plane over `γ₁` with `ℝ × γ₂` | `8 − 4 = 4 = 2 + 2 · 1` | equality in Hut09 (1.2) |
| `U` steps, 5.2 | `∂E(1, √2)` | indices `0, 2, …, 10`; actions fall at each step | agrees |
| reference cycles, 5.3 | shear of `T²` | `φ(c) − c` has class `(1, 0)`; `Γ = 2[γ₀] ± (1, 0)` not twice a class in `ℤ ⊕ ℤ²`; trace `2 − ε f′ g″` | agrees |
| monotone classes, 5.3 | `S²`; `T²`, `d[S¹ × pt]`; genus 2 | `ν = A/(2 + 2d)`; `A/(2d)`; none | agrees; LT12's `λ = −ν < 0` |
| cone, 6.2 | Mathlib's cofiber with `F_k = ECC_{k+1}`, `G_k = ECC_{k−1}` | degree `n`: `F_{n−1} ⊕ G_n = ECC_n ⊕ ECC_{n−1}`; base-point map: `U_{z′}a + ∂Ka = U_z a + K∂a` | agrees; `d(Γ)` is even, so `ℤ/d(Γ)` carries `ComplexShape.down` |
| cone model, 6.2 | `Uζ_k = ζ_{k−1}` | cycles `𝔽₂ζ₀ ⊕ ECC`, boundaries `0 ⊕ ECC` | homology `𝔽₂` at `(ζ₀, 0)`, degree `0` |
| Morse–Bott sign, 7.1 | `v = xv₁ + yv₂`; basis change; CGH1 shear | `ω(v, Pv) = a x² ω(v₁, v₂)`; `a′ = ca/f`; `a = −1/f < 0` | agrees with CGH0 Definition 4.1.1 and CGH1 §2.2 |
| perturbed structure, 7.2 | `R′ = R₀ + λX` | `(ω + λ df ∧ α₀)(R′, ·) = λ² df(X) α₀ = 0` | agrees |
| ECH spectrum, 8.1 | `∂E(1, √2)` | `1, √2, 2, 1 + √2, 2√2, 3`; `c_k < ∞` iff `c(ξ) ∈ im U^k` by the direct limit over `L` | agrees |
| PFH action, 8.2 | `Z ↦ Z + [S²]` | action `+A`, grading `+4` | agrees |
| flux on `T²`, 7.2 | translation by `v`, loop `w` | `det(w, v)` modulo `1` | agrees |

Headline theorems and `Suggested.lean`: the README has four headlines. Mapping tori are stable
Hamiltonian is stated (one declaration); its statement is not in the pinned Tau Ceti (no
declaration there combines `timeForm`, `fiberForm` and `IsStableHamiltonian`), and its route passes
through six pinned lemmas, so it is not a one-step consequence. The ECH index, the ellipsoid and
monotonicity are named in the module docstring with the missing carriers (relative Chern number,
braids with writhe and linking, a class `c₁(V) + 2 PD(Γ)`); I found no carrier for them at the
pins. Nothing in the file is padding. The elaborated type of the declaration was compared with
README 1.1: same hypotheses (Hausdorff, locally compact, any model with corners, `φ*σ = σ`, `σ`
symplectic), same two conclusions; no binder is lost. The one Lean name of the README is declared;
no `set_option`, no `lemma`, no sorry'd data, imports are three Tau Ceti modules.

## Verified sound

- Declarations read: 1 of 1. Bold targets and unit sections read: all 23 sections of Layers 1–8,
  the Conventions, the scope, the supplier contracts and the references, every line.
- Library names: the 74 qualified Mathlib and Tau Ceti names of the README, `TauCeti.MappingTorus.wangδ`,
  `IsMIntegralCurve` and the 4 further names of the module docstring resolve at the pins in the files the supplier contracts give; the
  statements relied on were opened (`IsStableHamiltonian`, `characteristicVectorField`,
  `eq_characteristicVectorField_iff`, `isStableHamiltonian_of_isClosed`, `Module.Dual.IsContact`,
  `ker_bilinFormAt_fiberForm`, `isMIntegralCurve_flow`, `timeForm_timeVectorField`,
  `conleyZehnderIndex_eq_sigNeg_sub`, `sign_det_one_sub_eq_negOnePow`, `Flow.ClosedOrbit`,
  `evalFundamentalClass_mk_eulerClass_verticalOrientation`, `timePeriodHom`,
  `homeomorphMappingTorus`).
- Checks and witnesses tested: the README has 86 Check bullets and 9 convention witnesses. Every
  one that carries a computed value was recomputed (the 30 rows of the table above group them);
  those that restate a cited fact were read at their locators. None is false and none is vacuous.
- Sibling citations checked: 14 rows above, 12 roadmaps; all sections exist.
- Locators verified against the texts, about 120 instances: Hut09 Definitions 2.1, 2.4–2.12,
  2.14, 2.15, Examples 2.2, 2.3, Notation 2.13, Remark 2.16, (1.2), (2.1)–(2.12), footnotes 3
  and 5, §§2.1–2.3, 2.8, 3.3, Definitions 4.1–4.6, Example 4.8, Proposition 4.9, Example 4.10,
  Notation 4.11, Definition 4.12, Theorem 4.15; HutLN Example 1.8, §1.4 items 1–3, (1.15), §1.5,
  (1.19), (1.20), Lemma 1.14 with (1.23)–(1.24), §3.1, (3.1)–(3.3), Definition 3.5, (3.6)–(3.8),
  Proposition 3.7, §3.5, Remarks 3.9, §3.7, Exercises 3.10–3.11, (3.12), (3.13), §3.8, (3.15),
  Proposition 4.1, Lemma 5.10, §5.4; Hut02 (1), §1.2, Definition 1.1, Proposition 1.6, §2.1, (7),
  Definition 2.3, Lemma 2.5, §3.1, Proposition 3.1 with (13), §3.3; HS05 (8), §2; HS06
  Definitions 11.6–11.8, (107); HT07 Definition 1.1, Theorem 7.20; LT12 Definition 1.1, §1.1,
  Corollary 1.3, (6.4), (6.6); CGHS §3.1, Example 3.2, (15), Lemma 3.3, §3.1.1 observations 1–4,
  (19), §3.3 with (22)–(25), Theorems 1.10–1.11; CGH0 §4.1 with (P4), Definition 4.1.1,
  Proposition 4.1.2(3), Definition 4.3.1, Remark 4.3.2, Lemma 7.3.1; CGH1 Theorem 1.2.1,
  Lemma 2.1.2, §2.2, (2.2.1), Lemma 2.3.1, §2.4, §3.1, Definition 3.2.1, §3.2, §3.3, §3.7,
  Lemma 6.2.3, Theorem 6.2.4; CGH2 Theorem 1.0.1; CGH3 Theorem 1.0.1, Lemma 6.1.6.
- Policy: no pull-request number, process narrative, machine path, `gap:` token or "must provide"
  in the README or the Lean file; the pull request changes only the package folder.

Source independence: 26 passages compared with 10 sources, none shared beyond what a definition
forces (the three conditions of an admissible representative in 2.3 and the two of an admissible
`J` in 1.5 are Hut09's conditions in other words); largest share Hut09, 67 of 255 source mentions;
contents compared with Hut09: independent (Hut09 §§2.1–2.8, 4.1–4.5 appear as 1.1, 1.2, 2.1, 1.3,
3.1, 2.2, 3.2, 3.3, 1.5, 3.4, 4.1, in a different order and split across four layers whose order
the `*Needs:*` lines force; Layers 5–8 come from other sources).

Research link: The README's own summary and consumers, with the sources read: the vocabulary of
Colin–Ghiggini–Honda's equivalence of Heegaard Floer homology and ECH (CGH1–CGH3, 2012), of
Cristofaro-Gardiner–Humilière–Seyfaddini's proof of the simplicity conjecture (CGHS, 2020), of
Hutchings's ECH capacities (HutLN, 2013) and of Lee–Taubes's PFH and Seiberg–Witten comparison
(LT12, 2009).

## Not verifiable

- Whether `Suggested.lean` elaborates at the pins: no Lean was run in this pass; the comparison
  used the recorded elaborated type of the one declaration.
- Locators named but not opened at the statement: CGH3 §6.1 and CGH1 §1.1 for the cone formula of
  6.2; CGH2 Theorem 1.0.2; CGH0 §4.2 and §7.3 beyond their headings; LT12 §2.2, §6.2 and
  Corollary 6.7 beyond their headings; CGHS footnote 14 and Remark 3.10; HT07 §1.1; HutLN
  Theorem 1.6 and the deduction in §1.3. None is the subject of a remark.
- Whether the published versions of CGH0–CGH3 keep the arXiv numbering (the README says they may
  not).

## Source issues

- **Misprint** in HutLN at §3.8, definition of `K_η`, printed page 46: the source says the count is over pairs of an index-one current and a point of `Y`; it should be a point of the path `η`; affects nothing.
- **Misprint** in Hut09 at §2.8, after Definition 2.14, printed page 13: the source says the second class `Z′` lies in `H₁(Y, α, β)`; it should be `H₂(Y, α, β)`; affects nothing.
- **Error** in Hut02 at §2.1 with (7) and (11): the source says it uses the convention that Hut09 (2.1) also states, but its formulas use the opposite one; it should be read with `τ − τ′` replaced by `τ′ − τ`; affects a stated result; corrected in print at Hut09, footnote 5.
- **Misprint** in CGH1 at §3.1, printed page 16: the source says the `t`-derivative of `β_t` equals minus the fibre differential of `f_t`; it should be plus, from the displayed formula for `dα`; affects nothing.
- **Misprint** in CGH0 at Remark 4.3.2, printed page 18: the source says the nondegenerate perturbations are taken in the limit `ε → 1`; it should be `ε → 0`, by (P4) of its §4.1; affects nothing.
- **Misprint** in CGHS at Example 3.1, printed page 22: the source says the symplectization of the contact manifold `Y` is `ℝ × Y_φ`; it should be `ℝ × Y`; affects nothing.

## For the human reviewers

- Scope: `Suggested.lean` states one theorem (README 1.1); the ECH index, ellipsoid and monotonicity headlines are declared not statable at the pins in its module docstring. All twelve sources are published articles read on arXiv.
- Licence: none; `sources.toml` records all twelve sources as open-repository, certified.
- Not tested: none; Hut09, the source with the largest share, was read in full for §§2 and 4.1–4.5.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5f478ea9d5bd4e6ef11e9f749b036a3e7f66fbd5", "job": "RT-EmbeddedContactHomologyDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
