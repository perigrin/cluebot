# ABOUTME: Tests what cluebot tells people joining #mojo, and who may change it.
# ABOUTME: Builds the bot object without connecting to IRC.
use strict;
use warnings;
use Test::More;
use Cluebot;
use POE;

# Run the empty kernel once so POE does not warn that it never ran;
# the bot must not start, or it would connect to IRC.
POE::Kernel->run;

my $bot = Cluebot->new;

like $bot->message, qr/\#mojo .* irc\.libera\.chat/x,
  'the greeting sends people to #mojo on Libera.Chat';

ok $bot->may_instruct('perigrin!~perigrin@example.org'),
  'perigrin may change the greeting';
ok !$bot->may_instruct('perigrinator!~x@example.org'),
  'a nick that merely starts with perigrin may not';
ok !$bot->may_instruct('mst!~mst@example.org'), 'nobody else may';

done_testing;
