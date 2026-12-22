# ABOUTME: IRC bot that sits in #mojo on irc.perl.org and tells each person
# ABOUTME: who joins that the channel now lives on Libera.Chat.
package Cluebot;
use Moses;
our $VERSION = '0.0.1';

server 'irc.perl.org';
nickname 'cluebot';
channels '#mojo';

# you can set message via the command line with --message [msg]
has message => (
    isa     => 'Str',
    is      => 'rw',
    default => q[The main #mojo channel is now on irc.libera.chat]
);

# Whether this nick!user@host may change the greeting with "say".
sub may_instruct {
    my ( $self, $nickstr ) = @_;
    return $nickstr =~ /^perigrin!/;
}

event irc_join => sub {
    my ( $self, $nickstr, $channel ) = @_[ OBJECT, ARG0, ARG1 ];
    my ($nick) = split /!/, $nickstr;
    $self->privmsg( $channel => "$nick: ${ \$self->message }" );
};

event irc_bot_addressed => sub {
    my ( $self, $nickstr, $channel, $msg ) = @_[ OBJECT, ARG0, ARG1, ARG2 ];
    return unless $self->may_instruct($nickstr);
    return unless $msg     =~ /^say\s+(.*)$/;
    $self->message($1);
};

__PACKAGE__->run unless caller;

no Moses;
1;
__END__
