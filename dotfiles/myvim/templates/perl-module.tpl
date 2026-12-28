# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : PERL MODULE Template
# ---------------------------------------------------------

use strict;
use warnings;

my %user = ( id => 1, name => 'user' );

package {{*class_name*}};
sub new { my ($class) = @_; return bless {}, $class; }

// {{*cursor*}}
{{*end*}}