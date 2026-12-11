# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #4856 at 4278eb6)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 24 changed lines since `d2ef351`. It checked the new §2.16 against BCGP25's proof of Lemma 8.3.1, its three supplier citations on `main`, its consumer AbelianSurfacesModularity §3.1, the five added list lines, the dependency check and the elaboration of `Suggested.lean`. The mathematics of §2.16 holds as stated, computed on the level-23 weight-one form. Two of its inputs have no proper owner, however. It makes the 2-adic Hilbert Hida families in parallel weight its own target, although they belong to PadicFamilies Layer 5 and the open #5277 states them too. It also uses the Galois representation of a parallel-weight-one Hilbert form, which none of the roadmaps it may cite provides. There is one small correction and no format note, and nothing is left for a human to decide.

## R01 (P2) — §2.16 makes the 2-adic Hilbert Hida families in parallel weight its own target, so once #5277 merges they have two owners, while the layer they belong to does not state them

After both pull requests merge, two places would build Hilbert Hida families at `p = 2` with classical control in parallel weight two:
- this §2.16;
- NoncommutativeAndEquivariantIwasawa §F.9 together with PadicFamilies §5.15, both added by #5277 (same author).

An implementer cannot tell which one to formalise. Line 429 of the README says that "over `F` the dyadic Hilbert analogue in parallel weight two is part of this target, as in the source, PadicFamilies Layer 5 being stated for odd `p`". Yet the *Needs:* line cites only PadicFamilies §0.18. On `main`:
- §0.18 is over ℚ ("Take `p=2`, an odd tame level `N₀`", PadicFamilies README line 947);
- PadicFamilies §5.1 assumes "`p` odd" (line 2588);
- NoncommutativeAndEquivariantIwasawa §F.5 opens "For odd `p`" (line 2432).

At #5277's head (`010f360`), NoncommutativeAndEquivariantIwasawa §F.9 builds the Hilbert coefficient families for "`p` any prime, including `2`", with ordinary control at every `k ≥ 2`. Its PadicFamilies §5.15 extends §§5.10–5.13 to them, and that pull request's PadicFamilies consumer line names this roadmap's own new §6.16 as their user. This pull request's description mentions §5.15 only as a merge conflict.

The repair is to replace that sentence with a citation of one owner. Either:
- cite NoncommutativeAndEquivariantIwasawa §F.9 and PadicFamilies §5.15 as they stand at #5277's head, and name #5277 as a dependency in the description; or
- state parallel-weight 2-adic Hilbert control in this pull request as a section at the end of PadicFamilies Layer 5, and have #5277 cite it instead of adding its own.

§2.16 keeps what is genuinely its own:
- the ordinarity of the 2-stabilizations;
- that their weight-one eigensystems are points of the family;
- the base change to `F′`.

## R02 (P2) — the representation `r_f` of a parallel-weight-one Hilbert eigenform is supplied neither by §2.16's citations nor by any roadmap it may cite

§2.16 uses `r_f` three times:
- its hypothesis is that "`r_f : G_F → GL₂(ℂ)` is unramified at every place above 2";
- its conclusion compares `r̄_π^ss` with `r̄_f^ss`;
- its route gets ordinarity from "The Hecke roots of `f` at a place above 2 are roots of unity", which needs `r_f` to be compatible with the local components of `f` at the places above 2.

No source available to §2.16 provides it:
- The cited AutomorphicGaloisRepresentations §§3.11–3.14 are stated for infinity type `(k,w)` with `k_τ ≥ 2` (that roadmap's Conventions, line 102), and its weight-one §2.10 is over ℚ.
- HilbertModularVarietiesAndShimuraCurves R18.3.29 covers parallel weight `k ≥ 2` (line 3993).
- The weight-one Hilbert realization on `main` is in ModularityAndLanglandsExtensions §1.8 (line 312). That roadmap is placed after this one in the merge order (position 270 against 185), so citing it would be an upward edge.

The smallest repair is to make the attachment part of the hypothesis, which is how the consumer AbelianSurfacesModularity §3.1 has it from odd Artin modularity. Take:
- `r_f` totally odd, irreducible and of finite image;
- `f` of level prime to 2;
- at every finite place `v` prime to the level, the Hecke polynomial of `f` equal to the characteristic polynomial of `r_f(Frob_v)`.

The Hecke roots at `v | 2` are then eigenvalues of a matrix of finite order. Alternatively, cite a weight-one Hilbert attachment that an earlier supplier states.

## C01 — π′ is cuspidal unconditionally, so the clause "and is cuspidal when `r̄_f|G_(F′)` is absolutely irreducible" (line 425) understates the result

The clause suggests that cuspidality can fail, and a consumer might carry a residual hypothesis it does not need. It cannot fail. Run the base change through a cyclic tower from `F` to `F′`. GL2AutomorphicRepresentationsAndTransfer R17.4.5 says a step's output is noncuspidal only for a quadratic step with `π ≅ AI_{K/F}(θ)`, where here `K ⊆ F′` is totally real. Then `π_∞` would be a principal series at every real place, not the weight-two discrete series. Weight two persists along totally real steps, so every output is cuspidal. The fix would be to state cuspidality without the condition, and to keep the residual irreducibility where it does work: the A₅ image survives the base change (Check 2).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.16: 2-stabilizations ordinary | `F = ℚ`, `f = η(z)η(23z)`, character `(−23/·)` | `a₂ = −1`, `χ(2) = 1`; `X² + X + 1`, roots `ζ₃^{±1}`, 2-adic units | holds | none |
| same, unramified-at-2 dropped | `π_{f,v}` supercuspidal at `v | 2` | no unit `U_v`-eigenline (as in §2.1's Check) | hypothesis needed | none |
| §2.16: `ψ` totally even | a complex conjugation `c` | `det r_π(c) = −1`, `ε⁻¹(c) = −1`, so `ψ(c) = +1` | holds | none |
| §0.18 parity through weight one | level 23, `k = 1 → 2` | `χ₋₂₃(−1)ε₂(−1) = (−1)^k`: `ε₂` even at `k = 1`, odd at `k = 2`; level 92, `ψ = χ₉₂` | consistent | none |
| §2.16: `F′` totally real, `det r_{π′} = ε⁻¹` | `ψ = χ₉₂` | `F′ = ℚ(√23)` real; `ψ|G_{F′} = 1` | holds | none |
| §2.16: residual match and cuspidality of `π′` | `r̄_f` image `S₃`, field `H` = Hilbert class field of `ℚ(√−23)` | `H ∩ ℚ(√23) = ℚ`, so image stays `S₃`, irreducible | holds | none |
| §2.16: `π′` cuspidal without residual hypothesis | quadratic step, `π = AI_{K/F}θ`, `K` totally real | real components principal series, not `D₂` | condition superfluous | C01 |
| Check 1 | `Sym³` of weights | `{0,0} → {0,0,0,0}`; `{0,1} → {0,1,2,3}` | true | none |
| Check 2 | `det r̄_f = 1` | `ℤ₂ˣ = 1 + 2ℤ₂`, so `ε̄ = 1`, `ψ̄ = 1`, `ψ` of 2-power order; A₅ perfect, image kept; `χ₉₂` order 2 | true | none |
| BCGP25 locator | proof of Lemma 8.3.1 | lemma on printed p. 184; weight-one, Hida and weight-two steps on p. 185 (BCGP25 lines 8508–8544) | supports; source assumes projective triviality at 2 | none |
| R01: owners of 2-adic Hilbert families | PadicFamilies §0.18, §5.1; NAEI §F.5; #5277 §F.9, §5.15 | `p = 2` over ℚ only; `p` odd; `p` odd; every `p` including 2 | two owners | R01 |
| R02: supply of `r_f` | AGR Conventions; HMVSC R18.3.29; MLE §1.8 | `k_τ ≥ 2`; `k ≥ 2`; weight one, but merge position 270 > 185 | unsupplied | R02 |
| list lines 444, 924, 991, 1013, 1044 | §2.16's *Needs:*, ASM §3.1, R17.4.11, §0.18, arXiv title page | each names only a section §2.16 cites, or its consumer; BCGP25 authors and title match v1 page 1 | true | none |
| §4.3 headline (unchanged) | `k[[x,y,z,w]]`, `I = (xz, yw)`; `k[[x,y]]`, `I = (xy)` | `V(x,y) ∩ V(x,w)` has dimension 1 = d − r − 1; `r = d − 1` disconnects | holds, bound sharp | none |
| §4.20 headline (unchanged) | `C = ℤ_p`, `R = T = ℤ_p[X]/(X² − pX)` | `η = (p)`; `Φ = (X)/(pX) ≅ ℤ_p/p`; both lengths 1 | equality, complete intersection | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.16 | PadicFamilies §0.18 | yes, `main` | over ℚ yes (odd tame level, classical cuspidal control `k ≥ 2`); over general `F` no | R01 |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer R17.4.11 | yes, `main` | yes: solvable normal base change, local parameters by restriction, ordinary consequences exported | cuspidality via R17.4.5 (C01) |
| §2.16 | AutomorphicGaloisRepresentations §§3.11–3.14 | yes, `main` | for `r_π`, `r_{π′}` yes (determinant, oddness, base change = restriction); for weight-one `r_f` no | R02 |
| line 924 | AbelianSurfacesModularity §3.1 | yes, this head | its *Needs:* cites §2.16 and its route uses it as stated | none |

- Downstream use: AbelianSurfacesModularity §3.1's GL₂ seed, 5 clauses:
  - weight-one `f` from the Artin lift → ModularityAndLanglandsExtensions §1.9, on the consumer's side;
  - unramified above 2 → the consumer's solvable base change (GL2ModularityLifting §1.7);
  - Hida family at 2 over `E⁺` → no single owner (R01);
  - weight-two `π` with matching residual representation → §2.16 and AGR §§3.11–3.14;
  - trivial central character and cuspidal `π′` → R17.4.11 with §2.16 (C01).
- Source locators checked: 1 (BCGP25, proof of Lemma 8.3.1, pp. 184–185), plus the reference entry against the arXiv v1 title page.
- Cross-roadmap citations resolved: 16, namely:
  - PadicFamilies §§0.18, 5.1, 5.10 on `main`;
  - NAEI §F.5;
  - GL2 R17.4.5, R17.4.11;
  - AGR Conventions, §§2.10, 3.10–3.14;
  - HMVSC R18.3.29;
  - MLE §§1.8–1.9;
  - ASM §3.1 at this head;
  - at #5277's head: NAEI §F.9, PadicFamilies §5.15, and this roadmap's §6.16.
- Library declarations opened: none (`Suggested.lean` is unchanged by the diff).
- Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`.
- Elaboration (`lake env lean`): four `declaration uses sorry` warnings, at lines 39, 50, 75 and 105, and nothing else.
- Record against the merge base: no layer or heading removed or retitled; one heading added (§2.16), placed after the last unit of Layer 2 with the next free id. Nothing changed outside the folders the pull request names as its own.
- Overlap check: read ClassicalSerreModularity (main and its open revisions), GL2ModularityLifting (main) and PadicFamilies (main, #5277, #5337). Two objects are shared with this roadmap:
  - 2-adic Hilbert Hida families: no owner on `main`; #5277 assigns them to NAEI §F.9 and PadicFamilies §5.15, and §2.16 claims them (R01);
  - weight-one Hilbert Galois representations: owner ModularityAndLanglandsExtensions §1.8, later in the merge order (R02).
- Source independence: changed passages only. Five passages (the §2.16 statement, its locator, its route, and its two Checks) were compared with 1 source (BCGP25, proof of Lemma 8.3.1). The longest shared run is the standard phrase "ordinary cuspidal automorphic representation … of weight 0". No layer is added, removed or reordered, so the arrangement was not compared.
- Research link: the README's headlines are Skinner–Wiles' conditional Theorem B, de Smit–Rubin–Schoof's criterion and Washington's theorem (README Summary). §2.16 is the dyadic Hida step of Boxer–Calegari–Gee–Pilloni (2025), in the proof of Lemma 8.3.1, which they use for Theorem 8.3.2. It reaches that theorem through AbelianSurfacesModularity §3.1. This rests on the README and BCGP25 p. 185.

## Not verifiable

- The quoted pull-request description is cut off before its notes on other open pull requests; the rest was read from the pull request at a later head (`b28c3ed`).
- Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap's folder, run again without the pull request's list of its own folders, counted the 49 other roadmap folders it changes as changes outside this folder. A change outside the folder would matter, because it would escape this review. Here each of those folders is named as this pull request's own and has a review of its own, so nothing escapes.

## Source issues

- none

## For the human reviewers

- none
