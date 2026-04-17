/***************************************************************************************************
 *
 *  Nexgen Multikill brodcast for MH2 by Letylove49.
 *
 *  $CLASS        NXPMBClient
 *  $VERSION      1.00 (06-04-2023 20:44)
 *  $AUTHOR       Letylove49 initial version
 *  $CONTACT      shado49@hotmail.fr
 *  $DESCRIPTION  Brodcast the multikill message in colors like in the center.
 *
 **************************************************************************************************/
class NXPMBClient extends NexgenClientController;

var float lastKillTime;       // Last time this player killed another player.
var int multiLevel;           // Number of kills on a short time.




	

/***************************************************************************************************
 *
 *  $DESCRIPTION  Default properties block.
 *
 **************************************************************************************************/
defaultproperties {
	
}