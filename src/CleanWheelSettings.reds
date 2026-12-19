// Clean Wheel - Mod Settings toggles, item classification and live refresh.
//
// Hidden items are never removed from the inventory, never unequipped and never
// written to the save. The toggles only decide which items are filtered out of
// the wheel item pools, and which visible fallback is used when the stored
// hotkey binding points at a hidden item. Stored hotkey bindings are not edited.

enum CleanWheelItemCategory {
  None = 0,
  FragGrenade = 1,
  FlashGrenade = 2,
  EMPGrenade = 3,
  BiohazardGrenade = 4,
  IncendiaryGrenade = 5,
  SmokeGrenade = 6,
  ReconGrenade = 7,
  CuttingGrenade = 8,
  OzobsNose = 9,
  OtherGrenade = 10,
  OpticalCamo = 11,
  ProjectileLauncher = 12,
  BloodPump = 13,
  OtherCyberware = 14,
}

public class CleanWheelSettings extends ScriptableSystem {
  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "General")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Enable Clean Wheel")
  @runtimeProperty("ModSettings.description", "Master switch. When off, the weapon wheel and quick slots behave like vanilla.")
  public let enabled: Bool = true;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide Frag Grenades")
  @runtimeProperty("ModSettings.description", "Hides every Frag Grenade tier from the wheel and quick slot. Items stay in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideFragGrenade: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide Flashbang Grenades")
  @runtimeProperty("ModSettings.description", "Hides every Flashbang tier from the wheel and quick slot. Items stay in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideFlashGrenade: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide EMP Grenades")
  @runtimeProperty("ModSettings.description", "Hides every EMP Grenade tier from the wheel and quick slot. Items stay in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideEmpGrenade: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide Biohazard Grenades")
  @runtimeProperty("ModSettings.description", "Hides every Biohazard Grenade tier from the wheel and quick slot. Items stay in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideBiohazardGrenade: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide Incendiary Grenades")
  @runtimeProperty("ModSettings.description", "Hides every Incendiary Grenade tier from the wheel and quick slot. Items stay in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideIncendiaryGrenade: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide Smoke Grenades")
  @runtimeProperty("ModSettings.description", "Hides every Smoke Grenade tier from the wheel and quick slot. Items stay in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideSmokeGrenade: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide Recon Grenades")
  @runtimeProperty("ModSettings.description", "Hides every Recon Grenade tier from the wheel and quick slot. Items stay in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideReconGrenade: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide Laser (GASH) Grenades")
  @runtimeProperty("ModSettings.description", "Hides every Cutting / laser grenade tier from the wheel and quick slot. Items stay in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideCuttingGrenade: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide Ozob's Nose")
  @runtimeProperty("ModSettings.description", "Hides Ozob's Nose from the wheel and quick slot. The item stays in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideOzobsNose: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Grenades")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Hide Other / Modded Grenades")
  @runtimeProperty("ModSettings.description", "Catch-all for modded grenades that do not match a vanilla grenade family. Items stay in your inventory.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideOtherGrenades: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Gadget Cyberware")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Hide Optical Camo")
  @runtimeProperty("ModSettings.description", "Hides every Optical Camo tier from the wheel and quick slot. The cyberware stays installed and functional.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideOpticalCamo: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Gadget Cyberware")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Hide Projectile Launch System")
  @runtimeProperty("ModSettings.description", "Hides every Projectile Launch System tier from the wheel and quick slot. The cyberware stays installed and functional.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideProjectileLauncher: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Gadget Cyberware")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Hide Blood Pump")
  @runtimeProperty("ModSettings.description", "Hides every Blood Pump tier from the wheel and quick slot. The cyberware stays installed and functional.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideBloodPump: Bool = false;

  @runtimeProperty("ModSettings.mod", "Clean Wheel")
  @runtimeProperty("ModSettings.category", "Gadget Cyberware")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Hide Other / Modded Gadget Cyberware")
  @runtimeProperty("ModSettings.description", "Catch-all for other or modded wheel cyberware (ability, launcher or healing cyberware). Items stay installed and intact.")
  @runtimeProperty("ModSettings.dependency", "enabled")
  public let hideOtherCyberware: Bool = false;

  // Runtime-only state. Never persistent, never written to saves.
  private let m_player: wref<GameObject>;
  private let m_playerAttachedCallbackID: Uint32;
  private let m_playerDetachedCallbackID: Uint32;

  public final static func Get(gi: GameInstance) -> ref<CleanWheelSettings> {
    return GameInstance.GetScriptableSystemsContainer(gi).Get(n"CleanWheelSettings") as CleanWheelSettings;
  }

  public func OnAttach() {
    ModSettings.RegisterListenerToClass(this);
    ModSettings.RegisterListenerToModifications(this);
    this.RegisterPlayerCallbacks();
  }

  public func OnDetach() {
    this.UnregisterPlayerCallbacks();
    ModSettings.UnregisterListenerToClass(this);
    ModSettings.UnregisterListenerToModifications(this);
    this.m_player = null;
  }

  private func RegisterPlayerCallbacks() -> Void {
    let playerSystem: ref<PlayerSystem> = GameInstance.GetPlayerSystem(this.GetGameInstance());
    if IsDefined(playerSystem) {
      this.m_playerAttachedCallbackID = playerSystem
        .RegisterPlayerPuppetAttachedCallback(this, n"OnPlayerAttached");
      this.m_playerDetachedCallbackID = playerSystem
        .RegisterPlayerPuppetDetachedCallback(this, n"OnPlayerDetached");
    }
  }

  private func UnregisterPlayerCallbacks() -> Void {
    let playerSystem: ref<PlayerSystem> = GameInstance.GetPlayerSystem(this.GetGameInstance());
    if IsDefined(playerSystem) {
      if this.m_playerAttachedCallbackID > 0u {
        playerSystem.UnregisterPlayerPuppetAttachedCallback(this.m_playerAttachedCallbackID);
      }
      if this.m_playerDetachedCallbackID > 0u {
        playerSystem.UnregisterPlayerPuppetDetachedCallback(this.m_playerDetachedCallbackID);
      }
    }
    this.m_playerAttachedCallbackID = 0u;
    this.m_playerDetachedCallbackID = 0u;
  }

  private func OnPlayerAttached(playerPuppet: ref<GameObject>) {
    if !IsDefined(playerPuppet) || !playerPuppet.IsPlayer() {
      return;
    }
    this.m_player = playerPuppet;
    this.RequestWheelRefreshForPlayer(playerPuppet);
  }

  private func OnPlayerDetached(playerPuppet: ref<GameObject>) {
    let current: wref<GameObject> = this.m_player;
    if IsDefined(current) && IsDefined(playerPuppet) && current.GetEntityID() != playerPuppet.GetEntityID() {
      return;
    }
    this.m_player = null;
  }

  public cb func OnModSettingsChange() -> Void {
    let player: wref<GameObject> = this.m_player;
    if !IsDefined(player) {
      let playerSystem: ref<PlayerSystem> = GameInstance.GetPlayerSystem(this.GetGameInstance());
      if IsDefined(playerSystem) {
        player = playerSystem.GetLocalPlayerMainGameObject();
      }
    }
    if IsDefined(player) {
      this.RequestWheelRefreshForPlayer(player);
    }
  }

  // Queues the native hotkey refresh (updates the vanilla HUD hotkey widgets)
  // and the native radial wheel rebuild event. Nothing custom is drawn.
  private func RequestWheelRefreshForPlayer(player: ref<GameObject>) -> Void {
    if !IsDefined(player) {
      return;
    }
    let game: GameInstance = player.GetGame();
    let eqSystem: ref<EquipmentSystem> = GameInstance
      .GetScriptableSystemsContainer(game)
      .Get(n"EquipmentSystem") as EquipmentSystem;
    if IsDefined(eqSystem) {
      let request: ref<HotkeyRefreshRequest> = new HotkeyRefreshRequest();
      request.owner = player;
      eqSystem.QueueRequest(request);
    }
    let uiSystem: ref<UISystem> = GameInstance.GetUISystem(game);
    if IsDefined(uiSystem) {
      uiSystem.QueueEvent(new ForceRadialWheelRebuild());
    }
  }

  public final static func ClassifyItem(itemID: ItemID) -> CleanWheelItemCategory {
    if !ItemID.IsValid(itemID) {
      return CleanWheelItemCategory.None;
    }
    let tdbID: TweakDBID = ItemID.GetTDBID(itemID);
    let record: wref<Item_Record> = TweakDBInterface.GetItemRecord(tdbID);
    if !IsDefined(record) || !IsDefined(record.ItemType()) {
      return CleanWheelItemCategory.None;
    }
    let itemType: gamedataItemType = record.ItemType().Type();
    if Equals(itemType, gamedataItemType.Gad_Grenade) {
      return CleanWheelSettings.ClassifyGrenade(record);
    }
    if Equals(itemType, gamedataItemType.Cyb_Ability) {
      return CleanWheelSettings.ClassifyAbilityCyberware(tdbID, record);
    }
    if Equals(itemType, gamedataItemType.Cyb_Launcher) {
      return CleanWheelSettings.ClassifyLauncherCyberware(tdbID, record);
    }
    if Equals(itemType, gamedataItemType.Cyb_HealingAbility) {
      return CleanWheelSettings.ClassifyHealingCyberware(tdbID, record);
    }
    return CleanWheelItemCategory.None;
  }

  private final static func ClassifyGrenade(record: wref<Item_Record>) -> CleanWheelItemCategory {
    // Ozob's Nose inherits the frag preset, so it has to be checked first.
    if record.TagsContains(n"Ozob") {
      return CleanWheelItemCategory.OzobsNose;
    }
    if record.TagsContains(n"FragGrenade") || Equals(record.FriendlyName(), "frag") {
      return CleanWheelItemCategory.FragGrenade;
    }
    if record.TagsContains(n"FlashGrenade") || Equals(record.FriendlyName(), "flash") {
      return CleanWheelItemCategory.FlashGrenade;
    }
    if record.TagsContains(n"EMPGrenade") || Equals(record.FriendlyName(), "emp") {
      return CleanWheelItemCategory.EMPGrenade;
    }
    if record.TagsContains(n"BiohazardGrenade") || Equals(record.FriendlyName(), "biohazard") {
      return CleanWheelItemCategory.BiohazardGrenade;
    }
    if record.TagsContains(n"IncendiaryGrenade")
      || Equals(record.FriendlyName(), "incendiary_grenade") {
      return CleanWheelItemCategory.IncendiaryGrenade;
    }
    if record.TagsContains(n"SmokeGrenade") || Equals(record.FriendlyName(), "smoke") {
      return CleanWheelItemCategory.SmokeGrenade;
    }
    if record.TagsContains(n"ReconGrenade") || Equals(record.FriendlyName(), "recon") {
      return CleanWheelItemCategory.ReconGrenade;
    }
    if record.TagsContains(n"CuttingGrenade") || Equals(record.FriendlyName(), "cutting") {
      return CleanWheelItemCategory.CuttingGrenade;
    }
    return CleanWheelItemCategory.OtherGrenade;
  }

  private final static func ClassifyAbilityCyberware(
    tdbID: TweakDBID,
    record: wref<Item_Record>
  ) -> CleanWheelItemCategory {
    let cwType: CName = TweakDBInterface.GetCName(tdbID + t".cyberwareType", n"None");
    if Equals(cwType, n"OpticalCamo")
      || Equals(record.FriendlyName(), "OpticalCamo")
      || record.TagsContains(n"OpticalCamo") {
      return CleanWheelItemCategory.OpticalCamo;
    }
    return CleanWheelItemCategory.OtherCyberware;
  }

  private final static func ClassifyLauncherCyberware(
    tdbID: TweakDBID,
    record: wref<Item_Record>
  ) -> CleanWheelItemCategory {
    let cwType: CName = TweakDBInterface.GetCName(tdbID + t".cyberwareType", n"None");
    if Equals(cwType, n"ProjectileLauncher")
      || Equals(record.FriendlyName(), "projectile_launcher")
      || record.TagsContains(n"ProjectileLauncher") {
      return CleanWheelItemCategory.ProjectileLauncher;
    }
    return CleanWheelItemCategory.OtherCyberware;
  }

  private final static func ClassifyHealingCyberware(
    tdbID: TweakDBID,
    record: wref<Item_Record>
  ) -> CleanWheelItemCategory {
    let cwType: CName = TweakDBInterface.GetCName(tdbID + t".cyberwareType", n"None");
    if Equals(cwType, n"BloodPump") || Equals(record.FriendlyName(), "BloodPump") {
      return CleanWheelItemCategory.BloodPump;
    }
    return CleanWheelItemCategory.OtherCyberware;
  }

  public func IsItemHidden(itemID: ItemID) -> Bool {
    if !this.enabled || !ItemID.IsValid(itemID) {
      return false;
    }
    let category: CleanWheelItemCategory = CleanWheelSettings.ClassifyItem(itemID);
    switch category {
      case CleanWheelItemCategory.FragGrenade:
        return this.hideFragGrenade;
      case CleanWheelItemCategory.FlashGrenade:
        return this.hideFlashGrenade;
      case CleanWheelItemCategory.EMPGrenade:
        return this.hideEmpGrenade;
      case CleanWheelItemCategory.BiohazardGrenade:
        return this.hideBiohazardGrenade;
      case CleanWheelItemCategory.IncendiaryGrenade:
        return this.hideIncendiaryGrenade;
      case CleanWheelItemCategory.SmokeGrenade:
        return this.hideSmokeGrenade;
      case CleanWheelItemCategory.ReconGrenade:
        return this.hideReconGrenade;
      case CleanWheelItemCategory.CuttingGrenade:
        return this.hideCuttingGrenade;
      case CleanWheelItemCategory.OzobsNose:
        return this.hideOzobsNose;
      case CleanWheelItemCategory.OtherGrenade:
        return this.hideOtherGrenades;
      case CleanWheelItemCategory.OpticalCamo:
        return this.hideOpticalCamo;
      case CleanWheelItemCategory.ProjectileLauncher:
        return this.hideProjectileLauncher;
      case CleanWheelItemCategory.BloodPump:
        return this.hideBloodPump;
      case CleanWheelItemCategory.OtherCyberware:
        return this.hideOtherCyberware;
      default:
        return false;
    }
  }

  public func FilterVisibleMiscItems(items: [InventoryItemData]) -> [InventoryItemData] {
    if !this.enabled {
      return items;
    }
    let filtered: [InventoryItemData];
    let i: Int32 = 0;
    while i < ArraySize(items) {
      let itemID: ItemID = InventoryItemData.GetID(items[i]);
      if !this.IsItemHidden(itemID) {
        ArrayPush(filtered, items[i]);
      }
      i += 1;
    }
    return filtered;
  }
}
