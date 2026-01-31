-- open gui script

local PlayerGui = game.Players.LocalPlayer.PlayerGui
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MarketplaceService = game:GetService("MarketplaceService")

local DEV_PRODUCTS = {
	Fireworks100 = 3490673181,
	Fireworks1k = 3490673623,
	Fireworks10k = 3490673942,
	Fireworks100k = 3490674276,
}



local eventbuy100 = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("100Fireworks")
local eventbuy1k = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("1kFireworks")
local eventbuy10k = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("10kFireworks")
local eventbuy100k = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("100kFireworks")

local StartPartyClock = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("StartPartyClock")

local DataLoadingTimeEvent = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("DataLoadingTime")

DataLoadingTimeEvent.OnClientEvent:Connect(function(loadTime)
	local message = "Your data init took "..loadTime.." seconds to load."
	if loadTime > 10 then
		message = message.." (This might because you are lagging. Please rejoin so data loads faster.)"
	end
	warn(message)
end)

local proximityModel = game.Workspace:WaitForChild("Classic Table")
local proximityPart = proximityModel:WaitForChild("ProximityPart")
local proximityPrompt = proximityPart:WaitForChild("ProximityPrompt")



local playergui = game.Players.LocalPlayer.PlayerGui
local Mainframe = playergui:WaitForChild("CompuerGui"):WaitForChild("Frame")
Mainframe.Visible = false
local screenDecal = workspace:WaitForChild("PC"):WaitForChild("Monitor"):WaitForChild("Screen"):WaitForChild("Decal")

local UncleGui = PlayerGui:WaitForChild("UncleGui")
local eventShop = UncleGui:WaitForChild("EventShop")
local EventTutorial = UncleGui:WaitForChild("EventTutorial")
local MainEventFrame = UncleGui:WaitForChild("MainEventFrame")
--local Uncleprompt = workspace:WaitForChild("Uncle Bacon"):WaitForChild("UnclePromt") -- leave for now
local BaconTutButton = MainEventFrame:WaitForChild("BaconTutButon")
local EventShopButton = MainEventFrame:WaitForChild("Event Shop")
local SnowFlakes = eventShop:WaitForChild("SnowFlakes")
local eventshopscrollframe = SnowFlakes:WaitForChild("ScrollingFrame")

local EventShopExit = SnowFlakes:WaitForChild("TextButtonExit")
local EventTutExit = EventTutorial:WaitForChild("ExitButton")
local BuyFireworks = MainEventFrame:WaitForChild("BuyFireworks")
local buyFireworksShop = UncleGui:WaitForChild("BuyFireworksShop")
local fireworks100button = buyFireworksShop:WaitForChild("SnowFlakes"):WaitForChild("ScrollingFrame"):WaitForChild("100frame"):WaitForChild("Purchase")
local fireworks1kbutton = buyFireworksShop:WaitForChild("SnowFlakes"):WaitForChild("ScrollingFrame"):WaitForChild("1kframe"):WaitForChild("1kbutton")
local fireworks10kbutton = buyFireworksShop:WaitForChild("SnowFlakes"):WaitForChild("ScrollingFrame"):WaitForChild("10kframe"):WaitForChild("10kbutton")
local fireworks100kbutton = buyFireworksShop:WaitForChild("SnowFlakes"):WaitForChild("ScrollingFrame"):WaitForChild("100kframe"):WaitForChild("100kbutton")
local buyFireworksExit = buyFireworksShop:WaitForChild("SnowFlakes"):WaitForChild("TextButtonExit")
local RebirthGui = PlayerGui:WaitForChild("RebirthUI")
local RebirthFrame = RebirthGui:WaitForChild("Frame")
local Rebirth2XButton = RebirthFrame:WaitForChild("Rebirth2XButton")

local scrollFrame = Mainframe:WaitForChild("ScrollingFrame")
local RobuxScroll = Mainframe:WaitForChild("RobuxScroll")
local SwordScroll = Mainframe:WaitForChild("SwordScroll")


local Gamepasses = {
	Bacon2x = RobuxScroll:WaitForChild("Bacon2x"),
	Rebirth2x = RobuxScroll:WaitForChild("Rebirth2x"),
	Rebirth2xADD = Rebirth2XButton
}

local Tabs = {
	BaconMart = Mainframe:WaitForChild("Tabs"):WaitForChild("BaconMart"),
	RobuxShop = Mainframe:WaitForChild("Tabs"):WaitForChild("RobuxShop"),
	SwordShop = Mainframe:WaitForChild("Tabs"):WaitForChild("SwordShop")
}
local currentTab = Tabs.BaconMart
scrollFrame.Visible = true
RobuxScroll.Visible = false
SwordScroll.Visible = false

local sound = Instance.new("Sound", game.Workspace)
sound.SoundId = "rbxassetid://7112183471"

if not sound.IsLoaded then
	sound.Loaded:Wait()
end

local shutdownSound = Instance.new("Sound", game.Workspace)
shutdownSound.SoundId = "rbxassetid://6345884580"

if not shutdownSound.IsLoaded then
	shutdownSound.Loaded:Wait()
end

local sound1 = Instance.new("Sound", game.Workspace)
sound1.SoundId = "rbxassetid://116844026301138"



if not sound1.IsLoaded then
	sound1.Loaded:Wait()
end


local soundclickold = Instance.new("Sound", game.Workspace)
soundclickold.SoundId = "rbxassetid://6324790483"

if not soundclickold.IsLoaded then
	soundclickold.Loaded:Wait()
end

local function toggleTab(tab)
	if tab ~= currentTab then
		currentTab.BackgroundTransparency = 0.6
		currentTab.TextTransparency = 0.3
		tab.BackgroundTransparency = 0.8
		tab.TextTransparency = 0
		currentTab = tab
		if tab == Tabs.BaconMart then
			soundclickold:Play()
			scrollFrame.Visible = true
			RobuxScroll.Visible = false
			SwordScroll.Visible = false
		elseif tab == Tabs.SwordShop then
			soundclickold:Play()
			scrollFrame.Visible = false
			RobuxScroll.Visible = false
			SwordScroll.Visible = true
		elseif tab == Tabs.RobuxShop then
			soundclickold:Play()
			scrollFrame.Visible = false
			RobuxScroll.Visible = true
			SwordScroll.Visible = false
		end
	end
end
Tabs.BaconMart.MouseButton1Click:Connect(function()
	toggleTab(Tabs.BaconMart)
end)

Tabs.RobuxShop.MouseButton1Click:Connect(function()
	toggleTab(Tabs.RobuxShop)
end)

Tabs.SwordShop.MouseButton1Down:Connect(function()
	toggleTab(Tabs.SwordShop)
end)

if game:GetService("MarketplaceService"):UserOwnsGamePassAsync(game.Players.LocalPlayer.UserId, 1585737645) then
	Gamepasses.Bacon2x:WaitForChild("Purchase").Text = "OWNED"
	Gamepasses.Bacon2x:WaitForChild("Purchase").BackgroundColor3 = Color3.fromRGB(140, 140, 140)
else
	Gamepasses.Bacon2x:WaitForChild("Purchase").MouseButton1Click:Connect(function()
		MarketplaceService:PromptGamePassPurchase(game.Players.LocalPlayer, 1585737645)
	end)
end


if game:GetService("MarketplaceService"):UserOwnsGamePassAsync(game.Players.LocalPlayer.UserId, 1667813614) then
	Gamepasses.Rebirth2x:WaitForChild("Purchase").Text = "OWNED"
	Gamepasses.Rebirth2x:WaitForChild("Purchase").BackgroundColor3 = Color3.fromRGB(140, 140, 140)
else
	Gamepasses.Rebirth2x:WaitForChild("Purchase").MouseButton1Click:Connect(function()
		MarketplaceService:PromptGamePassPurchase(game.Players.LocalPlayer, 1667813614)
	end)
end

if game:GetService("MarketplaceService"):UserOwnsGamePassAsync(game.Players.LocalPlayer.UserId, 1667813614) then
	Gamepasses.Rebirth2xADD.Text = "GAMEPASS IS OWNED"
	Gamepasses.Rebirth2xADD.BackgroundColor3 = Color3.fromRGB(140, 140, 140)
else
	Gamepasses.Rebirth2xADD.MouseButton1Click:Connect(function()
		MarketplaceService:PromptGamePassPurchase(game.Players.LocalPlayer, 1667813614)
	end)
end



local function formatTime(seconds: number): string
	local hours = math.floor(seconds / 3600)
	local minutes = math.floor((seconds % 3600) / 60)
	local secs = math.floor(seconds % 60)

	if hours > 0 then
		return string.format("%02d:%02d:%02d", hours, minutes, secs)
	else
		return string.format("%02d:%02d", minutes, secs)
	end
end

proximityPrompt.Triggered:Connect(function()
	local tween = TweenService:Create(screenDecal, TweenInfo.new(0.5), {Color3 = Mainframe.Visible and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)})

	Mainframe.Visible = not Mainframe.Visible
	proximityPrompt.ActionText = Mainframe.Visible and "Turn Off Computer (SHOP)" or "Turn On Computer (SHOP)"
	tween:Play()
	if not Mainframe.Visible then
		shutdownSound:Play()
	else
		sound:Play()
	end
end)

local LeaveButton = Mainframe:WaitForChild("LeaveButton")

--Uncleprompt.Triggered:Connect(function()
	
--	if MainEventFrame.Visible == false then
--		MainEventFrame.Visible = true
--		
--		eventShop.Visible = false
--		EventTutorial.Visible = false
--	elseif MainEventFrame.Visible == true then
--		MainEventFrame.Visible = false
--		eventShop.Visible = false
	--	EventTutorial.Visible = false
--     end
--end)

local MainEventExitButton = MainEventFrame:WaitForChild("ExitButton")
MainEventExitButton.MouseButton1Down:Connect(function()
	soundclickold:Play()
	MainEventFrame.Visible = false
	eventShop.Visible = false
	EventTutorial.Visible = false
end)

EventShopButton.MouseButton1Down:Connect(function()
	soundclickold:Play()
	eventShop.Visible = true
	MainEventFrame.Visible = false
	EventTutorial.Visible = false
end)

BaconTutButton.MouseButton1Down:Connect(function()
	soundclickold:Play()
	EventTutorial.Visible = true
	eventShop.Visible = false
	MainEventFrame.Visible = false
end)

LeaveButton.MouseButton1Down:Connect(function()
	local tween = TweenService:Create(screenDecal, TweenInfo.new(0.5), {Color3 = Color3.fromRGB(0, 0, 0)})

	Mainframe.Visible = false
	proximityPrompt.ActionText = "Turn On Computer (SHOP)"
	tween:Play()
	shutdownSound:Play()
end)

EventShopExit.MouseButton1Down:Connect(function()
	soundclickold:Play()
	eventShop.Visible = false
	MainEventFrame.Visible = false
	EventTutorial.Visible = false
end)

EventTutExit.MouseButton1Down:Connect(function()
	soundclickold:Play()
	EventTutorial.Visible = false
	eventShop.Visible = false
	MainEventFrame.Visible = false
	EventTutorial.Visible = false
end)

BuyFireworks.MouseButton1Click:Connect(function()
	soundclickold:Play()
	EventTutorial.Visible = false
	eventShop.Visible = false
	MainEventFrame.Visible = false
	EventTutorial.Visible = false
	buyFireworksShop.Visible = true
	
end)

buyFireworksExit.MouseButton1Down:Connect(function()
	soundclickold:Play()
	EventTutorial.Visible = false
	eventShop.Visible = false
	MainEventFrame.Visible = false
	EventTutorial.Visible = false
	buyFireworksShop.Visible = false

end)

local player = game.Players.LocalPlayer

fireworks100button.MouseButton1Down:Connect(function()
	soundclickold:Play()
	MarketplaceService:PromptProductPurchase(player, DEV_PRODUCTS.Fireworks100)
end)

fireworks1kbutton.MouseButton1Down:Connect(function()
	soundclickold:Play()
	MarketplaceService:PromptProductPurchase(player, DEV_PRODUCTS.Fireworks1k)
end)

fireworks10kbutton.MouseButton1Down:Connect(function()
	soundclickold:Play()
	MarketplaceService:PromptProductPurchase(player, DEV_PRODUCTS.Fireworks10k)
end)

fireworks100kbutton.MouseButton1Down:Connect(function()
	soundclickold:Play()
	MarketplaceService:PromptProductPurchase(player, DEV_PRODUCTS.Fireworks100k)
end)

StartPartyClock.OnClientEvent:Connect(function(party, duration)
	PlayerGui.TopText.Enabled = true
	local textLabel = PlayerGui.TopText.PartyDuration

	task.spawn(function()
		if party == "Big" then
			PlayerGui.TopText.Multiplier.Text = "Multiplier: 🥓x3"
			while duration > 0 do
				textLabel.Text =
					'<font face="Roboto"><font color="#ff0000">B</font><font color="#ff5200">I</font><font color="#ffa400">G</font> <font color="#fff600">P</font><font color="#b6ff00">A</font><font color="#64ff00">R</font><font color="#12ff00">T</font><font color="#00ff40">Y</font> <font color="#00ff92">T</font><font color="#00ffe4">I</font><font color="#00c8ff">M</font><font color="#0076ff">E</font><font color="#0024ff">!</font><font color="#2e00ff">!</font><font color="#8000ff">!</font></font> '
					..formatTime(duration).." left"

				task.wait(1)
				duration -= 1
			end
		else
			PlayerGui.TopText.Multiplier.Text = "Multiplier: 🥓x1.5"
			while duration > 0 do
				textLabel.Text =
					'<font face="Cartoon"><font color="#ff0000">P</font><font color="#ff6800">A</font><font color="#ffd100">R</font><font color="#c5ff00">T</font><font color="#5dff00">Y</font> <font color="#00ff0c">T</font><font color="#00ff74">I</font><font color="#00ffdc">M</font><font color="#00b9ff">E</font><font color="#0051ff">!</font><font color="#1700ff">!</font><font color="#8000ff">!</font></font> '
					..formatTime(duration).." left"

				task.wait(1)
				duration -= 1
			end
		end
		PlayerGui.TopText.Enabled = false
	end)
end)

local PurchaseRoommate = scrollFrame:WaitForChild("FrameRoommate")
local purchaseRoommateButton = PurchaseRoommate:WaitForChild("yoo")
local PurchaseFrame = scrollFrame:WaitForChild("Frame1")
local Purchase = PurchaseFrame:WaitForChild("Purchase")
local statueframe = scrollFrame:WaitForChild("StatueFrame")
local statuepurchase = statueframe:WaitForChild("StatuePurchase")
local microwaveFrame = scrollFrame:WaitForChild("microwaveframe")
local microwavepurchase = microwaveFrame:WaitForChild("microwavepurchase")
local HousePlantFrame = scrollFrame:WaitForChild("HousePlantFrame1")
local houseplantpurchaseButton = HousePlantFrame:WaitForChild("HousePlantPurchase1")
local ratFrame = scrollFrame:WaitForChild("RatFrame")
local ratButton = ratFrame:WaitForChild("RatButton")
local CoolkidFrame = scrollFrame:WaitForChild("CoolkidFrame")
local CoolkidPurchaseButton = CoolkidFrame:WaitForChild("CoolkidPurchaseButton")
local PaintingFrame = scrollFrame:WaitForChild("PaintingFrame")
local PaintingPurchaseButton = PaintingFrame:WaitForChild("PaintingButton")
local BuddyFrame = scrollFrame:WaitForChild("BuddyFrame")
local BuddyButton = BuddyFrame:WaitForChild("BuddyButton")
local WeakAutoClickerFrame = scrollFrame:WaitForChild("WeakAutoClicker")
local WeakAutoClickerButton = WeakAutoClickerFrame:WaitForChild("AutoClickerButton")
local EliottFrame = scrollFrame:WaitForChild("EliottFrame")
local EliottButton = EliottFrame:WaitForChild("EliottPurchaseButton")
local SwagBaconFrame = scrollFrame:WaitForChild("SwagFrame")
local SwagBaconButton = SwagBaconFrame:WaitForChild("SwagButton")
local EvilFrame = scrollFrame:WaitForChild("EvilBacon")
local Evilbutton = EvilFrame:WaitForChild("EvilButton")
local NicheAppleFrame = scrollFrame:WaitForChild("NicheFruitApple")
local NicheAppleButton = NicheAppleFrame:WaitForChild("NicheFruit")
local HackerFrame = scrollFrame:WaitForChild("HackerFrame")
local HackerButton = HackerFrame:WaitForChild("HackerButton")
local RichBaconFrame = scrollFrame:WaitForChild("RichBaconFrame")
local RichBaconButton = RichBaconFrame:WaitForChild("RichBacon")
local MaidFrame = scrollFrame:WaitForChild("MaidFrame")
local MaidButton = MaidFrame:WaitForChild("MaidButton")
local BaconCollectorFrame = scrollFrame:WaitForChild("BaconCollectorFrame")
local BaconCollectorButton = BaconCollectorFrame:WaitForChild("BaconCollectorButton")
local IronStomachFrame = scrollFrame:WaitForChild("IronStomachFrame")
local IronStomachButton = IronStomachFrame:WaitForChild("IronStomachButton")
local HappinessUpgradeFrame = scrollFrame:WaitForChild("HappinessUpgradeFrame")
local HappinessUpgradeButton = HappinessUpgradeFrame:WaitForChild("HappinessUpgradeButton")
local HouseKeys = scrollFrame:WaitForChild("HouseKeysFrame")
local HouseKeysButton = HouseKeys:WaitForChild("HouseKeysButton")
local LinkedSwordFrame = SwordScroll:WaitForChild("LinkedSwordFrame")
local LinkedSwordButton = LinkedSwordFrame:WaitForChild("PurchaseLinkedSword")
local BaconSoldierFrame = scrollFrame:WaitForChild("BaconSoldier")
local BaconSoldierButton = BaconSoldierFrame:WaitForChild("BaconSoldierButton")
local GunnerBaconFrame = scrollFrame:WaitForChild("GunnerBaconFrame")
local GunnerBaconButton = GunnerBaconFrame:WaitForChild("GunnerBaconButton")
local lvl1button = eventshopscrollframe:WaitForChild("lvl1frame"):WaitForChild("lvl1button")
local lvl2button = eventshopscrollframe:WaitForChild("lvl2frame"):WaitForChild("lvl2button")
local lvl3button = eventshopscrollframe:WaitForChild("lvl3frame"):WaitForChild("lvl3button")
local lvl4button = eventshopscrollframe:WaitForChild("lvl4frame"):WaitForChild("lvl4button")
local NewYearsBaconPet = eventshopscrollframe:WaitForChild("NewYearsBaconPet"):WaitForChild("NewYearsBaconPetButton")
local PurchaseItemEventNewYears = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("PurchaseItemEventNewYears")
local StrongAutoClickFrame = scrollFrame:WaitForChild("StrongAutoClickFrame")
local strongAutoClickButton = StrongAutoClickFrame:WaitForChild("StrongAutoClickButton")
local BallPitFrame = scrollFrame:WaitForChild("BallPitFrame")
local BallPitButton = BallPitFrame:WaitForChild("Purchase")
local JeepFrame = scrollFrame:WaitForChild("CarFrame")
local JeepButton = JeepFrame:WaitForChild("Purchase")
local CorruptedAutoClickFrame = scrollFrame:WaitForChild("CorruptedAutoClickFrame")
local CorruptedAutoClickButton = CorruptedAutoClickFrame:WaitForChild("CorruptedAutoClickButton")

local items = {
	"BaconFood",
	"Roommate",
	"Statue",
	"Microwave",
	"Coolkid",
	"HousePlant1",
	"Rat",
	"Painting",
	"YourBuddy",
	"Eliott",
	"WeakAutoClicker",
	"SwagBacon",
	"EvilBacon",
	"NicheApple",
	"HackerBacon",
	"RichBacon",
	"Maid",
	"BaconCollector",
	"IronStomach",
	"HappinessUpgrade",
	"HouseKeys",
	"LinkedSword",
	"BaconSoldier",
	"GunnerBacon",
	"lvl11",
	"lvl22",
	"lvl33",
	"lvl44",
	"NewYearsBaconPet",
	"StrongAutoClick",
	"CorruptedAutoClick",
	"BallPit",
	"Jeep"
}



local RepStorage = game:GetService("ReplicatedStorage")
local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local PurchaseItemEvent = RemoteEvents:WaitForChild("PurchaseItemEvent")




Purchase.MouseButton1Down:Connect(function()
 print("foodv1")
	PurchaseItemEvent:InvokeServer("BaconFood")
	print("foodv2")
end)

HappinessUpgradeButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("HappinessUpgrade")
end)

IronStomachButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("IronStomach")
end)


BaconCollectorButton.MouseButton1Down:Connect(function()

	PurchaseItemEvent:InvokeServer("BaconCollector")

end)

MaidButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("Maid")
end)

purchaseRoommateButton.MouseButton1Down:Connect(function()

	PurchaseItemEvent:InvokeServer("Roommate")
end)

statuepurchase.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("Statue")
end)


microwavepurchase.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("Microwave")
end)

CoolkidPurchaseButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("Coolkid")
end)

houseplantpurchaseButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("HousePlant1")
end)


ratButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("Rat")
end)

PaintingPurchaseButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("Painting")
end)

BuddyButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("YourBuddy")
end)

WeakAutoClickerButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("WeakAutoClicker")
end)

EliottButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("Eliott")
end)

SwagBaconButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("SwagBacon")
end)

Evilbutton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("EvilBacon")
end)

NicheAppleButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("NicheApple")
end)

HackerButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("HackerBacon")
end)

RichBaconButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("RichBacon")
end)

HouseKeysButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("HouseKeys")
end)

LinkedSwordButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("LinkedSword")
end)

BaconSoldierButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("BaconSoldier")
end)

GunnerBaconButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("GunnerBacon")
end)

lvl1button.MouseButton1Down:Connect(function()
	
	PurchaseItemEventNewYears:InvokeServer("lvl11")
	
end)

lvl2button.MouseButton1Down:Connect(function()
	PurchaseItemEventNewYears:InvokeServer("lvl22")
end)

lvl3button.MouseButton1Down:Connect(function()
	PurchaseItemEventNewYears:InvokeServer("lvl33")
end)

lvl4button.MouseButton1Down:Connect(function()
	PurchaseItemEventNewYears:InvokeServer("lvl44")
end)

NewYearsBaconPet.MouseButton1Down:Connect(function()
	PurchaseItemEventNewYears:InvokeServer("NewYearsBaconPet")
end)

strongAutoClickButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("StrongAutoClick")
end)

CorruptedAutoClickButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("CorruptedAutoClick")
end)

BallPitButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("BallPit")
end)

JeepButton.MouseButton1Down:Connect(function()
	PurchaseItemEvent:InvokeServer("Jeep")
end)


-- serverscriptShopSystem


local testing = true
if testing and not game:GetService("RunService"):IsStudio() then
	testing = false
	warn("testing was true in live game, forced false")
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local PurchaseItemEvent = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("PurchaseItemEvent")
local ErrorGuiEvent = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("ErrorGuiEvent")

local PartyModule = require(ServerScriptService.PartyModule)
local DataManager = require(ServerScriptService.Data.DataManager)

local LinkedSword = ServerStorage:WaitForChild("LinkedSword")
local BaconSoldier = ServerStorage:WaitForChild("SoldierBacon")

local function GetPlayer()
	return game:GetService("Players").LocalPlayer or game:GetService("Players"):FindFirstChildOfClass("Player")

end

-- sounds
local function createSound(id, volume)
	local s = Instance.new("Sound")
	s.SoundId = "rbxassetid://" .. id
	s.Volume = volume or 1
	s.Parent = workspace
	if not s.IsLoaded then
		s.Loaded:Wait()
	end
	return s
end

local successSound = createSound("116844026301138", 2)
local failSound = createSound("7188420724", 2)


local function ownedState(player, pathTable)
	local gui = player:WaitForChild("PlayerGui"):WaitForChild("CompuerGui")
	local obj = gui
	for _,childName in ipairs(pathTable) do
		obj = obj:FindFirstChild(childName)
		if not obj then return end
	end
	if obj:IsA("TextButton") then
		obj.Text = "Owned"
		obj.BackgroundColor3 = Color3.fromRGB(100,100,100)
		obj.Interactable = false
	end
end

-- item config
local items = {
	BaconFood = {
		cost = 15,
		model = "BaconFood",
		onSuccess = function(player)
			ServerStorage.BaconFood:Clone().Parent = player.Backpack
		end,
		error = {
			broke = "You can't afford it"
		}
	},

	Roommate = {
		cost = 0,
		checkValue = "Roommate",
		buttonPath = {"Frame","ScrollingFrame","FrameRoommate","yoo"},
		model = "Roommate1",
		onSuccess = function(player)
			DataManager.AddRoommate(player, 1)
		end,
		error = {
			already = "You already have this"
		}
	},

	Statue = {
		cost = 20,
		checkValue = "StatueValue",
		buttonPath = {"Frame","ScrollingFrame","StatueFrame","StatuePurchase"},
		model = "Statue Of Bacon",
		onSuccess = function(player)
			DataManager.AddStatue(player, 1)
		end,
		error = {
			broke = "You can't afford it",
			already = "You already have this"
		}
	},

	YourBuddy = {
		cost = 50,
		checkValue = "YourBuddy",
		buttonPath = {"Frame","ScrollingFrame","BuddyFrame","BuddyButton"},
		model = "Buddy",
		onSuccess = function(player)
			DataManager.AddBuddy(player, 1)
		end,
		error = {
			broke = "You can't afford it",
			already = "You already have this"
		}
	},

	Microwave = {
		cost = 75,
		checkValue = "Microwave",
		buttonPath = {"Frame","ScrollingFrame","microwaveframe","microwavepurchase"},
		model = "MicrowaveModel",
		onSuccess = function(player)
			DataManager.AddMicrowave(player, 1)
		end,
		error = {
			broke = "No way, how can you be so broke. All YOU NEED TO DO IS CLICK THAT BACON!!!",
			already = "Your electricity bills can't handle two microwaves"
		}
	},

	Coolkid = {
		cost = 300,
		checkValue = "Coolkid",
		buttonPath = {"Frame","ScrollingFrame","CoolkidFrame","CoolkidPurchaseButton"},
		model = "c00lkidd",
		onSuccess = function(player)
			DataManager.AddCoolkid(player, 1)
			
		end,
		error = {
			broke = "You haven't learned the hard way",
			already = "You can't adopt more coolkids"
		}
	},

	HousePlant1 = {
		cost = 350,
		checkValue = "HousePlantValue",
		buttonPath = {"Frame","ScrollingFrame","HousePlantFrame1","HousePlantPurchase1"},
		model = "CheapHousePlant",
		onSuccess = function(player)
			DataManager.AddHousePlant(player, 1)
		end,
		error = {
			broke = "BROKIE.. SERIOUSLY JUST CLICK THE BACON",
			already = "You already have this."
		}
	},

	Rat = {
		cost = 400,
		checkValue = "RatToy",
		buttonPath = {"Frame","ScrollingFrame","RatFrame","RatButton"},
		model = "RatModel",
		onSuccess = function(player)
			DataManager.AddRatToy(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	},

	Painting = {
		cost = 1500,
		checkValue = "PaintingValue",
		buttonPath = {"Frame","ScrollingFrame","PaintingFrame","PaintingButton"},
		model = "Painting",
		onSuccess = function(player)
			DataManager.AddPaintingValue(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	},

	SmallParty = {
		cost = 10000,
		checkValue = "CurrentParty",
		onSuccess = function(player)
			PartyModule.startParty(player, "Small", 120)
		end,
		error = {
			broke = "You can't afford this",
			already = "You already have a party"
		}
	},

	WeakAutoClicker = {
		cost = 2000,
		checkValue = "WeakAutoClicker",
		buttonPath = {"Frame","ScrollingFrame","WeakAutoClicker","AutoClickerButton"},
		onSuccess = function(player)
			DataManager.AddWeakAutoClicker(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	},

	Eliott = {
		cost = 2500,
		checkValue = "Eliott",
		buttonPath = {"Frame","ScrollingFrame","EliottFrame","EliottPurchaseButton"},
		model = "PizzaGuy",
		onSuccess = function(player)
			DataManager.AddEliott(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	},

	SwagBacon = {
		cost = 5000,
		checkValue = "SwagBacon",
		buttonPath = {"Frame","ScrollingFrame","SwagFrame","SwagButton"},
		onSuccess = function(player)
			DataManager.AddSwagBacon(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	},
	
	EvilBacon = {
		cost = 10000,
		checkValue = "EvilBacon",
		buttonPath = {"Frame","ScrollingFrame","EvilBacon","EvilButton"},
		onSuccess = function(player)
			DataManager.AddEvilBacon(player, 1)
		end,
		error = {
			broke = "You haven't learned the hard way",
			already = "You already have this"
			}
		},
		NicheApple = {
			cost = 20000,
			checkValue = "NicheApple",
			buttonPath = {"Frame","ScrollingFrame","NicheFruitApple","NicheFruit"},
			onSuccess = function(player)
				DataManager.AddNicheApple(player, 1)
			end,
			error = {
				broke = "You can't afford this one",
				already = "You already have this"
			}
		},
	HackerBacon = {
		cost = 50000,
		checkValue = "HackerBacon",
		buttonPath = {"Frame","ScrollingFrame","HackerFrame","HackerButton"},
		onSuccess = function(player)
			DataManager.AddHackerBacon(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	},
	RichBacon = {
		cost = 50000,
		checkValue = "RichBacon",
		buttonPath = {"Frame","ScrollingFrame","RichBaconFrame","RichBacon"},
		onSuccess = function(player)
			DataManager.AddRichBacon(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	},
	Maid = {
		cost = 50000,
		checkValue = "Maid",
		
		buttonPath = {"Frame","ScrollingFrame","MaidFrame","MaidButton"},
		model = "SlenderMaid",
		onSuccess = function(player)
			DataManager.AddMaid(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "What would you like to do with 2 maids?🧐"
		}
	}, 
	BaconCollector = {
		cost = 100000,
		checkValue = "BaconCollector",
		buttonPath = {"Frame","ScrollingFrame","BaconCollectorFrame","BaconCollectorButton"},
		onSuccess = function(player)
			DataManager.BaconCollector(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	}, 
	IronStomach = {
		cost = 150000,
		checkValue = "IronStomach",
		buttonPath = {"Frame","ScrollingFrame","IronStomachFrame","IronStomachButton"},
		onSuccess = function(player)
			DataManager.IronStomach(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	}, 
	
	HappinessUpgrade = {
		cost = 200000,
		checkValue = "HappinessUpgrade",
		buttonPath = {"Frame","ScrollingFrame","HappinessUpgradeFrame","HappinessUpgradeButton"},
		onSuccess = function(player)
			DataManager.HappinessUpgrade(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	}, 
	
	
	HouseKeys = {
		cost = 250000,
		checkValue = "HouseKeys",
		buttonPath = {"Frame","ScrollingFrame","HouseKeysFrame","HouseKeysButton"},
		model = "BarricadedDoor",
		onSuccess = function(player)
			DataManager.HouseKeys(player, 1)
		end,
		error = {
			broke = "You can't afford this one",
			already = "Have you lost your keys?"
		}
	}, 
	
	LinkedSword = {
		cost = 50000,
		checkValue = "LinkedSword",
		buttonPath = {"Frame","SwordScroll","LinkedSword","PurchaseLinkedSword"},
		onSuccess = function(player)
			DataManager.LinkedSword(player, 1)
			LinkedSword.Parent = GetPlayer().Backpack
			
		end,
		error = {
			broke = "You can't afford this one",
			already = "You can't weld 2 swords anyway"
		}
	}, 
	BaconSoldier = {
		cost = 300000,
		checkValue = "BaconSoldier",
		buttonPath = {"Frame","ScrollingFrame","BaconSoldier","BaconSoldierButton"},
		model = "SoldierBacon",
		onSuccess = function(player)
			DataManager.SoldierBaconValue(player, 1)
			

		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	}, 
	GunnerBacon = {
		cost = 1000000,
		checkValue = "GunnerBacon",
		buttonPath =  {"Frame","ScrollingFrame","GunnerBaconFrame","GunnerBaconButton"},
		model = "GunnerBacon",
		onSuccess = function(player)
			DataManager.GunnerBaconValue(player, 1)
			

		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	}, 
	StrongAutoClick = {
		cost = 1500000,
		checkValue = "StrongAutoClicker",
		buttonPath =  {"Frame","ScrollingFrame","StrongAutoClickFrame","StrongAutoClickButton"},
		
		onSuccess = function(player)
			DataManager.AddStrongAutoClicker(player, 1)


		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	}, 
	CorruptedAutoClick = {
		cost = 3000000,
		checkValue = "CorruptedAutoClicker",
		buttonPath =  {"Frame","ScrollingFrame","CorruptedAutoClickFrame","CorruptedAutoClickButton"},

		onSuccess = function(player)
			DataManager.AddCorruptedAutoClicker(player, 1)


		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	}, 
	BallPit = {
		cost = 6000000,
		checkValue = "BallPitValue",
		buttonPath =  {"Frame","ScrollingFrame","BallPitFrame","Purchase"},
		model = "ballpitmodel",

		onSuccess = function(player)
			DataManager.AddBallPitValue(player, 1)


		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	}, 
	Jeep = {
		cost = 10000000,
		checkValue = "JeepValue",
		buttonPath =  {"Frame","ScrollingFrame","CarFrame","Purchase"},
		model = "Jeep",

		onSuccess = function(player)
			DataManager.AddJeepValue(player, 1)


		end,
		error = {
			broke = "You can't afford this one",
			already = "You already have this"
		}
	}, 
}



-- helper functions
local function errorClient(player, msg)
	failSound:Play()
	ErrorGuiEvent:FireClient(player, msg)
end

local function purchase(player, config)
	local leaderstats = player:WaitForChild("leaderstats")
	local bacon = leaderstats:WaitForChild("Bacon")

	-- check if already owned
	if config.checkValue then
		local val = ReplicatedStorage.Values:WaitForChild(config.checkValue)
		if val:IsA("NumberValue") and val.Value > 0 then
			errorClient(player, config.error.already or "You already own this")
			return
		elseif val:IsA("BoolValue") and val.Value then
			errorClient(player, config.error.already or "You already own this")
			return
		end
	end

	-- check money
	if not testing and bacon.Value < config.cost then
		errorClient(player, config.error.broke or "You can't afford this")
		return
	end

	-- success
	successSound:Play()
	DataManager.AddBacons(player, not testing and -config.cost or 0)
	config.onSuccess(player)

	-- spawn model if exists
	if config.model and config.model ~= "BaconFood" and config.model ~= "BarricadedDoor" then
		ServerStorage:WaitForChild(config.model):Clone().Parent = workspace
	elseif config.model == "BarricadedDoor" then
		local bdoor = workspace:WaitForChild("BarricadedDoor")
		bdoor.Parent = ServerStorage
	end

	-- update button in PlayerGui
	if config.buttonPath then
		ownedState(player, config.buttonPath)
	end
end

PurchaseItemEvent.OnServerInvoke = function(player, itemName)
	local config = items[itemName]
	if not config then
		warn("Unknown item: " .. tostring(itemName))
		return
	end
	purchase(player, config)
end


-- this script was made for my project called Raise A Bacon heres a link if you would like to try it https://www.roblox.com/games/126398157174645/Raise-a-Bacon 