# Review of SmoothBundlesConnections (pull request #6771 at c2b4caa)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 13 lines changed since `7bfbea6`. The three remarks of the previous review are repaired, and the reworded sentences of B5.0 are true as computed. One finding blocks: the pull request's new fingerprint-change record classifies its change to B5.0 as editorial, although B5.0 at this head states a result (transport in smooth families of connections) that B5.0 on `main` does not state, and B5.0 is recorded as done. One format note, not blocking; nothing is left for a human to decide.

## R01 (P2) — The record classifies the change to B5.0 as editorial, but B5.0 now states a result it did not state on `main`

`goals/fingerprint-changes/SmoothBundlesConnections-6771-editorial.toml` gives `kind = "editorial"` for `SmoothBundlesConnections.B5.0`. The roadmap's status file records "B5.0 is done", so an editorial change carries that completion over to the unit as it reads at this head, and CanonicalTensorDeformationsOfLocalSystems §4.1 (same pull request) then cites as supplied a statement nobody has proved.

On `main`, B5.0 has three result bullets: existence and uniqueness of lifts, the algebra of transports, and smooth dependence for smooth finite-dimensional *path* families under one connection. This head adds a fourth (lines 1332–1342): for a smooth finite-dimensional family of principal connections on a fixed bundle, transport along a fixed piecewise smooth path is smooth in the initial point and the connection parameter, with the tasks "prove the parameter-augmented-field adapter, gauge/frame covariance and uniqueness-based patching", uniform continuity on compact parameter sets, and the same for associated vector-bundle transport. That is a new conclusion with new proof obligations. It does follow from the path-family bullet (view the family as one connection on the pullback of the bundle to `M × S`, with no component along `S`, and transport along the path family `t ↦ (γ(t), a)`), but that reduction is itself a construction and a theorem that the completion of `main`'s B5.0 does not contain; the pinned Tau Ceti has no transport statement with a connection parameter.

The smallest change: record the kind of `SmoothBundlesConnections.B5.0` as `strengthened` (`tauceti-roadmap fingerprints --pr 6771 --kinds FILE`). The description's "The B5.0 connection-parameter specialization is included" would then read "B5.0 gains the statement for smooth families of connections".

## N01 — Untouched text: three supplier lists after a bare roadmap name

Lines 997, 1100 and 1966 write "DifferentialGeometry 5.5a, 12.4", "DifferentialGeometry 5.5 and 12.4" and "DifferentialGeometry 8.3, 8.4". The second id of each carries no sign, and the tools that read these lines may drop it. These are `main`'s sentences; a later revision would write "DifferentialGeometry §§5.5a, 12.4", and so on.

## Previous findings

- none: the previous review (of `7bfbea6`) raised no finding. Its remarks are repaired at this head: C01 (lines 1318, 1360 and the supplier table now name `exists_contDiffOn_localFlow` and the three `…/Basic.lean` files), C02 (lines 1337–1340), N01 (line 1336).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| "The finite chart/interval cover depends only on the fixed path" (B5.0, line 1337) | Trivial circle bundle over `S¹`, `A_a = a dθ`, a ∈ ℝ | One cover of `[0,2π]` by trivialising charts serves every a; the bundle and γ do not involve a | true | none |
| "On a compact parameter set, the coefficient is uniformly bounded on each compact path interval" | `A_a = a dx` on ℝ, γ(t)=t on `[0,1]`; S = `[−R,R]` and S = ℝ | Coefficient `a`: sup R on `[−R,R]`; unbounded on ℝ. In general continuous on compact `S × [tᵢ,tᵢ₊₁]` | true; compactness is used | none |
| "common local existence time and uniform continuity of transport in the parameter" | G = `ℝ_{>0}`, `A_a = a dx`, path `[0,1]` | Transport multiplies by `e^{−a}`: Lipschitz constant `e^{R}` on `[−R,R]`; not uniformly continuous on ℝ. Existence time depends only on the bound of the coefficient | true on compacts; fails without compactness, as worded | none |
| "On each smooth path piece the transport is smooth in the initial point and the parameter; compose" | ℝ, `A = a dx`, speed 1 then 2 | Piece transports `e^{−a}`, `e^{−2a}`; endpoint map `e^{−3a}·`, a composite of smooth maps | true | none |
| The fourth bullet against `main`'s third (R01) | Family `A_a` on P → M as one form on `P × S → M × S`; path family `(γ(t), a)` | Lift is (lift of γ for `A_a`, a): the family statement follows from the path-family one after this construction; `main` states neither the construction nor the conclusion | new result in the unit | R01 |
| `exists_contDiffOn_localFlow` (lines 1318, 1360, supplier table) | Opened at the pin | `theorem exists_contDiffOn_localFlow` in namespace `ODE`, `TauCeti/Analysis/ODE/LocalFlow.lean`; `exists_contDiffAt_localFlow` occurs nowhere | name resolves | none |
| Supplier table, three file paths | Listed at the pin | `Topology/FiberBundle/Principal/Basic.lean`, `Geometry/Manifold/FiberBundle/Pullback/Basic.lean`, `Geometry/Manifold/Instances/ComplexProjectiveSpace/Basic.lean` all exist | paths resolve | none |

The rows for untouched statements stand as in the previous review, of `7bfbea6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B5.0 | DifferentialGeometry 3.5 | yes, on `main` (time-dependent flows on a time slab; `TauCeti.exists_timeDependentFlow`) | yes: the flow interface the augmented field uses | line changed only in the Tau Ceti name |
| B5.0 | LieGroups Layer 0 | yes, on `main` (RepresentationTheory/LieGroups, "the exponential map and one-parameter subgroups") | yes for translations and one-parameter subgroups; complete evolution is B5.0's own target | as above |

- Source locators checked against the text: 0. The changed passages carry no locator; the seeded sample (five Layer 6 sheaf and Čech items) falls in no changed or affected passage.
- Library declarations opened at the pin: `ODE.exists_contDiffOn_localFlow` (`TauCeti/Analysis/ODE/LocalFlow.lean`); the three `Basic.lean` files; object search for transport or horizontal lifts with a connection parameter under `TauCeti/Geometry/Manifold/FiberBundle`: none.
- Cross-roadmap citations resolved: 2 (table above), and the consumer citation from CanonicalTensorDeformationsOfLocalSystems §4.1 ("B5.0 includes smooth families of principal connections on a fixed bundle"), which the fourth bullet covers.
- Fingerprint changes: 1 unit (`SmoothBundlesConnections.B5.0`), recorded editorial and read as editorial; compared `main`'s B5.0 with the head's: R01.
- Layer record: 7 layers at the merge base, 0 removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Dependency check: `depcheck: 97 roadmaps, 410 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8cfa2e6e30aa`.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/SmoothBundlesConnections/Suggested.lean` rerun: 7 warnings, each `declaration uses sorry` (lines 82, 124, 157, 219, 226, 269, 283), no error.
- Changes outside the pull request's two folders and its record file: none. Title and description read against this head: no sentence contradicted (the one on B5.0 is taken up in R01). Filed text: none found.

Overlap check: read ComplexKahlerGeometry, DifferentialGeometry, LieGroupoidsPoisson; nothing shared. Time-dependent flows are owned by DifferentialGeometry 3.5, which B5.0 cites; transport in families of connections has no other owner.

Source independence: changed passages only; 1 passage compared with 0 sources (the changed sentences cite none, and the texts of B5.0's two sources, Kobayashi–Nomizu and Kolář–Michor–Slovák, are not among the texts held); arrangement not compared because no layer is added, removed or reordered.

Research link: The roadmap supplies principal bundles, connections, holonomy and flat bundles; the B5.0 bullet serves the deformation of a flat connection to its semisimple endpoint on compact Kähler manifolds (Simpson 1992; Godfard 2025, as cited by the consumer roadmap in this pull request). Rests on the README's Downstream consumers and that roadmap's sources.

Scope: mainstream mathematics — differential geometry of principal bundles; the revision adds no section or target, only a bullet in B5.0 on parameter dependence of transport, whose sources are Kobayashi–Nomizu (Interscience, 1963) and Kolář–Michor–Slovák (Springer, 1993), venues as the README's References give them, texts not opened; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Whether a Tau Ceti later than the pin proves transport for families of connections: only the pinned Tau Ceti was read, and it has no such statement.

## Source issues

- none

## For the human reviewers

- none
