# Review of SmoothRepresentationsOfLocalGroups (pull request #9115 at a2a5ef8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `f810aee`. The change replaces the stated gap in §SR.1.5 (the centre of the Iwahori–Hecke algebra over rings other than ℂ[v,v⁻¹]) by a new target, *iwahori-hecke-centre-coefficients*, with a complete proof; the statement, every step of the proof, the claim for the second embedding θ' and the three Checks were recomputed and hold. Accepted: no findings, two small corrections (the new target has no source locator; one step of the proof for θ' is abbreviated) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The new target cites no source, although the references already hold one that states it

A reader cannot see that the statement is the classical theorem of Bernstein and not a result of this text; every other target of §SR.1.5 has a locator at its claim. In *iwahori-hecke-centre-coefficients* (line 1250) the statement and the proof stand without a citation. [HKP], already in the references, states it: §3.2 recalls Bernstein's theorem that the orbit sums `z_μ` are a ℤ[v,v⁻¹]-basis of the centre of the generic algebra, Lemma 2.3.1 proves the centre over ℂ, §7.5 the generic case, and Lemma 3.2.1 that the Kazhdan–Lusztig involution fixes each `z_μ`, which is the sentence on the two embeddings (it gives `θ'(z_μ) = θ(z_μ)`, more than the equality of images). A parenthesis with these locators at the statement would do; the proof given here is by a different route (leading terms, not intertwiners) and stays as it is.

## C02 — For θ' the basis fact does not follow from the involution alone

In the proof (line 1261) "For θ' both facts follow from those for θ by the involution". The involution sends `T_w` to `(T_{w⁻¹})⁻¹`, so it turns the first fact into: the elements `(T_{w⁻¹})⁻¹`, w ∈ W, are a basis of H over θ'(A[X]). To have the basis `T_w` that the proof then uses, one more sentence is needed: in the finite Hecke algebra `(T_{w⁻¹})⁻¹ = q^{−ℓ(w)} T_w +` a combination of `T_{w'}` with `ℓ(w') < ℓ(w)`, a triangular change of basis with unit diagonal entries. The relation is as stated: applying the involution to the Bernstein relation and using `T_s⁻¹ = q⁻¹(T_s − (q − 1))` gives `T_s θ'_λ − θ'_{s(λ)} T_s = (q − 1)(θ'_λ − θ'_{s(λ)})/(1 − θ'_{α^∨})`. The same sentence would say that the two facts are obtained in the generic algebra and then specialised, since the involution does not exist over A.

## N01 — Subscripts in TeX form outside code spans

In the proof and the Checks of the new target (lines 1264, 1270, 1275, 1276) `a_{w'}`, `θ_{κ+μ}`, `θ_{(1,0)}` and `θ_{(0,1)}` stand in running text; the README's convention puts such expressions in code spans, as the neighbouring formulas of the same paragraph are.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| *iwahori-hecke-centre-coefficients*: centre of H(G, I; A) is θ(A[X]^W), A ∋ q^{±1/2} | G = T; GL₂; A = 0; q = 1 in A; residue characteristic 2 | T: H = A[X], W = 1, centre A[X]. GL₂: θ₁₀+θ₀₁ commutes with T_s, θ₁₀ does not. A = 0: both sides 0. q = 1: A[X ⋊ W], centre A[X]^W | holds | none |
| Proof, induction step `T_w θ_ν = θ_{w(ν)} T_w +` lower | w = s w', ℓ(w) = ℓ(w') + 1 | `T_s T_{w''}` is `T_{sw''}` or `(q−1)T_{w''} + q T_{sw''}`, all of length < ℓ(w); leading coefficient `θ_{sw'(ν)}` | holds | none |
| Proof, coefficient comparison at a longest w | z = Σ a_w T_w central | left: `a_w θ_{w(ν)}` (other w of the same length contribute only below); right: `θ_ν a_w`; so `a_w(θ_μ − 1) = 0` | holds | none |
| Proof, `a(θ_μ − 1) = 0 ⇒ a = 0` for μ ≠ 0 | X = ℤ^n ordered with μ > 0; X = ℤ/2, 2 = 0 in A | free X: top term `c·θ_{κ+μ}` of `a·θ_μ` is not cancelled. ℤ/2: `(θ₁ − 1)² = 2 − 2θ₁ = 0`, so the step fails with torsion | holds; negative control is correct | none |
| Proof, `s(z) = z` and the converse | z ∈ A[X], basis T_1, T_s over A[X] | `z T_s` has coefficients (0, z); `T_s z = s(z) T_s + b` has (b, s(z)); so s(z) = z, b = 0. Converse: b = (q−1)(a − s(a))/(1 − θ_{−α^∨}) = 0 | holds | none |
| Free on orbit sums; formation commutes with A → A' | A = ℤ[q^{±1/2}] → 𝔽_ℓ-algebra | A[X]^W is the invariants of a permutation module, free on orbits over every A; `A[X]^W ⊗ A' = A'[X]^W` | holds | none |
| Second embedding θ' and equality of the two images | λ dominant; relation for s = s_α | involution: `v^{−ℓ}T_λ ↦ v^{ℓ}(T_{−λ})⁻¹ = θ'_λ`; relation gets `−x/(1−x) = 1/(1−x⁻¹)`, x = θ'_{−α^∨}: denominator `1 − θ'_{α^∨}`. Centre is stable under a ring automorphism | holds (C02 for the basis step) | none |
| Check GL₂: `T_s θ_{(1,0)} − θ_{(0,1)} T_s = (q − 1) θ_{(1,0)}` | α^∨ = (1,−1) | `θ₁₀ − θ₀₁ = θ₁₀(1 − θ_{−α^∨})`, so the right side is (q−1)θ₁₀; sum: (q−1)θ₁₀ − (q−1)θ₁₀ = 0 | holds | none |
| *iwahori-hecke-centre*, changed sentence ("the next target gives a direct argument for every commutative ring that contains q^{±1/2}") | the next target | its hypothesis is exactly A commutative, A ∋ q^{±1/2}, G split | agrees | none |
| NearbyCyclesAndCentralSheaves §6.1, the consumer of the new target | Λ algebraic over ℚ_ℓ; its θ_ν from `(T̃_{w⁻¹})⁻¹` | Λ ∋ q^{±1/2}; its normalisation is the embedding θ', which the target covers | the target states what is used | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.1.5 (*iwahori-hecke-centre-coefficients*) | no other roadmap; this roadmap's *bernstein-presentation* | yes | yes | the basis over A[X], the relation and the generic algebra with its specialisation are all clauses of that target |
| SR.1.5 | ReductiveGroupsPartII RG2.3, RG2.4 | yes: `## Layer RG2.3` and `## Layer RG2.4`, on main and at this head | yes | untouched lines of the section (the needs of *iwahori-matsumoto* and the layer's Dependencies), which the new target reaches through *bernstein-presentation*; RG2.3 gives the Iwahori subgroup (*parahoric-subgroup*), RG2.4 *iwahori-bruhat-decomposition*, *iwahori-factorization* and *double-coset-cardinalities*; this pull request only appends two units to RG2.4 and drops none |

- Previous findings: the earlier report on this folder read another pull request and raised none; nothing to repair.
- Source locators checked against the text: 4 in [HKP] (Lemma 2.1.1, hkp line 424; Lemma 2.3.1, hkp line 478; §3.2 and Lemma 3.2.1, hkp lines 496–516; §7.5, hkp line 1086). Venue of [HKP] read from its arXiv record: J. Ramanujan Math. Soc. 25 (2010), 113–145.
- Seeded sample: none of the 15 targets lies in the changed or affected passages.
- Record: no heading, layer or item of main is removed or retitled; three old lines of *iwahori-hecke-centre* change (the gap sentence), and the new target follows the layer's last unit, before Examples, in that unit's form. Fingerprint record: SR.1.5 `strengthened`, which is right (a new target).
- Automatic checks: dependency check `depcheck: 162 roadmaps, 851 edges, 0 problem(s)`, no UPWARD or CYCLE line; section check `sections: 0 finding(s)`; elaboration of `Suggested.lean` (unchanged): 12 `sorry` warnings, no error. One check of form failed, on TeX-style subscripts (N01).
- Headline theorems: the change adds none to `Suggested.lean`, and its docstring already names the Iwahori–Matsumoto and Bernstein presentations as not statable at the pins (no Iwahori convolution algebra with its double-coset basis); the new target needs the same carriers.
- Changes outside the folder: only the five other roadmap folders and the fingerprint record that belong to this pull request.
- Pull request text: its sentence on this folder ("the centre of the Iwahori–Hecke algebra over general coefficients (SmoothRepresentationsOfLocalGroups §SR.1.5)", moved "with proofs") is what the head has.
- Filed text: none found.

Overlap check: read LocalFactorsOfTwistsAndTypes (main), SmoothRepresentationsOfLocalGroupsPartII (main), LocallyAnalyticRepresentationsOfLocalGroups (main); nothing shared. A search of all roadmaps, on main and at the open heads, for the centre of the Iwahori–Hecke or affine Hecke algebra finds it stated only in §SR.1.5; AffineHeckePolynomialRepresentations consumes *iwahori-hecke-centre* and states no general-coefficient form.

Source independence: changed passages only; 3 passages (the statement, the proof, the sentence on the involution) compared with 1 source, [HKP] §§2–3 and 7.5, none shared: the proof here is by leading terms, [HKP]'s by intertwiners. [Lus89] could not be read. No layer added, removed or reordered, so contents not compared.

Research link: the new target is Bernstein's description of the centre of the Iwahori–Hecke algebra (Lusztig 1989; Haines–Kottwitz–Prasad 2010, §§2–3), which Gaitsgory's central sheaves (2001) categorify; NearbyCyclesAndCentralSheaves §6.1 uses it for that. Rests on [HKP], read, and on the READMEs' references.

Scope: mainstream mathematics — the one added target is Bernstein's theorem on the centre, stated in Haines–Kottwitz–Prasad, J. Ramanujan Math. Soc. 25 (2010), venue read from the arXiv record, and in Lusztig, J. Amer. Math. Soc. 2 (1989), per the README (text not readable). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Lus89] Proposition 3.11 and §3.12, p. 610, the locator of the untouched part of *iwahori-hecke-centre*: the publisher's archive refused the request (HTTP 403) and no other legal copy was looked for; the locator is unchanged by this pull request.

## Source issues

- none

## For the human reviewers

- none
