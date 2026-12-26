# Review of RestrictionSpacesOfStationsPartIII (pull request #9112 at ada686a)
**Verdict:** accepted

**Summary.** Accepted, with no findings: the inertia criterion at an embedding into ℂ_p and its two Lean theorems, the Layer 1 consequences of the pages (evaluation at the critical width, tolls and gap bills) and the Layer 2 contracts check out against the OpenAI library, the two manuscripts, Milne and the cited supplier sections, with the degenerate and numerical cases computed. There are two small corrections, to the description's account of the suppliers and to the claim that Layer 0 is stated for every number field, and two format notes; none blocks. Left to the humans: Layers 1–2 rest on five roadmaps not yet in the repository, and the licence of the OpenAI texts needs a decision.

## C01 — The description says that every roadmap the README names, apart from those on main and those in the merge order, is a consumer; five of them are suppliers

The description's sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" is contradicted by the head. Layers 1 and 2 rest throughout on RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII. They appear in the Layer 1 and Layer 2 Dependencies, in every route and under `## Exact supplier contracts`. None of the five is on main, in an open pull request, or in the merge-order paragraph. A reader of the description would conclude that nothing beyond the listed pull requests has to land first.

Suggested text: "Layers 1 and 2 also rest on RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII and HyperfiniteLengthCategories with its Parts II and III. These are not yet on main or in a pull request and must reach the repository first. The other roadmaps the README names are consumers."

## C02 — Layer 0 is described as stated for every number field, but its inertia criterion is stated, and true, only for Galois fields

The guide (line 19: "Layer 0 is classical algebraic number theory, stated for every number field: inertia at an embedding into ℂ_p …") and the layer's opening (line 68: "This layer states, for every number field, the two classical facts …") both say "every number field". But 0.14(a) assumes K Galois, and the layer's own Check on the cubic field of discriminant −23 shows that (a)(iii) fails without that hypothesis. Only 0.14(b) holds for every number field. The description repeats the phrase ("Layer 0 is classical and holds for every number field").

Suggested wording in all three places: "stated for number fields (Galois ones for the inertia criterion)".

## N01 — One more homonym of *toll*

SamplingFromExpandingNetsPartII §1.4(c) defines a toll toll_y(p) of a mask, which is unrelated to 1.6(d). It could be added to "Words with other meanings elsewhere", next to the toll of PressureLawsAndTaggedPacketsPartII §3.10.

## N02 — The opening overview is long

The text before the first `##` heading runs to about 746 words, against the guideline of about 500 for a long roadmap. The sentence that walks through the chain of roadmaps in the first paragraph is the natural place to shorten.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.14 `IsInertialAt`, (a)(i) | σ = 1; ℚ(i) with c at p = 2, 3; ℚ(√−5) with c at 3, 5 | ‖0‖ = 0 < 1; at 2, ‖2b‖ ≤ 1/2; at 3, ‖−2i‖ = 1; at 5, ‖2b√−5‖ ≤ 5^(−1/2); at 3 in ℚ(√−5), c swaps the primes | inertia, not decomposition; σ = 1 proved inertial in a scratch probe | none |
| 0.14(a)(ii) (Lean, card = e) | ℚ; ℚ(i) at 2, 3; ℚ(√−5) at 2, 3, 5; ℚ(ζ₈) at 2 | 1 = 1; 2 = e₂, 1 = e₃; 2, 1, 2 = e; 4 = e₂ | holds | none |
| 0.14(a)(iii) (Lean) | ℚ(√−5) at 3 and 5; x³ − x − 1 at 23 | 3 ∤ −20, only 1 inertial (both sides true); 5 ∣ −20, c inertial (both false); cubic: 23 ∣ −23, Aut trivial | holds for Galois K; fails without it; Lean carries `IsGalois ℚ K` | none |
| 0.14(b) | ℚ(√−5); ℚ(ζ₅); ℚ(i) with s = {3, 5} | log 2 + (log 5)/2 = 1.497866 = (log 20)/2; 1.207078 on both sides; 0 ≠ 0.693147 | holds; s must contain the discriminant's primes | none |
| 1.1(a), (b), (b′) | ℚ(i), x = 1/2 and x = (1 + i)/2 | house(1/2) = 0; price(scalar(1/2)) = (log 2)/n via b = 2; b = 1 − i, house 0.346574, bx = 1 | (b) is (b′) at r = price + 1/n | none |
| 1.2(a)–(d) | ℚ(√−5) at 3 (unramified) and 5 (ramified); A = 1 at σ = 1, A = 0 at c | at 3 only 1 is inertial, so A is coherent; at 5, A(v, c) = 0 ≠ 1; Σ diff = 1.497866 = rd | (c′) and (d) consistent | none |
| 1.3(b), (c), (e) | order of the composite; (e) at m = 1 | track(AA′) = track(A)∘track(A′) gives vx(y, y′, A)∘vx(x, y, A′); logSize(1) = 0 gives the last claim of (c) | consistent with RestrictionSpacesOfStationsPartII §1.4(a) | none |
| 1.4(a)–(b) | b = 2; A = 0 | price(scalar 2) ≤ (log 2)/n, moderate; br(s, 0) = 2·br(s, 0) forces 0 | follows from ColdPage (4)–(6) | none |
| 1.5(e) headline | I empty; res μ = 0.4, 0.7 with res x = 1.1; res μ = 1, 1 with res x = 3 | empty I: surjective, injective iff res x = 0; rank 1.1·unit equals both dimensions; rank 2·unit against dim V(x) = 3·unit | matches ColdPage (2) and HyperfiniteLengthCategoriesPartIII §3.13 | none |
| 1.5(a), (g) | x < μ_s, and x > μ_s with x ≲_G μ_s | ColdPage (7) and (1) give vx(x, μ_s, 1) = ev; surjective with dim V(x) ≤ dim X(s) gives bijective | holds | none |
| 1.6(d) headline | n = 7, s.t = 0.3, p = 5 in ℚ(√−5); n = 10, s.t = 1/4, p = 2 in ℚ(i) | toll 2.069277 ≤ 2.851004; excess over s.t·c_p 0.137951 ≤ c_p/n = 0.919679; 0.623832 ≤ 1.213008 | holds | none |
| 1.6(e) gap bill | as above, shift m = 0, 2, 20 | X = 2.069277, 1.609438, −2.529117; steps 9, 7, 0; fares X, X, 0, below 2.299197, 1.839358, 0.229920 | holds | none |
| 1.6(a), (b), (f) | X ≤ 0; powMat(p, −1) | step 0 reduces (f) to its first claim; ‖v(1/p)‖ = p > 1, so no FliesV from m to m | direction pinned | none |
| 2.7 | M = 1 and M = 0 | row weight 1 ≤ e^κ iff κ ≥ 0; row sum 0 ≤ e^κ for every κ | matches the guards of RestrictionSpacesOfStations §1.3 | none |
| 2.8 | I empty; one column | mask = 0 × ker ev(s, y); kernel = {ev(s, y)v = br(s, A)ev(s, x)u} | matches Dense/Bill.lean | none |
| 2.9(e) | band (1, 2), t = 1; A = 0 | μ = 0.693147 ≥ 1/quoteMesh; b ≤ 2a holds (RestrictionSpacesOfStations §1.6); htB(0) = 0 ≤ c.y | holds; the manuscript's band cap 0.58 is not the library's rule | none |
| 2.10 | U = ⊥; x = 1 | mass 0, height 0; clause (3) at x = 1 is the definition of mass | matches Rebase/Sync.lean | none |
| 2.11 | unit = 0 | every quotient is 0 ≤ limit(c), and limit(c) > 0 | MeshSale holds for every sheet, as the Check says | none |
| 2.12(f) | Quota at G = EjS_17 | \|Quota\|ₕ = Ej_14 ≤ Ej_17, and Ej_17 is moderate at its own scale | holds by HyperfiniteLengthCategoriesPartII §§2.7(d), 5.14(e) | none |
| 2.13(d)(3), (f) | band (1, 2), t = 1; K0 = 10⁹ and K0 = 1 | μν = 0.346574 against 99·target/10⁶ = 524.53 (holds) and 5.2·10⁻⁷ (fails) | (3) needs a large K0, which 2.12(a) supplies | none |
| Layer 0 guide sentence | x³ − x − 1 | Aut trivial, 23 ramified: the criterion fails for this non-Galois field | the description overstates; the statement itself is right | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | main (under ShortGRH) | yes: §1.2(e), the prime v_σ and the equivalent valuation for an ultrametric normed ℚ_p-algebra | ℂ_p qualifies |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | head 2c122f3 of its open pull request | yes: (a) Unram(K, p) ⟺ e_p = 1 for K Galois; its Conventions define Unram and diffLog | |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | its open pull request | yes: R_K = log\|d_K\|/n_K | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | as above | yes, through 0.14 | |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | as above | yes: rd is R_K transferred | |

Downstream use: 1.5(e) (Summary headline), 9 clauses: plates → RestrictionSpacesOfStationsPartII §2.7; section page → RestrictionSpacesOfStationsPartII §3.8; cold page → RestrictionSpacesOfStationsPartII §3.9; width → RestrictionSpacesOfStationsPartII §1.1; G-small I → HyperfiniteLengthCategoriesPartII §2.7(d); legal family of live, pairwise apart slots → RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStations §1.6, HyperfiniteLengthCategories §4.9; residue sum → HyperfiniteLengthCategoriesPartII §4.12(b); product and tuple map → HyperfiniteLengthCategoriesPartIII §4.15; injective and surjective → HyperfiniteLengthCategoriesPartIII §3.13. Lean: not statable at the pins, as the docstring says.

Downstream use: 1.6(d)–(f) (Summary headline), 8 clauses: slot, s.t and ord → RestrictionSpacesOfStations §1.6; station parameters and menu → RestrictionSpacesOfStations §1.7; fare and step → RestrictionSpacesOfStationsPartII §1.2; sepBill, ratioBill and the flight page → RestrictionSpacesOfStationsPartII §3.10; diff(p) → RestrictionSpacesOfStationsPartII §1.2(b), which is diffLog of PressureLawsAndTaggedPacketsPartIII (Conventions); ≲_G → HyperfiniteLengthCategoriesPartII §1.1; modes and twist → RestrictionSpacesOfStationsPartII §1.6; Sub → RestrictionSpacesOfStationsPartII §2.7. Lean: not statable at the pins, as the docstring says.

Downstream use: 0.14(a)(iii) (Summary headline; used by 1.2(c′) and by LocalDifferentsThroughEmbeddings), 5 clauses: Galois number field → Mathlib `NumberField`, `IsGalois`; prime → `Fact p.Prime`; v : K → ℂ_p → Mathlib `PadicComplex`; discriminant → `NumberField.discr`; inertial at v → `IsInertialAt` (Suggested.lean). Lean: stated, and it elaborates.

- Source locators checked against the texts: Mil20 Theorem 3.35 (p. 60), Theorem 7.58 (pp. 130–131) and Proposition 8.10 (pp. 139–140); OAI26TSF §16.1 (p. 436), §16.1.3 (p. 438), Definition 16.9 (p. 441), Definition 16.12 and Theorem 16.13 (p. 443), §16.4 (p. 451); OAI26BSD §3.4.1 (p. 50) and Definition 3.31 (p. 52). All 197 OAI26lib declaration names were found in the 21 cited files at 25d68c0, none containing `sorry`. I read Place/Inertia.lean, Place/API.lean, Rebase/Contract.lean, Rebase/Offer.lean, Rebase/Budget.lean, Rebase/Sync.lean and Dense/Grid.lean against 0.14 and 2.7–2.13.
- Library declarations opened at the pins (`#check`): Mathlib `PadicComplex`, `Ideal.inertia`, `Ideal.mem_inertia`, `Ideal.card_inertia_eq_ramificationIdxIn`, `Ideal.ramificationIdxIn`, `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.rootDiscr`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Nat.prod_factorization_pow_eq_self`, `Real.log_nat_eq_sum_factorization`, `padicValInt`, `Matrix.scalar`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal`, `Matrix.mulVec`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`; Tau Ceti `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` and `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` (TauCeti/NumberTheory/RamificationInertia/Unramified.lean). All 20 exist with the hypotheses the README states.
- Cross-roadmap citations resolved: the 5 citations on the needs lines (table above). Family-supplier clauses read in the accepted board designs: RestrictionSpacesOfStations §§1.2, 1.3 and 1.6; RestrictionSpacesOfStationsPartII §§1.2, 3.9 and 3.10; HyperfiniteLengthCategoriesPartII §§2.7(d), 5.14(d) and 5.14(e). Each states what the routes use.
- Automatic checks: every check of the gate passed. My own runs of the dependency check ("depcheck: 139 roadmaps, 690 edges, 0 problem(s)", no UPWARD, CYCLE or moved line) and the section check ("0 finding(s)") agree. Elaboration with `lake env lean` gives only the two `sorry` warnings. `#check @` of the three declarations matches README 0.14 (no `variable` block). One-tactic probes (`simp [IsInertialAt]`) leave both theorems open, so neither is padding.
- Overlap check: read SamplingFromExpandingNetsPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousArithmeticRealizationPartII, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIV (the lists on main and by results are empty); nothing shared, only the homonyms toll, rebasing and upgrade. No roadmap states the inertia criterion at an embedding, and the Galois root discriminant of PadicExtensionFamilies is another object.
- Filed text: 13 sections compared; departures: none. The comparison also covered the scope, statuses, ownership and notation paragraphs and the end goal. §2(c) is carried with the hypothesis "an instance of PlaceAPI" written as the one field of PlaceAPI that the filed route names, which is the precise form of the filed statement.
- metadata.toml: topic math.NT, `core = true`, correct for number theory. No change outside the folder, no machine path, no process word.

Source independence: 9 passages compared with 4 sources (OAI26TSF, OAI26BSD, Mil20, and OAI26lib against the docstrings), none reproduced. The longest shared run is 6 words ("a moderate list of disjoint bands", a term of OAI26TSF line 21878). The largest share is OAI26lib, about 23 of 37 locators. Contents were compared with OAI26lib (a file tree) and with OAI26TSF §16.1: independent. The thirteen sections are those of the filed text, in the order the needs lines force (1.2 after 1.1, 1.5 after 1.3–1.4, 1.6 after 1.2, 2.9 after 2.8, 2.11–2.13 after 2.7, 2.9 and 2.10), not the library's alphabetical order or §16.1's subsections.

Research link: Layers 1–2 are the formal steps that the OpenAI Math Release preprints (OpenAI, 2026) use, on finiteness of Tate–Shafarevich groups (§16.1) and on BSD over ℚ (§3.4.1), as formalised in their Lean library; Layer 0 is classical ramification theory (Milne, 2020, Theorems 3.35 and 7.58). This rests on the README and on the four texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: every headline has a closed declaration in the OpenAI library at 25d68c0 (Rectangle/Eval.lean, Rectangle/Gap.lean, Place/Inertia.lean). Field passes: number theory. No author or owner of a cited text matches CBirkbeck.

## Not verifiable

- The five family suppliers exist only as accepted designs on the board, so their clauses were read there; a later package of any of them may renumber what is cited.
- The downstream consumers (RestrictionSpacesOfStationsPartV and PartVI, InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervals, LocalDifferentsThroughEmbeddings) have no roadmap text yet, so what each "is to use" was not checked.
- The OAI26lib definition `IsInertia` (in a Place file the README does not cite) was not opened; 0.14 was compared with `mem_padInertia` and `unram_iff_inertia` instead.

## Source issues

- none

## For the human reviewers

- Layers 1–2 rest on RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII and HyperfiniteLengthCategories with its Parts II and III. All five are accepted board designs, neither on main nor in a pull request. Their sections are cited in the Dependencies paragraphs, not on needs lines, so the repository's checks read none of them.
- Licence: the filed text records OAI26TSF, OAI26BSD and OAI26lib (openai/math) as Apache-2.0 with the appendix's copyright placeholder unfilled. `IsInertialAt` and the two theorems of Suggested.lean restate OAI26lib Place/Inertia.lean under other names and binders.
