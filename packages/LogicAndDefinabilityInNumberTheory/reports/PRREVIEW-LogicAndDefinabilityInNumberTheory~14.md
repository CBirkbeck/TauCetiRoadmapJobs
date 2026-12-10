# Review of LogicAndDefinabilityInNumberTheory (pull request #4811 at e2faae5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 44 lines changed since `efa4dca`: three of the four supplier gaps of Layer 6 are now ordinary citations (ShimuraVarieties §3.17 and §3.20, AbelianSchemesAndArithmeticModuliPartII B2.25), and the folder is accepted with no finding. Each cited section exists on `main`, states what §§6.3, 6.8, 6.10 and 6.13–6.16 use, and agrees with Pila 2009 (Definition 3.2, Theorem 3.5), Peterzil–Starchenko (Theorem 4.4) and van den Dries–Miller (§4.2) at the locators given. There are two small corrections (the scope sentence describes §3.20 more narrowly than it is stated; one supplier gap from `main` is still declared) and two format notes; none blocks. Nothing new is left for a human to decide.

## C01 — Scope and ownership says ShimuraVarieties §3.20 has a definable exceptional set, and §3.20 does not ask for one

A reader of the ShimuraVarieties item of Scope and ownership (line 1879) is told that §3.20 owns "the definable Remmert–Stein closure in smooth complex algebraic varieties, with a definable exceptional set". ShimuraVarieties §3.20 takes `E⊆S^an` closed complex analytic "of any dimension and not required to be definable", and carries a Check on a non-definable `E`; Peterzil–Starchenko's Theorem 4.4 (p.12; `peterzil_starchenko_agc` lines 596–598) likewise puts the definability hypothesis on A alone. The supplier contract (line 1947), which asks for the case "both definable", is a true special case and needs no change, and §6.8 only applies that case.

The smallest change: in line 1879 write "with an arbitrary closed analytic exceptional set" or drop the clause; the contract may add that §6.8 uses the case of a definable E.

## C02 — One supplier gap inherited from `main` is still declared

The *Needs:* line of §2.10 (line 499) and the NeronModelsAndSemistableAbelianVarieties contract (line 1915) still carry `gap:neron-pairing-perfect-finite-residue`: perfectness of Grothendieck's pairing on component groups over a local field with finite residue field, without semistability. NeronModelsAndSemistableAbelianVarieties §4.6 on `main` proves perfectness for semistable A only and says "Perfectness beyond the semistable case is not asserted", so no section states what §2.10 uses. The other three gaps of this roadmap are closed at this head; this one is unchanged by the pull request and does not block.

The repair is the same as for the others: state it in NeronModelsAndSemistableAbelianVarieties as a new unit at the end of Layer 4 (the next free id after §4.14), with the locator the contract already gives (Lorenzini, Proposition 4.3 and the paragraph before it, p.2032), and cite that unit in §2.10 and the contract.

## N01 — The scope section and the Mathlib contract list this roadmap's interpretation targets without §0.5

"This roadmap owns definable quotient presentations and their semantic translation" (line 1862) and "Interpretations and their quotient invariance (§§0.1–0.2) … are targets here" (line 1887) could each add homotopy of interpretations and bi-interpretability (§0.5). Carried from the previous review; those two lines are unchanged.

## N02 — The *Needs:* lines of §§6.14–6.16 still list B2.6, which their routes no longer use

Each of the three routes now applies B2.25 directly ("Apply the block-family covering of … B2.25 to X"), and B2.6 is itself derived from B2.25 in its roadmap. Listing B2.6 (lines 1681, 1693, 1711) puts an implementer of the counting theorems behind the semirational theorem for no reason; the lines could drop it, or say which step uses it.

## Previous findings

- none: the previous report (of `efa4dca`) had no finding. Its small correction (title 49, description 48) is repaired: the title and the first paragraph both say 64, and 55 + 8 + 1 = 64 in the description's own count. Its format note stands as N01.

## Verified sound

| Statement | Instances tried | Left side / constructed value | Right side / required value | Result; change |
| --- | --- | --- | --- | --- |
| §6.8 closure in singular Y, via ShimuraVarieties §3.20 with S=W | Y={zw=0}⊂W=𝔸², E={(0,0)}, A={w=0, z≠0}; W=𝔸², A=graph of exp(1/z), E={z=0} | closure of A = line {w=0}, analytic, inside Y; second: closure meets {w=1} in (1/(2πik),1) accumulating at (0,1) | §3.20 needs A closed analytic definable in W∖E: first holds; second A not definable, so excluded | True; hypotheses of §3.20 covered (E definable is more than it asks); C01 |
| §6.8 step "A closed in W∖E because Y∖E closed in W∖E" | Y closed in W, E⊆Y | A closed in Y∖E = Y∩(W∖E) | Y∩(W∖E) closed in W∖E, so A closed in W∖E | True |
| §6.3 / §6.10 analytic cells, via ShimuraVarieties §3.17 | graph of x↦x·abs(x) over ℝ; graph of exp | first: C¹ cell, second derivative jumps −2→2 at 0, needs {0} as base cell; second: analytic cell of dim 1 | §3.17 (2): decomposition with analytic defining functions; (1): cells connected analytic submanifolds | Agrees with contract line 1945 and vdDM §4.2 (`geometric_categories_and_o_minimal_structures` lines 502–510) |
| §6.13 basic block = notion of B2.25 = Pila Def. 3.2 | graph of exp on (0,1) in R_exp; U=(0,1)⊂A=ℝ | exp graph: no 1-dim semialgebraic A contains it, so not a basic block; (0,1): basic block, open in A | Pila asks regularity of A at points of U only; B2.25 at all points of A: replace A by its semialgebraic regular κ-locus | Same notion; none |
| §6.14 `pila_wilkie` from B2.25 | X_t=(0,1); X_t=graph of 2^x on (0,3) | (0,1): one 1-dim block, inside (X_t)_alg, 0 points left; 2^x: rational points with x∈{1,2} at most, blocks are points | ≤ c·T^ε points outside (X_t)_alg, since 0-dim blocks are singletons (B2.25) and positive-dim blocks lie in X_alg (Pila Prop. 3.4) | True; Lean statement unchanged |
| §6.15 integral points | a∈ℤⁿ, max abs(a_i) ≤ T, T≥1; a=0 | height of a_i/1 = max(abs(a_i),1) ≤ T; a=0 has height 1 ≤ T | B2.25 covers points of height ≤ T | True |
| §6.16 exponent ε′<ε/k | coefficient height ≤ 2^k T^k | (2^k T^k)^ε′ = 2^(kε′) T^(kε′) ≤ 2^ε T^ε | C T^ε with C independent of t, T | True |
| Contract for B2.25 (line 1957) | Z=(0,1)×ℝᵐ, ε<1 | one family with fibre (0,1) covers Z_t(ℚ,T) by 1 fibre; points 1/b, 2≤b≤T number ⌊T⌋−1 > c·T^ε eventually | so 0-dim blocks alone cannot cover: matches B2.25's Check | Agrees with B2.25 and Pila Thm 3.5 (1)–(2) |

Rows for the untouched statements stand as in the previous review, of `efa4dca`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.3 | ShimuraVarieties §3.5a | yes, on `main` | yes | o-minimality, cells, dimension of R_an,exp |
| §6.3 | ShimuraVarieties §3.17 | yes, on `main` | yes | statements (1) and (2) |
| §6.8 | ShimuraVarieties §3.20 | yes, on `main` | yes | stated for arbitrary analytic E; §6.8 uses definable E |
| §6.10 | ShimuraVarieties §3.17 | yes, on `main` | yes | connected analytic cells for the identity theorem |
| §6.13 | AbelianSchemesAndArithmeticModuliPartII B2.25 | yes, on `main` | yes | definition of basic block |
| §6.13 | ShimuraVarieties §3.4d | yes, on `main` | yes | dimension of a definable set; definability of the locus of fibres of given dimension (positive-dimensional fibres of a block family) |
| §6.14 | AbelianSchemesAndArithmeticModuliPartII B2.25 | yes, on `main` | yes | covering by c·T^ε fibres, uniform in t |
| §6.14 | AbelianSchemesAndArithmeticModuliPartII B2.6 | yes, on `main` | exists; not used by the route | N02 |
| §6.15 | AbelianSchemesAndArithmeticModuliPartII B2.25, B2.6 | yes, on `main` | B2.25 yes; B2.6 not used | N02 |
| §6.16 | AbelianSchemesAndArithmeticModuliPartII B2.25, B2.6 | yes, on `main` | B2.25 yes; B2.6 not used | N02 |
| §6.16 | DiophantineApproximationAndTranscendence §0.2 | yes, on `main` | yes (untouched item) | height comparison |
| Layer 6 Dependencies | ShimuraVarieties §§3.4b–3.4e, 3.5a, 3.5d, 3.17, 3.20; B2.6, B2.25 | all headings present | yes | link anchors of §3.17 and §3.20 match the headings |

- Source locators checked against the text: 5. Pila 2009 Definition 3.2 (printed p.5, `on_the_algebraic_points_of_a_definable_set` lines 220–231), Proposition 3.4 (pp.5–6, lines 238–263), Theorem 3.5 (p.6, lines 265–273); Peterzil–Starchenko Theorem 4.4 (p.12, lines 596–598); van den Dries–Miller §4.2 (p.12, lines 502–510). No target of the seeded sample lies in the changed passages.
- Cross-roadmap citations resolved: 12 rows above, each opened in the cited README at this head, which is `main`'s text for those folders (the pull request does not change ShimuraVarieties or AbelianSchemesAndArithmeticModuliPartII).
- The record: the folder at this head is the merge base's README plus the 26 lines of §0.5; the 44 changed lines since `efa4dca` are `main`'s own gap closures, taken by the merge. Eight layers keep ids and titles. `Suggested.lean` is unchanged.
- The removed reference (van den Dries–Macintyre–Marker) is cited nowhere else in the README; its replacement is the paper van den Dries–Miller §4.2 points to for R_an,exp.
- Every file the pull request changes against `main` (50 files) lies in a folder named as its own.
- Automatic checks: all passed. Dependency check, my run: `depcheck: 33 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/LogicAndDefinabilityInNumberTheory/Suggested.lean` with `lake env lean`: exit 0, eleven `sorry` warnings and nothing else.
- Pull request text against this head: the table row "LogicAndDefinabilityInNumberTheory | §0.5" is the folder's whole change against `main`; the description mentions the folder nowhere else and nothing it says of it is contradicted.

Overlap check: read SaturationAndQuantifierElimination, LogicAndDefinabilityInNumberTheoryPartII and ShimuraVarieties; analytic cells of R_an,exp and the smooth-ambient Remmert–Stein closure are owned by ShimuraVarieties (§3.17, §3.20), the block covering by AbelianSchemesAndArithmeticModuliPartII B2.25, and this roadmap cites each; nothing shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 6 passages (the §6.3 paragraph, the §6.8 route, the §6.13 block definition, the §6.14 route, the two contracts for §3.17/§3.20 and for B2.25) compared with 3 sources: none shared, longest common run under 8 words in the block-covering statement, which the mathematics forces; largest share `cluckers_loeser_2008`, as in the previous report; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 lead to Ax–Kochen transfer and Cluckers–Loeser motivic integration (2005, 2008); Layer 4 to Koenigsmann (2016) and Colliot-Thélène–Van Geel (2014); Layers 6–7 to Pila–Wilkie (2006), Pila (2009), Tsimerman (2018). §0.5 is the bi-interpretation notion of Aschenbrenner–Khélif–Naziazeno–Scanlon (2020) that Part II uses. Rests on the README and the sources read.

## Not verifiable

- van den Dries–Miller, *On the real exponential field with restricted analytic functions*, Israel J. Math. 85 (1994), 19–56: paywalled and recorded as uncertified; the new References entry's volume, pages and the theorem itself were not read. Only the pointer to it in *Geometric categories* §4.2, p.12 was read.
- Lorenzini, Proposition 4.3, p.2032 (the locator of the remaining gap, C02): not reread in this round; the passage is unchanged.

## Source issues

- none

## For the human reviewers

- One supplier gap remains declared (`gap:neron-pairing-perfect-finite-residue`, README lines 499 and 1915); the other three of the previous report are closed on `main`. See C02.
- Sources: the README's References cite AKNS, which this roadmap's board manifest does not record; LogicAndDefinabilityInNumberTheoryPartII's manifest records it as `akns` (arXiv v1, open repository).
