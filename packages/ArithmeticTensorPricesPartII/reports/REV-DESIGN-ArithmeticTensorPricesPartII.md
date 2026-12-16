<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36596#issuecomment-7789343775 -->
Review (claude) of ff28a62

Verdict: needs_changes

**Source independence:** 14 passages compared with 5 sources, none shared; largest share OAI26lib, 26 of the 33 locator lines; contents compared with the folder tree of OAI26lib: independent (Layers 3 to 7 each draw mainly on one folder, but the layer order is not the library's import order and Layers 8 and 9 mix five folders). About a third of the modules the design cites could not be read (list under "Not verifiable").

**Research link:** Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum; Layers 6 to 9 state results announced in the unrefereed OpenAI preprints of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The height obstruction 9.1 is proved through a construction that the Scope section says no roadmap owns, so every existence statement of Layer 9 rests on an unowned prerequisite

   Section 9.1 is the one place where a geometric price is constructed; 9.2(a)–(c) and 9.3(b)–(c) all start from it, and the Summary names them as the reason for the roadmap. An implementer of 9.1 finds a route of three steps whose first is "the library builds a tight conic profile with the height property" (step 1 of the route of 9.1). Neither a profile, nor "tight", nor "conic", nor the height property of a profile is defined in the README or in a supplier, and the Scope section lists, under "Not in this roadmap, and owned by no roadmap", the "prices of tensors over a number field defined by integral dual tests, which appear only inside the route of 9.1". So the route uses an object that the roadmap itself declares unowned, and the Depth line says the folder that builds it "was followed only in part".

   I checked what the statement rests on in the library. The assembly (OAI26lib, ExtendedRiemannHypothesis/Price/TensorHeight.lean, lines 51–56 of the module) obtains the obstruction from three further statements: the laws of a tensor price from the transfer laws, the robust bound and the wire geometry; a cube amplification; and the passage from these estimates to the obstruction. The property itself is `Height` (Transcendence/Schanuel/ThermalPrice/Height.lean, lines 32–42), stated for a profile, and the passage from a profile to a homogeneous price with the obstruction at natural rates and the bound by the upper price is `exists_of_heightObstruction` (Price/HeightProfile.lean, line 186). The statement of 9.1 agrees with `Height` (the dyadic clause is `DyadicNormBound`, lines 26–28, read in bits), so the statement is correctly transcribed; what is missing is the plan.

   The smallest change: give Layer 9 the targets the route needs, before 9.1, each with its hypotheses and its locator. (i) The definition of a profile and of the dual-test function it carries, with "tight" and "conic" defined. (ii) The laws of that function from 8.3, 6.1 and ArithmeticTensorPrices 1.1–1.5. (iii) The amplification step that gives the height property. (iv) The statement that log₂ of a tight conic profile is a geometric price over ℂ which is at most UP_ℂ. Then delete the line on dual-test prices from the Scope list, since the roadmap owns them. If these cannot be stated at the depth reached, 9.1 cannot be a target of this roadmap as it stands, and the Summary should say that the existence statements are conditional on it.

2. **F02** (P2) The route of 8.1 names four inputs, none of which is stated in the README, a supplier or the pinned libraries

   The failure of the two-error crossing rule is used by 8.2(a), and through it by 8.2(b)–(c), 8.3, 9.1, 9.2 and 9.3. Its route (8.1, steps 1–3) consists of the words "patch", "host configuration", "compression", "two phases" and "host diagonal", none of which is defined, and it ends: "The assembly takes four inputs: the host diagonal, crossing implies patch, patch implies compression, and compression implies each phase." An implementer has the statement and a folder name, and the Depth line records that about 30 % of that folder was followed.

   The statement itself is right: I opened the library's definition (OAI26lib, Transcendence/Tensor/Diagonal/PatchCrossing.lean, lines 74–85 of the module) and it is the rule of ArithmeticTensorPrices 5.1 with integer errors, which is equivalent for the real tensor X_w by ArithmeticTensorPrices 3.1; 8.1 is its exact negation, with the quantifiers in the right order (A and D first, then every C). The assembly (Diagonal/Final.lean, lines 47–56) takes five hypotheses: the host diagonal, crossing implies patch, patch implies compression, and compression implies each of two phases.

   The smallest change: state those five as targets of Layer 8 (or of a layer of their own before it), with the definitions of a host, a patch, a compression and the two phases, their hypotheses and their locators, and make 8.1 their consequence. The sentence on constants of size 10^5000 and on side conditions "decided by kernel evaluation" should then say which target carries them, since a roadmap states no large computation.

3. **F03** (P2) 8.2(b) and (c) apply 6.1 and 6.2 to a class of functionals that the README never defines, and 6.1 as stated does not cover modular functionals

   Step 2 of the route of 8.2 says that "the wire pseudometrics of the library's modular-mode functionals on finite sets of sites form a class 𝒞 as in 6.2", that the class is closed "because the functionals form a compact set", that it "allows insertion of points", and that "its members satisfy the laws of 6.1 through the price laws on strict trajectories". But 6.1 is stated for a price on a finite set over a field in the sense of SpectralPointsOfPlacedTensors 4.1, a function on all tensors with a sum constant; a modular functional of 5.2 is defined on tensors with entries 0 and 1 only and has no sum law, and the Conventions say that its extension to a price is open. So 6.1 does not apply to the objects of 8.2, and closedness and insertion are claimed for a class the roadmap has not introduced.

   In the library the objects are different from the modular functionals of 5.2: a function on trajectories of finite sets of 0/1 tensors that is monotone, additive under products and takes the maximum on unions (OAI26lib, Transcendence/Tensor/Tropical/Separation.lean, lines 32–35 of the module). The three facts that 8.2 uses are separate statements about them (Tropical/Laws.lean): such a function in the modular mode extends to the strict mode, where it gives a price over ℂ with a sum penalty, so the wire laws apply (lines 309–319); the set of such functions with a bounded value on one star is compact, so the wire pseudometrics form a closed set (lines 321–341); and a point can be inserted on a segment (lines 346–366). The same undefined objects carry step 3 of the route of 5.2 ("the library's transaction preorder" on "trajectories of finite sets") and step 3 of the route of 8.2 ("strict transaction", "tropical comparison").

   The smallest change: add to Layer 5 a section that defines these functions (the roadmap's own name for them; they are not the modular functionals of 5.2) and states, with locators: restriction to single tensors gives a modular functional; extension from the modular to the strict mode with the same wire pseudometric, and the price over ℂ it defines; compactness; insertion of a point. Then let 8.2 list that section in its *Needs* and say that 𝒞 is the class of their wire pseudometrics. With this, 6.1 is applied to a price, as it is stated.

4. **F04** (P2) Step 1 of the route of 4.3 applies the Gauss extension 4.2 to the trivial absolute value, which 4.2 excludes, and the reason it gives is false

   Step 1 of the route of 4.3 reads: "P₀ is the Gauss extension (4.2) of H for the trivial absolute value; it exists because the value group of the trivial absolute value on B is generated by the e^(−s)." Section 4.2 extends a local price "for an absolute value v whose logarithms on A^× are dense in ℝ". For the trivial absolute value on A the logarithms on A^× are {0}, so 4.2 gives nothing, and no statement about B changes that: the hypothesis is on A. An implementer who follows the step has no P₀.

   The library does not build P₀ that way. It takes, at one finite place v, the compact space of Gauss extensions of the samples for all exponents t ≤ 1, and P₀ is a point of that space at which every loss vanishes, found by compactness as t tends to 0 (OAI26lib, Beal/Gauss/MeanFormula.lean, lines 173–214 of the module). It agrees with H on tensors over A with algebraic-integer entries (line 171), and from that its absolute value is trivial on A (lines 217–233). This matches the statement of 4.3, which I checked against the structure `Core` (Beal/Gauss/Core.lean, lines 38–55): the bullets on the coefficient bound, on domination, on homogeneity, on continuity and the mean formula with the average over the embeddings are its five fields.

   The smallest change: replace step 1 by "P₀ is a limit point, as t → 0, of Gauss extensions (4.2) of samples of H at one finite place; compactness of that space gives a point where every loss is zero, and there P₀ = H on tensors with algebraic-integer entries, which forces its absolute value to be trivial on A." The statement of 4.3 needs no change.

5. **F05** (P2) The Check of 3.2 calls the set {T = 0 or b ≥ 0} the most generous one-sided price, but the set of all pairs is a one-sided price too

   The second Check of 3.2 says: "The set of pairs with T = 0 or b ≥ 0 is a one-sided price, the most generous one, since every budget in the axioms is nonnegative." The first half is true (I went through the six axioms). The second is not: the set of all pairs (T, b) satisfies every axiom, since each axiom only asserts affordability, and it contains pairs with T ≠ 0 and b < 0. The axioms give no lower bound on budgets, which is the point of a one-sided price, and the library's structure has none either (OAI26lib, ABC/Cost/UpperDefs.lean, lines 37–57 of the module).

   The smallest change: drop "the most generous one, since every budget in the axioms is nonnegative", and, if a degenerate case is wanted, add that the set of all pairs is also a one-sided price, so the axioms alone bound nothing from below and (recover) of 3.3 is what does.

**Summary.** The design needs changes. The statements I could test are correct: all fifteen sampled targets agree with the library modules they cite, and every Check but one recomputes. The five findings concern what the roadmap does not own or says wrongly beside its results: the keystone 9.1 rests on a construction that the Scope section assigns to no roadmap (P1); the routes of 8.1 and of 8.2(b)–(c) use inputs that are stated nowhere (P2 each); step 1 of the route of 4.3 applies 4.2 against its own hypothesis (P2); and one Check of 3.2 is false (P2). There are seven small corrections and three format notes, none blocking.

**Source independence:** 14 passages compared with 5 sources, none shared; largest share OAI26lib, 26 of the 33 locator lines; contents compared with the folder tree of OAI26lib: independent (Layers 3 to 7 each draw mainly on one folder, but the layer order is not the library's import order and Layers 8 and 9 mix five folders). About a third of the modules the design cites could not be read (list under "Not verifiable").

**Research link:** Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum; Layers 6 to 9 state results announced in the unrefereed OpenAI preprints of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

## C01 — The route of 5.1 for direct sums does not cover the mixed words of (X ⊕ X′)^⊗n

Step 3 says "take direct sums of the two approximations". The direct sum of approximations of X^⊗n and X′^⊗n approximates X^⊗n ⊕ X′^⊗n, while (X ⊕ X′)^⊗n is a direct sum over 2ⁿ words of products X^⊗k ⊗ X′^⊗(n−k), and for small k the hypothesis X ⪯₂ Y gives no approximation of X^⊗k to precision cn. The statement is true; the route needs two more sentences. Fix θ > 0 small. For θn ≤ k ≤ (1 − θ)n use the two hypotheses at precision c/θ and multiply as in the product case, choosing the second precision after the first height. For k < θn write X^⊗k as the sum of its at most d_X^(θn) entries times basis tensors; each is, up to an error in 2^(cn)·ℤ, a restriction of Y^⊗k by matrices of linear height (a nonzero entry y = 2^a·m of Y, m odd, and an inverse of m^k modulo a power of 2, as in ArithmeticTensorPrices 5.3(c)); the count d_X^(θn) is at most 2^(εn) for small θ. Since the Depth line says "in full", would you add this.

## C02 — The route of 5.3(a) ends with ArithmeticTensorPrices 5.3(c), which needs an exact resolution that ⪯₂ does not give

Step 3 says that "the same bookkeeping ends with ArithmeticTensorPrices 5.3(c)". That lemma starts from exact rational resolutions; the duality 5.2 gives a two-error approximation. The conclusion is reached more directly. For a modular functional φ with a tree-like wire pseudometric, φ(X_k) = k·(d(1, 3) + d(2, 4)) ≤ max(φ(Y₁^⊗k), φ(Y₂^⊗k)) ≤ φ(Z_k), so X_k ⪯₂ Z_k by 5.2, and unfolding ⪯₂ at ε with (k + 1)·2^ε < 2^(k/D) and c = Ak gives the rule of ArithmeticTensorPrices 5.1 itself, after clearing the dyadic denominators of the tables into the exponent e. The library argues this way (OAI26lib, Transcendence/Tensor/Tropical/Crossing.lean, lines 218–259 of the module). Cite 5.1 there instead of 5.3(c).

## C03 — "Taking real parts" does not turn a block discount with Gaussian-integer errors into one with integer errors

Step 4 of the route of 8.2 passes from the discounts of ArithmeticTensorPrices 7.1 (closeness with Gaussian integers) to the library's (integer errors, OAI26lib, Robust/BlockSpec.lean, lines 50–54 of the module) by "taking real parts, as in 5.2". The real part of a product of k letters is not the product of the real parts. The passage works with more care: take as letters the real parts, the imaginary parts and the negatives of the imaginary parts of products of r letters, and for each word and each even set of imaginary positions one word whose number of negated letters has the right parity. The alphabet grows by a factor 3 per block of r letters and each price by the sum constant of the upper price, and both losses per copy tend to 0 as r grows, so η and δ change by as little as wanted. Say so in step 4.

## C04 — The midpoint rule of 3.2 is weaker than the one it cites

3.2 asks that "both placements lie in a set S with V₁(S) ≤ w". The library's rule constrains only the second placement: the first is free, and S need only contain the legs in the second (OAI26lib, ABC/Cost/UpperDefs.lean, lines 63–69 of the module; its docstring says "when the second endpoint width is at most w"). Residue recovery in 3.3 is defined through this rule, so the property proved there is weaker than the source's. The API bullet of 3.2 (a geometric price has the rule for every (w, N)) holds for the stronger form as well. State the rule with the hypothesis on the second placement only.

## C05 — `AddMonoidAlgebra.gaussNorm` is the Gauss norm of radius one; the weighted norm of 4.2 is not that declaration

4.2 and the list "From Tau Ceti" call `AddMonoidAlgebra.gaussNorm` "the weighted Gauss norm" and cite `AddMonoidAlgebra.gaussNorm_mul` for the multiplicativity of "the Gauss norm with weights e^(−s) on the variables". At the pin the definition is the largest value of v on the coefficients, with no weights (`TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean`, its docstring: "the Gauss norm of radius one"), and `gaussNorm_mul` needs exponents with unique sums. The weighted statement in one variable is Mathlib's `Polynomial.gaussNorm_mul` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`), with a radius c > 0; several variables follow one at a time. Cite that for step 1 of 4.2 and describe the Tau Ceti declaration as it is.

## C06 — 9.2 takes "a geometric price over ℂ is at most UP_ℂ" from a Check of 2.2

Step 3 of the route of 9.2 cites "the second Check of 2.2" for the bound H ≤ UP_ℂ. The argument there is right (a short supply, the wire law and the sum bound give H(T) ≤ p + ε(1 + V₁(S)); I redid it against SpectralPointsOfPlacedTensors 6.1), but a Check is a test, and here it is an input of 9.2(a) and (b). State it as a result of 2.2, or of 9.2, with its *Needs* (SpectralPointsOfPlacedTensors 6.1, ArithmeticTensorPrices 9.2), and keep a numerical instance as the Check.

## C07 — The Scope section does not say that two suppliers assign part of this roadmap's material elsewhere

SpectralPointsOfPlacedTensors, in its Scope section, lists "convexity of prices along segments and the shifted crossing decomposition" and "the tensor-free metric theorem" as owned by no roadmap and adds that "an extension stating them is a Part II of this roadmap"; here they are Layer 6. ArithmeticTensorPrices, in its Scope section, lists as "planned for ArithmeticTensorPricesPartII" tree decompositions, dual-test prices and point counts of adelic balls, which this README lists as owned by no roadmap. A reader of the three texts cannot tell who owns what. Say in the Scope section that Layer 6 is owned here although SpectralPointsOfPlacedTensors names it for its own continuation, and that the three topics of the base's list are not taken up here (or, after R01, that dual-test prices are).

## N01 — Routes use the library's working vocabulary without definition

"Relay kernels", "admissible prices", "tight on wires" and "the shared-bit law" (2.2), "rays" and "strict trajectories" (8.2), "basket" (5.3), "transaction" (5.2, 8.2). Define each where it first appears or say it in plain words; those of 8.2 and 5.2 are covered by R03.

## N02 — Small slips of form

In the References, "Theorem A.1 (pp. 6)" should be "(p. 6)". In 6.2(b) the domination should read d ≤ s·‖p(f(·)) − p(f(·))‖. In the *Needs* of 2.4, `tensorRank` is `TauCeti.CoordTensor.tensorRank`. In 5.1, c′ must be an integer (round log₂ d_Y up) and ε ≤ 2 may be assumed. In step 1 of 2.4 the price is also restricted from σ(F)(i) to σ(F), which 2.3(a) does not cover (it is immediate: restrict the samples too).

## N03 — The Summary says the routes "follow the formal library", and the Depth lines narrate the reading

"Its routes follow the formal library OAI26lib, to the depth each section records" and the lines "Depth: at head level (… were read …)" describe how the text was prepared. Would you say instead where each result is located and which steps are written out here, in the present tense.

## Questions for the author

- 2.1 is stated for local prices at any width function on any set and for any fixed rates. The rates are fine (the obstruction at (α, γ) at every tensor gives it at (α/k, γ/k) by passing to T^⊗k). For the width function the library's theorem is for homogeneous plane prices; I found no use of homogeneity in Height/Obstruction.lean, but could not read Height/Amp.lean or Price/Sum.lean. Did you check those two?
- 4.2: is the family of injections m_J part of the library's statement, or of the arena it constructs? I could not read Beal/Gauss/Extend.lean.
- 8.3(b) asks for "legs in a set of width 100": is 100 a width of the set in the sense of SpectralPointsOfPlacedTensors 6.1 (as the library's hypothesis reads), rather than a bound on V₁?

## Supplier order

Output of the dependency check on the design:

    candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 131 edges, 0 problem(s)

No upward or cyclic edge. Inside the roadmap: Layers 1–4 need nothing from 5–8; 8 needs 5, 6, 7; 9 needs 2, 3, 4, 5, 6, 8. No section needs a later one.

The base, ArithmeticTensorPrices, is on neither the main branch, the open roadmap pull requests nor the merge order: it is a design on the board whose second review asks for one change (in its 10.1, which this roadmap does not cite). I resolved the citations against that design as submitted; its section numbers may still move.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices 8.1–8.4, 9.1, 9.2 | board design | yes | sum bound 9.2(a), moving leg 9.2(c) |
| 1.1 | SpectralPointsOfPlacedTensors 1.2, 1.4 | open head | yes | |
| 1.2 | ArithmeticTensorPrices 8.5, 9.1, 9.2(c) | board design | yes | entry bound, one-site value |
| 1.3 | ArithmeticTensorPrices 8.1, 8.3–8.5, 9.1, 9.2; 10.2 (Check) | board design | yes | 10.2(a) gives a·log₂(1 + 3^(−1/a)) |
| 2.1 | ArithmeticTensorPrices 2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1 | board design | yes | 2.5 is the covering by adelic balls |
| 2.2 | SpectralPointsOfPlacedTensors 6.1–6.4 | open head | yes | UP, (R10) |
| 2.2 | ArithmeticTensorPrices 8.3–8.5, 9.2, 11.1, 12.1 | board design | yes | |
| 2.3 | ArithmeticTensorPrices 2.1, 2.2, 12.1 | board design | yes | 2.2: arch does not depend on the field |
| 2.3 | SubspaceTheorem 0.1 | main | yes | absolute values above a place |
| 2.3 | GlobalNumberFields Layer 0 | main (completed) | yes | functoriality with local degrees |
| 2.4 | ArithmeticTensorPrices 8.3–8.5, 9.1, 9.3(a), 12.1 | board design | yes | rank bound 9.3(a) |
| 2.4 | AsymptoticSpectra 3.1 | main | yes | tensor rank |
| 3.1 | ArithmeticTensorPrices 2.1–2.5, 9.2, 11.1 | board design | yes | |
| 3.2 | ArithmeticTensorPrices 8.5, 9.2; SpectralPointsOfPlacedTensors 1.2, 1.4 | board design; open head | yes | |
| 3.3 | ArithmeticTensorPrices 9.2, 12.1, 12.3 | board design | yes | 12.3 counts places without a close sample |
| 4.2 | ArithmeticTensorPrices 8.1, 8.3, 8.4, 9.2 | board design | yes | |
| 4.3 | ArithmeticTensorPrices 2.1, 2.2, 8.3, 8.4, 9.2, 12.1 | board design | yes | |
| 5.1 | ArithmeticTensorPrices 3.1, 4.1; SpectralPointsOfPlacedTensors 1.4 | board design; open head | yes | 4.1 says transitivity is not stated there |
| 5.2 | ArithmeticTensorPrices 3.1, 4.1, 4.2 | board design | yes | flattening ranks are modular prices |
| 5.2 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1 | open head | yes | a price is additive, so it restricts to a modular functional |
| 5.3 | SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2 | open head | yes | step 2 of 9.2 is the comparison used |
| 5.3 | ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3 | board design | yes for (b); (a) see C02 | |
| 5.3 | AsymptoticSpectra 1.2, 3.1 | main | yes | |
| 6.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1–4.4, 5.1 | open head | yes | |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | main | yes | 6.2 is the parallelogram characterisation |
| 7.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1–6.5; ArithmeticTensorPrices 3.1 | open head; board design | yes | |
| 7.2 | SpectralPointsOfPlacedTensors 6.1; ArithmeticTensorPrices 3.1, 3.3, 6.1, 6.2, 7.1–7.3 | open head; board design | yes | 3.3(a) is the bound of the Check |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3; SpectralPointsOfPlacedTensors 9.1 | board design; open head | yes | |
| 8.2 | ArithmeticTensorPrices 7.1–7.3 | board design | yes | Gaussian errors, see C03 |
| 8.3 | SpectralPointsOfPlacedTensors 3.1, 6.1; ArithmeticTensorPrices 1.1–1.5 | open head; board design | yes | |
| 9.1 | ArithmeticTensorPrices 1.5, 2.1–2.5, 8.5, 9.2 | board design | yes, but see R01 | |
| 9.2 | ArithmeticTensorPrices 8.5, 9.2, 11.1 | board design | yes | |
| 9.3 | SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.2; ArithmeticTensorPrices 9.3 | open head; board design | yes | 9.3(b)–(d) of the base |

## Duplication and ownership

By object, in the roadmaps on main, the open roadmap pull requests and the pinned libraries: no other text states a Kirszbraun-type extension, residue or geometric prices, the two-error crossing rule or the crossing inequality of 6.1 (the phrase "tensor-free metric theorem" occurs only in the Scope section of SpectralPointsOfPlacedTensors, as unowned; see C07). The four-point criterion of SpectralPointsOfPlacedTensors 9.2 is cited, not restated; 5.3(b) reruns its step 2 with heights, which that section does not record. CATZeroSpaces owns Busemann convexity of CAT(0) spaces; 6.1 is a different statement (about wire pseudometrics of prices). Mathlib has the extension theorem of 4.1 and the one-variable weighted Gauss norm (C05). Ownership against the board's other packages could be checked only for ArithmeticTensorPrices and SpectralPointsOfPlacedTensors.

Overlap check: read SpectralPointsOfPlacedTensors, CATZeroSpaces, AsymptoticSpectra (BilinearComplexityAndBorderRank and GroupTheoreticMatrixMultiplication by search only); the wire laws and the tensor-free metric theorem are owned here (SpectralPointsOfPlacedTensors disowns them, C07); nothing else shared.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 joint convexity | wire, x_b = (1, 0), y_b = (0, 1), t = 1/2; cut pseudometric with t ∈ (0, 1) | 0.7071 ≤ 1; for a cut the hypothesis forces d(x_i, y_i) = 0, both sides equal | holds | none |
| 1.2(a) translation | hypothesis of 1.1 for y = c/t: ‖x − z‖ = t‖x − c/t‖, ‖z − y‖ = (1 − t)‖x − c/t‖; cut price across p₁ < 0 | both identities exact; cut price gives g, then 0 after translation by (2, 0) | holds; the norm hypothesis is needed | none |
| 1.2(b) subadditivity | wire, same points | √2 ≈ 1.414 ≤ 2 | holds | none |
| 1.3 residue price | diag(1, 3) at 3: a = 1, 1/2, 1/4; diag(1, 4); j onto 𝔽₂ | 0.41504, 0.15200, 0.01770 → 0; rate 1; scalar 3 gives −1.585/a → −∞ | holds; f(a)/a nondecreasing because f convex and f(0) ≤ 0 | none |
| 2.1 obstruction ⇒ height | scalar 3 at s = {3}; rates | a₃ ≥ −1.585, a₃ + arch = 0 at threshold; (α, γ) at T^⊗k is (α/k, γ/k) at T | holds on the instance | question on widths |
| 2.2 height + upper price ⇒ product formula | one point, T = 30; where the upper price enters | −4.907 + 4.907 = 0; the library uses the bound only on integer kernels (Envelope/Relay.lean, lines 61–72) | holds; weakening to integer tensors is justified | C06 |
| 2.3(a) subfields | ℚ ⊂ ℚ(i) at 2, 3, 5 | weights 1; 1; 1/2 + 1/2; best place above v dominates the weighted sum | holds | none |
| 2.3(b) | kernel of ρ | maximal and nonzero, so a finite place; ρ(r) = 0 ⇔ \|r\|_𝔭 < 1 | holds | none |
| 2.4(a), (b) | bounds for the ultralimit; values of u on ℚ(x); finitely generated fields | 0 ≤ H_F ≤ W(S)·log₂ R; finitely many values; embed in ℂ | holds | N02 |
| 3.1 placewise choice | ζ = 1, h = 16; one point | #X ≤ 7 (e² = 7.389); all Y_v = 0 forces T = 0 by the product formula | agrees with `Menu` (ABC/HeightPrice/Spec.lean, lines 28–37) | none |
| 3.2 one-sided prices | six axioms on {T = 0 or b ≥ 0}, on all pairs, on {T = 0 or b ≥ 1} | first two satisfy all; third fails at the scalar 1 | "most generous" false | R05, C04 |
| 3.3 residue recovery | w = 2, q = 2; a = b with q = 1 | c + 2.3863; H_e(T) ≤ c + V₁ ln 2 + 1 | agrees with `Recovers`, `Recovery` (UpperDefs.lean, lines 76–98) | C04 |
| 4.1 minimax for means | Ω = {1, 2}, 𝒮 = {n(1, −1)}; with (−1, −1); Ω empty; 𝒮 = {(a, −a)} | point mass gives n ≥ 0; sup = −1; no mean; the uniform mean gives 0 | holds; p finite since p(f) ≥ −‖f‖ | none |
| 4.2 Gauss extension | monomial; two monomials; trivial v | equality P(U) = P(T) + dw; V₁ ln 2; log v(A^×) = {0}, not dense | 4.2 does not cover trivial v | R04, C05 |
| 4.3 mean formula | one point, entries in K | reduces to the product formula with c(σ) ≥ ln Σ\|σ(T_x)\| | statement agrees with `Core`; route step 1 false | R04 |
| 5.1 ⪯₂ transitive, ⊗, ⊕ | error count in step 2; words with k < θn factors | 2^(n(ε/2 − c − 2)) ≤ 2^(−(c+1)n) for ε ≤ 2; small k not covered by the route | statement holds | C01 |
| 5.2 duality | cut functional on {1,2,3,4}, A = {1, 2}; I₂ against ⟨1⟩ | d(1, 3) = 1, d(1, 2) = 0; 1 > 0 | holds on instances; "if" not recomputed | R03 |
| 5.3 crossing rule | term count in (b); unit square; cut | K₀^r·(2(k + 1))^(mr) ≤ 2^(kmr/D); 2.828 > 2; sums 2, 0, 2 | (b) holds; (a) holds by a shorter route | C02 |
| 6.1 wire laws | ℓ¹ and Euclid on the square at t = 1, u = 2, δ = 0; the stated sweep; cut pseudometric in general; 400 000 random planar 8-point configurations | 6 against 5.2361 (fails by 0.7639); 4.2426 ≤ 5.2361; least slack 0.2929; for a cut, bound 2 < t + u forces bound 1 > t + u; least random slack 0.052, tending to 0 only with t, u | ℓ¹ excluded, Euclid and cuts pass | none |
| 6.2 metric theorem | cut class; ℝ¹ extension | closed and tree-like, no insertion; 1/2 and 1/2 | agrees with `Family`, `MetricResults` (WireGeometry/Defs.lean, lines 75–119) | N02 |
| 7.1 grid routing | R = 1…6 | unknowns 3, 11, 23, 39, 59, 83; equations 3, 12, …, 108; lengths sum to 3R² | counts right; full column rank is connectivity of the adjacency graph | none |
| 7.2 robust bound | w = 0; identity matrix, u = v = 1, q = 2 | \|1 − D\| ≥ 1; rank ≥ 1.9098 against ≤ 1 at n = 2; 0.6393 against ≤ 1 at n = 1 | agrees with `RobustPrice` (Robust/Spec.lean, lines 59–70) | C03 |
| 8.1 failure of the rule | A = 0; D = 1 | every number is 0-close to every other, so A ≥ 1 is needed; 2^w exact terms | exact negation of the library's rule | R02 |
| 8.2 | unit square for (b) ⇒ (a) | 2.828 > 2 | consistent | R03, C03 |
| 8.3(b) multiplicity | θ = 1.5·10⁻⁶, g = d = 1; B = 100, h = g | 0.48990 ≤ 0.5; 2^(10⁸ n) | agrees with `exists_sep` (Dual/Spec.lean, lines 77–91) | question |
| 9.1 height obstruction | one point, T = x; K(i) over K | Σ(a_σ + b) ≥ 0; sum doubles | agrees with `Height` | R01 |
| 9.2(a) all rates | a_σ = −α, b = 0, δ = γ, second clause with E = T^⊗n, k = 0 | Σ = −α[K : ℚ] < 0 | follows from 9.1 | C06 |
| 9.2 Check, W-tensor | ‖V‖, ‖U_ε − V‖, ‖U_ε‖ at ε ≤ 1/4 | √3; ≤ 2.732 ε; ≤ 2.415; error ≤ kn·ε·4^(kn) | holds | none |
| 9.3 | unit square, three corners | √2 > 1; 1.7071 | holds given 9.1 | none |
| Conventions, width | Gaussian width of a pair and in general | ‖a − b‖; π times the mean support function = half the perimeter | equals V₁ | none |

## Verified sound

- Sampled targets, each opened at its locator in the library text: 1.2 (Joint/Convex.lean, `translation`, same route by collapse), 1.3 (Tangent.lean `exists_residue`, Residue.lean), 2.2 (Envelope/Close.lean `thermalize`), 2.4 (Global.lean, Descent.lean `LocalProductFormula.global`, Limit.lean `cold_limit`), 3.3, 4.1 (Beal/Mean/Solve.lean `solve`, same hypotheses), 4.3, 5.1 (Tropical/Trajectory.lean `Tx.trans`), 5.3 (Tropical/Crossing.lean), 6.2 (WireGeometry/Kirsz.lean, Defs.lean), 7.1 (Robust/AmplifierSpec.lean: `Amplifier`, `IsRoute`, the price (cost − w + ε)·#H, support and separation), 7.2, 8.2 (Tropical/Laws.lean), 8.3, 9.3 (OAI26 Theorems 1.1 and 1.2 on its pages 2 and 3). 15 of 15 statements agree with the source; the divergences are C04 and the route points above.
- Other locators: ATG Theorem 8.1 (p. 27, conditional on a modular spectral flat), ACT Theorem A.1 (p. 6; item (3) is the averaged inequality) and Lemma A.6 (p. 12), FritzVS2 Theorem 2.4 (p. 10), OAI26 Section 1.3 (pp. 3–4). 5 of 5 found as cited.
- Library declarations opened at the pins: `exists_extension_of_le_sublinear`, `riesz_extension`, `InnerProductSpace.ofNorm`, `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`, `MvPowerSeries.gaussNorm` (Mathlib); `AddMonoidAlgebra.gaussNorm`, `AddMonoidAlgebra.gaussNorm_mul`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `TauCeti.softMaximum`, `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.CoordTensor.tensorRank`, `TauCeti.asymptoticSpectrum` (Tau Ceti). All exist; one is misdescribed (C05).
- The library modules I read contain no `sorry`, `axiom` or `native_decide` (searched in every module of the cited folders that was available).
- No cycle with SpectralPointsOfPlacedTensors 4.1: its Checks show that sums of prices are not prices, so two cut prices do not give an ℓ¹ wire pseudometric that would contradict 6.1.
- Downstream use: 9.2(b), one geometric price over a number field with all predicates, 8 clauses: number field → Mathlib; geometric price → ArithmeticTensorPrices 8.5; obstruction at natural rates → Conventions with ArithmeticTensorPrices 11.1; height inequality → ArithmeticTensorPrices 11.1; bounds by UP_K and UP_ℂ → SpectralPointsOfPlacedTensors 6.1 with Conventions; product formula at the identity → ArithmeticTensorPrices 12.1; placewise choice → 3.1; residue recovery → 3.3. Its existence → 9.1, whose construction has no provider (R01).
- Downstream use: 8.1, failure of the two-error crossing rule, 4 clauses: X_w → SpectralPointsOfPlacedTensors 9.1; (Aw)-closeness → ArithmeticTensorPrices 3.1; terms of height C and load → ArithmeticTensorPrices 5.1; the proof → no provider for its inputs (R02).
- Downstream use: 9.3(b), a Euclidean price system over every field of characteristic 0, 4 clauses: price system → SpectralPointsOfPlacedTensors 5.1; wire pseudometric and shared-bit price → SpectralPointsOfPlacedTensors 4.1, 8.1; passage from a geometric price → ArithmeticTensorPrices 9.3(b)–(c); change of field → 2.4(b).
- This is a design: there is no Lean file, and this lane does not elaborate.

## Not verifiable

- Library modules the design cites that I could not read (not available to me; one was fetched): Height/Amp.lean, Price/Sum.lean, Price/Arch.lean (2.1); Envelope/Admissible.lean and Wire.lean beyond their headers (2.2); Beal/Gauss/Extend.lean and Beal/Mean/Regular.lean (4.2, 4.3); the Diagonal folder except Final.lean and PatchCrossing.lean (8.1); the Schanuel folders TensorPrice, Cube and TensorHeight/Existence (9.1); LinearAlgebra/SpectralBooks beyond four files (6.1). The statements that rest on them are checked as statements only.
- The "if" direction of 5.2 and the amplification of 2.1 were not recomputed; they are long arguments read at the level of their lemmas.
- ArithmeticTensorPrices was read as the design submitted to the board, the only text there is; its accepted form may renumber sections.
- Printed page numbers of OAI26 were taken from the positions in the file together with the manifest's note that they equal the running heads.

## Source issues

- none

## For the human reviewers

- Scope: every result rests on OAI26lib (machine-written, unrefereed Lean) and three OpenAI preprints of November and December 2026; the one refereed-line source, FritzVS2, is a lead for 5.2 only. No refereed source states a headline.
- Scope: the library folders the statements come from are named ExtendedRiemannHypothesis, ABC, Beal and Transcendence/Schanuel; the README says about 30 % of the 24,100 lines behind 8.1 were followed and mentions constants near 10^5000.
- Licence: the manifest records OAI26lib as Apache-2.0 on the authors' repository; a port of this roadmap would adapt that formalisation. I vouched for one further file of that repository as an author's page.
- Not tested: OAI26lib has the largest share of the locators and about a third of the cited modules could not be read (list under "Not verifiable"); wording and arrangement were compared only with the modules read.
- Supplier status: the base roadmap ArithmeticTensorPrices is a board design with an open second review, not yet in the merge order; this Part II cannot be ported before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ff28a6273975925b178174c0130943459ae05f0c", "job": "REV-DESIGN-ArithmeticTensorPricesPartII", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
