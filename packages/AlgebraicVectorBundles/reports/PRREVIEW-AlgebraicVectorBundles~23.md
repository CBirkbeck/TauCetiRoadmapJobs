# Review of AlgebraicVectorBundles (pull request #7915 at 77b9f38)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 60 changed lines since `8894460`. The change is the supplier addition §4.3 (spectral covers, characteristic polynomials and a local isomorphism criterion). I checked its three statements, its route and its four Checks by computation, confirmed every library name it cites at the pins, and checked that it covers what TwistedBundlesAndHermitianPencilsPartII §1.1 takes from it. There are no findings, so the verdict is accepted. One small correction remains: §4.3's *Needs:* line does not match its route. There is also one format note on bookkeeping lists that do not yet mention §4.3. Nothing is left for a human to decide.

## C01 — The *Needs:* line of §4.3 lists §4.1, which §4.3 does not use, and leaves out inputs that its route uses

The *Needs:* line is what the project schedules from. As written, it puts §4.3, and the consumer section that relies on it, behind the recognition theorem of §4.1. The module docstring of `Suggested.lean` says that theorem cannot even be stated at the pins. Meanwhile, the inputs the route actually uses are named only in prose.

At line 722, "the linear scheme of `L^∨` (§4.1)" points to the wrong place. §4.1 constructs the weight grading and proves the recognition theorem. The linear scheme itself is the Conventions' Tau Ceti `linearSpec` (`VectorBundle/LinearScheme.lean`). Statements (a)–(c) use only the total space, its points and the zero scheme. The route of (c), at lines 752–759, also relies on four inputs that the *Needs:* line at line 760 does not list:
- Nakayama's lemma;
- the fact that a surjection between locally free modules of the same finite rank is an isomorphism;
- relative Spec on affine morphisms;
- for (a), the base change of the zero scheme of a section.

The smallest repair: point line 722 to the Conventions' `linearSpec` and drop §4.1 from the *Needs:* line. Add these inputs:
- Tau Ceti `linearSpec`, `relativeSpecEquiv` and `TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf_pullbackSections`;
- Mathlib `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` and `OrzechProperty.bijective_of_surjective_endomorphism`.

§4.2 can stay, as the source of the affine step. It could also give way to `relativeSpecEquiv`, which would remove the last in-roadmap wait.

## N01 — The roadmap's bookkeeping does not mention §4.3

Layer 4's Dependencies paragraph (lines 786–787) and the "From Mathlib" and "From Tau Ceti" contracts do not list §4.3's inputs. These include `InvertibleSheaf.zeroIdealSheaf`, `Polynomial.zeroSchemeIsoAdjoinRoot`, `Matrix.aeval_self_charpoly` and `Matrix.det_vandermonde`. A sentence at the end of each of these lists would complete them, and a supplier addition may add one. Separately, the Layer 4 bullet of Scope and ownership (lines 834–836) and the layer guides in the Summary and "How to read the build" do not mention spectral covers. Those are old lines that an addition leaves as they are, so they are for the roadmap's next revision.

## Verified sound

The previous review on the board for this folder was of another pull request's Layer 5. Its R01 (the Layer 5 headline missing from `Suggested.lean`) and C01 (two Stacks tags in §5.1) concern passages this head does not contain, so neither applies here.

Scope of the change: §4.3 is a new section; the remaining 59 changed lines are its body. No old line changes, and no list line is added. §4.3 sits after §4.2, the last unit of Layer 4, before `### Examples`, under the next free id. The base README never used the id 4.3. Layers 1–4 and sections 1.1–4.2 are unchanged. The sampled targets 1.1–4.2 lie in untouched text; their rows below are computed context, not a re-certification of their locators. §4.3 cites no source; its statements are derived in its text from the declarations it names.

| Statement | Instances tried | Left side computed | Right side computed | Result; change |
| --- | --- | --- | --- | --- |
| §4.3 set-up, `P(v)` | `d=0`; `P=T^0=1` | `P(v)=1 ∈ Γ(q^*L^0)=Γ(𝒪_T)` | never zero on nonempty `T` | `X_P=∅`, consistent |
| §4.3(a) rank, `d=0` | `R` any, `P=1` | `R[T]/(1)=0` | rank 0, empty basis | agree |
| §4.3(a) local model | `S=Spec k`, `P=T²` | `k[T]/(T²)`, basis `1,T` | rank 2, one point, nonreduced | agree; Check 1 true |
| §4.3(a) base change | `P=T²−2` over `ℤ`, `S′=Spec 𝔽₂` | `ℤ[T]/(T²−2) ⊗ 𝔽₂ = 𝔽₂[T]/(T²)` | `X` of `T²` over `𝔽₂` | agree |
| §4.3(a) twisted `L`, `t=T·e` | `L=𝒪(1)` on `ℙ¹`, `d=1`, `P=T+a₀` | `X_P` = section `v=−a₀`, ≅ `S` | rank 1 | agree |
| §4.3(a) tautological section | chart `e`, point `v=b·e` | `T ↦ b`, `t ↦ b·e` | `v` | `t=T·e` correct |
| §4.3(a) trivial ring | `R=0` | `Spec R=∅` | `Monic.finrank_zeroIdealSheaf` needs `Nontrivial R` | "nontrivial `R`" clause correct |
| §4.3(b) charpoly | `k×k`, `u=(α,β)` | `det(T−diag(α,β))=(T−α)(T−β)` | `(u−α)(u−β)=(0,β−α)(α−β,0)=0` | Check 2 true |
| §4.3(b) nilpotent | `k[ε]`, `u=ε`, matrix `[[0,0],[1,0]]` | charpoly `T²` | `ε²=0`; `X→X_{T²}` iso | agree |
| §4.3(b) scaling | `d=2`, `e ↦ w·e` | `c₁ ↦ c₁/w`, `c₀ ↦ c₀/w²` | `a₁=c₁e`, `a₀=c₀e²` unchanged | Check 3 true; `w^{−i}` gives `a₀ ↦ w²a₀` |
| §4.3(c) positive case | `ν: Spec ℤ[ω] → Spec ℤ[√−3]`, `u=√−3`, `s=(7)` | values `2ω−1` at `ω=3,5`: `5,2` | distinct; index 2 a unit at 7 | iso over `D(2)`, agree |
| §4.3(c) negative control | same, `s=(2)`, `K=𝔽₄` | both values `1` | not distinct; `ν` not iso at 2 | consistent |
| §4.3(c) char 2 | `X=Spec(k×k)`, `u=(1,1)`, `Y=X_{(T−1)²}` | image of `k[T]/(T−1)²` is `k` | values coincide | not iso, hypothesis fails; consistent |
| §4.3(c) `d=0,1` | `d=0`: `X=Y=∅`; `d=1`: one point | `ν: ∅→∅`; `q`, `q∘ν` isos | `ν` iso | agree |
| §4.3(c) Check 4 | `T ↦ 0` on `k[T]/(T²)` | rank 2 both, `ν` not injective on rings | one `K`-point, value 0 | Check true |
| §1.1 stalk (context) | origin in `𝔸¹_k`, `G=𝒪` | `k ⊗ k[t]_(t)=k` | `f⁻¹G` stalk `k[t]_(t)` | Check true |
| §1.2 headline (context) | `Spec 𝔽₂ → Spec ℤ`, `E=F=ℤ/4` | `𝔽₂⊗(ℤ/4⊗ℤ/4)=𝔽₂` | `𝔽₂⊗𝔽₂=𝔽₂` | agree |
| §1.3 coordinates (context) | `t=2g` over `ℤ/4` | `coord(t⊗t)=4=0` | `2·2=0` | agree |
| §2.1 flat exactness (context) | `2: ℤ→ℤ` along `ℤ→ℚ`, and `ℤ→𝔽₂` | `ℚ→ℚ` injective | `𝔽₂→𝔽₂` zero | flatness used |
| §2.2 headline (context) | `M=ℤ/2`, `N=ℤ`, to `𝔽₂` | `𝔽₂⊗Hom=0` | `Hom(𝔽₂,𝔽₂)=𝔽₂` | flatness needed |
| §3.1 headline (context) | `M=k²`, `n=0,1,2` | `Sym` ranks `1,2,3` | `∧` ranks `1,2,1` | agree |
| §3.2 headline (context) | `0→𝒪→𝒪²→𝒪→0` | `γ(1⊗1)=e₁∧e₂` | reversed order `−e₁∧e₂` | sign pinned |
| §3.3 (context) | `P=A`, rank 1 | parity 1 | symmetry `−1`·swap | agree |
| §4.1 (context) | `α_p` over `𝔽_p` | `Sym(A₁)=𝔽_p[t]` | `𝔽_p[t]/(t^p)`, kernel `t^p` | not linear |
| §4.2 headline (context) | `ℙ¹_k → Spec k` | `q_*𝒪=k` | unit `ℙ¹→Spec k`, not iso | agree |

Supplier citations of the changed section: §4.3's *Needs:* line cites no other roadmap (only §§4.1–4.2 of this one and library declarations), so there are no cross-roadmap rows to tabulate.

Downstream use: TwistedBundlesAndHermitianPencilsPartII §1.1(d)(i)–(ii), existence and base change of spectral covers, 4 clauses: book `P` → §4.3 set-up; representing object → §4.3(a) with `totalSpaceHomIso` and `InvertibleSheaf.zeroIdealSheaf`; finite locally free of rank `d` → §4.3(a) with `AdjoinRoot.powerBasis'`; base change → §4.3(a) with `InvertibleSheaf.zeroIdealSheaf_pullbackSections`.

Downstream use: TwistedBundlesAndHermitianPencilsPartII §1.1(d)(iv), the characteristic polynomial, 3 clauses: cover of degree `d` → consumer §1.1(e) (finite locally free of rank `d`) → §4.3(b) hypothesis; book of degree `d` for `L` → §4.3(b) gluing; `P(u)=0` → §4.3(b) with `Matrix.aeval_self_charpoly`.

Downstream use: TwistedBundlesAndHermitianPencilsPartII §1.1(f) and (d)(v), the local isomorphism, 5 clauses: `q`, `q∘ν` finite locally free of rank `d` → §4.3(c); the data `u, s, K, x_i` with distinct values → §4.3(c); the open `V ∋ s` → §4.3(c); the Vandermonde step → `Matrix.det_vandermonde`; Nakayama, the equal-rank step and the affine step → Mathlib and Tau Ceti declarations named in C01, missing from the *Needs:* line.

- Library declarations opened at the pins (Tau Ceti `f98bd9c3`, Mathlib `9a422c5b`): `Polynomial.zeroSchemeIsoAdjoinRoot`, `Polynomial.Monic.isFinite_zeroIdealSheaf` and `Polynomial.Monic.finrank_zeroIdealSheaf` (rank `p.natDegree`, needs `Nontrivial R`), all in `EffectiveCartierDivisor/AffineLine.lean`. Also `TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf` and `zeroIdealSheaf_pullbackSections` (`LineBundle/BaseIdeal/Basic.lean`); `totalSpace` (the linear scheme of the dual) and `totalSpaceHomIso`; `relativeSpecEquiv`; `linearSpec`. Mathlib: `AdjoinRoot.powerBasis'`, `Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `OrzechProperty.bijective_of_surjective_endomorphism`.
- Source locators: §4.3 cites none, so there is no locator to check in the changed text. For the scope line I verified the venue of Beauville–Narasimhan–Ramanan on the MathDoc record of J. reine angew. Math. 398 (1989); I did not open its text.
- Automatic checks: every check passed at this head. My own runs: `depcheck: 80 roadmaps, 296 edges, 0 problem(s)`; `sections: 0 finding(s) against 8894460201b2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives exactly seven `declaration uses 'sorry'` warnings and nothing else. No declaration was added, so there was no padding probe to run. §4.3 is a supplier section, not one of this roadmap's headlines, so its absence from the Lean file is correct.
- Record and fingerprints: no layer or item removed, retitled or renumbered; no unit's fingerprint changes. The only change outside this folder is to this pull request's own roadmap and supplier folders. `metadata.toml` has `topic = "math.AG"` and `core = true`.
- Overlap: the only other open pull request changing this roadmap adds Layer 5 and no §4.3; the two heads merge cleanly and share no id.
- Pull request text: it names "AlgebraicVectorBundles §4.3" as a section added at the end of a layer, with nothing else changed in the folder. The head matches.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints and NashBlowups on main. I also searched every open head and main for spectral covers, the zero scheme of a section, tautological sections and the Vandermonde step. None of these owns spectral covers of a book, the characteristic polynomial of a section of a finite locally free algebra, or the local isomorphism criterion. EndoscopicTransferAndUnitaryTraceComparison §3.8 (on main) uses the GL_n spectral curve over a curve as an interface item: a special case of §4.3(a), not a second owner. This roadmap owns §4.3.

Source independence: changed passages only; 5 passages of §4.3 (set-up, (a), (b), (c), route of (c)) compared with the docstrings of the pinned declarations they name and with the consumer's §1.1; no shared wording beyond formulas and standard names. §4.3 cites no source, so there is no largest share. The layer order is unchanged, so no comparison of contents was needed. The OpenAI preprint and formal library that the consumer cites for the same statements were not opened; §4.3 does not cite them.

Research link: §4.3(a)–(b) are the spectral curves of Beauville–Narasimhan–Ramanan (1989) over an arbitrary base; Hitchin-fibration work, such as Ngô's fundamental lemma used in EndoscopicTransferAndUnitaryTraceComparison §3.8, rests on them. TwistedBundlesAndHermitianPencilsPartII §1.1 consumes §4.3. This rests on the README, the consumer's text and the source's bibliographic record.

Scope: mainstream mathematics — algebraic geometry. §4.3 restates spectral covers and characteristic polynomials of Beauville–Narasimhan–Ramanan, J. reine angew. Math. 398 (1989), 169–179 (venue verified on the MathDoc and IAS repository records; text not opened), over any base. Its local isomorphism criterion follows from Nakayama's lemma. No cited author matches the pull request's author.

## Not verifiable

- Beauville–Narasimhan–Ramanan (1989): venue verified from bibliographic records only. §4.3 does not cite it, so nothing in the roadmap depends on its text.
- Hartshorne II, Exercise 5.16: still uncertified, as settled before; it concerns untouched text.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
