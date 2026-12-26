# Review of ReductiveGroups (pull request #9332 at 8574235)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 46 changed lines since `f248789`. Checked: the new §10E (Frobenius kernels, Frobenius twists, Curtis's theorem, Steinberg's tensor product theorem and the restriction to `G_r`) statement by statement, its route, its *Needs:* line against §§9C, 10A, 10A.1 and 10B, its two Checks, its locators, its placement and duplication, and the description's paragraph on ReductiveGroups. The mathematics of §10E is correct as stated; one finding asks for its generality: the section assumes a simply connected derived group throughout, and three of its four results do not need it. One small correction and one format note, neither blocking. Nothing is left for a human to decide.

## R01 (P2) — §10E assumes a simply connected derived group for Frobenius twists, Curtis's theorem and Steinberg's theorem, which hold for every split connected reductive group; only the existence of `λ = λ⁰ + p^rμ` needs the hypothesis

§10E opens "Let `G` be a split connected reductive group over a field `k` of characteristic `p>0` whose derived group is simply connected" (line 7126), and every item after it stands under that sentence. Layer 10 is otherwise stated for split connected reductive `G` (10B), and takes care over groups that are not simply connected (the `PGL₂` Checks of 10A.2 and 10B). As written, an implementer builds `M ↦ M^[r]`, the simplicity of `L(λ)|_(G_r)` for `λ∈X_r(T)` and `L(λ⁰+p^rμ) ≅ L(λ⁰)⊗L(μ)^[r]` only for groups such as `GL_n` and `SL_n`, the one consumer's case, and a later user with `PGL_n`, `SO_n` or an adjoint group has none of them.

How I know the hypothesis is not needed there. The twist equivalence uses only that `F^r : G→G` is a quotient map with kernel `G_r`. For Curtis's theorem, take the central isogeny `π : G̃ = [G,G]_sc × Z(G)° → G` of pinned split forms; it commutes with Frobenius, so `π(G̃_r) ⊆ G_r`. The pullback of `L(λ)` is simple with highest weight `λ∘π`, and `⟨λ∘π, α^∨⟩ = ⟨λ, α^∨⟩`, so it is `p^r`-restricted and simple over `G̃_r` by the simply connected case; a module simple over a subgroup scheme's image is simple over `G_r`, and `End_(G_r)(L(λ)) ⊆ End_(G̃_r) = k`. Steinberg's isomorphism then follows by the section's own argument, which uses only Curtis and the twist. Instances: for `PGL₂` at `p=3`, `r=1`, `X_1(T)={0,α}`, `L(α)` is the adjoint module of dimension 3, simple over `pgl₂ ≅ sl₂`, and `L(α+3mα) ≅ L(α)⊗L(mα)^[1]` is `L(2+6m) ≅ L(2)⊗L(2m)^[1]` on `SL₂`; at `p=2`, `X_1(T)={0}` and `L(2mα) ≅ L(mα)^[1]` (for `m=1`: both sides have weights `±2α` and dimension 2). What fails without the hypothesis is existence alone: for `PGL₂` at `p=2` the dominant weight `α` is not `λ⁰+2μ` with `λ⁰∈X_1(T)={0}`, since `α/2∉X`. Riche's lectures state both theorems for a connected reductive group and add the hypothesis only for the decomposition (`riche` lines 1287–1293 and 8270–8278, his Theorems 2.12 of Chapter 1 and 2.2 of the chapter on Frobenius kernels).

The smallest change: let `G` be any split connected reductive group in the opening sentence, and move "whose derived group is simply connected" to the sentence it already motivates ("Since the derived group is simply connected, … every `λ∈X⁺` is `λ⁰+p^rμ`"). The first three items then hold as written for `λ⁰∈X_r(T)`, `μ∈X⁺`; the fourth describes `L(λ)|_(G_r)` for the weights of that form, and for every dominant `λ` when the derived group is simply connected. The `PGL₂`, `p=2` weight `α` would serve as the negative-control Check.

## C01 — The two citations of Jantzen's Part I in §10E name whole chapters

"(Jantzen 2003, Part I, §§8–9)" for `G_r`-modules as `Dist(G_r)`-modules (line 7131) and "(Jantzen 2003, Part I, §9)" for the twist equivalence (lines 7140–7141) send a reader to two chapters of some sixty pages. The rest of the README cites Part I by section and page of the 1985 preprint, which is the text listed in the References. There the facts used are: a finite group scheme's modules are the modules of the dual of its coordinate algebra (§8.6), that dual is `Dist` exactly for infinitesimal groups (§8.4), `G_r` is infinitesimal (§9.6(1)), `G/G_r ≅ G` for a group defined over `𝔽_p` (the Remark closing §9.5), and the twist of a representation (§9.9). Citing those, in the preprint's numbering as elsewhere, or the corresponding numbers of the 2003 edition if a copy is at hand, would let a reader find each step. The section numbers of chapter 9 may differ between the two versions, so the version should be named.

## N01 — `## Downstream consumers` does not name the roadmap §10E was added for

HeisenbergKacMoodyCategorification §6.3 takes §10E on its *Needs:* line; a sentence for it in the consumers list (with §§9C, 10A, 10B and 10D, which its §§6.2–6.3 also take) would let a reader of this roadmap see who uses the new section. Offered, not required.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Existence of `λ=λ⁰+p^rμ` (derived group simply connected) | `SL₂` `p=2`, `λ=3`; `GL_n` `det^(p^r)`; torus; `PGL₂` `p=2`, `λ=α` | `3=1+2·1`; `(λ⁰,μ)=(0,(1,…,1))` or `(p^r(1,…,1),0)`; any split; `α/2∉X`, none | holds with the hypothesis, fails without; non-uniqueness is by `p^rν`, `ν⊥` coroots | none |
| Twist: `M↦M^[r]` an equivalence onto `G_r`-trivial modules, inverse `r`-fold contraction | `𝔾_m` weight 1, `p=3`; 10A.1's Check | twist has weight 3; `μ₀=binom(H−1,2)` acts by `binom(2,2)=1`, contracts back to weight 1 | holds; `G_r`-trivial ⇒ weights in `p^rX` ⇒ `μ₀M=M` | R01 (generality) |
| Curtis: `L(λ)` simple over `G_r`, `End=k`, `λ∈X_r(T)` | `SL₂` `p=2`: `L(1)=k²` over `G_1`; torus; `PGL₂` `p=3`, `λ=α`; nonclosed `k` | `E,F` join the two lines; `X_r=X`, lines; adjoint of `sl₂`, simple at `p=3`; `End⊗k̄=k̄` so `dim=1` | holds; descent as stated | R01 (generality) |
| Steinberg: `L(λ⁰+p^rμ)≅L(λ⁰)⊗L(μ)^[r]` and its route | `SL₂` `p=2`: `L(3)`; `p=3`: `L(5)=L(2)⊗L(1)^[1]`; rank 0 | dim `2·2=4=(1+1)(1+1)`; `3·2=6=(2+1)(1+1)`; `k=k⊗k` | holds; `Hom_(G_r)(L,L⊗V)=End_(G_r)(L)⊗V=V` uses `End=k` | R01 (generality) |
| Iteration `L(λ)≅⊗_j L(λ^j)^[j]` | `SL₂` `p=2`, `λ=5=1+0·2+1·4` | `L(1)⊗L(0)^[1]⊗L(1)^[2]`, dim 4 `=(2)(1)(2)` | holds; `(A⊗B)^[1]=A^[1]⊗B^[1]` | none |
| Restriction: `dim L(μ)` copies of `L(λ⁰)`; simple iff `⟨μ,α^∨⟩=0` for all simple `α` | `SL₂` `p=2`: `L(2)`, `L(3)`; `GL_n`, `det^(p^r)` | 2 trivial lines; 2 copies of `L(1)`; 1 copy, `μ=(1,…,1)≠0`, `⟨μ,α^∨⟩=0` | holds in both directions | none |
| Check 1 (`SL₂`, `p=2`) | weights of `L(1)^[1]`; digits of 3 | `±2`; `n₀=n₁=1`, product 4, agrees with 10C | true | none |
| Check 2 (`GL_n`) | `n=1`, `p=2`, `r=1` | `t²=(t)^[1]`, `G_1=μ₂` acts by `t²=1` | true; shows `μ≠0` with simple restriction | none |
| *Needs:* of 10E | each item against the text | Layer 1 comodules; 9C: Frobenius map, `Dist(G_r)` of dimension `p^(r dim G)`; 10A weights; 10A.1 contraction with `(F*N)^φ≃N`; 10B `L(λ)`, absolute simplicity, `End_G=k` | every input stated where cited; no later section used | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 10E | no other roadmap (its *Needs:* line names Layer 1 and §§9C, 10A, 10A.1, 10B of this roadmap) | — | — | each of the five read at this head |

- Earlier review: the previous report on this folder read another pull request and was an acceptance with no finding; nothing to repair here. Its two remarks on untouched text (an undeclared Tau Ceti name in §9B, "LieHighestWeight Layers 3–4" in the Layer 9 text) lie outside this change and are not repeated.
- Source locators checked against the text: 5 in `jantzen` (the 1985 preprint of Part I: §8.4 line 4501, §8.6 line 4535, Remark of §9.5 line 5259, §9.6(1) line 5269, §9.9 line 5387); the attributions of Part II 3.15 and 3.16 cross-checked in `riche` (lines 1290–1291 and 8268–8269). Seeded sample: none of the 15 sampled sections lies in or is affected by the change.
- Duplication: Steinberg's tensor product theorem, Curtis's theorem and Frobenius twists of rational modules are stated in no roadmap on `main` (ModularSchurWeyl mentions `L(p)` as a twist in a Check only) and in no other open pull request; the pinned Mathlib and Tau Ceti have no Frobenius kernel or twist of comodules (the hits for "Frobenius" are Frobenius groups and elliptic-curve isogenies).
- Record kept: 46 insertions, no deletion; 27 layers at the base and the head; §10E follows 10D at the same heading level, before the layer's Examples and Dependencies; no existing id, heading or list line changes. Layer 10's Dependencies paragraph ("Layers 1, 4, 6, 7 and 9; …") already covers §10E's needs.
- Automatic checks: all passed at this head. Rerun here: `depcheck: 168 roadmaps, 953 edges, 0 problem(s)`; `sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD block)`. Outside the folder the pull request changes only the six roadmap folders it names as its own and its fingerprint record; no unit of this folder changes fingerprint.
- Elaboration of the unchanged `Suggested.lean` with `lake env lean`: 15 `sorry` warnings, no error, no other warning. Layer 10 has no signature there (its module docstring names Layer 10 among the layers not statable at the pins), so §10E owes no declaration.
- Other open pull requests changing this README: trial merges with the two that conflict show the same conflicts against `main` itself (3 and 6 hunks), none in lines 7124–7169; the others merge cleanly. No id cited or dropped is affected; no second adder of 10E.
- The description against the head: its three sentences on ReductiveGroups hold (§10E's content and locators II.3.15 and II.3.17; HeisenbergKacMoodyCategorification §6.3 cites §10E on its *Needs:* line; no fingerprint of this folder changes). `metadata.toml` has `core = true`.
- Filed text: none found.

Downstream use: HeisenbergKacMoodyCategorification §6.3's "for every dominant `λ` the restriction of `L(λ)` to `G_r` is completely reducible, … `dim L(μ)` copies" for `GL_n`, 4 clauses: `G_r` and `Dist(G_r)` → §9C; `L(λ)` and `End=k` → §10B; restricted simples stay simple → §10E (Curtis); `λ=λ⁰+p^rμ` and the copies → §10E (existence for simply connected derived group, Steinberg, restriction).

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, ReductiveGroupsPartIII, FiniteReductiveGroups; none states Frobenius kernels of split groups, twists or Steinberg's tensor product theorem; nothing shared.

Source independence: changed passages only. 8 passages compared with 2 sources (the opening paragraph, the four items, the *Needs:* line and the two Checks, against `riche` Chapter 1 §2.4 and the Frobenius-kernel chapter §2.1, and `jantzen` §§8.4–8.6 and 9.5–9.9): none shares wording beyond the formulas `X_r(T)` and `L(λ⁰)⊗L(μ)^[r]`. The change adds four locators, all to Jantzen's book; Part II of it could not be read. Contents not compared, since no layer is added, removed or reordered.

Research link: §10E is Curtis's theorem and Steinberg's tensor product theorem for simple modules of split reductive groups in characteristic p (Jantzen 2003, Part II, 3.15–3.17; Riche's lectures, Theorems 2.12 and 2.2), used by Brundan–Savage–Webster's Heisenberg action on modules of Frobenius kernels through HeisenbergKacMoodyCategorification §6.3. This rests on the README, that roadmap's §6.3 and `riche`.

Scope: mainstream mathematics — §10E states Curtis's and Steinberg's theorems, in J. C. Jantzen, Representations of Algebraic Groups, 2nd ed., Mathematical Surveys and Monographs 107, American Mathematical Society, 2003; venue read in the bibliography of Riche's lectures, not in a copy of the book. Not the contributor's own statements.

## Filed text

Filed text: none found.

## Not verifiable

- Jantzen 2003, Part II, 3.15–3.17 (Curtis's theorem and Steinberg's tensor product theorem): no legal copy of the second edition was read; Riche's lectures attribute the two theorems to Propositions II.3.15 and II.3.16 of it, and the statements were checked mathematically.
- Jantzen 2003, Part I, chapters 8–9 in the second edition's own numbering: read only in the 1985 preprint of Part I, whose chapters 8 and 9 carry the facts cited.

## Source issues

- none

## For the human reviewers

- none
