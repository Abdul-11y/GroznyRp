using UnityEngine;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine.SceneManagement;

public class GroznyRPSceneBuilder
{
    [MenuItem("GROZNY RP/Create Main Scene")]
    public static void CreateScene()
    {
        Scene scene = EditorSceneManager.NewScene(
            NewSceneSetup.DefaultGameObjects,
            NewSceneMode.Single
        );

        // Освещение
        Light sunlight = Object.FindObjectOfType<Light>();
        if (sunlight != null)
        {
            sunlight.intensity = 1.2f;
            sunlight.transform.rotation =
                Quaternion.Euler(50f, -30f, 0f);
        }

        // Игрок
        GameObject player = new GameObject("GroznyRP_Player");
        player.transform.position = new Vector3(0, 2, 0);

        CharacterController controller =
            player.AddComponent<CharacterController>();

        controller.height = 1.8f;
        controller.radius = 0.35f;

        player.AddComponent<GroznyRP.GroznyRPPlayer>();

        // Камера
        GameObject cameraObject = Camera.main.gameObject;

        GroznyRP.GroznyRPCamera cameraController =
            cameraObject.AddComponent<GroznyRP.GroznyRPCamera>();

        cameraController.target = player.transform;

        // Игровой менеджер
        GameObject manager =
            new GameObject("GROZNY_RP_MANAGER");

        manager.AddComponent<GroznyRP.GroznyRP>();
        manager.AddComponent<GroznyRP.GroznyRPMapLoader>();

        // Земля
        GameObject ground = GameObject.CreatePrimitive(
            PrimitiveType.Plane
        );

        ground.name = "Temporary_Ground";
        ground.transform.position = Vector3.zero;
        ground.transform.localScale = new Vector3(20, 1, 20);

        // Сохранение сцены
        EditorSceneManager.SaveScene(
            scene,
            "Assets/Scenes/GroznyRP_Main.unity"
        );

        Debug.Log("GROZNY RP MAIN SCENE CREATED!");
    }
}
