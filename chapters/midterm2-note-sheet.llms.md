# Midterm 2 note sheet

Code

[Download the PDF](midterm2-note-sheet.pdf)

|  |  |
|----|----|
| [Output side](https://morrison-lab.github.io/lds/chapters/cnn-rnn.html#thm-output-size) for input side $n$ | $\mathopen{}\left\lfloor\frac{n + 2p - k}{s}\right\rfloor\mathclose{} + 1$ |
| One-dimensional convolution | $z_i = b + \sum_{u=0}^{k-1} w_u \, x_{s i + u}$ |
| [Two-dimensional convolution](https://morrison-lab.github.io/lds/chapters/cnn-rnn.html#def-convolution) | $z_{ij} = b + \sum_{u=0}^{k-1} \sum_{v=0}^{k-1} w_{uv} \, x_{s i + u, \, s j + v}$ |
| Max pooling | $z_{ij} = \max_{0 \le u, v < k} x_{s i + u, \, s j + v}$ |
| Product of the earlier layers’ strides | $J_l = s_1 s_2 \cdots s_{l - 1}$ |
| [Receptive field](https://morrison-lab.github.io/dds/chapters/cnns.html#def-receptive-field) side after $L$ layers | $1 + \sum_{l=1}^{L} (k_l - 1) J_l$ |

Table 1: Convolutional networks: kernel size $k$, stride $s$, padding $p$, bias $b$.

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

Table 2: Recurrent networks, where $\odot$ multiplies entry by entry.

|  |  |
|----|----|
| Probability of a sequence | $\prod_{t=1}^{n} {{\Pr\mathopen{}\left(w_t \mid w_1, \dots, w_{t - 1}\right)\mathclose{}}}$ |
| [Bigram estimate](https://morrison-lab.github.io/dds/chapters/language-models.html#def-bigram-model) | ${{\Pr\mathopen{}\left(w' \mid w\right)\mathclose{}}} = \frac{\text{count}(w \, w')}{\text{count}(w)}$ |
| [Add-one smoothing](https://morrison-lab.github.io/dds/chapters/language-models.html#def-add-one-smoothing) | ${{\Pr\mathopen{}\left(w' \mid w\right)\mathclose{}}} = \frac{\text{count}(w \, w') + 1}{\text{count}(w) + V}$ |
| [Perplexity](https://morrison-lab.github.io/dds/chapters/language-models.html#def-perplexity) | $\mathrm{PP}= {\operatorname{exp}\mathopen{}\left\{-\frac{1}{n}\sum_{i=1}^{n} {\operatorname{log}\mathopen{}\left\{p_i\right\}\mathclose{}}\right\}\mathclose{}}$ |
| Sampling at [temperature](https://morrison-lab.github.io/dds/chapters/language-models.html#def-temperature) $T$ | ${\operatorname{softmax}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}/ T\right)\mathclose{}}$ |

Table 3: Language models, with $V$ distinct tokens.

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

Table 4: Attention and Transformers, with keys of length $d_k$, position $p$, and encodings of length $d$.

|  |  |
|----|----|
| Log of an exponential | ${\operatorname{log}\mathopen{}\left\{\text{e}^{s}\right\}\mathclose{}} = s$ |
| Log of a product | ${\operatorname{log}\mathopen{}\left\{a b\right\}\mathclose{}} = {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}} + {\operatorname{log}\mathopen{}\left\{b\right\}\mathclose{}}$ |
| Log of a quotient | ${\operatorname{log}\mathopen{}\left\{a / b\right\}\mathclose{}} = {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}} - {\operatorname{log}\mathopen{}\left\{b\right\}\mathclose{}}$ |
| Log of a power | ${\operatorname{log}\mathopen{}\left\{a^k\right\}\mathclose{}} = k {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}}$ |
| Exponential of a negative | $\text{e}^{-s} = 1 / \text{e}^{s}$ |

Table 5: Logarithms (natural) and exponentials, for $a, b > 0$.

Back to top
