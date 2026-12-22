# FIX-PKG-DivisorClassesOnSurfacesOverFiniteFields~2

Repair of the package after the review `REV-PKG-DivisorClassesOnSurfacesOverFiniteFields` (one finding
F01, five small corrections C01–C05, two format notes N01–N02). The content checkout is at main
`b7b2d6eb1`; the pins are those of its `lake-manifest.json`.

## F01 (P2) — applied

Old → new. §5.3 route: "the adelic description of `H⁰` and `H¹` of `Lie 𝒜` on `B` (SchemeAndStackFoundations
§§2.6 and 3.3)" → (b) now states, for every locally free `E` of finite rank on `B`, that `H⁰(B, E)` and
`H¹(B, E)` are finite and are the kernel and cokernel of `E(K) → E(𝔸_K)/E(𝒪_𝔸)`, so the measure ratio is
`q^(−χ(B, E))` (GS20, Proposition 3.2 and proof). The route derives it from SchemeAndStackFoundations §§2.6–2.7.

Verification. The finding is right. On main, SchemeAndStackFoundations has no occurrence of "adele",
"adelic" or "repartition". Its §2.6 is quasi-coherent cohomology: vanishing on affines, Serre vanishing,
finiteness for proper schemes. Its §3.3 is degrees of vector bundles, Riemann–Roch and Serre duality on
curves. Neither states the description. GS20 proves it in Proposition 3.2 (GS20 lines 256–310 of the
extraction): the excision and localization sequences at the closed points, the vanishing of higher
cohomology of the local rings and of `K`, and approximation. Riemann–Roch enters only Proposition 3.1,
which §5.3 does not use.

Ownership. The statement is not stated elsewhere:
- Tau Ceti has only the case of a divisor sheaf `O(D)`, `SchemeWeilDivisor.repartitionToCohomologyOne` with
  `ker_repartitionToCohomologyOne` (AlgebraicGeometry/WeilDivisor/Scheme/PrincipalParts/RepartitionCohomology.lean).
  §5.3 needs the locally free sheaf `Lie 𝒜` of rank `g`.
- AlgebraicCurves Layer 4 and FunctionFieldArithmetic §2.1 treat repartitions and divisor lattices only.
- SchemeAndStackFoundations §2.8 (Cousin complexes) takes chosen closed filtrations and so excludes the set
  of all closed points.
- `roadmaps grep` over main and the open heads for "adelic description" and "kernel and cokernel … 𝔸" finds
  no owner. Its hits are Weil uniformization of `Bun_G` and descriptions of algebraic groups.

So the step is stated in §5.3 (b), where the review asks for it, with GS20's locator, in the general form
the proof gives.

The route of the step, all in SchemeAndStackFoundations:
- For a nonempty affine open `U′ ⊆ B`, the localization sequence of §2.7 for the finite set `Z = B ∖ U′`
  reads `0 → H⁰(B, E) → E(U′) → ⊕_(v∈Z) H¹_v(B, E) → H¹(B, E) → 0`:
  - `H⁰_Z = 0`, since `E` is torsion-free on the integral `B`;
  - `H¹(U′, E) = 0` by §2.6;
  - `H¹_Z` is the sum of the `H¹_v`, since sections supported on a disjoint union of closed sets split.
- Excision, `localCohomology_module_comparison` and flat excision (§2.7) give
  `H¹_v = H¹_m(E_v) = E(K)/E(O_(B,v))`. This is the DVR Check of §2.7, for a free module.
- The nonempty affine opens are cofinal among the dense opens, and the colimit over them is exact.
- Approximation gives `E(K)/E(O_(B,v)) ≅ E(K_v)/E(Ô_v)`. Finiteness is §2.6.

The review suggested "§§2.6 and 2.7". I used that, and spelled out the colimit and the flat excision,
which the GS20 sketch passes over.

Pattern repaired (every occurrence of the citation of SchemeAndStackFoundations §3.3, which had no other
use):
- the `*Needs:*` line of §5.3 (§§2.6 and 3.3 → §§2.6 and 2.7);
- the Layer 5 Dependencies (same change);
- the Scope list ("Riemann–Roch on curves" → "cohomology with supports"; §3.3 → §2.7);
- the contract "From TauCetiRoadmap.SchemeAndStackFoundations" (the §3.3 entry is replaced by §2.7: the
  localization sequence, excision and flat excision, used in §5.3).

§4.5, which defines `χ(B, Lie 𝒜)`, already cites §2.6 and is unchanged. One Check was added to §5.3:
- On `ℙ¹`, `E = O` gives kernel `𝔽_q`, cokernel `0` and measure `q^(−1)` for `𝔸_K/K`.
- `E = O(−2·∞)` gives kernel `0` and cokernel `𝔽_q` on a lattice of measure `q^(−2)`. The quotient `𝔸_K/K`
  is the same group, and its measure is again `q · q^(−2) = q^(−1)`.
- The sign `q^χ` gives `q` and `q^(−3)`, and is excluded.

## C01 (small correction) — applied

Nothing to change in the package, as the review says. The id `SchemeAndStackFoundations §2.26` is also added
by the open pull requests of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and
RankGapsOnThickCrossesPartII, and by their board packages. Main still ends Layer 2 at §2.25, so §2.26 is the
id the unit takes today. The second to merge renumbers its addition and its citations, and the port does
that for this roadmap's citations. The title already stands beside the id in §10.2 and the Layer 10
Dependencies.

## C02 (small correction) — not actionable in this package: the id form can only be read once the units are in their suppliers, which happens at the port, and the package's section check refuses it until then

The review asks for the id form "once the two units are in their suppliers". In the package they are not.
The worker's section check (`sections.check_overlay`) clones content main and writes only this README. It
applies no supplier addition, and the review also notes that main's Layer E ends at §E.7 and Layer 2 at
§2.25. I applied the change to a scratch copy of the README and ran
`gate --sections` on it:

```
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFields/README.md:976: JacobianChallenge §E.8: not in the README
UNRESOLVED: TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFields/README.md:1569: SchemeAndStackFoundations §2.26: not in the README
sections: 2 finding(s) against b7b2d6eb1bd0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

UNRESOLVED blocks the submission. The two Needs lines therefore keep the title form:
- "JacobianChallenge Layer E (its section on abelian varieties in Jacobians)";
- "SchemeAndStackFoundations Layer 2 (its section on universe invariance of sheaf cohomology)".

Each names the layer that will hold the unit, so no prerequisite is hidden. The ids stand everywhere else:
the routes, the Dependencies, Scope and the contracts. Once the port has applied the two units, the two lines
can read `JacobianChallenge §§E.3 and E.8` and `SchemeAndStackFoundations §§2.1 and 2.26` (maintainer notes).

## C03 (small correction) — applied

Old → new. §5.1 Needs "SchemeAndStackFoundations §§2.1 and 2.22" → "§§2.1, 2.2, 2.22 and 4.13", and the same
change in the Layer 5 Dependencies. The route now carries the locators at the claims:
- "hence smooth (SchemeAndStackFoundations §4.13)", for regular of finite type over the perfect field `𝔽_q`
  (`regularLocus_eq_smoothLocus`);
- "the Leray spectral sequence of `π` for `𝔾_m` (SchemeAndStackFoundations §2.2)", for
  `leray_spectral_sequence`.

§2.2 joins the contract list. §4.13 was already there, with exactly this use.

## C04 (small correction) — applied

Old → new. §10.4, comparison: "a base is good iff it is a base in the sense of the Conventions" → "every base
is good, a smooth connected scheme of dimension one over a field being integral and noetherian with every
closed point of coheight one, the residue fields of its closed points being finite over the finite field `k`;
the bases are the curves `B` of the Conventions, with `K` their function field".

The old sentence was true of every base on both sides, so it said nothing. No other place has the
construction. §§10.5, 10.7 and 10.8 use "every base is good" as the conclusion of the statement file.

## C05 (small correction) — applied

Nothing to change in the package. A package carries only the units (`additions/<slug>.md`), so the
following are added at the port in the suppliers' own lists:
- the References entry for the manuscript in JacobianChallenge;
- the Dependencies sentence of JacobianChallenge Layer E (SchemeAndStackFoundations §§2.6, 2.20 and 4.13);
- the sentence that SchemeAndStackFoundations §2.26 uses §§2.1, 2.2 and 2.5.

The unit cites the manuscript only with a locator this README gives (§5.2: Proposition 13.2, proof, p. 62),
as the review confirms. Recorded under the maintainer notes.

## N01 (format note) — applied

`Suggested.lean` docstring: "(`TauCeti.CategoryTheory` descent)" → "(`CategoryTheory.Pseudofunctor.IsGerbe`)".
Checked at the pin: `class IsGerbe` in namespace `CategoryTheory.Pseudofunctor`,
TauCeti/CategoryTheory/Sites/Descent/IsGerbe.lean:61. The README has no such namespace-only name. Its other
backticked Tau Ceti names are declarations, as the review found.

## N02 (format note) — applied

"From Tau Ceti" now gives the files, each checked at the pin:
- `TauCeti.CoordTensor` (structure, :99) and `TauCeti.CoordTensor.restrictLE` (def, :251):
  LinearAlgebra/CoordTensor/Basic.lean;
- `TauCeti.asymptoticSpectrum` (def, :32): Algebra/Order/AsymptoticSpectrum/Spectrum.lean;
- `TauCeti.subsingleton_brauerGroup_of_finite` (theorem, :242, namespace `TauCeti`):
  Algebra/BrauerGroup/Trivial.lean.

## Questions of the review

The review asked two questions; they are not findings, and nothing was changed for them.
- §10.6, (R) ⇒ (R₀). StableReduction §4.1 gives the blow-up as projective in the sense of its §2.5 (relative
  `Proj`, with `𝒪(1)` relatively ample). §10.1 asks for a closed immersion into `X × Proj ℤ[x_i]`. For `X`
  projective over `k`, the passage is the standard one:
  - `𝒪(1)` twisted by the pullback of a high power of an ample bundle on `X` is ample on the proper
    `k`-scheme `Y`, so `Y` embeds in some `ℙ^N_k`;
  - with `f`, this gives a closed immersion into `X ×_k ℙ^N_k = X × Proj ℤ[x_i]`.
  I found no supplier section stating the twist step (searched SchemeAndStackFoundations and
  StableReduction). The route is marked as an outline, so it is left as is.
- §2.1 (b) and WeilConjectures §7.12. §7.12 states the injection of `Num(X_k̄) ⊗ ℚ_ℓ` into `H²(X_k̄, ℚ_ℓ(1))`
  for surfaces only. §2.1 is stated for smooth projective `Y` of every dimension, so it proves the injection
  in that generality. Citing §7.12 would cover only part of it. The omission is deliberate.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 | SchemeAndStackFoundations §2.2 | yes, main | yes | `leray_spectral_sequence` for a morphism of sites and an abelian sheaf |
| 5.1 | SchemeAndStackFoundations §4.13 | yes, main | yes | `regularLocus_eq_smoothLocus`, locally of finite type over a perfect field |
| 5.1 | SchemeAndStackFoundations §§2.1, 2.22 | yes, main | yes | unchanged |
| 5.3 | SchemeAndStackFoundations §2.6 | yes, main | yes | vanishing of higher quasi-coherent cohomology on affines; finiteness for proper schemes over a Noetherian ring |
| 5.3 | SchemeAndStackFoundations §2.7 | yes, main | yes | `supports_localization_triangle` with excision, `localCohomology_module_comparison`, flat excision; Check `H¹_m(R) = K/R` for a DVR |

## Checks

- **Elaboration.** `lake env lean packages/DivisorClassesOnSurfacesOverFiniteFields/Suggested.lean`, run from
  the content checkout, exited 0 with no message in 4 s. The file declares nothing, so there is no
  `#check @` comparison to make. Only a docstring line changed.
- **Dependency check:** `depcheck: 80 roadmaps, 312 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- **Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against b7b2d6eb1bd0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml): every check is 0 except
  `git=1`. That failure comes from the scratch copy not being a git repository.
- **Other worker checks, run locally:**
  - citation-sign check (`depgraph.sign_problems`), on the changed lines and on the whole README: none;
  - `additions.package_problems` against main's SchemeAndStackFoundations and JacobianChallenge: none.
  - The units, `additions.json`, `sources.toml`, `metadata.toml` and `design/plan.json` are unchanged.
- **Gate failures listed in the brief:** none were listed.

## Adversarial pass on the changed text

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.3 (b), adelic description | `E = 0` | `H⁰ = H¹ = 0`, `χ = 0`; `E(𝔸_K)/E(K) = 0 = E(𝒪_𝔸)`, ratio `1 = q⁰` | holds | none |
| same | `E = O` on `ℙ¹`, `μ(𝒪_𝔸) = 1` | kernel `K ∩ 𝒪_𝔸 = 𝔽_q`, cokernel `0`, `χ = 1`; `μ(𝔸_K/K) = 1 · 1/q = q^(−1)` | holds | Check added |
| same | `E = O(−2·∞)` on `ℙ¹` | `L(−2∞) = 0`; `h¹ = 1`; `[𝒪_𝔸 : E(𝒪_𝔸)] = q²`; `μ(𝔸_K/K) = q · q^(−2)/1 = q^(−1)`, equal to the row above | holds; `q^χ` gives `q` and `q^(−3)`, refuted | Check added |
| same | `E = O` on a curve of genus `g` | kernel `𝔽_q`, `h¹ = g`, `χ = 1 − g`; `μ(𝔸_K/K) = q^(g−1)`, the classical covolume | holds | none |
| same, hypothesis "locally free" | `E = κ(v)`, a skyscraper | `H⁰ = κ(v) ≠ 0`, but `E(K) = 0`, so the kernel is `0` | the statement fails; the hypothesis is needed and is present | none |
| route: complement finite, cofinality | `U′ = ℙ¹ ∖ {∞}`, `Z = {∞}` | the sequence `0 → 𝔽_q → 𝔽_q[t] → K/O_∞ → 0 → 0`: `𝔽_q[t] ∩ O_∞ = 𝔽_q`, and every principal part at `∞` is a polynomial | holds | none |
| route: `H¹_v = E(K)/E(O_(B,v))` | DVR `O_v`, rank `r` | `H¹_m(O_v^r) = (K/O_v)^r` (SchemeAndStackFoundations §2.7, Check) | holds | none |
| route: approximation | `K = 𝔽_q(t)`, `v = (t)` | `K/𝔽_q[t]_(t) → 𝔽_q((t))/𝔽_q[[t]]`; both are the principal parts `Σ_(n≥1) a_n t^(−n)`; injective, since `K ∩ 𝔽_q[[t]] = 𝔽_q[t]_(t)` | bijective | none |
| 5.3 (b) with the old Check | `A = E₀ ⊗ 𝔽_q(t)`, `U = ℙ¹` | `Lie 𝒜 = O`, measure `q^(−1)`, `vol = q = 1 · q · 1` | agrees with the added Check and §4.5 | none |
| 5.1 (a), smoothness | `Y` over `𝔽_q`; imperfect `𝔽_p(t)[x]/(x^p − t)` | regular and smooth over the perfect `𝔽_q`; the second is regular but not smooth over `𝔽_p(t)` | perfectness is used; `𝔽_q` is perfect | locator added |
| 5.1 (b), Leray | `π : Y → B`, `𝔾_m` | `E₂^(p,q) = H^p(B, R^qπ_*𝔾_m) ⇒ H^(p+q)(Y, 𝔾_m)`: a morphism of sites and an abelian sheaf, as §2.2 states | covered | locator added |
| 10.4 comparison | `X = ℙ¹_(𝔽_q)` | integral, noetherian; closed points of coheight `1` with residue fields `𝔽_(q^d)` | good | none |
| same, the old "iff" | every base | both sides are true for every base | tested nothing | C04 |
| same | `ℙ¹_(𝔽_(q²))` over `𝔽_q` | integral, but geometrically two components | not a base; the new text claims nothing for it | none |

## Maintainer notes

- **C02.** The two Needs lines of §§5.2 and 10.2 keep the title form only because the package section check
  never applies the package's own supplier additions. Once the units are in JacobianChallenge and
  SchemeAndStackFoundations, those lines should read `JacobianChallenge §§E.3 and E.8` and
  `SchemeAndStackFoundations §§2.1 and 2.26`, as the review asks.
- **C05.** The port adds the following lines to the suppliers' lists:
  - JacobianChallenge's References entry for OpenAI, *The Tate conjecture for divisors in positive
    characteristic* (2026);
  - JacobianChallenge Layer E Dependencies: §E.8 uses SchemeAndStackFoundations §§2.6, 2.20 and 4.13;
  - SchemeAndStackFoundations Layer 2 Dependencies: §2.26 uses §§2.1, 2.2 and 2.5.
- **C01.** Three open pull requests (#7673, #7685, #7710) and three board packages add
  SchemeAndStackFoundations §2.26 too. The second to merge renumbers its addition and its citations.
- **Changed citations.** This roadmap no longer cites SchemeAndStackFoundations §3.3. It now cites §§2.2 and
  2.7 of that roadmap, both on main. No name other roadmaps cite changed, and no Lean name changed.
- **Ownership against open pull requests** was checked by `roadmaps grep` over main and the 451 open heads
  for the adelic description. No owner was found (F01).

## Beyond the filed text

- §5.3 (b): the adelic description of `H⁰` and `H¹` for every locally free sheaf of finite rank on `B`, with
  the measure ratio `q^(−χ)`, its route from SchemeAndStackFoundations §§2.6–2.7, and one Check.
- §5.1: the locators SchemeAndStackFoundations §§2.2 and 4.13.
- §10.4: the comparison sentence restated (C04).

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §3 (bases, places, good bases) | §10.4 | same: the filed definitions are unchanged. The comparison with Layer 4, beyond the filed text, now says "every base is good" and "the bases are the curves of the Conventions" (C04). |
| §14 (the manuscript's statements; its route to (B)) | Layers 2, 3 and 5, here §§5.1 and 5.3 | same: no statement of §§5.1 or 5.3 changed. One step of the route of §5.3 (b), the adelic description, is now stated with GS20's locator, and §5.1 gained two supplier locators. |
