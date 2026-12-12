# Review of LocalExplicitReciprocity (pull request #5337 at 7c3a59e)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (§LER.1.1 and §LER.1.2 now cite the owners of the crystalline site, the Dieudonné crystal with its Hodge sequence, and the Cartier dual, and §LER.1.2 says how the covariant `D(G)` over `O_K` is obtained from them), and its four small corrections and two format notes are addressed. There are no new findings, no small corrections and two format notes, none blocking. Kato 1999 still could not be read from a legal place, nor could the newly cited Proposition 7.5.5 of Gille–Szamuely; the humans are told so.

## N01 — The module docstring of `Suggested.lean` does not say that the README is the roadmap

`TauCetiRoadmap/LocalExplicitReciprocity/Suggested.lean` now exists and names the headline (§LER.2.2) and the carriers the pins lack, which is what was asked. Its title would read "…: target signatures" in the house form, with one sentence saying that the roadmap is README.md and that this file states nothing because the headline is not statable. With no declaration the file needs no import line and no namespace.

## N02 — In §LER.2.2 the sign `ε` is introduced in prose while the display still carries `(−1)^(h−1)`

"prove the displayed formula with an overall sign `ε ∈ {1, −1}`" (lines 205–206) is followed by the display as Theorem 4.3.1 prints it. The intended reading (the target is the display with `(−1)^(h−1)` replaced by `ε`) is recoverable from the next sentences and from "Sign in the sources"; "with `ε` in place of the printed `(−1)^(h−1)`" would remove the need to infer it.

## Questions for the author

- Does Kato 1999 define `λ_m^s` with the same cup order, the same orientation `x₁ ∧ ⋯ ∧ x_(h−1) ∧ ỹ` of the determinant and the same direction of dualisation as §LER.2.1, and does step 1's factor `(−1)^q` appear in §§5.1.11–5.1.13 with that sign? The article could not be read.
- Is Proposition 7.5.5 of the first edition of Gille–Szamuely (p. 211) the compatibility of the Galois symbol with the Milnor norm and corestriction for finite separable extensions? The sources service finds no legal copy of the book, so the number and page were not checked.

## Previous findings

- R01 — repaired: "*Needs:* CrystallineCohomology §§CR.1.1–CR.1.3" (§LER.1.1); "evaluating the contravariant crystal of `G^D` over `O_K/p^n` on the identity thickening … inverse limit", with AbelianSchemesAndArithmeticModuli §A4.CR.7.2 and §§R07.1.7, R07.2.20 in the needs line (§LER.1.2).
- C01 — repaired: "prove the displayed formula with an overall sign `ε ∈ {1, −1}` determined by the comparison maps and written order of §LER.2.1 … with `ε = +1` in relative height one"; a wording point remains (N02).
- C02 — repaired: the folder has `Suggested.lean`, a module docstring naming §LER.2.2 and the missing carriers, stating nothing (form: N01).
- C03 — repaired: "`O(G) = lim_n O(G[p^n])` and let `N_p` be the norm along multiplication by `p`"; "`T^* = Hom_Λ(T, Λ)`"; `J_n^[q]` defined in step 1; "are to be proved norm compatible".
- C04 — repaired: "The elementary ordered cup-product symbol of §LER.2.1 agrees with the diagonal symbol in the norm–residue comparison of KTheoryFiniteLocalFields §3.0a."
- N01 — repaired: "Section and equation numbers follow the manuscript numbering."; the manuscript page is gone.
- N02 — repaired: "(Gille–Szamuely, first edition, Proposition 7.5.5)" with a reference entry; the locator itself could not be opened (question above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| LER.1.2 covariant `D(G)` from the crystal of `G^D` (changed) | `G = μ_(p^∞)`; `G = ℚ_p/ℤ_p` | μ: `G^D` constant, `coLie(G^D) = 0`, `Lie(G)` rank 1: `Fil⁰ = 0`, jump −1 = `D_dR(ℚ_p(1))`. Constant: `Fil⁰` = all, jump 0 | Hodge sequence and degree −1 consistent with §A4.CR.7.2 | none |
| LER.1.2 identity thickening (changed) | `O_K/p^n → O_K/p^n`, ideal 0 | zero ideal has trivial divided powers, compatible with those on `(p)`; value finite free of rank `h` over `O_K/p^n`; limit free of rank `h` over `O_K` | an object of the site of §A4.CR.7.2 | none |
| LER.2.1 `T^* = Hom_Λ(T, Λ)` (changed) | `Λ = ℤ_p`; `Λ` ramified over `ℤ_p` | `ℤ_p`: equals the `ℤ_p`-dual. Ramified: `Hom_(ℤ_p)(T, ℤ_p) = Hom_Λ(T, 𝔡⁻¹)`, differs by the inverse different | the stated dual is the one with a `Λ`-basis `e^*_i` | none |
| LER.2.2 with sign `ε` (changed) | `h = 1`, `r = 0`; `h = 2` | h=1: `ε = +1 = (−1)^0`, `p^(−m)·(D_ω log θ)(e)·ω`, as Check 2. h=2: 1999 prints −1, 2004 prints + | consistent; KatoEulerSystems §3a.1 also derives the sign | N02 |
| LER.2.2 Check 1 with `ε` | `ω ↦ cω` | product scales by `c^(−(h+r))`, `ω^(⊗(h+r))` by `c^(h+r)`; `ε` unaffected | invariant | none |
| Scope: symbol agrees with §3.0a (changed) | degrees 1, 2 | §3.0a Check: weight one is Kummer, degree two sends `{a,b}` to `κ(a) ∪ κ(b)`; §LER.2.1 cups Kummer classes in written order | same map | none |
| LER.1.2 Check (sampled) | κ perfect, `V = ℚ_p`, `y = log χ` | `log χ = 1 ∪ log χ`; inverse of the cup gives 1, as PadicHodgeRegulators §1.4 | true; excludes `−log χ` | none |
| Sign in the sources (sampled) | Kato 2004 Proposition 10.12 (Kato2004 lines 3170–3171) | 2004 prints `p^(−km)/(k−2)!` with a plus sign and calls it a special case of Theorem 4.3.1; at `h = 2`, `(−1)^(h−1) = −1` | 2004 half verified; 1999 half not readable | none |

The rows for the untouched statements stand as in the previous review, of `7659f44`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| LER.1.1 | CrystallineCohomology §§CR.1.1–CR.1.3 | yes (main) | yes | PD schemes and crystalline sites, crystals, connections |
| LER.1.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-bases and the dimension of differentials |
| LER.1.1 | PadicPeriodRings §§3.1–3.3 | yes (main) | yes | de Rham completion, topology, logarithmic period |
| LER.1.2 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes (main) | yes | contravariant crystal on a `p`-nilpotent base, evaluation on base-compatible thickenings, Hodge filtration, Cartier duality |
| LER.1.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.7–R07.1.9, R07.1.12–R07.1.14, R07.2.20 | yes (main) | yes | Cartier dual, Tate module, connected–étale sequence, formal Lie group, dimension; §R07.2.20 gives `M_cov(G) = M(G^D)` over a perfect field, used for the convention only |
| LER.1.2 | PadicHodgeRegulators §1.4 | yes (main) | yes | Kato's dual exponential |
| LER.2.1 | SelmerIwasawaCohomology §§0.8–0.11 | yes (main) | yes | Kummer identification, limits, cup products |
| LER.2.1 | K2SymbolsBrauer §§5.4–5.8, 10.5–10.6, 10.24–10.25 | yes (main) | yes | Milnor ring, Bass–Tate sequence, transfer, Kato's norm |
| LER.2.2 | EtaleDualityAndPerverseSheavesPartII §1.3 | yes (main) | yes | Epp's theorem |
| Scope and ownership | KTheoryFiniteLocalFields §3.0a | yes (main) | yes | norm-residue comparison and its diagonal symbol |

- Source locators checked against the text: Kato 2004 Proposition 10.12 again (1); Gille–Szamuely Proposition 7.5.5: 0 of 1; Kato 1999: 0.
- Library declarations opened: none (the file states nothing).
- Cross-roadmap citations resolved: 10 of 10 in the changed sections, all on main; the consumers KatoEulerSystems §3a.1 and NonordinaryCMSpecialValues §2.5 still cite §LER.2.2 and read the sign as this head states it.
- Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with no message; it has no declaration, so there is no `#check` comparison and no one-tactic probe.
- Automatic checks: one form check failed (no import line), set aside below.
- Pull request text: the paragraphs on this roadmap agree with the head, including the docstring of `Suggested.lean` and the suppliers of the crystalline site, Cartier duality and the Dieudonné crystal; no correction. No file is changed outside the pull request's own roadmap folders.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, KatoEulerSystems; nothing shared (KatoEulerSystems §3a.1 owns the modular specialisation and the comparison with Proposition 10.12, NonordinaryCMSpecialValues §2.5 the CM specialisation, both citing §LER.2.2; ModularIwasawaMainConjecturesPartII states neither the period rings nor the local law). KTheoryFiniteLocalFields §3.0a owns the norm-residue isomorphism; the scope section now says how the elementary symbol of §LER.2.1 relates to it.

Source independence: changed passages only; 3 passages compared with 1 source (Kato 2004, Proposition 10.12 and §10.3), none shared beyond formulas; largest share Kato 1999, 24 of 30 locators; contents compared with Kato 1999: not possible, its text and table of contents could not be read. The change adds, removes and reorders no layer.

Research link: §LER.2.2 is Theorem 4.3.1 of Kato (1999); Kato (2004), §10, uses its `h = 2` case as Proposition 10.12 to prove the explicit reciprocity law (Theorem 9.5) for the zeta elements of modular forms. Rests on Kato 2004 pp. 189 and 198 as read and on the README's Downstream consumers.

## Not verifiable

- Kato 1999, every locator: the sources service finds no legal copy and the journal is not openly archived. This covers the printed sign `(−1)^(h−1)` and the constant of the headline formula, the hypotheses of §LER.2.1, and the factor `(−1)^q` of step 1.
- Gille–Szamuely, first edition, Proposition 7.5.5, p. 211: the sources service finds no legal source (the publisher's page is not open; the only copy met is on a third party's page and was not used).

Automatic checks set aside as false positives: the check that `Suggested.lean` has an import line; the file holds only its module docstring and states nothing, so it has nothing to import.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kato 1999 carries 24 of the 30 source locators of `TauCetiRoadmap/LocalExplicitReciprocity/README.md` and could not be read: wording and arrangement were not compared with it, and the headline's sign and constant were not checked against it.
- **Scope.** The main source's journal (Adv. Stud. Contemp. Math. (Pusan)) is not openly archived, and the README's numbering follows an unidentified "manuscript numbering" (References); the theorem is restated and used in Kato 2004 (Astérisque 295, §10), which was read.
- **Merge order.** The candidate merge order lists LocalExplicitReciprocity after KatoEulerSystems and NonordinaryCMSpecialValues, which both cite it as a supplier in this pull request; its own suppliers are all earlier.
