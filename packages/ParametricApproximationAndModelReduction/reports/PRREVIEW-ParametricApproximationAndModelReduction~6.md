# Review of ParametricApproximationAndModelReduction (pull request #10501 at 74da151)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `42ec43d`. Accepted: no finding. The corrected statement of §5.2 (the retained diagonal solves both reduced Lyapunov equations, and is the pair of Gramians only when the reduced state matrix is Hurwitz), its route and the new Check at a tied cutoff were recomputed by hand and are true, and the Lean signature, which the change does not touch, states exactly the unconditional part. There is one small correction (the Hurwitz clause is attached to a Lean name whose statement does not contain it) and no format note; the text of [BGW] is left to the human reviewers.

## C01 — The Hurwitz clause of §5.2 stands under `balancedTruncation_spec`, whose statement does not conclude it

The README's opening says each Lean headline is stated "with every conclusion the README attaches to it". The bullet of §5.2 (README line 399) now attaches a second conclusion, "If the reduced state matrix is Hurwitz, Sᵣ equals both infinite-horizon Gramians by uniqueness", and the docstring (`Suggested.lean` lines 545–547) repeats it, while the theorem concludes only `Wᵀ V = 1` and the two reduced Lyapunov identities: it has no Hurwitz hypothesis and no integral. A reader who matches the bullet to the declaration looks for a clause that is not there, and "by uniqueness" names no provider at that place.

The clause is true, and its provider is already a supplier: LinearSystemsAndControl §5.2 (`lyapunov_eq_iff`: for Hurwitz `A` the equation `Aᵀ P + P A = −Q` holds exactly when `P` is the integral), applied to `Aᵣ` and to `Aᵣᵀ`. The smallest change would be to say so in both places, for example "…by uniqueness (LinearSystemsAndControl §5.2); this corollary is not part of `balancedTruncation_spec`", and in the docstring "(a consequence, not stated here)".

## Previous findings

- The previous report, on the pull request that added the roadmap, had no finding, small correction or format note open; nothing was owed a repair.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | LinearSystemsAndControl §5.2 (cited for the uniqueness in Conventions and in the supplier contracts; the bullet itself names no section) | yes, on main | yes: `lyapunov_eq_iff`, Hurwitz `A`, any `Q`, unique solution equal to the integral | the section has no `*Needs:*` line; see C01 for the citation at the bullet |

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 `Wᵀ V = Iᵣ` | general, from `Lᵀ U = Y diag(η) Zᵀ` | `Sᵣ^(−1/2) Yᵣᵀ Y diag(η) Zᵀ Zᵣ Sᵣ^(−1/2) = Sᵣ^(−1/2) Sᵣ Sᵣ^(−1/2) = I` | true | none |
| §5.2 route: `P W = V Sᵣ`, `Q V = W Sᵣ` | general | `U Uᵀ L Yᵣ Sᵣ^(−1/2) = U Zᵣ Sᵣ Sᵣ^(−1/2)`; `L Lᵀ U Zᵣ Sᵣ^(−1/2) = L Yᵣ Sᵣ Sᵣ^(−1/2)` | true | none |
| §5.2 reduced equations by congruence "by W and V, respectively" | general | `Wᵀ(AP + PAᵀ + BBᵀ)W = AᵣSᵣ + SᵣAᵣᵀ + BᵣBᵣᵀ`; `Vᵀ(AᵀQ + QA + CᵀC)V = AᵣᵀSᵣ + SᵣAᵣ + CᵣᵀCᵣ` | both 0; order of W, V right | none |
| §5.2 Hurwitz clause | `Aᵣ` Hurwitz; `Aᵣ = 0` (new Check) | Hurwitz: unique solution is the integral, so `Sᵣ` is it; `Aᵣ = 0`: `Sᵣ = 1` solves, integral is 0 | true; hypothesis needed | C01 (placement only) |
| New Check: full system | `A = [[0,1],[−1,−1]]`, `B = (0,√2)ᵀ`, `C = Bᵀ`, `P = Q = I` | `A + Aᵀ = diag(0,−2)`, `BBᵀ = CᵀC = diag(0,2)`; charpoly `λ² + λ + 1`, roots `(−1 ± i√3)/2` | both equations hold; Hurwitz | none |
| New Check: truncation | `U = L = Z = Y = I`, `η = (1,1)`, `r = 1` | `UᵀL = I = Z diag(η) Yᵀ`; `V = W = e₁`; `Aᵣ = A₀₀ = 0`, `Bᵣ = B₀ = 0`, `Cᵣ = C₀ = 0`; residuals `0·1 + 1·0 + 0 = 0`; integrands `e⁰·0·e⁰ = 0` | true as written | none |
| New Check against §5.3 | the gap hypothesis `ηⱼ ≠ ηᵢ` for `i < r ≤ j` | `η₀ = η₁ = 1`: hypothesis fails, and `Aᵣ = 0` is not Hurwitz | no contradiction with `isHurwitz_balancedTruncation` | none |
| `balancedTruncation_spec` (Lean) against the README | signature at `Suggested.lean` lines 548–562 | positive `η`, `r ≤ n`; three conjuncts: `Wᵀ V = 1`, controllability and observability identities with `diagonal (η ∘ castLE)` | equals the unconditional sentence of the bullet; Hurwitz clause absent | C01 |
| Fingerprint record, unit 5.2 | base text against head | base: "has both Gramians equal to Sᵣ"; head: solves both equations, Gramians under a Hurwitz hypothesis, one new Check | conclusion changed, so `strengthened` is right | none |

- Source locators checked against the text: 0 of 1 in the changed passage; [BGW, (3.16), p. 501] could not be read (below). The seeded sample falls in the change only at §5.2.
- Venues verified from Crossref records of the DOIs: [BGW] SIAM Review 57, 483–531 (2015); [CD] Acta Numerica 24, 1–159 (2015); [DHP] Acta Numerica 30, 327–444 (2021).
- Cross-roadmap sections opened on main: LinearSystemsAndControl §5.2 and MatrixFunctionsAndMatrixEquations §6.2 (both state uniqueness with the integral). MinimalRealizationsOfLinearSystems, in an open pull request, cites §§5.1–5.3 here; the ids and subjects are unchanged.
- Record against the merge base: 8 layers, none removed, retitled or added; no heading and no Lean declaration removed, added or restated; nothing changed outside the folder but the pull request's own fingerprint record.
- Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 42ec43dccaf7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and the output of its four `#check` lines, no error. No one-tactic probe: the change touches no statement.
- Pull request text: title and three bullets agree with the head (statement corrected, Check added, docstring changed, record `strengthened`); the docstring's last sentence goes beyond the signature, as C01 says.
- Automatic checks: all passed on this head.

Overlap check: read LinearSystemsAndControl, MatrixFunctionsAndMatrixEquations and ReLUNetworkExpressivity (main) and MinimalRealizationsOfLinearSystems (open); nothing shared. Balanced truncation is owned here; the Lyapunov uniqueness is owned by LinearSystemsAndControl §5.2 and cited, not restated.

Source independence: changed passages only; 3 passages (the bullet, the Check, the docstring) could be compared with 0 sources, since [BGW], the only source the passage cites, could not be read; largest share QMN, 14 of 57 citations, with CD and BGW at 13 each; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 is balanced truncation as surveyed by Benner, Gugercin and Willcox (2015), with the stability argument of Pernebo and Silverman; Layers 1 and 2 are the width and sparsity theory of Cohen and DeVore (2015); Layer 8 the rates of DeVore, Hanin and Petrova (2021). Rests on the README's references and its statement of purpose.

Scope: mainstream mathematics — numerical analysis and approximation theory; headlines carried by Cohen–DeVore, Acta Numerica 24 (2015), Benner–Gugercin–Willcox, SIAM Review 57 (2015), DeVore–Hanin–Petrova, Acta Numerica 30 (2021), venues verified from the Crossref records of their DOIs; the change is a correction and adds no target; the cited formalisation's owner differs from the pull request's author.

## Not verifiable

- [BGW, (3.16), p. 501], the definition of the square-root bases in §5.2: the publisher's page refuses access and no legal copy was found (looked at the DOI's landing page only). The passage's mathematics was checked by computation instead.
- The description's linked run of the author's own checks was not opened; the build and the checks were run here on this head.

## Source issues

- none

## For the human reviewers

- **Not tested.** [BGW], the only source the changed passage cites (README §5.2), could not be read: the locator (3.16), p. 501 and the wording of the changed passage were not compared with it.
