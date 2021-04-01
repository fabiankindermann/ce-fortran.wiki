<pre>
<span class="fsub">subroutine</span> plot_hist(<span class="inp">xvalues</span>, <span class="inp">nbins</span>, <span class="opt">left</span>, <span class="opt">right</span>, <span class="opt">incl_outside</span>, <span class="opt">absolute</span>, <span class="opt">color</span>, <span class="opt">legend</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Our toolbox provides a set of routines that can be used for plotting graphs directly out of your Fortran program. The plotting process for 2D-graphs thereby consists of two steps. The subroutines <a href="https://www.ce-fortran.com/plot/">plot</a> and <a href="https://www.ce-fortran.com/plot_hist/">plot_hist</a> allow to add plotdata (i.e. lines, dots and histograms) to your plots (almost as many as you want). After you&#8217;ve added all the necessary data to your plot, you can start the plotting process by means of the subroutine <a href="https://www.ce-fortran.com/execplot/">execplot</a>, which will transfer your plot data to the program <a href="http://gnuplot.info/" target=_blank>GNUplot</a> and start this program, so that your graphs will be displayed in a pop-up window. </p>
<p>The subroutine <code>plot_hist</code> with automatic plot creation adds as histogram to your plot. The subroutine creates a histogram with <img src="https://render.githubusercontent.com/render/math?math=n"> different equally spaced bins from the data <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^m"> that is supplied in an array. By means of some optional input arguments, you can control the creation process of the histogram. The subroutine also contains a couple of optional plot formatting inputs.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: xvalues(:)</span></code><br />
This is a one-dimensional array of arbitrary length that contains the data for creating the histogram.</li>
<li><code><span class="inp">rinteger :: nbins</span></code><br />
This integer variable governs how many (equally spaced) bins should be used for creating the histogram plot.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: left</span></code><br />
By default, the subroutine uses all data supplied in <code>xvalues</code> for the creation of the histogram. If this data, however, contains some extreme observations, then the lower or upper bound of the histogram may become quite large. In this case, you can supply a value for <code>left</code> that defines a lower bound for the creation of the histogram. If a value is supplied, then all observations below the lower bound are ignored in the histogram creation process.</li>
<li><code><span class="opt">real*8 :: right</span></code><br />
By default, the subroutine uses all data supplied in <code>xvalues</code> for the creation of the histogram. If this data, however, contains some extreme observations, then the lower or upper bound of the histogram may become quite large. In this case, you can supply a value for <code>right</code> that defines an upper bound for the creation of the histogram. If a value is supplied, then all observations above the upper bound are ignored in the histogram creation process.</li>
<li><code><span class="opt">logical :: incl_outside</span></code><br />
If a lower or an upper bound are set through the variables <code>left</code> or <code>right</code>, then the subroutine by default just ignores all data points in <code>xvalues</code> that lie outside of these bounds. If you however supply a value of <code>.true.</code> for the variable <code>incl_outside</code>, then the outliers will be added to the lowest or highest bin, respectively.</li>
<li><code><span class="opt">logical :: absolute</span></code><br />
By default the subroutine <code>plot_hist</code> plots relative frequencies of the data. If you, however, want it to display absolute frequencies instead, you can supply a value of <code>.true.</code> through this optional input variable.</li>
<li><code><span class="opt">character(LEN=*) :: color</span></code><br />
This <code>character</code> argument allows to specify the color of the line that should be drawn. You can use both literal color names like <code>'blue'</code> or <code>'red'</code> or hexadecimal color codes like <code>'#0000FF'</code> for blue or <code>'#FF0000'</code> for red. The internet offers multiple sources that allow you to determine the hexadecimal codes of colors. For further information about colors in GNUplot, you can look at its <a href="http://www.gnuplot.info/documentation.html" target=_blank>documentation</a>. If no color value is specified, then the plotting routine will give each line a different color according to a predetermined color scheme.</li>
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
<li><code>prog02_16.f90</code></li>
<li><code>prog04_08.f90</code></li>
</ul>
</li>
</ul>
