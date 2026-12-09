using UnityEngine;
using System.Collections;
using System.Collections.Generic;
using TMPro;
using UnityEngine.UI;

public class DeliveryManagerSingleUI : MonoBehaviour {

    [SerializeField] private TextMeshProUGUI recipeNameText;

    [SerializeField] private Image timerBarImage;
    [SerializeField] private TextMeshProUGUI priceText;

    [SerializeField] private Transform iconContainer;
    [SerializeField] private Transform iconTemplate;


    private void Awake() {
        iconTemplate.gameObject.SetActive(false);
    }


    private void Update() {
        if (!GameManager.Instance.IsGamePlaying()) {
            return;
        }


        int index = transform.GetSiblingIndex() - 1;

        if (index < 0 || index >= DeliveryManager.Instance.GetWaitingRecipeSOList().Count) {
            return;
        }

        float timer = DeliveryManager.Instance.GetWaitingRecipeTimer(index);

        timerBarImage.fillAmount = timer / 60f;
        }


    public void SetRecipeSO(RecipeSO recipeSO) {
        recipeNameText.text = recipeSO.recipeName;

        priceText.text = "$" + recipeSO.price;

        
        foreach (Transform child in iconContainer) {
            if (child == iconTemplate) continue;
            Destroy(child.gameObject);
        }

        foreach (KitchenObjectSO kitchenObjectSO in recipeSO.kitchenObjectSOList) {

            Transform iconTransform = Instantiate(iconTemplate, iconContainer);
            iconTransform.gameObject.SetActive(true);

            iconTransform.GetComponent<Image>().sprite = kitchenObjectSO.sprite;
        }
    }
}
