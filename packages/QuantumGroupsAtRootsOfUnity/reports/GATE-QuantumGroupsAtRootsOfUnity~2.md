# GATE-QuantumGroupsAtRootsOfUnity~2: answers to the human review of `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/`

One comment answers here: CBirkbeck's AI review of `16258cd` (2026-12-05T23:41:57Z). It makes ten
points, numbered in order: the finding F01 (H01), the small corrections C01–C03 (H02–H04), the four
notes for the human reviewers (H05–H08) and the two source misprints (H09–H10). Each was checked
against head `543489d`. The repairs are in commit `a18e1c1`, which changes only
`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`; `Suggested.lean` is unchanged. README line
numbers below are at `a18e1c1`.

## H01 (CBirkbeck) — applied

7.1 now owns the Kempf route's two unowned inputs as items of its own target:

- "Demazure modules" (README 960–983) states that each `V_(A,w)(λ) = U⁺_A v_(wλ)` has the
  `A`-basis `{G_λ(b) : b ∈ B_w(λ)}`. It also states `ẽᵢ`-stability,
  `B_w(λ) = ⋃_k f̃ᵢ^k B_(sᵢw)(λ) ∖ {0}`, the string property (Ryom-Hansen (3.5.1)–(3.5.4)) and the
  resulting rank-one `i`-filtrations (his Lemma 3.4). Its route consists of the three statements
  the review lists (his Lemmas 3.1–3.3), with inputs KacMoody, Part II 2.2, 3.2, 5.5 and 6.3–6.4.
- "Ampleness" (984–989) gives the source as Ryom-Hansen records it: (4.4.1) from Andersen–Wen,
  and §§1.6 and 3.7 for Andersen–Paradowski and Kaneda.

The Kempf route (955–959) cites these two items instead of "Kashiwara's refined Demazure character
formula, through the global basis of KacMoody, Part II 6.3–6.4". Contract (W) drops "and the global
basis gives the Demazure-module filtrations used for Kempf vanishing in 7.1" (1853). A new
KacMoody, Part II contract bullet (1837–1841) lists 2.2, 3.2 and 5.5 as consumed by 7.1. The 7.1
*Needs:* line, the Layer 7 Dependencies, the build guide (111), Scope (1676–1678, 1700–1701) and
References (Kashiwara 1993, Kaneda 2000) follow the change.

Details:

- The statement adds Kashiwara's Theorem 3.3.3 (the string property, Ryom-Hansen (3.5.4),
  `RyomHansen` lines 367–372) to the three statements the review names. Ryom-Hansen's
  Theorem 5.2 uses it, and the review's alternative ("each Demazure module is the `A`-span of the
  global basis elements it contains") does not include it.
- Kashiwara 1993 has no legal open copy (its Project Euclid landing page has no PDF). It is cited
  through Ryom-Hansen's restatement, which I read in full ("Numbering as cited by Ryom-Hansen").
- One point is left for the author. Ryom-Hansen §3.7 (`RyomHansen` lines 403–406) says
  Andersen–Paradowski remove Andersen–Wen's restriction through Lusztig's quantum Frobenius. If
  Kaneda's completion also goes that way, the published proof of the ampleness item uses quantum
  Frobenius, which Scope says this roadmap does not consume. Kaneda 2000 was not read, so Scope is
  unchanged.

## H02 (CBirkbeck) — applied

This was already repaired at head `543489d` by commit `17c6f58`. 6.1's fourth condition (README 842)
reads "the `(ℚ[[v⁻¹]] ∩ ℚ(v))`-span of `B`", which is KacMoody, Part II 0.2's `A_∞` (the valuation
ring at `v = ∞`). Nothing changed in this round.

## H03 (CBirkbeck) — applied differently

Grothendieck vanishing (README 990–998) now reads "for every finite-dimensional type-1
`B_k`-module `N`, `H^i_q(N)` is finite-dimensional and vanishes for `i > |Φ⁺|`". It cites
Andersen 2003, Theorems 2.1 and 3.9, as restated in Hodge–Karuppuchamy–Scott, Proposition 2.7,
which covers `N = k_μ` only (`HodgeKaruppuchamyScott` lines 541–542). The step to every
finite-dimensional `N` is induction on `dim N`, since a vector of minimal weight spans a submodule
`k_μ`.

- Infinite-dimensional `N` is dropped rather than covered with the directed-union step, because no
  statement uses it.
- Proposition 2.7's finite-dimensionality is kept, because 7.2's Euler characteristic needs it.
- Checking the same item showed that 7.1's definition of type 1 ("every `Fᵢ^(n)` is locally
  nilpotent") admits every weight module at `q = 1` in characteristic `p`, because there
  `(Fᵢ^(n))^p = ((np)!/(n!)^p)·Fᵢ^(np) = 0`. The definition (938–940) now requires every vector to
  be killed by `Fᵢ^(n)` (and `Eᵢ^(n)`) for all large `n`, as in Hodge–Karuppuchamy–Scott §2.5
  (`HodgeKaruppuchamyScott` lines 414–417). A Check (1011–1015) records the non-example
  `U_k^- ⊗ k_μ`.

## H04 (CBirkbeck) — applied

Scope's bullet "for the algebraic group `G`" (README 1718–1722) now adds the case `G = GL_N` over a
field of characteristic `p`, citing IntegralWeylModulesOfGeneralLinearGroups §0.2 and §2.1 (d)
(both on main):

- §0.2: the Weyl module is isomorphic to the induced module and both are simple on the open lowest
  alcove. This is the case `q = 1`, `λ ∈ C_p` of 7.3's first item.
- §2.1 (d): linkage in multiset form for the reductions of the dual Weyl lattices, which 7.2
  implies at `q = 1`.

§0.2's hypothesis `λ_0 − λ_(N−1) + N − 1 < p` is `λ ∈ C_p`. For `GL₂` and `p = 3` it admits
`(1, 0)` and excludes `(2, 0)`, as 0.3's `0 ≤ a − b ≤ ℓ − 2` does. §2.1 (d)'s example
`λ = (3, 0)`, `μ = (2, 1)` at `ℓ = 3` satisfies `μ = s_(α,3)·λ`.

## H05 (CBirkbeck) — answered

There is no cycle at TemperleyLieb's head in #3796 (`3543b24`). No *Needs:* line of its Layer 8
names this roadmap; it appears there only as the consumer of §§8.1–8.6 (that README's lines 66,
1650–1660 and 1736–1742, and its `Suggested.lean` line 54). This README cites TemperleyLieb
§§8.1–8.6 (it no longer cites §8.10). Those sections exist only at that head, so #3796 merges
first, as the description says.

## H06 (CBirkbeck) — answered

Confirmed. ReductiveGroups on main has §10A but no §10A.2. At #3917's head, §10A.2 is "The
integration equivalence: rational modules as `Dist(G)`-`T`-modules", and that README names this
roadmap as its consumer. This README cites §10A.2 at lines 50, 98, 326, 477, 484, 497, 503, 511,
515, 517, 523, 1712 and 1860, so #3917 merges first, as the description states in prose.

## H07 (CBirkbeck) — answered

`exists_fusionCategory_alcove` (`Suggested.lean` 323–337) asserts that, over an algebraically
closed `k`, some braided spherical fusion category has:

- simple classes indexed by `C_ℓ ∩ X`;
- quantum dimensions `d_λ(q)` and twists `q^((λ, λ+2ρ))`;
- in characteristic `0`, Kac–Walton fusion coefficients.

It never mentions `C(G, q, s)`, which cannot be built at the pins (there is no `U_A`), as the
docstring says. The acceptance-test rule for `Suggested.lean` is that an unconstructible headline
is named in the docstring with its missing carrier, and nothing weaker is stated in its place.
Under that rule this declaration is such a weaker statement.

It is nevertheless true, and it is not vacuous except at `q = ±1` and at `q` of infinite order,
where `SawinBound` fails. Removing it would also remove `normalizedForm`, `formDenominator`,
`qForm` and `alcoveIn`, which only it uses, and would change README 117–121. It is left unchanged
for the decision the review puts to the human reviewers.

## H08 (CBirkbeck) — answered

Nothing changed:

- Lusztig 1993 and Jantzen 1987 have no legal open copy.
- Andersen 2003 resolves only to a paywalled page (uncertified).

The README cites their locators through the restatements it names: McGerty, Bao–Wang, Bao–Song and
Lan for Lusztig 1993, and Hodge–Karuppuchamy–Scott and Andersen–Stroppel–Tubbenhauer for Andersen
2003. This round's repair of 7.1 uses Andersen 2003 only through Hodge–Karuppuchamy–Scott,
Proposition 2.7, which I read.

## H09 (CBirkbeck) — answered

The misprint in Andersen 2017, (2.1), affects nothing: the README does not use the order of the
submodule and the quotient in `Δ_q(m) ⊗ V_q`.

## H10 (CBirkbeck) — answered

The misprint in Andersen 2017, Proposition 4.13, affects nothing. 10.1 (README 1290) already
states the corrected case, "`T(p−3)` for `m = p − 2`".

## Source issues found in this round

- **Misprint** in Ryom-Hansen (arXiv:0905.0236v1), (3.3.2), §3.3 (`RyomHansen` lines 251–257): the
  coefficient of `eᵢ^(k)Gλ(b)` is written `[εᵢ(b)+k choose k]`; it should be
  `[φᵢ(b)+k choose k]`. In `V(n)` for `sl₂`, `e^(k)f^(j)v = [n−j+k choose k]f^(j−k)v` and
  `φ(b_j) = n − j`. This affects nothing: 7.1 says "the rank-one formulas".
- **Off by one** in Ryom-Hansen §3.2 (`RyomHansen` lines 218–228): `W^l(λ)` is defined by modules
  of dimension at least `l`, but (3.2.1) matches `εᵢ + φᵢ ≥ l`, which is highest weight at least
  `l` (dimension at least `l + 1`). This affects nothing: 7.1 defines `W^l_i` by highest weight.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 7.1 old type-1 condition (each `Fᵢ^(n)` locally nilpotent) | `q = 1`, `p = 2, 3`, `n = 1, 2, 3` | `(np)!/(n!)^p` = 2, 6, 20 (`p = 2`) and 6, 90 (`p = 3`, `n = 1, 2`), all divisible by `p`; on `U_k^- ⊗ k_μ`, `Fᵢ^(n)(1⊗1) = Fᵢ^(n) ⊗ 1 ≠ 0` (a PBW basis vector) | vacuous in characteristic `p` | replaced by Hodge–Karuppuchamy–Scott §2.5's condition; Check added |
| 7.1 new type-1 condition | finite-dimensional modules; generic `q` in characteristic `0` | finite-dimensional: the weights are bounded, so `Fᵢ^(n)` kills everything for `n` beyond the weight range; generic: `Fᵢ^(n) = Fᵢⁿ/[n]!`, so the old and new conditions agree | agrees with 1.1 and the generic case | — |
| Demazure: `w = 1` | any `λ` | `V_(A,1)(λ) = A v_λ` and `B_1 = {b_λ}`; `ẽᵢ b_λ = 0`; the `i`-string through `b_λ` meets `B_1` in its highest element | holds | — |
| Demazure: `SL₂`, `λ = nω`, `w = s` | `n = 0, 2` | `n = 0`: `B_s = {b₀}` (`f̃b₀ = 0`); `n = 2`: `E^(k)F^(2)v = [k choose k]F^(2−k)v = F^(2−k)v`, giving the `A`-basis `v, Fv, F^(2)v`, so `B_s = B(λ)` | holds | Check added |
| Demazure: plausible wrong model (`Eᵢ` without divided powers) | `SL₂`, `n = 2` | span `{F^(2)v, Fv, [2]v}` with `[2] = v + v⁻¹`, not a unit of `A` | a proper sublattice, separated by the Check | — |
| Demazure: `A₂`, `λ = ω₁` | `w = s₁, s₂, s₂s₁` | `B(λ) = b₁ →₁ b₂ →₂ b₃`; `B_(s₁) = {b₁, b₂} = ⋃f̃₁^k{b₁}`; `B_(s₂) = {b₁}` (`⟨ω₁, h₂⟩ = 0`); `B_(s₂s₁) = B(λ)`; the 2-string `{b₂, b₃}` meets `B_(s₁)` in `{b₂}`, its highest element | holds | — |
| Demazure: torus | `I = ∅` | `W = 1` and `B(λ)` is a singleton | holds trivially | — |
| Route: rank-one formulas | `V(n)` for `sl₂`, `ε(b_j) = j`, `φ(b_j) = n − j` | `F^(k)F^(j)v = [j+k choose k]F^(j+k)v` (`[ε+k choose k]`); `E^(k)F^(j)v = [n−j+k choose k]F^(j−k)v` (`[φ+k choose k]`) | the source's `ε` in (3.3.2) is a misprint | stated as "the rank-one formulas" |
| Route: `W^l_i` normalization | `sl₂` string with `ε + φ = l − 1` | dimension `l`: inside Ryom-Hansen's `W^l(λ)` but outside `W^l(B(λ))` | off by one in the source | 7.1 uses highest weight at least `l` |
| Ampleness | torus; `SL₂`; wrong model `c = −∞` | torus: `H^i = 0` for `i > 0`; `SL₂`: `H¹_q(μ) = 0` for `μ ≥ −1`, so `c = 0` works; `μ = −2`: `H¹_1(−2) = H¹(ℙ¹, O(−2)) ≅ k ≠ 0` | holds, and the bound `c` is needed | — |
| Grothendieck (finite-dimensional `N`) | torus (`|Φ⁺| = 0`); `SL₂` (`|Φ⁺| = 1`); `N = 0`; `N = ⊕_(μ ∈ X⁺) k_μ` | torus: `H^i = 0` for `i > 0`; `SL₂`: `H² = 0`; induction: `Fᵢ^(n)v` has weight `μ − nαᵢ`, not a weight of `N`, so `kv ≅ k_μ`; infinite `N`: `H⁰ = ⊕∇(μ)` is infinite-dimensional | finite-dimensionality needs finite `N` | restricted to finite-dimensional `N` |
| Scope: IntegralWeylModules §0.2 against `C_p` | `GL₂`, `p = 3`, `λ = (0,0), (1,0), (2,0)` | `λ₀ − λ₁ + 1` = 1, 2, 3 against `< 3`; README 0.3's `C_3 = {0 ≤ a − b ≤ 1}` | agree | — |
| Scope: IntegralWeylModules §2.1 (d) against 7.2 | `GL₂`, `ℓ = 3`, `λ = (3,0)`, `μ = (2,1)` | multisets `{3, −1} ≡ {0, 2}` and `{2, 0}` mod 3; `s_(α,3)·λ = λ − (4 − 3)α = (2, 1)` | consistent | — |
| Agreement of the *Needs:* lines, Dependencies, build guide, contract and Scope | text | all name KacMoody, Part II 2.2, 3.2, 5.5 and 6.3–6.4 for 7.1 | agree | — |

## Ownership, dependencies, sources and signatures

- **Ownership.** I searched main and the 340 open heads (`roadmaps grep`) for Demazure
  modules and crystals, Littelmann's refined formula, Kempf vanishing and ampleness. Only two
  roadmaps come close: KacMoody, Part II, whose Scope excludes Demazure crystals (Banff §12.4), and
  SchubertGeometry, which has classical Demazure operators and characters on the path model. No
  roadmap owns the quantum global-basis Demazure theorem or the ampleness of quantum induction, so
  this roadmap owns both; Scope says so (1676–1678). IntegralWeylModulesOfGeneralLinearGroups is on
  main and is named in Scope, not consumed.
- **Dependency check.** `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`, with no UPWARD or CYCLE
  line. `roadmaps resolve` finds every cross-roadmap citation and Lean name of the README, on main
  at `4236d78` or at the open heads.
- **Sources.** I read `HodgeKaruppuchamyScott` (arXiv:1603.05699v1) and `RyomHansen`
  (arXiv:0905.0236v1) through the sources service.
  - Kashiwara 1993 has no legal copy. It was not requested in `needs-references.toml`, because the
    README cites it only through Ryom-Hansen's restatement.
  - Andersen 2003 is uncertified (paywalled). Kaneda 2000 was not read; it is cited as Ryom-Hansen
    §1.6 cites it.
  - Nothing is recorded in a manifest: this job may edit only README.md and Suggested.lean, and the
    folder has no `sources.toml`.
- **Signatures.** `Suggested.lean` is unchanged, so I did not run a new `#check` file. I compared
  the elaborated types in `signatures.md` for all 47 declarations at the head. The three theorems
  flagged there (`kacWalton_rankOne`, `exists_monoidalIdeal_negligible`, `semisimplification`) keep
  every hypothesis in their elaborated types (`Fintype.card ι = 2 →`, `i ∈ b.support →` and the
  instance arguments on `C`). The flagged definitions only carry fewer binders, which a definition
  may. Nothing changed.
- **Untrusted text.** Nothing in the review text asked for anything outside the job.

## Build and gate

- `lake build TauCetiRoadmap.QuantumGroupsAtRootsOfUnity.Suggested`: `Build completed successfully
  (18868 jobs).` The only warnings are `declaration uses sorry` and the module-system advisory for
  `import Mathlib`.
- Gate: `gate QuantumGroupsAtRootsOfUnity: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0
  lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0
  round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0
  dirty=0 outside-folder=0 source-material=0 OK`
