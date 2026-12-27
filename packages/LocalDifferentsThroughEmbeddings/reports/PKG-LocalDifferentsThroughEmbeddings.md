# PKG-LocalDifferentsThroughEmbeddings

The package of the accepted design (review `REV-DESIGN-LocalDifferentsThroughEmbeddings~2`, accepted with one small correction, C01). Files written: `packages/LocalDifferentsThroughEmbeddings/README.md`, `Suggested.lean`, `metadata.toml`, `additions.json`, `additions/globalfields-embeddings-over-a-place.md`; `sources.toml` gains one entry (MilneANT). `design/plan.json` is unchanged: its one `gaps` entry is realised as a supplier addition, so no entry leaves the plan.

## Headline theorems

| Headline (README) | Status | Lean name |
| --- | --- | --- |
| The product formula over the places of a number field, every embedding into ℂ and into every ℂ_p counted once: psum(v ↦ log\|x\|_v) = 0 for every x ∈ K (3.6(b)) | stated | `psum_log_abs_eq_zero` |
| The product of τ(x) over the ring maps τ : K → F, F algebraically closed of characteristic 0, is N(x) (3.6(a), first formula) | not restated: it is Mathlib's `Algebra.norm_eq_prod_embeddings` at the base ℚ, read through `RingHom.equivRatAlgHom` | — |
| Approximation at the sharp cost log[K : ℚ] + R_K + log 2, arbitrary centres (3.8(f)) | stated | `exists_ne_zero_abs_sub_le` |
| The class of place data holds: its nine statements (3.8(b), (g)) | stated | `PlaceAPI` (the class), `placeAPI` (it holds) |
| Numerator and denominator: x = a/b with a, b ∈ O_K and archimedean bounds exp(ht x + adelicCost K) (3.8(h)) | stated | `exists_num_den` |
| The adelic sum: a linear functional on all real functions of worlds with L(f ∘ place_K) = psum f exists (4.12(a)–(b)) | stated | `IsAdelicSum`, `exists_isAdelicSum` |
| Every adelic sum is monotone and Aut(ℂ)-invariant on field-finite functions (4.12(b)) | stated | `IsAdelicSum.mono`, `IsAdelicSum.map_comp_act` |
| Every adelic sum kills w ↦ log\|x\|_w for x algebraic (4.12(c)) | stated | `IsAdelicSum.map_log_abs_eq_zero` |

No headline is unstatable at the pins. The definitions the file adds are the simple carriers these statements need: `Place` with `Place.abs`, `psum`, `rootDiscrLog`, `IsDivisor`, `adelicCost`, the class `PlaceAPI`, `World` with `World.abs`, `World.act`, `World.place`, `World.IsFieldFinite`, and `IsAdelicSum`. They also add the four definitions of PressureLawsAndTaggedPacketsPartIII's Conventions (`Unram`, `diffLog`, `IsFrobeniusAt`, `frobeniusAt`) and RestrictionSpacesOfStationsPartIII's `IsInertialAt`, restated with the same bodies, because a roadmap's Lean file imports no other roadmap. Every body is real, and none is `sorry`. Not in the file (README only): the API of every section, the Checks, Layers 1–2 (no headline there), 3.7(f) (the Arakelov divisors of ArakelovGeometryAndAbelianHeights are not a carrier at the pins, and the comparison is no headline), and the local different of 2.4 (its laws are LocalDifferentsThroughEmbeddingsPartII's).

**Binders checked mechanically.** I put `#check @name` for all 31 declarations and structure fields in one scratch copy and elaborated it once. Each declaration carries its binders in its own signature; there is no `variable` and no `include` in the file. Every elaborated type matches its README statement:
- `psum`, `rootDiscrLog`, `adelicCost` and `IsDivisor` take `[NumberField K]`.
- `Place` and `Place.abs` take only `[Field K]`, as the README says ("stated for every field").
- The nine fields of `PlaceAPI` quantify over `K : Type` with `[IsGalois ℚ K]` exactly on statements 2–8.
- `exists_split` binds `Fact p.Prime` under the existential.
- `IsAdelicSum` quantifies over `F : IntermediateField ℚ ℂ` with `[NumberField F]`.

Nothing had to change after the check.

## Elaboration

`lake env lean packages/LocalDifferentsThroughEmbeddings/Suggested.lean`, run from the content checkout: exit 0, **8** warnings `declaration uses 'sorry'` (lines 98, 106, 183, 189, 240, 244, 250, 257), and no other message. The header imports `Mathlib.NumberTheory.Height.NumberField`, `Mathlib.NumberTheory.NumberField.Discriminant.Defs` and `Mathlib.NumberTheory.Padics.Complex`: the list `#min_imports` gave, re-elaborated with that header. No Tau Ceti module is needed. There is no `set_option`, no sorry'd data, and no `#eval`/`#print`.

## What the README could not support

Nothing of the design is dropped. Two changes of form, both because the library already states the statement (see the removals below):
- 3.6(a), first formula: Mathlib states it, so it is carried as the citation; the logarithmic form stays a target.
- 3.7(e): six of its height laws are Tau Ceti's and are carried as citations; the rest stay targets.

## Notions moved down from later roadmaps

None. The definitions restated in `Suggested.lean` come from roadmaps earlier in the merge order: PressureLawsAndTaggedPacketsPartIII (ORDER line 559), RestrictionSpacesOfStationsPartIII (636) and EllipticCurveEnvironments (93). This roadmap is at line 637.

## Duplication removals

| Statement in the design | Where it already is | What the package does |
| --- | --- | --- |
| 3.6(a): Π_τ τ(x) = N(x) over the ring maps into an algebraically closed field of characteristic 0 | Mathlib `Algebra.norm_eq_prod_embeddings` (Mathlib/RingTheory/Norm/Transitivity.lean), ℚ-algebra maps; ring maps from K are ℚ-algebra maps by `RingHom.equivRatAlgHom` (Mathlib/Algebra/Algebra/Hom/Rat.lean) | carried as that citation (filed statement), with Milne Proposition 2.19; the logarithmic form stays a target; listed in Scope and ownership ("Already in the library") and in From Mathlib |
| 3.7(e): ht ≥ 0, ht 0 = ht 1 = 0, ht(x⁻¹) = ht x, ht(x^n) = n·ht x, ht(n) = log n for n ∈ ℕ | Tau Ceti `NumberField.zero_le_absLogHeight₁`, `NumberField.absLogHeight₁_zero`, `NumberField.absLogHeight₁_one`, `NumberField.absLogHeight₁_inv`, `NumberField.absLogHeight₁_pow`, `NumberField.absLogHeight₁_natCast` (TauCeti/NumberTheory/Height/NumberField.lean, lines 445–585 at the pin; every field of characteristic 0, junk height 0 off the algebraic elements) | carried as those citations (filed statement); negation, products, quotients, sums, x ± y and integers stay targets, routed through Mathlib's `Height.logHeight₁_neg`, `_mul_le`, `_sum_le`, `_add_le`, `_sub_le`; the Mathlib laws for 0, 1, inversion and powers left the Needs line and From Mathlib, since the Tau Ceti laws replace them |

Searched and not found (the design's statements stay):
- The count of embeddings above a prime (the GlobalFields addition): Tau Ceti's `padicPrime` files and `Padic/AlgClEmbedding.lean` have no cardinality statement, and nothing in Mathlib has one.
- 3.8(i), Σ_(p∈s) v_p(n)·log p ≤ log n: Mathlib has the factorisation identities only.
- 1.1(c), a finite orbit implies algebraic: Tau Ceti's finite-orbit lemmas are about group actions, not fields.
- 1.2(c), index = degree for Aut(ℂ/K): Mathlib's `IntermediateField.finrank_eq_fixingSubgroup_index` is for finite Galois extensions; Tau Ceti's `relfinrank_fixedField_eq_relIndex` is the route.
- The class of place data, the adelic cost and the adelic sum: `roadmaps grep -i 'adelic ?cost|PlaceAPI|class of place data|adelic sum'`. The only hits are RestrictionSpacesOfStationsPartIII, which names this roadmap as the owner, and unrelated uses of "adelic sum" in ArithmeticDynamics and AutomorphicFormsOnReductiveGroups on main.

Ownership against the open pull requests was checked through `roadmaps grep` (546 heads) and the overlap report: no pull request changes this roadmap, drops an id it cites, or owns its objects. The closest roadmaps by vocabulary are PressureLawsAndTaggedPacketsPartIII, EllipticCurveEnvironments and the EffectiveCounts roadmaps. They own Unram, diffLog, Frobenius elements and the places of ℂ, which this roadmap cites.

## The supplier addition

`gap:globalfields-embeddings-over-a-place` is written as **GlobalFields §0.5 "Embeddings into an algebraically closed complete field"**. It is appended at the end of GlobalFields Layer 0 (places and absolute values on a field), after `### 0.4`, in the form of that layer's units: a heading, "Prove:" bullets, *Route.*, **Checks.** and *Needs:* §§0.2–0.4.
- **Why id 0.5.** The only "§0.5" in the GlobalFields README stands under `### From AlgebraicCurves` (README line 1706), which is no reason to skip.
- **Generality.** The planned statement in the filed generality: every finite extension, with the count only for L/K separable. A first bullet says that every K-embedding induces a place above v, which the count needs.
- **No source line.** It derives from §§0.2–0.4.
- **No `.lean`.** GlobalFields' `Suggested.lean` carries no declaration for §0.4, on which the unit rests.
- **Checks.** `additions.package_problems` returns `[]` and `additions.apply_package` returns no problem; the unit applies as `### 0.5` before `## Layer 1`.
- **Full gates.** Simulated on a scratch clone of content at feeef11, with the package folder and the applied GlobalFields README: both `gate … LocalDifferentsThroughEmbeddings` and `gate … GlobalFields` end in `OK`, all counters 0. The only note is GlobalFields' existing bare `import Mathlib`.
- **Citation form.** The README cites `GlobalFields §0.5` in the route of 3.5(e), in the Status lines of 3.5 and 3.6, in the Dependencies of Layer 3, and in Scope and the contracts. The *Needs:* lines name it as "GlobalFields Layer 0 (its section on embeddings into an algebraically closed complete field)", because at the package stage the section check reads GlobalFields on main, where §0.5 is not yet present.

## Review notes applied

- C01 (the build guide said that 3.5 uses 1.2): it now says "3.5 uses no earlier section of this roadmap, only the Conventions".

## Other changes from the design (package work)

- Lean names of `Suggested.lean` were added at their sections, and a Conventions bullet "Lean names" lists them. It says which definitions restate PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII and EllipticCurveEnvironments.
- 4.12 is now stated for every adelic sum (`IsAdelicSum`), asum being one of them, chosen. The design's route already used only the defining property; the README's generality now equals the Lean's.
- Process wording about the addition ("which this roadmap adds", "Added by this roadmap") is removed. The contract entry for GlobalFields §0.5 now states what is used; the unit itself holds the route and the Checks.
- Classical citations were added to Milne's notes, read in the cache (see Sources).

## Sources

MilneANT (J. S. Milne, *Algebraic Number Theory*, v3.08, the author's page; open-repository, certified) is added for classical facts. Printed page = page position − 2, read from the running heads. Each locator was read at MilneANT:

| Locator | Statement | MilneANT line | Cited in |
| --- | --- | --- | --- |
| Proposition 2.19, p. 31 | norm = product of conjugates | 1409 | 3.6(a) |
| Theorem 3.35, p. 60 | Dedekind's criterion | 2667 | statement 2 |
| Theorem 7.13, p. 111 | product formula over ℚ | 4908 | 3.6(b) |
| Theorem 7.38, p. 123 | unique extension of a discrete absolute value | 5424 | 2.3(e) |
| Proposition 8.2, p. 136 | L ⊗ K̂ ≅ Π L_i | 5929 | 3.5(e) |
| Lemma 8.6, p. 137 | ‖a‖ = \|a\|^n | 5988 | 3.5(e) |
| Theorem 8.8, p. 138 | product formula over K | 6011 | 3.6(b) |
| "The Frobenius element", p. 141 | Frobenius element | 6143 | statements 4–5 |

No other text was fetched, and no `needs-references.toml` was written. The statements new with the collection are the place-as-embedding normalisation with psum, pads and the copy padQ, the class of place data with its adelic cost, the approximation at the sharp cost as a statement on real divisors, and the adelic sum over worlds. Their classical inputs are cited to Mathlib, Tau Ceti, supplier sections and Milne.

## Adversarial pass

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.6(a), carried as Mathlib's | ℚ(i), x = 1 + i, F = ℂ; ℚ(2^(1/3)), x = 2^(1/3); x = 0; F = ℂ_5, log form | (1 + i)(1 − i) = 2 = N(1 + i); product of the three roots of X³ − 2 is 2 = N; 0 = 0; Σ log‖τ(1 + i)‖_5 = 0 = log‖2‖_5 | holds; the Mathlib statement covers it (separable over ℚ, ring maps = ℚ-algebra maps) | carried as citation |
| 3.6(b), `psum_log_abs_eq_zero` | ℚ(i), x = 1 + i; ℚ(i), x = 2 + i; ℚ, x = 3/2; x = 0 | log 2 (archimedean) − log 2 (over 2) = 0; 2·(½·log 5) = log 5 ≈ 1.609438 against −log 5 at the 5-adic embedding with \|w(2 + i)\| = 1/5, the other giving 0; log(3/2) + log 2 + log(1/3) = 0; all terms log 0 = 0 | holds; the unweighted count of Mathlib's places gives ½·log 5 − log 5 ≠ 0 for 2 + i, so the normalisation is tested; finite support for x ≠ 0, so `finsum` is no junk | none |
| 3.8(f), `exists_ne_zero_abs_sub_le` | K = ℚ, a = arch(log 2), b(∞) = 1/2, b = 0 elsewhere; b(∞) = b(2) = 1/2 | threshold log 1 + 0 + log 2 = 0.693147 = deg a; x = 1: \|1 − 1/2\| ≤ 2, x ∈ ℤ_(p) for all p; second case x = 1/2: \|1/2 − 1/2\|_2 = 0 ≤ 1, \|0\| ≤ 2 | holds | none |
| 3.8(b) statement 7, `PlaceAPI.diffLog_le` | ℚ(i) at 2; ℚ(ζ₈) at 2; ℚ(i) at 5 | log 2 ≈ 0.693147 ≤ log 2 − log(1/2) ≈ 1.386294; 8·log 2/4 ≈ 1.386294 ≤ 3·log 2 ≈ 2.079442; 0 ≤ log 5 | holds | norm taken in ℂ_p, as PressureLawsAndTaggedPacketsPartIII |
| statement 8, `rootDiscrLog_le` | ℚ(√5), s = {5}; ℚ, s = ∅; s with a non-prime | (log 5)/2 ≈ 0.804719 ≤ log 2 + log 5 ≈ 2.302585; 0 ≤ log 1 + 0 = 0; the hypothesis "s of primes" is kept as filed (log n ≥ 0 makes it harmless) | holds | none |
| statement 9, `exists_split` | ℚ, any n; ℚ(i), p = 5 | p > n prime, ρ = reduction: ‖x − (x mod p)‖_p ≤ 1/p < 1; ρ(i) = 3, 3 − i = (2 + i)(1 − i) ∈ 𝔭_v | holds | none |
| statements 2, 3, 6 (Lean fields) | ℚ(i) at 2 (ramified), at 5 (split), at 3 (inert) | identity always inertial (‖0‖ < 1); at 2 conjugation inertial and 2 \| 4; \|v(1 + i)\| = 2^(−1/2) ∈ (1/2, 1) without Unram; at 5 conjugation gives \|v(2 − i)\| = 1 ≠ 1/5, so only Frob_v satisfies 6 | holds; Galois hypotheses needed where stated | none |
| `frobeniusAt` (epsilon) | non-Galois K, no Frobenius | value arbitrary; every field using it asks `IsGalois ℚ K`, where a Frobenius exists (PressureLawsAndTaggedPacketsPartIII §3.6(a)) | no statement depends on the junk value | none |
| 3.8(h), `exists_num_den` | ℚ, x = 3/2; x = 0 | ht = log 3, r = log 3 + 100, a = 3, b = 2: 3 ≤ e^r; a = 0, b = 1, 1 ≤ e^(adelicCost) with adelicCost ≥ 100 | holds | none |
| 4.12(a)–(b), `IsAdelicSum`, `exists_isAdelicSum` | consistency between K and L | f∘place_K = g∘place_L gives f∘res = g∘res′ on Place(K ⊔ L) (place onto), and psum(f∘res) = psum f (4.11(c)) | the defining property is consistent; existence by `LinearMap.exists_extend` | stated for every adelic sum |
| 4.12(b), `IsAdelicSum.mono`, `map_comp_act` | the constant 1 (not field-finite); f = w ↦ log⁺\|2 + i\|_w, g = complex conjugation | 1 is Over ℚ but nonzero over every prime, so L(1) is unconstrained; L f = ht(2 + i) = (log 5)/2 = ht(2 − i) = L(f∘g) | holds; field-finiteness needed | none |
| 4.12(c), `map_log_abs_eq_zero`, wbase | x = 2; winf 1 | log 2 − log 2 = 0; winf 1 = (indicator of arch) ∘ place_ℚ, psum = 1/1 = 1 | holds | "every adelic sum" |
| GlobalFields §0.5, count | ℚ(i)/ℚ into ℂ_3, ℂ_5, ℂ_2 and ℂ; L = K | 2 embeddings, n_w = 2; 1 and 1, n_w = 1, 1; 2, n_w = 2; 2 over the complex place, n_w = [ℂ : ℝ] = 2; 1 embedding, n_w = 1 | holds | none |
| GlobalFields §0.5, inseparable | 𝔽_2(s), s² = t, over 𝔽_2(t) at P of degree d | one place, e = 2, f = 1, n_w = 2; X² − t = (X − √t)², one embedding | 1 ≠ 2: separability needed for the count only, as filed | negative-control Check |
| GlobalFields §0.5, norm clause | ℚ(i) at 2, x = 1 + i, c = 1; real place to Ω = ℂ, c = 1, w complex; 𝔽_2(s) at P | 1/2 = (2^(−1/2))^(1·2); ‖x‖_w = \|x\|² = \|τx\|^(1·2); ‖P(s)‖_w = 2^(−d) (ord_w P(s) = 1, q_w = 2^d) = \|τ(P(s))\|² = \|P(t)\| | holds, separable or not | none |
| GlobalFields §0.5, first bullet (\|τ(·)\| lies above v) | Ω with the trivial absolute value | a continuous ι : K_v → Ω into a discrete field would vanish near 0, impossible for a field map; so \|ι(·)\| is nontrivial and, ι being continuous, a representative of v (\|x\|_v < 1 ⇒ x^n → 0 ⇒ \|ι(x)\| < 1) | holds | stated in the route |

Rows of the design that no change touched (the first round's table and the second round's recomputations: the witness of the normalisation, 2.4's contacts, 3.7(f), 3.8(g) routes, 4.10, 4.11) stand as the accepted review records them.

## Dependency check

```
depcheck: 169 roadmaps, 960 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The tool did not check library names; I checked the names the package added at the pins (`RingHom.equivRatAlgHom`, Mathlib/Algebra/Algebra/Hom/Rat.lean:48; the six Tau Ceti height laws, TauCeti/NumberTheory/Height/NumberField.lean). The supplier sections the changed text cites were re-read:
- PressureLawsAndTaggedPacketsPartIII, Conventions and §3.6(a)–(c), at the head of its open pull request.
- RestrictionSpacesOfStationsPartIII §0.14, at the head of its open pull request.
- EllipticCurveEnvironments §4.11(a), at the head of its open pull request. Its `ComplexPlace` has the shape of `World`.
- GlobalFields §§0.2–0.4, on main.

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", notation paragraphs | Conventions; Scope and ownership; the Statuses bullet | reworded; the items filed from GlobalAndLocalRegisters Part I §1 (v)–(vii) are carried as the Tau Ceti declarations that state them, as in the accepted design |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 2.3 | reworded (Milne Theorem 7.38 added at (e)) |
| §4 | 2.4 with its Remark | reworded |
| §5 | 3.5 | reworded; (e) added (Beyond) |
| §6 | 3.6; the addition (A1) as GlobalFields §0.5 | (a) first formula `cited: Mathlib Algebra.norm_eq_prod_embeddings` (ℚ-algebra maps, read through `RingHom.equivRatAlgHom`; the same statement); (a) logarithmic form and (b) reworded; the relation with Mathlib's product formula is (c); (A1) moved: written as the unit GlobalFields §0.5, in the filed generality (every finite extension, the count when L/K is separable) |
| §7 | 3.7; its Remark as 3.7(f) | (e) partly `cited: Tau Ceti NumberField.zero_le_absLogHeight₁, NumberField.absLogHeight₁_zero, NumberField.absLogHeight₁_one, NumberField.absLogHeight₁_inv, NumberField.absLogHeight₁_pow, NumberField.absLogHeight₁_natCast` (same statements, stated there for every field of characteristic 0); the other clauses reworded |
| §8 | 3.8 | reworded; (d) unconditional and (e) given the class, as filed; the Remark's citation of RestrictionSpacesOfStationsPartIII §2(c) follows that text to its §0.14; its citation of RestrictionToSynchronizedIntervalsPartII §8 is NOT CARRIED: that roadmap is a board package with a triage only, absent from the merge order, and its triage cites this roadmap, so the edge would run upward. The statements it was cited for (fields 2 and 8) are proved here in 3.8(g), so nothing is left to supply |
| §9 | 3.9 | reworded |
| §10 | 4.10 | reworded |
| §11 | 4.11 | reworded |
| §12 | 4.12 | reworded: the chosen asum and its property are now phrased through "adelic sum" (every linear map with the property), asum being one; same statements |
| §13 | Relation to the manuscript | reworded; printed numbers and pages only |
| Why it matters (end goal) | the first two sentences of the Summary | carried: TateShafarevichFiniteness, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing |

## Beyond the filed text

- Lean targets: the headline statements and carriers of `Suggested.lean` listed above.
- 3.5(e), 3.6(c), 3.7(f), 3.8(f)–(i), as in the accepted design, unchanged.
- GlobalFields §0.5: the first bullet (every K-embedding induces a place above v) and the Checks L = K and 𝔽_2(s)/𝔽_2(t).
- Classical citations to Milne, *Algebraic Number Theory* (MilneANT), at 2.3(e), 3.5(e), 3.6(a), 3.6(b) and statements 2, 4 and 5.

## Doubts about the filed text

None. The named development (OAI26lib at 25d68c0) was read by the design rounds; this package changes no status.
