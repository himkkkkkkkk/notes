#let tensor = math.times.o

= 4.1
== 1
$ l = - sum_(i=1)^(3) y _(i) ln p _(i) = 0.6931  $ 
$ I _(1) = I _(3) = 0 quad I _(2) = ln (1)/(2) = -0.6931 $

== 2
$ (partial l)/(partial z _(j)) &= sum_(i=1)^(3) (partial l)/(partial p _(i)) (partial p _(i))/(partial z _(j)) \ &= sum_(i!=j) -(y _(i))/(p _(i)) - (e ^(z _(j)) e ^(z _(i)))/(sum_(i=1)^(3) e ^(z _(i)) ) ^(2) + -(y _(j))/(p _(j)) (e ^(z _(j))(sum_(i!=j) e ^(z _(i)) ))/((sum_(i=1)^(3) e ^(z _(i)) ) ^(2)) \ &= sum_(i != j)  (y _(i))/(p _(i)) p _(j) p _(i) - sum_(i!=j) y _(j)p _(i) \ &= p _(j) sum_(i!=j) y _(i) - y _(j) (1-p _(j)) \ &= sum_(i=1)^(3) y _(i) p _(j) - y _(j) \ &= p _(j) - y _(j)   $

== 3
$ L = (l _(1) + l _(2))/(2) = (ln 8)/(2) = 1.0397 $
$ "PPL" = e ^((ln 8)/(2)) = 2 sqrt(2) = 2.8284 $

== 4
$ nabla _(z) L = (1)/(2)  nabla _(z) (l _(1) + l _(2)) = (1)/(2) g $

= 2
== 1
$ A in RR ^(8 times 4096) quad B in RR ^(2048 times 8) quad h in RR ^(2048) $
$ r(B A) <= min(r(B),r(A)) <= 8 $

== 2
设 $ W _(0) in RR ^(m times n) quad B in RR ^(m times r) quad A in RR ^(r times n) quad x in RR ^(n) $

则参数量为 $ m n + (m + n)r$,可训练参数量为 $(m+n)r$,占比为 $((m+n)r)/(m n + (m + n)r)$

带入数值得该模型参数量为8437760，可训练参数量为49152，占比为 $(3)/(575) = 5.825 times 10 ^(-3)$ 

== 3
可训练参数变为 98304， 不一致是因为模型需要加载额外的固定资源

= 3
== 1
$ V _("old") = (5)/(2) + (1)/(2) = 3 quad A _(a) = 2 quad A _(b) = -2 $

== 2
$ rho _(a) = (7)/(5) quad rho _(b) = (3)/(5) $
经过clip后，
$ rho _(a) = 1.2 quad rho _(b) = 0.8 $
$ J _(a) = 2.4 quad J _(b) = -1.6 $

== 3
会朝着使得 $J(theta)$增加的方向变化
$ V _("new") = 3.8 quad A _(a) ^(prime) = 1.2 quad A _(b) ^(prime) = -2.8 $
因此仍然会向着增大a的概率的方向变化

== 4
固定prompt采样多个回答，对于每一个回答用RM给出reward。通过reward计算出优势函数A,进而得到策略价值J，更新 $theta -> theta - lambda nabla J(theta)$

= 4
== 1
$ overline(R) = 1 quad s = (sqrt(2))/(2) quad hat(A)_(1) = - sqrt(2) quad hat(A)_(2) = hat(A)_(3) = 0 quad hat(A)_(4) = sqrt(2) $

== 2
$ sum_(i=1)^(4) hat(A)_(i) = (1)/(s) sum_(i=1)^(4) (R _(i) - overline(R)) = 0   $
$ s _(A)^(2) = (1)/(n) sum_(i=1)^(4) ((R _(i) - overline(R))/(s)-0)^(2) = (1)/(n s ^(2))sum_(i=1)^(4) (R _(i) - overline(R))^(2) = (s ^(2))/(s ^(2)) = 1   $

= 5
== 1
$ K = RR ^(4096) tensor RR ^(128) tensor RR ^(8) tensor RR ^(2) $
KV cache 大小为 $2 L B H _(k v) d _(h) s b$

其中L表示层数，B表示batch数，$H _(k v)$ 表示KV头数，$d _(h)$ 表示每个头的维度，s表示每个sample 的token数，b表示每个占用的字节数。

== 2
带入数据计算得 $ M _("GQA") &= 1073741824 "bytes" \ &= 131072 "KB" \ &= 1024 "MB" = 1 "GB" $
$ M _("MHA") = M _("GQA") (32)/(8) = 4 "GB" $

故节省了75%

== 3
新增了512 token相当于将 $s = 512$ 带入上述的公式,得
$ 134217728 "bytes" &= 131072 "KB" \ &= 128 "MB" $

= 6
== 1
$ z = 0.5 times (ln (3)/(2) - (1)/(2)) = 0.5439 $
$ l = - ln sigma(z) = 0.4557 $

== 2
$ (partial l)/(partial u) = (partial l)/(partial z) (partial z)/(partial u) = (beta)/(ln pi _("ref")(y _(w)|x)) (sigma(z) - 1) $ 
$ (partial l)/(partial v) = (partial l)/(partial z) (partial z)/(partial v) = - (beta)/(ln pi _("ref")(y _(l)|x)) (sigma(z) - 1) $ 
