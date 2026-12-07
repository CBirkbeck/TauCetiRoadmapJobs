# Review of HorizonThermodynamicsAndUnruh (pull request #4384 at 09f7963)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The 7 changed lines repair two of the previous review's three format notes; the new clause of 1.4 (the vacuum is faithful on `M(W_R)`, hence the modular group is `σ_t = α_{-2πt}`) is correct, and the added DOI resolves to the cited article. There are no small corrections and three format notes, none blocking. The cited articles still could not be read legally, and the scope question stays with the human reviewers.

## N01 — 1.1 and 1.3 still share the locator "Unruh (1976), §II"

The descriptions differ, the locator does not; an equation number for the worldline and one for the temperature would let a reader check each (carried from the previous three reviews).

## N02 — The Reeh–Schlieder theorem of RelativisticQuantumFieldTheory is proved in §4.15; §4.2 has it as a Check

Step 3 of 1.4 (line 39) cites "Reeh–Schlieder, `RelativisticQuantumFieldTheory` §4.2". On main, §4.2 states the cyclicity of the vacuum for the free scalar net in a Check ("its vacuum is cyclic for every region by Reeh–Schlieder"), which is the statement used here, while the theorem itself is a target of §4.15. The citation would read "§4.2 (with §4.15)"; nothing is wrong as it stands.

## N03 — One docstring line of `Suggested.lean` has 101 characters

The first line of the docstring of `clausius_density` (line 166) is one character over the 100-character limit. The line the previous review named (line 27) is now within it.

## Previous findings

The previous report had no finding and no small correction; its three format notes:

- N01 — not repaired: both 1.1 and 1.3 cite "Unruh (1976), Phys. Rev. D 14, 870–892, §II" (N01 above).
- N02 — repaired: "Haag–Kastler net, together with the weakly continuous `V10.KMS` condition)." now ends its line; the next begins "The wedge and de Sitter thermal-state theorems …" (75 characters).
- N03 — repaired: "equivalently, since `ω₀` is faithful on `M(W_R)` by Reeh–Schlieder, `RelativisticQuantumFieldTheory` §4.2, and because the algebras of the two wedges commute, the modular group of `(M(W_R), ω₀)` is `σ_t = α_{-2π t}`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 step 3: `ω₀` faithful on `M(W_R)` (changed) | `x ∈ W_R`, `y ∈ W_L = {x₁ < −|x₀|}`; `x=(0,1,0,0)`, `y=(0,−1,0,0)` | `(x−y)₁ > |x₀|+|y₀| ≥ |x₀−y₀|`; sample `(x−y)² = 0 − 4 < 0`: spacelike, so `M(W_L) ⊂ M(W_R)'`; `Ω` cyclic for `A(O)`, `O ⊂ W_L` | `Ω` separating for `M(W_R)`; `ω₀` faithful | none |
| 1.4 step 3: `β=+2π` ⇔ `σ_t=α_{−2πt}` (changed) | `F₀(z)=F(−2πz+2πi)` | `F₀(t)=ω(α_{−2πt}(x)y)`, `F₀(t+i)=F(−2πt)=ω(yα_{−2πt}(x))`: V10.KMS for `t↦α_{−2πt}`; with faithfulness V10.KMS gives `σ^ω=α_{−2π·}` | true; `Δ^{it}=U(Λ₁(−2πt))` | none |
| References: DOI `10.1063/1.522605` (added) | Crossref record of the DOI | title "On the duality condition for a Hermitian scalar field", Bisognano, Wichmann, vol. 16, pp. 985–1007, print 1975 | matches the entry | none |

The rows for the untouched statements stand as in the previous review, of `4579945`. The diff changes no Lean statement (a line break in the module docstring only).

- Source locators checked against the text: 0 (the diff adds a DOI and no locator; the DOI's metadata was checked against Crossref).
- Library declarations opened at the pin: none new (the diff cites none).
- Cross-roadmap citations resolved on main: RelativisticQuantumFieldTheory §4.2 (free scalar net: isotony, locality from `supp E`, covariance; vacuum cyclic for every region by Reeh–Schlieder, in its Check), §4.15 (the Reeh–Schlieder target); VonNeumannAlgebras V10.KMS (present).
- Dependency check: `depcheck: 52 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else. The worker's automatic checks all passed. No file changed outside the folder.
- Pull request text read against this head: no sentence contradicted; the change (a clause of 1.4, a DOI, a line break) alters nothing the description states.
- Overlap check: read TightBindingAlphaModel (open), VonNeumannAlgebras, RelativisticQuantumFieldTheory; KMS conditions are owned by VonNeumannAlgebras V10.KMS and Tau Ceti; Reeh–Schlieder by RelativisticQuantumFieldTheory §4.15; the wedge algebra and the wedge theorem have no other owner; `bitArea`, `planckLengthSq` owned here, consumed by TightBindingAlphaModel.
- Source independence: changed passages only; 1 passage (the new clause of 1.4) compared with 0 sources (no cited text readable; the clause is a statement of under twenty words of standard content); largest share Unruh 1976, 2 of 6 locators; no layer added, removed or reordered, contents not compared.
- Research link: Layer 1.4 is the Bisognano–Wichmann theorem for the massive free scalar field (Bisognano and Wichmann 1975, named in 1.4), the operator-algebraic form of the Unruh effect (Unruh 1976, README references). This rests on the README; neither article was read. Layers 2 and 3 link to no result.

## Not verifiable

- The seeded sample (1.1–1.5, 2.1, 2.2, 3.1–3.3): 1.2, 1.5, 2.2, 3.1, 3.3 cite no external source; the locators of 1.1, 1.3 (Unruh 1976), 2.1 (Hawking 1975, Bekenstein 1973), 3.2 (Gibbons–Hawking 1977) and the source of 1.4 (Bisognano–Wichmann 1975, no theorem number) are in paywalled journals; earlier reviews found no legal copy and I did not look further. None of these passages changed.
- The earlier questions on 2.1 (whether Bekenstein 1973 §III–IV supports `4ℓ² log 2`, and which statement of Hawking 1975 §4 gives `1/4`) stay open for the same reason.

## Source issues

- none

## For the human reviewers

- Scope: one target (1.4) is a theorem of mathematical physics, attributed to Bisognano–Wichmann 1975 without a theorem number; the other sixteen Lean statements are identities among free scalars or functions, marked as checks. The only consumer found is the same author's open TightBindingAlphaModel.
- Scope: `metadata.toml` gives `math.MP`; the five listed references are physics articles and none of their results is stated on mathematical carriers.
- Not tested: Unruh 1976 (largest share of the locators) and Bisognano–Wichmann 1975 could not be read, so wording and arrangement were not compared with any source.
