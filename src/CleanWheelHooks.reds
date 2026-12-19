// Clean Wheel - non-destructive @wrapMethod hooks.
//
// Only returned data is filtered, and hotkey lookups are virtualized. No vanilla
// method is replaced, no inventory item is removed, and no hotkey binding is
// rewritten. Wrapped methods are chosen so they do not collide with the methods
// replaced by Cyberware-EX (GetValidCombatCyberware, AssignItemToHotkey,
// UpdateArmSlot, IsCyberdeckEquipped, ...).

// Returns the first visible item in the hotkey scope when the stored binding is
// hidden. Scope order mirrors RadialWheelController.GetValidItemsForMiscSlot so
// the fallback matches the item the wheel itself displays.
@addMethod(EquipmentSystemPlayerData)
public const func CleanWheelResolveHotkeyItem(hotkey: EHotkey, storedItemID: ItemID) -> ItemID {
  if !ItemID.IsValid(storedItemID) {
    return storedItemID;
  }
  let owner: wref<ScriptedPuppet> = this.m_owner;
  if !IsDefined(owner) {
    return storedItemID;
  }
  let settings: ref<CleanWheelSettings> = CleanWheelSettings.Get(owner.GetGame());
  if !IsDefined(settings) || !settings.enabled || !settings.IsItemHidden(storedItemID) {
    return storedItemID;
  }

  let scope: [gamedataItemType] = Hotkey.GetScope(hotkey);
  if ArraySize(scope) == 0 {
    return ItemID.None();
  }
  let transactionSystem: ref<TransactionSystem> = GameInstance.GetTransactionSystem(owner.GetGame());
  if !IsDefined(transactionSystem) {
    return ItemID.None();
  }
  let ownerGO: ref<GameObject> = owner;
  let items: [wref<gameItemData>];
  transactionSystem.GetItemList(ownerGO, items);

  let i: Int32 = 0;
  while i < ArraySize(scope) {
    let slotType: gamedataItemType = scope[i];
    let k: Int32 = 0;
    while k < ArraySize(items) {
      let itemData: wref<gameItemData> = items[k];
      if IsDefined(itemData) {
        let candidateID: ItemID = itemData.GetID();
        if ItemID.IsValid(candidateID)
          && Equals(itemData.GetItemType(), slotType)
          && !settings.IsItemHidden(candidateID)
          && (!Hotkey.ItemTypeMustBeEquipped(slotType) || this.IsEquipped(candidateID)) {
          return candidateID;
        }
      }
      k += 1;
    }
    i += 1;
  }
  return ItemID.None();
}

// Virtualizes the RB / DPAD_UP hotkey lookup. The persisted m_hotkeys entry is
// untouched, so turning a toggle back off restores the original binding.
@wrapMethod(EquipmentSystemPlayerData)
public const final func GetItemIDFromHotkey(hotkey: EHotkey) -> ItemID {
  let storedItemID: ItemID = wrappedMethod(hotkey);
  if Equals(hotkey, EHotkey.RB) || Equals(hotkey, EHotkey.DPAD_UP) {
    return this.CleanWheelResolveHotkeyItem(hotkey, storedItemID);
  }
  return storedItemID;
}

@wrapMethod(EquipmentSystemPlayerData)
public const final func GetActiveGadget() -> ItemID {
  let gadget: ItemID = wrappedMethod();
  return this.CleanWheelResolveHotkeyItem(EHotkey.RB, gadget);
}

@wrapMethod(EquipmentSystemPlayerData)
public const final func GetActiveConsumable() -> ItemID {
  let consumable: ItemID = wrappedMethod();
  if !ItemID.IsValid(consumable) {
    return consumable;
  }
  let owner: wref<ScriptedPuppet> = this.m_owner;
  if !IsDefined(owner) {
    return consumable;
  }
  let settings: ref<CleanWheelSettings> = CleanWheelSettings.Get(owner.GetGame());
  if !IsDefined(settings) || !settings.enabled || !settings.IsItemHidden(consumable) {
    return consumable;
  }
  // The quick-slot blackboard can hold a hidden consumable (for example Blood
  // Pump). Resolve the DPAD_UP hotkey instead; it already returns the stored
  // visible item or a visible fallback, or None when nothing is left.
  return this.GetItemIDFromHotkey(EHotkey.DPAD_UP);
}

// Active weapon wheel: filter hidden items out of the RB and DPAD_UP pools.
// RefreshHotkey, CycleHotkeys, CanPlayerCycleMisc and the wheel UI all read this.
@wrapMethod(RadialWheelController)
final func GetValidItemsForMiscSlot(cyclableSlot: ref<CyclableRadialSlot>) -> [InventoryItemData] {
  let items: [InventoryItemData] = wrappedMethod(cyclableSlot);
  let player: ref<GameObject> = this.GetPlayer();
  if !IsDefined(player) {
    return items;
  }
  let settings: ref<CleanWheelSettings> = CleanWheelSettings.Get(player.GetGame());
  if !IsDefined(settings) || !settings.enabled {
    return items;
  }
  return settings.FilterVisibleMiscItems(items);
}

// Parallel / legacy quick-slot wheel path: silently drop hidden entries from the
// returned command list so the native wheel rebuilds with no hole.
@wrapMethod(QuickSlotsManager)
public const final func GetEquipAreaCommands(
  const equipArea: gamedataEquipmentArea,
  opt const allowedItemTypes: [gamedataItemType],
  opt const allowedTag: CName
) -> [QuickSlotCommand] {
  let area: gamedataEquipmentArea = equipArea;
  let itemTypes: [gamedataItemType] = allowedItemTypes;
  let tag: CName = allowedTag;
  let commands: [QuickSlotCommand] = wrappedMethod(area, itemTypes, tag);
  let player: wref<PlayerPuppet> = this.m_Player;
  if !IsDefined(player) {
    return commands;
  }
  let settings: ref<CleanWheelSettings> = CleanWheelSettings.Get(player.GetGame());
  if !IsDefined(settings) || !settings.enabled {
    return commands;
  }

  let filtered: [QuickSlotCommand];
  let removedAny: Bool = false;
  let i: Int32 = 0;
  while i < ArraySize(commands) {
    let command: QuickSlotCommand = commands[i];
    if Equals(command.ActionType, QuickSlotActionType.SelectItem)
      && ItemID.IsValid(command.ItemId)
      && settings.IsItemHidden(command.ItemId) {
      removedAny = true;
    } else {
      ArrayPush(filtered, command);
    }
    i += 1;
  }
  if removedAny && ArraySize(filtered) == 0 {
    // Never hand an empty list back to the native wheel (its angle step divides
    // by the command count). One native blank command = clean empty wheel.
    ArrayPush(filtered, QuickSlotsManager.CreateBlankWheelCommand());
  }
  return filtered;
}
