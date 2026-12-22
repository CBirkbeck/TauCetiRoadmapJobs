# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~6

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~5
(at ffdbfa0). That review has one finding, F01 (P2). Its adversarial table calls it R01. It also lists
three small corrections (C01–C03) and two format notes (N01, N02).

I checked F01 against LM18 and KMOS07 and it holds, so it is applied. All five corrections and notes
are applied, and none is disputed.

Three files changed:
- `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`
- `packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json`
- `packages/SymplecticContactAndFloerTopologyDictionary/sources.toml` (locators and `cited_for` strings only)

No section was added, removed or renumbered, and no `*Needs:*` line changed. The plan still has 39
targets and now has two more tests. Nothing was fetched: every locator was checked against the cached
extractions. The design stage has no `Suggested.lean`, so no Lean was elaborated and no `#check`
comparison of binders was possible.

## F01 (P2) — applied

Old §9.1: "admissible if … every moduli space of §9.2 is regular …", and "regular" was never defined.
New: §9.1 keeps the perturbations and critical points, and now defines nondegeneracy. At the end of
§9.2, after "boundary-obstructed", come three new definitions: the linearized operator `Q_γ`, regular
moduli spaces (surjective, or cokernel one when boundary-obstructed), and admissible perturbations.
Two Checks were added.

Evidence.
- "Regular" appeared three times in the README (§9.1 twice, §9.2 once). It was defined nowhere, and no
  supplier was cited for it.
- LM18 Definition 4.5.7 (LM18 lines 1886–1889) asks that `Q_γ` be surjective, except in the
  boundary-obstructed case, where the cokernel must have dimension one. KMOS07 Definition 4.6 (KMOS07
  lines 971–974) asks for a transverse intersection in `B^σ`, taken in `∂B^σ` when the moduli space is
  boundary-obstructed. `Q_γ` is the linearized trajectory operator together with the local Coulomb
  condition (LM18 §4.5, (49)–(50), LM18 lines 1871–1881).
- I recomputed the review's instance. Take a boundary trajectory with `q = 0` from `λ₁ > 0` to
  `λ₂ < 0`, as in the first Check of §9.2.
  - Along it `r ≡ 0`. In `V^σ`, `r` enters only as `r²` in the first component, as `Λr` in the second,
    and not at all in the third. The Coulomb condition (LM18 (50)) has no `r` term either.
  - So `Q_γ` is the direct sum of its part along the boundary and the normal operator `d/dt + Λ(t)`.
  - The kernel of `d/dt + Λ(t)` is spanned by `exp(−∫₀ᵗΛ)`, whose exponent goes to `+∞` at both ends
    (`≈ λ₁|t|` at `−∞`, `≈ |λ₂|t` at `+∞`). So the kernel is `0`.
  - The cokernel is spanned by `exp(∫₀ᵗΛ)`, which decays at both ends. So it has dimension one.
  - Hence `Q_γ` is never surjective there. Cokernel one is exactly surjectivity of the part along the
    boundary, which is KMOS07's transversality in `∂B^σ`. It gives `dim M = ind + 1 = gr_z + 1`, the
    formula §9.2 already cites.
- The ordering defect is real. §9.1 used §9.2's moduli spaces, while §9.2 needs §9.1. After the move,
  the chain is §9.1 ← §§8.4–8.5, then §9.2 ← §9.1, then §9.3 ← §9.2. §9.3's "Fix an admissible
  perturbation" now has a definition before it is first used.

Repairing the pattern. "Nondegenerate" sat in the same sentence and was just as undefined, so I fixed
it too.
- §9.1 now defines it: `0` is not in the spectrum of the derivative on `B^σ` (KMOS07 §4.5; LM18
  Definition 4.5.1, LM18 lines 1799–1800).
- §9.1 also gives the criterion at reducibles: `λ ≠ 0`, `λ` simple, and nondegeneracy on the reducible
  locus (LM18 Proposition 4.5.2, LM18 lines 1803–1811). This makes the boundary-stable/boundary-unstable
  split exhaustive.
- The multiplicity Check of §9.1 now says that `ℂP^{m−1}` with `m ≥ 2` is degenerate, and is
  Morse–Bott when `λ ≠ 0`.

Other changes.
- Existence of admissible perturbations is now cited: KMOS07 §4.5 (KMOS07 line 981), and LM18
  Theorem 4.5.9 for the first two conditions.
- LM18 Definition 4.5.8 has only the first two conditions. The third (no reducibles over non-torsion
  `c₁`) is KMOS07's, and it is kept.
- plan.json: §9.1 loses `IsAdmissiblePerturbation` and gains `IsNondegenerateZero`. §9.2 gains
  `linearizedOperator`, `IsRegularModuli` and `IsAdmissiblePerturbation`, plus the tests
  `boundary_obstructed_cokernel` and `nonobstructed_invertible`. Its hypothesis "admissible
  perturbation", which was circular, now reads "a perturbation of 9.1 whose zeros are nondegenerate".
- No other passage uses "regular" or "admissible" in this sense. The other hits are §1.5's
  Hofer–Zehnder admissible functions, which are unrelated, and §9.3 and §9.4, which use the term and
  now find it in §9.2.

## Small corrections and format notes (applied, none disputed)

- **C01.** Each locator was checked in the cached text, and each fix was made in the README,
  plan.json and the manifest.
  - §1.4: CHLS07 §2.1 → §3.2 (CHLS07 lines 475, 502–507, "Embedding capacities"). The CHLS07 §2.1
    citation in the §1.2 Check stays: it is about the normalization `c(B(1)) = 1`, which is §2.1's.
  - §2.1: HK19 §2.1 → §2.2, Definition 2.1 (HK19 lines 251, 272–273).
  - §§10.2–10.3: KPT26 §3 → §§4.1 and 5.2 (KPT26 lines 381–401, 714–724).
  - Scope and ownership: EN18 §3.3 → §3.2, Theorem 3.10 (EN18 contents line 19; Theorem 3.10 at
    line 632). EN18 §3.3 in §5.3 stays, since Ng's front resolution is in §3.3.
- **C02.** In §5.5 the existence sentence now comes first ("exists only when every `|t_i| = 0`"). The
  identification with the subvariety is then stated "When every `|t_i| = 0`".
  - Pattern: the same sentence now says that a `ρ`-graded augmentation exists only when `ρ` divides
    every `|t_i|`. This answers the review's second question.
- **C03.** §9.1: "from the Banach space of tame perturbations" → "taken from a chosen large Banach
  space of tame perturbations (LM18 Definitions 4.3.1 and 4.3.3)".
- **N01.** In the third Check of §6.1, `{t ≤ T}` → `{s ≤ T}`.
- **N02.** I reworded the opening of §6.1 and the definition of a representative in §4.2. No
  hypothesis changed. The orientation of boundary covers is now stated through
  orientation-preserving and orientation-reversing coverings.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §9.2 regular, boundary-obstructed | `q = 0`, boundary trajectory `λ₁ = 1 > 0 > λ₂ = −1`, `Λ(t) = (e^{−2t} − e^{2t})/(e^{−2t} + e^{2t}) = −tanh 2t` | kernel `exp(−∫₀ᵗΛ) = cosh(2t)^{1/2}` grows at both ends; cokernel `exp(∫₀ᵗΛ) = cosh(2t)^{−1/2}` is in `L²`; index `−1` | surjective reading fails, cokernel-one reading holds | definition and Check added |
| §9.2 regular, not obstructed | `λ₁ = 2 > λ₂ = 1 > 0` | `exp(−∫Λ)` ≈ `e^{2|t|}` at `−∞`, `exp(∫Λ)` ≈ `e^{t}` at `+∞`, both grow; normal operator invertible | regularity is surjectivity of `Q_γ` | Check added |
| §9.2 dimension formula | regular, boundary-obstructed | `dim ker Q_γ = ind + dim coker = gr_z + 1` | agrees with the cited `gr_z + 1` | none |
| §9.2 splitting of `Q_γ` | derivative in `r` at `r = 0` | `∂_r(r²ρ^{−1}(ψψ*)₀) = 0`, `∂_r(Λr) = Λ`, third component free of `r`; LM18 (50) has no `r` term | `Q_γ = Q^∂ ⊕ (d/dt + Λ)` | stated in the Check |
| §9.1 nondegeneracy at reducibles | eigenvalue `λ = 0`; multiplicity `m = 2`; simple `λ ≠ 0` with `b₁ = 0` | `λ = 0`: neither stable nor unstable, so degenerate; `m = 2`: kernel contains `T ℂP¹` (real dimension 2); simple `λ`: fibre eigenvalues `λ′ − λ ≠ 0`, normal eigenvalue `λ ≠ 0`, `H¹(Y; ℝ) = 0` on the reducible locus | criterion separates the three | criterion and Check stated |
| §9.1 Morse–Bott `ℂP^{m−1}` | `m = 2`, eigenvalues `λ = 1` (double) and `λ′ = 3, −2` | normal Hessian eigenvalues `3 − 1 = 2`, `−2 − 1 = −3`, `λ = 1` in `r` | all nonzero, Morse–Bott | Check extended |
| §9.2 admissible: the third condition | `b₁ = 0` (all `c₁` torsion) against `c₁` non-torsion | `b₁ = 0`: condition empty, LM18's two conditions suffice; non-torsion: KMOS07 Definition 4.6(3) | kept as KMOS07 states | none |
| §5.5 identification | unknot `rot = 0`, `|t| = 0`; stabilized unknot `rot = 1`, `|t| = −2` | unknot: `Aug = {(ε(t) = −1)}`, one point, consistent; stabilized: `Aug = ∅`, while the variety ignores `|t|` | identification only for `|t_i| = 0` | reordered (C02) |
| §5.5 `ρ`-graded existence | `rot = 1`, `|t| = −2`; `ρ = 0, 1, 2, 3` | `ρ = 0`: needs `|t| = 0`, none; `ρ = 1, 2`: `ρ | 2`, no obstruction; `ρ = 3`: `3 ∤ 2`, `ε(t) = 0` forced, none | consistent with EN18 Remark 4.1 (`ρ | 2 rot`) | clause added |
| §4.2 representative | trivial cylinder `[−1, 1] × S¹ → [−1, 1] × α_i`, weight `m_i` | `∂S = {1} × S¹ − {−1} × S¹`: preserving onto `{1} × α_i`, reversing onto `{−1} × α_i`; degrees sum to `m_i` | represents `0 ∈ H₂(M, α, α)`, first Check holds | reworded only |
| §6.1 filling, third Check | filling of the unknot | negative end empty; `L ∩ {s ≤ T}` compact with boundary `{T} × Λ` | holds with `s` | letter only |
| §1.4, §2.1, §10.2–10.3, Scope locators | the cited passages | CHLS07 §3.2 has `c^Z` and (8); HK19 Definition 2.1 has the `W^{1,2}` form; KPT26 §4.1 and Definition 5.1 have the Conley index and `ℤ_p`-SWF; EN18 Theorem 3.10 is in §3.2 | locators fixed | C01 |

## Checks

Dependency check (`gate --candidate … --only SymplecticContactAndFloerTopologyDictionary`):

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

Section check (`gate --sections … --name SymplecticContactAndFloerTopologyDictionary`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README found no unresolved cross-roadmap citation and no unresolved Lean
name.

Ownership: no construction was added. The regularity and admissibility definitions belong to §9.2's
own moduli spaces. The changed sections cite no new roadmap.

## For the maintainer

- No section id changed, and no name another roadmap cites changed.
- The KPT26 manifest locator is now "§§4.1, 5.2 and Definition 5.1".
- The review's two questions:
  - Tameness. It stays a cited hypothesis class (LM18 Definitions 4.3.1 and 4.3.3), like the
    existence and compactness theorems that use it. It is not restated as a target.
  - `ρ`-graded augmentations. §5.5 now states the existence condition `ρ | |t_i|`.

## Beyond the filed text

- §9.1: the definition of a nondegenerate zero, the criterion at reducible and irreducible critical
  points, and the extended multiplicity Check.
- §9.2: the linearized operator `Q_γ`, regular moduli spaces, the admissibility definition (moved
  from §9.1), the citation for existence of admissible perturbations, and the two normal-operator
  Checks.
- §5.5: the existence condition for `ρ`-graded augmentations.

## Doubts about the filed text

None.

## Filed text

| filed section | README | status |
|---|---|---|
| Moduli space of Seiberg–Witten trajectories | §9.2 | same. The filed statement is unchanged; regular moduli spaces and admissible perturbations are now defined here (F01) |
| Monopole Floer chain complex | §9.3 | same. Its "admissible perturbation" is now defined in §9.2, before §9.3 (F01) |
| Cylindrical capacity | §1.4 | same. Locator CHLS07 §2.1 → §3.2 (C01) |
| Ekeland–Hofer–Zehnder capacity (generalized closed characteristic) | §2.1 | same. Locator HK19 §2.1 → §2.2, Definition 2.1 (C01) |
| Relative first Chern number (representatives of `Z`) | §4.2 | reworded. The definition of a representative is reworded without changing its content (N02) |
| Seiberg–Witten Floer homotopy type | §10.3 (and §10.2) | same. Locator KPT26 §3 → §§4.1 and 5.2 (C01) |
| Scope (invariance of the Chekanov–Eliashberg algebra left out) | Scope and ownership | same. Locator EN18 §3.3 → §3.2, Theorem 3.10 (C01) |
