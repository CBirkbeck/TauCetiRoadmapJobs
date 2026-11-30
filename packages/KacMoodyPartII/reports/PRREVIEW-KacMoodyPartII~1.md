# Review of KacMoodyPartII (pull request #3308 at 204b1ac)

**Verdict:** needs changes

**Summary.** Changes are needed: in `Suggested.lean` the predicate for Kashiwara's operators drops the string condition that the README states, which makes the operator existence theorem false and the crystal-basis theorem vacuous; the balanced-triple theorem is false on `V(0)`; and in the README, the item of 5.5 taken from Kashiwara 1993 Lemma 5.1.1 holds only for upper global bases and fails for the lower ones built here. Three further blocking points: the Nakayama statement of 0.2 lacks a gradedness hypothesis, three definitions contain `sorry`, and QuantumGroupsAtRootsOfUnity Layer 3 is a second owner of generic complete reducibility in finite type. There are nine small corrections and four format notes, and the human reviewers have a licence question about one source copy. The transport of Saito's braid operators in 6.1, which the description asks to have checked, is correct (`Tᵢ^S = Tᵢ ∘ Ad(Kᵢ)`).

## R01 (P1) — `IsKashiwaraOperators` drops the string condition, so it holds on no nonzero integrable module; `existsUnique_kashiwaraOperators` is false and `existsUnique_crystalBasis_irreducible` is vacuous

No module in `O_int` other than `0` admits operators satisfying the predicate. As a result, the existence theorem of 2.1 fails, and the hypothesis `hop` of the 3.3 theorem can never be met. The README's string decomposition (1.1, line 212) requires `uₙ = 0` unless `⟨λ + nαᵢ, hᵢ⟩ ≥ n`, and Kashiwara 1993 (3.1.1) defines the operators only for `0 ≤ n ≤ ⟨hᵢ, λ⟩`. The predicate (`Suggested.lean` lines 263–270) instead accepts every finitely supported family with `eᵢuₙ = 0`.

Take a weight vector `w` of weight `μ` with `eᵢw = fᵢw = 0`, such as the highest vector of the trivial module `V(0) ∈ O_int`, or `u_λ` when `⟨hᵢ, λ⟩ = 0`. Put `λ := μ − αᵢ`, `u := 0`, and take the one-term family `u₁ = w`. Then `Σ fᵢ^(n)uₙ = fᵢw = 0 = u`, so the predicate applies and demands `eT 0 = fᵢ^(0)w = w`, which forces `w = 0`. I proved the general form against this head:

```lean
theorem probe (i : ι) (eT fT : Module.End K M) (h : IsKashiwaraOperators D q M i eT fT)
    (μ : X) (w : M) (hw : w ∈ weightSpace D q M μ) (he : kE D q i • w = 0) (n : ℕ)
    (hfn : dividedPower (q ^ D.symmetrizer i) (kF D q i) (n + 1) • w = 0) :
    dividedPower (q ^ D.symmetrizer i) (kF D q i) n • w = 0
```

The proof applies `h` to `u = 0 ∈ M_(μ−(n+1)αᵢ)` and the family `Finsupp.single (n + 1) w`. By downward induction from a vanishing power, every vector killed by `eᵢ` in an integrable module is zero, so the predicate holds only on `M = 0`.

The smallest repair is to add the hypothesis `(∀ n, us n ≠ 0 → (n : ℤ) ≤ coweight D i (lam + n • D.root i))` to the predicate. With it the decomposition is unique, and the family above is excluded, because it would need `1 ≤ ⟨hᵢ, μ⟩ = 0`.

## R02 (P1) — `isBalancedTriple_irreducible` is false: its lattice hypothesis admits every rescaled lattice, not just `L(λ)`

README 5.3 asserts that `(V_ℚ(λ), L(λ), L(λ)‾)` is balanced. The Lean statement asserts it for every `L0` that is the lattice of some `CrystalBasis` for arbitrary operators (`hL0`, line 362), so it asks for a false statement.

Counterexample: take `λ = 0`, so `V(0) = ℚ(v)u`, with `eT = fT = 0`, `L0 = vA₀u` and `B = {vu}`. Every field of `CrystalBasis` holds: stability is trivial, and independence holds because `vu ∉ v·L0 = v²A₀u`. The map `cu ↦ c̄u` satisfies `hβ`, since `kF` acts by `0`. The statement fixes `VQ = ℚ[v,v⁻¹]u` and `Linf = β(L0) = v⁻¹A_∞u`. Then `VQ ∩ L0 ∩ Linf = (ℚ[v,v⁻¹] ∩ vA₀ ∩ v⁻¹A_∞)u = 0`, so `m = vu ∈ L0` has no matching `x`.

The same failure persists after R01 is repaired. Crystal bases of `V(λ)` are unique only up to a scalar, and `L0 = vL(λ)` breaks balance in the same way. The smallest repair is to replace `hL0` by the lattice of 3.3, `L0 = Submodule.span A₀ {m | ∃ w : List ι, m = (w.map fT).prod (highestVector D lam)}`, with `fT` satisfying the corrected predicate.

## R03 (P1) — The item of 5.5 "if `ẽᵢ^(n+1)b = 0` then `eᵢ^(n)G(b) = G(ẽᵢⁿb)`" holds for upper global bases and is false for the lower ones built here

This is a stated target (5.5, line 649) that cannot be proved. Kashiwara 1993 §5 begins by declaring that from there on every crystal lattice and every crystal base is the upper one (Kashiwara1993 lines 490–491), so Lemma 5.1.1 concerns upper global bases. The Conventions say only lower crystal bases are built here (line 71).

Counterexample for the lower global basis: in `V(2ω)` for `U_q(sl₂)`, take `b = f̃u` and `n = 1`. Then `ẽ²b = 0`, but `eG_λ(b) = e fu = [2]u = (v + v⁻¹)u`, while `G_λ(ẽb) = u`. Read with `G(b) ∈ f` the item does not parse, because `eᵢ` does not act on `f`. The smallest repair is to delete the item: the `eᵢ`-formula of Banff Lemma 12.1, already listed, covers the lower case.

## R04 (P2) — The Nakayama statement of 0.2 needs the submodule `N` to be graded

0.2 asks to prove that a free `A₀`-module `L`, finitely generated in each weight, with an `A₀`-submodule `N` such that `L = N + vL`, satisfies `N = L` (lines 142–144). Without gradedness of `N` this is false.

Counterexample: take `L = ⊕_(n≥0) A₀eₙ` with `eₙ` of pairwise distinct weights, and `N` spanned by the `eₙ − veₙ₊₁`. Then `L = N + vL`. But writing `e₀ = Σ_(n≤k) aₙ(eₙ − veₙ₊₁)` forces `aₙ = vⁿ` for every `n`, and the coefficient `−vaₖ` of `eₖ₊₁` cannot vanish, so `e₀ ∉ N`. Add the hypothesis `N = ⊕_λ (N ∩ L_λ)`. Nakayama then applies weight by weight.

## R05 (P2) — Three definitions of `Suggested.lean` contain `sorry`

The definitions are `barRat` (line 65, the injectivity obligation), `Crystal.tensor` (lines 127–133, seven axioms) and `vA₀` (line 292). The project's rule for `Suggested.lean` admits no `sorry` inside a definition. The obligations are true, so nothing here is inconsistent. I checked the seven tensor axioms by case analysis on `εᵢ(b₂) ≤ φᵢ(b₁)`. Also, `v` has valuation `1` at `X`, and `p(v⁻¹) ≠ 0` for `p ≠ 0`, since `v^(deg p)·p(v⁻¹)` is the reversed polynomial. The repair is to supply the three proofs. Alternatively, drop `tensor`, which no statement uses (C07), and prove the other two.

## R06 (P2) — Generic complete reducibility of finite-dimensional modules in finite type has two owners

This roadmap proves it as a special case of 1.3, and for every sign in 1.5. QuantumGroupsAtRootsOfUnity (pull request #3300) lists "the generic-`q` complete reducibility of finite-dimensional modules in finite type by twist separation (Layer 3)" among the items it owns (`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md` line 749) and proves it in its §3.1–3.2 (line 315). Meanwhile Downstream consumers here (lines 829–830) says that roadmap consumes (C) 1.3 and (S) 1.5. At its head, that roadmap's supplier contract for this roadmap lists only (P), (G1), (G2) and (W).

The owner should be this roadmap. It is earlier in the order, and QuantumEnvelopingAlgebras on main assigns "complete reducibility of quantum `O_int`" to it. QuantumGroupsAtRootsOfUnity 3.1–3.2 then cites 1.2–1.3 and 1.5, together with 6.4 for `Δ(λ) = V(λ)`. Nothing in this README changes. The edit is on the other roadmap's side.

## C01 — Banff Theorem 2.1 assumes characteristic 0, but 1.2 and 1.3 cite it for every `(k, q)`

The Conventions (lines 90–91) put Layer 1 over every `(k, q)`, and 1.2 (line 248) and 1.3 (line 260) cite Banff Theorem 2.1. That theorem assumes characteristic 0, and Kashiwara states the general case as a conjecture (Banff lines 331, 338). The general case rests on the route through QuantumEnvelopingAlgebras 2.3. Tanisaki proves the Weyl–Kac formula over any field when `q` is not a root of unity (Tanisaki lines 9–12). Say that the cited theorem is the characteristic-0 case, and cite Tanisaki through QuantumEnvelopingAlgebras 2.3 for the rest.

## C02 — 3.5 cites `L(∞)* = L(∞)`, `B(∞)* = B(∞)` second-hand, but a read source states it

Line 491 cites "Saito Theorem 3.2, citing Kashiwara 1994, unverified there". Banff states this as Theorem 8.3 (Banff line 1018), and its Proposition 8.1 gives the formula and image of `Ψᵢ` used in the same paragraph. Cite those instead.

## C03 — No layer proves that Lusztig's `ψ` exists on `U`, and the Conventions point to a later roadmap for it

The Conventions (line 79) define `ψ` "as in QuantumGroupsAtRootsOfUnity 5.1", which is later in the order. 0.1 (line 119) proves existence for `¯`, `*` and `φ` only. Yet 5.2's `ψ_λ` and 6.3's `T̄ᵢ = ψTᵢψ` need `ψ` on all of `U`. Add `ψ` to the maps whose existence 0.1 proves, and drop the pointer.

## C04 — Normal crystals are defined in 0.3 through 3.4

0.3 defines normal crystals "the latter condition stated through 3.4" (lines 160–161), so a Layer 0 definition needs Layer 3, and Layer 0's Dependencies do not say so. Move the definition to 3.4, where it is used.

## C05 — RootSystems Layer 4 does not contain `w₀` or `ℓ(w₀) = |Φ⁺|`

Layer 6's introduction (line 697), its Dependencies (line 797) and the RootSystems contract (line 938) cite Layer 4, which is "coefficient reflections and the greatest root". The longest element is in RootSystems §2.2, and in Tau Ceti as `TauCeti.longestElement` and `TauCeti.ncard_inversions_longestElement` (`TauCeti/LinearAlgebra/RootSystem/LongestElement.lean` lines 197 and 269). QuantumEnvelopingAlgebras 2.2 has the same pointer. Cite §2.2.

## C06 — The README names Tau Ceti declarations that are not at the pinned Tau Ceti, and dates that fact

The pinned Tau Ceti has none of the following: `TauCeti.CartanDatum` (line 51), `TauCeti.QuantizedEnvelopingAlgebra` with `normalizedE` and `normalizedF` (lines 107–108 and 903), `halfRemove` and `TauCeti.cartanBraiding` (lines 411 and 906), `halfPairing` and `halfPairing_generator_mul_left` (lines 418–419), or the two files named at lines 903–905. Lines 907–909 then explain that these are on Tau Ceti's main branch but not at this repository's pin, which is a dated sentence. Would you cite these objects through QuantumEnvelopingAlgebras 1.0–1.2, which owns them, and drop the sentence? The alternative is to keep the names once the pin has them.

## C07 — The crystal block and `laurentZ` in `Suggested.lean` state nothing

`laurentZ` (line 57) and the whole Layer 0.3 block (`Crystal`, `IsSeminormal`, `StrictHom`, `tensor`, `T`; lines 69–153) are used by no statement. `Suggested.lean` keeps only the definitions a headline needs. Either drop them, since README 0.3 already specifies them, or add a crystal headline that uses them. Dropping `tensor` also removes seven of the `sorry`s of R05.

## C08 — The module docstring does not list every headline it leaves unstated

Lines 30–35 name the tensor product theorem, `B(∞)`, the path comparison and the PBW statements as not stated. They omit the signed classification (1.5), the integrality of global bases and the characterization of the canonical basis (5.5–5.6), and the comparison with Lusztig's divided-power form (6.4). Name each, with the carrier it lacks (for 5.6: the bar involution and Lusztig's form on `f`, and `f_A`).

## C09 — The description's first open point is out of date

The description says that QuantumGroupsAtRootsOfUnity 5.3 uses QuantumEnvelopingAlgebras' `Tᵢ` with `ℤ[v⁻¹]` and "needs to pick one". At its head, that section uses `T̄ᵢ = ψTᵢψ`, cites (P) and carries the same `A₂` Check. Replace the point with a sentence saying so.

## N01 — `Suggested.lean` imports another roadmap's module

Line 3 imports `TauCetiRoadmap.QuantumEnvelopingAlgebras.Suggested`. The rule admits `import Mathlib` and individual `TauCeti.*` modules at the pin only. One option is to restate the three carriers used (`CartanDatum`, `U`, `Half`) locally. Another is to keep only what is statable at the pins and name the rest in the docstring.

## N02 — The README names none of the 36 Lean declarations

Naming each declaration at the target it formalizes would let a reader match prose to Lean, for example `isSimpleModule_irreducibleIntegrable` in 1.2.

## N03 — Process wording

Conventions lines 100–101 and the References headings (lines 943 and 970) record which locators were checked. A timeless form would be "read" and "cited by locator".

## N04 — LaTeX inside code spans

`\overline{…}` appears at lines 598, 617, 620, 635, 643 and 758. Use `L(λ)‾` or "the bar image of `L(λ)`".

## Questions for the author

- 5.6 derives almost orthonormality from the orthonormality in 3.3, integrality (5.5) and the dictionary (5.4). That route gives `(G(b), G(b'))_L ∈ δ_(b,b') + v⁻¹ℚ[[v⁻¹]]`. Where do the integer coefficients come from: an integrality statement for Lusztig's form on `f_A`, and which target owns it? I could not open Lusztig 1993.
- 6.1 transcribes Saito's `Tᵢ^S` and `Sᵢ`. The transport is internally consistent: `Tᵢ^S = Tᵢ ∘ Ad(Kᵢ)`, `c(sᵢβ) = c(β) − dᵢ⟨β,hᵢ⟩`. I could not read Saito to confirm the transcription.
- QuantumEnvelopingAlgebras 2.3 already owns operators `Tᵢ` on integrable modules in `O(U)` that intertwine with its automorphisms. If `T` is such an operator, then `T ∘ Kᵢ` intertwines with `Tᵢ ∘ Ad(Kᵢ) = Tᵢ^S`. Are Saito's `Sᵢ` these operators up to a scalar on each weight space? If so, would 6.1 cite 2.3 and add only the extension to `O_int`? QuantumEnvelopingAlgebras 2.3 gives no normalization, so I could not check.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 generators, degree formula | rank one; `A₂`; coproduct | `fᵢ² = qᵢ⁻²Fᵢ²Kᵢ²`, `c(2αᵢ) = −2dᵢ`; `f₂f₁ = vF₂F₁K₁K₂`, `c = 1`; `Δ(fᵢ) = fᵢ⊗1 + Kᵢ⊗fᵢ` = Banff §2.2 | holds | none |
| 0.1 `[eᵢ,fⱼ]`, `i ≠ j` | symmetrizer | exponent `dᵢaᵢⱼ − dⱼaⱼᵢ = 0`, commutator `0` | holds | none |
| 0.1 `¯`, `*`, `φ` | Kashiwara1993 (1.2.1)–(1.2.3) | definitions and commutation as stated (p. 457); `¯(Fᵢ) = FᵢKᵢ²` | holds | C03 (`ψ`) |
| 0.1 multiplicativity of `c` | `β, γ ∈ Q⁺` | `c(β+γ) = c(β) + c(γ) − (β,γ)` from `K_(κβ)y⁻ = q^(−(β,γ))y⁻K_(κβ)` | holds | none |
| 0.2 rings | `(1−v²)/(1−v⁴)`; `[2]⁻¹` | `= 1/(1+v²)`, value `1` at `0`; `v/(1+v²) ∈ vA₀ ∩ v⁻¹A_∞` | holds | none |
| 0.2 Nakayama | `L = ⊕A₀eₙ`, `N = ⟨eₙ − veₙ₊₁⟩` | `L = N + vL`; `e₀ ∈ N` forces `aₙ = vⁿ`, never terminating | fails | R04 |
| 0.3 crystals, tensor rule | `B(1)⊗B(1)`; `B⊗T_λ`; Lean `tensor` | `f̃(b₀⊗b₀) = b₁⊗b₀`, highest `b₀⊗b₁`; `ε(b⊗t_λ) = ε(b)`, `φ` shifted by `⟨hᵢ,λ⟩`; seven axioms by case split | holds | R05 |
| 0.3 normal crystals | definition | condition stated "through 3.4" | forward reference | C04 |
| 1.1 `Vᵢ(l)`, (4.1.2) | `V(2)`; `V(3)`, `u₂` | `efu₀ = [2]u₀`, `[e,f]u₁ = 0`; `([2]² − [3])u₂ = u₂`; Kashiwara1993 Prop. 4.1.2 matches | holds | none |
| 1.1 string decomposition | `V(1)⊗V(1)` | `w = u₊⊗u₋ − qu₋⊗u₊`; solved `a = (1+q²)⁻¹`, `b = q(1+q²)⁻¹` | holds | none |
| 1.2 `isSimpleModule_irreducibleIntegrable` | `λ = 0`; empty `ι` (any `q`) | `V(0) = k`; `V(λ) = K[Y]/(K_y − q^⟨λ,y⟩) = K`, simple | holds | C01 |
| 1.2 Checks | `A₂`, `ω₁+ω₂`; `A₁^(1)`, `Λ₀` | `dim 8`, `dim V₀ = 2`; `mult(Λ₀ − δ) = p(1) = 1` | holds | none |
| 1.3 `completeReducibility_Oint` | `sl₂`; Verma `M(0)`; `M = 0` | `f_C(2ω) − f_C(0) = 4`; `(λ−μ, λ+μ+2ρ) = Σnᵢdᵢ(⟨λ,hᵢ⟩+⟨μ,hᵢ⟩+2) > 0`; `M(0) ∉ O_int` | holds | R06 |
| 1.4 form | `V(ω)`; `V(2ω)` | `(fu,fu) = 1`; `(fu,fu) = [2] ∉ A₀`; Kashiwara1993 (4.2.4)–(4.2.5) match | holds | none |
| 1.5 signed modules | `A₁`, `σ(h) = −1`; adjoint `A₁` | `[−E,F] = (τ(K)−τ(K)⁻¹)/(q−q⁻¹)`; `σ(ϖ) = −1 ⇒ σ(h) = 1` | holds | none |
| 2.1 operators (README) | `V(1)⊗V(1)` | `f̃(u₊⊗u₋) = q(1+q²)⁻¹u₋⊗u₋ ∈ qA₀`; Kashiwara1993 (3.1.1), `n ≤ ⟨hᵢ,λ⟩` | holds | none |
| 2.1 `existsUnique_kashiwaraOperators` | `V(0)`, `u = 0`, `u₁ = w` | predicate demands `eT 0 = w ≠ 0`; README condition `1 ≤ ⟨hᵢ,μ⟩ = 0` excludes it | fails | R01 |
| 2.2 crystal lattices | `V(1)`, lattice `A₀u₊ ⊕ A₀v⁻¹fu₊` | `ẽ(v⁻¹fu₊) = v⁻¹u₊` outside it; Kashiwara1993 Def. 3.1.2–3.1.3, Banff Def. 4.1, (4.3)–(4.4) | holds | none |
| 2.3 tensor product theorem | `V(1)⊗V(1)`; `V(2)⊗V(1)` | `f̃(u₋⊗u₊) ≡ u₋⊗u₋`, `ẽ(u₊⊗u₋) ≡ 0` = Banff Thm 4.1(ii); `6 = 4 + 2` | holds | none |
| 3.1 derivation and form | `A₂`; rank one | `e'₁(θ₂θ₁) = qθ₂`, kernel `θ₂θ₁ − qθ₁θ₂`; `(θ^(n),θ^(n)) = Π(1−q²)/(1−q^(2s))` | holds | none |
| 3.1 commutation formula | rank one, `P = θ²` | `[e,f²] = ((1+q²)tf − (1+q⁻²)t⁻¹f)/(q−q⁻¹)`, matching `e''θ² = (1+q²)θ`, `e'θ² = (1+q⁻²)θ` | holds | none |
| 3.3 grand loop (README) | `sl₂`; `A₂` | `φ(θ^(n)) = −n`; `ε₁(f̃₂f̃₁u_∞) = 0`, `ε₁(f̃₁f̃₂u_∞) = 1`; Banff Thms 4.2, 8.1, (8.2)–(8.7) | holds | none |
| 3.3 `existsUnique_crystalBasis_irreducible` | any `λ` | `hop` unsatisfiable on `V(λ) ≠ 0` | vacuous | R01 |
| 3.4 decompositions | `A₂`, `J = {1}`; `B(n)⊗B(1)` | `2 + 1`; highest `b₀⊗b₀`, `b₀⊗b₁`; Banff Thm 4.3, Props 4.2–4.3 | holds | none |
| 3.5 `*`, `Ψᵢ` | `sl₂`; `A₂` | `ε*(θ^(n)) = n`, `Ψ(θ^(n)) = u_∞⊗f̃ⁿbᵢ`; `(θ₁θ₂)* = θ₂θ₁`; Banff Thms 8.2–8.3, Prop 8.1 | holds | C02 |
| 4.1 closed families | definition | `ẽᵢb_λ = 0` forced, since weights lie below `λ` | holds; Joseph unread | none |
| 4.2 path crystal is `B(λ)` | `A₂`, `ω₁+ω₂`; `sl₂`, `nω` | zero-weight `(ε₁,φ₁,ε₂,φ₂) = (1,1,0,0), (0,0,1,1)`; breaks `j/n`; Kashiwara1996 Thm 4.1, Lenart–Postnikov Cor. 9.7 | holds | none |
| 5.1 balanced triples | three triples of the Checks | `E = ℚ`; `E = 0`; `E = ℚ + ℚv` (not injective) | holds | none |
| 5.3 `isBalancedTriple_irreducible` | `V(0)`, `L0 = vA₀u`, `eT = fT = 0` | `E = (ℚ[v,v⁻¹] ∩ vA₀ ∩ v⁻¹A_∞)u = 0` against `L0/vL0 = ℚ` | fails | R02 |
| 5.3 existence (README) | `sl₂`; `A₂` | `G(θ^(n)) = θ^(n)`; degree `α₁+α₂`: `{θ₁θ₂, θ₂θ₁}`; Banff Thms 12.1–12.2, Exs. 12.1–12.2 | holds | none |
| 5.4 dictionary | rank one `n = 2`; `A₂` pair | `((1−v⁻²)(1−v⁻⁴))⁻¹` on both sides; `(θ₂θ₁,θ₁θ₂)_L = c²v⁻¹` on both sides | holds | none |
| 5.5 Lemma 5.1.1 item | `V(2ω)`, `b = f̃u`, `n = 1` | `eG_λ(b) = (v+v⁻¹)u` against `G_λ(ẽb) = u` | fails | R03 |
| 5.5 other items | `A₂`, `λ = ω₁`; `sl₂` | `f₁f₂u_(ω₁) = 0`; `G_λ(θ^(m)) = f^(m)u`; Banff (12.6)–(12.9), Lemmas 12.1–12.2 | holds | none |
| 5.6 characterization | rank one | `(θ^(n),θ^(n))_L ∈ 1 + v⁻¹ℤ[[v⁻¹]]`; `(θⁿ,θⁿ)_L` leading `v^(n(n−1))` | holds | question |
| 6.1 transport | `Fᵢ`; `Fⱼ`, `j ≠ i` | `Tᵢ^S(Fᵢ) = qᵢ⁻²Tᵢ(Fᵢ)`; `Tᵢ^S(Fⱼ) = v^(ndᵢ)Tᵢ(Fⱼ)` via `c(nαᵢ+αⱼ) = ndᵢ`; `c(sᵢβ) = c(β) − dᵢ⟨β,hᵢ⟩` | holds | none |
| 6.2–6.3 PBW | `A₂`, `121` and `212`; `B₂`, `1212` | `T₁(F₂) = F₂F₁ − vF₁F₂ ∈ ker e'₁`; `ℤ[v⁻¹]`-spans differ (coefficient `v`); `B₂` count `3` | holds | none |
| `exists_kashiwaraEmbedding` | relations among the `fᵢ` | `x(f) = q^(c(β))x(F)K_(κβ)`, and `c` depends on `β` alone, so the relations are `J` | holds | none |
| `existsUnique_kashiwaraDeriv` | QuantumEnvelopingAlgebras `removeWord` | `χ(j,i) = q^(−dⱼaⱼᵢ) = qᵢ^(−aᵢⱼ)`, the recursion as stated | holds | none |

- Source locators checked against the text: Banff about 45 (§§1.5, 2.1–2.4, 3.1, 4, 7.2–7.6, 8.1–8.3, 12, 13 Problem 2), Kashiwara1993 about 20, Kashiwara1996 1, Lenart–Postnikov 1, Tanisaki 1 (abstract).
- Library declarations opened at the pin: `TauCeti.NormalCrystal` (`Crystal/Basic.lean` 87), `StrictIso` (491), `NormalCrystal.tensor` (`Crystal/Tensor.lean` 89), `TauCeti.UqSl2` (`UqSl2/Basic.lean` 86), `isSemisimpleModule_of_finiteDimensional` (`UqSl2/CompleteReducibility.lean` 300), `longestElement` and `ncard_inversions_longestElement` (`RootSystem/LongestElement.lean` 197, 269). Six names absent at the pin (C06).
- QuantumEnvelopingAlgebras prototypes read: `CartanDatum`, `removeWord`, `freeRemove`, `Half`, `cartanBraiding`, `dividedPower`, `qFactorial`, `U`, `E`, `F`, `Ktorus`, `Ki`, `KiInv`.
- Cross-roadmap citations resolved: KacMoody 2.1, 3.1, 3.3, 4.4, 5.2–5.3, 6.1–6.4 and Layer 0; QuantumEnvelopingAlgebras 0.1, 1.0–1.4, 2.1–2.3, 3.1–3.3, 4.1–4.2; RootSystems Layer 4 (does not contain `w₀`, C05); QuantumGroupsAtRootsOfUnity 3.2, 5.1, 5.3 and scope (at its head); KLRAlgebras scope (at its head).
- Dependency check: `depcheck: 45 roadmaps, 389 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, ten `sorry` warnings and nothing else. The `#check @` pass on all 36 declarations shows every theorem carrying `hq`, `hfac` and `hlam` explicitly, with no hypothesis lost.
- Lean probe for R01 (the `probe` theorem above) elaborates against this head. One-tactic probe: decided by reading; no sorried theorem closes in one tactic.
- Automatic checks: `sorry` inside three definitions (real, R05); the import rule (real, N01).

Overlap check: read KLRAlgebras, QuantumGroupsAtRootsOfUnity, QuantumEnvelopingAlgebras, KacMoody and SchubertGeometry. Generic finite-type complete reducibility: owner KacMoodyPartII 1.3/1.5, also claimed by QuantumGroupsAtRootsOfUnity Layer 3 (R06). Lusztig's `ψ` on `U`: owner this roadmap once 0.1 states it, also defined in QuantumGroupsAtRootsOfUnity 5.1 (C03). Path crystals: KacMoody Layers 5–6 and SchubertGeometry S4, cited here. Crystals on KLR simples: excluded by KLRAlgebras' scope. Normal crystals with their tensor product: Tau Ceti, compared in 0.3.

Source independence: 24 passages compared with 4 sources (Banff, Kashiwara1993, Kashiwara1996, Lenart–Postnikov); nothing is shared beyond forced formulas and standard names. The largest share of locators is Banff's, 65 of 134. Contents compared with Banff: independent. The layer order is forced by the Needs lines (2.1 needs 1.1, 3.3 needs 2.3, 5.3 needs 3.3, 6.2 needs 5.5); Banff §7 sits in Layer 0, its §§5, 6, 9 and 11 are unused, Layer 4 rests on Kashiwara 1996 and Joseph, and Layer 6 on Saito.

Research link: Layers 3 and 5 are Kashiwara's crystal and global bases (Kashiwara 1991, 1993), identified with Lusztig's canonical basis (Lusztig 1990; Grojnowski–Lusztig 1993). Layer 4 is the proof of Littelmann's conjecture (Kashiwara 1996; Joseph 1995), and Layer 6 is Saito's PBW theorem (1994). The canonical-basis contracts feed QuantumGroupsAtRootsOfUnity's based-module route to Weyl filtrations. This rests on the README and on Banff, Kashiwara1993 and Kashiwara1996 as read.

## Not verifiable

- Saito 1994 (Publ. RIMS 30): the publisher's host is in no licence class the sources service knows. This covers the locators of 6.1–6.2 and the Saito locators of 3.5.
- Kashiwara 1991 (Duke 63) and Kashiwara 1994 (Duke 73): Project Euclid offered no open PDF.
- Lusztig 1990 (JAMS 3) and Grojnowski–Lusztig 1993 (Contemp. Math. 153): ams.org refused the request.
- Lusztig 1993, Joseph 1995, Jantzen 1996, Hong–Kang 2002: books with no legal copy found.

## Source issues

- **Misprint** in Kashiwara1993 at Definition 2.1.2, p. 460: the source defines balance by the equivalent conditions of Lemma 2.1.2; it should be Lemma 2.1.1, the only lemma stating them (Kashiwara1993 lines 177–178); affects nothing.

## For the human reviewers

- Licence: the Kashiwara 1996 PDF on the author's RIMS page carries an AMS stamp licensing it to Kyoto University, with a redistribution caveat (Kashiwara1996 line 33). Whether that copy is a legal source is for a human to decide.
- Licence: the three Kashiwara texts were read from Kashiwara's page on the RIMS server (kurims.kyoto-u.ac.jp), which this review vouched for as the author's own page; the sources service has no class for that host.
