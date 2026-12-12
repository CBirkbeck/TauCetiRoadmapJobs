# Review of ShimuraVarieties (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `8703658`. The only change in this folder is the *Needs:* line of §7.3, which now also names §7.5 (the marked conjugated datum). I checked that the dependency is real (the `A₁` comparison §7.3 proves is Milne 1983's Theorem 1.1 for the rank-one datum, whose target is the twisted datum of Remark 1.4, constructed in §7.5), that it closes no cycle, that §§7.4 and 7.10, which cite §7.3, still agree with their source, and that the description's sentences about this roadmap match the head. Accepted: no finding, no small correction, two format notes, neither blocking; nothing is left for a human to decide.

## Previous findings

- The previous review (at `7b5fe43`) raised no finding. Its two format notes are not taken up at this head and are kept below as N01 and N02; they do not block.

## N01 — The link line under §7.3 does not link §7.5, which the *Needs:* line now names

The "This uses" line after the Checks of §7.3 (line 2238) lists §7.2, §P.1 (twice), ReductiveGroups Layer 7 and §6.7. A link to [7.5 Marked conjugated Shimura datum](#75-marked-conjugated-shimura-datum) would bring it into line with the *Needs:* line at line 2227. (It also lacks §§5.10, 5.11 and 6.2, as it does on `main`.)

## N02 — §7.3 now names a section printed after it

§7.3 needs §7.5, while §7.5 needs only §§P.1, P.3, 6.3, 7.0a, 7.0b and 7.1, so the order is sound; but a reader who builds Layer 7 in the printed order meets the `A₁` comparison before the datum it is stated with. A clause in §7.3 would help, for example "the comparison is stated with the conjugated datum of §7.5, which does not depend on this section". No section needs to move.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.3 *Needs:* names §7.5 (changed line) | Theorem 1.1 for `H′_α` of type `A₁`; `G=SL₂`, `T` the norm-one torus of `ℚ(i)` | target of the comparison is `M⁰({}^τG,{}^τX⁺)` (milne-1983a lines 81–86), built in Remark 1.4 (lines 93–108) = §7.5's twist | dependency is real | — |
| Acyclicity of §7.3 → §7.5 | closure of §7.5's *Needs:* | {P.1, P.3, 6.3, 7.0a, 7.0b, 7.1} → {6.4, 6.5, 6.6, 7.0a → suppliers only}; §7.3 absent; no §7.x with x ≥ 2 | no cycle | — |
| §7.3 (seeded), `A₁` comparison "from CM" with §§5.10, 5.11, 6.2, 6.7 | Remark 1.5, Lemma 1.6 | symplectic case from a CM statement; type `A` embedded in a symplectic group; Lemma 1.6 passes (1.1) to subgroups (lines 114–131) | *Needs:* matches the route; p.242 holds | — |
| §7.3, roots "noncompact at some real place" | `SL₁(B)` over `ℚ(√2)`, `B` split at one real place | root compact at one place, noncompact at the other: not totally compact, so `H′_α` is defined (lines 469–474, pp.253–254) | matches §7.3 and its first Check | — |
| §7.4 (seeded; cites §7.3), `Z(G)=∩Z_α` | `SU(2,1)`, `T=diag(t₁,t₂,t₃)`, `det=1` | noncompact roots `±(e₁−e₃)`, `±(e₂−e₃)`; common kernel `t₁=t₂=t₃` = `μ₃` = `Z(SL₃)`; compact root `e₁−e₂` is their difference | agrees with Prop. 4.3, Cor. 4.4, p.254 (lines 477–488) | — |
| §7.10 (seeded; cites §§7.3, 7.5) | length 0; one noncompact reflection | `l=0`: `c∈(F^×/NL^×)^r` totally positive, killed by adjoining `√c_i`; `l>0`: compact `s_α` lifts to `N(F_v)`, noncompact uses `H_α` and (6.4) (lines 691–725) | agrees with Theorem 6.3 and its proof, pp.258–261 | — |
| §7.5 Check, `SL₂`, `τ` complex conjugation | `μ_h(z)=diag(z,1)` in `PGL₂` | `τμ_h=μ_h⁻¹`; `τμ_h(−1)/μ_h(−1)=diag(−1,1)⁻²=1`; class trivial, twist split; `μ_h⁻¹` fixes `−i` | Check holds | — |
| §7.5 Check, `τ=id` | trivial torsor | `S×^S G=G`; `τμ_h/μ_h=1`; adelic map the identity | Check holds | — |
| §7.5, "`T` is unchanged" | `Aut(G,i)` | `=T/Z(G)=T^ad` (line 94), so the twist by `ρ_h:S→T^ad` fixes `T` pointwise | matches | — |
| Description: "ShimuraVarieties §7.3 (adds its §7.5)", "PELModuli and ShimuraVarieties are changed in these lines only" | folder diff against the merge base | one hunk, 3 insertions and 3 deletions, at the *Needs:* line of §7.3; 0 headings, 0 declarations changed | true | — |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.3 | ReductiveGroups Layer 7 (structure theory) | yes, `## Layer 7: structure theory` at this head | yes: its §7.2 gives the roots of `(G,T)`, the rank-one subgroups `G_α` and the absolute root datum with Galois action | cited as on `main`; the pull request's additions to that roadmap remove nothing from Layer 7 |

- **Record.** README at the merge base and at this head: same 9 layers, same headings, no item removed, no statement changed; `Suggested.lean` is identical to the merge base.
- **Sources.** 7 locators read against the text, all in milne-1983a: Theorem 1.1, Remarks 1.4–1.5, Lemma 1.6 (pp.241–242); §4 conditions, Prop. 4.3, Cor. 4.4 (pp.253–254); Theorem 6.3 with Lemmas 6.4–6.6 and its proof (pp.258–261).
- **Cross-roadmap citations.** 1 resolved (the table above); the changed line adds none.
- Overlap check: read ShimuraData, PerfectoidShimuraVarieties, LogicAndDefinabilityInNumberTheory; nothing shared: each consumes this roadmap by section, and the marked conjugated datum and the type-`A₁` subdata are stated here only. No open pull request changes this folder or drops an id it cites; the conflicts and doubly added ids the overlap listing shows lie in other folders of the pull request.
- **Dependency check:** `depcheck: 37 roadmaps, 175 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Automatic checks:** all passed on this head, including the targeted build.
- **Elaboration:** `lake env lean` on `Suggested.lean`: 27 warnings, all `declaration uses sorry`, no error; no `set_option`. The file is unchanged, so the per-declaration `#check @` comparison was not repeated.
- **Outside the folder:** every other file the pull request changes lies in a roadmap folder or family index that is the pull request's own.
- Downstream use: not repeated (a review of a change; no statement changed).
- Source independence: changed passages only; 1 passage compared (the new *Needs:* line of §7.3) with 1 source (milne-1983a, Remarks 1.4–1.5), none shared; largest share milne-svi, about 90 of about 200 locators; contents not compared, since no layer is added, removed or reordered.
- Research link: Layer 7 is Milne's 1983 proof of Langlands's conjugation conjecture, giving canonical models for every Shimura datum; it rests on Milne–Shih 1982, Deligne's theorem on CM abelian varieties, and Borovoi's and Kazhdan's methods (README Layer 7; milne-1983a §§1, 4–7).

## Not verifiable

- Milne–Shih 1982, cited in untouched sentences of §§7.3 and 7.5, is not among the texts held for this roadmap and was not read; the changed line cites no source.
- The other targets of the seeded sample (0.2, 0.4, 1.6, 3.5, 3.5d, 4.3, 5.3, 5.13, 7.0i, 7.13, 8.16a, 8.18) lie outside the changed and affected passages and were not read against their sources in this review of the change.
- Platonov–Rapinchuk 1979 and 1994, Clozel 1986 and van den Dries–Miller 1994 are recorded as uncertified and were not read; the changed line cites none of them.

## Source issues

- none

## For the human reviewers

- none
