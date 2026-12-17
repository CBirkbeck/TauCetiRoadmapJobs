# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6434 at ccadf5a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 137 lines added to 0.2a and to the source appendix since `ea6a33e`. Every identity the new text states was recomputed against the pinned Tau Ceti and Mathlib definitions and against the fork's files it names (the Laurent Leibniz and residue laws, the ordinary/divided-power delta identity, raw recovery, the normal-order dictionary, the truncation bound, the substitution formula and its shift law): all hold as written, so there is no finding. There are two small corrections and two format notes, none blocking; the licence question is left for a human, as before.

## C01 — The *Needs:* line of 0.2a omits the two library objects the finite-Laurent paragraph is stated on, and the text does not say that the Laurent derivative is Tau Ceti's

An implementer who looks for `LaurentPolynomial.derivative` in Mathlib finds nothing: at the pins it is declared in Tau Ceti (`TauCeti.Algebra.Polynomial.Laurent.Derivative`, namespace `LaurentPolynomial`, over `[Ring R]`), while the convolution action is Mathlib's scoped instance in `Mathlib.Algebra.MonoidAlgebra.PointwiseSMul`. The paragraph (lines 105–109) says only "reuse the existing scalar Laurent derivative", and the *Needs:* line (lines 255–260) lists formal distributions, delta expansion, locality, normal order, binomials and finite sums, but neither of these.

Adding to that line "Tau Ceti `LaurentPolynomial.derivative`; Mathlib's scoped convolution action of `R[ℤ]` on `ℤ → M`" would make it complete.

## C02 — The description's account of the 0.2a revision leaves out three of the paragraphs the head adds

The sentence "This revision specifies the full ordinary/divided-power delta dictionary, raw residue recovery, factorial-normalized finite expansion and uniqueness …; the uniform-source to antidiagonal-tail bound transformation; and the complete all-integer substitution dictionary" does not mention the comparison of source locality with `IsLocalOfOrder` on actual fields, the ε-twisted bracket, or the normal-order coefficient dictionary (README lines 207–233). The description speaks of these only as what an author-side check covers, so a reader cannot tell that the README now states them as targets.

One added clause would do: "…; the actual-field locality comparison for every order, the ε-twisted bracket for arbitrary ε, and the two-sum normal-order coefficient dictionary against the native `normalOrder`".

## N01 — The last sentence of the "Dependency direction" paragraph of 0.2a is process text

Lines 141–144 ("Before native adoption check current-main and open-PR semantic overlap, … stock/axiom checks on OD") instruct a workflow rather than state mathematics, and "OD" is defined nowhere in the README. Dropping the sentence loses no target.

## N02 — "the native eventual-zero condition on each antidiagonal" names no declaration

At the pin this condition exists only as the hypothesis of `TauCeti.FormalDistribution.sum_antidiagonal_choose_eq_sum_range_left` and `…_right` (`c (m+N−j) (n+j) = 0` for `K ≤ j`), and the library has no cancellation theorem for it, so "transport the all-N cancellation conclusion" is a new statement to prove. Writing the condition out once (line 237) would say which one is meant.

## Previous findings

- none to account for: the previous report, of `ea6a33e`, had no finding, no small correction and no format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2a Laurent Leibniz law `(n+1)•(g•f)(n+1) = (g'•f)n + (g•F)n`, `F(i)=(i+1)•f(i+1)` | Mathlib action `(g•f)n = Σ g_k•f(n−k)`; g=T, g=T⁻¹, general g | g=T: `(n+1)f(n)` = `f(n) + n f(n)`. g=T⁻¹: `(n+1)f(n+2)` = `−f(n+2) + (n+2)f(n+2)`. General: `Σ g_k[k + (n−k+1)]f(n+1−k)` | holds; needs only integer scalars central | none |
| 0.2a residue consequence | n = −1 in the law above | left side `0•(g•f)(0) = 0`, so `(g•F)(−1) = −(g'•f)(−1)`; fork `res_lpSMul_deriv` states the same | holds | none |
| 0.2a `T₂(deltaDeriv j a)(p,q) = j!•deltaTerm j (T₁a)(p,q)` | j=0,1; p negative; general | source at (−p−1,−q−1): `∏_{i<j}(p−i) • a(−(p+q−j)−1)`; native `Ring.choose p j • (T₁a)(p+q−j)`; `∏_{i<j}(p−i) = j!·choose(p,j)` for all p∈ℤ | holds | none |
| 0.2a T₂ conjugates multiplication by z−w, no sign | source `f(m−1,n) − f(m,n−1)` at (−p−1,−q−1) | `T₂f(p+1,q) − T₂f(p,q+1)` = native `mulSub (T₂f) p q` | holds | none |
| 0.2a raw recovery `T₁(cCoeff j f) = residue(mulSub^j (T₂f))` and normalized expansion | source `cCoeff j f n = mulBySubPow j f (−1) n`; native residue at first index 0 | exponent −1 ↔ p=0; `Σ j!•deltaTerm j (T₁((j!)⁻¹ cCoeff j f)) = Σ deltaTerm j (residue(mulSub^j T₂f))` = native `eq_sum_deltaTerm` | holds; N=0 gives f=0 from `mulSub^0 f = 0` | none |
| 0.2a actual-field locality and commutator | a(m)=A[[−m−1]] | `T₂(bracket)(p,q) = A[[p]]B[[q]] − B[[q]]A[[p]]` = `commutatorDistribution`; `isLocalOfOrder_iff_mulSub_pow_eq_zero` gives the same N; truncation m<J ↔ n ≥ −J | holds | none |
| 0.2a normal-order dictionary | native `normalOrderCoeff_apply`; fork `normalOrdered a b m n = if 0≤m then a m b n else b n a m` | first sum: `a(i)b(−n−i−1) = A[[−i−1]]B[[n+i]]`; second: `b(i−n)a(−i−1) = B[[n−i−1]]A[[i]]`; p=0 ↔ exponent −1, reversed branch | equals the native two sums termwise | none |
| 0.2a uniform truncation ⇒ tail bound, and cancellation | `f(m,n)=0` for n<B; `(z−w)^N f=0` | `T₂f(p,q)=0` for q ≥ −B; residues `A_j(n)=0` for n ≥ −B; `Σ_j choose(p,j)A_j(r−j)=0` for all p ≤ r+B forces every `A_j=0` by finite differences | f=0, in any abelian group; converse of the support implication fails (δ-type family) as the text says | none |
| 0.2a substitution z=x+w | coefficient of `x^(−P−1)w^(−Q−1)` in `Σ c(p,q)(x+w)^(−p−1)w^(−q−1)` | `choose(−P+k−1,k) = (−1)^k choose(P,k)`, entry `c(P−k,Q+k)`; fork `subst` with `cbz(a+k,k) f(a+k,b−k)` at a=−P−1,b=−Q−1 gives the same | holds | none |
| 0.2a shift law under (z−w)^N | Vandermonde for integer upper index | `Σ_j choose(p,K−j)choose(N,j) = choose(p+N,K)`; every family used is a shift of `k ↦ c(p+N−k,q+k)` | result is `subst c (p+N) q`; the one finite-support hypothesis suffices | none |
| appendix: "Locality's cCoeff is raw recovery; its ordinary expansion multiplies … by an inverse factorial" | fork at `72b113f`, `Foundations/Foundations/Locality.lean` | `cCoeff` has no factorial; the existence proof uses `(k!)⁻¹ • …` | agrees | none |

The rows of the previous reviews for the folder's untouched statements stand as in the previous review, of `ea6a33e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2a | AffineLieAlgebras (canonical all-state formal VA and translation contracts) | yes, on main: A6.1 | yes | A6.1 defines `FormalVertexAxioms` with state-derivative and operator translation covariance as separate axioms and coefficientwise locality |

- Source locators checked against the text: none due in the changed passages; the README flags no locator as unverified and the eight seeded targets (lines 653, 1374, 1392 and the Check and provenance labels) lie in untouched text.
- Library declarations opened at the pin: Mathlib `Mathlib/Algebra/MonoidAlgebra/PointwiseSMul.lean` (scoped `SMul R[G] (P → V)`, `smul_apply_addAction`), `Finsupp.ofSupportFinite_coe`, `Ring.choose`; Tau Ceti `LaurentPolynomial.derivative`, `coeff_derivative` (`Algebra/Polynomial/Laurent/Derivative.lean`), `FormalDistribution.mulSub`, `residue`, `deltaTerm`, `eq_sum_deltaTerm`, `residue_mulSub_pow_sum_deltaTerm`, `sum_deltaTerm_inj`, `VertexOperator.commutatorDistribution`, `isLocalOfOrder_iff_mulSub_pow_eq_zero` (`Algebra/Vertex/FormalDistribution.lean`), `IsLocalOfOrder` (`VertexOperator.lean`), `normalOrderCoeff_apply`, `normalOrder`, `ncoeff_normalOrder` (`NormalOrder.lean`). All present; the delta API needs only `[AddCommGroup M]`, as the README says.
- Outside files read: `FormalSeries`, `FormalCalculus`, `Locality`, `IteratedLaurent`, `Substitution` under `VOA/Maintained/Foundations/Foundations` of `jcguu95/Lean_VOA` at `72b113f`; all five exist and declare `lpSMul`, `deriv`, `res`, `deltaDeriv`, `cCoeff`, `mulBySubPow`, `normalOrdered`, `bracketDistε`, `IsBddBelow₂`, `subst`, `cbz`, `gBinom` as the README describes them.
- Record comparison: 11 layers at the merge base, none removed, retitled or added; no heading or declaration removed; nothing changed outside the folder.
- Dependency check: `depcheck: 39 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` is unchanged, elaborates with no message (exit 0) and declares nothing, so no signature comparison or one-tactic probe applied.
- Overlap check: read TensorGroupActionsAndEquivariantization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared. The two other open pull requests touching this folder merge cleanly with this one.
- Pull request text: title and description read against the head and the diff from the merge base; no sentence contradicted; one omission (C02).

Source independence: changed passages only; 6 passages compared with 5 files of one outside formalisation (the fork above), none shared beyond formulas the mathematics forces; no largest-share source recomputed and contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change serves the foundations (Layers 0–1) those theorems rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

## Not verifiable

- The description's author-side verification reports (job names, module and endpoint counts, axiom reports, result hashes, the Tau Ceti pull requests it names): nothing in this pull request lets a reader check them, and they are not declarations of this change.
- The end of the description, beyond the roughly 20,000 characters available this round, was not checked.

## Source issues

- none

## For the human reviewers

- Licence: the README's source appendix names declarations and files of `jcguu95/Lean_VOA` (Apache-2.0 per the README), now also its formal-calculus files, and the description says comparison proofs adapt that material; whether this fits the project's licence is yours to read.
