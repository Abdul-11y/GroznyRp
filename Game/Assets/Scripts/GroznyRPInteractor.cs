using UnityEngine;

namespace GroznyRP
{
    public interface IGroznyRPInteractable
    {
        void Interact(GameObject player);
    }

    public class GroznyRPInteractor : MonoBehaviour
    {
        public float interactionDistance = 3f;
        public Camera playerCamera;

        public void Interact()
        {
            if (playerCamera == null)
                playerCamera = Camera.main;

            if (playerCamera == null)
                return;

            Ray ray = new Ray(
                playerCamera.transform.position,
                playerCamera.transform.forward
            );

            if (Physics.Raycast(ray, out RaycastHit hit,
                interactionDistance))
            {
                MonoBehaviour[] components =
                    hit.collider.GetComponentsInParent<MonoBehaviour>();

                foreach (MonoBehaviour component in components)
                {
                    if (component is IGroznyRPInteractable interactable)
                    {
                        interactable.Interact(gameObject);
                        return;
                    }
                }
            }
        }
    }
}
