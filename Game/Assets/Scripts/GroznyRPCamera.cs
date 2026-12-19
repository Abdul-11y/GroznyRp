using UnityEngine;

namespace GroznyRP
{
    public class GroznyRPCamera : MonoBehaviour
    {
        public Transform target;

        public float distance = 5f;
        public float height = 2f;
        public float sensitivity = 0.15f;
        public float minAngle = -25f;
        public float maxAngle = 65f;

        private float yaw;
        private float pitch = 15f;
        private int cameraFinger = -1;

        private void LateUpdate()
        {
            if (target == null) return;

            foreach (Touch touch in Input.touches)
            {
                if (touch.position.x < Screen.width * 0.4f)
                    continue;

                if (touch.phase == TouchPhase.Began &&
                    cameraFinger == -1)
                    cameraFinger = touch.fingerId;

                if (touch.fingerId == cameraFinger)
                {
                    if (touch.phase == TouchPhase.Moved)
                    {
                        yaw += touch.deltaPosition.x * sensitivity;
                        pitch -= touch.deltaPosition.y * sensitivity;

                        pitch = Mathf.Clamp(
                            pitch, minAngle, maxAngle
                        );
                    }

                    if (touch.phase == TouchPhase.Ended ||
                        touch.phase == TouchPhase.Canceled)
                        cameraFinger = -1;
                }
            }

            Quaternion rotation =
                Quaternion.Euler(pitch, yaw, 0f);

            Vector3 offset = rotation *
                new Vector3(0, height, -distance);

            transform.position = target.position + offset;

            transform.LookAt(
                target.position + Vector3.up * 1.4f
            );
        }
    }
}
