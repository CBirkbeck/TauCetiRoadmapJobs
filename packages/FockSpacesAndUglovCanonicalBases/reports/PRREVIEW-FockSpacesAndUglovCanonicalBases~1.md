# Review of FockSpacesAndUglovCanonicalBases (pull request #9332 at 8574235)
**Verdict:** needs changes

**Summary.** Changes are needed, for two structural reasons and none mathematical: the folder has no `Suggested.lean`, and this roadmap and CyclotomicHeckeAlgebras now each list the other as a supplier. Every sampled statement, formula and Check was recomputed against Uglov's text and against the cited supplier sections and holds, including the roadmap's two silent or stated corrections of Uglov. There are three small corrections and no format notes; nothing is left for a human to decide beyond the final approval.

## R01 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and the name `chargedContent` in §0.1 is declared nowhere.

The folder holds only `README.md` and `metadata.toml`. A reader cannot tell which headline theorems are statable against the pinned Mathlib and Tau Ceti and which are not, and nothing of the roadmap is built. The README does contain Lean: the fenced block of §0.1 (line 69) defines `chargedContent` and proves a value by `rfl`. I elaborated that block on its own against the pinned Mathlib and it compiles, so it is ready to move.

The smallest change: add `TauCetiRoadmap/FockSpacesAndUglovCanonicalBases/Suggested.lean` with the module docstring and `namespace TauCetiRoadmap.FockSpacesAndUglovCanonicalBases`, move `chargedContent` into it, and say in the docstring, headline by headline, what is not statable and which carrier is missing (the Fock action and its crystal basis of §§1.1–1.2, the lower global basis of §1.4, the level-rank decomposition of §4.2, the two canonical bases of §4.3 and the inversion formula of §5.2 all need the quantum affine algebra and its crystal theory as carriers). A file that states nothing beyond that, with the reasons, is acceptable; see also the question below on the one combinatorial headline.

## R02 (P2) — This roadmap needs CyclotomicHeckeAlgebras §§3.2–3.3 (in §1.5) while CyclotomicHeckeAlgebras §3.4, as this pull request changes it, needs §§1.5 and 4.3 of this roadmap, so the two roadmaps supply each other.

Neither roadmap can be placed before the other, so there is no merge order for the pair and no single direction of supply. The `*Needs:*` line of §1.5 (line 261) reads `§§0.1, 1.1–1.2; CyclotomicHeckeAlgebras §§3.2–3.3`, and the supplier contracts repeat it (line 483). At this head, the `*Needs:*` line of CyclotomicHeckeAlgebras §3.4 reads "FockSpacesAndUglovCanonicalBases §1.5, §4.3 (the twisted Fock space for `e > 0`)". At the level of sections there is no cycle (3.4 → 1.5 → 3.2, 3.3), which is why the section check is silent; the dependency check is silent because it reads CyclotomicHeckeAlgebras as it is on main, where §3.4 does not yet cite this roadmap.

Since CyclotomicHeckeAlgebras §3.4 needs the wedge bar of §4.3 in any case, the direction must be this roadmap first. The smallest change: move the comparison of §1.5 into CyclotomicHeckeAlgebras as a new section at the end of its Layer 3, needing its own §§3.2–3.3 and this roadmap's §§0.1, 1.1–1.2; let its §3.4 cite that section and this roadmap's §4.3; and remove CyclotomicHeckeAlgebras from the `*Needs:*` lines and supplier contracts here. The remarks in §1.2 and in the Summary that point to the restricted labels can stay as prose that names where the comparison lives.

## C01 — §1.3 and the level-one claims of §1.2 carry no source locator.

§1.3 (integer-content crystal, line 208) cites no source at all, and in §1.2 the statements that the vacuum component is `B(Λ)` and that at level one it is the set of `n`-regular partitions (line 177) have none either, although the reference list has Misra–Miwa and Jimbo–Misra–Miwa–Okado. For the first, Uglov's paragraph after Theorem 2.4 (through Kashiwara's Theorem 3) is the locator already at hand; for the level-one statement, a locator into Misra–Miwa; for §1.3, either a locator or a sentence saying it is derived here from §1.2 and KacMoodyPartII §3.4.

## C02 — §4.3 asks for an algorithm ("Give the finite straightening algorithm for computing them", line 395).

A roadmap states mathematics, not procedures. The mathematical content is already in the preceding sentences; the sentence could instead say that each coefficient is determined by finitely many applications of the straightening rules of §3.1 to the truncated wedge.

## C03 — The second coefficient formula of §2.2 differs from Uglov's display, and the text does not say so.

§2.2 (line 298) gives `(−q)^(−d) P_(ỹ,x̃)(q²)`. Uglov §3.2, before §3.2.1, writes both coefficients with the same `P_(ỹ,x̃) ∈ ℤ[q⁻²]`. The roadmap is right: the ring automorphism `q ↦ −q⁻¹`, `T_x ↦ T_x` preserves the quadratic relation and the bar, so it carries `C′_x` to `C_x` and gives `P⁻(q) = P⁺(−q⁻¹) = (−q)^(−d) P(q²)`. A reader comparing with the source will take the roadmap's formula for the slip unless a clause says that Uglov's second formula omits the bar, as §1.2 does for the signature rule.

## Questions for the author

- Is the level-one statement of §1.2 (the connected component of `∅` under the good-node rule of §0.1 is the set of `n`-regular partitions) meant as a headline? It is purely combinatorial, on `Nat.Partition` and `YoungDiagram`, so it may be statable at the pins with the signature rule as its only definition. I did not write the definition out, so I cannot say whether it is short enough to count as a simple definition.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 signature rule (rightmost A, leftmost R) | `n=2,l=1,s=0`, `λ=(1)`; `n=2,l=2,𝐬=(0,0)` vacuum | U Thm 2.1: `f₁|(1)⟩=|(2)⟩+q|(1,1)⟩`, `e₁|(1)⟩=0`, so `f̃₁(1)=(2)`, content 1 = rightmost A; `f₀|∅⟩=q|((1),∅)⟩+|(∅,(1))⟩` | README rule holds; U's wording (leftmost A) gives `(1,1)` | none |
| 0.1 Check, U Example 2.3 | word `ARRRAARAAR` | four `RA` cancellations leave `A_(−3,4) R_(9,1)` | matches | none |
| 0.2 abaci | `n=3,l=2,s=0`, `ρ=(7)` | `k=(7,−1,−2,−3,…)`; runner 1: `4,0,−1,…`, `s₁=1`, `λ⁽¹⁾=(3)`; runner 2: `−1,−2,…`, `s₂=−1` | matches U Example 4.3 | none |
| 1.1 `Δ(𝐬|n)` closed form | general `s=r+nt`; `n=2`, `s=1,3` | U: `½(r−r²/n)+½(s²/n−s) = rt+nt(t−1)/2`; values `0`, `1` | equal; Check true | none |
| 1.1 level | any `λ` | `Σ_i N_i(λ)` = addable − removable = `l` | `t₀⋯t_(n−1)=qˡ` | none |
| 1.2 tensor model, order of factors | coproduct of Conventions on `u₀⊗u₀` | `f(u₀⊗u₀)=u₁⊗u₀+q u₀⊗u₁`; `t` on factors before = larger corners → `q^(N^>)` | decreasing order forced | none |
| 1.2 second Check | `λ=(1,1)`, `n=2` | 1-corners `R_(−1) A_(1)`; `f₁=|(2,1)⟩`, `e₁=|(1)⟩`; `A⊗R`: `φ(A)=1`, `ε(R)=1` kills both | matches KacMoodyPartII §2.3 Check | none |
| 1.2 separation bound | sizes ≤ `D` | corner contents of component `b` in `[s_b−D, s_b+D]`; disjoint iff `s_b−s_(b+1)>2D` | bound correct | none |
| 1.4 Check | `f₁f₀|∅⟩` | `|(2)⟩+q|(1,1)⟩`, bar-fixed, `≡|(2)⟩ mod qL` | `G((2),0)` as stated | none |
| 1.5 intertwining | `N^>` vs `d^γ`, `N^<` vs `d_γ`; relations | `θf=Fθ`: `q^(−N^>)=q^(−d^γ)`; `[E,F]=(K⁻¹−K)/(q⁻¹−q)=(K−K⁻¹)/(q−q⁻¹)`; Check `M_((2))+q⁻¹M_((1,1))` | matches CyclotomicHeckeAlgebras §3.2 Check | R02 (ownership only) |
| 2.1 Hecke normalisation | supplier `U_i²=(v−v⁻¹)U_i+1`, `T_i=vU_i`, `T_iX_iT_i=tX_(i+1)` | at `v=q⁻¹`: `U_i` satisfies `(T−q⁻¹)(T+q)=0`; `q²·t=1`; U Lemma 3.13 at `λ=ε_i` gives `T_iX_iT_i=X_(i+1)` | consistent | none |
| 2.2 coefficients | simple reflection; automorphism `q↦−q⁻¹` | `C′_s=T_s+q`, `C_s=T_s−q⁻¹`; `P⁻(q)=P⁺(−q⁻¹)` | README right, U display lacks bar | C03 |
| 3.1 bar scalar | U Prop 3.23 | `(−q)^ℓ(w_b) q^(−ℓ(w_a))`, factors reversed | same | none |
| 3.2 Thm 3.26 | read at locator | `Δ⁻=P⁻_(η,ξ)`, `Δ⁺=Σ_(v∈W_b)(−q)^ℓ(v)P⁺_(η·w_b v, ξ·w_b)` | same | none |
| 3.3 `B_m` | U (25), Props 3.28–3.31 | `k_j ↦ k_j−nlm`, summed over `j` | same | none |
| 4.1 limit maps, U (27)–(36) | read at locator | `v↦v∧u_(s−r)`; (33)–(34) equal Thm 2.1 | same | none |
| 4.2 `γ_m` at `q=1` | formula of 5.1 | `m·n·l` | Check true | none |
| 4.3 bar and bosons; Check | U Prop 4.12; Example 4.3 | `q^(2m(n−l))`; `(7) ↔ ((3),∅),(1,−1)`, degree 7 | same | C02 |
| 5.1 `γ_m`, involution `′` | U Prop 4.5, §5.3 | `m(1−q^(−2mn))(1−q^(2ml))/((1−q^(−2m))(1−q^(2m)))`; `𝐬′=(−s_l,…,−s₁)` | same | none |
| 5.2 inversion Check | `λ=((1),(2))`, `μ=(∅,(3))`, U Example 5.16 | `λ′=((1²),(1))`; `ν=μ`: `p(q⁻¹)·1=−q`; `ν=λ`: `1·q`; `ν=(∅,(2,1))`: `0`; sum `0=δ` | Check true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumEnvelopingAlgebras §0.1 | yes | yes | datum on free finite lattices; the affine datum with `δ`, `d` fits |
| 1.1 | KacMoodyPartII §§0.1–0.2, 1.1–1.2 | yes | yes | coproduct equals the Conventions' |
| 1.2 | KacMoodyPartII §§0.1, 0.3, 1.1, 2.1–2.3, 3.2–3.4 | yes | yes | tensor rule `φ(b)>ε(b′)` as used |
| 1.3 | KacMoodyPartII §§1.2, 3.2–3.4 | yes | yes | Levi branching in §3.4 |
| 1.4 | KacMoodyPartII §§5.1–5.3 | yes | yes | |
| 1.5 | CyclotomicHeckeAlgebras §§3.2–3.3 | yes | yes | mutual supply, R02 |
| 2.1 | AffineHeckePolynomialRepresentations §§1.1–1.2, 2.1 | yes | yes | |
| 2.2 | KazhdanLusztigCombinatorics §§1.1–1.3 | yes | yes | any Coxeter system, so the affine subgroup is covered |
| 4.2 | QuantumEnvelopingAlgebras §2.3 | yes | yes | character formula, symmetrizable datum |
| 4.3 | KacMoodyPartII §§5.1–5.3 | yes | yes | |
| 5.1 | SchurWeyl §§7.5, 7.7 | yes | yes | stable ring, Hall form, `ω`, coproduct |

- Downstream use: the vacuum component of the good-node crystal is `B(Λ)` (HeisenbergKacMoodyCategorification, branching graphs), 5 clauses: charged multipartitions → §0.1; affine datum → QuantumEnvelopingAlgebras §0.1; Fock action → §1.1; crystal basis and good-node operators → §1.2 with KacMoodyPartII §2.2; `B(Λ)` → KacMoodyPartII §§3.2–3.4.
- Downstream use: the inversion formula (U Theorem 5.15), 4 clauses: `G^±(λ,𝐬)` → §4.3; `Δ^±` → §5.2; `λ′, 𝐬′` → §5.1; finiteness of the sum → §4.3 (degree preservation). Neither statement is in Lean (R01).
- Source locators checked against the text: 31 into Uglov (arXiv v1), all at their place; 2 not readable (below).
- Library declarations opened at the pin: `Nat.Partition.Dominates` (`TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`), `BalancedTensorProduct` (`TauCeti/LinearAlgebra/TensorProduct/Balanced/Basic.lean`), Mathlib `YoungDiagram.ofPartition`, `YoungDiagram.equivPartition`, `YoungDiagram.transpose`, `Module.DirectLimit`.
- Cross-roadmap citations resolved: 11 on `*Needs:*` lines (table above), 2 in prose (SymmetricGroupBlocks §1.5, which states `D_λ ≅ D^(λ′) ⊗ sgn`; CyclotomicHeckeAlgebras §3.4).
- Automatic checks: dependency check `168 roadmaps, 945 edges, 0 problem(s)`; section check `0 finding(s)`; no build, as there is no Lean file; the README's Lean block elaborates alone with no message.
- Overlap check: read CyclotomicHeckeAlgebras, GeometricKLRAlgebras, KacMoodyPartII; `F(Λ)`, its crystal and dual canonical basis belong to CyclotomicHeckeAlgebras and the charged Fock spaces and wedge bar to this roadmap; the comparison of §1.5 is handed in both directions (R02); nothing else shared.
- Filed text: none found.
- Metadata: `topic = "math.QA"`, `core = true`, as the subject (algebra) requires. No change outside the pull request's own folders.

## Not verifiable

- Frenkel, Theorem 1.6 (§4.2): text not read; Uglov cites the same theorem for Theorem 4.8.
- Rouquier–Shan–Varagnolo–Vasserot, Theorem 7.3 (Downstream consumers): text not read; it supports no target.

## Source issues

- **Error** in Uglov at §2.2, the paragraph before Theorem 2.4, p. 5 of arXiv v1: the source says the good addable node is the leftmost A and the good removable node the rightmost R of the reduced word; it should be the rightmost A and the leftmost R, as Theorem 2.1 forces at `n=2`, `λ=(1)`; affects a stated result.
- **Misprint** in Uglov at §3.2, the display before §3.2.1, p. 11 of arXiv v1: the source says both `P^+` and `P^−` use the same polynomial in `q⁻²`; it should be the bar image, a polynomial in `q²`, in `P^−`; affects nothing.
- **Misprint** in Uglov at §2.1, p. 3 of arXiv v1: the source says partitions are non-decreasing sequences; it should be non-increasing; affects nothing.

Source independence: 31 locators and 6 further passages compared with 1 source, none shared; largest share Uglov, 31 of 33 locators; contents compared with Uglov: Layers 2–5 run in the order of its §§3–5, which the needs chain 2.1 → 2.2 → 3.1 → 3.2 → 4.3 → 5.1 → 5.2 forces; Layer 0 and §§1.3, 1.5 have no counterpart and §§4.1, 5.1 merge several of its sections: independent.

Research link: the two canonical bases and the inversion formula are Uglov (2000), generalising Leclerc–Thibon (1996); the vacuum crystal is Jimbo–Misra–Miwa–Okado (1991); the README names Ariki's theorem and Rouquier–Shan–Varagnolo–Vasserot (2016) as users. Rests on the README and on Uglov's introduction.

Scope: mainstream mathematics — Uglov, in *Physical Combinatorics*, Birkhäuser Boston 2000, pp. 249–299 (verified through the DOI's Crossref record) carries every headline; background in Comm. Math. Phys. and Selecta as the README lists them (not verified); no cited source is by the pull request's author.

## Filed text

Filed text: none found.

## For the human reviewers

- none
