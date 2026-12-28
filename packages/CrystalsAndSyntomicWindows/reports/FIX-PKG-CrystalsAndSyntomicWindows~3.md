# FIX-PKG-CrystalsAndSyntomicWindows~3

One review (REV-PKG-CrystalsAndSyntomicWindows~2, verdict needs_changes): four findings F01–F04 (its
adversarial table also calls them R01–R04) and one small correction (C01). Its "For the human
reviewers" section lists no finding, and nothing was changed for it. Also cleared: one gate failure
(the id of the Jouanolou unit). Changed files: `packages/CrystalsAndSyntomicWindows/README.md`,
`packages/CrystalsAndSyntomicWindows/additions.json` and
`packages/CrystalsAndSyntomicWindows/additions/jouanolou-device.md`. Unchanged: `Suggested.lean`,
`metadata.toml`, `sources.toml` and `design/plan.json`.

## F01 (P2) — applied

1.1(j), route of the order bound: "each `y_k` is obtained … by sums and at most `k` multiplications"
→ "at most `k + 1` multiplications". The truncation is now written `Σ_{k<n} p^k y_k`, and the
sentence notes "`k + 1 ≤ n` for every retained index", so the bound `−c·n` stands. This also corrects
the same slip in the filed route of §1(j) (see Filed text).

Evidence. OAI26lib at commit 25d68c0,
`NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer/WeakCompletion.lean`:
- `Growth` asks for `Deg S s (n+1) (x n)` (OAI26lib extraction of that file, lines 173–174).
- `Digits.cut_deg` gives degree `n` for `Σ_{i<n} p^i x_i` (lines 273–276).

The supplier the README cites, AbelianDualityAndLiftingPartII §1.1(a) (board design), also defines
linear growth with "products of at most `n + 1` elements of `s`". The review's counterexample holds:
with `x = T`, `A = ℤ[T, T⁻¹]` and `S = ℤ`, the old wording forces `y_0 ∈ ℤ`.

Pattern: 1.6 already says `m + 1`. 1.1(c), line 169 (`P_j` of degree at most `c(j + 1)`), agrees.
1.1(c)'s Check "degree `m` at `p`-adic order `m`" is within `m + 1`. No other occurrence.

## F02 (P2) — applied

"From Mathlib", `surjective_of_mkQ_comp_surjective`: "(an additive map from an `I`-adically complete
module to an `I`-adically separated one, onto modulo `I`, is onto)" → "(for an ideal `I` of a ring
`B`, a `B`-linear map from an `I`-adically precomplete `B`-module to an `I`-adically separated one,
onto modulo `I`, is onto; in 1.1(g) `B = ℤ`, `I = pℤ`, and additive maps are `ℤ`-linear)".

Evidence. At the pin, `Mathlib/RingTheory/AdicCompletion/Functoriality.lean:446` takes
`[IsPrecomplete I M] [IsHausdorff I N] {f : M →ₗ[R] N}`, with `R` a `CommRing` and `I : Ideal R`
(line 32). The review's counterexample is right. On `k⟦t⟧` with `I = (t)`, take the constant-term
projection. It is additive and onto modulo `t`, but its image `k` misses `t`.

The use in 1.1(g) is unchanged. There `B = ℤ` and `I = pℤ`, and an additive map is `ℤ`-linear.
The README has no other description of this declaration. `design/README.md` has the same sentence,
but it is not among the files this round may edit.

## F03 (P2) — applied

1.5, route. Two changes:
- Added at the start: "If `R = 0`, `K(a)` and every `R`-module are `0`, and the classes of the box
  monomials form a basis; so let `R ≠ 0`."
- Replaced the sentence on distinct leading monomials. A product `q·g_i` with `q ≠ 0` has leading
  monomial `lm(q)·x_i^p`, since `g_i` has leading coefficient `1`. If `L_i` or `L_j` is `0`, the
  S-polynomial is `0` or one such product, and its remainder is `0`. If both are nonzero, the
  exponent argument gives distinct leading monomials, so neither leading term cancels and the
  remainder is `0`.

Evidence. Tau Ceti `MonomialOrder.IsRemainder` (`TauCeti/RingTheory/MvPolynomial/Groebner/Basic.lean:93`)
takes degrees in `WithBot`, with `deg 0 = ⊥`. So a representation with a zero summand meets the
degree condition, and `0` has remainder `0`. Mathlib's `sPolynomial`
(`Mathlib/RingTheory/MvPolynomial/MonomialOrder.lean:1167`) equals `x_j^p g_i − x_i^p g_j` when the
leading coefficients are `1`. Over `R = 0` every `g_i` is `0`, and the pinned criterion asks for a
unit leading coefficient only of a nonzero `g` (`Buchberger.lean:272`). The Lean statement keeps its
generality, the zero ring included.

## F04 (P2) — applied

Two Checks now fix a nonzero ring:
- 1.1(k), second Check: "for `j = 0` the constant `g = 1` …" → "for `j = 0` and `n = 1`, where
  `W_1 = k` and `G_c/p = k[T, T⁻¹]`, the constant `g = 1` …". Added: at `n = 0` every group is `0`
  and (ii) holds for every `j`.
- 1.5, second Check: now uses `R = ℤ`, so `K(a) = ℤ[x]`, where `1` and `x` are independent and a
  free `ℤ`-module of rank one has no two independent elements. Added: over `R = 0` the statement
  holds for every `p`.

Both theorems keep their generality.

Pattern: I searched every Check in the README for a negative claim (`≠`, "not", "no lift", "fails").
The other Checks fix a nonzero ring or field explicitly: `k((T))`, `W`, `ℤ_p`, `ℤ`, `ℤ/9`, `𝔽_5`,
`𝔽_p`, `S = 𝔽̄_p[w]/(w^p)`. The Check of 2.3(h) already treats `R = 0` and `n = 0`. No other
occurrence.

## Other small corrections

- C01 (two adders of a SchemeAndStackFoundations Layer 4 id): this is a remark and decides nothing
  here. The unit is now 4.27 (see Gate failure). The overlap report lists other adders of 4.27:
  pull request 7915 and the packages DivisorClassesOnSurfacesOverFiniteFieldsPartII,
  ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII and
  TwistedBundlesAndHermitianPencilsPartV. Whichever merges second renumbers its addition and its
  citations. No further edit.

## Gate failure: additions.json jouanolou-device — cleared

Main (313d6b9) now ends SchemeAndStackFoundations Layer 4 with `### 4.26 Ideal sheaves monomial
along a strict normal crossings support`, so the unit moves to 4.27, the id the worker gives it.
- `additions.json`: `"id": "4.26"` → `"4.27"`.
- `additions/jouanolou-device.md`: the heading is now `### 4.27 Jouanolou's device: …`. The body is
  unchanged.
- README: every citation now reads `SchemeAndStackFoundations §4.27` or `§§0.14 and 4.27`. That is
  1.2(i) statement and route, the Dependencies of Layer 1 (two lines), Scope and ownership, and
  "From TauCetiRoadmap.SchemeAndStackFoundations".

Main's Layer 4 mentions "4.28" only after a source's key (de Jong 1996), so no id is skipped. Before
renumbering, I checked that nothing else states the device:
- Main: `roadmaps grep` finds only a mention in SchemeKTheoryOperations, of a route it does not use.
- Open heads and board packages: nothing states it. Their other "Jouanolou" hits are Bertini and
  resultants.

## Checks

- `lake env lean packages/CrystalsAndSyntomicWindows/Suggested.lean` (from the content checkout):
  exit 0, one line, `Suggested.lean:58:8: warning: declaration uses 'sorry'`. The file is unchanged.
- `#check @…` for `boxIdeal`, `BoxAlgebra` and `exists_basis_boxMonomials`, in one scratch copy
  elaborated once. All three keep `[CommRing R]` and `[Fintype I]`; the theorem keeps `1 < p`, the
  unrestricted `a : I → I → R` and the basis indexed by `I → Fin p`. This matches 1.5. Nothing
  changed.
- Dependency check (`gate --depcheck … --movable`): `depcheck: 163 roadmaps, 1038 edges, 0 problem(s)`.
  No UPWARD, CYCLE or moved line.
- Section check (`gate --sections`):
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)`
  and
  `sections: 0 finding(s) against 313d6b98f063 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- `roadmaps resolve`: the same three leads as before, AbelianDualityAndLiftingPartII (line 58),
  AbelianDualityAndLifting (line 73) and NeronModelsAndHeights (line 93). These are board-only
  suppliers whose designs carry the cited ids. Lean names found nowhere: none.
- Full gate, simulated in a throwaway clone of content at 313d6b9. The unit was inserted as 4.27 at
  the end of SchemeAndStackFoundations Layer 4, after 4.26 and before its `### Examples`. The
  package's README, `Suggested.lean` and `metadata.toml` were placed under
  `TauCetiRoadmap/CrystalsAndSyntomicWindows/`, and the gate was run with
  `--base 313d6b9 --supplier-gaps add`. It exited 0, and every counter was 0, including
  `outside-folder=0`, `gaps=0` and `section-check=0`: "OK". The clone was deleted afterwards.

## Adversarial pass (changed statements)

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(j) route, growth degree | `A = ℤ[T,T⁻¹]`, `S = ℤ`, `x = T`, `s = {T}` | old: `y_0` of degree 0, so `y_0 ∈ ℤ`, `≠ T`; new: `y_0 = T` of degree 1, truncation at `n = 1` is `T` of degree `1 ≤ 1` | old false, new right | F01 |
| 1.1(j) order bound, `ι_∞` | `x = 1/(1−pT) = Σ p^k T^k`, `y_k = T^k` (k multiplications ≤ k+1), `f = ι_∞`, `c = 1` | truncation at `n`: `Σ_{k<n} p^k T^(−k)`, lowest index `−(n−1) ≥ −n` | bound holds | none |
| 1.1(j) at `n = 0` | any `x` | truncation `0`, congruent to `x` modulo `p⁰ = 1`; bound `0`, satisfied | consistent | none |
| From Mathlib, adic surjectivity | constant-term map on `k⟦t⟧`, `I = (t)` | composite onto `k`; image `k ∌ t`; `f(t·1) = 0 ≠ t = t·f(1)` | additive version false; linear needed | F02 |
| same, the use in 1.1(g) | `A = W(𝔽̄_p)`, `f = φ_W`, `d = 1`, `B = ℤ`, `I = pℤ` | modulo `p`, `x ↦ x − x^(1/p)` is onto `𝔽̄_p` (algebraically closed); `W` complete and separated | onto, as stated | none |
| 1.5 route, `R = 0` | `R = 0`, any `I`, `p` | `K(a) = 0`, `(I → Fin p) →₀ 0 = 0`, basis exists | handled first | F03 |
| 1.5 route, both `L` zero | `R = ℤ`, `p = 2`, two variables, `a = 0` | `S = x₂²x₁² − x₁²x₂² = 0`; remainder `0` | zero branch | F03 |
| 1.5 route, one `L` zero | `a_21 = 1`, others `0`: `g_1 = x₁²`, `g_2 = x₂² − x₁` | `L_2 g_1 − L_1 g_2 = x₁·x₁² = x₁³`; `deg x₁ + deg g_1 = deg x₁³` | single product, remainder `0` | F03 |
| 1.5 route, both nonzero | `a = [[0,1],[1,0]]` | `x₁ g_1 − x₂ g_2 = x₁³ − x₂³`; leading monomials `x₁³ ≠ x₂³` | no cancellation, remainder `0` | none |
| 1.1(k)(ii) Check | `j = 0`, `n = 1` versus `n = 0` | `n = 1`: `g = 1 ≠ 0` in `k[T,T⁻¹]`, `ι_v(1) = 1` in tail of order 0; `n = 0`: `g = 1 = 0` | counterexample needs `n ≥ 1` | F04 |
| 1.1(k)(ii), `j = 1`, `n = 1` | `g` with both images in tail of order 1 | `g ∈ T·k[T] ∩ T⁻¹·k[T⁻¹] = 0` | statement holds | none |
| 1.5 Check `p = 1` | `R = ℤ` versus `R = 0`, `a = 1` | `ℤ[x]` has independent `1, x`, while `ℤ` has no two independent elements; `0[x] = 0` has a singleton basis | needs `R ≠ 0` | F04 |
| addition 4.27 (renumbered only) | id on main; `ℙ¹_A` with `x_0, x_1` | Layer 4 ends at 4.26; "4.28" on main only after a source key. Torsor `λ_0x_0 + λ_1x_1 = 1`, fibres `𝔸¹` | id free, statement unchanged | gate |

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2(i) | SchemeAndStackFoundations §4.27 | this package's addition (unit at the end of Layer 4) | yes: an affine torsor under a vector bundle, through which every map from an affine scheme factors | renumbered from 4.26 |
| 1.2(j) | SchemeAndStackFoundations §4.27 | this package's addition | yes, as above | renumbered |
| 1.2(j) | SchemeAndStackFoundations §0.14 | main, line 1445 | yes: lifting of smooth algebras along henselian pairs | unchanged |
| addition 4.27 | SchemeAndStackFoundations §0.1 | main, line 139 | yes: quasi-coherent algebras | unchanged |
| addition 4.27 | SchemeAndStackFoundations §0.2 | main, line 196 | yes: relative spectra, affine morphisms | unchanged |
| addition 4.27 | SchemeAndStackFoundations §2.3 | main, line 4853 | yes: torsor classes and the first cohomology | unchanged |
| addition 4.27 | SchemeAndStackFoundations §2.6 | main, line 5004 | yes: quasi-coherent cohomology on affines | unchanged |
| 1.1(j) | AbelianDualityAndLiftingPartII §1.1(a) (through the Dependencies) | board design | yes: linear growth with at most `n + 1` factors, weak completion | route now agrees with it |

1.5 cites only Mathlib and Tau Ceti. Both declarations were opened at the pin, as above.

## For the maintainer

- The Jouanolou unit now carries 4.27. Other adders of SchemeAndStackFoundations 4.27 are pull
  request 7915 and four board packages (C01). The second to merge renumbers.
- No Lean name changed, and no id of this roadmap changed.
- `design/README.md` still has the old F02 wording ("an additive map from an `I`-adically complete
  module …"). The design is not among the files a package repair edits.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1(j), its route (in §1 Route) | 1.1(j) | corrected: F01 (also R01). Filed: "each y_k is obtained from elements of S by sums and at most k multiplications by elements of s"; now "at most `k + 1` multiplications", the truncation having at most `n`. The statement of (j) is the same. |
| §1(k) | 1.1(k) | same statement; only a Check beyond the filed text changed (F04) |
| §2(i) | 1.2(i) | same statement; Jouanolou's device cited at SchemeAndStackFoundations §4.27, the id the unit takes now that main has 4.26 (filed: "SchemeAndStackFoundations §4.1", moved at packaging) |
| §4(c) the box basis | 1.5 | same statement. The changed route (F03) is the README's own Gröbner route, beyond the filed text. The filed normal-form route is still named as the formal library's. One Check beyond the filed text changed (F04). |
