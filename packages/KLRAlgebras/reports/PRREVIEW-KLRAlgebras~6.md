# Review of KLRAlgebras (pull request #3242 at c577a49)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 77 lines changed since `ec59b0f`; the previous review had no finding, and its two small corrections and three format notes are all repaired: the kernel of `f → V(Λ)` is now cited from KacMoodyPartII §1.2 (which states it for the same map), the Khovanov–Lauda II instance is written in the simply laced form the source has, Kato's theorem carries a locator that was read and holds, and the four Lean docstrings are there. One small correction (the description still lists Verma modules as consumed) and one format note, neither blocking. The two points left to the human reviewers stand as before.

## C01 — The description still says the roadmap consumes Verma modules from QuantumEnvelopingAlgebras, and the head no longer does

The description reads "QuantumEnvelopingAlgebras (`f`, its form and Serre presentation, the quantum group with its triangular decomposition, Verma modules)". At this head the kernel of `x ↦ x⁻v_Λ` is taken from KacMoodyPartII §1.2, the Verma-module proof is gone from §6.1, the word "Verma" occurs nowhere in the README, and §2.3 is no longer in the QuantumEnvelopingAlgebras supplier contract (README line 1126). A reader of the description would look for a use of QEA §2.3 that is not there, and would not learn that the kernel formula is now a supplied fact.

Text that would be right: drop ", Verma modules" from the QuantumEnvelopingAlgebras parenthesis, and write the KacMoodyPartII one as "(the integrable modules `V(λ)` with the kernel of `f → V(λ)`, the integral form `f_A` and the lattices `V_A(λ)`)".

## N01 — KacMoodyPartII's list of what this roadmap consumes still names its §3.2

Nothing to change in this folder: this README no longer cites KacMoodyPartII §3.2 (`π_λ` and its kernel), which is consistent with its own supplier contract (§§0.1, 1.2, 5.2, 6.4). The Downstream consumers paragraph of KacMoodyPartII, at its open head, still lists "3.2: `π_λ` and its kernel" for KLRAlgebras; the two texts would agree if that line were dropped there.

## Previous findings

The previous report (of `ec59b0f`) had no finding R01, R02, …; its small corrections and format notes are accounted for here.

- C01 (kernel of `f → V(Λ)` listed under "This roadmap adds") — repaired: §6.1 now reads "KacMoodyPartII §1.2 also gives the kernel of `f → V(Λ)`, `x ↦ x⁻ v_Λ`, as the left ideal `Σᵢ f θᵢ^(Λᵢ+1)`"; Scope and the supplier contract name it.
- C02 (Khovanov–Lauda II instance with general exponents) — repaired: §1.3 now reads "The final section of Khovanov–Lauda II treats a simply laced graph over a field … `Qᵢⱼ(u, v) = τᵢⱼ u − τⱼᵢ v`".
- N01 (Kato's theorem without locator) — repaired: "Khovanov–Lauda I, Prop. 3.11(2), for the composition factors up to shift and the simple socle"; read at the locator, part 2, printed page 41.
- N02 ("Demazure operator" names another operator in Tau Ceti) — repaired: §0.1 says the `∂_r` square to zero and that `RootPairing.demazureOperator` is the idempotent operator on `ℤ[M]`.
- N03 (four declarations without docstring) — repaired: `demazure_comp_self`, `demazure_braid`, `KLRParameters.IsHomogeneous.isFiltered`, `directSumDecomposition_klrGrading` each have one, and each says what the statement says.

No repair introduced a new problem in the folder; the one consequence outside it is C01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 6.1 kernel of `x ↦ x⁻v_Λ` is `Σᵢ f θᵢ^(Λᵢ+1)` (now cited) | `A₁`, `Λ = 2ϖ`; coefficient at `n = Λᵢ+1` | `f/fθ³` has basis `1, θ, θ²`, `dim V = 3`; `[3][2−3+1] = [3][0] = 0` | holds; KacMoodyPartII §1.2 third item states this map and ideal | none |
| 6.1 transition map `V_J(Λ) → V_(J′)(Λ)` "by the kernel formula" | `A₂`, `Λ = ϖ₁`, `J = {1}` | `f_Jθ₁² ⊂ f_(J′)θ₁² + f_(J′)θ₂`; image has weights `Λ, Λ−α₁` of the 3-dimensional module | well defined; reference to the cited kernel is right | none |
| 6.1 uniqueness, with "type-1" and "nonzero highest-weight vector" | `U_q(sl₂)`: `V(0)`; the 1-dimensional module with `K = −1` | `K = v⁰ = 1` on `V(0)`; `K = −1` has no vector of weight `0`, so it is excluded | matches KacMoodyPartII §1.2 uniqueness item; the `K₀` module of 6.2 has `K_y = v^⟨Λ−β,y⟩`, type 1 | none |
| 6.1 `V_𝒜(Λ)` is the span of divided-power `F`-monomials, stable under `Eᵢ^(a)`, `Fᵢ^(a)`, `K_y` | `A₁`, `Λ = 2ϖ` | basis `v, Fv, F^(2)v`; `E·F^(2)v = [2−2+1]Fv = Fv`; `Fv` not divisible by `[2]` | KacMoodyPartII §5.2 proves `V_A(λ) = U⁻_A u_λ` and this stability | none |
| 4.1 `θᵢ ↦ θᵢ` identifies divided powers for the two bicharacters | rank one; `A₂` Serre element | `(θ,θ) = (1−v⁻²)⁻¹` vs `(1−v²)⁻¹`, radical `0` both; `[2]_v = v+v⁻¹ = [2]_(v⁻¹)`, Serre element unchanged | holds; KacMoodyPartII §0.1 states the isomorphism and that it fixes `θᵢ^(n)` | none |
| 1.3 Khovanov–Lauda II instance | `ψ²e(ij)` on the polynomial representation, edge `i → j` | `s_k` after `(τᵢⱼx_(k+1) − τⱼᵢx_k)s_k` gives `τᵢⱼx_k − τⱼᵢx_(k+1)`: `Q = τᵢⱼu − τⱼᵢv`, `t = (τᵢⱼ, −τⱼᵢ)` | matches the source's relation and action | none |
| 0.3 Kato locator, Prop. 3.11(2) | `n = 2`, `m = 1` | `L(2) = span{1, x₁}` over `k[x₁,x₂]`: two 1-dimensional factors, socle `kx₁` simple | source part 2 states factors up to shift and simple socle; the rest is the README's proof | none |
| 0.1 new sentence on the two Demazure operators | `∂₁²(x₁²)`; isobaric `D(e^α)` | `∂₁(x₁+x₂) = 0`; `D(e^α) = e^α+1+e^(−α)`, `s`-invariant so `D² = D` | true; library `demazureOperator_demazureOperator` | none |
| `KLRParameters.IsHomogeneous.isFiltered` (docstring added) | `aᵢⱼ = 0` | equality `pdᵢ+qdⱼ = 0` gives `≤ 0` | proved in the file by `.le`; docstring agrees | none |

The rows for the untouched statements stand as in the previous review, of `ec59b0f`.

- Source locators checked against the text: 2 (Khovanov–Lauda I, arXiv:0803.4121v2, Prop. 3.11, printed pages 40–41; Khovanov–Lauda II, arXiv:0804.2080v1, final section, printed pages 15–16); both found, both support the changed sentences.
- Library declarations opened at the pin: `TauCeti/LinearAlgebra/RootSystem/Weyl/Demazure/Basic.lean:42, 55, 232` (`RootPairing.demazureOperator` on `AddMonoidAlgebra ℤ M`, `Dᵢ² = Dᵢ`).
- Cross-roadmap citations resolved at the open head of KacMoodyPartII: §0.1 (the isomorphism `θᵢ ↦ θᵢ`, fixing `θᵢ^(n)`), §1.2 (simplicity, the uniqueness item, the kernel item), §5.2 (`f_A`, `V_A(λ) = U⁻_A u_λ`, stability under `Eᵢ^(n)`, `Fᵢ^(n)`, `K_y`), §6.3, §6.4; all say what is cited. Its Scope says freeness for every symmetrizable datum is this roadmap's.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. KacMoodyPartII is an open pull request adding a new roadmap, named in the description's dependency block.
- Elaboration of `Suggested.lean` at the pins: 17 `sorry` warnings, all on theorems, nothing else. The diff changes four docstrings and no statement, so the elaborated types are those compared in the previous review; no `set_option`, imports unchanged.
- Padding: the diff adds no declaration; the one-tactic probe of the previous review stands.
- Pull request title and description read against the head: one stale clause (C01). No change outside `TauCetiRoadmap/KLRAlgebras/`.
- Layers: none added, removed or reordered by the diff.

Overlap check: read KacMoodyPartII, QuantumGroupsAtRootsOfUnity (open), QuantumEnvelopingAlgebras, KacMoody, HopfologicalAlgebra (main); `V(λ)`, the kernel of `f → V(λ)`, `f_A`, `V_A(λ)` with their stability are owned by KacMoodyPartII and cited here; their freeness in every symmetrizable type is owned here and KacMoodyPartII says so; `f`, `U` are owned by QuantumEnvelopingAlgebras and cited; nothing shared with the others.

Source independence: changed passages only; 2 locators and 3 further changed passages (the §1.3 Khovanov–Lauda II sentences, the §6.1 items, the supplier contract for KacMoodyPartII) compared with 2 sources and the supplier's text, none shared beyond formulas and standard names; largest share Kang–Kashiwara, as in the previous review; the arrangement was not compared again, the diff adding, removing and reordering no layer.

Research link: Layers 2 and 5 are the basis and categorification theorems of Khovanov–Lauda (2009, 2011) and Rouquier (2008, 2012); Layer 6 is Kang–Kashiwara (2012); Brundan–Kleshchev (2009), Lauda–Vazirani (2011) and Webster (2017) build on them. Rests on the README's references and the sources read.

## Not verifiable

- Kashiwara–Miwa–Petersen–Yung Prop. B.1, Kleshchev 2005 Ch. 5, Swan 1978, Lusztig 1993: not read; untouched by this change.
- The two external repositories named under Provenance: not opened.
- Ownership against open pull requests was checked through the search tool over their READMEs and by reading KacMoodyPartII, not by reading each.

Automatic checks set aside as false positives: the word "TODO" in §0.1 describes Mathlib's own Coxeter file, which does list Matsumoto's theorem there; five backticked names in the Provenance table are declarations of the external formalization, labelled as such, not names this roadmap claims to declare.

## Source issues

- none

## For the human reviewers

- Licence: the Provenance section maps the layers to `apellis/categorification-lean` and `apellis/lie-lean` (Apache-2.0, per the README); `Suggested.lean` shares the names `KLRAlgebra` and `Rel` with the former. Neither repository was opened.
- Scope: for an arbitrary index set the basis theorem is cited to Rouquier, *2-Kac–Moody algebras* (arXiv:0812.5023, a preprint); the published Rouquier 2012 covers the case the README reduces to.
