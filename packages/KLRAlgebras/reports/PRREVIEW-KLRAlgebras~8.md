# Review of KLRAlgebras (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `66d1f26`. Checked: the four new sections §§3.1–3.4 against the *Needs:* paragraph that closes each, the ten citations moved from "Layer 3" to one section, the Layer 3 locators in Khovanov–Lauda I and II and Rouquier's *2-Kac–Moody algebras*, the Checks of Layer 3 by recomputation, the README at the merge base item by item, the build and the dependency direction. There is no finding: every new *Needs:* line names what its section uses, with no forward or cyclic edge, and every moved citation lands on the section that holds what it cites. One small correction (one citation of Frobenius reciprocity still names the layer, against the description's rule) and one format note (§3.2 points to §4.1, which its *Needs:* line does not list); neither blocks, and nothing is left for the human reviewers.

## C01 — One citation that names a single section's object still cites the layer, against the description's rule

The description says that citations "that name a single section's title or object now name that section, except where an entry below says otherwise", and its entry for this roadmap ("KLRAlgebras: 3 → 4") states no exception. In §5.2, the *Needs:* clause of the surjectivity item (line 788) still reads "Layer 3 (Frobenius reciprocity)", although Frobenius reciprocity is now §3.1 by its title, and the same object is cited as "§§3.1–3.2 (Mackey, Frobenius reciprocity)" in §4.3 (line 686). The citation still resolves, so nothing is false in the README; a reader of the description is told the folder is uniform when it is not.

Either write "§3.1 (Frobenius reciprocity)" at line 788, or add to the description's entry that this one citation stays a layer citation. (The other remaining layer citation, "§§4.1–4.3, Layer 3" at line 769, uses several sections and is right as it stands.)

## N01 — The *Needs:* line of §3.2 omits §4.1, though the section identifies its shift with the twist defined there

The Mackey item says its shift "equals the twist `q^(−(|x₂|, |x₁′|))` of §4.1" (line 517), while the *Needs:* paragraph added under it (line 528) lists §3.1, Layer 2 and §§0.3, 1.1 only. Someone taking §3.2 alone meets a pointer into Layer 4 that the line does not announce. Would either append "§4.1 (the twist, for this comparison only)", which creates no cycle since §4.1 rests on Layer 2 alone, or drop the clause, the shift `−(μ, ν − λ + μ)` being stated explicitly anyway.

## Previous findings

The previous review of this folder (at `233ef48`, this pull request) had no finding; the folder's text has not changed since. Its one format note is repeated above as N01: the passage "equals the twist `q^(−(|x₂|, |x₁′|))` of §4.1" and the *Needs:* line of §3.2 are as they were (not repaired; not blocking).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.1 Check: `R(2α₁+α₂)e(ν,ν′)` not graded free | `A₂`, `ν = α₁+α₂`, `ν′ = α₁`, `e = e(12)⊗e(1)` | six `w` from `121`: degrees `0,1,1,−1,−1,0`, so `gdim Re(121) = (2+2q+2q⁻¹)/(1−q²)³`; corner `(1+q)/(1−q²)³`; ratio numerator at `q = −1` is `2` | holds | none |
| §3.1 minimal representatives | `n = 2`, `n′ = 1` | increasing on `{1,2}`: `(1,2,3)`, `(1,3,2) = s₂`, `(2,3,1) = s₁s₂`; `s₂s₁ = (3,1,2)` is not; `ψ₁e(ν,ν′) = ι(ψ₁⊗1)` | holds | none |
| §3.1 `Res` of `R e(𝐤)` (KL I Prop. 2.19) | `Res_(αⱼ,αᵢ) R e(ij)` | only `u = s₁`, `𝐢𝐣 = ji`, degree `−(αᵢ,αⱼ)`; equals the coefficient of `θⱼ⊗θᵢ` in the §5.1 Check | holds | none |
| §3.2 against KL I Prop. 2.18 | dictionary `(ν,ν′,ν″,ν‴;λ) → (λ,λ′,ν,ν′;μ)` | shift `−λ·(ν′+λ−ν‴)` becomes `−(μ, λ′+μ−ν′) = −(μ, ν−λ+μ)`; both tensor factors and `R′` match term by term | holds | none |
| §3.2 Check | `A₁` all `αᵢ`; `B₂`, `d = (1,2)`, all `α₁+α₂` | `A₁`: `μ = 0` shift `0`, `μ = αᵢ` shift `−2dᵢ`; `B₂`, `c = 1`: `μ = α₁` gives `−2`, `μ = α₂` gives `−4` | holds | none |
| §3.2 shift against the §4.1 twist | `|x₂| = μ`, `|x₁′| = ν−λ+μ` | `q^(−(μ, ν−λ+μ))` on both sides; §4.1 uses Layer 2 only | holds; §4.1 not in the *Needs:* line | N01 |
| §3.3 divided powers, `m = 2` | `dᵢ = 1, 2` | `(x₁∂₁)² = x₁∂₁` from `∂₁x₁ = x₂∂₁+1`; image `−y₁ψ₁`; `(y₁ψ₁)² = −y₁ψ₁`; `(1+q^(2dᵢ))q^(−dᵢ) = qᵢ+qᵢ⁻¹`: `q+q⁻¹`, `q²+q⁻²` | holds | none |
| §3.4 degrees of `d_k` | general `m`, `k` | `c_k − c_(k+1) = dᵢ(m−1−2k)`; word: `k` crossings of degree `−2dᵢ` and one of `−dᵢaᵢⱼ = dᵢ(m−1)` | equal | none |
| §3.4 sign of `η_k` (Rouquier Lemma 3.13) | `n = m+1` strands | `(−1)^(i+n)t_st⁻¹ = (−1)^(k+m+1)tᵢⱼ⁻¹` | agrees | none |
| §3.4 `A₂` Check, all parameters | polynomial representation, `Qᵢⱼ = Tu+S+Uv`, 81 monomials (3 colourings × exponents ≤ 2) | the three words give `−T E₀`, `T E₂`, `T e(iji)`; `U` in place of `T` fails; `E₀ψ₂ψ₁E₁ = E₂ψ₁ψ₂E₁ = 0`; `E₁ψ₂E₂(y₁) = y₁(Ty₃+S+Uy₂)`; braid defect on `e(iji)` is `T` | all hold | none |
| §3.4, `m = 2`, against KL I Prop. 2.13 and the §5.2 Check | `A₂` | `c₀ = c₂ = 1`, `c₁ = 0`: `P(ji^(2)) ⊕ P(i^(2)j) ≅ P(iji)`, no shift | consistent | none |
| The ten moved citations (§§4.2, 4.3 twice, Layer 5 opening, 5.1 three times, 6.2 twice, Tau Ceti contract) | each target | unsigned grading, `ψ_û` freeness, Frobenius, induction product in §3.1; Mackey in §3.2; `e(β,i^(m))` and `[P(i^(m))]` in §3.3; Serre in §3.4 | each found where cited | none |
| §5.2 *Needs:* (untouched) | line 788 | "Layer 3 (Frobenius reciprocity)"; the object is §3.1 | resolves; differs from the description's rule | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 (changed line 757) | QuantumEnvelopingAlgebras §1.3a | yes, on main | yes: `J = I_S` (`halfRadical_eq_serreKernel`), so `f` is presented by the Serre relations | only "Layer 3" → "§3.4" changed beside it; the new *Needs:* lines of §§3.1–3.4 cite no other roadmap |

- Source locators checked against the text: 9. Khovanov–Lauda I (arXiv:0803.4121v2): Prop. 2.13 p. 29 (KL08 line 1173); Props. 2.16, 2.18 p. 32 (lines 1301, 1322); Prop. 2.19, Lemma 2.20 p. 34 (lines 1370, 1389). Rouquier (arXiv:0812.5023v1): Lemma 3.13 p. 27 (Rou08 line 1324); Prop. 4.2 pp. 32–33 (line 1581). Khovanov–Lauda II (arXiv:0804.2080v1): Prop. 6 p. 12, Cor. 7 p. 13.
- Library declarations opened at the pin: `TauCeti.InternalGrading.tensorProduct` (`TauCeti/Algebra/Module/GradedModule/TensorProduct/Basic.lean`), `TauCeti.BalancedTensorProduct` (`TauCeti/LinearAlgebra/TensorProduct/Balanced/Basic.lean`), `TauCeti.GradedModuleCat.bimoduleModuleTensor` (`TauCeti/Algebra/Category/GradedModuleCat/BimoduleTensor/Basic.lean`); Mathlib's Matsumoto TODO (`Mathlib/GroupTheory/Coxeter/Basic.lean`).
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras §1.3a on main. TensorProductAlgebrasAndKnotHomology and TwoKacMoodyAlgebras (open) cite "KLRAlgebras Layer 3" eight times; the layer keeps its id and title, so all resolve. No roadmap cites a §3.x of this one.
- Dependency check: `depcheck: 29 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new *Needs:* lines point only to §§0.3, 1.1–1.2, Layer 2 and earlier sections of Layer 3.
- Elaboration of `Suggested.lean` at the pins: 17 `sorry` warnings and nothing else. The diff does not touch the file; the six signatures flagged for a lost binder lost only `[DecidableEq ι]`.
- Record: merge base against head, nothing removed or retitled (7 layers, same ids and titles); 4 headings and 4 *Needs:* paragraphs added, 10 lines with moved citations. The pull request changes 87 files, all READMEs in folders named as its own.
- Pull-request text: title and entry "KLRAlgebras: 3 → 4" agree with the head (Layer 3 has four sections, no text moved); the one deviation is C01.
- Seeded sample: §§3.1–3.4 checked at their locators; the changed lines of §§4.2, 4.3, 5.1, 6.2 are citation moves next to no new locator (Lemma 2.20 beside the §4.3 line was read). §§0.1, 1.1–1.3, 4.1, 5.2, 6.1 are untouched and unaffected.

Overlap check: read KacMoodyPartII, QuantumEnvelopingAlgebras, KacMoody (main) and TensorProductAlgebrasAndKnotHomology, TwoKacMoodyAlgebras (open); induction, divided powers and the Serre decomposition are owned here and cited by the two open roadmaps as "KLRAlgebras Layer 3"; `f` and its Serre presentation are QuantumEnvelopingAlgebras', `f_A` and `V_A(λ)` KacMoodyPartII's, both cited here; nothing else shared, and the change moves no ownership.

Source independence: changed passages only; 18 passages (4 headings, 4 *Needs:* paragraphs, 10 moved citations) and the Layer 3 items at 9 locators compared with 3 sources (Khovanov–Lauda I, II, Rouquier 2-KM), none shared beyond standard names and formulas; largest share of the README's locators Kang–Kashiwara, not reopened since no changed passage cites it; arrangement not compared (the diff adds, removes and reorders no layer; the new sections keep the items' existing order, which differs from Khovanov–Lauda I's, where Prop. 2.13 precedes the induction section).

Research link: Layers 2 and 5 are the basis and categorification theorems of Khovanov–Lauda (2009, 2011) and Rouquier (2008, 2012); §3.4 is Rouquier's categorical Serre relation (2-KM Lemma 3.13, Prop. 4.2), which Kang–Kashiwara (2012) use for Layer 6. Rests on the README's references and the three sources read.

## Not verifiable

- The locators of §§0.1, 0.2, 0.3, 1.1–1.3, 4.1, 4.2, 5.2, 6.1 were not reopened: untouched and unaffected by this change.
- The other open pull request that changes this folder was not read (its head was not given); the overlap report says the two merge cleanly.

Automatic checks set aside as false positives: the word "TODO" in §0.1 describes Mathlib's own Coxeter file, which does list Matsumoto's theorem as a TODO; the five backticked names in the Provenance table are declarations of the external formalization named there, labelled as such, not names this roadmap claims to declare.

## Source issues

- **Error** in Khovanov–Lauda I (arXiv:0803.4121v2) at Proposition 2.16, printed p. 32: the source says the truncated algebra is a free graded left module, on basis elements that are sums over all colourings and so not homogeneous; it should be free as an ungraded module and graded projective, not graded free; affects nothing.

## For the human reviewers

- none
