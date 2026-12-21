# FIX-RT-ResolutionInPositiveCharacteristic~2

Repair of red-team round 2 (passes a and b) on the head that FIX-RT~1 left. Both passes accepted the roadmap. They raise no finding (F), only small corrections and format notes:

- pass a: C01–C04, N01, N02;
- pass b: C01–C04, N01–N03.

Overlapping items are settled once below, under their qualified ids. Every item has its own section.

Files changed:
- `packages/ResolutionInPositiveCharacteristic/README.md` (ten sentences);
- `additions/centres-of-local-subrings.md` (one sentence);
- `additions/blowup-points-of-submodules.md` (one Check extended);
- `sources.toml` (Jan16 locator and version note).

`Suggested.lean`, `additions.json`, `metadata.toml` and `design/plan.json` are unchanged. No statement of the roadmap changed: each repair is a locator, a wording, a missing hypothesis on a contract line that the unit already carried, a need, or a Check.

## RT-ResolutionInPositiveCharacteristic~2a/C01, RT-ResolutionInPositiveCharacteristic~2b/C03 (small correction) — applied

**Old → new.** 9.4, route step 7: "…which is the condition of Jan16, Definition 4.18." → "…That is the condition for simple normal crossings that Jan16 recalls at the start of its §2 (p. 14 of arXiv v2) and uses in Definition 4.18." The Jan16 entry of the References, and the locator and version note in `sources.toml`, gain §2, p. 14.

**Evidence.**
- Definition 4.18 (Jan16 lines 1889–1897, printed pp. 39–40) only uses the words "simple normal crossing divisor".
- The condition itself comes right after RS2(U) at the start of §2 (Jan16 lines 639–644): components smooth, every ν-fold intersection empty or smooth of pure dimension d − ν.
- The page is printed p. 14: the foot of that page reads "14" (Jan16 line 673), and the foot of the page before reads "13" (line 632).

**Pattern.** Two other places cite Jannsen: the 9.4 heading sentence and the `ResolutionHypothesis` docstring. Both cite Definition 4.18 for the definition of (RS)_k, which is right, so they are unchanged.

## RT-ResolutionInPositiveCharacteristic~2a/C02, RT-ResolutionInPositiveCharacteristic~2b/C02 (small correction) — applied

**Old → new.** The unit for LocalUniformization §0.5 gains a sentence after its definition. For T the valuation ring of V, the centres of T are the centre points of the centres of V of the Conventions, one to one, with the reason. So (b) extends their uniqueness to local subrings. The README's contract line for §0.5 gains the first clause.

**Evidence.**
- The LocalUniformization Conventions on main (*Centres on schemes*) define a centre as a morphism c : Spec V → X whose restriction to Spec K is the generic point. Its Lean form `IsCentre` asks that `Spec.map (algebraMap V K) ≫ c = X.fromSpecStalk (genericPoint X)`, which is the canonical morphism.
- Such a c sends the closed point to x and factors through Spec O_X,x. The composite O_X,x → V → K is the germ map, so O_X,x ⊆ V, and the map is local: V dominates O_X,x.
- Conversely, given domination, Spec V → Spec O_X,x → X restricts to the canonical generic point. The factorisation through the local ring at x is unique, so centre and centre point determine each other.

The word "centre" stays: the README's Layer 6 and 7.1 use it, and the joining sentence settles the reader's question. Neither review asked for a rename.

## RT-ResolutionInPositiveCharacteristic~2a/C03, RT-ResolutionInPositiveCharacteristic~2b/C01 (small correction) — applied

**Old → new.**
- Summary: "That roadmap takes (R)_k below as its input for the second, …" → "In the machine-written Lean proofs of these goals, (R)_k below is an input of the second, …".
- *Downstream consumers*: "records" → "would record"; "Its (R) is" and "Its (R₀) is" → "…, as filed, is"; "can take" → "could take".

**Evidence.**
- The board's triage of DivisorClassesOnSurfacesOverFiniteFields (`packages/DivisorClassesOnSurfacesOverFiniteFields/target.md`, item G3 and list "R. Records") states (B) given A1 only. It keeps (R) and (R) ⇒ (R₀) as records of the Lean's route that "no headline takes … as hypotheses".
- The same item G3 says that the filed (B), given (R) among other inputs, "is the Lean's route".
- The filed "Why it matters" says that the weaker form is used behind both goals "in the source collection's formal proofs".

So the new sentence says whose proofs use (R)_k and (R₀)_k, and keeps both end goals as filed. Its "an input" replaces the old "its input": in that route (R) is one of several inputs ((P_L) and two joints as well). That roadmap has no README anywhere, so the clause-by-clause match is now scoped to its statement as filed (board issue 40622, §13).

**Pattern.** The README names DivisorClassesOnSurfacesOverFiniteFields in only these two places. `Suggested.lean` does not name it. The Summary's opening, "states given named inputs", stays true of the board's plan.

## RT-ResolutionInPositiveCharacteristic~2a/C04, RT-ResolutionInPositiveCharacteristic~2b/N03 (small correction) — not actionable in this package: which of the two additions of SchemeAndStackFoundations §0.32 merges second is a merge-order matter

No edit.

**Why the id stays.** The unit must carry the next free id of SchemeAndStackFoundations Layer 0 on main. On main (784cd2c) the layer ends at §0.31 (README line 2629, "G-rings under henselization and adic completion"), so the next free id is §0.32. The worker's check refuses any other id. The overlaps report confirms that the open revision of SchemeAndStackFoundations adds its own §0.32 (G-rings under strict henselization).

**What happens at merge.** The second to merge renumbers its addition and its citations. Here those are:
- Conventions;
- the Dependencies of Layer 9;
- Scope and ownership;
- the contract line;
- `additions.json`.

At the port the worker applies the unit under the id that main then gives, and this roadmap's citations follow it. Neither review asks for a change in this package. As FIX-DESIGN~4 recorded, the overlaps tool's line "that pull request must merge first" is a false dependency. This roadmap cites §0.32 for its own addition, not for the open revision's section.

## RT-ResolutionInPositiveCharacteristic~2b/C04 (small correction) — applied

**Old → new.** The contract line for IntegralClosureOfIdealsAndReductionsPartII §10.4 under *Exact supplier contracts*: "(a) for a multiplicative set S ⊆ A and M finitely generated" → "(a) for a multiplicative set S ⊆ A with 0 ∉ S and M finitely generated". This is now the unit's hypothesis word for word.

**Evidence.** For 0 ∈ S the ring S⁻¹A is 0, which is not a subring of K, so (a) is not an equality of subsets of K. The only use, in 5.2 (steps 3 and 5), localises at primes, where 0 ∉ S.

**Pattern.** The other contract lines were compared with their units after FIX-RT~1's changes. LocalUniformization §2.6 carries (f), and IntegralClosureOfIdealsAndReductionsPartII §6.9 carries (a′). No other line lags behind its unit.

## RT-ResolutionInPositiveCharacteristic~2a/N01 (format note) — applied

**Old → new.** *Nearby objects*: "Its §6.2 compactifies … through the projective closure of its §6.1" → "ResolutionOfSingularitiesCharacteristicZero §6.2 compactifies … through the projective closure of ResolutionOfSingularitiesCharacteristicZero §6.1".

**Evidence.** On main (784cd2c) these are "### 6.1 Projective closure" and "### 6.2 SNC compactification" (README lines 854 and 866).

**Pattern.** A search of the README and the units for "its §", "their §" and "there §" finds no other shorthand.

## RT-ResolutionInPositiveCharacteristic~2a/N02 (format note) — applied

**Old → new.** The Check "Minimality is needed" of the unit for LocalUniformization §2.6 gains this sentence: "Minimality runs down the domination order: R₀ is a blow-up point by (b) although V dominates it, so the reversed condition, S ⊆ R for every such S dominating R, would reject R₀ and admit V."

**Evidence.**
- R₀ = k[x, y/x] localised at (x, y/x) is the localisation of a chart at a prime, so it is a blow-up point by (b).
- V, the valuation ring of the order valuation of the regular local R₀, contains A and dominates R₀. It has v(x) = v(y/x) = 1 and v(y) = 2, so M·V = x·V is principal. V ⊄ R₀: y/x² = (y/x)/x has value 0, so it lies in V, but it is not in R₀, where x and y/x are non-associate primes. So the reversed variant rejects R₀.
- V is admitted by the reversed variant: a valuation ring is maximal for domination, so a local S dominating V equals V.

The Lean `IsBlowupPoint` has the direction of the unit (`IsDominatedBy S R → R ≤ S`), so it is unchanged.

## RT-ResolutionInPositiveCharacteristic~2b/N01 (format note) — applied

**Old → new.** 9.4, (RS2)_k: "has an open immersion U → X into a scheme X smooth and projective over k" → "has an open immersion U → X over k into a scheme X smooth and projective over k".

**Evidence.**
- The Lean `ResolutionHypothesis` asks `j ≫ X ↘ Spec (.of k) = π`, and its docstring already says "over k".
- Jannsen's (RS2)_L (Jan16 line 1895) is a statement about varieties over L.
- The condition matters: over 𝔽₄, an open immersion composed with the Frobenius automorphism of the base is an open immersion of schemes but not over k.

**Pattern.** (RS1)_k already asks "X̃ smooth over k", the Lean's `Smooth (f ≫ π)`. 9.4(a) and (c) say "over k".

## RT-ResolutionInPositiveCharacteristic~2b/N02 (format note) — applied

**Old → new.**
- 6.3 *Needs:*: "… `…isIntegral_blowup` and `…isIso_blowupToBase_restrict_compl_support`." → "… `…isIntegral_blowup`, `…isIso_blowupToBase_restrict_compl_support` and `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian`."
- Layer 6 Dependencies: "integrality of blow-ups" → "integrality and properness of blow-ups".

**Evidence.**
- Step 5 uses that Y is separated because Y → X is proper. The declaration is the instance at `TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean:224` (pinned Tau Ceti, namespace `AlgebraicGeometry.Scheme.IdealSheafData`). Its only hypothesis is `[IsLocallyNoetherian X]`.
- X is of finite type over k, hence locally Noetherian.
- The declaration is already listed under *Exact supplier contracts*, From Tau Ceti, Blow-ups, for 6.3.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.4 (RS2)_k with "over k" | U = 𝔸¹_k ⊆ ℙ¹_k; U = 𝔾_m; k = 𝔽₄ with j twisted by Frobenius of 𝔽₄ | standard j: j ≫ (ℙ¹ → Spec k) = π, boundary {∞}; 𝔾_m: boundary {0, ∞}; twisted j: open immersion, but j ≫ str = Frob ∘ π ≠ π | "over k" excludes the twisted map, as the Lean does | wording only |
| 9.4 step 7 (Jannsen's condition) | 𝔾_m² ⊆ ℙ¹ × ℙ¹; three concurrent lines in ℙ² | four boundary lines, 2-fold intersections = 4 points, dim 0 = d − ν = 2 − 2, 3-fold empty; concurrent lines: 3-fold intersection a point of dim 0 ≠ −1 = 2 − 3 | first is SNC in Jannsen's sense, second is not; codim ν ⇔ dim d − ν | locator only |
| contract line §10.4 (a) | A = k[x], M = (x), S = {xⁿ}; S ∋ 0 | (A : M) = x⁻¹A, S⁻¹(A : M) = k[x, x⁻¹] = (k[x, x⁻¹] : k[x, x⁻¹]); 0 ∈ S gives S⁻¹A = 0 | holds with 0 ∉ S | hypothesis added |
| unit §0.5, joining sentence | X = ℙ¹, V = k[x]_(x); trivial V = K; doubled origin | O_0 = V dominated; O_∞ = k[x⁻¹]_(x⁻¹) has x⁻¹ ∉ V; O_η = K ⊄ V; trivial V: only η, centre Spec K → X; doubled origin: two points, two morphisms | centres of T = V ↔ centres of V, one to one | sentence added |
| unit §2.6, extended Check | R₀ = k[x, y/x]_(x, y/x), V its order valuation ring, M = (x, y) | v(x) = v(y/x) = 1, v(y) = 2, M·V = x·V; y/x² ∈ V (value 0), y/x² ∉ R₀; S dominating V forces S = V | correct definition: R₀ point, V not; reversed: V point, R₀ not | Check extended |
| 6.3 step 5 with the new need | X = 𝔸², I = (x, y); doubled origin excluded by standing separatedness | blow-up Y ⊆ 𝔸² × ℙ¹ is proper over 𝔸², separated; X locally Noetherian (finite type over k) | instance applies; Y separated | need named |
| Summary sentence | the board's plan for DivisorClassesOnSurfacesOverFiniteFields (G3); filed "Why it matters" | (B) given A1 in that plan; (R) an input of the Lean route to (B); (R₀) behind both in the source's proofs | true of the Lean proofs; both end goals kept | reworded |
| *Downstream consumers*, DivisorClassesOnSurfacesOverFiniteFields | filed §13 against 2.3 and 8.1 | five clauses matched as before; tense now conditional | clause-by-clause match unchanged | reworded |
| *Nearby objects*, ResolutionOfSingularitiesCharacteristicZero §§6.1, 6.2 | main headings | §6.1 "Projective closure", §6.2 "SNC compactification" | citation resolves | written in full |

No Lean declaration changed, so no `#check @name` comparison was needed. The 35 elaborated types in `signatures.md` stand as they were.

## Checks

- **Elaboration.** From the content checkout: `lake env lean packages/ResolutionInPositiveCharacteristic/Suggested.lean` exits 0 in 2.9 s. It prints 12 warnings "declaration uses `sorry`", at lines 120, 241, 278, 288, 300, 312, 327, 341, 353, 364, 388 and 396, and no error. No `TauCeti.*` module had to be built.
- **Dependency check**, as run:

      depcheck: 69 roadmaps, 253 edges, 0 problem(s)

- **Section check**, as run:

      sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **The worker's own checks**, run with the worker's Python:
  - `additions.package_problems` on the package against `content/TauCetiRoadmap`: no problems;
  - `gates.manifest_text_problems` on `sources.toml`: no problems;
  - `board.file_problems` on each changed file: no problems.
- **Ownership against open pull requests.** No new construction is stated. The changes are a sentence in one unit, a Check in another, a need, a hypothesis already in the unit, and locators. The ownership searches of FIX-RT~1 stand.

### Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | LocalUniformization Layer 0 (§0.5) | unit; Layer 0 on main ends at §0.4 | yes | (b), uniqueness on the separated Y |
| 6.3 | LocalUniformization Layer 2 (§2.6) | unit; Layer 2 on main ends at §2.5 | yes | the definition and (b) |
| 9.4 | SchemeAndStackFoundations Layer 4 (§4.26) | unit; Layer 4 on main ends at §4.25 | yes | (b) |
| 9.4 | StableReduction Layer 2 (§2.9) | unit; Layer 2 on main ends at §2.8 | yes | (b), (c) |
| *Nearby objects* | ResolutionOfSingularitiesCharacteristicZero §§6.1, 6.2 | main | yes | projective closure; SNC compactification |
| unit §0.5 | LocalUniformization §0.1 and its Conventions (*Centres on schemes*) | main | yes | domination; centres and centre points |
| contract line §10.4 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | unit; Layer 10 on main ends at §10.3 | yes | (a) with 0 ∉ S |
| *Downstream consumers*, Summary | DivisorClassesOnSurfacesOverFiniteFields | board package, triage only, no README | not a supplier | named as the planned consumer |

## For the maintainer

- Question of pass b, on whether the supplier units should carry Lean declarations. They do not, deliberately, as at the package stage. LocalUniformization, StableReduction, SchemeAndStackFoundations and IntegralClosureOfIdealsAndReductionsPartII each have a `Suggested.lean`, but these state headline theorems, not one signature per section. None of the eight units is a headline of its supplier.
- SchemeAndStackFoundations §0.32 is added both by this package and by the open revision of SchemeAndStackFoundations. The second to merge renumbers. Do not name that revision as a dependency of this pull request: this roadmap does not use its §0.32.
- Every name other roadmaps cite is unchanged. The unit for LocalUniformization §0.5 now links its point-centres to that roadmap's centres of valuations. Its statement and its ids are unchanged.
- Free disk on the worker at elaboration: 20 548 931 584 bytes, just above the 20×10⁹ floor below which elaboration is refused.

## Beyond the filed text

- Unit LocalUniformization §0.5: the sentence identifying centres of a valuation ring with the centre points of LocalUniformization's centres.
- Unit LocalUniformization §2.6: the extended Check on the direction of minimality.
- 9.4 and References: the Jan16 §2 locator (p. 14) for the condition for simple normal crossings. (RS)_k itself, a triage addition, was already beyond the filed text.
- 6.3: the need for properness of blow-ups, already used by its route.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §4, note on (g) (ResolutionOfSingularitiesCharacteristicZero §6.2) | *Nearby objects*, first bullet | same (§§6.1 and 6.2 now written with the roadmap's name) |
| §5 (points of a blow-up inside the function field) | unit LocalUniformization §2.6 | same; one Check extended, no statement changed |
| §7, route (colons by finitely generated subspaces commute with localisation) | unit IntegralClosureOfIdealsAndReductionsPartII §10.4; its contract line | same; the contract line now carries the unit's 0 ∉ S |
| §9, route (a) (centres of local algebras on X, unique on a separated X) | unit LocalUniformization §0.5; its contract line | same; one sentence relates it to LocalUniformization's centres |
| §13 (the input (R) of DivisorClassesOnSurfacesOverFiniteFields) | *Downstream consumers* | reworded: conditional tense, the match scoped to that roadmap's statement as filed |
| "Why it matters" (end goals; (R) the input for the second, (R₀) behind both) | Summary | reworded: both end goals kept; the use of (R)_k and (R₀)_k is attributed to the Lean proofs of those goals |
