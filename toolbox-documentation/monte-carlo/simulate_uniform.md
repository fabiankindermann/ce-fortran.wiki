<pre>
<span class="fsub">subroutine</span> simulate_uniform(<span class="out">x</span>, <span class="opt">a</span>, <span class="opt">b</span>, <span class="opt">fixed</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Simulates independent draws from a random variable following a uniform distribution on the interval <img src="https://render.githubusercontent.com/render/math?math=[a, b]">.</p>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: x</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="out">real*8 :: x(:)</span></code><br />
The subroutine stores the realizations of the draws from the random variable in the scalar or one-dimensional array <code>x</code>. If <code>x</code> is a scalar, the subroutine only draws one realization. If <code>x</code> is a one-dimensional array, the subroutine fills up all the array elements with independent draws from the random variable.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: a</span></code><br />
The left endpoint of the interval on which the distribution exists. If not present, the subroutine uses <code>a = 0</code>.</li>
<li><code><span class="opt">real*8 :: b</span></code><br />
The right endpoint of the interval on which the distribution exists. If not present, the subroutine uses <code>b = 1</code>. Note that <img src="https://render.githubusercontent.com/render/math?math=b \geq a"> needs to hold, otherwise the subroutine throws an error message.</li>
<li><code><span class="opt">logical :: fixed</span></code><br />
If a logical variable <code>fixed</code> is passed to the subroutine that takes the value <code>.true.</code>, the subroutine uses a fixed random seed. As a result, the sequence of random numbers drawn by the subroutine will always be the same every time your program is restarted. If <code>fixed</code> is not present or takes a value of <code>.false.</code>, then the random seed is initialized at some arbitrary value that depends on the time and date at which you started your program. Hence, the series of random numbers drawn by this subroutine will be different every time your program is restarted.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>The <a href="https://gcc.gnu.org/onlinedocs/gcc-4.8.5/gfortran/RANDOM_005fSEED.html" rel="noopener" target="_blank">GNU gfortran compiler documentation</a> for the initialization of the seed of the random number generator.
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &#038; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_16.f90</code></li>
<li><code>prog04_03.f90</code></li>
<li><code>prog04_08.f90</code></li>
</ul>
</li>
</ul>
