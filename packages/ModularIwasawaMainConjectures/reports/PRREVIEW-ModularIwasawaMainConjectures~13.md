# Review of ModularIwasawaMainConjectures (pull request #5337 at 1edf8c5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 61 lines changed since `7c3a59e`. Schneider's theorem (§3.9) now carries the CM hypothesis of §0.3(2) where it takes torsion of the Selmer dual, and the section that discharges it is named as a downstream consumer, not a supplier, so the previous finding is repaired; no finding remains. There are two small corrections and no format note, none blocking; one question for the author, and two facts are left for the human reviewers.

## C01 — The pinned Tau Ceti proves the rank-one coinvariant lemma of §0.8, which `Suggested.lean` still states with `sorry`

An implementer reading the Lean file is asked to prove `hasRankOneCoinvariants_of_unipotent`, which the library has. At the pin, `TauCeti/LinearAlgebra/End/Coinvariants.lean` defines `Module.End.HasRankOneCoinvariants u` as `Nonempty ((T ⧸ LinearMap.range (u - 1)) ≃ₗ[O] O)`, the body of the predicate defined here, and proves `Module.End.hasRankOneCoinvariants_of_primitive_unipotent`: over a commutative local ring, for a free module with `finrank O T = 2`, `(u - 1) ^ 2 = 0` and the range of `u - 1` not inside the maximal ideal times the module. The statement here is its case `T = Fin 2 → O` over a discrete valuation ring. (Decided by reading the two statements; the library module's object file is not built on this host, so the one-line deduction was not elaborated.) The progress log that the merge of main brought into the folder says the same.

Smallest repair: keep §0.8 as it stands and add after its statement the line ``*In Tau Ceti:* `Module.End.HasRankOneCoinvariants`, `Module.End.hasRankOneCoinvariants_of_primitive_unipotent`.``; take the sorried restatement out of `Suggested.lean`. The local predicate may stay for `ellipticImage_of_residual_surjective`, or that theorem may use the library's predicate by importing `TauCeti.LinearAlgebra.End.Coinvariants`.

## C02 — Untouched text: nine supplier contracts are still written as "must provide" gaps

Carried from the previous reviews; the change adds none and removes none. The README asks a supplier for a statement instead of citing one in nine places: modular-zeta-extensions and central-critical-specialization (KatoEulerSystems), signed-regulators (PadicHodgeRegulators), tate-twisted-components and central-critical-equality (AutomorphicCongruences), manin-period-comparison (GrossZagierAndArithmeticHeights), approximant-period-units and general-exceptional-zero-families (PadicFamilies), global-flat-duality (ArithmeticGaloisDuality). For each, the repair is to state the result in the supplier as a new section at the end of the layer named in the contract and cite it, or to state it here if it is special to this roadmap. Not blocking.

## Questions for the author

- Does §3.9 need the CM hypothesis at all? If a characteristic series of a non-torsion module is read as 0, then `ord_{T=0} f_E ≥ r` is trivial there and equality forces `f_E ≠ 0`; and in the direction from nondegeneracy, Schneider's Theorem 1 (p.336 of the cited paper, src18 line 320–322) gives torsion of the dual of the flat `H¹` for an ordinary abelian variety under nondegeneracy of his pairing on `H¹(o, T_p)`. I did not check that this pairing's nondegeneracy follows from the hypotheses of the equality case for the Galois Selmer group of §3.9, so this is a question, not a correction.

## Previous findings

- R01 — repaired: §3.9 reads "For a CM curve, assume the good-ordinary CM inputs of §0.3(2). The dual is Λ-torsion by §0.3(2) with these inputs for CM curves and by its elliptic clause for non-CM curves"; §8.7a of Part II moved to Downstream consumers.
- C01 — repaired: §0.3(2) reads "the rational cohomological bound and CM module structure of KatoEulerSystems §§4.4 and 7.2"; the *Needs:* line reads "with the hypothesis of its §7.2 in the CM case".
- C02 — repaired: "Results using KatoEulerSystems or AutomorphicCongruences take the inputs named in the supplier contracts."
- C03 — repaired: the description now says "§0.3(2) states admissibility and the CM cohomological input to ordinary Selmer torsion, and §3.9 carries that input for the CM case of Schneider's formula", and names the two suppliers.
- C04 — not repaired: the nine inherited contracts stand (C02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.9, torsion clause as restated, against §0.3(2) | y²=x³−x at p=5; 11a1 at p=7; 11a1 at p=11; a CM curve at a multiplicative prime | Level 32: #E(𝔽₅)=8, a₅=−2 unit, CM: hypothesis now assumed. 11a1, p=7: a₇=−2, non-CM, elliptic clause. p=11: split multiplicative, non-CM, elliptic clause. CM multiplicative: empty (potentially good) | Every case of §3.9 has a clause of §0.3(2) | None |
| §0.3(2), CM clause, against KatoEulerSystems §§4.4, 7.2, 7.3a | CM form of level 32 at p=5; non-CM admissible pair | §4.4 CM: assumes generic vanishing of `H²(T)[1/p]`; §7.2 CM: that and the elliptic-unit inequality; §7.3a: "bound of §7.2 in the CM case". README assumes the §7.2 bound and §4.4 structure | Agree | None |
| Downstream sentence: Part II §8.7a gives the unconditional CM instance of §3.9 | §8.7a text and *Needs:*; merge order | §8.7a: "includes the CM case of ModularIwasawaMainConjectures §0.3(2). At odd good ordinary primes this also discharges the CM input to its §3.9"; needs §0.3 here; later in the order | True, and stated as a consumer | None |
| §3.9 against Schneider Theorem 2′ (seeded target 3.9) | Hypotheses and locator | Source p.342: A ordinary, Sha(p) finite, ⟨,⟩_κ nondegenerate ⇒ m = rank A(k) and the leading-coefficient formula. README abelian statement: same three hypotheses | Agree; locator correct | None (question above) |
| `hasRankOneCoinvariants_of_unipotent` against the pinned library | T = Fin 2 → O, O a DVR | Library: local ring, free, finrank 2, (u−1)²=0, range ⊄ 𝔪T ⇒ predicate with the same body. Here: DVR, O², same two hypotheses | Special case of a pinned theorem | C01 |
| Overview line 15 | Preceding sentences | Names KatoEulerSystems and AutomorphicCongruences explicitly; both have contract subsections under the same names | Unambiguous | None |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7c3a59e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.3, statement | KatoEulerSystems §4.1 | yes, at this head | yes: admissible places and the CM boundary | — |
| §0.3, statement | KatoEulerSystems §§4.4 and 7.2 | yes | yes: CM module structure under generic degree-two vanishing; rational bound with the CM hypotheses | pointer now explicit |
| §0.3, *Needs:* | KatoEulerSystems §7.3a | yes | yes: torsion for admissible pairs, p ∤ N, unit a_p, §7.2 bound in the CM case | — |
| §0.3, *Needs:* | KatoEulerSystems §§7.4, 7.6 | yes | yes: elliptic divisibility; no finite submodule | unchanged items |
| §0.3, *Needs:* | SelmerIwasawaCohomology §§3.18–3.20, 3.21 | yes, on main | yes: headings 3.18–3.21 as cited | unchanged items |
| §3.9, comparison *Needs:* | NeronModelsAndSemistableAbelianVarieties Layers 1–2, §2.2 | yes | yes: Néron models; the component group | unchanged items |
| §3.9, comparison *Needs:* | SchemeAndStackFoundations §§2.1–2.2, 2.11 | yes | yes: site cohomology, Leray/Čech; Hilbert 90 and Kummer | unchanged items |
| §3.9, both *Needs:* | ArithmeticGaloisDuality D7.6; global flat duality | D7.6 yes; the flat duality is an inherited contract | D7.6 yes; the other is not stated there | C02 |
| §3.9, both *Needs:* | SelmerIwasawaCohomology §§2.8–2.8a, 2.12a, 3.3, 3.11, 3.15 | yes, all headings | yes: Greenberg condition, ordinary filtrations, Kummer/Sha, descent, restriction control, étale comparison | unchanged items |
| §3.9, both *Needs:* | PadicMeasuresIwasawaAlgebras §5.1; DirichletPadicLFunctions §0.6 | yes | yes: determinant lines; the Iwasawa logarithm (`IsIwasawaLog`, `localIwasawaLog`) | unchanged items |
| §3.9, statement *Needs:* | EllipticCurves Layer 4; PadicHodgeTheory §9.3 | yes | yes: reduction, Tate's algorithm, Tate curve; multiplicative reduction and `potentiallyMultiplicativeTwistReduction` | unchanged items |
| §3.9, statement and *Needs:* | §0.3 of this roadmap | yes | yes, with the CM inputs now assumed in §3.9 | repairs R01 |
| Downstream consumers | ModularIwasawaMainConjecturesPartII §8.7a | yes, at this head | yes: CM case of §0.3(2) and the CM input of §3.9 | consumer, not supplier |
| Contract paragraph, KatoEulerSystems | KatoEulerSystems §§0.0, 3a.3–3a.4, 4.4a, 7.3a | yes | yes, as in the previous review | sentence on Part II removed |

- Source locators checked against the text: Schneider Theorem 2′, p.342 (src18 line 535–536) and Theorem 1 (src18 line 320–322), for §3.9, the one seeded target in a changed passage; the other fourteen seeded targets are untouched.
- Library declarations opened at the pin: `Module.End.HasRankOneCoinvariants` and `Module.End.hasRankOneCoinvariants_of_primitive_unipotent` in `TauCeti/LinearAlgebra/End/Coinvariants.lean`.
- Cross-roadmap citations resolved: 14 rows above; KatoEulerSystems and ModularIwasawaMainConjecturesPartII at this head, the others on main.
- Record: 0 layers removed, retitled or added; 7 layers at the merge base, all kept; no Lean declaration changed. The progress log and status file new to the folder since `7c3a59e` are main's generated files, identical to main.
- Dependency check: `depcheck: 35 roadmaps, 164 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all pass; nine inherited supplier gaps (C02). No file changes outside the pull request's nine roadmap folders. One other open pull request touches this roadmap (a tree-wide marking of core roadmaps) and merges cleanly with this head.
- Elaboration of `TauCetiRoadmap/ModularIwasawaMainConjectures/Suggested.lean`: three `declaration uses sorry` warnings (lines 53, 68, 87), nothing else; the file is unchanged, and its four elaborated signatures were compared with §§0.8, 3.6 and 3.7 (no binder lost).
- Pull request text: the sentences on this folder agree with the head.

Overlap check: read KatoEulerSystems (at this head), AutomorphicCongruences (main) and ModularIwasawaMainConjecturesPartII (main and this head); nothing shared: KatoEulerSystems owns the single-form bounds, AutomorphicCongruences the reverse bounds, Part II the CM instances, now cited as a consumer.

Source independence: changed passages only; 4 changed passages compared with 3 texts (Schneider Theorems 1 and 2′, Kato Theorem 17.4, KatoEulerSystems §§4.4, 7.2 and 7.3a), none shared; largest share FW, 32 of 181 linked locators (count of an earlier full review, locators unchanged); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 transport the cyclotomic main conjectures of Skinner–Urban (2014), Fouquet–Wan (2022) and Burungale–Castella–Skinner (2025) for modular forms and elliptic curves, with Kato's (2004) Euler-system divisibility as the other inclusion; Schneider's leading-term theorem (1985) and p-adic BSD consequences build on them. Rests on the README overview and Kato §§12, 17.

## Not verifiable

- Nothing in the change. BSDGP, Kobayashi, Silverman and GS stay settled as uncertified, Serre and Jones as waived; no source was requested.
- The deduction of the Lean statement of C01 from the library theorem was read, not elaborated: the library module's object file is not built on this host.

## Source issues

- none

## For the human reviewers

- The merge order lists PadicFamilies before KatoEulerSystems; at this head PadicFamilies §§4.0.1–4.0.3 take their single-form inputs from KatoEulerSystems, reversing that supply. The dependency check reports no problem for either roadmap.
- Not tested: source independence was checked on the changed passages only; the wording and arrangement comparisons of the earlier full reviews were not repeated.
