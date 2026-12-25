# Review of RelativeFarguesFontaine (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `279a23c`: the statement of 6.14a and the lattice-comparison paragraph of 6.15 now cite the units of AInfCohomology §AI.2.3 by title instead of by names declared nowhere, which repairs the previous review's one small correction, and `metadata.toml` took `core = true` from the merge of `main`. Both retitled citations land on units of that title that state what is used, and no statement changes. There are no findings; two small corrections on text this pull request does not change, no format notes. Nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, sections 6.5, 6.15, 6.16 and the DerivedModuleAlgebra contract still cite supplier units by backticked names that nothing declares

A reader who searches for `AInf.linear_module_patching` (6.5, line 1976), `BKF.reconstruct` (6.15, statement (b), line 2284, and its Needs line, line 2316), `AInf.punctured_spectrum_triviality` and `AInf.analytic_vector_bundle_extension` (6.16, line 2320) or `DerivedDeRham.perfectInverseSystemEffectivity` (supplier contracts, line 2682) finds no declaration: none occurs in the README or `Suggested.lean` of AInfCohomology or in the pinned libraries, and the last is a proposed name of DerivedModuleAlgebra §1.E.1 written there without the `DerivedDeRham.` prefix. The units meant exist under titles: in AInfCohomology §AI.2.1 *Linear module patching across a principal divisor* and *Kedlaya triviality on the punctured spectrum*, in §AI.2.3 *Finite free A_inf modules and bundles on punctured analytic Y* and *Analytic reconstruction of a finite free BKF module*.

These lines are not this pull request's, so the repair belongs to a separate pull request: cite each unit by its title, as lines 2268 and 2292 now do.

## C02 — Untouched text: `README.md`, section 6.10 (b), names a Tau Ceti declaration that the pin does not have

Line 2175 says that "Tau Ceti's `IsAdicComplete.of_le_of_pow_le` and `IsAdicComplete.pow` transfer adic completeness between an ideal and its powers". The pinned Tau Ceti has `IsAdicComplete.pow` and, for the comparison of two ideals with powers contained in each other, `IsAdicComplete.of_pow_le_of_pow_le` (both in `TauCeti/RingTheory/AdicCompletion/Pow.lean`); no declaration is called `of_le_of_pow_le`. The mathematics of the sentence is right; only the name is. In a separate pull request, write `IsAdicComplete.of_pow_le_of_pow_le`.

## Previous findings

The previous review had no findings; its one small correction is accounted for here.

- C01 (previous) — repaired: line 2268 reads "consume AInfCohomology §AI.2.3, *Integral Robba Frobenius descent and no-leg shtukas*" and line 2292 "Consume the pair, morphism, tensor and modification comparisons of *Analytic reconstruction of a finite free BKF module* (AInfCohomology §AI.2.3)".

## Verified sound

| statement | instances tried | README side (computed) | supplier side (computed) | result | change |
|---|---|---|---|---|---|
| 6.14a normalized tail comparison, statement with retitled citations | unit shtuka from `ℤ_p`; scaling by `u∈ℤ_p^×`, `u≠1`; rank 0 | `W(C♭)^{φ=1}=ℤ_p`; `u` is φ-equivariant but sends 1 to `u≠1` at `x_{C♭}`, so the normalisation excludes it; zero module gives zero shtuka | §AI.2.3 *Integral Robba Frobenius descent…*: `Rtilde_int` / `W(C♭)` / `ℤ_p` equivalent, no-leg shtukas on `Y_[0,∞)`; *Boundary neighbourhoods…*: `Y_[0,r]`, integral Robba stalk at `x_{C♭}` | covered | none |
| 6.15 lattice comparison paragraph, citation of the reconstruction | pair `(T,Ξ)` with `T=ℤ_p`, `Ξ=ξ^k B⁺_dR`, `k=0,1` | `k=0`: trivial modification; `k=1`: lattice `ξB⁺_dR ≠ B⁺_dR` though both free of rank 1, so equality with `Ξ`, not isomorphism, is needed | *Analytic reconstruction of a finite free BKF module*, API bullets 1–4: realises the pair, morphisms, tensor products, reconstructed lattice equals `Ξ` element by element | covered | none |

The rows for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.14a | AInfCohomology §AI.2.3, *Boundary neighbourhoods and section rings of Y^an* | yes, at this head | yes: `Y_[0,r]`, its section ring, the integral Robba stalk at `x_{C♭}` | statement now uses the title the Needs line has |
| 6.14a | AInfCohomology §AI.2.3, *Integral Robba Frobenius descent and no-leg shtukas* | yes | yes: three-way equivalence and no-leg shtukas on `Y_[0,∞)` | as above |
| 6.14a | VectorBundlesAndIsocrystals §6.5, “Integral Frobenius and local-system comparison” | yes | yes | unchanged item |
| 6.14a | AdicSpacesPartIII R3.5 | yes | yes: vector bundles on sheafy Tate affinoids | unchanged item |
| 6.15 | AInfCohomology §AI.2.3, *Analytic reconstruction of a finite free BKF module* | yes | yes: four API bullets, the last giving `Ξ` itself | title replaces four names in the paragraph; the Needs line keeps `BKF.reconstruct` (C01) |
| 6.15 | VectorBundlesAndIsocrystals Layer 2, “Slope-sensitive cohomology of standard bundles”; Layer 6, “Integral Frobenius and local-system comparison” | yes (under §2.2 and §6.5) | yes | unchanged items |
| 6.15 | PadicPeriodRings §§3.1–3.3 | yes | yes | unchanged item, as in the previous review |

- Source locators checked against the text: none new; the diff changes no locator and no statement, and no target of the seeded sample (0.1, 0.2, 0.14, 0.15, 1.5, 1.8, 1.14, 1.18, 2.1, 3.1, 3.9, 4.2, 6.9, 6.10, 6.13) lies in a changed passage.
- Supplier text opened at this head: AInfCohomology §AI.2.1 and §AI.2.3 (six units by title); VectorBundlesAndIsocrystals §§2.2, 6.5; AdicSpacesPartIII R3.5; PadicHodgeTheory §7.5.
- Library declarations opened at the pin: `IsAdicComplete.of_pow_le_of_pow_le` and `IsAdicComplete.pow`, `TauCeti/RingTheory/AdicCompletion/Pow.lean`.
- Record check: 0 headings removed or retitled, 0 layers changed, 0 Lean declarations changed against the merge base; the folder's change against `main` is 28 README lines (14 in, 14 out). `metadata.toml` at this head equals `main`'s (`core = true`).
- Dependency check: `depcheck: 124 roadmaps, 568 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged) exits with 14 warnings, all `declaration uses sorry`; no `set_option`.
- Pull request text: the sentence on RelativeFarguesFontaine ("Lean-style names that no roadmap or library declares are replaced by the titles of the units meant") holds of every line the pull request changes; the README has 80 citations of VectorBundlesAndIsocrystals Layer 0 by title, as the opening paragraph says. Outside its own roadmap folders the pull request changes only its fingerprint record.
- Filed text: none found.

Overlap check: read FarguesFontaineDiamonds, AInfCohomology, RelativeFarguesFontainePartII and VectorBundlesAndIsocrystals; the changed lines touch no-leg descent and BKF reconstruction (owner AInfCohomology §AI.2.3; this roadmap owns only the normalized tail comparison of 6.14a and the comparison with the curve modification in 6.15). Nothing else shared.

Source independence: changed passages only; 2 changed lines compared with 1 source (SW, Lecture 12 and §14.1), none shared: the change replaces names by supplier titles and adds no source wording; largest share FS, 43 of the 100 source lines that open with a source key; contents not compared, since the change adds, removes or reorders no layer.

Research link: Layers 6–7 (modifications as B⁺_dR-lattices, G-bundle modifications) are inputs to Fargues–Scholze, Geometrization of the local Langlands correspondence, and restate Scholze–Weinstein (2020) Lectures 12 and 19 and Kedlaya–Liu (2015) §8.9 in relative form; rests on the README's sources and SW pp. 103–105, 178–180.

Scope: mainstream mathematics — arithmetic geometry; Scholze–Weinstein, Annals of Mathematics Studies (Princeton UP, 2020, publisher's page); Fargues–Fontaine, Astérisque 406 (2018, SMF page); Kedlaya–Liu, Astérisque (arXiv record: to appear); Fargues–Scholze (arXiv record: accepted version). No cited work is by the pull request's author; Tau Ceti has adic spaces and Witt vectors.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record for this folder: the fingerprint report could not be made for this head, so the entries were not compared with the change.
- The journal volume of Fargues–Scholze (the README says Astérisque 466, 2026) and of Kedlaya–Liu (Astérisque 371, 2015): the arXiv records say only "accepted version" and "to appear in Astérisque"; the publisher's pages were not opened.

## Source issues

- none

## For the human reviewers

- none
