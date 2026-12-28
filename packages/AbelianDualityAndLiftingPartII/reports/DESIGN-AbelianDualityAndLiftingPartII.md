# DESIGN-AbelianDualityAndLiftingPartII: report

## What the design covers

`packages/AbelianDualityAndLiftingPartII/design/README.md` and `design/plan.json` (34 targets, 39
Checks, 7 gaps, all for suppliers on main; `validate_plan`: OK).

- **Filed sections, numbering kept.** Filed §N is section N with its clause letters: Layer 1 holds 1.1
  (weak completeness over a subring, test rings, weak completion, dagger-finite rings, flatness,
  reductions, homomorphisms over two bases, free flat modules, the comparison with AdicSpacesPartIV
  §F1.5 and with Tau Ceti's weak completion) and 1.2 (additive cocycles, vector extensions with
  coordinates, universality, (BC), existence and (UV), the comparison with `E(A)`). Layer 2 holds 2.3
  (henselian surjections, small extensions, liftable and unobstructed embeddings, (Hilb)) and 2.4
  (full embeddings, the criterion, separation with (c1), (c2), the direction lemma (d1), (d2)).
  Layer 3 holds 3.5 ((a) separation on the fibres, (b) (H1), (c) the exported case, (d) weak
  completeness gives henselian surjections, (e) models and (Mod)). Ten board targets cite these by
  filed `§N(x)`, so the ids had to survive.
- **General forms, new sections.** 1.6 (an abelian scheme over any ring has a universal vector
  extension iff `H¹(A, O_A)` is free); 3.7 (polarised lifting along every henselian pair when the
  polarisation degree is invertible, through PELModuli §M5.2 and SchemeAndStackFoundations §1.31);
  3.8 ((H1) over every henselian pair with Noetherian quotient, no named class); 3.9 (models over
  every henselian `(R, pR)` with `R/pR` Noetherian and finite projective modules free). Each filed
  statement stays a target and is said to follow.
- **Additions 1–7** are stated in full under "Exact supplier contracts", each as a section at the end
  of a layer of its home, and recorded as plan gaps (table below). Needs lines name the layer with a
  title ("SchemeAndStackFoundations Layer 4 (its sections on embedded deformations and on smoothness
  of Hilbert schemes)"), which the section check accepts; the exact home ids are in routes,
  Dependencies prose and contracts.
- **Statuses as filed** (complete route = T1, the library's route = T2) close each section; the
  Provenance section names the formal-library files and declarations, without line numbers.
- **Summary** opens with the end goal the filed "Why it matters" names (finite Ш and the BSD formula
  over global function fields, stated in DivisorClassesOnSurfacesOverFiniteFields given named inputs)
  and the roadmaps between (CrystalsAndSyntomicWindows, AbelianDualityOnToriPartII,
  FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV). It runs to about 505 words.

Suggested.lean is not a deliverable of this lane; the README backticks no name of its own (every
backticked identifier is a Mathlib or Tau Ceti declaration, all checked at the pins).

## Base and family state

- AbelianDualityAndLifting (Part I) is a board target triaged as a design
  (`packages/AbelianDualityAndLifting/target.md`); its design job (board issue #45481) is claimed by
  another worker and has no text yet. This design cites it by the triage's ids 1.1, 1.2(b), 2.4 and the
  fields (existence), (pair), (swap), (polar), 1.1(a), (b), (f), with no `§` sign, as the family's
  other board-only citations do; the section check passes with that form. Part I is not in ORDER.txt;
  this roadmap must follow it, and both are placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII.
- DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 (PR #8589 at b7db0ce) and
  DivisorClassesOnSurfacesOverFiniteFields §10.1 (PR #8015 at a9f7fc6) were read at their heads; the
  filed "DIV-II §1", "§1(b), (c)" and "the top's §1(a)" map to them, as the triage said.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) weak completeness | `ℤ_p`; `ℤ` at `p = 2, 3`; `ℤ_(p)`; `p = 0`; `p = 1` | `ℤ† = ℤ_p` (all integer sequences have linear growth, `s = {1}`); `1 − 3 = −2` non-unit; at `p = 2`: `1 − 2 = −1` unit, `1 − 4 = −3` non-unit, `Σ 2^(2k+1) = −2/3 ∉ ℤ`; `ℤ_(p)`: `1 − pa` units but `Σ p^(k²)` irrational; `p = 0`: `⋂ 0ⁿA = 0`, sum `= x₀`, `W = A`; `p = 1`: `⋂ A = A`, only `A = 0` | holds; the unit condition alone does not characterise | Checks added for `p = 2`, `ℤ_(p)`, `p = 0, 1` |
| 1.1(a)(i) `1 − pa` unit | sum `b` of `(aⁿ)` | `(1 − pa)b ≡ 1 − pⁿaⁿ ≡ 1` mod `pⁿ` for all `n`, so `(1 − pa)b − 1 ∈ ⋂ pⁿA = 0` | holds | none |
| 1.1(a)(ii) `C = A` gives the completion | every compatible sequence | `aₙ₊₁ − aₙ ∈ pⁿA` written `pⁿxₙ`; all sequences have linear growth over `A` (`s = {1}`) | holds | none |
| 1.1 Comparison with Tau Ceti | `A` finitely generated over `C` by `x` | `Σ pʲPⱼ(x)`, `deg Pⱼ ≤ c(j+1)` ⇒ products of `≤ j+1` monomials of degree `≤ ⌈c⌉`; conversely `D(n+1)` bound | equal subrings of the `p`-adic completion; `TauCeti.Dagger.weakCompletion` takes any ring `O`, any `π`, finite type `S` (Basic.lean:222) | stated as a comparison; Tau Ceti cited as carrier |
| 1.1(b) reduction | `ℤ → 𝔽_p`, `ℤ_p → 𝔽_p` at `p` and `p²` | kernels `pℤ`, `pℤ_p`; at `p²`, `p ∈ ker ∖ p²ℤ_p` | holds; non-example at `p²` | Check added |
| 1.1(d) free flat modules | PID, field, `ℤ[√−5]` | `(2, 1 + √−5)` finite flat rank-one non-principal | PID yes, Dedekind no | non-example Check |
| Addition 5(c) | `ℤ_p`, `ℤ_p × ℤ_p` | `k = 𝔽_p` domain ⇒ domain; `𝔽_p × 𝔽_p` not a domain, `R` not either; free part: lifted basis, kernel `K = pK ⇒ 0` | holds; uses only `pR ⊆ Jac(R)`, `R` Noetherian for the free clause | none (filed) |
| 1.2(a) cocycles, sign | `X = Spec ℤ`, `t_R = 1` on fields, `0` else, `φ : ℤ → ℚ` | `c_t = 1`; `φ_*(x, 0) = (x, 1) = (x, t_ℚ)`; opposite sign gives `(x, −1)` | sign pinned | Conventions Check |
| 1.2(a) cocycle identity | `φ = ψ = id`; functoriality of `P_c` | `c(x, id) = 2c(x, id) ⇒ 0`; both composites give `ψφ(t) + ψ(c(x, φ)) + c(φ_*x, ψ)` | holds | Check |
| 1.2(a) `H¹` identification | `X` affine | every torsor trivial over affines (SSF §2.6), cocycle `φ_*σ(x) − σ(φ_*x)` | consistent with `H¹(affine, O) = 0` | route written |
| 1.2(c) universality | `A = Spec K`; elliptic `C/𝔽_p` with `h` restricting to `ψ = tᵖ − at` | trivial case: only zero cocycles and splittings, `n = 0`; `ψ(rv) − rψ(v) = (rᵖ − r)vᵖ ≠ 0` for `r ∉ 𝔽_p` | linearity clause needed for uniqueness | Check added |
| 1.2(d) (BC) | `R` a field; `ℙ¹_R`, `i = 1`; `i < 0`; `K = [R →t R]` over `k[t]` | flat base change; `H¹ = 0`, `n = 0`; coker of `H⁰(K) ⊗ κ(0) → H⁰(K ⊗ κ(0))` is `k = Tor₁(R/t, κ(0))`, `0` at `t ≠ 0` | holds; JacobianChallenge §C.2 states cohomology and base change at points, so the step to every `R′` is written: `coker = Tor₁(W, M)`, `W` flat ⇒ split | route made explicit |
| 1.2(e), (UV) | `A = Spec R`; elliptic over `ℤ_p` | `n = 0`; `ω_(A^∨)` line free over PID | holds | none |
| 1.2 Comparison | rank `n` VE with `u` not iso, e.g. `u = 0` | `Θ_T(λ ∘ 0) = 0` not bijective unless `n = 0` | iff holds | none |
| 1.6 UVE iff `H¹` free | `K = 0`; `K = k × k`, `A = E ⊔ E²`; `ℤ_p` | vacuous; `H¹ = k × k²` projective not free, ranks `1, 2`; free rank `g` | holds both directions | new section |
| 2.3(a) henselian surjection | `ℤ_p → 𝔽_p`; `ℤ_(5) → 𝔽_5` with `T² + 1`, `T ↦ 2`; `ℤ → 𝔽_5` | `2² + 1 = 5 ≡ 0`, `2T = 4` unit so étale, no `i ∈ ℚ`; `5 ∉ Jac(ℤ) = 0` | Jacobson condition alone insufficient | Check added |
| 2.3(b) small extension | `k[x]/x³ → k[x]/x²`; `k[x]/x³ → k` | `ε = x²`, `m·x² = 0`; `(x)` not killed by `x` | holds | Check |
| 2.3(c) (Hilb) | `X = Y ⊗ S`; `X = ∅` | `X′ = Y`; `X′ = ∅` | holds; PID and flat `Y` unused by the route | stated as a case of Addition 3(c) |
| 2.4(a) primitivity step | `∧V`, `dim V = 2` | component of `Δ(e₁∧e₂)` in `V⊗V` is `e₁⊗e₂ − e₂⊗e₁ ≠ 0` in every characteristic | degree-2 primitives vanish | Check |
| 2.4(b) smooth locus via (J) | `I ⊆ Jac(R)` | closed set missing `V(I)` has closed image without closed points | holds | none |
| 2.4(c) separation sign | `E`, `L = O(m·0)` | `φ_L = [m]`, `K(L) = E[m]`; `δ_x(z) − δ_0(z) = P(x, φ_L z)` from §A2.3's Mumford bundle | sign pinned | Conventions Check |
| 2.4(c1) | `E × E` with Poincaré class | `K(P) = 0`; `P|E×0` trivial, so not ample | holds | Check |
| 2.4(c2) | `L = H = O(0)`, char `p`; `p = 2` with `L + H` | `K = E[p+1]`, `E[p+1][p] = E[gcd(p, p+1)] = 0`; `L + H = O(2·0)`, `E[2][2] ≠ 0` | `p·H` needed | Check |
| 2.4(d1), (d2) | plane cubic `|3·0|`, `p ≠ 3`; `p = 3` | `K(L) = E[3]`, `E[3][p] = 0`; `H¹(L³) = 0` so `∂⁰` onto `H¹(O)`, `β` bijection of lines; at `p = 3`, `E[3][3] ≠ 0` and the hypothesis fails | consistent | Check |
| 3.5(b) (H1) | `p = 6`, `S = 𝔽₂[t]`; `O(3·0)`, `O(0)` on elliptic fibre | `K[6] = K[2] × K[3]`; `E[3][6] = E[3] ≠ 0` though `E[3][2] = 0`; `K(O(0)) = 0` | condition is `K[2] = K[3] = 0`, not `K[2] = 0` | Check written with the correct equivalence |
| 3.5(b) route (1) acyclicity on fibres | complex `K` exact in degrees `≥ 1` | split from the top degree down, stays exact after `⊗ k` | holds | none |
| 3.5(b) route (2) | `G` over `S` | the filed text says "relative to `G → Spec R`" and "the Noetherian `R`"; `G` lives over `S`, a PID | plain slip | corrected to `S` (Doubts) |
| 3.5(d) | `ℤ_(5)` | `5 ∈ Jac`, reduction, not henselian, not weakly complete | hypothesis needed | Check |
| 3.5(e) models | `A = Spec k`; `ℤ_p`, elliptic | `B = Spec R`, `i = r = id`; `B` lifts `A × A` | holds | Checks |
| 3.7 polarised lifting | `g = 0`; `y² = x³ + x` over `𝔽_5`; `y² = x³ + x + 5` | degree `1`, `H = Spec R`; `Δ = −16·4 = −64`, unit at `5`; `Δ = −16·679`, `679 = 7·97` unit at `5`; `j = 1728` vs `1728·4/679 = 6912/679` | existence only, lifts not unique | Checks; route uses Deligne (Tau Ceti `pow_eq_one_of_finrank`) for étaleness of `ker λ` |
| 3.7 hypotheses of SSF §1.31 | stack `A_(g,D,1)` | finite diagonal (PELModuli §§M2.4, M2.8) ⇒ affine Isom ⇒ quasi-affine; smooth over `ℤ[1/d_g]` (§M5.2); level `1`: liftability = type of the kernel (§M1.5) | applies to every henselian pair, non-Noetherian included | none |
| 3.8 degree invertible | `K` finite commutative over a field of char `ℓ | p` with `K[p] = 0` | `K[ℓ] ⊆ K[p] = 0 ⇒ K[ℓᵃ] = 0`; `N = ℓᵃm`, `K = K[m]`; `[m]` zero and a unit on `Lie K` ⇒ étale; `K(k̄)` killed by `m` ⇒ `ℓ ∤ N` | holds | route written |
| 3.8 twist | `E/𝔽_p`, `P = H₀ = O(0)`; `P = O(p·0)`; `p = 1` | `deg φ_L = (1 + pn)²` prime to `p`; `K(P)[p] = E[p] ≠ 0`; `S = 0 ⇒ R = 0` | holds; non-example and degenerate case | Checks |
| 3.9 models over henselian `(R, pR)` | `ℤ_p`, `A = D = E`; `k = 𝔽_p × 𝔽_p` | `H¹(B, O_B) ≅ ℤ_p²`; `𝔽_p × 0` projective non-free | freeness hypothesis on `k` needed | Checks |
| Addition 1 (I) | `u` with `u₀` iso | cokernel `⊗ R/I = 0` (finite `u`, right exactness) ⇒ support misses `V(I)` ⇒ empty; kernel `𝒥/I𝒥 = 0` by flatness | holds | none (filed) |
| Addition 1(7)(a) connected fibres | `h⁰` upper semicontinuous | `{h⁰ ≥ 2}` closed, misses `V(I)` ⇒ empty | holds | none |
| Addition 3(b) | Stacks Tag 02HX | part (4): small extensions with `κ(x) ≅ κ(m)`, `S` locally Noetherian, `f` locally of finite type (More on Morphisms extraction, Stacks line 1888) | matches | Tag cited |
| Addition 7 | Stacks Tag 02VL | smoothness fpqc local on the base (Descent extraction, Stacks line 2777) | matches | Tag cited |
| Addition 2(a) | Stacks Tag 0CZU | obstruction class of a quotient in an `Ext¹` (Quot extraction, Stacks line 971) | the general class; `H¹(Z, N) ⊗ J` is the regular-immersion refinement | Tag cited |
| Addition 6 | `f = Tⁿ(T − 1) + Σ pbᵢTⁱ` | `T = 1 + pU`; `deg u_m ≤ (n+1)m + 1` gives linear growth | holds | none (filed) |

Context and generality: the filed statements keep the formal library's hypotheses (PID, Noetherian
`R`, the named classes); the general forms 1.6, 3.7–3.9 drop them and say which filed statement follows.
No statement is quantified over data unrelated to its construction.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. The filed headlines and their general forms are all stated here.

## Gaps (planned additions to roadmaps on main)

| slug | supplier | section (layer where it goes) | needed by |
| --- | --- | --- | --- |
| addition-1-rigidity-jacobson | AbelianSchemesAndArithmeticModuli | Layer A1 (home §A1.2, clauses (6), (7)) | 2.4(a), 2.4(b) |
| addition-2-embedded-deformations | SchemeAndStackFoundations | Layer 4 (home §4.6) | 2.3(c), 2.4(a) |
| addition-3-hilbert-smoothness | SchemeAndStackFoundations | Layer 4 (home §4.14); clause (a) cited from AlgebraicModuliForArithmeticGeometry §8.4 | 2.3(c) |
| addition-4-euler-sequence | SchemeAndStackFoundations | Layer 5 (home §5.4) | 2.4(d1), (d2) |
| addition-5-weak-completeness-relative | AdicSpacesPartIV | Layer F1 (home §F1.5); the finitely generated case is Tau Ceti's weak completion | 1.1, 3.5(e) |
| addition-6-weakly-complete-henselian | PadicDifferentialEquationsAndRigidCohomology | Layer RD.3 (home §RD.3.38) | 3.5(d) |
| addition-7-torsor-smooth | SchemeAndStackFoundations | Layer 1 (home §1.15) | 1.2 Comparison, 1.6 |

All seven homes are active roadmaps on main. AbelianDualityAndLifting's own Addition 1 (clause (5)
of ASAM §A1.2) goes before Addition 1 here; the README keeps them apart.

## Sources

- OAI26lib (certified): I re-read, at commit 25d68c0, InfinitesimalLifting/UVE.lean, Criterion.lean,
  ModelSpec.lean, UVFamily.lean, Separates.lean and CrystallineCohomology/Model.lean (fetched into a
  scratch manifest; the package manifest keeps one key). The class statements agree with the filing:
  UVE (abVar, rdim, smooth, universal for all rings; OAI26lib UVE.lean extraction lines 138–143),
  Model (prime, wc, regular, dagFinite, reduction, domain, principal, `B`, `UB`, `i`, `r`, retract;
  Model.lean lines 29–41), ModelExists (pair with `IsDomain k`, `IsPrincipalIdealRing k`; field;
  ModelSpec.lean lines 20–31), UVBC (Noetherian domain, projective smooth, constant `h^i` on a base
  change to each field point; UVFamily.lean lines 35–41), criterion and Full.unob (Criterion.lean
  lines 35–103), delta, Separates, dual, twist (Separates.lean lines 23–90). Hilbert.lean returned
  HTTP 503 on fetch; its locators rest on the triage's check. The other filed locators were checked by
  the triage (its §5) and I did not repeat them.
- OAI26TCD (certified): provenance only, as filed.
- Stacks (certified): Tags 02HX, 02VL, 0CZU checked in the cached chapter extractions; `cited_for`
  updated to 1.2, 1.6, 2.3, 2.4.
- No new source was needed and no `needs-references.toml` was written. The Euler sequence of Addition 4
  and the classical facts in the routes (Nakayama, Krull intersection, Artin–Rees, the Jacobian
  criterion) carry their routes or Mathlib/Tau Ceti declarations; I cite no textbook I did not read.
  The text the roadmap was written from (OAI26lib) is not the only reference: Stacks is cited for the
  smoothness criterion, smoothness descent and the quotient obstruction. New with the formal library,
  as far as the filing and this design go: the relative weak completeness at arbitrary `p`, the
  cocycle form of universal vector extensions and its comparison, unobstructed/full embeddings, the
  separation predicate and the direction lemma.

## Ownership against open work

Searched by object with `roadmaps grep` (main and the 547 open heads): "weakly complete over", the
universal vector extension, the Euler sequence, embedded deformation, henselian pairs with abelian
schemes, polarised lifting, smooth torsors, rigidity along the Jacobson radical. Owners found and
cited: ASAM §A4.2 (`E(A)`), AdicSpacesPartIV §F1.5 and PadicDifferentialEquationsAndRigidCohomology
§RD.3.38 (weak completions over a complete DVR), FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.24
(lifting `p`-divisible groups along henselian pairs, a different object), ASAM §A4.12 (finite-level
lifting), AlgebraicModuliForArithmeticGeometry §8.4 (tangent spaces of Hilbert spaces). None states the
objects this roadmap owns. 3.7 could also live in PELModuli as a corollary of its smooth stacks; it is
owned here because lifting abelian schemes along henselian pairs is this roadmap's subject (Scope).
`board-packages-index.txt` lists no package under review.

## Overlap with open pull requests

`roadmaps overlaps` on the design README: no other pull request changes this roadmap; no cited id is
dropped by an open pull request; no id is defined only by an open revision. Closest in vocabulary:
DivisorClassesOnSurfacesOverFiniteFieldsPartIII (0.19), DivisorClassesOnSurfacesOverFiniteFieldsPartII
(0.16), TwistedBundlesAndHermitianPencilsPartII (0.15), on main SchemeAndStackFoundations (0.11),
LocalPurity (0.10), AbelianSchemesWithThetaStructuresAndTheirCohomology (0.09). I read the scopes of
DIV-III and AbelianSchemesWithThetaStructuresAndTheirCohomology (Kuga–Sato towers, theta structures):
no shared object. No result-name overlap was reported.

## Dependency check

```
candidate: AbelianDualityAndLiftingPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 1032 edges, 0 problem(s)
```

No UPWARD or CYCLE line. AbelianDualityAndLifting is not in ORDER.txt; the intake must place this
roadmap after it.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 1a92c4f48867 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. Every backticked
Mathlib/Tau Ceti name in the README and every `mathlib:`/`tauceti:` prerequisite of plan.json was
checked at the pins with a scratch indexer: all found.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope paragraph (two parts, headlines, layers) | Summary, Conventions (numbering), Layers 1–3 | reworded |
| Statuses T1/T2 | Conventions (routes and statuses); a status line ends each section | same |
| Instance arguments ((Rig), lower bound, class of the dual; (BC), (UV), (Hilb), (Mod)) | Conventions (named classes); 1.2(d), (e), 2.3(c), 3.5(e) | reworded |
| Conventions (universe 0, finite type, roadmap abbreviations, file abbreviations) | Conventions; Provenance | reworded; abbreviations written out |
| §1(a) weak completeness, weak completion, dagger-finite, further cases, flatness | 1.1(a)(i)–(v) | same |
| §1(b) reductions | 1.1(b) | same |
| §1(c) homomorphisms after base change | 1.1(c) | same |
| §1(d) free flat modules | 1.1(d) | same |
| §1 Comparison | 1.1 Comparison | same, with the Tau Ceti carrier added |
| §1 Check | 1.1 Checks | same, more added |
| Addition 5 | Exact supplier contracts, AdicSpacesPartIV, section at the end of Layer F1 | same; the finitely generated case of (a) noted as Tau Ceti's |
| §2(a) additive cocycles | 1.2(a) | same |
| §2(b) vector extensions with coordinates | 1.2(b) | same |
| §2(c) universality | 1.2(c) | same |
| §2(d) (BC) | 1.2(d) | reworded: stated as the case of JacobianChallenge §C.2; the base-change step of the route written out |
| §2(e) existence and (UV) | 1.2(e) | same; also follows from 1.6 |
| §2 Comparison | 1.2 Comparison | same |
| §2 Check | 1.2 Checks | same, more added |
| Addition 7 | Exact supplier contracts, SchemeAndStackFoundations, end of Layer 1 | same |
| §3(a) henselian surjections | 2.3(a) | same |
| §3(b) small extensions, liftable, unobstructed | 2.3(b) | same |
| §3(c) (Hilb) | 2.3(c) | same; said to be Addition 3(c) with two hypotheses added |
| §3 Check | 2.3 Checks | same, more added |
| Addition 2 | Exact supplier contracts, SchemeAndStackFoundations, end of Layer 4 | same |
| Addition 3 | same place | (a) cited: AlgebraicModuliForArithmeticGeometry §8.4 (`Hom(I_C, O_C) = H⁰(Z, N)`, stated there for every separated finitely presented `X → B`, no projectivity); (b), (c) same |
| §4 preamble (tangent bundles) | 2.4 preamble | same |
| §4(a) full ⇒ unobstructed | 2.4(a) | same |
| §4(b) criterion, with the paragraph on ASAM §§A4.7, A4.8, A4.12 | 2.4(b) | same |
| §4(c) separation | 2.4(c) | same |
| §4(c1), (c2) | 2.4(c1), (c2) | same; (c2) also given its tree form `φ_(L+pH) = φ_L + pφ_H` |
| §4(d), (d1), (d2) | 2.4(d), (d1), (d2) | same |
| §4 Check | 2.4 Checks | same, more added |
| Addition 1 | Exact supplier contracts, AbelianSchemesAndArithmeticModuli, end of Layer A1 | same |
| Addition 4 | Exact supplier contracts, SchemeAndStackFoundations, end of Layer 5 | same |
| §5(a) separation on the fibres | 3.5(a) | same |
| §5(b) (H1) | 3.5(b) | same; route (2) plain slip corrected (Doubts); also follows from 3.8 |
| §5(c) exported case | 3.5(c) | same |
| §5(d) weakly complete ⇒ henselian | 3.5(d) | same |
| §5(e) models, (Mod) | 3.5(e) | same; also follows from 3.9 |
| §5 Check | 3.5 Checks | same, more added |
| Addition 6 | Exact supplier contracts, PadicDifferentialEquationsAndRigidCohomology, end of Layer RD.3 | same |
| Source lines | Provenance (files and declarations, no line numbers) | reworded |
| The manuscript | Provenance, last paragraph | same |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Citations of AbelianDualityAndLifting §§1, 2, 4 and its paragraph on instance arguments | AbelianDualityAndLifting 1.1, 1.2, 2.4; (Rig) in Conventions | moved: Part I has no design yet; ids are those of its triage |
| Citations "DIV-II §1", "§1(b), (c)", "top §1(a)", "top §5(b)" | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.6 | moved to the ids those roadmaps have at their heads |

## Beyond the filed text

- Sections 1.6 (universal vector extensions iff `H¹` free), 3.7 (polarised lifting along every henselian
  pair), 3.8 ((H1) over every henselian pair with Noetherian quotient, no class) and 3.9 (models over
  henselian `(R, pR)`), with Checks.
- The comparison of the relative weak completion with Tau Ceti's `TauCeti.Dagger.weakCompletion`, and
  the identification of which Tau Ceti declarations already cover Addition 5(a) in the finitely
  generated case.
- The explicit `Tor₁` step in the route of (BC).
- Checks beyond the filed ones (sign witnesses, `p = 0, 1, 2`, `ℤ_(p)`, `ℤ[√−5]`, `ℤ_(5)`, the linearity
  clause, plane cubics, composite `p`, non-unique lifts, non-free projective modules).
- Suppliers not cited by the filing: PELModuli §§M1.5, M2.4, M2.8, M5.2 (for 3.7);
  AlgebraicModuliForArithmeticGeometry §8.4 (Addition 3(a)); Tau Ceti `pow_eq_one_of_finrank`,
  `RingHom.henselianRing_of_surjective`; Stacks Tags 02HX, 02VL, 0CZU in addition routes.

## Doubts about the filed text

- Plain slip, corrected: §5(b) route (2) says `H^(pn) ⊗ M` is very ample "relative to `G → Spec R`"
  and invokes AlgebraicModuliForArithmeticGeometry §1.4 because "`G` is proper over the Noetherian `R`".
  `G` is over `S`; the statement is over `S`, a principal ideal domain, hence Noetherian. The README
  says `S`.
- JacobianChallenge §C.2 states cohomology and base change at points (`φ^q(s)`), not for every ring
  map `R → R′`. The filed (BC) route invokes it for every base change; the step is true and is now
  written out (cokernel `= Tor₁(W, M)`), with no change to the statement.
- The filed §2 Comparison applies ASAM §A4.2 to a vector extension with coordinates `E`; this needs `E`
  to be an extension of fppf sheaves, which holds because `E` is a scheme (AbelianDualityAndLifting
  1.1(a)) and `q` is onto on points over every ring. No change.
- I did not reopen InfinitesimalLifting/Hilbert.lean (HTTP 503); the status of (Hilb) stays as filed,
  resting on the triage's check of that file.
