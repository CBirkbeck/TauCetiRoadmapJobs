# Review of QuantumEnvelopingAlgebras (pull request #8083 at 95c17b0)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `72cb527`. I checked the new module relations of the presentation in 5.3 in `dot U`, the claim that the source's left-module condition is too weak, and that the new list does present `R dot U`. I also checked the locators of 5.3 in McGerty2006, the consumers of 5.3 on main, the fingerprint record and the automatic checks. Accepted, with no finding: the change corrects a list of relations that, as it stood, did not present the algebra in rank at least 2. There is one small correction, about untouched text, and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — Untouched text: the README cites its sources by line numbers of a text extraction, which a reader holding the paper cannot find

This concerns `TauCetiRoadmap/QuantumEnvelopingAlgebras/README.md` throughout (53 lines). An example is the sentence just before the changed lines of 5.3, line 957: "McGerty2006 Lemma 2.2 (line 161, after Lusztig1993 §31.1.3)". Other examples are "Theorem 2.6, line 208" at line 978 and the reference list's "Definition 2.4 (line 176)". A reader with the arXiv or Duke version has no line numbers to go by. In the arXiv version (v4), Lemma 2.2 is on p. 4, Theorem 2.6 on p. 5, Theorem 2.9, Remark 2.10 and Lemma 2.11 on p. 6, and Lusztig's two conditions on p. 7. A separate pull request could replace each `line N` with the theorem number or printed page. This pull request did not write these lines and need not touch them.

## N01 — The witness that the source's left-module condition is too weak would make a useful negative-control Check in 5.3

The parenthetical at lines 967–969 says that the left-module condition leaves `1_λFᵢFⱼ` unrelated, but gives no instance. The pull request's description has one. In `A₂`, let `T` be the linear map that kills the degree `−(α₁+α₂)` of `R U^-` and is the identity elsewhere. Sending each `u⁺1_λu⁻` to `u⁺1_λT(u⁻)` respects every relation of the old list but not `1_λ(F₁F₂) = (1_λF₁)(1_(λ+α₁)F₂)`. Adding this as a bullet under 5.3's **Checks** would keep the witness in the roadmap.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.3, new: `(uEᵢ^(n))1_λ = (u1_(λ+nαᵢ))(Eᵢ^(n)1_λ)` | `A₁`, `u = E`, `n = 1`; `n = 0` | `E²1_λ` on both sides, since `E1_λ = 1_(λ+α)E1_λ`; with `1_λ` in place of `1_(λ+nα)` the right side is `0`; at `n = 0` it reduces to `(u1_λ)(1_λ)` | holds; the shift is forced | none |
| 5.3, new: `1_λ(Eᵢ^(n)u) = (1_λEᵢ^(n))(1_(λ−nαᵢ)u)` | `A₁`, `u = E`, `n = 1` | `1_λE = E1_(λ−α)`; both sides `E²1_(λ−2α)` | holds | none |
| 5.3, new: the `F` analogues, `−nαᵢ` for `nαᵢ` | `A₁`, `n = 1` | `F1_λ = 1_(λ−α)F1_λ` and `1_λF = F1_(λ+α)`, giving `(uF)1_λ = (u1_(λ−α))(F1_λ)` and `1_λ(Fu) = (1_λF)(1_(λ+α)u)` | holds | none |
| 5.3, parenthetical: the left-module condition does not relate `1_λFᵢFⱼ` to products of the `Fᵢ1_μ`, `Fⱼ1_μ` | `A₂` and `A₁ × A₁`, with `T` killing degree `−(α₁+α₂)` | the assignment fixes every `Eᵢ^(n)1_λ` and `Fᵢ^(n)1_λ` and satisfies every old relation, but sends `1_λF₁F₂` (nonzero, `f_A` free) to `0` | claim true | none |
| 5.3, parenthetical: "rank at least 2" | `A₁` | `R U^-` is spanned by the `F^(b)`; the old commutation relation at `a = 0` gives `1_λF^(b) = F^(b)1_(λ+bα)`, so the old list suffices | the restriction is right | none |
| 5.3: the new list presents `R dot U` ("every relation of the integral halves holds") | spanning argument; `A₁ × A₁` at `ζ = i` (the Check at line 1040) | each generator rewrites as a product of `Eᵢ^(n)1_μ`, `Fᵢ^(n)1_μ`, which reduces to a sum of `u⁺1_λu⁻`; `F₁^(2)F₂^(2)1_λ = F₂^(2)F₁^(2)1_λ` holds although `[2]_i = 0` | presentation | none |
| 5.3 sign comparison (affected): `Ψ` respects the module relations | `A₁`, `d = 1`, `E^(2)1_λ` | `Ψ(E1_(λ+α))Ψ(E1_λ) = (−1)^(2⟨λ,h⟩+2)E²1_λ = E²1_λ`; `[2]_(−v) = −[2]_v` gives `Ψ(E^(2)1_λ) = −E^(2)1_λ`, as the formula `(−1)^(2⟨λ,h⟩+1)` says | consistent | none |
| 5.1 reduction: the presentations involve `v` only through `vᵢ` | the new relations | none of them contains `v` | still true | none |
| QuantumGroupsAtRootsOfUnity §1.7: the relations of 5.3 among the idempotents of one coset involve only the `αᵢ` and `⟨λ, hᵢ⟩` | the new relations | weight shifts `±nαᵢ` only | consumer unaffected | none |
| Fingerprint of 5.3: recorded `strengthened` | old and new text | the old list was not a presentation; the new one requires the module relations and the presentation theorem for the larger list, so earlier completion must not carry over | correct kind | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | no other roadmap | — | — | its *Needs:* line cites 5.1, 3.2, 0.3 and McGerty2006 §2 only; the change adds no citation |

- Source locators checked against the text: McGerty2006 §2 construction of `dot U` (pp. 3–4), Lemma 2.2 with its last relation (p. 4), Theorem 2.6 (p. 5), Theorem 2.9, Remark 2.10, Lemma 2.11 (p. 6), Lusztig's conditions (pp. 6–7); Lentner2014 §6 opening (its citation of Lusztig1993 Theorem 35.1.9): 8 locators.
- Library declarations opened: none needed (the change touches no Lean); `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else.
- Cross-roadmap citations resolved: the consumers of 5.3 on main, QuantumGroupsAtRootsOfUnity §§1.6, 1.7 and its use near line 1281, KacMoodyPartII (lines 1050, 1152, 1588), SpidersAndWebs; none is broken by the new relations.
- Automatic checks: all passed at this head. Dependency check: "depcheck: 87 roadmaps, 350 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 72cb527babd6".
- Layers and items at the merge base against the head: no heading, layer or item removed or renumbered; other open pull requests changing this roadmap touch 3.2 and 5.4 only, not 5.3's presentation.
- Overlap check: read QuantumGroupsAtRootsOfUnity, KacMoodyPartII, KacMoody; the modified form and its presentation are owned here (5.3) and only cited by the first two; nothing else is shared.
- Downstream use: the presentation of `R dot U` in 5.3, 6 clauses: `A`-algebra `R` → 5.3; `R U^±` → 3.2; idempotents `1_λ` and freeness of `dot U_A` → 5.3; Gaussians `[·]ᵢ` → 0.3; commutation relations → 5.3 (McGerty2006 Lemma 2.2); module relations on both sides → 5.3 (this change).
- Filed text: none found.

Source independence: changed passages only: 2 passages (the new relations, the parenthetical) compared with McGerty2006 Lemma 2.2; shared at most six words, the source's own condition, attributed and forced by the mathematics; largest share McGerty2006, 22 of 105 source-key mentions; arrangement not compared (no layer added, removed or reordered).

Research link: 5.3 is Lusztig's quantum Frobenius for the modified form (Lusztig 1993, Chapter 35), rebuilt for the nondivisible case by McGerty (2010) through Hall algebras and extended to all roots of unity on the halves by Lentner (2014); QuantumGroupsAtRootsOfUnity uses its sign comparison. This rests on the README's statement of purpose and McGerty2006 §2.

Scope: mainstream mathematics — the change corrects 5.3 and adds no target. Headline sources: McGerty, Duke Math. J. 154 (2010), verified in the Project Euclid listing; Lusztig, J. Amer. Math. Soc. 3 (1990), and Andersen–Polo–Wen, Invent. Math. 104 (1991), verified on the scans' headers; Lusztig, Birkhäuser 1993, as the README gives it.

## Filed text

Filed text: none found.

## Not verifiable

- Lusztig1993 §23.2, §31.1.3, §33.2 and Theorem 35.1.9 are recorded as uncertified, with no legal copy, so I could not check whether Lusztig's own presentation includes the two-sided relations.
- Lentner2014's journal publication could not be confirmed; I read arXiv 1406.0865.
- McGerty2006 was read in its arXiv version (v4); I did not compare the numbering of the Duke version.

## Source issues

- **Gap** in McGerty2006 at Lemma 2.2, p. 4: the last relation asks only that `R dot U` be a left module over `R U^+` and `R U^-`; it should also tie `1_λu` to products on the right, since otherwise a degree-killing map gives a non-identity endomorphism in rank ≥ 2; affects a stated result.
- **Misprint** in McGerty2006 at Lemma 2.2, p. 4, second and third relations: the left sides carry the index `j` on the second generator; both relations are for a single index `i`; affects nothing.
- **Misprint** in McGerty2006 at Lemma 2.2, p. 4, third relation: the right side has exponents `a − t` on `E` and `b − t` on `F`; it should be `b − t` on `E` and `a − t` on `F` for the weights to match; affects nothing.
- **Misprint** in McGerty2006 at §2, before Theorem 2.9, p. 6: the definition of a datum without odd cycles asks for `p ≥ 3`; it should ask for `p` odd, since `i, j, i, j, i` gives `p = 4` for any edge; affects nothing.
- **Misprint** in McGerty2006 at Remark 2.10, p. 6: it excepts affine `A_n` with `n` odd; with the usual `n + 1` nodes, the diagram has an odd cycle when `n` is even; affects nothing.

## For the human reviewers

- none
