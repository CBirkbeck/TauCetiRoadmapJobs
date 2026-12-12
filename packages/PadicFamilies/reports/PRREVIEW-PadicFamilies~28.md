# Review of PadicFamilies (pull request #5337 at 7c3a59e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `7659f44`: accepted, no finding, no small correction and no format note. The three small corrections of the previous review are repaired: the supplier contracts again name AlgebraicModularFormsAndSerreWeights for §3.0 and §1.8a, the contract sentence for KatoEulerSystems names the same sections as the `*Needs:*` line of §4.0.3, and the description states the contracts change. One question is left for the human reviewers.

## Previous findings

- C01 — repaired: "AlgebraicModularFormsAndSerreWeights §R15.5A.2 supplies the classical higher-weight Galois attachment used in §3.0. Its R15.5 supplies the eigenvalue lifting used in §1.8a."
- C02 — repaired: "KatoEulerSystems §§0.0, 3a.3–3a.4, 4.2b, 4.4–4.4a and 7.3a supply the single-form modular zeta classes, moment and norm identities, explicit reciprocity, non-torsion, cyclotomic module structure, the cohomological bound and the ordinary Selmer bound with good periods."
- C03 — repaired: the description now says "PadicFamilies retains the classical representation inputs it still uses and adds PadicHodgeRegulators §8.8 for a check in §4.6."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contracts, new paragraph on AlgebraicModularFormsAndSerreWeights | uses in the layers against the entry | layers: line 1183 (R15.5), line 1962 (§R15.5A.2); entry: R15.5 and §R15.5A.2; numbering note there: R15.5 = Layer 5, R15.5A.2 = §6.2 | agree; §6.2 covers the Eisenstein case `ψ₁⊕ψ₂χ_cyc^(k−1)` that §3.0 uses | none |
| Contracts, sentence on KatoEulerSystems | sections named against the Needs line of §4.0.3 | contract: 0.0, 3a.3, 3a.4, 4.2b, 4.4, 4.4a, 7.3a; §§4.0.1–4.0.3: the same seven | agree | none |
| §4.0.3, citing paragraph and Check 1 (text unchanged; the cited §§4.2b, 4.4, 4.4a, 7.3a changed) | CM form; `p = 2` | §4.4 at this head: CM case assumes generic vanishing of `H²(T)[1/p]`; §4.4a: CM assumes that vanishing, the elliptic-unit bound and the span comparison; at 2 torsion-free and rank one only | "extra module and comparison hypotheses stated there" and "separate elliptic-unit hypotheses" remain true | none |
| KatoEulerSystems §4.2b as cited for non-torsion | sign components `±`; a nonzero annihilator | a nonzero element of a component vanishes at finitely many finite-order characters; infinitely many nonzero specializations per component, a nonzero Betti period chosen on each sign | states non-torsion on every component, as the contract says | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7659f44`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contracts (new paragraph) | AlgebraicModularFormsAndSerreWeights §R15.5A.2 | yes, on `main`: §6.2 "Classical eigenforms of weight at least two" | yes: continuous semisimple `ρ_{f,λ}` for weight `k ≥ 2`, Frobenius polynomial at good primes, Eisenstein case as a sum of characters | used by §3.0 |
| contracts (new paragraph) | AlgebraicModularFormsAndSerreWeights R15.5 | yes: Layer 5, §5.10 | yes: Deligne–Serre lifting of a mod-`ϖ` eigenvector of commuting operators on a finite free module over a DVR | used by §1.8a |
| contracts | KatoEulerSystems §0.0 | yes, at this head | yes: geometric classes, moments, norm relations | — |
| contracts | KatoEulerSystems §§3a.3–3a.4 | yes | yes: two-index reciprocity law; labelled classes and the eigenform formula | — |
| contracts | KatoEulerSystems §4.2b | yes | yes: non-torsion of the geometric zeta submodule | now also needs ModularSymbolsPadicLFunctions §0.2; no cycle |
| contracts | KatoEulerSystems §§4.4–4.4a | yes | yes: `H²` torsion, `H¹` torsion-free of rank one; length bound at height-one primes | CM hypotheses stated first |
| contracts | KatoEulerSystems §7.3a | yes | yes: ordinary Selmer bound with good periods, rational and integral, for admissible `(f,λ)` | — |

- Source locators checked against the text: 0. No seeded target falls in the changed passages and the diff changes no locator; the changed text cites supplier sections only.
- Library declarations opened: none; the change touches no Lean statement.
- Cross-roadmap citations resolved: 7 at this head (table above); AlgebraicModularFormsAndSerreWeights does not name PadicFamilies.
- Record: no layer or item removed, retitled or added since `7659f44`; against the merge base the only heading change is the retitled §4.0, which keeps its id and the anchor of its former title.
- Dependency check output: `depcheck: 35 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else; the file is unchanged since the previous review, so no probe was run.
- Changes outside the folder: only the seven other roadmap folders the pull request owns.
- The pull request's text read against this head: the retitling, the owner sections, the kept ids, the retained classical inputs and the added PadicHodgeRegulators §8.8 are as the head has them.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared. The single-form zeta classes, reciprocity and bounds are owned by KatoEulerSystems and the family bound by PadicFamilies §4.0.3. Four other open pull requests conflict with this one in `TauCetiRoadmap/KatoEulerSystems/README.md` or `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, none in this folder; the description states the order rule.

Source independence: 2 passages compared with 0 sources (changed passages only: the two contract sentences cite supplier sections and no source text), none shared; largest share of linked citations Bellaïche, 39; contents not compared (no layer added, removed or reordered).

Research link: Layer 4 states Ochiai's (2005) Euler-system bound for Hida's nearly ordinary deformations, built on Kato's (2004) zeta elements and explicit reciprocity law; the regulator is that of Kings–Loeffler–Zerbes (2017). From the README's citations, with Ochiai §2 and KLZ §8.2 read.

## Not verifiable

- Kato's Astérisque article (Theorems 12.4–12.5, §§15.12–15.17, §§17.1–17.5, cited for the bound kept in §4.0.3) is not among the texts held; the citation is unchanged from `main`.

Automatic checks set aside as false positives: the anchor line before the retitled heading of §4.0 was read as process residue; it keeps the link target of the former title, which is what a retitled heading should carry.

## Source issues

- none

## For the human reviewers

- Record: §§4.0.1–4.0.3 keep their ids and titles, but their statements now stand in KatoEulerSystems §§0.0, 3a, 4.2b, 4.4–4.4a and 7.3a and the sections here are citations (README lines 2293–2318). Whether that keeps the record of this roadmap is yours to decide.
