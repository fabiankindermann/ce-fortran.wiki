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
<li><code> sol_prog01_08.f90</code></li>
</ul>
</li>
</ul>
<p><a href="https://www.ce-fortran.com/toolbox-documentation/">← back</a></p>
</div><!-- .entry-content -->
<footer class="entry-meta" style="clear:both;">
</footer><!-- .entry-meta -->
</article><!-- #post-1630 -->

</div><!-- #content -->
</div><!-- #primary -->



<div style="padding-top: 5pt; padding-bottom: 8pt; border-top:2px solid #888888; text-align: center; font-size:10pt">
<a href="https://www.ce-fortran.com/impressum/">IMPRESSUM</a> &nbsp; <span style="color:#5ACF3F; font-size:11pt">|</span> &nbsp; <a href="https://www.ce-fortran.com/dataprivacy/">DATA PRIVACY POLICY / DATENSCHUTZERKLÄRUNG</a> &nbsp; <span style="color:#5ACF3F; font-size:11pt">|</span> &nbsp; <a href="https://www.ce-fortran.com/contact/">CONTACT</a>
</div>

</div><!-- #main -->

</div><!-- #page -->

<script type='text/javascript' src='https://www.ce-fortran.com/wp-content/plugins/bbpress/templates/default/js/editor.js?ver=2.5.14-6684'></script>
<script type='text/javascript'>
/* <![CDATA[ */
var wpcf7 = {"apiSettings":{"root":"https:\/\/www.ce-fortran.com\/wp-json\/contact-form-7\/v1","namespace":"contact-form-7\/v1"}};
/* ]]> */
</script>
<script type='text/javascript' src='https://www.ce-fortran.com/wp-content/plugins/contact-form-7/includes/js/scripts.js?ver=5.1.7'></script>
<script type='text/javascript' src='https://www.google.com/recaptcha/api.js?render=6LfbDJkUAAAAANpIILVKBGn3uematTH5RKwcF4cc&#038;ver=3.0'></script>
<script type='text/javascript' src='https://www.ce-fortran.com/wp-includes/js/wp-embed.min.js?ver=5.4.4'></script>
<script type="text/javascript">
( function( grecaptcha, sitekey, actions ) {

var wpcf7recaptcha = {

execute: function( action ) {
grecaptcha.execute(
sitekey,
{ action: action }
).then( function( token ) {
var forms = document.getElementsByTagName( 'form' );

for ( var i = 0; i < forms.length; i++ ) {
var fields = forms[ i ].getElementsByTagName( 'input' );

for ( var j = 0; j < fields.length; j++ ) {
var field = fields[ j ];

if ( 'g-recaptcha-response' === field.getAttribute( 'name' ) ) {
field.setAttribute( 'value', token );
break;
}
}
}
} );
},

executeOnHomepage: function() {
wpcf7recaptcha.execute( actions[ 'homepage' ] );
},

executeOnContactform: function() {
wpcf7recaptcha.execute( actions[ 'contactform' ] );
},

};

grecaptcha.ready(
wpcf7recaptcha.executeOnHomepage
);

document.addEventListener( 'change',
wpcf7recaptcha.executeOnContactform, false
);

document.addEventListener( 'wpcf7submit',
wpcf7recaptcha.executeOnHomepage, false
);

} )(
grecaptcha,
'6LfbDJkUAAAAANpIILVKBGn3uematTH5RKwcF4cc',
{"homepage":"homepage","contactform":"contactform"}
);
</script>

</body>
