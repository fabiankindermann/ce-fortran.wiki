
<pre>
<span class="fsub">subroutine</span> setiter_min(<span class="inp">iter</span>)
</pre>
<h4><span class="fsub2">Description:</span></h4>
<p>Allows to alter the maximum number of iterations of the minimizer <code>fminsearch</code>, if you feel that the default number of 200 iterations is not enough for solving your problem. Increasing the number of iterations can be a solution, if you frequently see the warning message </code>fminsearch: maximum iterations exceeded</code>. Note, however, that the frequent throwing of warning messages like this typically indicates a programming error, in which case increasing the number of iterations will not help.</p>
<h4><span class="inp">Input arguments:</span></h4>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: iter</span></code><br />
A scalar value indicating the new number of iterations. Note that <code>iter</code> needs to be strictly greater than 0, otherwise the subroutine will throw an error message.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Brent, R.P. (2003). <span style="font-style: italic">Algorithms for Minimization without Derivatives</span>. Mineola: Dover Books on Mathematics.</li>
<li>Acton, F.S. (1997). <span style="font-style: italic">Numerical Methods that Work</span>. The Mathematical Association of America.</li>
</ul>
</li>
</ul>
