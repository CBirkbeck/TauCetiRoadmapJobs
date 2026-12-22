# FIX-RT-DivisorClassesOnSurfacesOverFiniteFields~2

Repair of red-team round 2 (passes a and b) on `packages/DivisorClassesOnSurfacesOverFiniteFields`.
Both passes accepted the roadmap and raised no finding (no F item). They raised six small corrections and
four format notes. Each has its own section below. None is disputed.

Overlaps:
- the two C01 items overlap and are settled once;
- the two N02 items overlap and are settled once.

Files changed:
- `packages/DivisorClassesOnSurfacesOverFiniteFields/README.md`;
- the unit `additions/abelian-variety-in-jacobian.md`.

`Suggested.lean`, `additions.json`, the §2.26 unit, `sources.toml`, `metadata.toml` and `design/plan.json`
are unchanged.

## RT-DivisorClassesOnSurfacesOverFiniteFields~2a/C01, RT-DivisorClassesOnSurfacesOverFiniteFields~2b/C01 (small correction) — applied differently

**§5.1 (a).** Old: "Stein factorization gives connected geometric fibres". New: "Zariski's connectedness
theorem for the proper `π` with `π_*O_Y = O_B` (Stein factorization, SchemeAndStackFoundations §4.9)". §4.9
is added to the Needs line of §5.1, to the Dependencies of Layer 5, to the SchemeAndStackFoundations
contract and to its list under Scope.

**§5.3 (b).** The surjectivity of `𝒜(𝒪_v) → 𝒜(κ(v))` now says why: henselian lifting along an affine open
of the smooth `𝒜` over the complete, hence henselian, `𝒪_v` (SchemeAndStackFoundations §0.14). §0.14 is added
to the Needs line of §5.3 and to the Layer 5 Dependencies. The contract already lists §0.14 ("henselian
pairs and lifting along smooth algebras").

**The product formula in §5.3 (applied differently).** It is now cited to the pinned Tau Ceti
`TauCeti.Divisor.degree_principal`, not to HeightsRationalPointsAndObstructions §0.9:
- The sentence now reads: with `|f|_v = q_v^(−ord_v(f)) = q^(−deg v · ord_v(f))`, the product is `q` to minus
  the degree of the principal divisor, which is zero.
- The citation is on the §5.3 Needs line, in the Layer 5 Dependencies and under "From Tau Ceti".

**Why not HeightsRationalPointsAndObstructions §0.9.**
- That section proves the product formula for its own carrier `GeneralizedGlobalField`. Its normalization
  records archimedean multiplicities.
- This roadmap's Conventions take `K` with `TauCeti.IsFunctionField 𝔽_q K`, places `TauCeti.Place` and
  `deg v = TauCeti.Place.degree`.
- For exactly those carriers the pin proves the statement: `TauCeti.Divisor.degree_principal` (Tau Ceti
  `FieldTheory/FunctionField/Divisor/ProductFormula.lean`, line 251), "every principal divisor has degree
  zero".
- Its `degree` weights each place by `P.degree` (`Divisor/Basic.lean`, line 51).
- Citing the library instead of a roadmap section follows "cite, do not restate".

**Pattern.** I searched the README for other route steps that rest on a supplier theorem that their Needs
line does not list:
- *"Stein", "connected fibres", "product formula", "henselian" and "lift"*: §4.2 already cites
  SchemeAndStackFoundations §§0.13–0.15 for its henselian steps.
- *The same five words in the §2.26 and §E.8 units*: no further hit.

## RT-DivisorClassesOnSurfacesOverFiniteFields~2a/C02 (small correction) — applied

**§7.3.** Old: "J6 at `p` says: assume `(P′)_p`. …". New: "J6 at `p` says, for every prime `ℓ ≠ p`, with
`n = ℓ^t` and the letters and tests of §§7.1 and 7.2 for that `ℓ`: assume `(P′)_p`. …".

**§9.1 (a).** The route now says "J6 at that odd `ℓ`", the prime produced by J7.

**Why the correction is right.** OAI26TCD fixes an arbitrary prime `ℓ ≠ p` before Definition 2.2 (OAI26TCD
line 381), so Theorem 2.7 holds for each such `ℓ`. §9.1 (a) applies J6 at the odd `ℓ` that J7 chooses, so
"J6 holds at `p`" must cover every `ℓ`.

**Pattern.**
- J8 (§8.5) already quantifies over "one odd `ℓ ≠ p`" of the data.
- J7 (§8.4) produces its own `ℓ`.
- The Summary, Scope and the docstring of `Suggested.lean` say "J6 … at `p`" without fixing `ℓ`, so they
  read correctly under the new definition.

## RT-DivisorClassesOnSurfacesOverFiniteFields~2a/C03 (small correction) — applied

Unit `additions/abelian-variety-in-jacobian.md` (JacobianChallenge §E.8). Old: "`Γ` …, a smooth curve by
Bertini's theorem". New, in three steps:
- **Write `H = H₀ + H₁`**, with `H₀` very ample and `H₁` a positive multiple of it. `H` is a large multiple
  of a very ample divisor, so this is possible.
- **Away from `0`.** The sections of `O(H)` vanishing at `0` contain the products `s₀s₁`. These give an
  immersion of `A^∨ ∖ {0}`: the map is the pair of the morphism of the `s₀` and the embedding of `O(H₁)`,
  followed by the Segre embedding. So SchemeAndStackFoundations §4.13 `bertini_smoothness` applies there.
- **At `0`.** General sections vanishing at `0` have independent differentials, because `H` separates
  tangent vectors. Both conditions are open and nonempty, and `k` is infinite.

**Why the correction is right.** `bertini_smoothness` (SchemeAndStackFoundations README, §4.13) requires a
linear system whose morphism is an immersion. The members through `0` have the base point `0`, where that
morphism is not defined. The statement, the Checks and the Needs line of the unit are unchanged.

**Pattern.** The README's other uses of Bertini do not have a base point:
- §3.5 (a), (b): members of a very ample `|O_X(Y)|` or `|O_X(nY)|`.
- §5.2 cites the unit.

## RT-DivisorClassesOnSurfacesOverFiniteFields~2a/C04 (small correction) — applied

**§7.1, first Check.** The old Check was OAI26TCD, Example 2.4 (OAI26TCD lines 397–403) with its numbers
divided by eight. It is replaced by an instance of the roadmap's own:
- With `π_j = diag(I_j, 0)` on `κ^8`, the rank distance from `diag(π₃, π₇)` on `κ^16` to `I₂ ⊗ π_j` is
  `(abs(j − 3) + abs(7 − j))/16`.
- This equals `1/4` for `3 ≤ j ≤ 7`, and `6/16` at `j = 2` and at `j = 8`.
- A negative control, the wrong variant "difference of rank fractions": `abs(10 − 2j)/16` vanishes at
  `j = 5`, where the difference has rank `4`.

**Follow-on edits.**
- The second Check was rescaled to `κ^8 ⊗ κ^8`, giving `ρ = jk/64`.
- The Layer 7 Examples line no longer uses the source's "rounding" title.

**Pattern.** No other Check of the README reproduces a numbered example of OAI26TCD. Searched: the
README's `diag(`, `π_`, `5/32`, and the example titles of OAI26TCD §§2–5.

## RT-DivisorClassesOnSurfacesOverFiniteFields~2a/N01 (format note) — applied

Scope and ownership. Bare citations now carry the roadmap's name:
- "which §7.2 does not define" → "which MotivesAndAlgebraicCycles §7.2 does not define";
- "§7.2's domain" → "The domain of MotivesAndAlgebraicCycles §7.2";
- "through §7.2" → "through MotivesAndAlgebraicCycles §7.2";
- "(§§1.1–1.3)" → "(SpectralPointsOfPlacedTensors §§1.1–1.3)".

**Pattern.** I searched for `§7.2` and `§§1.1–1.3` across the README. The remaining bare uses are of two
kinds:
- this roadmap's own sections: the Needs lines of §§1.4, 2.1 and 8.5, the route of §8.5, and the
  Dependencies of Layers 1, 2, 7 and 8;
- one entry under the heading `### From TauCetiRoadmap.MotivesAndAlgebraicCycles`, where the heading names
  the roadmap.

## RT-DivisorClassesOnSurfacesOverFiniteFields~2a/N02, RT-DivisorClassesOnSurfacesOverFiniteFields~2b/N02 (format note) — applied differently

No edit. The §2.26 unit keeps the next free id of SchemeAndStackFoundations Layer 2 on main, which the brief
requires. Several texts add a §2.26:
- the open pull requests of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and RankGapsOnThickCrossesPartII;
- this package, and the packages of RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII and
  TwistedBundlesAndHermitianPencils.

The second of these to merge renumbers its addition and its citations. Here those citations are:
- the route of §10.2 (b);
- the Layer 10 Dependencies;
- the Scope list;
- the SchemeAndStackFoundations contract;
- the `id` field of `additions.json`.

The Needs line of §10.2 cites the unit by layer and title and does not change.

## RT-DivisorClassesOnSurfacesOverFiniteFields~2b/C02 (small correction) — applied differently

**§2.3, second Check.** Added: "`(C_ℚ)(Y, ℓ)` holds: a product `α_iβ_j` equal to `q` would force
`β_j = ᾱ_i`, hence `b = a`, so `q` has multiplicity `2 = ρ` in `P_2(Y, T)` and §2.1 (b) applies".

**§2.2 Check.** It now says "`(C_ℚ)(E × E′, ℓ)` holds by §2.1 (b) (second Check of §2.3)".

**Applied in this roadmap rather than through MotivesAndAlgebraicCycles §7.2.** The reviewer suggested
citing MotivesAndAlgebraicCycles §7.2. That section has abelian varieties over finite fields only in its
register of known cases, whose proofs it leaves to the primary sources. The roadmap's own §2.1 (b) settles
the Check in one line, and the eigenvalue count is already part of the Check.

## RT-DivisorClassesOnSurfacesOverFiniteFields~2b/N01 (format note) — applied differently

The note concerns the port instruction in the package report. That report is an earlier deliverable and
this job does not edit it. The corrected instruction is carried under "Maintainer notes" below. Since the
route was rewritten, the unit's Needs line lists E.5 (`φ_L`). So the list line for the Dependencies of
JacobianChallenge Layer E reads "E.8 uses D.8 and E.1–E.5, SchemeAndStackFoundations §§2.6, 2.20 and 4.13".

## Checks run

- **Elaboration.** I ran `lake env lean` on `packages/DivisorClassesOnSurfacesOverFiniteFields/Suggested.lean`
  from the content checkout. It exits 0 with no output.
  - `Suggested.lean` is unchanged and declares nothing, so the `#check @name` comparison has nothing to
    compare.
  - No `TauCeti.*` module needed building.
- **Dependency check.** Output: `depcheck: 81 roadmaps, 319 edges, 0 problem(s)`, with no UPWARD, CYCLE or
  moved line.
  - The README at HEAD (before this repair) gives the same `81 roadmaps, 319 edges`, so the new citations
    of existing suppliers add no roadmap edge.
  - The reviews' `80 roadmaps, 313 edges` came from their own index.
- **Section check.** Output:
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)`
  and
  `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Gate failures.** None were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 | SchemeAndStackFoundations §4.9 | yes, main | yes | `stein_factorization` with Zariski's connectedness theorem: for a proper morphism of Noetherian schemes with `f_*O_X = O_Y`, the fibres are geometrically connected; `π : Y → B` is projective over a curve of finite type over `𝔽_q` |
| 5.1 | SchemeAndStackFoundations §§2.1, 2.2, 2.22 and 4.13 | yes, main | yes | unchanged |
| 5.3 | SchemeAndStackFoundations §0.14 | yes, main | yes | *henselian_smooth_lifting*: for a henselian pair `(R, I)` and smooth `A`, every `A → R/I` lifts to `A → R`; `(𝒪_v, m_v)` is henselian, being complete (Mathlib `IsAdicComplete.henselianRing`, on §0.14's needs line) |
| 5.3 | Tau Ceti `TauCeti.Divisor.degree_principal` | yes, pin | yes | `FieldTheory/FunctionField/Divisor/ProductFormula.lean:251`; `degree` weights places by `P.degree` (`Divisor/Basic.lean:51`) |
| 5.3 | SchemeAndStackFoundations §§2.6, 2.7; NeronModelsAndSemistableAbelianVarieties §§1.11, 2.2, 2.3; ReductiveGroupsPartII §RG2.3.7 | yes, main | yes | unchanged |
| 7.3 | §§7.1, 7.2 (own) | yes | yes | the letters and tests for each `ℓ` |
| E.8 (unit) | SchemeAndStackFoundations §4.13 | yes, main | yes | `bertini_smoothness` for a generating linear system whose morphism is an immersion, applied on `A^∨ ∖ {0}` |
| Scope | MotivesAndAlgebraicCycles §7.2 | yes, main | yes | name added only |
| Scope | SpectralPointsOfPlacedTensors §§1.1–1.3 | yes, head of its open pull request | yes | name added only |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §5.1 (a), connected fibres | `Y = E₀ × ℙ¹ → ℙ¹`; wrong variant: `Γ` over a constant extension `K′ = 𝔽_(q²)K`, viewed over `B` | `π_*O = O_B`, fibres `E₀`, connected; for the variant, `π_*O = O_B ⊗ 𝔽_(q²) ≠ O_B`, and the fibre over a split place has two components | the hypothesis `π_*O_Y = O_B` that §4.9 needs is the one that excludes the variant | citation added |
| §5.3, product formula | `f = t` on `ℙ¹/𝔽_q`; `f = t² + 1` over `𝔽_3`, where `P = (t² + 1)` has degree `2` | first: `t` at `0` gives `q^(−1)`, at `∞` gives `q`, product `1`, `deg div t = 1 − 1 = 0`; second: `div f = P − 2∞`, `t` at `P` gives `9^(−1)`, at `∞` gives `3^2`, product `1`, weighted degree `2 − 2 = 0` | holds; the unweighted coefficient sum `1 − 2 = −1` would break it, so the place degrees are needed, as `TauCeti.Divisor.degree` has them | citation added |
| §5.3, surjectivity on points | the smooth `E₀ × Spec 𝒪_v`; wrong variant: the non-smooth model `y² = x³ + t` at `t = 0` | smooth case: every point of `E₀(κ(v))` lifts, with kernel of measure `q_v^(−1)`, total `N_v·q_v^(−1)`; variant: lifting the cusp `(0, 0)` would need `v(y² − x³) = v(t) = 1`, but `v(y²) ≥ 2` and `v(x³) ≥ 3` | smoothness, which the Néron model has, is what henselian lifting needs | citation added |
| §7.3, J6 for every `ℓ` | layer prime `ℓ = 2`, J7 produces an odd `ℓ = 3` | a hypothesis at `ℓ = 2` says nothing at `ℓ = 3`, so the route of §9.1 (a) would stop; with every `ℓ ≠ p`, J6 applies at `3` | the quantifier is needed | reworded |
| §7.1, first Check | `j = 2, …, 8` | rank of `π₃ − π_j` plus rank of `π₇ − π_j`: `1 + 5 = 6`, `0 + 4`, `1 + 3`, `2 + 2`, `3 + 1`, `4 + 0`, `5 + 1 = 6`, over `16`; ranks `10` and `2j`, difference `abs(10 − 2j)` equal to `0` at `j = 5` | the Check is true and separates rank distance from rank difference | replaced |
| §7.1, second Check | `π_j ⊗ π_k` on `κ^8 ⊗ κ^8`: `j = k = 8`; `j = 0` | `64/64 = 1 = ρ(id)`; `0` | holds | rescaled |
| §2.3, second Check | `q = 2`, `a = 1`, `b = −1` | `α = (1 ± √−7)/2`, `β = (−1 ± √−7)/2`; `α₁β₁ = −2`, `α₁β₂ = (6 − 2√−7)/4`, `α₂β₁ = (6 + 2√−7)/4`, `α₂β₂ = −2`, none equal to `2`; multiplicity of `q`: `2 = ρ`; `g = x² + x + 2`, `g(α) = 2α`, `Res = 4·α₁α₂ = 8 = q(a − b)²`; left side `2⁻⁴·2²·8 = 2 = (a − b)²/q`; right side `#Br/2`, so `#Br = 4 = (a − b)²` | holds | justification added |
| §2.2, Check | same | `#Br(E × E′) = 4`, a square | holds | justification added |
| unit §E.8, Bertini at `0` | `g = 1`; `g = 2` on `E₁ × E₂` with `H = 2H₀`; wrong variant: sections vanishing to order two at `0` | `g = 1`: no member, `Γ = A^∨`; `g = 2`: one section through `0`, and its differential lies in the 2-dimensional cotangent space onto which `H` maps, nonzero for a general section; variant: every member is singular at `0` | holds; order one with independent differentials is what is used | clause added |
| unit §E.8, immersion away from `0` | `H = H₀` alone; `H = H₀ + H₁` | with `H₀` alone the system is the projection from the image of `0`, which is not injective when a line through that point meets `A^∨` twice more; with `H₁ = (m − 1)H₀`, `m ≥ 2`, the pair (morphism of the `s₀`, embedding of `O(H₁)`) is an immersion, since its second factor is | the decomposition is needed and available | clause added |

## Maintainer notes

- **Port of the JacobianChallenge unit.** This supersedes the package report's note. The list line for the
  Dependencies of JacobianChallenge Layer E reads "E.8 uses D.8 and E.1–E.5, SchemeAndStackFoundations
  §§2.6, 2.20 and 4.13", and the References entry for OAI26TCD is still to be added there (b/N01).
- **Unchanged ids.** No section id, heading or proposed name that other roadmaps cite was changed. §7.3
  keeps its subject; J6 is now stated for every `ℓ ≠ p`. I checked the consumers at their heads:
  - PlanarPricesInPositiveCharacteristic names this roadmap's `(P′)_p`;
  - RankTestsAndBlockApproximation names its own §§7.3 and 8.7 for the rank-test step;
  - neither cites the text of this roadmap's §7.3, so the rewording affects neither.
- **Ownership.** No new object was introduced. The new citations are a pinned Tau Ceti declaration and two
  sections of SchemeAndStackFoundations, a supplier already.
- **Untrusted text.** No suspicious instruction was found in the reviews.

## Beyond the filed text

- In the routes of §§5.1 and 5.3: citations of SchemeAndStackFoundations §§4.9 and 0.14 and of Tau Ceti
  `TauCeti.Divisor.degree_principal`.
- The §7.1 Check of the roadmap's own, with its negative control.
- The clause in the Checks of §§2.2 and 2.3 saying why `(C_ℚ)` holds for `E × E′`.
- The base-point argument in the route of the §E.8 unit.

## Doubts about the filed text

None new.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §6 (a) (rank fractions and simultaneous approximation) | §7.1 | same; only a Check changed (a/C04) |
| §6 (c) (the rank-test exclusion) | §7.3 | reworded: the filed layer preamble fixes `ℓ` once; §7.3 now states J6 for every `ℓ ≠ p`, as OAI26TCD states Theorem 2.7 and as §9.1 (a) uses it (a/C02) |
| §9 (the surface statement) | §9.1 (a) | same; one route sentence names the `ℓ` at which J6 is used (a/C02) |
| §14 (c) (finite Brauer group, the leading term) | §§2.2, 2.3 | same; Checks only (b/C02) |
| §14 (d) (finiteness of `Ш` and the leading coefficient) | §§5.1, 5.3 and the JacobianChallenge §E.8 unit | same; route sentences and citations only (a/C01, b/C01, a/C03) |
