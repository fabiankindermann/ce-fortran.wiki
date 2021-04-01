<pre>
<span class="fsub">function</span> bernoulliCDF(<span class="inp">k</span>, <span class="inp">p</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the cumulative distribution function<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=F(k) = \begin{cases}0 &#038; \text{for } k \lt 0\\1-p \enspace&#038; \text{for } k = 0\\1 &#038; \text{for } k \geq 1\end{cases}"></p>
of the Bernoulli distribution with probability <img src="https://render.githubusercontent.com/render/math?math=p"> to draw a value of <img src="https://render.githubusercontent.com/render/math?math=1">.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: k</span></code><br />
The point where to evaluate the cumulative distribution function of the Bernoulli distribution.</li>
<li><code><span class="inp">real*8 :: p</span></code><br />
The probability that a value of <img src="https://render.githubusercontent.com/render/math?math=1"> is drawn. Note that this input parameter needs to be in the interval <img src="https://render.githubusercontent.com/render/math?math=[0; 1]">.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: bernoulliCDF</code><br />
The value of the cumulative distribution function at <code>k</code>.</li>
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
