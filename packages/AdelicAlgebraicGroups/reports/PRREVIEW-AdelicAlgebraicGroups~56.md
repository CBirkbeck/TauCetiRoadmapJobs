# Review of AdelicAlgebraicGroups (pull request #4856 at edc08cd)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 45 lines added since `6844336`: the new unit §2.9 (Artin–Tate convergence factors and Gross's measures) and its line under Downstream consumers. One finding: the parenthesis that defines the motive `M_H` takes all invariant polynomials of each degree, where the factors `Δ_{H,v}` of the unit, its own Check for `G_m` and its formula for `U(V)` need the primitive invariants. The five numbered statements of §2.9 are otherwise correct on every instance computed. There are four small corrections (a locator, an unneeded hypothesis, a route sentence, the pull request's description) and two format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — The motive `M_H` of §2.9 is defined from all invariant polynomials of degree `d`, which gives the wrong local factors; it is the space of primitive invariants that is meant.

An implementer who formalises the definition as written gets a different `Δ_{H,v}`, and statements (1)–(3) are then false for it. The definition reads (line 2147): "the graded Galois module of invariant polynomials of degree `d` twisted by `1 − d`". For `G_m` the Weyl group is trivial and the invariant polynomials on `X*(T) ⊗ ℚ = ℚx` are `ℚ[x]`, with a line `ℚx^d` in every degree, so the sentence gives `M = ⊕_{d≥1} ℚ(1 − d)` and `Δ_v = ∏_{d≥1} ζ_v(d)`; at `q_v = 2` the first two factors alone give `2 · 4/3 = 8/3`, against `ζ_v(1) = 2`. The unit's own Check says `M = ℚ(0)` and `Δ_v = ζ_v(1)` for `G_m` (line 2179), and its formula for `U(V)` has one factor `L_v(2, η²)` in degree 2, where the invariants of degree 2 for rank 2 are spanned by `e₁²` and `e₂`. With primitive invariants both come out right: for `U(2)` at an inert place with `q = 2`, `#U₂(𝔽₂) = 18` and `18/16 = (1 + 1/2)(1 − 1/4)`.

The sentence also leaves open which torus and which Galois action are meant, and the group need not be quasi-split. The smallest repair is the definition itself: `M_H = ⊕_{d≥1} V_d(1 − d)`, where `T` is a maximal torus in a Borel subgroup of the quasi-split inner form of `H`, `W` its Weyl group, `I₊` the ideal of elements of positive degree in `Sym(X*(T) ⊗ ℚ)^W`, and `V_d` the degree-`d` part of `I₊/I₊²` with the Galois action induced from `X*(T)`.

## C01 — The locator "[BPCZ], §§2.3.2–2.3.3" stands after the formula for `U(V)`, which those sections do not state.

A reader who opens the source for `Δ_{U(V),v} = ∏_{i=1}^{n} L_v(i, η^i)` (lines 2164–2166) finds there the definition of the measure, the volume identity for almost all `v` and the decomposition along `S`; the unipotent volume and the `GL_n` factors are in §2.3.4, and the unitary factors are not written in §2.3 at all (BPCZ lines 800–841). The formula is true (computed for `n = 1, 2` above) and follows from the definition once R01 is repaired: the invariant degrees are `1, …, n` and the nontrivial element of `Gal(E/F)` acts on the invariant of degree `i` by `(−1)^i`. Place the locator after the definition of `dh` and statement (2), and give that one-line derivation for `U(V)`; if Gross's paper on the motive is meant by the unit's title, the References do not list it.

## C02 — Statement (3) assumes `X*_F(H) = 0`, which the comparison with the Tamagawa measure of §2.4 does not need.

For `G_m`, where `X*_F ≠ 0`, both measures are `|d_F|^{−1/2} (Res_{s=1} ζ_F)^{−1} ∏_v ζ_v(1) |dT/T|_v`: the leading coefficient of `ζ_F(s + 1)` at `s = 0` is the residue that §2.4 uses, and the product of the `ψ_v`-self-dual measures is `|d_F|^{−1/2}` times the product of the standard ones. The same argument (degree one is the character module, higher degrees converge absolutely) holds for every connected reductive `H`, and the consumer puts `dh` on `GL_n`. The hypothesis can go, with "unitary groups included" kept as an example; the factor `|d_F|^{−dim H/2}` that relates the self-dual and the standard normalisations would be worth one clause.

## C03 — The route says "(4) is the unipotent case of §2.4", and §2.4 states volume one only for `G_a`.

§2.4 proves that the Tamagawa measure of `G_a` is `|d_F|^{−1/2} μ_𝔸` and checks the volume of `ℚ\𝔸`; no statement there covers a general unipotent group (the other mentions of unipotent groups in Layer 2, in §§2.1, 2.2, 2.4 and 2.5, concern characters, adjoint determinants and a deferral to Layer 3, not a volume). The step is short: a unipotent group over a number field has a composition series with quotients `G_a`, and the volume is multiplicative along it by the quotient measures of §2.3. Say that in the route of (4) in place of "the unipotent case of §2.4".

## C04 — The pull request's description does not mention §2.9.

Its table of new units has the row "AdelicAlgebraicGroups | §2.8, §3.9, §4.15", and the bullet on the conflict with #3027 says "where this pull request inserts §2.8"; at this head the roadmap gains four units, and §2.9 is now the last unit of Layer 2. The row should read "§2.8, §2.9, §3.9, §4.15", the bullet "inserts §§2.8–2.9", and the count of new units and the paragraph on GanGrossPrasadUnitaryGroups should follow (that paragraph still says that 22 of its contracts stay declared; its nine sections now cite §2.9). A trial merge with #3027 still shows one conflict in this README, at the end of Layer 2, so the rest of the bullet stands.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual` (its *Needs* line names it, line 5286), which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## N02 — The Dependencies of Layer 2 name ReductiveGroupsPartII RG2.3 for Lang's theorem only (line 2201); §2.9 also uses its reductive models, so "RG2.3 (reductive models, Lang's theorem)" would be complete.

## Previous findings

The previous review had no findings; its format note at this head:

- N01 (`PontryaginDual` absent from the Layer 4 Dependencies and from *From Mathlib*) — not repaired: the name still occurs in the README only on the *Needs* line of 4.15 (line 5286); written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.9, definition of `M_H` and `Δ_{H,v}` | `G_m`; `GL₂`; `U(2)`; literal reading against primitive invariants | literal: `∏_{d≥1} ζ_v(d)`, `8/3` after two factors at `q = 2`; primitive: `ζ_v(1) = 2` | definition as written is not the intended object | R01 |
| §2.9 (1), hyperspecial volume `q^{−dim} #𝓗(k_v) = Δ_v^{−1}` | `G_m`, `GL₂`, `U(1)`, `U(2)` at `q = 2`; trivial group | `1/2 = ζ_v(1)^{−1}`; `6/16 = (1/2)(3/4)`; `3/2 = 1 + 1/2`; `18/16 = (3/2)(3/4)`; `1 = 1` | true with primitive invariants | none beyond R01 |
| §2.9 (2), `dh` independent of `S` and `ω_H` | enlarging `S` by one good place `w`; `ω ↦ cω` | `Δ^{S∪w,*} = Δ^{S,*} Δ_w^{−1}` and `dh_w = Δ_w ·` the form measure: factors cancel; `∏_v |c|_v = 1`; local factors finite at `s = 0` since `d ≥ 1` | true | none |
| §2.9 (3), `dh` is the Tamagawa measure of §2.4 | `U(1)` (`X*_F = 0`); `G_m` (`X*_F ≠ 0`); `G_a` | degree one gives `L_v(1, η)` and `L(1, η)`; `G_m`: both `|d_F|^{−1/2} Res^{−1} ∏ ζ_v(1)` times the form measures; self-dual product is `|d_F|^{−1/2}` times standard | true, also without the hypothesis | C02 |
| §2.9 (4), unipotent volume one | `G_a/ℚ` with `dT`; Heisenberg group as two `G_a`-steps | `vol(ℚ\𝔸) = 1`; `1 · 1 · 1 = 1` along the series | true; route cites a case §2.4 lacks | C03 |
| §2.9 (5), products | `G_m × G_m`; `U(1) × U(1)` | `M = ℚ(0)²`, `Δ_v = ζ_v(1)²`, double pole with coefficient `Res²`; `L_v(1, η)²` | true | none |
| §2.9, `Δ_{U(V),v} = ∏ L_v(i, η^i)` | `n = 0, 1, 2`; inert, split and ramified `v` | `1`; `(1 + q^{−1})^{−1}`; `(1 + q^{−1})^{−1}(1 − q^{−2})^{−1}`; split: `ζ_v(1)ζ_v(2)` as for `GL₂`; ramified: odd `i` give 1 | true; locator does not state it | C01 |
| §2.9 Checks | `U(1)` at `q = 2`; `G_m`; `G_a/ℚ` | `3/2`; `1 − q^{−1}`, pole of `ζ^S(s + 1)` at 0; `1`, as in the Layer 2 examples ("`τ_{G_a}` of `[0,1) × ℤ̂` … is 1") | all three true and discriminating | none |
| Consumer line (line 6094) | the nine sections of GanGrossPrasadUnitaryGroups it names | §2.9 cited in §4.1, 5.4, 5.5, 6.1, 6.1a, 6.2a, 6.4, 7.3, 7.4 (one or two lines each) | true | none |
| Description against the head | table of new units; conflict bullet; trial merge with #3027 | row lacks §2.9; one conflict hunk in this README, at the end of Layer 2 | out of date | C04 |

The rows for the untouched statements stand as in the previous review, of `6844336`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.9 | ReductiveGroupsPartII RG2.3 | yes, on `main` and at this head: RG2.3.1, *reductive-model* | yes: reductive `O`-models over a discrete valuation ring, hyperspecial integral points, existence iff unramified for finite residue field | verified this round |
| 2.8 | ReductiveGroupsPartII RG2.0 | yes | yes (*smooth-group-analytic-charts*) | exists; read in the review of `49e29ba`, supplier text unchanged there |
| 3.1 | ReductiveGroupsPartII RG2.3 | yes | yes (*reductive-model*, *hyperspecial-vertices*) | exists; as above |
| 3.1 | ReductiveGroupsPartII RG2.4 | yes | yes (local Iwasawa factorization and integration) | exists; as above |
| 3.1 | LieGroups layer 9 (in RepresentationTheory) | yes | yes | exists; as above |

- Source locators checked against the text, 1: [BPCZ] §§2.3.2–2.3.3 (BPCZ lines 800–827), with §2.3.4 (lines 828–841) read beside it. The seeded sample has no target among the changed passages.
- Library declarations opened at the pin: none new; §2.9 cites no library declaration.
- Cross-roadmap citations resolved, 11: RG2.3 from §2.9; the nine citing sections of GanGrossPrasadUnitaryGroups and its supplier contract for §2.9.
- Supplier addition: §2.9 stands at the end of Layer 2 after §2.8, in the form of §2.8, with the next identifier (2.6 and 2.7 occur in source locators); it carries a *Needs* line, no record line and no gap; the consumer line is inside Downstream consumers; no old line changed (45 insertions, 0 deletions). Its locator is one the consumer's README gives.
- Duplication by object: Gross's motive and these measures are stated by no other roadmap on `main` (searched for the motive of a reductive group, Artin–Tate factors and `M^∨(1)`); HolomorphicDiscreteSeriesOfUnitaryGroups §1.4 and LevelOneAutomorphicFormsForClassicalGroups only mention the paper. `Suggested.lean` is `main`'s.
- Automatic checks, run again at this head: all text checks zero. Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- No file outside the pull request's roadmap folders is changed.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared. #3027 conflicts with this head in this README in one place (end of Layer 2), which the description states; #5417 merges cleanly.

Source independence: 3 passages compared with 1 source (changed passages only: the definition of the measure, the decomposition along `S`, the unipotent volume, against [BPCZ] §§2.3.2–2.3.4), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and unit 2.9 their measures of §2.3, used by GanGrossPrasadUnitaryGroups; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §§2.3–2.4.

## Not verifiable

- Gross, *On the motive of a reductive group* (1997), which [BPCZ] §2.3.2 cites for the motive and the volume identity, is not among the roadmap's sources and was not read; the volume identity and the unitary factors were checked by the computations in the table instead.
- The sentences of the description about the other roadmap folders of the pull request were not checked here: each folder has a review of its own.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the change does not touch it.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder, run by hand, reports the other roadmap folders of this pull request as changes that are not supplier additions; those folders belong to this pull request and each has its own review.

## Source issues

- none

## For the human reviewers

- none
