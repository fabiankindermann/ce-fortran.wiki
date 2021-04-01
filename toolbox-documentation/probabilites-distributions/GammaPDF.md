<pre>
<span class="fsub">function</span> GammaPDF(<span class="inp">x</span>, <span class="opt">alpha</span>, <span class="opt">beta</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the probability density function<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=f(x) = \frac{\beta^\alpha}{\Gamma(\alpha)} \cdot x^{\alpha-1}\cdot \exp\left(-\beta x\right)"></p>
of the Gamma distribution with shape <img src="https://render.githubusercontent.com/render/math?math=\alpha"> and rate <img src="https://render.githubusercontent.com/render/math?math=\beta">. <img src="https://render.githubusercontent.com/render/math?math=\Gamma(x)"> denotes the complete gamma function.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the probability density function of the Gamma distribution.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: alpha</span></code><br />
Shape parameter. If not present, the function uses <code>alpha = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
<li><code><span class="opt">real*8 :: beta</span></code><br />
Rate parameter. If not present, the function uses <code>beta = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: GammaPDF</code><br />
The value of the density at <code>x</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &#038; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_15.f90</code></li>
</ul>
</li>
</ul>
