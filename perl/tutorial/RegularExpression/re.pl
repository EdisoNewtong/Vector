#!/usr/bin/perl 

# use strict;
# use strict;
# use warning;

=pod

  use re 'strict';
  use re '/msxx';
  use re '/u';
  use re '/d';
  use re '/xx';
  use re '/x';

=cut

=pod
$num11  = 123;
$str11  = "123";
$str12  = "";
print "type(num11) = ", ref(\$num11), "\n";   # output : SCALAR 
print "type(str11) = ", ref(\$str11), "\n";   # output : SCALAR 
print "type(str12) = ", ref(\$str12), "\n";   # output : SCALAR 
=cut

##################################################
# 
# Try the find string "World"  inside  "Hello World"
#   if found : return true
#       else : return false
#
##################################################
#   | subject   |         | pattern |
##################################################
#   "Hello World"        =~  /World/
#
#
##################################################
my $found_flag     = "Hello World"   =~   /World/;
my $not_found_flag = "Hello World"   !~   /World/;


if ( $found_flag ) {
    print("Found 'World' inside string 'Hello World' :) \n");
} else {
    print("[NOT] Found 'World' inside string 'Hello World' :( \n");
}

my $found_flag_with_m_prefix_1     = "Hello World"     =~   m!World!;
my $found_flag_with_m_prefix_2     = "Hello World"     =~   m{World};

# it match the string "/perl" after   /usr/bin
my $found_flag_with_m_prefix_3     = "/usr/bin/perl"   =~   m"/perl";
#                                             ^   ^
#                                             /perl


# doesn't match become  regular expression is case sensitive  w != W
my $found_flag_1     = "Hello World"   =~   /world/;

###############################################################################################
# Perl will always match at the earliest ( very beginning ) possible point in the string:
###############################################################################################
my $found_flag_2     = "Hello World"   =~   /o/;
#                           ^      ( It matchs the Hello's last ch 'o',  Not the 'o' after World's  'W' )

my $found_flag_3     = "That hat is red"   =~   /hat/;
#                        ^ ^     ( It matches T'hat'   rather then the   'hat' itself )

# / ... /    if '/' exists inside the surrounding / ... / , 
#   The inside '/' will be represented as \/  
#   Otherwise it will be treated as the end delimiter character ( because it is the closest character after the beginning '/' )
#
my $found_flag_4     = "/usr/bin/perl" =~ /\/usr\/bin\/perl/;  # matches

# case-insensitive   by  /i
print "1 -> true\n" if      "yes" =~ /yes/i;         
print "2 -> true\n" if      "Yes" =~ /yes/i;         
print "3 -> true\n" if      "yEs" =~ /yes/i;         
print "4 -> true\n" if      "YEs" =~ /yes/i;         
print "5 -> true\n" if      "yeS" =~ /yes/i;         
print "6 -> true\n" if      "YeS" =~ /yes/i;         
print "7 -> true\n" if      "yES" =~ /yes/i;         
print "8 -> true\n" if      "YES" =~ /yes/i;         

# If '-' is the first or last character in a character class, it is treated as an ordinary character.
my $range_1 = "-a" =~ /[-?]a/; # true
my $range_2 = "?a" =~ /[-?]a/; # true
my $range_3 = "-a" =~ /[?-]a/; # true
my $range_4 = "?a" =~ /[?-]a/; # true
my $range_5 = "-a" =~ /[\?-]a/; # true
my $range_6 = "?a" =~ /[\?-]a/; # true


if ( $range_1 ) { print("r1 = true\n"); } else { print("r1 = false\n"); }
if ( $range_2 ) { print("r2 = true\n"); } else { print("r2 = false\n"); }
if ( $range_3 ) { print("r3 = true\n"); } else { print("r3 = false\n"); }
if ( $range_4 ) { print("r4 = true\n"); } else { print("r4 = false\n"); }
if ( $range_5 ) { print("r5 = true\n"); } else { print("r5 = false\n"); }
if ( $range_6 ) { print("r6 = true\n"); } else { print("r6 = false\n"); }

my $b_at = "at" =~ /[^a]at/;  # => false ( NOT match )
if ( $b_at ) { print("b_at = true\n"); } else { print("b_at = false\n"); }

# Perl has several abbreviations for common character classes.
my $example_1 = "hello world" =~ /\w\W\w/;
my $example_2 = "2026/11" =~ /\w\W\w/;
my $example_3 = "2026" =~ /\w/;
if ( $example_3 ) { print("example_3 = true\n"); } else { print("example_3 = false\n"); }

################################################################################################################################
# The word anchor \b matches a **[Boundary]** between a word character and a non-word character \w\W or \W\w      : 
$x = "Housecat catenates house and cat";
my $ret123 = $x =~ /\bcat/;  # matches cat in 'catenates'
print("[NOW] ret123 = $ret123\n");
$x =~ /cat\b/;  # matches cat in 'housecat'

# In the last example, the end of the string is considered a word boundary.  
$x =~ /\bcat\b/;  # matches 'cat' at end of string 

# ??????????????????????????????????????????????????????????????????????????????????????????????????????????
#
# For natural language processing (so that, for example, apostrophes (don't : the character between 'don' and 't' ) are included in words), use instead  "\b{wb}"
# 
#   A single /x tells the regular expression parser to ignore most whitespace that is neither backslashed nor within a bracketed character class, nor within the characters of a multi-character metapattern like (?i: ... ). 
#
# ??????????????????????????????????????????????????????????????????????????????????????????????????????????
#    I don't know
$yy =  "don't" =~ / .+? \b{wb} /x;  # matches the whole string   
print "[NOW]  x'value = $yy  => ", 

####################################################################################################
# Matching this or that
####################################################################################################
"cats and dogs" =~ /cat|dog|bird/;  # matches "cat"
"cats and dogs" =~ /dog|cat|bird/;  # matches "cat"

"cats"          =~ /c|ca|cat|cats/; # matches "c"
"cats"          =~ /cats|cat|ca|c/; # matches "cats"

"cab" =~ /a|b|c/; # matches "c"
                 # /a|b|c/ == /[abc]/


####################################################################################################
#
# Grouping things and hierarchical matching
#
####################################################################################################
$x =~ /(a|b)b/;    # matches 'ab' or 'bb'
$x =~ /(^a|b)c/;   # matches 'ac' at start of string or 'bc' anywhere

$x =~ /house(cat|)/;  # matches either 'housecat' or 'house'
$x =~ /house(cat(s|)|)/;  # matches either 'housecats' or 'housecat' or
                    # 'house'.  Note groups can be nested.

"20" =~ /(19|20|)\d\d/;  # matches the null alternative '()\d\d',
#               ^       ) after the 2nd | is <Empty>   =>  # because '20\d\d' can't match
#               ^

####################################################################################################
#
# Extracting matches
#
####################################################################################################
#    The grouping metacharacters () also allow the extraction of the parts of a string that matched. 
#      For each grouping, the part that matched inside goes into the special variables $1, $2, etc. ( Start from $1 )
#      They can be used just as ordinary variables:
#
# extract hours, minutes, seconds
# e.g.    
=pod
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
$time = "15:35:57";
$time =~ /(\d\d):(\d\d):(\d\d)/;
$hours   = $1;    # $hours   = 15
$minutes = $2;    # $minutes = 35
$seconds = $3;    # $seconds = 57

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

$time =~ /(\d\d):(\d\d):(\d\d)/;  # match hh:mm:ss format
$hours   = $1;    # $hours   = 15
$minutes = $2;    # $minutes = 35
$seconds = $3;    # $seconds = 57


# In list context, a match /regex/ with groupings will return the list of matched values ($1,$2,...). So we could rewrite it as
($hours, $minutes, $second) = ($time =~ /(\d\d):(\d\d):(\d\d)/);

=cut


# If the groupings in a regex are nested, $1 gets the group with the leftmost opening parenthesis, $2 the next opening parenthesis, etc. For example, here is a complex regex and the matching variables indicated below it:

/(ab(cd|ef)((gi)|j))/;
#^  ^      ^^
#1  2      34

# Associated with the matching variables $1, $2, ... are the backreferences \g1, \g2, ... Backreferences are matching variables that can be used inside a regex:

# 'g' stands for *g*roup ,  the following example , it refers to the "a b " ( before 'c' )   inside the string "a b c d"  
/(\w\w\w)\s\g1/; # find sequences like 'the the' in string
# $1, $2, ... should only be used outside of a regex, and \g1, \g2, ... only inside a regex.

my $year4 = "2026";
my $year3 = "026";     # 3 digits doesn't matchs
my $year2 = "26";

my   $b_4 = $year4 =~ /^\d{4}$|^\d{2}$/; # true
my   $b_3 = $year3 =~ /^\d{4}$|^\d{2}$/; # false
my   $b_2 = $year2 =~ /^\d{4}$|^\d{2}$/; # true
if ( $b_4 ) { print("b_4 = true\n"); } else { print("b_4 = false\n"); }
if ( $b_3 ) { print("b_3 = true\n"); } else { print("b_3 = false\n"); }
if ( $b_2 ) { print("b_2 = true\n"); } else { print("b_2 = false\n"); }

# These quantifiers will try to match as **[MUCH]** of the string as possible, while still allowing the regex to match. So we have

$x = 'the cat in the hat';
$x =~ /^(.*)(at)(.*)$/; # matches,
                        # $1 = 'the cat in the h'
                        # $2 = 'at'
                        # $3 = ''   (0 matches)

# The first quantifier .* grabs as **[MUCH]** of the string as possible while still having the regex match. The second quantifier .* has no string left to it, so it matches 0 times. 


my $tmpBool_1 = "x}" =~ /x}/;
my $tmpBool_2 = "x}" =~ /x\}/;
if ( $tmpBool_1 ) { print("tmpBool_1 = true\n"); } else { print("tmpBool_1 = false\n"); }
if ( $tmpBool_2 ) { print("tmpBool_2 = true\n"); } else { print("tmpBool_2 = false\n"); }
print("\n");

=pod
my $sss1 = "kkk 
abc";

my $sss2 = "kkk \nabc";


if ( $sss1 =~  /kkk abc/  ) { print("tmpBool_3 = true\n"); } else { print("tmpBool_3 = false\n"); } 
if ( $sss1 =~ m/kkk abc/  ) { print("tmpBool_4 = true\n"); } else { print("tmpBool_4 = false\n"); } 

if ( $sss2 =~  /kkk abc/ ) { print("tmpBool_5 = true\n");  } else { print("tmpBool_5 = false\n"); } 
if ( $sss2 =~ m/kkk abc/  ) { print("tmpBool_6 = true\n"); } else { print("tmpBool_6 = false\n"); } 
=cut


=pod 
my $aaa = 3;
my $bbb = 4;
my $ssss1 = "abc";
my $ssss2 = 'abc';

my $varInfo1 = ref($aaa);    
print "|", ref(\$aaa), "|\n"; print "\n";    print "ref(varInfo1) = ", ref($varInfo1) , "\n";
my $varInfo2 = ref($ssss1);  print $varInfo2; print "\n";    print "ref(varInfo2) = ", ref($varInfo2) , "\n";
=cut

print "\n";
########################################################################################################################################################################################################
# Because \b is a boundary flag for a single words rather than more than 2 words with a certain delimiter separating character 
########################################################################################################################################################################################################
if ( "aa cc" =~ /aa\bcc/ ) {
    print "1. Match back-slash B \n";
} else {
    print "1. [NOT] match back-slash B \n";  # execute else part 
}


if ( "aa cc" =~ /aa\\bcc/ ) {
    print "2. Match back-slash B \n";
} else {
    print "2. [NOT] match back-slash B \n"; # execute else part
}


if ( "aa-cc" =~ /aa\\bcc/ ) {
    print "3. Match back-slash B \n";
} else {
    print "3. [NOT] match back-slash B  \n";  # execute else part
}

print "\n";

######################################################################
#
# Backreferences
#
######################################################################
my   $wd_ABBA   = "the       cd       cd   the";
# Core Core Core 
# Notes :    The regular expression must be wrapped inside the single quotes
#          Otherwise : it got the wrong result  for  $re
my   $reg1g2_1  = '(\w\w\w)\s+(\w\w)\s+\g2\s+\g1';
my   $reg1g2_2  = '(\w\w\w)\s+(\w\w)\s+\g-1\s+\g-2';
my   $reg1g2_3  = '(\w\w\w)\s+(\w\w)\s+\g{-1}\s+\g{-2}';

if ( $wd_ABBA =~ /$reg1g2_1/ ) {
    print "in if    : A B B A\n";
} else {
    print "in else  : [NOT] Match\n";
}

if ( $wd_ABBA =~ /$reg1g2_2/ ) {
    print "in if    : A B B A\n";
} else {
    print "in else  : [NOT] Match\n";
}

if ( $wd_ABBA =~ /$reg1g2_3/ ) {
    print "in if    : A B B A\n";
} else {
    print "in else  : [NOT] Match\n";
}

######################################################################
#
# Relative backreferences    \g-1 or \g{-1}       \g-2 or \g{-2}
#
######################################################################
my $a99a     = '([a-z])(\d)\g2\g1'; 
my $a99a_gn1 = '([a-z])(\d)\g-1\g-2'; 
my $line1 = "code=e99e";
my $line2 = "code=e9ecode";

#              /^(\w+)=([a-z])(\d)\g2\g1$/
if ( $line1 =~ /^(\w+)=$a99a$/ ){   # unexpected behavior!
    print "$1 is valid\n";
} else {
    print "bad line #1: '$line1'\n"; # <==  execute !HERE! 
}

if ( $line2 =~ /^(\w+)=$a99a$/ ){   
    print "$1 is valid\n";           # <==  execute !HERE!  
} else {
    print "bad line #2: '$line2'\n"; 
}

if ( $line1 =~ /^(\w+)=$a99a_gn1$/ ){   
    print "$1 is valid\n";           # <==  execute !HERE!  
} else {
    print "bad line #1: '$line1'\n"; 
}



##################################################
# Named backreferences
##################################################
print("==================================================\n");
$fmt1 = '(?<y>\d\d\d\d)-(?<m>\d\d)-(?<d>\d\d)';
$fmt2 = '(?<m>\d\d)/(?<d>\d\d)/(?<y>\d\d\d\d)';
$fmt3 = '(?<d>\d\d)\.(?<m>\d\d)\.(?<y>\d\d\d\d)';
for my $d (qw(2006-10-21 15.01.2007 10/31/2005)) {
    if ( $d =~ m{$fmt1|$fmt2|$fmt3} ){
        print "day=$+{d} month=$+{m} year=$+{y}\n";
    }
}
print("==================================================\n");


print("==================================================\n");
$fmt4 = '(?<y>\d\d\d\d)-(?<m>\d\d)-(?<d>\d\d)';
#     YYYY-MM-DD
if ( '2026-10-21' =~ /$fmt4/ ) {
    print "  2026-10-21 : day=$+{d} month=$+{m} year=$+{y}\n";
} else {
    print "  2026-10-21 ===> NOT Matched.\n";
}

my $fmt5 = '(?\'dy\'\d\d)\.(?\'mn\'\d\d)\.(?\'yr\'\d\d\d\d)';
#     MM.DD.YYYY
if ( '15.01.2007' =~ /$fmt5/ ) {
    print "  15.01.2007 : day=$+{dy} month=$+{mn} year=$+{yr}\n";
} else {
    print "  15.01.2007 ===> NOT Matched.\n";
}

$fmt6 = '(?<mon>\d\d)/(?<day>\d\d)/(?<year>\d\d\d\d) is \g{year}-\g{mon}-\g{day}';
#     MM/DD/YYYY
if ( '10/31/2005 is 2005-10-31' =~ /$fmt6/ ) {
    print "  10/31/2005 : day=$+{day} month=$+{mon} year=$+{year}\n";
    # print ":)   Matched 66 \n";
} else {
    print "  10/31/2005 ===> NOT Matched.\n";
}
print("==================================================\n");

##################################################
# Alternative capture group numbering
##################################################
# no need to write directive :    "use time;" 
my ($sec, $min, $hour, $mday, $mon, $year, $wday, $yday, $isdst) = localtime(time);
my $time_hm = "$hour:$min";
# print "time = $time\n";
if ( $time_hm =~ /(\d\d|\d):(\d\d)|(\d\d)(\d\d)/ ){
    # process hour and minute
    $h24 = $1;
    $m60 = $2;
    print "time_hm      : hour = $h24 , minute = $m60\n";
} else {
    print "time_hm     <Doesn't> match reg / ... /\n";
}

# my $time_zone = "$hour:$min CST";
my $time_zone = "$hour:$min CST";
my $time_zone = "1234 CST";
#                      (  g#1  ):(g#2 )|(g#1 )( g#2)    (        g#3    )
if ( $time_zone =~ /(?|(\d\d|\d):(\d\d)|(\d\d)(\d\d))\s+([A-Z][A-Z][A-Z])/ ) {
    print "time_zone1   : hour = $1 , minute = $2 , zone = $3\n"
} else {
    print "time_zone1   <Doesn't> match reg / ... /\n";
}
#                   (               g#1           )  
#                    (   g#2 ) ( g#3)or(g#4)( g#5)    (      g#6      )
if ( $time_zone =~ /((\d\d|\d):(\d\d)|(\d\d)(\d\d))\s+([A-Z][A-Z][A-Z])/ ) {
    # print "time_zone2   : grp1 = $1 , grp2 = $2 , grp3 = $3, grp6 = $6\n"
    print "time_zone2   : grp1 = $1 , grp2 = $2 , grp3 = $3,  grp4 = $4, grp4 = $5, grp6 = $6\n"
} else {
    print "time_zone2   <Doesn't> match reg / ... /\n";
}

######################################################################
#
# Position information
#
######################################################################
print("==================================================\n");
#     012345678901
#     [  )  [    )
$x = "Mmm...donut, thought Homer";
$x =~ /^(Mmm|Yech)\.\.\.(donut|peas)/; # matches
#                $#- : returns the number of capture groups in the last successful regular expression match
#           [1 , $#-]
foreach $exp (1..$#-) {
    no strict 'refs';
    ######################################################################
    #
    # Match 1: 'Mmm' at position (0,3)
    # Match 2: 'donut' at position (6,11)
    #
    ######################################################################
    #                                     [startIdx ,endIdx )
    #                   $$exp => matched contents
    #                                       $-[n]    $+[n]
    print "Match $exp: '$$exp' at position ($-[$exp],$+[$exp])\n";
}
print("==================================================\n");

$x = "the cat caught the mouse";
#     the char  '`' is grave accent rather than  a single quote
#                ^
$x =~ /cat/;  # $` = 'the ', $& = 'cat', $' = ' caught the mouse'
$x =~ /the/;  # $` = '', $& = 'the', $' = ' cat caught the mouse'

=pod
   So if raw performance is a goal of your application, 
they should be avoided. If you need to extract the corresponding substrings, 
use @- and @+ instead:

$` is the same as substr( $x, 0, $-[0] )               # ${^PREMATCH}
$& is the same as substr( $x, $-[0], $+[0]-$-[0] )     # ${^MATCH}
$' is the same as substr( $x, $+[0] )                  # ${^POSTMATCH}   

As of Perl 5.10, the 
    ${^PREMATCH}, 
    ${^MATCH} and 
    ${^POSTMATCH} variables may be used. 


In Perl 5.20,  ( /p )
${^PREMATCH}, ${^MATCH} and ${^POSTMATCH} are available whether the /p has been used or not (the modifier is ignored), 
and $`, $' and $& do not cause any speed difference.

=cut

######################################################################
#
# Non-capturing groupings
#
######################################################################
=pod
  Non-capturing groupings, denoted by (?:regexp), 
still allow the regexp to be treated as a single unit, 
but don't establish a capturing group at the same time. 
=cut

print("==================================================\n");
my $testnum = "+12.34e-5";
# match a number, $1-$4 are set, but we only want $1
if ( $testnum =~ /([+-]?\ *(\d+(\.\d*)?|\.\d+)([eE][+-]?\d+)?)/ ) {
    # Matched ncg#1 , g1 = +12.34e-5 , g2 = 12.34, g3 = .34, g4 = e-5
    print "Matched ncg#1 , g1 = $1 , g2 = $2, g3 = $3, g4 = $4\n";
} else {
    print "[NOT] Matched ncg#1\n";
}

# match a number faster , only $1 is set
if ( $testnum =~ /([+-]?\ *(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?)/  ) {
    # Matched ncg#2 , g1 = +12.34e-5 , g2 = , g3 = , g4 =
    print "Matched ncg#2 , g1 = $1 , g2 = $2, g3 = $3, g4 = $4\n";
} else {
    print "[NOT] Matched ncg#2\n";
}

# match a number, get $1 = whole number, $2 = exponent
if ( $testnum =~ /([+-]?\ *(?:\d+(?:\.\d*)?|\.\d+)(?:[eE]([+-]?\d+))?)/ ) {
    # Matched ncg#3 , g1 = +12.34e-5 , g2 = -5, g3 = , g4 =
    print "Matched ncg#3 , g1 = $1 , g2 = $2, g3 = $3, g4 = $4\n";
} else {
    print "[NOT] Matched ncg#3\n";
}
print("==================================================\n");



####################################################################################################
#
# Matching repetitions 
#
####################################################################################################
=pod
- a?      = match 'a' 1 or 0 times    [0]
- a*      = match 'a' 0 or more times, i.e., any number of times
- a+      = match 'a' 1 or more times, i.e., at least once
- a{n,m}  = match at least n times, but not more than m times.
- a{n,}   = match at least n or more times
- a{,n}   = match n times or fewer (Added in v5.34)
- a{n}    = match exactly n times
=cut


#*********************************************************************
# How to store an regular-expression into a varible ?   qr/.../
#*********************************************************************
my $reg_2words = qr/[a-z]+\s+\d*/;  # match a lowercase word, at least one space, and
#                                   # any number of digits
# e.g
#     - "cat cat"  
#     - "dog dog" 
#     - "animal animal"
my $reg_2words = qr/(\w+)\s+\g1/;   # match doubled words of arbitrary length
my $reg_yes    = qr/y(es)?/i;       # matches 'y', 'Y', or a case-insensitive 'yes'

$year =~ /^\d{2,4}$/;  # make sure year is at least 2 but not more
                       # than 4 digits
$year =~ /^\d{ 2, 4 }$/;    # Same; for those who like wide open
                            # spaces.
$year =~ /^\d{2, 4}$/;      # Same.

$year =~ /^\d{4}$|^\d{2}$/; # better match; throw out 3-digit dates

$year =~ /^\d{2}(\d{2})?$/; # same thing written differently.
                            # However, this captures the last two
                            # digits in $1 and the other does not.

print("==================================================\n");
my $iiddxx = 1;
my @test_str_ary = ('beriberi', 'booboo', 'coco', 'mama', 'murmur', 'papa');
while ( my $ele = shift @test_str_ary ) {
    if ( $ele =~ /^(\w+)\g1$/ ) {
        print "$iiddxx. '$ele' Matched reg\n";
    } else {
        print "$iiddxx. '$ele' <NOT> Matched reg\n";
    }

    $iiddxx = $iiddxx + 1;
}
print("==================================================\n");

my @t_ary2 = ('w',         # 1 * w   <NOT> Matched
              'ww',        # 2 * w
              'www',       # 3 * w   <NOT> Matched
              'wwww',      # 4 * w
              'wwwww',     # 5 * w   <NOT> Matched
              'wwwwww',    # 6 * w
              'wwwwwww',   # 7 * w   <NOT> Matched 
              'wwwwwwww',  # 8 * w
              'wwwwwwwww'  # 9 * w   <NOT> Matched 
          );

=pod *****CORE CORE CORE*****
For all of these quantifiers, 
Perl will try to match <AS MUCH of the string AS possible> , 
while still allowing the regexp to succeed. 

Thus with /a?.../, 
Perl will first try to match the regexp with the 'a' present; ( 1 'a' )
if that fails, Perl will try to match the regexp <without> the 'a' present. ( 0 'a' )
=cut 


$iiddxx = 1;
while ( my $ele = shift @t_ary2 ) {
    if ( $ele =~ /^(\w+)\g1$/ ) {
        print "$iiddxx. '$ele' Matched reg\n";
    } else {
        print "$iiddxx. '$ele' <NOT> Matched reg\n";
    }

    $iiddxx = $iiddxx + 1;
}
print("==================================================\n");

=pod *****CORE CORE CORE*****
For all of these quantifiers, 
Perl will try to match <AS MUCH of the string AS possible> , 

Quantifiers that grab as much of the string as possible are called *****MAXIMAL***** match or *****GREEDY***** quantifiers.

  When a regexp can match a string in several different ways, 
we can use the principles above to predict which way the regexp will match:

- Principle 0: Taken as a whole, any regexp will be matched at the earliest possible position in the string.
- Principle 1: In an alternation a|b|c..., the leftmost alternative that allows a match for the whole regexp will be the one used.
- Principle 2: The maximal matching quantifiers '?', '*', '+' and {n,m} will in general match as much of the string as possible while still allowing the whole regexp to match.
- Principle 3: If there are two or more elements in a regexp, the leftmost greedy quantifier, if any, will match as much of the string as possible while still allowing the whole regexp to match. The next leftmost greedy quantifier, if any, will try to match as much of the string remaining available to it as possible, while still allowing the whole regexp to match. And so on, until all the regexp elements are satisfied.

As we have seen above, Principle 0 overrides the others. The regexp will be matched as early as possible, with the other principles 
determining how the regexp matches at that earliest character position.
=cut


$x = "the cat in the hat";


my $multi_1 = qr/^(.*)(cat)(.*)$/;

my $multi_2 = qr/^(.*)(at)(.*)$/;

$x =~ $multi_1; # matches,
                # $1 = 'the '
                # $2 = 'cat'
                # $3 = ' in the hat'

$x =~ $multi_2;  # matches,
                 # $1 = 'the cat in the h'
                 # $2 = 'at'
                 # $3 = ''   (0 characters match)

$x = "The programming republic of Perl";
#     The program                       ( prefix part )
#                m                      ( matched the 2nd 'm' rather than the 1st 'm' )
#                 ing republic of Perl  ( suffix part )
$x =~ /.*(m{1,2})(.*)$/;  # matches,
                          # $1 = 'm'
                          # $2 = 'ing republic of Perl'


# because it can match zero copies of 'X' at the beginning of the string. 
# If you definitely want to match at least one 'X', use X+, not X*.
"aXXXb" =~ /(X*)/; # matches with $1 = ''
print("==================================================\n");


=pod
Sometimes greed is not good. 
At times, we would like quantifiers to match a *****MINIMAL***** piece of string, 
rather than a maximal piece. 
For this purpose, Larry Wall created the minimal match or non-greedy quantifiers 
 - ??, 
 - *?, 
 - +?, 
 - and {}?. 

These are the usual quantifiers with a '?' appended to them. They have the following meanings:

- a?? means: match 'a' 0 or 1 times. Try 0 first, then 1.
- a*? means: match 'a' 0 or more times, i.e., any number of times, but as few times as possible
- a+? means: match 'a' 1 or more times, i.e., at least once, but as few times as possible
- a{n,m}? means: match at least n times, not more than m times, as few times as possible
- a{n,}? means: match at least n times, but as few times as possible
- a{,n}? means: match at most n times, but as few times as possible
- a{n}? means: match exactly n times. Because we match exactly n times, a{n}? is equivalent to a{n} and is just there for notational consistency.
=cut


print("==================================================\n");

$x = "The programming republic of Perl";

$mt_reg1 = qr/^(.+)(e|r)(.*)$/;

$mt_reg2 = qr/^(.+?)(e|r)(.*)$/;

if ( $x =~ $mt_reg1 ) {
    # matches,
    # $1 = 'The programming republic of Pe'
    # $2 = 'r'
    # $3 = 'l'
    print "Use mt_reg#1 : \n\tgrp1 = '$1'\n","\tgrp2 = '$2'\n","\tgrp3 = '$3'\n";
} 
print "\n";

if ( $x =~ $mt_reg2 ) {
    # matches,
    # $1 = 'Th'
    # $2 = 'e'
    # $3 = ' programming republic of Perl'
    print "Use mt_reg#2 : \n\tgrp1 = '$1'\n","\tgrp2 = '$2'\n","\tgrp3 = '$3'\n";
} 
print("==================================================\n");



=pod
    1. Start with the first letter in the string 't'.
    2. The first quantifier '.*' starts out by matching the whole string "the cat in the hat".
    3. 'a' in the regexp element 'at' doesn't match the end of the string. Backtrack one character.
    4. 'a' in the regexp element 'at' still doesn't match the last letter of the string 't', so backtrack one more character.
    5. Now we can match the 'a' and the 't'.
    6. Move on to the third element '.*'. Since we are at the end of the string and '.*' can match 0 times, assign it the empty string.
    7. We are done!
=cut

#                                                 "the cat in the hat"
# After step 2 : the whole string(end of string)                     ^
# After step 3 : index stop HERE(point to t)                        ^
# After step 4 : index stop HERE(point to a)                       ^
# After step 5 : partially matched
$x = "the cat in the hat";
$x =~ /^(.*)(at)(.*)$/; # matches,
                        # $1 = 'the cat in the h'
                        # $2 = 'at'
                        # $3 = ''   (0 matches)

######################################################################
#
# Possessive quantifiers
#
######################################################################
=pod
With the introduction of the possessive quantifiers in Perl 5.10, 
we have a way of instructing the regexp engine not to backtrack, with the usual quantifiers with a '+' appended to them. 
This makes them greedy as well as stingy; once they succeed they won't give anything back to permit another solution. 
They have the following meanings:

- a{n,m}+ means: match at least n times, not more than m times, as many times as possible, and don't give anything up. a?+ is short for a{0,1}+
- a{n,}+ means: match at least n times, but as many times as possible, and don't give anything up. a++ is short for a{1,}+.
- a{,n}+ means: match as many times as possible up to at most n times, and don't give anything up. a*+ is short for a{0,}+.
- a{n}+ means: match exactly n times. It is just there for notational consistency.

=cut

$reg_HAS_plus    = qr/(.*)(a{2,5}+a)/;
$reg_NO_plus     = qr/(.*)(a{2,5}a)/;

#         1234567   ( 7 * a )
$x = '0123aaaaaaa';     

#    '0123aaaaaaa' =~  qr/(.*)(a{2,5}+a)/;
       $x          =~ $reg_HAS_plus;
print("==================================================\n");
print("Match #: '$&'\n");
$iiddxx = 1;
foreach $exp (1..$#-) {
    no strict 'refs';
    print "Match $exp: '$$exp' at position ($-[$exp],$+[$exp])\n";
}
print("==================================================\n");


#         1234567   ( 7 * a )
$x = '0123aaaaaaa';     

#    '0123aaaaaaa' =~  qr/(.*)(a{2,5}a)/;
           $x      =~ $reg_NO_plus;
$iiddxx = 1;
print("Match #: '$&'\n");
foreach $exp (1..$#-) {
    no strict 'refs';
    print "Match $exp: '$$exp' at position ($-[$exp],$+[$exp])\n";
}
print("==================================================\n");







######################################################################
#
# Using regular expressions in Perl
#
######################################################################
# =~       is     Matched ?
# !~       is Mis-Matched ?
# /.../s   single line
# /.../m   single line
# /.../i   ignore case
# /.../x   Extend your pattern's legibility by permitting whitespace and comments. 
# /.../g   globally match the pattern repeatedly in the string
# /.../c   keep the current position during repeated matching
# /.../p   Preserve the string matched such that ${^PREMATCH}, ${^MATCH}, and ${^POSTMATCH} are available for use after matching.

=pod
#===================================================================================================

  Long regexps like this may impress your friends, but can be hard to decipher. ( decipher 破译 )
In complex situations like this, the /x modifier for a match is invaluable. 
It allows one to put nearly arbitrary *****WHITESPACE***** and *****COMMENTS***** into a regexp without affecting their meaning. 
Using it, we can rewrite our "extended" regexp in the more pleasing form

my $float_components_list     = qr/^(optional sign)(integer | f.p. mantissa)(optional exponent)$/; 
my $one_line_float_number_reg = qr/^[+-]?(\d+\.\d+|\d+\.|\.\d+|\d+)([eE][+-]?\d+)?$/;  # Ta da!
#===================================================================================================
my $multi_line_float_number_reg1 = 
/^
   [+-]?         # first, match an optional sign
   (             # then match integers or f.p. mantissas:
       \d+\.\d+  # mantissa of the form a.b
      |\d+\.     # mantissa of the form a.
      |\.\d+     # mantissa of the form .b
      |\d+       # integer of the form a
   )
   ( [eE] [+-]? \d+ )?  # finally, optionally match an exponent
$/x;
#===================================================================================================


Starting in Perl v5.26, specifying /xx changes the square-bracketed portions of a pattern to ignore tabs and space characters unless they are escaped by preceding them with a backslash. So, we could write

#===================================================================================================
my $multi_line_float_number_reg2 = 
/^
   [ + - ]?\ *   # first, match an optional sign
   (             # then match integers or f.p. mantissas:
       \d+       # start out with a ...
       (
           \.\d* # mantissa of the form a.b or a.
       )?        # ? takes care of integers of the form a
      |\.\d+     # mantissa of the form .b
   )
   ( [ e E ] [ + - ]? \d+ )?  # finally, optionally match an exponent
$/xx;
#===================================================================================================
=cut

=pod 
##################################################
#
# COMMENT    (?# match an interger : )
# Regular Expression                  [+-]?\d+
if ( "1" =~ /(?# match an interger : )[+-]?\d+/x ) {
    print "-12 Matched\n";
} else {
    print "-12 <NOT> Matched\n";
}
=cut




######################################################################
#
# Search and Replace
#
######################################################################
#                
# my $S_AND_R_FORM= s/regexp/replacement/modifiers
#
######################################################################






=pod

Perl Meta-Characters : { } [ ] ( ) ^ $ . | * + ? \  
####################################################################################################

           PURPOSE                                  WHERE
\   Escape the next character                    Always, except when
                                                 escaped by another \
^   Match the beginning of the string            Not in []
      (or line, if /m is used)
^   Complement the [] class                      At the beginning of []
.   Match any single character except newline    Not in []
      (under /s, includes newline)
$   Match the end of the string                  Not in [], but can
      (or before newline at the end of the       mean interpolate a
      string; or before any newline if /m is     scalar
      used)
|   Alternation                                  Not in []
()  Grouping                                     Not in []
[   Start Bracketed Character class              Not in []
]   End Bracketed Character class                Only in [], and
                                                   not first
*   Matches the preceding element 0 or more      Not in []
      times
+   Matches the preceding element 1 or more      Not in []
      times
?   Matches the preceding element 0 or 1         Not in []
      times
{   Starts a sequence that gives number(s)       Not in []
      of times the preceding element can be
      matched
{   when following certain escape sequences      \b{wb}  or  \g{-1}    or   \g{year}  \o{...} (Octal number)   \x{...} (Hex number) etc.
      starts a modifier to the meaning of the
      sequence
}   End sequence started by {
-   Indicates a range                            Only in [] interior
#   Beginning of comment, extends to line end    Only with /x modifier

####################################################################################################

- \d : matches 1 digit, not just [0-9] but also digits from non-roman scripts
- \s : matches 1 whitespace character, the set [\ \t\r\n\f] and others
- \w : matches 1 word character (alphanumeric or '_') ( not the whole word , only 1 letter ) , not just [0-9a-zA-Z_] but also digits and characters from non-roman scripts
- \D : is a negated \d; it represents any other character than a digit, or [^\d]
- \S : is a negated \s; it represents any non-whitespace character [^\s]
- \W : is a negated \w; it represents any non-word character [^\w]
- .  : The period '.' matches any character but "\n" (unless the modifier /s is in effect, as explained below).
- \N : like the period, matches any character but "\n", but it does so regardless of whether the modifier /s is in effect.

####################################################################################################

=cut



