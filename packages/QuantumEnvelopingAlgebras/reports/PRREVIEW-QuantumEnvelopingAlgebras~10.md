# Review of QuantumEnvelopingAlgebras (pull request #7717 at 59f4328)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `7a5fe9e`. I checked the replaced target of §3.2 and the new `A₂` Check by recomputing them against the conventions of §§2.1–2.2. The counterexample to unitriangularity is correct (the transition matrix in degree `α₁ + α₂` is `[[v, −v], [v − v⁻¹, −v]]`, with determinant `−1` and no zero entry), and the new invertibility statement follows from the first bullet of §3.2. No consumer of §3.2 on main or at an open head relies on the removed claim. Accepted with no findings. There is one small correction, about untouched text, for a separate pull request, no format notes, and nothing for a human to decide.

## C01 — Untouched text: `README.md`, 64 lines from the Conventions to the References: some locators are line numbers that a reader of the published text cannot find

A reader holding the published or arXiv version of a source cannot resolve a locator such as "line 549" or "line 1204", because those are line numbers of a private plain-text copy, not of the source. §3.2 (line 730) is one example: it cites "Lentner2014 Theorem 3.8, line 549; … LusztigJAMS1990 Theorem 4.5, line 1204". In that example the theorem numbers already locate the results, and Theorem 4.5 of LusztigJAMS1990 is on printed page 287. The same form occurs on 64 lines of the README, all of them identical on `main`, so this pull request did not introduce it. A separate pull request could remove the "line N" parts and keep the theorem, section or equation numbers, adding a printed page where no number exists.

## Verified sound

Previous findings: the previous review of this folder (pull request #2363 at `a6737a5`) raised none, so nothing needed repairing.

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §3.2, new bullet: transition matrix between root-vector bases of `U_A^±` invertible over `A` in each degree (`README.md:742–743`) | `A₂`, degree `α₁+α₂`, words `121`/`212`; `A₁×A₁`, words `12`/`21`; `A₁` | `A₂`: `M = [[v, −v],[v−v⁻¹, −v]]`, `det M = −1`, `M² = 1`; `A₁×A₁`: `E₁E₂ = E₂E₁`, `M = 1`; `A₁`: one word | holds; it is a corollary of 3.2's first bullet applied to each word |
| §3.2, "It is not unitriangular in general" | `A₂` as above; `A₁×A₁` | `A₂`: all four entries nonzero, so the diagonal is not `(1, 1)` under either pairing of the bases; `A₁×A₁`: identity, so "in general" is needed | holds |
| §3.2, new Check: `E₂E₁ = vE₁E₂ − vX`, `X' = (v − v⁻¹)E₁E₂ − vX` | expansion in `E₁E₂`, `E₂E₁` (independent: degree below the Serre degree `2α₁+α₂`) | `vE₁E₂ − v(E₁E₂ − v⁻¹E₂E₁) = E₂E₁`; `(v−v⁻¹)E₁E₂ − vE₁E₂ + E₂E₁ = X'`; `det = −v² + v(v−v⁻¹) = −1` | holds |
| New Check against the root vectors of §§2.1–2.2 | 2.1 formula with `n = 1`, `qᵢ = v` | `T₁(E₂) = E₁E₂ − v⁻¹E₂E₁ = X`, `T₂(E₁) = E₂E₁ − v⁻¹E₁E₂ = X'`; 2.2 Check `E₂E₁ − vE₁E₂ = −vX` agrees | consistent |
| Wrong model: `Ad(K)`-twisted `T₂(E₁) = E₂E₁ − vE₁E₂` (one of 2.1's variants) | same degree | equals `−vX`; matrix `[[v, −v],[0, −v]]`, triangular but not unitriangular | the Check's "no order" uses the convention fixed in 2.1; it holds there |
| Specialization `v = 1` | the matrix of the Check | `[[1, −1],[0, −1]]`: triangular, diagonal `(1, −1)` | consistent: the Check is over `A`, where `v − v⁻¹ ≠ 0` |
| QuantumGroupsAtRootsOfUnity §5.3 Check (cites QuantumEnvelopingAlgebras §3.2), on main | `F` side, `T₁(F₂) = F₂F₁ − vF₁F₂ = Y`, `T₂(F₁) = Y'` | `F₂F₁ = vF₁F₂ + Y`, `Y' = (1 − v²)F₁F₂ − vY`, `det = −1`, entries in `ℤ[v]` | consistent with the change |
| KacMoodyPartII §6.3 (the description's sentence), on main | its bar-unitriangularity bullet | `(x_𝐢^(c))‾ ∈ x_𝐢^(c) + Σ_(c'>c) A x_𝐢^(c')`: one basis, bar involution | a different statement; unaffected |

- The change: 6 insertions and 1 deletion in `README.md` §3.2. The only file changed outside the folder is the pull request's own fingerprint record, which classifies `QuantumEnvelopingAlgebras.3.2` as `strengthened`, and the check reads it that way. The kind is right: the required statement is replaced, not reworded.
- Consumers of §3.2, resolved on main (`f2cc5b6`) and at the open heads: KacMoodyPartII §§6.3–6.4 (also open #7743); QuantumGroupsAtRootsOfUnity §§1.8, 3.1, 5.3 and 7.1, its Layer 3 Dependencies and its Scope section (also open #7803 and #6828); QuantumGroupModularData §4.2; SpidersAndWebs (open #6755). There are 12 citation lines in all. Each uses the `A`-basis or base change, and none uses the removed unitriangularity.
- Sources opened for §3.2: Lentner2014 Theorem 3.8 (line 549) and LusztigJAMS1990 Theorem 4.5 (printed p. 287, line 1204). Each gives a PBW `A`-basis for one reduced word, and neither states anything about transition matrices.
- The automatic checks pass. The gate reports every count `0` and `OK`. The dependency check prints `depcheck: 75 roadmaps, 265 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The section check prints `sections: 0 finding(s) against 7a5fe9e67317 (CYCLE, UNRESOLVED and HELD block)`.
- `lake env lean` on `Suggested.lean` exits with code 0 and prints 16 `declaration uses sorry` warnings and nothing else. The file is unchanged, and its docstring already lists Layer 3 as not statable at the pins, so the new bullet needs no Lean statement. The headline theorems (0.3, 1.0–1.3a, 2.1) are untouched.
- Supplier citations of the changed section: none. The `*Needs:*` line of §3.2 is "2.2, 3.1", which cites no other roadmap.
- Pull-request text checked against the head: the `A₂` matrix entries, "invertible over `A` in each degree, for `U_A^+` and for `U_A^−`", "agrees with §2.2" (`README.md:622`, "integral transition matrices"), the KacMoodyPartII §6.3 sentence and the `strengthened` record all hold. `metadata.toml` has `core = true` (`math.RT`).
- Filed text: none found.

Overlap check: I read KacMoodyPartII (main and #7743), QuantumGroupsAtRootsOfUnity (main, #7803 and #6828) and KacMoody, and searched GenericQuantumGroupTensorCategories and KLRAlgebras for PBW and transition matrices. The change moves no ownership: the integral PBW basis belongs to QuantumEnvelopingAlgebras §3.2, and the bar-unitriangularity to KacMoodyPartII §6.3, which cites §3.2. Nothing is shared.

Downstream use: KacMoodyPartII §6.3, "PBW bases of `f_A`", has 4 clauses. `U_A ∩ U⁻` → QuantumEnvelopingAlgebras §3.2 (first bullet). The root vectors and their order for a reduced word `𝐢` → §2.2, and `Tᵢ` → §2.1. An `A`-basis for every `𝐢` → §3.2 (Lentner2014 Theorem 3.8). Comparing the bases for different words → §3.2, last bullet (invertible over `A`), which needs no unitriangularity.

Source independence: changed passages only. I compared the new bullet and the new Check with 2 sources, Lentner2014 Theorem 3.8 and LusztigJAMS1990 Theorem 4.5, and found no shared wording. Both passages are the roadmap's own computation. McGerty2006 has the largest share of citations in the body, 21 of 93. No layer was added, removed or reordered, so I did not compare the table of contents.

Research link: Layers 3 and 5 are the integral forms and quantum Frobenius used for representations at roots of unity by Andersen–Polo–Wen (Invent. Math. 1991) and Lentner (2014). KacMoodyPartII §6.3 builds Lusztig's canonical basis on the PBW bases of §3.2. Sources: the README's Summary and §§3.2, 5.2, and KacMoodyPartII §6.3.

Scope: mainstream mathematics — the change corrects one target and adds no target or source. The headline sources are Lusztig, *Introduction to Quantum Groups* (Birkhäuser, Progress in Math. 110, 1993); Lusztig, J. Amer. Math. Soc. 3 (1990), verified on the AMS copy's first page; and Andersen–Polo–Wen, Invent. Math. 104 (1991), verified on the GDZ record. No source author matches the pull request's author.

## Not verifiable

- Lusztig1993 Chapter 41 (uncertified), cited in §3.2 for PBW bases, by locator only.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
