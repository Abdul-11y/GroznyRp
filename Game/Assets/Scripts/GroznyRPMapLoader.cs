using UnityEngine;
using GLTFast;
using System.IO;

namespace GroznyRP
{
    public class GroznyRPMapLoader : MonoBehaviour
    {
        private async void Start()
        {
            string path = Path.Combine(
                Application.streamingAssetsPath,
                "Grozny_RP_Nature_Aircraft_v6.glb"
            );

            var gltf = new GltfImport();

            bool success = await gltf.Load(path);

            if (!success)
            {
                Debug.LogError("Ошибка загрузки карты GROZNY RP");
                return;
            }

            GameObject map = new GameObject("GroznyRP_Map");

            await gltf.InstantiateMainSceneAsync(map.transform);

            Debug.Log("Карта Грозного загружена!");
        }
    }
}
