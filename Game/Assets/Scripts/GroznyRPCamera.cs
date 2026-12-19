using UnityEngine;

namespace GroznyRP
{
    public class GroznyRPCamera : MonoBehaviour
    {
        public Transform target;

        public float distance = 6f;
        public float height = 2.2f;
        public float sensitivity = 0.15f;

        public float minVerticalAngle = -30f;
        public float maxVerticalAngle = 60f;

        public float collisionRadius = 0.3f;
        public LayerMask collisionMask = ~0;

        private float yaw;
        private float pitch = 20f;
        private float currentDistance;

        private int cameraFingerId = -1;

        private void Start()
        {
            currentDistance = distance;

            if (target != null)
                yaw = target.eulerAngles.y;
        }

        private void LateUpdate()
        {
            if (target == null) return;

            // Управление камерой отдельным пальцем
            foreach (Touch touch in Input.touches)
            {
                if (touch.position.x <= Screen.width * 0.4f)
                    continue;

                if (touch.phase == TouchPhase.Began &&
                    cameraFingerId == -1)
                {
                    cameraFingerId = touch.fingerId;
                }

                if (touch.fingerId == cameraFingerId)
                {
                    if (touch.phase == TouchPhase.Moved)
                    {
                        yaw += touch.deltaPosition.x * sensitivity;
                        pitch -= touch.deltaPosition.y * sensitivity;

                        pitch = Mathf.Clamp(
                            pitch,
                            minVerticalAngle,
                            maxVerticalAngle
                        );
                    }

                    if (touch.phase == TouchPhase.Ended ||
                        touch.phase == TouchPhase.Canceled)
                    {
                        cameraFingerId = -1;
                    }
                }
            }

#if UNITY_EDITOR
            yaw += Input.GetAxis("Mouse X") * sensitivity * 10f;
            pitch -= Input.GetAxis("Mouse Y") * sensitivity * 10f;

            pitch = Mathf.Clamp(
                pitch,
                minVerticalAngle,
                maxVerticalAngle
            );
#endif

            Quaternion rotation =
                Quaternion.Euler(pitch, yaw, 0f);

            Vector3 desiredPosition =
                target.position +
                rotation * new Vector3(0f, height, -distance);

            Vector3 direction =
                desiredPosition - target.position;

            float length = direction.magnitude;

            if (Physics.SphereCast(
                target.position,
                collisionRadius,
                direction.normalized,
                out RaycastHit hit,
                length,
                collisionMask))
            {
                currentDistance = Mathf.Lerp(
                    currentDistance,
                    hit.distance * 0.9f,
                    Time.deltaTime * 10f
                );
            }
            else
            {
                currentDistance = Mathf.Lerp(
                    currentDistance,
                    distance,
                    Time.deltaTime * 5f
                );
            }

            transform.position =
                target.position +
                rotation * new Vector3(0f, height, -currentDistance);

            transform.LookAt(
                target.position + Vector3.up * 1.5f
            );
        }
    }
}
