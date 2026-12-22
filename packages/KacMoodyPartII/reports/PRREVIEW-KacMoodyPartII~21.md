# Review of KacMoodyPartII (pull request #8000 at acc6a5c)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 14 changed lines since `b9dd876`. I recomputed the two characteristic-two corrections, in 1.1 and in 1.5, and the Checks of 1.5 that depend on them. I read the non-example and the classification against Banff (§1.4, Theorem 1.1, Remarks 1.3 and 2.2, Definition 2.2) and Kashiwara 1993 §1.3, checked the cited QuantumEnvelopingAlgebras sections and the consumer QuantumGroupsAtRootsOfUnity on main, and elaborated `Suggested.lean`. Both corrections are right: the weight is unique in every characteristic, the sign is unique only outside characteristic two, and the old non-example fails in characteristic two exactly as the description says. One finding remains in the rewritten non-example of 1.1: it still calls the module integrable in Kashiwara's sense, and Kashiwara's definition rules that out. There is one small correction and no format note, and nothing is left for the human reviewers.

## R01 (P2) — The rewritten non-example of 1.1 still calls the module integrable in Kashiwara's sense, but Kashiwara's integrability includes the type-1 weight decomposition that this module lacks

The bullet (lines 292–294) now reads that the module "is integrable in Kashiwara's sense but not of type 1, so it is not in `O_int`". A reader would learn from it that Kashiwara's integrable modules may have weights outside `q^ℤ`. The bullet also contradicts the roadmap's own definition. Section 1.1 defines integrable modules through `IsIntegrable`, which `Suggested.lean` makes a type-1 weight module on which every `Eᵢ`, `Fᵢ` acts locally nilpotently (with Kashiwara 1993, §1.3 as its source). So a module that is "integrable but not of type 1" does not exist.

Kashiwara 1993, §1.3 (p. 457) calls a module integrable when (1.3.1) it is the direct sum of weight spaces `M_λ`, `λ ∈ P`, with `q^h` acting on `M_λ` by `q^⟨h,λ⟩`, and (1.3.2) it is a union of finite-dimensional modules over each rank-one subalgebra. Banff, Definition 2.2 (p. 9) is the same definition, as (2.5) and (2.6). The paragraph after it on p. 9 also keeps the one-dimensional modules `V_χ` apart from the integrable ones. On the bullet's module, `K_y` acts by `σ(y)`. Take `y₀` with `σ(y₀) = −1`. If `−1 = qⁿ`, then `q^(2n) = 1`, so `n = 0` and `−1 = 1`, which is impossible outside characteristic two. So (1.3.1) fails and only (1.3.2) holds.

The smallest fix replaces the clause with, for instance: "has `Eᵢ` and `Fᵢ` acting locally nilpotently (Kashiwara's condition (1.3.2)) but is not of type 1, so it is neither integrable nor in `O_int`". The edit changes the fingerprint of 1.1 again, so the pull request's fingerprint record needs the new fingerprint in its 1.1 entry. `editorial` stays the right kind there, since the only thing removed is a false clause.

## C01 — The adjoint `A₁` Check of 1.5, and its line among the worked examples, still assume a characteristic other than two without saying so

The Check (lines 410–412) says that for `σ(ϖ) = −1` only `K_ϖ` sees the sign, and that signs defined on the coroot lattice alone miss `k_σ ⊗ V(λ)`. The worked example on line 1362 repeats the point. Over `𝔽₂(q)`, `K_ϖ` acts on the weight-`μ` part of `k_σ ⊗ V(λ)` by `q^⟨μ,ϖ⟩`, as on `V(λ)`. So the module is `V(λ)`, and a definition on the coroot lattice misses nothing. Read with the new clause of 1.5, by which only `σ = 1` is taken in characteristic two, a nontrivial `σ` already implies that the characteristic is not two. Nothing stated is false, then. Still, the Check would be clearer if it said so, as the non-example of 1.1 now does: "Adjoint `A₁` (`Y = ℤϖ`, `h = 2ϖ`), in characteristic different from two: …".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 non-example, char ≠ 2 (changed) | `Y = ℤh`, `σ(h) = −1`, `k = ℚ(q)` | `K_h ↦ −1`; type 1 needs `−1 = qⁿ`, so `n = 0`, `−1 = 1`: false. `[E,F] = 0 = (σ(h) − σ(h)⁻¹)/(q − q⁻¹)`: a module | not type 1, not in `O_int`: holds | none |
| 1.1 non-example, char 2 (base text) | `k = 𝔽₂(q)`, same `σ` | `K_h ↦ −1 = 1 = q⁰`: the trivial module `V(0)`, type 1, in `O_int` | base false; head excludes char 2 | none (repair right) |
| 1.1 "integrable in Kashiwara's sense" (changed bullet) | Kashiwara 1993 (1.3.1)–(1.3.2); Banff Def. 2.2 | (1.3.1) fails, `−1 ∉ q^ℤ`; (1.3.2) holds, dimension 1 | false | R01 |
| 1.5 weight unique (changed) | `σq^⟨λ,·⟩ = σ'q^⟨λ',·⟩`, any characteristic | `q^(2⟨λ−λ',y⟩) = 1` gives `⟨λ−λ',y⟩ = 0` for all `y`, so `λ = λ'` by perfect pairing | holds in every characteristic | none |
| 1.5 sign unique outside char 2 (changed) | char 0; `Y = ℤ`, `k = 𝔽₂(q)`, `σ(1) = −1` | char ≠ 2: `σ(y) = σ'(y)` in `k`, `1 ≠ −1`, so `σ = σ'`. Char 2: both characters identically `1` | holds as restricted | none |
| 1.5 classification, char 2 with `σ = 1` only (changed) | simply connected `A₁`, `k = 𝔽₂(q)` | `V(l) ⊗ V₋` has eigenvalues `−q^(l−2j) = q^(l−2j)`, so it is `V(l)`; the `V(l)` differ in dimension `l + 1` | holds; base list repeated modules | none |
| 1.5 sign decomposition, char 2 (changed) | f.d. `M`, eigenvalues in `±q^ℤ = q^ℤ` | eigencharacter `y ↦ q^(n(y))`, `n` additive, so `n = ⟨λ,·⟩`: `M` is type 1, its `σ = 1` component | holds | none |
| 1.5 Casimir `Ω^σ`, char 2 (affected) | `k = 𝔽₂(q)` | `τ_σ = id`, `Ω^σ = Ω`, scalar `q^(f_C(λ))` on `V(λ)` | holds | none |
| 1.5 Check, adjoint `A₁` (affected) | char 0 and `𝔽₂(q)`, `σ(ϖ) = −1` | char 0: `σ(h) = σ(ϖ)² = 1`, `K_ϖ ↦ −q^⟨μ,ϖ⟩`. Char 2: `K_ϖ ↦ q^⟨μ,ϖ⟩`, module is `V(λ)` | holds only outside char 2 | C01 |
| 1.5 Check, `τ_σ` and the commutator (affected) | `A₁`, `σ(h) = −1`, char 0 and 2 | `[−E,F] = −(K − K⁻¹)/(q − q⁻¹) = (τK − (τK)⁻¹)/(q − q⁻¹)`; char 2: both sides are `[E,F]` | holds | none |
| 1.3 headline, as 1.5 uses it in char 2 | `U_q(sl₂)` over `𝔽₂(q)`, `V(ω) ⊗ V(ω)` | `f_C(2ω) − f_C(0) = 4`, `q⁴ ≠ 1`: Casimir separates `V(2ω)` and `V(0)` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumEnvelopingAlgebras §1.1 | yes, on main ("The presentation") | yes: `U` by generators and relations over every `(k, q)`, against which the non-example's module was checked | none |
| 1.1 | QuantumEnvelopingAlgebras §2.3 | yes, on main | yes: the category `O(U)` for every `(k, q)` of its Conventions, any characteristic | none |
| 1.5 | QuantumEnvelopingAlgebras §2.3 | yes, on main | yes: the quantum Casimir acts by `q^(f_C(λ))` on highest-weight modules, every `(k, q)` | the characteristic-two clause needs nothing new |

- Filed text: none found.
- Source locators checked against the text: 8, namely Banff §1.4 (p. 5), Theorem 1.1 and Remark 1.3 (p. 6), Definition 2.2, Remark 2.2 and the decomposition before it (p. 9); Kashiwara 1993 §1.3 (p. 457); Kashiwara 1991 §1.2 (p. 470). Banff's §1.1 (p. 3) allows any characteristic.
- Declarations opened: `IsTypeOneWeightModule`, `IsIntegrable` and `InOint` in `TauCetiRoadmap/KacMoodyPartII/Suggested.lean`. No Mathlib or Tau Ceti declaration bears on the change, which touches no Lean declaration.
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras Conventions (any field) and §§1.1, 2.3; QuantumGroupsAtRootsOfUnity §§3.1–3.2 and its contract (S) on 1.5, all on main. That consumer uses only complete reducibility and `SimpleClasses ≃ X⁺`, which the change leaves true.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 81 roadmaps, 301 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b9dd876d85e1`. No change outside the folder except the pull request's own fingerprint record.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and no errors or other warnings. The 1.5 classification is named as not statable in the module docstring.
- Fingerprints: 1.1 and 1.5 are both recorded `editorial` and read as `editorial`. That is right. Under the only reading in which the base text was provable (`σ` with values in `kˣ`), the new texts are equivalent to the old ones, so recorded completion carries over.
- Other open revisions of this folder: #7743 changes line 198 (0.2) and #7840 changes line 549 (3.3). Neither touches 1.1 or 1.5, and both merge cleanly with this head.
- Headline theorems (1.2–1.3, 2.3, 3.3, 5.3–5.6, 6.2, 7.7) are unchanged, and the change touches no declaration of `Suggested.lean`.
- Downstream use: QuantumGroupsAtRootsOfUnity §3.2 (`Rep_q(G)` finite semisimple, `SimpleClasses ≃ X⁺`), 3 clauses: finite-dimensional type-1 modules semisimple → KacMoodyPartII 1.3; signed modules → 1.5 (in char 2 only `σ = 1`, so type 1, again 1.3); simple classes ↔ `X⁺` → 1.2 (uniqueness of `V(λ)`) and the weight uniqueness of 1.5, valid in every characteristic.

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity and KacMoody on main, and searched the open heads (QuantumGroupsAtRootsOfUnity at #7803 and #6828) for signed modules. The one object the change touches, signed modules and their classification, is owned by KacMoodyPartII 1.5 and only cited by QuantumGroupsAtRootsOfUnity (§§3.1–3.2, contract (S)). Nothing else is shared with the changed text.

Source independence: changed passages only; 3 passages (the 1.1 non-example, the 1.5 classification clause, the 1.5 uniqueness bullet) compared with 2 sources (Banff §§1.4, 2.3 with Remark 2.2; Kashiwara 1993 §1.3). No wording is shared beyond formulas. Largest share: Banff, about 70 of 187 source mentions. Arrangement not compared, since no layer is added, removed or reordered.

Research link: the headline targets are Kashiwara's crystal and global bases (Kashiwara 1991, 1993) and Lusztig's canonical bases, with Bao–Wang 2016 for tensor products. They are consumed by QuantumGroupsAtRootsOfUnity and by the KLR categorification of `f_A` (KLRAlgebras). This rests on the README's Summary and Kashiwara 1991 §0.

Scope: mainstream mathematics — Kashiwara, Duke Math. J. 63 (1991) and 69 (1993), verified on the first pages of the cached author-page scans; Banff, CMS Conf. Proc. 16 (1995), read as the author's preprint. The change adds no section, target or source.

## Not verifiable

- Banff's published version (CMS Conf. Proc. 16, 1995) was not read. Its locators were checked in the author's preprint of 27 March 1995, whose numbering the README cites.
- In the cached text of Banff, Theorem 1.1 (1.5) and the decomposition sentence before Remark 2.2 are recognised upside down. I read them by reversing the characters, not against a rendered page.

## Source issues

- **Error** in Banff at §1.4, p. 5: the source says there are two kinds of one-dimensional `U_q(sl₂)`-modules, `t` acting by `1` or by `−1`, while its §1.1 allows a field of any characteristic; it should say that the two coincide in characteristic two; affects nothing (the non-example of 1.1 now excludes characteristic two).

## Filed text

Filed text: none found.

## For the human reviewers

- none
