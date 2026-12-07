# Review of HorizonThermodynamicsAndUnruh (pull request #4384 at 3540855)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. Target 1.4 is now a well-formed statement (dimension 4, `m > 0`, the wedge, its von Neumann algebra and the boost automorphisms are targets of this roadmap, the boost is an explicit matrix, and the sign `+2π` is fixed by a written strip condition), and I checked that sign against the modular-group form of the theorem. There are four small corrections and one format note, none blocking. The cited articles could not be read legally, and the scope question stays with the human reviewers.

## C01 — The strip condition is said to "follow" VonNeumannAlgebras V10.KMS, but V10.KMS states the opposite ordering on a strip of width 1, with no `β`

A reader who opens V10.KMS to see what "the V10.KMS strip condition at `β = +2π`" (1.4, step 3, line 39) means finds `F(t) = φ(α_t(x) y)`, `F(t+i) = φ(y α_t(x))` on `0 ≤ Im z ≤ 1`; stretching that strip to width `2π` gives the condition this README calls `β = −2π`. The README's own formula in Conventions (line 13: `F(s) = ω(A α_s(B))`, `F(s+iβ) = ω(α_s(B) A)`) is definite and is the one that makes 1.4 true, so nothing stated is wrong; the attribution, and the closing remark "opposite to Tomita–Takesaki's `β = -1`", leave the relation to the supplier to the reader.

The relation is one line: with `A = y`, `B = x` and `F₀(z) = F(−βz + iβ)`, `ω` is `β`-KMS for `α_s` in the README's sense exactly when the group `t ↦ α_{−βt}` satisfies V10.KMS's condition (`F₀(t) = ω(α_{−βt}(x) y)`, `F₀(t+i) = ω(y α_{−βt}(x))`). So 1.4 says that the modular group of `(M(W_R), ω₀)` is `σ_t = α_{−2πt}`. Would replace "Following" by this sentence, replace the parenthesis by "the modular group is the case `β = −1`", and in step 3 say "the strip condition of Conventions".

## C02 — The source of 1.4 has no locator, is not in the reference list, and its line narrates

Line 42 reads "Bisognano & Wichmann 1975; exact theorem/page locator omitted pending direct source verification", and `## References` has no entry for it. A reader cannot find the article from the README, and "pending" dates the text. Add the article to the references (J. J. Bisognano and E. H. Wichmann, *On the duality condition for a Hermitian scalar field*, J. Math. Phys. 16 (1975), 985–1007) and cite its theorem by number once read; until then, say only "theorem number not given". I could not read the article (paywalled), so I name no number.

## C03 — The pull request's description describes the previous head

It says 1.4 "satisfies `TauCeti.CStarAction.IsKMSState` at inverse temperature `2π`", that the target is documented "as non-statable from `Mathlib` alone", that "no roadmap currently on `main`" states the theorem, and lists `TauCeti.CStarAction.IsKMSState` as a supplier. At this head 1.4 is stated on the strip condition for strongly continuous normal automorphism groups at `+2π`, `IsKMSState` is explicitly not used, the suppliers are RelativisticQuantumFieldTheory §3.3, §4.2 and VonNeumannAlgebras V10.KMS, and a new item 1.5 with the Lean declaration `kmsStrip_reverse` was added, which the description does not mention. The description would say so.

## C04 — The module docstring says the pinned Tau Ceti has "no Fock-space … declaration"; it has a fermionic one

`TauCeti/Algebra/Lie/GeneralLinear/Fock.lean` at the pin is a fermionic Fock space (the Clifford algebra of the trace form of `gl n`). What is missing is the bosonic Fock space over a one-particle Hilbert space with its Weyl operators; would say that.

## N01 — 1.1 and 1.3 still share the locator "Unruh (1976), §II"

The descriptions now differ, the locator does not; an equation number for the worldline and one for the temperature would let a reader check each (carried from the previous review).

## Previous findings

- R01 — repaired: step 3 of 1.4 uses "the `VonNeumannAlgebras` (`V10.KMS`) strip condition at inverse temperature `β = +2π` for `α_s`", Conventions give `Λ₁(s)` and the formula; 1.5 checks the reversal. Attribution of the convention: C01.
- R02 — partly repaired: "Let `d = 3 + 1` … and `m > 0`"; `M(W_R) := (⋃ A(O))''` and boost covariance are steps 1 and 2; suppliers cited as §3.3, §4.2. The source is named without locator or reference entry: C02.
- C01 — repaired: the docstring names the missing carriers at the pinned Tau Ceti (one of them too broadly: C04).
- C02 — repaired: "The items in Layers 2 and 3 are consistency checks of the algebraic conventions (`bitArea`, `areaEntropy`, `gibbonsHawkingTemperature`, `horizonBitEnergy`) maintained for downstream consumers (`TightBindingAlphaModel`)."
- N01 — repaired: "The wedge and de Sitter thermal-state theorems are stated by no other roadmap; `1.4` states the first, while the second is outside this roadmap."
- N02 — not repaired: both 1.1 and 1.3 cite "Unruh (1976), Phys. Rev. D 14, 870–892, §II" (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `Λ₁(s)` preserves `W_R` | light-cone coordinates | `x₁'−x₀' = (x₁−x₀)e^{−s}`, `x₁'+x₀' = (x₁+x₀)e^{s}`; both stay positive | wedge invariant | none |
| Conventions: worldline | point `(0, 1/a, 0, 0)`, `s = aτ` | `Λ₁(aτ)(0,1/a,0,0) = (sinh(aτ)/a, cosh(aτ)/a, 0, 0)` | equals `(rindlerTime, rindlerSpace)` | none |
| Conventions: strip condition against V10.KMS | `A=y`, `B=x`, `F₀(z)=F(−βz+iβ)` | `F₀(t)=ω(α_{−βt}(x)y)`, `F₀(t+i)=ω(yα_{−βt}(x))`, `Im` in `[0,1]` ↔ `[0,β]` | `β`-KMS for `α` ⇔ V10.KMS for `t↦α_{−βt}` | C01 |
| 1.4 step 3, sign `+2π` | `β = 2π` in the row above | modular group `σ_t = α_{−2πt}`, i.e. `Δ^{it} = U(Λ₁(−2πt))`, the Bisognano–Wichmann form for `x₁ > |x₀|` | sign consistent | none |
| 1.4 step 3, proper time | `γ_τ = α_{aτ}`, `H(z) = F(az)` | `H(τ + iβ/a) = F(aτ + iβ)`; `β = 2π` gives `2π/a`; matches 1.3 (`T·2π/a = 1`) | consistent | none |
| 1.4 step 2, `IsKMSState` remark | Weyl unitary, `Λ_s f ≠ f` | norm distance `2` (previous review); only strong continuity | remark true | none |
| 1.5 `kmsStrip_reverse` | `G(z)=F(−z)`; `β ≤ 0` | `Im(−z) ∈ [0,β]` ⇔ `Im z ∈ [−β,0]`; `G(s)=g(−s)`; `G(s−iβ)=F(−s+iβ)=h(−s)`. Proved on a copy in six lines; `simp_all` alone does not close it. `hβ` unused | true; README and Lean agree | none |
| 1.5 reading | `g(s)=ω(Aα_s(B))`, `h(s)=ω(α_s(B)A)` | `G(s)=ω(Aα_{−s}(B))`, `G(s+i(−β))=ω(α_{−s}(B)A)` on `−β ≤ Im ≤ 0` | `(−β)`-KMS for `α_{−s}` | none |

The rows for the untouched statements stand as in the previous review, of `3f703de`.

- Source locators checked against the text: 0. Bisognano–Wichmann 1975 was asked for through the sources service (publisher page refused, no legal copy); the Physical Review articles as before.
- Library declarations opened at the pin: `TauCeti/Algebra/Lie/GeneralLinear/Fock.lean` (fermionic); no Weyl-operator, Haag–Kastler or bosonic Fock declaration; `IsKMS*` only under `TauCeti/Analysis/CStarAlgebra/Action/` (the norm-continuous case).
- Cross-roadmap citations resolved on main: VonNeumannAlgebras V10.KMS (read: strip `0 ≤ Im z ≤ 1`, strongly continuous normal groups); RelativisticQuantumFieldTheory §3.3 (free scalar field, mass `m`) and §4.2 (net on bounded open regions, covariance, free scalar net from Weyl unitaries); TightBindingAlphaModel (open) cites this roadmap's `bitArea` and `planckLengthSq` as a consumer.
- Dependency check: `depcheck: 49 roadmaps, 211 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else; single Mathlib import, no `set_option`, no sorried data. The worker's automatic checks all passed. No file changed outside the folder.
- Overlap check: read TightBindingAlphaModel (open), VonNeumannAlgebras, RelativisticQuantumFieldTheory; KMS conditions are owned by VonNeumannAlgebras V10.KMS and Tau Ceti; the wedge algebra and the wedge theorem have no other owner (searched main and the open heads for Bisognano, wedge algebra, `kmsStrip`); `bitArea`, `planckLengthSq` owned here, consumed by TightBindingAlphaModel.
- Source independence: changed passages only; 0 passages compared with 0 sources (no cited text readable); largest share Unruh 1976, 2 of 6 locators; no layer added, contents not compared.
- Research link: Layer 1.4 is the Bisognano–Wichmann theorem for the massive free scalar field (Bisognano and Wichmann 1975, named in 1.4), the operator-algebraic form of the Unruh effect (Unruh 1976, README references). This rests on the README; neither article was read. Layers 2 and 3 link to no result.

## Not verifiable

- The seeded sample (1.1–1.5, 2.1, 2.2, 3.1–3.3): 1.2, 1.5, 2.2, 3.1, 3.3 cite no external source; the locators of 1.1, 1.3 (Unruh 1976), 2.1 (Hawking 1975, Bekenstein 1973), 3.2 (Gibbons–Hawking 1977) and the source of 1.4 (Bisognano–Wichmann 1975) are in paywalled journals with no legal copy found.
- The previous review's two questions on 2.1 (whether Bekenstein 1973 §III–IV supports `4ℓ² log 2`, and which statement of Hawking 1975 §4 gives `1/4`) stay open for the same reason; the passage is unchanged.

## Source issues

- none

## For the human reviewers

- Scope: one target (1.4) is a theorem of mathematical physics, now attributed to Bisognano–Wichmann 1975 without locator; the other sixteen Lean statements are identities among free scalars or functions, marked as checks. The only consumer found is the same author's open TightBindingAlphaModel.
- Scope: `metadata.toml` gives `math.MP`; the four listed references are physics articles and none of their results is stated on mathematical carriers.
- Not tested: Unruh 1976 (largest share of the locators) and Bisognano–Wichmann 1975 could not be read, so wording and arrangement were not compared with any source.
