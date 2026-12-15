#import "../template.typ": *

#show: notes.with(title: "随机抽样课堂笔记")
#let MSE = "MSE"
#let Var = "Var"
#let Cov = "Cov"
#set text(font:"LXGW WenKai")

= 简单随机抽样
== 定义
#definition[
  从$N$ 个单元的总体中抽取$n$ 个单元，共有$C_(N)^(n)$ 种可能的样本，若每一个样本被抽中的概率相等，则称这种抽样方法为简单随机抽样(SRS,simple random sampling)
]
#proposition[
  从总体中逐个不放回的抽取单元，每次从尚未入样的单元中等概率的抽取一个，直到抽取$n$ 个样本为止。这样的抽样是简单随机抽样。
]
我们可以分出两类简单随机抽样
+ *有放回随机抽样* ： 每次抽取的编号服从${1,2,3,#sym.dots.h,N}$ 的均匀分布\
  他的特点如下：
  - 总体中的一个样本可能被多次选中
  - 重复的单元没有提供额外的信息，浪费了抽样的机会
+ *不放回的简单随机抽样* ： 如上面的定义 \
  特点为：
  - 抽样的单元不会重复
  - 相同的抽样机会包含更多（相对于有放回）的信息。
== 均值与方差
#theorem[
  如果$overline(Y)$ 是总体均值，$overline(y)$ 是样本均值，则$EE overline(y) = overline(Y)$
]

#proof[
  $overline(y)_(k) = (1)/n sum_(i in Omega_(k)) Y_(i)$,故
  $ EE overline(y) &= sum_(k=1)^(M) PP(Omega_(k)) overline(y)_(k) \ &= sum_(k=1)^(M) (1)/M (1)/n sum_(i in Omega_(k)) Y_(i) \ &= (1)/(M n) sum_(i=1)^(N)sum_(k:i in Omega_(k)) Y_(i)\ &= (1)/(M n) C_(N-1)^(n-1) N overline(Y) \ &= overline(Y) \ $
  其中$M = C_(N-1)^(n-1)$
]

#theorem[
  在不放回简单随机抽样下，方差和均方误差为
  $ "MSE"(overline(y)) = Var(overline(y)) = (1-f)/(n) S^(2) = ((1)/n - (1)/N) S^(2) $
  其中，$f = (n)/N$ 为抽样比，$1-f$ 记作有限总体校正系数，$S$ 为总体标准差。
]
#proof[
  考虑随机变量$a_(i) = cal(1)_(Y_(i) in Omega_(k))$ 代表第$i$ 个样本是否被抽样到。
  $ Var(overline(y)) &= (1)/n^(2) Var(sum_(i=1)^(N) Y_(i)a_(i))\ &= (1)/n^(2) sum_(i,j) Cov(Y_(i)a_(i),Y_(j)a_(j))\ &= (1)/(n^(2)) (sum_(i=1)^(N) Y_(i)^(2)Var(a_(i)) + sum_(i!=j)Y_(i)Y_(j)Cov(a_(i),a_(j))) \ $ 
  简单的组合数学告诉我们，$EE a_(i) = PP a_(i) = (C_(N-1)^(n-1))/(C_(N)^(n)) = (n)/(N)$,$EE a_(i)^(2) = PP a_(i) = (n)/(N)$ 而
  $ EE a_(i)a_(j) = PP a_(i)a_(j) = (C_(N-2)^(n-2))/(C_(N)^(n)) = (n(n-1))/(N(N-1)) $ 
  因此,
  $ Var(a_(i)) = EE (a_(i)^(2)) - (EE a_(i))^(2) = (n)/N -(n^(2))/(N^(2)) $
  $ Cov(a_(i),a_(j)) = EE a_(i)a_(j) - EE a_(i) EE a_(j) = (n(n-1))/(N(N-1)) - ((n)/(N))^(2) $ 
  故
  $ Var(overline(y)) &= (1)/(n^(2)) (sum_(i=1)^(N) Y_(i)^(2) (N n - n^(2))/(N^(2)) + sum_(i!=j)Y_(i)Y_(j)((n(n-1))/(N(N-1)) - ((n)/(N))^(2))) \ &= (1)/n^(2) (n(N-n))/(N^(2)(N-1)) ((N-1)sum_(i=1)^(N) Y_(i)^(2) - sum_(i!=j)Y_(i)Y_(j)) \ &= (1)/n^(2) (n(N-n))/(N^(2)(N-1)) ( N sum_(i=1)^(N) Y_(i)^(2) - sum_(i,j)Y_(i)Y_(j)) \ &= (1)/n^(2) (n(N-n))/(N^(2)(N-1)) (N sum_(i=1)^(N) Y_(i)^(2) - N^(2)overline(Y)^(2)) \ &= (1)/n^(2) (n(N-n))/(N(N-1))(sum_(i=1)^(N) Y_(i)^(2) - N overline(Y)^(2)) \ &=(1)/n^(2)
  (n(N-n))/(N(N-1)) (N-1) S^(2) \ &=(1/n - 1/N) S^(2) $ 
]

#theorem[
  不放回的简单随机抽样样本方差是总体方差的无偏估计。
]
#proof[
    $ EE s^(2) &= EE (1)/(n-1) sum_(i=1)^(n) (y_(i)-overline(y))^(2) \ &= (1)/(n-1) EE sum_(i=1)^(n) (y_(i) - overline(Y) + overline(Y) - overline(y))^(2) \ &= (1)/(n-1) (sum_(i=1)^(n) EE(y_(i)-overline(Y))^(2) + 2EE(overline(Y)-overline(y))sum_(i=1)^(n)(y_(i)-overline(Y)) + n EE(overline(Y)-overline(y))^(2)) \ &= (1)/(n-1) (EE sum_(i=1)^(N) (Y _(i) - overline(Y))^(2) a _(i) -2 n EE(overline(Y) - overline(y))^(2) + n EE(overline(Y) - overline(y))^(2)) \ &= (1)/(n-1) (EE sum_(i=1)^(N) (Y_(i)-overline(Y))^(2)a _(i) - n Var(overline(y))) \ &= (1)/(n-1) ((n(N-1))/(N)S^(2) - (N-n)/(N)S^(2)) \ &= S^(2) \ $
]
由于实际中的数据大多为轻尾的，我们可以认为大部分情况下大数定律依然成立。
考虑方差的估计$hat(Var)(overline(y)) = s^(2)$ ，则我们有区间估计
#theorem[
  在不放回简单随机抽样下，当$N,n$ 足够大的时候，$overline(y)$ 具有正态性，进而有区间估计
  $ [overline(y) - z_(1-(alpha)/2)sqrt(hat(Var)(overline(y))) , overline(y)+z_(1+(alpha)/2) sqrt(hat(Var)(overline(y)))  ] $ 
]

=== 简单的应用：比例
考虑被一个性质划分的总体及其上面的一个样本，$P$ 来标记符合这个性质的比例，即
$ Y_(i) = cases(
    1 quad Y_(i) in C ,
    0 quad "otherwise"
) $
$ P = (1)/N sum_(i=1)^(n) Y_(i) $ 
则根据上面的公式，我们有
$ p = EE overline(y) = EE overline(Y) = P $ 
$ Var(overline(y)) = (1-f)/(n) S^(2) = (1-f)/(n) (N P(1-P))/(N-1) $ 

== 样本量的确定
一般的抽样调查中，样本量越大那么调查的方差和MSE就会越小。但同样的，调查的成本会增加。
确定样本量的因素主要考虑两点：
+ 实际的成本限制
+ 需要的精度要求

=== 费用限制
假设成本满足$c = c_(0)+n c_(1)$,在成本限制为$C$ 的情况下，$n<=(C-c_(0))/(c_(1))$ 

=== 精度要求 <req:var>
通常我们有四种精度描述
+ 估计量的方差不大于某个值 $Var(hat(theta)) <= V_(0)$ 
+ 估计量的变异系数不超过某个值 $sqrt(Var(hat(theta)))/theta <= C_(0)$ 
+ 在$1-alpha$ 的置信度下，估计量的绝对误差小于$d$,即$PP (abs(hat(theta)-theta) <=d) >= 1-alpha$ 
+ 在$1-alpha$ 的置信度下，估计量的相对误差小于$d$,即$PP (abs((hat(theta)-theta)/theta) <=d) >= 1-alpha$ 

==== 精度要求1
$ ((1)/n - (1)/N)S^(2)<=V_(0) <=> n>=(n_(0))/(1+n_(0)/N) $
其中，$n_(0) = S^(2)/V_(0)$ 

==== 精度要求2
$ sqrt(Var(overline(y)))/overline(Y) <=C_(0) <=> Var(overline(y)) <= C_(0)^(2)overline(Y)^(2) $化归为1的情形，故
$ n>=(n_(0))/(1+(n_(0))/(N)) $ 其中$n_(0) = S^(2)/(C_(0)^(2)overline(Y)^(2))$

==== 精度要求3
考虑估计量$overline(Y)$,根据$overline(Y)$ 的正态性，$(|hat(overline(Y)) - overline(Y)|)/sqrt( (Var(hat(overline(Y)))) ) ~> N(0,1)$ 
故该条件等价于$ (d)/(sqrt((Var(hat(overline(Y)))))) >= z_(1-(alpha)/2) <=> Var(hat(overline(Y))) <= ((d)/(z_(1-(alpha)/2)))^(2) $
化归为要求2
 
==== 精度要求4
$ PP (abs((hat(overline(Y))-overline(Y))/overline(Y)) <=d) >= 1-alpha <=> PP (abs((hat(overline(Y))-overline(Y))<=d overline(Y)) <= 1-alpha $ 
化归为要求3

== 利用辅助信息：比估计和回归估计
=== 比估计 <ass:R>
首先将上面的记号推广到多维情景
$ S_(bold(Z))^(2) = (1)/(N-1) sum_(i=1)^(n) (bold(Z)_(i)-overline(bold(Z)))(bold(Z)_(i)-overline(bold(Z)))^(tack.b) $
$ EE overline(bold(z)) = overline(bold(Z)) $
$ EE s_(overline(bold(z)))^(2) = S_(overline(bold(Z)))^(2) $ 
$ Var(overline(bold(z))) = (1-f)/(n) S_(bold(Z))^(2) $ 
$ Var(overline(bold(Z)))^(-(1)/2) (bold(Z) - overline(bold(Z))) ~> N(bold(0),bold(I)) => (bold(Z) - overline(bold(Z)))Var(overline(bold(Z)))^(-1)(bold(Z) - overline(bold(Z))) ~> Chi^(2)_(n) $ 

同时，我们有delta方法
$ g(overline(bold(z))) ~ g(overline(bold(Z))) + (partial g)/(partial z) |_(z = overline(bold(Z))) (overline(bold(z))-overline(bold(Z))) $ 
故，
$ g(overline(bold(z))) ~ N(g(overline(bold(Z))),((partial g)/(partial z) |_(z = overline(bold(Z))))^(tack.b) Var(overline(bold(z)))(partial g)/(partial z) |_(z = overline(bold(Z)))) $ 
对于二维统计量$bold(Z)=(Y,X)^(tack.b)$,考虑比率统计量$R = overline(Y)/overline(X)$,使用估计量$hat(R) = (overline(y))/(overline(x))$ 
#theorem[
  + $EE hat(R) approx R$ 
  + $Var(hat(R)) approx (1)/(overline(X)^(2)) (1-f)/(n)(s_(y)^(2)-2R s_(x y)+R^(2)s_(x)^(2))$
]
#proof[
  考虑$f(bold(z)) = (y)/(x)$,则$(partial f) / (partial bold(z)) = ((1)/x , -(y)/(x^(2)))^(tack.b)$
  有delta方法，
  $ f(overline(bold(z))) = f(overline(bold(Z))) + (((1)/x , -(y)/(x^(2)))|_(bold(z) = overline(bold(Z))))^(tack.b) (overline(bold(z)) - overline(bold(Z))) $ 
  因此，
  $ f(overline(bold(z))) = hat(R) ~> N(R,(1)/(overline(X)^(2)) (Var(overline(y))-2R Cov(overline(x),overline(y)) + R^(2)Var(overline(x)))) $ 
  即
  $ EE hat(R) = R $
  $ Var(hat(R)) = (1)/(overline(X)^(2)) (1-f)/(n) (S_(y y)^(2) -2R S_(x y) + R^(2) S_(x x)^(2)) $ 
]
#theorem[
  方差的渐进无偏估计为$ hat(Var)(hat(R)) = (1)/(overline(X)^(2)) (1-f)/(n) (s_(y y)^(2) -2 hat(R) s_(x y) + hat(R)^(2) s_(x x)^(2)) $ 
]
#proof[
  根据样本方差是总体方差的无偏估计即得
]

因此，在已知$overline(X)$ 的信息情况下，我们可以利用比估计来估计$overline(Y)_(R) = hat(R) overline(X)$.
我们有如下性质
#proposition[
  + $EE(hat(overline(Y)_(R))) approx overline(Y)$ 
  + $Var(hat(overline(Y)_(R))) approx (1-f)/(n) (S_(y y)^(2) -2 R S_(x y) + R^(2) S_(x x)^(2))$
  + $hat(Var)hat(overline(Y)_(R)) = (1-f)/(n) (s_(y y)^(2) -2 hat(R) s_(x y) + hat(R)^(2) s_(x x)^(2))$
]
如何判断与简单估计的更优性？考虑方差的差
$ Var(hat(overline(Y))) - Var(hat(overline(Y)_(R))) = (1-f)/(n) S_(y y)^(2) - (1-f)/(n) (S_(y y)^(2) -2 R S_(x y) + R^(2) S_(x x)^(2)) \ = (1-f)/(n) (2R S_(x y) - R^(2)S_(x x)^(2)) $
#proposition[
  当$2R S_(x y) - R^(2)S_(x x)^(2)>=0$时，比估计更优（方差更小），在实际应用中，通常比$R$ 为正，因此当
  $ rho > (R S_(x x))/(2 S_(y y)) $ 
  比估计更好，其中$rho S_(x x)S_(y y) = S_(x y)$
]

=== 回归估计 <ass:re>
回归估计不要求像比估计一样两个变量之间的正比例关系，回归估计可以考虑更一般的线性关系，并且可以利用更多的额外信息。
在简单不放回随机抽样下，总体均值的回归估计为
$ hat(overline(Y)_(l r)) = overline(y) + beta(overline(X)-overline(x)) $ 

#theorem[
  在$beta$ 已知的情况下，我们有
  + $EE(hat(overline(Y)_(l r))) = overline(Y)$ 
  + $Var(hat(overline(Y)_(l r))) = (1-f)/(n) (S_(y y)^(2) - 2 beta S_(x y) + beta^(2)S_(x x)^(2))$
]
#proof[
  $ EE(hat(overline(Y)_(l r))) &= EE(overline(y) + beta(overline(X)-overline(x))) \ &= EE(overline(y)) + beta EE(overline(X)-overline(x)) \ &= overline(Y) + beta times 0 \ &= overline(Y) \ $ 
    $ Var(hat(overline(Y)_(l r))) &= Var(overline(y) + beta(overline(X)-overline(x))) \ &= Var(overline(y) - beta overline(x)) \ &= Var((1)/n sum_(i=1)^(n) (y_(i)-beta x_(i))) \ &= (1)/(n ^(2)) Var(sum_(i=1)^(N) (Y _(i) - beta X _(i)) a _(i))  \ &= (1-f)/(n) (S_(y y)^(2) -2 beta S_(x y)+beta^(2)S_(x x)^(2)) \ $ 
  在这里我们用到了简单估计的方差公式。
]

如果$beta$ 未知（这也是大部分实际情况），我们需要$MSE$最小的估计 $hat(beta)$ ，又我们需要的统计量是近似无偏的，因此我们要$hat(beta)$ 最小化我的方差,即$hat(beta) = (S_(x y))/(S_(x x)^(2))$
 此时我们有
 #theorem[
   + $EE(hat(overline(Y)_(l r))) approx overline(Y)$ 
   + $Var(hat(overline(Y)_(l r))) = (1-f)/(n)(S_(y y)^(2) - 2 hat(beta) S_(x y) + hat(beta)^(2)S_(x x)^(2)) = (1-f)/(n) S_(y y)^(2) (1-rho^(2))$
   + $hat(Var)(hat(overline(Y)_(l r))) = (1-f)/(n) (n-1)/(n-2) s_(y y)^(2)(1-hat(rho)^(2))$ 
 ]
#remark[
    为什么这里的修正是 $n-2$?

    把它看作是线性模型 $y = alpha + x beta + epsilon$,这里的设计矩阵列满秩且为2，因此根据线性模型的结论，方差的无偏估计为 $(1)/(n - "rank"(X)) S ^(2) = (1)/(n-2) S ^(2)$  
]
可以看出，回归估计总是比简单估计更优。

同样的，通过做差，也可以得到回归估计比比估计更优。

== 子总体特征的估计
#definition[
  总体按照属性进行划分称为子总体。
]
假定总体有$N$ 个单元，指标为$Y_(i)$ ,若单元$i in D$则， $X_(i) = 1$，否则为0.
#definition[
  子总体的规模定义为$N_(D) = sum_(i=1)^(N) X_(i)$ 

  子总体的总和为$Y_(D) = sum_(i=1)^(N) Y_(i)X_(i)$

  子总体的均值为$overline(Y)_(D) = (Y_(D))/(N_(D))$
]

子总体总和$Y_(D)$的估计
#theorem[
  定义$Z_(i) = Y_(i)X_(i)$ 则
  + $hat(Y)_(D) = N overline(Z) = (N)/(n) sum_(i=1)^(n) Z_(i)$ 
  + $hat(Var)(hat(Y)_(D)) = N^(2) (1-f)/(n) s_(Z)^(2)$
]
子总体均值的估计，由于规模通常未知，我们做如下变换
$hat(overline(Y)_(D)) = (sum_(i=1)^(n) z_(i))/(n_(D)) = (overline(z))/(overline(x))$ 
因此可以使用比估计的方法去解决。

= 分层抽样
当总体内部存在明显的分层结构时，简单随机抽样会导致某些子总体代表性不足，影响估计的精度。因此我们通过属性对总体进行分层，再对于每一层进行抽样，推断总体的信息。
== 均值和方差
总体均值的估计量$overline(Y) = overline(y)_(s t)$ 有这些性质：
#theorem[
  + 无偏性：$EE(overline(y)_(s t)) = sum_(h=1)^(L) W_(h)EE(overline(y)_(h)) = sum_(h=1)^(L) W_(h)overline(Y)_(h) = overline(Y)$ 
  + 方差: $Var(overline(y)_(s t)) = sum_(h=1)^(L) W_(h)^(2)Var(overline(y)_(h)) = sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/(n_(h)) S_(h)^(2)$
  + 无偏估计： $hat(Var)(hat(y)_(s t)) = sum_(h=1)^(L) W_(h)^(2)Var(overline(y)_(h)) = sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/(n_(h)) s_(h)^(2)$
]

== 样本量的分配
同样先考虑成本问题，一般来说，每层抽样的成本是不一样的。那么成本约束为
$ sum_(h=1)^(L) c_(h)n_(h) <= V_(0) $
未知数个数比方程更多，没有解，我们考虑这样的分配
$ n_(h) = w_(h)n $
在分配给定的情况下，只有一个未知量n.
我们期望估计的方差最小，即
$ Var(overline(y)_(s t)) = sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/(n_(h)) S_(h)^(2) = sum_(h=1)^(L) W_(h)^(2) (1)/(n w_(h)) S_(h)^(2) - sum_(h=1)^(L) W_(h)^(2) (1)/(N_(h)) S_(h)^(2) $ 
根据权方和不等式，当$w_(h) prop abs(W_(h)S_(h))$ 时最小。因此分配给定了，进而样本量也确定。

=== 比例分配
如果每层样本层权与总体层权相同，即$w_(h) = W_(h)$那么我们称之为比例分配。
则
+ $n_(h) = n (N_(h))/(N)$ 
+ $overline(y)_(s t) = sum_(h=1)^(L) W_(h)overline(y)_(h) = sum_(h=1)^(L) W_(h) (1)/n_(h) sum_(i=1)^(n_(h)) y_(h i) = (1)/n sum_(h=1)^(L) sum_(i=1)^(n_(h)) y_(h i)$
+ $Var(overline(y)_(s t)) = sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/n_(h) S_(h)^(2) = sum_(h=1)^(L) W_(h)(1-f)/(n) S_(h)^(2) $

=== 最优分配
分层抽样中，在给定成本的条件下使得估计方差最小的分配称之为最优分配。
即
$ min Var(overline(y)_(s t)) = sum_(h=1)^(L) W_(h)^(2)((1)/n_(h) - (1)/N_(h)) S_(h)^(2) \ "s.t." C = c_(0)+sum_(h=1)^(L) c_(h)n_(h) $ 
考虑权方和不等式，$ n_(h) prop (W_(h)S_(h))/sqrt(c_(h)) $ 
结合$sum_(h=1)^(L) n_(h) = n$ 即得。

=== Nyman 分配
每层单位成本相同情况下的最优分配,即$w_(h) prop abs(W_(h)S_(h))$，称为Nyman分配。

== 样本量的确定
=== 成本控制
$ c_0 + n sum_(h=1)^(L) c_(h)w_(h) <= C => n<=(C-c_0)/(sum_(h=1)^(L) c_(h)w_(h)) $ 

=== 方差控制
与 @req:var 相同，不过将其中的估计量方差替换为本章的估计量方差

== 利用辅助信息
=== 分层下的比估计 <ass:Rh>
要估计比率$R = (overline(Y))/(overline(X))$ ，我们使用估计量$hat(R)_(C) = (overline(y)_(s t ))/(overline(x )_(s t))$
根据 @ass:R 的理论，我们有
+ $ EE hat(R)_(C) = R $
+ $ Var(hat(R)_(C)) &= (1)/(overline(X)^(2)) Var(overline(y)_(s t) - R overline(x)_(s t)) \ &= (1)/(overline(X)^(2)) sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/(n_(h)) (S_(y h)^(2) - 2 R S_(x h,y h) + R^(2)S_(x h)^(2))  \ $
+ $ hat(Var)(hat(R)_(C)) = (1)/(overline(X)^(2)) sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/(n_(h)) (s_(y h)^(2) - 2 R_(C) s_(x h,y h) + R_(C)^(2)s_(x h)^(2)) $ 

=== 分別比估计与联合比估计
考虑对于$R$的估计量，我们可以考虑分层的 $R_(h)$ 进行层权加权，也可以考虑样本总体的估计量。
如果我们取$hat(R) = sum_(h=1)^(L) W_(h)hat(R)_(h)$,这样的估计是无偏的，则称为分别比估计。
==== 分别比估计
考虑估计$hat(overline(Y))_(R S) = sum_(h=1)^(L) W_(h)hat(R)_(h)overline(X)_(h) = sum_(h=1)^(L) W_(h)(overline(y)_(h))/(overline(x)_(h))overline(X)_(h)$ 
其有如下性质
+ $EE hat(overline(Y))_(R S) = overline(Y)$ 
+ $Var(hat(overline(Y))_(R S)) = sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/(n_(h)) (S_(y h)^(2) - 2 R_(h)S_(x h, y h) + R_(h)^(2) S_(x h)^(2))$ 
+ $hat(Var)(hat(overline(Y))_(R S)) = sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/(n_(h)) (s_(y h)^(2) - 2 hat(R)_(h)s_(x h, y h) + hat(R)_(h)^(2) s_(x h)^(2))$
==== 联合比估计
见 @ass:Rh , 只需将分别比估计中每层的R估计换成总体估计$hat(R)_(C)$ 即可。

==== 两者的比较
- 在各层比率$R_(h) = R$时，两者估计精度相同。
- 通常，在每一层总体均值的比率估计量优于简单估计量，则分别比率估计优于总体比率估计。
- 当某一层样本量很小的时候，分别比估计的偏差大，导致其均方误差大，从而联合比估计更优。

=== 分层抽样下的回归估计
==== 分别回归估计
参考 @ass:re ,我们考虑估计量$hat(overline(Y))_(l r s) = sum_(h=1)^(L) W_(h)[overline(y)_(h) + beta_(h)(overline(X)_(h)-overline(x)_(h))]$
在$beta_(h)$ 已知的情况下，
我们有
- $EE hat(overline(Y))_(l r s) = overline(Y)$ 
- $Var(hat(overline(Y))_(l r s)) = sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/(n_(h)) (S_(y y)^(2) - 2 beta_(h)S_(x y) + beta_(h)^(2) S_(x x)^(2))$
在 $beta_(h)$ 未知的时候，我们最优的选择为$Beta_(h) = (S_(x h,y h))/(S_(x h)^(2))$,此时均方误差最小。
则
+ $EE hat(overline(Y))_(l s r) approx overline(Y)$ 
+ $Var(hat(overline(Y))_(l r s)) = sum_(h=1)^(L) W_(h)^(2)  (1-f_(h))/(n_(h)) S_(y h)^(2) (1-rho_(h)^(2))$,其中$rho_(h) = (S_(x h,y h))/(S_(x h)S_(y h))$
+ $hat(Var)(hat(overline(Y))_(l r s)) = sum_(h=1)^(L) W_(h)^(2) (1-f_(h))/(n_(h)) (n-1)/(n-2) s_(y h)^(2)(1-hat(rho)_(h)^(2))$ 

==== 联合回归估计
只需将上述的$hat(beta)$ 替换为$hat(beta) = B_(C) = (sum_(h=1)^(L) W_(h)^(2)(1-f_(h))/(n_(h))S_(x h,y h))/(sum_(h=1)^(L) W_(h)^(2)(1-f_(h))/(n_(h))S_(x h)^(2))$

== 分层抽样与简单随机抽样的比较

两者都是无偏估计，因此考虑其方差（均方误差）。
分层抽样的方差不仅取决于样本量，还取决于分配方案。因此我们考虑与简单抽样相同样本量下的比例分配。

=== 方差比较
- 比例分配下分层抽样的方差为 $(1-f)/(n)sum_(h=1)^(L) W_(h) S_(h)^(2)$ 
- 简单随机抽样的方差为 $(1-f)/(n)S^(2)$ 

在$N,N_(h)$ 都较大的情况下$S^(2) approx sum_(h=1)^(L) W_(h)S_(h)^(2) + sum_(h=1)^(L) W_(h)(overline(Y)_(h)-overline(Y))^(2)$ 

其中，前一项为层内误差，后一项为层间误差。由于样本给定的情况下，$S^(2)$ 是固定的，为了使得我们的分层抽样方差最小，我们需要层间误差尽可能的大。
这就是我们分层的原则。

== 设计效应

#definition[
  设计效应指采用特定抽样设计的估计量方差与相同样本量下无放回简单随机抽样的估计量方差的比值
  $ "DEFF" = (Var(hat(theta)_(c x)))/(Var(hat(theta)_(s r s))) $ 
]

在分层抽样下，我们容易得到分子的值，那如何在分层抽样的情况下估计分母呢？我们这样分解
$ Var(overline(y)_(s r s)) &= (1-f)/(n) S^(2) \ &= (N-n)/(N n)(1)/(N-1)sum_(h=1)^(L) sum_(i=1)^(N_h) (Y_(h i) - overline(Y))^(2) \ &= (N-n)/(n(N-1))((1)/N sum_(h=1)^(L) sum_(i=1)^(N_h)Y_(h i)^(2) - overline(Y)^(2)) \ $ 
由于各层都是简单随机抽样，因此 $ (1)/N sum_(h=1)^(L) (N_h)/(n_h) sum_(i=1)^(n_h) y_(h i)^(2) $ 
是括号中第一项的无偏估计

同时，$overline(Y)^(2)$的无偏估计为$overline(y)_(s t )^(2) - hat(Var)(overline(y)_(s t))$ 

因此，分母的估计为
$ hat(Var)(overline(y)_(s r s)) = (N-n)/(n(N-1))((1)/N sum_(h=1)^(L) (N_h)/(n_h) sum_(i=1)^(n_h) y_(h i)^(2) - overline(y)_(s t )^(2) + hat(Var)(overline(y)_(s t))) $ 

= 不等概率抽样
#footnote[每个不等概率抽样的方法都需要知道名字，以及前两个方法应该需要知道原理,由于时间原因，笔记记不完]
当总体存在明显异质性时，简单随机抽样会导致估计量方差较大。分层抽样时，分层变量与主要调查变量的相关性较弱，或层内方差较大时，估计量方差仍然较大。

不等概率抽样允许每个单元以不同的概率抽中，其优势在于
+ 效率提升
+ 适应性增强

#definition[
  实行抽样时，如果每个单元都被赋予一个大小不等的入样概率，这样的抽样方案称为不等概率抽样
]

入样概率通常与某个或某些辅助变量相关，若总体特征与辅助变量之间存在明显相关关系，且方差较大时，不同单元的代表性可能因辅助变量的不同而不同。

== 多项抽样
#definition[
  在N个单元的总体中进行有放回抽样，每次抽样时第i个单元抽到的概率为$Z_i,Z_i>0$且 $sum_(i=1)^(N) Z_i = 1$
   独立的进行n次上述抽样，这样的抽样方法称为多项抽样。
]

用$t_i$ 表示总体第i个单元在n 次抽样中被抽到的次数，那么$0<=t_i<=n$ 且$sum_(i=1)^(n) t_i = n$, 向量$(t_1,t_2,#sym.dots.h,t_n)$服从多项分布
联合概率为
$ (n!)/(t_1!t_2!#sym.dots.h t_n!) Z_1^(t_1)Z_2^(t_2)#sym.dots.h Z_n^(t_n) $ 

#definition[
  在多项抽样中，如果每个单元在每次抽样中入样概率与其大小规模成正比，即
  $ Z_i = (M_i)/(M), M= sum_(i=1)^(n) M_i $
  则称之为PPS抽样
]

总体总和的估计量为
$ hat(Y)_(H H) = (1)/n sum_(i=1)^(n) (y_(i))/(Z_(i)) $

#proposition[
  + $EE hat(Y)_(H H) = Y$
  + $Var(hat(Y)_(H H)) = (1)/n sum_(i=1)^(N) Z_i ((Y_i)/(Z_i) - Y)^(2)$ 
  + $hat(Var)(hat(Y)_(H H)) = (1)/n (1)/(n-1) sum_(i=1)^(n) ((y_i)/(Z_i) - hat(Y)_(H H))^(2)$
]

#proof[
  $ EE (y_i)/(Z_i) = sum_(i=1)^(N) Z_i (Y_i)/(Z_i) = sum_(i=1)^(N) Y_(i) $
  因此$EE hat(Y)_(H H) = (1)/n sum_(i=1)^(n) EE (y_i)/(Z_i) = (1)/n n sum_(i=1)^(N) Y_(i) = sum_(i=1)^(N) Y_(i) = Y$ 

  $ Var(hat(Y)_(H H)) &= (1)/(n^(2)) sum_(i=1)^(n) Var((y_(i))/(Z_(i))) \ &= (1)/n sum_(j=1)^(N) Z_(i)((Y_(i))/(Z_(i)) - Y)^(2) $ 
  我们用样本方差代替总体方差来估计方差，
  $ (1)/(n-1)sum_(i=1)^(n) ((y_i)/(Z_i) - hat(Y)_(H H)) $ 
]

== 不放回不等概率抽样
定义下述的符号：

$pi_i$表示单元i入样概率

$pi_(i j)$表示单元i和单元j都被抽入样本的联合概率

$eta_(i j)$单元i在第j次入样的概率

基本性质： $sum_(i=1)^(n) eta_(i j) = 1 quad forall j,1<=j<=n$ 

#theorem[
  + $sum_(i=1)^(N) pi_i = n$
  + $sum_(j:j!=i) pi_(i j) = (n-1)pi_i$
]
#proof[
    第一个等式是因为 $n = EE sum_(i=1)^(N) cal(1)_({"i in S"}) = sum_(i=1)^(N) pi _(i)   $  
  $ sum_(j!=i) pi_(i j) = sum_(j!=i) pi_(i) Pr(j in S | i in S) = pi_(i) sum_(j!=i) Pr(j in S | i in S) = (n-1) pi_(i) $ 
]

如果入样概率与样本规模成正比，则这种不放回不等抽样称作$pi$ PS抽样。
若记$Z_i = M_i / M_0$,则有 $pi_i = n Z_i$

样本总和的最常用的估计量为HT(Horvitz & Thompson)估计量：
 $ hat(Y)_(H T) = sum_(i=1)^(n) (y_i)/(pi_i) = sum_(i=1)^(N) (y_(i))/(pi_(i)) bb(1)_(i) $ 

#theorem[
  + $EE hat(Y)_(H T) = Y$
  + $Var(hat(Y)_(H T)) = sum_(i,j) (Y_(i)Y_(j))/(pi_(i)pi_(j)) (pi_(i j)-pi_(i)pi_(j)) $
  + $hat(Var)(hat(Y)_(H T)) = sum_(i,j) y_(i)y_(j)((1)/(pi_(i)pi_(j)) - (1)/(pi_(i j)))$
]
#proof[
  $ EE bb(1)_i = pi_(i) , EE bb(1)_(i j) = pi_(i j) $
  故
  $ EE hat(Y)_(H T) = sum_(i=1)^(N) Y_(i)/pi_(i) EE bb(1)_(i) = sum_(i=1)^(N) Y_(i) $
  $ Var(hat(Y)_(H T)) &= sum_(i j) (Y_(i))/(pi_(i)) (Y_(j))/(pi_(j)) Cov(bb(1)_(i),bb(1)_(j)) \ &= sum_(i j) (Y_(i))/(pi_(i)) (Y_(j))/(pi_(j)) (pi_(i j) - pi_(i)pi_(j)) \ $ 
  $ EE hat(Var)(hat(Y)_(H T)) &= EE sum_(i j) Y_(i)Y_(j) bb(1)_(i)bb(1)_(j) ((1)/(pi_(i)pi_(j)) - (1)/(pi_(i j))) \ &=sum_(i j) Y_(i)Y_(j) ((pi_(i j))/(pi_(i)pi_(j)) - 1) \ $ 
]

然而，上述的方差估计有可能出现负值的情况，为了避免这种情况，我们使用另外的估计量（考试考这个）
$ Var(hat(Y)_(H T)) = sum_(i=1)^(N) sum_(j > i) ((Y_(i))/(pi_(i)) - (Y_(j))/(pi_(j)))^(2)(pi_(i)pi_(j) - pi_(i j)) $ 
他的无偏估计为
$ hat(Var)(hat(Y)_(H T)) = sum_(i=1)^(N) sum_(j > i) ((y_(i))/(pi_(i)) - (y_(j))/(pi_(j)))^(2)(pi_(i)pi_(j) - pi_(i j))/(pi_(i j)) $ 

我们证明这个方差与上面的方差是等价的，
#proof[
  由于$ sum_(i j) (Y_(i)Y_(j))/(pi_(i)pi_(j)) (pi_(i j) - pi_(i)pi_(j)) &= sum_(i j) (1)/2 ((Y_(i)/pi_(i))^(2) + (Y_(j)/pi_(j))^(2) - (Y_(i)/pi_(i) - Y_(j)/pi_(j))^(2)) (pi_(i j) - pi_(i)pi_(j)) \ &= C + sum_(i=1)^(N) sum_(j>i) (Y_(i)/pi_(i) - Y_(j)/pi_(j))^(2) (pi_(i)pi_(j) - pi_(i j)) \ $
  其中
   $ C &= sum_(i,j) ((Y_(i))/(pi_(i)))^(2) (pi_(i j)- pi_(i)pi_(j)) \ &= sum_(i) (Y_(i)/pi_(i))^(2) sum_(j) (pi_(i j) - pi_(i)pi_(j)) \ &= sum_(i) ((Y_(i))/(pi_(i)))^(2) (n pi_(i) - n pi_(i)) \ &= 0 \ $ 
]

== 大数据子抽样
将大规模数据集中选择合适的子集进行抽样的技术称之为大数据子抽样(subsampling).
大数据子抽样主要通过研究如何设计入样概率来使得子样本的统计量具有更好的统计性质。
=== 有放回大数据子抽样
- 给定$N$ 个样本的抽样概率${Z_i}$
- 通过入样概率，从$N$ 个样本中抽取$n$ 个单元。
- 记入样单元为${u_(i)}$,入样概率为${Z_i}$
我们对于目标参数的估计为
 $ hat(theta)_(w r) = "argmin"_(theta) sum_(i=1)^(n) (cal(l)(theta;u_(i)))/(z_(i)) $ 

该参数估计有渐进正太性
$ sqrt(n N)(hat(theta)_(w r),theta) -> N(0,B_(N)^(-1)V_(N 1)B_(N)^(-1)) $
其中
$ B_(N) = - (1)/(N) sum_(i=1)^(N) nabla_(theta theta^(tack.b)) cal(l)(hat(theta);U_(i)) , V_(N 1) = (1)/(N) sum_(i=1)^(N) (nabla_(theta)cal(l)(hat(theta);U_(i))(nabla_(theta)cal(l)(hat(theta),U_(i)))^(tack.b))/(Z_(i)) $    

==== A最优准则
A最优准则要求方差的迹最小，即
$ min tr(B_(N)^(-1)V_(N 1)B_(N)^(-1)) = (1)/(N) sum_(i=1)^(N) (||B_(N)^(-1)nabla_(theta)cal(l)(hat(theta);U_(i))||^(2))/(Z_(i)) $ 
根据柯西不等式，最小值在
$ Z_(i) = (||B_(N)^(-1)nabla_(theta)cal(l)(hat(theta);U_(i))||)/(sum_(i=1)^(N) ||B_(N)^(-1)nabla_(theta)cal(l)(hat(theta);U_(i))||) $ 
==== L最优准则
给定线性变换Q，L最优准则要求最小化$Q B_(N)^(-1) V_(N 1) B_(N)^(-1) Q^(tack.b)$
与上面的类似，最小值在
 $ Z_(i) = (||Q B_(N)^(-1)nabla_(theta)cal(l)(hat(theta);U_(i))||)/(sum_(i=1)^(N) ||Q B_(N)^(-1)nabla_(theta)cal(l)(hat(theta);U_(i))||) $ 

=== 算法实现
由于确定$Z_(i)$ 需要对于$theta$ 有一个估计，因此可以使用EM算法
=== 不放回大数据子抽样
使用估计量
$ hat(theta)_("wor") = arg min_(theta) sum_(i=1)^(n) (cal(l)(theta;u_(i)))/(pi_(i)) $
则有渐进性
$ sqrt(N) (hat(theta)_("wor") - theta) -> N(0,B_(N)^(-1) V_(N 2)B_(N)^(-1)) $
其中
$ V_(N 2) = (1)/(N) sum_(i=1)^(N) (1-pi_(i))/(pi_(i)) nabla_(theta)cal(l)(hat(theta);U_(i)) nabla_(theta)cal(l)(hat(theta);U_(i))^(tack.b) $ 

L准则下的最小值在
$ Z_(i) = n times (||Q B_(N)^(-1)nabla_(theta)cal(l)(hat(theta);U_(i))||)/(sum_(i=1)^(N) ||Q B_(N)^(-1)nabla_(theta)cal(l)(hat(theta);U_(i))||) $ 

=== 主动学习
为了解决人工标注成本过高的问题，我们希望筛选出可能含有更大信息的样本进行人工标注。
考试考，但是下课说的，根本没记笔记

ps：感觉最多考核主动学习的框架和选择策略了，以及上面的大数据子抽样不考大题，只需要知道最优准则就可以了。为什么在讲完了才说不考。

= 整群估计和多阶段估计

== 整群估计
#definition[
  假设总体由N个初级单元（群）构成，即总体是
  $ {Y_(1 j),1<=j<=M_(1)},{Y_(2 j),1<=j<=M_(2)},#sym.dots.h,{Y_(N j),1<=j<=M_(N)} $
  从总体中抽取了n个初级单元，观察其中的所有次级单元，得到的样本为
  $ {y_(1 j),1<=j<=M_(1)},{y_(2 j),1<=j<=M_(2)},#sym.dots.h,{y_(n j),1<=j<=M_(n)} $ 
  这样的抽样称为正群抽样。
]

正群抽样有以下特点：
+ 调查实施便利，节约费用
+ 特别适合某些特定用途：如人口普查后的复查，人口出生率等
+ 与分层抽样相反，群内差异小则整群误差大
+ 样本量事先未知

=== 简单随机抽样的整群估计
==== 当$M_0$($overline(M)$)未知时
我们使用估计量$hat(overline(overline(Y)))_(R) = (((N)/n)sum_(i) y_(i))/(((N)/n)sum_(i) m_(i)) = (overline(y))/(overline(m))$来估计$overline(overline(Y)) = (sum_(i) Y_(i))/(sum_(i) M_(i)) = (overline(Y))/(overline(M))$ 
可以把这个估计看作是比估计，利用简单随机抽样的比估计
#proposition[
  + $EE hat(overline(overline(Y)))_(R) approx overline(overline(Y))$ 
  + $Var(hat(overline(overline(Y)))_(R)) approx (1)/overline(M)^(2) (1-f)/(n) (1)/(N-1) sum_(i=1)^(N) (Y_(i)-M_(i)overline(overline(Y)))^(2)$
  + $hat(Var)(hat(overline(overline(Y)))_(R)) approx (1)/overline(m)^(2) (1-f)/(n) (1)/(n-1) sum_(i=1)^(n) (y_(i) - m_(i)hat(overline(overline(Y)))_(R))^(2)$
]

==== 当$overline(M)$ 已知时
使用估计量$hat(overline(overline(Y))) = (overline(y))/(overline(M))$ 来估计。
这是简单估计量
#proposition[
  + $EE hat(overline(overline(Y))) = (overline(Y))/(overline(M)) = overline(overline(Y))$ 
  + $Var(hat(overline(overline(Y)))) = (1)/overline(M)^(2) Var(overline(y)) = (1)/overline(M)^(2) (1-f)/(n) (1)/(N-1)sum_(i=1)^(N) (Y_(i) - overline(Y))^(2)$
  + $hat(Var)(hat(overline(overline(Y)))) = (1-f)/(n overline(M)^(2)) (1)/(n-1)sum_(i=1)^(n) (y_(i) - overline(y))^(2)$
]

==== 当$M_(i) = M$ 已知时
此时，辅助信息完全已知，比估计和简单估计相同，使用估计量$hat(overline(overline(Y))) = (overline(y))/(M)$ 

#proposition[
  + $EE hat(overline(overline(Y))) = (overline(Y))/(M) = overline(overline(Y))$ 
  + $Var(hat(overline(overline(Y)))) = (1-f)/(n M^(2)) (1)/(N-1) sum_(i=1)^(N) (Y_(i) - overline(Y))^(2) = (1-f)/(n) (1)/(N-1)sum_(i=1)^(N) (overline(Y)_(i) - overline(overline(Y)))^(2)$
]

=== 分群原则和设计效应
==== 分群原则
当群规模相等时，即$M_(i) = M$ 时，总方差可以分解为
$ S^(2) = (N(M-1)S_(w)^(2) + (N-1)S_(b)^(2))/(N M -1) $ 
其中，群内方差$ S_(w)^(2) = (1)/(N(M-1))sum_(i=1)^(N) sum_(j=1)^(M) (Y_(i j ) - overline(Y)_(i))^(2) $ 
群间方差为$ S_(b)^(2) = (1)/(N-1) sum_(i=1)^(N) M(overline(Y)_(i) - overline(overline(Y)))^(2) $ 
在群规模相同时，简单估计和比估计相同，方差正比与$M S_(b)^(2)$ 。

因此，在总方差恒定的情况下，群内方差越大越好。

==== 设计效应
按照定义，
$ "DEFF" = (Var(hat(overline(overline(Y)))))/(Var(hat(overline(overline(Y)))_(s r s)))= (S_(b)^(2))/(S^(2)) $
通过代数代换，将$S_(b)$ 用$S$ 来表达，我们得到
$ "DEFF" = (N M - 1)/(M (N-1)) (1 + (M-1)rho) $
其中$ rho &= (EE(X-overline(overline(X)))(Y-overline(overline(Y))))/(EE (X-overline(overline(X)))^(2)) \ &= ((1)/N sum_(i=1)^(N) (1)/(A_M^(2)) sum_(j!=k) (Y_(i j)-overline(overline(Y)))(Y_(i k)-overline(overline(Y))))/((1)/(M N)sum_(i,j) (Y_(i j) - overline(overline(Y)))^(2)) \ &= (sum_(i=1)^(N) sum_(j!=k) (Y_(i j) - overline(overline(Y)))(Y_(i k) - overline(overline(Y))))/((M-1)(N M-1)S^(2)) \ $ 
这个式子是因为抽样调查中随机性来源于抽样而不是样本，因此对于抽样取期望就是对于所有可能值乘以其抽样概率的和。

=== 样本量的确定
使用方差控制的在之前已经讨论过了。

对于一些比较困难的情况，会使用DEFF来确定，方法如下
- 按照精度要求，计算简单估计量下的$n_("srs")$ 
- 则整群抽样的样本量为$n_(c s) = (1+(M-1)rho)n_(s r s)$
- 所需抽取群的个数为$n = n_(c s)/M$ 

=== 不等概率抽样的整群估计
考虑PPS 抽样，抽样概率为$Z_(i) = (M_(i))/(M_(0))$ 
则使用估计量$hat(Y)_(H H) = (1)/n sum_(i=1)^(n) (y_(i))/(z_(i)) = M_(0)overline(overline(y))$ 
则
#proposition[
  + $EE hat(Y)_(H H) = Y$
  + $Var(hat(Y)_(H H)) = (1)/n sum_(i=1)^(N) Z_(i) ((Y_(i))/(Z_(i)) - Y)^(2) = (M_(0))/(n) sum_(i=1)^(N) M_(i)(overline(Y)_(i) - overline(overline(Y)))^(2)$ 
  + $hat(Var)(hat(Y)_(H H)) = (M_(0)^(2))/(n(n-1))sum_(i=1)^(n) (overline(y)_(i) - overline(overline(y)))^(2)$
]

== 多阶段抽样
=== 一阶段为简单随机抽样的二阶抽样
使用估计量$ hat(Y) = (N)/(n) sum_(i=1)^(n) hat(Y)_(theta_(i)) $
估计总体。
#proposition[
  + $EE hat(Y) = Y$
  + $Var(hat(Y)) = (N)/(n)sum_(i=1)^(N) sigma_(i)^(2) + N^(2)(1-f)/(n)(1)/(N-1)sum_(i=1)^(N) (Y_(i) - hat(Y))^(2)$
  + $hat(Var)(hat(Y)) = (N)/(n) sum_(i=1)^(n) hat(sigma)_(2 i)^(2) + N^(2)(1-f)/(n)(1)/(n-1)sum_(i=1)^(n) (hat(Y)_(theta_(i)) - overline(hat(Y)))^(2)$
]

#proof[
  $ EE hat(Y) &= EE_1 EE_2 (hat(Y)) \ &= EE_1 EE_2 ((N)/(n)sum_(i=1)^(n) hat(Y)_(theta_(i))) \ &= EE_1 (N)/(n) sum_(i=1)^(n) Y_(i) \ &= Y \ $
  $ Var (hat(Y)) &= Var_1 EE_2 hat(Y) + EE_1 Var_2 hat(Y) \ &= Var_1 (N)/(n) sum_(i=1)^(n) Y_(i) + EE_1 (N^(2))/(n^(2)) sum_(i=1)^(n) sigma_(i)^(2) \ &= N^(2) (1-f)/(n) (1)/(N-1) sum_(i=1)^(N) (Y_(i) - overline(Y))^(2) + (N^(2))/(n) (1)/(N)sum_(i=1)^(N) sigma_(i)^(2) \ $ 
]

=== 一阶段为有放回不等抽样的二阶段抽样
使用估计量$ hat(Y) = (1)/n sum_(i=1)^(n) hat(Y)_(i)/Z_(i) $ 来估计总体。
#proposition[
  + $EE hat(Y) = Y$
  + $Var(hat(Y)) = (1)/n sum_(i=1)^(N) Z_(i)(Y_(i)/Z_(i) - Y)^(2) + (1)/n sum_(i=1)^(N) sigma_(i)^(2)/Z_(i)$ 
  + $hat(Var)(hat(Y)) = (1)/(n(n-1))sum_(i=1)^(n) ((hat(Y)_(i))/(Z_(i)) - hat(Y))^(2) + (1)/n sum_(i=1)^(n) hat(sigma)_(i)^(2)/Z_(i)$
]

#proof[
  $ EE hat(Y) &= EE_1 EE_2 (1)/n sum_(i=1)^(n) hat(Y)_(i)/Z_(i) \ &= EE_1 (1)/n sum_(i=1)^(n) Y_(i)/Z_(i) \ &= Y \ $ 
  $ Var hat(Y) &= EE_1 Var_2 hat(Y) + Var_1 EE_2 hat(Y) \ &= EE_1 (1)/n^(2) sum_(i=1)^(n) sigma_(i)^(2)/Z_(i)^(2) + Var_1 ((1)/n sum_(i=1)^(n) Y_(i)/Z_(i)) \ &= (1)/n EE_1((1)/n sum_(i=1)^(n) (sigma_(i)^(2)\/Z_(i))/(Z_(i))) + (1)/n sum_(i=1)^(N) Z_(i)(Y_(i)/Z_(i) - Y)^(2) \ &= (1)/n sum_(i=1)^(N) sigma_(i)^(2)/Z_(i) + (1)/n sum_(i=1)^(N) Z_(i)(Y_(i)/Z_(i) - Y)^(2) \ $ 
]

=== 一阶段为不放回不等抽样的二阶段抽样
用估计量$hat(Y) = sum_(i=1)^(n) (hat(Y)_(i))/(pi_(i))$,估计总体。
#proposition[
  + $EE hat(Y) = Y$
  + $Var(hat(Y)) = sum_(i=1)^(N) (1-pi_(i))/(pi_(i))Y_(i)^(2) + sum_(i!=j) (pi_(i j) - pi_(i)pi_(j))/(pi_(i)pi_(j))Y_(i)Y_(j) + sum_(i=1)^(N) (sigma_(i)^(2))/(pi_(i))$
]

=== 分层抽样和正群抽样可以视作二阶段抽样的特例
分层抽样在一阶段抽样使用普查失去随机性。

整群抽样在二阶段抽样使用普查失去随机性。

= 系统抽样
系统抽样指的是将N个单元按一定次序排列，随机抽取一个起始单元，按照某个规则依次选取其他单元。
== 等距抽样
等距抽样的步骤为：
 - 把总体单元按照某种指标进行排序，假设$N = k n$
 - 从 $1..k$中随机抽取一个单元，之后每隔k个单元入样，则得到容量为n的等距抽样样本。

不妨把等距抽样视作整群（每一个模等价类视作一个群）抽样，每次只选取一个群，因此我们使用统计量 $hat(overline(Y))_(s y) = overline(Y)_(i) = (1)/(n)y_(i j)$
来估计 $overline(Y)$
#proposition[
    + $EE hat(overline(Y))_(s y) = overline(Y)$
    + $Var(hat(overline(Y))_(s y)) = (1)/(n ^(2)) (1-(1)/(k))/(1) (1)/(k-1) sum_(i=1)^(k) (Y _(i .) - n overline(Y))^(2) = (1)/(k) sum_(i=1)^(k) (overline(Y)_(i) - overline(Y))^(2) $  
]

考虑总体方差和群内方差
$ S ^(2) = (1)/(N-1)sum_(i=1)^(k) (sum_(j=1)^(n) Y _(i j) - overline(Y))^(2) quad S _("wsy") ^(2) = (1)/(k(n-1)) sum_(i=1)^(k) sum_(j=1)^(n) (Y _(i j) - overline(Y)_(i .))^(2)  $ 
因此
$ Var(hat(overline(Y))_(s y)) = (S ^(2))/(n) (N-1)/(N) (1 + (n-1)rho _("wsy")) $
其中
$ rho _("swy") = (2)/((n-1)(N-1) S ^(2)) sum_(i=1)^(k) sum_(j<u) (Y _(i j) - overline(Y))(Y _(i u) - overline(Y))   $ 
对于简单估计量 $hat(overline(Y))_(s r s) = overline(y)$,方差为 $Var(hat(overline(Y))_(s r s)) = (1-(n)/(N))/(n) S ^(2)$
因此
$ Var(hat(overline(Y))_(s y)) - Var(hat(overline(Y))_(s r s)) = (n-1)/(n)(S _("wsy")^(2) - S ^(2)) $

同样的，等距抽样也可以视作分层抽样,按照除以k的商数来分层。

则定义层内方差
$ overline(Y)_(. j) = (1)/(k) sum_(i=1)^(k) Y _(i j) , quad S _("wst")^(2) = (1)/(n) sum_(j=1)^(n) sum_(i=1)^(k) (Y _(i j) - overline(Y)_(. j))^(2)    $ 
以及层内相关系数
$ rho _("wst") = (2)/((k-1)n(n-1)S _("wst")^(2)) sum_(r=1)^(k) sum_(1<=i<j<=n) (Y _(r i) - overline(Y)_(. r))(Y _(r j) - overline(Y)_(. r)) $
因此
$ Var(overline(y)_(s y)) = (1+(n-1)rho _("wst"))S _("wst")^(2) (N-n)/(N n) $ 

=== 等距抽样与单元排列的关系
由于不同排序下总体方差固定，但是群内方差会发生改变。因此不同排序对于方差有较大的影响。

如果排序与指标值无关，是完全随机的。那么从随机性来讲，这样的抽样和简单随机抽样没有区别。因此估计的精度也相同。

如果排序与指标呈某种线性关系，即 $Y _(i) = a + b i$,此时通过计算我们可以得到
$ Var(hat(overline(Y))_(s t)) < Var(hat(overline(Y))_(s y)) < Var(hat(overline(Y))_(s r s)) $

如果排序具有一定的周期性，假设周期为 $tau$ 则当 $k = m tau$ 即k是 $tau$的整数倍时，估计效果很差。
==== 交叉子样本法或随机组法
用于改进周期性导致的低精度

=== 改进线性排序等距抽样的方法
这一部分需要知道每一个方法的名称以及算法，如中心位置法是如何取样的。
==== 中心位置样本法
可以降低方差，但同时失去了随机性，引入了系统偏差

==== 对称系统抽样法
有两类：
 - 层内对称系统抽样
 - 总体对称系统抽样
可以提升精度

==== 首尾矫正法
对于首尾的样本赋予不同的抽样权重，降低了对线性趋势总体的估计误差

==== 分层随机抽样
这个她明确说过会考

把系统看作是每层抽取一个样本的分层抽样,由于每层只有一个样本，无法估计层内方差，因此可以使用两种方法来估计层内方差。
- 方法一(n需要为偶数)：将相邻的两层合并为一个新层(${1,2},{3,4},dots.h$ ),
  则 $ hat(Var)(hat(overline(y))_(s y)) = (1-f)/(n) (1)/n sum_(i=1)^(n/2) (y _(2 i) - y _(2 i - 1))^(2)  $ 

#remark[
    新的层每层有 2k 个样本，层权为 $W_h = (2k)/(N) = (2k)/(n k) = (2)/(n)$ ，每层抽取了2个样本，则 $f_h = (2)/(2k) = (1)/(k) quad n_h =2$
    记 $d_i = y _(2i-1) - y _(2i)$,则层内的方差为
    $ S_i ^(2) = (y _(2i-1) - overline(y))^(2) + (y _(i) - overline(y))^(2) = ((y _(2i-1) - y _(2i))^(2))/(4) + ((y _(2i) - y _(2i-1))^(2))/(4) = (1)/(2) d_i ^(2)  $
    则
    $ Var(overline(y)_(s y)) = sum_(h=1)^(n/2) W_h ^(2) (1-f_h)/(n_h) S_h^2 = sum_(h=1)^(n/2) (4)/(n ^(2)) (1-1/k)/(2) (1)/(2) d_h ^(2) = (1-f)/(n ^(2)) sum_(i=1)^(n/2) (y _(2i-1) - y _(2i))^(2)  $ 
]
- 方法二：将相邻的两层视作一个新层(${1,2},{2,3},dots.h$ )，
  则 $ hat(Var)(hat(overline(y))_(s y)) = (1-f)/(2n (n-1))sum_(i=1)^(n-1) (y _(i+1) - y _(i))^(2)  $ 

#remark[
    由于各层有重叠，不能直接进行加和。我们假设相邻层之间有相近的层内方差，我们用局部的方差估计的平均值来估计共同层内方差
    $ overline(s)^(2) = (1)/(n-1) sum_(i=1)^(n-1) s _(i)^(2) = (1)/(2(n-1)) sum_(i=1)^(n-1) (y _(i+1) - y _(i)) ^(2)  $
    则
    $ Var(overline(y)_(s y)) = (1-f)/(n) overline(s) ^(2) = (1-f)/(2n(n-1)) sum_(i=1)^(n-1) (y _(i+1) - y _(i)) ^(2)  $ 
]
== 估计总体规模的的抽样方法
在经典的抽样调查中，总体规模都是固定的，随机性只来源于抽样。但有些时候总体规模并不清楚，为了使用抽样调查方法，我们需要估计总体规模的大小。

=== 捕获再捕获
+ 第一次捕获，从总体中随机捕获 $n _(1)$个个体，对其进行标记，然后放回总体中
+ 第二次捕获，在一段时间后，待标记个体充分融入总体，进行第二次捕获，获得 $n$ 个个体，其中标记个体为 $r$ 个
则总体规模为 $hat(N)_(c r) = (n _(1))/(r / n) = (n _(1)n)/(r)$

#proposition[
    + $EE hat(N)_(c r) approx N$ 
    + $Var(hat(N)_(c r)) = approx (n _(1)^(2)(1-p))/(p ^(3))$
    + $hat(Var)(hat(N)_(c r)) = (n _(1)n(n-1))/(r ^(3))$ 
]
#proof[
    考虑 $hat(p) = (r)/(n)$ , $p = (n)/(N)$ . 则 $hat(N)_(c r) = (n)/(hat(p))$ .
    根据delta方法，
    $ hat(N)_(c r) = (n)/(hat(p)) = f(hat(p)) approx f(p) + (-(n)/(p ^(2)))(hat(p) - p) = (n)/(p) - (n)/(p ^(2))(hat(p) - p) $
    由于 $EE hat(p) = p$ , $Var(hat(p)) = p(1-p)$
    故
    $ EE hat(N)_(c r) = N $
    $ Var hat(N)_(c r) = (n ^(2))/(p ^(4)) p(1-p) = (n ^(2)(1-p))/(p ^(3)) $ 
]

=== 逆抽样法
+ 从总体中随机捕获 $n _(1)$ 个个体，对其进行标记，然后放回总体中
+ 确定一个整数 $r$ ，待已标记样本充分融入总体中，再进行随机抽样，直到抽够了 $r$ 个已标记的个体为止，假设第二次抽样了 $n$ 次

我们使用估计量 $hat(N)_(i s) = (n n _(1))/(r)$

#proposition[
    + $EE hat(N)_(i s) approx N$
    + $Var(hat(N)_(i s)) approx (r(1-p)n _(1)^(2))/(p ^(2) r ^(2))$
    + $hat(Var)(hat(N)_(i s)) = (n _(1)^(2)n(n-1))/(r ^(3))$ 
]

#proof[
    在这里如果n很大的情况下，$n _(1) ~ "Nb"(r,(n _(1))/(n))$
    带入统计量即得。
]

== 敏感性调查
=== 属性特征随机化回答
==== 沃纳随机化回答模型
设置两个与敏感性问题有关的完全对立的问题，被调查者以 $P$ 的概率回答第一个问题， $1-P$ 的概率回答第二个问题。
此时回答是的概率为
$ R = pi _(A)P + (1-pi _(A))(1-P) $
故
$ pi _(A) = (R - (1-P))/(2P-1) $ 
使用估计量 $hat(pi)_(A) = (1)/(2P-1)((m)/(n) - (1-P))$
#proposition[
    + $EE hat(pi)_(A) = pi _(A)$
    + $Var(hat(pi)_(A)) = (R(1-R))/(n(2P-1)^(2)) = (pi _(A)(1- pi _(A)))/(n) + (P(1-P))/(n(2P-1)^(2))$
    + $hat(Var)(hat(pi)_(A)) = (hat(R)(1-hat(R)))/(n(2P-1)^(2)) = (hat(pi)_(A)(1-hat(pi)_(A)))/(n) + (P(1-P))/(n(2P-1)^(2))$
]

#proof[
    我们有选是的人数服从 $m ~ b(n,R)$，则 $EE m = n R$, $Var m = n(R(1-R))$,带入即得。   
]
==== 西蒙斯随机化回答模型
将卡片二上的问题设置为与敏感问题无关的非敏感问题，答案也是"是""或否"，且回答的比例已知。
则回答是的概率为
$ R = pi _(A)P + pi _(B)(1-P) $
反解得
$ tilde(pi)_(A) = 1/P ((m)/(n) - pi _(B)(1-P)) $
#proposition[
    + $EE tilde(pi)_(A) = pi _(A)$ 
    + $Var(tilde(pi)_(A)) = (R(1-R))/(n P ^(2))$ 
    + $hat(Var)(tilde(pi)_(A)) = (1)/((n-1)P ^(2)) (m)/(n)(1-(m)/(n))$ 
]
#proof[
    由于 $m ~ b(n,R)$ 故
    $ EE (m)/(n) = R quad Var((m)/(n)) = (R(1-R))/(n) $
    因此，
    $ EE tilde(pi)_(A) = (1)/(P)(R - pi _(B)(1-P)) = pi _(A) $
    $ Var(tilde(pi)_(A)) = (1)/(P ^(2)) Var((m)/(n)) = (1)/(P ^(2))(R(1-R))/(n) $ 
]

==== 格林伯格双随机化回答模型
由于上述的模型有 $pi _(B)$ 大部分情况未知的问题出现，为了改善这个方法，我们安排两个西蒙斯随机化问题实验，联立方程组求解，
方程组为
$ cases(hat(R)_(1) = P _(1) pi _(A) + (1-P _(1)) pi _(B),hat(R)_(1) = P _(2) pi _(A) + (1-P _(2)) pi _(B)) $

解得
$ tilde(pi)_(A) = (hat(R)_(1)(1-P _(2)) - hat(R)_(2)(1-P _(1)))/(P _(1) - P _(2)) $

#proposition[
    + $EE tilde(pi) _(A) = pi _(A)$
    + $Var(tilde(pi)_(A)) = ((1)/(n _(1))R _(1) (1-R _(1))(1-P _(2))^(2) + (1)/(n _(2))R _(2) (1-R _(2))(1-P _(1))^(2))/((P_1 - P_2)^(2))$      
]

#proof[
    证明与西蒙斯证明类似
]

=== 数量特征随机化回答
==== 无关问题回答
以概率 $P$ 回答问题1，以概率 $1-P$ 的概率回答无关问题2，调查结果为Z.
则 $ EE Z ^(k) = P EE X ^(k) + (1-P) EE Y ^(k) $
从而 $ mu _(z) = P mu _(x) + (1-P) mu _(y), => mu _(x) = (1)/(P)(mu _(z) - (1-P)mu _(y)) $

因此我们使用估计量 $ hat(mu) _(x) = (1)/(P)(overline(z) - (1-P)mu _(y)) $
#proposition[
    + $EE hat(mu)_(x) = mu _(x)$
    + $Var hat(mu)_(x) = (1)/(P ^(2)) Var(overline(z)) = (1)/(n P ^(2)) sigma _(z)^(2)$ 
    + $hat(Var) hat(mu)_(x) = (s _(z)^(2))/(n P ^(2))$ 
]

==== 加法模型
将与敏感问题无关的回答进行相加并提交最终的结果
$ Z = X  + Y , quad mu _(z) = mu _(x) + mu _(y) , quad sigma _(z)^(2) = sigma _(x)^(2) + sigma _(y)^(2) $
反解得
$ hat(mu)_(x) = overline(z) - mu _(y) $
#proposition[
    + $EE hat(mu)_(x) = mu _(x)$ 
    + $Var hat(mu)_(x) = (Var Z)/(n) = (sigma _(z)^(2))/(n) = (sigma _(x)^(2) + sigma _(y)^(2))/(n)$ 
    + $hat(Var) hat(mu)_(x) = (s _(z)^(2))/(n)$ 
]

==== 乘法模型
将与敏感问题无关的回答进行乘积并提交，其中 $Y$ 通常是在1附近的随机数，记调查结果为 $Z = X Y$ 则
$ mu _(z) = mu _(x) mu _(y), quad sigma _(z)^(2) = sigma _(x)^(2) mu _(y)^(2) + mu _(x)^(2)sigma _(y)^(2) + sigma _(x)^(2) sigma _(y)^(2) $
反解得 $mu _(x) = (mu _(z))/(mu _(y))$ 使用估计量 $tilde(mu)_(x) = (overline(z))/(mu _(y))$

#proposition[
    + $EE tilde(mu)_(x) = mu _(x)$
    + $Var tilde(mu)_(x) = (Var Z)/(n mu _(y)^(2)) = (sigma _(x)^(2) mu _(y)^(2) + mu _(x)^(2)sigma _(y)^(2) + sigma _(x)^(2) sigma _(y)^(2))/(n mu _(y)^(2))$ 
    + $hat(Var) tilde(mu)_(x) = (s _(z)^(2))/(n mu _(y)^(2))$ 
]

#proof[
    与之前类似
]

= 互联网数据收集方法
== 在线抽样
在线抽样的必要性在于互联网数据的海量性，实时性以及无界性，基于传统静态抽样框的抽样范式无法实施。

=== 蓄水池抽样
#definition[
    在对于流式数据进行采样时，通过单次遍历和固定大小的内存，从数据流中公平的抽取n个样本，确保每个元素被选中的概率严格相等。
]

==== $n=1$ 的蓄水池抽样
算法：
+ 创建一个大小为1的蓄水池，在时刻1，把 $Y _(1)$ 放入蓄水池
+ 在时刻点 $N = 2 , 3 , dots.h$ 从二项分布 $b(1,1/N)$中生成随机数 $D _(N)$ ，如 $D _(N) = 1$ 则把蓄水池的样本替换为 $Y _(N)$
+ 保留在蓄水池中的样本是最终的入样样本

我们证明这样的抽样是等概率简单随机抽样
#proof[
    采用数学归纳法，

    当 $N = 1$ 时，$Y _(1)$ 入样的概率为1，成立
    假设当 $N=k$ 时都成立，当 $N = k+1$ 时，
    $ P(Y _(k+1)"入样") = (1)/(k+1) $ ,
    $ P(Y _(t) "入样") = (k)/(k+1) (1)/(k) = (1)/(k+1) $
    即证。
]

==== 一般的蓄水池抽样
算法：
+ 创建一个大小为n的蓄水池，在时刻1至n，将 $Y _(1) , Y _(2), Y _(3), dots.h , Y _(n)$ 放入蓄水池中，记作 ${y _(1), y _(2), dots.h , y _(n)}$.
+ 在时刻 $N = n+1, dots.h$， 从 ${1,2,3,dots.h,N}$中等概率的抽取一个整数j，若 $j <= n$ ,则用 $Y _(N)$ 替换蓄水池中的 $y _(j)$ 反之不变
+ 保留在蓄水池中的样本就是入样的样本

我们证明这样是等概率简单随机抽样
#proof[
    用数学归纳法,

    当 $N <= n$ 时，显然成立，
    假设当 $N = k > n$时也成立，则当 $N = k+1$ 时
    $ P(Y _(k+1)"入样") = (n)/(k+1) = (n)/(N) $
    $ P(Y _(t)"入样") &= P(Y _(t)"在k时刻入样")P(Y _(k+1)"不入样") + P(Y _(t)"在k时刻入样")P(Y _(k+1)"入样但不是替换t") \ &= (n)/(k) (k+1-n)/(k+1) + (n)/(k) (n-1)/(k+1) = (n)/(k+1) = (n)/(N) $
    即证
]

=== 加权的蓄水池抽样
==== n=1
算法：
+ 创建一个大小为1的蓄水池，生成随机密钥 $S_1 = r_1 ^(1/W_1)$ 其中 $r_1$ 服从标准均匀分布，将 $(Y_1,S_1)$ 放入蓄水池，记为 $(y_1,s_1)$
+ 在时刻 $N = 2,3,dots.h$ 生成密钥 $S_N = r_N ^(1/W_N)$ 若 $S_N > s_1$ 则用新对替换蓄水池中的 $(y_1,s_1)$
+ 保留在蓄水池中的就是入样样本

我们证明这是入样概率为 $pi _(t) = (W_t)/(sum_(i=1)^(N) W_i )$ 的不等概率 $pi P S$ 抽样
#proof[
    入样概率为
    $ p_t = P(max _(1<=i<=k+1) r _(i) ^(1/W_i) <= r_t ^(1/W_t)) &= EE [EE bb(1)(max _(i != t) r _(i) ^(1/W_i) <= r_t ^(1/W_t)) | r_t] \ &= EE [Pi_(i!=t) EE bb(1)(r _(i) ^(1/W _(i)) <= r _(t) ^(1/W_t)) | r_t]\ &= EE[Pi _(i!=t) r_t ^(W_i/W_t)]\ &= integral_0^1 r_t ^((sum_(i!=t)W_i )/(W _(t))) dif r_t \ &= (W_t)/(sum_(i=1)^(N) W_i )  $ 
]

==== n>1
算法：
+ 创建一个大小为n的蓄水池，在时刻 $i = 1,2,dots.h,n$时，生成随机密钥 $S_i = r_i ^(1/W_i)$ 其中 $r_i$ 服从标准均匀分布，将 $(Y_i,S_i)$ 放入蓄水池，记为 $(y_i,s_i)$
+ 在时刻 $N = n+1,n+2,dots.h$ 生成密钥 $S_N = r_N ^(1/W_N)$ 设 $s ^(*) = min(s_1,s_2,dots.h,s_n)$, 若 $S_N > s ^(*)$ 则用新对替换蓄水池中的 $(y ^(*),s ^(*))$
+ 保留在蓄水池中的就是入样样本

则截止时刻N,单元 $Y _(t)$ 的入样概率为
$ pi _(t) = (n W _(t))/(sum_(i=1)^(N) W _(i) ) $ 

== 不平衡数据抽样（不考大题和填空（大概率，ymm忘记了））
懒得码了，看ppt吧

