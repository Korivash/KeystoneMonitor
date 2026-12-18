local addonName, ns = ...

ns.addonName = addonName
ns.version = "0.12.20"
ns.frame = CreateFrame("Frame", "KeystoneMonitorEventFrame")
ns.state = {}
ns.ui = {}

_G.KeystoneMonitor = ns

function ns:Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff6cc6ffKeystone Monitor|r " .. tostring(msg))
end

function ns:AnnounceToParty(msg)
    if not IsInGroup or not IsInGroup() or not SendChatMessage then
        return
    end
    local chatType = (IsInRaid and IsInRaid()) and "RAID" or "PARTY"
    if LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
        chatType = "INSTANCE_CHAT"
    end
    local ok = pcall(SendChatMessage, "Keystone Monitor: " .. tostring(msg), chatType)
    if not ok then
        self:Print(msg)
    end
end

function ns:Initialize()
    self.version = (C_AddOns and C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata(self.addonName, "Version"))
        or (GetAddOnMetadata and GetAddOnMetadata(self.addonName, "Version"))
        or self.version
        or "?"

    self:InitDB()
    self:BuildUI()
    self:HookObjectiveTracker()
    self:BuildOptionsUI()
    self:BuildWelcomeWizard()
    self:RegisterSlashCommands()
    self:RegisterRuntimeEvents()
    self:RequestMythicPlusData()
    self:ApplyTheme()
    self:SyncChallengeState(true)

    self:Print(string.format("v%s loaded. /km for settings.", self.version))

    if not self.db.profile.seenIntro then
        self.db.profile.seenSetupNotice = true
        local offers = (tonumber(self.db.profile.setupOffers) or 0) + 1
        self.db.profile.setupOffers = offers
        if offers <= 3 then
            C_Timer.After(1.5, function()
                ns:AutoOpenWelcomeWizard()
            end)
        else
            self.db.profile.seenIntro = true
        end
    elseif not self.db.profile.seenSetupNotice then
        self.db.profile.seenSetupNotice = true
        self:Print("New setup guide, type /km setup.")
    end
end

function ns:HookObjectiveTracker()
    if self._objectiveTrackerHooked then
        return
    end
    if not ObjectiveTrackerFrame then
        return
    end

    self._objectiveTrackerHooked = true
    hooksecurefunc(ObjectiveTrackerFrame, "Show", function()
        if ns._objectiveTrackerHidden then
            ObjectiveTrackerFrame:Hide()
        end
    end)
end

function ns:HideObjectiveTracker()
    if not ObjectiveTrackerFrame then
        return
    end
    ObjectiveTrackerFrame:Hide()
end

function ns:ShowObjectiveTracker()
    if not ObjectiveTrackerFrame then
        return
    end
    ObjectiveTrackerFrame:Show()
end

function ns:UpdateObjectiveTrackerVisibility()
    local shouldHide = self.state.inChallenge and self.ui and self.ui.root and self.ui.root:IsShown()
    shouldHide = shouldHide and true or false

    if shouldHide == self._objectiveTrackerHidden then
        return
    end
    self._objectiveTrackerHidden = shouldHide

    if shouldHide then
        self:HideObjectiveTracker()
    else
        self:ShowObjectiveTracker()
    end
end

function ns:SyncChallengeState(forceFull)
    local wasInChallenge = self.state.inChallenge
    local nowInChallenge, activeMode = self:IsTrackedDungeonActive()
    self.state.mode = activeMode

    if activeMode == "MYTHIC_PLUS" then
        self:RefreshWeeklyAffixes()
    else
        wipe(self.state.weeklyAffixIDs)
        wipe(self.state.weeklyAffixes)
        self._affixCacheDirty = true
    end

    if not nowInChallenge and self.state.challengeCompleted and activeMode == "MYTHIC_PLUS" and self:IsInMythicPlusInstance() then
        self.state.inChallenge = true
        self:RefreshVisibility()
        self:UpdateObjectiveTrackerVisibility()
        self:Render()
        return
    end

    if not nowInChallenge and (wasInChallenge or forceFull) then
        local snapshot = self.db and self.db.runtime
        if snapshot and snapshot.completed and not (IsInInstance and IsInInstance()) then
            self:ClearRunSnapshot()
        end
        self:StopTicker()
        self:ResetRuntimeState()
        self._bossListKey = nil
        self:UpdateDeathWatcher()
        self:RefreshWeeklyAffixes()
        self:RefreshVisibility()
        self:UpdateObjectiveTrackerVisibility()
        self:Render()
        return
    end

    if nowInChallenge and (not wasInChallenge or forceFull) then
        self.state.inChallenge = true
        if activeMode ~= "MYTHIC_PLUS" then
            self:BeginDungeonRun()
        end
        self:RefreshChallengeData()
        self:UpdateDeathWatcher()
        self:RefreshVisibility()
        self:UpdateObjectiveTrackerVisibility()
        self:Render()
        self:StartTicker()
        return
    end

    if nowInChallenge then
        self:RefreshChallengeData()
        self:StartTicker()
    end
    self:RefreshVisibility()
    self:UpdateObjectiveTrackerVisibility()
    self:Render()
end

function ns:RequestMythicPlusData()
    if not C_MythicPlus then
        return
    end
    if C_MythicPlus.RequestCurrentAffixes then
        pcall(C_MythicPlus.RequestCurrentAffixes)
    end
    if C_MythicPlus.RequestMapInfo then
        pcall(C_MythicPlus.RequestMapInfo)
    end
end
