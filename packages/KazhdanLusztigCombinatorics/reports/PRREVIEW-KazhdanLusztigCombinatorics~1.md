# Review of KazhdanLusztigCombinatorics (pull request #4814 at b114af4)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The lattice-path formula of 3.2 is stated in terms of polynomials Ψ and Υ that the README never defines, so the layer's main identity has no determinate content; the distinguished-subexpression formula of 2.2 (and the R̃ family of 2.1) is statable at the pins but absent from `Suggested.lean`; and 3.3 plans replayable certificates, which is a computational procedure rather than mathematics. Every statement I could recompute (the R, R̃ and P recursions, the chain identity, the S₃ and S₄ values) came out right. There are six small corrections and four format notes; the roadmap's only source, a paywalled book, could not be read, which is left to the human reviewers.

## R01 (P2) — The polynomials Ψ and Υ of 3.2 are never defined, so the lattice-path identity for P cannot be stated or tested

Section 3.2 (lines 131–135) says only "Construct the Ψ and Υ polynomials from ±1 lattice paths, with the negative set prescribed by reversed composition partial sums", then asserts `P_(u,v)-q^d P_(u,v)(1/q)=Σ_Δ q^((d-length(Δ))/2) Υ_(C(Δ))(q)`. Nothing fixes which paths are summed for a composition, what each path is weighted by, or the sign; an implementer cannot write Υ down, and the identity is true or false according to choices the text does not make. Likewise "its label descents" needs the reflection order of 2.3 to be named as a parameter, with the statement that the right-hand side does not depend on it.

The smallest case shows what is at stake. For a cover `u<v` (d = 1) the only path has one edge and composition (1), and Layer 1 gives `P−qP(1/q) = 1−q`; so the identity holds exactly when `Υ_(1) = 1−q`. A definition with the opposite sign convention (weight `q^(up-steps)` rather than `(−q)^(up-steps)`, or a global sign `(−1)^length`) gives `1+q` or `q−1` and makes the displayed formula false. For d = 2 in a dihedral interval `e<s₁s₂` the left side is `1−q²`, and the only paths are the two of length 2 through the atoms (`s₁s₂` is not a reflection), so the two values of Υ at length 2 that they pick out must add up to `1−q²`.

The smallest change: state the definitions in 3.2 in full (the set of lattice paths of length n, the set of negative positions of a path, the subset of positions attached to a composition, the weight of a path, and Υ and Ψ as explicit sums), say that C(Δ) is taken with respect to a fixed reflection order and that the sum is independent of it, and add the two computed cases above as Checks.

## R02 (P2) — The distinguished-subexpression formula of 2.2 is statable at the pins but is not in `Suggested.lean`

The README's opening names the "distinguished-subexpression … interpretations" among what the roadmap builds, and the module docstring of `Suggested.lean` (lines 10–11) sets masks aside with the reflection orders as "not existing declarations at these pins". Reflection orders do need a real construction, but masks and R̃ need only short definitions with real bodies on carriers that exist, so this headline is statable and an acceptance test without it tests nothing of Layer 2.

I wrote it against the pinned libraries and it elaborates (only `sorry` warned): the R̃ conditions as a predicate on `W → W → Polynomial ℕ` in the same shape as `RConditions`; the product of the selected letters and the distinguished condition by recursion on a word stored last letter first; then

```lean
theorem deodhar (cs : CoxeterSystem M W) (Rt : W → W → Polynomial ℕ) (h : RtConditions cs Rt)
    (ω : List B) (hω : cs.IsReduced ω.reverse) (u : W) :
    Rt u (cs.wordProd ω.reverse) = ∑ᶠ m : {m : List Bool // m.length = ω.length ∧
      Distinguished cs ω m ∧ maskProd cs ω m = u}, Polynomial.X ^ (m.1.count false) := by
  sorry
```

with `maskProd cs (i :: ω) (b :: m) = maskProd cs ω m * (if b then cs.simple i else 1)` and `Distinguished cs (i :: ω) (b :: m) = Distinguished cs ω m ∧ (b = false → ¬ cs.IsRightDescent (maskProd cs ω m) i)`. On S₃ with the word s₁s₂s₁ and u = 1 the masks are (omit, omit, omit) and (select, omit, select), giving `q³+q`, the value 3.3 records. The smallest change: add the R̃ conditions, their existence and uniqueness, and this theorem to the Lean file, and let the docstring name as not statable only the results that need reflection orders (the increasing-path formula of 2.3 and the lattice-path formula of 3.2).

## R03 (P2) — Section 3.3 plans certificates and their replay, which is an algorithm and not a mathematical target

Section 3.3 (lines 144–145) reads "Construct exact recurrence certificates with reduced-word and interval witnesses, and prove that replay agrees with the unique R/P families", and Layer 3 carries "certificates" in its title. A roadmap states mathematics; executable procedures, certificates and their verification are outside it, and an implementer is here asked to build a data format and a checker whose specification the README does not and should not give.

The values in the same section are welcome and correct (recomputed below). The smallest change: delete the certificate sentence and the word in the layer title, and keep the S₃ and S₄ values as Checks of the statements they test (1.2, 1.3, 2.1, 2.2).

## C01 — The chain polynomial `R_C` of 3.1 is described too loosely to recover its sign and cutoffs

"Successive multiplication and strict-half-degree truncation" (line 121) does not say which factor is truncated, at which degree, or in what order. Unwinding the reciprocal relation of 1.3 gives the definition that makes the displayed identity true: for `C = (u=a₀<a₁<…<a_k=v)`, `R_C = R_(a₀,a₁) · L(R_(a₁<…<a_k))` where L keeps the terms of degree `< d(a₁,v)/2`, and `R_(a<b) = R_(a,b)`. I checked it on `e<s₁s₂` in a dihedral group: the chains give `−(q−1)²` and twice `(q−1)·L(q−1) = −(q−1)`, total `1−q²`, which is `P−q²P(1/q)`. Writing that recursion out, with this case as a Check, would fix the object.

## C02 — The Eulerian identity that 1.3 uses is not a stated target

Line 61 proves `P_(u,v)(0)=1` "using the Eulerian Möbius identity for Bruhat intervals", and 1.1 promises only "the incidence/Möbius facts needed". The fact used is a theorem with a statement: for `u<v`, `Σ_(u≤a≤v) (−1)^ℓ(a) = 0`. State it in 1.1 with its locator, or note that it follows from 1.2 by putting q = 0 in the inversion formula for R once that is a target.

## C03 — The exchange and Matsumoto facts that 1.1 says "must be supplied explicitly" are in the pinned Tau Ceti

Lines 30–31 and 46 leave a reader thinking these inputs are to be built. At the pin, `TauCeti.matsumoto` (the monoid-valued form: a map satisfying the braid relations has a well-defined value on reduced words) is in `TauCeti/GroupTheory/Coxeter/Matsumoto.lean`, and `CoxeterSystem.exchangeCondition`, `strongExchange` and `deletionCondition` are in `TauCeti/GroupTheory/Coxeter/StrongExchange.lean`; the operators `CoxeterSystem.heckeLeftMul` and `heckeRightMul` with their quadratic and braid relations are in `TauCeti/GroupTheory/Coxeter/Hecke/Operator.lean`, and the geometric representation is in `Geometric.lean`. Name the ones the route uses on the `*Needs:*` lines of 1.1, 1.2 and 2.3; the sentence in 2.3 that Coxeter geometry "is not silently supplied" should say what is taken from `Geometric.lean` and what (positive roots, reflection orders) is built here.

## C04 — `Bruhat` is an alias of `CoxeterSystem.BruhatLE` and asks an implementer for nothing

`Suggested.lean` line 20 is an `abbrev` for the library's relation (the two are equal by `Iff.rfl`). Using `cs.BruhatLE` directly in the five statements removes a second name for one object.

## C05 — `reciprocal` restates Mathlib's `Polynomial.reflect` on the range where it is used

`Polynomial.reflect d p` (`Mathlib/Algebra/Polynomial/Reverse.lean`) has coefficient `p.coeff (d − i)` at `i ≤ d`, which is `reciprocal d p` whenever `natDegree p ≤ d`, the only case `PConditions` uses. Either use `Polynomial.reflect`, or say in the docstring that the definition differs from it only by dropping coefficients above d.

## C06 — The ownership paragraph names a consumption no layer contains and owners it does not name

Lines 154–159 say the roadmap consumes TypeAHeckeAlgebras "only for optional type-A algebra comparisons", but no section states such a comparison, and "general incidence algebras and Möbius constructions stay with their existing owners" names none. Either add the comparison as a target or drop the clause; for the second, name Mathlib's `IncidenceAlgebra` and its `mu` (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`), noting that it needs a `LocallyFiniteOrder`, which 1.1's finiteness of intervals supplies for `CoxeterSystem.bruhatPartialOrder`.

## N01 — Process words in the README

The credits line (lines 166–167, "the original sol 6.1-assisted roadmap campaign; AI-assisted follow-up") and "optional" (line 155) describe how the text was produced or leave scope open; the credit to the author and the book can stay.

## N02 — Module docstring

It would say that the roadmap is the README and that this file states its headline theorems, and name each headline that is not statable with the carrier it lacks. "Counting-polynomial recurrence" in the docstring of `RConditions` is not a term the README uses.

## N03 — Checks

The README has none outside 3.3. Natural ones, all recomputed here: `R_(e,s)=q−1` and `R_(e,w₀)=q³−2q²+2q−1` in S₃ at 1.2; `R̃_(e,w₀)=q³+q` at 2.1 (it separates the R̃ recursion from the R recursion); the two masks at 2.2; the two increasing paths of lengths 3 and 1 at 2.3.

## N04 — One source

Every locator is into one textbook. The primary papers for the four main results (Kazhdan–Lusztig 1979; Deodhar 1985; Dyer 1993; Brenti 1998) would give independent locators; I did not open them.

## Questions for the author

- Does the displayed identity of 3.2 carry the sign of Theorem 5.5.7 as printed, i.e. is the left side there `P − q^d P(1/q)` and not its negative? I could not read the book; the answer depends on the definition R01 asks for.
- Are Proposition 5.1.3 (monic, constant term `(−1)^d`) and Proposition 5.1.5 (`P(0)=1`) the printed numbers and kinds (proposition or corollary)? Same obstacle.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 interval finiteness, `interval_finite` | trivial group; infinite dihedral | `{1}`; interval `[u,v]` ⊆ subwords of one reduced word of v, finite | true; not closed by `simp`/`exact?` | none |
| 1.2 R recursion, `RConditions`, `exists_unique_R` | u=v with descent; u≰v both branches; S₂; S₃ | `R(us,us)=1`; both branches 0 by lifting; `R_(e,s)=q−1`; `R_(e,w₀)=(q−1)³+q(q−1)` | consistent, matches 3.3 | none |
| 1.2 monic, constant `(−1)^d` | S₃ `e,w₀` | `q³−2q²+2q−1`: lead 1, constant −1, d=3 | true | none |
| 1.3 `PConditions`, `exists_unique_P` | u=v; cover; ℕ-subtraction; zero polynomial | `reciprocal 0 1 = 1 = R·P`; `1·q − 1 = R_(u,v)`; `ℓ(v)−ℓ(u)>0` when u<v; P≠0 so natDegree honest | true | none |
| 1.3 `P_constant` | u=v; cover; S₄ | 1; 1; `1+q` | true | C02 |
| 1.3 μ-degree in recurrence | `z<vs`, d odd / even | exponent `(ℓ(vs)−ℓ(z)−1)/2` integral iff d odd | consistent | none |
| 2.1 R̃ recursion and `R(v²)=v^d R̃(v−v⁻¹)` | non-descent branch; S₃ | `v²·v^(d−2)R̃ + (v²−1)v^(d−1)R̃ = v^d(R̃+(v−v⁻¹)R̃)`; `v³((v−v⁻¹)³+(v−v⁻¹)) = q³−2q²+2q−1` | true | none |
| 2.2 mask formula | S₃, word s₁s₂s₁, u=1; exponent count | masks 000 and 101 → `q³+q`; `2m+n=d` so exponent = omitted positions | true | R02 |
| 2.3 increasing paths | S₃ `e→w₀`; edge parity | paths of length 3 and 1 → `q³+q`; each edge odd length change | true | none |
| 3.1 chain identity | cover; `e<s₁s₂` | `−R_(u,v)=1−q`; `−(q−1)²−2(q−1)=1−q²` | true with the definition in C01 | C01 |
| 3.2 lattice-path identity | cover | forces `Υ_(1)=1−q`; Υ undefined in the text | not determinate | R01 |
| 3.3 S₃, S₄ values | `R`, `R̃` at `e,w₀`; `2134≤2143`; `1324` | as above; `P_(u,4231)=1+q` iff `u≤2143`, and `s₁≤s₁s₃`; `P_(1324,3412)=1+q` | true | R03 |
| `reciprocal` | `d=0,p=1`; `deg p>d` | 1; truncates where `reflect` does not | fine on range | C05 |
| `intervalConvolution` | infinite W | support inside a finite interval, `finsum` not junk | fine | none |

- Source locators checked against the text: 0 of 18 (the book could not be read).
- Library declarations opened at the pin: `CoxeterSystem.BruhatLE`, `BruhatStep`, `bruhatPartialOrder`, `bruhatLE_iff_exists_sublist_wordProd_eq`, `BruhatLE.mul_simple_of_isRightDescent` (`TauCeti/GroupTheory/Coxeter/Bruhat.lean`); `TauCeti.matsumoto`; `CoxeterSystem.exchangeCondition`; `CoxeterSystem.heckeRightMul`; `Polynomial.reflect`; `IncidenceAlgebra`; Mathlib `CoxeterSystem.IsReflection`.
- Cross-roadmap citations resolved: TypeAHeckeAlgebras (main), QuantumGroupsAtRootsOfUnity (main); both exist, neither is used by a layer.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else. One-tactic probe: `interval_finite` not closed; `Bruhat` is `Iff.rfl` to the library relation (C04). Elaborated types compared with the README: no binder lost, generality equal (any Coxeter system, ℤ[q]).
- Overlap check: read RootSystems (main and its open revisions), TypeAHeckeAlgebras, ReductiveGroupsPartII; nothing shared. RootSystems owns the Coxeter and Bruhat API consumed here; no roadmap on main or open states R- or Kazhdan–Lusztig polynomials of a Coxeter system (TriangulineVarietyAndItsLocalModel names them as a missing carrier).
- Downstream use: existence and uniqueness of the Kazhdan–Lusztig family, 7 clauses: Coxeter system → Mathlib `CoxeterSystem`; Bruhat order → `CoxeterSystem.BruhatLE`; length → Mathlib `CoxeterSystem.length`; R family → 1.2 `RConditions`; reciprocal → `reciprocal`; interval sum → `intervalConvolution` with 1.1; degree bound → `PConditions`.
- Downstream use: `R̃` as increasing-path enumerator, 4 clauses: R̃ → 2.1; reflection order → 2.3 (built here); Bruhat graph edge with its label → 2.3 (`BruhatStep` hides the reflection); independence of the order → 2.3. Downstream use: lattice-path formula, 3 clauses: path composition → 2.3/3.2; Υ → no determinate definition (R01); P → 1.3.

Source independence: 0 passages compared with 0 sources (the only source, Björner–Brenti 2005, could not be read); largest share Björner–Brenti, 18 of 18 locators; contents not compared with its table of contents.

Research link: Layer 1 is the combinatorial definition of the polynomials of Kazhdan–Lusztig as presented in Björner–Brenti 2005, Chapter 5 (README references); TriangulineVarietyAndItsLocalModel on main lists Kazhdan–Lusztig polynomials as a carrier its Layer 9 multiplicity formula lacks (its `Suggested.lean` docstring).

## Not verifiable

- Every locator into Björner–Brenti, *Combinatorics of Coxeter Groups* (theorem numbers, pages 132–157, hypotheses): the sources service found no legal copy of the book.
- The wording and arrangement comparison with that book, for the same reason.
- Ownership against open pull requests was checked only for the open roadmaps whose heads were available to this review.

## Source issues

- none

## For the human reviewers

- **Not tested.** Björner–Brenti (2005) carries all 18 locators and could not be read legally: wording and arrangement were not compared with it. The layers run in the order of its §§5.1–5.5 as the README cites them; the dependencies R → P, R̃ → paths → lattice formula force that order.
- **Licence.** The description says the sources were "checked against page images" of a paywalled book; which copy was used is not stated.
