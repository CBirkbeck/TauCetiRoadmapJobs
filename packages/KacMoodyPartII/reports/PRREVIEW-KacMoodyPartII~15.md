# Review of KacMoodyPartII (pull request #7243 at d442110)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review. The mathematical specification is unchanged, and the new fingerprint record repairs the previous omission. One small correction about supplier citations remains; there are no format notes. The existing coordination notes for human reviewers remain below.

## C01 — The supplier lists still omit section signs

In `TauCetiRoadmap/KacMoodyPartII/README.md`, the Needs lines at 718 and 1007 and the Dependencies paragraphs at 876 and 1043 still give unsigned QuantumEnvelopingAlgebras section lists. This roadmap also has sections 2.2, 3.1 and 3.2, so those references can be read as internal dependencies. Write `QuantumEnvelopingAlgebras §§0.3 and 3.1` and `QuantumEnvelopingAlgebras §§1.2–1.3, 2.2 and 3.1–3.2`, and likewise in the Dependencies paragraphs. This carries forward the previous nonblocking correction; these passages are unchanged.

## Previous findings

- No R findings in the previous review of `2a31b30`.
- C01 — not repaired: the unsigned QuantumEnvelopingAlgebras lists remain at README lines 718, 876, 1007 and 1043; carried as C01 above.
- C02 — repaired: `goals/fingerprint-changes/KacMoodyPartII-integrality.toml` classifies all 58 transitions, with §§5.2, 5.5 and 5.6 strengthened and the other 55 editorial.

## Verified sound

The 57 changed folder lines are confined to generated `PROGRESS.md` and `STATUS.md`; neither file differs in the pull request's merge-base diff. The two nominated review files, `README.md` and `Suggested.lean`, and the library pins are identical to `2a31b30`. No section, target, source or supplier was added since that review. The added fingerprint record was compared with the receiving main-branch text and this head: the general integral results are strengthened, while §6.3 retains its finite-type conclusions and the consumer contracts retain their finite-type use.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.3 tensor highest-element criterion, cited by the refreshed progress text | `B(1) ⊗ B(1)`, pair `b₀ ⊗ b₁` | Left: `ẽ(b₀ ⊗ b₁)=0`. Right: `ẽb₀=0` and `ε(b₁)=1≤φ(b₀)=1`. | Both true; tie acts left. | none |
| Same criterion, negative instance | Pair `b₁ ⊗ b₀` | Left: `ẽ(b₁ ⊗ b₀)=b₀ ⊗ b₀≠0`. Right: `ẽb₁=b₀≠0`, although `0≤0`. | Both false. | none |
| §5.5 integral basis, classified strengthened | Rank one, `λ=0` | `G₀(b_high)=u₀`; integral lattice `A u₀`, rational Laurent lattice `A_ℚu₀`; `(1/2)u₀` belongs only to the latter. | Integral lattice condition is additional. | record repairs C02 |
| §6.3 finite-type characterization, classified editorial | Rank one, degree one | `G(b)=θ`; `(θ,θ)_L=(1−vᵢ⁻²)⁻¹`; constant terms for `±θ` and `2θ` are `1` and `4`. | Same finite-type conclusion before and after the changed pointer. | none |

The rows for untouched statements stand as in the previous review, of `2a31b30`.

- Source sample: none of the 15 seeded targets changed; no new or changed source locator requires certification. Kashiwara 1991 §7.2–§7.3 was reopened for the integral-basis record.
- Pinned library declaration opened: `TauCeti.NormalCrystal.tensor`, `TauCeti/RepresentationTheory/Crystal/Tensor.lean:92`; its `≤`/`<` tests give the two tensor computations above.
- Lean: direct elaboration passed with only 14 `sorry` warnings; a scratch copy with `#check @name` for all 66 declarations also passed. The two flagged binder omissions concern free-word maps and impose no missing mathematical hypothesis.
- Automatic checks: every supplied check passed, including the targeted build, dependency, section and supplier-gap checks; none was set aside.
- Independently rerun dependency check: `depcheck: 62 roadmaps, 222 edges, 0 problem(s)`.
- Independently rerun section check: `sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: 58 classified transitions, 55 editorial and 3 strengthened, none unclassified; no layer or heading removed or retitled; `metadata.toml` retains `core = true`.
- PR title and description agree with the unchanged mathematical specification; no change outside this folder and its own fingerprint record occurs in the merge-base diff.

Overlap check: reread the scopes of QuantumEnvelopingAlgebras, KacMoody, QuantumGroupsAtRootsOfUnity, KLRAlgebras and GeometricKLRAlgebras on main, and TensorProductAlgebrasAndKnotHomology at #4041. Ownership is unchanged: QuantumEnvelopingAlgebras owns the quantum algebras and integral forms; KacMoody owns path crystals; this roadmap owns crystal/global bases; the roots-of-unity and tensor-product roadmaps consume them. The pre-existing parallel freeness/integrality proofs in KLRAlgebras and GeometricKLRAlgebras remain the coordination points below. No new supplier citation requires a changed-section citation table.

Source independence: changed passages only; 0 changed README or Lean passages, no new source wording or reused material. The largest locator share remains Banff, about 69 of 150 mentions as recorded at `2a31b30`; no layer was added, removed or reordered, so the arrangement comparison was not repeated.

Research link: Layer 5's integrality and characterization are Kashiwara 1991, Theorem 7 and Proposition 6.1.1, and Lusztig's canonical basis (Lusztig 1993); the README's Downstream consumers send them to QuantumGroupsAtRootsOfUnity and to the comparison of indecomposable projectives of KLR algebras with canonical bases. Rests on the README and Kashiwara1991.

Scope: mainstream mathematics — the added targets are Kashiwara 1991, Theorem 7 and Proposition 6.1.1 (Duke Math. J. 63, no. 2, 1991; venue read on the scan's first page); the surrounding theory is Kashiwara 1993 (Duke Math. J. 69) and Lusztig 1993 (Birkhäuser, Progress in Mathematics 110, not opened).

## Not verifiable

- Lusztig 1993, Lemma 24.2.1 and Theorem 14.2.3: no legal copy available in the previous review; these citations are unchanged.
- The unchanged description's assertion about the build and axioms of `lie-lean` was not independently built.
- The generated progress reports describe Tau Ceti revision `9c8134d`, beyond the pin `f98bd9c`; their implementation-completion claims were not certified at that revision.
- Kashiwara 1991 §7.2 remains OCR-limited: the formula (G_l.1) is garbled, although the surrounding sentences identify the isomorphisms.

## Source issues

- none

## For the human reviewers

- KLRAlgebras on main, Scope and §6.2, owns general-type freeness and says KacMoodyPartII proves it only in finite type. This pull request states general-type freeness in §5.5; the coordination point from the previous review remains.
- GeometricKLRAlgebras §3.6 attributes finite-type integrality and the leading-coefficient argument to KacMoodyPartII §6.3; the general results now reside in §§5.5–5.6. QuantumGroupsAtRootsOfUnity still cites §6.3 for (G1) and (W), which now point onward to §5.6.
- Kashiwara 1991 was read from the scan on Kashiwara's own page on the RIMS server; the previous review classified that host as the author's own page.
