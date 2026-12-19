using UnityEngine;

namespace GroznyRP
{
    public class GroznyRP : MonoBehaviour
    {
        public int targetFPS = 60;

        private void Awake()
        {
            Application.targetFrameRate = targetFPS;
            QualitySettings.vSyncCount = 0;

            Screen.sleepTimeout = SleepTimeout.NeverSleep;

            if (FindObjectOfType<GroznyRPLauncherBridge>() == null)
            {
                GameObject bridge =
                    new GameObject("GroznyRP_LauncherBridge");

                bridge.AddComponent<GroznyRPLauncherBridge>();
            }
        }

        private void Start()
        {
            GroznyRPPlayer player =
                FindObjectOfType<GroznyRPPlayer>();

            GroznyRPCamera cameraController =
                FindObjectOfType<GroznyRPCamera>();

            if (player != null && cameraController != null)
                cameraController.target = player.transform;
        }
    }
}
