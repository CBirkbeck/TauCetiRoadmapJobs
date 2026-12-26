# Review of QuantumEnvelopingAlgebras (pull request #8083 at 95c17b0)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `72cb527`. I recomputed the four new module relations of the presentation in 5.3 inside `dot U`, checked that the enlarged list presents `R dot U` (spanning by the straightened products, then the triangular decomposition), checked that the source's left-module condition alone leaves `1_λFᵢFⱼ` undetermined in rank at least 2 and suffices in rank 1, read McGerty2006 Lemma 2.2 and the other McGerty2006 locators of 5.3, and looked at the sign comparison, the Frobenius bullets and the roadmaps on main that cite 5.3. Accepted with no finding; the earlier review of this head had none to repair. There are two small corrections (one about untouched text) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The presentation in 5.3 relies on the generators being `R`-bilinear in `(u⁺, u⁻)`, which the text does not say

The changed sentence concludes "so that every relation of the integral halves holds" (`TauCetiRoadmap/QuantumEnvelopingAlgebras/README.md`, line 966). The new relations give `(Eᵢ₁^(n₁)1_μ₁)⋯(Eᵢₖ^(nₖ)1_λ) = (Eᵢ₁^(n₁)⋯Eᵢₖ^(nₖ))1_λ`, where the right side is the generator indexed by the product taken in `R U^+`. A linear relation of `R U^+` (a Serre relation, say) passes to the presented algebra only if `(u + u′)1_λu⁻ = u1_λu⁻ + u′1_λu⁻` and `(ru)1_λu⁻ = r(u1_λu⁻)`, and likewise in `u⁻`. None of the listed relations gives this: read as a bare set of symbols, `(2Eᵢ)1_λ` and `2(Eᵢ1_λ)` are unrelated. The source leaves it implicit as well. One clause at the generators (line 958) would settle it, for example: "generators `u⁺1_λu⁻`, `u⁻1_λu⁺`, `R`-bilinear in `(u⁺, u⁻)`".

## C02 — Untouched text: the README cites sources by line numbers of a text extraction, which a reader holding the paper cannot find

This concerns `TauCetiRoadmap/QuantumEnvelopingAlgebras/README.md` in 64 lines, among them the sentence just before the changed lines of 5.3 (line 957, "McGerty2006 Lemma 2.2 (line 161, …)") and "Theorem 2.6, line 208" at line 978. In the arXiv version of McGerty2006, Lemma 2.2 is on p. 4, Theorem 2.6 on p. 5, Theorem 2.9, Remark 2.10 and Lemma 2.11 on p. 6, and Lusztig's two conditions on p. 7. A separate pull request could replace each `line N` by the theorem number or the printed page; this pull request did not write those lines and need not touch them.

## N01 — The witness for the parenthetical of 5.3 would make a negative-control Check

The parenthetical at lines 967–969 says the left-module condition does not relate `1_λFᵢFⱼ` to products of the `Fᵢ1_μ`, `Fⱼ1_μ`, without an instance. One is available in `A₁ × A₁` or `A₂`: with `T` the projection of `R U^-` that kills the degree `−(α₁+α₂)`, the assignment `u⁺1_λu⁻ ↦ u⁺1_λT(u⁻)`, `u⁻1_λu⁺ ↦ u⁻1_λu⁺` respects the shorter list and fails `1_λ(F₁F₂) = (1_λF₁)(1_(λ+α₁)F₂)`. A bullet under the **Checks** of 5.3 would keep it in the roadmap.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.3 new: `(uEᵢ^(n))1_λ = (u1_(λ+nαᵢ))(Eᵢ^(n)1_λ)` | `A₁`, `u = E`, `n = 1`; `n = 0`; wrong shift `1_λ` | both sides `E²1_λ` since `E1_λ = 1_(λ+α)E1_λ`; `n = 0`: `(u1_λ)(1_λ) = u1_λ`; with `1_λ` for `1_(λ+nα)` right side is `0` | holds; shift forced | none |
| 5.3 new: `1_λ(Eᵢ^(n)u) = (1_λEᵢ^(n))(1_(λ−nαᵢ)u)` | `A₁`, `u = E`, `n = 1` | `1_λE = E1_(λ−α)`; left `E²1_(λ−2α)`, right `E1_(λ−α)·E1_(λ−2α) = E²1_(λ−2α)` | holds | none |
| 5.3 new: `F` analogues with `−nαᵢ` for `nαᵢ` | `A₁`, `n = 1` | `(uF)1_λ = (u1_(λ−α))(F1_λ)`; `1_λ(Fu) = (1_λF)(1_(λ+α)u)`; both consistent with `F1_λ = 1_(λ−α)F1_λ` | holds | none |
| 5.3 parenthetical: left-module condition does not determine `1_λFᵢFⱼ` | `A₁ × A₁`, `A₂`, `T` killing degree `−(α₁+α₂)` | every relation of the shorter list holds for the images (`T` fixes `1`, `Fⱼ^(b)`); `1_λF₁F₂ ↦ 0`, `F₁F₂1_μ ↦ F₁F₂1_μ ≠ 0` | claim true | none |
| 5.3 parenthetical: "rank at least 2" | `A₁` | `R U^-` is spanned by `F^(b)`; the `i = j` relation at `a = 0` gives `1_λF^(b) = F^(b)1_(λ+bα)`; nothing missing | restriction right | none |
| 5.3: the enlarged list presents `R dot U` | general argument; `a` or `b = 0` in the commutation relations | `E^(a)1_λ = 1_(λ+aα)E^(a)` identifies the two families; products straighten to `Σ u⁻1_λu⁺`; `⊕_λ R U^- ⊗ R U^+ → P → R dot U` composite bijective | presentation, given bilinearity | C01 |
| 5.3 sign comparison (affected): `Ψ` and the module relations | `A₁`, `d = 1`, `E^(2)1_λ` | `Ψ(E1_(λ+α))Ψ(E1_λ) = (−1)^(2⟨λ,h⟩+2)E²1_λ`; `[2]_(−v) = −[2]_v`, so `Ψ(E^(2)1_λ) = −E^(2)1_λ = (−1)^(2⟨λ,h⟩+1)E^(2)1_λ` | consistent with the stated formula | none |
| 5.3 (affected): `Fr` respects the new relation `(uEᵢ^(n))1_λ = (u1_(λ+nαᵢ))(Eᵢ^(n)1_λ)` | `λ ∉ X*`; `λ ∈ X*` with `ℓᵢ ∤ n` | `λ ∉ X*`: both sides `0`; `ℓᵢ ∤ n`: right `Fr(u1)·0 = 0`, left `0` since the half Frobenius is multiplicative and kills `Eᵢ^(n)` | consistent | none |
| QuantumGroupsAtRootsOfUnity §1.7 bullet: relations among idempotents of one coset involve only `αᵢ`, `⟨λ,hᵢ⟩` | the four new relations | weight shifts are `±nαᵢ` only; no pairing other than through the old Gaussian | consumer unaffected | none |
| Fingerprint of 5.3 recorded `strengthened` | text at the merge base and at the head | the head requires four further relation families and the presentation theorem for the larger list | kind correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | no other roadmap | — | — | its `*Needs:*` line (5.1, 3.2, 0.3; McGerty2006 §2) is unchanged and the change adds no citation |

- Source locators checked against the text: McGerty2006 construction of `dot U` and `dot U_A` (pp. 3–4), Lemma 2.2 with its five relations (p. 4, McGerty2006 line 161–169), Theorem 2.6 (p. 5, line 208), Theorem 2.9 and Remark 2.10 (p. 6, lines 288, 292), Lemma 2.11 (p. 6, line 307), Lusztig's conditions (pp. 6–7, lines 332–339): 7 locators.
- Library declarations opened: none needed; the change touches no Lean. `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else; no `set_option`.
- Cross-roadmap citations resolved: the citations of 5.3 on main in QuantumGroupsAtRootsOfUnity (lines 54, 405, 421, 433, 928, 1281, 1289, 1762), ReductiveGroups (line 7687) and SpidersAndWebs (lines 465, 487, 646); none depends on the shorter list.
- Automatic checks: all passed at this head. Dependency check: "depcheck: 157 roadmaps, 813 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 72cb527babd6".
- README at the merge base against the head: no heading, layer or item removed, renumbered or retitled; nothing changed outside the folder but the pull request's own fingerprint record; `metadata.toml` has `core = true`.
- Overlap check: read KacMoodyPartII, QuantumGroupsAtRootsOfUnity, GenericQuantumGroupTensorCategories; the modified form and its presentation are owned here (5.3) and only cited by the others; nothing shared. The two other open pull requests that change this roadmap merge cleanly with this one.
- Downstream use: the presentation of `R dot U` in 5.3, 6 clauses: `A`-algebra `R` → 5.3; `R U^±` → 3.2; idempotents and freeness of `dot U_A` → 5.3; Gaussians → 0.3; commutation relations → 5.3 (McGerty2006 Lemma 2.2); module relations on both sides → 5.3 (this change).
- Filed text: none found.

Source independence: changed passages only: 2 passages (the new relations, the parenthetical) compared with 1 source, McGerty2006 Lemma 2.2; nothing shared beyond the source's own six-word condition, attributed to it; largest share McGerty2006, 22 of 104 source-key mentions; arrangement not compared (no layer added, removed or reordered).

Research link: 5.3 is Lusztig's quantum Frobenius for the modified form (Lusztig 1993, Chapter 35), rebuilt in the nondivisible case by McGerty (2010) through Hall algebras and extended on the halves to all roots of unity by Lentner (2014); QuantumGroupsAtRootsOfUnity uses its sign comparison. Rests on the README's statement of purpose and McGerty2006 §2.

Scope: mainstream mathematics — the change corrects 5.3 and adds no target. Headline sources: McGerty, Duke Math. J. 154 (2010), verified in the Project Euclid listing; Lusztig, J. Amer. Math. Soc. 3 (1990), and Andersen–Polo–Wen, Invent. Math. 104 (1991), verified on the scans' headers; Lusztig, Birkhäuser 1993, as the README gives it.

## Filed text

Filed text: none found.

## Not verifiable

- Lusztig1993 §§23.2, 31.1.3, 33.2 and Theorem 35.1.9 are recorded as uncertified, so whether Lusztig's own presentation lists the two-sided relations was not checked.
- McGerty2006 was read in its arXiv version; its numbering was not compared with the Duke version.

## Source issues

- **Gap** in McGerty2006 at Lemma 2.2, p. 4: the source says the last relation is that the algebra is a left module over the two halves; it should also relate `1_λu` to products of generators on the right, and state bilinearity of the generators; affects a stated result.
- **Misprint** in McGerty2006 at Lemma 2.2, p. 4, second and third relations: the source says the second generator on the left carries the index `j`; it should be `i`, as on the right; affects nothing.
- **Misprint** in McGerty2006 at Lemma 2.2, p. 4, third relation: the source says exponents `a − t` on `E` and `b − t` on `F` on the right; it should be `b − t` on `E` and `a − t` on `F`; affects nothing.
- **Misprint** in McGerty2006 at §2, before Theorem 2.9, p. 6: the source says a cycle is a closed sequence with `p ≥ 3`; it should require `p` odd, since `i, j, i, j` closes for any edge; affects nothing.

## For the human reviewers

- none
