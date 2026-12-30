# Midterm 1 note sheet

Code

[Download the PDF](midterm1-note-sheet.pdf)

|  |  |
|----|----|
| [Pre-activation](https://morrison-lab.github.io/dds/chapters/feedforward-networks.html#def-pre-activation) | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}= \mathbf{\Omega}\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}+ {\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\omega}}\vphantom{\omega}}_{0}}\rule[-6.5pt]{0pt}{0pt}$ |
| Hidden layer | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{h}}\vphantom{h}}= {\varphi\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}\right)\mathclose{}} \rule[-5.5pt]{0pt}{0pt}$ |
| [ReLU](https://morrison-lab.github.io/dds/chapters/feedforward-networks.html#def-relu) | ${\operatorname{ReLU}\mathopen{}\left(a\right)\mathclose{}} = {\max\mathopen{}\left(0, a\right)\mathclose{}}$ |
| Sigmoid (expit) function | ${\operatorname{expit}\mathopen{}\left(a\right)\mathclose{}} = \frac{1}{1 + \text{e}^{-a}}$ |
| [Softmax](https://morrison-lab.github.io/lds/chapters/multiclass-logistic-regression.html#def-softmax) | $p_k = \frac{\text{e}^{s_k}}{\sum_j \text{e}^{s_j}}$ |
| Squared-error loss | $L= {\mathopen{}\left(\hat{y}- y\right)\mathclose{}}^{2}$ |
| [Cross-entropy loss](https://morrison-lab.github.io/lds/chapters/logistic-regression-fitting.html#def-cross-entropy-loss) | $L= -{\operatorname{log}\mathopen{}\left\{p_{y}\right\}\mathclose{}}$ |

Table 1: Networks and losses, with weight matrix $\mathbf{\Omega}$, bias vector ${\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\omega}}\vphantom{\omega}}_{0}}\rule[-6.5pt]{0pt}{0pt}$, and activation function $\varphi$.

|  |  |
|----|----|
| Chain rule | $\frac{\partial L}{\partial x} = \frac{\partial L}{\partial u} \, \frac{\partial u}{\partial x}$ |
| Gradient at the pre-activation | $\nabla_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}} L= \varphi'(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}) \odot\nabla_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{h}}\vphantom{h}}} L\rule[-7pt]{0pt}{0pt}$ |
| Gradient for the weights | $\nabla_{\mathbf{\Omega}} L= \mathopen{}\left(\nabla_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}} L\right)\mathclose{} {\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}}^{\top} \rule[-7pt]{0pt}{0pt}$ |
| Gradient for the biases | $\nabla_{{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\omega}}\vphantom{\omega}}_{0}}} L= \nabla_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}} L\rule[-7pt]{0pt}{0pt}$ |
| Gradient at the layer’s input | $\nabla_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}} L= {\mathbf{\Omega}}^{\top} \, \nabla_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}} L\rule[-7pt]{0pt}{0pt}$ |
| [Softmax with cross-entropy](https://morrison-lab.github.io/dds/chapters/backpropagation.html#thm-ce-logit-grad) | $\frac{\partial L}{\partial s_k} = p_k - {\mathbb{1}\mathopen{}\left(k = y\right)\mathclose{}}$ |

Table 2: Backpropagation, where $\varphi'$ is the derivative of $\varphi$ and $\odot$ multiplies entry by entry.

|  |  |
|----|----|
| Minibatch gradient | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{g}}\vphantom{g}}_t = \frac{1}{B}\sum_{i=1}^{B} \nabla_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}} L_i \rule[-6.5pt]{0pt}{0pt}$ |
| Gradient descent | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}_t = \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}_{t - 1} - \alpha\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{g}}\vphantom{g}}_t$ |
| Momentum’s velocity | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{v}}\vphantom{v}}_t = \beta\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{v}}\vphantom{v}}_{t - 1} + \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{g}}\vphantom{g}}_t$ |
| Momentum’s step | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}_t = \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}_{t - 1} - \alpha\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{v}}\vphantom{v}}_t$ |
| [Weight decay](https://morrison-lab.github.io/lds/chapters/regularization.html#def-weight-decay) | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}_t = (1 - \alpha\lambda) \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}_{t - 1} - \alpha\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{g}}\vphantom{g}}_t \rule[-6.5pt]{0pt}{0pt}$ |
| Adam’s average gradient | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{m}}\vphantom{m}}_t = \beta_1 \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{m}}\vphantom{m}}_{t - 1} + (1 - \beta_1) \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{g}}\vphantom{g}}_t \rule[-6.5pt]{0pt}{0pt}$ |
| Adam’s average squared gradient | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{u}}\vphantom{u}}_t = \beta_2 \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{u}}\vphantom{u}}_{t - 1} + (1 - \beta_2) \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{g}}\vphantom{g}}_t^2$ |
| Correction of the average gradient | $\hat{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{m}}\vphantom{m}}}_t = \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{m}}\vphantom{m}}_t / (1 - \beta_1^t)$ |
| Correction of the average squared gradient | $\hat{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{u}}\vphantom{u}}}_t = \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{u}}\vphantom{u}}_t / (1 - \beta_2^t)$ |
| Adam’s step | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}_t = \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}_{t - 1} - \alpha\, \hat{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{m}}\vphantom{m}}}_t / \mathopen{}\left(\sqrt{\hat{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{u}}\vphantom{u}}}_t} + \varepsilon\right)\mathclose{}$ |
| [Linear warmup](https://morrison-lab.github.io/dds/chapters/optimization.html#def-warmup) | $\alpha_t = \alpha(t + 1) / T_w \quad (t < T_w)$ |
| Cosine decay | $\alpha_t = \frac{\alpha}{2} \mathopen{}\left(1 + {\cos\mathopen{}\left(\pi \, \frac{t - T_w}{T - T_w}\right)\mathclose{}}\right)\mathclose{} \quad (t \in [T_w, T))$ |
| [Gradient clipping](https://morrison-lab.github.io/dds/chapters/training-deep-networks.html#def-gradient-clipping) | ${\min\mathopen{}\left(1, \tau/ \mathopen{}\left\lVert\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{g}}\vphantom{g}}\right\rVert\mathclose{}\right)\mathclose{}} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{g}}\vphantom{g}}\rule[-6.5pt]{0pt}{0pt}$ |
| [He initialization](https://morrison-lab.github.io/dds/chapters/training-deep-networks.html#def-he-initialization) | ${\operatorname{Var}\mathopen{}\left(\omega\right)\mathclose{}} = 2 / n_{\text{in}}$ |
| [Glorot initialization](https://morrison-lab.github.io/dds/chapters/training-deep-networks.html#def-glorot-initialization) | ${\operatorname{Var}\mathopen{}\left(\omega\right)\mathclose{}} = 2 / (n_{\text{in}} + n_{\text{out}})$ |

Table 3: Optimization, with $T_w$ warmup updates out of $T$.

|  |  |
|----|----|
| Kept unit under [dropout](https://morrison-lab.github.io/dds/chapters/regularization.html#def-dropout) | $h_j / (1 - p)$ |
| Dropped unit under dropout | $0$ |
| Minibatch mean in [batch normalization](https://morrison-lab.github.io/dds/chapters/normalization.html#def-batch-norm) | ${{\bar{z}}_{j}} = \frac{1}{B}\sum_{i=1}^{B} z_{ij}$ |
| Minibatch variance in batch normalization | $\sigma^2_j = \frac{1}{B}\sum_{i=1}^{B} {\mathopen{}\left(z_{ij} - {{\bar{z}}_{j}}\right)\mathclose{}}^{2}$ |
| Layer mean in [layer normalization](https://morrison-lab.github.io/dds/chapters/normalization.html#def-layer-norm) | ${{\bar{z}}_{i}} = \frac{1}{D}\sum_{j=1}^{D} z_{ij}$ |
| Layer variance in layer normalization | $\sigma^2_i = \frac{1}{D}\sum_{j=1}^{D} {\mathopen{}\left(z_{ij} - {{\bar{z}}_{i}}\right)\mathclose{}}^{2}$ |
| Normalized value with either pair | $\gamma_j \frac{z_{ij} - {\bar{z}}}{\sqrt{\sigma^2+ \varepsilon}} + \beta_j$ |
| [Residual connection](https://morrison-lab.github.io/dds/chapters/training-deep-networks.html#def-residual-connection) | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}+ F(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}})$ |

Table 4: Regularization and normalization, with dropout rate $p$, example $i$, unit $j$.

|  |  |
|----|----|
| Log of an exponential | ${\operatorname{log}\mathopen{}\left\{\text{e}^{s}\right\}\mathclose{}} = s$ |
| Log of a product | ${\operatorname{log}\mathopen{}\left\{a b\right\}\mathclose{}} = {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}} + {\operatorname{log}\mathopen{}\left\{b\right\}\mathclose{}}$ |
| Log of a quotient | ${\operatorname{log}\mathopen{}\left\{a / b\right\}\mathclose{}} = {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}} - {\operatorname{log}\mathopen{}\left\{b\right\}\mathclose{}}$ |
| Log of a power | ${\operatorname{log}\mathopen{}\left\{a^k\right\}\mathclose{}} = k {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}}$ |
| Exponential of a negative | $\text{e}^{-s} = 1 / \text{e}^{s}$ |

Table 5: Logarithms (natural) and exponentials, for $a, b > 0$.

Back to top
