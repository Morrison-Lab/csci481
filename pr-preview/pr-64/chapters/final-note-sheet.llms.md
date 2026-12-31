# Final exam note sheet

Code

[Download the PDF](final-note-sheet.pdf)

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
| [Output side](https://morrison-lab.github.io/lds/chapters/cnn-rnn.html#thm-output-size) for input side $n$ | $\mathopen{}\left\lfloor\frac{n + 2p - k}{s}\right\rfloor\mathclose{} + 1$ |
| One-dimensional convolution | $z_i = b + \sum_{u=0}^{k-1} w_u \, x_{s i + u}$ |
| [Two-dimensional convolution](https://morrison-lab.github.io/lds/chapters/cnn-rnn.html#def-convolution) | $z_{ij} = b + \sum_{u=0}^{k-1} \sum_{v=0}^{k-1} w_{uv} \, x_{s i + u, \, s j + v}$ |
| Max pooling | $z_{ij} = \max_{0 \le u, v < k} x_{s i + u, \, s j + v}$ |
| Product of the earlier layers’ strides | $J_l = s_1 s_2 \cdots s_{l - 1}$ |
| [Receptive field](https://morrison-lab.github.io/dds/chapters/cnns.html#def-receptive-field) side after $L$ layers | $1 + \sum_{l=1}^{L} (k_l - 1) J_l$ |

Table 5: Convolutional networks: kernel size $k$, stride $s$, padding $p$, bias $b$.

|  |  |
|----|----|
| Sigmoid (expit) function | ${\operatorname{expit}\mathopen{}\left(a\right)\mathclose{}} = \frac{1}{1 + \text{e}^{-a}}$ |
| Hyperbolic tangent | ${\tanh\mathopen{}\left(a\right)\mathclose{}} = \frac{\text{e}^{a} - \text{e}^{-a}}{\text{e}^{a} + \text{e}^{-a}}$ |
| [Recurrent layer](https://morrison-lab.github.io/lds/chapters/cnn-rnn.html#def-recurrent-layer) | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{h}}\vphantom{h}}_t = {\tanh\mathopen{}\left(\mathbf{W}_x \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t + {\mathbf{W}_{hh}}\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{h}}\vphantom{h}}_{t - 1} + \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{b}}\vphantom{b}}\right)\mathclose{}}$ |
| Map for each gate or candidate | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{a}}\vphantom{a}}_t = \mathbf{W} \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t + \mathbf{U} \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{h}}\vphantom{h}}_{t - 1} + \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{b}}\vphantom{b}} + \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{c}}\vphantom{c}}$ |
| [LSTM](https://morrison-lab.github.io/lds/chapters/cnn-rnn.html#def-lstm) forget gate | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{f}}\vphantom{f}}_t = {\operatorname{expit}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{a}}\vphantom{a}}_t\right)\mathclose{}} \rule[-6.5pt]{0pt}{0pt}$ |
| LSTM input gate | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{i}}\vphantom{i}}_t = {\operatorname{expit}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{a}}\vphantom{a}}_t\right)\mathclose{}}$ |
| LSTM output gate | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{o}}\vphantom{o}}_t = {\operatorname{expit}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{a}}\vphantom{a}}_t\right)\mathclose{}}$ |
| LSTM candidate | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{u}}\vphantom{u}}_t = {\tanh\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{a}}\vphantom{a}}_t\right)\mathclose{}}$ |
| LSTM cell state | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{c}}\vphantom{c}}_t = \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{f}}\vphantom{f}}_t \odot\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{c}}\vphantom{c}}_{t - 1} + \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{i}}\vphantom{i}}_t \odot\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{u}}\vphantom{u}}_t$ |
| LSTM hidden state | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{h}}\vphantom{h}}_t = \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{o}}\vphantom{o}}_t \odot{\tanh\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{c}}\vphantom{c}}_t\right)\mathclose{}}$ |
| [GRU](https://morrison-lab.github.io/dds/chapters/rnns.html#def-gru) update gate | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}_t = {\operatorname{expit}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{a}}\vphantom{a}}_t\right)\mathclose{}}$ |
| GRU reset gate | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{r}}\vphantom{r}}_t = {\operatorname{expit}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{a}}\vphantom{a}}_t\right)\mathclose{}}$ |
| GRU candidate | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{u}}\vphantom{u}}_t = {\tanh\mathopen{}\left(\mathbf{W} \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t + \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{b}}\vphantom{b}} + \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{r}}\vphantom{r}}_t \odot\mathopen{}\left(\mathbf{U} \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{h}}\vphantom{h}}_{t - 1} + \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{c}}\vphantom{c}}\right)\mathclose{}\right)\mathclose{}}$ |
| GRU hidden state | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{h}}\vphantom{h}}_t = \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}_t \odot\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{h}}\vphantom{h}}_{t - 1} + {\mathopen{}\left(1 - \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}_t\right)\mathclose{}} \odot\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{u}}\vphantom{u}}_t$ |

Table 6: Recurrent networks, where $\odot$ multiplies entry by entry.

|  |  |
|----|----|
| Probability of a sequence | $\prod_{t=1}^{n} {{\Pr\mathopen{}\left(w_t \mid w_1, \dots, w_{t - 1}\right)\mathclose{}}}$ |
| [Bigram estimate](https://morrison-lab.github.io/dds/chapters/language-models.html#def-bigram-model) | ${{\Pr\mathopen{}\left(w' \mid w\right)\mathclose{}}} = \frac{\text{count}(w \, w')}{\text{count}(w)}$ |
| [Add-one smoothing](https://morrison-lab.github.io/dds/chapters/language-models.html#def-add-one-smoothing) | ${{\Pr\mathopen{}\left(w' \mid w\right)\mathclose{}}} = \frac{\text{count}(w \, w') + 1}{\text{count}(w) + V}$ |
| [Perplexity](https://morrison-lab.github.io/dds/chapters/language-models.html#def-perplexity) | $\mathrm{PP}= {\operatorname{exp}\mathopen{}\left\{-\frac{1}{n}\sum_{i=1}^{n} {\operatorname{log}\mathopen{}\left\{p_i\right\}\mathclose{}}\right\}\mathclose{}}$ |
| Sampling at [temperature](https://morrison-lab.github.io/dds/chapters/language-models.html#def-temperature) $T$ | ${\operatorname{softmax}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}/ T\right)\mathclose{}}$ |

Table 7: Language models, with $V$ distinct tokens.

|  |  |
|----|----|
| Queries | $\mathbf{Q} = \mathbf{X} \mathbf{\Omega}_Q$ |
| Keys | $\mathbf{K} = \mathbf{X} \mathbf{\Omega}_K$ |
| Values | $\mathbf{V} = \mathbf{X} \mathbf{\Omega}_V$ |
| [Scaled dot-product attention](https://morrison-lab.github.io/dds/chapters/attention-transformers.html#def-attention) | ${\operatorname{Attention}\mathopen{}\left(\mathbf{Q}, \mathbf{K}, \mathbf{V}\right)\mathclose{}} = {\operatorname{softmax}\mathopen{}\left(\frac{\mathbf{Q} {\mathbf{K}}^{\top}}{\sqrt{d_k}}\right)\mathclose{}} \mathbf{V}$ |
| Score of one key | $s_j = {\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{q}}\vphantom{q}}}^{\top} \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{k}}\vphantom{k}}_j / \sqrt{d_k} \rule[-6.5pt]{0pt}{0pt}$ |
| One softmax entry | ${\operatorname{softmax}\mathopen{}\left(s_1, \dots, s_n\right)\mathclose{}}_k = \frac{\text{e}^{s_k}}{\sum_j \text{e}^{s_j}}$ |
| Attention weights | $(\alpha_1, \dots, \alpha_n) = {\operatorname{softmax}\mathopen{}\left(s_1, \dots, s_n\right)\mathclose{}}$ |
| Output for one query | $\sum_{j=1}^{n} \alpha_j \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{v}}\vphantom{v}}_j$ |
| Even entry of a [positional encoding](https://morrison-lab.github.io/dds/chapters/attention-transformers.html#def-positional-encoding) | ${\operatorname{PE}\mathopen{}\left(p\right)\mathclose{}}_{2i} = {\sin\mathopen{}\left(p / 10000^{2i / d}\right)\mathclose{}}$ |
| Odd entry of a positional encoding | ${\operatorname{PE}\mathopen{}\left(p\right)\mathclose{}}_{2i + 1} = {\cos\mathopen{}\left(p / 10000^{2i / d}\right)\mathclose{}}$ |
| Attention step of a [Transformer block](https://morrison-lab.github.io/dds/chapters/attention-transformers.html#def-transformer-block) | $\mathbf{H}' = \mathbf{H} + {\operatorname{MultiHead}\mathopen{}\left({\operatorname{LayerNorm}\mathopen{}\left(\mathbf{H}\right)\mathclose{}}\right)\mathclose{}}$ |
| Feedforward step of a Transformer block | $\mathbf{H}'' = \mathbf{H}' + {\operatorname{FFN}\mathopen{}\left({\operatorname{LayerNorm}\mathopen{}\left(\mathbf{H}'\right)\mathclose{}}\right)\mathclose{}}$ |

Table 8: Attention and Transformers, with keys of length $d_k$, position $p$, and encodings of length $d$.

|  |  |
|----|----|
| Next-token loss | $-\frac{1}{n}\sum_{i=1}^{n} {\operatorname{log}\mathopen{}\left\{p_i\right\}\mathclose{}}$ |
| Masked-token loss | $-\frac{1}{\mathopen{}\left|M\right|\mathclose{}}\sum_{i\in M} {\operatorname{log}\mathopen{}\left\{p_i\right\}\mathclose{}}$ |

Table 9: Pretraining, with $p_i$ the probability of the correct token at position $i$, for $n$ positions or a set $M$ of hidden positions.

|  |  |
|----|----|
| [Draw of the code](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-reparameterization) | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}= \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\mu}}\vphantom{\mu}}+ \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\sigma}}\vphantom{\sigma}}\odot\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}\rule[-6.5pt]{0pt}{0pt}$ |
| Distribution of the noise | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}\sim {\operatorname{N}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{0}}\vphantom{0}}, \mathbb{I}\right)\mathclose{}}$ |
| [KL divergence](https://morrison-lab.github.io/dds/chapters/generative-models.html#thm-kl-normal) of one entry | ${{D_{\mathrm{KL}}}\mathopen{}\left({\operatorname{N}\mathopen{}\left(\mu, \sigma^2\right)\mathclose{}} \,\Vert\, {\operatorname{N}\mathopen{}\left(0, 1\right)\mathclose{}}\right)\mathclose{}} = \frac{1}{2} \mathopen{}\left(\mu^2+ \sigma^2- 1 - {\operatorname{log}\mathopen{}\left\{\sigma^2\right\}\mathclose{}}\right)\mathclose{}$ |
| [Loss](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-vae) for one input | $\text{reconstruction loss} + \sum_{j=1}^{k} {{D_{\mathrm{KL}}}\mathopen{}\left({\operatorname{N}\mathopen{}\left(\mu_j, \sigma^2_j\right)\mathclose{}} \,\Vert\, {\operatorname{N}\mathopen{}\left(0, 1\right)\mathclose{}}\right)\mathclose{}}$ |

Table 10: Variational autoencoders, with a code of length $k$, where $\odot$ multiplies entry by entry.

|  |  |
|----|----|
| [Value](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-gan) | ${V\mathopen{}\left({D}, G\right)\mathclose{}} = {\mathbb{E}\mathopen{}\left[{\operatorname{log}\mathopen{}\left\{{{D}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{X}}\vphantom{X}}\right)\mathclose{}}\right\}\mathclose{}}\right]\mathclose{}} + {\mathbb{E}\mathopen{}\left[{\operatorname{log}\mathopen{}\left\{1 - {{D}\mathopen{}\left({G\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{Z}}\vphantom{Z}}\right)\mathclose{}}\right)\mathclose{}}\right\}\mathclose{}}\right]\mathclose{}}$ |
| [Optimal discriminator](https://morrison-lab.github.io/dds/chapters/generative-models.html#thm-best-discriminator) | ${{D}^{*}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}\right)\mathclose{}} = \frac{{\mathbb{p}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}\right)\mathclose{}}}{{\mathbb{p}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}\right)\mathclose{}} + {\mathbb{p}_{g}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}\right)\mathclose{}}}$ |

Table 11: Generative adversarial networks.

|  |  |
|----|----|
| [One forward step](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-forward-process) | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t = \sqrt{1 - \beta_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_{t - 1} + \sqrt{\beta_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}_t$ |
| Cumulative product | $\bar{\alpha}_t = \prod_{s=1}^{t} (1 - \beta_s)$ |
| [Noisy point](https://morrison-lab.github.io/dds/chapters/generative-models.html#thm-forward-marginal) from the data point | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t = \sqrt{\bar{\alpha}_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_0 + \sqrt{1 - \bar{\alpha}_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}$ |
| [Training loss](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-diffusion-model) | ${\mathopen{}\left\lVert\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}- {\varepsilon_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t, t\right)\mathclose{}}\right\rVert\mathclose{}}^2$ |
| One sampling step back | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_{t - 1} = \frac{1}{\sqrt{1 - \beta_t}} {\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t - \frac{\beta_t}{\sqrt{1 - \bar{\alpha}_t}} \, {\varepsilon_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t, t\right)\mathclose{}}\right)\mathclose{}} + \sqrt{\beta_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}_t \quad (t > 1)$ |

Table 12: Diffusion models.

|  |  |
|----|----|
| [Sample mean](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-sample-mean) | ${\bar{x}} = \frac{1}{n}\sum_{i=1}^{n} x_i$ |
| [Sample standard deviation](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-sample-sd) | $\sqrt{\frac{1}{n - 1} \sum_{i=1}^{n} {\mathopen{}\left(x_i - {\bar{x}}\right)\mathclose{}}^{2}}$ |

Table 13: Summaries of repeated runs.

|  |  |
|----|----|
| [Low-rank adaptation](https://morrison-lab.github.io/dds/chapters/applications.html#def-lora) | $(\mathbf{\Omega}+ \mathbf{B} \mathbf{A}) \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}$ |

Table 14: Fine-tuning.

|  |  |
|----|----|
| Log of an exponential | ${\operatorname{log}\mathopen{}\left\{\text{e}^{s}\right\}\mathclose{}} = s$ |
| Log of a product | ${\operatorname{log}\mathopen{}\left\{a b\right\}\mathclose{}} = {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}} + {\operatorname{log}\mathopen{}\left\{b\right\}\mathclose{}}$ |
| Log of a quotient | ${\operatorname{log}\mathopen{}\left\{a / b\right\}\mathclose{}} = {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}} - {\operatorname{log}\mathopen{}\left\{b\right\}\mathclose{}}$ |
| Log of a power | ${\operatorname{log}\mathopen{}\left\{a^k\right\}\mathclose{}} = k {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}}$ |
| Exponential of a negative | $\text{e}^{-s} = 1 / \text{e}^{s}$ |

Table 15: Logarithms (natural) and exponentials, for $a, b > 0$.

Back to top
