# FIX-DESIGN-CrystalsAndSyntomicWindowsPartVII~3

This round repairs the design of CrystalsAndSyntomicWindowsPartVII after the review
REV-DESIGN-CrystalsAndSyntomicWindowsPartVII~2. That review has two findings (both P2; its tables also
call them R01 and R02), two small corrections and one format note. I checked each claim on the
mathematics and against the family designs on the board's main branch, and all five hold. The files
edited are `packages/CrystalsAndSyntomicWindowsPartVII/design/README.md` and `design/plan.json`.
`sources.toml` is unchanged. No section id, layer or proposed name changed.

## F01 (P2) — applied

New clause (v) of the planned section (README, `gaps` detail): the isomorphisms of (iii) are induced
by `x ↦ (x* − ε)|_(𝔦_e)` and are natural along local homomorphisms `f : R → R′` with `f(w) ∈ w′R′`;
route added. Clause (iii) stays as filed. The 2.8(a) route applies (v) to `φ^d`. A Check and plan test
carry the `α` witness.

## F02 (P2) — applied

CrystalsAndSyntomicWindows §1.2(a) is restored in the 3.4 Dependencies, Scope and ownership, the
contract and the plan (supplier sections, 3.4.d). 3.4(d) now asks to prove that `Pair(w)` and `F[ε]`
are good test rings. Its route derives both from §1.2(a), each being free of rank two over a good test
ring. Locators add `Pair.good` and `goodDual`.

## C01 (small correction) — applied

2.2(d) route: "the multiples of `wⁿ` form a filtration of `R` complete from `0`" now cites
`TauCeti.isCompleteFiltration_pow_smul_top` (`I = (w)`, module `R`). The name was added to the 2.2 Needs
line, the Layer 2 Dependencies, the Tau Ceti contract (with its file), the Scope list and plan 2.2.d.
Verified at the pin: RingTheory/AdicCompletion/CompleteFiltration.lean:33, hypothesis `[IsAdicComplete I M]`.

## C02 (small correction) — applied

3.7 Dependencies: "Part VI §§…, 3.6 and 3.7(a) (… the tail vectors …)" → "… 3.6 and 3.7 (…; the tail
of order `j`; the tail vectors, defined at the opening of that section, with tail sides and the tail
hypothesis in its (a))". The contract splits §3.6, §3.7 (tail vectors) and §3.7(a). The plan
follows.

## N01 (format note) — applied

The 3.9 Needs line now reads "1.1, 2.2, 2.3, 3.4, 3.5, 3.6, 3.7". Its Dependencies entry now reads
"1.1, 2.3, 3.4, 3.5, 3.6 and 3.7 (its route reruns 3.4–3.7 and quotes 3.4(c)), 2.2 (2.2(e), for its
Check)". Plan 3.9 adds the prerequisites `target:2.2.e`, `3.4.c`, `3.5.b` and `3.6.e`. No order changes:
3.7 already needs all of these.

## Checks

Dependency check (`gate --candidate`), after the last edit:

```text
candidate: CrystalsAndSyntomicWindowsPartVII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 178 roadmaps, 1067 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The totals differ from the review's (179 roadmaps, 1068 edges). The
cause is the content checkout, now at eb05099: the same command on this round's starting README gives
the same 178/1067.

Section check (`gate --sections`), after the last edit:

```text
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validator (`lanes.design.validate_plan`): `[]`. The plan has 3 layers, 40 targets, 32 tests (one
added: `twisted_identification` on 2.8.a) and 1 gap entry. The gap entry
`gap:congruence-filtration-smooth-group` keeps its slug, supplier, section and `neededBy`. Its `detail`
gains clause (v), and its `needs` gains the naturality.

`roadmaps resolve` gives the same 8 leads as last round. Each is a family supplier that exists only on
the board (CrystalsAndSyntomicWindows, its Parts III, IV and VI, NeronModelsAndHeights,
TransferToTheTorus, AbelianDualityAndLifting and its Part II). It found no missing Lean name. I checked
the one new library name by hand at the pin (C01).

A design has no `Suggested.lean`, so no `#check @` pass was run.

## Pattern searches

- **Isomorphisms "as groups" carrying a ring-map action (F01).** I read every route that moves an
  operator onto graded pieces:
  - 2.3(e), on signals: 2.3(c) states that signals are carried along maps of base paths, so the action
    is pinned.
  - 3.5(a): `row_j(spin x) = φ(row_j x)` is stated.
  - 3.7(c): `key` and `row_j` are explicit maps.
  Only 2.8(a) relied on an unstated naturality.
- **Filed citations missing from the design (F02).** I compared every citation on the filed "Owned
  elsewhere" line with the README. The Part I items (§1(a), (f)–(l), §2(a), §3(g)), the Part IV item
  (§4(e)), the Part VI items (§1(g), §2(a), (f), §3, §6, §7(a)), NeronModelsAndHeights (§1(a), (b),
  (A3), §2), TransferToTheTorus §1(a), AbelianDualityAndLifting §1(a), (g) with Addition 8, and
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1 are all cited. DivisorClassesOnSurfacesOverFiniteFieldsPartII
  §1(a), a comparison, is carried in Conventions. Only Part I §2(a) was missing.
- **Routes that rebuild a Tau Ceti statement (C01).** I searched for "complete from" and "multiples".
  The other hits rest on 2.2(a), 2.2(d) or 2.2(f), which already cite the Tau Ceti carrier. I found no
  other rebuilt adic filtration.
- **Part VI §3.6 cited for tail vectors (C02).** The Dependencies and the contract were the two
  occurrences. 3.7(d) cites §3.6 for the tail of order `j`, which is correct, and stays as it was.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| planned (v), naturality | `𝔾_m`, `R = R′ = k̄[[u]]`, `f = φ`, `w = w′ = u` | `x = 1 + u^j z ↦ 1 + u^j φ(z)`; `(x* − ε)(T − 1) = u^j z`, so the graded class goes `z ↦ φ(z)` = `ℓ ⊗ u^j z ↦ ℓ ⊗ u^j φ(z)` (`ℓ` defined over `𝔽_p`) | commutes | clause added (F01) |
| planned (v), degenerate target | `R′ = k = R/𝔪`, `w′ = 0` (a nonunit; `k` is `0`-adically complete), `f(w) = 0 ∈ w′R′` | `G′_j` = points of `G_k(k)` trivial modulo `0`, i.e. `{e}`; `(w′^j)/(w′^(j+i)) = 0`; both routes give `0` | commutes | — |
| planned (v), hypothesis `f` local | `R = k[[w, s]]`, `R′ = k((s))[[w]]`, `f` the inclusion | `f(w) = w ∈ wR′`, but `s` becomes a unit, so `f` is not local; the closed point of `Spec R′` lies over the prime `(w)`, so `e′` lies over the identity at `(w)`, not over `e`, and the route's map `O_(G,e) → O_(G′,e′)` is a composite through a localisation | the route uses locality; every use (2.8: `φ^d`) is local | kept as stated |
| planned (v), `f(w) ∈ w′R′` | `R = R′ = ℤ_p`, `w = p`, `w′ = p²`, `f = id` | `f(p) = p ∉ p²ℤ_p`; `G_1 = 1 + pℤ_p` is not in `G′_1 = 1 + p²ℤ_p` | hypothesis needed | stated |
| 2.8(a) route | `𝔾_m`, `q = p`, `d = 1`, `j = 1`; constant `ℤ/2` | `x/φ(x) ≡ 1 + u(z − φ(z))`, which equals `1 ⊗ φ` on `k̄`; `Lie(ℤ/2) = 0`, all `level_j = 0` for `j ≥ 1` | consistent with (v) | route rewritten |
| 2.8(a) route, `φ^d` `O`-linear | `q = 4`, `e = 2`, `d = 1` (not a multiple of `e`) | `φ(α) = α² ≠ α` on `𝔽_4 ⊂ O`, so `φ` is not `O`-linear and the base change of `G ×_O R` along it is not `G ×_O R` | `d` a multiple of `e` needed, as stated | — |
| 2.8 new Check (twisted identification) | `𝔾_a/𝔽_2[[u]]`, `d = 1`, `α³ = 1`, `α ∉ 𝔽_2` | `φ = (·)²` on `𝔽_4`; `φ(α⁻¹) = α⁻² = α`; `α·φ(α⁻¹z) = α²φ(z)`; at `z = 1`: `α² = α + 1 ≠ 1` | Check true; it separates the twisted group isomorphism from the one in (v) | Check added |
| 3.4(d): `Pair(w)` good | `T` good, `w` regular | `Pair(w) = T ⊕ Tω` free of rank 2, hence finite projective and flat; §1.2(a) gives weakly complete and `p` regular | good test ring | statement and route (F02) |
| 3.4(d): `F[ε]` good | `F` the fibre (good) | `F[ε] = F ⊕ Fε` free of rank 2; §1.2(a) covers the dual numbers explicitly | good test ring | statement and route (F02) |
| 3.4(d), degenerate | `T = 0` | `Pair(0) = 0`, `F = 0`, `F[ε] = 0`; `p` regular on `0` vacuously | no counterexample | — |
| 2.2(d) via `isCompleteFiltration_pow_smul_top` | `R = ℤ_3`, `w = 3`; `R = 𝔽_p[t]_(t)`, `w = t` | `(3)ⁿ • ⊤ = 3ⁿℤ_3`, complete (`IsAdicComplete` holds); for `𝔽_p[t]_(t)` the hypothesis `IsAdicComplete` fails (`Σ tⁿ` has no limit) | instance hypothesis = "w-adically complete" | cited (C01) |
| C02 wording | Part VI design §3.7 opening: "tail vector of depth `j`" = every coordinate in `tail(n, j)` of §3.6 | our "tail vectors of order `j`" has the same coordinates `tail(n, j)` | same notion | contract says so |
| 3.9 needs (N01) | the route's inputs | 3.4(c) (eventual), 3.6(a) (picture with `γ_v`), 3.5 (estimates), 3.7; the Check uses 2.2(e) | all earlier than 3.9; no cycle (section check 0) | Needs completed |

## Ownership

- The naturality of clause (v) belongs to the planned section of NeronModelsAndSemistableAbelianVarieties.
  That roadmap is on main, and its Layer 2 is the one the `gaps` entry names. A text on congruence
  filtrations would state it in this generality: any smooth separated group, not assumed affine or
  commutative, along any local homomorphism. Tau Ceti's affine API (Algebra/AlgebraicGroup/CongruenceSubgroup)
  has `congruenceSubgroup_le_comap_mapValue` (congruence subgroups go to congruence subgroups) and the
  explicit `congruenceCotangentHom`. It has no naturality of the cotangent isomorphism, and it covers
  affine groups only. NeronModelsAndSemistableAbelianVarieties on main states no congruence filtration
  of a general smooth group. So the clause stays planned there.
- I added no other statement or ownership.

## Notes for the maintainer

- The planned addition's text grows by clause (v). The package must write the unit with (i)–(v).
- CrystalsAndSyntomicWindows (Part I) does not list this roadmap as a consumer of §1.2(a) in its
  design's Downstream consumers. A later revision of Part I may add the line. Nothing in this package
  can change it.
- The review asks the author whether TransferToTheTorus §1.1 is the id its design will give the
  section on families. TransferToTheTorus still has only a filed text and a triage on board main (no
  design), so the expected id `§1.1` stays. Its filed §1(a) defines families as 1.1(g) uses them.
- No name or id that another roadmap cites changed. The plan target names are unchanged.

## Beyond the filed text

- Clause (v) of the planned addition (naturality of the graded isomorphisms), with its route.
- In 3.4(d): the explicit clauses that `Pair(w)` and `F[ε]` are good test rings. The filed text
  presupposes both: "its probe", and a Frobenius lift of `F[ε]`.
- The citation of `TauCeti.isCompleteFiltration_pow_smul_top` in the route of 2.2(d).
- A Check in 2.8 (the twisted identification), with the plan test `twisted_identification`.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1, Needs: the addition to NeronModelsAndSemistableAbelianVarieties | planned section at the end of the contract for NeronModelsAndSemistableAbelianVarieties; plan `gaps` entry | same: clauses (i)–(iv) and the route as filed. Clause (v) is added beside them (F01) and is beyond the filed text. |
| "Owned elsewhere": Part I §2(a), finite projective algebras over test rings | Layer 3 Dependencies (3.4), Scope and ownership, contract, plan | cited: CrystalsAndSyntomicWindows §1.2(a) (F02). The filed citation was missing from the design and is now carried. The cited section states the filed content, for every `p`, and in particular for the dual numbers. |
| "Owned elsewhere": Part VI tails (§6), tail sides and the tail hypothesis (§7(a)) | Layer 3 Dependencies (3.7), contract | same. Tail vectors, which the filed text does not place, are now cited to the opening of Part VI §3.7 (C02). |
| §2(d) First-order realisation and completeness | 2.2(d) | statement same. Its route now cites `TauCeti.isCompleteFiltration_pow_smul_top` (C01). |
| §4(d) Tubes | 3.4(d) | reworded. The statement now says outright that `Pair(w)` is a good test ring (what "its probe" requires) and that `F[ε]` is one. The route cites Part I §2(a) (F02). Nothing filed was dropped. |
