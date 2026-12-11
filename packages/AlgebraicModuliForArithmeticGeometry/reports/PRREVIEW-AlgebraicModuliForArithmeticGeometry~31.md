# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of 34 changed lines since `1aad0c0`. The change repoints seventeen citations of SchemeAndStackFoundations from §1.17 (Artin's bootstrap) and §1.2 (fppf descent of algebraic spaces) to §1.14a, where the supplier now states both; every repointed citation resolves and states what is used, with hypotheses that cover the use, and the citations rightly left on §1.2 and §1.17 still name what they use. Accepted with no finding; two small corrections on the pull request's text and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — The description does not say that #5289 also adds a §7.10.3 to this roadmap, on another subject

A reader of the description learns that this pull request adds §7.10.3 (smooth charts through rational points) and §7.10.4 at the end of Layer 7. At its head #5289 appends a different §7.10.3 (flatness of the Picard space) at the same place, and the two heads conflict in this README; after either merges, the id §7.10.3 names the other's section.

The second to merge renumbers its addition and its citations. A sentence in the description would say so, for example: "AlgebraicModuliForArithmeticGeometry is also edited by #5289, which adds a §7.10.3 on another subject at the end of Layer 7; whichever of the two merges second takes the next free id for its unit and its citations follow."

## C02 — The title counts 105 closed declarations and the description 111

The title reads "Close 105 declared supplier gaps", while the description's first paragraph says "closes 111 of these declarations" and its bullets add up to that figure (95 that become citations and 16 closed by statements of the consumer). One of the two is from an earlier head; make the title and the first paragraph give the same number.

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.3, *Needs:* line (line 9479) and Layer 7 Dependencies (line 9525): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is now "Categorical and geometric quotients" alone; algebraic stacks begin at §1.18, and the route of §7.10.3 forms no quotient. "§§1.18–1.23" would match the gloss.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- C01 (the description does not mention #5289's §7.10.3) — not repaired: the description as quoted still names only this pull request's §7.10.3; #5289 still conflicts in this README. Carried as C01.
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §3.4 `finiteSourceEtaleSections`, bootstrap now cited at §1.14a | étale cover by sections of a separated atlas `W′`; `Z=U`, `p=id` | Stacks 04S6(3): `U` a space, map representable by spaces, surjective, flat, lfp; étale ⇒ flat+lfp. `p=id`: section sheaf is `W`, cover `W′→W` | Hypotheses covered; none |
| §3.5 `polarizedDescentComparison`, descent of the space now at §1.14a | fppf `S′→S`, `Y′` proper f.p.; identity cover | Stacks 0ADV(2): effective when `Y_i→X_i` finite type; proper f.p. ⇒ finite type, no countability needed. Identity cover: `Y=Y′` | Covered; none |
| §3.5 `finiteModuliDescentComparison` | finite locally free `G′/S′`, fppf cover | finite ⇒ finite type, 0ADV(2) applies; comparison with ModularCurves 0E by full faithfulness | Covered; none |
| §7.10.3, Galois descent now at §1.14a | `Spec k′→Spec k`, `k=F_q`, `k′=F_{q^n}`; `k′=k` | one-member cover: index set of size 1, countable, 0ADV(1); `k′=k`: `Γ` trivial, one factor, `W=V` and the datum is the identity | Covered; none |
| §7.3 (two *Needs:* lines), étale locality of algebraicity on the base | étale cover `B′→B` | first clause of `spaceFppfDescent` (Stacks 04SK): étale coverings are fppf coverings | Covered; none |
| §7.3 `universalFlatteningProperSupport`, left on §1.2 | monomorphism of finite presentation `Y′→Y` | separated, locally quasi-finite, lft: the class of `quasiFiniteDescent`, which is what §1.2 now states alone | Correctly not repointed; none |
| §5.3 rigidification, left on §1.17 | fppf quotient sheaf `Isom_X(x,y)/G_x` | §1.17 states quotients; no bootstrap in the route | Correctly not repointed; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `1aad0c0`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.4 (`finiteSourceEtaleSections`) | SchemeAndStackFoundations §1.14a | yes, at this head and on `main` | yes: `artinBootstrap` | |
| §3.4 (`finiteSourceEtaleSections`) | SchemeAndStackFoundations §§1.4, 1.8, Layer 1 | yes | yes: category of spaces, étale-local properties | unchanged items |
| §3.4 (`relativeHom_algebraicity`) | SchemeAndStackFoundations §1.14a, §1.8 | yes | yes: `artinBootstrap`, fibre products | |
| §3.4 (`relativeHom_algebraicity`) | ReductiveGroupsPartII RG2.0a.1 | yes | yes: Weil restriction functor and representing algebra | unchanged item |
| §3.5 (`polarizedDescentComparison`) | SchemeAndStackFoundations §1.14a | yes | yes: `spaceFppfDescent`, finite-type clause | |
| §3.5 (`polarizedDescentComparison`) | SchemeAndStackFoundations §§1.4, 1.8, 1.9, 1.11; ModularCurves §0E; StableReduction Layer 2 | yes (0E is ModularCurves Layer 0.5 by its own table) | yes | unchanged items |
| §3.5 (`finiteModuliDescentComparison`) | SchemeAndStackFoundations §1.14a; ModularCurves §0E | yes | yes: `spaceFppfDescent` | |
| §3.5 (`affineRestrictionComparison`, and the Layer 3 Dependencies line) | ReductiveGroupsPartII RG2.0a.1 | yes, on `main` and at this head | yes: *weil-restriction-representing-algebra* (`Hom_k(Res A', R) ≅ Hom_{k'}(A', k' ⊗_k R)` for `k → k'` finite locally free, any `A'`) and *weil-restriction-base-change* | unchanged items |
| Layer 3 Dependencies | SchemeAndStackFoundations §1.1, §§1.2–1.11, §1.14a | yes | yes | |
| §5.3 (`FiniteCorrespondence.fpqc_descent`) | SchemeAndStackFoundations §§1.1, 1.2, 1.14a, 1.19, 1.22 | yes | yes: module descent, descent of quasi-finite morphisms and of spaces, representable legs, modules on stacks | |
| §7.1 (`artin_space_criterion`) | SchemeAndStackFoundations §4.4, §§1.3, 1.8, 1.14a | yes | yes: Schlessinger, diagonals, lfp, `artinBootstrap` | |
| §7.3 (base change of `Coh`) | SchemeAndStackFoundations §0.9, §§1.2–1.6, 1.14a, 1.18–1.20 | yes | yes: `noetherian_approximation`, `finite_presentation_limits` named in §0.9 | |
| §7.3 (`RaynaudNStar` and the degree-one divisor criterion) | StableReduction Layer 2 | yes, on `main` (unchanged by this pull request) | yes: §2.1, coherent cohomology of proper flat families and cohomology and base change, used for `O_S ≅ f_*O_X` | unchanged items |
| §7.3 (Quot/Hom representability) | SchemeAndStackFoundations §0.9, §§1.1, 1.14a, 1.8 | yes | yes | |
| §7.10.3 | SchemeAndStackFoundations §0.8 (`quasi_sections`), §1.14a (`spaceFppfDescent`), §§1.6–1.9, §§1.17–1.23 | yes | yes; §1.17 itself is not used (N02) | |
| Layer 7 Dependencies | SchemeAndStackFoundations §0.8, §1.14a, §§1.3, 1.6–1.9, §§1.17–1.23 | yes | yes | N02 |

- **Changed passages.** 17 lines of README.md, all citations of SchemeAndStackFoundations: 14 arrive through the merge of `main`, where the supplier moved Artin's bootstrap and `spaceFppfDescent` to its §1.14a, and 3 are this pull request's own (§7.10.3 route and *Needs:* line, Layer 7 Dependencies). No statement, Check or Lean declaration changed; `Suggested.lean` is unchanged.
- **Completeness of the repointing.** Every remaining mention of §1.2 and §1.17 in the README read (lines 1668, 8266, 8462, 8923, 8937, 9479, 9525 and the supplier-contract ranges): none still means the bootstrap or descent of algebraic spaces.
- **Seeded sample.** §3.4 and §3.5 fall in the changed passages: their supplier citations are in the table; of their source locators, Stacks 05XD (Lemma 76.49.6) and 0ADT (Lemma 74.23.1) were read at the tag and support the routes as written. The other thirteen sampled targets are untouched; the README flags no locator as unverified.
- **Source locators checked against the text:** 4 Stacks tags read at stacks.math.columbia.edu (04S6 Theorem 80.10.1, 0ADV Lemma 80.11.3, 05XD, 0ADT).
- **Library declarations opened at the pin:** `Mathlib/AlgebraicGeometry/PullbackCarrier.lean` (namespace `AlgebraicGeometry.Scheme.Pullback`, for N01).
- **Cross-roadmap citations resolved:** SchemeAndStackFoundations §§0.8, 0.9, 1.1, 1.2, 1.3, 1.4, 1.8, 1.9, 1.11, 1.14a, 1.17–1.23, 4.4 at this head, and §§1.2, 1.14a, 1.17 on `main`; ReductiveGroupsPartII RG2.0a.1; ModularCurves 0E; StableReduction Layer 2.
- **Automatic checks and elaboration.** Every check passed. Dependency check: `depcheck: 28 roadmaps, 120 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.
- **Record and the pull request's text.** Against the merge base: 0 headings removed, 2 added (§§7.10.3–7.10.4), 9 layers kept, no Lean declaration changed; nothing changed outside the roadmap folders the pull request owns. The description's sentence on this folder now reads "§0.8 (quasi-sections) and §1.14a (descent of algebraic spaces)", which agrees with the head; omissions: C01, C02.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero (on `main`) and SchemeAndStackFoundations at its open heads as the previous review did; nothing shared. The change moves no ownership: Artin's bootstrap and fppf descent of algebraic spaces stay SchemeAndStackFoundations' (§1.14a), cited here. No open pull request drops an id this roadmap cites or cites an id it drops; #5289 adds another §7.10.3 (C01: the second to merge renumbers its addition and its citations).

Source independence: changed passages only; the change alters section numbers inside citations and adds no prose, so 0 passages to compare; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.3 does not cite it.
- The description beyond the quoted cut: read only as far as it was quoted; whether a later passage mentions #5289 could not be seen (C01).
- Stacks tags 05XQ, 05XR, 04QH of §3.4 and 0D3C of §3.5 were not reopened: the change does not touch them.

## Source issues

- none

## For the human reviewers

- none
