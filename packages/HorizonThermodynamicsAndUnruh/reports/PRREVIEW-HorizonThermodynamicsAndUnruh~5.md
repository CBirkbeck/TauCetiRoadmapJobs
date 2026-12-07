# Review of HorizonThermodynamicsAndUnruh (pull request #4384 at 4579945)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The 14 changed lines repair the previous review's four small corrections; I recomputed the new sentence relating the README's strip condition to VonNeumannAlgebras V10.KMS and the new modular-group form of 1.4 (`σ_t = α_{-2πt}`), and both are correct. There are no small corrections and three format notes, none blocking. The cited articles still could not be read legally, and the scope question stays with the human reviewers.

## N01 — 1.1 and 1.3 still share the locator "Unruh (1976), §II"

The descriptions differ, the locator does not; an equation number for the worldline and one for the temperature would let a reader check each (carried from the previous two reviews).

## N02 — One line of the module docstring of `Suggested.lean` now has 154 characters

The line that ends the new parenthesis ("… together with the weakly continuous `V10.KMS` condition). The wedge and de Sitter thermal-state theorems are stated by no other roadmap;", line 27) exceeds the 100-character limit; break it after the parenthesis.

## N03 — The modular-group form of 1.4 presupposes that `ω₀` is faithful on `M(W_R)`

Step 3 of 1.4 (line 39) says "equivalently, the modular group of `(M(W_R), ω₀)` is `σ_t = α_{-2π t}`". A modular group exists only for a faithful state, and V10.KMS states its uniqueness for faithful normal states. Faithfulness holds here (the vacuum is cyclic for the opposite wedge by Reeh–Schlieder, RelativisticQuantumFieldTheory §4.2, and the two wedge algebras commute), so nothing is false; the sentence would name that input, for example "(`ω₀` is faithful on `M(W_R)` by Reeh–Schlieder and locality)".

## Previous findings

- C01 — repaired: "with `A = y`, `B = x`, and `F₀(z) = F(-β z + i β)`, `ω` is `β`-KMS in this sense iff `t ↦ α_{-β t}` satisfies `VonNeumannAlgebras` `V10.KMS`; the modular group is the case `β = -1`"; step 3 cites "the strip condition of `Conventions`".
- C02 — repaired: "(Bisognano & Wichmann 1975; theorem number not given)", and the article is the first entry of `## References` (J. Math. Phys. 16 (1975), 985–1007).
- C03 — repaired: the description now names `V10.KMS` at `+2π`, "without `TauCeti.CStarAction.IsKMSState`", the suppliers RelativisticQuantumFieldTheory §3.3 and §4.2, and item 1.5 with `kmsStrip_reverse`.
- C04 — repaired: "pinned Tau Ceti has a fermionic Fock space in `TauCeti/Algebra/Lie/GeneralLinear/Fock.lean`, whereas what is missing here is the bosonic Fock space over a one-particle Hilbert space with its Weyl operators and Haag–Kastler net" (line length: N02).
- N01 — not repaired: both 1.1 and 1.3 cite "Unruh (1976), Phys. Rev. D 14, 870–892, §II" (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: strip condition against V10.KMS (changed) | `A=y`, `B=x`, `F₀(z)=F(−βz+iβ)`, `β>0` and `β<0` | `Im(−βz+iβ)=β(1−Im z)`: `Im z∈[0,1]` ↔ `[0,β]` (or `[β,0]`); `F₀(t)=ω(α_{−βt}(x)y)`, `F₀(t+i)=F(−βt)=ω(yα_{−βt}(x))` | equals V10.KMS's `F(t)=φ(α_t(x)y)`, `F(t+i)=φ(yα_t(x))` for `t↦α_{−βt}` | none |
| Conventions: "modular group is the case `β = −1`" (changed) | `β=−1` in the row above | `t↦α_{t}` satisfies V10.KMS, which V10.KMS characterises as `α=σ^φ` | true | none |
| Conventions: sign against a Gibbs state | matrix algebra, `ω=Tr(e^{−βH}·)/Z`, `α_s(B)=e^{isH}Be^{−isH}` | `F(s+iβ)=Tr(e^{−βH}A e^{−βH}α_s(B)e^{βH})/Z=ω(α_s(B)A)`; `σ_t(x)=ρ^{it}xρ^{−it}=α_{−βt}(x)` | README's `β` is the physical one; modular relation agrees | none |
| 1.4 step 3: `β=+2π` ⇔ `σ_t=α_{−2πt}` (changed) | `β=2π` in the first row | V10.KMS for `t↦α_{−2πt}`; `Δ^{it}=U(Λ₁(−2πt))`, the Bisognano–Wichmann form for `x₁>|x₀|` | consistent; needs `ω₀` faithful | N03 |
| 1.4 step 3: proper time (reworded) | `H(z)=F(az)`, `a>0` | `H(τ)=ω(Aα_{aτ}(B))`, `H(τ+2πi/a)=F(aτ+2πi)=ω(α_{aτ}(B)A)`; `β=2π/a`, and `T_U·2π/a=1` (1.3) | consistent | none |
| 1.4 step 3: reversed boost (moved into the parenthesis) | `G(z)=F(−z)` | `G(s)=ω(Aα_{−s}(B))`, `G(s−2πi)=F(−s+2πi)=ω(α_{−s}(B)A)` on `−2π≤Im≤0` | `β=−2π` for `α_{−s}`, as 1.5 | none |

The rows for the untouched statements stand as in the previous review, of `3540855`. The diff changes no Lean statement (the module docstring only).

- Source locators checked against the text: 0 (the diff adds a bibliographic entry and no locator; see Not verifiable).
- Library declarations opened at the pin: `TauCeti/Algebra/Lie/GeneralLinear/Fock.lean` (its docstring: the Clifford algebra of the trace form of `gl n`, "the fermionic Fock space"); no bosonic Fock, Weyl-operator or Haag–Kastler declaration found.
- Cross-roadmap citations resolved on main: VonNeumannAlgebras V10.KMS (strip `0 ≤ Im z ≤ 1`, `F(t)=φ(α_t(x)y)`, `F(t+i)=φ(yα_t(x))`, `α=σ^φ` iff the condition, uniqueness for faithful normal states); RelativisticQuantumFieldTheory §4.2 (free scalar net; vacuum cyclic for every region by Reeh–Schlieder).
- Dependency check: `depcheck: 50 roadmaps, 218 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else. The worker's automatic checks all passed. No file changed outside the folder.
- Pull request text read against this head: no sentence contradicted.
- Overlap check: read TightBindingAlphaModel (open), VonNeumannAlgebras, RelativisticQuantumFieldTheory; KMS conditions are owned by VonNeumannAlgebras V10.KMS and Tau Ceti; the wedge algebra and the wedge theorem have no other owner; `bitArea`, `planckLengthSq` owned here, consumed by TightBindingAlphaModel.
- Source independence: changed passages only; 0 passages compared with 0 sources (no cited text readable); largest share Unruh 1976, 2 of 6 locators; no layer added, removed or reordered, contents not compared.
- Research link: Layer 1.4 is the Bisognano–Wichmann theorem for the massive free scalar field (Bisognano and Wichmann 1975, named in 1.4), the operator-algebraic form of the Unruh effect (Unruh 1976, README references). This rests on the README; neither article was read. Layers 2 and 3 link to no result.

## Not verifiable

- The seeded sample (1.1–1.5, 2.1, 2.2, 3.1–3.3): 1.2, 1.5, 2.2, 3.1, 3.3 cite no external source; the locators of 1.1, 1.3 (Unruh 1976), 2.1 (Hawking 1975, Bekenstein 1973), 3.2 (Gibbons–Hawking 1977) and the source of 1.4 (Bisognano–Wichmann 1975, now with its journal reference and no theorem number) are in paywalled journals; the previous review found no legal copy and I did not look further.
- The earlier questions on 2.1 (whether Bekenstein 1973 §III–IV supports `4ℓ² log 2`, and which statement of Hawking 1975 §4 gives `1/4`) stay open for the same reason; the passage is unchanged.

## Source issues

- none

## For the human reviewers

- Scope: one target (1.4) is a theorem of mathematical physics, attributed to Bisognano–Wichmann 1975 without a theorem number; the other sixteen Lean statements are identities among free scalars or functions, marked as checks. The only consumer found is the same author's open TightBindingAlphaModel.
- Scope: `metadata.toml` gives `math.MP`; the five listed references are physics articles and none of their results is stated on mathematical carriers.
- Not tested: Unruh 1976 (largest share of the locators) and Bisognano–Wichmann 1975 could not be read, so wording and arrangement were not compared with any source.
