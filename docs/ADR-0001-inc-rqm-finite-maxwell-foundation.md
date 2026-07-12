# ADR-0001: Inc–RQM有限格子ゲージ基盤と物理主張境界

- **Status**: accepted
- **Date**: 2026-07-12
- **Deciders**: Jun Kawasaki

## Context

IncとRelational Quantum Mechanicsを共通形式へ写す構想は、境界、向き、
多重度、gluing、観測者相対記録を同じ語彙で扱える一方、世界観の提示だけでは
物理理論にならない。最低限、作用、変分、細分化、既知理論との極限比較を
機械検証し、どこまでを導出済みと呼ぶかを固定する必要がある。

既存の `com-junkawasaki/inc` Lean実装は有限境界、向き、多重度、gluing、
境界行列、ラプラシアン、具体的な `∂²=0` を持つ。この実装を再定義せず、
固定commitから依存して物理層を構築する。

## Decision

1. `IncidenceCore.Incidence` の `Endpoint.sign` と `mult` を符号付き境界係数
   `B(c,e)`へ損失なく写す。
2. 有限アーベル物理層を
   `F=BA`, `S[A]=1/2‖BA‖²-J·A` と定義し、第一変分から
   `BᵀBA=J` を導く。
3. 解析的U(1)はMathlibの複素単位円を使用し、Born干渉、Wilson作用、
   ゲージ不変性を証明する。
4. 細分化は可換条件 `B_f P=B_c` で認証し、曲率、作用、source coupling、
   有限方向変分の保存を要求する。
5. 連続極限の現時点の主張は次に限定する。
   - 定数場: `(1-cos(h²F))/h⁴ → F²/2`
   - 非一様有限cell標本:
     `|S_W-S_M| ≤ h⁴(5/96)Σ|F_c|⁴`
   - gauge-fixed coercivity `α` が与えられた場合:
     `‖A_h-A*‖≤ε/α`
6. `sorry` とLean `axiom` を許容せず、参照計算を `verify.sh` の失敗条件にする。

## Consequences

- Inc境界から離散Maxwell方程式までが一般有限定理として接続される。
- TRL 4の主張は有限アーベル格子ゲージ/RQM観測プロトタイプに限定される。
- Born則は導出ではなく解析的応答として採用している。
- 連続Maxwell PDEの解収束は未達である。残件は、具体的幾何メッシュ列、境界条件、
  一様coercivity、補間残差、格子最小解の収束である。
- 非アーベルYang–Mills、フェルミオン、重力、標準模型、統一理論は本ADRの
  成熟度主張に含めない。

## Verification

```bash
./verify.sh
```

期待する最終markerは `INC_RQM_TRL4_VERIFY_PASS` である。
