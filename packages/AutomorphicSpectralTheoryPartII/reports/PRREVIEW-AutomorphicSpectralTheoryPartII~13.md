# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at 3ada124)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `70e094a`, with the title and description read against this head. Accepted: the route of §3.1 now states the Petersson domination of seminorms and cites AutomorphicSpectralTheory §1.1 for it, which is what that section states, and the description now gives the order against #4628. There are three small corrections (the four contracts kept on AdelicAlgebraicGroups describe a hypothesis of §3.9 that the same pull request has since turned into a theorem of §3.1, so they can now be closed; the pin line of the supplier contracts names the old pins; seven other contracts inherited from `main` stay open) and two format notes on untouched text; none blocks. Nothing is left for the human reviewers.

## C01 — The four contracts kept on AdelicAlgebraicGroups say that §3.9 needs a condition "not required" of the admissible compact, but §3.1 at this head proves that condition for every admissible compact

A reader of the supplier contracts (README lines 1609, 1613, 1617 and 1621) is told that §3.9 covers only maximal compact subgroups `K` with `K ∩ M_R(𝔸)` admissible in `M_R(𝔸)` for every standard `R`, and that "this contract is for the rest: the same for the admissible maximal compact subgroup fixed in the Conventions, of which that condition is not required". Since the previous review this pull request changed the supplier: AdelicAlgebraicGroups §3.1 now requires each archimedean `K_v` to be the fixed points of a Cartan involution stabilising `S_0(F_v)` and has the target "for every standard `P` the intersection `K ∩ M_P(𝔸)` is admissible in `M_P(𝔸)` relative to `M_0`", and §3.9 opens "`K` is admissible" and states the four named targets for every such `K`. The former counterexample is now excluded by §3.1's own Check: for `K_∞ = n(x)O(2)n(−x)`, `n(−x)diag(a,b)n(x) = [[a, x(a−b)],[0,b]]` is orthogonal only for `a = b = ±1`. This roadmap takes its admissible compact from §3.1 (the *Needs:* lines of §§2.1–2.4 cite it), so there is no "rest": parabolic-quotient-height, parabolic-quotient-fibres, parabolic-quotient-deep-separation and parabolic-quotient-volumes of §3.9 state what the four contracts ask.

The smallest change: replace the four "What AdelicAlgebraicGroups must provide" paragraphs and their "The section contract is …" lines by one "Consume §3.9 …" sentence naming the four targets; write "AdelicAlgebraicGroups §3.9" for the four slugs in the *Needs:* lines of §§2.1–2.4 (lines 494, 520, 548, 576) and in the routes of §2.1 and §2.3 (lines 492 and 546); add §3.9 to the Layer 2 dependencies. The description's bullet on this roadmap under "Gaps that stay declared", its count of 11 contracts that stay declared and the gap counts in the title and first paragraphs then change with it.

## C02 — The supplier contracts name library pins that are no longer the repository's

README line 1577 reads "The library pin is 2fd255d997f47c0b5d834ee416c7015d55444ce5, with Mathlib 1b1ccf4b088b32fa3f23f2de1127433254a81e1e". At this head `lake-manifest.json` pins Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` and Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`; the line is the same on `main`. `Suggested.lean` elaborates unchanged at the new pins and still imports no Tau Ceti module, so only the two hashes need replacing.

## C03 — Seven supplier contracts inherited from `main` remain declared

Besides the four of C01, the README keeps, as on `main`, the contracts real-plancherel-decomposition and minimal-type-detection (AutomorphicFormsOnReductiveGroups), satake-exponential-family (SmoothRepresentationsOfLocalGroups), real-point-root-data (ReductiveGroups), real-descent-cartan (LieGroups), local-sobolev-evaluation (PDE) and hilbert-schmidt-nuclear-composition (VonNeumannAlgebras), at lines 1589–1675. This change neither adds nor alters them and the description does not claim to close them. The repair, whenever it is made, is the same as for the ones this pull request closed: state each as a new section at the end of the named layer of its supplier and cite it, or state it here if it is special to this roadmap.

## N01 — Untouched text: the Summary (line 3) and the route of §2.1 (line 492) say the roadmap follows a source

"it follows Beuzart-Plessis, Chaudouard and Zydor" and "Follow Lemma 2.4.3.1". Possible rewordings: "uses the weighted spaces of Beuzart-Plessis, Chaudouard and Zydor" and "Use the argument of Lemma 2.4.3.1".

## N02 — Untouched text: Scope and ownership (line 1563) gives ModularCurvesPartII §1.4a the bold title **Lattice sigma function**

On `main` that section is headed "Sigma, quasi-periods and the oriented Legendre relation". Use that title or drop the bold.

## Previous findings

The review of `70e094a` had no finding (no R-numbered point). Its other remarks:

- C01 (route of §3.1 credited §2.14 with a Hilbert-norm bound) — repaired: "for each continuous seminorm p some c and r with `p(φ)≤c‖(1+C_K)^rφ‖_Pet` … from the agreement of the compact-picture and Sobolev topologies in AutomorphicSpectralTheory §1.1"; §1.1 is in the *Needs:* line and the contract.
- C02 (no order against #4628) — repaired: the description now says "Whichever of the two merges second merges `main` in and resolves those files, keeping both edits" and that the edits to this README are disjoint.
- N01, N02 — not repaired; written again above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | AutomorphicSpectralTheory §1.1 | yes, "Normalized induced Hilbert families" | yes: "Its topology agrees with the smooth-vector Sobolev topology in the unitary Hilbert realization", per fixed inducing sum and level; `unitary_axis` | new citation |
| §3.1 | AutomorphicSpectralTheory §§0.11–0.15 | yes, five headings | yes (LF spaces, vector summation, kernel theorem, holomorphic families) | unchanged |
| §3.1 | AutomorphicSpectralTheory Layer 4 | yes | yes (discrete inducing representation) | unchanged |
| §3.1 | AutomorphicFormsOnReductiveGroups §§2.1–2.4, 2.7 | yes | yes | unchanged |
| §3.1 | AutomorphicFormsOnReductiveGroups §2.14 | yes | yes: `dim_le_casimir`, `isotypic_mult_le`, `isotypic_seminorm_le`; the Hilbert comparison is no longer asked of it | new unit of this pull request |
| §3.1 | NoncommutativeGeometry N1 | yes, N1.Tensor on `main` | yes (completed projective tensors) | unchanged |

**Adversarial table.**

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.1 route: `p(φ)≤c‖(1+C_K)^rφ‖_Pet` | SL₂(ℝ) principal series, K-types e_n, n even; weighted sequence space under SO(2) (control) | ‖E_±e_n‖=\|s+1±n\|≤c(1+n²)^{1/2}, κ_n=n²; in general ‖R(X)v‖²≤2κ_τ−c_Ω; control has p(e_k)/‖e_k‖=e^{\|k\|}, no Sobolev topology | true where the topology is the Sobolev one, which §1.1 states; C_K acts independently of λ in the compact picture | none |
| §3.1 statement (BPCZ Prop. 2.8.4.1) | K=SO(2) summation | Σ_n(1+n²)^{−r}<∞ iff r>1/2, from §2.14 `dim_le_casimir` | inputs of the route all cited | none |
| Four AdelicAlgebraicGroups contracts (§§2.1–2.4, both in the seeded sample at §2.1 and §2.4) | GL₂/ℚ, K_∞=n(x)O(2)n(−x), x≠0 | n(−x)diag(a,b)n(x)=[[a,x(a−b)],[0,b]]; K_∞∩T(ℝ)={±I}, index 2 in {±1}²: not admissible by §3.1 at this head | "not required" no longer describes a case §3.9 omits | C01 |
| §2.1 locator (sample) | BPCZ Lemma 2.4.3.1 | lemma on weights of [G]_P with exponent N₀ (bpcz line 937; printed p. 204) | agrees | none |

The rows for untouched statements stand as in the previous review, of `70e094a`.

- Source locators read: 1 (bpcz Lemma 2.4.3.1); the changed route cites no new locator. Of the seeded sample, §2.1 and §2.4 are touched by C01; the other thirteen targets lie in untouched text.
- Supplier sections read at this head: AutomorphicSpectralTheory §1.1; AutomorphicFormsOnReductiveGroups §2.14; AdelicAlgebraicGroups §3.1 (admissibility, Levi intersections, Checks), §3.9 (opening and first two targets) and its consumer rows for this roadmap.
- Cross-roadmap citations resolved: the six of the table; Layer 3 dependencies cover §1.1 through "AutomorphicSpectralTheory Layers 1–4".
- Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean` at the new pins: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else; the file is unchanged.
- Against `main`: 66 lines in the README, no heading, layer or Lean declaration removed or renamed; five `gap:` tokens gone (central-character-affine-lattice, generic-tensor-semisimplicity, k-type-growth, kostant-centralizer, tempered-characters-in-torus-strips), eleven kept.
- Title and description: the bullet on this roadmap under "Gaps that stay declared" agrees with the README at this head (and is what C01 would change); the #4628 and #4629 bullets agree with the overlap facts (no conflict in this README; "SpectralManifolds SM3" stands at lines 602 and 911). No sentence about this folder is contradicted by the head.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared. The two ids that several pull requests add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17) are not cited by this README.

Source independence: changed passages only. Two changed passages (the route of §3.1 and the AutomorphicSpectralTheory contract sentence) compared with 1 source (bpcz §2.8.4, proof of Proposition 2.8.4.1), none shared; largest share bplzz, 47 of 91 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- [Wal92] §10.1 (Wallach, *Real Reductive Groups II*), the source BPCZ use for the seminorm domination: not opened; the bound was derived from AutomorphicSpectralTheory §1.1 instead.
- The description beyond what concerns this folder (the counts 54, 55, 26 and 37 and the other roadmaps' bullets) was not recounted here.

## Source issues

- none

## For the human reviewers

- none
