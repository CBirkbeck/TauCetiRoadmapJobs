<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47698#issuecomment-8117106973 -->
Review (codex) of fbc2167

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The subject is arithmetic geometry. OAI26lib (OpenAI's formal repository, 2026) and OAI26TSF (OpenAI Math Release preprint, 2026) are unrefereed; decision 1 covers the located formal headline and central notions. The added headline 5.21(c) is instead argued in this package and was not found as a declaration in the cited development or as the same theorem in the manuscript. No refereed source for that exact added statement was supplied or located. Human interpretation of the decision's boundary is needed.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 32 passages compared with 2 sources (15 sampled targets, 5 further sections and 12 manuscript-comparison bullets); no copied prose found. OAI26lib has the largest share, all 21 numbered-target locator paragraphs; OAI26TSF supplies the separate comparison. The manuscript's contents and the formal files' module/import organization were compared with the five layers: the roadmap groups local tools, harvest/release, sparse/conjugate spanning, auxiliary origin and stage by their mathematical needs, rather than copying the manuscript's chapter scopes. Needs force local tools before harvest, blocks before templates and local targets, and those results before preparation/stage. No reused figure, table of source data or exercise list was found.

**Research link:** The README and OpenAI (2026), OAI26TSF Proposition 2.4 and §§2.4–2.8, connect small points on torsors with prescribed reductions to the period-bound route to Tate–Shafarevich finiteness. OAI26lib's Seed/Approx.lean supplies the elliptic-over-ℚ approximation theorem; the connection is arithmetic geometry, not computational orbit hardness.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The approximation and embedding-counting inputs have no available roadmap sections at their cited owner.

   An implementer cannot schedule the inputs to prescription, sparse sections and embedding frequencies against the supplier named in the package. In `packages/EllipticCurveTorsorPointsPartIV/README.md`, the contract at line 797 cites LocalDifferentsThroughEmbeddingsPartIII §§1.1(a),(d), 1.5(a)–(c), 1.7(d) and 2.8(a)–(b); the uses include 1.4, lines 171–178, 1.8, lines 282–290, and 3.11, lines 389–395. The available text is [board issue 45885](https://github.com/TauCetiProject/TauCetiRoadmapJobs/issues/45885), whose filed §§1, 5, 7 and 8 do state the intended mathematics. There is no corresponding design or package in the supplied board and open-head indexes, no such roadmap on content main, and the board-main path `packages/LocalDifferentsThroughEmbeddingsPartIII/design/README.md` returns not found. `merge-order/ORDER.txt` places the base and Part II at lines 638–639 and this package at 641, without Part III. Thus these are expected section ids in a filed target, not an available supplier contract. The source declarations support the mathematics; they do not supply roadmap ownership.

   Make these inputs actual sections of an eligible earlier supplier before this package consumes them. If that supplier remains unavailable, state the needed general results in sections of this roadmap, explicitly recording their intended owner, and cite those sections; there is no supplier addition in `additions.json` that currently fills the gap. Preserve the finite-set-of-primes approximation and the general equivariant-function and embedding-counting statements. In particular, the repaired contract must support the cost `log J + adelicCost K + Σ 3·log p + H` in 1.4(d), the strict count `k·(#ι·k) < μd` in 3.11(b), and the extension-invariant covering statement in 1.8(b). Merely marking the existing citations as expectations does not repair a package-stage gap.

2. **F02** (P2) The root-discriminant route now sends an input through a downstream consumer.

   The field bounds in 2.10 and 4.17 need an owner that precedes this roadmap. Their supplier, EllipticCurveTorsorPointsPartIII §2.10(b), now derives the bound from SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(b): see `packages/EllipticCurveTorsorPointsPartIII/design/README.md`, lines 299–305 and 398, at [board pull request 47505, head 6ffc722](https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47505). But `packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/target.md`, lines 19–23, 84 and 98–102, assigns the general span and discriminant theorem back to EllipticCurveTorsorPointsPartIII; its supplier list at lines 354–356 also consumes this roadmap's 1.8(b). The latter edge is independently present in the filed text of SmallSectionsOnAmbientAbelianVarietiesPartIII, board issue 42741, §9(d), and in this package's downstream-consumer entry at line 744. The resulting roadmap-level circuit is Part III → Part IV → SmallSections Part III → Part III, with arrows from supplier to consumer; the general theorem is also handed in both directions between the two prospective owners.

   Keep the general span/discriminant theorem at one owner earlier than both consumers, and have both cite that owner. Retaining it in EllipticCurveTorsorPointsPartIII, as the SmallSections target already requests, is the smallest ownership repair: its elliptic §2.10(b) then applies the general theorem, and SmallSections §3.8 cites it. This does not change the numerical bound used here: with degree J and a harvested point of height at most H it remains `2(2(κJ + JH) + adelicCost K + 1 + log J + log[K : ℚ])`. Check the repaired supply direction as well as that specialization; re-pointing this package directly to the downstream SmallSections roadmap would preserve the circuit.

**Summary.** Possibly out of scope: the added headline 5.21(c) has no located formal or refereed source; the original headline is covered by the maintainers' decision. Changes are needed for an unavailable supplier contract and a circular ownership handoff in the root-discriminant route. The sampled source statements, numerical checks and filed-text comparison otherwise agree, and Suggested.lean elaborates. There are two findings, no small corrections and no format notes.

## Verified sound

The review read all 21 numbered mathematical sections, their routes and Checks, the conventions, supplier contracts, manuscript comparison, Suggested.lean, metadata, source manifest and empty additions manifest. This is the first package review. No maintainer notes were supplied. The mathematical observations below are checks of statements and routes, not a claim that the external formal development was rebuilt. The two findings concern supply and ownership, not a counterexample to the sampled inequalities.

The package preserves the general local arithmetic at primes 2 and 3 through its suppliers and the choice ℓ(2) = 3, ℓ(q) = 2 for q ≠ 2. Good-prime hypotheses in landing and sampling applications are explicit hypotheses of those results, rather than a replacement for bad-prime theory. The block decomposition is an existence statement, not an executable algorithm. No copied source passage, sorry'd datum, option override or unrelated file was found in the five package inputs. Metadata has `topic = "math.NT"` and `core = true`.

### Source verification

All 15 seeded targets were checked in OAI26lib at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. Here `Seed/` means `lean/OAI/NumberTheory/ShaFiniteness/Seed/`; the numbers below are the line numbers of the source-service extraction, not printed pages. The formal files have no theorem numbers or printed pagination: their file and declaration names are the appropriate locators. The two additional declarations labelled merely “located” in the package, the twist approximation predicates and the closed place-data term, were also opened.

| target | source opened | hypotheses and conclusion verified |
| --- | --- | --- |
| 1.3 | Seed/Cheap.lean, Cheap, Tight, CheapSpan, TightSpan, CheapSpan.trivial, CheapSpan.pencil; lines 41–49, 77–95, 110–143 | finite-place bound 1, archimedean bound exp H, radius power k; free evaluation requires d ≥ 2; pencil requires 0 < d < n; costs add as written |
| 1.4 | Seed/Prescribe.lean, Near, CanForce, prescribe, prescribe_pair; lines 28–96 | near uses exponent 3 and every nonnegative envelope; forcing uses a template over K ⊔ padQ; the finite set of primes contributes Σ 3 log p |
| 1.6 | Seed/Landing.lean, Landed, template, force_landing; lines 54–60, 78–84, 150–155 | k ≥ 1, J ≤ p, enough separated torsion, marks count and nonzero spanning family; strict root separation and weak landing radius are distinguished |
| 1.7 | Seed/Eisenstein.lean, Bulk, bulk_radius, force_bulk; lines 33–35, 48–116 | positive even degree in forcing, number field and local-different laws; the size claim is about a fixer orbit, not about arbitrary roots |
| 1.8 | Seed/Often.lean, Often.imp, Often.mono, often_cover; lines 28–87 | property implication, enlargement of coefficient field, nonempty finite covering index and invariance under the field fixer; the target cites ownership rather than claiming the general criterion anew |
| 2.9 | Seed/Harvest.lean, Harvest, harvest; lines 53–60, 103–110 | all larger number fields in the frequency conclusion; even J, J ≤ p, #marks·k + 2 ≤ J, and prescription budget |
| 2.10 | Seed/Release.lean, Harvest.field, division_extension, Harvest.release; lines 46–51, 88–93, 122–151 | J ≥ 3 for the discriminant step, n nonzero, support of n inside S, p outside S, unramified base, quadratic height loss and n² degree factor |
| 3.11 | Seed/Sparse.lean, disk_bound, sparse; lines 27–34, 78–84, 134–140 | good prime, k ≤ p, strict count k·(#ι·k) < μd, log d and log 2 terms; representative-pad congruences need transport |
| 3.12 | Seed/Move.lean, move, span_moved; lines 38–47, 91–133 | sign U − g∗U, two copies of the cost, the cheap translation factor, hardness against the product of finite-set sizes, and n > 2d in the final pencil |
| 4.15 | Seed/Auxiliary/Roots.lean, sum_grid, root, sum_root, sep_root, probe; lines 20, 59–71, 118–132; Auxiliary/Template.lean, template; lines 65–70 | blocks indexed separately, their squared weights sum to m², roots are distinct, sum is zero, factorisation and probe give the template bound |
| 4.16 | Seed/Auxiliary/Local.lean, LocalSplit, Target, Blocks.target, targets; lines 29–48, 66–69, 90–92 | transport to every pad, precision 1 + (ν + ℓ² + 2)ν, invariance under the fixer of padQ and torsion, and eventual uniform target precision |
| 4.17 | Seed/Auxiliary/Proof.lean, auxiliary; lines 109–138, with small_root and cost at 55–58, 73–81 | split-field input, spanning and approximation costs, minimal root, field degree and discriminant; reading the proof confirms the stated removal of hardness uses no hardness step |
| 5.19 | Seed/Stage.lean, Game.stage; lines 92–106 | admissible n, finite injective offsets, count bound, b interval and tight-span budget; field and height bounds have the README's exponents |
| 5.20 | Seed/Approx.lean, Game.single; lines 33–38; Seed/Pair.lean, pair_start, pair_span, Game.pair; lines 58–99 | pair construction uses hardness and a field adjoining D-torsion; the single construction uses the trivial tight span; the new admissible-n form follows the latter route |
| 5.21 | Seed/Approx.lean, approx; lines 55–59; ShaFiniteness/Twist/Approx.lean, Input, Fine, Often, Approx; lines 19–63 | quantifier order, dependence on τ, both height bounds, all six Fine clauses and both embedding fractions agree for (a)–(b); (c) is explicitly an added argument, not misattributed to approx |

Also read `RankCircuits/Place/Complete.lean`, placeAPI, lines 88–97, including the approximation field reached through lines 66–84. This is a closed term in that development. The package accurately distinguishes that fact from directly assuming its class as a new hypothesis. Neither this term nor the external Seed files were executed.

OAI26TSF was read at Definition 2.2 (printed p. 17), Proposition 2.4 and (2.1) (p. 18), Proposition 2.6 (p. 19), Lemma 2.11 (p. 23), Lemma 2.13 (p. 28), Lemma 2.14 (p. 32), Lemma 2.16 (p. 34), §§2.7–2.8 (pp. 35–37) and Definition 2.17 (p. 37). The manuscript comparison correctly separates conditional frequencies, the free torsion level, Frobenius-orbit construction and Jacobian route from the formal collection's different bounds and constructions. The manifest records both works once, at the versions read. No additional source fetch or manifest modification was needed.

### Adversarial computations

Every numbered section was read for missing hypotheses, quantifiers, total-function conventions, signs and internal consistency. These rows record explicit tests of the sampled targets, headlines, prerequisite definitions and both findings' affected targets. A small numerical test of an algebraic inequality is labelled as such; it is not an instance of the enormous parameter u. Fields are characteristic zero number fields here, so zero rings and inseparable positive-characteristic extensions are outside the standing hypotheses. No denominator below is allowed to vanish: primes are ≥ 2, harvested J is positive, division has n ≥ 1, and number fields have positive finite degree.

| statement | instances tried | values computed on the two sides | result | change |
| --- | --- | --- | --- | --- |
| 1.1 distance and radius | E: y² = x³ − 2, p = 5, Q = (3,5) | 2Q = (129/100, −383/1000); v₅(x(2Q)) = −2; ρ(2Q) = 25^(−1/2) = 1/5, whereas the wrong value from x is 25 | normalization agrees | none |
| 1.1 samples and strict ultrametric equality | k = 1; proposed k = p + 1 | one sample has distance 0 ≤ 1/p; Yₚ − Y₀ = pV has distance p^(−2), not p^(−1); with Q = R the equality without strictness would read 0 = dist(Y,R) > 0 | k ≤ p and strict inequality earn their place | none |
| 1.2 pins | n = 0; n = 1 and g fixing K; arbitrary g | at n = 0 both sides are ω; for a fixing g the correction is 0; otherwise transported pin minus new pin is n(U − g∗U). Also Y − pin = n(Q₁ − ctr) − ω, with a minus on ω | signs and direction match | none |
| 1.3 cheap and tight | d = 0, p = 5, k = 1; empty/nonempty marks | constant 1 has finite fee 1 > 1/5 at a mark; constant 5 has fee 1/5 and archimedean fee 5 = exp(log 5); empty marks impose zero inequalities | excludes confusing cheap with tight | none |
| 1.3 free evaluation | d = 1 at the origin; k = 0 | every multiple of σ has value 0 at 0; for k = 0 the tight bound is r⁰ = 1, exactly the cheap bound | d ≥ 2 is necessary for the assertion used | none |
| 1.4 nearness and finite prescription | p = 5; two distinct primes 5,7; empty set of primes | error factor 5⁻³ = 1/125 < 5⁻² = 1/25; exponent 2 gives equality instead. Two-prime cost increment is 3 log 5 + 3 log 7 = 3 log 35; empty increment is 0 | source and formula agree; supplying roadmap is missing | R01 |
| 1.5 clusters | two neighbours of one mark, p = 5 | one radius 1/25 and two radius-1/5 factors give (1/25)(1/5)² = 1/625; pairwise-isolation threshold is r² = 1/25; with no marks the marked set has cardinal 0 | product and empty-mark case consistent | none |
| 1.6 landing | k = 2, p = 5 at the exclusion radius | error ≤ r^(k+3) = 1/3125, template lower bound ≥ r^(k+2) = 1/625; strict gap is 4/3125 | roots cannot remain outside the required discs | none |
| 1.7 bulk | J = 2, unramified and ramified uniformizer | for norm z = 1/5 the two factors have product 1/5 and squared product 1/25 = norm(z)²; in ramification degree 2 norm(z) = 5⁻¹ᐟ² ≥ 1/5 | argument allows ramification; positivity/evenness retained | none |
| 1.8 fraction threshold | scalar test P^200 = 2, J = 4 then 3; actual J = 8X^30000 | (4−2)/4 = 1/2 = 1−1/2; (3−2)/3 = 1/3 < 1/2; actual deficit 2/J = 1/(4X^30000) ≤ X⁻20000 = P⁻200 | exact threshold and stage use hold | R01 concerns provider only |
| 1.8 extension and covering | degree 2 field, extension of relative degree 3; zero requested fraction | one successful embedding out of 2 lifts to 3 out of 6: 1/2 = 3/6; θ = 0 admits the empty witness with 0 ≤ 0 | multiplicities, not distinct-image counting; θ = 0 is vacuous as acknowledged | R01 |
| 2.9 harvest | four heights 0,1,2,3; J = 4, two marks, k = 1 | sum 6, average 6/4 = 1.5 and minimum 0 ≤ 1.5; count 2·1 + 2 = 4; each landing count contributes 1/4 | minimum and count calculations agree | R01 affects inherited covering input |
| 2.10 release | n = 1 then 2; J = 3, κ = H = 0 over ℚ for bound only | n = 1 gives degree factor 1 and added Σ log q ≥ 0; n = 2 gives four possible conjugates and h(Q) = h(Y)/4, hence h(U+Q) ≤ 2h(U) + h(Y)/2; discriminant RHS is 2(100+1+log 3), with Rℚ = 0 | factors and normalization agree | R02 concerns owner of bound |
| 3.11 sparse | k = 2, #ι = 2, μ = 3, d = 3; boundary μ = 2,d = 4; empty marks, μ = 0 | count is 2·(2·2) = 8 < 9; boundary gives 8 = 8 and is excluded; empty/μ = 0 gives 0 < 0, false | strict inequality and μ condition retained | R01 |
| 3.12 conjugation | d = 2, n = 5; g fixes K | degree 2d+n = 9; correction V = U−g∗U = 0 when g fixes K, so the unmoved product retains the old zeros; threshold d²[F:ℚ] = 4[F:ℚ], with equality excluded | hardness is needed to obtain a separating g | none |
| 4.13 weak input | trivial twist, Q = 0 | orbit size 1 < P^(10B); killed by every M, height 0, all centres 0. It meets the weak input for admissible p,M but not the hard input | the added form is strictly stronger as a theorem | none |
| 4.14 blocks | 13 in base 4; m = 2; primes 2 and 3 | squared weights 1+4+4+4 = 13, four terms ≤ 2·4; for m = 2 four unit weights sum to m² = 4; ℓ(2) = 3 and ℓ(3) = 2 are units at those primes | handles both small bad primes | none |
| 4.15 roots and template | E[2]; repeated centres as negative control | 0+τ₁+τ₂+(τ₁+τ₂) = 2τ₁+2τ₂ = 0, cardinal 4 = 2²; repeated centres have separation 0, failing separation > ϱ > 0 | sum, distinctness and degree match | none |
| 4.16 local precision | ν = 4, ℓ = 2, q = 2 | exponent 1+(4+4+2)·4 = 41; ϱ = 2⁻⁸; probe lower bound is strictly greater than 2⁻⁴¹, approximation error at most 2⁻⁴¹ | strict root-location comparison holds | R01 affects representative-pad transport |
| 4.17 auxiliary height | M ≥ e^P versus inadmissible M = 2 | P^214/M² ≤ P^214 e⁻²ᴾ ≤ e⁻ᴾ when 214 log P ≤ P; M = 2 gives only P^214/4. At K = ℚ, adelicCost K = 100, not 0 | exponential lower bound on M is essential; no hardness used here | R01, R02 affect inputs |
| 5.18 wallets | two weight-1 fields, followed by one conjugation | compositum weight 1+1 = 2; conjugate has weight 2; their compositum has weight 4; ℚ has cost 100(1+log 1)²+0 = 100 | ready bounds use the stated normalization | none |
| 5.19 stage | J = 8X^30000; local-different coefficient | log J = log 8 + 300L ≤ 400L; coefficient 4·10^15+1+4·10^8+400 = 4000000400000401 < 10^16 ≤ √L | local bound ≤ L√L; J even and J ≥ 3 | none |
| 5.20 pair counts | k = 8X^29960, m = 512X^29920, d = X^30000 | k·2k = 128X^59920 < 512X^59920 = md; ratio 1/4. k/J = X⁻40. 2mP = 1024dX^20 < 10^5dX^20 | sparse count and pair budget fit | none |
| 5.20 ordinary admissible n | 1 ≤ n ≤ D; n = 1, D | after multiplying the height goal by n², need 2e⁻ᴾn²+2·10^9P ≤ P²; n² ≤ D² and e⁻ᴾD² ≤ 1 reduce this to 2+2·10^9P ≤ P², true for P ≥ 4·10^9. Endpoints give P² and P²/D² | bound uniform in n; ordinary route does not use hardness | none |
| 5.21 ordinary and switch | τ = 0; power conversion | switch events coincide when τ = 0, each fraction X⁻40; X^20√X = P^0.205, X⁻40 = P⁻0.4, ordinary bound P^(2−2B) | no accidental claim of disjoint switch events | none |
| 5.21(c) trivial twist | Q = 0, field containing E[D] | h(Q) = 0 ≤ P²/n²; use torsion point 0: ρ(0−0−0) = 0 < 1, successful fraction 1 ≥ 1−P⁻200; hardness at Q = 0 would require 1 ≥ P^(10B), false | negative control separates the two inputs; field bounds still use the division-field suppliers | none |

### Pinned library and Lean checks

The cited declarations were opened at the pins, rather than inferred from their names:

| declaration | pinned file and line | what was checked |
| --- | --- | --- |
| IntermediateField | Mathlib/FieldTheory/IntermediateField/Basic.lean:54 | subalgebra plus inverse closure; no number-field finiteness is built into this carrier |
| IntermediateField.equivMap | Mathlib/FieldTheory/IntermediateField/Basic.lean:809 | algebra equivalence to the image, sufficient for degree invariance |
| IntermediateField.finrank_sup_le | Mathlib/FieldTheory/IntermediateField/Adjoin/Basic.lean:104 | compositum degree ≤ product, with the finite-dimensional hypotheses used here |
| NumberField | Mathlib/NumberTheory/NumberField/Basic.lean:47 | characteristic zero and finite dimension over ℚ |
| Module.finrank | Mathlib/LinearAlgebra/Dimension/Finrank.lean:61 | rank converted to a natural; finiteness supplied by NumberField excludes the infinite-rank junk value |
| NumberField.house | Mathlib/NumberTheory/NumberField/House.lean:40–43 | norm of the canonical embedding, identified with the supremum over embeddings |
| Submodule.span | Mathlib/LinearAlgebra/Span/Defs.lean:48 | intersection of submodules containing the set |
| Real.log | Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:47 | total convention log 0 = 0; no step divides by a degree-zero field |
| WeierstrassCurve | Mathlib/AlgebraicGeometry/EllipticCurve/Weierstrass.lean:76 | five coefficients, with nonsingularity separate; it does not bundle a torus presentation and all-place theta metric |
| NumberField.rootDiscr | Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:80 | absolute discriminant to inverse degree; README R_K is its logarithmic normalization |
| differentIdeal | Mathlib/RingTheory/DedekindDomain/Different.lean:490 | trace-dual construction under its domain hypotheses, not the package's pad-indexed localDiff interface |
| WeierstrassCurve.Affine.Point.canonicalHeight | TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean:113–121 | height as the limit of doubling heights divided by 4^n, over admissible absolute values; no theta-model identification or centre data |

The README presents no additional backticked identifier as its own declaration. The canonical-height citation in the Lean docstring exists, but does not make the headline statable on its stipulated carriers. Searching the native libraries by the theta-model, twist-centre, pad-distance and tight-span objects found no implementation of this combination. General canonical heights, spans, discriminants and Weierstrass points are correctly treated as ingredients owned elsewhere, not replanned here.

`lake env lean` on the package's Suggested.lean, from the pinned content checkout as required, exited 0 with no output and no warnings. Its one import exists; no TauCeti object build was necessary. There are zero named declarations and zero sorried theorems: the per-declaration `#check` pass and the one-tactic padding probe therefore have zero cases. The file contains no substitute theorem, data placeholder or hidden section hypothesis.

The two headline entries are 5.21(a)–(b), the approximation property, and 5.21(c), its no-hardness admissible-level ordinary form. Both are named in the module docstring. Neither can be stated on the supplied native theta/twist/centre carriers, since those carriers are not at the pins; writing the full ambient theory is not a few simple definitions. Thus this empty acceptance-test file is justified, and there is no padding to delete. No scratch theorem on arbitrary predicates would test these headlines faithfully.

### Supplier resolution and direction

The following table resolves the sections listed in each layer's Dependencies paragraph as well as their corresponding Needs lines. A “yes” in the mathematical-support column says that the text supplies the indicated statement; it does not certify an unavailable or circular supplier. The board designs of EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII and EllipticCurveEnvironmentsPartII were read in `packages/<name>/design/README.md`. EllipticCurveEnvironments was read at content pull request 9292, head 597216f. EllipticCurveTorsorPointsPartIII was read at board pull request 47505, head 6ffc722; EllipticCurveEnvironmentsPartIII at board pull request 47484, head b2de5b1, now merged into the board. These last two are absent from the supplied merge-order snapshot: that snapshot cannot certify their eventual scheduling. LocalDifferentsThroughEmbeddingsPartIII was read as board issue 45885 only, as in R01.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EllipticCurveTorsorPoints §§1.1 and 2.5 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 1.1 | EllipticCurveTorsorPointsPartIII §3.11 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 1.1 | LocalDifferentsThroughEmbeddings §4.10 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 1.1 | EllipticCurveEnvironmentsPartII §2.7 | board design, cited ids present | yes | disc and slack at the stated primes |
| 1.1 | EllipticCurveEnvironmentsPartIII §1.1 | board PR 47484, b2de5b1 | yes | local parameter/torsion or packing; board design merged |
| 1.2 | EllipticCurveTorsorPoints §§2.2 and 3.6 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 1.2 | LocalDifferentsThroughEmbeddings §4.10 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 1.2 | EllipticCurveEnvironmentsPartIII §1.1 | board PR 47484, b2de5b1 | yes | local parameter/torsion or packing; board design merged |
| 1.3 | EllipticCurveTorsorPointsPartIII §§2.1, 2.5, 2.6 and 3.11 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 1.3 | LocalDifferentsThroughEmbeddings §4.10 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 1.3 | LocalDifferentsThroughEmbeddingsPartIII §1.5 | filed §§1, 5, 7, 8 only | filed mathematics yes; roadmap contract no | R01; expected ids |
| 1.4 | EllipticCurveTorsorPointsPartIII §2.1 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 1.4 | LocalDifferentsThroughEmbeddings §3.8 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 1.4 | LocalDifferentsThroughEmbeddingsPartIII §§1.1 and 1.5 | filed §§1, 5, 7, 8 only | filed mathematics yes; roadmap contract no | R01; expected ids |
| 1.5 | EllipticCurveTorsorPoints §2.5 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 1.5 | EllipticCurveTorsorPointsPartIII §3.11 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 1.5 | EllipticCurveEnvironments §1.1 | content PR 9292, 597216f | yes | torsion grids or metrized model |
| 1.6 | EllipticCurveTorsorPoints §2.2 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 1.6 | EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.4, 2.5, 2.7 and 3.11 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 1.6 | LocalDifferentsThroughEmbeddings §§1.1 and 2.3 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 1.6 | LocalDifferentsThroughEmbeddingsPartIII §§1.1 and 1.5 | filed §§1, 5, 7, 8 only | filed mathematics yes; roadmap contract no | R01; expected ids |
| 1.6 | EllipticCurveEnvironmentsPartII §§2.7 and 4.14 | board design, cited ids present | yes | disc and slack at the stated primes |
| 1.6 | EllipticCurveEnvironmentsPartIII §1.1 | board PR 47484, b2de5b1 | yes | local parameter/torsion or packing; board design merged |
| 1.7 | EllipticCurveTorsorPointsPartIII §§2.1 and 2.3 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 1.7 | LocalDifferentsThroughEmbeddings §1.1 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 1.7 | LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | board design, cited ids present | yes | closed laws and their consequences |
| 1.7 | EllipticCurveEnvironmentsPartII §4.14 | board design, cited ids present | yes | disc and slack at the stated primes |
| 1.7 | EllipticCurveEnvironmentsPartIII §1.1 | board PR 47484, b2de5b1 | yes | local parameter/torsion or packing; board design merged |
| 1.8 | EllipticCurveTorsorPoints §3.13 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 1.8 | LocalDifferentsThroughEmbeddingsPartIII §2.8 | filed §§1, 5, 7, 8 only | filed mathematics yes; roadmap contract no | R01; expected ids |
| 2.9 | EllipticCurveTorsorPointsPartIII §2.4 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 2.9 | LocalDifferentsThroughEmbeddingsPartIII §§1.1 and 2.8 | filed §§1, 5, 7, 8 only | filed mathematics yes; roadmap contract no | R01; expected ids |
| 2.10 | EllipticCurveTorsorPoints §§2.2, 2.4, 3.6, 3.7 and 3.10 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 2.10 | EllipticCurveTorsorPointsPartIII §2.10 | board PR 47505, 6ffc722 | formula yes; ownership unresolved | R02: §2.10 route returns through SmallSections Part III |
| 2.10 | LocalDifferentsThroughEmbeddings §2.4 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 2.10 | LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | board design, cited ids present | yes | closed laws and their consequences |
| 2.10 | EllipticCurveEnvironments §1.1 | content PR 9292, 597216f | yes | torsion grids or metrized model |
| 3.11 | EllipticCurveTorsorPoints §2.2 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 3.11 | EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.7 and 3.11 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 3.11 | LocalDifferentsThroughEmbeddings §1.1 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 3.11 | LocalDifferentsThroughEmbeddingsPartIII §§1.1, 1.5 and 1.7 | filed §§1, 5, 7, 8 only | filed mathematics yes; roadmap contract no | R01; expected ids |
| 3.11 | EllipticCurveEnvironmentsPartII §4.14 | board design, cited ids present | yes | disc and slack at the stated primes |
| 3.11 | EllipticCurveEnvironmentsPartIII §1.2 | board PR 47484, b2de5b1 | yes | local parameter/torsion or packing; board design merged |
| 3.12 | EllipticCurveTorsorPoints §§2.3, 3.6 and 3.8 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 3.12 | EllipticCurveTorsorPointsPartIII §§2.2, 2.3, 2.5 and 3.11 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 3.12 | LocalDifferentsThroughEmbeddings §4.11 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 3.12 | LocalDifferentsThroughEmbeddingsPartIII §1.5 | filed §§1, 5, 7, 8 only | filed mathematics yes; roadmap contract no | R01; expected ids |
| 4.13 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6 and 3.13 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 4.13 | LocalDifferentsThroughEmbeddings §§2.3 and 3.8 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 4.14 | EllipticCurveTorsorPoints §§1.1, 2.5 and 3.6 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 4.14 | LocalDifferentsThroughEmbeddings §4.10 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 4.14 | EllipticCurveEnvironmentsPartII §2.7 | board design, cited ids present | yes | disc and slack at the stated primes |
| 4.14 | EllipticCurveEnvironmentsPartIII §1.1 | board PR 47484, b2de5b1 | yes | local parameter/torsion or packing; board design merged |
| 4.15 | EllipticCurveTorsorPoints §§2.5 and 3.6 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 4.15 | EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.4 and 2.8 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 4.15 | EllipticCurveEnvironments §1.1 | content PR 9292, 597216f | yes | torsion grids or metrized model |
| 4.15 | EllipticCurveEnvironmentsPartII §§2.7 and 4.14 | board design, cited ids present | yes | disc and slack at the stated primes |
| 4.15 | EllipticCurveEnvironmentsPartIII §1.1 | board PR 47484, b2de5b1 | yes | local parameter/torsion or packing; board design merged |
| 4.16 | EllipticCurveTorsorPoints §3.6 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 4.16 | EllipticCurveTorsorPointsPartIII §§2.1, 2.4, 2.7, 2.8 and 3.11 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 4.16 | LocalDifferentsThroughEmbeddings §2.3 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 4.16 | LocalDifferentsThroughEmbeddingsPartIII §1.1 | filed §§1, 5, 7, 8 only | filed mathematics yes; roadmap contract no | R01; expected ids |
| 4.16 | EllipticCurveEnvironments §4.11 | content PR 9292, 597216f | yes | torsion grids or metrized model |
| 4.16 | EllipticCurveEnvironmentsPartII §4.14 | board design, cited ids present | yes | disc and slack at the stated primes |
| 4.17 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6 and 3.7 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 4.17 | EllipticCurveTorsorPointsPartIII §§2.4, 2.7, 2.8, 2.9 and 2.10 | board PR 47505, 6ffc722 | formula yes; ownership unresolved | R02: §2.10 route returns through SmallSections Part III |
| 4.17 | LocalDifferentsThroughEmbeddings §3.8 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 4.17 | LocalDifferentsThroughEmbeddingsPartIII §§1.1 and 1.5 | filed §§1, 5, 7, 8 only | filed mathematics yes; roadmap contract no | R01; expected ids |
| 5.18 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6, 3.9, 3.10, 3.11, 3.12 and 3.13 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 5.18 | LocalDifferentsThroughEmbeddings §2.4 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 5.18 | LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | board design, cited ids present | yes | closed laws and their consequences |
| 5.19 | EllipticCurveTorsorPoints §§1.1 and 3.13 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 5.19 | LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | board design, cited ids present | yes | closed laws and their consequences |
| 5.20 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6, 3.8, 3.9 and 3.13 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 5.20 | EllipticCurveTorsorPointsPartIII §3.11 | board PR 47505, 6ffc722 | yes | theta sections and their laws; order pending |
| 5.21 | EllipticCurveTorsorPoints §3.13 | board design, cited ids present | yes | parameters, twists, heights or field laws as used |
| 5.21 | LocalDifferentsThroughEmbeddings §3.8 | board design, cited ids present | yes | fixed fields, pads, worlds or adelic cost as used |
| 5.21 | LocalDifferentsThroughEmbeddingsPartII §1.3 | board design, cited ids present | yes | closed laws and their consequences |
| 1.7 comparison | NewtonPolygons §6.1 | main, README line 873 | comparison only | not a supply edge |

The conventions and final contracts use these same supplier sections: padQ/inertia and worlds from LocalDifferentsThroughEmbeddings §§1.1, 2.3, 2.4, 3.8, 4.10–4.12; the closed laws from its Part II §§1.1 and 1.3; parameters, twist definitions, heights and Fine/Often from EllipticCurveTorsorPoints §§1.1, 2.2–2.5 and 3.6–3.13; the theta and metric carriers from the Environment family. PadIso and representative-pad claims remain subject to R01. NewtonPolygons §6.1 exists at `TauCetiRoadmap/NewtonPolygons/README.md:873`; the discussion in 1.7 is a comparison, not an extra prerequisite.

The required dependency command returned:

```text
depcheck: 174 roadmaps, 1014 edges, 0 problem(s)
```

The required section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 94eb2eeee96e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There was no UPWARD, CYCLE or moved line. These commands do not establish the missing board-only contracts: the section output itself names only one non-main roadmap, and the manual current-head check above finds the additional handoff R02. Inside this README, the stated prerequisite order is acyclic. No supplier addition was submitted for review.

### Duplication and downstream use

The package is not a second copy of a roadmap on content main. The supplied overlap inventory reports no conflicting head, dropped cited id or competing supplier addition; the relevant roadmap scopes and available heads were then read. Searches by the objects “tight sections”, “harvested point”, “sparse section”, “auxiliary origin”, pad transport and torsion blocks were made across main, board packages, open roadmap files and the pinned libraries. Metric-space tight spans are a different object. General arithmetic of fields and heights is cited, and elliptic sections belong to Part III. The newly discovered ownership handoff is R02, not a reason to duplicate its theorem in another downstream roadmap.

Overlap check: read EllipticCurveEnvironments, PressureLawsAndTaggedPacketsPartVII, GlobalAndLocalRegistersPartIII, PressureLawsAndTaggedPacketsPartIII and SimultaneousNearMinimizers. Theta models and torsion grids belong to EllipticCurveEnvironments; uniformizers and discriminant arithmetic shared indirectly through the LocalDifferents suppliers belong to PressureLawsAndTaggedPacketsPartIII and those suppliers. The other three share no mathematical object owned here. The other two closest-roadmap lists were empty. Also read the main scopes of EllipticCurves, HeightsRationalPointsAndObstructions and NewtonPolygons; their general theories are ingredients or comparisons, not the quantitative two-reduction theorem.

The downstream tests take the original approximation property from the Summary and EllipticCurveTorsorPoints §3.13(d), the added headline from 5.21(c), and the covering form explicitly exported to SmallSectionsOnAmbientAbelianVarietiesPartIII.

Downstream use: approximation property 5.21(a)–(b), 9 clauses: metrized model → EllipticCurveEnvironments §4.11; S and eventual parameter → EllipticCurveTorsorPoints §§1.1, 3.13(a); killed twist and centres → §3.6 there; orbit hardness → §3.6 and this 3.12; point and D-torsion field containment → 2.10, 5.18–5.19; unramifiedness, degree, root discriminant and S-local differents → 2.10, 5.19 and LocalDifferentsThroughEmbeddingsPartII §§1.1, 1.3, with R02 on the root-discriminant input; ordinary height and frequency → 5.20(a), with R01 on its inherited frequency and approximation inputs; for each τ its own switch point → 5.20(b); both switch frequencies → 1.8, 2.9 and 5.20(b), with R01. The source property's quantifier order agrees.

Downstream use: no-hardness ordinary theorem 5.21(c), 6 clauses: weak input → 4.13(b); arbitrary 1 ≤ n ≤ D with support in S → 5.19 and 5.20(c); tiny origin → 4.17(b), with R01–R02 on its inputs; ready coefficient field → 5.18(e); Fine → 5.19(b), with the same inherited findings; height P²/n² and fraction 1−P⁻200 near centre+E[n] → 5.20(c) and 1.8(a). The proof's constants are independent of n and no separating conjugation is used.

Downstream use: covering criterion 1.8(b), 3 clauses: Often on embeddings and all pads above a restriction → EllipticCurveTorsorPoints §3.13(c); automorphisms and their action on pads → LocalDifferentsThroughEmbeddings §§1.1, 2.3 and Conventions; invariance, covering count and conclusion → the intended LocalDifferentsThroughEmbeddingsPartIII §2.8(b), whose filed §8(b) has the statement but whose unavailable roadmap contract is R01. This last line is a gap, not a verified available provider.

### Filed-text fidelity

Compared all numbered sections of the filed text, board issue 42646, including their statuses, hypotheses, constants and citations. The conversion of the family's minor section numbers to layer.section ids is explicitly documented. The source status of every original theorem remains “proved in the collection”; the added weak versions remain “argued here”. The renamed home for the old Part II's arithmetic is the filed LocalDifferentsThroughEmbeddingsPartIII, not a substitution chosen by this package; its availability is separately R01.

| filed section, board issue 42646 | package location | result |
| --- | --- | --- |
| §1 | 1.1 | reworded; distance, samples, sizes and T1 carried |
| §2 | 1.2 | reworded; marks, pins, transport and T1 carried |
| §3 | 1.3 | reworded; cheap/tight spans and pencil carried |
| §4 | 1.4 | reworded; two-prime prescription retained, finite-prime parenthetical expanded in (d) |
| §5 | 1.5 | reworded; cluster set and constants carried |
| §6 | 1.6 | reworded; landing and template hypotheses carried |
| §7 | 1.7 | reworded; bulk and even-degree forcing carried |
| §8 | 1.8 | cited: LocalDifferentsThroughEmbeddingsPartIII §2.8; application forms retained; R01 concerns availability, not changed citation |
| §9 | 2.9 | reworded; harvest and extension quantifier carried |
| §10 | 2.10 | reworded; field, division and release bounds carried |
| §11 | 3.11 | reworded; μ disambiguates the coefficient parameter, strict count and filed status retained |
| §12 | 3.12 | reworded; conjugation, sign and hardness threshold carried |
| §13 | 4.13(a) | reworded; original auxiliary definition retained beside new (b) |
| §14 | 4.14 | reworded; blocks and ℓ choice carried |
| §15 | 4.15 | reworded; roots and template carried |
| §16 | 4.16 | reworded; local targets and precision carried |
| §17 | 4.17(a) | reworded; original theorem and proved-source status retained |
| §18 | 5.18(a)–(c) | reworded; original game, wallet and preparation retained |
| §19 | 5.19(a) | reworded; original stage retained beside weak version |
| §20 | 5.20(a)–(b) | reworded; both original steps retained |
| §21 | 5.21(a)–(b) | reworded; original headline retained beside stronger ordinary request |
| §22 | Relation to the manuscript | moved; all comparison subjects and source statuses retained, locators made reader-facing |

Filed text: 22 sections compared; departures: none.

## Beyond the filed text

The additions are the weak input and auxiliary statement in 4.13(b), the no-hardness auxiliary theorem 4.17(b), weak games and their preparation in 5.18(d)–(e), the weak-game stage 5.19(b), arbitrary-admissible-level ordinary step 5.20(c) and headline 5.21(c), together with explanatory routes and additional negative controls. The source proofs and the explicit inequalities above support the proposed route: the original hard-input theorems remain, and the one-conjugation step is the only step using hardness. These added statements have not themselves been located as proved declarations in either approved formal development; that distinction matters for the scope decision below.

Source independence: 32 passages compared with 2 sources (15 sampled targets, 5 further sections and 12 manuscript-comparison bullets); no copied prose found. OAI26lib has the largest share, all 21 numbered-target locator paragraphs; OAI26TSF supplies the separate comparison. The manuscript's contents and the formal files' module/import organization were compared with the five layers: the roadmap groups local tools, harvest/release, sparse/conjugate spanning, auxiliary origin and stage by their mathematical needs, rather than copying the manuscript's chapter scopes. Needs force local tools before harvest, blocks before templates and local targets, and those results before preparation/stage. No reused figure, table of source data or exercise list was found.

Research link: The README and OpenAI (2026), OAI26TSF Proposition 2.4 and §§2.4–2.8, connect small points on torsors with prescribed reductions to the period-bound route to Tate–Shafarevich finiteness. OAI26lib's Seed/Approx.lean supplies the elliptic-over-ℚ approximation theorem; the connection is arithmetic geometry, not computational orbit hardness.

Scope: POSSIBLY OUT OF SCOPE — The subject is arithmetic geometry. OAI26lib (OpenAI's formal repository, 2026) and OAI26TSF (OpenAI Math Release preprint, 2026) are unrefereed; decision 1 covers the located formal headline and central notions. The added headline 5.21(c) is instead argued in this package and was not found as a declaration in the cited development or as the same theorem in the manuscript. No refereed source for that exact added statement was supplied or located. Human interpretation of the decision's boundary is needed.

## Not verifiable

- LocalDifferentsThroughEmbeddingsPartIII has readable filed mathematics, but no available roadmap contract at the expected ids. This is the verified package-stage gap R01, not an unreadable source or a request to fetch the same source again.
- The supplied merge-order snapshot lacks EllipticCurveTorsorPointsPartIII and EllipticCurveEnvironmentsPartIII. Their board designs were read at the heads identified above; the latter board design merged during the review. Their inclusion in the eventual earlier-supplier order is not certified by the zero-problem dependency output. The Part III root-discriminant handoff additionally requires R02.
- OAI26lib was inspected as source text at the recorded commit, not compiled. The successful Lean command checks only this package's import and docstring-only acceptance file. It does not certify the external development or prove the README's theorems.
- No source needed for the seeded sample was inaccessible. There is no new missing-reference request. No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- README 5.21(c) is an added, unformalized headline. The original headline and central notions are carried by OAI26lib and covered by decision 1; whether that decision also admits this extra result needs a human decision.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "fbc2167acda63d183bf6f7d092056a2c33c527da", "job": "REV-PKG-EllipticCurveTorsorPointsPartIV", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-30"} -->
