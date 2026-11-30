# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at 9daa891)

**Verdict:** accepted

**Summary.** Accepted: the three small corrections of the previous review are repaired, and the 50 changed lines are correct. Lusztig's form and its nondegeneracy are now taken from QuantumEnvelopingAlgebras 1.0 and 1.3, the integral contracts (G1) and (W) follow KacMoodyPartII's move of the integral canonical basis to its 6.3, and the dependency sentences agree with the layers. There are no findings, no small corrections and no format notes. What is left for a human is unchanged: the dependence on the open KacMoodyPartII pull request, the existential form of the headline, and Lusztig 1993, which could not be read.

## Previous findings

The previous report had no finding (R); its small corrections are accounted for here.

- C01 — repaired: 5.2 "its nondegeneracy in each degree are QuantumEnvelopingAlgebras 1.0's, on `f`, identified with `U^-` by `θᵢ ↦ Fᵢ` (QuantumEnvelopingAlgebras 1.3). KacMoody, Part II writes it `(·,·)_L` (its Conventions)"; the contract lists and the *Needs:* line agree.
- C02 — repaired: "Layers 5–6 depend only on QuantumEnvelopingAlgebras Layers 1–4 and 5.3, KacMoody, Part II 0.1, 5.2, 5.4 and 6.3–6.4, and Layers 1–3 here"; Layer 3's Dependencies read "KacMoody, Part II 1.2, 1.3, 1.5; QuantumEnvelopingAlgebras 3.2".
- C03 — repaired: the description now says "Lusztig's bar involution `ψ` and the involutions `ψ_λ` are likewise taken from KacMoody, Part II (its 0.1 and 5.2), and Lusztig's form on `f` with its nondegeneracy from QuantumEnvelopingAlgebras 1.0".

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 5.2 form attribution (changed) | QuantumEnvelopingAlgebras 1.0, 1.3 on main | 1.0: "perfect in each degree" (line 243); norms `cᵢ=(1−qᵢ⁻²)⁻¹` leave the radical unchanged (lines 260–262); 1.3: copies of `f` map isomorphically onto `U^±` (lines 382–384) | supports the sentence |
| 5.2 comparison `p(τ(y), y') = v^(−(ν,ν)/2)(y, y')` (cited by the changed text) | rank one, `ν = α` and `ν = 2α`, `d = 1` | `ν = α`: `p(E,F) = v⁻¹/(1−v⁻²)`, `(F,F) = 1/(1−v⁻²)`, ratio `v⁻¹`, exponent `−(α,α)/2 = −1`. `ν = 2α`: `p(E²,F²) = (1+v⁻²)v⁻²/(1−v⁻²)²` (QuantumEnvelopingAlgebras 1.4 Check), `(F²,F²) = (1+v²)/(1−v⁻²)²`, ratio `v⁻⁴`, exponent `−4` | holds |
| Contract (G1) at KacMoodyPartII 6.3 (changed locator) | its 5.6 against its 6.3 at the open head | 5.6 now gives the basis only over `ℚ[v, v⁻¹]` and says "The integral statements … are 6.3"; 6.3 "The canonical basis" item states the `A`-basis of `U⁻_A` and the characterization `𝐁 ∪ −𝐁`; negative control at 5.6: `(3θ₁θ₂+4θ₂θ₁)/5` has norm `(9+16)/25 = 1` | 6.3 is the right locator |
| Contract (W) at KacMoodyPartII 6.3 and 6.4 (changed locator) | its 6.3, 6.4, and its downstream-consumer bullet | 6.3: `A`-basis `{G(b)⁻u_λ ≠ 0}` of `V_A(λ)`, kernel spanned by the others, `ψ_λ`-invariance; 6.4: identification with QuantumEnvelopingAlgebras 4.1's `V_A(λ)`; its own consumer bullet says "(W) … 6.3 (the canonical basis) and 6.4" | agrees |
| Layer 5 opening, "in finite type, through … the unitriangularity of the bar involution on PBW bases (its 6.3)" | KacMoodyPartII 6.3 and its scope | 6.3 item "Bar-unitriangularity" with the `A₂` check `x̄ = x + (v − v⁻¹)x'`; its scope excludes the integral statements outside finite type | agrees |
| Dependency sentence of "How to read the build" | Dependencies of Layers 1, 2, 3, 5, 6 | Layer 5: KacMoodyPartII 0.1, 5.2, 5.4, 6.3, 6.4 and QuantumEnvelopingAlgebras 1.0–5.3 items; Layer 6: Layers 1, 3, 5 and QuantumEnvelopingAlgebras 5.3; the rest enters through Layers 1–3 | consistent |

The rows for the untouched statements stand as in the previous review, of `80c204b`.

- Source locators checked against the text: none new (the diff adds no source locator; the seeded sample does not fall in the changed passages).
- Library declarations opened at the pin: none (the diff changes no Lean statement and names no library declaration).
- Cross-roadmap citations resolved: 12 (KacMoodyPartII Conventions, 0.1, 5.2, 5.4, 5.6, 6.3, 6.4, its downstream-consumer and scope bullets at its open head; QuantumEnvelopingAlgebras 1.0, 1.3, 1.4, 3.2, 5.3 on main). No citation of KacMoodyPartII 5.6 remains in the README.
- Dependency check output: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`. No UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` (unchanged since `80c204b`) elaborates with 15 `sorry` warnings and nothing else.
- Automatic checks: all passed on this head; none set aside.
- Pull request text: read against this head; no sentence contradicted, and it names no KacMoodyPartII section that moved.
- Ownership against open pull requests was checked for the changed passages against KacMoodyPartII's open head.

Overlap check: read KacMoodyPartII (open), QuantumEnvelopingAlgebras (main); PresentationsOfMonoidalCategories, KLRAlgebras, PivotalSpherical and TemperleyLieb stand as read in the earlier reviews. Shared: `ψ` and `ψ_λ`, owner KacMoodyPartII (cited); the canonical basis `𝐁`, owner KacMoodyPartII 6.3 (cited); Lusztig's form on `f` and its nondegeneracy, owner QuantumEnvelopingAlgebras 1.0 (cited).

Source independence: changed passages only; 4 passages compared (the opening of Layer 5, 5.2, the two supplier-contract bullets) with KacMoodyPartII's and QuantumEnvelopingAlgebras' text and no new source, none shared beyond formulas; largest share Sawin2006, about 21 of about 55 locators; contents not compared again (no layer added, removed or reordered). Lusztig 1993, with about 20 locators, could not be read.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995) with the quantum Racah (Kac–Walton) formula, proved in this generality by Sawin (2006); Rowell (2006) uses them as modular tensor categories. Rests on the README's references and on Sawin2006 and Rowell2006 as read.

## Not verifiable

- Lusztig 1993 (book, no legal open copy): the locators of 1.2, 2.1, 5.1, 5.2, 5.5, 6.1, 6.2, and the sentence of Layer 5's opening that its proof of the compatibility with Weyl lattices is geometric.
- Jantzen 1996, Chapter 8 (integrality of `Θ`, 2.1): paywalled.
- Paradowski 1994, Theorem 3.3 and Kaneda 1998, Corollary 1.9 (6.3): not readable; cited through AST2018's supplementary notes.
- Andersen 1992, Andersen–Polo–Wen 1991, Barrett–Westbury 1999, Ringel 1991, Lusztig 1990, Lusztig 1991, Saito 1994: not read.

## Source issues

- none

## For the human reviewers

- This roadmap depends on KacMoodyPartII, still an open pull request (#3308): Layers 3, 5 and 6 rest on its 0.1, 1.2–1.3, 1.5, 5.2, 5.4, 6.3, 6.4. The description names it in prose and in its depends-on block.
- `exists_fusionCategory_alcove` states 9.3–9.5 as the existence of a category with the listed data, because `C(g, q, s)` cannot be built at the pins; whether an existential form is wanted in the acceptance test is a policy choice (Suggested.lean lines 263–280).
- Not tested: Lusztig 1993 supplies about 20 of the roughly 55 locators and could not be read; wording and arrangement were not compared with it.
