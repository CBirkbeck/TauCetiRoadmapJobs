# PKG-DivisorClassesOnSurfacesOverFiniteFields

## What was written

- `packages/DivisorClassesOnSurfacesOverFiniteFields/README.md`: the accepted design written out in the shape of the
  brief, with the same 10 layers and 38 sections plus the corrections listed below. It has an
  opening overview, a `## How to read the build` guide, Conventions, Layers 1–10, Downstream
  consumers, Scope and ownership, Exact supplier contracts and References.
- `packages/DivisorClassesOnSurfacesOverFiniteFields/Suggested.lean`: the acceptance test. It states no theorem, and
  its module docstring lists each headline theorem and the carrier each one lacks (below).
- `packages/DivisorClassesOnSurfacesOverFiniteFields/metadata.toml`: `topic = "math.AG"` and `core = true`, as in
  MotivesAndAlgebraicCycles and WeilConjectures on main (algebraic geometry is core).
- `packages/DivisorClassesOnSurfacesOverFiniteFields/additions.json`, `additions/universe-lift-sheaf-cohomology.md`,
  `additions/abelian-variety-in-jacobian.md`: the two `gaps` entries of the plan, written as supplier
  additions (below).
- `packages/DivisorClassesOnSurfacesOverFiniteFields/sources.toml`: one entry added, MILJV.
- `design/plan.json` is unchanged.

## Headline theorems

| Headline | README | Status at the pins |
| --- | --- | --- |
| Given SurfaceTate(p): divisor Tate over fields finitely generated over `𝔽_p` (smooth proper, `ℚ_ℓ`); integral over finite fields; one-cycles in pure dimension `e ≥ 2`; semisimplicity at roots of unity | §§3.3, 3.4 | not statable: needs the Kummer class `Pic(X) → H²(X_ét, μ_(ℓⁿ))` in `Sheaf.H` |
| One surface: divisor Tate at one `ℓ` gives `H²(Y, 𝔾_m)` finite, the pole order and the Artin–Tate formula | §§2.1–2.3 | not statable: same hypothesis |
| Given SurfaceTate(p): `Ш(A/K)` finite and the Birch–Swinnerton-Dyer formula over global function fields | §§5.2, 5.4 | not statable: same hypothesis; also needs the dual abelian variety, the Néron–Tate pairing and `L(A, s)` |
| SurfaceTate(p) given `(P′)_p` and J6–J8 | §9.1 | not statable: SurfaceTate(p); J7 and J8 need twisted bundles with charges on `μ_n`-gerbes over schemes, and root stacks |
| Statement-file headlines | §§10.3, 10.5, 10.8 | not statable without the statement files' package structures (several dozen declarations, a long encoding), and their hypotheses are not statable |

Each "not statable" was checked at the pin.
- Tau Ceti has `AlgebraicGeometry.Scheme.GmEtale` and `muEtale` on the small étale site, with `μ_n`
  as a kernel.
- It has the short exact Kummer sequence only on the big étale site
  (`AlgebraicGeometry.Scheme.kummerSequence`, in `TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean`).
- For line bundles it has a frame-torsor class into the nonabelian `H¹` of `𝔾_m` on a big site
  (`TauCeti/AlgebraicGeometry/LineBundle/FrameTorsor.lean`), but no isomorphism of
  `LineBundleClass X` with `Sheaf.H` in degree one.
- `TauCeti/AlgebraicGeometry/AbelianVariety/` has no dual abelian variety.
- Mathlib has `ValuationSubring.decompositionSubgroup` and `inertiaSubgroup`, which the docstring
  names among the pieces a long encoding of `L(A, s)` would need.
- The statement-file packages (OAI26CC, TateDivisorsSurface.lean) were read in full. The divisor file
  alone defines about thirty declarations before its two theorems, and its adic package needs a
  raised heartbeat limit there.

No weakened substitute and no data definition was written. `(P′)_p` is statable through
`TauCeti.CoordTensor` and `TauCeti.asymptoticSpectrum`. It is a named input, not a headline, and the
docstring says so.

## Elaboration

`lake env lean packages/DivisorClassesOnSurfacesOverFiniteFields/Suggested.lean`, run from the content checkout:
- exit status 0, with no message of any kind;
- 0 `sorry` warnings, since the file has no declarations;
- every imported `TauCeti.*` module already had its object file, so nothing was built.

The file declares nothing, so the `#check @name` comparison of binders had nothing to compare.

## Corrections and the accepting review's notes

| Note | Applied | Where |
| --- | --- | --- |
| C01 (§2.26 also taken by three open additions to SchemeAndStackFoundations) | No change. 2.26 is still the next free id at the end of Layer 2 on main, and the worker's `accepted_ids` gives `['2.26']`. The second addition to merge renumbers its id and its citations. | Additions |
| C02 (purity over an imperfect field) | Added the clause "after a further finite purely inseparable extension … generically smooth", with the locator KAH23, end of the proof of Proposition 2 (KAH23 lines 214–218 read). | §3.2 route |
| C03 (§10.3 against the filed hypotheses) | Added §10.3 (c), the filed form as a target: given a geometric price over `𝔽̄_p` and J6–J8 for every `p`. The route says how it follows by §§6.2 and 9.1 (a), and that (b) uses the target of MotivesAndAlgebraicCycles §7.2 through §1.2 (c). Needs now include §§6.2, 9.1 and ArithmeticTensorPrices §8.5. | §10.3; Layer 10 Dependencies |
| C04 (needs of §4.2) | Added SchemeAndStackFoundations §§2.10 and 2.15 to the Needs line and the Dependencies. | §4.2; Layer 4 Dependencies |
| N01 (Tau Ceti files) | Checked. The note does not hold at the pin: `TauCeti/FieldTheory/Place/Basic.lean` declares `TauCeti.Field.Place`, while `TauCeti.Place` (with `degree`) is in `FieldTheory/FunctionField/Place/Basic.lean`. The contract now gives each declaration its exact file. | Supplier contracts |
| N02 (KAH23 entry) | The References entry now lists Théorème 1 and its proof, Proposition 2 (a), (b) and the end of its proof, and Lemme 3. | References |
| Question (which section gives the henselization/completion comparison) | Answered by a route: SchemeAndStackFoundations §0.31 makes the completion map regular, §0.15 (Popescu) and §0.14 (henselian smooth lifting) give the point over the henselization. Needs line and Dependencies extended. | §4.2 |

Other edits:
- **Overview.** The layer guide moved under `## How to read the build`. The overview was tightened to
  about 610 words. The semisimplicity clause was dropped from the first headline bullet (it stays in
  §3.3 (c)).
- **§9.1 (b).** The filed §9 statement is carried as a target beside the surface statement: given a
  geometric price and J6–J8 at `p`, `(C_ℚ)` holds in dimension at most two. Needs gained §§1.3, 1.4,
  6.2 and ArithmeticTensorPrices §8.5.
- **§5.2 route.** It now cites the classical source for the curve: MILJV, Theorem 10.1 and its proof,
  pp. 198–200 (MILJV lines 1232–1282 read). It also says that the closed immersion is the
  strengthening proved in OAI26TCD, Proposition 13.2, proof, p. 62 (OAI26TCD lines 3100–3116 read).
- **Downstream consumers** was rewritten (see the removals below).
- **Timeless wording.** "which this roadmap adds …" was removed from §§5.2 and 10.2, the Layer 5 and
  Layer 10 Dependencies and Scope. The two units are now cited plainly by id, with their titles.
- **Resolution.** "not known in the literature beyond dimension three" (§10.6 and the provenance
  paragraph) was replaced by what AdicCoefficientsAndComparisonsPartII §§0.11–0.12 state.
- **Scope.** It names NeronModelsAndSemistableAbelianVarieties §3.10 (`JacobianIsogenyFactor`, the
  isogeny form) beside JacobianChallenge §E.8 and says how they differ. It adds
  SchemeAndStackFoundations §0.31 to the list.
- **Contracts.** The full unit texts of the two additions moved out of the contracts into
  `additions/`. Each supplier contract now states in one sentence what is used, and
  SchemeAndStackFoundations §0.31 was added.

## Supplier additions

| slug | supplier | layer | id | title | check |
| --- | --- | --- | --- | --- | --- |
| universe-lift-sheaf-cohomology | SchemeAndStackFoundations | Layer 2: sites and scheme cohomology | 2.26 | Universe invariance of sheaf cohomology | applies; `supplier_addition` problems `[]` |
| abelian-variety-in-jacobian | JacobianChallenge | Layer E: abelian varieties | E.8 | Abelian varieties in Jacobians of curves | applies; `supplier_addition` problems `[]` |

- Worker checks, run with the worker python: `additions.package_problems` `[]` and
  `apply_package` `[]`. Both units are inserted under the ids they carry, and `accepted_ids` on
  main gives `['2.26']` and `['E.8']`.
- Current main (172ec4b, read through `roadmaps show`) still ends Layer 2 at §2.25 and Layer E at
  §E.7.
- Each unit is written in its supplier's form (heading, prose, its own Needs style, **Checks.**). No
  unit has a record line or a gap word. Neither supplier's sections need a declaration here, so there
  are no `.lean` units.
- The SchemeAndStackFoundations unit has no source. It derives its statement from §§2.1, 2.2 and
  2.5, Mathlib's `Sheaf.H`, `sheafCompose`, `AddCommGrpCat.uliftFunctor` and
  `IsGrothendieckAbelian`, and Tau Ceti's
  `AlgebraicGeometry.Scheme.preservesSheafification_smallEtaleTopology_addCommGrpCat_uliftFunctor`.
  The pin has that sheafification instance but no comparison of `Sheaf.H` across universes.
- The JacobianChallenge unit cites only locators this README gives: Milne, *Jacobian Varieties*,
  Theorem 10.1 (in JacobianChallenge's References already), and OAI26TCD, Proposition 13.2, proof,
  p. 62. JacobianChallenge's References lack the OpenAI manuscript; the package cannot add list lines.
  At the port, add a References entry for it to JacobianChallenge, and to the Dependencies of its
  Layer E "E.8 uses D.8 and E.1–E.4, SchemeAndStackFoundations §§2.6, 2.20 and 4.13".
  SchemeAndStackFoundations Layer 2 Dependencies could gain "§2.26 uses §§2.1, 2.2 and 2.5".
- In this README the Needs lines cite the two units in the title form ("SchemeAndStackFoundations
  Layer 2 (its section on universe invariance of sheaf cohomology)", "JacobianChallenge Layer E (its
  section on abelian varieties in Jacobians)"). Every other place cites §2.26 and §E.8. The reason
  is that the package section check writes only this README into the clone and applies no
  additions, so an id on a Needs line comes out UNRESOLVED there. The same form was accepted in
  TwistedBundlesAndHermitianPencils. Once the units are on main the Needs lines can cite the ids.

## Duplication sweep and ownership

Nothing was removed as a duplicate.
- The sweep was by object over main, the 451 open roadmap pull requests at their heads
  (`roadmaps grep`) and the pins. It covered the 81 open pull requests of the brief's list.
- Universe comparison of `Sheaf.H`: not in Mathlib or Tau Ceti, and in no README.
- Abelian variety as a closed subvariety of a Jacobian: no `### E.8` in JacobianChallenge on main or
  at any open head. NeronModelsAndSemistableAbelianVarieties §3.10 has the isogeny form, a different
  statement, now named in Scope.
- `Ш` with all places over a global function field: Mathlib's `ContinuousCohomology.tateShafarevich`
  is used, not restated.
- The ℓ-adic Kummer sequence: the TwistedBundlesAndHermitianPencils addition to
  SchemeAndStackFoundations at its head (its §2.26) states it. Here it appears only inside the route
  of §3.3 (b), from main's §2.11, as the accepting review found.
- No other owner was found for a target of this roadmap.

Removed sentences (not duplicates): the Downstream consumers section of the design made claims about
the whole project.
- "No roadmap takes divisor Tate … as an input"
- "MotivesAndAlgebraicCycles … does not cite it"
- "The natural consumers are …"
- "GrossZagierAndArithmeticHeightsPartII §2.2 …", which named a roadmap that is not a consumer

The section now lists the roadmaps whose heads name this roadmap's sections or headlines, each read
at its head:
- PlanarPricesInPositiveCharacteristic, line 604;
- RankTestsAndBlockApproximation, line 894;
- RankGapsOnThickCrossesPartII, line 4;
- NoPatchRuleByDiagonalization, line 3;
- BooleanCircuitsAndBitArithmetic, line 7.

All five are later in the merge order. Roadmaps earlier in the order that name this roadmap
(TwistedBundlesAndHermitianPencils and its Part II, RankGapsOnThickCrosses,
ResolutionInPositiveCharacteristic and its Part V, MetricUltraproductsOfNormedRings) are not
consumers and are not listed.

Notions moved down from later roadmaps: none.

## Adversarial pass (statements written or changed)

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §3.2 route, purely inseparable clause | `K = 𝔽_p(t)`, closed point `x^p = t` of `𝔸¹_K` | residue field `K(t^(1/p))`, degree `p`, `d(t^(1/p)) ≠ 0`: not smooth over `K`; over `K′ = K(t^(1/p))` the reduced point is `x = t^(1/p)`, rational, smooth; `Pic ⊗ ℚ_ℓ` and `H²(1)` unchanged (`ℓ ≠ p`) | clause added |
| §4.2, henselization = completion condition | `K = 𝔽_q(t)`, `v = (t)`; `A = 0`; `A = E`, `n` prime to `p` | `A = 0`: both sides `0`. `K_v^h` and `𝔽_q((t))` share value group `ℤ` and residue field `𝔽_q`, so `(K_v^h)^×/n ≅ 𝔽_q((t))^×/n ≅ ℤ/n × 𝔽_q^×/n`, matching the injectivity on the `n`-part. `𝔽_q[t]` is of finite type over `ℤ` (§0.31 applies). | route added |
| §5.2 route with MILJV | `g = 1`; `A = E₁ × E₂` | `g = 1`: `Γ = A^∨`, Milne's `J → A^∨` is an iso and its dual is biduality. `A = E₁ × E₂`, `Γ ∈ |3Θ|`: `Γ² = 18`, `h⁰ = 9`, genus `10`; `J → A^∨` onto, `A → J` of codimension `8` | consistent |
| §9.1 (b) | `X = ∅`; `Spec 𝔽_(q²)`; `ℙ¹ ⊔ ℙ²` over `𝔽_q` | `0 = 0`; `HQ = 0`; `HQ = ℚ_ℓ²`, Frob trivial, a degree-one divisor of `ℙ¹` gives `(1, 0)` (§1.4) and a line gives `(0, 1)` (SurfaceTate) | holds by §§1.3 (a), 1.4, 6.2 and (a) |
| §10.3 (c) | `ℓ = p`; `ℙ¹`; Enriques at `ℓ = 2` | `(ℓ : k) ≠ 0` excludes `ℓ = p`; `ℤ_ℓ = ℤ_ℓ`; torsion `ℤ/2·cl(ω)` in the span (§1.2 Checks) for (b) | stated |
| Addition §2.26 | `i = 0` on a point with `G = ℤ`; separably closed field; empty scheme | `H⁰ = ℤ` vs `ULift ℤ ≅ ℤ`, the zero map is not an iso; `Hⁱ = 0` for `i > 0` on both sides; empty: `0 = 0` | Check written; holds |
| Addition §E.8 | `g = 1`; `E₁ × E₂` with `H = 3Θ` | biduality; `h⁰(3Θ) = 9 ≥ 5`, `Γ² = 18 ≥ 10`, genus `10 ≥ 6 > 2 = dim A` | Checks hold |
| Downstream consumers lines | the five heads | each line read at its head: §6.3 of PlanarPrices provides `(P′)_p`; RankTests names §§7.3 and 8.7 for the library's rank test; the others name §§10.3/10.5 as end goals | true |
| Overview headlines | the four bullets against §§3.3, 3.4, 2.1–2.3, 5.4, 9.1 (a) | same hypotheses and conclusions; semisimplicity dropped from the bullet only | consistent |

The rest of the README is the design as accepted. Its full adversarial table is in the accepting
review (REV-DESIGN~9) and is not repeated.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | SchemeAndStackFoundations §0.14 | yes, main | yes | *henselian_smooth_lifting* (Elkik) |
| 4.2 | SchemeAndStackFoundations §0.15 | yes, main | yes | Popescu: regular map ⇒ filtered colimit of smooth algebras |
| 4.2 | SchemeAndStackFoundations §0.31 | yes, main | yes | *IsGRing.henselization_adicCompletion*, finite type over `ℤ` |
| 4.2 | SchemeAndStackFoundations §2.10 | yes, main | yes | `smoothGroup_fppf_etale_comparison` |
| 4.2 | SchemeAndStackFoundations §2.15 | yes, main | yes | `etale_galois_comparison` |
| 5.2 | JacobianChallenge §E.8 | this package's addition (Layer E ends at §E.7 on main) | yes | the unit states the closed immersion |
| 9.1 | ArithmeticTensorPrices §8.5 | yes, main | yes | geometric prices |
| 10.2 | SchemeAndStackFoundations §2.26 | this package's addition (Layer 2 ends at §2.25 on main) | yes | universe invariance |
| 10.3 | ArithmeticTensorPrices §8.5 | yes, main | yes | as in 9.1 |
| addition E.8 | SchemeAndStackFoundations §§2.6, 2.20, 4.13 | yes, main | yes | Serre vanishing, Serre duality, Bertini over an infinite field |
| addition 2.26 | SchemeAndStackFoundations §§2.1, 2.2, 2.5 | yes, main | yes | `Sheaf.H.pullback`, Čech spectral sequence, slice sites and vanishing |

## Checks run

- Dependency check:

      depcheck: 80 roadmaps, 312 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
      sections: 0 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Full gate on a scratch copy of the folder:

      gate DivisorClassesOnSurfacesOverFiniteFields: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

  `git=1` comes from the scratch copy, which is not a git repository. Every other check is 0.
- Worker sign check (`depgraph.sign_problems`): 0. Manifest check (`gates.manifest_text_problems`):
  `[]`.
- `roadmaps resolve`: one lead, "JacobianChallenge §E.8: JacobianChallenge has no E.8 (checked
  main)". That is this package's addition. Lean names: none found nowhere.

## Sources

- **MILJV** (new): Milne, *Jacobian varieties*, Cornell–Silverman Chapter VII. It was fetched by the
  sources service from the author's own page (Milne's article 1986c), certified. Theorem 10.1 and its
  proof (pp. 198–200) were read.
  - The first fetch named the URL of Milne's *Abelian varieties* chapter (1986b) by mistake. That
    entry was taken out of the manifest before the right file was fetched.
- **Grothendieck, *Le groupe de Brauer III*, Complément (4.9).** OAI26TCD cites it for the local
  conditions of §4.2 (OAI26TCD lines 3128–3129). The service found no legal source; the attempt left the
  manifest unchanged. The fact keeps its citation (OAI26TCD, Proposition 13.2, proof) and now has a
  route from SchemeAndStackFoundations §§0.14, 0.15 and 0.31.
- **Gabber, *On space filling curves and Albanese varieties*** (GAFA 11, 2001), and **Mumford,
  *Abelian Varieties*, §8**. OAI26TCD cites both inside the proof of Proposition 13.2. They were not
  fetched: the classical fact used (the Bertini curve and the surjection from its Jacobian) is cited
  to MILJV, which was read.
- No `needs-references.toml` was written: no text this package needs is missing.

## Filed text

| Filed section | Where in the roadmap | Disposition |
| --- | --- | --- |
| 1 | §10.1 | reworded |
| 2 | §10.2 ((a) existence → §10.2 (b); (b) the remark → §10.2 (a), a target) | reworded |
| 3 | §10.4 | reworded |
| 4 | §§6.1–6.3 ((a), (b) §6.1; (c) §6.2; (d) §6.3) | reworded; `(P′)_p` and `(P_L)` named inputs as filed |
| 5 | §10.6 | reworded; (R) a named input, (R) ⇒ (R₀) with its outline |
| 6 | §§7.1–7.3 | reworded; J6 given `(P′)_p`, a named input |
| 7 | §§8.1–8.4 | reworded; J7 a named input |
| 8 | §8.5 | reworded; J8 a named input |
| 9 | §9.1 (b), with §§1.3, 1.4, 6.2 and §9.1 (a); the lemma (★) → SchemeAndStackFoundations §2.26, cited in §10.2 (b) | reworded and moved; the statement is §9.1 (b), carried as a target in this package; (★) is the supplier addition |
| 10 | §1.2 | reworded; cited: MotivesAndAlgebraicCycles §§2.4, 2.7, 7.2 |
| 11 | §10.3 (c), beside (a) and (b) given SurfaceTate(p) | reworded; (c) is the filed form, a target in this package. The filed condition "given also the target of MotivesAndAlgebraicCycles §7.2" for (b) is that supplier section, cited through §1.2 (c) and named in the route |
| 12 | §10.7 (a), (b) | same |
| 13 | §10.8 | same |
| 14 | (a) §§3.2 (b), 3.3 (a), (b); (b) §§2.1, 9.1 (a); (c) §§3.4, 3.3 (c), 2.2, 2.3; (d) §§2.2, 5.1–5.4, with JacobianChallenge §E.8 for the closed immersion | reworded |

## Beyond the filed text

- Kept from the design: the classical proofs behind filed §14 (Layers 2, 3 and 5 with routes and
  Checks), §2.4, §3.5, the native function-field objects of Layer 4, the comparison §10.4, §10.5 and
  §10.7 (c).
- The two supplier additions: SchemeAndStackFoundations §2.26 (the filed lemma (★), in the
  supplier's generality) and JacobianChallenge §E.8 (the closed immersion of filed §14 (d)).
- New in this package: the route of the local-condition comparison in §4.2, the MILJV citation in
  §5.2, and the Downstream consumers list.

## Doubts about the filed text

None. No filed statement was found false or impossible to state as mathematics. The statability
remarks above concern the pinned libraries, not the filed text.

## For the maintainers

- **The SchemeAndStackFoundations §2.26 id.** Three open pull requests add their own §2.26 there
  (TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII). The
  second addition to merge renumbers its id and its citations.
- **List lines at the port.** The units carry no list lines, so the port should add them: a References
  entry for the OpenAI manuscript in JacobianChallenge, and the Dependencies sentences given under
  Supplier additions.
