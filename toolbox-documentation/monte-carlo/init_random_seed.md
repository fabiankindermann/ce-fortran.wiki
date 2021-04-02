<pre> <span class="fsub">subroutine</span> init_random_seed(<span class="opt">fixed</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Initializes the random seed in order to allow for the simulation of random numbers. If the random seed is not initialized, at least on some operating systems the sequence drawn with the random number generator might be identical for any call of the generator.</p>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">logical :: fixed</span></code><br />
If a logical variable <code>fixed</code> is passed to the subroutine that takes the value <code>.true.</code>, the subroutine uses a fixed random seed. As a result, the sequence of random numbers drawn by the subroutine will always be the same every time your program is restarted. If <code>fixed</code> is not present or takes a value of <code>.false.</code>, then the random seed is initialized at some arbitrary value that depends on the time and date at which you started your program. Hence, the series of random numbers drawn by this subroutine will be different every time your program is restarted.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>The <a href="https://gcc.gnu.org/onlinedocs/gcc-4.8.5/gfortran/RANDOM_005fSEED.html" rel="noopener noreferrer" target="_blank">GNU gfortran compiler documentation</a> for the initialization of the seed of the random number generator.</li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &amp; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>sol_prog01_07.f90</code></li>
<li><code>sol_prog01_08.f90</code></li>
</ul>
</li>
</ul>