# FIX-PKG-EmbeddedContactHomologyDictionary~2

Repair of the package review REV-PKG-EmbeddedContactHomologyDictionary (head ba36270): four findings
(F01–F04), three small corrections and two format notes. All were verified against the sources and
the pins. None is disputed. Files changed: `packages/EmbeddedContactHomologyDictionary/README.md` and
`sources.toml` (one `cited_for` entry). `Suggested.lean`, `plan.json` (no new gap),
`additions.json` (still empty) and `metadata.toml` are unchanged.

## F01 (P2) — applied

3.2 now assumes that components of `α` and `α′` (and of `β`, `β′`) are equal or disjoint, which
holds for orbit sets and for `α′ = α`, `β′ = β`. The closing sentence names the hypothesis. A new
Check, *Crossing components*, is the reviewer's local model, recomputed: counts `0` and `±1`,
linking term unchanged, tangent vectors independent.

## F02 (P2) — applied

CGH1 Definition 3.2.1 (CGH1 line 653) tames by `ds ∧ dt + ω`. 1.5 now claims agreement for HutLN,
HT07 and CGHS only; a bullet proves CGH1's condition implies theirs and is equivalent for `ς = 0`.
The "(CGH1 Definition 3.2.1)" tag is dropped. A new Check generalises the reviewer's instance:
`μ − b²/(4c)` against `b²/4 + μ`.

## F03 (P2) — applied differently

1.4 gains *Integrals of closed 2-forms*: `∫_Z ω` over relative classes between links, its
independence of the chain, `∫_Z − ∫_{Z′} = ⟨[ω], Z − Z′⟩`, additivity, reversal and the exact case,
plus a Check. It cites DifferentialGeometry §§8.3–8.4 and the pinned `TauCeti.deRhamHom`,
`TauCeti.singularKronecker_deRhamHom_mk_apply`, `TauCeti.chainIntegral` and the smoothing iso. The
Conventions, 5.3, 7.2 and 8.2 now cite it.

Why differently: DeRhamCohomologyAndDuality Layer 3 is relative to an *open* `W`. Its relative
integration `∫_c α − ∫_{∂c} β` needs a primitive `β` on `W`, whose periods around the link would
shift the value. An integral with boundary on a link is special to this roadmap, so it is stated
here and rests on DifferentialGeometry and Tau Ceti.

## F04 (P2) — applied

4.1 no longer proves the contact Stokes identity or closed-curve constancy. A *Contact case* target
(nondegenerate `λ`) identifies its curves and `J` with SymplecticFieldTheory §1.2 punctured maps and
cylindrical structures; §1.3 is cited for both statements. Also added to the Needs of 5.1, 5.2,
6.1, Layers 4–6 Dependencies, scope and contracts.

## C01 (small correction) — applied

`TauCeti.TopPair.singularHomologyFunctor` → `TopPair.singularHomologyFunctor` in the *Needs:* of 1.4
and in the Tau Ceti supplier contracts. `#check @TopPair.singularHomologyFunctor` succeeds at the pin
(`TauCeti/AlgebraicTopology/Singular/Relative.lean`, `namespace TopPair` with no enclosing
namespace).

## C02 (small correction) — applied

The first "Prove" bullet of 1.2 now says that `P_γ` is defined on the `Flow.ClosedOrbit` up to
symplectic conjugacy. It names the three Tau Ceti theorems (symplectic, characteristic polynomial
independent of the base point, `P_{γ^k} = P_γ^k`) and keeps only the passage to the orbit as work
here. The `det(1 − P)` bullet is unchanged.

## C03 (small correction) — applied

2.3: a `τ`-representative is now one "whose projection to `Y` is an immersion near `∂S` and whose
end braids are `τ`-trivial parallel strands in distinct rays" (Hut02, Definition 2.3, first clause,
Hut02 line 382). The trivial-cylinder Check now tests the definition given. The band Check still
passes, since its projection has rank 2 near `s = ±1`.

## N01 (format note) — applied

3.2: "`Q_τ` is well defined (Hut02, Lemma 2.5(a)) and symmetric (Hut09, after Definition 2.12;
Hut02 §2.4)". Checked: Hut02 line 396 (symmetry, the sentence before Lemma 2.5), Hut09 lines
442–443.

## N02 (format note) — applied

Not-treated list: "which belong to the comparison roadmap named above" → "which belong to a planned
roadmap on Heegaard Floer homology and ECH through open books (Downstream consumers, above)".

## Adversarial pass (new or changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2 hypothesis on components | crossing `K`, `K′` with `c ≡ 1`, `c(t) = t − 1` | interior zeros: `t·1 = 0` ⇒ boundary only; `t(t − 1) = 0` ⇒ `t = 1`; tangent matrix rows `(0,1,0,0),(1,0,0,1),(0,0,1,0),(1,0,0,0)`, rank 4; count `0` vs `±1`, linking term `0` both | bad case excluded by the hypothesis | hypothesis + Check |
| 3.2 hypothesis, uses | `Q_τ(Z) = Q_τ(Z, Z)` (3.3 twisted grading over `(α, ρ)`); (2.10) for orbit sets; additivity across `ρ` | `α′ = α`, `β′ = β`: components equal | covered | none |
| 1.5 CGH1 implies ours | `w ∈ ξ_ς` | `ds(w) = ds(Jw) = 0` ⇒ `(ds∧dt+ω)(w,Jw) = ω(w,Jw)` | true | bullet |
| 1.5 CGH1 at `ς = 0` | `α₀ = C dt`, `v = a∂_s + bR₀ + w` | `Jv = aR₀ − b∂_s + Jw`; `a·a/C + b·b/C + ω(w,Jw)` | equivalent | bullet |
| 1.5 Check, CGH1 stronger | `c = b = 1`, `μ = 1/8`, `v = R/2 + w₁` | `dt(v) = (1/2 − 1)/1 = −1/2`, `−ds(Jv)dt(v) = (1/2)(−1/2) = −1/4`, total `−1/8`; `ds∧α`: `(1/2)² = 1/4`, total `3/8`; general `μ − b²/(4c)`, `b²/4 + μ`; `ω(xw₁+yw₂, J·) = μx² + y²/μ > 0` | true | Check |
| 1.5 earlier Check (ε) | `J e₁ = e₂ + εR`, `J e₂ = −e₁ + ε∂_s` | `a² + εax + x²` and `b² − εby + y²` positive definite iff `ε² < 4`; README says `|ε| < 1` | true (sufficient) | none |
| 1.4 integrals | `α = β = ∅`; `α = β = γ₊` on `S¹ × S²`, `ω = σ` (area `A`); `ω = dλ`; reversal | `H₂(Y, ∅, ∅) = H₂(Y)`, the integral is the period; `∫_{k[S²]} σ = kA`, zero class `0`; exact: `∫_{γ₊}λ − ∫_{γ₊}λ = 0`; `∫_{−Z} = −∫_Z` | true | target + Check |
| 1.4 independence | two smooth reps `S, S′` with the same boundary | `[S − S′] ↦ 0` in `H₂(Y, L)`, `H₂(L) = 0` ⇒ `0` in `H₂(Y)`; smoothing ⇒ `S − S′ = ∂W`; `∫_{∂W} ω = ∫_W dω = 0` | true | none |
| 1.4 change of fundamental cycle | `c − c′ = ∂b`, `b` in a circle `K` | simplices of `b` factor through `K`, so the rank is ≤ 1 and `σ*ω = 0` | true | none |
| Conventions, monotonicity witness | `S²`, area `A`, degree `d` | `⟨c, [S²]⟩ = 2 + 2d`; `ν = A/(2 + 2d)`; the pairing is `∫_{[S²]} ω_φ = A` (1.4) | unchanged | sentence |
| 5.3 equal area | `Z, Z′` with `I(Z) = I(Z′)` | `∫_Z − ∫_{Z′} = ⟨[ω_φ], Z − Z′⟩ = ν(I(Z) − I(Z′)) = 0` | true | route cites 1.4 |
| 7.2 flux on closed `T²` (Check) | translation by `v`, loop `w` | `det(w, v)` mod `1` | unchanged | Needs |
| 4.1 contact case | `dim Y = 3` (SFT `n = 2`); nondegenerate `λ`; `(dt, σ)` on `S¹ × S²` | SFT Conventions: `2n − 1 = 3`, every covered orbit nondegenerate, `Ĵ∂_s = R`, `Ĵ|ξ` compatible with `dλ` = admissible `J`; fibres `{(s,t)} × S²` closed non-constant curves, non-exact | hypotheses match; Check still a valid negative control | cite §1.3 |
| 4.1 uses | 5.1, 5.2, 6.1, 8.1 | all under a nondegenerate contact form (5.1 standing hypothesis; 6.1 "nondegenerate contact form") | covered | Needs added |
| 1.2 orbit-level `P_γ` | `P = −1`, `diag(2, 1/2)` | conjugacy class and trace unchanged; `det(1 − P) = 4`, `−1/2` | true | none |
| 2.3 τ-representative | trivial cylinder; band `γ(t) + ε(1 − s²)v(t)` | cylinder projection rank 1, excluded; band `∂_s ↦ ∓2εv ≠ 0` at `s = ±1`, rank 2 near `∂S` | the definition now separates them | clause |

## Supplier citations (added in this round)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.4, 5.3, 7.2 | DifferentialGeometry §8.4 | yes (main, Layer 8 item 8.4) | yes | chain integral, Stokes for chains, de Rham homomorphism; Tau Ceti `TauCeti.deRhamHom`, `TauCeti.singularKronecker_deRhamHom_mk_apply` realise it |
| 1.4, 7.2 | DifferentialGeometry §8.3 | yes (main, item 8.3) | yes | smoothing theorem; Tau Ceti `TauCeti.smoothSingularHomologyIso` |
| 4.1 | SymplecticFieldTheory §1.2 | yes (main) | yes | punctured maps with asymptotic markers into symplectizations |
| 4.1, 5.1, 5.2, 6.1 | SymplecticFieldTheory §1.3 | yes (main) | yes | "positivity, the end Stokes formula, … exclusion of nonconstant closed components in the exact case"; standing hypotheses: closed `Y`, `dim = 2n − 1`, `n ≥ 2`, nondegenerate, cylindrical compatible `J` (SFT Conventions) |

Tau Ceti names cited for the first time, checked at the pin: `TauCeti.chainIntegral`
(`Geometry/Manifold/SmoothSingular/Chains.lean`, `namespace TauCeti`),
`TauCeti.SmoothSimplex.integral_mextDeriv` (`Stokes.lean`, `namespace TauCeti` /
`SmoothSimplex`), `TauCeti.smoothSingularHomologyIso` (`Smoothing.lean`), `TauCeti.deRhamHom` and
`TauCeti.singularKronecker_deRhamHom_mk_apply` (`SingularCohomology.lean`, `namespace TauCeti`),
and `TopCat.singularKronecker` (`AlgebraicTopology/Cohomology/Kronecker.lean`, `namespace TopCat`).
The olean files of the `SmoothSingular` modules are not built on this host, so these were checked by
reading their source at the pin. `TopPair.singularHomologyFunctor`, `TopCat.singularKronecker` and
the three linearized-return theorems of C02 were also `#check`ed.

## Checks run

- **Elaboration.** `lake env lean packages/EmbeddedContactHomologyDictionary/Suggested.lean`:
  exit 0, one warning, `Suggested.lean:70:8: declaration uses 'sorry'` (1.5 s). The file is
  unchanged.
- **`#check @`** of `isStableHamiltonian_timeForm_fiberForm`, run on a scratch copy: the elaborated
  type keeps `[IsManifold I ∞ M] [T2Space M] [LocallyCompactSpace M]`, `φ`, `hσ` and
  `σ.IsSymplectic`, matching README 1.1. Nothing changed.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 29 roadmaps, 119 edges, 0
  problem(s)`. There is no UPWARD or CYCLE line. Before this round it was 118 edges. DifferentialGeometry
  and SymplecticFieldTheory are both on main.
- **Scratch gate** (package files in a scratch repo, `gate . EmbeddedContactHomologyDictionary`):
  every count is 0, `OK`.
- **`roadmaps resolve`**: no cross-roadmap citation and no Lean name found nowhere. Names outside
  TauCetiRoadmap were not checked by the tool (no pinned Lake packages on this host). They were
  checked by hand, as above.
- **Line lengths**: no README line is longer than 100 characters.

## Ownership

The new 1.4 target, integrals of closed 2-forms over relative classes between links, was searched
by object in main and in the open roadmap pull requests (`roadmaps grep`). No roadmap states it.
DeRhamCohomologyAndDuality treats only open pairs (F03). So this roadmap owns it, resting on
DifferentialGeometry §§8.3–8.4 and the pinned Tau Ceti. Nothing that another roadmap owns was moved
into this roadmap.

## For the maintainer

- There are two new supplier edges to roadmaps on main: DifferentialGeometry (§§8.3–8.4) and
  SymplecticFieldTheory (§§1.2–1.3, earlier only compared). Neither changes the placement, since
  both are on main.
- 4.1's contact Stokes identity and closed-curve constancy are now stated only for a nondegenerate
  contact form, through SymplecticFieldTheory §1.3. Every use in this roadmap (5.1, 5.2, 6.1, and
  8.1 through 5.2) has that hypothesis.
- No name this roadmap declares changed. `Suggested.lean` is untouched, and no other roadmap cites
  this package.
