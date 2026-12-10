# Review of FunctionSpacesOnDomainsAndBoundaries (pull request #4808 at 5a6667a)

**Verdict:** accepted

**Summary.** Accepted: the change follows the new pins correctly. The local copy of the Gagliardo energy is gone and every statement now uses `TauCeti.slobodeckijEnergy`, whose body at the pin is the one the copy had; the renamed Rellich theorem, the moved file of `IteratedGradient` and the ten new `#check` lines all resolve, and `Suggested.lean` elaborates with `sorry` as its only warning. No finding; three small corrections (the reason the module docstring gives for leaving Layer 7 out, two counts in the description, and the theorems still cited by a chapter only), no format note, one question. The books cited most could still not be read, which is left to the human reviewers.

## C01 — The module docstring gives a reason for leaving out Layer 7 that the pin no longer supports

The docstring of `TauCetiRoadmap/FunctionSpacesOnDomainsAndBoundaries/Suggested.lean` (line 70) says of the interpolation identities of Layer 7 and §8.2 that "they need the spaces `W^{s,p}(Ω)` as Banach spaces, which this file states as sets", and the description repeats it. A reader concludes that a carrier is missing, and for `0 < s < 1` none is: the README's own §1.1 names `TauCeti.FractionalSobolev ℝ ℝ (volume.restrict Ω) s p`, a Banach space at the pin, and the file now imports it. I checked it by writing the last sentence of §7.2's real method, `(L^p(Ω), W^{1,p}(Ω))_{s,p} = W^{s,p}(Ω)` with equivalent norms, on a copy of the file: a couple with `embed₀ := ContinuousLinearMap.id ℝ _` and `embed₁ := Wkp.valueL 1` (injective by `Wkp.valueL_injective`), and then `∃ e : (couple).KMethodSpace s p ≃L[ℝ] FractionalSobolev ℝ ℝ (volume.restrict ↑Ω) s p, ∀ u, FractionalSobolev.toLp ℝ ℝ _ s p (e u) = (couple).sumSpaceEmbed (KMethodSpace.toSum u)` elaborates with no further hypothesis.

What the headline identities themselves lack is something else: the right-hand sides `B^s_{p,q}(Ω)` and `H^{s,p}(Ω)` are restriction spaces, which the file does not have (as the docstring says for §7.3 and Layer 9), and `TauCeti.CompatibleCouple.ComplexMethodSpace` asks for `NormedSpace ℂ` endpoints while `Wkp` and `W1p0` are real, so `[L², H¹₀]_s` cannot be formed from them. The smallest change is to give those two reasons in the docstring and the description. The author may also wish to state the case `0 < s < 1` above as a partial form, as the file does elsewhere; that is an offer, not a requirement.

## C02 — Two counts in the description describe the file before this change

The description says "`Suggested.lean` imports seventeen Tau Ceti modules" and "defines 12 objects (the Gagliardo energy, the fractional spaces on domains, …)". At this head the file imports 23 Tau Ceti modules (the six added are the fractional spaces, the trace at `p = ∞`, Besov spaces and the three interpolation files), and it no longer defines the Gagliardo energy: its definitions are `Ambient` and eleven others. The text that would be right: "imports twenty-three Tau Ceti modules (…, the fractional Sobolev space, the trace at `p = ∞`, Besov spaces and the interpolation methods), defines 11 objects (the fractional spaces on domains, …)".

## C03 — Several theorems are still cited by an author, a year or a chapter only

Unchanged from the previous review. The principal results of §8.4 ("Lions–Magenes I, Chapter 2"), §9.2 (Rychkov 1999), §9.4 ("McLean, Chapter 3"), §9.5 (Jonsson–Wallin 1984; Jerison–Kenig 1995), §10.1 and §10.2 (Jones 1981) and §10.3 (Maz'ya–Poborchi, no place at all), and the second citations of §3.1 and §3.2 ("Nečas, Chapter 2"; "Leoni, Chapter 18"), cannot be found in their sources without reading a chapter or a whole article. Each needs the theorem or section number from the text; I could not read these texts, so I cannot supply the numbers.

## Questions for the author

- §10.2 allows a disconnected `Ω` whose components have diameter at least `r`. Is that Jones' own hypothesis (his radius of `Ω`), or an extension of his theorem for connected domains? The article could again not be read from here.

## Previous findings

- C01 — not repaired: §8.4 still reads "Lions–Magenes I, Chapter 2", §9.4 "McLean, Chapter 3", §10.3 names Maz'ya–Poborchi with no place; the change does not touch these citations (C03 of this report).
- Question on §10.2 — open: the text is unchanged and the article is still unreadable here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions and §1.1, Gagliardo energy now `TauCeti.slobodeckijEnergy` | removed local body against Tau Ceti at `f98bd9c`; binders | both: `∫⁻ z, ‖f z.1 − f z.2‖ₑ^p.toReal / ‖z.1 − z.2‖ₑ^(finrank ℝ E + s·p.toReal) ∂μ.prod μ`; same instance binders, no extra hypothesis | equal | none |
| The 9 theorems and 2 definitions that use the energy | elaboration with the local definition removed and `open TauCeti` | each occurrence resolves to `TauCeti.slobodeckijEnergy`; 34 `sorry` warnings, no error, as before | unchanged statements | none |
| §4.2 route, Rellich's theorem under its new name | `W1p.isCompactOperator_value_of_isLipschitzDomainWith` at the pin | `(↑Ω).IsLipschitzDomainWith L → IsBounded ↑Ω → IsCompactOperator ⇑W1p.value`, `[Fact (1 ≤ p)]`; covers `1 < p < ∞` of §4.2 | true | none |
| §7.2, `(L^p(Ω), W^{1,p}(Ω))_{s,p} = W^{s,p}(Ω)`, statability | scratch statement with `CompatibleCouple`, `KMethodSpace`, `FractionalSobolev` | elaborates with `Fact (1 ≤ p)` only; `ComplexMethodSpace` needs `NormedSpace ℂ`, `Wkp` is real | statable for `0 < s < 1`, real method | C01 |
| Contracts, NoncommutativeIntegration's methods in Tau Ceti | the six names, `#check` | `CompatibleCouple` (two injective continuous maps into `V`), `kFunctional` (infimum of `‖x₀‖ + t‖x₁‖`), `KMethodSpace`, `ComplexMethodSpace`, both retract lemmas present | true | none |
| Contracts, pins | the manifest | Tau Ceti `f98bd9c3c20…`, Mathlib `9a422c5b43…`; README says `f98bd9c` and `9a422c5` | equal | none |

The rows for the untouched statements stand as in the previous review, of `29f3e74`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §1.1, contracts | OperatorsOnBochnerSpaces §6.3 | yes, on main | yes: the energy for `0 < s < 1`, `1 ≤ p < ∞`, dependence on the class only, completeness under `‖f‖ₚ + [f]_{s,p}` | Tau Ceti: `TauCeti.slobodeckijEnergy`, `TauCeti.FractionalSobolev` |
| §4.2, contracts | PDE §1.6 | yes, on main | yes: Lipschitz domains, trace, extension and Rellich's theorem | Tau Ceti: `W1p.frontierTraceTop` exists at the pin |
| contracts | PDE §7.2 | yes, on main | yes: `B^s_{p,q}(ℝ^d)` for real `s`, `1 ≤ p, q ≤ ∞` | Tau Ceti: `TemperedDistribution.MemBesov` |
| contracts | NoncommutativeIntegration §2.2, §2.3, §2.4 | yes, on main | yes: couples with sum and intersection, the complex method, the real method with interpolation of operators | six Tau Ceti names resolve |

- Source locators checked against the text: 0; the changed passages carry no source locator, and the sampled sections that fall in them (§1.1, §4.2 by its route) changed only in library names.
- Library declarations opened at the pin `f98bd9c`: `TauCeti/Analysis/Sobolev/Fractional/Basic.lean` (`slobodeckijEnergy`, `FractionalSobolev`, `FractionalSobolev.toLp`), `TauCeti/Analysis/Normed/Interpolation/CompatibleCouple.lean`, `RealMethod/Basic.lean`, `ComplexMethod/Basic.lean`, `KFunctional.lean`, `TauCeti/Analysis/Sobolev/Wkp/Basic.lean` (`Wkp.valueL_injective`), `TauCeti/Analysis/Calculus/IteratedGradient/Basic.lean`, `TauCeti/Analysis/FunctionalSpaces/BesovSpace/Basic.lean`; every file path of the Mathlib and Tau Ceti contracts exists at the pins.
- Cross-roadmap citations resolved: 4 rows above, all on main.
- Dependency check: `depcheck: 31 roadmaps, 143 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates with 34 `sorry` warnings and nothing else; all 64 `#check` lines resolve. No statement's elaborated type changed except by the namespace of the energy.
- One-statement probe: the scratch statement of C01 elaborated; no declaration of the file was altered.
- Pull request text: title and suppliers agree with the head; the two counts of C02 and the reason of C01 do not. The pull request changes no file outside the folder.

Overlap check: read PDE, ClassicalApproximationSpaces, SobolevPolynomialApproximation; the compact embedding `W^{k+1,p}(Ω) → W^{k,p}(Ω)`, composition with `C^k` diffeomorphisms, density on star-shaped domains and the Bramble–Hilbert lemma are owned by SobolevPolynomialApproximation and are cited, not restated; nothing else shared. No other open pull request changes this roadmap or drops an id it cites. With the local `slobodeckijEnergy` removed, no declaration of the file shares a name or a body with the pinned Tau Ceti.

Source independence: changed passages only; 3 passages compared (the Conventions entry, the §1.1 sentence and the module docstring) with 1 source (Di Nezza–Palatucci–Valdinoci, §2), none shared; largest share Di Nezza–Palatucci–Valdinoci, 12 of about 40 numbered locators; contents not compared again, since the change adds, removes and reorders no layer. The books of Grisvard and Stein, next in share, could not be read.

Research link: Layers 9 and 10 state the extension theorems of Jones (1981) and Rychkov (1999) and the Besov trace theorem used by Jerison–Kenig (1995) for the inhomogeneous Dirichlet problem on Lipschitz domains; GalerkinMethodsAndLagrangeFiniteElements lists fractional spaces on domains as what its estimates lack. Rests on the README's references and scope section.

## Not verifiable

- Jones 1981 (§10.1, §10.2, in the sample and in the question above) and McShane 1934: the cached copies hold only the publisher's refusal page, not the articles.
- Grisvard, Stein (Chapter VI), Triebel 1978, Adams–Fournier, Leoni, Nečas, McLean, Lions–Magenes, Maz'ya–Poborchi, Rychkov 1999, Jonsson–Wallin 1984, Jerison–Kenig 1995: books or paywalled; not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Grisvard's and Stein's books, second and third in share of the locators, and every other book cited, could not be read; wording and arrangement were compared only with Di Nezza–Palatucci–Valdinoci and Gagliardo. Layer 6 treats Whitney cubes, the regularized distance, the function `ψ`, special and then general domains, the order of Stein's Chapter VI, §1 to §3.
- **Licence.** The description of the pull request says that the theorem, section and page numbers cited from books and papers were not checked against the sources by the author.
- **Scope.** The supplier EllipticSystemsAndElasticity §7.1 is still an open pull request; the description names it as a dependency.
