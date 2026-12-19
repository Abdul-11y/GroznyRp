using UnityEngine;
using GLTFast;
using System.Threading.Tasks;

namespace GroznyRP
{
    public class GroznyRPMapLoader : MonoBehaviour
    {
        public string modelPath =
            "Assets/Models/Grozny_RP_Nature_Aircraft_v6.glb";

        private async void Start()
        {
            var gltf = new GltfImport();

            bool success = await gltf.Load(
                "file://" + System.IO.Path.GetFullPath(modelPath)
            );

            if (!success)
            {
                Debug.LogError("Не удалось загрузить карту GROZNY RP");
                return;
            }

            GameObject map = new GameObject("GroznyRP_Map");

            await gltf.InstantiateMainSceneAsync(
                map.transform
            );

            Debug.Log("Карта Грозного загружена!");
        }
    }
}
