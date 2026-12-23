# Review of QuantumEnvelopingAlgebras (pull request #7717 at 59f4328)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `7a5fe9e`. I recomputed the replaced target of §3.2 and the new `A₂` Check against the conventions of §§2.1–2.2: the transition matrix in degree `α₁ + α₂` is `[[v, −v], [v − v⁻¹, −v]]`, with determinant `−1` and no zero entry, so the removed unitriangularity claim was false and the new invertibility statement is what the `A`-bases of §3.2 give. No roadmap that cites §3.2 uses the removed claim. Accepted with no findings; one small correction, about untouched text and for a separate pull request, no format notes, and nothing for a human to decide.

## C01 — Untouched text: `README.md`, 64 lines from Layer 1 to Layer 8: locators given as line numbers that a reader of the published text cannot find

A reader holding the published or arXiv version of a source cannot resolve "line 549" or "line 1204": these number the lines of a private plain-text copy, not of the source. §3.2 (line 730) is an example: "Lentner2014 Theorem 3.8, line 549; … LusztigJAMS1990 Theorem 4.5, line 1204". There the theorem numbers already locate the results (Theorem 4.5 of LusztigJAMS1990 is on printed page 287). The form occurs on 64 lines of the README, every one identical on `main`; the diff of this pull request adds none. A separate pull request could drop the "line N" parts and keep the theorem, section or equation numbers, with a printed page where a source has no number.

## Verified sound

Previous findings: the previous review, of this same head, raised none; its one small correction is C01 above, in untouched text.

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §3.2 new bullet: transition matrix between the root-vector bases of `U_A^+` for two reduced words is invertible over `A` in each degree (`README.md` lines 742–743) | `A₂`, degree `α₁+α₂`, words `121`/`212`; `A₁×A₁`, words `12`/`21` | `A₂`: `M = [[v, −v],[v−v⁻¹, −v]]`, `det M = −v² + v(v−v⁻¹) = −1`, a unit of `A`; `A₁×A₁`: `E₁E₂ = E₂E₁`, `M = 1` | holds; two `A`-bases of one free module of finite rank (first bullet of §3.2) |
| "and likewise for `U_A^−`" | `A₂`, `Y = T₁(F₂) = F₂F₁ − vF₁F₂`, `Y' = T₂(F₁) = F₁F₂ − vF₂F₁` | `F₂F₁ = vF₁F₂ + Y`, `Y' = (1 − v²)F₁F₂ − vY`; `det = −v² − (1 − v²) = −1` | holds |
| "It is not unitriangular in general" | `A₂` as above; `A₁×A₁` | `A₂`: all four entries nonzero, so no ordering is triangular; `A₁×A₁`: identity matrix, so "in general" is needed | holds |
| New Check: `E₂E₁ = vE₁E₂ − vX`, `X' = (v − v⁻¹)E₁E₂ − vX` | substitute `X = E₁E₂ − v⁻¹E₂E₁` | `vE₁E₂ − vX = E₂E₁`; `(v−v⁻¹)E₁E₂ − vE₁E₂ + E₂E₁ = E₂E₁ − v⁻¹E₁E₂ = X'` | holds |
| New Check: the bases named for `121` and `212` | §2.2: `121` gives `β = α₁, α₁+α₂, α₂`; `212` gives `α₂, α₁+α₂, α₁`; monomials `E_(β₁)^(b₁)E_(β₂)^(b₂)E_(β₃)^(b₃)` | `121`: `E₁E₂` and `T₁(E₂) = X`; `212`: `E₂E₁` and `T₂(E₁) = X'`; 2.1 with `n = 1` gives `T₁(E₂) = E₁E₂ − v⁻¹E₂E₁` | agrees with §§2.1–2.2 |
| Wrong model: the opposite order of monomials (`E₂E₁`, `X` for `121`) | same degree | `E₁E₂ = v⁻¹E₂E₁ + X`, `X' = (1 − v⁻²)E₂E₁ − v⁻¹X`: again four nonzero entries, `det = −1` | the conclusion does not depend on the ordering convention |
| §2.2, "related by integral transition matrices" (untouched, affected) | the `A₂` matrix | entries `v, −v, v − v⁻¹, −v ∈ A` | consistent with the new bullet |
| KacMoodyPartII §6.3, bar-unitriangularity (the description's sentence) | its bullet on main | `(x_𝐢^(c))‾ ∈ x_𝐢^(c) + Σ_(c'>c) A x_𝐢^(c')`: one basis and the bar involution, not two words | a different statement; unaffected |

- The change: 6 insertions, 1 deletion, all in §3.2 of `README.md`; nothing outside the folder but the pull request's own fingerprint record, which gives `QuantumEnvelopingAlgebras.3.2` the kind `strengthened`. The kind is right: the required statement is replaced, not reworded.
- Seeded sample: of the sampled targets only §3.2 lies in the change. Lentner2014 Theorem 3.8 (line 549) and LusztigJAMS1990 Theorem 4.5 (line 1204, printed p. 287) each give a PBW `A`-basis for one choice of reduced word; neither states anything about transition matrices, and the README cites neither for the new bullet. 2 locators opened.
- Citations of §3.2 from other roadmaps on main, read: KacMoodyPartII §§6.3 and 6.4, QuantumGroupsAtRootsOfUnity (7 lines), QuantumGroupModularData §4.2. Each uses the `A`-basis or base change; none uses unitriangularity between words. The two other open pull requests that change this folder merge cleanly with this one.
- Supplier citations of the changed section: none; the `*Needs:*` line of §3.2 is "2.2, 3.1" and cites no other roadmap, so no table of supplier citations is owed.
- Automatic checks, run again at this head: the gate reports every count `0`; the dependency check prints `depcheck: 88 roadmaps, 355 edges, 0 problem(s)` with no UPWARD, CYCLE or `moved:` line; the section check prints `sections: 0 finding(s) against 7a5fe9e67317 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 16 `declaration uses sorry` warnings and nothing else. The file is unchanged; its docstring lists Layer 3 as not statable at the pins, so the new bullet has no Lean statement to agree with.
- Pull-request text against the head: the matrix entries, "invertible over `A` in each degree, for `U_A^+` and for `U_A^−`", "agrees with §2.2", the KacMoodyPartII §6.3 sentence and the `strengthened` record all hold. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read KacMoodyPartII, QuantumGroupsAtRootsOfUnity, KacMoody; nothing shared. The integral PBW basis stays with QuantumEnvelopingAlgebras §3.2 and the bar-unitriangularity with KacMoodyPartII §6.3, which cites §3.2.

Downstream use: KacMoodyPartII §6.3, PBW bases of `f_A`, 3 clauses: root vectors for a reduced word → §2.2; an `A`-basis of `U_A ∩ U^−` for every word → §3.2, first bullet; comparison of the bases of two words → §3.2, last bullet (invertible over `A`), no unitriangularity needed.

Source independence: changed passages only; 2 passages (the new bullet, the new Check) compared with 2 sources (Lentner2014 Theorem 3.8, LusztigJAMS1990 Theorem 4.5), none shared: both are the roadmap's own computation. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3 and 5 are the integral forms and quantum Frobenius that Andersen–Polo–Wen (1991) and Lentner (2014) use for representations at roots of unity; KacMoodyPartII §6.3 builds the canonical basis on the PBW bases of §3.2. Rests on the README's Summary and §§3.2, 5.2 and on KacMoodyPartII §6.3.

Scope: mainstream mathematics — the change corrects one target and adds no target or source. The headline sources are Lusztig, *Introduction to Quantum Groups* (Birkhäuser, Progress in Math. 110, 1993); Lusztig, J. Amer. Math. Soc. 3 (1990), verified on the AMS copy's first page; and Andersen–Polo–Wen, Invent. Math. 104 (1991), verified on the GDZ record. No source author matches the pull request's author.

## Not verifiable

- Lusztig1993 Chapter 41 (uncertified), cited in §3.2 for the PBW basis: by locator only.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
