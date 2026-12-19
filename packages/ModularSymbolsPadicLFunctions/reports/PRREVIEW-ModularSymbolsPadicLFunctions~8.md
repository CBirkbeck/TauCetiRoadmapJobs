# Review of ModularSymbolsPadicLFunctions (pull request #7230 at 20843ae)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 114 changed lines since `328cbd6`. The new §1.4 (finite-level Mazur–Tate elements) was recomputed in the roadmap's own conventions: the independence of representatives, the `[−1]`-eigenvalue, the monomial formula for the evaluator, both norm relations (also at `m = 1`, `ℓ ∥ m` and `ℓ | N`), the primitive character evaluation and the three Checks all hold, and the formulas agree with Kim's Proposition 3.2 and Ota's Proposition 2.2 read at their locators. Accepted, with one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The proof of the norm relations sends the reader to §0.5 for the sign decomposition, which is in §0.3

In the last step of the proof of the norm relations (README line 1284) the text says to pass to signed symbols "using the Hecke equivariance and sign decomposition of §0.5". §0.5 gives the `Γ₁(N)` Hecke operators and their commutation with `ι`; the plus/minus decomposition is the target of §0.3 (the one §1.1 cites as "§0.3 (The plus/minus decomposition)"), and the section's own *Needs:* line already lists §0.3. Writing "the Hecke equivariance of §0.5 and the sign decomposition of §0.3" makes the pointer match.

## N01 — Three code spans in §1.4 close with `)` instead of a backtick

At README lines 1271 (the `U_ℓ`-eigenvalue), 1275 (the normalized `T_ℓ` or `U_ℓ` identity) and 1295 (the `η`-component) a closing backtick was typed as `)`. Each leaves an odd number of backticks in its paragraph, so the rendered page puts prose in code font and formulas outside it from that point to the paragraph's end. Replace each `)` by a backtick.

## Previous findings

- none: the previous report carried no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.4 independence of the representative `a` | `a ↦ a + m`, `T = (1 1; 0 1)`, `P = (zX+Y)^k` | `P\|T⁻¹ = ((z+1)X+Y)^k`; `λ_{j,x+1}` of it `= (z−x)^j = λ_{j,x}(P)` | Pass |
| §1.4 `[−1]`-eigenvalue `±(−1)^(k−j)` | `φ^±(D_{−x}) = ±φ^±(D_x)\|ι`; `m = 1, 2` | coefficient at `−a` is `±(−1)^(k−j)` times that at `a`; at `m ≤ 2` forces `θ^± = 0` for the wrong sign, as `k = j = 0`, `φ^−(D_0) = 0` | Pass |
| §1.4 scaled evaluator on `X^iY^(k−i)` | general `i ≤ j`; `k=2, j=1, i=1`; `i > j` | `λ = j!(k−i)!/(k!(j−i)!)·(−x)^(j−i)`; times `m^j C(k,j)`: `C(k−i,j−i) m^i (−a)^(j−i)`; `XY ↦ 1/2`; `0` for `i > j` | Pass |
| §1.4 norm relation, `ℓ ∤ m` | symbol level with `(1 t; 0 ℓ)`, `diag(ℓ,1)`; `m = 1`; level 11, `ℓ = 2, 3` | `λ_{j,x}(P\|(1 t;0 ℓ)) = ℓ^j λ_{j,(x+t)/ℓ}(P)`; `λ_{j,x}(P\|diag(ℓ,1)) = ℓ^(k−j) λ_{j,ℓx}(P)`; removed lift gives `ℓ^j[ℓ]`; level 11: `[1/2] = (−2−2)/5 = −4/5`, `[1/3] = −3/10` | Pass |
| §1.4 norm relation, `ℓ \| m` | `ℓ² \| m`, `ℓ ∥ m`, `ℓ \| N`; level 11, `(m,ℓ) = (2,2)` | diagonal term `ε(ℓ) ℓ^k c_{m/ℓ}(a)`; coefficient of `ν(θ_{m/ℓ})` at `[a]` is `c_{m/ℓ}(a)` in both cases; `[1/4]+[3/4] = −2·(−4/5) − 1/5 = 7/5` | Pass |
| §1.4 primitive character evaluation | `χ` of parity `η` and `−η`; `m = 1` | `χ(θ) = m^j T_{j,χ}(φ^η)`, `T_{j,χ}(ψ_f) = Ω_MT^η T_{j,χ}(φ^η)`; equals `m^j τ(χ) j!/(−2πi)^j L(f,χ̄,j+1)/Ω_MT^η`; agrees with §1.2 (`½T(φ)`, `Ω_MT = Ω/2`); `τ(1) = 1` | Pass |
| §1.4 imprimitive evaluation by norm relations | `χ` of modulus `mℓ` factoring through `m`; transfer term | `χ(θ_{mℓ}) = (a_ℓ − ℓ^jχ(ℓ) − ε(ℓ)ℓ^(k−j)χ̄(ℓ))χ(θ_m)`; `χ(ν(x)) = \|ker\|·χ'(x)` or `0`; induction on `m/d` ends at `d` | Pass |
| §1.4 Checks | `m = 1, k = j = 0`; augmentation, `ℓ ∤ mN`; `ℓ \| m, ℓ \| N` | `θ_{1,0} = L(f,1)/Ω_MT^+`; multiplier `a_ℓ − 1 − 1`; `ε(ℓ) = 0` leaves `a_ℓ θ_{m,0}` | Pass |
| §1.4 against [Kim MT] Prop. 3.2(1), [Ota MT] Prop. 2.2(1) | `r = i = j + 1`, weight `k + 2` | Kim: `ℓ^(r−1) = ℓ^j`, `ℓ^(k+2−1−r) = ℓ^(k−j)`, `ℓ^((k+2)−2) = ℓ^k`; Ota's factored form expands to the same three terms | Pass |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 | no other roadmap (own §§0.3, 0.5, 0.7, 1.1–1.2 and Mathlib only) | — | — | no cross-roadmap citation in the changed text |

- Source locators checked against the text: 5 of 5 readable ones correct. [Kim MT] §3.2 and Proposition 3.2(1), (2) (`KimMT` lines 744–800, printed pp. 15–16); [Ota MT] §2.2, Proposition 2.2(1), (2), printed pp. 1324–1326 (`OtaMT` lines 224–330), trivial nebentypus as the README says.
- Seeded sample: of the fifteen sampled targets only §1.4 lies in changed text; §§0.5 and 1.1, which it relies on, were read for the Hecke representatives, the `ε`-eigenspace formula and the period normalisation.
- Record of the roadmap: 5 layers at the merge base and at the head; no layer, section or item removed or retitled; one heading added; `Suggested.lean` unchanged (no headline added: §1.4 is not among the roadmap's headline theorems).
- Duplication: no other roadmap on main or open, and neither pinned library, states Mazur–Tate elements of modular forms (searched by object: the group-algebra elements, their norm relations).
- Dependency check output: `depcheck: 47 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: the two `sorry` warnings (lines 75 and 100), no error.
- Files changed outside the folder: none.
- Pull request text: title and description read against the head; each sentence holds (one section added, all moduli and critical integers, nebentypus, both projection formulas, primitive evaluation, the three sources).

Overlap check: read PadicFamilies, ModularIwasawaMainConjectures, ModularForms; nothing shared (none states finite-level Mazur–Tate elements; ModularIwasawaMainConjectures uses only the Mazur–Tate sigma function).

Source independence: changed passages only; 5 passages compared with 2 sources (definition, projection and transfer maps, both norm relations, the proof route, the character evaluation, against `KimMT` and `OtaMT`), none shared; largest share [PS], as counted when the roadmap was reviewed in full; contents not compared (no layer added, removed or reordered).

Research link: §1.4 states the modular elements of Mazur–Tate (1987) in general weight, as used by Ota (2023) for the rank part of the refined conjecture and by Kim (preprint, 2022) with Kato's Euler systems; the roadmap's other layers reach Pollack–Stevens (2011). Rests on the README's references and the two texts read.

Scope: mainstream mathematics — the added section is stated in Mazur–Tate, Duke Math. J. 54 (1987), and Ota, Ann. Inst. Fourier 73 (2023) (venue read from the Numdam copy's title page); Kim's arXiv preprint supplements them. None of the authors is the pull request's author.

## Not verifiable

- [MT87]: the Duke Math. J. text is not openly readable (the DOI leads to a page with no open PDF); the README's sentence that the weight-two plus part lives in the group algebra of `(ℤ/mℤ)ˣ/{±1}` there was not checked against it. The README gives it no numbered locator.

## Source issues

- **Error** in KimMT at §3.2, the definition before Proposition 3.2, printed pp. 15–16: the source says the element uses only the symbol `λ(a) ± λ(−a)` of the fixed sign `(−1)^(r−1)`, with no factor one half; it should be the sum of both signed symbols, each halved and with the `(−1)^(r−1)` twist, as in Ota §2.2, for Proposition 3.2(2) to hold for both parities; affects nothing.

## For the human reviewers

- none
