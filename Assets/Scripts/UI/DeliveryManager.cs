using UnityEngine;
using System.Collections.Generic;
using System.Collections;
using System;

public class DeliveryManager : MonoBehaviour {


    public event EventHandler OnRecipeSpawned;
    public event EventHandler OnRecipeCompleted;

    public event EventHandler OnRecipeSuccess;
    public event EventHandler OnRecipeFailed;


    private int totalMoney;


    public event EventHandler OnRecipeTimerExpired;

    public static DeliveryManager Instance { get; private set; }
    [SerializeField] private RecipeListSO recipeListSO;


    private List<RecipeSO> waitingRecipeSOList;
    private float spawnRecipeTimer;
    private float spawnRecipeTimerMax = 10f;
    private int waitingRecipesMax = 4;
    private int successfulRecipesAmount;


        private List<float> waitingRecipeTimerList;
        private float waitingRecipeTimerMax = 60f;
        private int failedRecipeTimerCount;


    private void Awake() {
        Instance = this;

        waitingRecipeSOList = new List<RecipeSO>();

            waitingRecipeTimerList = new List<float>();
    }



    private void Update() {


        spawnRecipeTimer -= Time.deltaTime;
        if (spawnRecipeTimer <= 0f) {
            spawnRecipeTimer = spawnRecipeTimerMax;

            if (GameManager.Instance.IsGamePlaying() && waitingRecipeSOList.Count < waitingRecipesMax) {
                RecipeSO waitingRecipeSO = recipeListSO.recipeSOList[UnityEngine.Random.Range(0, recipeListSO.recipeSOList.Count)];

                waitingRecipeSOList.Add(waitingRecipeSO);
                waitingRecipeTimerList.Add(waitingRecipeTimerMax);

                OnRecipeSpawned?.Invoke(this, EventArgs.Empty);
            }
        }

        if (GameManager.Instance.IsGamePlaying()) {
            for (int i = waitingRecipeTimerList.Count - 1; i >= 0; i--) {
                waitingRecipeTimerList[i] -= Time.deltaTime;

                if (waitingRecipeTimerList[i] <= 0f) {
                    waitingRecipeTimerList.RemoveAt(i);
                    waitingRecipeSOList.RemoveAt(i);

                    failedRecipeTimerCount++;

                    OnRecipeTimerExpired?.Invoke(this, EventArgs.Empty);
                }
            }
        }
    }

    public void DeliverRecipe(PlateKitchenObject plateKitchenObject) {
        for (int i=0; i < waitingRecipeSOList.Count; i++) {
            RecipeSO waitingRecipeSO = waitingRecipeSOList[i];


            if (waitingRecipeSO.kitchenObjectSOList.Count == plateKitchenObject.GetKitchenObjectSOList().Count) {
                // Has same number of ingredients
                bool plateContentMatchesRecipe = true;
                foreach (KitchenObjectSO recipeKitchenObjectSO in waitingRecipeSO.kitchenObjectSOList) {
                    // Cycling through all ingredients in the recipe
                    bool ingredientFound = false;
                    foreach (KitchenObjectSO plateKitchenObjectSO in plateKitchenObject.GetKitchenObjectSOList()) {
                    // Cycling through all ingredients on the Plate
                        if (plateKitchenObjectSO == recipeKitchenObjectSO) {
                            // Ingredients match!
                            ingredientFound = true;
                            break;
                        }
                    }
                    if (!ingredientFound) {
                        //This recipe ingredient was not found on the Plate
                        plateContentMatchesRecipe = false;
                    }
                }

                if (plateContentMatchesRecipe) {
                    // Player delivered correct recipe!

                    successfulRecipesAmount++;
                    totalMoney += waitingRecipeSO.price;
                        Debug.Log("Total Money: $" + totalMoney);

                    waitingRecipeSOList.RemoveAt(i);
                    
                    
                        waitingRecipeTimerList.RemoveAt(i);

                    OnRecipeCompleted?.Invoke(this, EventArgs.Empty);
                    OnRecipeSuccess?.Invoke(this, EventArgs.Empty);
                    return;
                }

            }
        }

        // No matches found!
        // Player did not deliver the correct recipe!
        OnRecipeFailed?.Invoke(this, EventArgs.Empty);

    }


    public List<RecipeSO> GetWaitingRecipeSOList() {
        return waitingRecipeSOList;
    }




    public float GetWaitingRecipeTimer(int index) {
        return waitingRecipeTimerList[index];
    }

    public int GetFailedRecipeTimerCount() {
        return failedRecipeTimerCount;
    }

    public int GetSuccessfulRecipesAmount() {
        return successfulRecipesAmount;
    }



    public int GetTotalMoney() {
        return totalMoney;
    }



}
