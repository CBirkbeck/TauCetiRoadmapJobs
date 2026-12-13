# Review of GeometricTopology (pull request #5314 at 6c8f836)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines the folder changed since `c153c4a`, together with the pull request's title and description. The Check on the `+t` term of 4.5.1 now gives the right value `1 − t²`, and the Kirby–Siebenmann paragraph of Scope and ownership no longer hands the theorem to a Part II that declines it; no finding remains, so the folder is accepted. Two small corrections (the rewritten paragraph now contradicts the Part II bullet of the same section and several other passages, which still give Part II the TOP/PL comparison; the contract of FourManifolds it names still has no owner) and four format notes remain, none blocking, and nothing is left for a human to decide.

## C01 — The rewritten Kirby–Siebenmann paragraph says Part II does not take up what the Part II bullet of the same section says Part II owns

A reader of Scope and ownership now meets two answers to "who owns the TOP/PL comparison". The rewritten paragraph (lines 10826 and 10834–10835) says the theorem "lies outside this roadmap and outside GeometricTopology, Part II" and that "Part II does not take up topological microbundles, the Kirby–Siebenmann obstruction or the TOP/PL comparison". Forty lines above it, the bullet on GeometricTopology, Part II (lines 10788–10791) still says that Part II "also owns" the torus trick and the high-dimensional annulus theorem, "topological microbundles, the TOP/PL comparison and the smoothing theory beyond dimension three". The same assignment to Part II stands in the anchor table of the opening (lines 126–128), in 1.6 (line 705), in 2.3 and Layer 2's Dependencies for the torus trick and the topological normal bundles (lines 1197 and 1240), in 11.2 (lines 10068, 10101), in 11.3 (lines 10255, 10260), in 11.4 (line 10352) and in Layer 11's Dependencies (line 10437).

The new paragraph is the true one: the open GeometricTopologyPartII marks "the torus trick, topological microbundles, the Kirby–Siebenmann obstruction and TOP/PL comparison, smoothing of PL discs in smooth `4`-manifolds, Galewski–Stern–Matumoto" as "not here" in its table of this roadmap's deferrals (its README, line 1728). The description says the other passages were left unchanged on purpose, but they are then statements the README itself denies. The smallest change is in each of those passages to say "outside this roadmap and outside GeometricTopology, Part II" (or "is no part of this roadmap") where it now says "GeometricTopology, Part II's", and to drop the three items from the "It also owns" sentence of the Part II bullet. No statement of a layer changes: each passage already says that the theory is no input here.

## C02 — FourManifolds' contract `gap:tangent-microbundle-stable-classifier` is still named here with no owner

The paragraph now says that the contract, "addressed to this roadmap, is met by neither" this roadmap nor Part II (line 10836). That is accurate, and it is the state `main` already had: FourManifolds asks GeometricTopology for the tangent microbundle of a topological manifold, its Kister–Mazur bundle, `BTOP(n)`, `BTOP`, the map `BPL → BTOP` and the Kirby–Siebenmann class (its README, line 3395), and uses the token in nine places. A consumer reading this README learns only that nobody will state them.

The repair is the one for any such contract, in a separate change: state the stable tangent microbundle of a topological manifold and its classifying map in this roadmap, as a new section at the end of Layer 11 next to the PL structures, for FourManifolds to cite; or, if it belongs to neither, FourManifolds states it itself. This pull request did not create the contract.

## N01 — In the fourth Check of 3.12 (line 1627), "flat" names the wrong property

"The cutoff must be flat" uses "flat" for "`t·|ρ′(t)|` is small"; the failing plain cutoff is already flat at `ε/2` and `ε` in the usual sense. "The cutoff must vary slowly in `log t`" would say what the Check shows.

## N02 — The Checks of 3.12 and 3.13 use items their *Needs:* lines do not list

Those of 3.12 use §1.7.2, `Diffeomorph.nhdsFixingSubgroup` and `TauCeti.WatanabeTheorem`; those of 3.13 use `TauCeti.circleRotationHom` and `Diffeomorph.ofSmoothFamily`. Listing them, marked as used by the Checks only, would complete the two lines.

## N03 — In 3.4 (lines 1449–1450), "Layer 3" and "Layer 3.3" belong to two different roadmaps

"DiffeomorphismGroupsOfThreeManifolds Layer 3 proves the Smale conjecture by Hatcher's route from the restriction fibration of Layer 3.3": the fibration is this roadmap's 3.3. "of Layer 3.3 above" would remove the doubt.

## N04 — TypeAHeckeAlgebras is cited under two numberings

The *Needs:* lines of 4.5.1, 4.6 and 4.6.3 say "Layers 1–2", while the prose of the same sections (for example 4.5.1, line 3719) and the supplier contracts say "H1", "H2" and "H1–H4a". Both resolve through that roadmap's table of former labels; one numbering throughout would spare the lookup.

## Previous findings

- The previous report, of `c153c4a`, had no finding (no R01).
- Its C01 (the Kirby–Siebenmann paragraph) — partly repaired: "lies outside this roadmap and outside GeometricTopology, Part II"; the Part II bullet and several other passages still assign it to Part II (C01), and the contract stays unowned (C02).
- Its C02 (the `+t` Check) — repaired: "without `+t` it gives `1 − t²` (by evaluation)", which is `t(t⁻¹ − t)`.
- Its N01–N04 — not repaired: the passages are unchanged, and the notes are written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.5.1, Check "The `+t` term" (changed) | `σ₁σ₂`, `e = 2`, `Δ = 1`; summand `t` dropped; `t⁻¹` dropped | bracket `t + t⁻¹ + 1 + t² − (1 + t + t²) = t⁻¹`, value `1`; without `t`: `t(t⁻¹ − t) = 1 − t²`; without `t⁻¹`: `0` | true as now written | none |
| 4.5.1, three-strand knot formula the Check evaluates | `σ₁σ₂⁻¹` (`e = 0`, `Δ = 1`); `σ₁³σ₂` (`e = 4`, `Δ = t − 1 + t⁻¹`) | `t + t⁻¹ + 2 − t⁻¹(1 + t + t²) = 1`; `t²(t + t⁻¹ − t²) = t + t³ − t⁴`, the trefoil's Jones polynomial | true | none |
| Scope, Kirby–Siebenmann paragraph (changed): ownership | Part II's deferral table; the Part II bullet of the same section | Part II: "not here" for microbundles, the obstruction, TOP/PL; bullet at 10788–10791: Part II "also owns" them | new sentence true, old ones contradict it | C01 |
| Scope, Kirby–Siebenmann statement (context, unchanged) | `T⁵`; the README's own Check in 1.6 | `H³(T⁵; ℤ/2) = (ℤ/2)¹⁰ ≠ 0`, so several PL structures up to concordance; agrees with "exotic PL tori" of 1.6 | consistent | none |

The rows of the previous review for untouched statements (4.6, 4.6.3, 3.12, 3.13, 3.4 and the supplier contracts' Tau Ceti names) stand as in the previous review, of `c153c4a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, Kirby–Siebenmann | GeometricTopologyPartII (its table of deferrals) | yes (its README at its open head, line 1728) | yes: marks microbundles, the obstruction and the TOP/PL comparison "not here" | not a supplier; C01 for the other passages |
| Scope and ownership, Kirby–Siebenmann | FourManifolds, contract `gap:tangent-microbundle-stable-classifier` | yes (its README, line 3395, nine uses) | yes: addressed to GeometricTopology | not a supplier; C02 |
| 4.5.1 (Check changed, *Needs:* unchanged) | TypeAHeckeAlgebras Layers 1–2; TemperleyLieb Layers 4–5 | yes | yes, as resolved in the review of `c153c4a` | unchanged |

- What changed since `c153c4a`: `README.md`, 5 lines replaced (one in the Check of 4.5.1, four in the Kirby–Siebenmann paragraph); `Suggested.lean` unchanged. Outside the folder the same commit range changes `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/README.md`, one of the pull request's own folders with its own review; against `main` nothing outside the ten named folders changes.
- Record: 11 layers at the merge base, none removed, retitled or added; headings against `main`: §3.12 and §3.13 added, the Tau Ceti contracts heading names the pin `f98bd9c3`.
- Description read against the head, as far as it is quoted (it is cut inside "A consumer route built on combinatorial balls"): the sentences on this folder hold. §3.12 follows §3.4 and §3.13 follows it; `TauCeti.rank_fundamentalGroup_handlebody` is at the pin (`LowDimTopology/Handlebody/FundamentalGroup.lean`) and the README no longer names the `_le` form or `Matrix.HermitianSignature`; `Analysis/Matrix/Hermitian/Signature/Basic.lean` exists at the pin; Layer 3's Examples name `TauCeti.SmaleConjecture.cerfTheorem`; the Scope sentence and "now gives `1 − t²`, not `0`" match the head; the counts 17 + 2 = 19 of the title and 14 + 9 + 10 = 33 of the area agree. No sentence is contradicted and no change of the folder is left unstated.
- Source locators checked against the text: 0. The seeded sample (1.6, 3.12, 4.2.4, 4.2.9, 4.4.1, 4.4.8, 4.5.4, 4.6.3, 4.7.2, 4.7.6, 6.2.1, 8.6, 9.1, 10.1, 11.4) falls in no passage changed since `c153c4a`; the changed lines add no locator.
- Dependency check: `depcheck: 29 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; one supplier gap inherited from `main` (C02). Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: exit 0, 38 warnings, each "declaration uses `sorry`"; no `set_option`.
- The two other open pull requests that change this roadmap merge cleanly with this head; no id cited here is dropped by an open pull request.

Overlap check: read GeometricTopologyPartII (open, its table of deferrals), FourManifolds (main, its contract), and, as in the previous review whose result the change does not touch, TanglesLongKnotsAndSatellites, GraphManifolds, SurfacesInFourManifolds, DiffeomorphismGroupsOfThreeManifolds, TeichmullerGeometry and KhovanovHomology: the stable tangent microbundle, `BTOP`, `BPL` and the Kirby–Siebenmann theorem are owned by no roadmap (C01, C02); `Diff(D², ∂D²)` and `Diff(M, P; s)` are owned here; the Hecke algebras by TypeAHeckeAlgebras; nothing else shared.

Source independence: changed passages only; the 5 changed lines are a computed value and sentences on ownership, with no prose from a source, so 0 passages were compared with 0 sources, none shared; no layer is added, removed or reordered, so contents were not compared.

Research link: 3.12 and 3.13 supply the disc diffeomorphism groups through which InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 identifies braid groups with mapping class groups of marked discs; Layer 3's headlines are Smale (1959), Hatcher (1983) and Watanabe (2018). Rests on the README (§3.4, Downstream consumers) and the consumer's §2.1.

## Not verifiable

- Kirby–Siebenmann, *Foundational Essays*, Essays IV and V (the locator of the Scope paragraph, on unchanged lines): not in the roadmap's recorded sources and not read.
- Hirsch, *Differential Topology*, Chapter 4 §6, and Farb–Margalit, *A Primer on Mapping Class Groups*, Proposition 2.4 (behind 3.12): settled as uncertified, texts not readable.
- The part of the description after its first 20,000 characters was not read.

## Source issues

- none

## For the human reviewers

- none
