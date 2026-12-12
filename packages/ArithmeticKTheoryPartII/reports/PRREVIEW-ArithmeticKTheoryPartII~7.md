# Review of ArithmeticKTheoryPartII (pull request #5277 at 21ea728)

**Verdict:** accepted

**Summary.** An incremental re-review of the seven lines changed since `4d3c1d3`, and of the pull request's title and description against this head. The change repairs the earlier correction on the Artin formula: §5.1 and the contract on ComplexMultiplicationAndExplicitReciprocity now send the class of the translating line to the inverse of the product of lift differences, a ℚ(√−23) Check separates the two formulas, and §6.2 carries the resulting sign; each was recomputed and holds. There are no findings. Two small corrections and one format note remain, none blocking: eleven supplier gaps inherited from `main`, a clause §6.3 could take now that §6.2 has a sign, and extraction-line locators. The title and description hold at this head for this roadmap. Nothing is left for a human to decide.

## C01 — Untouched text: eleven supplier contracts are still declared as gaps

Lines 973, 983, 989, 1027, 1037, 1043, 1057, 1059, 1065, 1079 and 1089 of `## Exact supplier contracts` each say what another roadmap "must provide", so the statements that §§0.4, 0.5, 4.2, 5.1, 7.3, 7.7 and Layer 8 rest on are stated nowhere yet. All eleven are on `main`; this pull request adds none, and the one it edits (line 1027, the CM contract) now asks for the true formula. The repair for each, in a separate pull request: state it in its supplier as a new section at the end of the layer the contract names and cite it, or state it here if it is special to this roadmap. For the CM contract the description gives the reason it stays: ComplexMultiplicationAndExplicitReciprocity §2.2 treats only automorphisms fixing the reflex field, which I confirmed (its dictionary takes `σ∈Aut(ℂ/E*)`).

## C02 — §6.3 does not say that the map from the universal extension is minus the Artin–Bott identification on kernels

With §6.2 now reading "this map is minus the identity" (line 634), an implementer of §6.3 who compares the arithmetic extension with the initial object of §5.4 has to know which identification of the kernel with `H₁(G_q,⟨c⟩;μ_q^(⊗(2k−1)))` the comparison induces. Line 651 says the kernel "is canonically H₁(…) through Artin–Bott transfer", which stays true, and initiality is unaffected since minus the identity is an isomorphism; but the unique map of extensions over the identity of `μ_q^(⊗(2k−1))` restricts on kernels to minus the inverse of the Artin–Bott isomorphism, by §6.2. Would add one clause to line 650 saying so ("and the map from the universal extension of §5.4 is minus this identification, by §6.2").

## N01 — Extraction-line locators remain, also in the two changed paragraphs

Lines 528 and 634 end "FGV line 1624" and "FGV line 1874", and the Check of §3.5 (line 392) keeps "FGV lines 80–85"; a reader holding FGV cannot resolve them, and the theorem, equation and page numbers beside them already give the place. Would drop them; the form recurs in untouched locators throughout.

## Previous findings

- The previous review, of `4d3c1d3`, had no findings (no R-numbered point). Its small corrections and format note:
- C01 (Artin formula of §5.1 and of the CM contract inverted) — repaired: lines 528 and 1027 read "sends [X] to the inverse of the product over τ ∈ Φ of w_(στ)⁻¹ σ w_τ"; line 538 adds the ℚ(√−23) Check; line 634 reads "minus the identity". The repair leaves one clause to add in §6.3 (C02).
- C02 (eleven inherited gaps) — not repaired: the eleven "must provide" paragraphs stand. Raised again as C01.
- N01 (locator "FGV lines 80–85") — not repaired: line 392 unchanged. Raised again as N01.
- Seeded sample: of the fifteen sampled targets (§§0.2, 1.2, 2.2, 2.4, 3.3, 3.4, 4.4, 5.4, 6.2, 7.1, 7.2, 7.6, 8.4, 8.5, 8.6) only §6.2 lies in the changed passages; its locator (FGV §7.3, equations (7.13)–(7.19), pp. 41–42) was read again and the sign recomputed (table below).

## Verified sound

| Statement | Instances | This roadmap's side | Source or supplier side | Result |
|---|---|---|---|---|
| §5.1 Artin image of [X] (lines 528, 1027, changed) | E=ℚ(√−23), Φ={id}, σ fixing E, w⁻¹σw=Frob_𝔭, 𝔭∣2 | inverse of the single factor: Frob_𝔭⁻¹ | CMER §2.2: lattice a⁻¹I under arithmetic Art(a); σ(ℂ/O)=ℂ/𝔭⁻¹, X≅𝔭⁻¹, Art[X]=Frob_𝔭⁻¹ | agree |
| same, the other type | Φ={c}, same σ | factor (cw)⁻¹σ(cw)=c_H⁻¹γc_H=γ⁻¹=Frob_𝔭⁻¹; inverse Frob_𝔭 | H₁=𝔭⁻¹ with conjugate action ≅ 𝔭̄⁻¹∼𝔭; Art[X]=Frob_𝔭 | agree; uninverted formula fails here too |
| same, σ not fixing E | E imaginary quadratic, σ=cσ′, w⁻¹σ′w=Frob_𝔭, Φ={τ} | w_(cτ)⁻¹σw_τ=w⁻¹c⁻¹cσ′w=Frob_𝔭; inverse Frob_𝔭⁻¹ | c(ℂ/𝔭⁻¹): lattice conj(𝔭⁻¹) with conjugated action ≅ 𝔭⁻¹; Art=Frob_𝔭⁻¹; type {cτ}=σΦ | agree |
| same, σ=c | any Φ | each factor w_(cτ)⁻¹cw_τ=1; inverse 1 | README Check: X=(O,−1), trivial class | agree |
| New Check of §5.1 (line 538) | −23≡1 mod 8, so 2 splits; norm form x²+xy+6y² | "=2 has no integer solution": y=0 gives x²=2; y≠0 gives ≥23/4 | h(−23)=3, [𝔭] of order 3; Frob_𝔭≠Frob_𝔭⁻¹ | true; separates the two formulas |
| Type of ℂ/O_E under the Conventions | b(x,y)=εx·ȳ, ε=it | Im τ(b(x,x))=t∣x∣²>0 for τ=id iff t>0 | −Tr b(ix,x)=2t∣x∣²: definite, identity type | Check's "Φ identity" consistent |
| §6.2 sign (line 634, changed; sampled) | g∈Gal(H_q/K_q), m∈M_q | [g⁻¹]⊗m=−[g]⊗m; map is −identity; class −[σ]·coefficient | FGV (7.17): 0=g⊗g⁻¹m+g⁻¹⊗m, g fixes μ_q; (7.18)–(7.19) with the inverse product give −Σσ⊗ϕ(ζ)=−σ⊗c_H(…) | agree |
| §6.2 Check σ=c under the new sign | σ=c | α(c,m)=0 | −[c]⊗m=0 in the relative quotient | still true |
| §6.3 initiality after the sign | any q,k | kernel map −identity | an isomorphism; map of extensions an isomorphism | unaffected (C02 for the clause) |

The rows for untouched statements stand as in the previous review, of `4d3c1d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1 (lines 528, 538) | ComplexMultiplicationAndExplicitReciprocity §2.2 | yes, at this head, "2.2 Reflex ideals, torsion and polarization" | yes: "Ideals change the lattice by NΦ(a)⁻¹"; "For an elliptic quadratic type, the lattice is a⁻¹I under arithmetic Art(a)", for σ fixing the reflex field; the Check's σ fixes E=E* | §2.2 not changed by this pull request; the general σ is the declared contract (C01) |
| §5.1 Needs | ComplexMultiplicationAndExplicitReciprocity §§2.1, 1.2 | yes | unchanged use: polarized lattice data, Serre tensor | |
| §5.1 Needs | ClassFieldTheory Layers 11, 13 | yes, on main | unchanged use: arithmetic Artin map, class fields | |
| Contract (line 1027) | ComplexMultiplicationAndExplicitReciprocity §§1.2, 2.1–2.2 | yes | declared as not supplied for arbitrary σ; inherited gap | |
| §6.2 (line 634) | §5.1, §0.5, §5.3 of this roadmap | yes | yes: the inverse of §5.1 and the bar relation of §5.3 | no cross-roadmap citation |

- Source locators checked against the text: 2 (FGV Theorem 6.6(i) with equation (6.3), p. 36, FGV lines 1624–1636; FGV §7.3, equations (7.13)–(7.19), pp. 41–42, FGV lines 1874–1965), and FGV (2.11), FGV line 710–720, for the Artin normalization. (6.3) prints the product without inverse, as line 528 now says.
- Supplier text opened: ComplexMultiplicationAndExplicitReciprocity Conventions ("Artin and ideals") and §2.2 at this head; ClassFieldTheory Layers 11 and 13 headings on main.
- Cross-roadmap citations of the changed lines resolved: 4 rows above, none missing.
- Automatic checks: every check passed; none set aside. Dependency check: `depcheck: 37 roadmaps, 180 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives four `sorry` warnings (lines 61, 104, 135, 158) and nothing else; the file is unchanged by this pull request and states nothing about the cocycle sign.
- Record: against the merge base, 25 changed lines in the README (12 insertions, 13 deletions), no heading, layer or Lean declaration removed, added or retitled. The pull request changes 23 READMEs and 3 Lean files, all in its own roadmap folders.
- The pull request's text against this head, for this roadmap: the note "The Artin formula in ArithmeticKTheoryPartII is corrected" holds sentence by sentence (lines 528, 538, 634, 1027; §2.2 restricted to `Aut(ℂ/E*)`); "every contract is untouched except ArithmeticKTheoryPartII's" holds; the row keeping `cm-arbitrary-automorphism` declared holds; "IntegralIwasawaTheory | §4.6, §12.7 | … ArithmeticKTheoryPartII (§12.7)" holds. Counts recomputed at this head: 31 new unit headings in 15 suppliers, 14 rows of declarations not closed, 23+2+1+4=30. No sentence contradicted, no change to this folder left unstated. The quoted description is cut in its last note; what follows the cut was not read.

Overlap check: read ArithmeticKTheory, KTheoryFiniteLocalFields, StableHomotopyKTheory (on main; the third list is empty); the reciprocity dictionary for automorphisms fixing the reflex field is owned by ComplexMultiplicationAndExplicitReciprocity §2.2 and cited here; nothing else shared by the changed passages. The open pull requests that also change this folder merge cleanly with this head or conflict only in other folders of this pull request (EllipticCurveModularityPartII, ComplexMultiplicationAndExplicitReciprocity), which their own reviews treat.

Source independence: changed passages only; 4 changed passages compared with FGV (Theorem 6.6, §7.3) and with ComplexMultiplicationAndExplicitReciprocity §2.2, none shared (the longest common run is the formula itself); largest share FGV, about 94 of 116 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8 and 8.1, resting on Borel (1974), Mirzaii–van der Kallen (2002) and the Mazur–Wiles Bernoulli criterion now cited from IntegralIwasawaTheory §12.7; from the README Summary and FGV §1.1.1.

## Not verifiable

- charney1987, Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- Milne's statement of the main theorem of complex multiplication (his Theorem 4.2), which FGV cites for (6.3), was not opened; the corrected formula rests on the four instances computed above and on ComplexMultiplicationAndExplicitReciprocity §2.2.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the image of the translating line X under its arithmetic Artin map (2.11) is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class, since for ℚ(√−23), identity type and σ restricting to Frobenius at 𝔭 over 2, the conjugate of ℂ/O is ℂ/𝔭⁻¹; affects a stated result.
- **Error** in FGV at §7.3, the formula after (7.19), p. 42: the source says the cocycle α(σ,x) is the class of σ⊗x; it should be minus that class once (6.3) carries its inverse, by the source's own relation (7.17); affects the proof.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j and says p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!; affects a stated result.

## For the human reviewers

- none
