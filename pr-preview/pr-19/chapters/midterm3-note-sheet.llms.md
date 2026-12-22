# Midterm 3 note sheet

Code

[Download the PDF](midterm3-note-sheet.pdf)

|  |  |
|----|----|
| Next-token loss | $-\frac{1}{n}\sum_{i=1}^{n} {\operatorname{log}\mathopen{}\left\{p_i\right\}\mathclose{}}$ |
| Masked-token loss | $-\frac{1}{\mathopen{}\left|M\right|\mathclose{}} \sum_{i \in M} {\operatorname{log}\mathopen{}\left\{p_i\right\}\mathclose{}}$ |

Table 1: Pretraining, with $p_i$ the probability of the correct token at position $i$, for $n$ positions or a set $M$ of hidden positions.

|  |  |
|----|----|
| [Draw of the code](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-reparameterization) | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}= \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\mu}}\vphantom{\mu}}+ \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\sigma}}\vphantom{\sigma}}\odot \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}\rule[-6.5pt]{0pt}{0pt}$ |
| Distribution of the noise | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}\sim {\operatorname{N}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{0}}\vphantom{0}}, \mathbb{I}\right)\mathclose{}}$ |
| [KL divergence](https://morrison-lab.github.io/dds/chapters/generative-models.html#thm-kl-normal) of one entry | ${{D_{\mathrm{KL}}}\mathopen{}\left({\operatorname{N}\mathopen{}\left(\mu, \sigma^2\right)\mathclose{}} \,\Vert\, {\operatorname{N}\mathopen{}\left(0, 1\right)\mathclose{}}\right)\mathclose{}} = \frac{1}{2} \mathopen{}\left(\mu^2+ \sigma^2- 1 - {\operatorname{log}\mathopen{}\left\{\sigma^2\right\}\mathclose{}}\right)\mathclose{}$ |
| [Loss](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-vae) for one input | $\text{reconstruction loss} + \sum_{j=1}^{k} {{D_{\mathrm{KL}}}\mathopen{}\left({\operatorname{N}\mathopen{}\left(\mu_j, \sigma^2_j\right)\mathclose{}} \,\Vert\, {\operatorname{N}\mathopen{}\left(0, 1\right)\mathclose{}}\right)\mathclose{}}$ |

Table 2: Variational autoencoders, with a code of length $k$.

|  |  |
|----|----|
| [Value](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-gan) | ${V\mathopen{}\left({D}, G\right)\mathclose{}} = {\mathbb{E}\mathopen{}\left[{\operatorname{log}\mathopen{}\left\{{{D}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{X}}\vphantom{X}}\right)\mathclose{}}\right\}\mathclose{}}\right]\mathclose{}} + {\mathbb{E}\mathopen{}\left[{\operatorname{log}\mathopen{}\left\{1 - {{D}\mathopen{}\left({G\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{Z}}\vphantom{Z}}\right)\mathclose{}}\right)\mathclose{}}\right\}\mathclose{}}\right]\mathclose{}}$ |
| [Optimal discriminator](https://morrison-lab.github.io/dds/chapters/generative-models.html#thm-best-discriminator) | ${{D}^{*}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}\right)\mathclose{}} = \frac{{\mathbb{p}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}\right)\mathclose{}}}{{\mathbb{p}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}\right)\mathclose{}} + {\mathbb{p}_{g}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}\right)\mathclose{}}}$ |

Table 3: Generative adversarial networks.

|  |  |
|----|----|
| [One forward step](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-forward-process) | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t = \sqrt{1 - \beta_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_{t - 1} + \sqrt{\beta_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}_t$ |
| Cumulative product | $\bar{\alpha}_t = \prod_{s=1}^{t} (1 - \beta_s)$ |
| [Noisy point](https://morrison-lab.github.io/dds/chapters/generative-models.html#thm-forward-marginal) from the data point | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t = \sqrt{\bar{\alpha}_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_0 + \sqrt{1 - \bar{\alpha}_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}$ |
| [Training loss](https://morrison-lab.github.io/dds/chapters/generative-models.html#def-diffusion-model) | ${\mathopen{}\left\lVert\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\varepsilon}}\vphantom{\varepsilon}}- {\varepsilon_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t, t\right)\mathclose{}}\right\rVert\mathclose{}}^2$ |
| One sampling step back | $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_{t - 1} = \frac{1}{\sqrt{1 - \beta_t}} {\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t - \frac{\beta_t}{\sqrt{1 - \bar{\alpha}_t}} \, {\varepsilon_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\theta}}\vphantom{\theta}}}\mathopen{}\left(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}_t, t\right)\mathclose{}}\right)\mathclose{}} + \sqrt{\beta_t} \, \mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{z}}\vphantom{z}}_t \quad (t > 1)$ |

Table 4: Diffusion models.

|  |  |
|----|----|
| [Sample mean](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-sample-mean) | ${\bar{x}} = \frac{1}{n}\sum_{i=1}^{n} x_i$ |
| [Sample standard deviation](https://morrison-lab.github.io/sds/exploratory-descriptive.html#def-sample-sd) | $\sqrt{\frac{1}{n - 1} \sum_{i=1}^{n} {\mathopen{}\left(x_i - {\bar{x}}\right)\mathclose{}}^{2}}$ |

Table 5: Summaries of repeated runs.

|  |  |
|----|----|
| Log of an exponential | ${\operatorname{log}\mathopen{}\left\{\text{e}^{s}\right\}\mathclose{}} = s$ |
| Log of a product | ${\operatorname{log}\mathopen{}\left\{a b\right\}\mathclose{}} = {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}} + {\operatorname{log}\mathopen{}\left\{b\right\}\mathclose{}}$ |
| Log of a quotient | ${\operatorname{log}\mathopen{}\left\{a / b\right\}\mathclose{}} = {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}} - {\operatorname{log}\mathopen{}\left\{b\right\}\mathclose{}}$ |
| Log of a power | ${\operatorname{log}\mathopen{}\left\{a^k\right\}\mathclose{}} = k {\operatorname{log}\mathopen{}\left\{a\right\}\mathclose{}}$ |
| Exponential of a negative | $\text{e}^{-s} = 1 / \text{e}^{s}$ |

Table 6: Logarithms (natural) and exponentials, for $a, b > 0$.

Back to top
