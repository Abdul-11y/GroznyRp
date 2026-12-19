using UnityEngine;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine.SceneManagement;

public class GroznyRPSceneBuilder
{
    [MenuItem("GROZNY RP/Create Game Scene")]
    public static void CreateScene()
    {
        Scene scene = EditorSceneManager.NewScene(
            NewSceneSetup.DefaultGameObjects,
            NewSceneMode.Single
        );

        GameObject player = new GameObject("GroznyRP_Player");
        player.transform.position = new Vector3(0, 2, 0);

        CharacterController controller =
            player.AddComponent<CharacterController>();

        controller.height = 1.8f;
        controller.radius = 0.35f;

        player.AddComponent<GroznyRP.GroznyRPPlayer>();

        GameObject cameraObject = Camera.main.gameObject;
        var cameraController =
            cameraObject.AddComponent<GroznyRP.GroznyRPCamera>();

        cameraController.target = player.transform;

        GameObject manager = new GameObject("GroznyRP_Manager");
        manager.AddComponent<GroznyRP.GroznyRP>();
        
        EditorSceneManager.SaveScene(
            scene,
            "Assets/Scenes/GroznyRP_Main.unity"
        );

        Debug.Log("GROZNY RP scene created!");
    }
}
