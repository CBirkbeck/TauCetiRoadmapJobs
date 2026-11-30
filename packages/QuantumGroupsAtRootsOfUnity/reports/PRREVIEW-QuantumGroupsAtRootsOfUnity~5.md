# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at 80c204b)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (5.1 and 5.2 now take `ψ`, `ψ_λ` and Lusztig's form from their owners and keep only what this roadmap adds, and the scope says the same), the new route of 3.1 is correct, and `Suggested.lean` elaborates without the import of another roadmap's module. There are three small corrections and no format note, none blocking: the nondegeneracy of Lusztig's form is attributed to a section of KacMoodyPartII that does not state it (QuantumEnvelopingAlgebras 1.0 does), two dependency sentences lag behind the change, and the description does not mention the new citations. What is left for a human is unchanged: the dependence on the open KacMoodyPartII pull request, the existential form of the headline, and Lusztig 1993, which could not be read.

## C01 — The nondegeneracy of Lusztig's form is not stated in KacMoodyPartII's Conventions or 5.4; its owner is QuantumEnvelopingAlgebras 1.0

5.2 (lines 454–456) says that the form with `(Fᵢ, Fᵢ) = (1 − vᵢ⁻²)⁻¹` "and its nondegeneracy are KacMoody, Part II's (its Conventions and 5.4)", and the contract list (lines 855–857) repeats "nondegenerate in each degree" under those two places. An implementer who opens them finds the defining recursion of `(·,·)_L` (Conventions) and the dictionary between Kashiwara's and Lusztig's normalizations (5.4), but no nondegeneracy statement; KacMoodyPartII itself imports "`f` … and its form" from QuantumEnvelopingAlgebras 1.0. On main, QuantumEnvelopingAlgebras 1.0 constructs the form on `f`, proves that "the descended pairing is perfect in each degree", and states that replacing the generator norms by units `cᵢ`, "in particular `cᵢ = (1−qᵢ⁻²)⁻¹`", leaves the radical unchanged (README lines 243–244 and 260–262).

The smallest change: in 5.2 and in the contract list, cite QuantumEnvelopingAlgebras 1.0 for the form in Lusztig's normalization and its nondegeneracy, keep KacMoodyPartII's Conventions for the notation `(·,·)_L` and its 5.4 for the dictionary, and add QuantumEnvelopingAlgebras 1.0 to the *Needs:* line of 5.2 and to the Dependencies of Layer 5.

## C02 — Two dependency sentences do not follow the changed sections

"How to read the build" (line 57) says "Layers 5–6 depend only on QuantumEnvelopingAlgebras Layers 1–4, KacMoody, Part II 5.6 and 6.3–6.4, and Layers 2–3 here"; Layer 5 now also needs KacMoodyPartII 0.1, 5.2 and 5.4, as its own Dependencies line says (and QuantumEnvelopingAlgebras 5.3, which is in Layer 5 there). The Dependencies of Layer 3 (line 353) still list KacMoodyPartII 6.4, which 3.1 no longer uses, and omit QuantumEnvelopingAlgebras 3.2, which 3.1 now needs.

## C03 — The description does not say that `ψ`, `ψ_λ` and the form are taken from suppliers

The first reviewer's point of the description reads "The crystal-basis inputs of Layer 5 (…) are taken from KacMoody, Part II … through its contracts (P), (G1), (G2) and (W)". At this head Layer 5 also takes Lusztig's `ψ` (KacMoodyPartII 0.1) and `ψ_λ` (5.2) and the form from suppliers, and 3.1 identifies `Δ(λ)` with `V(λ)` by the uniqueness statement of KacMoodyPartII 1.2. One added sentence would cover it: "Lusztig's bar involution `ψ`, the involutions `ψ_λ` and Lusztig's form are likewise taken from their owners; Layer 5 adds `ψ` on the integral and modified forms, the relation of `Θ` with `ψ`, the comparison of the form with `p` and the transport of `𝐁` to `U⁺`."

## Previous findings

- R01 — repaired: 5.1 "`ψ` is Lusztig's ring involution of `U` … (KacMoody, Part II 0.1), and `ψ_λ` … (KacMoody, Part II 5.2). This roadmap's own targets:"; the scope lists the bar involution on the integral and modified forms. The attribution of nondegeneracy is C01.
- C01 — repaired: 3.1 "So `Δ(λ)` is a finite-dimensional integrable highest-weight module of highest weight `λ`, hence the module `V(λ)` of KacMoody, Part II 1.2"; contract (C) no longer cites 6.4.
- C02 — repaired: Milestone C now reads "Layer 5 takes the PBW lattices, the canonical basis and its compatibility with Weyl lattices from KacMoody, Part II"; the sentence on the complete reducibility of 3.2 in `Suggested.lean` is gone. A residue is C02 above.
- N01 — repaired: `qWeylDim` is `LaurentPolynomial.eval₂ (Int.castRingHom k) q (qWeylDimension b x)`; the import is gone.
- N02 — repaired: "Some of these are newer than this repository's Tau Ceti pin, against which `Suggested.lean` is written."
- Question (Layer 5 opening) — answered: "In the sources, Saito's PBW theorem … uses Kashiwara's crystal lattice … KacMoody, Part II supplies both through Kashiwara's global bases".

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| `qWeylDim` (body changed) | `T n`; a product; the former `specialize` | probe: `eval₂ (T n) = q^n` by `simp`, multiplicative by `map_mul`; QuantumEnvelopingAlgebras' `specialize` is this same `eval₂` (its Suggested.lean line 132) | same map; holds |
| `qWeylDim_affineReflection`, `qWeylDim_eq_zero_iff` | `#check @name` after the change | both keep `IsRootSystem`, `IsCrystallographic`, `IsReduced`, `IsIrreducible`, `SawinBound b (level q)`; types unchanged | holds |
| 3.1 new route | `sl₂`, `λ = n`, generic `q`; control `ℓ = 2`, `n = 2` | `F^(j) = F^j/[j]!`, `F^(n+1)v = 0`: quotient of `V(n)`, both of dimension `n+1`. Control: `F·Fv = [2]F^(2)v = 0`, image not onto | holds; "onto" needs generic `q`, as stated |
| 3.1 against KacMoodyPartII 1.2 | its fields and statement | 1.2 is over every `(k, q)` with no `qᵢ` a root of unity; states simplicity and "the unique integrable highest-weight module of highest weight `λ`" (lines 261, 271) | supports the step |
| 5.1 ownership | `ψ`, `ψ_λ` | KacMoodyPartII 0.1 (lines 129–132): `ψ` exists, ring involution; 5.2 (line 622): `ψ_λ(x⁻u_λ) = ψ(x)⁻u_λ`; neither states stability of `U̇_A` or the `Θ` identities | one owner each |
| 5.2 comparison and Check | rank one, `ν = 2α` | `p(E²,F²) = (1+v⁻²)v⁻²/(1−v⁻²)²`; `(F²,F²) = v²(1+v⁻²)/(1−v⁻²)²`; ratio `v⁻⁴ = v^(−(ν,ν)/2)` | holds |
| 5.2 nondegeneracy attribution | KacMoodyPartII Conventions, 5.4; QuantumEnvelopingAlgebras 1.0 | not stated in the former; "perfect in each degree" and Lusztig's norms at 1.0, lines 243–244, 260–262 on main | C01 |
| Scope against KacMoodyPartII's scope | its lines 929–933 | it assigns to this roadmap exactly the five items of the "Owned here" bullet; the earlier mismatch (`b(c)`, `≺`) is gone | consistent |

The rows for the untouched statements stand as in the previous review, of `32ba878`.

- Source locators checked against the text: none new (the diff adds no source locator); the seeded sample falls in changed text only at 5.1, whose locator is in Lusztig 1993 (unreadable).
- Library declarations opened at the pin: 1 (Mathlib `LaurentPolynomial.eval₂`, Algebra/Polynomial/Laurent.lean:532).
- Cross-roadmap citations resolved: 11 (KacMoodyPartII Conventions, 0.1, 1.2, 5.2, 5.4, 5.6, its downstream-consumer and scope bullets, at its open head; QuantumEnvelopingAlgebras 1.0, 1.4, 3.2 on main).
- Dependency check output: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`. No UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else. `#check @name` on the changed definition and the two theorems that use it: no binder lost, nothing changed.
- Automatic checks: all passed on this head; none set aside.
- Ownership against open pull requests was checked for the changed passages against KacMoodyPartII's open head.

Overlap check: read KacMoodyPartII (open), QuantumEnvelopingAlgebras (main); PresentationsOfMonoidalCategories, KLRAlgebras, PivotalSpherical and TemperleyLieb stand as read in the previous review. Shared: `ψ` and `ψ_λ`, owner KacMoodyPartII (cited); the canonical basis `𝐁`, owner KacMoodyPartII (cited); Lusztig's form on `f` and its nondegeneracy, owner QuantumEnvelopingAlgebras 1.0 (cited through KacMoodyPartII; C01).

Source independence: changed passages only; 4 passages compared (3.1, the opening of Layer 5, 5.1, 5.2) with KacMoodyPartII's and QuantumEnvelopingAlgebras' text and no new source, none shared beyond formulas; largest share Sawin2006, about 21 of about 55 locators; contents not compared again (no layer added, removed or reordered). Lusztig 1993, with about 20 locators, could not be read.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995) with the quantum Racah (Kac–Walton) formula, proved in this generality by Sawin (2006); Rowell (2006) uses them as modular tensor categories. Rests on the README's references and on Sawin2006 and Rowell2006 as read.

## Not verifiable

- Lusztig 1993 (book, no legal open copy): the locators of 1.2, 2.1, 5.1, 5.2, 5.5, 6.1, 6.2, and the sentence of Layer 5's opening that its proof of the compatibility with Weyl lattices is geometric.
- Jantzen 1996, Chapter 8 (integrality of `Θ`, 2.1): paywalled.
- Paradowski 1994, Theorem 3.3 and Kaneda 1998, Corollary 1.9 (6.3): not readable; cited through AST2018's supplementary notes.
- Andersen 1992, Andersen–Polo–Wen 1991, Barrett–Westbury 1999, Ringel 1991, Lusztig 1990, Lusztig 1991, Saito 1994: not read.

## Source issues

- none

## For the human reviewers

- This roadmap depends on KacMoodyPartII, still an open pull request (#3308): Layers 3, 5 and 6 rest on its 0.1, 1.2–1.3, 5.2, 5.6, 6.3, 6.4. The description's generated depends-on block says "none" while its prose names #3308.
- `exists_fusionCategory_alcove` states 9.3–9.5 as the existence of a category with the listed data, because `C(g, q, s)` cannot be built at the pins; whether an existential form is wanted in the acceptance test is a policy choice (Suggested.lean lines 263–280).
- Not tested: Lusztig 1993 supplies about 20 of the roughly 55 locators and could not be read; wording and arrangement were not compared with it.
