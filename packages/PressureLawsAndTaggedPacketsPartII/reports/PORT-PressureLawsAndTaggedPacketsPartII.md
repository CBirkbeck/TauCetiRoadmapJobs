# PORT-PressureLawsAndTaggedPacketsPartII

- **Branch:** `roadmap/pressure-laws-and-tagged-packets-part-ii`
- **Head commit:** `fa88cf9` ("PressureLawsAndTaggedPacketsPartII: roadmap (README, Suggested.lean, metadata)"), on top of `23018d1` (the worker's supplier-addition commit, which applies AmenableGroups §9.7 to `TauCetiRoadmap/AmenableGroups/README.md` and `TauCetiRoadmap/AmenableGroups/Suggested.lean`). The port changed nothing outside `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartII/`.
- **Build:** `lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII.Suggested` printed `Build completed successfully (6380 jobs).` It gave 4 warnings, each `declaration uses 'sorry'` (lines 60, 71, 105, 122), and nothing else.
- **Gate:** `gate PressureLawsAndTaggedPacketsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap serves three results that the formal assemblies of a source collection reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

It serves them through the later parts of its family, PressureLawsAndTaggedPacketsPartIII to PressureLawsAndTaggedPacketsPartXII. Those parts build arenas, kits, decks and packet estimates on the cost class this roadmap states. As the second of the twelve parts, it restates the cost class and its vocabulary, which the later parts take from it:
- sites, steps and mixes of a scene;
- configurations of records and sensors;
- costs at the cold, finite and archimedean flavours, with about twenty laws;
- means on a set;
- engines, the cost systems of one chip, with chip agreement at an embedding K → ℂ_p;
- modular comparison of rational tensors, and the modular prices of a scene.

It then states the library's chain from a scene with modular prices to costs with chip agreement at every finite embedding: representatives of crude prices, menus and formulas, the product formula from modular prices, tolls of inner data with their engines, and costs from a formula. Two families of headline theorems have complete routes and are stated in Lean:
- *Means.* A mean exists that is nonnegative on the bounded members of a set of tests closed under addition whose upper bounds are nonnegative. Every nonempty commutative semigroup carries a translation-invariant mean. The semigroup form rests on a new section of AmenableGroups, §9.7 (invariant means on commutative semigroups, from the Markov–Kakutani theorem of its §9.2), added in this pull request.
- *Characters over places.* Let K be a number field of degree n. Every additive character of O_K into ℝ/ℤ is a sum of characters of ℂ and of ℂ_p at the embeddings K → ℂ and at a finite set of p-adic embeddings, each admitted at a real budget, once the budgets sum to at least 2n·log n. The source library's threshold, the number of places times 2n·log 16, is a case.

## Roadmaps this one depends on that are still pull requests

PressureLawsAndTaggedPackets, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII and ArithmeticTensorPricesPartII. All four are earlier in the merge order. The section check read them at the heads of their pull requests (PressureLawsAndTaggedPackets at 4300cfd, ArithmeticTensorProductFormula at f8019b2, ArithmeticTensorProductFormulaPartII at 06f62f9, ArithmeticTensorPricesPartII at 571f6d5).

The other suppliers are on main: ArithmeticTensorPrices, AmenableGroups (§9.7 by the supplier addition), LocallyCompactAbelianGroups, GeometryOfNumbersAndQuadraticArithmetic and ConvexAnalysisAndDuality (named only, not used). No id this roadmap cites is defined only by an open revision.

## What changed in the port

The package was already in the target order: the `**Summary.**` overview, Conventions, Layers 1–3, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section was moved. The changes to `README.md`:

1. **The 1.4 `*Needs:*` line (the review's C01, carried for the port).**
   - Old: `ArithmeticTensorPricesPartII §4.1; Mathlib LinearMap.exists_extend; AmenableGroups §9.2; AmenableGroups Layer 9 (its section on invariant means on commutative semigroups).`
   - New: `ArithmeticTensorPricesPartII §4.1; Mathlib LinearMap.exists_extend; AmenableGroups §§9.2 and 9.7.`
   - The unit now stands in AmenableGroups as §9.7. The section check accepts the id: 0 findings.
2. **Scope and ownership.** "differ from those of §9.7" now reads "differ from those of AmenableGroups §9.7". A bare §9.7 would read as this roadmap's own id.
3. **The Summary (a reviewer's read).** It ran to 596 words against the guide's "up to about 500". The object list of its second paragraph was trimmed to name the objects without their internal structure, which the layers give (now 564 words). This adds no claim and drops none of the headline theorems, neighbours or the layer guide.

`Suggested.lean` and `metadata.toml` are byte-identical to the package's files:
- The review's format note N01 (write `log (16 ^ (2 n_K))` in the module docstring) was already applied in the package.
- `metadata.toml` has `topic = "math.NT"` and `core = true`. This is right for a number-theory roadmap: its headlines are the decomposition of characters of O_K over places and invariant means. It matches the folders on main, for example ArithmeticTensorPrices.

### What moved from the Lean to the README

Nothing. The file already met the Lean form:
- headline theorems only (1.4(a), 1.4(c), 2.8(a), 2.8(b));
- three simple definitions with real bodies (`IsMean`, `PadicEmbedding`, `AdmittedAt`);
- no padding, no sorry'd data, no `set_option`;
- a module docstring that names 2.9, 3.10 and 3.11 as not statable at the pins, with the missing carriers.

No headline that is statable at the pins is missing. 2.9, 3.10 and 3.11 need scenes, crude prices, the Gaussian width, Λ, certificates and devices, and none of these exists in Mathlib or Tau Ceti at the pins (the package and both reviews searched; I found none either).

### Signature check

I appended `#check @…` for the 7 declarations to a temporary copy of the file and elaborated it once with the permitted build command, then restored the file byte for byte. Every elaborated type equals its README statement, and every binder is in the declaration's own signature (there is no `variable` block). Nothing changed.

### Supplier replacements and duplication removals

None. The sweep, by object, covered main, the 104 open roadmap pull requests checked out for this job (through `roadmaps grep`) and the pinned libraries:
- **Invariant means on semigroups and monoids:** stated only in AmenableGroups §9.7 (this pull request's addition, a functional on bounded functions). 1.4(c) is the mean on all real functions obtained from it by linear extension, as filed. No pinned declaration states either. Tau Ceti's `TauCeti.Mean` and `TauCeti.Amenable` concern topological groups, as the Scope says. No Banach limit is in Mathlib or Tau Ceti.
- **The minimax lemma:** ArithmeticTensorPricesPartII §4.1, cited and specialised in 1.4(a).
- **Decomposition of characters of O_K over places, admitted characters, a prime with an embedding into ℂ_p:** stated nowhere else. Tau Ceti has `RingHom.padicPrime` and related declarations (cited), but no structure that bundles p with an embedding. `TauCeti.NumberTheory.NumberField.Global.Adeles.PadicEmbedding` is a module of declarations about finite adeles, not such a structure.
- **Sites, steps, mixes, modular comparison, respecting prices, modular tables, modular prices of a scene (1.1, 1.13):**
  - ArithmeticTensorProductFormulaPartX (open, later in the merge order) recalls exactly these from this roadmap's §1.1 (with its labels (i), (ii)) and §1.13(a)–(e), and says they are owned here.
  - ArithmeticTensorProductFormulaPartIX (open) leaves them to PartX.
  - So each object has a single owner, earlier in the merge order. PartX's `Suggested.lean` declares its own Lean forms (`ModularLE`, `RespectsComparison` and others). This roadmap's `Suggested.lean` declares none of them, so no fully qualified name clashes.
- **States, representatives, menus, formulas, engines, chip agreement, tolls:** no other roadmap states them; the overlap report lists no closer roadmap than ArithmeticTensorProductFormulaPartX.

Ownership against open pull requests was checked against the checkouts this job lists, not against the board's other packages beyond their names (`board-packages-index.txt` lists the ActivationOfProjectedProducts and PressureLawsAndTaggedPacketsPartIII–XII packages that Downstream consumers names).

### Citations of this roadmap by others

The open heads cite PressureLawsAndTaggedPacketsPartII §§1.1, 1.13(a)–(e) and 2.9, all from ArithmeticTensorProductFormulaPartX. Every one exists here with the cited content.

## Checks run

- **Dependency check:** `depcheck: 102 roadmaps, 445 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)`
  - `sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Citations (`roadmaps resolve`):** one line, `AmenableGroups §9.7: AmenableGroups has no 9.7 (checked main)`. The tool reads origin/main. §9.7 is on this branch (commit 23018d1, line 1437 of the AmenableGroups README), and the section check accepts it. No Lean name was found nowhere.
- **Library names at the pins:** all 40 Mathlib and Tau Ceti names the README backticks elaborate under `#check`, together with `#synth DivisibleBy UnitAddCircle ℤ` (`AddCircle.instDivisibleByInt`). This was the same temporary copy, restored afterwards. I compared the statements the README relies on with their elaborated types:
  - `Algebra.norm_eq_prod_embeddings` asks for a finite separable extension and an algebraically closed target;
  - `Ideal.natAbs_pow_inertiaDeg` gives `p.natAbs ^ P.inertiaDeg ℤ = Ideal.absNorm P`;
  - `Ideal.absNorm_span_singleton` gives `absNorm (span {r}) = (Algebra.norm ℤ r).natAbs`;
  - `RingHom.mem_padicPrime_iff` gives `x ∈ (σ.padicPrime p).asIdeal ↔ ‖σ x‖ < 1`;
  - `RingHom.norm_pow_localDegree` gives `‖σ x‖ ^ localDegree = FinitePlace.mk (σ.padicPrime p) x`;
  - `MvPolynomial.vars_map` and `MvPolynomial.vars_map_of_injective` are as the 1.5 API uses them;
  - `LinearMap.exists_extend` holds over a division ring, with no topology.

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | AmenableGroups §9.2 | main, line 1293 | yes: a commuting family of continuous affine self-maps of a nonempty compact convex set has a common fixed point | first route of (b), (c) |
| 1.4 | AmenableGroups §9.7 | this branch (supplier addition), line 1437 | yes: a nonempty commutative semigroup with the discrete topology carries a normalised positive translation-invariant linear functional on `M →ᵇ ℝ`, with no neutral element assumed | first route of (b), (c), extended linearly to all functions |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | open head 571f6d5 | yes: 𝒮 bounded, 0 ∈ 𝒮, subadditive up to domination, sup ≥ 0, gives a positive normalised functional nonnegative on 𝒮 | (a), and the second route of (b), (c) |

## Adversarial pass (on the headlines and on every Check I recomputed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4(a) `exists_isMean_of_tests` | I = ∅, T = {0}; T = {0, −1, −2, …}; I = {1, 2} | on ∅ the hypothesis fails at f = 0, b = −1 (∀ i vacuous); −1 has the upper bound −1 < 0; on {1, 2} the means are λf(1) + (1 − λ)f(2) | hypotheses needed; true | none |
| 1.4(c) `exists_isMean_add_invariant` | ℕ, indicators δ_k; ℕ_{>0}; right-zero semigroup x + y = y | δ_0(· + 1) = 0 and δ_k(· + k) = δ_0, so E(δ_k) = 0; ℕ_{>0} has no zero and (c) applies; translates are constants f(a), forcing f(u) = f(w), false for 1_{u} | true; commutativity needed | none |
| 1.4, second route (telescoping) | f = g(· + a) − g with \|g\| ≤ C, N points x + m·a | average = (g(x + Na) − g(x))/N ≥ −2C/N → 0 | upper bounds ≥ 0 | none |
| 2.8(b) `exists_decomposition_of_budget` | ℚ, s = ∅, χ = x/2: β = 0 and β = −1 | β = 0: ψ = Re(z)/2 has ‖ψ(z)‖ ≤ \|z\|/2 ≤ \|z\|; β = −1: e^(−1) = 0.367879 < 1/2, no ψ | threshold 2·1·log 1 = 0 is sharp in sign | none |
| 2.8(b) | ℚ, s = {3-adic}, (β_∞, β_3) = (−10, 10) and (−100, 100) | k = 10 and 92 (least k > β_3/log 3); least \|ℓ\| = 1/(2·3^k) = 8.47·10⁻⁶ and 6.37·10⁻⁴⁵, against e^(β_∞) = 4.54·10⁻⁵ and 3.72·10⁻⁴⁴ | the linear form is admitted | none |
| 2.8(a) from (b) | n = 1, 2, 3, 5, 10 | 2n²·log 16 = 5.545, 22.181, 49.907, 138.629, 554.518 against 2n·log n = 0, 2.773, 6.592, 16.094, 46.052; 4n^(3/2) = 4, 11.31, 20.78, 44.72, 126.5 ≤ 16^(2n) | (a)'s budget implies (b)'s; route (a) closes | none |
| 2.8 Check, a place listed twice | ℚ, 3-adic at budget 4 twice, β_∞ = −8 | 2e⁴·3^(−6) = 0.149789 < 1/4; e^(−8)·729 = 0.244552 < 1/2 | no decomposition; `Finset` excludes it | none |
| 2.8 Checks, ℚ and ℚ(i) | gap(ℚ) = 256, log 256; ℚ(i), equal budgets | log 256 = 5.545177; 2·log 2 = 1.386294; R_w = e^β/2 ≥ 2 > √2/4 = 0.353553; 16⁴ = 65536 | true | none |
| 2.8(b) route, kernel step | ‖ι(x)‖ = p^(−v_𝔭(x)/e), at most e·f embeddings over 𝔭 | Σ_(v over 𝔭) β(v) < m·k·log p/e ≤ f·k·log p = log N(𝔭^k) when k ≥ 0 | log N(𝔟) ≥ Σ_s β(v) | none |
| 2.8(b) route, the linear form | real σ; a complex pair with σ of largest budget | real: e^(−β)\|c\| ≤ 1/n; complex: 2e^(−β(σ))\|c\| ≤ 2/n; total (r₁ + 2r₂)/n = 1 | ‖u(y)‖ ≤ ‖y‖ | none |
| 1.2 Check, rate | band (1, 2) | log(9/8) = 0.117783; variant without the factor 2: 0.058892 | true | none |
| 1.3 Check, diag against pair | core 0 and (0, (3, 4)), two labels | 5·log 2 = 3.465736; without √(2π): 1.382629 | laws agree only with √(2π) | none |
| 1.3 API, flavours agree without sensors | total(x) = 0 | arch_le gives each C_σ − C_cold ≤ 0; pf at ∅ gives a sum ≥ 0; so all are 0; pf at {v} with fin_le gives C_fin(v) = C_cold | true | none |
| 1.5 Check, a tap bill | row (0, 1), pair (1, 0), p = (1, 1/2), density 1/k² | ∫_(1/2)^1 (k − 1/2)/k² dk + ∫_1^∞ (1/2)/k² dk = 0.193147 + 0.5 = 0.693147 = log 2 (numerical midpoint sum 0.693147181) | true | none |
| 1.5 API, finite mass off a ball | dimension m, radius ρ | 2m half-spaces at ρ/√m, each of mass √m/ρ, total 2m·√m/ρ | true | none |
| 1.5 Check, constant engines 0 and +∞ | pair law on record(core 0, id) + record(core 1, id), two labels | Sep holds (each relation is equality); pair gives log 2 ≠ 0 | chip agreement excludes both | none |
| 1.13 Checks | identity kernel; an entry 1 against u = 0 | layouts separate points (ArithmeticTensorProductFormulaPartII `IsLayout`), so Π_s [x ~_s y] = [x = y] reproduces t; \|1 − 2^n·z\| ≥ 1 > 2^(−n) | true | none |
| 3.10 Checks | p = 3, t = 2; hc(2, 1) | 3^(−1/2) = 0.577350; 2·(−ln(1 − e^(−1/2))) = 1.865504 | true | none |
| 3.11 Check | band (1, 2), one value | 4(log 2 + 1) = 6.772589 | true | none |
| Lean context | the 7 declarations | `#check @` prints every hypothesis in the signature; no `variable` block exists | no binder lost | none |

## Unresolved

- 2.9, 3.10(a) and 3.11(a), (b) keep their status T2 (outlines naming the library's files), as filed. The reviews read the final statements and definitions, not every file of PF and Aero.
- The questions for the human reviewers of the accepted review stand, unchanged by the port:
  - ownership of 1.1 and 1.13 (now confirmed by ArithmeticTensorProductFormulaPartX's head, which cites them as owned here);
  - PressureLawsAndTaggedPackets' Downstream consumers, which still assign world rules, pressure laws and harvest to a "planned PressureLawsAndTaggedPacketsPartII" (lines 1307 and 1345–1349 of its README at 4300cfd); the Boundaries here explain the two numberings;
  - AmenableGroups' scope against the §9.7 addition;
  - the sharpenings 2.8(b) and 1.4(c) beyond the library's forms;
  - the licence of openai/math (Apache-2.0, placeholder unfilled).
- A red-team question asked whether any scene is known to have modular prices, so that 2.9 and 3.11(c) are not vacuous. ArithmeticTensorProductFormulaPartX (open, later in the merge order) states in its §4.2 that the star scene has modular prices, and in its §2.8 Euclidean modular prices in every dimension. Since that roadmap is later in the order, this roadmap does not cite it as a supplier; its Downstream consumers entry already names it as the roadmap that states the theorems on modular prices.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", Notation | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded. Part I's filed ids are mapped to PressureLawsAndTaggedPackets §§1.1, 1.2, 1.9, 2.5, 2.10 and its Conventions; ArithmeticTensorProductFormulaPartII §k(x) to that README's section ids |
| §1 Sites, steps and mixes | 1.1 | moved: stated here, not recalled. The filed owner, ArithmeticTensorProductFormulaPartX "§5", is later in the merge order (the notion moves down), and PartX's head now recalls these definitions from this §1.1. Reworded |
| §2 Configurations | 1.2 | reworded |
| §3 The cost class | 1.3 | reworded |
| §4 Means | 1.4 | same statements (a), (b); (c) added beside them, with (b) said to follow from it. The filed addition "to §9.2" is the unit AmenableGroups §9.7, in this pull request. Filed status "(b) T1 given the addition" carried. The `*Needs:*` line now cites AmenableGroups §§9.2 and 9.7 |
| §5 Engines and chip agreement | 1.5 | reworded |
| §6 States, representatives, modes | 2.6 | reworded |
| §7 Menus and formulas | 2.7 | same Statement, reworded |
| §8 Characters of the integers over places | 2.8(a) | same, reworded; `exists_decomposition_of_gap_budget`. The filed "Classification" is stated beside it as 2.8(b) (`exists_decomposition_of_budget`), with (a) said to follow from it |
| §9 The product formula from modular prices | 2.9 | same Theorem. Its hypothesis, cited as filed to ArithmeticTensorProductFormulaPartX §§4(b), 5, is stated through 1.13 (moved down, as for §1) |
| §10 Inner tolls and chip agreement | 3.10 | reworded. (a) is stated for every field, as the filed parenthesis says the library has it, with the number-field case "in particular" |
| §11 Costs from a formula | 3.11(a), (b) | same Theorem, split into (a) and (b); (c) added |
| §12 What the manuscript states | 3.12 | reworded; item (6)'s locator slip corrected earlier (Definition 3.56 → "the free operations stated after Definition 3.56") |

No row is `corrected:`; no repair report under `reports/` has such a row. The end goal of the filed "Why it matters" (the three results with their roadmaps) opens the Summary.

## Beyond the filed text

- Unchanged from the package:
  - the Lean definitions `IsMean`, `PadicEmbedding` and `AdmittedAt`, and the four theorems;
  - 1.4(c), 2.8(b) and 3.11(c);
  - 1.13 as a section of this roadmap, holding modular comparison and modular prices of a scene, both filed under ArithmeticTensorProductFormulaPartX;
  - the API bullets and Checks the package added;
  - the AmenableGroups §9.7 unit.
- Added by the port: none. Beyond the corrections listed under "What changed in the port", the port stated nothing new.

## Doubts about the filed text

- Filed §§1 and 9 cite ArithmeticTensorProductFormulaPartX §§4(b) and 5 as owner. That roadmap is later in the merge order, and its head numbers these units 2.4, 2.5 and 2.1(b). The definitions are stated here, and PartX cites them from here, so the edge points the right way.
- Filed §4 places the addition "to §9.2". It is a new section §9.7 of AmenableGroups with the filed content, because the rule for supplier additions puts new units at the end of a layer.
- Filed §8 says "s a finite set of finite places". *Set* matters: with a place listed twice the statement fails (the Check *The places are distinct*). The Lean statement uses a `Finset`. The filed text is right as written.
- The T2 statuses of filed §§9–11 rest on library files read by their statements. I did not open the named development (openai/math at 25d68c0) in this port; the package and review rounds did, and their reports record what they read.

## Untrusted text

Nothing read in the package, the reports, the supplier READMEs or the open heads addressed the agent or asked for an action. Nothing to quote.


Pull request: #8410 (roadmap/pressure-laws-and-tagged-packets-part-ii at fa88cf9)
