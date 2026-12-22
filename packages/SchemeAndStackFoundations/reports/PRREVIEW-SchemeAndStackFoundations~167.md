# Review of SchemeAndStackFoundations (pull request #7690 at adf8bb9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 113 changed lines since `18fd259`. The change adds two supplier sections, §0.32 (flat monomorphisms induce isomorphisms of local rings) and §4.26 (ideal sheaves monomial along a strict normal crossings support), and no list line. I recomputed every statement and Check of both on `𝔸¹`, `𝔸²`, `k[x, y]_{(x, y)}`, fields, a non-reduced local ring and a non-Noetherian almost Dedekind domain, opened every cited Mathlib and Tau Ceti declaration at the pins, and ran the dependency check, the section check and the elaboration: every statement holds as written. The folder's text is the one the previous review read and it raised no finding. Accepted, with three small corrections and one format note, none blocking; one question is left to the human reviewers, whether the maintainers' decision on the openai/math collection covers two statements added to this roadmap.

## C01 — Other open pull requests append a different §0.32 and a different §4.26 at the same places

This pull request adds "### 0.32 Flat monomorphisms induce isomorphisms of local rings" and "### 4.26 Ideal sheaves monomial along a strict normal crossings support". At their heads, other open pull requests give the same ids to other subjects:
- §0.32: #7685 ("Fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms"), #7710 ("Monomial bases over R-th powers of the variables") and #4629;
- §4.26: #7915 ("The embedding of a blow-up by generators of its centre").

The heads of #4629, #7685, #7710 and #7915 also conflict with this one in this README. The second to merge renumbers its addition and its citations. If this pull request merges second, its sections take the next free ids of Layers 0 and 4, and ResolutionInPositiveCharacteristic's citations of §0.32 (README lines 25, 694, 716, 807, 831, 929) and of §4.26 (thirteen lines between 24 and 930, the first being 24, 52 and 71) move with them.

## C02 — The minimal-prime and radical clauses of 4.26(a) need every exponent to be at least one, and (a) does not say so

The clauses are at lines 9142–9146. The definition just above takes `eᵢ ≥ 1`, and the route of (c) applies (a) only to such ideals, but (a) read alone leaves the `eᵢ` free while (iii) and (d) explicitly allow `eᵢ ≥ 0`. In `k[x, y]_{(x, y)}` with `e = (1, 0)` the ideal is `(x)`: its only minimal prime is `(x)`, not `(x)` and `(y)`, and its radical is `(x)`, not `(xy)`. The divisor clause of (a) holds for `eᵢ ≥ 0`.

Writing "with every `eᵢ ≥ 1`" after "for `n ≥ 1`" would close it.

## C03 — Untouched text: §4.17 does not name the Tau Ceti declarations that now realise its carriers

§4.17 (README, line 8509 on) records its carriers under this roadmap's own names. The pinned Tau Ceti has the same structure and definitions in `TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`: `AlgebraicGeometry.Scheme.SNCData`, its `stratum` (`⨆ j ∈ J`), its `divisor` (`∏ i`), `SNCData.IsTransverse` and `AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings`. The new §4.26 calls the object "a transverse datum of §4.17 (Tau Ceti's `AlgebraicGeometry.Scheme.SNCData` …)", so a reader now meets two names for it. A separate pull request could add an `*In Tau Ceti:*` line to §4.17. This text is not part of the change.

## N01 — The *Needs:* line of §0.32 names only the last lemma of its route

The route also uses that the spectrum of a localization is a monomorphism, the map `Spec 𝒪_{X,x} → X` (Mathlib's `AlgebraicGeometry.Scheme.fromSpecStalk`) and that a flat local homomorphism is faithfully flat (Mathlib's `Module.FaithfullyFlat.of_flat_of_isLocalHom`). Naming them on the line at 2671 would spare an implementer the search.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.32 statement | open immersion `𝔸¹∖{1} ⊂ 𝔸¹`; `Spec Frac A → Spec A`; `X = ∅` | `k[x]_(x) → k[x]_(x)` iso; `A_(0) = K → K` iso; vacuous | holds | none |
| §0.32 route | `g : Spec 𝒪_{X,x} → Spec 𝒪_{Z,z}` | mono (first factor of a mono), flat, surjective (flat local ⇒ faithfully flat), quasi-compact (affine source and target); Mathlib lemma asks `Flat`, `QuasiCompact`, `Surjective`, `Mono` | complete | N01 |
| §0.32 Check 1 | `x ↦ x²`, char 2 and char ≠ 2 | `k[x]` free on `1, x` over `k[x²]`; `k[x] ⊗_{k[x²]} k[x]` has rank 2 over `k[x]`, diagonal not iso; `x·g(x²) = f(x²)` forces `g = 0` | true | none |
| §0.32 Checks 2–3 | `Spec S⁻¹A → Spec A`; `Spec k → 𝔸¹` at 0 | `A_p ≅ (S⁻¹A)_q`; kernel `(x) ≠ 0`, `k` is `x`-torsion so not flat | true | none |
| §4.26 monomial, Check 1 | field; `k[x]/(x²)`; a domain | field: only `R` (`m/m² = 0`, `n = 0`); in a domain each `xᵢ ≠ 0`, so `0` is not monomial | consistent | none |
| §4.26(a) | `k[x,y]_(x,y)`, `e = (1,1), (2,1), (1,0)`; `n = 0` | `(xy)`: minimal primes `(x), (y)`, radical `(xy)`; `𝔟𝔠 = (x²y)` ⇒ `𝔟 = (xᵃyᵇ)`, `a ≤ 2, b ≤ 1`; `e = (1,0)`: only `(x)`; `n = 0`: `𝔟 = R` | holds for `eᵢ ≥ 1` | C02 |
| §4.26(b), `D = ∅` | regular `Y`, any `M`; `Y = ∅` | `r = 0`, empty product `1` generates `I(∅)(V) = Γ(V)`; `J(V) = Γ(V)` on a cover ⇔ `J` unit | both directions | none |
| §4.26(b), support | `V(xy)`; `{0}` in `𝔸²`; `D = Y = Spec k`; three lines | `V(xy)`: both hold; origin: codimension 2, `(x,y)` not principal, both fail; `D = Y`: `I(C) = 0 ≠ (t)`, and a stratum of codimension 0 ≠ 1, both fail; three lines: both fail | sides agree | none |
| §4.26(c) | `I = (x²y)`, `M = {(x), (xy)}`; `I` unit; almost Dedekind non-Noetherian `A`, `I = m` not finitely generated | `(x)(xy) = (x²y)`: holds with `t = (x, y)`; unit `I`: `D = ∅`, `J` units; `A`: stalks monomial but `m` not principal near `m`, excluded since regular includes locally Noetherian | holds | none |
| §4.26(c), Check 4 | `I = (x)`, `M = {(x, y)}` | `(x,y)·𝔠 = (x)` would make `(x,y)` invertible, hence principal; conclusion fails at the origin | hypothesis needed | none |
| §4.26(d), Check 5 | `𝔸¹`, `D = {0,1}`, `M = {(x²(x−1))}`; infinite `M` | components `(x), (x−1)`: exponents `(2,1)`; single component `(x(x−1))` transverse, powers `(xⁿ(x−1)ⁿ)` miss `(x²(x−1))`; converse: one `V` with `Eᵢ(V) = (tᵢ)` serves every `J` | both directions | none |
| §4.26 Check 2 | `(y² − x³)`, `(xy(x+y))` | irreducible generator in `m²`, so no unit multiple of a parameter; three non-associate primes against `dim m/m² = 2` | true | none |
| §4.26 Check 3 | `(a, 0)`, `a ≠ 0`; origin; node | on `D(x)`: `t = y`, `J(V) = (y)`; `(x, y)` not principal at 0; node irreducible for `char ≠ 2`, singular at 0, (ii) fails | true | none |
| §4.17, as §4.26 cites it | README carriers against Tau Ceti `SNCData` | same fields `ι`, `Fintype`, `comp`; `stratum = ⨆`, `divisor = ∏`; transversality: regular stratum, dimension drop `#J` | same object | C03 |
| Placement and ids | Layers 0 and 4 at the merge base | last units §0.31 and §4.25; no heading or label `0.32` or `4.26` at the merge base | by the rule | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | SchemeAndStackFoundations §4.17 | yes, line 8509 | yes: transverse data and strict normal crossings divisors | same carriers as Tau Ceti `NormalCrossings/Strict.lean` |
| §4.26 | Tau Ceti `AlgebraicGeometry.Scheme.SNCData`, `.IsTransverse`, `.IsTransverse.exists_stalkIdeal_eq_span` | `NormalCrossings/Strict.lean` | yes: local equations with independent cotangent classes, product generating the divisor's stalk | asks `IsRegularLocalRing` at the point; `Y` regular gives it |
| §4.26 | Tau Ceti `AlgebraicGeometry.Scheme.IsSNCSupport`, `IdealSheafData.stalkIdeal`, `IdealSheafData.le_iff_forall_stalkIdeal_le` | `NormalCrossings/Support.lean`, `IdealSheaf/Stalk.lean` | yes | none |
| §4.26 | Tau Ceti `TauCeti.IsRegularLocalRing.span_singleton_isPrime_of_notMem_sq`, `.quotient_span_singleton`, `.uniqueFactorizationMonoid` | `RingTheory/RegularLocalRing/Basic.lean`, `UniqueFactorization.lean` | yes | none |
| §4.26 | Mathlib `IsRegularLocalRing`, `Ideal.toCotangent`, `AlgebraicGeometry.Scheme.IdealSheafData` | `RegularLocalRing/Defs.lean`, `Ideal/Cotangent.lean`, `IdealSheaf/Basic.lean` | yes | none |
| §0.32 | Mathlib `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`, `AlgebraicGeometry.Flat`, `Scheme.Hom.stalkMap` | `Morphisms/FlatMono.lean`, `Morphisms/Flat.lean`, `Scheme.lean` | yes: flat, quasi-compact, surjective mono ⇒ iso | none |

- Earlier findings: the previous review, at `dfe5efa`, raised none; the folder's text is unchanged since that head, and its three small corrections and its format note stand as C01–C03 and N01 (C01 now also names #7710 and #7915).
- Overlap check: read FunctorOfPoints, StackPointsAndResidualGerbes, PurityForFlatCohomology; nothing shared. Searched the open heads and main for flat monomorphisms and for monomial ideals along a strict normal crossings support: FunctorOfPoints cites Stacks 025G only as a reference, TwistedBundlesAndHermitianPencils uses flat monomorphisms from spectra of fields, ResolutionInPositiveCharacteristicPartV cites §4.26; none states either section.
- Duplication: neither Mathlib nor Tau Ceti at the pins states the stalk isomorphism of §0.32 (`FlatMono.lean` has the global lemma only) or the condition `SNC(D, M)` (`NormalCrossings/` has data, divisors and supports, no marked ideals).
- Downstream use: `SNC(D, M)` in form (d), as ResolutionInPositiveCharacteristic 2.3 uses it, 4 clauses: `Y` regular Noetherian → §4.13 (Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular`); transverse datum → §4.17 (Tau Ceti `SNCData.IsTransverse`); divisor support `= D` → Tau Ceti `SNCData.support_divisor`; `J = ∏ Eᵢ^{eᵢ}` → products of Mathlib's `IdealSheafData`.
- Library declarations opened at the pins: 15 (those of the table, with `IdealSheafData.IsStrictNormalCrossings` and `TauCeti.AlgebraicGeometry.IsRegular`, which extends `IsLocallyNoetherian`).
- Automatic checks: `depcheck: 81 roadmaps, 314 edges, 0 problem(s)`; `sections: 0 finding(s) against 18fd259ddd45`; no supplier gap; `lake env lean` on the unchanged `Suggested.lean` exits 0 with 66 warnings, all `declaration uses 'sorry'`. Merge base against head: 113 insertions, 0 deletions, no layer, item or heading removed or retitled, no fingerprint changed; no file changed outside the five folders of the pull request.
- Seeded sample: none of the fifteen targets lies in the changed text; §4.17 is the one untouched section the change cites, checked against Tau Ceti above. The description's sentence on this folder ("new sections at the end of a layer … nothing else in those folders changes") agrees with the head.
- Filed text: none found.

Source independence: changed passages only; 7 passages compared with 3 sources (§0.32's statement and route with the docstring of Mathlib's `FlatMono.lean`; §4.26's definitions, clauses and route with the docstrings of Tau Ceti's `Strict.lean`, `Support.lean` and `RegularLocalRing/Basic.lean`), nothing shared beyond what the mathematics forces; the added sections carry no source locator, so there is no largest share; the arrangement was not compared, no layer being added, removed or reordered.

Research link: §4.26 is the boundary condition of log resolution (given ideals monomial along a strict normal crossings boundary) that ResolutionInPositiveCharacteristic states in its (R)_k and takes from openai/math; §0.32 is the local form of Stacks 025G (Lazard 1969) used in its sections 9.1–9.2. Rests on that roadmap's README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for §4.26's condition `SNC(D, M)` and clause (c), carried by openai/math. §0.32 is Lazard, Bull. SMF 97 (1969), IV Prop. 2.4, read on Numdam. The field is mathematics; no cited author or owner is the pull request's author; both sections rest directly on pinned declarations.

## Filed text

Filed text: none found.

## Not verifiable

- de Jong 1996, 2.3–2.4, the definition §4.17 cites and §4.26(b) compares with: settled as uncertified, the text was not read.
- openai/math (`RES/Statement.lean`, `RES/NormalCrossings.lean`) and Lazard 1969: not opened again in this round, the text under review being unchanged since the previous review read them; the wording of §4.26 was not compared with openai/math word by word.

Automatic checks set aside as false positives: the check that every backticked name the README presents as this roadmap's own is declared in `Suggested.lean` flagged `AlgebraicGeometry.Scheme.SNCData.IsTransverse.exists_stalkIdeal_eq_span`; §4.26 names it as Tau Ceti's, and it is a Tau Ceti declaration at the pin, in `TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`, not a claim about this roadmap's Lean file.

## Source issues

- none

## For the human reviewers

- §4.26's condition `SNC(D, M)` and clause (c) have openai/math as their only source; the Scope line applies decision 1 to these two statements, added to SchemeAndStackFoundations, whose own headlines that collection does not carry.
