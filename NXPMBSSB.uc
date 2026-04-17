/***************************************************************************************************
 *
 *  Nexgen Multikill brodcast for smart scort board 121e by Letylove49. based on Defrost plugin.
 *
 *  $CLASS        NXPMBSSB
 *  $VERSION      1.00 (06-04-2023 20:44)
 *  $AUTHOR       Letylove49 initial version
 *  $CONTACT      shado49@hotmail.fr
 *  $DESCRIPTION  Brodcast the multikill message in colors like in the center.
 *
 **************************************************************************************************/
class NXPMBSSB extends NexgenPlugin;

var Color mcolors[20];                   // List of colors for multikill messages.


// Misc settings.
const maxMultiScoreInterval = 3.0;

// Multikills Colors.










/***************************************************************************************************
 *
 *  $DESCRIPTION  Called when a new client has been created. Use this function to setup the new
 *                client with your own extensions (in order to support the plugin).
 *  $PARAM        client  The client that was just created.
 *  $REQUIRE      client != none
 *  $OVERRIDE
 *
 **************************************************************************************************/
function clientCreated(NexgenClient client) {



    if (Level.Game.IsA('DeathMatchPlus'))
	client.addController(class'NXPMBClient', self);
}



/***************************************************************************************************
 *
 *  $DESCRIPTION  Called when a player was killed by another player.
 *  $PARAM        killer  The pawn that killed the other pawn. Might be none.
 *  $PARAM        victim  Pawn that was the victim.
 *
 **************************************************************************************************/
function scoreKill(Pawn killer, Pawn victim) {
	local NexgenClient client;
	local NXPMBClient xClient;
	//local bool bIsABot;

	if (killer != none && victim != none && killer != victim) {
		// Get extended client controller.
		client = control.getClient(killer);
		if (client != none) {
			xClient = NXPMBClient(client.getController(class'NXPMBClient'.default.ctrlID));
		}
		

			
                		if (xClient != none) {
			// Check for double, multi, mega, ultra, monster, Ludicrous kills, Holyshit, Is still going.....
			if (level.timeSeconds - xClient.lastKillTime < maxMultiScoreInterval) {
				xClient.multiLevel++;
				level.game.broadcastLocalizedMessage(class'NXPMultiKillMessage', xClient.multiLevel, killer.playerReplicationInfo);
			} else {
				xClient.multiLevel = 0;
			}

			
			// Update last kill time.
			xClient.lastKillTime = level.timeSeconds;
		}

		
	}
}

/***************************************************************************************************
 *
 *  $DESCRIPTION  Default properties block.
 *
 **************************************************************************************************/
defaultproperties
{
MColors(0)=(R=250,G=90,B=90,A=0),
MColors(1)=(R=90,G=90,B=255,A=0),
MColors(2)=(R=90,G=250,B=90,A=0),
MColors(3)=(R=250,G=250,B=90,A=0),
MColors(4)=(R=255,G=255,B=255,A=0),
MColors(6)=(R=255,G=96,B=159,A=0),
MColors(7)=(R=50,G=250,B=250,A=0),
MColors(8)=(R=150,G=150,B=250,A=0),
MColors(9)=(R=250,G=150,B=50,A=0),
MColors(10)=(R=150,G=10,B=0,A=0),
MColors(11)=(R=255,G=144,B=111,A=0),
MColors(12)=(R=255,G=140,A=0),
MColors(13)=(R=255,G=105,B=180,A=0),
MColors(14)=(R=128,B=128,A=0),
MColors(16)=(R=255,G=192,B=63,A=0),
MColors(17)=(R=255,G=48,B=48,A=0),
MColors(18)=(R=255,G=0,B=96,A=0),
MColors(19)=(R=255,G=132,B=144,A=0),
     pluginName="Nexgen Multikills Brodcast for Smartscorboard "
     pluginAuthor="Alicia"
     pluginVersion="112R build 7"
}