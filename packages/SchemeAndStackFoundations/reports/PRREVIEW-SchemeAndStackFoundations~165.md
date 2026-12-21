# Review of SchemeAndStackFoundations (pull request #7690 at dfe5efa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 113 changed lines since `18fd259`. The change adds two supplier sections, §0.32 (flat monomorphisms induce isomorphisms of local rings) and §4.26 (monomial ideals along a strict normal crossings support). I recomputed every statement and Check of both on `𝔸¹`, `𝔸²`, `k[x, y]_{(x, y)}`, fields and non-reduced local rings, checked the cited Mathlib and Tau Ceti declarations at the pins, Lazard 1969 and the openai/math declarations the consumer cites, and ran the dependency, section and elaboration checks: every statement holds as written. Accepted, with three small corrections and one format note, none blocking; one question goes to the human reviewers, whether the maintainers' decision on the openai/math collection covers two statements added to this roadmap.

## C01 — Two other open pull requests also append a §0.32 to Layer 0, on other subjects

This pull request adds "### 0.32 Flat monomorphisms induce isomorphisms of local rings". Two other open pull requests add a different §0.32 at the same place:
- #7685 adds "Fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms";
- #4629 adds "G-rings under strict henselization".

Both heads also conflict with this one in this README. The second to merge renumbers its addition and its citations. If this pull request merges second, its §0.32 takes the next free id of Layer 0. ResolutionInPositiveCharacteristic's citations of it move with it: its README lines 25, 694, 716, 807, 831 and 929. §4.26 collides with no open pull request.

## C02 — The minimal-prime and radical clauses of 4.26(a) need every exponent to be at least one, and (a) does not say so

The clauses are at lines 9142–9146. The definition just above takes exponents `eᵢ ≥ 1`, and the routes of (c) and of ResolutionInPositiveCharacteristic 1.1 apply (a) only to such ideals. Read on its own, though, (a) leaves the `eᵢ` free, while (iii) and (d) explicitly allow `eᵢ ≥ 0`. With `e = (1, 0)`, the ideal is `(x₁)`. Its only minimal prime is `(x₁)`, not both `(x₁)` and `(x₂)`, and its radical is `(x₁)`, not `(x₁x₂)`. The last clause of (a), on divisors, holds for `eᵢ ≥ 0`.

Writing "with every `eᵢ ≥ 1`" after "for `n ≥ 1`" would close the gap.

## C03 — Untouched text: §4.17 does not name the Tau Ceti declarations that now realise its carriers

§4.17 records its carriers as `Formal.SNCData`, `.stratum`, `.divisor`, `.IsTransverse` and `Formal.IsStrictNormalCrossings` (line 8539), declared in this roadmap's `Suggested.lean`. The pinned Tau Ceti has the same structure and definitions, field for field and formula for formula:
- `AlgebraicGeometry.Scheme.SNCData`, `AlgebraicGeometry.Scheme.SNCData.stratum`, `AlgebraicGeometry.Scheme.SNCData.divisor`, `AlgebraicGeometry.Scheme.SNCData.IsTransverse` and `AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings`, in `TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`;
- `AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings.exists_stalkIdeal_eq_span_prod`, for the API item `.local_equation`.

The new §4.26 calls the same object "a transverse datum of §4.17 (Tau Ceti's `AlgebraicGeometry.Scheme.SNCData`)", so a reader now meets two names for it. A separate pull request could add an `*In Tau Ceti:*` line to §4.17 naming these declarations. This text is not part of the change, and nothing here blocks.

## N01 — The *Needs:* line of §0.32 names only the final lemma of its route

The route also uses three Mathlib facts that the *Needs:* line (line 2671) does not name:
- `AlgebraicGeometry.Scheme.fromSpecStalk`;
- that the spectrum of a localization is a monomorphism;
- `Module.FaithfullyFlat.of_flat_of_isLocalHom`, which says that a flat local homomorphism is faithfully flat.

Naming them would spare an implementer the search.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.32 statement | open immersion `𝔸¹∖{1} ⊂ 𝔸¹`; `Spec K → Spec A`, `K = Frac A`; `X = ∅` | `k[x]_(x) → k[x]_(x)` iso; `A_(0) = K → K` iso; vacuous | holds | none |
| §0.32 route | `Spec 𝒪_{X,x} → Spec 𝒪_{Z,z}` | mono (factor of a mono), flat, surjective (local flat ⇒ faithfully flat), qc (affine to affine); `Flat.isIso_of_surjective_of_mono` needs exactly these | complete | N01 |
| §0.32 Check 1, `x ↦ x²` | char 2 and char ≠ 2 | `k[x]` free on `{1, x}`; `k[x,y]/(x²−y²)` has `x−y ≠ 0`, so not mono; `x·g(x²) = f(x²)` forces `g = 0` | true | none |
| §0.32 Checks 2–3 | `Spec S⁻¹A → Spec A`; `Spec k → 𝔸¹` at 0 | `A_p ≅ (S⁻¹A)_q`; closed immersion mono, kernel `(x) ≠ 0`, `k` is `x`-torsion so not flat | true | none |
| §4.26 monomial (definition, Check 1) | `R` a field; `R = k[x]/(x²)`; domain `R` | field: only `R` (`m = 0`); `(x²) = 0` monomial in the non-domain; in a domain `xᵢ ≠ 0`, so `0` not monomial | consistent | none |
| §4.26(a) | `k[x,y]_(x,y)`, `e = (1,1)`, `(2,1)`, `(1,0)`; `n = 0` | `(xy)`: min. primes `(x),(y)`, radical `(xy)`; divisors of `(x²y)`: `(xᵃyᵇ)`, `a≤2, b≤1`; `e=(1,0)`: only `(x)` | holds for `eᵢ ≥ 1` | C02 |
| §4.26(b), `D = ∅` | regular `Y`, any `M`; `Y = ∅` | `r = 0`, product `1` generates `Γ(V)`; `J(V) = Γ(V)` everywhere ⇔ `J = 𝒪_Y` | holds both ways | none |
| §4.26(b), `IsSNCSupport` | `V(xy)`; origin `{0}`; `V(xy(x−y))` in `𝔸²` | datum `{(x),(y)}`: stratum dims `2 = 1+1 = 0+2`; origin: codim 2, `(x,y)` not principal, both fail; three lines: both fail | sides agree | none |
| §4.26(c) | `I = (x²y)`, `M = {(x),(xy)}` on `𝔸²`; Check 4 | `(x)·(xy) = (x²y)`, `(xy)·(x) = (x²y)`; SNC holds with `t = (x,y)`; `(x,y)·𝔠 = (x)` impossible, conclusion fails | holds; hypothesis needed | none |
| §4.26(d), Check 5 | `𝔸¹`, `D = {0,1}`, `M = {(x²(x−1))}`; `M = {(x(x−1))}` | two-component datum: exponents `(2,1)`; one-component `(x(x−1))` transverse, no witness for the first `M`, witness for the second | holds both ways | none |
| §4.26 Check 2 | `(y²−x³)`, `(xy(x+y))` | irreducible generator in `m²`, so not `unit·x₁` with `x₁ ∉ m²`; three non-associate primes `> 2 = dim m/m²` | true | none |
| §4.26 Check 3 | `SNC(V(xy),{(x²y)})` at `(a,0)`, `a ≠ 0`; node in char 2 | `t = y` on `D(x)`, `J(V) = (y)`; char 2: both partials vanish at 0 (`char ≠ 2` harmless) | true | none |
| §4.17, as §4.26 cites it | `Formal.SNCData` against Tau Ceti `SNCData` | same fields `ι`, `Fintype`, `comp`; stratum `⨆`, divisor `∏`; identical `IsTransverse` and `IsStrictNormalCrossings` | identical | C03 |
| Placement and ids | Layers 0 and 4 at the merge base | last units §0.31 and §4.25; neither `0.32` nor `4.26` occurs as an id at the merge base | correct | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | SchemeAndStackFoundations §4.17 | yes, line 8509 | yes: `SNCData`, `IsTransverse`, strict normal crossings | same carriers as Tau Ceti `NormalCrossings/Strict.lean` |
| §4.26 | Tau Ceti `SNCData.IsTransverse.exists_stalkIdeal_eq_span` | `Strict.lean` | yes: local equations, part of a regular system of parameters, product generating the divisor's stalk | needs `IsRegularLocalRing` at `x`; `Y` regular supplies it |
| §4.26 | Tau Ceti `IsSNCSupport`, `IdealSheafData.stalkIdeal`, `le_iff_forall_stalkIdeal_le` | `Support.lean`, `IdealSheaf/Stalk.lean` | yes | none |
| §4.26 | Tau Ceti `IsRegularLocalRing.span_singleton_isPrime_of_notMem_sq`, `.quotient_span_singleton`, `.uniqueFactorizationMonoid` | `RegularLocalRing/Basic.lean`, `UniqueFactorization.lean` | yes, for `x ∈ m ∖ m²` | none |
| §0.32 | Mathlib `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` | `Morphisms/FlatMono.lean` | yes: flat, qc, surjective, mono ⇒ iso | none |

- Overlap check: I read FunctorOfPoints, StackPointsAndResidualGerbes and PurityForFlatCohomology (main), ResolutionOfSingularitiesCharacteristicZero §§7.7 and 7.15, WeightedBlowUps §6.2 and LocalUniformization §3.4. I searched all 421 open heads for flat monomorphisms and for monomial ideals along regular parameters; TwistedBundlesAndHermitianPencils only uses flat monomorphisms from fields. Nothing is shared: ResolutionOfSingularitiesCharacteristicZero uses monomial principalization as a conclusion and owns no such condition.
- Downstream use: `SNC(D, M)` in form (d), as ResolutionInPositiveCharacteristic 2.3 and its `HasSNCMarks` use it, has 4 clauses. `Y` regular → §4.13 (Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular`); transverse datum → §4.17 (Tau Ceti `SNCData.IsTransverse`); divisor support `= D` → Tau Ceti `SNCData.support_divisor`; `J = ∏ Eᵢ^{eᵢ}` → products of ideal sheaves (Tau Ceti `IdealSheaf/Product.lean`).
- Library declarations opened at the pins: 14 (Mathlib `FlatMono.lean`, `Stalk.lean`, `Cotangent.lean`, `RegularLocalRing/Defs.lean`, `FaithfullyFlat/Algebra.lean`; Tau Ceti `NormalCrossings/Strict.lean`, `Support.lean`, `Strata.lean`, `IdealSheaf/Stalk.lean`, `RegularLocalRing/Basic.lean`, `UniqueFactorization.lean`, `Scheme/Regular/Scheme.lean`).
- Sources opened: Lazard 1969, Ch. IV, Cor. 1.3(ii) (p. 109) and Prop. 2.4 (pp. 111–112), on Numdam; openai/math at 25d68c0, `RES/Statement.lean` (`SimpleNormalCrossingsWithMonomials`) and `RES/NormalCrossings.lean` (`of_monomial_stalks`); Stacks 025G and 04VM.
- Automatic checks: dependency check 70 roadmaps, 266 edges, 0 problems; section check 0 findings against `18fd259`; supplier-gap check 0 gaps; one identifier check failed, set aside below. `lake env lean` on `Suggested.lean` (unchanged) exits 0 with 66 warnings, all `declaration uses 'sorry'`. The merge base against the head: 113 insertions, 0 deletions, no layer, item or heading removed or retitled, no fingerprint changes. My own gate run, made without the list of the pull request's folders, reported the ResolutionInPositiveCharacteristic folder as an outside change; that folder is the pull request's own roadmap.
- Seeded sample: only §4.17 falls in the changed or affected text. Its carriers were checked against Tau Ceti; its de Jong locators are uncertified (below). The other fourteen targets are outside the change.
- Filed text: none found.

Source independence: changed passages only. I compared 7 passages with 4 sources and found nothing shared beyond phrases the mathematics forces: §0.32's statement and route against Lazard 1969 IV 1.3 and 2.4 and the Mathlib `FlatMono.lean` docstring; §4.26's definitions and route against Tau Ceti's `Strict.lean`, `Support.lean` and `RegularLocalRing/Basic.lean` docstrings. The added sections carry no source locator, so there is no largest share. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: §4.26 is the boundary condition of log resolution, ideals locally monomial in part of a regular system of parameters along an SNC support, as in openai/math's `SimpleNormalCrossingsWithMonomials` and the principalization ResolutionOfSingularitiesCharacteristicZero §7.15 cites from Temkin 2008; §0.32 is Lazard 1969, IV 2.4, in scheme form; both feed ResolutionInPositiveCharacteristic's (R)_k. Rests on the READMEs and the sources I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for §4.26's condition `SNC(D, M)` and clause (c), carried by openai/math. §0.32 is Lazard, Bull. SMF 97 (1969), IV Prop. 2.4, read on Numdam. The field is mathematics; no cited author or owner is the pull request's author; both sections rest directly on pinned declarations.

## Filed text

Filed text: none found.

## Not verifiable

- de Jong 1996, 2.3–2.4, p. 55, the strict normal crossings definition that §4.17 cites and §4.26(b) compares with: settled as uncertified, so the text was not read.
- openai/math `RES/Statement.lean` and `RES/NormalCrossings.lean`: I read them only through a summary of the fetched pages, so the wording of §4.26 was not compared with them word by word.

Automatic checks set aside as false positives: the check that every backticked name a README presents as this roadmap's own is declared in `Suggested.lean` flagged `AlgebraicGeometry.Scheme.SNCData.IsTransverse.exists_stalkIdeal_eq_span`. §4.26 names it as Tau Ceti's, and it is a Tau Ceti declaration at the pin (`TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`), not a claim about this roadmap's Lean file.

## Source issues

- none

## For the human reviewers

- §4.26's condition `SNC(D, M)` and clause (c) have openai/math (`RES/Statement.lean`, `RES/NormalCrossings.lean` at 25d68c0) as their only source I could read. The Scope line applies decision 1 to these two statements, which are added to SchemeAndStackFoundations, whose own headlines that collection does not carry.
