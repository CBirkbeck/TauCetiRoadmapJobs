# Review of SeveriBrauerVarietiesAndMerkurjevSuslin (pull request #7211 at 96c6482)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: Hilbert's Theorem 90 for K₂ is now stated for a cyclic extension of degree prime to the characteristic, as Merkurjev–Suslin's Proposition 13.5 and Theorem 14.1 state it, and the characteristic-p statements are left to KTheoryFiniteLocalFields §§3.0 and 3.4 by name. The four small corrections and the format note are applied, and the new squarefree form of the reduced norm criterion in §3.4 was recomputed and holds. There are no small corrections and no format notes; one question for the author is carried over. For a human: the main source, Gille–Szamuely, was again not read.

## Questions for the author

- Step 4 of §1.6 attributes to Gille–Szamuely, Facts 7.6.10, the existence of a global character χ with `χ ∪ κ(a_i) = α_i` for all i whenever such characters exist locally at every place. Is it stated there in this form, and which supplier section provides it? ArithmeticGaloisDuality §§R02.4.3, R02.4.5b and R02.4.6 give Poitou–Tate duality and Grunwald–Wang, not this statement. I could not read Gille–Szamuely from a legal place. (Carried over; the passage did not change.)

## Previous findings

- R01 — repaired: §3.1 reads "let p be a prime different from the characteristic of k"; the fifth bullet of §3.3 and `milnorK_two_no_char_torsion` are gone; the scope section assigns both characteristic-p statements to KTheoryFiniteLocalFields §§3.0 and 3.4, "this roadmap states neither".
- C01 — repaired: §1.3 has the Check "over `ℚ_7` with m = 3, the residue here of `κ(3) ∪ κ(7)` is `κ(3)`, while the residue of K2SymbolsBrauerPartII §1.6 … gives `-κ(3) = 2κ(3)`".
- C02 — repaired: §3.4 adds under "Deduce" the item "Squarefree degree (Merkurjev–Suslin, Theorem 12.2)" with its derivation from the prime case; the last Check and the scope section say squarefree.
- C03 — repaired: Downstream consumers now lists §§0.2, 0.3, 0.6, 1.2, 1.3, 1.4, 1.5, 2.1, 2.2, 2.3 and 2.5 for NormVarietiesAndRostVarieties and §1.2 for K2SymbolsBrauerPartII, which is what those READMEs cite.
- C04 — repaired: the sentence "SeveriBrauerVarietiesAndMerkurjevSuslin §3.4 uses §§1.6 and 2.2 in degree two" is removed from the NormResidueIsomorphism README.
- N01 — repaired: §2.1 reads "For every i ≥ 0, also when i + 1 > 2, the same argument gives … because only the terms `K₂`, `K₁` and `K₀` of the Gersten resolution of `𝒦_{i+1}` enter its i-th cohomology".

## Verified sound

| statement | instances tried | values computed (README / check) | result | change |
|---|---|---|---|---|
| 1.3 Check, sign against K2SymbolsBrauerPartII §1.6 | `ℚ_7`, m = 3, u = 3, π = 7 | cubes mod 7 are {1, 6}; `κ(3) ≠ 0`, order 3; here `κ(3)`, there `−κ(3) = 2κ(3)`; differ iff `κ(3) ≠ 0` | holds; §1.6 there states `P_up δ_up(κ(u)∪κ(π)) = −κ(ū)` | none |
| 2.1 `H^i(X, 𝒦_{i+1})` for every i | i = 0; i ≥ 2 | i = 0: `0 → ⊕_{codim 0} κ(x)^× → ⊕_{codim 1} ℤ`, kernel `O(X)^×`; i ≥ 2: only `K₂, K₁, K₀` in degrees i−1, i, i+1 | holds as reworded | none |
| 2.5 injectivity, p invertible in k | p = char k | case excluded now; Gille–Szamuely 8.3.1 is said by the README to carry the same hypothesis | consistent with §3.1 | none |
| 3.1 Hilbert 90 for K₂, prime degree and degree m | ℂ/ℝ; Mer82 13.5, 14.1 | `N∘i = 2`; 13.5: cyclic of degree p ≠ char F; 14.1: cyclic of degree n prime to char F | statement equals the source's | none |
| 3.3 after removing the char-p bullet | ℝ, m = 2; remaining five bullets | `{−1, b} ∈ {0, {−1,−1}}`; each bullet has m, ℓ or p invertible; "first and fourth" are generation and torsion, as in Lean | holds | none |
| 3.4 squarefree degree, ⇒ | maximal subfield M of D | `[M:k] = ind A ∣ r`, r prime to char, so separable; `[A]∪κ(N x) = Cor(Res[A]∪κ(x)) = 0` | holds | none |
| 3.4 squarefree degree, ⇐ | r = 6; trivial Sylow p-subgroup; r = p | index of `A_{E_p}` divides `gcd(r, p^a) ∈ {1, p}`; trivial Sylow: `E_p = L`, B split; `μ_r → μ_p` by `r/p`, a unit mod p; `gcd(r, [E_2:k], [E_3:k]) = 1` since `p ∤ [E_p:k]`; `c^r = Nrd(c)` | holds; Mer82 12.2 states squarefree r prime to char F with `H³(F, μ_r^{⊗2})` | none |
| Scope: char-p statements left to KTheoryFiniteLocalFields | its §§3.0, 3.4 | §3.0: `Kₙᴹ(F)[p] = 0`, every n, char p; §3.4: `0 → K₂(F) → K₂(L) → K₂(L) → K₂(F)` exact for Artin–Schreier L | stated there as described | none |
| Lean, three remaining theorems | elaborated types | unchanged statements; binders `Field`, `NeZero n`, `IsPrimitiveRoot`, `IsUnit (m : F)` present | holds | none |

The rows for the untouched statements stand as in the previous review, of `ae008d8`.

Supplier citations of the changed sections (each cited heading opened at this head):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | K2SymbolsBrauer §§9.11, 9.15, 9.16, 10.5, 10.10, 10.24 | yes | yes | Milnor residue and specialisation, dependence on the uniformiser, last-factor sign convention, Bass–Tate sequence, Weil reciprocity, norms; *Needs:* line unchanged |
| 1.3 | ProfiniteCohomology §§9.6, 10.1, 10.3, 10.4, 10.5, 10.7, 11.5, 11.6, Layer 12 | yes | yes | Kummer isomorphism, corestriction, annihilation by the index (for the pro-p group P), `cd_p Ẑ = 1` and closed subgroups (for I/P), cup product |
| 1.3 | ArithmeticGaloisDuality §R02.2.1 | yes | yes | Hochschild–Serre for a closed normal subgroup; statement 4 of its degeneration paragraph is the two-row long exact sequence |
| 1.3 | EtaleCohomologyFoundations §F.3a | yes | yes | henselian trait, inertia, wild inertia and the tame character `σ ↦ σ(π^{1/ℓⁿ})/π^{1/ℓⁿ}`, for ℓ prime to the residue characteristic |
| 1.3 (Check) | K2SymbolsBrauerPartII §1.6 | yes | yes | residue with `κ(u)∪κ(π) ↦ −κ(ū)` |
| 2.1 | K2SymbolsBrauer §§5.4, 7.2, 9.11, 9.13, 9.18, 10.10, 10.24, 10.27, 10.29, 11.6, 11.7 | yes | yes | *Needs:* line unchanged |
| 2.1 | SchemeKTheoryOperations §§4.5, 4.6 | yes | yes | Gersten exactness for Quillen K-theory |
| 2.1 | SchemeAndStackFoundations §5.1 | yes | yes | |
| 2.5 | SchemeKTheoryOperations §§4.5, 4.6, 5.5 | yes | yes | *Needs:* line unchanged |
| 2.5 | GeneralAlgebraicKTheory §7.7 | yes | yes | |
| 2.5 | K2SymbolsBrauer §§7.2, 11.6, 11.7 | yes | yes | |
| 3.1 | K2SymbolsBrauer §§5.2, 5.4, 9.11, 10.5, 10.24, 10.27 | yes | yes | *Needs:* line unchanged |
| 3.1 | ProfiniteCohomology §9.5 | yes | yes | Hilbert 90 |
| 3.3 | K2SymbolsBrauer §§5.4, 9.11, 10.24 | yes | yes | |
| 3.3 | K2SymbolsBrauerPartII §§2.1, 2.2 | yes | yes | |
| 3.3 | SemisimpleAlgebras §6.1 | yes | yes | |
| 3.4 | K2SymbolsBrauer §§5.4, 9.11, 10.24, 10.25 | yes | yes | |
| 3.4 | ProfiniteCohomology §§10.3, 10.4, 10.5, Layer 12 | yes | yes | restriction, corestriction, cup product |
| 3.4 | SemisimpleAlgebras §§6.2, 6.3 | yes | yes | new: splitting fields and the index, for the squarefree case |
| Scope | KTheoryFiniteLocalFields §§3.0, 3.4 | yes | yes | a deferral, not a need; no edge from this roadmap |

- Source locators checked against the text: 3 (Mer82 Theorem 12.2, line 1031; Proposition 13.5, line 1124; Theorem 14.1, line 1131). All support the text.
- Cross-roadmap citations resolved at this head: the 20 rows above; the consumer list against the citing READMEs of NormVarietiesAndRostVarieties, NormResidueIsomorphism, K2SymbolsBrauerPartII, KTheoryFiniteLocalFields and LogicAndDefinabilityInNumberTheoryPartII (sections cited there equal the sections listed here).
- Automatic checks: all passed. Dependency check: `depcheck: 53 roadmaps, 187 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. No statement of the file changed; one theorem was removed.
- Changes outside the folders of this pull request: none.
- The pull request's title and description agree with this head: Hilbert 90 "of degree prime to the characteristic", the criterion "in squarefree degree", the characteristic-p statements left to KTheoryFiniteLocalFields §§3.4 and 3.0.
- Overlap check: read K2SymbolsBrauerPartII, K2SymbolsBrauer and KTheoryFiniteLocalFields; p-torsion of K₂ in characteristic p and Artin–Schreier Hilbert 90, owner KTheoryFiniteLocalFields §§3.0, 3.4, now deferred to by name; the degree-two Galois residue, owner K2SymbolsBrauerPartII §1.6, sign compared in §1.3; nothing else shared by the changed passages.

Source independence: changed passages only; 3 passages compared with 1 source (Mer82), none shared beyond forced wording; largest share Gille–Szamuely, 78 mentions in the README; its text and contents were not read, so the wording was not compared with it. The diff adds, removes and reorders no layer.

Research link: §§0.6, 2.3 and 2.5 make the Severi–Brauer variety of a symbol the degree-two Rost variety, the base case of the Voevodsky–Rost proof of the norm residue theorem (Haesemeyer–Weibel 2019, Proposition 1.25); §3.2 is Merkurjev–Suslin 1982, Theorem 11.5. Rests on the README and on Hae19 and Mer82, both read.

Scope: mainstream mathematics — Gille–Szamuely, Cambridge University Press 2006 (publisher's page, previous round); Merkurjev–Suslin, Izv. Akad. Nauk SSSR Ser. Mat. 46:5 (1982), read from the article's own heading; Haesemeyer–Weibel, Princeton University Press 2019, DOI registered to the publisher. No source author matches the pull request's author.

## Not verifiable

- Gille–Szamuely, *Central Simple Algebras and Galois Cohomology*, both editions: no copy from a legal place. Its locators in the changed passages (Remark 8.2.8, Theorem 8.3.1, Corollary 8.3.7, Theorem 8.4.1, Remark 8.4.2 and Exercise 8.5) are unchecked; those of the seeded sample in untouched sections remain unchecked as before.

## Source issues

- none

## For the human reviewers

- Not tested: Gille–Szamuely carries most of the README's locators and was not read; wording and arrangement were not compared with it.
- Licence: the sources cache holds a copy of Gille–Szamuely fetched from a page that is neither the authors' nor the publisher's. I did not use it; whether it may be used is yours to decide.
