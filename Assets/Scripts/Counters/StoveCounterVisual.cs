using UnityEngine;
using System.Collections;
using System.Collections.Generic;

public class StoveCounterVisual : MonoBehaviour {

    [SerializeField] private GameObject particlesGameObject;
    [SerializeField] private StoveCounter stoveCounter;

    private void Start() {
        stoveCounter.OnStateChanged += StoveCounter_OnStateChanged;
        particlesGameObject.SetActive(false);
    }

    private void StoveCounter_OnStateChanged(object sender, StoveCounter.OnStateChangedEventArgs e) {
        bool showVisual = e.state == StoveCounter.State.Frying || e.state == StoveCounter.State.Fried;
        particlesGameObject.SetActive(showVisual);
    }

}
