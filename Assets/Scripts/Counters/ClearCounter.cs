using UnityEngine;
using System.Collections;
using System.Collections.Generic;

public class ClearCounter : BaseCounter {


    [SerializeField] private KitchenObjectSO kitchenObjectSO;

    private KitchenObject kitchenObject;


   public override void Interact(Player player) {
    if (!HasKitchenObject()) {
        // There is no KitchenObject here
        if (player.HasKitchenObject()) {
            // Player is carrying something
            player.GetKitchenObject().SetkitchenObjectParent(this);
        } else {
            // Player not carrying anything
        }

    } else {
        // There is a KitchenObject here
        if (player.HasKitchenObject()) {
            // Player is carrying something

            if (GetKitchenObject().TryGetPlate(out PlateKitchenObject plateKitchenObject)) {
                // Counter has a plate
                if (plateKitchenObject.TryAddIngredient(player.GetKitchenObject().GetKitchenObjectSO())) {
                    player.GetKitchenObject().DestroySelf();
                }
            } else {
                // Player is carrying a plate
                if (player.GetKitchenObject().TryGetPlate(out PlateKitchenObject playerPlate)) {
                    if (playerPlate.TryAddIngredient(GetKitchenObject().GetKitchenObjectSO())) {
                        GetKitchenObject().DestroySelf();
                    }
                }
            }

            } else {
                // Player not carrying anything
                GetKitchenObject().SetkitchenObjectParent(player);
            }
        }
    }
}