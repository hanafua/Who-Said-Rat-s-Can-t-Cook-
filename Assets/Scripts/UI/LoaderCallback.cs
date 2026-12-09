using UnityEngine;
using System.Collections;
using System.Collections.Generic;

public class LoaderCallback : MonoBehaviour {

    private bool isFirstUpdate = true;


    private void Update() {
        if (isFirstUpdate) {
            isFirstUpdate = false;

            Loader.LoaderCallback();
        }
    }



}
