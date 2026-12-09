using UnityEngine;
using UnityEngine.UI;
using System.Collections.Generic;
using System.Collections;
using System;
using TMPro;


public class GameOverUI : MonoBehaviour {

    [SerializeField] private TextMeshProUGUI recipesDeliveredNumber;
    [SerializeField] private Button mainMenuButton;
    [SerializeField] private TextMeshProUGUI moneyText;



    private void Start() {
        GameManager.Instance.OnStateChanged += GameManager_OnStateChanged;
    
        Hide();
    }

    private void Awake() {
        mainMenuButton.onClick.AddListener(() => {
            Loader.Load(Loader.Scene.MainMenuScene);
        });
    }


    private void GameManager_OnStateChanged(object sender, System.EventArgs e) {
        if (GameManager.Instance.IsGameOver()) {
            Show();
                recipesDeliveredNumber.text = DeliveryManager.Instance.GetSuccessfulRecipesAmount().ToString();

                moneyText.text = "Total Revenue = $" + DeliveryManager.Instance.GetTotalMoney();
        } else {
            Hide();
        }
    }


    private void Show() {
        gameObject.SetActive(true);
    }

    private void Hide() {
        gameObject.SetActive(false);

    }


}

