# Review of SLTypeTensorReconstruction (pull request #6789 at 17ce21f)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 19 lines changed since a9a79e2. The previous review had no findings; its three small corrections and one format note are taken up: §1.2 now names the channel of the idempotent `a` and renames it `p`, §4.1 writes the complementary idempotent as `1−p`, the module docstring of `Suggested.lean` places kernel and surjection in §1.4, and the description says that the roadmap is new. The renamed expression `(I−p)−κp` was recomputed and equals the `h` of the Conventions. Two small corrections remain, none blocking. The Kazhdan–Wenzl paper itself could still not be read, which is left to the human reviewers.

## C01 — §1.2 attributes to [PR] §8 a statement about the channel of `a` that the source does not make

§1.2 (lines 138–139) says that [PR] §8's first paragraph "writes `qa−(I−a)`, at its parameter `q=κ`, with `a` projecting to the exterior channel". The paragraph (printed p. 20) calls `a` only "a suitable idempotent" of `(X²,X²)` and does not say which summand it projects to; a reader who opens the source to confirm the channel finds nothing there. The reading is nevertheless the right one, and it can be derived: the same page sets `η_KW=η` for `Rep(S_μU(d))`, and the representation `η` of [PR] §3 (printed pp. 6–7) has eigenvalue `1` on `ψ_i⊗ψ_i` and `−q` on the antisymmetric vectors, so the element with those eigenvalues is `(I−a)−qa` with `a` the exterior projection. [J] Notation 5.1 and Lemma 5.2 do state the channel, as the README says.

The smallest change: "writes `qa−(I−a)` for 'a suitable idempotent' `a`, at its parameter `q=κ`; comparison with the representation `η` of [PR] §3, which has eigenvalue `−q` on the antisymmetric channel, shows that `a` is the exterior projection, as in [J] Notation 5.1 and Lemma 5.2".

## C02 — One line of the description still names the previous head

The description keeps "Author revision head: a9a79e21ca641d7913ab4f07e0c9cc69529a4981. Original-branch source readback matches all five revised files" above the paragraph for the present head, 17ce21f, which changes those five files again. The sentence "Suggested executable Lean and all pins are unchanged" also reads as a comparison with main, against which the pull request adds this roadmap's `Suggested.lean`; the closing paragraph says so correctly.

Text that would be right: drop the line on the earlier head, and write "No Lean declaration and no pin changes in this revision".

## Previous findings

The previous review (at a9a79e2) was an acceptance with no finding (no R-numbered item). Its remarks at this head:

- C01 — repaired: the docstring reads "To state §1.2's action and §1.4's root exclusion, kernel and surjection, §0.1 must first supply the SL_N marking".
- C02 — repaired: §1.2 reads "with `a` projecting to the exterior channel … Rename it p here. The negative `(I−p)−κp` satisfies [PR] §3's `h²=(1−κ)h+κ`"; §4.1 reads "exterior p, complementary `1−p`". The attribution of the channel to [PR] is C01 above.
- C03 — repaired: the description ends "Adds the new `SLTypeTensorReconstruction` roadmap (sixteen sections and two scalar sanity checks in `Suggested.lean`) and adds §0.3 to `GenericQuantumGroupTensorCategories`"; one stale line is C02 above.
- N01 — repaired: §1.4 reads "This section compares the supplied concrete commutant with the abstract category."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2 `(I−p)−κp` satisfies `h²=(1−κ)h+κ` and is the `h` of the Conventions | `p=0`, `p=1`; Conventions `h=1−(κ+1)p` | `p=0`: `1=(1−κ)+κ`; `p=1`: `κ²=(1−κ)(−κ)+κ`; `(I−p)−κp=1−(κ+1)p` | agree | none |
| 1.2 printed `qa−(I−a)` is a misprint against [PR] §3 | eigenvalues `κ`, `−1` in `x²=(1−κ)x+κ` | `κ²` against `2κ−κ²`: equal only at `κ=0,1` | misprint, as the README says | none |
| 1.2 channel of `a` | [PR] §3 `η(g₁)` on `ψ_i⊗ψ_i` and the block `i<j`; [J] Notation 5.1 | `1` on `ψ_i⊗ψ_i`; block `[[0,μ],[μ,1−q]]` has eigenvalues `1`, `−q`; [J]: `a` onto `X{1²}` | exterior reading forced; not stated in [PR] | C01 |
| 4.1 complementary `1−p` | `g=κ−(κ+1)p` | `g=κ(1−p)−p`: `κ` on the image of `1−p`, `−1` on that of `p` | consistent with Conventions | none |
| 1.4 concrete commutant consumed from the supplier | GenericQuantumGroupTensorCategories §0.3 at this head | still states the commutant, `ker η_n=⊕_(μ⊢n, length(μ)>N) Mat_(f^μ)(k)` and both mixed-Hom presentations for every field and infinite-order `q` | holds | none |

The rows for the untouched statements stand as in the previous review, of a9a79e2.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | TypeAHeckeAlgebras §1.1 | yes, main | yes | carrier with `T²=(q−q⁻¹)T+1`; line unchanged |
| 1.4 | TypeAHeckeAlgebras §§1.2–1.4, 2.2 | yes, main | yes | blocks, root-of-unity quotient, trace radicals; line unchanged |
| 1.4 | GenericQuantumGroupTensorCategories §0.3 | yes, this head | yes | commutant, kernel, mixed-Hom presentations, classical `q=1` comparison; §0.3 now itself consumes QuantumTypeAWebs §3.4 (on main) |
| 4.1 | SUTypeUnitaryReconstruction §§0.2, 2.1 | yes, open new roadmap | yes | Hilbert model; `τ_J`; line unchanged |

- Source locators checked against the text: 4, all in the changed passage of §1.2 ([PR] §8 first paragraph, printed p. 20; [PR] §3 relation and the representation `η`, printed pp. 6–7; [J] Notation 5.1 and Lemma 5.2, printed p. 16). Sections 1.2, 1.4 and 4.1 of the seeded sample fall in the diff; the diff adds no locator to §§1.4 or 4.1.
- Library declarations: the diff names none; no Lean statement changed (one docstring sentence).
- Cross-roadmap citations resolved: the 4 rows above.
- Automatic checks: all passed. Dependency check: `depcheck: 144 roadmaps, 734 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the citations of SUTypeUnitaryReconstruction read at the head of the open pull request that adds it. No supplier gap. No change outside the two folders of the pull request and its fingerprint record; no unit of this folder changes fingerprint.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (two declarations, both marked sanity checks; elaborated types unchanged).
- Overlap check: read SUTypeUnitaryReconstruction, TypeAFusionReconstruction, MonoidGradedMonoidalCategories, G2TensorCategoryReconstruction, DrinfeldAssociatorsAndQuantization, GenericQuantumGroupTensorCategories, PresentationsOfMonoidalCategories, TypeAHeckeAlgebras; shared objects and owners as in the previous review (cocycle laws of `φ_ζ`: SUTypeUnitaryReconstruction §2.1; twisted graded category and gauges: the pinned Tau Ceti; concrete commutant, `A_r`, `D_r`, `E_r`, model `δ`, `λ`: GenericQuantumGroupTensorCategories §0.3); the diff changes none.
- Filed text: none found.

Source independence: changed passages only: 3 passages compared with 2 sources (PR, J), none shared; largest share PR, 13 of 41 locators as before; the diff adds, removes or reorders no layer, so the arrangement was not compared again; the contents of [KW] could not be read.

Research link: the targets are the Kazhdan–Wenzl classification (1993) with the determinant scalar corrected by Pinzari–Roberts (2011, §8), as restated and realized by compact quantum groups in Neshveyev–Yamashita (2015); Jordans (2014) is its C*-case. Rests on NY, PR and J as read.

Scope: mainstream mathematics — Kazhdan–Wenzl, Adv. Soviet Math. 16 Part 2 (AMS, 1993), from the README only; Neshveyev–Yamashita, J. Math. Soc. Japan 67 (2015); Pinzari–Roberts, Comm. Math. Phys. (2011, DOI on arXiv); Jordans, Int. J. Math. 25 (2014); the last three verified on their arXiv records. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [KW] Kazhdan–Wenzl, Adv. Soviet Math. 16 (2): not read (no open copy); which idempotent its Proposition 4.2 uses is known only through [J] §5 and [PR] §8.

## Source issues

- **Misprint** in PR at §8, first paragraph, printed p. 20: the source says `qa − (I − a)` satisfies the relations of its `H_n(q)`, whose eigenvalues would be `q`, `−1`; it should be an element with eigenvalues `1`, `−q`, as its §3 relation `g² = (1 − q)g + q` requires; affects nothing.
- **Error** in KW at Proposition 5.1 and p. 135 (as reported by PR §8, p. 20, NY footnote 1 and J Remark 7.6; KW itself not read): the source says the twist of an sl(d)-category is a d-th root of unity; it should be that its d-th power is `μ^(d(d−1))`, `μ² = q`; affects a stated result; corrected in print at PR Lemma 8.1, p. 21.

## For the human reviewers

- Not tested: [KW], the source of the main theorem (10 of 41 locators), could not be read; §§1.1–1.4, 2.4 and 3.1–3.2 are supported only through NY (introduction), PR (§8) and Jordans (§§5–7).
- Scope: the classification as stated differs from the printed [KW] statement by the corrected determinant scalar (NY footnote 1, PR §8, J Remark 7.6); the README follows the correction.
- Order: §§2.3, 4.1 and 4.2 need SUTypeUnitaryReconstruction, an open pull request by the same author; this roadmap merges after it.
