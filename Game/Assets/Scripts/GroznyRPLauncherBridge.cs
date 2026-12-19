using UnityEngine;

namespace GroznyRP
{
    public class GroznyRPLauncherBridge : MonoBehaviour
    {
        public static string LaunchToken { get; private set; }

        private void Awake()
        {
            DontDestroyOnLoad(gameObject);
            Application.deepLinkActivated += OnDeepLink;

            if (!string.IsNullOrEmpty(Application.absoluteURL))
                OnDeepLink(Application.absoluteURL);
        }

        private void OnDestroy()
        {
            Application.deepLinkActivated -= OnDeepLink;
        }

        private void OnDeepLink(string url)
        {
            if (!url.StartsWith("groznyrp://play"))
                return;

            var uri = new System.Uri(url);
            LaunchToken = System.Web.HttpUtility.ParseQueryString(
                uri.Query).Get("token");
        }
    }
}
