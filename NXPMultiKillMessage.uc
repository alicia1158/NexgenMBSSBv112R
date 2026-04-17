/***************************************************************************************************
 *
 *  Nexgen multikill Brodcast Plugin by Letylove49.
 *
 *  $CLASS        NXPMultiKillMessage
 *  $VERSION      1.00 (09-4-2023 20:45)
 *  $AUTHOR       Letylove49 initial version
 *  $CONTACT      shado49@hotmail.fr
 *  $DESCRIPTION  Multi kill message class. This localized message is broadcasted to all players
 *                if someone had a double, multi, mega, ultra , monster ,ludicrous kill, holyshit, Wicked-Sick... .
 *
 **************************************************************************************************/
class NXPMultiKillMessage extends LocalMessagePlus;

var localized string multiKillMessage[8];         // Multi kill message strings.
var localized string  wickedsickMessage;
var localized string cheaterMessage;              // Message for extreme players.



/***************************************************************************************************
 *
 *  $DESCRIPTION  Creates the string for this localized message.
 *  $PARAM        switch          Optional message switch.
 *  $PARAM        pri1            Replication info of the first player involved with the message.
 *  $PARAM        pri1            Replication info of the second player involved with the message.
 *  $PARAM        optionalObject  Extra object related to the message.
 *  $RETURN       The message string.
 *
 **************************************************************************************************/
static function string getString(optional int switch, optional PlayerReplicationInfo pri1,
                                 optional PlayerReplicationInfo pri2, optional Object optionalObject) {
	local string msg;
	
	if (pri1 != none) {
		if (1 <= switch) {
			if (switch == 25) {
				msg = class'NexgenUtil'.static.format(default.cheaterMessage, pri1.playerName);;
			} else if (switch >= 20) {
				msg = class'NexgenUtil'.static.format(default.wickedsickMessage, pri1.playerName);;
		     } else if (switch > arrayCount(default.multiKillMessage)) {
				msg = class'NexgenUtil'.static.format(default.multiKillMessage[arrayCount(default.multiKillMessage) - 1], pri1.playerName);
			} else {
				msg = class'NexgenUtil'.static.format(default.multiKillMessage[switch - 1], pri1.playerName);
			}
		}
	}
	
	return msg;
}




/***************************************************************************************************
 *
 *  $DESCRIPTION  Default properties block.
 *
 **************************************************************************************************/

defaultproperties
{   

multiKillMessage(0)="<C03>%1 had a Double-Kill!"
multiKillMessage(1)="<C09>%1 had a Triple-Kill!"
multiKillMessage(2)="<C09>%1 had a Multi-Kill!"
multiKillMessage(3)="<C12>%1 had a Mega-Kill!"
multiKillMessage(4)="<C12>%1 had a ULTRA-KILL!!!!!"
multiKillMessage(5)="<C17>%1 had a M O N S T E R K I L L !!!"
multiKillMessage(6)="<C06>%1 had a L U D I C R O U S K I L L !!!!"
multiKillMessage(7)="<C06>%1 had a H  O  L  Y   S  H  I  T !!!!!!!"
wickedsickMessage="<C14>%1 had a W I C K E D - S I C K !!!..."
cheaterMessage="<C15>  Someone better be checking %1 for cheats!"
}