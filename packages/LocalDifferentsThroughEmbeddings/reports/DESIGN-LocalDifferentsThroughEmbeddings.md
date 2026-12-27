# Design report: LocalDifferentsThroughEmbeddings

Files: `packages/LocalDifferentsThroughEmbeddings/design/README.md`, `packages/LocalDifferentsThroughEmbeddings/design/plan.json`, `packages/LocalDifferentsThroughEmbeddings/sources.toml` (cited sections updated), this report. 4 layers, 12 sections (targets), 44 Checks in the plan, 1 planned supplier addition.

## What the design covers

The filed §§1–12 as sections 1.1–1.2, 2.3–2.4, 3.5–3.9 and 4.10–4.12 (the minor id is the filed number, as the triage's C1 asks), and filed §13 as the closing section "Relation to the manuscript".

- **Layer 1, fields inside ℂ** (1.1, 1.2): automorphisms of ℂ over a subfield of any cardinality, fixed fields, number fields in ℂ with their fixing subgroups and index, normal closures, actions of fixing subgroups on sets with fields of definition (filed §2(f)–(i)).
- **Layer 2, isomorphisms ℂ ≅ ℂ_p** (2.3, 2.4): pads, padQ, padAlg, isometric transport, density; contacts, the local different, ur e and inertia e.
- **Layer 3** (3.5–3.9): Place K, psum, the height, integrality; product formulas; real divisors, covering, bills; adelicCost, the class of place data, its consequences; reduction and the centre.
- **Layer 4** (4.10–4.12): worlds (cited from EllipticCurveEnvironments §4.11(a)) with their absolute values and loss factor; the action of AutC, place_K, Over, field-finite functions, averages; the adelic sum.

Added (binding general statements of the brief, and two comparisons the routes need): 3.5(e) (psum in Mathlib's place normalisation), 3.6(c) (grouping the embeddings by places, so that 3.6(b) is Mathlib's `NumberField.prod_abs_eq_one`), 3.7(f) (the filed §7 Remark as a clause: real divisors ↔ Arakelov divisors), 3.8(f) (approximation at the cost log[K : ℚ] + R_K + log 2), 3.8(g) (the class of place data holds, statement by statement), 3.8(h) (numerator and denominator with no class), 3.8(i) (Σ_(p∈s) v_p(n)·log p ≤ log n).

**End goal.** The filed "Why it matters" opens with three end goals and the Summary names them in its first two sentences: finiteness of Ш (TateShafarevichFiniteness, on main), zeros of elliptic L-functions on Re s = 1 (ZerosOfEllipticLFunctions, open pull request) and rank = order of vanishing (RankAndOrderOfVanishing, open pull request). The roadmaps between are the board targets that apply this one, whose own filed texts name the same end goals (read: EllipticCurveTorsorPoints, AmbientAbelianVarieties, ArcsAndDiscsOnAmbientAbelianVarieties, SmallSectionsOnAmbientAbelianVarieties and LocalDifferentsThroughEmbeddingsPartII name TateShafarevichFiniteness; EllipticCurveEnvironmentsPartII names all three).

## Decisions where the design departs from the triage brief

- **Clause letters of 3.8.** The brief asks for 3.8(f) (G2), 3.8(g) (the class), 3.8(d′), 3.8(e′) and 3.8(i). The filed (d) carries no class hypothesis (only the collection's declaration takes the instance; the filed status is "(c)–(d) T1; (e) T1 given the class"), so (d) is stated unconditionally as filed and a (d′) would repeat it. The unconditional numerator and denominator is 3.8(h) instead of (e′), so the letters run (f), (g), (h), (i); 3.8(i) is the elementary inequality, as the brief says. No consumer cites any of these new letters yet (grep of the board's target and README files: only §5(d), §8, §8(b), §8(c), §9, §10, §12 and §§1–3 are cited).
- **Statement 8 needs no RestrictionToSynchronizedIntervalsPartII.** The filed §8 Needs cites RestrictionToSynchronizedIntervalsPartII §8. That roadmap is not on main, has no open pull request and is not in the merge order (its design is under review, needs_changes; board packages folder has no design commit), so it can be no supplier. Statement 8 follows from statement 7, (c) and (i) (the filed Remark's own route), so the citation is dropped and nothing is lost.
- **Items (v)–(vii) of DeligneWeightsAndPurity §0.5.** At the head of the open pull request adding GlobalAndLocalRegisters, these items are a new DeligneWeightsAndPurity §0.20, a revision of a roadmap on main made inside another roadmap's pull request; a revision is never a dependency, and the section check reads DeligneWeightsAndPurity on main, where §0.20 does not exist. The routes use the pinned declarations that state those items (Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, `TauCeti.mk_le_continuum_of_secondCountableTopology`, `PadicComplex.separableSpace`; Mathlib `continuum_le_cardinal_of_nontriviallyNormedField`, `Cardinal.mk_complex`), as the brief's C3 and the EllipticCurveEnvironments repair do; DeligneWeightsAndPurity §0.5 (on main) stays on the Needs line of 1.2.
- **The citation of RestrictionSpacesOfStationsPartIII.** The filed "§2(c)" of that roadmap is, at its head, the inertia criterion 0.14(a)(iii) (which its 1.2(c) takes as a hypothesis) and the diffLog laws 0.14(b); its Downstream consumers ask this roadmap to use 0.14. The design cites §0.14.
- **The height.** The filed §5(c) says the height *is* Mathlib's absolute logarithmic height and that the collection defines it as psum(log⁺). 3.5(c) takes Mathlib's `NumberField.absLogHeight₁` as the height and proves ht x = psum(v ↦ log⁺|x|_v), so no second height is defined; 3.7(e)'s ht x = deg(bill x) is then that theorem. The brief's 3.6(c)(i)–(ii) are 3.5(e) and 3.5(c): 3.5(c) needs the comparison, and 3.5 precedes 3.6.
- **The addition (A1)** is placed as a new section GlobalFields §0.5 at the end of its Layer 0 (the filed text says "addition to GlobalFields §0.4"; a supplier addition is a new section at the end of a layer, and §0.5 is free: `roadmaps grep` finds no citation of GlobalFields §0.5 on main or at 547 open heads). On Needs lines it is cited in the layer form "GlobalFields Layer 0 (its section on embeddings into an algebraically closed complete field)", since the section check reads GlobalFields on main.

## Adversarial pass

Every value below was computed (by hand, or in a scratch Python session for the decimals).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) extension | K = ℝ, L = ℂ, i = id, j = conj; K = L (i = j); K = ℚ, L = ℚ(i), i(i) = i, j(i) = −i | g = conj fixes ℝ; g = id; g = conj with g∘i = j | holds | route through Tau Ceti trdeg isomorphism (trdeg ℂ/i(L) = trdeg ℂ/K) |
| 1.1(b) transcendentals | K = ℚ, z = π, z′ = e; K with trdeg(ℂ/K) = 1 | trdeg ℂ/ℚ(π) = trdeg ℂ/ℚ(e) = 𝔠; κ − 1 = 0 on both sides | holds | DWP §0.5(iv) is the case K = ℚ (wording corrected from "K countable") |
| 1.1(c) finite orbits | z = π; z = √2; K = ℂ | orbit ⊇ {π + n}; {±√2}; {z} | holds | Check added |
| 1.1(d) fixed field | K = ℝ; K = ℚ; char p field | ℂ^(conj) = ℝ; fixed by all ⇒ rational; p-th root of non-p-th power fixed | holds in char 0; perfectness used | Check added |
| 1.2(a) number fields | ℚ(√2) ⊔ ℚ(√3); z = π under Aut(ℂ/alg) | degree 4; orbit infinite, π ∉ alg | holds | — |
| 1.2(b) restriction | K = ℚ; pads onto p-adic embeddings for K = ℚ(i) | Aut(ℂ/ℚ) = AutC; #ℂ = #ℂ_p = 𝔠 > ℵ₀, K countable | holds; K algebraic over ℚ kept as filed (countability) | — |
| 1.2(c) index | ℚ; ℚ(i); ℚ(2^(1/3)) | 1; 2; 3 = [K : ℚ] | holds | Checks |
| 1.2(d) closed subgroups | H = AutC; H = Aut(ℂ/K) | ℂ^H = ℚ ⊆ K; ℂ^H = K | holds | Check |
| 1.2(e) normal closure | ℚ(2^(1/3)); ℚ(i) | hull of degree 6, some g(K) ≠ K; hull = K | holds | Check |
| 1.2(h) fields of definition | X = ℂ, F = ℚ, x = 2^(1/3), K = ℚ; K = ℚ(√−3); F = K = ℚ(i); x = 0 | #orb = 3 = [ℚ(x) : ℚ]; fld = ℚ(√−3, 2^(1/3)), 6 = 3·2; fld = ℚ(i, 2^(1/3)), 6 = 3·2; fld_K(0) = K, [K : ℚ] = 1·[K : ℚ] | holds | Check |
| 1.2(i) modest | X = ℂ, c = id | finite orb_alg ⇒ algebraic ⇒ defined over ℚ(x) | holds | — |
| 2.3(b) conjugates | x = √p, y = −√p (p odd); x ∈ ℚ_p | |x| = |y| = p^(−1/2); f = id | holds | Check |
| 2.3(c) transport | ℚ(i) at 5 (v, w with 𝔭_v ≠ 𝔭_w); at 3 (inert) | |v(2 + i)| = 1/5, |w(2 + i)| = 1: no f, hypothesis used; at 3, |v| = |w| and Frobenius of ℚ_9/ℚ_3 works | holds | Check (non-example) |
| 2.3(d) pads | K = ℚ | hypothesis automatic, g = e′⁻¹∘f∘e | holds | — |
| 2.3(e) padAlg | g = id; g ∈ inertia e | trivial; σ = e g e⁻¹ fixes ℚ_p, conjugates have equal norms | holds | route: σ need not be continuous, conjugates via (b) |
| 2.3(f) density | K = ℚ; K = alg | closure of ℚ = ℚ_p; closure of e(alg) = ℂ_p | holds | Check |
| 2.4(a) local different | ℚ; ℚ(i) at 2; ℚ(√2) at 2 | 0; d = 2/2 = 1, log 2 ≈ 0.693147; d = 3/2, 1.039721 (unnormalised 3·log 2 is the wrong variant) | holds | Checks; one Check corrected in drafting (the wrong variant is 3·log 2, not 3/4) |
| 2.4(a) contact | ℚ(i) at 2, 3, 5; ℚ(√2) at 2; v = w | log 2 (|2b| ≤ 1/2, equality at i); 0; 0 (|2v(i)| = 1); (3/2)·log 2 (|2√2| = 2^(−3/2)); −log 0 = 0 | holds; sum of contacts = localDiff in each case, as the Remark says | Checks |
| 2.4(b) ur, inertia | p = 2: ζ₃, i; m = 0 | ζ₃ ∈ ur e (ℚ₂(ζ₃) unramified); i ∉ ur e (ℚ₂(i) ramified); x⁰ = 1 for all x | holds; m = 0 must be excluded (filed) | Check |
| 3.5(b) psum | constant 1 vs archimedean indicator g | psum 1 = 0 < 1 = psum g although g ≤ 1 | finite support needed for monotonicity (as filed) | Check (non-example) |
| 3.5(c) height | ℚ, 3/2; ℚ(i), 1 + i | log 3 = Mathlib log max(3, 2); (log 2)/2 ≈ 0.346574 both ways; unweighted place count gives (log 2)/4 | holds | Conventions witness |
| 3.5(d) integrality | x = 1/2; n = 0 | |1/2|_2 = 2 > 1; ‖0‖ = 0 ≠ 1 and p ∣ 0 | holds | Check |
| 3.5(e) weights | ℚ(i), f = log|2| | 2·log 2 − 2·log 2 = 0 on both sides; embeddings 2 + 2; n_𝔭 = 2 at 3, 1 at the primes over 5 | holds | Check |
| 3.6(a) norm | x = 0; ℚ(i), x = 1 + i | 0 = 0; (1 + i)(1 − i) = 2 = N(1 + i) | holds | — |
| 3.6(b) product formula | ℚ, x = 3/2; ℚ(i), x = 1 + i; x = 0 | log 1.5 + log 2 − log 3 = −2·10⁻¹⁶ ≈ 0; log 2 − log 2 = 0; all terms 0 | holds | Checks |
| 3.6(c) grouping | ℚ(i), x = 2, 𝔭 = (1 + i) | 2·(−log 2) = log(1/4) = log N(𝔭)^(−2); one embedding per prime would give log(1/2) | holds | Check (non-example) |
| 3.7(a) divisors | (1/3)·log 2 at the place over 2 of ℚ; max, min of two divisors | not realised (‖x‖_2 ∈ 2^ℤ); pointwise one of the two values | holds | Check |
| 3.7(b) prin | prin(0·2) vs prin 0 + prin 2; prin(0⁰) | 0 ≠ prin 2: the hypothesis x, y ≠ 0 is needed (filed); prin 1 = 0 = 0·prin 0 | holds | — |
| 3.7(c) covering | s empty; 1 + 1 under a = 0 | 0 covered; |2| = 2 > 1 at ∞, arch(log 2) covers with equality | holds | Check |
| 3.7(d) bills | x = 2, 1/2 | bill 2 = (log 2, 0); bill(1/2) = (0, log 2 at 2); prin 2 + bill(1/2) = bill 2 | holds | Check |
| 3.7(e) height laws | ht(0), ht(−1), ht(4) vs 2·ht 2 + log 2, empty sum | 0, 0, 1.386294 ≤ 2.079442, 0 ≤ 0 + log 0 = 0 | holds | — |
| 3.7(f) Arakelov | prin 2 over ℚ; arch 1 over ℚ and over ℚ(i) | (2ℤ, −log 2), deg^ = 0 = −deg; deg^ = −1; deg^ = −2 = −[ℚ(i) : ℚ]·1 | holds; sign and factor [K : ℚ] pinned | Check (non-example of the variant without mult(v)) |
| 3.8(a) adelicCost | ℚ; ℚ(i); monotone margin | 100; 287.367885; min over L ≥ 0 of 100(1 + L)² − L − log 2 = 99.306853 > 0 | holds | Check |
| 3.8(c) diffLog laws | ℚ(i); s = {3, 5} | diffLog(2) = log 2, others 0, R = log 2; with s = {3, 5} the hypothesis fails (2 ramifies) | holds | — |
| 3.8(d) small element | ℚ, a = arch(100) | x = 1 covered; ATP 2.3 threshold ≤ R_K/(2·log 2): for ℚ(i) 0.120782 ≤ 0.346574 (natural-log form) | holds | — |
| 3.8(e), (h) numerator, denominator | x = 3/2; x = 0 | a = 3, b = 2, r = log 3 + 100; a = 0, b = 1 | holds | Check |
| 3.8(f) sharp approximation | ℚ, a = arch(log 2), b(∞) = 1/2; branch x₁ = 0 with b = 0 | x = 1, |1 − 1/2| ≤ 2; ATP 2.3 gives y = ±1 with |y| ≤ exp(log 2)/2 = 1, |y − 0| ≤ 2 | holds | — |
| 3.8(b)/(g) statement 3 | ℚ(i) at 2 (ramified) and 5 | |v(1 + i)| = 0.707107 ∈ (1/2, 1); |v(2 + i)| ∈ {1/5, 1} | Unram needed (filed) | Check |
| statement 6 | ℚ(i) at 5, σ = conjugation (not Frobenius) | |v(2 − i)| = 1 ≠ 1/5 = |v(2 + i)| | only Frobenius elements satisfy it | Check |
| statement 7 | ℚ(i) at 2; ℚ(ζ₈) at 2 | 0.693147 ≤ 1.039721 ≤ 1.386294; 1.386294 ≤ 2.079442 | holds | Check |
| statement 8 | ℚ(ζ₈), s = {2}; ℚ(√5), s = {5} | 1.386294 ≤ 2.079442; 0.804719 ≤ 2.302585 | holds | Check |
| statement 9 | ℚ(i), p = 5, ρ(i) = 3; p = 3 | i − 3 ∈ (2 + i); no ring map ℤ[i] → ℤ/3 (−1 not a square mod 3) | split prime needed | Check |
| 3.8(i) | n = 12, s = {2, 3}; n = 1, s = {2} | log 12 = log 12; 0 ≤ 0, the variant without v_p(n) gives log 2 > 0 | holds | Check (non-example) |
| 3.9(a)–(b) centre | ℚ(i) at 3 | same centre (3), equal absolute values, different residue maps | holds | Check |
| 3.9(c) congruence | n = p, w = v at 5 and at 3 in ℚ(i) | residue field 𝔽_5: holds; 𝔽_9: i³ = −i ≢ i | holds; characterises degree one | Check |
| 4.10 worlds | world over 2, x = y = 1; archimedean, 1 + 1; over 3, n = 12 | 1/2 ≤ 1; 2 = loss(2)·1; 1/12 ≤ 1/3 ≤ 12 | holds | Checks |
| 4.11(a) action | ℚ(i), pad at 5, g = conj; archimedean id vs conj | |2 + i|_(w·g) = 1 ≠ 1/5; distinct places, equal absolute values | holds; right action |x|_(w·gh) = |ghx|_w = |x|_((w·g)·h) | Check |
| 4.11(b) operations | φ(a, b) = ab + 1 | φ(0, 0) = 1 ≠ 0: result nonzero over every prime, not field-finite | φ(0, 0) = 0 needed (filed) | — |
| 4.11(c) averages | ℚ ⊆ ℚ(i), A = ℂ | 2 = [L : K] extensions | holds | Check |
| 4.12 adelic sum | winf 1; w ↦ log|2|_w; constant 1 | 1; log 2 − log 2 = 0; not field-finite, asum(1) not fixed by (a) | holds; laws carry WFinite | Checks |

Context and generality: the class quantifies over number fields in the lowest universe, as the collection does and as its consumers apply it (Conventions); every other statement is for number fields of any universe, and 1.1 for subfields of ℂ of any cardinality. Statements 2–8 keep "K Galois", as filed (the routes of 7 and 8 use that every ramification index divides [K : ℚ]); 2.3(c) keeps "number field" (primitive element). Duplication by object: Mathlib's height is used as the definition of ht (3.5(c)); psum, real divisors, the class, worlds' sums and the pad notions are in no library (searches below); real divisors are a different carrier from Arakelov divisors, compared by the bijection 3.7(f).

## Notions moved down from later roadmaps

None. (RestrictionToSynchronizedIntervalsPartII is in no position of the merge order; statement 8 is proved here from statement 7 and needs nothing from it.)

## Proposed Part IIs

None beyond LocalDifferentsThroughEmbeddingsPartII, already a board target (the laws of local differents, the sum of contacts = d_𝔭·log p, the sharp extension bound and the sum formula for the discriminant), which Part I names only in prose.

## Gaps (planned supplier additions)

One, the filed (A1): `gap:globalfields-embeddings-over-a-place`, supplier GlobalFields, section "Layer 0: places and absolute values on a field (new §0.5, after §0.4)". It is stated in full, with route and Checks, under "From TauCetiRoadmap.GlobalFields" in Exact supplier contracts and in `plan.json` `gaps[].detail`. Special cases at the pins, checked: Mathlib `NumberField.InfinitePlace.card_filter_mk_eq` (infinite places, Ω = ℂ), Tau Ceti `RingHom.norm_pow_localDegree`, `RingHom.padicPrime`, `RingHom.adicCompletionExtension`, `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`; no count of embeddings above a finite place exists in Mathlib or Tau Ceti at the pins (grep of `padicPrime` with card/ncard/localDegree finds only `norm_adicCompletionExtension_pow_localDegree`).

## Sources

- OAI26TSF and OAI26lib were already certified in `sources.toml`; both read from the worker's cache (the collection files named in the locators, the manuscript at Definitions 2.3, 2.7, 2.17 and display (2.2)). Printed pages checked on the running heads: Definition 2.3 p. 18 (OAI26TSF line 853), Definition 2.7 p. 20 (line 971), display (2.2) and the next paragraph p. 21 (lines 1021–1043), Definition 2.17 p. 37 (line 1800).
- `sources.toml`: `cited_for` now lists the design's sections; OAI26lib's locator adds Twist/Hull, Pad/Dense and ShaAV/Twist/{Action, Basic, Field}, which the filing restates; OAI26TSF's locator adds Definition 2.17 (p. 37). `sources check`: 0 problems.
- Classical facts are cited through the pinned Mathlib and Tau Ceti declarations and the supplier sections, each carrying its literature; nothing classical is cited to OAI26 alone. Statements new with the collection (and so cited to OAI26lib only): the pad notions (padQ, padAlg, ur e, inertia e as a subgroup of AutC, the contact), psum and the embedding normalisation, real divisors with covering and bills, adelicCost and the class of place data, field-finite functions and the adelic sum, and the action calculus of 1.2(f)–(i).
- No text was missing; no `needs-references.toml` was written.

## Ownership and overlaps with open pull requests

`roadmaps overlaps LocalDifferentsThroughEmbeddings`: "No roadmap LocalDifferentsThroughEmbeddings on main or in an open roadmap pull request". `roadmaps grep` (main and 547 open heads, index 2026-12-27): `padQ|padAlg|padMap`, `adelicCost`, `class of place data|PlaceAPI`, `local different` through pads: no match; `adelic sum|asum`, `field-finite|WFinite`, `psum`, "count of embeddings": only unrelated homonyms (Dirichlet sums, `esymm/psum` of symmetric functions, row-finite cocycles). Suppliers read at their open heads: PressureLawsAndTaggedPackets (#7656, Conventions), PressureLawsAndTaggedPacketsPartIII (#8415, §3.6), RestrictionSpacesOfStationsPartIII (#9112, §0.14), EllipticCurveEnvironments (#9292, §4.11), GlobalAndLocalRegisters (#9167, read to place items (v)–(vii)). None of them names this roadmap on a Needs line (EllipticCurveEnvironments and RestrictionSpacesOfStationsPartIII mention it in prose as a consumer), so no cycle.

## Dependency check

```
candidate: LocalDifferentsThroughEmbeddings is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
depcheck: 165 roadmaps, 950 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 289637056fdb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Control: a scratch copy of the README with bogus ids BelyiMaps §10.99, IdelicReciprocityCountsAndCyclotomicClassGroups §1.99, PressureLawsAndTaggedPacketsPartIII §3.99 and RestrictionSpacesOfStationsPartIII §0.99 on one Needs line gave exactly those four UNRESOLVED lines, so the check reads those suppliers.

Other checks: `roadmaps resolve` lists no cross-roadmap citation and no Lean name found nowhere (it skips Mathlib and Tau Ceti names on this host); every backticked library name of the README was then checked against the pinned sources by a scratch script (declaration and namespace), which corrected `NumberField.logHeight₁_eq_log_max` to `Rat.logHeight₁_eq_log_max`; the worker's scans (process residue, LaTeX, TeX residue, pull-request numbers, private paths, layer and target ids, long fences, never-cite names) report nothing; `validate_plan` reports nothing.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Statement: scope, statuses, "Owned elsewhere" | Summary, Conventions, Scope and ownership | reworded; the owners are cited at their current ids: PressureLawsAndTaggedPackets (Conventions); PressureLawsAndTaggedPacketsPartIII (Conventions, §3.6 for the filed §6); EllipticCurveEnvironments §4.11(a) for the filed §11(a); DeligneWeightsAndPurity §0.5 with items (v)–(vii) cited: Tau Ceti and Mathlib declarations (the items are DeligneWeightsAndPurity §0.20 only inside GlobalAndLocalRegisters' pull request, a revision of DeligneWeightsAndPurity, which cannot be a dependency) |
| Notation and conventions | Conventions | reworded (Amb, AutC, alg, fixes, Pad, log⁺ kept; FinEmb K p kept; file abbreviations SF, RC, SAV kept; the filed "G", "P", "PL", "M2" abbreviations replaced by full paths and the key OAI26TSF) |
| §1 | 1.1 | reworded; filed Needs "GlobalAndLocalRegisters Part I §1 items (vi)–(vii)" cited: Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` (see the first row); BelyiMaps §10.5 kept |
| §2 | 1.2 | reworded; (a)–(i) as filed; Needs BelyiMaps §10.5, DeligneWeightsAndPurity §0.5 kept, items (v)–(vi) cited: Tau Ceti and Mathlib declarations |
| §3 | 2.3 | reworded; "GlobalFields §0.2 for comparison" kept as a Compare line, not a need |
| §4 | 2.4 | reworded; (a), (b) and the Remark as filed; status as filed (definitions, T1 comparisons) |
| §5 | 3.5 | reworded; (c): the height is Mathlib's `NumberField.absLogHeight₁` and equals psum(log⁺), both as filed |
| §6 | 3.6 | reworded; the "Relation" paragraph is clause 3.6(c) (with 3.5(e)); (A1) moved: GlobalFields §0.5, a new section at the end of its Layer 0 |
| §7 | 3.7 | reworded; the Remark is clause 3.7(f), argued here; "ArakelovGeometryAndAbelianHeights §1.7 for comparison" is a need of 3.7(f) |
| §8 | 3.8 | reworded; (a)–(e) as filed, (d) unconditional and (e) given the class as filed; the Remark kept; filed Needs RestrictionSpacesOfStationsPartIII §2(c) cited: RestrictionSpacesOfStationsPartIII §0.14 (the text's id at its head); filed Needs RestrictionToSynchronizedIntervalsPartII §8 NOT CARRIED: that roadmap is on no branch the checks read and in no position of the merge order, and statement 8 is proved here from statement 7 |
| §9 | 3.9 | reworded; ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e) cited as IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 |
| §10 | 4.10 | reworded |
| §11 | 4.11 | reworded |
| §12 | 4.12 | reworded |
| §13 | Relation to the manuscript | reworded; the filed main.tex line numbers (l.815, l.929, l.939–970, l.993–998) replaced by printed numbers and pages (Definition 2.3 p. 18, Definition 2.7 p. 20, pp. 20–21, display (2.2) p. 21) |
| Why it matters | Summary | reworded: the three end goals named in the first two sentences |
| Known sources, licence | sources.toml, References | same keys (OAI26TSF, OAI26lib) |

## Beyond the filed text

- Clauses 3.5(e) (psum in Mathlib's place normalisation), 3.6(c) (grouping embeddings by places), 3.8(f) (approximation at log[K : ℚ] + R_K + log 2, from ArithmeticTensorPrices §§2.3 and 2.5 and (A1)), 3.8(g) (the class holds, with a route for each of the nine statements), 3.8(h) (numerator and denominator with no class), 3.8(i) (Σ_(p∈s) v_p(n)·log p ≤ log n), and 3.7(f) made a clause from the filed Remark.
- Routes through pinned declarations in place of the filed roadmap items: the Tau Ceti theorems on algebraically closed fields (1.1, 1.2(b)), Tau Ceti's closed-subgroup and index theorems (1.2(c)–(d)), the Galois action on `PadicComplex` (2.3(b)), the maximal unramified extension (2.4(b)), the p-adic embedding file (3.5, 3.6, 3.9), Mathlib's heights (3.5(c), 3.7(e)), the different bound `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` (statement 7).
- Checks beyond the filed ones (filed Checks all kept): 1.1 (orbits, perfectness), 1.2 (ℚ(2^(1/3)), degenerate subgroups), 2.3 (equal absolute values needed, density), 2.4 (ℚ(√2), unramified contacts, prime-to-p orders), 3.5 (support, weights, integrality), 3.6 (grouping, zero), 3.7 (Arakelov sign and factor, realisation, sums), 3.8 (ℚ(i) costs, statements 3, 6, 7, 8, 9, (i)), 3.9 (inert prime), 4.10–4.12 (worlds, action, averages, field-finiteness).
- The Conventions table of homonyms and the normalisation and sign witnesses.

## Doubts about the filed text

- **§4(a) and its locator.** The filed text defines localDiffAt(v) as d(K_v/ℚ_p)·log p through Tau Ceti's normalised different. The located declaration (OAI26lib SF/Pad/Defs.lean, localDiffAt) defines it as the sum over all w : K → ℂ_p of contact(v, w). The two agree by the classical formula the filed §4 Remark states (checked here on ℚ(i) at 2, 3, 5 and ℚ(√2) at 2), which LocalDifferentsThroughEmbeddingsPartII is to state; but they are different definitions. The design carries the filed definition and records the collection's in the Locators line and the Remark. The status "definitions" stands.
- **§8 Remark, "RestrictionToSynchronizedIntervalsPartII §8 states fields 2 and 8".** Not verifiable: that roadmap has no accepted design and no pull request. Not carried (row §8 above).
- **§2(b)**: "every ring map K → ℂ_p is e|_K for some pad e" needs K countable; the filed hypothesis "K algebraic over ℚ" gives it. No change.
- No filed statement was found false.
