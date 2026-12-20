# Review of SelmerIwasawaCohomology (pull request #7290 at adf6ae5)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 31 changed lines since `ead5979`. The new block of §4.9 (lattice rank and finite-quotient count, its Check and its *Needs* line) was recomputed and is mathematically correct, including at `p = 2`; its citations of ArithmeticGaloisDuality and ClassFieldTheory hold. One finding: §4.9 now takes the de Rham dimension formula from PadicHodgeRegulators §1.5, a roadmap that itself needs §4.9, so the two roadmaps supply each other; an earlier supplier already states what is used. Three small corrections (two of them on untouched text), no format note, nothing left for a human to decide.

## R01 (P2) — §4.9 now needs PadicHodgeRegulators §1.5, while PadicHodgeRegulators needs §4.9: the two roadmaps supply each other

On `main` the supply between the two roadmaps runs one way: PadicHodgeRegulators consumes this roadmap in five *Needs* lines (§1.6 cites "SelmerIwasawaCohomology §4.9"; §1.9 cites §4.26; §1.10 cites §4.7; two more in Layers 2 and 8), its Layer 1 Dependencies name §§4.9 and 4.26, and this README cites PadicHodgeRegulators nowhere. The new route sentence of §4.9 (line 2477, "use the rational dimension formula of PadicHodgeRegulators §1.5") and the new *Needs* item (line 2499) reverse that for one section: Layer 4 here now needs Layer 1 there, and Layer 1 there needs Layer 4 here. PadicHodgeRegulators also stands some 270 places after this roadmap in the merge order. No cycle arises among the sections themselves (§1.5 there needs its §§1.1, 1.2, 1.4 and NoncommutativeAndEquivariantIwasawa §F.3, none of which needs §4.9), which is why the dependency check and the section check are silent; but the layers of the two roadmaps now wait on each other, and the single direction of supply is lost.

The formula is available from a supplier this roadmap already has, earlier in the order. NoncommutativeAndEquivariantIwasawa §F.6 (*Construction of the finite complex*) states, for de Rham `V` over finite `K/ℚ_p`, the complex `[D_cris(V) → D_cris(V) ⊕ t_V]` with `t_V = D_dR(V)/Fil⁰`, proves `H⁰_f = H⁰` and identifies its `H¹` with the kernel `H¹_f(K,V)`, with the locator Bloch–Kato, Corollary 3.8.4. Its Euler characteristic gives `dim_{ℚ_p} H¹_f(K,V) = dim_{ℚ_p} t_V + dim_{ℚ_p} H⁰(K,V)`, which is all the rank needs. The smallest change: in line 2477 and in the *Needs* line replace "PadicHodgeRegulators §1.5" by "NoncommutativeAndEquivariantIwasawa §F.6 (the finite complex of a de Rham representation)", with one clause for the Euler characteristic.

## C01 — The description and the summary lists do not name the suppliers §4.9 gains

The description says where the rank and count are put, but not that this roadmap gains a supplier it did not have (PadicHodgeRegulators at this head). The Dependencies of Layer 4 (line 3226) and `## Exact supplier contracts` do not name it either, so a reader of the lists does not learn of the edge. After the repair of R01 the new item is NoncommutativeAndEquivariantIwasawa §F.6: add it to the Layer 4 Dependencies and one sentence under `### From NoncommutativeAndEquivariantIwasawa`, and add to the description's fourth bullet "§4.9 takes the de Rham dimension formula from NoncommutativeAndEquivariantIwasawa §F.6 and finiteness from ClassFieldTheory §5.1".

## C02 — Untouched text: `README.md`, §3.5, the *Needs* line does not name the tame quotient its route uses

The route of §3.5 (i) rests on `H¹(I, T)` being finitely generated over `ℤ_p`, which `### From TauCetiRoadmap.LocalFieldsRamification` (line 3281) says is derived from the tame quotient `I_K/P_K`. The *Needs* line (line 1925) names only `TauCeti.inertiaSubgroup` and `TauCeti.maximalUnramifiedGaloisGroupEquivZHat`. Adding `TauCeti.inertiaTameCharacter` and `TauCeti.isProP_wildInertiaSubgroup`, as §§2.14 and 3.15 do, would close it. For a separate pull request.

## C03 — Untouched text: `README.md`, the Dependencies of Layers 2 and 3 and `### From Tau Ceti` do not agree with the *Needs* lines

The Dependencies of Layer 2 (line 1044) keep "TauCetiRoadmap.LocalFieldsRamification Layer 4", which no section of Layer 2 cites; those of Layer 3 (line 2397) name `TauCeti.restrictMaximalUnramifiedHom`, which no section names, and omit `inertiaTameCharacter`, `isProP_wildInertiaSubgroup` and `maximalUnramifiedGaloisGroupEquivZHat`; `### From Tau Ceti` lists none of these declarations. One clause in each would do. For a separate pull request.

## Previous findings

The previous review of this folder read another pull request; it left no finding open.

- C01 of that review (§3.5 *Needs* line): not repaired, in untouched text the change does not affect: line 1925 still names only `TauCeti.inertiaSubgroup` and `TauCeti.maximalUnramifiedGaloisGroupEquivZHat`. Written again as C02.
- C02 of that review (three summary lists): not repaired, in untouched text: lines 1044 and 2397 and `### From Tau Ceti` are as they were. Written again as C03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.9, `rk H¹_f(K,T) = d + h` | `T=ℤ_p`, `K=ℚ_p`; `T=ℤ_p(1)`, `K=ℚ_p`; `T=ℤ₂(1)`, `K=ℚ₂`; `T=0` | `ℤ_p`: `d=0,h=1`, unramified homs `≅ ℤ_p`, rank 1. `ℤ_p(1)`: `d=1,h=0`, completed units rank 1. `T=0`: 0=0 | holds | none |
| §4.9, `#H¹_f(K,T/p^mT) = p^(md)·#H⁰(K,T/p^mT)` | `ℤ_p` over `ℚ_p` (also `p=2`); `ℤ_p(1)` over `ℚ_p`, `p` odd; `ℤ_p(1)` over `ℚ_p(μ_p)`; `m=0` | `ℤ_p`: `M=ℤ_p`, `p^m = p^0·p^m`. `ℤ_p(1)`: `M=1+pℤ_p`, `p^m = p^m·1`. `ℚ_p(μ_p)`: `M=μ_p×ℤ_p^(p−1)`, `p^(m(p−1)+1)` both sides. `m=0`: 1=1 | holds | none |
| §4.9 route: image `≅ M/p^mM`, `#(M/p^mM)=p^(m(d+h))·#H¹(K,T)[p^m]` | `M` f.g. of rank `r` with torsion `A`; saturation `M∩p^mH¹=p^mM` | `#(M/p^m)=p^(mr)·#(A/p^m)=p^(mr)·#A[p^m]`; `A=H¹(K,T)_tors` as torsion dies in `H¹(K,V)` | holds | none |
| §4.9 route: `0→T^G/p^m→H⁰(T/p^m)→H¹(T)[p^m]→0` | `T=ℤ₂(1)`, `K=ℚ₂`, `m≥1` | `0 → 0 → μ₂ → {±1} → 0`; orders 1, 2, 2 | exact; `p^(mh)` absorbed | none |
| §4.9 Check, `K=ℚ₂`, `T=ℤ₂(1)`: order `2^(m+1)` | direct: image of `ℤ₂^× = {±1}×(1+4ℤ₂)` in `ℚ₂^×/(ℚ₂^×)^(2^m)` | direct `2·2^m`; formula `2^(m·1)·#μ₂ = 2^(m+1)` | agree | none |
| §4.9, `H¹(K,T)` finitely generated, `H¹_f(K,T)[1/p] ≅ H¹_f(K,V)` | `T=ℤ_p(1)`, `K=ℚ_p` | `H¹(T)=ℤ_p^× ^ × ℤ_p`, f.g.; `M⊗ℚ_p` = unit line = `H¹_f(V)`, dim 1 | holds | none |
| §4.9 rank via PadicHodgeRegulators §1.5 against NoncommutativeAndEquivariantIwasawa §F.6 | `V=ℚ_p(1)`, `K=ℚ_p` in the finite complex | `D_cris` dim 1, `t_V` dim 1: `χ = 1−2 = −1`, `H⁰_f=0`, `dim H¹_f = 1`; §1.5 gives `1+0` | same value from the earlier supplier | R01 |
| §3.5 (i) (C02) | `T=ℤ_p(1)`, `K=ℚ_ℓ` | `H¹(I,T)=Hom(ℤ_p(1),ℤ_p(1))=ℤ_p`, finitely generated through `I/P` and `P` pro-`ℓ` | holds; inputs unnamed | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.9 | ArithmeticGaloisDuality §§R02.1.2–R02.1.3 | yes: *Continuous cochains into inverse limits*; *Lattices, rational and torsion coefficients* | yes: Tate's inverse-limit theorem, long exact sequences, rationalisation, `pⁿHⁱ = ker` of reduction | on `main` |
| §4.9 | ClassFieldTheory §5.1 | yes, *Mathematical interface* | yes: finiteness of `H⁰, H¹, H²` of a finite smooth discrete `ZMod n`-module when `(n : F) ≠ 0`, so also `n = 2^m` over `ℚ₂` | on `main` |
| §4.9 | PadicHodgeRegulators §1.5 | yes, *Dimensions of the Bloch–Kato subspaces* | yes, for de Rham `V` over finite `K/ℚ_p`, no restriction on `p` | reverses the supply: R01 |
| §4.9 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P3, R07.P5 | yes, both headings | unchanged citations | not re-read |

- Dependency check: `depcheck: 52 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`. The mutual supply of R01 was traced by hand: five *Needs* lines of PadicHodgeRegulators cite this roadmap, none at the merge base in the other direction; NoncommutativeAndEquivariantIwasawa has no *Needs* line citing this roadmap.
- Supplier sections opened: 5 (ArithmeticGaloisDuality §§R02.1.2, R02.1.3; ClassFieldTheory §5.1; PadicHodgeRegulators §§1.1, 1.5; NoncommutativeAndEquivariantIwasawa §F.6).
- Source locators: the change adds none; none of the fifteen sampled targets lies in a changed or affected passage, and the README flags no locator as unverified.
- Record: against the merge base no heading, layer, item or Lean declaration is removed, retitled or renumbered (30 lines in, 1 out, all in §4.9).
- Elaboration: `lake env lean` on `Suggested.lean`: six `declaration uses sorry` warnings and nothing else. The file is unchanged against `main`, so the signature comparison and the one-tactic probe were not repeated; the one reported dropped binder (`[FiniteDimensional ℂ W]` on `complexHodgeGammaFactors`) is unused by the definition's type and body.
- Automatic checks: all passed at this head. Changes outside the pull request's own folders: none.
- Title and description against this head: the fourth bullet describes the change to §4.9 correctly (de Rham, finite `K/ℚ_p`, `p = 2` included); it omits the new supplier (C01).
- Downstream use: ShortGRH CrystallineRepresentationsAndKisinModules §4.2 (a), 3 clauses: rank `n·#{u<0} + rk T^Γ` → §4.9 rank with `d` read in its jump convention; order of `H¹_f(K,T/p^mT)` → §4.9 count; the group `H¹_f(K,T/p^mT)` as image → §2.5 and its own 4.1 (d).

Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems, NoncommutativeAndEquivariantIwasawa (and PadicHodgeRegulators, which the change cites); the lattice rank and the count are stated nowhere else on `main` or at an open head except in the consumer of this same pull request, which now cites §4.9; the rational dimension formula is PadicHodgeRegulators §1.5's and follows from NoncommutativeAndEquivariantIwasawa §F.6's finite complex (R01). The open pull request #3403 conflicts in this README with `main` itself, in hunks away from §4.9, so it rebases on `main` whatever this pull request does.

Source independence: changed passages only; 1 passage (the rank-and-count block with its Check) compared with 0 sources: it cites no source of its own, is a derivation from supplier sections, and Bloch–Kato's text was not readable; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §4.9 carries the finite local condition of Bloch–Kato (1990), whose Corollary 3.8.4 gives the dimension behind the new rank; the Selmer complexes and Iwasawa cohomology around it are those of Nekovář (2006), Rubin (*Euler Systems*) and Mazur–Rubin (2013). Rests on the README's references.

Scope: mainstream mathematics — the added rank and count are corollaries of Bloch–Kato, *L-functions and Tamagawa numbers of motives*, The Grothendieck Festschrift I, Progress in Mathematics, Birkhäuser (pp. 333–400; venue verified through Crossref). Number theory; no statement rests on the pull request author's own work; the lowest rung is continuous cohomology the suppliers already plan.

## Not verifiable

- Bloch–Kato, Corollary 3.8.4, pp. 355–356: no legal copy readable; the de Rham generality of the dimension formula was read from PadicHodgeRegulators §1.5 and NoncommutativeAndEquivariantIwasawa §F.6, which both cite it.

## Source issues

- none

## For the human reviewers

- none
