using UnityEngine;
using UnityEngine.UI;
using TMPro;
using System;
using System.Collections;
using System.Collections.Generic;



public class TutorialUI : MonoBehaviour {

    [SerializeField] private TextMeshProUGUI keyMoveUpText;
    [SerializeField] private TextMeshProUGUI keyMoveDownText;
    [SerializeField] private TextMeshProUGUI keyMoveLeftText;
    [SerializeField] private TextMeshProUGUI keyMoveRightText;
    [SerializeField] private TextMeshProUGUI keyInteractText;
    [SerializeField] private TextMeshProUGUI keyChopText;
    [SerializeField] private TextMeshProUGUI keyGamePauseText;


    private void Start() {
        GameManager.Instance.OnStateChanged += GameManager_OnStateChanged;

        UpdateVisual();
        Show();
    }



    private void GameManager_OnStateChanged(object sender, System.EventArgs e) {        
        if (GameManager.Instance.IsCountdownToStartActive()) {
            Hide();
        }
    }


    private void UpdateVisual() {
        keyMoveUpText.text = "W";
        keyMoveDownText.text = "S";
        keyMoveLeftText.text = "A";
        keyMoveRightText.text = "D";
        keyInteractText.text = "E";
        keyChopText.text = "F";
        keyGamePauseText.text = "ESC";
    }


    private void Show() {
        gameObject.SetActive(true);
    }

    private void Hide() {
        gameObject.SetActive(false);
    }


}
