using UnityEngine;

namespace GroznyRP
{
    [RequireComponent(typeof(CharacterController))]
    public class GroznyRPPlayer : MonoBehaviour
    {
        [Header("Movement")]
        public float walkSpeed = 2.5f;
        public float runSpeed = 5f;
        public float rotationSpeed = 10f;
        public float gravity = -9.81f;
        public float jumpHeight = 1.2f;

        [Header("References")]
        public Transform cameraTransform;

        [HideInInspector]
        public Vector2 moveInput;

        [HideInInspector]
        public bool isInVehicle;

        private CharacterController controller;
        private Vector3 velocity;
        private bool isGrounded;

        private void Awake()
        {
            controller = GetComponent<CharacterController>();
        }

        private void Update()
        {
            if (isInVehicle) return;

            isGrounded = controller.isGrounded;

            if (isGrounded && velocity.y < 0f)
                velocity.y = -2f;

            Vector3 forward = Vector3.forward;
            Vector3 right = Vector3.right;

            if (cameraTransform != null)
            {
                forward = cameraTransform.forward;
                right = cameraTransform.right;

                forward.y = 0f;
                right.y = 0f;

                forward.Normalize();
                right.Normalize();
            }

            Vector3 move =
                forward * moveInput.y +
                right * moveInput.x;

            if (move.sqrMagnitude > 0.001f)
            {
                move.Normalize();

                Quaternion targetRotation =
                    Quaternion.LookRotation(move);

                transform.rotation = Quaternion.Slerp(
                    transform.rotation,
                    targetRotation,
                    rotationSpeed * Time.deltaTime
                );
            }

            float speed =
                moveInput.magnitude > 0.8f
                ? runSpeed
                : walkSpeed;

            controller.Move(move * speed * Time.deltaTime);

            velocity.y += gravity * Time.deltaTime;

            controller.Move(velocity * Time.deltaTime);
        }

        public void Jump()
        {
            if (isGrounded && !isInVehicle)
            {
                velocity.y =
                    Mathf.Sqrt(jumpHeight * -2f * gravity);
            }
        }
    }
}
