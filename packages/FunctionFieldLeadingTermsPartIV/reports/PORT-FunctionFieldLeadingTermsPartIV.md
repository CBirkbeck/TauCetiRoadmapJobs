# PORT-FunctionFieldLeadingTermsPartIV — report

Branch `roadmap/function-field-leading-terms-part-iv`, head `17cf8a35b` ("FunctionFieldLeadingTermsPartIV:
roadmap (README, Suggested.lean, metadata)"), on top of `c61b03e` (the supplier additions DeligneWeightsAndPurity
§4.8 and SchemeAndStackFoundations §2.27, already applied by the worker; the port changed nothing outside
`TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/`).

## Build and gate

- Build: `lake build TauCetiRoadmap.FunctionFieldLeadingTermsPartIV.Suggested` → `Build completed successfully
  (8154 jobs).` Warnings: 6, all "declaration uses `sorry`" (lines 182, 206, 220, 230, 253, 272: the six
  theorems). No other warning, no error.
- Gate (on the commit):

```text
gate FunctionFieldLeadingTermsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

  (The first run, before the commit, failed only on `dirty=1`, the uncommitted folder.)

## Draft pull request body

FunctionFieldLeadingTermsPartIV is the last part of FunctionFieldLeadingTerms. Its end goal is the theorem of
Birch and Swinnerton-Dyer over global function fields (for an abelian variety over the function field of a
curve over a finite field, `Ш` is finite and the L-function at `s = 1` has the order and leading coefficient
of the rank and leading-coefficient formula), which DivisorClassesOnSurfacesOverFiniteFields states given
named inputs; this part writes the route of one of them, that the formula follows once one primary part of
`Ш` is finite. It turns the incomplete L-function of an abelian scheme over a window into an Euler product
that converges near `0` and a rational function of `q^(1−s)` whose leading term at `s = 1` is `a·(log p)^r`;
it proves that the leading coefficient over the torus `𝕋_p` is positive, by point counts of the total space,
two main terms from Weil's theorems in the arithmetic normalisation with the degree-one term of the Picard
variety, and bounded ghost components; it deduces the formula from one finite primary part over every base
through the transfer class (and independently from the theorem of Kato and Trihan); and it compares its
objects with the statement file of DivisorClassesOnSurfacesOverFiniteFields. `Suggested.lean` states the six
headlines statable at the pins (the incomplete Euler product, the continuation and leading term of a germ,
positivity after removing a positive factor, two main terms, the sign over the torus); the formula itself
needs local polynomials of an abelian variety, which the pins do not carry, and the docstring says so.

## Roadmaps this one depends on that are still pull requests

DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII, NeronModelsAndHeights, NeronModelsAndHeightsPartII,
AbelianDualityAndLifting, FunctionFieldLeadingTerms (all on `*Needs:*` lines, all earlier in the merge order),
and RankGapsOnThickCrosses: the section of SchemeAndStackFoundations Layer 2 on Godement cochains on the small
étale site, which 5.12 and the applied unit SchemeAndStackFoundations §2.27 cite by title, exists only at the
head of the RankGapsOnThickCrosses pull request (as SchemeAndStackFoundations §2.28 there). The
HeightsRationalPointsAndObstructions section on the Néron–Tate pairing over the function field of a curve by
Néron models, named in the prose of 5.12 (d) and in the supplier contracts, exists only at the head of the
NeronModelsAndHeightsPartII pull request (as HeightsRationalPointsAndObstructions §1.20), which is already a
dependency.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form: six headline theorems with `sorry`, thirteen
definitions with real bodies needed to state them, no sorry'd data, no `set_option`, no padding, specific
imports. The port renamed the five section comments to the README's layer titles (`## Layer 1: The internal
statement`, `## Layer 2: Euler products and rational continuation`, `## Layer 3: The sign over the torus`, and
two `## Conventions: …` blocks for the restated definitions); no declaration changed.

`#check @name` for all 19 declarations (appended temporarily to the file, elaborated once with the build
command, then removed): every elaborated type keeps its binders and matches its README statement
(`incomplete_euler_product`: `[Finite k]`, `[CharP k p]`, `SmoothOfRelativeDimension 1 π`, `IsProjective π`,
`GeometricallyConnected π`, `IsOpenImmersion j`, `Nonempty U`, `IsHProjective`, the fitted polynomials of the
fibres; `two_main_terms`: `[Finite k]`, `IsProjective π`, `SmoothOfRelativeDimension (d + 1) π`,
`GeometricallyConnected π`, the `k`-point; `sign_on_torus`: (R₀) over `ZMod p`, `IsHProjective`,
`SmoothOfRelativeDimension d`; the three analytic theorems with `1 < p`, `0 < e`, degrees positive and divisible
by `e`, constant terms `1`). Nothing changed.

## Supplier replacements and duplication removals

- No duplication removal. Sweep by object (roadmaps on main and the open heads, `roadmaps grep`): the
  incomplete Euler product, germs and contraction, positivity under bounded ghost components, two main terms,
  the degree-one correction, `KT(f)`, the torus and transfer classes, the leading term `a·(log p)^r`. The only
  neighbour is FunctionFieldLeadingTerms §4.23, the incomplete L-function of an abelian scheme over a scheme of
  finite type as a formal `ℓ`-adic series with its ghost components and rationality; 2.3 is the convergence of
  the complex Euler product near `0` to a given L-fraction, a different statement that uses the same ghost
  identity. "Transfer class" hits elsewhere are endoscopic transfer (unrelated). The first clause of 2.3 (a)
  also follows from SieveMethodsAndPrimePatterns §5.4, as the README says; 2.3 (a) is a filed statement and its
  second clause is not in §5.4.
- Ownership against open work was checked with `roadmaps grep` over main and the open roadmap pull requests
  at their heads, and by reading the sibling checkouts that hold the objects in question
  (DivisorClassesOnSurfacesOverFiniteFields §10.4, NeronModelsAndHeightsPartII §§2.2 and 2.8 and its
  `Suggested.lean`, FunctionFieldLeadingTerms §4.23 and its `Suggested.lean`, the SchemeAndStackFoundations
  README at the RankGapsOnThickCrosses head, CrystalsAndSyntomicWindowsPartVII on families over windows); the
  other suppliers' cited sections were resolved by the section check. No declaration of
  `Suggested.lean` has the fully qualified name of a declaration in another roadmap: `ghost`, `IsLead`,
  `pointOver`, `IsFittedToCounts`, `IsHProjective` and `ResolutionByProjectiveModifications` restate, in this
  roadmap's namespace, definitions of FunctionFieldLeadingTerms, NeronModelsAndHeightsPartII and
  ResolutionInPositiveCharacteristic (bodies compared: the last two are identical; `IsFittedToCounts` and
  `pointOver` take `[CommRing k]` where NeronModelsAndHeightsPartII has `[Field k]`, as the docstring says),
  because a roadmap's Lean file imports no other roadmap's.
- Ownership: `KT(f)`, the torus class and the transfer class (4.16, 4.17) are owned here; the
  FunctionFieldLeadingTermsPartIII board package (not in the repository) states the torus case again, and
  TransferToTheTorus (a board target with no text) is named as the home of the transfer's proof.
- Supplier citations: the two supplier additions are now cited by their ids on the `*Needs:*` lines
  (`DeligneWeightsAndPurity §§4.3 and 4.8` in 3.8; `SchemeAndStackFoundations §2.27` in 5.12), the review's C04.
- NeronModelsAndHeightsPartII §2.8 is no longer cited by 5.12 (f) (review C03): §2.8 compares local
  polynomials with the factor of ArithmeticGaloisRepresentations §6.3 and is stated given the class of the
  dual; 5.12 (f) only needs that the statement file's local polynomials and those of §2.2 (b) are the same
  determinant `det(1 − (t/q_v)σ)` on inertia invariants, which the step now says. Removed from 5.12 (f), its
  `*Needs:*` line, the Layer 5 Dependencies, Scope and ownership and the supplier contract.

## Changes made in the port

- Summary rewritten as the overview (663 → about 500 words of prose): end goal and chain in the first two
  sentences, four headline theorems with their hypotheses (the Euler-product bullet now says that `P_v` is the
  reversed Frobenius polynomial of the fibre and that the order `r` is `≥ 0`, as 2.3 and 2.5 (c) require), and
  five neighbours with what passes between them.
- Review C01: the second example of the first Check of 2.3 reads "For `U = 𝔾_m ⊂ Y = 𝔸¹` (`d = 0`)".
- Review N01: "The filed statement of `§7`" → "The statement the family cites as `§7`"; the sentence naming
  the board's labels *Addition 1* and *Addition 2* removed (no roadmap uses them).
- Review C02 was already applied in the package; N02 (Lean lines over 100 characters) too (none now).
- 5.12 (d): the HeightsRationalPointsAndObstructions section is named by the title it has (the Néron–Tate
  pairing over the function field of a curve by Néron models), and the supplier contract lists it.
- 5.12 (h): "SchemeAndStackFoundations §2.27 adds" → "states".

## Unresolved

- Review C06: the title of the applied unit SchemeAndStackFoundations §2.27 ("Naturality of the Godement
  comparison on the Zariski and small étale sites") still promises étale naturality, which the unit cites
  rather than proves. The port edits no other folder; a later revision of that roadmap can retitle it.
- Review C05 / the overlap report: SchemeAndStackFoundations §2.27 is also taken by other open pull requests
  (#7685, #8268, #8864) and board packages for other subjects. The second to merge renumbers its addition and
  its citations. The citation in 5.12 follows the id the worker gave the unit.
- AbelianDualityAndLiftingPartII (§§1.2 (d), (e), 2.3 (c), 3.5 (e)), FunctionFieldLeadingTermsPartIII (§3.10)
  and TransferToTheTorus are named in 5.14, the Downstream consumers and Scope and ownership, carried as filed;
  none is on main or in an open pull request, so these citations cannot be resolved now. None is on a
  `*Needs:*` line.
- KT03 (paywalled) was not read.

## Checks

Dependency check:

```text
depcheck: 167 roadmaps, 1147 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); AbelianDualityAndLifting (#9810 at f3fbafb); NeronModelsAndHeights (#9780 at 5ba7b08); NeronModelsAndHeightsPartII (#9835 at 51799b8); FunctionFieldLeadingTerms (#9842 at 8ed44a0); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 10d011f5fe4c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver (`roadmaps resolve`, main 505ae44 and 484 open heads): DeligneWeightsAndPurity §4.8 (in this
branch, the applied unit), AbelianDualityAndLiftingPartII §1.2 and FunctionFieldLeadingTermsPartIII §3.10 (see
Unresolved). No Lean name found nowhere.

## Adversarial pass

Values computed in this port. `E` is an elliptic curve over `𝔽_p` with `#E(𝔽_p) = N₀ = p + 1 − a` and Weil
numbers `α`, `β` (`αβ = p`); where a number is needed, `E : y² + y = x³` over `𝔽₂` (`N₀ = 3`, `a = 0`,
`α² = β² = −2`).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Frobenius | `ℙ¹_k`; `𝔾_m/𝔽₂`, `ℓ = 3` | `ℙ¹`: `f^*` is `1` on `H⁰`, `1/q` on `H²`; alternating trace `1 + 1/q = (q + 1)/q = #ℙ¹(k)/q`; geometric Frobenius gives `1 + q`. `𝔾_m`: `H¹(Y, μ_(3^n)) = Ω[T, T⁻¹]^×/3^n = ℤ/3^n`, class of `T` fixed; on the untwisted group `f^*` is the inverse of its action `ζ ↦ ζ²` on `μ`, so `1/2`; `abs² = 1/4 ≠ 2^(−1)` | purity only for smooth projective, as written | none |
| Conventions, Normalisations | constant `E` over `ℙ¹`, `p = 2`, `a = 1` | `N₀ = 2`; `L(1) = p/N₀² = 1/2`; formula `1·1·2¹·1/2² = 1/2` | agree | none |
| 1.1 (c) `Leading` | `L = s − 1`; `L ≡ 1` | `(s − 1)/(s − 1)⁰ → 0`, so no `(0, a)` with `a ≠ 0`; `(1, 1)` holds; `L ≡ 1`: `(0, 1)` | uniqueness of `(r, a)` | none |
| 1.1 (f) regulator factor | `deg B = 2`, `A(K)/tors = ℤx`, `h(x, y) = 2` | `|det(log p·2)| = 2 log p`; with `log q`: `4 log p`; leading term of `(1 − X², 1)` continued with `e = 2`: `2 log p` | `log p` consistent with 2.5 | none |
| 1.1 (g), (j), Checks | `A = 0`; constant `E` over `ℙ¹` | `A = 0`: formula `1·1/(1·1)·q⁰·1 = 1`, `L ≡ 1`. `E`: `den(1) = (1 − a + p)(1 − a/p + 1/p) = N₀·N₀/p`, `L(1) = p/N₀²`; `P_v(q_v^(1−s)) = (1 − α^e p^(−es))(1 − β^e p^(−es))` since `p/α = β` | agree | none |
| 5.12 (f), local polynomials (changed sentence) | `E ⊗ K` at a place of degree `e` | geometric Frobenius on `H¹` has eigenvalues `α^e`, `β^e`; `det(1 − (t/p^e)σ) = (1 − t/β^e)(1 − t/α^e)` (as `α^eβ^e = p^e`) `= P_v(t)` of 1.1, Checks | the statement file's determinant and §2.2 (b)'s are the same expression; §2.8 not needed | NeronModelsAndHeightsPartII §2.8 dropped |
| 1.2 | `A = 0`; `ℓ = p` | all primary parts `0`; `Claim(0)` as in 1.1 | holds | none |
| 2.3 (a) | `𝔸¹` over `𝔽_(p^n)`; `𝔾_m ⊂ 𝔸¹` over `𝔽_4` | `p^n ≤ 1·(p^n)¹`, while `C·p¹` fails at `n = 2`; `3 ≤ 4 ≤ 3 + 1·4⁰` with `d = 0` | holds; Check label fixed | C01 |
| 2.3 (b) | place `T² + T + 1` of `ℙ¹_(𝔽₂)` | ring maps `𝔽_4 → 𝔽_(2^n)`: `0, 2, 0` for `n = 1, 2, 3` | `deg v` exactly when `deg v ∣ n` | none |
| 2.3 (c), (d), `incomplete_euler_product` | `E × 𝕋_p`; `E/𝔽₂` at the place of degree 2, `z = 1/2` | trace sum `(p^n − 1)(α^n + β^n)/p^n = (α^n + β^n) − (α^(−n) + β^(−n))` = `gh_n` of `(1 − (a/p)X + X²/p, 1 − aX + pX²)`; product `Z(𝕋, z/α)Z(𝕋, z/β) = (1 − (a/p)z + z²/p)/(1 − az + pz²)`; degree-2 factor `(1 + z²/2)^(−2) = 64/81`, without the multiplicity `8/9` | holds; multiplicity `deg v` needed | none |
| 2.4 (a)–(d) | `(1, 1 − X)`, `(1 + X, 1)`, `(1 − X, 1)`, `(1 − 2X, 1)` | `gh_n`: `1`; `(−1)^(n−1)`; `−1`; `−2^n`. Leads `(−1, 1)`, `(0, 2)`, `(1, 1)`, `(0, −1)`; `1 − 2·0.9 = −0.8` | positivity fails exactly with unbounded ghosts | none |
| 2.4 (e), `lead_pos_of_bounded_ghost_add` | `F = (1 − 2X, 1)`, `G = (1, 1 − 2X)` | `gh_n(F) + gh_n(G) = 0`, `G(1) = −1`, lead of `F` `(0, −1)` | `G(1) > 0` needed | none |
| 2.5 (a) | `d = 2`, `Q = 1 + X + X²`, `ζ = −1` | `Q(z) + Q(−z) = 2 + 2z² = 2·(1 + X)(z²)` | holds | none |
| 2.5 (b), `continuation_of_germ` | `e = 2`, `F = (1, 1 − X²)`; `V` empty | uncontracted read in `z²`: `1/(1 − z⁴)`; contracted `(1, 1 − X)`: `1/(1 − z²) = F(z)`; empty `V`: product `1`, `(1, 1)` | contraction needed | none |
| 2.5 (c), `leading_of_germ` | `F = (1 − X², 1)`, `e = 2` | lead `(1, 2)` (`P = 1 + X`, `P(1) = 2`); `L′ = 1 − p^(2(1−s))`, `L′/(s − 1) → 2 log p = 2·(log p)¹` | holds; `a·(log p)^r ≠ 0` as `p > 1` | none |
| 3.6 (a)–(c) | `{1/2, 1/2}`; `E/𝔽_q`; `E × 𝕋_p`; `d = 0` | `1/4 − 0 ≤ 9/4`; `(q + 1 − a)/q − (1 − a/q) = 1/q ≤ 9/q`; `(p^n + 1 − a_n)(p^n − 1)/p^n − (p^n − 1)(1 − a_n/p^n) = (p^n − 1)/p^n ≤ 9`; `|1 − 1| = 0 ≤ 1/#k` | holds | none |
| 3.7 | `X = E/𝔽_p`; `X = ℙ¹` | eigenvalues of `f^*` on `H¹`: `1/α`, `1/β`; `−p^n(α^(−n) + β^(−n)) = −(β^n + α^n) = gh_n(1 − aX + pX², 1)`; `L(1) = N₀ > 0`; geometric `−p^n(α^n + β^n)`, size `p^(3n/2)`. `ℙ¹`: `H¹ = 0`, `L = (1, 1)` | arithmetic normalisation | none |
| 3.8 (a) semi, arith | `Spec Ω`; `ℙ¹_k` | one fixed point, trace `1`; `1 + 1/q` | holds | none |
| 3.8 (b), (c), `two_main_terms` | `ℙ¹ × ℙ¹` (`d = 1`); a curve (`d = 0`) | `(q^n + 1)²/q^n − q^n = 2 + q^(−n) ≤ 3 = dim H² + dim H⁴`; curve: `q^n + 1 − Σα_i^n − (q^n − Σα_i^n) = 1 = dim H²` | holds, `C` independent of `n` | none |
| 3.9, `sign_on_torus` | `E × 𝕋_p ⊂ E × ℙ¹`; `d = 0` | `gh_n(L) + gh_n(F) = (p^n − 1)a_n/p^n − a_n = −a_n/p^n`, `abs ≤ 2`; lead of `L`: `L(1) = (N₀/p)/N₀ = 1/p > 0`. `d = 0`: the fitted polynomial of a point is `1` (a root `α` would need `1 − α^n = 1` for all `n`, so `α = 0`, excluded by `P(0) ≠ 0`), `gh = 0`, lead `(0, 1)` | positive; removing `F` needed (`gh_n(L)` alone up to `2p^(n/2)`) | none |
| 4.16, 4.10 (e), (f) | constant `E` over the torus; zero family | local volume `(1 − 1/α)(1 − 1/β) = N₀/p`; `volume = p·(N₀/p)² = N₀²/p`; `lead(f, 1) = 1/p` = lead of the torus fraction; `u = (N₀/p)²`, `a/u = p/N₀²` = formula; zero family: `lead(f, 1) = 1`, `u = 1` | agree; forgetting `u` gives `1/p` | none |
| 4.10 (c) | `h(x, y) = 2`; `M = ℤ ⊕ ℤ/2` | `d = 2`, `r = (log p)¹·2`; torsion generator added: `h` vanishes on torsion, same determinant | holds | none |
| 4.17, 4.11 | zero triple; `A = 0` | zero family over every window satisfies `KT`; `Claim(0)` with formula `1` | holds | none |
| 5.12 (d), (e), (f) | `O(1)` on `ℙ¹_(𝔽_4)`; `L′ = 1 − p^(1−s)` | absolute degree `2`, degree `2 log 2 = log 4`; `Leading(L′, 1, log p)`, order `1` | normalisations agree | none |
| 5.15 Checks | nonsplit `I₅` | Frobenius `−1` on `ℤ/5`: fixed `{0}`, `c_v = 1`; orbits `{0}, {1, 4}, {2, 3}`: `3` | `c_v` counts fixed components | none |
| Lean `IsFittedToCounts` docstring | `E/k`, `#k = q`, `π` the Frobenius | roots `1/π`, `1/π̄`: `(1 − π^(−n))(1 − π̄^(−n)) = (q^n + 1 − π^n − π̄^n)/q^n = #E(k_n)/q^n`; polynomial `X² − (a/q)X + 1/q`, trace `a/q = −nextCoeff` | holds | none |
| Lean `sign_on_torus` docstring | `E` with `p + 1 − t` points | `L(1) = ((p + 1 − t)/p)/(p + 1 − t) = 1/p` | holds | none |
| Summary bullets | each against its section | Euler product: 2.3 (c), (d) (`P_v` the reversed Frobenius polynomial of the fibre, `n ≥ 1`); continuation: 2.5 (b), (c) (`r ≥ 0`); two main terms 3.8 (c) (`n ≥ 1`); sign 3.9 (c); formula 5.15 (a) and 4.10 (j); comparison 5.12 | same hypotheses | Summary rewritten |

## Filed text

The specification is board issue 45413 (`filed.md`): §§1–14 with the additions in §§8 and 12, the statuses,
and the end goal in "Why it matters for the library". No repair report has a `corrected:` row, so every
statement is carried as filed.

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 (a)–(l) | 1.1 (a)–(l) | reworded; (a), (b) carry the filed definitions and say they recall DivisorClassesOnSurfacesOverFiniteFields §10.4; (k) is stated as filed and noted to hold (AbelianDualityAndLifting §1.1, clause (a2)); status T1 (definitions) |
| §2 | 1.2 | same statement; status as filed (a statement, instance 4.10) |
| §3 (a)–(c) | 2.3 (a)–(c) | reworded; status as filed (T1 given the Frobenius-polynomial hypothesis); the route of (a) by Dedekind's independence of characters, the filed alternative through SieveMethodsAndPrimePatterns §5.4 kept |
| §4 (a)–(e) | 2.4 (a)–(e) | same |
| §5 (a)–(c) | 2.5 (a)–(c) | same; (b) gives the explicit contractions, as filed |
| §6 (a), (b) | 3.6 (a), (b) | same, constants included |
| §7 | 3.7 (a) | same |
| §8 (a), (b) and Addition 1 | 3.8 (a), (b); DeligneWeightsAndPurity §4.8 (applied unit) | same; Addition 1 is the applied unit, cited on the `*Needs:*` line of 3.8 by its id in this port |
| §9 (a), (b) | 3.9 (a), (b) | same; status kept (the instance proved in the collection's Lean development); "ResolutionInPositiveCharacteristic §3, in its consequence §4(g)" follows its text to §§8.1 and 9.4 (c) |
| §10 | 4.10 (a)–(i); 4.16, 4.17 | same six classes and steps; the objects filed as TransferToTheTorus §1 (a), (d)–(f) (`KT(f)`, the leading value, the transfer class) are stated in 4.16, 4.17, and those filed as its §1 (b), (c) (fractions, leads, `IsL`, families) cited: FunctionFieldLeadingTerms §§1.1, 1.3, 1.26 and 1.27 (TransferToTheTorus is not in the repository) |
| §11 | 4.11 | same |
| §12 (a)–(j) and Addition 2 | 5.12 (a)–(j); SchemeAndStackFoundations §2.27 (applied unit) | same givens, status T2 and outlines (c), (d), (h), (i); Addition 2: Zariski naturality and connecting maps and pullback on both sites stated in §2.27, the étale naturality cited: SchemeAndStackFoundations Layer 2, section on Godement cochains on the small étale site; (d) "a new HRPO §1.11a" follows its text to the HeightsRationalPointsAndObstructions section on the Néron–Tate pairing over the function field of a curve by Néron models (§1.20 at the head of the NeronModelsAndHeightsPartII pull request), named by title; (h) "ADL §1, Addition 8" follows to AbelianDualityAndLifting §1.1, clause (g); this port drops the NeronModelsAndHeightsPartII §2.8 citation from (f), which the filed (f) does not make |
| §13 | 5.13 | cited: DivisorClassesOnSurfacesOverFiniteFields §10.8; status kept |
| §14 | 5.14 | same correspondences; the filed ids of other roadmaps follow their texts (DIV-II §3 → DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3, DIV-III §9 → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1, Part III §10 → FunctionFieldLeadingTermsPartIII §3.10, ADL-II §§2(d), (e), 3(c), 5(e) → AbelianDualityAndLiftingPartII §§1.2 (d), (e), 2.3 (c), 3.5 (e)); the last two roadmaps are not in the repository |
| Why it matters (end goal) | Summary, first two sentences | reworded: the BSD formula over global function fields, stated in DivisorClassesOnSurfacesOverFiniteFields given named inputs, one of which this part writes |

## Beyond the filed text

- The general forms 2.3 (d), 2.5 (d), 3.6 (c), 3.7 (b), 3.8 (c), (d), 3.9 (c), 4.10 (j) and section 5.15 (the
  one-primary class from DivisorClassesOnSurfacesOverFiniteFields §10.7 (c), the theorem of Kato and Trihan),
  each beside the filed statement it generalises; 4.16 and 4.17 (stated here because TransferToTheTorus is not
  in the repository); the Checks, the Conventions witnesses and the six Lean theorems with their thirteen
  definitions. All from the accepted package.
- Added in this port: the rewritten Summary (no new claim: each bullet restates a section above with its
  hypotheses); the sentence of 5.12 (f) that the two notions of local polynomial are the same determinant on
  inertia invariants, which replaces the citation of NeronModelsAndHeightsPartII §2.8; the
  HeightsRationalPointsAndObstructions section on the Néron–Tate pairing listed in the supplier contracts.
- 5.15 states the one-primary class outright, while the filed text says that nothing in it asserts a class.
  The filed statements keep their conditional forms (1.2 a class, 4.10 given six classes); 5.15 is a separate
  added target resting on DivisorClassesOnSurfacesOverFiniteFields §10.7 (c), accepted by the package review.

## Doubts about the filed text

- None about the truth of a filed statement: every filed statement I instantiated holds (table above).
- Statuses "proved in the collection's Lean development" (3.9 (b), 4.10, 4.11, 5.13): I did not reopen OAI26lib
  in this port; the package review read the closed terms at commit 25d68c0 (`GmSign.functionBSD`,
  `KatoTrihan.functionBSD`, `TheoremA.functionBSD`, `birch_swinnerton_dyer`). The statuses stay as filed.
- Plain slips in the filed citations, followed to the texts they name (not new here): ResolutionInPositiveCharacteristic
  "§3", "§4(g)" (now §§8.1, 9.4 (c)); HeightsRationalPointsAndObstructions "§1.11a" (§1.20 at the head that adds
  it); TwistedBundlesAndHermitianPencils "§5" (§5.1).
- The filed §14 names AbelianDualityAndLiftingPartII, FunctionFieldLeadingTermsPartIII and TransferToTheTorus,
  which are not on main or in an open pull request; I could not open them. They are carried as filed, in the
  provenance list and the consumers, never on a `*Needs:*` line.


Pull request: #9893 (roadmap/function-field-leading-terms-part-iv at 17cf8a3)
