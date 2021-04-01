<pre>
<span class="fsub">subroutine</span> plot(<span class="inp">xin</span>, <span class="inp">yin</span>, <span class="opt">color</span>, <span class="opt">linewidth</span>, <span class="opt">marker</span>, <span class="opt">markersize</span>, <span class="opt">noline</span>, <span class="opt">legend</span>)
</pre>
<h4><span class="fsub2">Description:</span></h4>
<p>Our toolbox provides a set of routines that can be used for plotting graphs directly out of your Fortran program. The plotting process for 2D-graphs thereby consists of two steps. The subroutines <a href="https://www.ce-fortran.com/plot/">plot</a> and <a href="https://www.ce-fortran.com/plot_hist/">plot_hist</a> allow to add plotdata (i.e. lines, dots and histograms) to your plots (almost as many as you want). After you&#8217;ve added all the necessary data to your plot, you can start the plotting process by means of the subroutine <a href="https://www.ce-fortran.com/execplot/">execplot</a>, which will transfer your plot data to the program <a href="http://gnuplot.info/" target=_blank>GNUplot</a> and start this program, so that your graphs will be displayed in a pop-up window. </p>
<p>The subroutine <code>plot</code> add as line made of the x-y-data-pairs <code>xi</code> and <code>yi</code> to your plot. It also contains a couple of optional plot formatting inputs.</p>
<h4><span class="inp">Input arguments:</span></h4>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: xin(:)</span></code><br />
This is a one-dimensional array of arbitrary length that contains the x-data for plotting.</li>
<li><code><span class="inp">real*8 :: yin(:)</span></code><br />
This is a one-dimensional array that contains the y-data for plotting. This array needs to have exactly the same length as the array <code>xin</code>. Otherwise the subroutine throws an error message.</li>
</ul>
<h4><span class="opt">Optional arguments:</span></h4>
<ul style="list-style: none;">
<li><code><span class="opt">character(LEN=*) :: color</span></code><br />
This <code>character</code> argument allows to specify the color of the line that should be drawn. You can use both literal color names like <code>'blue'</code> or <code>'red'</code> or hexadecimal color codes like <code>'#0000FF'</code> for blue or <code>'#FF0000'</code> for red. The internet offers multiple sources that allow you to determine the hexadecimal codes of colors. For further information about colors in GNUplot, you can look at its <a href="http://www.gnuplot.info/documentation.html" target=_blank>documentation</a>. If no color value is specified, then the plotting routine will give each line a different color according to a predetermined color scheme.</li>
<li><code><span class="opt">real*8 :: linewidth</span></code><br />
This variable specifies the width of the line that should be drawn. The default linewidth is equal to <code>2d0</code>.</li>
<li><code><span class="opt">integer :: marker</span></code><br />
This variable specifies whether a marker should be placed on each x-y-data-pair and how this marker should look like. If this argument is not present when the subroutine <code>plot</code> is called, then no marker will be placed. If this argument is present in your subroutine call, then you can choose among 13 different markers. Just try out for yourself how they look like. Note that when the <code>nolines</code> option is set to <code>.true.</code>, then markers are placed automatically on this plot.</li>
<li><code><span class="opt">real*8 :: markersize</span></code><br />
This variable specifies the size of the markers set on each x-y-data-pair. The default markersize is equal to <code>1d0</code>.</li>
<li><code><span class="opt">logical :: noline</span></code><br />
If this logical variable is present and set to a value of <code>.true.</code>, then there will be no connecting line between the x-y-data-pairs supplied in <code>xi</code> and <code>yi</code>. Instead, the subroutine will only draw markers for each x-y-data-pair.</li>
<li><code><span class="opt">character(LEN=*) :: legend</span></code><br />
Through this character variable of arbitrary length, you can supply a legend entry for the respective line you want to plot.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li><a href="http://www.gnuplot.info/documentation.html" rel="noopener" target="_blank">The gnuplot documentation.</a></li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog01_17.f90</code></li>
<li><code>prog02_15.f90</code></li>
<li><code>prog02_16.f90</code></li>
<li><code>prog02_17.f90</code></li>
<li><code>prog02_18.f90</code></li>
<li><code>prog04_01.f90</code></li>
<li><code>prog04_04.f90</code></li>
<li><code>prog04_05.f90</code></li>
<li><code>prog04_08.f90</code></li>
<li><code>prog04_09.f90</code></li>
<li><code>prog08_01.f90</code></li>
<li><code>prog08_02.f90</code></li>
<li><code>prog08_03.f90</code></li>
<li><code>prog08_04.f90</code></li>
<li><code>prog08_05.f90</code></li>
<li><code>prog08_06.f90</code></li>
<li><code>prog08_07.f90</code></li>
<li><code>prog09_01.f90</code></li>
<li><code>prog09_02.f90</code></li>
<li><code>prog09_03.f90</code></li>
<li><code>prog09_04.f90</code></li>
<li><code>prog09_09.f90</code></li>
<li><code>prog09_10.f90</code></li>
<li><code>prog10_01.f90</code></li>
<li><code>prog10_02.f90</code></li>
<li><code>prog10_03.f90</code></li>
<li><code>prog10_04.f90</code></li>
<li><code>prog10_05.f90</code></li>
<li><code>prog10_06.f90</code></li>
</ul>
</li>
</ul>
