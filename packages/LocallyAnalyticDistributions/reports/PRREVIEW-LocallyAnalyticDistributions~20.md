# Review of LocallyAnalyticDistributions (pull request #7285 at c60d14a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `d021023`. The five rewritten sentences (the Dependencies paragraphs of Layers 1 to 4 and the first paragraph of the downstream consumers) were checked against every `*Needs:*` line of the layers they summarise, against the headings of each roadmap they cite and against the consumers' own citations; no statement, target, source or Lean declaration changes, and nothing in them is a finding. Accepted, with three small corrections (one about untouched text) and no format note; nothing is left for a human to decide.

## C01 — Three of the new Dependencies paragraphs do not list the sections their layer's Needs lines cite

The paragraphs now claim to name the sections used, so a reader takes an absent section as unused and a listed one as used. Read against the Needs lines of each layer:

- Layer 1 (line 872) lists `§§0.1 and 0.3`, but the external product of distributions in §1.3 (line 767) needs "§0.3 analytic tensors and §0.0 projective limits". §0.0 is missing; the paragraph on `main` covered it by saying "Layer 0".
- Layer 2 (line 1119) lists `§§1.1 and 1.4`. The only Layer 1 section a Needs line of Layer 2 cites is §1.4 (lines 1021 and 1111); the Amice inputs of §2.1 are cited from PadicFunctionalAnalysis §4.7 and PadicMeasuresIwasawaAlgebras §2.5.
- Layer 3 (line 1329) lists `§§1.1–1.4`. Its Needs lines cite §1.2 (line 1154) and §1.3 (lines 1261, 1273, 1277, 1281) only.

The smallest change: add §0.0 to the Layer 1 paragraph (`§§0.0, 0.1 and 0.3`), and either reduce the other two to `§1.4` and `§§1.2 and 1.3`, or add the missing Needs items to the targets that do use §1.1 or §1.4. The Layer 4 paragraph agrees with its Needs lines (§0.0, §0.3, §1.3, §3.3; the one mention of §0.1, at line 2209, is inside a Check).

## C02 — The consumer sentence gives Dirichlet p-adic L-functions sections that DirichletPadicLFunctions does not cite

The rewritten sentence (line 2520) says Dirichlet p-adic L-functions consume "branches, logarithms and poles, §§1.4–1.5, 3.2 and 3.4". DirichletPadicLFunctions cites this roadmap for `§§1.1–1.2` and `§§1.1–1.4`, and its scope names `§§0.1–0.3, 1.1–1.4 and 3.1–3.2`; it never cites §1.5 or §3.4. The other consumers in the sentence agree with the citing roadmaps as far as they go (ModularSymbolsPadicLFunctions cites §§2.1, 2.3, 4.1, 4.7–4.8, 4.15–4.16; ColemanIntegration §§1.2 and 1.5; PadicFamilies §§4.14–4.16). If the sentence is meant to record what the consumer uses, `§§1.1–1.4 and 3.1–3.2` would be right; if it names where the subject's tools live, it could say so.

## C03 — Untouched text: README §4.16, line 2364, cites CompactOperators' sections without the roadmap's name

The Needs line reads "CompactOperators §1.5 and §1.7 (…), §4.1–§4.3 (finite fibre slope bands and field factorization), §3.4 (Riesz decomposition from coprime factors)". The last two are CompactOperators §§4.1–4.3 (*Reading the Fredholm polygon*, *Slopes and eigenvalues*, *Finite-slope projectors*) and its §3.4 (*Coprime polynomial factors and Riesz–Coleman decomposition*), but with no name before them they read as this roadmap's own §§4.1–4.3 and §3.4, which are about other things. The change does not touch this line. For a separate pull request: write `CompactOperators §§1.5, 1.7, 3.4 and 4.1–4.3`. The Layer 4 Dependencies paragraph then needs `CompactOperators Layers 0–4`, since it carries over from `main` "Layers 0–3" while §4.16 uses CompactOperators' Layer 4.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1, cited by the new Layer 1–3 paragraphs: the Amice transform of `δ_a` is `(1+T)^a` (Layer 1 Examples) | a = 0, 1; general a ∈ ℤ_p | coefficient n is δ_a(binom(x,n)) = binom(a,n); a=0: 1; a=1: 1+T; general: Σ binom(a,n)T^n = (1+T)^a | holds | none |
| §4.15 Check at line 2209, cited through the Layer 4 paragraph's §3.3 and §0.0 | t = √2 over ℚ_2(√2), h = 1, 2 | (1+√2)²−1 = 2(1+√2), norm 1/2 = 2^(−1/(2−1)), boundary; (1+√2)⁴−1 = 4(4+3√2), norm 2^(−5/2) ≤ 1/4 < 1/2 | holds; §0.1 used by the Check only | none |
| Layer 1 Dependencies: own sections `§§0.1, 0.3` | all Needs lines of §§1.1–1.5 | cited: §0.0 (line 767), §0.1 (852), §0.3 (752–860) | §0.0 missing | C01 |
| Layer 2 Dependencies: `§0.3; §§1.1, 1.4` | all Needs lines of §§2.1–2.3 | cited: §0.3 (935, 999, 1070), §1.4 (1021, 1111); §1.1: 0 citations | §1.1 not cited | C01 |
| Layer 3 Dependencies: `§§1.1–1.4; §0.3` | all Needs lines of §§3.1–3.4 | cited: §0.3 (1233–1291), §1.2 (1154), §1.3 (1261–1281); §1.1, §1.4, Layer 2: 0 citations | two sections not cited; dropping Layer 2 is right | C01 |
| Layer 4 Dependencies: `§§0.0, 0.3; §1.3; §3.3` | all Needs lines of §§4.1–4.17 | cited: §0.0 (2195), §0.3 (2079–2235), §1.3 (2211), §3.3 (2195); Layer 2: 0 | agrees | none |
| Downstream consumers sentence | each named consumer's citations at this head | see C02; Dirichlet: cites 1.1–1.4, 3.1–3.2 against stated 1.4–1.5, 3.2, 3.4 | one mismatch | C02 |

Supplier citations on the changed lines (each carried over from `main`; the change rewrote only the own-section parts):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies | RestrictedPowerSeries §§7.1 and 2.1 | yes: *Series on an open disc*; *Evaluation and its universal property* | yes | on main |
| Layer 1 Dependencies | PadicMeasuresIwasawaAlgebras Layer 2 and §3.1 | yes: *Mahler–Amice theory for bounded measures*; *Pseudo-measures and admissible evaluation* | yes | on main |
| Layer 1 Dependencies | PadicFunctionalAnalysis §4.7 | yes: *Algebraic distributions and quantitative Amice transform* | yes | on main |
| Layer 1 Dependencies | PadicLocalLanglandsForGL2Qp §0.1 | yes: *Locally analytic functions, distributions and Banach duality* | yes | on main |
| Layer 2 Dependencies | PadicMeasuresIwasawaAlgebras Layers 0 and 2 | yes | yes | on main |
| Layer 3 Dependencies | PhiGammaModulesAndIwasawaCohomology §§2.7, 2.8 | yes: *Compact character spaces and scalar Mellin coordinates*; *Relative analytic Γ rings* | yes | on main; also revised in this pull request |
| Layer 3 Dependencies | PadicMeasuresIwasawaAlgebras §3a.1 and §3.1 | yes: *The character space of ℤ_pˣ and its functions* | yes | on main |
| Layer 3 Dependencies | AdicSpaces §0.5 and §§5.1, 5.3 | yes: *Restricted series over Tate rings*; *Open and closed subspaces*; *Gluing* | yes | completed roadmap on main |
| Layer 3 Dependencies | AdicSpacesPartII §§R1.1, R1.7 | yes: *affinoid subdomains and rigid-analytic spaces*; *rigid–adic comparison* | yes | on main |
| Layer 4 Dependencies | PadicFunctionalAnalysis §1.4, §2.1–§2.2, §2.6 | yes: *Finite Banach modules*; *The native model space*; *Bases and property (Pr)*; *Matrices and finite coordinates* | yes | on main |
| Layer 4 Dependencies | CompactOperators Layers 0–3 | yes | yes, short of its Layer 4 | C03 |
| Layer 4 Dependencies | RestrictedPowerSeries §§1.1, 2.1, 2.3 and 7.2 | yes: *Norms, completeness and approximation*; *Derivatives and Hasse derivatives*; *Entire series and polynomial division* | yes | on main |
| Layer 4 Dependencies | RigidAnalyticGeometry §7.2 | yes: *Numerical slopes as a shared analysis interface* | yes | on main |
| Layer 4 Dependencies | AdicSpacesPartIII §R3.6 and §R3.4 | yes: *the sheaf of continuous differentials and Kiehl's proper mapping theorem*; *quasi-Stein spaces* | yes | on main |
| Layer 4 Dependencies | ReductiveGroups Layers 4 and 7; ReductiveGroupsPartII §RG2.1.2 | yes: *Jordan decomposition, diagonalizable groups, tori*; *structure theory*; *root data in a group and their valuations* | yes | on main |

- Source locators checked against the text: 0. The changed sentences hold none, and none of the fifteen sampled targets lies in a changed or affected passage.
- Library declarations opened at the pin: 0 new; the Mathlib and Tau Ceti names on the changed lines are unchanged from `main`.
- Cross-roadmap citations resolved: 32 section or layer headings in 12 roadmaps, each on `main`; own-section citations: 219 Needs lines read for Layers 0 to 4.
- Record against the merge base: 0 headings, layers or Lean declarations removed, retitled or added; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/LocallyAnalyticDistributions/Suggested.lean`: four `sorry` warnings, nothing else; no `set_option`, no `lemma`.
- Files outside the folder: the seven sibling roadmap READMEs of this pull request, each reviewed separately; nothing else changes. `metadata.toml` has `core = true`.
- The pull request's text: "The curve-tower roadmap still cites that comparison explicitly" holds (ProetaleCohomologyOfPAdicCurvesAndTowers cites §0.CR.6.6); the title and the rest of the description agree with the head, apart from "match the individual targets" in the sense of C01.

Overlap check: read CompactOperators, PadicFunctionalAnalysis, RestrictedPowerSeries; nothing shared (the change adds no object, and no other open pull request changes this roadmap).

Source independence: changed passages only: the 5 changed sentences are lists of sections and consumers with no source locator and no prose taken from a source, so 0 passages were compared with 0 sources; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap supplies the Amice and Mellin transforms, admissible distributions and Fredholm theory in families behind non-ordinary p-adic L-functions and eigenvarieties (Colmez 2010; Pollack–Stevens 2011; Coleman 1997; Buzzard 2006; Urban 2011); this rests on the README's summary, consumers and references.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes as a revision; headline sources as the README lists them, venues not checked again: Colmez, Astérisque 330 (2010); Coleman, Invent. Math. 127 (1997); Serre, Publ. Math. IHÉS 12 (1962); Urban, Ann. of Math. 174 (2011).

## Not verifiable

- The description's counts of prerequisite units (1,295 to 463 for ModularSymbolsPadicLFunctions §2.2; 1,391 to 952 for PadicDifferentialEquationsAndRigidCohomology §RD.5.31): the transitive closure of the section graph was not recomputed.
- Ownership against open pull requests was checked only through the overlap listing and the three closest roadmaps on main; the change adds no object to own.

## Source issues

- none

## For the human reviewers

- none
