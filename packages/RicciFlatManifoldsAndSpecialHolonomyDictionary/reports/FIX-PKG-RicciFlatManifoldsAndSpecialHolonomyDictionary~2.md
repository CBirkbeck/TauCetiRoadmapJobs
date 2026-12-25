# FIX-PKG-RicciFlatManifoldsAndSpecialHolonomyDictionary~2

Repair of the package after the review REV-PKG-RicciFlatManifoldsAndSpecialHolonomyDictionary
(one finding, F01; two small corrections, C01 and C02; two format notes, N01 and N02). C01 and C02
are applied as asked. N01 is applied where one or two sections are used; its section says where it
is not and why. N02 needs no edit (under "For the maintainer").

## F01 (P2) — applied

Old: `Suggested.lean` omitted the metric formula, calling it a README Check. New:
`wedge_curryLeft_pullbackThreeForm_eq_iff`. For `φ = h*φ₀` and every matrix G and real c with
`c² = det G`, `(ι_u φ ∧ ι_v φ ∧ φ)(e₁, …, e₇) = 6 uᵀGv c` for all u, v iff `G = hᵀh` and
`c = det h`. Imports, module docstring and README §1.1 updated.

Details.

- *Why this form and not only the φ₀ identity.* The review's φ₀ statement is the case `h = 1`
  (`G = Id`, `c = 1`). The Summary's clause is "determines a unique inner product and
  orientation", which is what the iff states. The real number c encodes the volume form
  `c e¹²³⁴⁵⁶⁷`. For G positive definite, `c² = det G` says exactly that this form is a unit
  volume form of G. The sign of c is the orientation. This normalisation is CHNP15's
  `(vol_φ)⁹ = det K_φ` (eq. (2.3a), CHNP15 line 464), read in coordinates.
- *Hypotheses.* `hc : c² = det G` is necessary. For φ₀, every pair `(λ Id, λ⁻¹)` with λ ≠ 0
  satisfies the identity, but only λ = 1 has `c² = det G`. This is now a README Check. Positive
  definiteness of G is not needed, so it is not assumed: the forward direction uses only hc (proof
  below).
- *Not one tactic.* `simp`, `aesop`, `simp` with `pullbackThreeForm` and `standardThreeForm`
  unfolded, and `exact?` each leave the goal open (scratch copy).
- *Pattern.* No other place sets the formula aside. The Summary's headline 1 and §1.1's
  statement already carry it. The "Route" sentence of §1.1 used `c` for another scalar in the same
  bullet, so it now says `a`, with no change of meaning.

Proof that the iff holds. (←) By naturality of interior product and wedge under pullback,
`ι_u(h*φ₀) ∧ ι_v(h*φ₀) ∧ h*φ₀ = h*(ι_(hu)φ₀ ∧ ι_(hv)φ₀ ∧ φ₀) = 6⟨hu, hv⟩ h*(e¹²³⁴⁵⁶⁷)`, which
takes the value `6⟨hu, hv⟩ det h` on `(e₁, …, e₇)`. This uses the φ₀ identity
`B_(φ₀)(e_i, e_j) = δ_ij e¹²³⁴⁵⁶⁷`. Also `uᵀ(hᵀh)v = ⟨hu, hv⟩` and `(det h)² = det(hᵀh)`.
(→) Comparing with (←) on basis vectors gives `cG = d·hᵀh`, where `d = det h ≠ 0`. Taking
determinants gives `c⁷ det G = d⁹`. With `det G = c²` this is `c⁹ = d⁹`, so `c = d` (odd power),
and then `G = hᵀh`.

## N01 (format note) — applied differently

Old: whole-layer citations. New: AlgebraicTopology §§6.1 and 6.2 (§§9.1, 9.2) and
DifferentialGeometry §§0.3, 0.4 (§5.1) and §§0.4, 1.1 (§5.2). §7.1 keeps DifferentialGeometry
Layer 1, and HopfRinow Layer 3 has no sections, for the reasons below.

- **AlgebraicTopology.** In §§9.1 and 9.2, their Dependencies paragraph and the contracts, Layer 6
  is now §§6.1 and 6.2. §6.1 holds the singular cochains and the universal coefficient sequence
  (`TopCat.singularUniversalCoefficientEquiv`). That sequence is what the torsion-freeness of
  `H²(X; ℤ)` in §9.1 uses. §6.2 holds the cup products.
- **DifferentialGeometry.** §5.1 now cites §§0.3 and 0.4 (forms, their pullback, smooth forms),
  and §5.2 cites §§0.4 and 1.1. The Dependencies paragraph and the contract follow.
- **§7.1 keeps DifferentialGeometry Layer 1.** It uses four of that layer's five units: the
  exterior derivative (1.1), naturality under the projection `X × T³ → X` (1.2), `d² = 0` (1.3)
  and the Leibniz rule for `dtᵃ ∧ ω_a` (1.4). This is also the citation as filed
  ("DifferentialGeometry Layer 1 (closed forms)").
- **HopfRinow Layer 3 cannot be narrowed.** In the completed HopfRinow README it is a single unit,
  a bulleted layer with no section ids (Completed/HopfRinow, `### Layer 3: the Hopf–Rinow
  equivalence`). There is nothing narrower to cite.

The section check resolves every new section citation (0 findings, below).

## C02 (small correction) — applied

I first took the review's second option and dropped the completed roadmap from the contracts.
Then I found that the filed "Polarising lattice" needs line cites `Completed/IntegralLattices`
(filed.md, line 73), so dropping it would depart from the filed citation. I therefore took the
first option: §8.2's needs line now reads `Completed/IntegralLattices Layer 1; IntegralLattices
Layers 0 and 5`, which is the form LevelOneAutomorphicFormsForClassicalGroups uses on main.

The Dependencies paragraph of Layer 8, the scope sentence and both contract entries now name
which roadmap each layer belongs to. The active roadmap's entry says that its Layer 0 is the Tau
Ceti carrier that Completed/IntegralLattices built.

## C01 (small correction) — applied

Old: "MSYZ25, Section 1 and footnote 1". New: §9.3 and the manifest cite MSYZ25 "Section 0, after
Conjecture 0.1, and footnote 1 of Section 1". Checked at MSYZ25 lines 26–28 (definition of K3^[n]-type in the
Introduction) and lines 60–69 (Section 1 and its footnote 1). §9.3's later citation "(MSYZ25,
Section 1)" for the lattice `Λ ⊕ ⟨2 − 2n⟩` is right and stays.

## Checks

**Elaboration.** `lake env lean packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/Suggested.lean`,
run from the content checkout: exit 0, six warnings `declaration uses 'sorry'` (the five earlier
theorems and `wedge_curryLeft_pullbackThreeForm_eq_iff`), nothing else. No `set_option`, no
sorry'd data. The new imports are `Mathlib.Analysis.Normed.Module.Alternating.Curry` and
`TauCeti.Analysis.Normed.Module.Alternating.Wedge.Specializations`; its object file was already
built at the pin. `#min_imports` would also drop the Curry and `Alternating.Topology` lines, since
the Tau Ceti wedge module re-exports them. I kept them because the file uses them directly.

**`#check @name` for all eleven declarations** (one scratch file, elaborated once). Each type agrees
with its README statement. `wedge_curryLeft_pullbackThreeForm_eq_iff` elaborates to
`∀ h φ, pullbackThreeForm h standardThreeForm = φ → ∀ G c, c ^ 2 = G.det → ((∀ u v, (((φ.curryLeft u).wedge (φ.curryLeft v)).wedge φ) (fun i => Pi.single i 1) = 6 * u ⬝ᵥ G *ᵥ v * c) ↔ G = (↑h)ᵀ * ↑h ∧ c = (↑h).det)`.
The file has no section variables, so no binder can be lost. The other ten types are unchanged.

**Dependency check.**

```
depcheck: 128 roadmaps, 611 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
sections: 0 finding(s) against 2ea63d8c7bff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citation resolver.** It lists only SpinGeometry §4.5 and ComplexKahlerGeometry §1.5. Both are
this package's own supplier units (`additions/spin-diffeomorphism.md`,
`additions/deformation-equivalence.md`), not yet on main. No Lean name is unresolved.

**Gate failures listed in the brief.** None were listed.

## Adversarial pass (new and changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `wedge_curryLeft_pullbackThreeForm_eq_iff`, existence | h = 1; 18 pairs (u, v) for six random integer h, with det h = 7900, 1404, 679, 1015, −1509, −2203 (exact sparse exterior algebra, Lee normalisation as in Tau Ceti's `wedge`) | `B_(φ₀)` on basis = 6·Id₇ (all 49 entries); every pair: LHS = `6⟨hu, hv⟩ det h` (e.g. 568800 = 568800, −4635648 = −4635648) | true | added to Lean |
| same, sign of det h | h = −Id (φ = −φ₀) | LHS at (e₁, e₁) = −6; pair (Id, −1); `(−1)² = 1 = det Id` | true | none |
| same, scaling | h = 2 Id (φ = 8φ₀) | pair (4 Id, 2⁷); `6·4·128 = 3072 = 6·8³`; `(2⁷)² = 16384 = 4⁷` | true; matches §1.1's `8φ₀` Check | none |
| same, need for `c² = det G` | (λ Id, λ⁻¹) for φ₀ | identity holds for every λ ≠ 0; `λ⁻² = λ⁷` iff λ⁹ = 1 iff λ = 1 | hypothesis necessary | README Check added |
| same, junk and degenerate pairs | c = 0; (G, c) = (−Id₇, −1) | c = 0 forces det G = 0 and LHS ≡ 0, but LHS(e₁, e₁) = `6‖he₁‖² det h ≠ 0`, so both sides false; det(−Id₇) = −1 ≠ 1 = c², excluded by hc | true | none |
| same, unused hypothesis | G not positive definite or not symmetric | (→) uses only hc: `cG = d hᵀh`, `c⁹ = d⁹`; holds for every square G | PosDef not assumed | none |
| new §1.1 Check | as in the two rows above | `6(uᵀλv)λ⁻¹ = 6uᵀv`; `4⁷ = 2¹⁴` | true | added |
| §1.1 route, renamed scalar | `g′ = g/a` | unit volume of g/a is `a^(−7/2)` vol, so `a = a^(−7/2)`, `a^(9/2) = 1`, a = 1 | true (only the letter changed) | `c` → `a` |

The C01, C02 and N01 edits change citations only, not statements.

## Supplier citations of the changed needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 | DifferentialGeometry §0.3 | yes (bold-label unit of Layer 0) | yes | rough forms, `bundleMpullback`: pullback `f*φ` |
| 5.1 | DifferentialGeometry §0.4 | yes | yes | `SmoothForm` and closure under wedge |
| 5.2 | DifferentialGeometry §0.4 | yes | yes | wedge of smooth forms (`dθ ∧ ω`) |
| 5.2 | DifferentialGeometry §1.1 | yes | yes | `mextDeriv` |
| 8.2 | Completed/IntegralLattices Layer 1 | yes | yes | lattices with forms, evenness, signature, isometries |
| 8.2 | IntegralLattices Layers 0 and 5 | yes (active roadmap) | yes | native carrier, isometry group; discriminant forms and primitive embeddings |
| 9.1 | AlgebraicTopology §6.1 | yes | yes | singular cohomology; UCT sequence (Tau Ceti's `TopCat.singularUniversalCoefficientEquiv`) for torsion-freeness of `H²(X; ℤ)` |
| 9.1, 9.2 | AlgebraicTopology §6.2 | yes | yes | cup products (`TopCat.singularCup`) |

## Ownership

The new theorem is about this roadmap's own §1.1 objects (`standardThreeForm`,
`pullbackThreeForm`). I searched all open roadmap pull requests and main for G₂-forms, the
standard 3-form and the stabiliser of φ₀, and the pinned Tau Ceti for G₂. Nothing matched except
an unrelated line of ModularCurvesPartII and category-theory files where `G₂` is a functor name.
This roadmap is the owner. No declaration of `Suggested.lean` reuses the qualified name of a
declaration in another roadmap.

## For the maintainer

- `Suggested.lean` has a new name, `wedge_curryLeft_pullbackThreeForm_eq_iff`. No name was removed
  or renamed. No other roadmap cites this package's names.
- N02 needs no edit. The overlap report still lists ComplexComparisonPartII §C-1.6 as also added
  by SeveralComplexVariablesDictionary (#8696 and its board package). The second to merge renumbers
  its unit (`additions/normal-complex-space.md` here) and its citations; the worker gives the unit
  the next free id when it applies it, and this roadmap's citations follow.
- `sources.toml`: only MSYZ25's `locator` changed. No source was added and no text was requested.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| G₂-structure | §5.1, with §§1.1–1.2 | same. Its formula `(ι_u φ) ∧ (ι_v φ) ∧ φ = 6 g_φ(u, v) vol_φ` is now also a statement of `Suggested.lean` (`wedge_curryLeft_pullbackThreeForm_eq_iff`, pointwise on ℝ⁷); §5.1's DifferentialGeometry citation is now §§0.3 and 0.4 |
| Torsion-free G₂-structure | §5.2 | same; its DifferentialGeometry citation is now §§0.4 and 1.1 |
| Polarising lattice | §8.2 | same; the filed `Completed/IntegralLattices` is carried as Completed/IntegralLattices Layer 1, next to IntegralLattices Layers 0 and 5 |
| Beauville–Bogomolov–Fujiki form | §9.2 | same; the filed "AlgebraicTopology (singular cohomology)" is cited at AlgebraicTopology §§6.1 and 6.2 |
| Hyper-Kähler manifold of K3^[n]-type | §9.3 | corrected: F03 (second design review), carried as corrected; only the MSYZ25 locator changed (C01) |

## Beyond the filed text

- `Suggested.lean`: `wedge_curryLeft_pullbackThreeForm_eq_iff`, the coordinate form on ℝ⁷ of the
  filed metric formula, stated with uniqueness.
- README §1.1: the coordinate sentence naming it, and one Check on the unit-volume normalisation.

## Doubts about the filed text

None.
