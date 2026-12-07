switch (room) {
    case ActCorp1:
SetMusicTo(mSecurity)
SetNextLevelTo(ActCorp1Debrief)
oRatings.TimeBest=30

SetClientPreference("Witnesses")
StartLevelLog(56)
global.ActCorp1Completed=CompleteMission(global.ActCorp1Completed)
global.ActCorp2Completed=EnableMission(global.ActCorp2Completed)

oJohnRoberts.Filename="ActCorp1John"


SetLaptopText("From: Kelly Ackland
To: Fritz Gessler

Subject: Quit it!

For God's sake Fritz, how many times? WE ARE NOT MAKING ANYTHING FOR ROOKE.

We would! She's great! But she hasn't asked us to.

So please stop sending people to steal it. The first guy just got knocked out by a Prankspasmed lightswitch, but the last two we had to kill.

Reminder: my company invents shit that hurts people in weird ways. We're a terrible place to rob, especially if we don't even have what you're looking for.

Kelly Ackland")
        break;
    case ActCorp1Brief:
ConversationSetup("ActCorp1Brief.gpc",ActCorp1,sGesslerPortrait,"Gessler","Fritz Gessler
CEO, Intex

Optional Objective:
Leave no living witnesses")
        break;
    case ActCorp1Debrief:
ConversationSetup("ActCorp1Debrief.gpc",MissionInterface,sGesslerPortrait,"Gessler","Fritz Gessler
CEO, Intex")

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.")
        break;
    case ActCorp2:
//SetMusicTo(mColdHalls)
SetMusicTo(mFiveFloorGoodbye)
SetNextLevelTo(ActCorp2Debrief)
SetClientPreference("Laptops")
oRatings.TimeBest=60
global.ActCorp2Completed=CompleteMission(global.ActCorp2Completed)
global.ActCorp3Completed=EnableMission(global.ActCorp3Completed)
StartLevelLog(60)
oTomFrancis.Filename="ActCorp2Tom"
oRyanIke.Filename="RyanFiveFloor"

SetLaptopText("From: Fritz Gessler
To: Kelly Ackland

Subject: Re: Quit it!

Quiz: if Rooke did have you working on something, something that hit the personal security market but would still be legal even during the gun ban, would she ask you to keep it confidential?

And if she did, would you agree?

And if you did, what would you say about it to me?

You get it yet?

FG")
        break;
    case ActCorp2Brief:
ConversationSetup("ActCorp2Brief.gpc",ActCorp2,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms

Optional Objective:
Check any laptops")

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.")
        break;
    case ActCorp2Debrief:
ConversationSetup("ActCorp2Debrief.gpc",MissionInterface,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.")
        break;
    case ActCorp3:
SetMusicTo(mSubterfuge)
SetNextLevelTo(ActCorp3Debrief)
SetClientPreference("Witnesses")
oRatings.TimeBest=60
StartLevelLog(64)
global.ActCorp3Completed=CompleteMission(global.ActCorp3Completed)
global.ActCorp4Completed=EnableMission(global.ActCorp4Completed)
oTomFrancis.Filename="ActCorp3Tom"
oJohnRoberts.Filename="ActCorp3John"
oRyanIke.Filename="RyanSubterfuge"

SetLaptopText("From: Kelly Ackland
To: Fritz Gessler
Subject: Re: Quit it!

Agent four! Knocked unconscious when one of my techs wired the front door to open in his face.

Agent five! Fell down a six story shaft in our Dropshot testing grounds.

Agent six! Shot. We just shot him, Fritz.

Agent seven! Gatecrasher test subject kicked a door into into him.

You get it yet?

I've known Melanie Rooke longer than you, so I hope you'll take some advice: if you think you know her next move, you're looking at the wrong game.

Kelly Ackland")
        break;
    case ActCorp3Brief:
ConversationSetup("ActCorp3Brief.gpc",ActCorp3,sGesslerPortrait,"Gessler","Fritz Gessler
CEO, Intex

Optional Objective:
Leave no living witnesses")

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.")
        break;
    case ActCorp3Debrief:
ConversationSetup("ActCorp3Debrief.gpc",MissionInterface,sGesslerPortrait,"Gessler","Fritz Gessler
CEO, Intex")

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.

I stole the fake, with Rooke's tracker, and brought it to Intex. Should I tell him?")
        break;
    case ActCorp4:
SetMusicTo(mLeviathanLowKey)
SetNextLevelTo(ActCorp4Debrief)
oRatings.TimeBest=60
StartLevelLog(68)
SetClientPreference("Laptops")
global.ActCorp4Completed=CompleteMission(global.ActCorp4Completed)

if global.GesslerKnowsAboutTracker {
    global.CorpGesslerBriefCompleted=EnableMission(global.CorpGesslerBriefCompleted)
} else {
    global.CorpRookeBriefCompleted=EnableMission(global.CorpRookeBriefCompleted)
}

oJohnRoberts.Filename="GeneralJohn3"

SetLaptopText("From: Fritz Gessler
To: Carl Jensberg

Subject: Re: Struggling

Fuck, Carl, don't get your cock in a knot. We're in East Point because it's the cheapest place to make guns. We moved here after the gun ban because that's the cheapest time to make guns. Your job is to make a lot of guns.

Leave phase two to our lobbyists.

And leave Rooke to me. Smarter men than you have lost small fortunes waiting for her company to die.

FG")
        break;
    case ActCorp4Brief:
ConversationSetup("ActCorp4Brief.gpc",ActCorp4,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms

Optional Objective:
Check any laptops")

if global.GesslerKnowsAboutTracker=true {

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.

I brought the fake to Intex, but I told Gessler about the tracker Rooke put on it.")

} else {

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.

I brought the fake to Intex with Rooke's tracker, but I didn't tell Gessler.")

}
        break;
    case ActCorp4Debrief:
ConversationSetup("ActCorp4Debrief.gpc",MissionInterface,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

if global.GesslerKnowsAboutTracker=true {

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.

I brought the fake to Intex, but I told Gessler about the tracker Rooke put on it.

Gessler told me to follow it anyway, and take what I find back to Rooke.")

} else {

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.

I brought the fake to Intex, then followed the tracker to their secret labs.")

}
        break;
    case ActOne1:
Rain()

SetMusicTo(mSecurity)
SetNextLevelTo(ActOne1Debrief)
oRatings.TimeBest=25

global.OneCompleted=CompleteMission(global.OneCompleted)
global.TwoCompleted=EnableMission(global.TwoCompleted)

if sound_isplaying(mTheme) {
    sound_fade(mTheme,0,2000)
    oLoops.alarm[8]=room_speed*2
}

StartLevelLog(20)

oTomFrancis.Filename="ActOne1Tom"
oJohnRoberts.Filename="ActOne1John"
oJohnRoberts2.Filename="ActOne1John2"

SetLaptopText("From: Julian Mayfield, Chief of Police
To: East Point Police Department (all)

Subject: Private security

I've heard grumbling lately from some officers about your private security assignments. Since we merged with city's largest security firm, the East Point Police Department now serves both roles.

You might not like working for a corporation, but your job is the same: protect and serve. With the endless budget cuts we've been through, the new funding from this merger is the only reason you have even halfway adequate equipment.

Basically: tough.

-Mayfield")
        break;
    case ActOne1Brief:
ConversationSetup("ActOne1Brief.gpc",ActOne1,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

SetCaseNotes("A prospective client, Selena Delgado, was shot and killed in her office.

Cameras caught me on my way up to see her, making me the prime suspect.

Selena's boss, Melanie Rooke, knows I'm innocent and wants the real killer caught.

She's helping me wipe the offsite backups of the incriminating footage.")
        break;
    case ActOne1Debrief:
ConversationSetup("ActOne1Debrief.gpc",MissionInterface,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

SetCaseNotes("A prospective client, Selena Delgado, was shot and killed in her office.

Cameras caught me on my way up to see her, making me the prime suspect.

Selena's boss, Melanie Rooke, knows I'm innocent and wants the real killer caught.

She's helping me wipe the offsite backups of the incriminating footage.")
        break;
    case ActOne2:
Rain()
SetMusicTo(noone)

SetNextLevelTo(MissionInterface)
oRatings.TimeBest=16

global.TwoCompleted=CompleteMission(global.TwoCompleted)
global.ThreeCompleted=EnableMission(global.ThreeCompleted)


StartLevelLog(24)

oTomFrancis.Filename="ActOne2Tom"
oJohnRoberts.Filename="ActOne2John"

SetLaptopText("From: Julian Mayfield, Chief of Police
To: East Point Police Department (all)

Subject: Swapping weapons

Getting sick of saying this so I'll keep it brief: all police-issue firearms are palm-print coded to their owner. If you take or borrow someone else's gun, IT WILL NOT FIRE.

We're seeing far too many snafus like Friday: perps getting away because an officer's using a borrowed weapon or one stolen from evidence.

If you lose your side arm, which seems to happen more than I can fully comprehend, just report it. I'm waiving the fee for replacement. You need a gun that works.

-Mayfield")
        break;
    case ActOne2Brief:
ConversationSetup("ActOne2Brief.gpc",ActOne2,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

SetCaseNotes("A prospective client, Selena Delgado, was shot and killed in her office.

Cameras caught me on my way up to see her, making me the prime suspect.

Selena's boss, Melanie Rooke, knows I'm innocent and wants the real killer caught.

She's helping me wipe the offsite backups of the incriminating footage.")
        break;
    case ActOne3:
SetMusicTo(mSubterfuge)

SetNextLevelTo(MissionInterface)
oRatings.TimeBest=14
StartLevelLog(28)
global.ThreeCompleted=CompleteMission(global.ThreeCompleted)
global.FourCompleted=EnableMission(global.FourCompleted)


oTomFrancis.Filename="ActOne3Tom"
oJohnRoberts.Filename="ActOne3John"

SetLaptopText("From: Julian Mayfield, Chief of Police
To: East Point Police Department (all)

Subject: 

We're getting more and more reports of the electronics in these post-millennial buildings behaving strangely. Lights going out, but also more serious stuff, like electronically locked doors suddenly swinging open.

If you see anything like that, put it in your report. And play it safe, those doors open way too fast.

-Mayfield")
        break;
    case ActOne3Brief:
ConversationSetup("ActOne3Brief.gpc",ActOne3,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

SetCaseNotes("A prospective client, Selena Delgado, was shot and killed in her office.

Cameras caught me on my way up to see her, making me the prime suspect.

Selena's boss, Melanie Rooke, knows I'm innocent and wants the real killer caught.

She's helping me wipe the offsite backups of the incriminating footage.")
        break;
    case ActOne4:
SetMusicTo(mColdHalls)
sound_play(aSubway)

oRatings.TimeBest=16

oTomFrancis.Filename="ActOne4Tom"

SetNextLevelTo(MissionInterface)
StartLevelLog(32)
global.FourCompleted=CompleteMission(global.FourCompleted)
global.FiveCompleted=EnableMission(global.FiveCompleted)
        break;
    case ActOne5:
Rain()

SetMusicTo(mSecurity)

oRatings.TimeBest=48

SetNextLevelTo(ActOne5Debrief)
StartLevelLog(36)
global.FiveCompleted=CompleteMission(global.FiveCompleted)
global.ActTwo1Completed=EnableMission(global.ActTwo1Completed)


oTomFrancis.Filename="ActOne5Tom"
oJohnRoberts.Filename="ActOne5John"
oRyanIke.Filename="RyanSecurity.ogg"

SetLaptopText("From: Julian Mayfield, Chief of Police
To: East Point Police Department (all)

Subject: Cameras don't hate black people

We need to put to rest this idiotic rumour about our security software detecting dark-skinned people as intruders. They don't.

What they do is analyse the subject's face, stature and movement characteristics and match them against our database of known security personnel.

That means if anyone who isn't police or private security walks in front of a camera, REGARDLESS OF SKIN COLOUR, it will trigger. If it's connected to an alarm, that'll set it off. If not, it just adds a note to the footage for security to review later.

Whether they're connected to anything or not, all our cameras also store their feeds. So if you - for example - pull an African-American transient in off the street, into a secure facility, and shove him in front of a security camera in a misguided attempt to prove that a piece of software is racist, we have footage of you doing that.

-Mayfield")
        break;
    case ActOne5Brief:
ConversationSetup("ActOne5Brief.gpc",ActOne5,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

SetCaseNotes("A prospective client, Selena Delgado, was shot and killed in her office.

Cameras caught me on my way up to see her, making me the prime suspect.

Selena's boss, Melanie Rooke, knows I'm innocent and wants the real killer caught.

She's helping me wipe the offsite backups of the incriminating footage.")
        break;
    case ActOne5Debrief:
ConversationSetup("ActOne5Debrief.gpc",MissionInterface,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

SetCaseNotes("A prospective client, Selena Delgado, was shot and killed in her office.

Cameras caught me on my way up to see her, making me the prime suspect.

Selena's boss, Melanie Rooke, knows I'm innocent and wants the real killer caught.

She helped me me wipe the offsite backups of the incriminating footage - I'm in the clear.")
        break;
    case ActPolice1:
SetMusicTo(mSubterfuge)
SetNextLevelTo(ActPolice1Debrief)
oRatings.TimeBest=45
StartLevelLog(76)
SetClientPreference("Violence")
global.ActPolice1Completed=CompleteMission(global.ActPolice1Completed)
global.ActPolice2Completed=EnableMission(global.ActPolice2Completed)

oTomFrancis.Filename="ActPolice1Tom"

SetLaptopText("From: Melanie Rooke
To: Selena Delgado

Subject: Stick around

I know the figures look bad. And I know they're getting worse. There's a gun ban on and we're a gun company - we can't avoid cutbacks.

But bear with me. I can't talk about it yet, even internally, but I have something in the pipeline that can more than save us, and might even run Intex out of town.

I'm sure by now you're getting headhunted - I'd be trying to poach you if you worked for anyone else. I'll understand if you get an offer you have to take. Just don't think Rooke is a dead end - your position's not in any danger.

By the way, if Mark's still there, let him know I'll be late tonight - his mobile's off.

Rooke.")
        break;
    case ActPolice1Brief:
ConversationSetup("ActPolice1Brief.gpc",ActPolice1,sScrambledPortrait,"Client","Client identity encrypted

Optional Objective:
Minimal violence")
        break;
    case ActPolice1Debrief:
ConversationSetup("ActPolice1Debrief.gpc",MissionInterface,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point")

SetCaseNotes("The chief of police suspects his officers are mishandling the investigation into Selena Delgado's murder.

He hired me to find a local backup of the footage from that night - the night I was there.")
        break;
    case ActPolice1Old:
SetMusicTo(mSecurity)
SetNextLevelTo(ActPolice1Debrief)

oRatings.ClientPreference="Laptops"

global.ActPolice1Completed=CompleteMission(global.ActPolice1Completed)
global.ActPolice2Completed=EnableMission(global.ActPolice2Completed)
        break;
    case ActPolice2:
SetMusicTo(mColdHalls)

SetNextLevelTo(ActPolice2Debrief)
oRatings.TimeBest=55

SetClientPreference("Laptops")
StartLevelLog(80)
global.ActPolice2Completed=CompleteMission(global.ActPolice2Completed)
global.ActPolice3Completed=EnableMission(global.ActPolice3Completed)

oTomFrancis.Filename="ActPolice2Tom"

SetLaptopText("From: Jason Serra
To: Ty Lababidi

Subject: Rooke feeds

Ty, do you know if the feeds from the Rooke office across the street get backed up here? Do you have admin rights?

If so, you, uh, might wanna check the footage from the 15th. It's that night I stayed late - on my way to the car I saw a guy making out with some latina chick on the top floor.

Here's the thing: the guy looked EXACTLY like Mark Jackson.

I know, I know, that chick didn't turn out to be Anna Kendrick that one time. But just check. If I'm right... lol

Jace")
        break;
    case ActPolice2Brief:
ConversationSetup("ActPolice2Brief.gpc",ActPolice2,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point

Optional Objective:
Hack any laptops")

SetCaseNotes("The chief of police suspects his officers are mishandling the investigation into Selena Delgado's murder.

He hired me to find a local backup of the footage from that night - the night I was there.")
        break;
    case ActPolice2Debrief:
ConversationSetup("ActPolice2Debrief.gpc",MissionInterface,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point")

SetCaseNotes("The chief of police suspects his officers are mishandling the investigation into Selena Delgado's murder.

He hired me to retrieve footage taken at a DataSec facility I broke into that night.")
        break;
    case ActPolice3:
SetMusicTo(mSecurity)
SetNextLevelTo(ActPolice3Debrief)
SetClientPreference("Violence")
oRatings.TimeBest=53
StartLevelLog(84)
global.ActPolice3Completed=CompleteMission(global.ActPolice3Completed)
global.ActPolice4Completed=EnableMission(global.ActPolice4Completed)

oTomFrancis.Filename="ActPolice3Tom"
oJohnRoberts.Filename="ActPolice3John"

SetLaptopText("From: Det. Sal Godall
To: Lt. Det. David Carillo

Subject: Your theory

So I'm Katie Collins. I'm working late. The only other people in the building are my friend Selena Delgado, and my boss's husband Mark Jackson for some reason.

Jackson leaves. I wait till my friend's back is turned, then shoot her in the spine. Her body falls out of a fourth story window and hits the asphalt.

But I'm not satisfied. I, what, jump? Climb? Out of the broken window, drop down to the street and shoot her two more times in the head. Better safe than sorry, right?

Nothing about Collins makes sense for the Delgado case. I know I've said this and I know you've all shot me down, but I still like Jackson for it. He's lying about something.")
        break;
    case ActPolice3Brief:
ConversationSetup("ActPolice3Brief.gpc",ActPolice3,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point

Optional Objective:
Minimal violence")

SetCaseNotes("The chief of police suspects his officers are mishandling the investigation into Selena Delgado's murder.

He's hiring me to find evidence from that night.")
        break;
    case ActPolice3Debrief:
ConversationSetup("ActPolice3Debrief.gpc",MissionInterface,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point")

SetCaseNotes("The chief of police suspects his officers are mishandling the investigation into Selena Delgado's murder.

I found the coroner changed his report - the original suggests it was a professional hit.")
        break;
    case ActPolice4:
SetMusicTo(mSubterfuge)
SetNextLevelTo(ActPolice4Debrief)
oRatings.TimeBest=35

SetClientPreference("Laptops")
StartLevelLog(88)
global.ActPolice4Completed=CompleteMission(global.ActPolice4Completed)
global.ActPolice5Completed=EnableMission(global.ActPolice5Completed)

oTomFrancis.Filename="ActPolice4Tom"
oJohnRoberts.Filename="ActPolice4John"

SetLaptopText("From: Selena Delgado (personal)
To: Mark Jackson (personal)

Subject: bleurg

Melanie knew you were here yesterday. Hopefully she thinks it's just business, but, ugh. I hate doing this to her.

I don't think she knows anything, but then, I wouldn't. She's about eight times smarter than me.

Whatever it was you wanted to talk about tonight, I hope it has to do with you manning the hell up and telling her.

s")
        break;
    case ActPolice4Brief:
ConversationSetup("ActPolice4Brief.gpc",ActPolice4,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point

Optional Objective:
Hack any laptops")

SetCaseNotes("The chief of police suspects his officers are mishandling the investigation into Selena Delgado's murder.

I found the coroner changed his report - the original suggests it was a professional hit.")
        break;
    case ActPolice4Debrief:
ConversationSetup("ActPolice4Debrief.gpc",MissionInterface,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point")

SetCaseNotes("The chief of police suspects his officers are mishandling the investigation into Selena Delgado's murder.

I found the coroner changed his report - the original suggests it was a professional hit.

He sent me to investigate an apartment some pro kit was delivered to. As it happens, mine.")
        break;
    case ActPolice4Old:
SetMusicTo(mIntruder)
SetNextLevelTo(ActPolice4Debrief)

oRatings.ClientPreference="Witnesses"

global.ActPolice4Completed=CompleteMission(global.ActPolice4Completed)
global.ActPolice5Completed=EnableMission(global.ActPolice5Completed)
        break;
    case ActPolice4Thin:
SetMusicTo(mIntruder)
SetNextLevelTo(ActPolice4Debrief)

oRatings.ClientPreference="Witnesses"

global.ActPolice4Completed=CompleteMission(global.ActPolice4Completed)
global.ActPolice5Completed=EnableMission(global.ActPolice5Completed)

Contact="Down"
KeyControls=true
MouseControls=true
        break;
    case ActPolice5:
SetMusicTo(mSubterfuge)

SetNextLevelTo(ActPolice5Debrief)

SetClientPreference("Violence")
oRatings.TimeBest=50
StartLevelLog(92)
global.ActPolice5Completed=CompleteMission(global.ActPolice5Completed)

if global.ActCorp4Completed=1 && global.ActTwo4Completed=-1 { //This is the last police mission. If we've also completed the corp missions, get back to the main mission.
    global.ActTwo4Completed=EnableMission(global.ActTwo4Completed)
}

oTomFrancis.Filename="ActPolice5Tom"

SetLaptopText("From: Ty Lababidi
To: Jason Serra

Subject: The setup

Alright, I'm lost now. Why do the East Point police want to store something on this server in particular? And what is it? If it was a feed, wouldn't we just receive a stream like usual?

PS. No, I'm not stealing footage of people making out for you.

Ty")
        break;
    case ActPolice5Brief:
ConversationSetup("ActPolice5Brief.gpc",ActPolice5,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point

Optional Objective:
Minimal violence")

SetCaseNotes("The chief of police suspects his officers are mishandling the investigation into Selena Delgado's murder.

I found the coroner changed his report - the original suggests it was a professional hit.

He sent me to investigate an apartment some pro kit was delivered to. As it happens, mine.")
        break;
    case ActPolice5Debrief:
if global.SeenByMayfield=true && global.SeenInTheRoom=true {
    ConversationSetup("ActPolice5DebriefSeen.gpc",MissionInterface,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point")
} else {
    ConversationSetup("ActPolice5DebriefUnseen.gpc",MissionInterface,sMayfieldPortrait,"Mayfield","Julian Mayfield
Chief of Police, East Point")
}


SetCaseNotes("The chief of police suspects his officers are mishandling the investigation into Selena Delgado's murder.

I found the coroner changed his report - the original suggests it was a professional hit.

He sent me to investigate an apartment some pro kit was delivered to. As it happens, mine.

He sent me to retrieve what he claims is a full recording of what happened that night.")
        break;
    case ActThree1:
SetMusicTo(mLeviathanLowKey)
oRatings.TimeBest=65

if global.SidedWithRooke=true {
    SetNextLevelTo(ActThreeRookeDebrief)
} else {
    SetNextLevelTo(ActThreeJacksonDebrief)
}

StartLevelLog(112)
SetClientPreference("None")
oRatings.TimeBest=60

global.ActThree1Completed=CompleteMission(global.ActThree1Completed)
global.ActThree2Completed=EnableMission(global.ActThree2Completed)

oTomFrancis.Filename="ActThree1Tom"
oJohnRoberts.Filename="GeneralJohn2"

if global.GesslerKnowsAboutTracker=true {
    SetLaptopText("From: Fritz Gessler
To: Melanie Rooke

Subject: Fucked

Hope you enjoyed my little gift to your reception earlier.

Guess what! I'm fucking you again. The money you put into your husband's company - you're never getting that back. I have him by the balls.

Any last words before I finish ruining your life and your company?
  
FG")
  
} else {
    SetLaptopText("From: Fritz Gessler
To: Melanie Rooke

Subject: Fucked

Congratulations! You fucked me on the prototype thing.

Guess what! I'm fucking you back. The money you put into your husband's company - you're never getting that back. I have him by the balls.

Any last words before I finish ruining your life and your company?

FG")

}
        break;
    case ActThree2:
SetNextLevelTo(MainTitle)
SetMusicTo(mLeviathan)

oRatings.TimeBest=global.GesslerPoliceTime
StartLevelLog(116)
global.ActThree2Completed=CompleteMission(global.ActThree2Completed)

oTomFrancis.Filename="ActThree2Tom"
oTomFrancis2.Filename="ActThree2Tom2"
oJohnRoberts.Filename="ActThree2John2"
oRyanIke.Filename="RyanLeviathan"
if global.SidedWithRooke=true { oJohnRoberts2.Filename="ActThree2John" } else { with oJohnRoberts2 { instance_destroy() } }

SetLaptopText("From: Fritz Gessler
To: [Encrypted]

Subject: Collins

What the fuck happened with Collins? That wasn't us, right? I don't think she even had anything.

Don't get me wrong, I'm all for simplifying. But unless I was drunker than I remember last night, I'm pretty sure I didn't order this.

Could it actually be a legit suicide? Do those even happen? We've faked so many I think I forgot it was a real thing.

FG")
        break;
    case ActThreeJacksonDebrief:
ConversationSetup("ActThreeJacksonDebrief.gpc",MissionInterface,sJacksonPortrait,"Jackson","Mark Jackson
CEO, Lucena Logistics")

SetCaseNotes("Rooke's husband Mark Jackson is claiming Katie Collins killed Selena Delgado.

Rooke gave me a recording of Jackson threatening Selena.

Jackson says he was warning Selena that Intex would kill her, and Rooke edited the recording.

I found the original recording and uploaded it publicly, to clear his name.")
        break;
    case ActThreeJacksonIntro:
ConversationSetup("ActThreeJacksonIntro.gpc",ActThreeRookeIntro,sJacksonPortrait,"Jackson","Mark Jackson
CEO, Lucena Logistics")

SetCaseNotes("Rooke's husband Mark Jackson is claiming Katie Collins killed Selena Delgado.

I overheard Jackson referring to an incriminating recording a company called Intex have of him.

Rooke gave me the recording - it's of Jackson threatening Selena.

I've planted it in the police's evidence database, and Rooke's going to leak it to a journalist.")

oTextMessage.EndCallText="End call"
        break;
    case ActThreeRookeDebrief:
ConversationSetup("ActThreeRookeDebrief.gpc",MissionInterface,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

SetCaseNotes("Rooke's husband Mark Jackson is claiming Katie Collins killed Selena Delgado.

Rooke gave me a recording of Jackson threatening Selena.

Jackson says he was warning Selena that Intex would kill her, and Rooke edited the recording.

I found the original recording and wiped it, in exchange for Rooke giving me Selena's real killer.")
        break;
    case ActThreeRookeIntro:
ConversationSetup("ActThreeRookeIntro.gpc",MissionInterface,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

oTextMessage.EndCallText="End call"


SetCaseNotes("Rooke's husband Mark Jackson is claiming Katie Collins killed Selena Delgado.

I overheard Jackson referring to an incriminating recording a company called Intex have of him.

Rooke gave me the recording - it's of Jackson threatening Selena.

Jackson says he was warning Selena that Intex would kill her, and Rooke edited the recording.")
        break;
    case ActTwo1:
SetMusicTo(mSubterfuge)

SetNextLevelTo(ActTwo1Debrief)
oRatings.TimeBest=25


SetClientPreference("Laptops")
StartLevelLog(40)
global.ActTwo1Completed=CompleteMission(global.ActTwo1Completed)
global.ActTwo2Completed=EnableMission(global.ActTwo2Completed)
global.ActCorp1Completed=EnableMission(global.ActCorp1Completed)

oTomFrancis.Filename="ActTwo1Tom"
oJohnRoberts.Filename="ActTwo1John"

SetLaptopText("From: Katie Collins
To: Melanie Rooke

Subject: What are Intex thinking?

Hey Melanie! Just a quick question. Sorry if I'm being stupid.

You asked me to watch Intex's purchase strategy, and I have. I'm confused. They're buying the same set of materials we were last week, in crazy amounts, and I still don't see how they could ever be used in any legal firearm. I know you can't talk about our own plans, but can you shed any light on theirs?

They're getting them slightly cheaper than us, by the way. I know you like to deal with Jackson's company whenever you can, but in this case we paid a high price for it. The only advantage I can see is that the contract says we could return it all for price paid, but presumably we need all this stuff to go into full scale production of Project Lucena? Whatever that is?

If you want me to shut up and stop asking stupid questions, just say the word.

Katie")
        break;
    case ActTwo1Brief:
if global.Demo=true { 

ConversationSetup("ActTwo1BriefDemo.gpc",ActTwo1,sCollinsPortrait,"Collins","Katie Collins
Analyst, Rooke Firearms

Optional Objective:
Check any laptops")

} else {
ConversationSetup("ActTwo1Brief.gpc",ActTwo1,sCollinsPortrait,"Collins","Katie Collins
Analyst, Rooke Firearms

Optional Objective:
Check any laptops")

}

SetCaseNotes("I was caught on camera at the scene of Selena Delgado's murder.

Selena's boss, Melanie Rooke, knows I'm innocent and helped me erase all copies of the footage.")
        break;
    case ActTwo1Debrief:
ConversationSetup("ActTwo1Debrief.gpc",MissionInterface,sCollinsPortrait,"Collins","Katie Collins
Analyst, Rooke Firearms")

SetCaseNotes("Selena Delgado's colleague, Katie Collins, has been arrested for her murder.

Me deleting all security footage from the night in question probably didn't help.

Rooke's husband Mark Jackson is claiming he saw Collins there that night.

I overhead Jackson referring to an incriminating recording a company called Intex have of him.")
        break;
    case ActTwo2:
SetMusicTo(mLeviathanLowKey)

SetNextLevelTo(ActTwo2Debrief)
oRatings.TimeBest=38

SetClientPreference("Violence")
StartLevelLog(44)
global.ActTwo2Completed=CompleteMission(global.ActTwo2Completed)
global.ActTwo3Completed=EnableMission(global.ActTwo3Completed)

oJohnRoberts.Filename="ActTwo2John"
oRyanIke.Filename="RyanDig"

SetLaptopText("From: Carl Jensberg
To: Fritz Gessler

Subject: Struggling

Fritz, look. Don't get me wrong. I'm excited about this job, and I'm very grateful for this position. But I'm really struggling to see how this company's strategy makes any sense at all.

We've muscled into East Point to take over a gun market the same year all hand guns are permanently banned for commercial sale. And despite that, we're spending crazy capital to beat Rooke out of the market - a market that simply doesn't exist.

I know East Point has been a hotspot in the past, and Intex have wanted to open a branch here for a long time, but that was before the ban. East Point was built on guns. Mostly by Rooke. Why don't we just back out and wait for them to die?

Regards,

Carl Jensberg")
        break;
    case ActTwo2Brief:
ConversationSetup("ActTwo2Brief.gpc",ActTwo2,sCollinsPortrait,"Collins","Katie Collins
Analyst, Rooke Firearms

Optional Objective:
Minimal violence")

SetCaseNotes("Selena Delgado's colleague, Katie Collins, has been arrested for her murder.

Rooke's husband Mark Jackson is claiming he saw Collins there that night.

I overhead Jackson referring to an incriminating recording a company called Intex have of him.")
        break;
    case ActTwo2Debrief:
ConversationSetup("ActTwo2Debrief.gpc",MissionInterface,sCollinsPortrait,"Collins","Katie Collins
Analyst, Rooke Firearms")

SetCaseNotes("Selena Delgado's colleague, Katie Collins, has been arrested for her murder.

Rooke's husband Mark Jackson is claiming he saw Collins there that night.

I overheard Jackson referring to an incriminating recording a company called Intex have of him.

The recording had been deleted from Intex's servers, but the logs showed someone at Rooke downloaded a copy.")
        break;
    case ActTwo3:
SetMusicTo(mColdHalls)

SetNextLevelTo(ActTwo3Debrief)
SetClientPreference("Violence")
oRatings.TimeBest=50
StartLevelLog(48)
global.ActTwo3Completed=CompleteMission(global.ActTwo3Completed)
global.ActPolice1Completed=EnableMission(global.ActPolice1Completed)

oTomFrancis.Filename="ActTwo3Tom"
oJohnRoberts.Filename="ActTwo3John"
oRyanIke.Filename="RyanColdHalls"

SetLaptopText("From: Melanie Rooke
To: Katie Collins

Subject: Re: What are Intex thinking?

Hey Katie. Not at all, you're asking all the right questions. Unfortunately I still can't tell you any more about what I have planned for Project Lucena, but I can certainly make a good guess at what Intex are up to.

I think we have a leak. And I think when they saw us buying up materials for some secret project, they spent a significant chunk of their significant capital trying to corner the market for those materials before we could go into production.

You're right, Gessler got a better price than us. But since he's not married to the director of the company he bought them from, he might find himself financially disadvantaged should he ever regret purchasing a vast quantity of what turns out to be useless junk.

Rooke.")
        break;
    case ActTwo3Brief:
ConversationSetup("ActTwo3Brief.gpc",ActTwo3,sCollinsPortrait,"Collins","Katie Collins
Analyst, Rooke Firearms

Optional Objective:
Minimal violence")

SetCaseNotes("Selena Delgado's colleague, Katie Collins, has been arrested for her murder.

Rooke's husband Mark Jackson is claiming he saw Collins there that night.

I overheard Jackson referring to an incriminating recording a company called Intex have of him.

The recording had been deleted from Intex's servers, but the logs showed someone at Rooke downloaded a copy.")
        break;
    case ActTwo3Debrief:
ConversationSetup("ActTwo3Debrief.gpc",MissionInterface,sCollinsPortrait,"Collins","Katie Collins
Analyst, Rooke Firearms")

SetCaseNotes("Selena Delgado's colleague, Katie Collins, has been arrested for her murder.

Rooke's husband Mark Jackson is claiming he saw Collins there that night.

I overheard Jackson referring to an incriminating recording a company called Intex have of him.

The recording was scrubbed from both Intex's servers and a Rooke machine that downloaded it.")
        break;
    case ActTwo4:
SetMusicTo(mSecurity)
SetNextLevelTo(ActTwo4Debrief)
oRatings.TimeBest=36

SetClientPreference("Violence")
StartLevelLog(52)
global.ActTwo4Completed=CompleteMission(global.ActTwo4Completed)
global.ActThree1Completed=EnableMission(global.ActThree1Completed)


oJohnRoberts.Filename="ActTwo4John"

SetLaptopText("From: Lt. Det. David Carillo
To: Det. Sal Godall

Subject: Re: Your theory

So I'm a jury. The defendant has no alibi, lives alone, and had access to all the security footage that was mysteriously erased for the night of the crime. And a reputable local business owner will testify that she was the last person left alone with the victim.

How much do I care that she did it in a weird way?

The Delgado case is an easy close, Sal, and with your case log, you need an easy close. Just take the win.

Carillo")
        break;
    case ActTwo4Brief:
ConversationSetup("ActTwo4Brief.gpc",ActTwo4,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms

Optional Objective:
Hack any laptops")

SetCaseNotes("Selena Delgado's colleague, Katie Collins, has been arrested for her murder.

Rooke's husband Mark Jackson is claiming he saw Collins there that night.

I overheard Jackson referring to an incriminating recording a company called Intex have of him.

The recording was scrubbed from both Intex's servers and a Rooke machine that downloaded it.")
        break;
    case ActTwo4Debrief:
ConversationSetup("ActTwo4Debrief.gpc",ActThreeJacksonIntro,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

oTextMessage.EndCallText="End call"

SetMusicTo(mTheme)

SetCaseNotes("Rooke's husband Mark Jackson is claiming Katie Collins killed Selena Delgado.

I overheard Jackson referring to an incriminating recording a company called Intex have of him.

Rooke gave me the recording - it's of Jackson threatening Selena.

I've planted it in the police's evidence database, and Rooke's going to leak it to a journalist.")
        break;
    case ArtCredits:
oPlayer.visible=false
oPlayer.gravity=false
oMainCredits.sprite_index=sCreditsArt
MouseControls=false
KeyControls=false
        break;
    case CorpGesslerBrief:
ConversationSetup("CorpGesslerBrief.gpc",CorpGesslerDebrief,sGesslerPortrait,"Gessler","Fritz Gessler
CEO, Intex")

global.CorpGesslerBriefCompleted=1

if global.ActPolice5Completed=1 && global.ActTwo4Completed=-1 { //This is the last corp mission. If we've also completed the police missions, get back to the main mission.
    global.ActTwo4Completed=EnableMission(global.ActTwo4Completed)
}

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.

I brought the fake to Intex, but I told Gessler about the tracker Rooke put on it.

Gessler told me to follow it anyway, and take what I find back to Rooke.")

oTextMessage.EndCallText="End call"
        break;
    case CorpGesslerDebrief:
ConversationSetup("CorpGesslerDebrief.gpc",MissionInterface,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.

I brought the fake to Intex, but I told Gessler about the tracker Rooke put on it.

Gessler told me to follow it anyway, and take what I find back to Rooke.")
        break;
    case CorpRookeBrief:
ConversationSetup("CorpRookeBrief.gpc",MissionInterface,sGesslerPortrait,"Gessler","Fritz Gessler
CEO, Intex")

global.CorpRookeBriefCompleted=1


if global.ActPolice5Completed=1 && global.ActTwo4Completed=-1 { //This is the last corp mission. If we've also completed the police missions, get back to the main mission.
    global.ActTwo4Completed=EnableMission(global.ActTwo4Completed)
}

SetCaseNotes("Gessler, CEO of Rooke's rival Intex, hired me to find the location of Rooke's secret prototype.

Rooke tells me there isn't one, and hired me to steal a fake so she can track it to Intex's labs.

I brought the fake to Intex, then followed the tracker to their secret labs and stole everything.")
        break;
    case DesignCredits:
oPlayer.visible=false
oPlayer.gravity=false
oMainCredits.sprite_index=sCreditsDesign
MouseControls=false
KeyControls=false
        break;
    case Editor:
instance_create(-200,-200,oEditor)

if instance_exists(oRatings) { oRatings.TimeBest=2 }
        break;
    case Epilogue:
ConversationSetup("Epilogue.gpc",MissionInterface,sNull,"","")

CompleteGameLog()

SetMusicTo(mTheme)

oTextMessage.EndCallText="Cancel post"
        break;
    case FullCredits:
oPlayer.visible=false
oPlayer.gravity=false
MouseControls=false
KeyControls=false
        break;
    case Intro:
oSubwayGeneric.LaptopsLeft=0

SetNextLevelTo(IntroFlashback)

Rain()

global.OneCompleted=0
global.IntroCompleted=-1

oTomFrancis.Filename="IntroTom"
oJohnRoberts.Filename="GeneralJohn"
oRyanIke.Filename="RyanIntro"
        break;
    case IntroDebrief:
ConversationSetup("IntroDebrief.gpc",MissionInterface,sRookePortrait,"Rooke","Melanie Rooke
CEO, Rooke Firearms")
if sound_isplaying(mTheme) {
    sound_fade(mTheme,global.MusicVolume*0.9,2000)
}

SetCaseNotes("A prospective client, Selena Delgado, was shot and killed in her office.

Cameras caught me on my way up to see her, making me the prime suspect.")
        break;
    case IntroFlashback:
oSubwayGeneric.LaptopsLeft=0

SetNextLevelTo(MainTitle)
        break;
    case MainTitle:
oPlayer.visible=false
oPlayer.gravity=false
MouseControls=false
KeyControls=false
        break;
    case MissionInterface:
oTutorial.visible=true
KeyContols=false
MouseControls=false

SaveProgress()

global.Pay=0

SetMusicTo(mShop)

oPlayer.visible=false
oPlayer.gravity=0
oPlayer.vspeed=0

oInventory.ViewFixed=true

if oInventory.ChangingRes=true {
    oInventory.ChangingRes=false
    with(oInventory) { 
        ShowPauseMenu() 
    }
}

if global.OneCompleted=0 { //Start of game
    
    SaveGameAs("Savegames\RestartGame.gun")
    
}
        break;
    case MusicCredits:
oPlayer.visible=false
oPlayer.gravity=false
oMainCredits.sprite_index=sCreditsMusic
MouseControls=false
KeyControls=false
        break;
    case Ratings:
oTutorial.visible=true
KeyContols=false
MouseControls=false

oPlayer.visible=false
oPlayer.gravity=0
oPlayer.vspeed=0

oInventory.ViewFixed=true
        break;
    case Resolution:
ShowPauseMenu()
oInventory.Menu="Resolution"
if oInventory.FirstBoot=true {
    global.Fullscreen=1
    oInventory.FirstBoot=false
}
        break;
    case TheVault:
oSubwayGeneric.NextRoom=MissionInterface
global.ActPolice1Completed=true
global.ActThree1Completed=false

global.Money=global.Money+global.ActPolice1Pay
global.SpareUpgradePoints=global.SpareUpgradePoints+1
        break;
    case TryHushcracker:
SetNextLevelTo(MissionInterface)

StoreOwnedGadgets()
global.Hushcracker=true
global.Power=global.PowerMax
oPlayer.GadgetTest=true

StartLevelLog(96)

SetLaptopText("From: Julian Mayfield, East Point PD
To: Kelly Ackland, TX Fabrications

Subject: Strange requests

Kelly: obviously we're more than happy to provide security for TX Fabrications, but I'm not entirely comfortable with some of your special requests.

You're welcome to make recommendations about where to assign officers with riot gear, and even specify locations you think an intruder might target.

But telling my officers which direction to face is micromanaging to a suspicious degree. Particularly when you're specifying that they should look AWAY from a fragile window and potential entry point.

What exactly is it you don't want them to see?

-Mayfield")
        break;
    case TryLongshot:
SetNextLevelTo(MissionInterface)

StoreOwnedGadgets()
global.Longshot=true
global.Power=global.LongshotCost
oPlayer.GadgetTest=true

StartLevelLog(100)

SetLaptopText("From: Kelly Ackland
To: Julian Mayfield

Subject: Sunday

Obviously everyone here feels terrible about what happened on Sunday. I'm told Handley was a good officer and it was a bad, weird way to go.

As you know our work here is highly experimental, and it looks like one of our active projects is capable of interfering with the internal electronics of Rooke and Intex firearms. We can't discuss details of course, but it does appear to have been an accident, and I believe the surviving officer is blameless.

That said, your suggestion that we might be using your officers as guinea pigs for untested field tech is way off.

Kelly Ackland")
        break;
    case TryPrankspasm:
SetNextLevelTo(MissionInterface)

StoreOwnedGadgets()
global.Power=global.PrankspasmCost
global.Prankspasm=1
oPlayer.GadgetTest=true

StartLevelLog(104)

SetLaptopText("From: Antonia Szpunar
To: Kelly Ackland

Subject: Prankspasm. Prankspasm?

OK, I think we're ready for production on the Prankspasm. We managed to get around the grid's safety protocols by remotely ramping down the voltage at the time of connection, then cranking it back up when the mains socket is activated.

My only question is: why would anyone actually want this? As far as I can see it could only ever be used to cause nasty accidents by passing a dangerous voltage through objects that are normally safe. What kind of client needs that?

And did they pick the name?

Toni")
        break;
    case TryResolver:
SetNextLevelTo(MissionInterface)

StoreOwnedGadgets()
global.Gun=true
global.Bullets=6
oPlayer.GadgetTest=true

StartLevelLog(108)

SetLaptopText("From: Julian Mayfield
To: Kelly Ackland

Subject: Flawed arrangements

While I realise it's my officers' responsibility to keep your facilities secure, but it's becoming increasingly hard to accept that you've given us all the information we need to protect your company.

Are you genuinely, honestly baffled as to why three different agents have arrived at your Riley Street facility through your private subway stations, and proceeded to hold each of my officers at gunpoint until they escape?

And if so, why do you keep insisting they guard those specific positions, when there's clearly a serious flaw in that setup?

-Mayfield")
        break;
    case TrySmashbang:
oSubwayGeneric.NextRoom=MissionInterface

StoreOwnedGadgets()
global.Noisemaker=true
global.Power=global.NoisemakerCost
oPlayer.GadgetTest=true
        break;
    case TryTemplate:
oSubwayGeneric.NextRoom=MissionInterface

StoreOwnedGadgets()
global.Hushcracker=true
global.Power=global.HushcrackerCost
oPlayer.GadgetTest=true
        break;
    case TryTransfuser:
oSubwayGeneric.NextRoom=MissionInterface

StoreOwnedGadgets()
global.Transfuser=1
global.Power=1
oPlayer.GadgetTest=true
        break;
}
