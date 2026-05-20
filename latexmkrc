$pdf_mode = 5;           # 5 = xelatex
$xelatex = 'xelatex -shell-escape -interaction=nonstopmode -synctex=1 %O %S';
$bibtex_use = 2;          # always run biber when .bcf is present
$out_dir = 'build';
@default_files = ('main.tex');

# biblatex's run.xml is not byte-stable; don't trigger reruns on it
$hash_calc_ignore_pattern{'run.xml'} = '.*';

# Tell latexmk about extra files minted/glossaries leave around so cleanup works
$clean_ext = 'synctex.gz acn acr alg glo gls ist tdo run.xml bbl';

# Run makeglossaries automatically when the .glo file changes
add_cus_dep('acn', 'acr', 0, 'makeglossaries');
add_cus_dep('glo', 'gls', 0, 'makeglossaries');
sub makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    pushd($path);
    my $return = system "makeglossaries '$base_name'";
    popd();
    return $return;
}
