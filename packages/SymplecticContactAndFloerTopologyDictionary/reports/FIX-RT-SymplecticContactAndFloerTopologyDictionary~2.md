# Repair report: FIX-RT-SymplecticContactAndFloerTopologyDictionary~2

Red-team round 2: reviews `~2a` and `~2b`. Each review raised one finding (P2). They do not
overlap, and each is settled in its own section below. The small corrections and notes come after
them, all applied and none disputed. Then follow the checks, the citation table, the adversarial
pass and the filed-text rows.

## RT-SymplecticContactAndFloerTopologyDictionary~2a/F01 (P2) — applied

Convention 4 changes from "`∫ ωⁿ/n!`; on `ℂⁿ` Lebesgue measure" to the total mass of the Liouville
measure `|ωⁿ/n!|`. That is Tau Ceti's `TauCeti.SmoothTwoForm.liouvilleMeasure`, owned by
SmoothBundlesConnections §B2.4 on DifferentialGeometry §5.5a. The convention now names the
embedding, scaling, restriction and Lebesgue facts. §§3.1–3.2 Needs, two Checks, Scope, contracts
and the Layer 3 Dependencies follow.

Evidence:

- **Why the old reading is wrong.** The top-form integral is zero unless the form is compactly
  supported (DifferentialGeometry §5.2, and the pinned `TauCeti.integralTopForm`). The density
  integral has the same convention (`TauCeti.integralDensity`,
  `TauCeti/Geometry/Manifold/Density/Integral.lean`, line 298: "zero unless the density is
  integrable", which asks compact support).
- **What the measure has, at the pin.** `liouvilleMeasure` needs no compactness
  (`TauCeti/Geometry/Symplectic/Manifold/LiouvilleMeasure.lean`, line 130). The other four facts
  are on lines 173, 233, 271 and 332.
- **Owner on main.** SmoothBundlesConnections §B2.4 says "construct the Liouville measure of a
  symplectic form", with DifferentialGeometry 5.5a on its Needs line.
- **Witness.** Take `E(1, 1)` as a manifold. Its Liouville mass is `1/2`, while its top-form
  integral is `0`. So the volume constraint reads `c(x) ≥ √x`, as the Checks of §3.1 say.

**Same pattern, also repaired.** The Viterbo Check of §2.2 now rests on Convention 4.

**Filed citation carried.** The filed "DifferentialGeometry (symplectic volume)" is now carried as
DifferentialGeometry §5.5a.

## RT-SymplecticContactAndFloerTopologyDictionary~2b/F01 (P2) — applied

§1.2 gains a comparison paragraph. CotangentLagrangian §2.3 calls a "symplectic embedding" a
smooth embedding with symplectic tangent images. Ours are embeddings in that sense, but the
converse fails, and in equal dimension that notion ignores the forms. §1.2 also gains a Check:
`z ↦ z/R : B²(R) → B²(1)` would make the width infinite. The CotangentLagrangian contract and Scope
now name §2.3 as a comparison.

Evidence: CotangentLagrangian §2.3, item 1 on main, defines "symplectic, isotropic and coisotropic
embeddings as smooth embeddings (`Manifold.IsSmoothEmbedding`) with symplectic, isotropic,
respectively coisotropic tangent images". At the pin, `HasSymplecticTangentImages`
(`TauCeti/Geometry/Symplectic/Lagrangian/SymplecticTangent.lean`, line 100) asks only that each
`range (mfderiv f x)` be a symplectic subspace.

Two consequences:

- **It is not a supplier of §1.2.** In equal dimension that range is the whole tangent space, so
  every open smooth embedding qualifies. The map `z ↦ z/R` pulls `ω₀` back to `ω₀/R²` and still
  qualifies.
- **It stays off the Needs line.** Nothing of §2.3 is used: `φ*ω′ = ω` already implies its
  tangent-image condition. So the citation is a comparison, as review `~2b` proposes. This follows
  the precedent of CombinatorialHeegaardFloer §3.11 in §5.2.

The reviewer's sentence called the notion "not defined there". §2.3 does define it, under the same
name, so the text says so and adds the separating Check.

## Small corrections and notes (all applied)

- **`~2a/C01`.** The module docstring of `Suggested.lean` now gives the right reason why the
  §8.4 headline is not statable:
  - the determinant-line connection exists in every rank, in principal-bundle form
    (`TauCeti.AssociatedBundle.covariantDerivative` on `CliffordAlgebra.spinCGroup.detLineBundle`);
  - the half-spinor bundles are the rank-two bundles of a rank-four structure;
  - the missing carrier is the three-dimensional spinor bundle with its Clifford multiplication.

  §8.2 now names these declarations and the change lemma
  `CliffordAlgebra.spinCGroup.covariantDerivative_add_mpullback_proj_realDetLiftForm_apply`. It
  holds in every rank: `SpinC/Connection.lean`, line 285, under `variable {n : ℕ}`. The second
  Check of §8.2 relates `2b` to `i a` with `b = i a/2`. The Tau Ceti contract and the Scope
  paragraph are updated to match.
- **`~2a/C02`.** §10.3 now writes `V^0_λ ≅ ℝ^a ⊕ ℂ^b` and
  `SWF(Y, s) = (I^µ_λ, a, b + n(Y, s, g))`. Here `(I^µ_λ, a, b)` is the formal desuspension of
  §10.2, and Man03's `Σ^{−nℂ}Σ^{−V}I` is kept as notation. This is recomputed on the `S³` Check:
  `((ℝ^a ⊕ ℂ^b)⁺, a, b) ≅ (S⁰, 0, 0)` by the first Check of §10.2, and `n = 0`.
- **`~2a/N01`.** §3.3 now says: "piecewise linear here means piecewise linear on every compact
  subinterval that avoids `a_acc`".
- **`~2b/C01`.** In §3.2 the citation now follows the definition of full filling, as "MSi25
  Theorem A (i)". MSi25 Theorem A (i) says "full filling, i.e the domain and target have
  arbitrarily close volume" (MSi25 line 304). The full-packing sentence now has no citation.
  The old "§1.2" was dropped because MSi25 §1.2 does not mention filling: `grep -i fill` finds
  nothing between MSi25 lines 118 and 253.
- **`~2b/N01`.** The contract headings now read `From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction`,
  `…ContactGeometry` and `…CotangentLagrangian`. These three roadmaps are the ones that stand
  under `SymplecticGeometry/` on main.
- **`~2b/N02`.** §1.2 now says that the last Check of §1.4 "stands there because it is built from
  the cylindrical capacity". No Needs line changed.
- **`~2b/N03`.** This note concerns the filed-text rows of the port, not this package's files. It
  is recorded under "For the maintainer".
- **`~2b`, question for the author (§2.5).** The third Check of §2.5 now says that the two
  identities reduce conformality to the independence of the pseudo-index from the radius. It says
  the Check does not prove that independence, and that conformality is cited (EH90). EH90 is
  uncertified, so the text claims no more than is known.

## Checks

**Elaboration.** Run from the content checkout:
`lake env lean packages/SymplecticContactAndFloerTopologyDictionary/Suggested.lean`. Output:

    Suggested.lean:107:8: warning: declaration uses `sorry`
    Suggested.lean:115:8: warning: declaration uses `sorry`

**Binder check.** `#check @name` was run for all six declarations in one scratch copy of the file.
The elaborated types are:

- `closedEllipsoid : {ι} → [Fintype ι] → (ι → ℝ) → Set (EuclideanSpace ℂ ι)`
- `IsGeneralizedClosedCharacteristic`, `closedCharacteristicAction` and `ehzCapacity` keep
  `[Fintype ι]`.
- The two theorems carry `(∀ j, 0 < a j)`, and `ehzCapacity_closedEllipsoid` also carries
  `[Nonempty ι]`.

These agree with README §§1.1, 2.1 and 2.2. Only the docstring of the file changed.

**New pinned names.** `roadmaps resolve` reports that it did not check Lean names outside
TauCetiRoadmap on this host. Each new name was therefore checked by its namespace block in the
pinned source:

- `TauCeti.SmoothTwoForm.liouvilleMeasure`, `…liouvilleMeasure_smul` and
  `…map_liouvilleMeasure_mpullback_subtypeVal`, `MeasurableEmbedding.map_liouvilleMeasure` and
  `TauCeti.SymplecticForm.liouvilleMeasure_constSmooth_stdSymplecticForm`, all in
  `LiouvilleMeasure.lean`;
- `TauCeti.SmoothTwoForm.IsNondegenerate.HasSymplecticTangentImages`;
- `TauCeti.AssociatedBundle.covariantDerivative`;
- `CliffordAlgebra.spinCGroup.detLineBundle` and
  `CliffordAlgebra.spinCGroup.covariantDerivative_add_mpullback_proj_realDetLiftForm_apply`.

Two of these modules have no object files on this worker. Building them is outside the commands
this job may run, so no `#check` was run on them.

**Dependency check.**

    depcheck: 87 roadmaps, 358 edges, 0 problem(s)

The output has no UPWARD, CYCLE or `moved:` line. The new supplier DifferentialGeometry is on main.

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
    sections: 0 finding(s) against 8ea83c6325cc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Citations.** `roadmaps resolve` lists no cross-roadmap citation and no Lean name as found
nowhere.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Convention 4, 3.1, 3.2 | SmoothBundlesConnections §B2.4 | yes (main) | yes | the measure of a smooth positive density, locally finite and positive on opens; constructs the Liouville measure of a symplectic form, agreeing with its oriented top-form integral |
| Convention 4, 3.1 | DifferentialGeometry §5.5a | yes (main) | yes | densities and their integral; `|ωⁿ/n!|` is one |
| Convention 4 | DifferentialGeometry §5.2 | yes (main) | yes | comparison: the top-form integral is zero unless the form is compactly supported |
| 1.2 | CotangentLagrangian §2.3 | yes (main) | comparison only | item 1 defines symplectic embeddings as smooth embeddings with symplectic tangent images; it is not on a Needs line |
| 8.2 | (Tau Ceti only) | yes (pin) | yes | determinant-line connection in every rank |
| 10.3 | §10.2 (own) | yes | yes | `(X, q)` is the formal desuspension of `X` by `Σ q_i V_i` |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Convention 4: volume = Liouville mass | `E(1, 1) ⊂ ℂ²` as a manifold; closed `S² × S²` with `ω ⊕ ω`, areas 1 | Lebesgue mass `1·1/2 = 1/2`; top-form integral `0` (not compactly supported); compact case: mass = integral `1 · 1 = 1` (B2.4 agreement) | the old reading fails on open domains; the new one is right on both | F01 |
| Convention 4: scaling | `s = 2`, `n = 2` | `liouvilleMeasure_smul`: `|2|² = 4`; `vol(E(1,1), 2ω₀) = 2` | agree | none |
| Convention 4: embeddings | `z ↦ z/2 : E(4, 4) → E(1, 1)`, a map pulling `ω₀` back to `ω₀/4`, not symplectic | its image mass `1/2`, source mass `8`, `8 ≠ 1/2`: the law needs `φ*ω′ = ω`; the inclusion `E(1, 1) ⊂ E(2, 2)`: `1/2 ≤ 2` | the hypothesis is needed and holds for symplectic embeddings | none |
| 3.1 Check 1 | `X = E(1, 1)`, `x = 4`, `λ = 4` (from `E(1, 4) ⊂ E(4, 4)`) | `x/2 = 2 ≤ λ² · ½ = 8`; constraint `λ ≥ √4 = 2` | agree | Check names its facts |
| 3.2 Check 3 | `t = 2`, `D = E(1, x)`, `M = E(1, 1)` | `(D, sω) ↪ (M, 2ω)` iff `(D, (s/2)ω) ↪ (M, ω)`; `sup` and `vol M` both multiply by `4` | the equivalence holds | Check names its facts |
| 3.2 citation | MSi25 Theorem A (i); MSi25 §1.2 | "full filling, i.e the domain and target have arbitrarily close volume" (MSi25 line 304); no "fill" in §1.2 (lines 118–253); no "packing" in MSi25 | citation moved; packing left uncited | C01 |
| 1.2 comparison | `ι : B²(1) ⊂ ℂ` and `z ↦ z/R`, `R = 2`; `ℝ ⊂ ℂ` | `ι*ω₀ = ω₀`, tangent image `ℂ`, `ω₀`-orthogonal `0`; `(z/2)*ω₀ = ω₀/4`, tangent image `ℂ`: has symplectic tangent images, not form-preserving; `ℝ`: Lagrangian, `ω₀|ℝ = 0` | ours ⊂ §2.3's; strict | Check added |
| 1.2 new Check | `R = 2, 10` | `B²(R) ↪ B²(1)` by `z/R`; `πR² = 4π, 100π` | the supremum is unbounded under §2.3's notion; it is `π` under ours (area) | none |
| 3.3 piecewise clause | model on `[1, 2)`; integer-corner function | `[1, 1.9]` holds the corners `2 − 2^{−k}` for `k ≤ 3`, finitely many; the integer-corner function has finitely many corners on each bounded interval, so none accumulate | the clause matches the model; the second Check is unchanged | N01 |
| 10.3 object | `S³`; the `V = ℝ`, `l = −1` model | `((ℝ^a ⊕ ℂ^b)⁺, a, b) ≅ (S⁰, 0, 0)`, `n = 0`; `(S¹, 1, 0) ≅ (S⁰, 0, 0)`; the forms carry the trivial circle action, the spinors weight one | agree with the Checks of §§10.2–10.3 | C02 |
| 8.2 Check 2 with the library | `b = i a/2` | `2b = i a`, the library's change on `L`; its spinor change `i a/2 = b` (rank four) | agree | names added |
| `Suggested.lean` docstring | `detLineBundle n hQ P` for `n = 3` | the variables of `covariantDerivative_add_mpullback_proj_realDetLiftForm_apply` take arbitrary `n`; `halfSpinorBundle` takes `SpinCStructure F E 4` | the corrected reason is accurate; the headline is still not statable | C01 |
| 2.5 Check 3 | `s = 2` | `A_{H_2}(2x) = 4A_H(x)`; the sphere of radius `1/2` replaces `S⁺` | the reduction is stated, the independence is not claimed | question answered |

## Filed text

| filed section | README | status |
|---|---|---|
| Gromov width (its Needs: "SymplecticGeometry/CotangentLagrangian §2.3 (symplectic embeddings)") | §1.2 comparison paragraph and Check; CotangentLagrangian contract | cited: CotangentLagrangian §2.3, as a comparison (`~2b/F01`). Its "symplectic embeddings" are smooth embeddings with symplectic tangent images, which in equal dimension constrain nothing, so nothing of §2.3 is used and it stands outside the Needs line |
| Builds on: "SymplecticGeometry/CotangentLagrangian (§2.3 symplectic embeddings)" | as above | cited: CotangentLagrangian §2.3 (`~2b/F01`) |
| Ellipsoid embedding function ("vol X = ∫ω²/2"; Needs "Mathlib volume") | §3.1 | reworded: `vol X = ∫_X |ω²/2|`, the Liouville mass of Convention 4 (`~2a/F01`); Mathlib `MeasureTheory.volume` stays on the Needs line for `ℂⁿ` |
| Full filling | §3.2 | reworded, as before; the MSi25 locator now sits at the definition (`~2b/C01`) |
| Infinite staircase (Needs: "DifferentialGeometry (symplectic volume)") | §3.3; the volume in Convention 4 and §§3.1–3.2 | cited: DifferentialGeometry §5.5a (the density `|ωⁿ/n!|`), with its measure SmoothBundlesConnections §B2.4 = Tau Ceti `TauCeti.SmoothTwoForm.liouvilleMeasure`, on the Needs line of §3.1, which §3.3 needs (`~2a/F01`). The definition is reworded by one clause on "piecewise linear" (`~2a/N01`) |
| Seiberg–Witten Floer homotopy type | §10.3 | reworded: the filed `Σ^{−n(Y,s,g)ℂ} Σ^{−V^0_λ} I^μ_λ` is kept as Man03's notation, and the object is written out as `(I^µ_λ, a, b + n(Y, s, g))` of §10.2 (`~2a/C02`) |

## Beyond the filed text

- Convention 4 names the Liouville-measure declarations at the pin, with the witness `E(1, 1)`.
- §1.2 has the comparison with CotangentLagrangian §2.3 and the Check `z ↦ z/R`.
- §8.2 names the determinant-line connection declarations.
- §10.3 writes the object out with `a` and `b`.
- There are new contract entries: DifferentialGeometry §§5.2 and 5.5a, SmoothBundlesConnections
  §B2.4, and the Liouville-measure and determinant-line declarations under "From Tau Ceti".

No source was fetched and `needs-references.toml` was not written. `sources.toml` is unchanged:
the MSi25 entry already lists Theorem A and "§3.2 (full filling)".

## Doubts about the filed text

None new.

## For the maintainer

- No name that another roadmap or board package cites changed. The contract headings of
  HamiltonianReduction, ContactGeometry and CotangentLagrangian now carry their
  `SymplecticGeometry.` prefix; the Needs lines cite them as before.
- DifferentialGeometry is a new supplier. It is on main, and the dependency check is clean.
- `Suggested.lean` changed only in its module docstring; `additions.json` is unchanged.
- `~2b/N03` concerns the port. Four rows of the package's filed-text table ("Liouville manifold",
  the first Check of "Monopole Floer chain complex", the pseudo-index, the merodromy form) record
  corrections that the design made on its own doubt. Review `~2b` checked each of them on the
  mathematics ("Verified sound"). So the port's rows can cite that review as the finding that
  found the filed wording false or imprecise.
