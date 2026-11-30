# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at 26664fc)

**Verdict:** needs changes

**Summary.** Changes are needed: the canonical-basis route of Layer 5 (5.3 in non-simply-laced types, 5.5 in all types) uses Kashiwara's crystal lattice and operators, which the roadmap excludes and assigns to a "KacMoody, Part II" that does not exist, so tensor closure of tilting modules and every headline theorem outside type `A` rest on an unowned input. Two further findings block: the "From Tau Ceti" contract names seven declarations absent from the pinned library whose real owners are other roadmaps, and the folder has no `Suggested.lean`, so the targeted build fails. Every source statement I could open, and every Check and example I computed, holds. There are six small corrections and two format notes, and the boundary with KacMoody, Part II is left to the human reviewers.

## R01 (P1) — No roadmap owns the crystal-basis input of Layer 5 (5.3 in non-simply-laced types, 5.5 in all types)

Layers 5–6 are the only route to Weyl filtrations of `Δ(λ) ⊗ Δ(μ)` outside type `A`. So 6.3, the tensor closure of tilting modules in 8.2, and the headline results 9.2–9.5 outside type `A` all depend on 5.5. An implementer of 5.5 is told to take crystal bases from an owner who does not exist. The introduction to Layer 5 (lines 395–399) says that Saito's PBW theorem for non-simply-laced types uses Kashiwara's crystal lattice `L(∞)`. It concludes: "A proof here either is algebraic or consumes Kashiwara's crystal bases from their owner (Scope and ownership)." The route of 5.5 (lines 467–469) itself goes through the compatibility of `𝐁` with Kashiwara's operators (Lusztig 1993, Chapters 16–19). The scope assigns "Kashiwara operators and crystal bases" to KacMoody, Part II (lines 719–720) and excludes crystal bases here (line 736). KacMoody on main (README lines 53 and 1211–1219) and the scope of QuantumEnvelopingAlgebras mention Part II only as a future roadmap. No roadmap of that name exists on main, among the open roadmap pull requests, in the board's packages, or in the merge order. The supplier contracts here have no section for it.

The smallest repair is to make the finite-type inputs that the route needs into targets of Layer 5, each with its hypotheses and a locator. These are Kashiwara's operators on `U^-`, the crystal lattice and the statements of Lusztig 1993, Chapters 16–19 used for 5.5, and the lattice argument used for 5.3 in types `B`, `C`, `F`, `G`. The scope would then say that a later KacMoody, Part II cites them. The alternative is to name an algebraic route that avoids them, with a source. In both cases the clause that hands these objects to KacMoody, Part II goes.

## R02 (P2) — The "From Tau Ceti" contract names seven declarations and two paths that do not exist in the pinned Tau Ceti; the ones the layers rely on are planned by other roadmaps that are not cited for them

An implementer of 8.1 or 9.1 will look in the library for a Krull–Schmidt class that is not there, and the dependency on its real owner is missing from the supplier graph. I searched the pinned Tau Ceti and Mathlib for each object.

- There is no `IsKrullSchmidt` and no directory `TauCeti/CategoryTheory/Preadditive/KrullSchmidt/` (lines 566, 568, 585, 592, 608, 770–771). The class is planned by RepresentationTheory/ArtinAlgebras §0.2 on main.
- There is no `TauCeti.CartanDatum` (lines 66, 756). QuantumEnvelopingAlgebras 0.1 defines `CartanDatum ι X Y`.
- `TauCeti/Algebra/Category/FiniteHopfModuleCat/Pivotal.lean` stops at `unitEvalNatIso_isMonoidal`. There is no `pivotalCategory`, and no `leftTrace_eq_smul` or `rightTrace_eq_smul` anywhere (lines 97, 764–765). QuantumGroups 8.5 plans the bundled pivotal structure and the trace formulas `tr(gf)` and `tr(g⁻¹f)` (its README lines 1619–1631 and 1702).
- There is no `TauCeti/CategoryTheory/Quotient/`, and no braided, rigid or pivotal instance on `TauCeti.MonoidalQuotient` (line 774). The quotient is in `CategoryTheory/Monoidal/Envelope/Quotient.lean`, with monoidal, preadditive and linear instances only. The descents are TemperleyLieb 7.2's targets.
- There is no `TauCeti.DynkinType.lacingNumber` (lines 64, 756) and no `TauCeti.signedLaurentQuantumBinomial` (line 762). No roadmap plans them, and the layers never use the second.

The repair is to move each object under the supplier that plans it: ArtinAlgebras §0.2, QuantumEnvelopingAlgebras 0.1, QuantumGroups 8.5 or TemperleyLieb 7.2. Add ArtinAlgebras to the supplier contracts and to the *Needs:* lines of 8.1 and 9.1. Drop the two unplanned names, or write them as proposals in prose; the lacing number is already defined in the text.

## R03 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and its targeted build fails

At the head the folder holds only `README.md` and `metadata.toml`, and the description confirms it. The build of `TauCetiRoadmap.QuantumGroupsAtRootsOfUnity.Suggested` has no module to build. Nothing records which headline theorems can be stated against the pinned libraries.

The repair is a `Suggested.lean` with `import Mathlib`, the namespace `TauCetiRoadmap.QuantumGroupsAtRootsOfUnity`, and a module docstring headed "Quantum groups at roots of unity and their fusion categories: target signatures". The docstring would list the headline theorems (9.2, 9.3–9.4, 9.5, 6.3, 10.2) and, for each, the carrier that is missing at the pins. That carrier is Lusztig's integral form `U_A` of a general `g` and its specializations (QuantumEnvelopingAlgebras 3.2), and with it `Rep_q(g)`, Weyl modules and tilting modules. Tau Ceti's `TauCeti.UqSl2` is the generic rank-one algebra over `ℂ` and has no divided powers. If the author counts the general semisimplification theorem 9.1 as a headline, it is a candidate to state, using a Krull–Schmidt predicate defined in the file.

## C01 — PivotalSpherical Layer 4 is the Grothendieck based ring, not a list of fusion-category hypotheses

9.4 (line 631), the Dependencies of Layer 9 (line 655) and the supplier contract (line 787) cite "PivotalSpherical Layer 4" for the fusion-category hypotheses. On main, that layer is `TauCeti.SplitK0`, `TauCeti.fusionCoeff` and `TauCeti.fusionMatrix`. `IsFiniteSemisimpleCategory` and `SimpleClasses` are its Layer 3, and its scope says it has no bundled fusion-category class: the hypotheses are carried on each statement. The fix is to cite Layer 3 for those two objects and Layer 4 for `fusionCoeff` (9.5), and to say that 9.4 checks the instance hypotheses carried by PivotalSpherical's fusion-level statements. TemperleyLieb 7.5 lists the same set.

## C02 — The kernel-closure step of 4.1 is attributed to 1.5, which does not state it

4.1 (lines 347–348) uses the fact that the kernel of a surjection between Weyl-filtered modules is Weyl-filtered, citing 1.5. However, 1.5 (lines 228–236) states only the splitting lemma, `Ext¹` vanishing, the multiplicity formula and the `Ext¹` criterion. Deriving kernel closure from the criterion also needs `Ext²(Weyl-filtered, ∇) = 0`, which is stated nowhere. The source of 4.1 uses a separate proposition for this step (AST2018 line 2015, its Proposition 3.5). Adding kernel closure, and dually cokernel closure for dual Weyl filtrations, to 1.5 as a statement closes the gap.

## C03 — Two deep statements have no locator

The first is the integrality of `Θ` in 2.1 (lines 251–252), whose text says its locator "is to be pinned", which is also process wording. The second is the equivalence `Karoubi (Mat_ TL(k, δ)) ≌ Tilt_q(sl₂)` for every field and every `q` in 10.2 (line 676). An implementer has no proof to follow for either. Each needs a source (see Questions).

## C04 — The twist Check of 10.2 states no expected outcome, and its two values differ in sign at `A = s`

The Check (line 688) reads "TL's twist `−A³` against `θ_ω = s³`". The fourth bullet of 10.2 (line 678) twists the pivotal structure by `λ ↦ (−1)^⟨λ,h⟩`, which multiplies the twist on `Δ(1)` by `−1`. Under the twisted pivotal structure the twist on `Δ(ω)` becomes `−s³ = −A³`, so the values agree. The Check would say this.

## C05 — The scope says nothing from QuantumEnvelopingAlgebras Layers 5–7 is used, but three items from those layers are consumed

Lines 700–701 say that quantum Frobenius, the Steinberg theorem and Frobenius contraction "are QuantumEnvelopingAlgebras Layers 5–7 and are not used". In fact 0.4 needs 5.1 (`d_norm`), 1.1 needs 5.3 (`U̇_A`) and the weight laws of 7.1, and the supplier contracts list all three (lines 782–783). Suggested wording: "… are not used; of those layers only 5.1, 5.3 and the weight laws of 7.1 are consumed."

## C06 — A sentence in the description is contradicted by the head

The description says the citation check "updated the cross-references to the current roadmaps and Tau Ceti declarations". R02 lists seven Tau Ceti names that are absent at the pin. After the repair, accurate wording would be: "The Tau Ceti contract lists only declarations present at the pin; QuantumEnvelopingAlgebras, QuantumGroups 8.5, TemperleyLieb 7.2 and ArtinAlgebras §0.2 are cited for the rest". ArtinAlgebras would then also join the sentence that lists the roadmaps this one builds on.

## N01 — Two of the roadmap's own names in code font are declared nowhere

`negligibleIdeal C` and `Semisimplification C` (9.1, lines 600–602) look like Lean names, but no file declares them. Write them as proposals in prose, or declare them in `Suggested.lean`.

## N02 — Barrett–Westbury (9.1) and Ringel (8.1) are cited without an entry under References

Add both entries, or cite only the works that are listed.

## Questions for the author

- Is the integrality theorem for `Θ` (2.1) in Lusztig 1993, Chapter 24? The README already cites 24.1.2 from that chapter in 6.1. I could not open the book.
- Which source proves bar-unitriangularity and almost orthonormality of PBW bases in types `B`, `C`, `F`, `G` (5.3)? The README says Saito proves neither, and it cites Lusztig 1993, 42.1.5 for the simply-laced case only. I could not open Lusztig 1993.
- Is Kaneda 1998, Corollary 1.9 a statement about quantum groups at roots of unity, or only about reductive algebraic groups, as its title suggests? 6.3 cites it for the quantum statement. The open archive refused the PDF.
- Which source gives the equivalence of 10.2 at every field and every `q`, roots of unity in positive characteristic included?

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Conventions: `L` table | `B_n`, `D_n`, `E₆`, `E₇`, `F₄`, `G₂` | `(ω_n,ω_n)` = `n/2` (`B_n`), `n/4` (`D_n`); `4/3` (`E₆`), `3/2` (`E₇`); `P = Q` for `F₄`, `G₂`; equals Sawin2006 line 195 | holds |
| Conventions: Sawin's bound is `0 ∈ C_ℓ` | `m ∣ ℓ`, `m ∤ ℓ` | `m(h^∨−1) < ℓ ⇔ ℓ ≥ mh^∨`; `h−1 < ℓ ⇔ ℓ ≥ h`, and `m ∣ h` gives `ℓ ≠ h`; Sawin2006 line 816 | holds |
| Conventions: braiding Check | `sl₂`, `V(ω)⊗V(ω)` | `c(v₀⊗v₁ − q v₁⊗v₀) = −s⁻³(…)`; `c(q⁻¹v₁⊗v₀ + v₀⊗v₁) = s(…)` | holds |
| Conventions and 5.1: `Θ` normalization and its Check | `sl₂`, `u = E`, terms in `−⊗E` | `ΘΔ = Δ̄Θ` needs `(v−v⁻¹)[E,F] = K−K⁻¹`: true; other order needs `K⁻¹−K`: false | holds |
| 0.3 alcove and Checks | `sl₂`; `B₂`, `ℓ=7`; `F₄`, `ℓ=26`; level `k` | `{0..ℓ−2}`; `2a+b ≤ 3`: 6 weights; `k = 13−9 = 4`; `⟨λ+ρ,θ^∨⟩ < k+h^∨ ⇔ ⟨λ,θ^∨⟩ ≤ k` | holds |
| 0.4 Check below the bound | `sl₃`, `q = i` | `d_(3ω₁)(v) = v⁶+v⁴+2v²+2+2v⁻²+v⁻⁴+v⁻⁶ ↦ −2`; `d_((4,−2)) = 2`; `d₀ = 1`; `⟨ρ,θ^∨⟩ = 2` | holds |
| 0.4 antisymmetry under the bound | translations `ℓαᵢ^∨`, `ℓαᵢ`; `ord q = 2ℓ` | sign `Π(−1)^⟨β,αᵢ^∨⟩ = (−1)^⟨2ρ,αᵢ^∨⟩ = 1`; denominators nonzero since `⟨ρ,β^∨⟩ < ℓ_β` | holds |
| 1.1 pivotal element | `g = K_(−2ρ)` | `S²(Eᵢ) = qᵢ⁻²Eᵢ = gEᵢg⁻¹`, since `(αᵢ,2ρ) = 2dᵢ`; `Σ d_β β^∨ ∈ Y` | holds |
| 1.1 category, cited sections | QuantumEnvelopingAlgebras 3.2, 5.3, 7.1 on main | base change of `U_A`, presentation of `U̇_A`, weight laws (stated there for odd nondivisible order) all present | holds |
| 1.4 | `λ = μ`, `λ ≠ μ` | `Hom(Δ(λ),∇(μ)) = k·δ`; image is `L(λ)`; matches simple head `L_ζ(λ)` of QuantumEnvelopingAlgebras 6.1 | holds |
| 2.3 twist and Check | `sl₂`: `Δ(ω)`, summands of `Δ(ω)^⊗2` | `θ_ω = s^(2·3/2) = s³`; `s²·s⁶ = s⁸ = θ_(2ω)`; `s⁻⁶·s⁶ = 1`; Rowell2006 lines 146, 301 | holds |
| 2.3 sphericity | `f` nilpotent and graded; `f = id` | `tr(K_(2ρ) f) = 0`; `Σ dim M_μ q^(±(2ρ,μ))` agree by `w₀` | holds |
| 3.4 `z_V` | `sl₂`, `V = X = Δ(ω)` | `tr(c²)/[2] = (s⁶+s²+s⁻²+s⁻⁶)/(s²+s⁻²) = s⁴+s⁻⁴ = χ_ω(ω)` | holds |
| 4.1 | against AST2018 lines 1994–2015 | same `≤_ℚ` induction and sequence, dualized; base `λ = 0`; well founded since `(μ,μ) ≤ (λ,λ)` | holds; C02 |
| 4.2 | minuscule `ωᵢ`; wall case | `E^(n)(v_λ⊗w_j) = K v_λ ⊗ E^(n)w_j ∈ M_(j−1)`; non-dominant primitive is `0`; Brauer–Klimyk forces isomorphisms | holds |
| 4.3 and Examples | type `A`; `B, C, D, E, F, G` | all `ωᵢ` minuscule in type `A`; non-minuscule lists agree with Bourbaki labelling | holds |
| Layer 4: Sawin's Proposition 3 false | `sl₂`, `λ = ℓ`, dual Weyl lattice | Sawin2006 line 645 promises a Weyl filtration; `∇(ℓ) ≇ Δ(ℓ)` (simple socle vs simple head, length 2) | README right |
| 5.2 Check | rank one, `ν = 2αᵢ` | `p(E²,F²) = (1+v⁻²)c²`; `(F²,F²) = [2]²/((1−v⁻²)(1−v⁻⁴))`; ratio `v⁻⁴ = v^(−(ν,ν)/2)` | holds |
| 5.3, 5.5 ownership | non-simply-laced; all types | routes need crystal lattice and Kashiwara operators; KacMoody, Part II absent from main, open heads, board, merge order | R01 |
| 6.1 `ψ_M` | `ψ_M(um)` | `Θ⁻¹Δ̄(ψu) = Δ(ψu)Θ⁻¹` from `ΘΔ = Δ̄Θ`, so `ψ_M(um) = ψ(u)ψ_M(m)` | holds |
| 6.2 | based module, `S` upward closed | `M_S` spanned by a subset of the basis `𝐁_M`, so `M_S ∩ M_A` is its `A`-span; Lusztig 1993, Ch. 27 unread | plausible |
| 6.3 | `sl₂`, `μ = 1` | `V_A(λ)⊗V_A(1)` filtered by `V_A(λ+1)`, `V_A(λ−1)` as `A`-summands; agrees with 4.2 | holds |
| 8.1 | Sawin2006 lines 762–785 | Proposition 4 gives uniqueness; `End T(λ) → End T(λ)_λ = k` with nilpotent kernel, so residue field `k` | holds; R02 |
| 9.1, 9.2 | `Rep(SL₂)` over `ℂ`, infinitely many simples | `IsFiniteSemisimpleCategory` imposes no finiteness of simples (Semisimple/Basic.lean:56); EO2018 Theorem 2.6, lines 220–229 | holds |
| 9.3 | Sawin2006 Theorem 2, Lemma 10(b) line 926 | Lemma 10(b) rests on Proposition 3; README takes tensor closure from 8.2 instead | holds |
| 9.4 | `λ ∈ C_ℓ` | `T(λ) = Δ(λ)`; `ℓ_β ∤ ⟨λ+ρ,β^∨⟩`, so `d_λ(q) ≠ 0`; PivotalSpherical Layer 4 is `SplitK0` | holds; C01 |
| 9.5 Kac–Walton | `sl₂`, `ℓ = 4`: `(1,1;2)`, `(2,2;2)`, `(2,2;0)` | formula: `1`, `1−1 = 0`, `1`; truncated rule: `1`, `0`, `1`; Sawin2006 lines 1006–1036 | holds |
| 10.1 | `sl₂` | `C_ℓ = {0..ℓ−2}`, `d_n = [n+1]`; `A_(ℓ−1)` rule follows from 9.5 | holds |
| 10.2 cup and cap | `Δ(1)`, basis `v₀, v₁` | loop `−q⁻¹−q = −[2]`; both zigzags identity; `E`, `F` kill the cup; `cap∘Δ(E) = 0` | holds |
| 10.2 Kauffman braiding | `A = s`, `δ = −s²−s⁻²` | on invariant vector `s − s⁻¹(s²+s⁻²) = −s⁻³`; on kernel of cap `s`; both equal `c` | holds |
| 10.2 twist Check | pivotal twist `−1` on `Δ(1)` | twisted `θ_ω = −s³ = −A³` | holds; C04 |
| Conventions: pivotal structure name | `FiniteHopfModuleCat/Pivotal.lean` | ends at `unitEvalNatIso_isMonoidal`; bundling is QuantumGroups 8.5 | R02 |
| 2.1 integrality | — | no locator; Lusztig 1993 unread | C03 |

- Source locators checked against the text: 25 (Sawin2006 18, AST2018 supplementary notes 3, EO2018 2, Rowell2006 2).
- Library declarations opened at the pin: 16 in Tau Ceti, including Semisimple/Basic.lean:56, RootSystem/Alcove.lean:113, RootSystem/DualCoxeterNumber.lean:86, FiniteHopfModuleCat/Rigid.lean:146, Monoidal/Envelope/Quotient.lean:137 and Semisimple/GrothendieckRing.lean:240. Seven cited names and two cited paths searched for and found absent (R02).
- Cross-roadmap citations resolved: 27. QuantumEnvelopingAlgebras 0.1, 0.3, 1.2, 1.4, 2.1, 2.3, 3.2, 4.1, 5.1, 5.3, 6.1, 7.1 and scope; PivotalSpherical Layers 1–4 and 10, and scope; TemperleyLieb 3.5, 7.1–7.5 and scope; QuantumGroups 8.1, 8.5; ReflectionInvariantTheory 4.4; KacMoody scope; ArtinAlgebras §0.2.
- Dependency check output: `depcheck: 45 roadmaps, 388 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Automatic checks: one failure, the missing `Suggested.lean`, which is real (R03). The four Lean names reported as unresolved are confirmed absent at the pin (R02).
- Elaboration and the `#check @name` comparison could not be run because there is no `Suggested.lean`.
- Ownership against open pull requests was checked by searching all 302 open roadmap heads.

Overlap check: read PresentationsOfMonoidalCategories (main and its open head), KLRAlgebras (open), PivotalSpherical and TemperleyLieb (main), together with QuantumEnvelopingAlgebras, QuantumGroups and KacMoody. Nothing is shared. KLRAlgebras excludes the canonical-basis and crystal identifications, and PresentationsOfMonoidalCategories builds no semisimplification. The general semisimplification theorem and quantum tilting theory are owned only here. Krull–Schmidt categories belong to ArtinAlgebras §0.2 and the pivotal structure on `FiniteHopfModuleCat` to QuantumGroups 8.5 (R02).

Source independence: 12 passages compared with 4 sources (Sawin2006, AST2018, EO2018, Rowell2006); nothing shared beyond formulas and forced hypothesis lists. Largest share Sawin2006, about 21 of about 55 locators (Lusztig 1993 has about 20 and could not be read). Contents compared with Sawin2006 §§1–6: independent. Layers 3, 5, 6 and 10 have no counterpart there, and linkage comes after Weyl filtrations, the reverse of Sawin's order.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995), with the quantum Racah (Kac–Walton) formula, whose first general proof is attributed to Sawin (2006). Rowell (2006) and Sawin §6 use these categories as modular tensor categories and 2+1-dimensional TQFTs. This rests on the README's references, Sawin2006 and Rowell2006 (lines 252–319).

## Not verifiable

- Lusztig 1993 (book, no legal open copy): the locators of 1.2, 2.1, 3.2, 5.1–5.5, 6.1 and 6.2.
- Lusztig 1990 and Lusztig 1991 (J. Amer. Math. Soc.): the publisher's host refused the request.
- Saito 1994 (Publ. RIMS): its host is in no licence class the sources service accepts.
- Kaneda 1998 (Hiroshima Math. J.): the open archive refused the PDF request.
- Paradowski 1994, Andersen 1992, Andersen–Polo–Wen 1991, Jantzen 1996: paywalled.
- Barrett–Westbury and Ringel (8.1, 9.1): cited without a reference entry; not looked up.

## Source issues

- **Error** in Sawin2006 at Proposition 3, p. 14: the source says any module over the restricted integral form whose generic fibre is a sum of Weyl modules specializes to a Weyl-filtered module; it should assume the highest-weight sublattice saturated, since for `sl₂` the dual Weyl lattice of `V(l′)` specializes to `∇(l′)`, which has no Weyl filtration; affects the proof.
- **Error** in Sawin2006 at Lemma 9(a), p. 19: the source says qdim vanishes exactly at weights with nontrivial stabilizer in `W ⋉ (l/2)Λ̌_r`, with no bound on `l`; it should assume the bound of Theorem 2, since for `sl₃`, `l = 4` the trivial weight lies on a wall yet has qdim `1`; affects a stated result.

## For the human reviewers

- On main, KacMoody (README lines 1211–1219) and QuantumEnvelopingAlgebras' scope reserve the following for KacMoody, Part II: type-1 integrable modules of the generic algebra, complete reducibility of quantum `O_int`, crystal bases, and the comparison with Lusztig's divided-power form. Layers 1, 3 and 5 here cover these in finite type.
- Not tested: Lusztig 1993 supplies about 20 of the README's roughly 55 locators, close to Sawin2006's share, and could not be read. Wording and arrangement were not compared with it.
