<pre>
<span class="fsub">subroutine</span> sort(x, <span class="opt">iorder</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine sorts an array <code>x</code> in ascending order. The array can either be of type <code>integer</code> or <code>real*8</code>. The subroutine can also return the ordering permutation.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: x(:)</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:)</span></code><br />
An array of arbitrary length that should be sorted in ascending order.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">integer :: x(:)</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="out">real*8 :: x(:)</span></code><br />
After the sorting process is finished, the subroutine stores the sorted array in the variable <code>x</code>.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">integer :: iorder(:)</span></code><br />
In this one-dimensional array that must have exactly the same length as the array <code>x</code>, the subroutine stores the ordering permutation, meaning that for any element of the original input array <code>x</code>, the subroutine stores where this element went after the sorting process. If, hence, <code>iorder(1) = 3</code>, then the first element of the original array <code>x</code> will be the third element of the sorted array. Recording the permutation ordering is useful, if you have other arrays that should be rearranged in the same way as <code>x</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>The <a href="https://en.wikibooks.org/wiki/Algorithm_Implementation/Sorting/Quicksort#FORTRAN_90.2F95" rel="noopener" target="_blank">Quicksort</a> algorithm in the Wikibook &#8220;Algorithm Implementation&#8221;.</li>
<li>The Qsort implementation in the <a href="https://sourceforge.net/projects/afnl/" rel="noopener" target="_blank">A FORTRAN 90 Numerical Library (AFNL)</a></li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Cormen, T.H., Leiserson, C.E., Rivest, R.L. &#038; Stein, C. (2009). <span style="text-style:italic">Introduction to Algorithms</span>, 3rd edition. Cambridge: MIT Press.
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog04_08.f90</code></li>
<li><code>prog04_09.f90</code></li>
<li><code>prog10_04.f90</code></li>
</ul>
</li>
</ul>
