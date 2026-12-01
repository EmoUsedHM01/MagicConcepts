local prefix = "gfx/ui/backgrounds/";
foreach (directory in ::IO.enumerateFiles(prefix))
{
	::Const.CharmedUnits.BackgroundIcons.push(directory.slice(prefix.len()) + ".png");
}

foreach (file in ::IO.enumerateFiles("gfx/ui/orientation/"))
{
	::Const.CharmedUnits.OrientationIcons.push(file.slice(file.find("orientation/") + 12));
}

// fill slots
for (local i = 0; i < ::Const.EntityIcon.len(); ++i)
{
	::Const.CharmedUnits.Data.push({});
}

foreach (file in ["charmed_humans", "charmed_beasts", "charmed_greenskins"])
{
	::include("mod_nggh/config/" + file + ".nut");
}