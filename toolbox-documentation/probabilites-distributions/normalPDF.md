<pre>
<span class="fsub">function</span> normalPDF(<span class="inp">x</span>, <span class="opt">mu</span>, <span class="opt">sigma</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the probability density function<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=f(x) = \frac{1}{\sqrt{2\pi\sigma^2}} \cdot \exp\left[-\frac{1}{2}\cdot \left(\frac{x-\mu}{\sigma}\right)^2\right]"></p>
of the normal distribution with mean <img src="https://render.githubusercontent.com/render/math?math=\mu"> and variance <img src="https://render.githubusercontent.com/render/math?math=\sigma^2">.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the probability density function of the normal distribution.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: mu</span></code><br />
The mean of the distribution. If not present, the function uses <code>mu = 0</code>.</li>
<li><code><span class="opt">real*8 :: sigma</span></code><br />
The variance <img src="https://render.githubusercontent.com/render/math?math=\sigma^2"> of the distribution. If not present, the function uses <code>sigma = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: normalPDF</code><br />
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
